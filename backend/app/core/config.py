from pydantic_settings import BaseSettings
from functools import lru_cache


class Settings(BaseSettings):
    # Database
    database_url: str

    # Redis
    redis_url: str | None = None

    # JWT
    jwt_secret_key: str
    jwt_algorithm: str = "HS256"

    access_token_expire_minutes: int = 60
    refresh_token_expire_days: int = 7

    # API Keys
    groq_api_key: str | None = None

    # App
    app_env: str = "development"
    app_url: str = "http://localhost:8001"

    @property
    def sqlalchemy_database_url(self) -> str:
        """
        Convertit l'URL asyncpg pour SQLAlchemy async.
        """
        return self.database_url

    class Config:
        env_file = ".env"
        case_sensitive = False


@lru_cache
def get_settings():
    return Settings()