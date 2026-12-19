# Feature Specification: Landing Comercial Nodus (`nodusapp.com.ar`)

**Feature Branch:** `001-landing-comercial`  
**Fecha:** 17 de diciembre de 2026  
**Estado:** Implementado · Listo para despliegue

---

## 1. Propósito y Contexto
**Nodus** (operado por **Nexo Andino S.A.S.**) es una plataforma SaaS dedicada para la gestión integral de ONGs y Clubes Cannábicos en Argentina bajo la Ley 27.350 (REPROCANN) y Ley 25.326 (protección de datos de salud). Esta especificación define el sitio web comercial oficial en `https://nodusapp.com.ar`, diseñado con estética clara, amable y clínica para comisiones directivas y directores médicos.

---

## 2. Requerimientos Funcionales

### RF-01 · Arquitectura de Secciones
La página principal (`web/index.html`) debe presentar en orden:
1. **Navbar sticky** con isotipo SVG propio de Nodus, accesos (`Portales`, `Cómo funciona`, `Precios`, `Preguntas`) y CTA `Agendar demo` (con drawer móvil accesible).
2. **Hero** con propuesta de valor clara (*"Ordená tu ONG cannábica. Menos planillas, más control."*), botones de acción (`Agendar demo por WhatsApp`, `Ver precios en USD y ARS`) y vista previa realista en modo claro (panel web + tarjeta móvil del socio con cupo de 40 g/mes y asistente virtual).
3. **Tres portales conectados (`#portales`):** Comisión y Administración, Director Médico y Socios (100% celular).
4. **Recorrido trazable en 4 pasos (`#como-funciona`):** sobre banda oscura petróleo (`#0B2224`): Alta y código REPROCANN → Consentimiento y turno médico → Aprobación y credencial PDF → Cupo legal 40 g/mes y lotes.
5. **Diferenciales clave (`#diferenciales`):** Correo automático + WhatsApp Business seguro, Asistente virtual 24/7 (genérico o propio de la ONG), Instancia aislada (Ley 25.326) y Marca blanca con exportación libre a Excel.
6. **Precios transparentes en USD + ARS (`#precios`):**
   - Implementación inicial estándar: **USD 450** (opción 50/50), aclarando explícitamente que cubre personalización base sobre plantilla de Nodus y que diseños a medida se cotizan aparte.
   - Abonos mensuales por socios activos: **Plan Base (hasta 100): USD 50/mes**, **Plan Crecimiento (101–300): USD 85/mes**, **Plan Consolidado (+300): USD 130/mes**.
   - Conversión automática a **ARS** al tipo de cambio oficial vendedor del día con leyenda discreta en gris (sin botones de selector de dólar).
7. **Preguntas frecuentes (`#preguntas`):** acordeón accesible con 6 ítems clave.
8. **Banda final de contacto (`#contacto`) y Footer:** WhatsApp directo `+54 9 261 389-0532`, correo `lucasramirez32@gmail.com` y pie institucional `© 2026 Nodus · Operado por Nexo Andino S.A.S.`.

### RF-02 · Política de Comunicaciones Seguras
- Prometer únicamente correo institucional automático + atajos 1-clic a WhatsApp Business + integración opcional con API oficial de WhatsApp Business o plataforma externa del cliente.
- No incluir menciones a automatizaciones no oficiales por QR.

---

## 3. Requerimientos No Funcionales
- **Mobile-First & WCAG AA:** usable desde `375px`, touch targets `>= 44px`, contraste `>= 4.5:1`, soporte `prefers-reduced-motion`.
- **SEO Básico:** meta descripción, OpenGraph, `canonical` apuntando a `https://nodusapp.com.ar/`, `robots.txt` y `sitemap.xml`.
- **Aislamiento de Marca:** cero referencias a organizaciones clientes.
