#!/bin/sh

echo "Ejecutando migraciones..."
pnpm db:setup

echo "Iniciando la aplicación..."
pnpm start:prod
