# Exo.3 : les fichiers à compléter

| Fichier | Étape | Ce qu'il faut faire |
|---|---|---|
| `Dockerfile` | 1 | Compléter les TODO, puis `docker build -t fablab-api:1.1.0 .` |
| `.dockerignore` | 2 | À créer : `target/`, `.git/`, `.github/`, `.idea/`, `*.iml`, `.env`, `compose.yaml`, `k8s/` |
| `compose.yaml` | 3 | Compléter les TODO, puis `docker compose up -d --build` |
| `aides/job-image.yml` | 4 | Recopier le job à la fin de `.github/workflows/ci.yml` |
| `k8s/deployment.yaml`, `k8s/service.yaml` | seconde partie | Compléter les TODO, puis `kubectl apply -f k8s/` |

Vérifier l'image sans base : `docker run --rm -p 8080:8080 -e SPRING_PROFILES_ACTIVE=h2 fablab-api:1.1.0`
puis `curl localhost:8080/api/materiels`.
