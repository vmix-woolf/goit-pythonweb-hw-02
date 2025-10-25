FROM python:3.10-slim

WORKDIR /app

COPY . /app

# Встановлюємо Poetry
RUN pip install poetry

# Встановлюємо залежності без створення віртуального середовища
RUN poetry config virtualenvs.create false \
    && poetry install --no-interaction --no-ansi

# Відкриваємо порт FastAPI
EXPOSE 8000

# Команда запуску сервера
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]
