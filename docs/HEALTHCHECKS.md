# Health Checks

Minimum:

- curl http://localhost:8000/v1/models
- curl http://localhost:8001/v1/models

Smoke:

- POST /v1/chat/completions with stream=false returns a response.
