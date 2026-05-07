from fastapi import APIRouter, Depends, Query
from sqlalchemy import select
from sqlalchemy.ext.asyncio import AsyncSession
from sqlalchemy.orm import selectinload

from app.core.dependencies import require_patient
from app.db.base import get_session
from app.models.user import Doctor, User
from app.schemas.doctor import DoctorMatchListResponse, DoctorMatchResponse

router = APIRouter(prefix="/doctors", tags=["doctors"])


@router.get("/match", response_model=DoctorMatchListResponse)
async def match_doctors(
    language: str = Query(default="fr", min_length=2, max_length=5),
    urgency_level: int = Query(default=2, ge=1, le=3),
    limit: int = Query(default=5, ge=1, le=20),
    current_user: User = Depends(require_patient),
    session: AsyncSession = Depends(get_session),
):
    """
    Retourne les médecins disponibles qui parlent la langue du patient.
    Le triage reste patient-only; les profils retournés viennent uniquement
    d'utilisateurs inscrits avec role='doctor'.
    """
    query = (
        select(Doctor)
        .join(Doctor.user)
        .options(selectinload(Doctor.user))
        .where(User.role == "doctor", Doctor.is_available == True)
        .order_by(Doctor.specialty.asc(), User.full_name.asc())
        .limit(limit)
    )

    result = await session.execute(query)
    doctors = result.scalars().all()

    language_matches = [
        doctor for doctor in doctors if language in (doctor.languages or [])
    ]
    fallback_matches = [
        doctor for doctor in doctors if doctor not in language_matches
    ]
    matched_doctors = (language_matches + fallback_matches)[:limit]

    def reason_for(doctor: Doctor) -> str:
        if language in (doctor.languages or []):
            return "Parle la langue du patient"
        if urgency_level == 1:
            return "Disponible maintenant pour urgence"
        return "Disponible maintenant"

    return {
        "doctors": [
            DoctorMatchResponse(
                id=doctor.id,
                user_id=doctor.user_id,
                full_name=doctor.user.full_name,
                specialty=doctor.specialty,
                cnom_number=doctor.cnom_number,
                languages=doctor.languages or [],
                is_available=doctor.is_available,
                photo_url=doctor.photo_url,
                match_reason=reason_for(doctor),
            )
            for doctor in matched_doctors
        ],
        "total": len(matched_doctors),
    }
