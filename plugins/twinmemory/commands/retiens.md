---
description: Enregistrer un fait durable dans TwinMemory
argument-hint: "[fait à retenir]"
---

Enregistre dans TwinMemory le fait suivant : $ARGUMENTS

Reformule-le en une phrase autonome et précise, identifie le sujet (et l'objet s'il y en a un) avec leur type,
puis appelle `twinmemory_propose_memory`. N'enregistre jamais de secret (mot de passe, clé, numéro de carte).
Confirme en une ligne ce qui a été enregistré et rappelle qu'il est « à valider » dans TwinMemory.
