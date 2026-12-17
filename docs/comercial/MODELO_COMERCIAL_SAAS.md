# Modelo Comercial y Operativo: Plataforma SaaS para ONGs Cannábicas

**Estado:** Aprobado (Bloque 1 — Estrategia Comercial)  
**Fecha:** 16 de diciembre de 2026  
**Marca comercial:** **Nodus** *(operado y facturado por **Nexo S.A.S.** — marca independiente de FOYKE)*

---

## 1. Objetivo, Metas y Anti-Metas

### Objetivo
Comercializar la plataforma de gestión integral para ONGs y Clubes Cannábicos en Argentina (adaptada al marco de la **Ley 27.350 / REPROCANN** y protección de datos de salud bajo **Ley 25.326**) priorizando la **retención recurrente**, la **simplicidad operativa** y la **protección total de la propiedad intelectual**.

### Metas
- Salir al mercado rápidamente partiendo de la arquitectura probada en producción de FOYKE, sin meses de reescritura previa.
- Construir una cartera acotada y fiel de ONGs (nicho de alto valor y alta retención mensual) con soporte cercano y evolución continua del producto.
- Mantener un margen bruto sano desde el primer cliente.

### Anti-Metas (Líneas Rojas)
- **Nunca entregar código fuente, acceso SSH, contenedores ni control del servidor al cliente.** Evita copias, modificaciones por terceros, bifurcación de versiones o reventa de la plataforma.
- **No buscar venta masiva de bajo ticket** que obligue a soportar cientos de cuentas a costa de fragilidad operativa o pérdida de calidad.
- **No ceder la identidad visual ni la mascota de FOYKE:** **Trico** y el diseño de FOYKE son activos exclusivos de FOYKE.

---

## 2. Enfoques Evaluados y Decisión

| Modelo | Descripción | Decisión | Motivo |
| :--- | :--- | :--- | :--- |
| **1. SaaS Dedicado Gestionado** *(Single-Tenant en nube del proveedor + Suscripción)* | Un solo código base parametrizado. Cada ONG corre en su propio stack Docker aislado (API + PostgreSQL propios) dentro de la cuenta de DigitalOcean del proveedor. | **ELEGIDO** | Permite vender de inmediato; garantiza aislamiento estricto de historias clínicas (Ley 25.326); protege al 100% el código y facilita evolucionar un único motor base. |
| **2. SaaS Multi-Organización Puro** *(Multi-Tenant compartido)* | Una sola base de datos y una sola instancia compartida agregando `OrganizacionId` a las 16 entidades y filtros globales. | **Descartado por ahora** | Exige semanas/meses de refactor antes de facturar y mayor riesgo ante errores de aislamiento en datos médicos sensibles. *(Reevaluable recién a partir de ~15–20 ONGs activas).* |
| **3. Plataforma + Bolsa de Horas / Consultora** | Misma infraestructura aislada, pero vendiendo abono alto con bolsa fija de horas mensuales a medida por cliente. | **Descartado como base** | Escala peor (vende tiempo mensual fijo) y empuja a desviar el código por cliente. Se adopta únicamente el criterio de cotizar pedidos exclusivos por hora aparte. |

---

## 3. Identidad y Separación de Marca

- **Marca independiente (**Nodus**, operada por **Nexo S.A.S.**):** Se presenta ante terceros como una solución tecnológica propia e independiente de FOYKE, evitando desconfianza o roces entre asociaciones civiles que comparten el ecosistema.
- **Marca blanca por ONG:** Cada institución accede mediante su propio dominio (ej. `portal.tuong.org.ar`), con su logotipo, paleta de colores, textos institucionales y reglamento interno.
- **Asistente virtual genérico:** La mascota **Trico** y toda su línea gráfica son de uso exclusivo de FOYKE. Para las ONGs clientes se provee un asistente virtual con estética de **robot genérico** (o el avatar institucional que aporte la propia ONG).

---

## 4. Estructura de Precios y Economía Unitaria

### Referencias de Mercado Relevadas
- **Competencia directa en el rubro:** implementaciones reportadas en torno a **USD 900** de instalación inicial.
- **Software cannábico de referencia (España):** planes desde **59 €/mes** a **99 €/mes** + **150 €** de implantación (ej. B2Weed).
- **Costo de reemplazo en Argentina (herramientas sueltas):** sumar gestión de padrón/socios + portal web + sistema médico de turnos/historia clínica (ej. DrApp) + correo institucional + asistente virtual ronda entre **USD 100 y USD 180/mes**, sin resolver REPROCANN ni el cupo legal de 40,0 g/mes.

### Política de Moneda y Cobro
- Todos los valores se expresan en **dólares estadounidenses (USD)** para cubrir costos de infraestructura en USD y evitar renegociaciones trimestrales por inflación.
- **Facilidad de pago local:** el cliente puede abonar en **pesos argentinos (ARS) al tipo de cambio del día** por transferencia bancaria, o directamente en USD.

### Tarifario Vigente

#### A. Implementación Inicial Estándar / Setup (Pago Único)
- **Valor:** **USD 450** *(modalidad sugerida para facilitar cierre: **50% al iniciar** la configuración y **50% al entregar** el portal productivo).*
- **Incluye:**
  1. Despliegue de instancia dedicada aislada en la nube del proveedor.
  2. Personalización base sobre la plantilla estándar de Nodus (logo, colores, textos institucionales y reglamento provistos por la ONG).
  3. Conexión de dominio propio + certificado SSL automático.
  4. Configuración de cuenta de correo institucional saliente.
  5. Configuración de plantillas y atajos en 1 clic hacia el WhatsApp Business de la ONG (sin automatizaciones no oficiales por QR para evitar bloqueos de línea).
  6. Importación inicial del padrón actual de socios desde Excel.
  7. Capacitación operativa en vivo de **1 hora** para la comisión directiva / administración y el Director Médico.
- **Alcance:** Diseños a medida (identidad visual desde cero, ilustraciones propias o cambios de estructura/secciones) se cotizan aparte.

#### B. Abono Mensual (Suscripción por Tramos de Socios Activos)
Incluye alojamiento (hosting), copias de seguridad (backups diarios), monitoreo, mantenimiento correctivo, soporte operativo estándar y actualizaciones del producto base.

| Plan | Alcance | Abono Mensual |
| :--- | :--- | :--- |
| **Plan Base** | Hasta **100** socios activos | **USD 50 / mes** |
| **Plan Crecimiento** | De **101 a 300** socios activos | **USD 85 / mes** |
| **Plan Consolidado** | Más de **300** socios activos | **USD 130 / mes** |

### Economía Unitaria Estimada
- **Costo de infraestructura por ONG:** ~**USD 6 a USD 12 / mes** en DigitalOcean (alojando múltiples stacks aislados en Droplets dimensionados por carga).
- **Política de comunicaciones y WhatsApp (cero riesgo de baneo):** el sistema incluye correo institucional automático + atajos 1-clic hacia el WhatsApp Business de la ONG (costo USD 0 y sin riesgo de bloqueos por automatización no oficial). Si una ONG ya opera con API oficial de WhatsApp Business (Meta Cloud API) o una plataforma externa propia, la integración se cotiza como adicional opcional con cuenta y costos de mensajería a cargo del cliente.
- **Costo de dominio propio:** a cargo de la ONG (registrado a su nombre).
- **Margen bruto estimado:** superior al **75%–85%** ya desde el Plan Base, creciendo en los tramos superiores.

---

## 5. Reglas de Producto, Propiedad Intelectual, Datos y Mejoras

1. **Propiedad Intelectual:** El software, su arquitectura, código fuente y evolución base son 100% propiedad de **Nexo S.A.S.**. Se otorga una licencia de uso SaaS no exclusiva, intransferible y limitada a la vigencia del abono.
2. **Propiedad y Portabilidad de Datos:** El padrón de socios, registros e historias clínicas pertenecen exclusivamente a cada ONG. El cliente puede exportar su padrón a Excel en cualquier momento desde el panel administrativo y, ante una eventual baja, recibe una copia íntegra de sus datos.
3. **Evolución y Mejoras:**
   - **Mejoras de interés general:** si una ONG solicita una funcionalidad valiosa para todo el ecosistema, se evalúa e incorpora al producto base sin costo de desarrollo adicional (o con prioridad planificada), pasando a formar parte de la plataforma para todos los clientes.
   - **Desarrollos exclusivos a medida:** requerimientos puntuales propios de una única organización que no aplican al producto general se presupuestan aparte por hora de desarrollo.
4. **Política de Mora y Continuidad:** Ante falta de pago del abono mensual, se otorga un **plazo de gracia de 15 días corridos**; vencido ese plazo, la instancia se pausa temporalmente **sin eliminar los datos**, reactivándose de inmediato al regularizar el saldo.

---

## 6. Próximos Pasos
1. Marca definida como **Nodus** (operada por **Nexo S.A.S.**), dominio oficial registrado en **`nodusapp.com.ar`** y repositorio comercial independiente en **`NodusAppWeb`**.
2. Desplegar `web/` en `https://nodusapp.com.ar` con certificado SSL Let's Encrypt.
3. **Bloque 2 — Diseño Técnico White-Label:** auditar referencias hardcodeadas en el producto base, parametrizar branding por variables de configuración/entorno y preparar el template de despliegue aislado por ONG en DigitalOcean.
