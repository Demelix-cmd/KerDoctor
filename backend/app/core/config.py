import os
from pydantic_settings import BaseSettings, SettingsConfigDict
from functools import lru_cache
from typing import Optional


class Settings(BaseSettings):
<<<<<<< HEAD
    # Configuration pour Pydantic v2 - Très important pour Railway
    model_config = SettingsConfigDict(
        env_file=".env", 
        env_file_encoding="utf-8",
        case_sensitive=False, # Accepte DATABASE_URL ou database_url
        extra="ignore"
    )

    # On définit les champs. Railway injectera les valeurs dedans.
    database_url: Optional[str] = None
    redis_url: Optional[str] = None
    jwt_secret_key: str = "fallback-secret-change-me-in-railway-variables"
=======
    database_url: str
    redis_url: str = ""
    jwt_secret_key: str
>>>>>>> 2019e05e0adb15fad78cfc28894a090db7bd8f25
    jwt_algorithm: str = "HS256"
    access_token_expire_minutes: int = 60
    refresh_token_expire_days: int = 7
    groq_api_key: Optional[str] = None
    app_env: str = "development"

    @property
    def sqlalchemy_database_url(self) -> str:
        # On récupère l'URL (soit de Pydantic, soit directement de l'env)
        url = self.database_url or os.getenv("DATABASE_URL")
        
        if not url:
            # Si vraiment rien n'est trouvé, on met une URL par défaut pour éviter le crash .replace()
            # Mais Railway DOIT fournir DATABASE_URL
            return "postgresql+asyncpg://postgres:postgres@localhost:5432/kerdoctor"

        # Conversion standard pour SQLAlchemy Async
        if url.startswith("postgres://"):
            url = url.replace("postgres://", "postgresql://", 1)
        
        if "postgresql+asyncpg://" not in url:
            url = url.replace("postgresql://", "postgresql+asyncpg://", 1)
            
        return url


@lru_cache
def get_settings() -> Settings:
    return Settings()
