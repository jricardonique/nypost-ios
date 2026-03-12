#!/bin/bash
SCRIPT_DIR="$(dirname "$0")"
ENV_FILE="$SCRIPT_DIR/config/.env"

# Load .env if it exists (optional for flows that don't need login)
ENV_FLAGS=""
if [[ -f "$ENV_FILE" ]]; then
  set -a
  source "$ENV_FILE"
  set +a
  ENV_FLAGS=$(grep -v '^#' "$ENV_FILE" | grep '=' | while read -r line; do
    echo "-e $line"
  done | tr '\n' ' ')
fi

mkdir -p allure-results

# Pass all variables explicitly to Maestro
eval maestro test $ENV_FLAGS --format junit --output allure-results/results.xml "$@"

allure generate allure-results --clean -o allure-report

allure open allure-report


