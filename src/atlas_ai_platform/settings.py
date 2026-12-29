import os
from dataclasses import dataclass


@dataclass(frozen=True)
class Settings:
    environment: str
    log_level: str


def load_settings() -> Settings:
    log_level = os.getenv("ATLAS_LOG_LEVEL", "INFO").strip().upper()
    allowed_levels = ("DEBUG", "INFO", "WARNING", "ERROR", "CRITICAL")

    if log_level not in allowed_levels:
        allowed = ", ".join(allowed_levels)
        raise ValueError(f"ATLAS_LOG_LEVEL must be one of: {allowed}")

    return Settings(
        environment=os.getenv("ATLAS_ENV", "development"),
        log_level=log_level,
    )
