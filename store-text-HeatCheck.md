# Heat Check: store text (CurseForge / Wago)

## Summary (under 100 characters)
Heating Up counter for Fire Mages: hot Pyros, wasted stacks, Pyroblast and Ignite share.

## Description
**Heat Check** is a small Heating Up counter for Fire Mages on WoW: Forever.

Heating Up counter for Fire Mages: flashes HEATING UP! with your stacks, sorts every Pyroblast hot, warm or cold, counts stacks lost to the cap or the clock, then Pyroblast and Ignite share from the game's own damage meter.

### How the numbers work
- Every non-periodic crit with Fireball, Frostfire Bolt, Fire Blast or Scorch gives a Heating Up stack (a Fire Blast crit gives 2). Each stack makes your next Pyroblast 25% faster, up to 3 stacks, for 20 seconds.
- Every Pyroblast is sorted by the stacks it used: **hot** (3 stacks, the 1.5 sec Pyro), **warm** (1 or 2) or **cold** (none).
- **Wasted** stacks: crits that land while you already sit at 3 (capped), and stacks that run out.
- After combat: Pyroblast's share of your damage and its average hit, plus Ignite's share, read from Blizzard's own damage meter.
- When the client hides the buff in combat, Heat Check reads the stacks from Pyroblast's cast time instead (every stack is 25% off the normal cast time it learns from your own casts). Gains and wasted stacks are only counted when the buff can be seen. When the buff is hidden, the learned normal cast time is scaled by UnitSpellHaste when that stat can be read. In combat the game may hide it, so a haste change mid-fight can be misread until it can be read again.

Nothing is guessed: damage and healing come from Blizzard's own meter after the fight, because the game keeps them secret during it.

### Features
- HEATING UP! flash with your stack count and the seconds left
- Hot / warm / cold Pyroblast tally per fight and per session
- Capped and expired stacks counted as wasted
- Pyroblast and Ignite share and Pyro average after every fight
- Best Pyro average of the session, with its own sound
- Fight and session counts that survive a reload
- Finds its own spell IDs on the first proc (by name and behaviour) and remembers them, nothing to set up
- Idle fade, compact strip, click-through and a right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's. No libraries to install.

### Slash commands
- `/heat` (or `/heatcheck`): help
- `/heat test`: 10-second preview of the proc look
- `/heat lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size [w] [h]`, `show` / `hide`
- `/heat sound every|spend|record|off`, `/heat soundfile theme|<name>`
- `/heat fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/heat meter`: what the damage meter shows for your last fight
- `/heat relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/heat learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/heat theme`, `debug`, `report`, `reset` (clears the session)
