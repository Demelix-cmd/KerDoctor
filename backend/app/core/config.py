import os
from pydantic_settings import BaseSettings, SettingsConfigDict
from functools import lru_cache
from typing import Optional


class Settings(BaseSettings):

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
