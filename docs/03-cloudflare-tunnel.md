# Cloudflare Tunnel — Publicación sin abrir 80/443

## Instalación cloudflared
```bash
curl -fsSL https://pkg.cloudflare.com/cloudflare-main.gpg | sudo gpg --dearmor -o /usr/share/keyrings/cloudflare-main.gpg
echo "deb [signed-by=/usr/share/keyrings/cloudflare-main.gpg] https://pkg.cloudflare.com/ $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/cloudflare-main.list
sudo apt update
sudo apt install -y cloudflared
cloudflared --version
Login y creación del túnel
cloudflared tunnel login
cloudflared tunnel create securetasks
cloudflared tunnel route dns securetasks app.diego-campos-proyectos.work
Config

Copiar deploy/cloudflare/config.yml.example a /etc/cloudflared/config.yml
y colocar credenciales en /etc/cloudflared/credentials.json (permisos 600).

Servicio
sudo cloudflared service install
sudo systemctl enable --now cloudflared
sudo systemctl status cloudflared --no-pager

