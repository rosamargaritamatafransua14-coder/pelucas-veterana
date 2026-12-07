// Carga datos.xml, le aplica catalogo.xsl y muestra el resultado en #catalogo
async function cargarCatalogo() {
  const destino = document.getElementById('catalogo');
  try {
    const [xmlTxt, xslTxt] = await Promise.all([
      fetch('xml/datos.xml').then(r => { if (!r.ok) throw new Error('No se pudo leer datos.xml'); return r.text(); }),
      fetch('xml/catalogo.xsl').then(r => { if (!r.ok) throw new Error('No se pudo leer catalogo.xsl'); return r.text(); })
    ]);

    const parser = new DOMParser();
    const xml = parser.parseFromString(xmlTxt, 'application/xml');
    const xsl = parser.parseFromString(xslTxt, 'application/xml');

    const procesador = new XSLTProcessor();
    procesador.importStylesheet(xsl);
    const resultado = procesador.transformToFragment(xml, document);

    destino.replaceChildren(resultado);
    activarFiltros();
  } catch (error) {
    destino.textContent = 'No se pudo cargar el catálogo. Intenta de nuevo más tarde.';
    console.error(error);
  }
}

function activarFiltros() {
  const botones = document.querySelectorAll('[data-filtro]');
  botones.forEach(btn => {
    btn.addEventListener('click', () => {
      const cat = btn.dataset.filtro;
      botones.forEach(b => b.setAttribute('aria-pressed', String(b === btn)));
      document.querySelectorAll('.tarjeta-producto').forEach(t => {
        t.hidden = cat !== 'todas' && t.dataset.categoria !== cat;
      });
    });
  });
}

document.addEventListener('DOMContentLoaded', cargarCatalogo);
