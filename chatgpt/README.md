# TwinMemory pour ChatGPT (app — Apps SDK)

L'app ChatGPT utilise le **même serveur MCP** que le plugin Claude : `https://app.twinmemory.com/mcp`,
avec authentification OAuth 2.1 (enregistrement dynamique de client et PKCE). Elle se déclare et se soumet
dans le portail développeur d'OpenAI ; ce dossier contient la fiche et les éléments de revue.

## Fiche
- **Nom** : TwinMemory
- **Sous-titre** : la mémoire partagée de vos projets, clients et équipes
- **Description** : TwinMemory donne à ChatGPT le contexte durable de votre travail — personnes, clients,
  projets, compétences, décisions — et y enregistre les faits importants de vos conversations, chacun avec
  sa source et soumis à votre validation. La même mémoire sert à vos autres assistants.
- **Catégorie** : Productivité
- **Icône** : `../plugins/twinmemory/icon.svg`
- **Confidentialité** : https://app.twinmemory.com/privacy — **Conditions** : https://app.twinmemory.com/terms

## Outils exposés (annotations MCP)
| Outil | Rôle | Lecture seule |
|---|---|---|
| `twinmemory_list_workspaces` | Lister les mémoires accessibles | oui |
| `twinmemory_search` | Rechercher dans la mémoire | oui |
| `twinmemory_directory` | Consulter le répertoire (personnes, clients, projets) | oui |
| `twinmemory_get_context` | Contexte pour une question | oui |
| `twinmemory_get_evidence` | Provenance d'un souvenir | oui |
| `twinmemory_get_entity` | Fiche d'une entité | oui |
| `twinmemory_propose_memory` | Proposer un souvenir (« à valider ») | non |
| `twinmemory_import_memories` | Importer ce que l'assistant sait (« à valider ») | non |

Aucun outil ne supprime ni ne modifie de souvenir existant.

## Instructions recommandées (à coller dans la fiche ou les instructions de l'app)
Voir la skill du plugin Claude : `../plugins/twinmemory/skills/twinmemory-memory/SKILL.md` — mêmes règles
(chercher avant de répondre, enregistrer les faits durables, jamais de secret).

## Revue OpenAI
- Scénarios de test : « Que sais-tu de mes projets en cours ? », « Retiens que mon client principal est Acme »,
  « D'où vient cette information ? ».
- **Les identifiants du compte de démonstration ne figurent jamais dans ce dépôt** : ils sont saisis
  uniquement dans le portail de soumission.

## Prochaine étape (côté serveur, hors de ce dépôt)
Composants d'interface Apps SDK (carte de souvenirs avec sources, graphe de compétences) servis par le
serveur MCP de TwinMemory.
