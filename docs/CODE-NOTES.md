# Fury's Guild Toolset: code notes

Longer explanations of how the code works. They used to sit in the code as comments;
the code keeps a short line and the full text lives here. Grouped by file, in file order.

## Which file holds what

The four biggest parts have one file per job. The first file of each holds the defaults and the start-up; the
others load after it and share its table (GT.Raffle, GT.Events, GT.Recruit, GT:GetModule("trader")).

- Raffle: Raffle.lua (raffles, history and mail reading, dates), RaffleRouting (which raffle a payment is for),
  RaffleTickets, RaffleDraw, RaffleShow (draw show), RafflePosts (chat and Discord), RaffleConfirm (mails),
  RaffleTab, RaffleSettings.
- Events: Events.lua, EventsTime (start times), EventsParse (reading a sheet), EventsSheet (who is who), EventsTab,
  EventsInput (the text window), EventsInvite, EventsDiscord, EventsFinder (Group Finder), EventsMail (weekly mail),
  EventsSettings.
- Trader: TraderWeek.lua (the numbers), TraderWeekLists (Weeks, Member sales, Traders), TraderWeekViews (the other
  views), TraderWeekBids, TraderWeekMail (congratulations, top ten), TraderWeekTab.
- Recruiting: Recruit.lua (start-up and bar), RecruitAds, RecruitTour, RecruitJoins (invites and welcomes),
  RecruitScore, RecruitTab, RecruitSettings.
- Settings: Settings.lua (the six pages in the game's settings, each starting with the big button),
  SettingsKinds.lua (the settings window, LibFury's T.SettingsWindow with kinds: it reads the same option tables,
  kept in Settings.lists by page, Settings.ruleLists by guild and Settings.notes; a rule switch that is a row of
  its own is marked furyRow where the module makes it, a numbered part furyPart). Settings:Open(key) opens the
  window, Settings:OpenPage() the game's page.
- Guild Crier: Crier.lua (sending, rotation, chat command), CrierWindow (the pop-out menu), CrierModule (start-up, the
  Communications tab and its sections), CrierList (every change to the
  message list), CrierEditor (one message, on a draft), CrierTab.lua/.xml (the Saved messages page), CrierSettings
  (reminder and options), Messages.lua (the starting list).
- Officer actions: Actions.lua (confirm and text pop-ups, warn, demote, ranks, blacklist, notes), ActionsMail (mail sent
  in the background), ActionsRemove (the Kick / blacklist window and its mail).
- Applications log: Applications.lua (the log and what the game tells it), ApplicationsActions (accept, decline,
  accept all), ApplicationsTab (its view of the Recruit tab, menus, settings).
- Hopper Watch: HopperWatch.lua (joins, leaves, records, blacklists), HopperWatchList (the Bad Guys entries, texts,
  filter, export), HopperWatchTab (the tab, its menus and settings).
- Trader bids: TraderBids.lua, TraderBidsTravel (travel to a trader).
- Command Center: UI/CommandCenter.lua (tiles that count), UI/CommandCenterLists (tiles that hold a list, "Coming
  up", the ready check). Both stop at their first lines without the Command Center.
- Guild mail: GuildMail.lua (Active mails, Create a new message), GuildMailEdit (replace a mail that is out),
  EventsMail (weekly events), EventsMailFit (trims a weekly mail over the 700 characters).

## Core/Actions.lua

Above `local GT = FurysGuildToolset`:

```text
Officer actions shared by every module. Nothing here runs without a click from the
player, and anything that changes the roster asks for confirmation first, except the
opt-in auto-demote and its mail (see below).

What the game allows an addon to do:
  GuildDemote / GuildSetRank / GuildRemove / AddToGuildBlacklistByDisplayName are normal
  (unprotected) API calls, gated only by your rank permissions. We still require a click
  and a confirmation dialog so nothing happens by accident.
  Chat: addons cannot send chat messages. We can only open the chat box with a whisper
  pre-filled; you press Enter.
  Mail: Warn and Demote open the compose window with recipient, subject and body filled
  in; you press Send. The one exception is the opt-in "Send the demotion mail
  automatically" setting: after an auto-demote it sends the mail in the background
  (Actions.SendMailNow), which costs normal postage. Success is reported only when the
  server confirms with EVENT_MAIL_SEND_SUCCESS. The kick and blacklist mails (opt-in,
  per guild) are sent the same way, but only after you click Confirm in the kick window.
  Raffle ticket confirmations (opt-in) go through the same queue: a batch only
  after you click Send confirmations and confirm, or one by one if you chose Send automatically.
  Auto-demote (also opt-in) is the one roster change made without a dialog.
```

Above `function Actions.RankEntries(guildId, displayName, onDone, demoteNote)`:

```text
The ranks you may give someone, as menu entries { label, callback, disabled }; picking one
asks for confirmation. Only ranks below your own are offered (the game won't let you set
others). A list for a LibCustomMenu submenu; when nothing can be set, one greyed-out
line says why.
```

## Core/ActionsMail.lua

Above `local mailQueue, mailBusy = {}, false`:

```text
Background mail for the opt-in auto-demote and automatic welcome mails. The game only sends mail while the mailbox is open, so we open
it quietly, send, and close it. Waits while you're in combat or using the mail window yourself.
Other addons work the mailbox too (Writ Crafter loots hireling mails as soon
as a mailbox opens), and a send made while they take items can get no answer from the server.
So the queue waits until the mailbox is closed and no mail has moved for a few seconds,
waits again after the mailbox opens, closes it only when the others are done, and tries
each mail up to 3 times, a while apart, before it reports a failure.
onResult(true) on success, onResult(false, reason) on failure (after the last try).
```

Above `local function OwnDraft()`:

```text
SendMail(to, subject, body) goes out through the game's one
"mail being written" slot, so gold, a C.O.D. amount or items you left in a mail you started
would travel with our mail, and your started mail would be emptied. True while you have a
mail started: our mails wait until you send or clear it. The addon never clears it for you.
```

Above `if zo_strlower(job.to or "") == zo_strlower(GetDisplayName()) then`:

```text
A job with build() gets its subject and text made right before it goes out, so
it says what is true then (Raffle confirmations: tickets bought while it waited). build()
returning nothing means the mail isn't needed any more.
The game never sends mail to your own account; don't open the mailbox for it.
```

## Core/ActionsRemove.lua

Above `local MAIL_BODY_MAX = 700`:

```text
Kick / blacklist window
Kick, Kick and blacklist and Blacklist all go through one confirm window. When
blacklisting it has a reason box (prefilled, you can change it) that becomes the
blacklist note and the reason in the mail. A kick from the Inactive tab can mail the
member why and that they're welcome back; a blacklist can mail them the reason. Both
mails are off until you turn them on in the guild's settings, and the Mail button in the
window turns the mail on or off for that one person. The mail is sent after you click
Confirm, in the background (normal postage).
```

## Core/DatePicker.lua

Above `local GT = FurysGuildToolset`:

```text
A calendar date and time picker. ESO has no calendar control, so this is a
small window of our own: a month grid to click a day on, hour and minute buttons, AM / PM,
and a line saying exactly what you picked. All times are your local time, like the rest of
the raffle. The raffle uses it for when ticket sales start and end.

GT.DatePicker:Open(opts)
  opts.title   window title
  opts.what    "Sales end": the start of the line under the calendar
  opts.value   the time shown when it opens (a timestamp; default now)
  opts.min     days that end before this timestamp are greyed out (optional)
  opts.check   function(ts) returning a reason text when ts can't be used (optional)
  opts.okText  the button text (default "Set")
  opts.okTip   the button's hover tip
  opts.onPick  function(ts), called with the picked time
```

## Core/History.lua

Above `local GT = FurysGuildToolset`:

```text
Streams guild history to modules through LibHistoire 2.x.

Why LibHistoire: since Update 41 the game only keeps guild history the server has sent
on request, in chunks, with gaps. LibHistoire keeps a gap-free "managed range" per
guild and category, saves it between sessions and requests missing data in the
background. We only remember the last eventId we processed per guild/category, so each
login resumes exactly where the previous session stopped.
```

Above `local MAIN_READER = "main"`:

```text
A "stream" is one category read by one reader. Most modules share the main reader, whose
stream is just the category number. A module with its own historyReader (the Trader week
totals) gets its own processors and its own saved position, so it can read the whole
look-back period on first use without replaying old events to the other modules.
```

Above `local GAP_CHECK_MS = 10 * 60 * 1000   -- a new pass every ten minutes`:

```text
Gap check
A LibHistoire reset can leave a stretch of history its readers never get. The game itself
still has it in its own saved guild history (no server requests), so the History log
(Modules/EventLog.lua) and the raffle (Modules/Raffle.lua) read that and add what they lack.
C1: each module remembers, per guild and category, how far it has checked (GT.sv.gapChecked).
    After the first full read, a check only reads what is new since then (plus an hour).
C2: the reading is done in small steps, never all at once. The steps are run
    by a LibAsync task, which does as many in a frame as this computer has time for (before:
    200 events every 50 ms on every computer).
C3: it waits while you are in combat or on a loading screen.
C4: one shared pass: each event is read once and handed to every module that wants it.

A module that takes part calls GT.History:GapStart(module) once its readers have caught up,
and has these methods:
  module.gapId                       short name for its saved place ("log", "raffle")
  module:GapWants(guildId, category) oldest timestamp it wants from that guild and category, or nil
  module:GapSkip(guildId, category, eventId)  true: already has it, don't read it
  module:GapHandle(guildId, category, info)   returns true when it added the event
  module:GapDone(added)              once per pass, after every guild and category, when it added any
```

Above `local function GapRead()`:

```text
One step: up to GAP_BUDGET events of the first job, newest first. A step always ends between
two timestamps, and the next one starts just below, so new events coming in (which change the
index numbers) never make it skip or repeat any.
Returns true while there is more to read (LibAsync then calls it again).
```

Above `local BACKFILL_VERSION = 1`:

```text
One-time backfill. LibHistoire can add older history to its saved range after
our reader has already moved past that point (for example a guild whose history it was
still collecting on first run). Those events never reached the History log, so they
could never alert. The fix reads the look-back period again from LibHistoire's saved
history (no server requests), lets the History log add what it was missing, and then
rebuilds bank alerts and hoppers from the log, keeping what you already did with them.
If the game closes before it finishes, it simply runs again at the next login.
```

Above `processor:SetOnStopCallback(function(reason)`:

```text
LibHistoire stops every reader of a category when it resets that category
(its saved range was lost). Without this the reader stayed dead until the next reload.
The new reader starts after the last event this one handled, so nothing is skipped
and nothing is handled twice.
```

## Core/Util.lua

Above `function U.OnScreen(kind)`:

```text
inbox (optional): { tab =, level = } also leaves the line in Fury's Command Center's
inbox, when that is installed and its inbox is on (see U.Inbox).
An important line for the Chat messages levels ("alert": it is on screen already).
`kind` names the
notice in Guild Toolset settings > On-screen notes ("bank", "space", "auto", "watch", "raffle",
"bids", "returned", "crier"); left out, it is the inbox tab's feature. A notice with no kind
answers something you just did and always shows. Unticked = chat only.
```

Above `function U.IsExcluded(guildId, displayName, settings)`:

```text
Shared exclusion check used by any module that has "ignore these people" settings.
settings.excludeNames: "@a, @b"   settings.excludeRanks: "Officer, Banker"
settings.ignoreRanks: { [rankId] = true } ticked on the rank checklist. Before
that: settings.excludeTopRanks (rank indexes 1..N) + settings.excludeRanks (rank names).
```

Above `local itemKeys = {}`:

```text
The key that says two item links are "the same item" for put back matching.
Stackable items (motifs, recipes, materials, potions...) carry level and other numbers in the
link that differ between stacks of the same thing; the game merges them anyway, so a deposit
of the merged stack has a different link than the withdrawals. For those, the item id is the
item. Gear doesn't stack, so it keeps the whole link (quality, level and trait matter there).
```

## Crier/Crier.lua

Above `local function Rotating()`:

```text
rotation
Every message has a gap: all weights added up / its own weight. It is due again that many posts
after its last one, and the message that is due first is the next one. With weights adding up
to 47, weight 1 comes up every 47 posts and weight 2 about every 23.5.

Before, the rotation worked in rounds and counted turns. A message added late in a round had
missed its turns, and got them all close together. Now there is nothing to catch up on: a new
message comes up once soon, then waits its gap like the others.

sv.round keeps { posts = posts so far, last = { message text -> post number of its last one } },
so the place carries over between reloads, logins and characters. The name is from the rounds:
Account Sync leaves that key alone, because every account has its own place.

A message only counts as posted when it shows up in chat under your name (OnChatMessage).
One that a reminder loaded and you did not send stays next, so it comes back at the next
reminder instead of being skipped. The rotation key and /crier next move on from it.
```

Above `local function Sequence(list)`:

```text
The starting order: the turns of one trip through the list, spread evenly. The k-th turn of a
message with weight w sits at (k + phase) / w of the way. The phase is the message's place among
the messages with the SAME weight, so heavier messages don't all start at once
and weight 1 messages follow the order of your list.
```

## Crier/CrierModule.lua

Above `local module = GT:RegisterModule("crier", {})`:

```text
module wiring
Settings live in the toolset's saved variables (sv.modules.crier). The first
time this runs while the old standalone addon is still enabled, its messages
and settings are copied over. While the standalone addon is enabled, this
copy stays inactive so you never get two menus or two reminders.
```

## Crier/CrierSettings.lua

Above `local GT = FurysGuildToolset`:

```text
Fury's Guild Crier - settings panel (LibAddonMenu-2.0) and rotation reminder

The messages are managed on Communications > Saved messages (CrierTab.lua, CrierEditor.lua, CrierList.lua).
Import and Reset act at once, without a UI reload.
```

Above `local CHECK_MS = 15000`:

```text
The time of the last reminder is saved (sv.timerLastAt, account-wide), so the
interval keeps counting through logouts, character switches and /reloadui.
A check every 15 seconds fires the reminder once the interval has passed since
the last one. If it came due while you were offline, it fires soon after login.
```

## Crier/Messages.lua

Above `local GT = FurysGuildToolset`:

```text
 FURY'S GUILD CRIER - DEFAULT MESSAGE LIST
 This is the STARTING list. Once the addon has loaded, your messages
 live in the addon's saved settings and you edit them in game:
 /fgt crier (the Communications tab), Saved messages.
 Changes made here only show up in game if you use "Import new
 messages", "Import new tips" or "Reset to Messages.lua" on the
 Crier settings page.

 cat    = the heading it shows under in the menu.
          Headings appear in the order they first show up below.
 text   = the message.
 chan   = OPTIONAL. chan = "zone" posts to zone chat.
          chan = "whisper" whispers the @name typed in the
          "Whisper to" box at the top of the menu.
          Leave it off to post to the guild picked in the menu.
 weight = OPTIONAL. Leave it off for menu-only messages.
          Add a weight to also put it in the rotation key:
          weight 3 comes up 3x as often as weight 1.

 These are generic SAMPLES. Replace them with your guild's own messages in
 Saved messages. Updating the addon never replaces the messages you
 already have; only "Reset to Messages.lua" does.

 Placeholders you can use in text:
   {new}   = @name of the newest member who joined the selected
             guild since you logged in
   {guild} = the selected guild's name

 Rules for editing:
  - Keep the comma at the end of each line.
  - Don't type /g1 or /z in front. The addon picks the channel.
  - If your message contains a double quote ("), use [[ ]] instead:
      { cat = "Rules", text = [[Type "/help" for info]] },
  - ESO chat max is 350 characters. /crier list flags anything longer.
  - After editing, type /reloadui in game.
```

## Modules/GuildMailEdit.lua

```text
The game can only send, list and delete guild mails, so Edit = a new mail + the old one deleted.
Order: with a free slot (5 per guild) the new mail goes out first and the old one is deleted after, so a refused
send leaves everything as it was. With all 5 in use the old one has to go first; if the new one is then refused,
the text is still in the saved draft and Replace mail tries again.
No answer from the game within 15 seconds: the edit stays open. If the new mail did go out after all, the next
Replace mail sees it (AlreadyOut) and only deletes the old one, so nobody gets it twice.
The unsent draft that was in the boxes is kept aside (sv.anyMail.kept) and comes back after the edit.
A replaced weekly events mail is noted with the new text, so the next weekly mail still deletes it.
```

## FurysGuildToolset.lua

Above `function GT:RegisterModule(id, module)`:

```text
A module is a table that may implement any of:
  module.defaults                 table merged into saved variables under sv.modules[id]
  module:Initialize(sv)           called on EVENT_ADD_ON_LOADED with the module's own saved table
  module:OnPlayerActivated()      called once, the first time the player enters the world
  module:GetHistoryCategories()   list of GUILD_HISTORY_EVENT_CATEGORY_* this module wants streamed
  module:OnHistoryEvent(guildId, category, info, isLive)
  module:OnHistoryCaughtUp(category)   every guild has delivered its backlog for this category
  module:BuildSettings(options)   append LibAddonMenu controls to the options table
```

Above `function GT:IsAlertGuild(guildId)`:

```text
The "Guilds to get alerts from" setting. History is read and logged only for the
ticked guilds (Core/History.lua WantsGuild).
Installs from 1.3.0 on start with no guild ticked (alertGuildsOptIn); older installs keep
every guild ticked unless they unticked it (alertsDisabledGuilds).
```

Above `function GT:GuildSettings(module, guildId)`:

```text
Per-guild settings. A module lists the settings that can differ between guilds in
module.guildKeys; each guild keeps its own copy in module.sv.guilds[guildId]. A guild
starts from the module's own values (the settings everyone had before 0.4.25), and a
setting added in a later version is filled in the same way.
```

## Modules/Applications.lua

Above `local GT = FurysGuildToolset`:

```text
Applications log: a running list of every guild application GT sees,
with the application text, when they applied and what was done with it, plus accept, decline,
whisper, mail and blacklist from a right-click menu. It is a third view of the Recruit tab
(zones, scoreboard, applications), part of the Recruit module and its saved settings.

What the game gives an addon (ESOUIDocumentation.txt):
  GetGuildFinderNumGuildApplications(guildId), GetGuildFinderGuildApplicationInfoAt(guildId, i)
  = level, CP, alliance, class, @account, character, achievement points, application text;
  GetGuildFinderGuildApplicationDuration(guildId, i) = seconds left before it expires.
  There is no "applied at" time: every application lasts MAX_GUILD_APPLICATION_TIME_IN_DAYS,
  so applied = expiry minus that (never later than when GT first saw it).
  AcceptGuildApplication / DeclineGuildApplication work by list position, so every action
  looks the person up by @account right before it runs.
  Who accepted or declined comes from roster history (APPLICATION_ACCEPTED / _DECLINED), for
  guilds ticked under "Guilds to get alerts from"; your own clicks are known at once.
  Nothing tells an addon "withdrawn" for sure: an application that is gone early with no
  accept or decline is called withdrawn, one gone at the end of its time expired.
Invites sent to people who whispered a keyword (Auto recruit's auto
invite, the lead's Invite link or row) are logged here too, as "Invited (whisper)" rows with
what they whispered. GetNumGuildInvitees / GetGuildInviteeInfo say whether the invite is still
open; the join makes it "Joined (invite)". Gone without a join = "No answer" (the game doesn't
tell an addon declined from cancelled).
Off on a new install. While off, nothing is registered and nothing is saved.
```

## Modules/AutoLog.lua

Above `local GT = FurysGuildToolset`:

```text
Automatic actions: a record of everything the addon does by itself (auto-demote, the
automatic demotion mail, adding hoppers to the watchlist), with the reason behind each
one. Each action also shows a notice on screen and a breakdown in chat as it happens.

Nothing is assumed: a demotion is marked confirmed only when the server reports the new
rank (EVENT_GUILD_MEMBER_RANK_CHANGED, or the roster shows it), and a mail only when the
server answers EVENT_MAIL_SEND_SUCCESS (see Actions.SendMailNow).
```

## Modules/BankCapacity.lua

Above `local GT = FurysGuildToolset`:

```text
Bank Capacity: alerts when a guild bank gets close to full.

API limit: the game only lets an addon read guild bank slots while that bank is open.
So the count is taken with GetNumBagUsedSlots when the bank's items are ready
(EVENT_GUILD_BANK_ITEMS_READY) and refreshed on every deposit/withdrawal while it is open.
Between visits the last count is shown with how long ago it was taken; nothing is guessed
from bank history.
```

## Modules/BankJunk.lua

Above `local GT = FurysGuildToolset`:

```text
Guild bank junk: right-click an item in a guild bank and mark it as
guild bank junk. A button on the key strip at the guild bank then takes every marked stack out
and gets rid of it:
  1. it can be deconstructed: it waits in your bag, and a "Deconstruct guild bank junk" button
     shows at the next crafting station (or deconstruction assistant) that can take it,
  2. else it can be sold to a merchant: it is marked as junk in your bag, so it sells with your
     other junk,
  3. else it is destroyed.

A mark is for the item, not one stack: every stack just like it is junk, now and when someone
puts more of it in later. Right-click it again to unmark it.

Items you carry are never touched: only what came out of the bank is split off, marked or
destroyed. Each stack taken out shows in guild history as a withdrawal by you.

Off means off: while the feature is off nothing is registered (the right-click line stays
hidden: LibCustomMenu can't take a menu back once it is added).
```

Above `function Junk:Start(list, guildId)`:

```text
Running a clear-out: one stack at a time
run = { list, guildId, index, entry, own, before (bag slots before), phase ("take", "split",
        "act"), slot (the bag slot that holds just what came out), waiting, check, since,
        tries, decon, junk, destroyed, left }
```

## Modules/BankReport.lua

Above `local GT = FurysGuildToolset`:

```text
Bank report: everything one member did at one guild bank, for the
fallout after a guild bank robbery. Right-click a member in any tab > Bank report, or
/gt report @name. One window: when they joined (and who invited them), when they left or were
kicked, totals (items taken and put back, gold, deposits, the time span), every event or the
items added up, and two copies: Copy report (tabs, local time and UTC, plain numbers) for a ZOS
ticket, other guild leaders or a spreadsheet, and Copy for Discord (items added up, Discord
time codes, parts under Discord's 2,000 characters).

It reads the History log, or LibHistoire when the log is turned off. Nothing is built or
registered until the first report opens, and nothing runs while the window is closed. Your own
account name is never written into the copied text.
```

## Modules/BankWatch.lua

Above `if (sv.oldAlertsSeen or 0) < 2 then`:

```text
Once: alerts the gap check in 2026.12.09.01-.03 made from weeks-old history
(made more than 7 days after their last withdrawal) count as already seen.
And they are not "escalated" (that came from working out old history), so
the login summary leaves them out.
```

Above `local dayAskedFor, dayAnswer`:

```text
Midnight (on this PC's clock) at the start of the day that holds ts.
The last answer is kept. The loops over a member's withdrawals ask for the same
end time again and again; each asking made a new nine-field table (os.date), up to 3.4 million
of them when all bank alerts were worked out again from the History log.
```

Above `local total, endTs = self:PeakTotal(entries, kind, ts, guildId)`:

```text
Total for this person over the day (or window) this withdrawal belongs to.
History can arrive late or out of order (LibHistoire hands over events it
missed earlier), so withdrawals made after this one may already be in the ledger. They
count too: the total is taken up to the newest withdrawal of that day or window, not
up to this one.
```

Above `function BankWatch:PeakTotal(entries, kind, ts, guildId)`:

```text
The highest total of any day (or window) that holds a withdrawal at ts, and the
time that day or window ends at. In day mode that is the whole calendar day. In rolling
mode every window ending at a withdrawal made at or after ts, while ts is still inside it,
is tried.
```

Above `function BankWatch:AlertUncovered(oldCases)`:

```text
After the History gap check added events LibHistoire skipped and the
alerts were worked out again, an alert that is new or worse than before pops up as usual, but
only while its withdrawals still fall in the current period (today, or the rolling window).
Older days just show on the Bank alerts tab. Auto-demote acts on the alerts that pop up (since 2026.12.31.02), never on older days.
```

Above `function BankWatch:DemoteRule(case)`:

```text
Opt-in automatic demotion when an alert reaches the demote threshold.
Safeguards: only withdrawals after auto-demote was turned on, never anyone at or
above your rank, excluded names/ranks never get an alert in the first place, and
at most autoDemoteMaxPerSession per session. Every outcome (done, skipped, limit
reached) is announced and kept in the Auto tab with the withdrawals behind it.
```

## Modules/BankWatchCases.lua

Auto-demote, step by step:

```text
MaybeAutoDemote sends the demotion and makes an unfinished entry in the Auto log. Two things then run side by side:
AutoLog:CheckRank (rank event, or 20 seconds, one retry, 20 seconds) and WaitForEntries (no bank entry for 10 seconds,
60 at most). FinishDemotion runs when both are done: numbers, announcement, note, mail. DemotionFailed opens the alert
again. entry.unfinished and entry.settling are saved, so a reload in between goes on at the next login.
case.rankState: pending, confirmed, failed, byhand. The retry sets the rank by number and never uses GuildDemote,
which could go one rank too far when only the roster was late.
```

Above `function BankWatch:GetCaseReturns(case)`:

```text
Which of the case's item withdrawals were put back by the same member (see OnItemDeposit).
Stacks put back whole don't count toward the total; partly used ones do.
Also counts what was taken (stacks and items). The ledger only keeps two days, so the
counts are saved on the case and used once its withdrawals have left the ledger.
```

## Modules/BlacklistBy.lua

Above `local GT = FurysGuildToolset`:

```text
Blacklisted by: who put each person on a guild's blacklist, and when.
The game's blacklist only gives the name and the note. The guild history (Roster) says who
added them ("X added Y to the Blacklist"). This module reads that history through its own
reader ("blby"), the first time everything LibHistoire has saved, and keeps the newest add
or remove per guild and person for good (a few bytes each), so the name stays after the
History log has dropped the line. Anyone blacklisted before the saved history starts stays
unknown: nothing in the game can tell.
```

## Modules/Calendar.lua

Above `local GT = FurysGuildToolset`:

```text
Calendar tab. A month grid
like the sesh calendar page, with each event's details on the right when you hover or click it.
Where the events come from:
  1. The Calendar helper (a small Windows tool, separate download, never in the addon zip). It
     reads each guild's sesh calendar link from this addon's saved settings (seshLinks below),
     downloads the sesh feed every 15 minutes and writes Data/Calendar.lua. The game reads that
     file at login and at /reloadui, so it is FurysGuildToolset.calendarFeed here.
  2. Paste calendar: the copy from the sesh calendar web page, read the same way as the weekly
     guild mail's paste (Events.ParseCalendar). Kept per guild until you clear it.
Nothing here sends anything by itself: guild chat lines wait for your Enter, the Message of the
day and the weekly mail ask first. Part of Events, so it is off while Events is off.
```

Above `local KINDS = {`:

```text
Kinds: a color each, found from words in the event's sesh channel and title. KINDS is the order
shown (legend, filter). Whole words only ("ava" was found in "available",
"raid" in "afraid"), and trial and dungeon names are looked for before the PvP words, so
"Moon Hunter Keep" is a dungeon. "vet training trial" still reads as a trial, not a dungeon.
A word ending in "*" also matches longer words ("cyro*" = Cyrodiil, "aetherian*" = Aetherian Archive).
```

Above `function Cal:OpenInEvents()`:

```text
Sign-ups live on the Events tab: it reads the sesh post you paste there.
Open in Events fills the Events tab with the event (name, time, description)
instead of opening the paste box. sesh's calendar feed carries no sign-ups, so the sheet starts
with no roles; Paste sign-ups on the Events tab reads the sesh post and replaces it.
```

## Modules/EventLog.lua

Above `local GT = FurysGuildToolset`:

```text
Event Log: keeps a searchable record of past guild events (bank items, bank gold and
roster changes) for every guild, shows them in a "History" tab with filters, and exports
them as tab-separated text for Excel, Google Sheets or Discord.

It sees everything LibHistoire has for each guild from the first-run look-back onward,
and keeps it for "keepDays" even after the game's own history window has moved on.
```

Above `self.entries, self.seen, self.ready = {}, {}, false`:

```text
The saved log (up to 40,000 events) is
read in small pieces after the load instead of all at once during it. Until it is read the
log is empty; everything that needs it waits with EventLog:WhenReady (guild history reading,
Members' rank dates, Blacklisted by, Rescan).
```

Above `-- Tight form`:

```text
The saved log has two parts. sv.packed holds the newest events as plain lines, one per event.
sv.packed.tight holds the older ones, about 85 events to a string, with every name, link,
rank, type and guild id written once in a word list. A log of 20,000 events went from 2.8 MB to 0.6 MB.

words = strings of "text~text~...": every text once, numbered from 1
lines = strings of "event~event~...": the fields of a plain line (g;id;ts;t;who;target;qty;link;
        amount;rank) with the word's number for a text, id and time as the step from the
        guild's event before it, empty fields at the end left off. Each string starts again
        from 0, so the oldest can be dropped without touching the rest.
from  = how many plain lines at the front of sv.packed it holds too.
linesBefore, wordsBefore = how many strings there were before those were added.

One load does this, in steps:
1. Read the tight strings, then the plain lines.
2. The first tight.from plain lines were also written tight at the load before. They are
   compared with what the strings gave back. Same: the plain lines go. Not the same: the new
   strings go, the plain lines stay, and this version doesn't try again (tight.failed).
3. Drop what is too old. A string goes only when all its events are too old.
4. With 250 or more plain lines, write them tight as new strings and remember how many (from).
So an event is never held only in a form that has not been read back from the saved file.
When the word list has more than doubled, everything is written from scratch the same way.
A Guild Toolset older than 2026.12.24.03 sees only the plain lines.
```

Above `function EventLog:ImportOldLog()`:

```text
Moves a log saved by an older version (sv.entries) into the packed log. Every event
is packed, read back and compared before it counts; one that doesn't come back the same stays
in the old log, and the old log is then never removed. The old log is left exactly as it was
for BACKUP_DAYS as a backup, then dropped so the saved file shrinks. Events already in the
packed log are skipped, so going back to an older version and forward again loses nothing.
```

Above `function EventLog:GetReturns()`:

```text
Matches each item withdrawal with later deposits of the same item (U.ItemKey: same item id
for stackable items, whatever the stack size or link numbers; same link for gear) by the
same member within returnHours, oldest withdrawal first. A deposit can cover several
withdrawals, and several deposits can cover one withdrawal.
Result: byEntry[withdrawal] = { taken, returned, lastTs }, byEntry[deposit] = { returnQty },
byId["guildId:eventId"] = the withdrawal's record (for Bank alerts).
```

Above `EventLog.gapId = "log"`:

```text
When LibHistoire resets a category ("Could not find managed range"), it starts again from the
newest piece of history and never hands over the piece before it, so those events never reach
the log (Dec 8: 52 minutes of bank withdrawals). The game itself still has them. The shared gap
check in Core/History.lua reads the game's own saved guild history (no server
requests) for the guilds that get alerts, in small steps, and hands this log what it lacks.
```

## Modules/Events.lua

Above `local GT = FurysGuildToolset`:

```text
Events: sign-ups from a sesh (Discord bot) event post, checked against who is in your group.

You copy the sesh post in Discord and paste it into the Events tab (Ctrl+V). The tab reads
the title, time, CP requirement and every sign-up section with its count and limit, such as
"Tank (1 / 2)", "DPS (1 / 8)", "Waitlisted (3)" (that role's waitlist), "Standby (0)" or "Attendees (4)" for a class with no limit.
Each sign-up is matched to an @account (by name, or the account you pick once) and shown as
in group, online, or offline.

Written from the ESO API and the ZOS UI source. What the game lets an addon do here:
  Chat: an addon can't send chat. Whispers and guild ads go into the chat box with
  StartChatInput and you press Enter.
  Group invites: GroupInviteByName runs only when you click Invite.
  Mail: opens filled in for you to send (GT.Actions.Warn).
  Group Finder: the listing is filled in the same way the game's own Create window does it
  (SetGroupFinderUserTypeGroupListing* on the draft, then RequestCreateGroupListing), only
  after you check the text and press Create listing. Applicants are accepted in the game's
  Group Finder window, by you.
  Discord: the addon can't reach Discord. "Copy for Discord" shows the text to copy.
Off on a new install.
```

## Modules/EventsTime.lua

Above `local MONTHS = { jan = 1, feb = 2, mar = 3, apr = 4, may = 5, jun = 6, jul = 7, aug = 8, sep = 9, oc`:

```text
The event's start time as a timestamp. Reads:
  Discord's own time as it shows on your screen: "Wednesday, November 25, 2026 20:00",
  "November 25, 2026 8:00 PM", "25 November 2026 20:00" (your own time zone);
  a sheet's Time: tag with the time zone written out: "Sat Nov 28 1:00 PM CT",
  "2026-11-28 13:00 CT", "Nov 28 8pm EST", "Saturday 8:00 PM UTC+1" (the next Saturday),
  "tomorrow 8pm CET";
  a Discord time code: "<t:1795000000:F>".
No time zone: your own. No year: the one that puts it closest to now. nil when it can't be read.
```

## Modules/EventsParse.lua

Above `local LABELS = { time = true, duration = true, ["repeat"] = true, ["repeats"] = true, ["when"] = tru`:

```text
Reading a sign-up sheet
Any guild's sheet, not only sesh posts.
  Line 1 is the title (unless it's already a sign-up line).
  Tags: "Time: Sat Nov 28 8:00 PM CT", "CP: 600", "Duration: 2 hours". Unknown lines are ignored.
  sesh's own layout: "Time" on one line and the date on the next.
  Role sections: "Tank (1 / 2)" (have / need) with one name per line under it. Role names
  with Tank, Heal or DPS in them are those group roles; others are the sheet's own roles.
  Standby, Tentative, Absent and sesh's Fills are never roles.
  Free-form sheets, best effort: one role per line ("MT: @Briar", "DD @Rumple",
  "R Plar: @Revan (Cantgetright86)", "DD" for an open slot). A boss-by-boss layout that
  repeats the roles without names only counts the first set.
```

## Modules/EventsSheet.lua

Above `local GUESS_MIN = 5`:

```text
The @account for a sign-up: the one you picked, the one written as "Name (@Account)", a match
by name, a close match when only one account fits, or the @name as written.
Returns account, how ("picked", "post", "name", "guess") or nil.
An @name on a sheet is often a Discord mention (@Rumple), not an ESO account, so it's
looked up like any other name first.
```

Above `local walkInRole = {}`:

```text
Two counts of open slots:
openSignup: the sign-up slots nobody has taken. A role's limit minus the people signed up
  for it, minus anyone in your group who didn't sign up but plays that role. Sign-ups who
  aren't here yet keep their slot. For ads before the group forms ("sign up").
openNow: the slots nobody in your group fills now. A role's limit minus the people in your
  group playing that role, so no-shows count as open. For ads once the group forms
  ("replacements, join now").
A section with no role (Attendees) and a limit counts everyone.
```

Above `local function TrialTag(ev)`:

```text
The trial
the post names (full name like "Rockgrove", or a short name like vRG), as "vRG" (or "nRG" for
Normal, read the same way as the Group Finder listing). nil when the post names none, or when
the title already names it.
```

## Modules/EventsInput.lua

Above `function Events:LookupAccount(account)`:

```text
Looks a typed @account up in everything the game lets an addon see: the members of all your
guilds, your friend list, your group and the game's recent contacts (recent).
There's no call that asks the server whether any account exists, so other names can't be
checked. Returns the entry from AccountCandidates, or nil and up to four close names.
```

Above `local MAX_SUGGESTIONS = 8`:

```text
Suggestions as you type
The game's own autocomplete (ZO_AutoComplete, the one under the mail "To" box), fed with
@accounts only: members of all your guilds, your friends, your group, and the game's list
of people you recently mailed, whispered or met (AUTO_COMPLETE_FLAG_RECENT). Each line shows
where the name comes from. Up, Down and Tab or a click pick one; Enter saves.
```

## Modules/EventsInvite.lua

Above `function Events:CodeWindow()`:

```text
When the code invites (it used to need a pasted event, so with none it silently did nothing):
  No event pasted, or the pasted one started more than CODE_HOURS_AFTER_START ago: anyone who
  types the code, up to a full group. Returns "open".
  An event pasted: the event's group size and CP. Returns "event", state.
This used to wait until the group formed (start time minus the forming
minutes) and invite nobody before that. Now turning it on invites right away, before the
form time too. "Forms" only switches the ads from sign-ups to replacements; nothing in the
game happens at that time, so nothing else changes.
```

Above `local function WithoutCode(template)`:

```text
The ad without the invite code, for when Invite by code is off. The words from the
one before {code} up to "or" go: "Type {code} into guild chat or whisper {me}." becomes
"Whisper {me}.", "Need {need}, type {code} or whisper {me}!" becomes "Need {need}, whisper
{me}!". With no "or" after it, the sentence (or its part after the last comma) goes.
```

## Modules/EventsDiscord.lua

Above `local DISCORD_MAX = 2000`:

```text
Discord
Discord takes far more than game chat: headers, bold, block quotes, :emoji: shortcodes (Discord
turns them into emoji when you send), <t:...> timestamps that show in each reader's own time
zone, and up to 2000 characters. The text stays plain ASCII so the game's text box keeps it.
```

Above `-- "vLC" for the trial you are in now, else for the trial the sheet names; nil when neither.`:

```text
Copy for ESO Logs. One line for the Archon app's "description for
the report" box, in the form he types by hand: "vLC Friday Fun Run with nUber".
ESO Logs did not fill in its {zone}/{progressDescription} tags for ESO logs,
 so GT writes the trial itself.
```

## Modules/EventsFinder.lua

Above `function Events.WantsVeteran(ev)`:

```text
Picks the trial in the Group Finder that the post names (full name, or vSS / nSS style
short names), Veteran unless the post says normal. Sets the draft's category and options. Returns
"Sunspire (Normal)" or nil when no trial is named.
Veteran unless the post says normal: "normal" anywhere, or an nSS-style
short name, makes it Normal. Also returns the trial short names it saw ("ss" -> "sunspire").
```

Above `local TRIAL_ROLES = { tank = 2, heal = 2, dps = 8 }`:

```text
Players per role for the listing: the whole group, not the open slots. The
Group Finder shows itself who is there and what's still needed. Each role is the limit of its
sign-up section; a trial with no limit for a role gets 2 tanks, 2 healers, 8 DPS. Never fewer
than already play that role in the group, never more than the listing's size (DPS trimmed
first). nil when nothing gives a number (a custom event with no limits).
```

Above `function Events:ListingDescription(state)`:

```text
The listing's description: the description from the sesh post. The Group
Finder shows the roles filled and needed itself. Paragraphs are joined; a list of short lines
becomes "a, b, c"; a line like "THERE ARE REQUIREMENTS" takes the list under it ("...: a, b").
The first line is left out when it's the title again in capitals. Cut at a word to the limit.
```

Above `local function ListingTitle(ev, typed, voice, pickedTrial)`:

```text
Tidy the title instead of refusing it: digits and symbols out, cut to the limit. If the
game still won't take it, fall back to the event's name, tidied the same way.
Order: the event's name with VOICE REQUIRED, the event's name, then the trial's
name. The first title the game refuses is kept so chat can say why.
```

## Modules/EventsMail.lua

Above `local GT = FurysGuildToolset`:

```text
Weekly mail: the Events tab's second view; the
Guild mail section of the Communications tab (Crier.lua). You copy the week from the
sesh calendar page (the day numbers, event names and times), paste it here, and the Toolset
writes one guild mail from it with your mail template. Send gives it to the whole guild (or the
ranks you pick) with the game's guild mail, and deletes the last weekly mail the Toolset sent in
that guild first. Mails you wrote yourself are never touched.

Written from the ESO API and the ZOS UI source (guildmailmanagement_keyboard.lua):
  RequestSendGuildMail(guildId, subject, body, rankId...)   no rank ids = all ranks
  RequestDeleteGuildMail(id), EVENT_CREATE_GUILD_MAIL_RESULT / EVENT_DELETE_GUILD_MAIL_RESULT
  GetNextValidGuildMailIdForGuild, GetGuildMailItemInfo, GetNumActiveGuildMailsForGuild,
  MAX_GUILD_MAIL_PER_GUILD, GUILD_PERMISSION_SEND_DELETE_GUILD_MAILER
Nothing is sent without your click on Send. The reminder only shows a pop-up.
Part of Events, so it is off while Events is off.
```

## Modules/EventsMailText.lua

Above `local function DayLine(raw)`:

```text
text: the copy from the sesh calendar page. today = { y =, m =, d = } (your own date).
A line that is only a number is a day of the month. The lines under it are that day's events:
a name, then (usually) its time. The month isn't in the copy: each smaller number after a
bigger one starts the next month, and the first number's month (last, this or next month) is
the one that puts all the days read nearest to today. Returns { { y, m, d, title, time }, ... }
and the first and last day read.
```

Above `function Events.MailText(events, tpl, today, weekOnly, notes, guildName, pastedFirst, pastedLast, tr`:

```text
Builds the mail. events/first/last from ParseCalendar; tpl = the guild's template;
weekOnly keeps today and the 7 days after it (the same weekday next week included).
notes = this week's lines for the top ("Special: ..."), guildName fills {guild}.
Returns subject, body, the number of events in it.
```

## Modules/EventsMailPanel.lua

Above `local root = WINDOW_MANAGER:CreateControl("FurysGuildToolset_EventsMailPanel", parent, CT_CONTROL)`:

```text
The root was "FurysGuildToolset_EventsMail", so its "$(parent)Template" button
clashed with the template window FurysGuildToolset_EventsMailTemplate. Built once only:
self.mailUI is set before anything else, and ui.done only at the end, so a build that
fails part way is never retried (that retry made the same error over and over).
```

## Modules/GuildInfo.lua

Above `local GT = FurysGuildToolset`:

```text
Guild tab. The first tab:
the guild as a whole, the parts of the game's Guild home, Guild listing and Ranks screens that
the Toolset didn't have. One guild at a time (Guild drop-down), three views:
  About us and MOTD       the message of the day and About us, read and edit (Save asks first);
                          Post in guild chat; a line with members, trader, keep and applications;
                          Release keep ownership (the game's own dialog asks).
  Guild finder listing    every field of the game's Guild listing screen; Save listing (asks
                          first) saves them all at once; Copy listing from another guild; Put
                          guild link in chat.
  Ranks and permissions   pick a rank (Rank drop-down), then every permission with a check box.
 Rank editing: click a permission to
                          turn it on or off; Edit rank renames, moves, adds, deletes or changes
                          the rank's icon. Each change asks first, then saves all ranks
                          at once, the way the game's Ranks screen saves.
Every call here is a public game call (ESOUI API list), gated by the same rank permissions as
the game's own screens. Nothing changes without a click and a confirm.
```

## Modules/GuildMail.lua

Above `local GT = FurysGuildToolset`:

```text
Guild mail: Active mails and Create a new message. The Communications tab's Guild mail section gets a View drop-down:
  Active mails    every guild mail still out in the guild, by anyone: who sent it, to which
                  ranks, when it runs out. Right-click to read it, copy it or delete it.
  Create a new message     write any guild mail: subject, text with a count, ranks, Send (asks first).
  Weekly events   the weekly events mail (Modules/EventsMail.lua), as before.
The guild picked is the same one in all three (GT.Events:MailGuild).
Game calls (public, ESOUI API list): RequestSendGuildMail(guildId, subject, body, rankId...),
RequestDeleteGuildMail(id), GetNextValidGuildMailIdForGuild, GetGuildMailItemInfo,
GetGuildMailTargetRanks, GetNumActiveGuildMailsForGuild, MAX_GUILD_MAIL_PER_GUILD,
EVENT_CREATE_GUILD_MAIL_RESULT, EVENT_DELETE_GUILD_MAIL_RESULT. Both need the "Manage Guild
Mail" rank permission, as in the game.
```

## Modules/HistoryTab.lua

Above `local GT = FurysGuildToolset`:

```text
History tab. Laid out like the game's own guild history window:
  * a row of categories just above the footer (menus at the bottom, like every tab): All, Roster, Bank items, Bank gold, Trader, Unlocks,
    Customization, Alliance War (the game's seven, in the game's order and words, plus All);
  * drop-downs in the footer: Type (the game's subcategories and finer ones), When, Guild,
    View, and Quick views (one-click setups for the questions officers ask most);
  * sortable columns, and the search box in the title bar.
Where the events come from:
  * Roster, Bank items, bank gold deposits and withdrawals: the Toolset's own History log
    (Modules/EventLog.lua), kept for as many days as you set, in every ticked guild at once.
  * Customization, Unlocks, Trader sales, Alliance War, hired trader bids and heraldry: read
    from LibHistoire's saved guild history when you open them (a processor that iterates a
    time range and stops), never copied into the saved file. Trader sales alone can be
    thousands of lines a week.
Customization, Unlocks and Alliance War are read only when you pick that
    category. Reading a category makes LibHistoire (request mode Automatic) download it for
    the next 3 days, so "All" must not touch categories the Toolset doesn't otherwise use.
The Toolset's extras: the put back matching for bank items (EventLog:GetReturns), the
"Taken / put back" summary per member and item, and how far back the log goes.
```

## Modules/HopperWatch.lua

Above `local AUTO_REASON = "^left .- after .- %((%d%d%d%d%-%d%d%-%d%d)%)$"`:

```text
Once: the gap check in 2026.12.09.01-.03 worked the hoppers out again from
months of history and added everyone who had ever left quickly to the watchlist (and the Auto
tab) with today's date. An automatic entry whose leave date is more than two days before the
day it was added came from that, not from a live leave, so it is taken off again.
```

## Modules/HopperWatchList.lua

Above `function HopperWatch:GetWatchEntries()`:

```text
The Bad Guys tab.
One row per person. entry = { name, watch = watchlist entry or nil, bans = { { guildId, note } },
hops = hopper records not dismissed, newest first }. A hop in a guild that has blacklisted them
since is marked blacklisted here, as the old Bank hoppers tab did.
```

## Modules/Members.lua

Above `local GT = FurysGuildToolset`:

```text
Members: a roster overview (rank, time in guild, time at rank, last online, guild note)
and an Inactive tab that flags members who have been offline too long.

API limits:
  * The roster only gives "seconds since logoff" (GetGuildMemberInfo). That is when the
    member last logged off, so "last online" is a date, not an exact login time.
  * The game does not store when someone got their rank. We take it from roster history
    (promotions, demotions and joins, through LibHistoire, all of it that LibHistoire has
    saved, see Members.historyReadAll) and from what the History tab has
    already logged. For anyone whose last rank change is older than that, the tab shows
    "before <date>", the oldest roster event we have for that guild.
  * The game does not store when someone joined either. Time in guild comes from the same
    roster history (their latest join or accepted application), with the same "before <date>"
    for anyone who joined before the oldest roster event we have.
```

## Modules/MembersList.lua

Above `function Members:GetColumns()`:

```text
Column layout of the Members tab; the Guild column only shows with "All guilds".
The game roster's columns were added (status, alliance, rank icon, location, class,
level). The three icon columns have a small icon for a heading (head) and sort like the rest.
With "All guilds" the two time columns show only the length, so the Guild column still fits;
the dates are in the row's hover tip.
```

## Modules/MembersInactive.lua

Above `local limit = {}   -- [rankIndex] = days, or false for a rank that is not checked`:

```text
The day limit is worked out once per rank, not once
per member, and the full row (character, zone, rank name) is only read for members
over their limit. Five full guilds took about 100,000 calls; this takes under 8,000
and gives the same list.
```

## Modules/MembersActions.lua

Above `local PromotionMail = { waiting = {} }`:

```text
Every place that raises a rank goes through Actions.SetRank or Members:BulkSetRank, and both call
PromotionMail:Expect right before GuildSetRank. Promotions made in the game's own guild window don't.
Expect listens for EVENT_GUILD_MEMBER_RANK_CHANGED only while someone is waiting (30 s at most), then
the mail goes into the queue of Actions.SendMailNow. The body is built when it leaves, so the warn limit
is the current one, and a member whose rank changed again gets no mail. The queue is not saved: a mail
still waiting (guild bank open, a fight) at a reload is lost.
```

Above `local function MemberIn(guildId, name)`:

```text
The member items on names in the Events tab too. The Events menu
already has Whisper, Invite, Mail, Copy, Set rank and Kick, so these are the rest of the
Members tab's items. EventItems: the ones that don't depend on a guild. EventGuildItems: Edit
note, Promote, Demote, Make guild master and Say welcome, for each of your guilds they are in
(with the guild's name after the label when there is more than one). Every change still asks.
```

## Modules/Milestones.lua

Above `local GT = FurysGuildToolset`:

```text
Member anniversaries: notices when a member of a guild you get alerts from reaches
30, 90 or 365 days in the guild (your own list), and puts a congratulations in that guild's
chat box for you to press Enter. The addon can't send chat; nothing is posted by itself.

The join date comes from roster history (the Members tab's "Time in guild"), so it only
knows members whose join is in the roster history LibHistoire has saved. A milestone only
counts on the day it happens or up to GRACE_DAYS later, so turning this on doesn't bring up
every old anniversary at once. Each one is offered once.

A member stays on the waiting list until your own line naming them
shows up in that guild's chat. Filling the chat box takes nobody off (Esc keeps them), and the
game is asked to save right away, so a crash afterwards can't bring the name back.
```

## Modules/Raffle.lua

Above `local GT = FurysGuildToolset`:

```text
Raffle: sells raffle tickets for gold deposited into a guild bank and/or mailed to you, then
draws the winners. The guild is optional, so groups that aren't guilds (housing, fashion)
can run a mail-only raffle.

Tickets: the amount alone decides. Every gold deposit into the raffle guild's
bank, and every mail with gold attached (optionally only with a word in the subject), between
the start and the end of the sale buys amount / ticket price tickets, rounded down. The
remainder of each payment is dropped, not carried over, and plain donations buy tickets too.
Tickets per person stop at the optional cap. Unused gold is shown as "Not used".
Tickets can also be added or removed by hand (right-click a row, or /gt raffle add).
Gold mailed to you and then deposited by you counts once, for the sender (see Routing).

Several raffles at once: each raffle has its own settings, sale, draw and posts.
A payment that only one raffle could take counts for it as above. When two or more raffles
could take it (same guild bank, or both take mail, and both selling at that moment):
  mail counts for the raffle whose subject keyword is in the mail's subject;
  a bank deposit counts for the raffle whose ticket price it is an exact multiple of
  (so give each raffle an odd price: 1,001g, 1,003g, ...).
Anything still unclear (no match, or several) goes to the Unassigned list instead of being
dropped; you right-click it there to count it for a raffle or ignore it. When a raffle's
winners are drawn, every payment it counted is locked to it, so later raffles can't move it.

Bank deposits come from LibHistoire through the raffle's own reader, so the first time the
raffle is turned on it reads the whole look-back period, and every deposit is kept for
45 days. A raffle can start in the past and still count every deposit since its start.
Mail: the game only lists your mail while the mailbox is open, so every time you open it,
each mail with gold attached is recorded once (by mail id) with the time it arrived. The
draw waits until you have opened the mailbox after the sale ended.

The draw numbers the tickets 1..N (buyers in order of their first deposit), then picks a
random ticket for each prize. With one win per person, tickets of earlier winners are
skipped. Results are put in the guild chat box for you to press Enter; nothing is sent
automatically.
```

Above `}`:

```text
startedAt, endedAt: set by Start sales now / End sales now
adjust = { [name] = tickets added (+) or removed (-) by hand }
excluded = { [name] = true }: left out of the draw
changes = { { ts =, who =, text = } }: every change made by hand
confirmed = { [name] = { n = tickets confirmed, ts =, how = } }: ticket confirmations
draw = { ts =, total =, results = { { n =, ticket =, who =, from =, to =, tickets =, void =, slot = } } }
```

Above `function Raffle:KeepFrom()`:

```text
How far back payments are still wanted: KEEP_DAYS, or the start of a raffle that began
earlier and is not drawn yet.
A drawn raffle left in the list no longer counts here. It
kept every gold deposit of every ticked guild for ever, and the saved file kept growing.
```

Above `Raffle.gapId = "raffle"`:

```text
Gap check: a LibHistoire reset can leave a stretch of bank gold
history the raffle's reader never gets (see Modules/EventLog.lua). Once the raffle's reader
has caught up, the shared gap check in Core/History.lua reads the game's own
saved history (no server requests) of each guild a raffle takes bank deposits in, back to the
oldest deposit kept, and hands over the deposits the raffle is missing.
```

## Modules/RaffleRouting.lua

Above `function Raffle:Routing()`:

```text
Every payment, routed once: { byRaffle = { [id] = { d, ... } }, unclear = { { d =, why =, candidates =, how =, r = } },
passed = { [d] = gold of this deposit that buys no tickets }, owed = mailed gold you still hold }
unclear holds the payments still to decide and those decided by hand (to undo).

Gold mailed to you for tickets is the sender's payment. When you then put
that gold in the guild bank, your deposit is the same gold again, so it buys you no tickets
until every mailed gold piece is passed on. In time order: each counted mail adds to what
you hold, and each counted bank deposit of yours first pays that off (passed[d]); only the
rest of the deposit is yours. 100,000g mailed, then 101,000g deposited = 1,000g for you.
```

## Modules/RaffleTickets.lua

Above `function Raffle:NumberByTime(r, byName, price)`:

```text
Numbering by time (new raffles): every payment's tickets, and every ticket added by
hand, get the next numbers at the time they came in, so someone who buys again later gets
numbers spread through the list. Tickets over the per-person cap are dropped from the later
payments, tickets removed by hand come off the person's latest tickets, and someone left out
of the draw gets no numbers. Returns the total number of tickets.
```

Above `function Raffle:KeepNumbers(r, list, byName, price)`:

```text
Ticket numbers never move. Every number handed out is saved in r.issued (blocks of
{ who, from, to }), and only new tickets get new numbers, always after the highest number so
far. Tickets taken away come off the person's highest numbers and those numbers are not used
again. The first time a raffle is seen, the numbers it shows right then are saved as they are.
Returns the number of tickets in the draw.
```

## Modules/RaffleDraw.lua

Above `if self.sv.show then`:

```text
With the draw show on, Draw winners opens the show WAITING. The winners
are drawn when you click Start in it, so the show can sit on screen (on stream) first.
The report window hides during the show, so its list doesn't give the winners away, and
comes back on the Raffle tab when the show ends.
```

## Modules/RaffleShow.lua

Above `local SHOW_NAME = "FurysGuildToolset_RaffleShow"`:

```text
Draw show
One winner at a time: countdown, the buyers' names spinning and slowing down, then the
winner. Next winner waits for your click.
The show opens WAITING, with nothing drawn, so it can sit on screen (or full
screen, for streaming) until you click Start. Start is the real draw (except in a rehearsal,
where it picks pretend winners): the winners are picked and saved that moment, and the show
reveals them. Closing the window before Start draws nothing. Once drawn, closing the window
or a reload changes nothing about who won. The draw also asks the game to
write the saved file soon; a crash in the seconds before the game does so can still lose it.
```

Above `function Raffle:OpenShow(r, opts)`:

```text
opts.start(): run by Start. Returns the results to reveal (a list, maybe empty) and the ticket
  total, or nil to stay waiting (it printed why).
opts.count: how many winners to expect (for the marks while waiting).
opts.print: print each winner in chat when shown; winners not shown yet are printed on close.
opts.after: called once a started show ends (or is closed). Default: back to the Raffle tab.
opts.rehearsal: a practice run: the title says so.
opts.waiting: what the prize line says while waiting.
```

## Modules/RaffleConfirm.lua

Above `local CONFIRM_SUBJECT = GetString(SI_FURYSGUILDTOOLSET_OUT_CONFIRM_SUBJECT)`:

```text
Ticket confirmations
A mail to each ticket holder saying their tickets are in: how many, their numbers, when
sales end. Off until turned on (Guild Toolset settings > Raffle > Ticket confirmations).
r.confirmed[who] = { n = tickets confirmed, ts = when }: someone whose tickets went up since
(or who never had one) is waiting for a confirmation.
How they go out:
  * the Send confirmations button on the Raffle tab mails everyone waiting, after a
    pop-up that says how many and roughly how long;
  * when a payment arrives, depending on "When a payment arrives": nothing (button only),
    a chat line with a [Mail confirmation] link that opens the mail for you to press Send,
    or Send it automatically (only for payments that arrive after you picked that).
Background mails go through GT.Actions.SendMailNow, the queue the demotion and welcome mails
use: one mail at a time, each opening the mailbox quietly, waiting while you're in combat,
busy or at your own mailbox, and trying each mail up to 3 times. That paces them well below
the game's mail limits (roughly one every 15 seconds).
```

## Modules/Recruit.lua

Above `local GT = FurysGuildToolset`:

```text
Recruiting: zone ads with a cooldown per zone, a zone tour that moves on when you post,
whisper leads, "Invite to" on player names in chat, join notices, and welcomes.

Written from the ESO API and the ZOS UI source. What the game lets an addon do here:
  Chat: an addon can't send chat. Ads and welcomes are put into the chat box with
  StartChatInput and you press Enter.
  Travel: JumpToGuildMember, JumpToFriend and RequestJumpToHouse are normal API calls.
  The tour only travels after you post the ad yourself (or press the Next zone key), so
  every jump comes from a keypress of yours. There is no unattended loop.
  Invites: GuildInvite only runs when you click Invite. Whispers never invite anyone
  on their own.
  Mail: the welcome mail opens filled in for you to send, unless you turn on
  "Send automatically" (sent through GT.Actions.SendMailNow, like the demotion mail).
Every part starts turned off on a new install.
```

Above `function Recruit:Listen()`:

```text
Listen only for what is turned on. Chat: zone ads (your own posts) and whisper leads.
New members: the scoreboard, join notices and welcomes. The "Invite to" line on a name in
chat is added to the game's menu the first time that switch is on (a hook can't be taken off,
so it checks the switch each time). Called at login and whenever one of these switches changes.
```

## Modules/RecruitAds.lua

Above `local AD_WATCH_MS = 1000`:

```text
The ad goes into the chat box's text first (zone channel), then the box opens.
If the game window isn't in front (alt-tabbed during the load screen), opening can't take
the keyboard, and the box can sit "open" without it, so Enter never reaches it. The text is
already in the box either way, and the watch below closes a box that has no keyboard, keeping
the text: pressing Enter then opens chat with the ad ready to post.
```

Above `local function Plain(text)`:

```text
Your own zone message that matches the ad starts that zone's cooldown, and moves the tour on.
Compares chat text by what it says: links become their names, colors and extra spaces go,
case doesn't matter. The game can send a posted message back with links or spacing
written a little differently from how it was typed.
```

## Modules/RecruitTour.lua

Above `function Recruit:NotTourZone()`:

```text
An ad only counts out in a zone's open world, towns included.
A house, group dungeon, trial, arena, battleground, delve or public dungeon is not: zone chat
there stays in that place. Delves and public dungeons have "dungeon" maps (the check the
game's own map uses); the map is moved to where you stand first, unless the world map is open.
Returns what to call the place you're in when it isn't open world, or nil when it is.
```

Above `function Recruit:FindWaysInto(zoneId, houses)`:

```text
Everyone you could travel to in a zone's open world: guildmates, then friends, then a house
you own there. Only people standing in the zone itself count. Anyone inside a public
dungeon, delve, group dungeon, trial or any other instance has a different zone id (the
zone is only its parent), so they are skipped. People a jump already failed on this
session are left out too.
Returns a list of { kind =, name =, houseId = } (empty when there's no way in).
```

Above `function Recruit:ToggleTour()`:

```text
Zone tour
Start: you get the ad in this zone's chat box (or travel on if this zone is on cooldown).
Each time you press Enter on the ad, you travel to the next ready zone, and on arrival the
ad is in the chat box again. Nothing happens until you press Enter.
```

Above `local MAX_TRIP_TRIES = 8`:

```text
One trip. Called by your ad post during a tour, the Next zone key, or a row's menu.
If a jump fails (the game says no, or the travel never starts), the same trip tries the
next person in that zone, then the next ready zone, up to MAX_TRIP_TRIES jumps. It never
goes on to a second trip by itself: after you arrive, the next trip waits for your post.
```

Above `local RETRY_DELAY_MS = 2000`:

```text
reason: the game's own text for a refused jump, or nil when the travel never started.
The next try always waits a moment. Jumping again straight from the game's error event
would register the next attempt's listener while that same error is still being handed
out, so one refusal would count as a failure for every attempt in a row (bug).
A refusal that is about you, not the person (you're in combat, or the game gave the same
answer for two different people in a row): the trip waits a few seconds, or until combat
clears, and tries the same person again, up to MAX_TRIP_WAITS times. (Before it gave up and asked you to press the Next zone key.)
```

## Modules/RecruitJoins.lua

Above `local function NameList(names)`:

```text
Puts the welcome in the guild's chat box, if you aren't typing and the cooldown is over.
Otherwise you get a chat line with a link that does it when you're ready.

One welcome for everyone. While a welcome this put in the chat box is
still there unsent (Enter clears the box; clicking away closes it but keeps the text), the next
join in that guild is added to it: "Welcome @A, @B and @C". Too long for chat = a link instead.
```

## Modules/RecruitScore.lua

Above `local function AdKey(text)`:

```text
Recruit scoreboard
Every ad you post is noted (when, which zone, which wording). When someone joins the guild
you recruit for, the join counts for an ad when:
  * you posted an ad in the zone they are in, within the last scoreMinutes, or
  * you invited them or accepted their application, and you posted an ad within the last
    scoreMinutes (they may have moved on to another zone since).
The newest matching post gets the join. Other joins are counted as "not from an ad".
An ad is known by its words: change the words and it counts as a new ad, so the scoreboard
shows which wording works. Saved as short text lines to keep the saved file small.
```

## Modules/RemovedMembers.lua

Above `local GT = FurysGuildToolset`:

```text
Removed members.
How the old rank is known:
  * lastRank: the rank of every current member, saved at login and kept up to date by the
    roster events. When someone leaves or is kicked (seen live, or found missing at the next
    login), their saved rank is kept in `removed`.
  * Roster history (LibHistoire and the History tab log): joins, promotions and demotions carry
    the rank, so people who left before this existed still get their last rank when the history
    we have shows it.
The game gives rank ids that stay the same when a rank is renamed or moved; the name at the
time is kept too, for a rank that was deleted since.
Nothing changes on its own: "Give back old rank" asks first.
```

Above `function Members:TellReturning(guildId, names)`:

```text
"@name is back in Guild. Their rank before they left: Officer (left 2026-11-03)."
On screen (and in the chat and Command Center's inbox), for every returning
member; the "give it back" hint only when the old rank is above the one they have now and
you may promote in that guild.
```

## Modules/GuildBankJob.lua

What Restack and Clear guild bank junk share: the events while the bank is open, the scan a moment after a
change, the key strip button, the double key press guard, the question before a start and the moves inside
your own bags. `Job.Mix(module, name)` adds it to a module; the module brings Scan, BuildKeys, Start, Tick and
Abort. The steps of a run stay in each module, because they differ.

## Modules/Restack.lua

Above `local GT = FurysGuildToolset`:

```text
Guild bank restack: puts part stacks of the same item in a guild bank back
together, so the bank holds 1 full stack where it held 3 small ones.

The idea comes from Roomba (ESOUI 402) by Masteroshi430, Wobin, CrazyDutchGuy, Ayantir and
silvereyes. Roomba's code is under CC BY-NC-SA, so none of it is used here: this is our own
code, built from the idea. Thank you for the idea.

The game has no call that moves items inside a guild bank, so each item goes the long way:
its part stacks are taken out into your bag one by one, then put back in as full stacks.
Every move shows in guild history as a withdrawal and a deposit by you, and Bank alerts
count a stack put back whole as returned.

Items you carry yourself (bag or craft bag) are fine: the toolset counts what you had
before it starts and only ever puts back what came out of the bank. A merged stack that
holds some of yours is split first.

Lite mode (restack each item as you put it in) is gone. It pulled
items back out while you were still depositing; put everything in, then press Restack.

Off means off: while the feature is off nothing is registered at all. While it is on, only
the guild bank open/close events are, until you open a guild bank.
```

Above `function Restack:Start(list, guildId)`:

```text
Running a restack: one item at a time, one move at a time
run = { list, guildId, index, group, own, phase ("take" or "put"), takeIndex,
        expect (what Have() should read once the last move went through), since, tries,
        taken (stacks taken out), put (stacks put back), stacksBefore, stacksAfter, done }
```

## Modules/Setup.lua

Above `local GT = FurysGuildToolset`:

```text
Start here in LibFury's guide window (opts.dots, T.Guide): short steps, one big idea each, at most six real
switches with a plain line under each (hint), and a recap with three things to remember on the last step. It opens
with the report window the first time on a new install, with the Start here button, the settings page and /fgt start.
Every switch reads and writes the same saved setting as the settings page; nothing turns itself on, and (suggested)
is only a word. T.Guide is made with the theme, so the file-level G is filled in when the guide is first shown.
The intro video's link is `video` in the window's options; no link, no button.
Closing the guide or the settings with a change that needs a reload asks to reload (with Cancel). The last step has
the same as a button. A button that opens the report window sets `away`: closing the window brings the guide back.
```

Above `local FEATURES = {`:

```text
Every feature on the page, in the order a new officer is likely to want them.
  get / set   read and change the same saved setting the settings page does
  reload      true when the change only takes effect after a reload
  perGuild    true when it only works in guilds ticked in step 2 of the guide
  tab         the report tab it belongs to
  settings    opens its settings
```

## Modules/TraderBids.lua

Above `local GT = FurysGuildToolset`:

```text
Trader bidding: your own list of traders to bid on, next to the bids the game
says are in, the guild's own bid history, and travel to any trader.

You pick the traders and the amounts. The addon never suggests a trader, an amount or an
order: it only shows what the game and your guild's own history say, and checks the plain
mechanics (a planned bid that isn't in yet, an amount that differs from your plan, two bids
at the same amount, a bid that isn't on your list, a bank that can't cover them).

The Trader tab shows it (views Bids and Bid history, Modules/TraderWeekBids.lua). Your lists sit
with the trader week totals, once for all your accounts on this megaserver.
```

Above `local zoneIds`:

```text
Travel to a trader
The game's own jumps, free ways first: from the wayshrine you stand at, to a group member,
guildmate or friend in the trader's zone, or to someone online elsewhere (from a wayshrine the
trip on is free). Wayshrine travel that costs gold asks first.
```

Above `function TB:HookBidWindow()`:

```text
Puts your planned amount in the game's bid window when it picks a guild. It only fills the
box: you still press Bid. A hook can't be taken off again, so it is added the first time the
setting is on and checks the setting each time.
GT.bidFillTaken: another addon that fills the same box can set this function.
While it answers true for a guild, this one leaves the box and its chat line alone, so two
plans never write over each other.
```

Above `TB.reminded = {}`:

```text
Bid reminder
At login and while you play: when bidding closes within 24 hours and a guild where you may
bid has planned bids not in yet, a small on-screen alert says so (once per window, and once
more in the last hour).
```

## Modules/TraderWeek.lua

Above `local GT = FurysGuildToolset`:

```text
Trader week: weekly totals per guild for the guild store and the guild bank, lined up
with the guild trader week (it starts when traders change hands on Tuesday).

  Sales:    items sold in the guild store, what they sold for and the tax the guild earned.
  Trader:   what the week's trader cost: bids placed the week before (they buy this week's
            trader), minus bids refunded at the trader change, plus traders hired outright.
  Bank:     gold and items members put in or took out.
  Members:  per member, what they sold, the tax that made, and what they gave or took.

All data comes from LibHistoire through its own reader ("weekly"), so on first use it reads
the whole look-back period without replaying old events to the alert modules. Only the
weekly totals are saved, not the single events.
```

Above `local function SharedData()`:

```text
The totals of a guild were
saved again on every account in that guild, up to three copies of the same 1 MB. Now they
sit once per megaserver in FuryGMT_SV[world]["$Shared"].trader, for all your accounts:
  weeks [guildId] = { [weekStart] = week totals }
  days [guildId] = { [local midnight] = { n =, q =, v =, x = } }   (sale details)
  detailsDone [guildId] = true once the sales already counted were read again for the details
  detailsFrom [guildId] = the first sale (event id) the regular reader counted with its details
    while detailsDone wasn't set yet, so the details pass leaves it and every later one
  cursors ["weekly:<LibHistoire key>"] = last event id read (Core/History.lua), so the totals
  and the place reading got to always travel together.
```

Above `local function MoveOldCopy(sv, data)`:

```text
Moves this account's old copy into the shared store. A guild's totals travel with the places
reading got to, so nothing is counted twice: the reader goes on from the place saved with the
totals that were kept. Of the copies your accounts hold, the one read furthest wins (event ids
only grow); an older copy is simply dropped.
```

Above `function TraderWeek:Today(guildId)`:

```text
Today's sales in a guild (since midnight on your PC's clock): sales, tax, and true once the
trader history reader has caught up (false = still reading).
Read from the saved per-day totals (data.days, the Trader tab's "Sales per day"), which the
regular reader keeps across logins. Before, a separate login pass counted today's sales again,
kept them only in memory, and could miss the ones from earlier in the day (Command Center showed
"today 0" while guild history showed 8 sales).
```

Above `local function Add(t, key, info)`:

```text
Sale details
Per trader week: w.items [item name] = { n = sales, q = items, v = sold for, x = tax, l = a link },
w.buyers [@name] = { n, v, x }, w.hours [0-23, your PC's clock] = { n, v, x }; and per guild,
data.days [local midnight] = { n, q, v, x }. Only for guilds ticked in the guild settings.
```

Above `function TraderWeek:StartDetailPass()`:

```text
One pass, once per guild, over the sales already counted before 1.34.42 (from LibHistoire's
saved history, no server requests), to fill in their details. It collects into scratch tables
and adds them only when the pass is complete, so a logout part way just means it runs again.
Sales the regular reader counted with their details are skipped (from data.detailsFrom on).
That place is saved. Before, only the sales of this session were skipped, so after
a /reloadui part way through the first read the sales of the session before were added twice.
```

Above `local function TraderKey(text)`:

```text
Sorts out the bids placed for a week's trader. Returns:
  { bids = { { k, a, who, ts, result = "won" | "lost" | "pending" | "unknown", raised } },
    all = total bid, cost = what the trader really cost (the winning bid + traders hired
    outright), won = name of the trader won or hired, pending = true while bidding is still open }
One line per trader.
  * A raised bid is a second line in the bank history holding only the extra gold, so the
    lines for one trader are added up.
  * The refund gives the whole bid back as one line: a trader with a refund lost, and what
    came back is what was bid.
  * A guild wins one trader at most. Of the bids without a refund, the trader the guild had
    that week (w.trader) won; when only one is left, that one won. When several are left and
    the trader is not known, none is counted: they read "unknown" and the cost is not known.
Before, every line was its own bid: a raise counted as a second winning bid, and every bid
whose refund was not read yet counted as won and was added to the cost.
```

## Modules/TraderWeekLists.lua

Above `local TRADER_COLUMNS = {`:

```text
Rows: traders view
One row per trader you held, for as many weeks in a row as you held it, so you can see
whether the revenue at each trader (tax plus member deposits) paid for it, and compare one
trader with the next.
```

## Modules/TraderWeekMail.lua

Above `local MAX_CHAT = 350`:

```text
Guild chat shout-outs
The addon can't send chat itself: it puts the text in the guild chat box and you press
Enter. A long top ten is split into parts; each part goes in the box after you send the one
before it.
```

## Settings.lua

Above `function Settings:AddPage(id, title, controls, withDefaults)`:

```text
Big sections have settings pages of their own ("Fury's Guild Toolset - <title>"),
like the Crier, so the main page stays short. The main page keeps a small section with a
button that opens each one. Only where the controls are shown changes; the saved settings
stay the same.
```

Above `function Settings:Boxes(options, keepOrder)`:

```text
Every feature sits in its own box that opens and closes (a LibAddonMenu submenu,
closed at first), the same look as every Fury addon. The work is done by the shared
file (LibFury, T.Boxes), which also sorts the boxes A to Z and adds "on" or "off" to the
name of a box whose feature has one main switch.
```

Above `local RULE_PARTS = {`:

```text
The same numbered parts (ten) in every guild's box, each starting with one plain line
on what it is for. A part whose feature is switched off says so and names the switch. The
parts are headings inside the guild's box (LibAddonMenu can't put a box inside a box).
  text  what the part is for
  off   module id whose main switch the part needs; box = that switch's box on the main page
```

## UI/CommandCenter.lua

Above `local GT = FurysGuildToolset`:

```text
This addon's tiles in Fury's Command Center (an optional addon): pending guild applications,
new bank alerts, and bank alerts still waiting for a warn or a demote (on at install), and since
Inactive members, watched players who joined, the raffle, and anniversaries waiting,
and since 1.34.38 trader sales this week (off until you turn them on in the Command Center's
settings). Named buttons for the Command Center's Bridge tab, and guild events and
raffle times for its "Coming up" list (at the end of this file). The Command Center
counts them every few seconds and shows them on its strip and on this addon's card.
Without the Command Center installed, nothing here runs.
```

## UI/CommandCenterLists.lua

Above `local KEEP_S = 300`:

```text
Tiles. All start turned off (not essential). Each one only counts while its feature
is turned on in this addon; otherwise its card line says the feature is off.
Kept for 5 minutes, and an old value is given out while the new one is
worked out a moment later, in a frame of its own. Reset(key) makes the next call work it out
again at once.
```

Above `local BID_WINDOW = 24 * 3600`:

```text
"Coming up" on the Command Center's Bridge tab: the event you have sign-ups for, and
when each raffle starts or ends. Asked only while the Bridge is on screen. An older Command
Center has no "Coming up" list, so nothing is handed over.
Trader bids on your list that aren't in yet,
in the last 24 hours before bidding closes, for guilds where you may bid. The game's weekly
bids list is asked for at most once a minute (Trader bidding does it), and only in that window.
```

## UI/ReportWindow.lua

Above `local GT = FurysGuildToolset`:

```text
One window, one tab per module. A module registers a tab with:
  GT.Report:RegisterTab({
      id = "bank",
      title = function() return "Bank (3)" end,     -- string or function
      tip = "What this tab shows",                   -- optional hover text for the tab button
      GetSummary = function() return "..." end,      -- optional line under the tabs
      OnSummaryClicked = function() end,             -- optional: a click on that line
      summaryClickTip = "..." or function,          -- optional: its hover words
      GetOffText = function() return GT:FeatureOffText(on, "Name") end,  -- optional: shown while the feature is off
      about = { "line", ... },                       -- optional: what the tab is for, listed while it has no rows
      about = { lines } or function, aboutTitle = "..." or function,  -- optional: shown while the tab has no rows
      emptyText = "..." or function,                 -- optional: the top line's note while it has no rows
      hidden = true,                                 -- optional: no tab button
      GetRows = function() return { { text=, tooltip=, actions={ {label=, fn=}, ... } } } end,
      footer = { { label = "Dismiss all", tip = "Hover text", fn = function() end, main = true/nil }, ... },  -- optional
Filter = true puts a drop-down (arrow) on the left; menu = true gives an action
          button that opens a menu the arrow too. The rest sit on the right, Export / copy last.
      searchable = true,                             -- optional: shows the search box, tab.searchText holds it
      searchable = "rows",                           -- the window itself keeps the rows whose text has it
      sectionBar = control or function,              -- optional: section buttons under the tabs (+ UpdateSectionBar)
      topBar = control or function,                  -- optional: controls in the title row, shown only on this tab
      subBar = control or function, UpdateSubBar = function() end,  -- optional: a bar above the footer buttons
      UpdateTopBar = function() end,                 -- optional: refreshes them (may hide them)
      GetExportLines = function() return { "header", "row", ... } end,  -- optional: adds an Export button
  })
Rows can have up to six action buttons ({ label =, tip =, fn = }). Every button
(tabs, footer, row actions, column headers) shows its tip on hover.
A tab can instead show aligned columns with clickable (sortable) headers:
      columns = { { title = "Member", width = 200, sort = "name", tip = "optional" }, ... },  -- up to 12; head = "icon" shows that in the heading instead of the title
      sortKey = function() return "name", false end,   -- current sort key, descending?
      OnSort = function(key) end,                       -- header clicked
  and its rows return cells = { "text", ... } instead of text, plus up to four actions
  (and optionally sortKeys = { [column] = number or text } to sort a cell by something other than what it shows, such as a time behind "3.5h ago")
  (buttons on the right, 86 px each; leave that much room after the columns).
Any row can set OnRightClick = function(control) end for a right-click menu.
Report.AddMenu(row, items) gives a row a menu of all its actions (see below).
```

Above `local GLOW_MS = 1300`:

```text
A footer button with action.glow gets a soft light that slowly fades
in and out around it (Anniversaries while someone on its list is online). One small game
animation, made the first time it's needed, and stopped whenever the button stops asking for
it, another tab's button takes its place, or the window closes.
```

Above `self.search:SetDrawLayer(DL_CONTROLS)`:

```text
The Recruiting bar draws its own floating-panel look (Recruit:UpdateBar, T.Hud), so it
is no longer skinned as a window here (removed its BG and this line then failed).
Search box: lighter than the window, violet edge, bright text, so it's easy to find.
It sits in the title bar, so it has to draw above the theme's title glow (DL_BACKGROUND),
which otherwise covers it. Solid black with a violet edge and bright text.
```

Above `local pool = ZO_ScrollList_GetDataTypeTable(self.list, COLUMN_ROW_TYPE).pool`:

```text
The
rows are made ahead of time, four at a time, once you stand idle after login
(LibFury.Prebuild), then handed back to the list. Report:Show finishes it first.
One row a step.
```

Above `local FIRST = {`:

```text
Tab order: grouped by job. With seven tabs to a row, the top row is
people and trade and the bottom row is the bank and the Crier. Guild first.
A tab not listed here
comes after these, in the order its module loads.
```

Above `function Report:ContentWidth()`:

```text
The window can be resized by dragging
any edge or corner. It is never smaller than it used to be (1200 x 600, taller with two tab
rows) and never bigger than the screen. Rows, headers, tabs and the footer follow its width;
the extra room is shared out over the columns, and a taller window shows more rows.
The size is saved in GT.sv.windowSize; without one the window opens at the old size.
```

Above `local function RowButtonClicked(button)`:

```text
A row's buttons get the Fury Night look.
A button gets its look, its click and its hover tip the first time it shows an action,
not every button of every row when the window first opens (most rows show none, their actions
are in the right-click menu). The click reads the action the button shows now, so a redraw no
longer hands each button a new function.
```

Above `local MENU_WAIT_MS = 250`:

```text
Asked for by events (history, roster, bank, mail...). A catch-up or a rescan can ask
hundreds of times in a row, so the requests are collected and the window is redrawn once,
a moment later. Your own clicks call Report:Refresh, which redraws at once.
A redraw
closes an open right-click menu, and on the Events tab the group and guild status events ask
for one all the time. While a menu is open the redraw now waits, and is done once when the
menu closes.
```

Above `local SEP_SHOWN = " | "`:

```text
The game's edit box drops tab characters, so exports are shown as CSV: commas between
columns, and a field that holds a comma or a quote is wrapped in quotes ("" for a quote).
Tabs build their lines tab-separated; this turns each one into a CSV line.
The copied text has tabs between the columns, so Excel and Google
Sheets split it into columns by themselves. The game's text box does not draw a tab at all, so
the box you see shows " | " there instead, and the text with the real tabs sits in a second,
unseen text box. Select all selects that one for Ctrl+C; the text you see turns violet while
it holds the selection.
```

## UI/ReportMenus.lua

Above `function Report.ChoiceButton(prefix, choices, current, tip, onPick, multi)`:

```text
A footer button that picks one of several choices from a menu.
choices = { { id, label, tip? } }; onPick(id) is called with the one clicked.
Every drop-down on every tab is one of these (filter = true: arrow, left side).
c.text, when given, is what the menu line shows (e.g. with a count); label is the button's.
The menu, the ticks and the button's words come from LibFury (T.ShowChoices,
T.PickText), the same as in every Fury addon. multi = true lets several lines be ticked:
current is then the first choice's id ("All") or a set { [id] = true }, and onPick gets the
new one. Report.Shown(value, id, allId) answers "is this one shown?" for both kinds.
```

Above `Report.MENU_HINT = GetString(SI_FURYSGUILDTOOLSET_RIGHT_CLICK_A_ROW_FOR_OPTIONS)`:

```text
Row menus
Rows have no buttons: every action for a row lives in its right-click menu, and the line at
the top of the tab says so. items = { { label =, fn = function(control) end }, ... }
The menus come from LibCustomMenu (votan). An item with submenu = function() return
{ { label =, callback =, disabled = }, ... } end opens a list beside the menu when the mouse
is over it (Set rank, Give raffle tickets); before, it closed the menu and opened a second one.
divider = true draws a line above an item, and the Kick items always have a line above them.
```

Above `function Report.ContactItems(displayName, opts)`:

```text
Whisper and Mail items for a menu. Nothing is sent until you press Enter or Send.
Also Kick and Kick and blacklist, on member names in every tab.
opts (optional): guildId = only that guild (nil or 0: any of your guilds they are in),
note = blacklist note to start with, onDone = after a kick, noRemove = leave them out
(tabs that have their own Kick items).
```

Above `local function OnBlacklist(guildId, displayName)`:

```text
Kick and Kick and blacklist for a menu. Kick shows for guilds where they are still
a member, you may remove members, and their rank is below yours (the game won't let you
remove anyone at or above your rank). Kick and blacklist also needs the blacklist permission,
and shows for people who already left too: then it only blacklists them. It is left
out where they are on that guild's blacklist already. Both open the usual confirm window
first, so nothing happens from the menu alone.
```

## UI/ReportRows.lua

Above `local MONTH_NAMES = { "Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "`:

```text
How dates, times and gold are shown on screen, the same in every Fury addon
(LibFury): "2026-12-02 15:05" becomes "Dec 2 3:05 PM" (or 15:05 with a 24-hour clock)
and "12,345g" becomes the amount in gold with the coin. Only what is drawn changes: exports,
chat lines and mails keep their own text.
```

Above `local FIT_ROWS = 400`:

```text
The columns share out their room by
what they hold. Each column is measured (its widest cell and its heading, in their fonts);
a column too narrow for its text borrows the room another column has to spare, so the
window keeps its width. Only number columns grow; icon columns keep their width. Only as many rows as FIT_ROWS are measured.
```

Above `local function CellKey(text)`:

```text
Every list with column headers
can be sorted by any column. A tab that sorts its own columns (sort = "key" and OnSort) keeps
doing so. For every other column the window sorts the rows it was given by what the cell
says: numbers as numbers (1,000g, #12, 6.1%), dates as dates, the rest as text. The order is
only how the list is shown, is forgotten at a reload, and is left alone in lists that are
split into sections (a row without cells, or a heading row).
```

## UI/ReportRefresh.lua

Above `local own = Resolve(tab.footer) or {}`:

```text
While the feature is off, Set up comes first. Export / copy always keeps its place,
so a tab with a full row of its own buttons loses its last one instead.
Drop-downs (filter = true) first,
on the left; Set up and the tab's actions after them, on the right, Export / copy last.
```

Above `local widths, snugs, total = {}, {}, 0`:

```text
The row always fits the window. When the buttons' widths add up to more than the
window has room for, each button shrinks to its label (plus padding), and if that's still
too wide, all of them shrink evenly.
A button is never narrower than its text plus
14 pixels of room on each side, whatever width the tab asked for.
```
