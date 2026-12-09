'use strict';
/* Explorador: JS plano, sin dependencias. Todas las URLs son relativas. */
let D = null;          // datos.json
let DECL = [];         // declaraciones.json
const $main = document.getElementById('main');

/* ---------- utilidades ---------- */
function h(tag, attrs, ...hijos) {
  const e = document.createElement(tag);
  for (const [k, v] of Object.entries(attrs || {})) {
    if (v === null || v === undefined || v === false) continue;
    if (k === 'class') e.className = v;
    else if (k === 'html') e.innerHTML = v;
    else if (k.startsWith('on')) e.addEventListener(k.slice(2), v);
    else e.setAttribute(k, v === true ? '' : v);
  }
  for (const c of hijos.flat(Infinity)) {
    if (c === null || c === undefined || c === false) continue;
    e.append(c.nodeType ? c : document.createTextNode(String(c)));
  }
  return e;
}
const esc = s => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const fmt = n => n.toLocaleString('es-ES');
const norm = s => s.toLowerCase().normalize('NFD').replace(/[̀-ͯ]/g, '');
const artLabel = k => /^\d/.test(k) ? 'Art. ' + k : ({ DA: 'Disp. adicional', DT: 'Disp. transitoria', DD: 'Disp. derogatoria', DF: 'Disp. final' }[k.slice(0, 2)] + (k.slice(2) ? ' ' + k.slice(2) : ''));
const apLabel = k => { const [a, n] = k.split('.'); return artLabel(a) + (n ? '.' + n : ''); };
const artDe = k => k.split('.')[0];
const href = k => '#art-' + k;

/* Docstring de Lean -> HTML legible (solo se escapa y se marcan citas, código y etiquetas). */
function docHtml(t) {
  if (!t) return '';
  const inline = s => esc(s)
    .replace(/`([^`]+)`/g, '<code>$1</code>')
    .replace(/\*\*([^*]+)\*\*/g, '<b>$1</b>')
    .replace(/\[CE ((?:\d+|D[ATDF]\d*)(?:\.\d+)?)[^\]]*\]/g, (m, k) => `<a href="${href(k)}">${m.replace(/^\[|\]$/g, '')}</a>`)
    .replace(/(https?:\/\/[^\s)<]+[^\s).,;<])/g, '<a href="$1" rel="noopener">$1</a>')
    .replace(/(^|[\s(])(Interpretación|Simplificación|Duda|Laguna|Fricción|Caso|Fuente):/g, '$1<b class="lab">$2:</b>');
  let out = '', lista = false;
  for (const par of t.split(/\n\s*\n/)) {
    const lineas = par.split('\n');
    if (lineas.every(l => /^\s*[*-]\s/.test(l) || /^\s+\S/.test(l)) && /^\s*[*-]\s/.test(lineas[0])) {
      const items = par.split(/\n\s*[*-]\s+/).map(s => s.replace(/^\s*[*-]\s+/, '').replace(/\n\s*/g, ' '));
      out += '<ul>' + items.map(i => `<li>${inline(i)}</li>`).join('') + '</ul>';
    } else out += `<p>${inline(par.replace(/\n\s*/g, ' '))}</p>`;
  }
  return out;
}
const docEl = t => h('div', { class: 'doc', html: docHtml(t) });
function enlaceCitas(citas) {
  const out = [];
  citas.forEach((c, i) => { if (i) out.push(' '); out.push(h('a', { href: href(c) }, apLabel(c))); });
  return out;
}

/* ---------- carga ---------- */
async function cargar() {
  const [d, dc] = await Promise.all([fetch('datos.json').then(r => r.json()), fetch('declaraciones.json').then(r => r.json())]);
  D = d; DECL = dc;
  const m = D.meta;
  document.getElementById('pie').textContent =
    `${m.norma}. Generado el ${m.generado} a partir del commit ${m.commit}. Texto oficial del BOE (reutilización conforme a su aviso legal); código bajo Apache-2.0.`;
  window.addEventListener('hashchange', ruta);
  document.getElementById('buscador').addEventListener('submit', e => {
    e.preventDefault();
    const q = document.getElementById('q').value.trim();
    if (q) location.hash = '#buscar=' + encodeURIComponent(q);
  });
  ruta();
}

function ruta() {
  const hash = decodeURIComponent(location.hash.slice(1)) || 'inicio';
  let seccion = 'inicio';
  $main.className = 'wrap';
  $main.replaceChildren();
  let ancho = false, ancla = null;
  if (hash.startsWith('art-')) {
    const k = hash.slice(4);
    ancla = k.includes('.') ? 'ap-' + k : null;
    vistaArticulo(artDe(k));
    seccion = '';
  } else if (hash.startsWith('buscar=')) { vistaBuscar(hash.slice(7)); seccion = ''; }
  else if (hash === 'listas') { vistaListas(); seccion = 'listas'; }
  else if (hash === 'flujos') { vistaFlujos(); seccion = 'flujos'; }
  else if (hash === 'modulos') { vistaModulos(); seccion = 'modulos'; ancho = true; }
  else { vistaInicio(); ancho = true; }
  if (ancho) $main.className = 'wrap ancho';
  document.querySelectorAll('[data-nav]').forEach(a =>
    a.dataset.nav === seccion ? a.setAttribute('aria-current', 'page') : a.removeAttribute('aria-current'));
  const el = ancla && document.getElementById(ancla);
  if (el) el.scrollIntoView(); else window.scrollTo(0, 0);
  document.title = (hash.startsWith('art-') ? artLabel(artDe(hash.slice(4))) + ' · ' : '') + 'Explorador · Lean Ley Española';
  if (!ancla) $main.focus({ preventScroll: true });
}

/* ---------- inicio: cifras y mapa ---------- */
function estadoCelda(a) {
  const ap = D.apartados[a];
  if (ap.laguna) return 'laguna';
  if (ap.estado === 'no_formalizado') return 'no_formalizado';
  if (ap.nota || ap.nota_general) return 'nota';
  return 'formalizado';
}
const ESTADOS = [
  ['formalizado', 'Formalizado'], ['no_formalizado', 'No formalizado (total o en parte)'],
  ['nota', 'Con criterio o nota interpretativa'], ['laguna', 'Con laguna o fricción'],
];
function vistaInicio() {
  const s = D.stats;
  const cifras = [
    [`${fmt(s.apartados_citados)}/${fmt(s.apartados)}`, 'apartados citados'],
    [fmt(s.formalizados), 'formalizados'],
    [fmt(s.no_formalizados), 'no formalizados (con motivo)'],
    [fmt(s.teoremas), 'teoremas'],
    [fmt(s.ejemplos), 'casos comprobados (example)'],
    [fmt(s.criterios), 'criterios interpretativos'],
    [fmt(s.notas), 'notas interpretativas'],
    [fmt(s.lagunas), 'lagunas del texto'],
    [fmt(s.fricciones), 'fricciones entre preceptos'],
    [fmt(s.remisiones), 'remisiones a leyes externas'],
    [fmt(s.modulos), 'módulos Lean'],
    [fmt(s.lineas_lean), 'líneas de Lean'],
  ];
  $main.append(
    h('p', { class: 'eyebrow' }, 'Formalización en Lean 4 de la Constitución Española'),
    h('h1', {}, 'Qué dice cada artículo y cómo se ha comprobado'),
    h('p', { class: 'muted', style: 'max-width:42rem;margin-top:.8rem' },
      'Cada apartado de la Constitución se convierte en reglas que el kernel de Lean comprueba, o se declara no formalizado con su motivo. ' +
      'Aquí se ve sin leer Lean: el texto oficial, las reglas que lo citan, las decisiones interpretativas y los procedimientos de extremo a extremo.'),
    h('div', { class: 'cifras' }, cifras.map(([n, t]) => h('div', { class: 'cifra' }, h('b', {}, n), h('span', {}, t)))),
    h('h2', { style: 'margin-top:1rem' }, 'Mapa de la Constitución'),
    h('p', { class: 'muted' }, 'Cada celda es un apartado (o un artículo sin apartados numerados). Pulsa una para abrirlo; los botones resaltan una categoría.'));
  const mapa = h('div', { class: 'mapa' });
  const leyenda = h('div', { class: 'leyenda', role: 'group', 'aria-label': 'Filtrar por estado' });
  let filtro = null;
  const cuenta = {};
  Object.keys(D.apartados).forEach(a => { const e = estadoCelda(a); cuenta[e] = (cuenta[e] || 0) + 1; });
  ESTADOS.forEach(([k, t]) => {
    const b = h('button', { type: 'button', 'aria-pressed': 'false' }, h('span', { class: 'cell c-' + k }), `${t} (${cuenta[k] || 0})`);
    b.addEventListener('click', () => {
      filtro = filtro === k ? null : k;
      leyenda.querySelectorAll('button').forEach(x => x.setAttribute('aria-pressed', 'false'));
      if (filtro) b.setAttribute('aria-pressed', 'true');
      mapa.classList.toggle('filtra', !!filtro);
      mapa.querySelectorAll('.cells a').forEach(c => c.classList.toggle('on', c.dataset.e === filtro));
    });
    leyenda.append(b);
  });
  $main.append(leyenda, mapa);
  for (const tit of D.arbol) {
    mapa.append(h('h3', {}, tit.nombre));
    for (const cap of tit.capitulos) {
      if (cap.nombre) mapa.append(h('h4', {}, cap.nombre));
      const arts = h('div', { class: 'arts' });
      for (const art of cap.articulos) {
        const A = D.articulos[art];
        const cells = h('span', { class: 'cells' }, A.apartados.map(a => {
          const e = estadoCelda(a);
          const est = ESTADOS.find(x => x[0] === e)[1];
          return h('a', { href: href(a), class: 'c-' + e, 'data-e': e, title: `${apLabel(a)} · ${est}`, 'aria-label': `${apLabel(a)}: ${est}` });
        }));
        arts.append(h('span', { class: 'art' }, h('a', { class: 'n', href: href(art), tabindex: '-1', 'aria-hidden': 'true' }, art.replace(/^D([ATDF])/, '$1')), cells));
      }
      mapa.append(arts);
    }
  }
}

/* ---------- artículo ---------- */
function tarjetaNota(n) {
  const campos = n.tipo === 'Criterio'
    ? [['Bifurcación', n.texto], ['Lectura por defecto', n.defecto ? h('code', {}, n.defecto) : '—'], ['Caso', n.caso], ['Fuente', n.fuente]]
    : [['Decisión', n.texto], ['Caso', n.caso], ['Fuente', n.fuente]];
  return h('article', { class: 'card t-' + n.tipo },
    h('div', { class: 'head' }, h('b', { style: 'color:var(--text)' }, n.tipo), h('code', {}, n.decl || '?'),
      h('a', { href: n.url, rel: 'noopener' }, `${n.fichero.replace('LeyEspanola/', '')}:${n.linea}`),
      n.respaldada ? null : h('span', { class: 'chip warn' }, 'sin fuente verificable')),
    h('dl', {}, campos.map(([t, v]) => [h('dt', {}, t), typeof v === 'string' ? h('dd', { html: docHtml(v) || '<span class="faint">—</span>' }) : h('dd', {}, v)])));
}
function bloqueDecls(idxs) {
  if (!idxs.length) return null;
  const ds = [...new Set(idxs)].map(i => DECL[i]);
  const orden = { structure: 0, inductive: 0, abbrev: 0, def: 1, theorem: 2, lemma: 2, example: 3 };
  ds.sort((a, b) => (orden[a.k] - orden[b.k]) || a.l - b.l);
  return ds.map(d => h('details', { class: 'decl' },
    h('summary', {}, h('span', { class: 'kind ' + d.k }, d.k), h('span', { class: 'nombre' }, d.n),
      d.h ? h('span', { class: 'chip', title: 'Sin cita propia: se asocia por proximidad a la definición citada que la precede' }, 'asociada') : null),
    h('div', { class: 'cuerpo' },
      d.doc ? docEl(d.doc) : h('p', { class: 'muted' }, 'Sin docstring.'),
      h('details', { class: 'src' }, h('summary', {}, 'Código Lean'), h('pre', {}, h('code', {}, d.src))),
      h('p', { style: 'font-size:.8125rem;margin:.5rem 0 0' }, h('a', { href: d.url, rel: 'noopener' }, `${d.f.replace('LeyEspanola/', '')}:${d.l} en GitHub`)))));
}
function bloqueRemisiones(idxs) {
  if (!idxs.length) return null;
  return idxs.map(i => D.remisiones[i]).map(r => h('p', { class: 'rem' },
    h('span', { class: 'chip' }, r.tipo), ' ', h('q', {}, r.fragmento), ' ',
    r.norma ? h('span', { class: 'muted' }, '→ ', h('a', { href: 'https://www.boe.es/buscar/act.php?id=' + r.norma, rel: 'noopener' }, r.norma_titulo)) : h('span', { class: 'faint' }, '→ sin ley de desarrollo registrada'),
    r.nota ? h('span', { class: 'muted' }, ' — ' + r.nota) : null));
}
function contadores(idxs) {
  const ds = [...new Set(idxs)].map(i => DECL[i]);
  return [ds.filter(d => d.k === 'theorem' || d.k === 'lemma').length, ds.filter(d => d.k === 'example').length, ds.length];
}
function vistaArticulo(k) {
  const A = D.articulos[k];
  if (!A) { $main.append(h('h1', {}, 'No existe ese precepto'), h('p', {}, h('a', { href: '#inicio' }, 'Volver al mapa'))); return; }
  const ubic = A.titulo ? (A.titulo === 'preliminar' ? 'Título preliminar' : 'Título ' + A.titulo) + (A.capitulo ? `, capítulo ${A.capitulo}` : '') + (A.seccion ? `, sección ${A.seccion}` : '') : 'Disposiciones';
  const nav = h('nav', { class: 'artnav', 'aria-label': 'Artículo anterior y siguiente' },
    A.prev ? h('a', { href: href(A.prev), rel: 'prev' }, '← ' + artLabel(A.prev)) : h('span'),
    A.next ? h('a', { href: href(A.next), rel: 'next' }, artLabel(A.next) + ' →') : h('span'));
  $main.append(h('p', { class: 'crumb' }, h('a', { href: '#inicio' }, 'Mapa'), ' / ', ubic),
    h('h1', {}, artLabel(k).replace('Art.', 'Artículo')), nav);
  for (const a of A.apartados) {
    const ap = D.apartados[a];
    const numerado = a !== k;
    const idxs = [...ap.decls];
    const [t, e] = contadores(idxs);
    const chips = [
      ap.estado === 'no_formalizado' ? h('span', { class: 'chip no' }, ap.parcial ? 'no formalizado en parte' : 'no formalizado') : h('span', { class: 'chip ok' }, 'formalizado'),
      ap.laguna ? h('span', { class: 'chip bad' }, 'laguna / fricción') : null,
      ap.criterio ? h('span', { class: 'chip warn' }, 'criterio') : null,
      h('span', { class: 'chip' }, `${t} teoremas · ${e} casos`),
    ];
    $main.append(h('section', { class: 'apartado', id: 'ap-' + a },
      h('header', {}, h('h3', {}, numerado ? apLabel(a) : 'Texto'), chips),
      h('div', { class: 'texto' }, ap.texto.split(/\n+/).filter(Boolean).map(p => h('p', {}, p))),
      ap.estado === 'no_formalizado' ? h('div', { class: 'motivo' }, h('b', {}, ap.parcial ? 'Queda sin formalizar: ' : 'No formalizado: '), ap.motivo || 'Sin motivo recogido.') : null,
      ap.notas.length ? [h('p', { class: 'sub' }, 'Decisiones interpretativas'), ap.notas.map(i => tarjetaNota(D.notas[i]))] : null,
      ap.remisiones.length ? [h('p', { class: 'sub' }, 'Remisiones a otras leyes'), bloqueRemisiones(ap.remisiones)] : null,
      idxs.length ? [h('p', { class: 'sub' }, `Declaraciones Lean que lo citan (${new Set(idxs).size})`), bloqueDecls(idxs)] : null));
  }
  const g = A.general;
  if (A.apartados.length > 1 && (g.notas.length || g.decls.length || g.remisiones.length)) {
    $main.append(h('section', { class: 'apartado' },
      h('header', {}, h('h3', {}, 'Todo el artículo'), h('span', { class: 'muted' }, 'citado sin apartado concreto')),
      g.notas.length ? [h('p', { class: 'sub' }, 'Decisiones interpretativas'), g.notas.map(i => tarjetaNota(D.notas[i]))] : null,
      g.remisiones.length ? [h('p', { class: 'sub' }, 'Remisiones'), bloqueRemisiones(g.remisiones)] : null,
      g.decls.length ? [h('p', { class: 'sub' }, `Declaraciones (${new Set(g.decls).size})`), bloqueDecls(g.decls)] : null));
  }
  $main.append(nav);
}

/* ---------- búsqueda ---------- */
let INDICE = null;
function indice() {
  if (INDICE) return INDICE;
  INDICE = [];
  for (const [k, ap] of Object.entries(D.apartados)) INDICE.push({ k, tipo: 'texto', t: ap.texto, n: norm(ap.texto) });
  D.notas.forEach(n => {
    const t = [n.texto, n.caso, n.fuente].filter(Boolean).join(' · ');
    INDICE.push({ k: n.citas[0] || null, tipo: n.tipo, t, n: norm(t), citas: n.citas });
  });
  return INDICE;
}
function resaltar(texto, q) {
  const i = norm(texto).indexOf(q);
  if (i < 0) return h('span', {}, texto.slice(0, 240));
  const a = Math.max(0, i - 80), b = Math.min(texto.length, i + q.length + 140);
  return h('span', {}, (a ? '… ' : '') + texto.slice(a, i), h('mark', {}, texto.slice(i, i + q.length)), texto.slice(i + q.length, b) + (b < texto.length ? ' …' : ''));
}
function vistaBuscar(q0) {
  const input = document.getElementById('q'); input.value = q0;
  const q = norm(q0.trim());
  $main.append(h('h1', {}, 'Búsqueda'), h('p', { class: 'muted' }, `«${q0}»`));
  const num = q.match(/^(?:art(?:iculo|\.)?\s*)?(\d{1,3}|d[atdf]\d*)(?:\.(\d+))?$/);
  if (num) {
    const k = num[1].toUpperCase().replace(/^D([ATDF])(\d*)$/, 'D$1$2');
    const ap = num[2] ? `${k}.${num[2]}` : k;
    if (D.articulos[k]) {
      $main.append(h('p', {}, 'Ir a ', h('a', { href: href(D.apartados[ap] ? ap : k) }, D.apartados[ap] ? apLabel(ap) : artLabel(k)), '.'));
      if (location.hash.startsWith('#buscar=')) { location.replace(href(D.apartados[ap] ? ap : k)); return; }
    }
  }
  if (q.length < 3) { $main.append(h('p', {}, 'Escribe al menos tres letras para buscar en el texto.')); return; }
  const res = indice().filter(x => x.n.includes(q));
  $main.append(h('p', { class: 'muted' }, `${res.length} resultados en el texto oficial y en las notas.`));
  const ul = h('ul', { class: 'res' });
  res.slice(0, 80).forEach(r => {
    const enlaces = r.tipo === 'texto' ? [h('a', { href: href(r.k) }, apLabel(r.k)), ' · texto oficial']
      : [r.tipo, ' · ', r.citas.length ? enlaceCitas(r.citas.slice(0, 4)) : 'sin cita'];
    ul.append(h('li', {}, h('div', { class: 'muted', style: 'font-size:.8125rem' }, enlaces), h('div', {}, resaltar(r.t, q))));
  });
  $main.append(ul);
  if (res.length > 80) $main.append(h('p', { class: 'muted' }, 'Se muestran los 80 primeros; afina la búsqueda.'));
}

/* ---------- listas ---------- */
function vistaListas() {
  $main.append(h('p', { class: 'eyebrow' }, 'Decisiones que el texto no zanja'), h('h1', {}, 'Lagunas, fricciones y criterios'),
    h('p', { class: 'muted', style: 'margin-top:.8rem' }, 'Cada entrada enlaza a los artículos que afecta. Los criterios son bifurcaciones que el código admite como parámetro; el valor por defecto es la lectura adoptada.'));
  const lista = (tipo, titulo, expl) => {
    const ns = D.notas.filter(n => n.tipo === tipo);
    $main.append(h('h2', { id: tipo.toLowerCase() }, `${titulo} (${ns.length})`), h('p', { class: 'muted' }, expl));
    ns.sort((a, b) => parseInt(a.citas[0] || 999) - parseInt(b.citas[0] || 999)).forEach(n =>
      $main.append(h('div', {}, h('p', { class: 'sub', style: 'margin-bottom:0' }, n.citas.length ? enlaceCitas(n.citas) : 'sin cita'), tarjetaNota(n))));
  };
  lista('Laguna', 'Lagunas', 'Huecos del propio procedimiento constitucional: algo que el texto no resuelve.');
  lista('Fricción', 'Fricciones', 'Términos parecidos que cubren conjuntos distintos de artículos.');
  lista('Criterio', 'Criterios interpretativos', 'Campos de las estructuras Criterios del código, con su lectura por defecto.');
}

/* ---------- flujos ---------- */
function vistaFlujos() {
  $main.append(h('p', { class: 'eyebrow' }, 'CE/Flujos.lean'), h('h1', {}, 'Procedimientos de extremo a extremo'),
    h('p', { class: 'muted', style: 'margin-top:.8rem' }, 'Nueve procedimientos encadenan las reglas de varios títulos en un escenario concreto, con un caso conforme y una variante con un fallo que corta el flujo. ' +
      'Los pasos se han resumido a mano a partir de la cabecera de cada flujo; cada paso enlaza a los artículos que cita.'));
  for (const f of D.flujos) {
    const pasos = h('ol', { class: 'pasos' });
    let rama = null;
    for (const p of f.pasos) {
      if (p.rama && p.rama !== rama) pasos.append(h('li', { class: 'rama', 'aria-hidden': 'true' }, p.rama));
      rama = p.rama;
      pasos.append(h('li', { class: 'paso' }, h('b', {}, p.nombre), h('p', {}, p.descripcion),
        h('span', { class: 'arts-l' }, p.articulos.map(a => h('a', { href: href(a) }, a)))));
    }
    const dec = (rol, i) => i === null || i === undefined ? null : h('a', { href: DECL[i].url, rel: 'noopener' }, `${rol}: ${DECL[i].n}`);
    $main.append(h('section', { class: 'flujo', id: 'flujo-' + f.id },
      h('h2', { style: 'margin:0' }, `${f.id}. ${f.titulo}`), pasos,
      h('p', { class: 'muted', style: 'font-size:.85rem;margin-top:1rem' },
        [dec('escenario', f.decls.escenario), dec('caso conforme', f.decls.ejemplo), dec('variante con fallo', f.decls.variante)].filter(Boolean).flatMap((e, i) => i ? [' · ', e] : [e]))));
  }
}

/* ---------- módulos ---------- */
function vistaModulos() {
  $main.append(h('p', { class: 'eyebrow' }, `${D.modulos.length} módulos`), h('h1', {}, 'Dependencias entre módulos'),
    h('p', { class: 'muted', style: 'margin-top:.8rem' }, 'De izquierda a derecha: el núcleo común, el apoyo (estructura y remisiones), los títulos, la integración y los flujos, y las pruebas adversariales. Una flecha va del módulo importado al que lo importa; selecciona un módulo para resaltar sus enlaces.'));
  const cols = [['nucleo', 'Núcleo'], ['apoyo', 'Apoyo'], ['titulo', 'Títulos'], ['integracion', 'Integración y flujos'], ['pruebas', 'Pruebas']];
  const W = 960, X = [95, 270, 480, 700, 870], dy = 24, top = 40;
  const pos = {}, nodos = [];
  cols.forEach(([g], c) => {
    D.modulos.filter(m => m.grupo === g).forEach((m, i) => { pos[m.id] = { x: X[c], y: top + i * dy, m, g }; });
  });
  const H = top + Math.max(...cols.map(([g]) => D.modulos.filter(m => m.grupo === g).length)) * dy + 10;
  const NS = 'http://www.w3.org/2000/svg';
  const S = (tag, at, ...ch) => { const e = document.createElementNS(NS, tag); for (const [k, v] of Object.entries(at || {})) e.setAttribute(k, v); ch.forEach(c => e.append(c.nodeType ? c : document.createTextNode(c))); return e; };
  const svg = S('svg', { viewBox: `0 0 ${W} ${H}`, class: 'grafo', role: 'group', 'aria-label': 'Grafo de dependencias entre módulos Lean' });
  const edges = [];
  const gE = S('g', {}), gN = S('g', {});
  for (const m of D.modulos) for (const imp of m.imports) {
    const a = pos[imp], b = pos[m.id]; if (!a || !b) continue;
    let d;
    if (a.x === b.x) d = `M${a.x - 55} ${a.y} C${a.x - 110} ${a.y},${a.x - 110} ${b.y},${b.x - 55} ${b.y}`;
    else d = `M${a.x + 62} ${a.y} C${(a.x + b.x) / 2 + 30} ${a.y},${(a.x + b.x) / 2 - 30} ${b.y},${b.x - 62} ${b.y}`;
    const p = S('path', { d, class: 'e' }); gE.append(p); edges.push({ p, de: imp, a: m.id });
  }
  cols.forEach(([, t], c) => gN.append(S('text', { x: X[c], y: 16, 'text-anchor': 'middle', class: 'col' }, t)));
  const corto = id => id.replace(/^LeyEspanola\./, '').replace(/^(CE|Nucleo|Pruebas)\./, '');
  let sel = null;
  const marcar = id => {
    sel = sel === id ? null : id;
    svg.classList.toggle('sel', !!sel);
    edges.forEach(e => e.p.classList.toggle('on', !!sel && (e.de === sel || e.a === sel)));
  };
  for (const id in pos) {
    const { x, y, m, g } = pos[id];
    const gr = S('g', { class: 'nodo ' + g, tabindex: '0', role: 'button', 'aria-label': `${corto(id)}: ${m.imports.length} imports` },
      S('title', {}, `${id} · ${m.lineas} líneas`), S('rect', { x: x - 60, y: y - 10, width: 120, height: 20, rx: 4 }),
      S('text', { x, y: y + 3.5, 'text-anchor': 'middle' }, corto(id).length > 22 ? corto(id).slice(0, 21) + '…' : corto(id)));
    gr.addEventListener('click', () => marcar(id));
    gr.addEventListener('keydown', e => { if (e.key === 'Enter' || e.key === ' ') { e.preventDefault(); marcar(id); } });
    gN.append(gr);
  }
  svg.append(gE, gN);
  $main.append(svg, h('details', { style: 'margin-top:1.5rem' }, h('summary', {}, 'Lista de módulos e imports'),
    h('table', { class: 'tabla' }, h('thead', {}, h('tr', {}, h('th', {}, 'Módulo'), h('th', {}, 'Importa'))),
      h('tbody', {}, D.modulos.map(m => h('tr', {}, h('td', {}, h('a', { href: D.meta.repo + m.ruta, rel: 'noopener' }, corto(m.id)), h('br'), h('span', { class: 'faint' }, m.lineas + ' líneas')),
        h('td', {}, m.imports.map(corto).join(', ') || '—')))))));
}

cargar().catch(e => { $main.replaceChildren(h('p', {}, 'No se pudieron cargar los datos: ' + e.message)); });
