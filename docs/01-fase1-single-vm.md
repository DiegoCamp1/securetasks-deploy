# Fase 1 — Single VM (GCP) Production-like (sin Docker)

## Objetivo
Desplegar SecureTasks en una sola VM:
- Nginx sirve el frontend (React build)
- Nginx reverse proxy `/api` hacia FastAPI (Gunicorn) en `127.0.0.1:8000`
- PostgreSQL local en `127.0.0.1:5432`
- Publicación sin abrir 80/443: Cloudflare Tunnel
- SSH restringido + hardening básico

## Componentes
- GCP VM: `app-vm` (Ubuntu 22.04)
- Backend: FastAPI + Gunicorn/Uvicorn worker (systemd: `securetasks-api`)
- Frontend: React/Vite build servido por Nginx
- DB: PostgreSQL local (solo localhost)
- Edge: Cloudflare Tunnel + TLS (Full Strict)

## Puertos esperados (en la VM)
- 22/tcp: SSH (restringido en GCP firewall a tu IP)
- 80/tcp: Nginx (no público, accesible por tunnel)
- 8000/tcp: solo 127.0.0.1 (backend)
- 5432/tcp: solo 127.0.0.1 (postgres)

## Validaciones rápidas
En la VM:
- `curl -s http://127.0.0.1/api/v1/health`
- `curl -s http://127.0.0.1/api/v1/ready`
En público:
- `https://app.diego-campos-proyectos.work`
- `https://app.diego-campos-proyectos.work/api/v1/health`
