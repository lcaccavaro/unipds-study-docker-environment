# UniPDS - Study Docker Environment

Ambiente Docker com Ubuntu, Node.js 22 LTS, NVM, Python, TensorFlow.js e Git.

## Executar

```bash
docker compose up --build -d
```

## Entrar no container

```bash
docker compose exec unipds-study bash
```

## Testar versões
```bash
node -v
npm -v
python3 --version
git --version
npm list -g @tensorflow/tfjs-node
```

-------------

## Instalar no Docker Desktop do Windows
1. Instalar Docker Desktop
    Baixe em: https://www.docker.com/products/docker-desktop/

2. Abrir o PowerShell

3. Baixar a imagem
```bash
docker pull lcaccavaro/unipds-study-docker-environment:latest
```

4. Criar uma pasta de trabalho
```bash
mkdir C:\workspace
cd C:\workspace
```

5. Executar o container
```bash
docker run -it --name unipds-study-environment -v C:\workspace:/workspace lcaccavaro/unipds-study-docker-environment:latest
```

-------------

## Comandos Úteis no Windows
1. Iniciar container existente
```bash
docker start -ai unipds-study-environment
```
2. Listar containers
```bash
docker ps -a
```
3. Remover container
```bash
docker rm -f study-environment
```

------------

## 🧑‍💻 VS Code + Docker
1. Instalar o VS Code

    https://code.visualstudio.com/

2. Instalar Extensão

    Instale a extensão:

    Dev Containers (Microsoft) Marketplace: https://marketplace.visualstudio.com/items?itemName=ms-vscode-remote.remote-containers

3. Abrir a pasta do projeto

    No VS Code:
    -    File → Open Folder
    -    Selecione C:\workspace

4. Conectar ao Container
    - Pressione:
        - Ctrl + Shift + P
    - Digite:
        - Dev Containers: Attach to Running Container
    - Selecione:
        - unipds-study-environment

5. Trabalhar normalmente
    - Agora o terminal, extensões e execução estarão dentro do container.
