FROM python:3.10-slim

RUN useradd -m -u 1000 user
ENV HOME=/home/user \
    PATH=/home/user/.local/bin:$PATH \
    PYTHONUNBUFFERED=1 \
    PORT=10000

WORKDIR /home/user/app

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    libgl1 \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    && rm -rf /var/lib/apt/lists/*

COPY --chown=user:user requirements.txt .
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir torch torchvision --index-url https://download.pytorch.org/whl/cpu && \
    pip install --no-cache-dir -r requirements.txt

COPY --chown=user:user . .
RUN chmod -R 777 /home/user/app

USER user

EXPOSE 10000 8000 7860

CMD ["sh", "-c", "if [ \"$APP_TYPE\" = 'streamlit' ]; then streamlit run app.py --server.port=${PORT:-7860} --server.address=0.0.0.0; else uvicorn backend.main:app --host 0.0.0.0 --port ${PORT:-10000}; fi"]
