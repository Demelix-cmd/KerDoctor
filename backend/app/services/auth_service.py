import hashlib
from datetime import datetime, timedelta, timezone

from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy import select

from fastapi import HTTPException

from app.models.user import User, Doctor, RefreshToken
from app.schemas.auth import RegisterRequest, LoginRequest, TokenResponse

from app.core.security import (
    hash_password,
    verify_password,
    create_access_token,
    create_refresh_token,
    decode_token,
)

from app.core.config import get_settings

settings = get_settings()


def _hash_token(token: str) -> str:
    """
    Hash un token JWT avec SHA256 avant stockage.
    """
    return hashlib.sha256(token.encode()).hexdigest()


async def register_user(
    data: RegisterRequest,
    session: AsyncSession
) -> TokenResponse:
    """
    Inscription utilisateur.
    """

    # Vérifie téléphone déjà utilisé
    existing = await session.execute(
        select(User).where(User.phone == data.phone)
    )

    if existing.scalar_one_or_none():
        raise HTTPException(
            status_code=400,
            detail="Ce numéro est déjà enregistré"
        )

    # Vérifie longueur mot de passe pour bcrypt
    if len(data.password.encode("utf-8")) > 72:
        raise HTTPException(
            status_code=400,
            detail="Le mot de passe ne doit pas dépasser 72 caractères"
        )

    # Vérification doctor
    if data.role == "doctor":
        if not data.specialty or not data.cnom_number:
            raise HTTPException(
                status_code=400,
                detail=(
                    "La spécialité et le numéro CNOM "
                    "sont obligatoires pour les médecins"
                )
            )

    # Création utilisateur
    user = User(
        phone=data.phone,
        full_name=data.full_name,
        role=data.role,
        language=data.language,
        password_hash=hash_password(data.password),
    )

    session.add(user)

    # Nécessaire pour récupérer user.id
    await session.flush()

    # Création profil médecin
    if data.role == "doctor":
        doctor = Doctor(
            user_id=user.id,
            specialty=data.specialty,
            cnom_number=data.cnom_number,
            languages=data.languages or ["fr"],
            is_available=True,
        )

        session.add(doctor)

    # Génération tokens
    access_token = create_access_token(
        str(user.id),
        user.role
    )

    refresh_token = create_refresh_token(
        str(user.id)
    )

    # Sauvegarde refresh token hashé
    rt = RefreshToken(
        user_id=user.id,
        token_hash=_hash_token(refresh_token),
        expires_at=(
            datetime.now(timezone.utc)
            + timedelta(days=settings.refresh_token_expire_days)
        ),
    )

    session.add(rt)

    return TokenResponse(
        access_token=access_token,
        refresh_token=refresh_token,
        user_id=str(user.id),
        role=user.role,
        full_name=user.full_name,
    )


async def login_user(
    data: LoginRequest,
    session: AsyncSession
) -> TokenResponse:
    """
    Connexion utilisateur.
    """

    result = await session.execute(
        select(User).where(User.phone == data.phone)
    )

    user = result.scalar_one_or_none()

    # Vérifie longueur mot de passe
    if len(data.password.encode("utf-8")) > 72:
        raise HTTPException(
            status_code=400,
            detail="Le mot de passe est trop long"
        )

    # Vérifie utilisateur + mot de passe
    if not user or not verify_password(
        data.password,
        user.password_hash or ""
    ):
        raise HTTPException(
            status_code=401,
            detail="Téléphone ou mot de passe incorrect"
        )

    # Génération tokens
    access_token = create_access_token(
        str(user.id),
        user.role
    )

    refresh_token = create_refresh_token(
        str(user.id)
    )

    rt = RefreshToken(
        user_id=user.id,
        token_hash=_hash_token(refresh_token),
        expires_at=(
            datetime.now(timezone.utc)
            + timedelta(days=settings.refresh_token_expire_days)
        ),
    )

    session.add(rt)

    return TokenResponse(
        access_token=access_token,
        refresh_token=refresh_token,
        user_id=str(user.id),
        role=user.role,
        full_name=user.full_name,
    )


async def refresh_tokens(
    refresh_token: str,
    session: AsyncSession
) -> TokenResponse:
    """
    Rotation refresh token.
    """

    payload = decode_token(refresh_token)

    if not payload or payload.get("type") != "refresh":
        raise HTTPException(
            status_code=401,
            detail="Refresh token invalide"
        )

    token_hash = _hash_token(refresh_token)

    result = await session.execute(
        select(RefreshToken).where(
            RefreshToken.token_hash == token_hash,
            RefreshToken.is_revoked == False,
        )
    )

    stored = result.scalar_one_or_none()

    if (
        not stored
        or stored.expires_at < datetime.now(timezone.utc)
    ):
        raise HTTPException(
            status_code=401,
            detail="Refresh token expiré ou révoqué"
        )

    # Révocation ancien token
    stored.is_revoked = True

    # Récupération user
    user_result = await session.execute(
        select(User).where(User.id == stored.user_id)
    )

    user = user_result.scalar_one()

    # Nouveaux tokens
    new_access = create_access_token(
        str(user.id),
        user.role
    )

    new_refresh = create_refresh_token(
        str(user.id)
    )

    new_rt = RefreshToken(
        user_id=user.id,
        token_hash=_hash_token(new_refresh),
        expires_at=(
            datetime.now(timezone.utc)
            + timedelta(days=settings.refresh_token_expire_days)
        ),
    )

    session.add(new_rt)

    return TokenResponse(
        access_token=new_access,
        refresh_token=new_refresh,
        user_id=str(user.id),
        role=user.role,
        full_name=user.full_name,
    )


async def logout_user(
    refresh_token: str,
    session: AsyncSession
) -> None:
    """
    Logout utilisateur.
    """

    token_hash = _hash_token(refresh_token)

    result = await session.execute(
        select(RefreshToken).where(
            RefreshToken.token_hash == token_hash
        )
    )

    stored = result.scalar_one_or_none()

    if stored:
        stored.is_revoked = True