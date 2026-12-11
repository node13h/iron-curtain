FROM dhi.io/python:3.15-dev@sha256:a67a78d6d5092599ef74f5aae60754a7478e1934eb78864ba2f957eb66071dca AS build-stage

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
