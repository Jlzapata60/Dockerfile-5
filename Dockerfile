FROM python:3.11-slim

# Crear grupo y usuario
RUN groupadd -r appgroup && \
    useradd -r -g appgroup appuser

# Crear directorio de trabajo
WORKDIR /app

# Copiar archivosFROM nginx:alpine

RUN addgroup -S appgroup && \
    adduser -S appuser -G appgroup

COPY index.html /usr/share/nginx/html/

RUN chown -R appuser:appgroup /usr/share/nginx/html

USER appuser

EXPOSE 8080
