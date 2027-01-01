// Charge WarClaudeFA et ClaudeAuras.lua dans une VM Lua avec un faux ForeverAuras.
// node tests/auras.test.js <dossier AddOns>   (necessite le paquet fengari)
const fs = require('fs'), path = require('path'), assert = require('assert');
const { lua, lauxlib, lualib, to_luastring, to_jsstring } = require('fengari');
const addons = process.argv[2];
const L = lauxlib.luaL_newstate(); lualib.luaL_openlibs(L);
const run = (src, name) => {
  if (lauxlib.luaL_loadbuffer(L, to_luastring(src), null, to_luastring('@' + name)) || lua.lua_pcall(L, 0, 1, 0))
    throw new Error(to_jsstring(lua.lua_tostring(L, -1)));
  const r = lua.lua_tostring(L, -1); lua.lua_settop(L, 0); return r && to_jsstring(r);
};
run(`
STORE, OUT, EV = {}, {}, {}
print = function(...) OUT[#OUT+1] = table.concat({...}, " ") end
strtrim = function(s) return (s:gsub("^%s+", ""):gsub("%s+$", "")) end
strlower = string.lower
SlashCmdList = {}
local function obj() return setmetatable({}, { __index = function(t,k) if k == "RegisterEvent" or k == "SetScript" then return nil end return function() return obj() end end }) end
CreateFrame = function() return { RegisterEvent = function() end, SetScript = function(_, e, fn) if e == "OnEvent" then EV[#EV+1] = fn end end } end
C_Timer = { NewTicker = function(_, fn) fn({ Cancel = function() end }) end, After = function(_, fn) fn() end }
UnitName = function() return "Test", "Guerrier" end
UnitClass = function() return "Guerrier", "WARRIOR" end
UnitLevel = function() return 20 end
TOGGLES = 0
WeakAuras = {
  IsLoginFinished = function() return true end,
  Toggle = function() TOGGLES = TOGGLES + 1 end,
  GetData = function(id) return STORE[id] end,
  Add = function(d)
    assert(d.id and d.uid, "id/uid manquant")
    for _, c in ipairs(d.controlledChildren or {}) do assert(STORE[c], "enfant absent " .. c) end
    STORE[d.id] = d
  end,
}`, 'stubs');
const load = f => run(fs.readFileSync(path.join(addons, f), 'latin1'), f);
load('WarClaudeFA/WarClaudeFA.lua'); load('WarClaudeFA/ClaudeHelpers.lua');
const mine = path.join(__dirname, '..', 'WarClaudeFA_Auras', 'ClaudeAuras.lua');
run(fs.readFileSync(mine, 'latin1'), 'ClaudeAuras.lua');
const count = () => run(`local n=0 for _ in pairs(STORE) do n=n+1 end return tostring(n)`, 't');
if (process.env.OFF) {
  run(`WarClaudeFADB = { enabled = false }`, 'off'); run(fs.readFileSync(mine, 'latin1'), 'ClaudeAuras.lua');
  run(`for _, f in ipairs(EV) do f() end`, 'login'); assert.equal(count(), '0', 'off respecte'); console.log('off respecte'); process.exit(0);
}
run(`for _, f in ipairs(EV) do f() end`, 'login');
assert.equal(count(), '28', 'auras creees a la connexion');
const out = run(`return table.concat(OUT, "\\n")`, 't');
assert(!/FAILED|error|[1-9]\d* failed/.test(out), out);
const report = run(`
local u, n, r = {}, 0, {}
for id, d in pairs(STORE) do
  n = n + 1; assert(not u[d.uid], "uid en double " .. d.uid); u[d.uid] = true
  if d.regionType == "group" then r[#r+1] = id .. " : " .. #d.controlledChildren end
  if d.regionType ~= "group" then assert(STORE[d.parent], "groupe absent " .. id) assert(d.load.class_and_spec.single == 1491, "classe " .. id) end
end
table.sort(r); return n .. " auras\\n" .. table.concat(r, "\\n") .. "\\nreveil des alertes : " .. TOGGLES`, 't');
console.log(report); console.log(out.split('\n').filter(l => /added/.test(l)).join('\n'));
// Chaque sort doit etre un rang 1 de guerrier dans les donnees de ForeverAuras.
if (process.argv[3]) {
  const ranks = fs.readFileSync(path.join(process.argv[3], 'ForeverAuras/SecretAuraRanks.lua'), 'utf8');
  const src = fs.readFileSync(mine, 'utf8');
  const ids = [...src.matchAll(/icon\("\w+", "([^"]+)", (\d+)/g)].map(m => [m[1], m[2]]);
  ids.push(['Battle Shout', '6673'], ['Rend', '772'], ['Hamstring', '1715']);
  for (const [n, id] of ids) assert(new RegExp(`\\{${id}[,}].*-- Warrior / ${n}\\b`).test(ranks), `${n} ${id}`);
  console.log(ids.length + ' sorts verifies');
}
