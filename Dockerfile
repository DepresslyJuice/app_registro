FROM node:20-alpine

WORKDIR /app

# Instalar pnpm globalmente
RUN npm install -g pnpm

# Copiar archivos de dependencias
COPY package.json pnpm-lock.yaml ./

# Instalar todas las dependencias (necesarias para ts-node y migraciones)
RUN pnpm install

# Copiar todo el código fuente
COPY . .

# Construir la aplicación
RUN pnpm build

# Dar permisos de ejecución al script de inicio
RUN chmod +x start.sh

# Exponer el puerto
EXPOSE 3000

# Usar el script de inicio
CMD ["./start.sh"]
