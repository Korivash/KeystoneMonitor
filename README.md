# ⏱️ Keystone Monitor

![Keystone Monitor icon](keystone.png)

**Know your pace. Track every split. Keep the run in view.**

Keystone Monitor is a movable, customizable World of Warcraft dungeon tracker with a Mythic+ timer, live pace hints, boss splits, deaths, and a full run history. It tracks every 5-player dungeon mode: Follower, Normal, Heroic, Timewalking, Mythic 0, and Mythic+.

While a run is active, Keystone Monitor takes the place of Blizzard's quest tracker with one clean panel, then hands the quest tracker back when the run is over.

**Game version:** World of Warcraft Retail (Midnight), interface 12.1 / 12.1.5. No libraries or other addons needed.

## 🚀 Getting started

1. Install Keystone Monitor and log in. A short five-page setup guide opens on a fresh install: what the panel shows, where to put it, how to use it, and how it should look. A preview of a finished run sits on screen so you can see exactly where the real panel will appear.
2. Drag the panel where you want it on the "Where should it go?" page. It locks again when you leave that page, so a stray click during a run cannot move it.
3. Pick a look (preset, scale, opacity) and you are done. Nothing needs to be started by hand: the panel shows up when a dungeon run starts and hides when you leave.
4. Type `/km` any time for settings and your Run History. `/km setup` opens the guide again.

## 🗝️ Mythic+ at a glance

- **Keystone timer** showing elapsed time against the time limit (for example `20:00/35:00`), with the +1, +2 and +3 chest thresholds. The math is correct when Challenger's Peril is active. The timer turns red once you are over time.
- **Pace hint** that reads your elapsed time plus the death penalty and tells you which chest you are on track for: `PACE: +3`, `PACE: +2`, `PACE: +1`, or `Overtime`.
- **Enemy forces bar** with the exact count and percentage. Once you hit 100% it is marked done with the time you finished forces.
- **Deaths and time penalty**, taken from the game's own death count. The counter turns red as soon as someone dies.
- **Affix icons** with hover tooltips: the active key's affixes during a run, the current weekly affixes outside one.
- **Best-time comparison** against your best timed run for this dungeon, read from Blizzard's Mythic+ run history, with a live plus or minus delta.
- **Boss kill times** next to each objective, with split deltas against your best recorded run (green when ahead, red when behind).
- **Automatic keystone insertion**: open the Font of Power and your keystone is slotted from your bags for you (can be turned off).
- After the last boss the final result stays on the panel (timed, or over time) until you leave the instance.

## 🏰 More than a key timer

Keystone Monitor also tracks Follower, Normal, Heroic, Timewalking, and Mythic 0 dungeons:

- **Full boss roster** from the Encounter Journal the moment you zone in, so you see every boss before you pull it.
- **Live boss progress**: an hourglass while a boss is engaged, a green check and kill time when it dies, and a `Bosses 2 / 4` progress bar.
- **Completion detection**: when the last boss dies the run is marked complete with your total clear time.
- **Personal best clear times** saved per dungeon and difficulty, shown on the panel, with per-boss split deltas on later runs.
- **Party death tracking**, even though these modes have no built-in death counter.
- These modes have no dungeon timer, so no clock is shown by default. Turn on the optional **stopwatch** if you want to speedrun them. Timing always runs quietly in the background to power records and splits.

## 📚 Run history

Open the Run History tab with `/km history`, from the `/km` window, or with the small clock button in the corner of the panel. It has three views:

- **Runs**: your last 100 runs of any mode, with summary tiles (runs, timed rate, best timed key, average deaths), All / Mythic+ / Dungeons filters, key levels colored by tier, a Timed / Depleted / Cleared result, and a full tooltip for each run.
- **Best Timed**: the highest keystone level you have timed in each dungeon and your best time at that level.
- **Highest Key**: the highest keystone level you have completed in each dungeon, timed or over time.

Best Timed and Highest Key come from your full Mythic+ history for the season, not just the last 100 logged runs, and they list every dungeon in the current pool, even ones you have not run yet.

## 💬 Chat and group features

- **New key announcement** (on by default): when you get a genuinely new or upgraded Mythic+ key, including a key from the Great Vault or a vendor, a local chat line shows it as a real, clickable keystone link: `My new Key is [Keystone: Operation: Mechagon (7)]`. It does not fire at login or when your key simply depletes. The "Also broadcast to party chat" sub-option (off by default) sends the same line to your group.
- **Dungeon completion announcement** (off by default): when a tracked run finishes, posts the clear time and deaths to your group, for example `Dungeon Timed in 24:15 - 2 deaths`, `Dungeon Not Timed in 32:40 - 5 deaths`, or `Dungeon Completed in 18:02 - 1 death` for non-keystone modes.
- **`!keys` command**: type `!keys` in party chat and every group member running Keystone Monitor replies with their current key (or "none").
- Group messages go to party, raid, or instance chat (Dungeon Finder groups), whichever fits. If the game blocks an automated chat message, you get the line in your own chat instead of an error.
- **Version check**: Keystone Monitor quietly compares versions with party and guild members who also run it and tells you once if someone has a newer version.

## 🔁 Run recovery

Reloading your UI or briefly stepping out of the instance does not lose your run. Non-keystone runs restore the timer, boss kills, and deaths from a saved snapshot when you come back to the same instance and mode within four hours. Keystone runs read the timer and objectives straight from the game. A crash or disconnect can lose anything the game had not saved to disk yet. If a run ever looks wrong, `/km resetrun` throws away the snapshot and starts tracking fresh.

## ⌨️ Slash commands

| Command | What it does |
|---|---|
| `/km` (also `/keystonemonitor`, `/mplus`) | Open or close the settings window (`menu`, `config`, `options` and `open` do the same) |
| `/km history` | Open the window on the Run History tab |
| `/km unlock` | Unlock the panel so you can drag it (a highlighted "drag to move" strip shows for a few seconds) |
| `/km lock` | Lock the panel in place |
| `/km show` | Keep the panel visible while it is unlocked, even outside a run |
| `/km hide` | Hide the panel outside active runs |
| `/km reset` | Move the panel back to its default position |
| `/km setup` (also `/km tutorial`, `/km guide`) | Open the setup guide |
| `/km resetrun` | Discard the saved snapshot for the current run and start tracking fresh |
| `/km debug` | Turn dungeon mode detection logging on or off |
| `/km debug now` | Print a one-time mode detection report |

Right-click the panel for a small menu with **Settings** and **More from Korivash**.

## ⚙️ Settings

Everything lives in the `/km` window. A search box at the top of the sidebar filters the tabs, and the sidebar can be collapsed.

**General - Core Tracking**
- **Lock tracker position**: stops the panel from being dragged (on by default).
- **Show tracker while unlocked**: keeps the panel on screen while unlocked so you can place it outside a dungeon.
- **Show best timed comparison**: the best time vs current time line in Mythic+.
- **Show pace hints**: the `PACE: +3 / +2 / +1 / Overtime` line.
- **Auto-insert keystone at the font**: slots your key when you open the Font of Power.
- **Show stopwatch in untimed dungeons**: a visible clock in Follower, Normal, Heroic, Timewalking, and Mythic 0 (off by default).
- **Announce dungeon completion in party chat** (off by default).
- **Announce when I get a new Mythic+ key** (on by default), with **Also broadcast to party chat** (off by default).

**General - Advanced**
- **Tracked Dungeon Mode**: Auto (picks the mode from the instance difficulty) or force Follower, Normal, Heroic, Timewalking, Mythic 0, or Mythic+.
- **Preview Scenario**: Live Data, Simulated In-Progress, or Floodgate Completed, so you can style the panel without being in a dungeon.

**General - Help & Feedback**: how to report a bug, and a copyable Discord link.

**Run History**: Runs, Best Timed, and Highest Key (see above).

**Layout**
- **Frame Width** (280 to 760), **Frame Height** (200 to 520), **Frame Scale** (0.70 to 1.80), and **Panel Opacity** (0.00 to 1.00). Opacity only affects the background and border, never the text, so 0.00 gives you floating text with no box (the default).
- **Reset Position** and **Setup guide** buttons.

**Visual**
- **Use class color for accent**, or set your own colors for Accent, Background, Border, Text, Timer, Forces Bar, and Forces Bar background. Each color has a hex box and a color picker.
- **Font Scale** (0.70 to 1.60) under Density.

**Fonts**: separate Title, Timer, and Body fonts (Friz Quadrata, Arial Narrow, Morpheus, Skurri).

**Profiles**
- **Theme presets**: Keystone Monitor Default, Raider Steel, Neon Pulse, and Minimal Clean.
- **Export / Import**: a compact string with your whole setup, to share it or move it to another account.
- **Refresh M+ Data**: reloads your best times from Blizzard's Mythic+ history.

**More from Korivash**: a list of other Korivash addons for retail WoW, with a button to open the ones you have and a copyable CurseForge link for the rest.

Settings and records are account-wide.

## ⚡ Performance

- The timer only redraws when the visible second changes, not every frame.
- Objectives only re-render when something actually changed.
- Deaths are tracked from party health events, not by scanning the combat log, so it works with Midnight's combat log restrictions.
- Busy events are only listened to while a run is live.

## ❓ FAQ

**Does it only track Mythic+?**
No. It tracks Follower, Normal, Heroic, Timewalking, Mythic 0, and Mythic+. If Auto picks the wrong mode, set **Tracked Dungeon Mode** in General > Advanced, and use `/km debug now` to see what the addon detected.

**Which game version does it support?**
World of Warcraft Retail (Midnight). It is not made for Classic or WoW Forever.

**Where did my quest tracker go?**
Keystone Monitor hides Blizzard's quest tracker while a run is active and shows it again when the run ends.

**The panel is in the wrong place or off screen. How do I fix it?**
Type `/km reset` to move it back to the default spot, or `/km unlock`, drag it, then `/km lock`.

**Will it slow my game down?**
No. It only redraws when something visible changes and only listens to busy events during a run.

**Why did `!keys` not answer?**
Only group members who also run Keystone Monitor reply, and `!keys` is read from party chat.

**My run looks wrong after a reload.**
Type `/km resetrun` to drop the saved snapshot and start tracking the run fresh.

**How do I report a bug?**
Thanks for helping make Keystone Monitor better! First install BugGrabber and BugSack from CurseForge (BugGrabber catches the error, BugSack lets you see and send it), then play until the bug happens again.
1. **Send it in game (best):** open BugSack (click its minimap icon or type `/bugsack`), go to the session with the Keystone Monitor error, click **Send bugs**, type `Korivash-Area52` (Korivash on the realm Area 52) and click **Send**. This works while Korivash is online and his character can be reached from your realm.
2. **Or send it on Discord or GitHub:** in BugSack, click into the error and copy it with Ctrl+A, then Ctrl+C. Post it in the Keystone Monitor channel on Korivash HQ (link below), or open an [issue on GitHub](https://github.com/Korivash/KeystoneMonitor/issues).

A quick note about what you were doing when it happened helps a lot.

## 🛠️ Links

- Source code: [GitHub](https://github.com/Korivash/KeystoneMonitor)
- Support development: [Ko-fi](https://ko-fi.com/korivash)

## Join the community on Discord

Questions, ideas, bug reports, or just want to talk with other Keystone Monitor players? Join **Korivash HQ**:
**https://discord.gg/YxFRuEPSxZ**

- **#keystone-monitor** - the Keystone Monitor channel: ask questions, share ideas and screenshots, get help with settings.
- **#km-updates** - every new version is announced here with full notes.
- Grab the **🗝️ Keystone Monitor Updates** role in **#roles** to get pinged the moment a new version is out.

## License

MIT License. See [LICENSE.txt](LICENSE.txt).
