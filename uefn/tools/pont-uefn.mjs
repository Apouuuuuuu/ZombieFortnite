// Pont entre l'appli Claude (stdio) et le serveur MCP de UEFN (HTTP local).
// Lancé tout seul par Claude, voir claude_desktop_config.json. Aucune dépendance.
// Journal : Saved/pont-uefn.log dans le dossier du projet.

import http from 'node:http';
import fs from 'node:fs';
import path from 'node:path';
import { fileURLToPath } from 'node:url';

const CIBLE = new URL(process.argv[2] || 'http://127.0.0.1:8000/mcp');
const DOSSIER = path.join(path.dirname(fileURLToPath(import.meta.url)), '..', 'Saved');
const JOURNAL = path.join(DOSSIER, 'pont-uefn.log');
const ATTENTE_UEFN = 45_000;       // au démarrage, temps laissé à UEFN pour répondre
const DELAI_MAX = 10 * 60_000;     // une action longue dans l'éditeur (compilation...)

function noter(...morceaux) {
  try {
    fs.mkdirSync(DOSSIER, { recursive: true });
    const trop = fs.existsSync(JOURNAL) && fs.statSync(JOURNAL).size > 2_000_000;
    fs.writeFileSync(JOURNAL, `${new Date().toISOString()} [${process.pid}] ${morceaux.join(' ')}\n`,
      { flag: trop ? 'w' : 'a' });
  } catch { /* le journal ne doit jamais bloquer le pont */ }
}
const court = (texte) => String(texte).slice(0, 600);
const pause = (ms) => new Promise((ok) => setTimeout(ok, ms));
const versClaude = (message) => process.stdout.write(JSON.stringify(message) + '\n');

let session = null;      // identifiant donné par UEFN
let version = null;      // version du protocole acceptée par UEFN
let ouverture = null;    // premier message de Claude, rejoué si UEFN redémarre
let reouverture = null;

// Envoie un message à UEFN. Appelle recevoir() pour chaque message renvoyé.
function envoyer(message, recevoir) {
  return new Promise((ok, echec) => {
    const corps = Buffer.from(JSON.stringify(message), 'utf8');
    const entetes = {
      'Content-Type': 'application/json',
      'Accept': 'application/json, text/event-stream',
      'Content-Length': corps.length,
    };
    if (session && message.method !== 'initialize') {
      entetes['Mcp-Session-Id'] = session;
      if (version) entetes['MCP-Protocol-Version'] = version;
    }
    const requete = http.request(CIBLE, { method: 'POST', headers: entetes, agent: false }, (reponse) => {
      const flux = String(reponse.headers['content-type'] || '').includes('text/event-stream');
      const identifiant = reponse.headers['mcp-session-id'];
      if (message.method === 'initialize' && identifiant) session = String(identifiant);
      noter('UEFN', message.method || 'réponse', 'HTTP', reponse.statusCode, reponse.headers['content-type'] || '-');

      let texte = '', fini = false;
      const terminer = () => { if (!fini) { fini = true; ok({ statut: reponse.statusCode, texte }); } };
      const lire = (json) => {
        const recu = JSON.parse(json);
        for (const m of Array.isArray(recu) ? recu : [recu]) {
          recevoir(m);
          if (m.id !== undefined && m.id === message.id && !m.method) terminer();
        }
      };
      reponse.setEncoding('utf8');
      reponse.on('data', (morceau) => {
        texte += morceau;
        if (!flux || reponse.statusCode >= 400) return;
        texte = texte.replace(/\r\n/g, '\n');
        let coupe;
        while ((coupe = texte.indexOf('\n\n')) >= 0) {
          const donnees = texte.slice(0, coupe).split('\n')
            .filter((l) => l.startsWith('data:')).map((l) => l.slice(5).trimStart()).join('\n');
          texte = texte.slice(coupe + 2);
          if (donnees) { try { lire(donnees); } catch (e) { noter('flux illisible', court(donnees)); } }
        }
      });
      reponse.on('end', () => {
        if (!flux && reponse.statusCode < 400 && texte.trim()) {
          try { lire(texte); } catch (e) { noter('réponse illisible', e.message, court(texte)); }
        }
        terminer();
      });
      reponse.on('error', (e) => { if (!fini) { fini = true; echec(e); } });
    });
    requete.setTimeout(DELAI_MAX, () => requete.destroy(new Error('UEFN ne répond plus')));
    requete.on('error', echec);
    requete.end(corps);
  });
}

// Rouvre une session quand UEFN a été fermé puis relancé.
function rouvrir() {
  reouverture ??= (async () => {
    noter('nouvelle session UEFN');
    session = null;
    await envoyer({ ...ouverture, id: 'pont-reouverture' }, (m) => { version = m.result?.protocolVersion ?? version; });
    await envoyer({ jsonrpc: '2.0', method: 'notifications/initialized' }, () => {});
  })().finally(() => { reouverture = null; });
  return reouverture;
}

async function traiter(message) {
  const attendu = message.id !== undefined && message.method !== undefined;
  let repondu = false;
  const recevoir = (m) => {
    if (m.id === message.id && !m.method) {
      repondu = true;
      if (message.method === 'initialize') version = m.result?.protocolVersion ?? null;
      if (m.error) noter('erreur UEFN', message.method, court(JSON.stringify(m.error)));
    }
    versClaude(m);
  };
  noter('Claude', message.method || 'réponse', message.id ?? '');
  let probleme = '';
  try {
    if (message.method === 'initialize') ouverture = message;
    const limite = Date.now() + ATTENTE_UEFN;
    let resultat;
    for (;;) {
      try { resultat = await envoyer(message, recevoir); break; }
      catch (e) {
        if (message.method !== 'initialize' || repondu || Date.now() > limite) throw e;
        noter('UEFN pas encore prêt :', e.code || e.message);
        await pause(2000);
      }
    }
    // 400 ou 404 : session inconnue, UEFN a sûrement redémarré.
    if (!repondu && [400, 404].includes(resultat.statut) && ouverture && message.method !== 'initialize') {
      noter('session refusée', resultat.statut, court(resultat.texte));
      await rouvrir();
      resultat = await envoyer(message, recevoir);
    }
    if (resultat.statut >= 400) { probleme = `UEFN a répondu HTTP ${resultat.statut} ${court(resultat.texte)}`; }
    else if (!repondu) probleme = 'UEFN a fermé la connexion sans répondre';
  } catch (e) {
    probleme = e.code === 'ECONNREFUSED'
      ? 'UEFN est fermé ou son serveur MCP est arrêté'
      : `Connexion à UEFN impossible : ${e.code || ''} ${e.message}`;
  }
  if (probleme && (attendu && !repondu)) {
    noter('échec', message.method, probleme);
    versClaude({ jsonrpc: '2.0', id: message.id, error: { code: -32000, message: probleme } });
  }
}

// L'ouverture et les notifications passent dans l'ordre, le reste peut se chevaucher.
let ordre = Promise.resolve();
const enCours = new Set();
let tampon = '';
process.stdin.setEncoding('utf8');
process.stdin.on('data', (morceau) => {
  tampon += morceau;
  let fin;
  while ((fin = tampon.indexOf('\n')) >= 0) {
    const ligne = tampon.slice(0, fin).trim();
    tampon = tampon.slice(fin + 1);
    if (!ligne) continue;
    let message;
    try { message = JSON.parse(ligne); } catch { noter('ligne illisible de Claude', court(ligne)); continue; }
    const travail = ordre.then(() => traiter(message));
    enCours.add(travail);
    travail.finally(() => enCours.delete(travail));
    if (message.method === 'initialize' || message.id === undefined) ordre = travail;
  }
});
process.stdin.on('end', async () => {
  await Promise.race([Promise.allSettled([...enCours]), pause(3000)]);
  noter('arrêt : Claude a fermé le pont');
  process.exit(0);
});
process.stdout.on('error', () => process.exit(0));
process.on('uncaughtException', (e) => noter('erreur imprévue', e.stack));
process.on('unhandledRejection', (e) => noter('erreur imprévue', e?.stack || e));
noter('démarrage, Node', process.version, 'vers', CIBLE.href);
