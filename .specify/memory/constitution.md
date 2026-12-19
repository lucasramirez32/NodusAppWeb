# Constitución de NodusAppWeb (Nexo Andino S.A.S.)

**Fecha de ratificación:** 17 de diciembre de 2026  
**Dominio oficial:** `https://nodusapp.com.ar`  
**Operador:** Nexo Andino S.A.S.

---

## 1. Propósito
Posicionar a **Nodus** como la plataforma SaaS de referencia en Argentina para la gestión integral de ONGs y Clubes Cannábicos (bajo el marco de la **Ley 27.350 / REPROCANN** y protección de datos de salud **Ley 25.326**), comunicando la propuesta de valor de forma clara, humana y transparente para comisiones directivas y directores médicos.

---

## 2. Principios No Negociables

### I. Claridad Comercial y Honestidad Técnica
- Toda promesa publicada en `web/` debe coincidir al 100% con lo que entrega el producto en producción.
- El tarifario público se expresa en **USD** (Setup estándar **USD 530** con opción 50/50; abonos mensuales **USD 60 / USD 100 / USD 155** según escala y nivel de acompañamiento; valores finales con facturación oficial de Nexo Andino S.A.S.) con referencia estimada en **ARS al dólar oficial vendedor del día** y leyenda aclaratoria discreta.
- Toda modificación de precios o condiciones comerciales debe reflejarse de manera consistente en `web/index.html`, `docs/comercial/MODELO_COMERCIAL_SAAS.md` y `docs/comercial/PROPUESTA_Y_ACUERDO_CLIENTE.md`.

### II. Aislamiento de Marca y Propiedad Intelectual
- **Nodus** mantiene una identidad visual clara, luminosa e institucional, completamente separada de cualquiera de las organizaciones civiles clientes.
- El repositorio `NodusAppWeb` contiene exclusivamente el sitio comercial, documentación comercial y configuración de su servidor web; nunca incluye datos personales de socios ni lógica de negocio de clientes.

### III. Arquitectura Liviana y Cero Dependencias Innecesarias
- La landing en `web/` se mantiene en **HTML5 + CSS3 + JavaScript vanilla** sin pasos de compilación obligatorios, optimizada para carga rápida en conexiones móviles.
- Toda configuración editable frecuente (teléfono, email, fallback del dólar oficial, endpoints) reside centralizada en `NODUS_CONFIG` dentro de `web/js/main.js`.

### IV. Accesibilidad y Mobile-First
- Todo bloque nuevo debe validar legibilidad y usabilidad en `375px`, `768px`, `1024px` y `1440px`.
- Contraste mínimo `4.5:1`, navegación completa por teclado, atributos ARIA correctos en menús y acordeones, y respeto a `prefers-reduced-motion`.

### V. Gobernanza SDD y Despliegue Seguro
- Cualquier evolución funcional se especifica primero en `specs/<id>-<nombre>/`.
- Los despliegues a `nodusapp.com.ar` se ejecutan mediante `scripts/deploy.ps1` validando previamente la configuración de Nginx (`nginx -t`) antes de recargar el servicio en el servidor.
