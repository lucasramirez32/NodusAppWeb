# Plan Técnico: Planes Escalonados y Acompañamiento Operativo

**Feature:** `002-planes-escalonados`  
**Fecha:** 18 de diciembre de 2026

---

## 1. Archivos a Modificar
1. **Gobernanza SDD:**
   - `specs/002-planes-escalonados/spec.md`
   - `specs/002-planes-escalonados/plan.md`
   - `specs/002-planes-escalonados/tasks.md`
2. **Landing Comercial (`web/`):**
   - `web/index.html`:
     - Aclarar disponibilidad desde Plan Crecimiento / Plan Consolidado en `#portales`, `#como-funciona`, `#diferenciales`, ítem de Setup y `#faq-4`.
     - Insertar bloque común `.plans-common-note` entre `.setup-card` y `.pricing-grid` con SVG inline.
     - Actualizar las 3 tarjetas de `.pricing-grid` con los diferenciales reales, manteniendo `data-usd-amount`, `data-usd-suffix` y `data-wa-plan`.
     - Actualizar `.pricing-footnote` con las reglas de acompañamiento no acumulable y contratación anticipada de planes superiores.
   - `web/css/styles.css`:
     - Añadir estilos responsivos y accesibles para `.plans-common-note` antes de `.pricing-grid`.
3. **Documentación Comercial (`docs/comercial/`):**
   - `docs/comercial/MODELO_COMERCIAL_SAAS.md`: actualizar Secciones 4A y 4B (tarifario, tabla completa de 5 ejes, alcance de acompañamiento operativo 0/2/4 h y arquitectura de respaldo en DigitalOcean Spaces + Droplet dedicado).
   - `docs/comercial/PROPUESTA_Y_ACUERDO_CLIENTE.md`: actualizar Sección 1 (Propuesta Comercial), Sección 2 (Mensaje WhatsApp post-demo) y Sección 3 (Cláusulas 4 y 5 del Acuerdo SaaS).

## 2. Estrategia de Validación y Despliegue
1. Revisar `git diff` completo verificando consistencia entre landing, modelo comercial y propuesta/acuerdo, sin emojis de UI ni marcas de clientes.
2. Ejecutar despliegue no interactivo con `scripts/deploy.ps1 -NonInteractive` hacia `https://nodusapp.com.ar`.
3. Confirmar en producción con `Invoke-WebRequest` que el HTML publicado incluye la nueva matriz de planes.
