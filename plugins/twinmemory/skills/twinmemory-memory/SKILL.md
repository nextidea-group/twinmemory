---
name: twinmemory-memory
description: Utilise la mémoire TwinMemory de l'utilisateur. À appliquer dès qu'il parle de lui-même, de ses projets, clients, collègues, contacts, compétences, décisions, préférences ou échéances, quand il demande « tu te souviens… », « qu'est-ce qu'on avait décidé… », ou quand une réponse dépend de son contexte personnel ou professionnel.
---

# Mémoire TwinMemory

TwinMemory est la mémoire partagée de l'utilisateur (et de son équipe). Elle est accessible par le connecteur
`twinmemory`. Chaque souvenir a une source, une date de validité et un statut : seuls les souvenirs validés
par un humain font foi ; les autres sont « à valider ».

## Avant de répondre
- Si la question touche à une personne, un client, un projet, une compétence, une décision ou une préférence
  de l'utilisateur, cherche d'abord : `twinmemory_get_context` (question en langage naturel) ou
  `twinmemory_search` (mots-clés, tags), puis `twinmemory_get_entity` pour une fiche précise.
- Cite ce que tu utilises (« d'après votre mémoire TwinMemory… ») et signale un souvenir « à valider » ou
  périmé comme tel. Si rien n'est trouvé, dis-le au lieu d'inventer.
- `twinmemory_get_evidence` donne la provenance exacte d'un souvenir si l'utilisateur la demande.

## Pendant la conversation
- Quand l'utilisateur exprime un **fait durable** (décision et sa raison, préférence, information sur une
  personne ou un client, rôle, engagement, échéance, compétence mise en œuvre), enregistre-le avec
  `twinmemory_propose_memory` : une phrase autonome et précise (noms complets, pas de « il » ni « ce
  projet »), avec le sujet et, s'il y en a un, l'objet typés (Person, Client, Organization, Project, Skill).
- Ne demande pas de confirmation pour chaque fait : ils arrivent « à valider » et l'utilisateur les valide
  dans TwinMemory. Mentionne brièvement ce que tu as enregistré.
- N'enregistre pas le bavardage, les hypothèses, ni tes propres suggestions que l'utilisateur n'a pas
  acceptées.

## Jamais
- Aucune donnée confidentielle, en particulier mots de passe, clés d'API, jetons, numéros de carte ou de
  compte, données de santé.
- Ne contourne pas un refus d'accès : si un espace n'est pas autorisé, dis-le.
- Ne présente pas un souvenir « à valider » comme un fait établi.
