# Plan Técnico: Landing Comercial Nodus (`nodusapp.com.ar`)

## 1. Arquitectura de Frontend
- **Stack:** HTML5 semántico (`web/index.html`), CSS3 puro con tokens propios (`web/css/styles.css`) y JavaScript vanilla (`web/js/main.js`), sin paso de build obligatorio.
- **Tipografía e Íconos:** Google Fonts (`Plus Jakarta Sans` + `Inter`) e íconos SVG inline con `aria-hidden="true"`.
- **Cotización USD → ARS:** consulta en vivo a `https://dolarapi.com/v1/dolares/oficial` (`venta`) con `AbortController` (timeout 4 s) y fallback configurable en `NODUS_CONFIG.fallbackUsdRate`. Actualiza dinámicamente todos los `[data-usd-amount]` y la leyenda discreta `#rateStatusText`.
- **Enlaces WhatsApp:** generados dinámicamente por `hydrateWhatsAppLinks()` desde `NODUS_CONFIG.whatsappNumber` para demos y cada plan mensual.

## 2. Arquitectura de Despliegue (Droplet `68.183.126.230`)
- El sitio estático corre bajo Nginx en el servidor DigitalOcean compartido, completamente aislado mediante un archivo de virtual host propio:
  - Código en servidor: `/root/NodusAppWeb/web` (montado en `/usr/share/nginx/nodus:ro`).
  - Configuración activa: `/root/NodusAppWeb/nginx/nodusapp.conf` (incluida desde `/etc/nginx/nodus-enabled/*.conf`).
- **Emisión SSL (Let's Encrypt):**
  1. Fase HTTP temporal (`deploy/nginx-nodusapp-http.conf`) exponiendo `/.well-known/acme-challenge/` para `nodusapp.com.ar` y `www.nodusapp.com.ar`.
  2. Ejecución de `certbot certonly --webroot -w /root/NodusAppWeb/web -d nodusapp.com.ar -d www.nodusapp.com.ar`.
  3. Activación definitiva de `deploy/nginx-nodusapp-ssl.conf` (HTTP → HTTPS 301, TLS 1.2/1.3, `http2 off`, headers `no-cache` en HTML/JS).
- **Automatización:** `scripts/deploy.ps1` automatiza push a GitHub, transferencia segura vía `git bundle` + `scp`, configuración HTTP/SSL y verificación healthcheck de `https://nodusapp.com.ar`.
