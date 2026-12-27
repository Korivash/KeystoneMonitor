# Keystone Monitor Changelog

Release notes are also posted in #wow-updates on Blackvane Studio: https://discord.gg/YxFRuEPSxZ

## 0.12.23 - 2026-12-18

### Changed
- Updated for patch 12.1.7.

## 0.12.22 - 2026-12-18

### Fixed
- A finished Timewalking, Heroic or Normal dungeon run no longer shows up as completed on another character, or on a fresh run of the same dungeon after leaving.

## 0.12.21 - 2026-12-17

### Changed
- Updated for patch 12.1.7.

## 0.12.20 - 2026-12-11

### Changed
- Updated for patch 12.1.7.

## 0.12.19 - 2026-12-09

### Changed
- Updated for patch 12.1.7.

## 0.12.18 - 2026-12-09

### Changed
- Updated for patch 12.1.7.

## 0.12.17 - 2026-12-09

### Changed
- Updated for patch 12.1.7.

## 0.12.16 - 2026-12-04

### Changed
- Updated for patch 12.1.7.

## 0.12.15 - 2026-12-02

### Changed
- Updated for patch 12.1.7.

## 0.12.14 - 2026-12-01

### Changed
- Updated for patch 12.1.7.
- Version checks cannot be sent by trial accounts under the updated chat API rules.

## 0.12.13 - 2026-12-01

### Changed
- Updated for patch 12.1.7.

## 0.12.12 - 2026-12-01

### Changed
- Updated for patch 12.1.7.

## 0.12.11 - 2026-11-09

### New
- New **More from Korivash** page in the settings window lists our other retail addons. Addons you already have get an Open button; for the rest you get a CurseForge link you can copy.
- Right-click the panel for a small menu with Settings and More from Korivash.
- The download now includes a license file: free to use, all other rights reserved.

### Fixed
- Enemy forces and objectives keep reading correctly on the current client, which changed how dungeon objective info is provided.
- The More from Korivash page no longer causes a Lua error when another addon in the list has no window to open.

## 0.12.10 - 2026-11-08

### Fixed
- Setup guide: the preset chips now highlight the preset you actually use, also after you pick one in settings.
- Setup guide: the "Default" chip label now fits.
- Setup guide: the Lock toggle on the last page starts at your current lock setting.
- Opening the setup guide while it is already open just brings it to the front.
- If a fresh install logs out before finishing the setup guide, it is offered again on the next login (up to three logins).

### Changed
- The "drag to move" highlight on the panel now shows only while the setup guide is open or for a few seconds after you unlock, instead of the whole time the panel is unlocked.

## 0.12.9 - 2026-11-08

### New
- New setup guide: five short pages on what the panel shows, where to put it, how to use it, and how it looks (presets, scale, opacity), with a live preview of the panel. It opens once on a fresh install. Type `/km setup`, or use the Setup guide button under Layout, to see it again. Existing installs get one chat line pointing to it.
- While the panel is unlocked it shows a highlighted border and a "drag to move" strip, so you can see what is movable.

### Changed
- `/km tutorial` still works and now opens the same guide as `/km setup`.

## 0.12.8 - 2026-11-07

### Fixed
- Group announcements (new key, dungeon completion, `!keys`) now reach instance chat in Dungeon Finder groups instead of failing silently.
- "Announce new key" now fires when you had no keystone and receive one, for example from the Great Vault, not only when an existing key changes.
- Keys from the vault or a vendor are noticed, not only keys that upgrade or deplete.
- No more "new key" message at login while your keystone info is still loading.
- Escape now closes the settings window and the setup guide.

### Changed
- Weekly affixes are requested at login and refreshed when they update, so affix icons show up reliably outside a run.

## 0.12.7 - 2026-11-03

### Changed
- Updated for patch 12.1.5.

## 0.12.6 - 2026-10-30

### Changed
- The `/km` command list and the Help & Feedback section now explain how to report a bug with BugGrabber and BugSack.
- New "Found a bug?" instructions on the project page.

## 0.12.5 - 2026-10-30

### Changed
- Updated for patch 12.1.5.

## 0.12.4 - 2026-10-22

### Changed
- Updated for patch 12.1.5.

## 0.12.3 - 2026-10-16

### Changed
- Updated for patch 12.1.5.
- The support Discord link now points to Korivash HQ: https://discord.gg/YxFRuEPSxZ

## 0.12.2 - 2026-10-16

### Changed
- Updated for patch 12.1.5.

## 0.12.1 - 2026-09-15

### Changed
- The support Discord link in the settings window now points to our new server.

## 0.12.0 - 2026-09-15

### New
- First-time setup wizard that walks new players through placing the panel, choosing which features to turn on, and locking it in place.
- `/km tutorial` runs the setup wizard again any time.

## 0.11.0 - 2026-08-19

### New
- **Announce when I get a new Mythic+ key** (General tab, on by default), with an **Also broadcast to party chat** sub-option (off by default). When you get a genuinely upgraded key or a key for a new dungeon, it shows a real, clickable keystone link, for example `My new Key is [Keystone: Operation: Mechagon (7)]`. It never fires at login or when the same dungeon's key simply depletes.
- `!keys` in party chat: every group member running Keystone Monitor replies with their current key.
- Version check: Keystone Monitor compares versions with party and guild members who also run it and tells you once if someone has a newer version.
- A short "loaded" line in chat at login and reload.

### Fixed
- `!keys` and the version check no longer throw a Lua error on certain protected chat messages; those messages are now skipped.

### Removed
- "Announce when Group Finder party fills" and its party chat sub-option. It could not reliably tell your own listed key filling apart from you joining someone else's group, so it was removed instead of leaving a misleading message in place.

## 0.10.1 - 2026-08-18

### Fixed
- Group announcements no longer cause a "blocked action" error on the current client, which only lets chat be sent from a direct player action. If the game blocks it, you get the line in your own chat instead.
- Showing the quest tracker again after a run could later break Blizzard's own UI with an aura error. The addon now just shows the tracker and lets the game refresh it normally.

## 0.10.0 - 2026-08-08

### New
- **Best Timed** and **Highest Key** views next to Runs in Run History. Best Timed lists every Mythic+ dungeon with the highest level you have timed and your best time at that level. Highest Key lists the highest level you have completed per dungeon, timed or over time. Both use your full Mythic+ history, not just the last 100 logged runs, and cover the whole current dungeon pool, even dungeons you have not run yet.
- "Announce when Group Finder party fills" option, with a party chat sub-option (removed again in 0.11.0).
- **Announce dungeon completion in party chat** (General tab, off by default). When a tracked run finishes, it posts your clear time and deaths, for example `Dungeon Timed in 24:15 - 2 deaths`, `Dungeon Not Timed in 32:40 - 5 deaths`, or `Dungeon Completed in 18:02 - 1 death` for non-keystone modes.

### Changed
- The Runs / Best Timed / Highest Key buttons and the All / Mythic+ / Dungeons filters are centered on their own rows, with more room below the summary tiles.

## 0.9.0 - 2026-08-05

### New
- Run History now lives in its own tab in the `/km` window instead of chat: summary tiles (runs, timed rate, best timed key, average deaths), All / Mythic+ / Dungeons filters, key levels colored by tier, Timed / Depleted / Cleared results, and a full tooltip per run. `/km history` jumps straight to it.
- A small clock button in the corner of the panel opens Run History.
- Run history now keeps your last 100 runs (up from 30).

### Changed
- Redesigned settings window: dark surfaces, an accent-colored strip across the top, accent section titles, and sidebar tabs. Toggles and sliders follow your accent or class color, and changing the accent re-themes the window right away.
- Panel refresh: accent bar with a soft glow, a smoothly animated progress bar, and icons for objective states (green check for done, hourglass for engaged, dim marker for pending) instead of text markers.
- The deaths counter turns red once someone dies.
- The progress bar animation and the history list only do work while they are visible.

### Removed
- The separate history window and the chat printout of runs. History is part of the `/km` window now.
- The Ko-fi link in the settings window. Help & Feedback now points to the Discord for questions and issues.

## 0.8.0 - 2026-08-02

### New
- Timewalking support, completing coverage of every 5-player dungeon mode: Follower, Normal, Heroic, Timewalking, Mythic 0, and Mythic+.
- Boss tracking outside Mythic+: the full boss roster from the Encounter Journal on zone-in, engaged and defeated states with kill times, and a `Bosses X / Y` progress bar.
- Non-keystone runs are marked complete with your total clear time when the last boss dies.
- Personal best clear times per dungeon and difficulty in every mode, shown on the panel (`Best 12:34`).
- Per-boss split deltas against your best run, green when ahead and red when behind, in every mode.
- Party death tracking in every mode, including modes with no built-in death counter.
- Death log tooltip: hover the Deaths line to see who died and when, class-colored.
- Run history of your last 30 runs across all modes, with times, deaths, key levels, and results.
- Runs survive `/reload`, disconnects, and briefly leaving the instance: timer, boss kills, and deaths come back automatically. `/km resetrun` discards the saved run and starts fresh.
- Automatic keystone insertion when you open the Font of Power, with an on/off toggle.
- Optional stopwatch for untimed dungeon modes (off by default). Timing always runs in the background for records, splits, and the death log.
- New addon icon.

### Changed
- Untimed modes (Follower, Normal, Heroic, Timewalking, Mythic 0) no longer show a clock by default, since they have no dungeon timer.
- New default look: 288 x 258 panel, 0.99 scale, transparent background, one accent color for text, timer and bar, and a 1.16 font scale. The Keystone Monitor Default preset matches.
- Outside Mythic+, the panel shows the mode together with your best time for the dungeon.
- Profile export strings include the new settings and Timewalking.

### Fixed
- Death tracking works with Midnight's combat log restrictions: it watches party health instead of the combat log, so no more "forbidden action" errors.
- Non-keystone dungeons used to show an empty objective list; they now show real boss objectives.
- The timer only redraws when the visible second changes, objectives only redraw when something changed, and busy events are only listened to during a run, so the panel costs almost nothing.

## 0.6.0 - 2026-06-26

### Changed
- Updated for patch 12.0.7.

### Fixed
- The enemy forces bar no longer drops to zero or flickers when the game briefly reports missing forces data.

## 0.5.1 - 2026-03-03

### Fixed
- Fixed an error that stopped the settings window from opening on some clients.

## 0.5.0 - 2026-03-03

### New
- New tabbed settings window with a sidebar: General, Layout, Visual, Fonts, and Profiles.
- A search box in the sidebar to find tabs quickly, and a button to collapse the sidebar.
- Sliders now have a number box next to them so you can type exact values.
- Advanced sections can be collapsed to keep the window tidy.

### Changed
- Full visual redesign of the settings window in a black and blue theme.

## 0.4.1 - 2026-03-03

### New
- Follower and Mythic 0 added to the tracked dungeon modes.

### Fixed
- Auto mode now tells Mythic 0 apart from Mythic+.
- Follower dungeons are now recognized.

### Changed
- The panel now labels these runs "Follower Dungeon" and "Mythic 0 Dungeon".

## 0.4.0 - 2026-03-02

### New
- Normal and Heroic dungeon tracking, in addition to Mythic+.
- **Auto** dungeon mode that picks Normal, Heroic, or Mythic+ from the instance difficulty, plus a mode selector to force one.
- The dungeon mode is included in profile export and import.
- `/km debug` turns mode detection logging on or off, and `/km debug now` prints a one-time report.

### Changed
- Normal and Heroic runs show the dungeon name, elapsed time, and boss list. Mythic+ keeps everything: affixes, key level, chest thresholds, forces, deaths and penalty, pace hints, and records.
- More reliable difficulty detection in Auto mode.
- More reliable enemy forces reading.

## 0.3.3 - 2026-02-25

### Changed
- Updated for the latest Retail patch (12.0.1).

## 0.3.2 - 2026-02-14

### Fixed
- Best times refresh as soon as the game finishes loading your Mythic+ history, so the comparison is right from the first pull.

## 0.3.1 - 2026-02-13

### Changed
- The timer shows elapsed and limit together, for example `20:00/35:00`, and turns red once you are over time.
- Failed keys now show `FAILED` instead of `COMPLETED`.
- Up to 10 objective rows.
- Any unfinished objectives are closed out when the run ends, so the final screen is consistent.
- The quest tracker is kept hidden during active Mythic+ runs, so it no longer pops back up or overlaps the panel.

## 0.3.0 - 2026-02-13

### New
- Preview scenarios in settings (Live Data, Simulated In-Progress, Floodgate Completed) for styling the panel outside a dungeon.
- Pace hint line (`PACE: +3 / +2 / +1 / Overtime`) with an on/off toggle.

### Changed
- Wider, two-column settings layout with more spacing.
- The best timed block on the panel is centered and easier to read.
- The completion status stays below deaths and penalty, and the final run stays on the panel until you leave the instance.
- The forces row uses the same done marker as objectives.
- Objective rows hide automatically when the panel is too small, so text never spills out.

### Fixed
- Opacity now only affects the panel background and border; text and icons stay fully visible.
- Opacity can now go all the way to 0.00 for a fully transparent background.
- Affix icons show the active key's affixes when available and fall back to the weekly affixes otherwise.

## 0.2.1 - 2026-02-13

### New
- Affix icon row with tooltips on the panel.
- Color picker for every color setting.
- Profile export and import.
- Theme presets.
- Separate title, timer, and body fonts.

### Changed
- Reorganized settings layout.
- The final run result stays on the panel after the key ends and clears when you leave the dungeon.
- The forces line shows a done marker at 100%.
- Objective rows hide when there is not enough room instead of overflowing.

## 0.2.0 - 2026-02-13

### New
- Best timed comparison during Mythic+: your best timed run for the dungeon, your current time, and the difference, with an on/off toggle.

## 0.1.0 - 2026-02-13

### New
- First release: Mythic+ timer, deaths, objectives, and enemy forces tracking.
- Personal best saved per dungeon.
- Slash commands `/km`, `/keystonemonitor`, and `/mplus`.
- Customizable settings window with a live preview.
- Draggable panel with lock and unlock.
