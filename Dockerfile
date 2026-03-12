# Usa a imagem oficial do Java 25 (Eclipse Temurin)
FROM eclipse-temurin:25-jdk-noble

# Instala dependências básicas
RUN apt-get update && \
    apt-get install -y unzip curl net-tools && \
    rm -rf /var/lib/apt/lists/*

# Configura diretórios
WORKDIR /data

# Copia o script de inicialização para a raiz
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Define o ponto de entrada
ENTRYPOINT ["/start.sh"]
