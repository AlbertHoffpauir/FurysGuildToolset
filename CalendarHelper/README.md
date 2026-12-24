# Fury's Guild Toolset - Calendar helper (Windows)

ESO addons can't go on the internet, so Guild Toolset can't read sesh by itself. This small helper does it for you: it reads your guild's sesh calendar and writes the events into Guild Toolset's folder. The Calendar tab shows them at your next login or `/reloadui`.

## Set it up (once)

1. In Discord, type `/link` in any channel of your guild's server. Sesh answers with your calendar link. Keep it private: anyone with it can see your server's events.
2. In game: Guild Toolset window > Calendar tab > **Sesh link...**, paste the link, and say yes to the reload.
3. Download this folder (`downloads/FurysGuildToolsetCalendarHelper.zip`), unzip it anywhere, and double-click **Calendar helper.cmd**. It reads sesh now, then offers to run by itself every 15 minutes. Pick 1.

That's all. It runs hidden, needs no admin rights, and only writes `AddOns\FurysGuildToolset\Data\Calendar.lua` on your PC.

## Sign-ups (optional)

The sesh calendar link has no sign-ups. To read them too, double-click **Calendar helper.cmd** and pick **3 Sign in to sesh**. A small Microsoft Edge window opens on the sesh dashboard: log in with Discord, click Authorize, then click your guild's server. The helper picks up the sign-in by itself and closes the window. Sign-ups are read once an hour, and every 15 minutes for events that start within a day; a run by hand reads them all. (If the window can't open, it shows a manual way instead.)

The sign-in is a Discord sign-in that lasts 7 days. The helper shows a Windows notification a day before it runs out and when it has; renewing is the same step, and the window remembers your Discord login, so it is usually one click. The Calendar tab in game also says when it has run out.

The sign-in stays on your PC, scrambled with Windows' own protection so only your Windows user can read it. Never share it: with it, someone can use your sesh dashboard. The window keeps its own Edge profile in the helper's folder (%LOCALAPPDATA%), apart from your normal browser. This reads the sesh website the way your browser does; it is not an official sesh API and can stop working if sesh changes its site. Pick **4** to forget the sign-in; that also removes the window's Edge profile with its Discord login.

## Good to know

- Several officers can run it: each PC keeps its own copy. Nothing goes to the guild unless you click (Message of the day, guild mail, chat posts).
- More than one guild: give each guild its own Sesh link in game; the helper reads them all.
- If sesh can't be reached, the last calendar read is kept and the Calendar tab says what went wrong.
- Log: `%LOCALAPPDATA%\Fury's Guild Toolset Calendar\helper.log`.
- Stop it: double-click **Calendar helper.cmd** and pick 2.
- Other game folder (PTS, OneDrive Documents): run `FurysGuildToolsetCalendar.ps1 -Live "<folder>\Elder Scrolls Online\live"` (add `-Install` to keep it).

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
