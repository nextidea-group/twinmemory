---
description: Ajouter un pense-bête ou une tâche dans TwinMemory
argument-hint: "[tâche ou pense-bête, échéance éventuelle]"
---

Ajoute ce mémo à TwinMemory : $ARGUMENTS

S'il s'agit d'une chose à faire, utilise `twinmemory_propose_memory` avec `kind: "task"` (sinon `"note"`) et
`tags: ["memo"]`. Si une échéance est mentionnée (« demain », « vendredi », une date), écris-la en clair dans la
phrase avec sa date ISO (ex. « … avant le 2026-12-04 »). Le mémo apparaîtra dans la page Mémos de TwinMemory.
Confirme en une ligne.
