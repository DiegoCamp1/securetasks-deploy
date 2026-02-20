# SecureTasks Deploy (Production-like)

Repositorio de despliegue y documentación de **SecureTasks** en un entorno “production-like” sin Docker (Fase 1), usando:

- **GCP** (Compute Engine VM)
- **Nginx** (frontend + reverse proxy)
- **FastAPI** (Gunicorn/Uvicorn + systemd)
- **PostgreSQL** (local/privado)
- **Cloudflare Tunnel** (sin abrir 80/443 al público + TLS)

## Arquitectura (Fase 1)
Usuario → Cloudflare (TLS) → Cloudflare Tunnel → Nginx (VM) → `/api` → FastAPI (localhost) → PostgreSQL (localhost)

## Estado
✅ Fase 1 completada (single VM).  
🟦 Fase 2 planificada: separar DB a VM privada.

## Contenido del repo
- `deploy/nginx/securetasks.conf` — vhost Nginx (frontend + `/api`)
- `deploy/systemd/securetasks-api.service` — servicio systemd backend
- `deploy/cloudflare/config.yml.example` — plantilla tunnel config
- `docs/` — guía de despliegue y checklists
- `scripts/` — verificación y estado

## Verificación rápida (en la VM)
```bash
./scripts/verify.sh
Docs

Fase 1: docs/01-fase1-single-vm.md

Cloudflare Tunnel: docs/03-cloudflare-tunnel.md
