from pydantic_settings import BaseSettings, SettingsConfigDict


class Settings(BaseSettings):
    app_name: str = "Radensmart API"
    app_env: str = "development"
    app_host: str = "0.0.0.0"
    app_port: int = 8000

    supabase_url: str | None = None
    supabase_service_role_key: str | None = None

    telegram_bot_token: str | None = None

    model_config = SettingsConfigDict(
        env_file=".env",
        env_file_encoding="utf-8",
        extra="ignore",
    )


settings = Settings()
