FROM ubuntu:latest

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    poppler-utils \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copia o script para dentro do container e dá permissão de execução
COPY merge.sh /usr/local/bin/merge.sh
RUN chmod +x /usr/local/bin/merge.sh

# O container agora executa o script por padrão ao iniciar
ENTRYPOINT ["/usr/local/bin/merge.sh"]
