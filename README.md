# Hytale Server Custom Docker

Este repositório contém a configuração Docker para rodar um servidor customizado de Hytale.

## Pré-requisitos

- Docker e Docker Compose instalados.
- Arquivo `hytale-downloader.zip` (necessário para a primeira inicialização).

## Estrutura de Arquivos

- `Dockerfile`: Configura a imagem base com Java 25.
- `docker-compose.yml`: Define o serviço, portas e volumes.
- `start.sh`: Script de inicialização que gerencia o download e execução do servidor.
- `data/`: Pasta de volume para persistência de dados.

## Como Fazer o Deploy

1. **Clone este repositório:**
   ```bash
   git clone <URL_DO_REPOSITORIO>
   cd hytale-server
   ```

2. **Prepare os arquivos necessários:**
   Coloque o arquivo `hytale-downloader.zip` dentro da pasta `data/`.

3. **Construa e suba o servidor:**
   ```bash
   docker-compose up -d --build
   ```

4. **Acesse o console (opcional):**
   ```bash
   docker attach hytale_server
   ```
   *(Pressione `Ctrl + P` seguido de `Ctrl + Q` para sair sem parar o servidor)*

5. **Portas:**
   O servidor utiliza a porta `5520/udp`. Certifique-se de que ela está aberta no seu firewall.

## Imagem Docker Hub

A imagem deste servidor também está disponível no Docker Hub:
[yanbenedini/hytale-server-custom:1.0.0](https://hub.docker.com/r/yanbenedini/hytale-server-custom)
