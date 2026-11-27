# TwinMemory pour Claude

TwinMemory donne à Claude une mémoire partagée, versionnée et gouvernée. Avec ce plugin, Claude retrouve le
contexte de vos projets, clients, collègues et compétences avant de répondre, et enregistre dans votre mémoire
les faits durables qui ressortent de vos conversations : décisions, préférences, engagements, échéances.
Chaque souvenir garde sa source et reste « à valider » tant que vous ne l'avez pas validé dans TwinMemory.

## Contenu
- **Connecteur** `twinmemory` : serveur MCP distant de TwinMemory (connexion OAuth avec votre compte).
- **Skill** `twinmemory-memory` : quand chercher dans la mémoire, quoi y enregistrer, ce qu'il ne faut jamais
  y mettre (aucun secret).
- **Commandes** : `contexte` (synthèse d'un sujet), `retiens` (enregistrer un fait), `memo` (pense-bête ou
  tâche), `synchroniser-profil` (envoyer ce que Claude sait déjà de vous).

## Installation
1. Installez le plugin depuis le répertoire Claude (ou, dans Claude Code :
   `/plugin marketplace add nextidea-group/twinmemory` puis `/plugin install twinmemory@twinmemory`).
2. Ouvrez l'onglet **Connecteurs** du plugin, cliquez sur **Se connecter** et autorisez l'accès à vos espaces
   de mémoire TwinMemory.
3. Essayez : « Que sais-tu de mes projets en cours ? » ou `/twinmemory:retiens Mon client principal est Acme`.

Un compte TwinMemory est nécessaire.

## Données échangées
- Claude envoie à TwinMemory vos questions de recherche et les faits qu'il propose d'enregistrer ; TwinMemory
  lui renvoie les souvenirs des espaces que vous avez autorisés.
- Rien d'autre n'est envoyé ailleurs. TwinMemory ne conserve pas les conversations, seulement les faits
  proposés, chacun avec son auteur et sa date. Vous pouvez révoquer l'accès à tout moment dans TwinMemory.
- Politique de confidentialité : https://app.twinmemory.com/privacy

## Licence
MIT — voir [LICENSE](LICENSE).
