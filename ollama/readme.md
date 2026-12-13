Runs [Ollama](https://ollama.com/) with the [granite4.1:8b](https://ollama.com/library/granite4.1:8b) model
(~5.3 GB, Q4_K_M).

Run `docker compose up -d` to start ollama. On first start the model is downloaded into the volume
`D:/dockerFs/ollama` (adjust path in [docker-compose.yml](./docker-compose.yml) if required).
Follow the progress with `docker logs -f ollama`.

Further models can be added to `OLLAMA_MODELS_TO_PULL` (separated by blank).

## Usage

Interactive chat:

```shell
docker exec -it ollama ollama run granite4.1:8b
```

REST API:

```shell
curl http://localhost:11434/api/generate -d '{"model": "granite4.1:8b", "prompt": "Why is the sky blue?", "stream": false}'
```

## GPU

Without GPU the model runs on CPU (slow, ~8 GB RAM recommended). For NVIDIA GPUs install the
[NVIDIA Container Toolkit](https://docs.nvidia.com/datacenter/cloud-native/container-toolkit/install-guide.html)
(on Windows: Docker Desktop with WSL2 backend) and uncomment the `deploy` section in the compose file.
