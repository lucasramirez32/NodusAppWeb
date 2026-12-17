# Tasks: Landing Comercial Nodus (`nodusapp.com.ar`)

- [x] **T001** Definir modelo comercial SaaS Dedicado Gestionado, tarifario USD/ARS y acuerdo simple (`docs/comercial/`).
- [x] **T002** Diseñar e implementar landing mobile-first con identidad propia de **Nodus** (`web/index.html`, `web/css/styles.css`, `web/js/main.js`).
- [x] **T003** Simplificar cotización ARS a leyenda gris discreta usando dólar oficial vendedor del día.
- [x] **T004** Acotar explícitamente el alcance de la implementación inicial estándar (USD 450) vs. diseños a medida.
- [x] **T005** Ajustar oferta de comunicaciones a correo institucional automático + atajos 1-clic a WhatsApp Business + API oficial opcional.
- [x] **T006** Separar `NodusAppWeb` en repositorio independiente con constitución, `AGENTS.md`, `specs/` y SEO (`robots.txt`, `sitemap.xml`, canonical).
- [x] **T007** Crear configuraciones Nginx (`deploy/nginx-nodusapp-http.conf`, `deploy/nginx-nodusapp-ssl.conf`) y script `scripts/deploy.ps1`.
- [x] **T008** Publicar repositorio inicial en `https://github.com/lucasramirez32/NodusAppWeb.git`.
- [ ] **T009** Verificar en DigitalOcean Networking los registros **A** (`@` y `www`) de `nodusapp.com.ar` → `68.183.126.230` y actualizar montajes de Nginx en el Droplet.
- [ ] **T010** Ejecutar `powershell -ExecutionPolicy Bypass -File scripts/deploy.ps1 -SetupSsl -NonInteractive` y validar `https://nodusapp.com.ar`.
