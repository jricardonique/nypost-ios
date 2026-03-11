#!/bin/bash
set -a
source "$(dirname "$0")/config/.env"
set +a

# Dynamically build -e flags from every variable in .env
ENV_FLAGS=$(grep -v '^#' "$(dirname "$0")/config/.env" | grep '=' | while read -r line; do
  echo "-e $line"
done | tr '\n' ' ')

mkdir -p allure-results

# Pass all variables explicitly to Maestro
eval maestro test $ENV_FLAGS --format junit --output allure-results/results.xml "$@"

allure generate allure-results --clean -o allure-report

allure open allure-report


