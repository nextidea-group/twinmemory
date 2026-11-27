# TwinMemory — plugins pour assistants IA

Plugins publics de [TwinMemory](https://twinmemory.com), la mémoire partagée, versionnée et gouvernée pour vos
assistants IA. Ce dépôt ne contient que les plugins (manifestes, instructions, icônes) : aucun code serveur,
aucune configuration d'infrastructure, aucun identifiant.

| Dossier | Pour | État |
|---|---|---|
| [`plugins/twinmemory`](plugins/twinmemory) | Claude (claude.ai, Cowork, Claude Code) | 0.1.0, non soumis |
| [`chatgpt`](chatgpt) | ChatGPT (Apps SDK) | fiche prête, non soumise |

Les deux se connectent au serveur MCP de TwinMemory (`https://app.twinmemory.com/mcp`) avec votre compte, en
OAuth. Un compte TwinMemory est nécessaire.

## Installation dans Claude Code
```
/plugin marketplace add nextidea-group/twinmemory
/plugin install twinmemory@twinmemory
```

## Contribuer sans fuite
Ce dépôt est public. Avant chaque commit, `scripts/check-secrets.sh` refuse tout ce qui ressemble à un secret
(clés, jetons, mots de passe, adresses e-mail, adresses IP, noms d'hôtes internes). Activez-le une fois :
`git config core.hooksPath .githooks`. La même vérification tourne sur chaque push (GitHub Actions).

## Licence
MIT
