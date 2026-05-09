from functools import lru_cache
from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    # =========================
    # DATABASE
    # =========================
    database_url: str

    # =========================
    # REDIS (optionnel)
    # =========================
    redis_url: str | None = None

    # =========================
    # JWT
    # =========================
    jwt_secret_key: str
    jwt_algorithm: str = "HS256"

    access_token_expire_minutes: int = 60
    refresh_token_expire_days: int = 7

    # =========================
    # API KEYS
    # =========================
    groq_api_key: str | None = None

    # =========================
    # APP
    # =========================
    app_env: str = "development"
    app_url: str = "http://localhost:8001"

    @property
    def sqlalchemy_database_url(self) -> str:
        """
        URL SQLAlchemy async.
        """
        return self.database_url

    class Config:
        env_file = ".env"
        case_sensitive = False


@lru_cache
def get_settings():
    return Settings()