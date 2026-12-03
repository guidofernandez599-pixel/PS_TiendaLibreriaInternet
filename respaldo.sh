#!/usr/bin/env bash
set -euo pipefail

# Configuración para la base de datos de Internet Librería Level Up Store
BASE="level_up_store"
USUARIO="${DB_USER:-root}"
CARPETA="respaldos"
DIAS_A_CONSERVAR=30

MYSQLDUMP="mysqldump"
if ! command -v "$MYSQLDUMP" > /dev/null 2>&1; then
  MYSQLDUMP="/c/xampp/mysql/bin/mysqldump.exe"
fi

if [[ ! -x "$MYSQLDUMP" ]] && ! command -v "$MYSQLDUMP" > /dev/null 2>&1; then
  echo "ERROR: no se encontró mysqldump ni $MYSQLDUMP." >&2
  exit 1
fi

FECHA=$(date +%Y-%m-%d-%H%M)
ARCHIVO="$CARPETA/${BASE}_${FECHA}.sql"

mkdir -p "$CARPETA"

echo "Respaldando '$BASE' en $ARCHIVO ..."

# MYSQL_PWD permite pasar contraseña en producción (export DB_PASS=...) sin escribirla en el script
if ! MYSQL_PWD="${DB_PASS:-}" "$MYSQLDUMP" -u "$USUARIO" --default-character-set=utf8mb4 --single-transaction "$BASE" > "$ARCHIVO.parcial"; then
  rm -f "$ARCHIVO.parcial"
  echo "ERROR: mysqldump falló. No se borró ningún respaldo viejo." >&2
  exit 1
fi
mv "$ARCHIVO.parcial" "$ARCHIVO"

if [[ ! -s "$ARCHIVO" ]]; then
  echo "ERROR: el respaldo salió vacío. Algo falló." >&2
  exit 1
fi

TAMANO=$(du -h "$ARCHIVO" | cut -f1)
echo "Respaldo creado: $TAMANO"

echo "Borrando respaldos de más de $DIAS_A_CONSERVAR días ..."
find "$CARPETA" -name "${BASE}_*.sql" -type f -mtime +"$DIAS_A_CONSERVAR" -delete

echo "Listo."
