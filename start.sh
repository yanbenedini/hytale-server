#!/bin/bash
set -e

WORKDIR="/data"
cd $WORKDIR

# Verifica se o arquivo do servidor já existe
if [ ! -f "HytaleServer.jar" ]; then
    echo "--- HytaleServer.jar não encontrado. Iniciando instalação... ---"
    
    if [ -f "hytale-downloader.zip" ]; then
        echo "Extraindo hytale-downloader.zip..."
        unzip -o hytale-downloader.zip
        chmod +x hytale-downloader
        
        echo "Executando o downloader..."
        # O downloader pode pedir autenticação na primeira vez
        ./hytale-downloader
    else
        echo "ERRO: hytale-downloader.zip não encontrado na pasta /data!"
        echo "Por favor, coloque o arquivo zip na pasta mapeada."
        exit 1
    fi
fi

echo "--- Iniciando Servidor Hytale ---"
# Comando oficial da documentação com otimização AOT e porta 5520
exec java -Xms8G -Xmx8G -XX:AOTCache=HytaleServer.aot -jar HytaleServer.jar --assets Assets.zip --bind 0.0.0.0:5520
