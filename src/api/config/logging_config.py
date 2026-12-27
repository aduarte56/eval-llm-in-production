"""Basic logging setup for the student branch.

This file exists so the application can start and students can iterate on
Exercise 3. The implementation is intentionally minimal and not structured.
 Configure JSON logging in src/api/config/logging_config.py (starting point provided): 
    one JSON object per line with at least timestamp, level, message, request_id.
"""
#importing neccesary libraries
import logging
import os
import json
from datetime import datetime, timezone

#importing the request ID
from middleware.request_id import request_id_var

#Setting the format of each JSON line.
class JSONFormatting(logging.Formatter):
    """Format log messages as JSON lines with timestamp, level, message and request_id."""
    #Adding the required attributes
    def format(self, record):
        """Configures the format of the logs"""
        log_line = {
            "timestamp": datetime.fromtimestamp(
                record.created, tz=timezone.utc
            ).isoformat(),
            "level": record.levelname,
            "message": record.getMessage(),
            "request_id": request_id_var.get(),
        }

        return json.dumps(log_line)



def setup_logging() -> None:
    """Configuring JSON logging for local development."""
    #Defines levels
    level_name = os.getenv("LOG_LEVEL", "INFO").upper()
    level = getattr(logging, level_name, logging.INFO)

    #creates a formatting object
    json_formatting = logging.StreamHandler()
    json_formatting.setFormatter(JSONFormatting())

    #gives the logs the required formatting. 
    logging.basicConfig(
        level=level,
        handlers=[json_formatting],
        #format="%(asctime)s %(levelname)s %(name)s %(message)s",
        force=True,
    )

