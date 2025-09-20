FROM node:22-slim

WORKDIR /usr/src/app

RUN apt-get update && \
  apt-get install -y \
  ca-certificates \
  --no-install-recommends && \
  rm -rf /var/lib/apt/lists/*

COPY package*.json ./

RUN npm i
RUN npm ci

COPY . .

RUN npm install -g @shopify/cli

EXPOSE 3000

CMD ["shopify", "hydrogen", "dev", "--codegen", "--host"]