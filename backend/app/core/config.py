import os

from pydantic_settings import BaseSettings
from functools import lru_cache


class Settings(BaseSettings):
    # ENV
    app_env: str = "development"

    # DATABASE
    database_url: str | None = None

    # JWT
    secret_key: str = "super-secret-key"
    algorithm: str = "HS256"
    access_token_expire_minutes: int = 60 * 24

    @property
    def sqlalchemy_database_url(self) -> str:
        """
        Railway fournit DATABASE_URL.
        On convertit postgres:// -> postgresql+asyncpg://
        """
        url = self.database_url or os.getenv("DATABASE_URL")

        if not url:
            raise ValueError("DATABASE_URL is not set")

        if url.startswith("postgres://"):
            url = url.replace(
                "postgres://",
                "postgresql+asyncpg://",
                1,
            )

        elif url.startswith("postgresql://"):
            url = url.replace(
                "postgresql://",
                "postgresql+asyncpg://",
                1,
            )

        return url

    class Config:
        env_file = ".env"
        extra = "ignore"


@lru_cache
def get_settings() -> Settings:
    return Settings()