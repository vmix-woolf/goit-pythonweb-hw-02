FROM python:3.10-slim

# Неінтерактивний режим
ENV DEBIAN_FRONTEND=noninteractive

WORKDIR /app

# Встановлюємо системні залежності для psycopg2 (компіляція з вихідників)
RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    gcc \
    libpq-dev \
    python3-dev \
    ca-certificates curl \
    && rm -rf /var/lib/apt/lists/*

# Копіюємо тільки файли залежностей спочатку — для кешу
COPY pyproject.toml poetry.lock* /app/

RUN pip install --no-cache-dir poetry

# Встановлюємо залежності без віртуального середовища (щоб працювало в Docker)
RUN poetry config virtualenvs.create false \
    && poetry install --no-interaction --no-ansi

# Копіюємо все інше
COPY . /app

# Відкриваємо порт для FastAPI
EXPOSE 8000

# Команда запуску
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
