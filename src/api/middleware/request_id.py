"""Request ID middleware - Exercise 3 (starting point).

TODO Exercise 3: give every request an ID and propagate it.
- Generate an ID (or reuse the incoming X-Request-ID header).
- Store it in a contextvars.ContextVar so that log records can read it.
- Return it in the X-Request-ID response header.
- Register the middleware in config/app.py.
See docs/EXAM.md, Exercise 3.
"""

from contextvars import ContextVar

from fastapi import Request
import uuid
import logging

logger = logging.getLogger(__name__)



request_id_var: ContextVar[str] = ContextVar("request_id", default="-")


async def request_id_middleware(request: Request, call_next):
    # TODO Exercise 3: set request_id_var, call the next handler, add the X-Request-ID header
    #return await call_next(request)
    #Generate an ID (or reuse the incoming X-Request-ID header).
    incoming_id = (request.headers.get("X-Request-ID") or "").strip()
    request_id = incoming_id or str(uuid.uuid4())

    # Store the ID in a contextvars.ContextVar so that log records can read it.
    token = request_id_var.set(request_id)

    try:
        response = await call_next(request)

        #  Return the ID in the X-Request-ID response header.
        response.headers["X-Request-ID"] = request_id
        #Emits a log so that the request_vars correlates with the header.
        logger.info(
            "%s %s -> %s",
            request.method,
            request.url.path,
            response.status_code,
        )
        return response
    finally:
        # Restore the previous context, including when an exception occurs.
        request_id_var.reset(token)
