import os
from pathlib import Path
from typing import Annotated
from pydantic import BaseSettings, PostgresDsn, EmailStr, AnyUrl, Field, BeforeValidator
from pydantic_settings import SettingsConfigDict

def parse_cors(v: str | list[str]) -> list[str]:
    if isinstance(v, str):
        return [i.strip() for i in v.split(",")]
    elif isinstance(v, list):
        return v
    raise ValueError("Invalid CORS value")

class Settings(BaseSettings):
    # -------------------------
    # 基本設定
    # -------------------------
    model_config = SettingsConfigDict(
        env_file=Path(__file__).resolve().parents[2] / ".env",
        env_ignore_empty=True,
        extra="ignore"
    )

    API_V1_STR: str = "/api"
    PROJECT_NAME: str = "Personal Portfolio"
    ENVIRONMENT: str = "local"  # local / production

    # -------------------------
    # CORS
    # -------------------------
    FRONTEND_HOST: str = "http://localhost:3000"
    BACKEND_CORS_ORIGINS: Annotated[list[AnyUrl] | str, BeforeValidator(parse_cors)] = []

    @property
    def all_cors_origins(self) -> list[str]:
        return [str(origin).rstrip("/") for origin in self.BACKEND_CORS_ORIGINS] + [self.FRONTEND_HOST]

    # -------------------------
    # Users table
    # -------------------------
    USERS_TABLE: str = "app.km_user"

    # -------------------------
    # 上傳檔案資料夾
    # -------------------------
    UPLOAD_GALLERY_DIR: str = "app/static/gallery"
    UPLOAD_CASES_DIR: str = "app/static/case_studies"
    UPLOAD_MISC_DIR: str = "app/static/misc"

    def create_dirs(self):
        for path in [self.UPLOAD_GALLERY_DIR, self.UPLOAD_CASES_DIR, self.UPLOAD_MISC_DIR]:
            os.makedirs(path, exist_ok=True)

    # -------------------------
    # PostgreSQL
    # -------------------------
    POSTGRES_USER: str
    POSTGRES_PASSWORD: str
    POSTGRES_DB: str
    POSTGRES_HOST: str = "localhost"
    POSTGRES_PORT: int = 5432

    @property
    def SQLALCHEMY_DATABASE_URI(self) -> PostgresDsn:
        return PostgresDsn.build(
            scheme="postgresql+psycopg",
            user=self.POSTGRES_USER,
            password=self.POSTGRES_PASSWORD,
            host=self.POSTGRES_HOST,
            port=str(self.POSTGRES_PORT),
            path=f"/{self.POSTGRES_DB}",
        )

    # -------------------------
    # Email 設定（Resend 或 SMTP）
    # -------------------------
    SMTP_HOST: str | None = None
    SMTP_PORT: int = 587
    SMTP_USER: str | None = None
    SMTP_PASSWORD: str | None = None
    EMAILS_FROM_EMAIL: EmailStr | None = None
    EMAILS_FROM_NAME: str | None = None
    EMAIL_API_KEY: str | None = None

    @property
    def emails_enabled(self) -> bool:
        return bool(self.EMAIL_API_KEY or (self.SMTP_HOST and self.EMAILS_FROM_EMAIL))

settings = Settings()
settings.create_dirs()
