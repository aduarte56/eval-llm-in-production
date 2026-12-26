"""Minimal environment checks for the student branch.

This module keeps startup usable without giving away the Exercise 1 solution.
It only emits warnings for obviously unsafe values instead of failing fast.

TODO Exercise 1: fail fast instead of warning (missing secret, default value,
fewer than 32 characters). See docs/EXAM.md, Exercise 1.
"""

import logging

# config.settings import JWT_SECRET_KEY

logger = logging.getLogger(__name__)

INSECURE_DEFAULTS = {
    "your-secret-key-change-in-production",
    "secret",
    "changeme",
    "",
}

def validate_environment_on_startup(jwt_secret_key: str | None) -> None:
    """Fail fast on obviously unsafe configuration values."""
    #if JWT_SECRET_KEY in INSECURE_DEFAULTS:
     #   logger.warning(
      #      "JWT_SECRET_KEY is using an insecure placeholder value. "
       #     "Exercise 1 expects students to replace this with proper validation."
        #)

    secret = jwt_secret_key if jwt_secret_key is not None else os.getenv("JWT_SECRET_KEY")
    validate_jwt_secret(secret)

    raw_cors = os.getenv("CORS_ORIGINS", "")
    if "*" in raw_cors:
        raise ValueError("CORS_ORIGINS must not contain wildcard '*'.")

    logger.info("Environment configuration validated.")
