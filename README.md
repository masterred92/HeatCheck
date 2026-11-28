# Heat Check

Heating Up counter for Fire Mages: flashes HEATING UP! with your stacks, sorts every Pyroblast hot, warm or cold, counts stacks lost to the cap or the clock, then Pyroblast and Ignite share from the game's own damage meter.

Made for **WoW: Forever** (client 1.60.1, Interface 16001). It only shows for a Mage; the colours and alert sound follow the talent tree you have the most points in.

## How the numbers work
- Every non-periodic crit with Fireball, Frostfire Bolt, Fire Blast or Scorch gives a Heating Up stack (a Fire Blast crit gives 2). Each stack makes your next Pyroblast 25% faster, up to 3 stacks, for 20 seconds.
- Every Pyroblast is sorted by the stacks it used: **hot** (3 stacks, the 1.5 sec Pyro), **warm** (1 or 2) or **cold** (none).
- **Wasted** stacks: crits that land while you already sit at 3 (capped), and stacks that run out.
- After combat: Pyroblast's share of your damage and its average hit, plus Ignite's share, read from Blizzard's own damage meter.
- When the client hides the buff in combat, Heat Check reads the stacks from Pyroblast's cast time instead (every stack is 25% off the normal cast time it learns from your own casts). Gains and wasted stacks are only counted when the buff can be seen. When the buff is hidden, the learned normal cast time is scaled by UnitSpellHaste when that stat can be read. In combat the game may hide it, so a haste change mid-fight can be misread until it can be read again.

Damage and healing numbers are never guessed: in combat the game keeps them secret from addons, so they are read from Blizzard's own meter once the fight ends. If a number can't be read, the box says so.

## Features
- HEATING UP! flash with your stack count and the seconds left
- Hot / warm / cold Pyroblast tally per fight and per session
- Capped and expired stacks counted as wasted
- Pyroblast and Ignite share and Pyro average after every fight
- Best Pyro average of the session, with its own sound
- Fight and session counts, saved between sessions (`KennyHeatCheckDB`)
- Finds its own spell IDs: on the first proc it matches the real buff or cast by name and behaviour and saves it, so nothing needs setting up
- Idle fade, compact strip, click-through when locked, right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's.

## Slash commands
- `/heat` (or `/heatcheck`): help
- `/heat test`: 10-second preview of the proc look
- `/heat lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size <w> <h>`, `show` / `hide`
- `/heat sound every|spend|record|off`, `/heat soundfile theme|<name>`
- `/heat fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/heat meter`: what the damage meter shows for your last fight
- `/heat relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/heat learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/heat theme`, `debug`, `report`, `reset` (clears the session)

## Development
`tests/run.sh <path to wow-ui-source, forever branch>` runs `luac -p`, luacheck, the locale check, the mock-client tests and the checks against Blizzard's Forever API docs.

## License
MIT, see [LICENSE](LICENSE).
