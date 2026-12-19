# Nodus · Sitio Web Comercial (`nodusapp.com.ar`)

Landing comercial oficial y documentación de negocio de **Nodus**, plataforma SaaS de gestión integral para ONGs y Clubes Cannábicos en Argentina (**Ley 27.350 · REPROCANN** & **Ley 25.326**), operada por **Nexo Andino S.A.S.**

---

## 📁 Estructura del Repositorio

```text
NodusAppWeb/
├── .specify/memory/constitution.md   # Principios y gobernanza del proyecto
├── AGENTS.md                         # Directrices para agentes de IA
├── specs/                            # Especificaciones SDD
│   └── 001-landing-comercial/
├── docs/comercial/                   # Modelo SaaS, propuesta 1-página y acuerdo
├── web/                              # Sitio estático listo para producción
│   ├── index.html
│   ├── css/styles.css
│   ├── js/main.js
│   ├── robots.txt
│   └── sitemap.xml
├── deploy/                           # Configuraciones Nginx (HTTP ACME + HTTPS SSL)
└── scripts/deploy.ps1                # Despliegue automatizado al Droplet (DigitalOcean)
```

---

## 👀 Previsualización Local

Podés abrir directamente [`web/index.html`](./web/index.html) en el navegador, o levantarlo con un servidor estático local:

```powershell
cd web
python -m http.server 8080
```

Luego abrir `http://localhost:8080`.

### Validación rápida de sintaxis
```powershell
node --check web/js/main.js
```

---

## ⚙️ Edición Rápida de Contacto y Cotización

Todos los datos principales de contacto y tipo de cambio de respaldo viven al inicio de [`web/js/main.js`](./web/js/main.js) dentro de `NODUS_CONFIG`:
- `whatsappNumber`: `5492613890532`
- `email`: `lucasramirez32@gmail.com`
- `fallbackUsdRate`: cotización ARS de respaldo si falla la consulta a `dolarapi.com`

---

## 🚀 Despliegue a Producción (`https://nodusapp.com.ar`)

Requisitos previos en DigitalOcean:
1. Registros DNS **A** configurados para `nodusapp.com.ar` (`@`) y `www.nodusapp.com.ar` (`www`) apuntando a `68.183.126.230`.
2. Contenedor Nginx del Droplet montando `/root/NodusAppWeb/web` y `/root/NodusAppWeb/nginx`.

### Primera vez (emisión de certificado SSL Let's Encrypt + deploy):
```powershell
powershell -ExecutionPolicy Bypass -File scripts/deploy.ps1 -SetupSsl -NonInteractive
```

### Actualizaciones posteriores:
```powershell
powershell -ExecutionPolicy Bypass -File scripts/deploy.ps1 -NonInteractive
```
