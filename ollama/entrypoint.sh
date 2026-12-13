#!/bin/sh
# Starts the ollama server and pulls the configured models if not yet present.
set -e

ollama serve &
SERVER_PID=$!

# wait until server is ready
until ollama list >/dev/null 2>&1; do
  sleep 1
done

for model in ${OLLAMA_MODELS_TO_PULL}; do
  if ollama list | awk 'NR>1 {print $1}' | grep -qx "${model}"; then
    echo "Model ${model} already present"
  else
    echo "Pulling model ${model} ..."
    ollama pull "${model}"
  fi
done

wait ${SERVER_PID}
