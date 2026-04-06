FROM python:3.11-slim

# Робоча папка
WORKDIR /app

# Оновлюємо інструменти
RUN pip install --upgrade pip

# Копіюємо список бібліотек
COPY requirements.txt .

# Встановлюємо бібліотеки напряму
RUN pip install --no-cache-dir -r requirements.txt

# Копіюємо весь код проекту (main.py та інше)
COPY . .

# Команда запуску
CMD ["uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000", "--reload"]