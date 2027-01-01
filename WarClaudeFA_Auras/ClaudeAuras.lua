-- Auras lues par WarClaude - FA. Identifiants de sorts : rang 1, données du client Forever.
-- Après chaque modification : augmenter REV (AAMMJJHHMMSS), puis /reload en jeu.
WarClaudeFA.userFileLoaded = true

-- Actif d'office ; /warclaude off reste respecté.
WarClaudeFADB = WarClaudeFADB or {}
if WarClaudeFADB.enabled == nil then WarClaudeFADB.enabled = true end

local H = WarClaudeFA.helpers
local CLASS = "WARRIOR"
local REV = 270101173000

local function icon(slug, name, spellId, glow)
  return { id = "WC - " .. name, uid = "WARCLAUDE-war-" .. slug, spellId = spellId, name = name, usableGlow = glow }
end

-- Une icône n'apparaît que si le personnage connaît le sort.
H.Hud{
  class = CLASS,
  rev = REV,
  bar = { id = "WC - Rage", uid = "WARCLAUDE-war-rage", resource = "rage" },
  rows = {
    {
      icon("charge", "Charge", 100),
      icon("thunderclap", "Thunder Clap", 6343),
      icon("overpower", "Overpower", 7384, true),
      icon("victoryrush", "Victory Rush", 402927, true),
      icon("execute", "Execute", 5308, true),
      icon("whirlwind", "Whirlwind", 1680),
    },
    {
      icon("bloodrage", "Bloodrage", 2687),
      icon("shieldbash", "Shield Bash", 72),
      icon("revenge", "Revenge", 6572, true),
      icon("shieldblock", "Shield Block", 2565),
      icon("berserkerrage", "Berserker Rage", 18499),
      icon("pummel", "Pummel", 6552),
    },
    {
      icon("mortalstrike", "Mortal Strike", 12294),
      icon("bloodthirst", "Bloodthirst", 23881),
      icon("shieldslam", "Shield Slam", 23922),
      icon("deathwish", "Death Wish", 12328),
      icon("retaliation", "Retaliation", 20230),
      icon("shieldwall", "Shield Wall", 871),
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
