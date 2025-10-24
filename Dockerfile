# 1. Imagem base: Python 3.11 slim (leve)
FROM python:3.11-slim

# 2. Define o diretório de trabalho dentro do container
WORKDIR /app

# 3. Copia as dependências e instala
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copia o código da aplicação (app.py)
COPY app.py .

# 5. Expõe a porta que o app usa
EXPOSE 5000

# 6. Comando para iniciar a aplicação com Gunicorn (servidor de produção)
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app", "--workers", "2"]