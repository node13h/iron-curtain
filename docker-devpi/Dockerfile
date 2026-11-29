FROM dhi.io/python:3.15-dev@sha256:f1e7def2527bba3205749c11b13b401c5ec2e0bd3ef91f71be380c0e64a95ae0 AS build-stage

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PATH="/app/venv/bin:$PATH"

WORKDIR /app

COPY requirements.txt /tmp/requirements.txt

RUN python -m venv /app/venv \
    && pip install --no-cache-dir --requirement /tmp/requirements.txt

FROM dhi.io/python:3.15@sha256:e8b42dfa624fca10140536ae2244c711c772f8fd03ee2f860bfb482299a05f1d AS runtime-stage

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PATH="/app/venv/bin:$PATH"

WORKDIR /app

COPY --from=build-stage /app/venv /app/venv
COPY --chmod=0755 docker-entrypoint.py /docker-entrypoint.py

VOLUME ["/data"]

EXPOSE 3141

ENTRYPOINT ["python3", "/docker-entrypoint.py"]

CMD []
