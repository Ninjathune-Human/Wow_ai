# Auras WarClaude - FA

Ce dossier est un addon World of Warcraft: Forever. Il contient les auras que WarClaude - FA crée dans ForeverAuras.

- Ne modifier que `ClaudeAuras.lua`. Les fonctions disponibles (`H.Hud`, `H.BuffTracker`, `H.DebuffTracker`, `H.WeaponEnchantAlert`, `H.CooldownIcon`) sont documentées dans `../WarClaudeFA/ClaudeHelpers.lua` : le lire avant d'écrire, ne jamais le modifier.
- Sorts : rang 1. Vérifier chaque identifiant dans `../ForeverAuras/SecretAuraRanks.lua` ou `../ForeverAuras/SpellNameData.lua`, ne jamais le deviner.
- Garder les `id` et `uid` existants. À chaque modification, mettre `REV` à la date courante (AAMMJJHHMMSS) : sans cela, l'aura n'est pas mise à jour si le joueur l'a déplacée.
- Ne jamais écrire dans `WTF/` : le jeu écrase ces fichiers.
- Terminer en demandant au joueur de taper `/reload`.
