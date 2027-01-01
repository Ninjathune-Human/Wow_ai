-- Auras lues par WarClaude - FA. Identifiants de sorts : rang 1, données du client Forever.
-- Après chaque modification : augmenter REV (AAMMJJHHMMSS), puis /reload en jeu.
WarClaudeFA.userFileLoaded = true

-- Actif d'office ; /warclaude off reste respecté.
WarClaudeFADB = WarClaudeFADB or {}
if WarClaudeFADB.enabled == nil then WarClaudeFADB.enabled = true end

-- Cache le suivi des temps de recharge du jeu (option de ForeverAuras), sans le couper : les alertes en dépendent.
if ForeverAurasSaved and ForeverAurasSaved.cdmHideBlizzard == nil then ForeverAurasSaved.cdmHideBlizzard = true end

local H = WarClaudeFA.helpers
local CLASS = "WARRIOR"
local REV = 270101175000

local function icon(slug, name, spellId, glow)
  return { id = "WC - " .. name, uid = "WARCLAUDE-war-" .. slug, spellId = spellId, name = name, usableGlow = glow }
end

-- Une icône n'apparaît que si le personnage connaît le sort.
H.Hud{
  class = CLASS,
  rev = REV,
  bar = { id = "WC - Rage", uid = "WARCLAUDE-war-rage", resource = "rage" },
  rows = {
    { -- connus au niveau 12
      icon("charge", "Charge", 100),
      icon("thunderclap", "Thunder Clap", 6343),
      icon("overpower", "Overpower", 7384, true),
      icon("bloodrage", "Bloodrage", 2687),
      icon("shieldbash", "Shield Bash", 72),
    },
    { -- niveaux 14 à 28
      icon("revenge", "Revenge", 6572, true),
      icon("shieldblock", "Shield Block", 2565),
      icon("victoryrush", "Victory Rush", 402927, true),
      icon("retaliation", "Retaliation", 20230),
      icon("execute", "Execute", 5308, true),
      icon("shieldwall", "Shield Wall", 871),
    },
    { -- niveau 30 et plus
      icon("berserkerrage", "Berserker Rage", 18499),
      icon("whirlwind", "Whirlwind", 1680),
      icon("pummel", "Pummel", 6552),
      icon("deathwish", "Death Wish", 12328),
      icon("mortalstrike", "Mortal Strike", 12294),
      icon("bloodthirst", "Bloodthirst", 23881),
      icon("shieldslam", "Shield Slam", 23922),
    },
  },
}

-- Alerte en combat quand le cri manque.
H.BuffTracker{
  id = "WC - Battle Shout Missing", uid = "WARCLAUDE-war-battleshout",
  spellIds = { 6673 }, class = CLASS, knownSpell = 6673, slot = 1, rev = REV,
}

-- Affaiblissements posés sur la cible, décompte sur les dernières secondes.
H.DebuffTracker{
  id = "WC - Rend", uid = "WARCLAUDE-war-rend",
  spellIds = { 772 }, class = CLASS, slot = 1, countdownAt = 5, rev = REV,
}
H.DebuffTracker{
  id = "WC - Hamstring", uid = "WARCLAUDE-war-hamstring",
  spellIds = { 1715 }, class = CLASS, slot = 2, countdownAt = 5, rev = REV,
}
