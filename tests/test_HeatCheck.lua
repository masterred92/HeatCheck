-- Heat Check: Pyroblasts sorted hot / warm / cold by the stacks they used, capped crits, and the cast-time read
-- used when the buff is hidden in combat.
package.path = "./tests/?.lua;" .. package.path
local M = require("mock_wow")
M.install()
require("mock_spec").install(M)
local check = M.check
M.class = "MAGE"; M.trees = { { 8, "Fire", 31 } }
M.castTimes[11366] = 6000
M.readable()
local ns = M.loadAddon(".", "HeatCheck"); local E = ns.E
M.fire("PLAYER_LOGIN")
check(E.mode == "aura" and E.Base("pyro") == 6000, "aura mode; normal Pyroblast cast time learned at login")
M.combatStart()
M.buff(400625, 1, 20); M.cast(11366, "p1", true)
M.unbuff(400625); M.advance(0.5)
check(E.fight.warm == 1 and E.fight.spent == 1 and E.fight.wasted == 0, "Pyro at 1 stack: warm, spent, nothing wasted")
M.buff(400625, 1, 20); M.buff(400625, 3, 20)
check(E.fight.gained == 4 and E.proc.stacks == 3, "stacks build to 3 (a Fire Blast crit gives 2)")
M.advance(2); M.buff(400625, 3, 20)
check(E.fight.capped == 1 and E.fight.wasted == 1, "a crit at 3 stacks is capped: 1 stack wasted")
M.cast(11366, "p2", true); M.unbuff(400625); M.advance(0.5)
check(E.fight.hot == 1, "Pyro at 3 stacks: hot")
M.cast(11366, "p3", true)
check(E.fight.cold == 1 and E.fight.pyros == 3, "Pyro with no stacks: cold")
M.cast(133); M.cast(2948)
check(E.fight.builders == 2, "Fireball and Scorch counted as builders")
M.combatEnd({ { 11366, 3000 }, { 412545, 1000 }, { 133, 1000 } }, 5000)
check(E.lastFight.groups.pyro == 3000 and E.lastFight.groups.ignite == 1000 and E.lastFight.avg == 1000, "Pyro and Ignite shares, Pyro average")
-- buff hidden in combat: stacks come from the cast time
M.hidden(); E.EvaluateMode()
check(E.mode == "speed", "hidden buff: speed mode")
M.combatStart()
M.castTimes[11366] = 1500; M.cast(11366, "s1", true)
M.castTimes[11366] = 4500; M.cast(11366, "s2", true)
M.castTimes[11366] = 6000; M.cast(11366, "s3", true)
check(E.fight.hot == 1 and E.fight.warm == 1 and E.fight.cold == 1 and E.fight.spent == 2, "1.5s hot, 4.5s warm, 6s cold")
check(E.fight.inferred, "fight marked as read from cast times")
M.done("test_HeatCheck")
