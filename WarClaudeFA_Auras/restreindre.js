// Limite Claude, lance depuis le jeu, aux recherches web et a l'edition de ce dossier : aucune commande.
const fs = require('fs');
const file = process.argv[2];
const cfg = JSON.parse(fs.readFileSync(file, 'utf8'));
cfg.agents.claude.allowedTools = ['WebSearch', 'WebFetch'];
fs.writeFileSync(file, JSON.stringify(cfg, null, 2) + '\n');
