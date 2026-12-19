# NodusAppWeb · Directrices para Agentes de IA (AGENTS.md)

Este repositorio contiene el sitio web comercial, la gobernanza SDD, la documentación comercial y la configuración de despliegue de **Nodus** (`https://nodusapp.com.ar`), operado por **Nexo Andino S.A.S.**

---

## 🏛️ Gobernanza y Constitución
Antes de diseñar o implementar cambios, consultá obligatoriamente la **Constitución de NodusAppWeb** en:
[`.specify/memory/constitution.md`](./.specify/memory/constitution.md)

### Principios Fundamentales No Negociables:
1. **Spec-Driven Development (SDD):** Toda nueva funcionalidad, cambio relevante de oferta o rediseño debe originarse en `specs/<id>-<nombre>/` con `spec.md`, `plan.md` y `tasks.md`.
2. **Separación Total de Identidad respecto de Clientes:**
   - **Nodus** es la marca propia de software operada y facturada por **Nexo Andino S.A.S.** (`https://nodusapp.com.ar`).
   - Prohibido incluir marcas, mascotas, logotipos o activos visuales exclusivos de ONGs clientes dentro de este repositorio comercial.
3. **Política de Comunicaciones Seguras y Transparencia Comercial:**
   - La oferta pública de **Nodus** garantiza correo institucional automático y atajos en 1 clic hacia el WhatsApp Business de cada ONG (sin riesgo de bloqueos de línea), además de integración opcional con API oficial de WhatsApp Business si el cliente ya cuenta con ella.
   - **Nunca** prometer automatizaciones no oficiales por QR ni capacidades que comprometan la línea de un cliente.
   - Dejar explícito el alcance de la implementación inicial estándar (**USD 530**, valor final con facturación oficial de Nexo Andino S.A.S., sobre la plantilla base con logo, colores, textos y reglamento del cliente; diseños a medida aparte).
4. **Mobile-First & Accesibilidad (WCAG AA):**
   - Diseño responsivo concebido desde `375px` hacia arriba, contraste mínimo `4.5:1`, touch targets mínimos de `44px`, `:focus-visible` nítido y soporte para `prefers-reduced-motion`.
   - Prohibido usar emojis como íconos de interfaz (usar SVG inline minimalistas).
5. **Despliegue en DigitalOcean (`68.183.126.230`):**
   - La landing estática (`web/`) se sirve desde un virtual host Nginx independiente (`/root/NodusAppWeb/nginx/nodusapp.conf`) sin interferir con otras aplicaciones del servidor.
   - Ejecutar los despliegues mediante un único comando no interactivo:
     ```powershell
     powershell -ExecutionPolicy Bypass -File scripts/deploy.ps1 -NonInteractive
     ```

---

## 📞 Datos Oficiales de Contacto Comercial
- **Marca:** Nodus
- **Operador / Facturación:** Nexo Andino S.A.S.
- **Dominio:** `https://nodusapp.com.ar`
- **WhatsApp Comercial:** `+54 9 261 389-0532` (`5492613890532`)
- **Email de Contacto:** `lucasramirez32@gmail.com`
