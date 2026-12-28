# Implementation Notes
The following document describes my solution for every question of the exam. 

## Exercise 1 - Secure Configuration (30 pts)
- **Problem:** `src/api/config/settings.py` previously relied on hardcoded defaults, a trivial `JWT_SECRET_KEY` and `CORS_ORIGINS = ["*"]`. It also did not have startup validation, which meant that anyone could forge an admin token. 
- **Solution:**
  - Moved settings in `src/api/config/settings.py` to `pydantic-settings`.This new setting reads from the environment, instead of taking hard coded values. 
  - Added `@field_validator("JWT_SECRET_KEY")` to reject missing/empty values, trivial or common secrets and keys shorter than 32 characters. If insecure values are used, then importing `config.settings` fails fast.
  - Added `@field_validator("CORS_ORIGINS", mode="before")` to parse JSON lists or comma-separated strings into explicit origins and to block `"*"` from being used in the app.
  - Updated `main.py` with `os.getenv(...)` lookups where environment values are validated at startup.
  - Checklist:
    - [x] `BaseSettings` environment-backed configuration
    - [x] Fail-fast `JWT_SECRET_KEY` validation
    - [x] Explicit `CORS_ORIGINS` without `["*"]`
    - [x] `validate_environment_on_startup` in `src/api/config/env_validator.py` wired at startup
    - [x] Keep `.env.example` updated with all required variables. My values are saved on the .env which is in .gitignore and .Dockerignore.
- **Verification:**
  ```bash
  docker compose up -d --build api
  bash scripts/check_exercise.sh 1
  ```


## Exercise 2 - Error Handling and Retry (35 pts)
- **Problem:** `src/api/routers/llm.py` previously caught errors in a generic way printing `{"detail": "Failed to generate response"}`. It also failed to retry transient errors or create a trail in the logs.
- **Solution:**
  - Updated the `src/api/utils/retry.py`, checking the status codes for which there can be a retry and those that not : 400's. It logs `Attempt %d/%d failed: %s. Retrying in %.1fs`, as required. 
  - Updated `src/api/routers/llm.py` to use the`call_with_retry` function with `incident_id`, error mapping and structured log format (`error_type`, `message`, `incident_id`, `timestamp`).
  - Added `jq` to the container image (`Dockerfile`). So that exercise 2 and 3 can run. 
  - Checklist:
    - [x] Typed error handling 
    - [x] Structured error responses with error type, message, `incident_id`, and `timestamp`
    - [x] Retry transient errors.
    - [x] Log each attempt with `Attempt %d/%d failed: %s. Retrying in %.1fs`
    - [x] MLflow tracing failures logged with `logger.warning`
- **Verification:**
  ```bash
  docker compose up -d --build api
  bash scripts/check_exercise.sh 2
  ```

## Exercise 3 - Structured Logging (35 pts)
- **Problem:** Print-based logs did not allow for JSON parsing. There was no way to know which user did the request.
- **Solution:**
  - Configured `JSONFormatting` in `src/api/config/logging_config.py` to create one JSON line per record with `timestamp`, `level`, `message`, and `request_id`.
  - Implemented `src/api/middleware/request_id.py` to reuse or generate a UUID `X-Request-ID`, bind it for the request, set the response header, and emit an info log. 
  - Updated `src/api/config/app.py` to register `request_id_middleware` inside `create_app()`.
  - Replaced `print()` with `logger.debug`/`info`/`warning`/`error`, and log MLflow tracking failures via `logger.warning`.
  - Checklist:
    - [x] JSON log formatter class with `timestamp`, `level`, `message`, `request_id`
    - [x] `request_id_middleware` sets `ContextVar` and returns `X-Request-ID`
    - [x] Replace remaining `print()` calls with `logger.debug/info/warning/error()` 
    - [x] Added the `request_id` to every JSON log.
- **Verification:**
  ```bash
  docker compose up -d --build api
  bash scripts/check_exercise.sh 3
  ```


## Problem 5 - Client Timeouts, Request Size Limits & Circuit Breaker
- **Problem:** The OpenAI client in `src/api/routers/llm.py` had no timeout.
- **Solution (1 of 3 items completed):**
  - Configured the OpenAI client with explicit request and connect timeouts. 
  - Checklist:
    - [x] Configure `timeout=httpx.Timeout(30.0, connect=5.0)` on the OpenAI client
    - [ ] Reject request bodies larger than 1 MB with `413` in `src/api/middleware/request_limits.py`
    - [ ] *(Optional)* Add a circuit breaker that opens after 5 consecutive LiteLLM failures and returns `503` during cooldown
- **Verification:**
  ```bash
  docker compose up -d --build api
  bash scripts/check_exercise.sh 5
  ```