# 1. Usar a imagem base do Python recomendada
FROM python:3.11-slim

# 2. Definir o diretório de trabalho dentro do contêiner
WORKDIR /app

# 3. Copiar o arquivo de dependências e instalar
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copiar todo o resto do código do backend para o contêiner
COPY . .

# 5. Expor a porta que o Uvicorn usará
EXPOSE 8000