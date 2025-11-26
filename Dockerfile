# Используем официальный образ Python 3.10
FROM python:3.10-slim

# Устанавливаем зависимости системы (на всякий случай)
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc \
    && rm -rf /var/lib/apt/lists/*

# Устанавливаем рабочую директорию
WORKDIR /app

# Копируем зависимости
COPY requirements.txt .

# Устанавливаем Python-пакеты
RUN pip install --no-cache-dir -r requirements.txt

# Создаем папку для данных (сохраняется между запусками на Render)
RUN mkdir -p data

# Копируем код
COPY bot.py .
COPY . .

# Запуск бота
CMD ["python", "bot.py"]
