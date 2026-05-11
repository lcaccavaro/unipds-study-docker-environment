FROM ubuntu:24.04

ENV DEBIAN_FRONTEND=noninteractive
ENV NVM_DIR=/root/.nvm
ENV NODE_VERSION=22
ENV TENSORFLOW=@tensorflow/tfjs-node@4.22.0

# Instala dependências do sistema
RUN apt-get update && apt-get install -y \
    curl \
    wget \
    git \
    vim \
    build-essential \
    python3 \
    python3-pip \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Instala NVM
RUN curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.40.3/install.sh | bash

# Instala Node.js 22 via NVM
RUN bash -c "source $NVM_DIR/nvm.sh && \
    nvm install $NODE_VERSION && \
    nvm alias default $NODE_VERSION && \
    nvm use default"

# Adiciona Node ao PATH
ENV PATH=$NVM_DIR/versions/node/v22.*/bin:$PATH

# Instala TensorFlow para Node.js
RUN bash -c "source $NVM_DIR/nvm.sh && \
    nvm use default && \
    npm install -g ${TENSORFLOW}"

WORKDIR /workspace

CMD ["bash"]