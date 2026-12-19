/* ==========================================================================
   Nodus · Landing JavaScript (Configuración, Cotización ARS y UI Accesible)
   ========================================================================== */

const NODUS_CONFIG = {
  brandName: 'Nodus',
  companyName: 'Nexo Andino S.A.S.',
  whatsappNumber: '5492613890532',
  email: 'lucasramirez32@gmail.com',
  fallbackUsdRate: 1350,
  oficialRateUrl: 'https://dolarapi.com/v1/dolares/oficial'
};

function buildWhatsAppUrl(message) {
  return `https://wa.me/${NODUS_CONFIG.whatsappNumber}?text=${encodeURIComponent(message)}`;
}

function hydrateWhatsAppLinks() {
  const demoLinks = document.querySelectorAll('[data-wa-demo]');
  demoLinks.forEach((link) => {
    const defaultMsg =
      'Hola Lucas! Vi la web de Nodus y me gustaría coordinar una demo de 15 minutos para nuestra ONG.';
    link.setAttribute('href', buildWhatsAppUrl(defaultMsg));
  });

  const planLinks = document.querySelectorAll('[data-wa-plan]');
  planLinks.forEach((link) => {
    const planLabel = link.getAttribute('data-wa-plan');
    const msg = `Hola Lucas! Quiero consultar por Nodus (${planLabel}) para nuestra ONG.`;
    link.setAttribute('href', buildWhatsAppUrl(msg));
  });
}

function formatArs(value) {
  return new Intl.NumberFormat('es-AR', {
    maximumFractionDigits: 0
  }).format(value);
}

function roundForDisplay(amount) {
  return Math.round(amount / 100) * 100;
}

function updatePriceElements(rateValue, isFallback) {
  const statusEl = document.getElementById('rateStatusText');
  if (statusEl) {
    if (isFallback) {
      statusEl.textContent = 'Montos en ARS estimados según la cotización oficial del día.';
    } else {
      const formattedRate = formatArs(Math.round(rateValue));
      statusEl.textContent = `Montos en ARS estimados según la cotización oficial del día (1 USD = $ ${formattedRate}).`;
    }
  }

  const usdNodes = document.querySelectorAll('[data-usd-amount]');
  usdNodes.forEach((node) => {
    const usd = Number(node.getAttribute('data-usd-amount'));
    if (!Number.isFinite(usd)) return;
    const suffix = node.getAttribute('data-usd-suffix') || '';
    const arsValue = roundForDisplay(usd * rateValue);
    node.textContent = `≈ $ ${formatArs(arsValue)} ARS${suffix}`;
  });
}

async function loadExchangeRate() {
  const controller = new AbortController();
  const timeoutId = window.setTimeout(() => controller.abort(), 4000);

  try {
    const response = await fetch(NODUS_CONFIG.oficialRateUrl, { signal: controller.signal });
    if (!response.ok) {
      throw new Error(`HTTP ${response.status}`);
    }
    const data = await response.json();
    const venta = Number(data && data.venta);
    if (!Number.isFinite(venta) || venta <= 0) {
      throw new Error('Cotización inválida');
    }

    updatePriceElements(venta, false);
  } catch {
    updatePriceElements(NODUS_CONFIG.fallbackUsdRate, true);
  } finally {
    window.clearTimeout(timeoutId);
  }
}

function initMobileMenu() {
  const toggle = document.getElementById('navToggle');
  const menu = document.getElementById('mobileMenu');
  if (!toggle || !menu) return;

  const closeMenu = () => {
    toggle.setAttribute('aria-expanded', 'false');
    menu.hidden = true;
  };

  toggle.addEventListener('click', () => {
    const isExpanded = toggle.getAttribute('aria-expanded') === 'true';
    toggle.setAttribute('aria-expanded', String(!isExpanded));
    menu.hidden = isExpanded;
  });

  menu.querySelectorAll('a').forEach((link) => {
    link.addEventListener('click', closeMenu);
  });

  document.addEventListener('keydown', (event) => {
    if (event.key === 'Escape' && !menu.hidden) {
      closeMenu();
      toggle.focus();
    }
  });
}

function initFaqAccordion() {
  const items = document.querySelectorAll('.faq-item');
  items.forEach((item) => {
    const trigger = item.querySelector('.faq-trigger');
    const panelId = trigger ? trigger.getAttribute('aria-controls') : null;
    const panel = panelId ? document.getElementById(panelId) : null;
    if (!trigger || !panel) return;

    trigger.addEventListener('click', () => {
      const isExpanded = trigger.getAttribute('aria-expanded') === 'true';
      trigger.setAttribute('aria-expanded', String(!isExpanded));
      panel.hidden = isExpanded;
      item.setAttribute('data-open', String(!isExpanded));
    });
  });
}

function initScrollReveal() {
  const targets = document.querySelectorAll('.reveal');
  if (!targets.length) return;

  const prefersReduced =
    window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;

  if (prefersReduced || !('IntersectionObserver' in window)) {
    targets.forEach((el) => el.classList.add('is-visible'));
    return;
  }

  const observer = new IntersectionObserver(
    (entries, obs) => {
      entries.forEach((entry) => {
        if (entry.isIntersecting) {
          entry.target.classList.add('is-visible');
          obs.unobserve(entry.target);
        }
      });
    },
    { threshold: 0.12, rootMargin: '0px 0px -32px 0px' }
  );

  targets.forEach((el) => observer.observe(el));
}

document.addEventListener('DOMContentLoaded', () => {
  hydrateWhatsAppLinks();
  loadExchangeRate();
  initMobileMenu();
  initFaqAccordion();
  initScrollReveal();
});
