# BuffSteward

[![Checks](https://github.com/eulerror/BuffSteward/actions/workflows/checks.yml/badge.svg?branch=main)](https://github.com/eulerror/BuffSteward/actions/workflows/checks.yml)
[![Release](https://img.shields.io/github/v/release/eulerror/BuffSteward)](https://github.com/eulerror/BuffSteward/releases/latest)

Who's missing Fortitude? Who's about to lose Kings? And why is it always the rogue?

BuffSteward is a small bar for World of Warcraft: Forever that keeps an eye on your group's buffs. It's for the classes that hand them out: paladins, priests, druids and mages. If you've used Pally Power, you'll feel at home.

## I just want to buff

Get it from [CurseForge](https://www.curseforge.com/wow/addons/buffsteward). It gives you:

- A row for each class in your group, coloured by who has your buff and who doesn't
- The time left, so you can refresh a buff before it runs out
- One click to buff the next person who needs it, skipping anyone out of range
- A different buff for each class, or for that one player who always wants something else
- Your picks shared with other BuffSteward users, so two paladins don't both bring Kings

## So what's in here?

The same addon, rebuilt from scratch, one piece at a time. **There's no bar in this version yet.** So far it loads, remembers your settings and quietly judges your group. Stick with CurseForge until 1.0, and see the [milestones](https://github.com/eulerror/BuffSteward/milestones) for what's coming.

On a class without buffs to give, it goes straight back to sleep.

## Trying it anyway

It uses the same folder as the CurseForge version, so move that one out of `AddOns` first. Then, with WoW closed:

```shell
cd "<your WoW folder>\_forever_\Interface\AddOns"
git clone https://github.com/eulerror/BuffSteward.git
```

Log in on a paladin, priest, druid or mage and type `/dump BuffSteward.version`. If you get a version number back, it's working. To update, run `git pull` in that folder and restart the game.

## How the files fit together

| File | What it does |
| --- | --- |
| `BuffSteward.toc` | Tells WoW which files to load, and in what order |
| `Core/Init.lua` | Runs first, and stops the addon on classes that don't buff |
| `Core/Settings.lua` | The default settings, and loading the ones you saved |
| `spec/` | Tests that run outside the game |

The files share one table, called `ns`. Anything one file needs from another goes in there.

## Something look wrong?

[Open an issue](https://github.com/eulerror/BuffSteward/issues) and tell me what you saw. Ideas are welcome too.

Want to fix it yourself? The [contributing guide](CONTRIBUTING.md) gets you started.

## License

[MIT](LICENSE), so do what you like with it.
