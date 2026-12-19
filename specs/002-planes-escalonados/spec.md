# Feature Specification: Planes Escalonados y Acompañamiento Operativo (`nodusapp.com.ar`)

**Feature Branch:** `002-planes-escalonados`  
**Fecha:** 18 de diciembre de 2026  
**Estado:** En implementación

---

## 1. Propósito y Contexto
Reestructurar la oferta mensual de **Nodus** (USD 60 / USD 100 / USD 155, valores finales con facturación oficial de Nexo Andino S.A.S.) para diferenciar con claridad cada plan más allá de la cantidad de socios activos. Se elimina la ambigüedad de ofrecer idénticas prestaciones en los tres planes y se incorpora una escalera real de **usuarios de gestión/médicos**, **automatización de comunicaciones (WhatsApp Business y Asistente 24/7)**, **nivel de soporte y acompañamiento operativo mensual (0 h / 2 h / 4 h)** y **retención de backups e infraestructura dedicada**.

---

## 2. Requerimientos Funcionales

### RF-01 · Base Común Incluida en Todos los Planes
Todos los planes (**Base**, **Crecimiento** y **Consolidado**) incluyen el núcleo operativo completo de Nodus:
- Los 3 portales completos (Comisión, Director Médico y Socios).
- Vinculación REPROCANN y gestión de consentimientos.
- Historia clínica confidencial bajo marco Ley 25.326.
- Control de cupo legal de 40 g/mes y trazabilidad de lotes/genéticas.
- Credencial digital y certificados en PDF.
- Correo institucional automático y actualizaciones del sistema base.

### RF-02 · Matriz Diferenciada por Plan
| Eje | Plan Base (USD 60/mes) | Plan Crecimiento (USD 100/mes) | Plan Consolidado (USD 155/mes) |
| :--- | :--- | :--- | :--- |
| **Socios activos** | Hasta 100 socios *(para arrancar y ordenarse)* | Hasta 300 socios *(disponible también para ONGs chicas)* | Más de 300 socios *(alto volumen)* |
| **Equipo y agendas** | 1 admin · 1 Director Médico | Hasta 2 admins · hasta 2 médicos | Admins y médicos ilimitados |
| **Comunicación y asistente** | Correo institucional automático *(sin atajos WA ni Asistente 24/7)* | + Atajos 1-clic a WhatsApp Business + Asistente 24/7 personalizado | + Preparado para integración opcional con API oficial de WhatsApp Business (Meta) |
| **Soporte y acompañamiento** | Soporte técnico ante fallas por **correo** (24–48 h hábiles), sin horas mensuales | Soporte prioritario por **WhatsApp** (en el día hábil) + **hasta 2 h/mes** de acompañamiento operativo | Canal directo prioritario por **WhatsApp** + **hasta 4 h/mes** de acompañamiento, reportes e importaciones masivas |
| **Infraestructura y backups** | Instancia aislada · backups diarios (**retención 7 días**) | Recursos ampliados · backups diarios (**retención 30 días**) | Servidor dedicado exclusivo · backups diarios (**retención 90 días**) |

### RF-03 · Reglas de Alcance y Transparencia
- Las horas de acompañamiento operativo (**2 h/mes** en Crecimiento y **4 h/mes** en Consolidado) son **no acumulables** mes a mes.
- El acompañamiento operativo cubre exclusivamente consultas de uso, capacitación a nuevos integrantes, ajustes de textos/reglamento/FAQs y asistencia con planillas/reportes. **Nunca incluye desarrollo de funcionalidades ni rediseños a medida**, que se cotizan aparte.
- El Setup inicial estándar (**USD 530**, opción 50/50) debe indicar *"Correo institucional (y atajos WhatsApp Business según plan)"* para ser consistente con el recorte del Plan Base.
- Todos los precios publicados (**USD 530** de implementación y **USD 60 / USD 100 / USD 155** mensuales) deben informarse como valores finales con facturación oficial emitida por **Nexo Andino S.A.S.**.
- Cualquier referencia a atajos de WhatsApp Business o Asistente 24/7 en la landing (`#portales`, `#como-funciona`, `#diferenciales`, `#preguntas`) debe aclarar que se habilitan desde el **Plan Crecimiento**, y la API oficial de WhatsApp Business (Meta) en **Plan Consolidado** (costos de Meta a cargo de la ONG).
- Prohibido prometer automatizaciones no oficiales por QR y prohibido usar emojis como íconos de interfaz.

---

## 3. Requerimientos No Funcionales
- **Consistencia Documental (Constitución Principio I):** `web/index.html`, `docs/comercial/MODELO_COMERCIAL_SAAS.md` y `docs/comercial/PROPUESTA_Y_ACUERDO_CLIENTE.md` deben reflejar exactamente los mismos límites, precios y condiciones.
- **Mobile-First & WCAG AA:** la banda común `.plans-common-note` y las tarjetas actualizadas deben mantener legibilidad, contraste `>= 4.5:1` y ausencia de desbordes horizontales desde `375px` hasta `1440px`.
- **Compatibilidad JS:** preservar `data-usd-amount`, `data-usd-suffix` y `data-wa-plan` para que `web/js/main.js` siga calculando ARS y enlaces de WhatsApp sin errores.
