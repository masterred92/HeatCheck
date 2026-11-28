-- Heat Check: Heating Up / Pyroblast counter for Fire Mages on WoW: Forever. Written from scratch (MIT).
--
-- Forever's talent (official Mage deep dive; wowforeverbuilder, client text): non-periodic crits with Fireball,
-- Frostfire Bolt, Fire Blast and Scorch each cut your next Pyroblast's cast time by 25%, stacking 3 times (1.5 sec at
-- 3 stacks); the stacks last 20 seconds. Client data (wago.tools db2, build 1.60.1.71037): Heating Up talent 400624,
-- the stacking buff 400625 (3 stacks, 20 sec, -25% cast time each). Pyroblast ranks 11366, 12505, 12522-12526, 18809;
-- Ignite 11119 (talent), 412538 (periodic) and 412545 (damage).
--
-- What it counts: stacks gained, Pyroblasts cast at 3 stacks ("hot"), at 1-2 ("warm") and with none ("cold"),
-- stacks wasted when they run out or a crit lands while you already sit at 3, then Pyroblast and Ignite share.
-- When the buff is hidden in combat, the stacks a Pyroblast used are read from its cast time instead ("speed" mode):
-- every stack is 25% off the normal cast time the addon learns from your own casts.
local _, ns = ...
local L = ns.Core.L
local S = {}
ns.SPEC = S

S.id, S.title, S.class, S.specSkillLine = "HeatCheck", "Heat Check", "MAGE", 8
S.global, S.db = "KennyHeatCheck", "KennyHeatCheckDB"
S.slash = { "/heat", "/heatcheck" }
S.frameIcon = "Interface\\Icons\\Spell_Fire_Fireball02" -- Pyroblast's own icon
S.PYRO = { 11366, 12505, 12522, 12523, 12524, 12525, 12526, 18809 }
S.BUILDERS = { 133, 143, 145, 3140, 8400, 8401, 8402, 10148, 10149, 10150, 10151, 25306, -- Fireball
  401502, 1237312, 1237313, -- Frostfire Bolt
  2948, 8444, 8445, 8446, 10205, 10206, 10207, -- Scorch
  2136, 2137, 2138, 8412, 8413, 10197, 10199, 400616, 400618, 400619, 400620, 400621, 400622, 400623 } -- Fire Blast
S.proc = { auras = { 400625 }, auraNames = { ["Heating Up"] = true }, max = 3, seconds = 20, consumeAll = true }
S.speedMode = "speed"
S.counters = { "pyros", "hot", "warm", "cold", "builders" }
S.meter = { type = "damage", main = "pyro", avgOf = "pyros", mainName = L["Pyroblast"],
  groups = { { key = "pyro", label = L["Pyroblast"], ids = S.PYRO },
             { key = "ignite", label = L["Ignite"], ids = { 412545, 412538, 1234540 }, show = true } } }
S.text = { up = L["HEATING UP!"], spent = L["HOT PYRO!"], wasted = L["HEAT LOST"], waiting = L["Waiting for Heating Up..."],
  gainedL = L["stacks"], spentL = L["Pyros"], classOnly = L["this box only shows on a Mage."],
  noLine = L["No Pyroblast meter line: counting procs only."] }
S.sounds = { fire = 568461, arcane = 568678, frost = 569378 }
S.theme = { frame = "E8641E", title = "FFD8B0", accent = "FF9A2E", bg = { 0.07, 0.03, 0.01 }, sound = 568461, order = { 237, 8, 6 },
  trees = { [237] = { accent = "D070FF", sound = 568678 }, [8] = { accent = "FF7A1A", sound = 568461 },
            [6] = { accent = "9FE7FF", sound = 569378 } } }

local PYRO, BUILD = {}, {}
for _, id in ipairs(S.PYRO) do PYRO[id] = true end
for _, id in ipairs(S.BUILDERS) do BUILD[id] = true end
S.known = PYRO
-- A Pyroblast or builder by ID, or by name for a rank the list lacks.
local function isPyro(E, id) return PYRO[id] or E.Like(id, 11366) end
local function isBuilder(E, id) return BUILD[id] or E.Like(id, 133) or E.Like(id, 2948) or E.Like(id, 2136) or E.Like(id, 401502) end
local pending = {} -- castGUID -> stacks the Pyroblast was started with

-- Stacks a Pyroblast was cast with: from the buff when it can be read, else from its cast time.
function S.StacksFor(E, spellID)
  if E.mode == "aura" then return E.proc.stacks end
  local ct, base = E.CastTime(spellID), E.ExpectedBase("pyro")
  if not (ct and base and base > 0) then return nil end
  return math.max(0, math.min(3, math.floor((1 - ct / base) / 0.25 + 0.5)))
end

function S.OnCastStart(E, spellID, guid)
  if not isPyro(E, spellID) then return end
  if not E.proc.up then E.NoteBase("pyro", E.CastTime(spellID)) end
  pending[guid or "?"] = S.StacksFor(E, spellID)
end

function S.OnCast(E, spellID, guid)
  if isBuilder(E, spellID) then E.Bump("builders") return end
  if not isPyro(E, spellID) then return end
  local n = pending[guid or "?"]
  pending[guid or "?"] = nil
  if n == nil and E.mode == "aura" then n = E.proc.stacks end
  E.Bump("pyros")
  if n == nil then return end -- the client showed neither the buff nor a readable cast time
  if n >= 3 then E.Bump("hot") elseif n >= 1 then E.Bump("warm") else E.Bump("cold") end
  if n >= 1 then
    if E.mode ~= "aura" then E.fight.inferred = true end
    E.Spend(n)
  end
end

function S.OnCastCancel(_, guid) pending[guid or "?"] = nil end

function S.OnLogin(E) if not E.proc.up then E.NoteBase("pyro", E.CastTime(11366)) end end

function S.FightLine(_, f)
  return ("|cffffd100%s:|r %d %s, %d %s, %d %s"):format(L["Pyros"], f.hot or 0, L["hot"], f.warm or 0, L["warm"], f.cold or 0, L["cold"])
end

function S.StateLines(E)
  return { ("Pyroblast normal cast time learned: %s ms"):format(tostring(E.Base("pyro"))) }
end
