# Fury's Guild Toolset - Calendar helper (Windows)

ESO addons can't go on the internet, so Guild Toolset can't read sesh by itself. This small helper does it for you: it reads your guild's sesh calendar and writes the events into Guild Toolset's folder. The Calendar tab shows them at your next login or `/reloadui`.

## Set it up (once)

1. In Discord, type `/link` in any channel of your guild's server. Sesh answers with your calendar link. Keep it private: anyone with it can see your server's events.
2. In game: Guild Toolset window > Calendar tab > **Sesh link...**, paste the link, and say yes to the reload.
3. Download this folder (`downloads/FurysGuildToolsetCalendarHelper.zip`), unzip it anywhere, and double-click **Calendar helper.cmd**. It reads sesh now, then offers to run by itself every 15 minutes. Pick 1.

That's all. It runs hidden, needs no admin rights, and only writes `AddOns\FurysGuildToolset\Data\Calendar.lua` on your PC.

## Sign-ups (optional)

The sesh calendar link has no sign-ups. To read them too, double-click **Calendar helper.cmd** and pick **3 Sign in to sesh**. It shows a one-line copy step to run on the sesh website (F12 > Console) and asks you to paste the result. The sign-in is a Discord sign-in that lasts 7 days, so do this once a week; the Calendar tab tells you when it has run out.

The sign-in stays on your PC, scrambled with Windows' own protection so only your Windows user can read it. Never share it: with it, someone can use your sesh dashboard. This reads the sesh website the way your browser does; it is not an official sesh API and can stop working if sesh changes its site. Pick **4** to forget it.

## Good to know

- Several officers can run it: each PC keeps its own copy. Nothing goes to the guild unless you click (Message of the day, guild mail, chat posts).
- More than one guild: give each guild its own Sesh link in game; the helper reads them all.
- If sesh can't be reached, the last calendar read is kept and the Calendar tab says what went wrong.
- Log: `%LOCALAPPDATA%\Fury's Guild Toolset Calendar\helper.log`.
- Stop it: double-click **Calendar helper.cmd** and pick 2.
- Other game folder (PTS, OneDrive Documents): run `FurysGuildToolsetCalendar.ps1 -Live "<folder>\Elder Scrolls Online\live"` (add `-Install` to keep it).
