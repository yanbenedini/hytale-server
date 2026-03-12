# Hytale Server Custom Docker

This repository contains the Docker configuration to run a custom Hytale server.

## Prerequisites

- Docker and Docker Compose installed.
- `hytale-downloader.zip` file (required for the first initialization).

## File Structure

- `Dockerfile`: Configures the base image with Java 25.
- `docker-compose.yml`: Defines the service, ports, and volumes.
- `start.sh`: Initialization script that manages the download and execution of the server.
- `data/`: Volume folder for data persistence.

## How to Deploy

1. **Clone this repository:**
   ```bash
   git clone https://github.com/yanbenedini/hytale-server.git
   cd hytale-server
   ```

2. **Prepare the necessary files:**
   Place the `hytale-downloader.zip` file inside the `data/` folder.

3. **Build and start the server:**
   ```bash
   docker-compose up -d --build
   ```

4. **Access the console (optional):**
   ```bash
   docker attach hytale_server
   ```
   *(Press `Ctrl + P` followed by `Ctrl + Q` to exit without stopping the server)*

5. **Ports:**
   The server uses port `5520/udp`. Make sure it is open in your firewall.

## Docker Hub Image

The image for this server is also available on Docker Hub:
[yanbenedini/hytale-server-custom:1.0.0](https://hub.docker.com/r/yanbenedini/hytale-server-custom)
