# Want to help?

Nice, a second pair of eyes is always welcome. You don't have to write code: telling me something looks off is just as useful.

## Something's not working

[Open an issue](https://github.com/eulerror/BuffSteward/issues/new) with as much of this as you have:

- What you did, what happened, and what you expected instead
- Your class and level, and whether you were solo, in a party, in a raid or in a battleground
- Whether you were in combat. The game hides some buffs from addons in a fight, so this one matters a lot.
- The error message, if there was one. `/console scriptErrors 1` makes the game show them.
- Which version you're on. The CurseForge app shows it, and so does the `## Version` line in `BuffSteward.toc`.

A screenshot helps too. Crop or blur the names of other players first, if you can.

**Please don't attach a raw combat log.** It has the names of everyone who was around you, and they didn't sign up for that. If a line or two matters, paste those with the names taken out.

## You want to change something

For anything bigger than a small fix, open an issue first. This is a rebuild, so what you're missing may already be planned. The [milestones](https://github.com/eulerror/BuffSteward/milestones) show what's coming, and when.

Then fork the repo, make a branch, and put your copy in your `AddOns` folder. The [README](README.md#trying-it-anyway) shows how, just use your fork's address. In game, `/reload` picks up most changes. If you touched the `.toc`, restart WoW.

### Things to know about Forever

- It isn't Classic. Spells and functions you'd expect can be missing or work differently, so check in game before you count on one.
- Some values the game gives you are secret: comparing or testing one is an error. It happens mostly in combat, so try your change in a fight too.
- When you use a new WoW function, add it to the list in `.luacheckrc`.
- When you add a file, list it in the `.toc`, or WoW won't load it.
- Don't rename a setting or `BuffStewardDB`. Players would lose what they've set up.

### Before you open a PR

Run these three from the project folder:

```shell
busted
stylua .
luacheck .
```

[busted](https://lunarmodules.github.io/busted/) runs the tests and needs Lua 5.1, the version WoW uses. [StyLua](https://github.com/JohnnyMorganz/StyLua/releases) tidies up the formatting. [luacheck](https://github.com/lunarmodules/luacheck/releases) looks for typos and other slips.

On Arch Linux, this gets you all of them:

```shell
sudo pacman -S busted lua51-busted stylua luacheck
```

On Windows, busted takes some work to set up. Feel free to skip it, since the PR runs the same checks for you.

### The PR itself

- One change per PR. Two small ones are easier to look at than one big one.
- Say what it changes and why, and what you tried in game.
- If you change how something is worked out, like who needs a buff, add a test for it. The bar itself doesn't need tests, a screenshot will do.
- If players will notice it, add a line under `[Unreleased]` in the [changelog](CHANGELOG.md).

If it's your first PR here, the checks wait until I've had a look. After that they run on their own, and all of them have to be green before it can go in.

Thanks for helping out. May your group stand still while you buff.
