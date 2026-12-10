FROM python:3.15-slim-bookworm@sha256:703fe652e2a2e47adbeaad9e7513221004a80f013c7c2e01a5ddccf2854c43cc

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app
COPY pyproject.toml ./
COPY src ./src
RUN python -m pip install --no-cache-dir .

USER 10001:10001
EXPOSE 8080

CMD ["python", "-m", "uvicorn", "portal.server:app", "--host", "0.0.0.0", "--port", "8080", "--no-access-log"]
