FROM python:3.11-slim-bullseye

# Установка системных зависимостей
RUN apt-get update && apt-get install -y \
    gcc \
    g++ \
    git \
    libgl1 \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# Установка Python библиотек
RUN pip install --no-cache-dir \
    transformers \
    torch \
    torchvision \
    pillow \
    opencv-python \
    matplotlib

# Создание рабочей директории
WORKDIR /app

# Копирование кода приложения (опционально)
COPY . .

# Команда по умолчанию
CMD ["python",  "test.py"]