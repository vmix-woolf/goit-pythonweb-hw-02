## FullStack Web Development HW2 — Docker + FastAPI + PostgreSQL 16

### Завдання
Контейнеризувати застосунок **FastAPI** із базою даних **Postgresql 16** за допомогою **Docker Compose v2**.  
Після запуску сторінка за адресою [http://localhost:8000](http://localhost:8000) повинна відображати повідомлення **«Welcome to FastAPI!»** після натискання кнопки **«Перевірити БД»**.

### Налаштування середовища
1. **Створіть файл `.env` у корені проєкту:**
   ```env
   POSTGRES_USER=postgres
   POSTGRES_PASSWORD=your_secret_password
   POSTGRES_DB=hw02_db
   DATABASE_URL=postgresql+psycopg2://${POSTGRES_USER}:${POSTGRES_PASSWORD}@db:5432/${POSTGRES_DB}
   ```
2. Запуск середовища:
```docker compose up --build```

3. Перевірка роботи застосунку:
- Відкрийте у браузері: 
```http://localhost:8000```
- Натисніть кнопку «Перевірити БД»

Якщо все налаштовано правильно — з’явиться зелений напис “Welcome to FastAPI!”
### Технічна інформація
- Python 3.10
- FastAPI 0.108.0
- SQLAlchemy 2.0.24 (сучасний синтаксис text() і engine.connect())
- psycopg2 2.9.9 (збирання з вихідників)
- PostgreSQL 16
- Docker Compose v2 (compose.yaml без директиви version)
- Змінні оточення зберігаються у .env, який не додається до Git

### Перевірка підключення до бази даних
```
docker exec -it hw2_app bash -lc "python - <<'PY'
from sqlalchemy import create_engine, text
import os
url = os.getenv('DATABASE_URL')
engine = create_engine(url, pool_pre_ping=True)
with engine.connect() as c:
    print('SELECT 1 ->', c.scalar(text('SELECT 1')))
PY"
```
Очікуваний результат:

```SELECT 1 -> 1```

