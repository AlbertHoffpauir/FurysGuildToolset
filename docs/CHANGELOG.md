# Changelog

## 2027.01.02.02
- Settings window: the four Set up first pages (Guilds to get alerts from, First scan and rescan, Chat messages, On-screen notes) are at the top of the menu, with their numbers, in the same order as on the game's own settings page. A reload of the UI is enough.

## 2027.01.02.01
- **Fixed: a switch that needs a reload of the UI could go back to what it was.** After a change to Guilds to get alerts from, two questions about a reload came up, one over the other, and answering the top one undid the change. Now there is one question, and your change stays. The same goes for the switches of Bank alerts, History log, Bank hoppers, Trader and sales, Raffle, Member anniversaries, the Applications log, and the welcome message and mail.
- The question also comes up when you close the settings window, not only the game's own settings page. A reload of the UI is enough.

## 2027.01.01.03
- The hints over a list (right-click, Ctrl-click) go on a line of their own when the line is too long, and are no longer cut short. A reload of the UI is enough.

## 2027.01.01.02
- Start here, Guard the guild bank: a second Good to know box says a guild can also demote by itself once you turn that on for it, and where. A reload of the UI is enough.

## 2027.01.01.01
Restart the game once after this update (a reload of the UI is not enough): the addon has new files, and the game only finds new files at a start.
- Tidied up the code: long files and functions are split by job. Nothing you see or do changes.

## 2026.12.31.03
- **Mail the bank rules on a promotion.** A new switch per guild, off at first. When you promote someone with Guild Toolset (one step, Set rank, several members at once, or giving back an old rank), they get a congratulations mail with your bank rules, the warn limit as it is set at that moment, and what happens to people who abuse the bank. It goes out once the game has reported the new rank, and only for ranks that may take from the bank. The question before the promotion says that a mail goes out. You can change the text in the guild's rules.
- With the switch on, right-clicking a member also offers **Mail congratulations and bank rules**, which opens the same mail filled in for you to send.
- A reload of the UI is enough.

## 2026.12.31.02
- **Auto-demote checks that it worked.** The Bank tab says "auto-demoted" only once the game has confirmed the new rank. If the rank hasn't changed after 20 seconds, the addon tries once more. If that fails too, the alert is open again and says in orange "NOT demoted, do it by hand", and no note and no mail go out.
- **The guild note, the demotion mail and the History entry have the full numbers.** After a login the bank history you missed comes in as one batch, and they were written halfway through it. They now wait until no bank entry has come in for 10 seconds (60 seconds at most). The demotion itself doesn't wait. If more bank entries arrive later, the addon's line in the guild note and the History entry are brought up to date; a line you changed yourself is left alone. A mail that is already out stays as it was.
- **Auto-demote also acts right after a login.** Withdrawals from today that the addon finds in its check for missed history now count for auto-demote too, with the same limits. Before, they only raised an alert, and the demotion waited for the next withdrawal the game reported.
- A reload of the UI is enough.

## 2026.12.30.02
- **The Recruit tab explains its number.** Point at the tab and it lists what the number adds up: pending applications in all your guilds, whisper leads, and welcome mails to write. A reload of the UI is enough.

## 2026.12.30.01
- Tidied the code of the settings window. Nothing you see or use changed. A reload of the UI is enough.

## 2026.12.29.04
- **New players notice Start here.** On a new install the Start here button is bright until the guide is finished, says "Continue: step 2 of 7" when you stopped on the way, and the settings window asks "New here?" on top. Skip closes the guide. Nothing changes if you already had the addon.
- Needs LibFury 2026.12.29.08. A reload of the UI is enough.

## 2026.12.29.03
- **"Guild Crier" is now called "Saved messages" everywhere,** the name its part of the Communications tab already had. That covers the settings page in the Add-Ons list (now "Fury's Guild Toolset - Saved messages"), its page in the settings window, the key names under Controls, the title of the pop-out message menu, the chat tag and the reminder, in all seven languages. Nothing else changed: `/fcrier` and `/fgt crier` work as before, and your messages and settings stay. A reload of the UI is enough.

## 2026.12.29.02
- **The Calendar helper is now in Fury's Tools**, one free Windows program for all of Fury's addons. The Calendar tab's button and its setup steps lead there. Get it with the button on the Calendar tab. The older separate tools still work, but they get no more updates. A reload of the UI is enough.

## 2026.12.29.01
- **Restart the game once after this update** (a reload of the UI is not enough): the addon has one new file. Needs the newest LibFury.
- **A settings window.** Every setting of the six settings pages is now also in one window, sorted the same way as in Fury's Quality of Life: a menu on the left, one short row per feature, and **small buttons at the end of each row** for what repeats. **Bank** and **Members and trader**: On, On screen, Chat. **Recruiting**, **Raffle**, **Events**, **Guild Crier**: the same, one row per box of their page. Click a row and the rest of its settings are on the card on the right. **Only what is on** shows just what you use, and the search box finds a row by any word on its card.
- **Guild rules as one rulebook.** Each rule is one row with **a small button per guild**: turn auto-demote, inactivity alerts, the kick and blacklist mails and the watchlist rules on or off for each guild without opening its box. Click a row to see every guild's numbers and texts for that rule on the card.
- Each of the six settings pages (Settings > Addons) starts with one **big button** that opens the window on that page's part. Every setting is still on the pages.
- The gear of the report window, the "settings" buttons on the tabs, /fgt settings and the Start here guide open the window on the right part. /fgtsettings still opens the game's page.
- Settings page: Trader bidding moved from "More" to "Members and trader". The check boxes in "On-screen notes" have a hover text.
- No setting was added, removed or changed, and nothing you set is touched.

## 2026.12.28.05
- Text from sesh or a pasted sign-up sheet no longer shows empty boxes for symbols the game can't draw (crossed swords, stars, warning signs). They are left out on the Calendar and Events tabs, in the Command Center, in ads, guild mail and the Group Finder listing. What you copy for Discord keeps them.

## 2026.12.28.04
- Calendar tab: the text of an event uses the free room above the buttons, so more of a long one shows.

## 2026.12.28.03
- Calendar tab: a long event text no longer runs two lines together where it is cut ("DungeonWhen").

## 2026.12.28.02
- Every time in the window follows the 24-hour clock setting you share between all Fury addons: when ads ask for replacements, the Calendar tab, raffles, applications, trader bids and the lists of hours to pick from. Lines sent to guild chat, mail, the message of the day and Discord are written as before.

## 2026.12.28.01
- Event times follow the 24-hour clock setting you share between all Fury addons: on the Events tab and under Coming up in the Command Center. They always said AM or PM before. Lines sent to guild chat still do.

## 2026.12.27.04
- Calendar tab: the button "Update Message of the day..." shows its whole text.
- Members tab: the dates under Last online are no longer cut off while there is free room next to them.

## 2026.12.27.03
Restart the game once after this update (a reload of the UI is not enough): the addon has new files, and the game only finds new files at a start.
- Tidied up the code: long files and functions are split by job. Nothing you see or do changes.

## 2026.12.27.02
Restart the game after this update: it has a new file, and it needs LibFury 2026.12.27.07.
- **Texts are cut by letters.** Text that is too long for a chat line, a mail or a Group Finder listing is no longer cut in the middle of an accented, Russian, Japanese or Chinese letter, and it uses the full length the game allows.
- **Guild bank junk** counts an item as destroyed only when it is really gone.
- Smaller code: the window, travel to a trader and the trader week totals use the parts in LibFury, and Restack and Clear guild bank junk share theirs. They look and work as before.

## 2026.12.27.01
- **Column headers fit.** A column of the report window now grows to fit its header when another column can spare the room, in every language.
- A line of text too long for the window shows in full when you point at it.
- Guild Crier: the hint under the guild box takes a second line in languages where it is long, and no longer runs out of the window.

## 2026.12.26.05
- New intro video. **Watch the intro video** on the first and the last step of Start here opens it.

## 2026.12.26.04
- Communications > Saved messages: the rows no longer run up behind the guild drop-down and the "Whisper to" box when you scroll.
- The Save button there is dark while there is nothing to save, so its word can be read.

## 2026.12.26.03
- The weekly guild mail makes itself fit. When it comes out over the game's 700 characters, days without events are left out first, then the colors of the day headings, then the icon. Your events and notes are never cut, and the line under the mail says what was left out. A mail that already fits looks as before.
- The "mail is too long" message no longer suggests Next 7 days when that is already picked.

## 2026.12.26.02
- Communications > Saved messages: everything about a message is on the page now. **Edit** opens it beside the list with its text, section, channel, rotation, Move up, Move down, Copy and Delete. **New message** and **Add message** write a new one, and the **Section** menu renames, moves, prefixes or deletes a whole section. There is a search box. Clicking a message still puts it in chat, and your messages and your place in the rotation carry over.
- Changing messages never reloads the UI anymore. Deleting still asks first.
- The Crier settings page keeps the options for all messages: guild, pop-out menu, rotation reminder, and import or reset of the starting list.
- Communications > Guild mail > Active mails: **Read**, **Edit**, **Copy** and **Delete** are buttons on every row. They are still in the right-click menu too.
- **Edit** is new for guild mails. It opens the mail with its text and ranks, and **Replace mail** sends the changed one and deletes the old one. The game can't change a mail that is already out, so everyone gets it as a new mail. If it can't be sent, your text stays in the box.
- Size: the Saved messages page is new; the message boxes it replaces are gone from the settings page.

## 2026.12.26.01
- The four biggest files (Raffle, Events, Trader and Recruit) are split into smaller ones, one per part, so problems are quicker to find and fix. Everything looks and works as before, and your settings stay as they are.

## 2026.12.25.04
- The hints in the search box ("Search names or items") and in the reason box of the kick and blacklist window are now in your game's language. They were always in English.
- Long guild notes, zone ads and Guild Crier messages are shortened between two letters. In Russian, Japanese and Chinese the last letter could turn into a broken sign.
- Times like 12.5h and percentages use your language's decimal mark (12,5h in German). Exports stay as they were.
- Needs LibFury 2026.12.25.05.

## 2026.12.25.03
- New **Start here** guide: 7 steps in plain words instead of 12, about 2 minutes. Each step has one idea, the real switches with a short line under each, and a button to try things. Dots show where you are, and Skip goes to the last step. The last step shows what is on and what is off. The first and the last step have a button for the intro video. Nothing was removed: what left the guide is still in the settings.

## 2026.12.25.02
- Less work after login: the rows of the main window are made with only the columns and buttons a tab needs, instead of twelve columns and four buttons in every row. Nothing looks different.

## 2026.12.25.01
- The History log keeps up to 40,000 events, up from 20,000. A full log takes about 1 MB in your saved file. How many days are kept is still your setting (History log and export > Keep events for (days), 7 to 365); raise it if you want the log to go back further than it does now.

## 2026.12.24.08
- Recruit > Applications: with Show: Pending first, pending people stay on top whichever column you sort by. The rest of the list is sorted below them.

## 2026.12.24.07
- Recruit > Applications: the Guild button is always there when you are in more than one guild, and lists all of them. It used to hide while only one guild had applications in the log.
- Accept all pending no longer asks you to pick a guild when there is nothing to accept. It says so, and that invited people have to accept the invite themselves.

## 2026.12.24.06
- Recruit > Applications: people you invited who haven't answered yet count as pending. The line at the top adds them to the pending number, Show: Pending lists them too, and their status reads "Pending (invited)". Accept all pending still only accepts applications, because an invite is theirs to accept.

## 2026.12.24.05
- Events: a pasted sesh post whose description has lines such as "Main Tank: boss control, group stability" no longer counts those words as sign-ups. A class with no limit on attendees showed as full because of it. The description, the title and a CP number in it are read as text again.

## Windows Calendar helper 1.1.3 (separate download)
- The Calendar.lua file it writes puts each event field on its own line and splits long texts over several lines, so no line is wider than 140 characters. The game reads the same events.

## 2026.12.24.04
- Tidier code, nothing you see changes: every finding of the addon checker is fixed (long lines, crammed lines, small helpers the game already has).
- Windows with many rows, headers or tabs get their mouse handlers from a template, so opening them makes fewer slow game calls.
- Needs LibFury 2026.12.24.13.

## 2026.12.24.03
- The History log is saved packed much tighter: a full log of 20,000 events takes about 0.6 MB instead of 2.8 MB, and about 40% less game memory while you play. Same events, same tab. Your log is moved over by itself: the old copy stays until the new one has been read back from the saved file and compared, so the file gets small after your second login or /reloadui with this version. A Guild Toolset older than this one can't read the new form.

## 2026.12.24.02
- Events: posting a trial to the Group Finder no longer says "The game listed it as Veteran ..., not Veteran" when the listing is right. It still warns when the difficulty really differs.

## 2026.12.24.01
- The Export window can be resized and the Crier window made taller by dragging an edge; the size is remembered.

## 2026.12.23.14
- Code tidy: /fcrier list lines print through the chat system instead of the debug print, two text trims use the game's own, one unneeded check removed. README: the ZeniMax disclaimer the Add-On Terms ask for. Nothing changes in game.

## 2026.12.23.13
- Code tidy only: code this addon shared word for word with another Fury addon now lives once in LibFury. Needs LibFury 2026.12.23.11. Nothing changes in game.

## 2026.12.23.12
- Code tidy only: long lines wrapped and crammed lines opened up. Line breaks only; the compiled code is the same. Nothing changes in game.

## 2026.12.23.11
- Code tidy only: 81 deeply nested functions and 7 look-up loops made flat in 24 files. Nothing changes in game.

## 2026.12.23.09
- Dates inside sentences and hover texts are written as 2026-12-23 20:05 again, the same form as the lists.

## 2026.12.23.08
- Guild Crier: a message added to the rotation no longer comes up several times close together. The rotation now goes by one formula: a message comes back after all weights added up divided by its own weight. With weights adding up to 47, weight 2 comes up about every 23 or 24 posts. A new message comes up once soon, then waits like the others. Your place in the rotation carries over.

## 2026.12.23.07
- Trader tab, past weeks: bids are now sorted out one line per trader. A raised bid is added to the first bid instead of counting as a second one, a trader with a refund lost, and only one trader can be won in a week. Where the bank history cannot tell which bid won, the bids read "unknown" and the week's cost shows "?" instead of a guess. Numbers in past weeks can change.
- Bid box: another addon that fills the same box can now say so, and Guild Toolset then leaves the box and its chat line alone.

## 2026.12.23.06
- Bank alerts: working them all out again from the History log (Rescan, and after the gap check adds events) is 4 to 10 times faster. Same alerts, far fewer date look-ups.
- Dates inside hover texts and chat lines (bank alerts, History, Raffle, Bad Guys, Trader, Auto log) now use the game language's month name and your 12 or 24 hour clock, like the other Fury windows. List columns and exports keep the fixed 2026-12-23 20:05 form, because they sort by it.

## 2026.12.23.05
- Faster window: a redraw works out only the open tab's title; the other tabs' counts follow within 2 seconds. Before, every redraw of any tab read every roster again for the counts.
- History: sorting a long list by Details, Guild or Member no longer freezes the game (the sort text is worked out once per event, not for every comparison).
- Members, Inactive, Bad Guys and Raffle: the hover text of a row is worked out when the mouse comes over it, not for every row on every redraw.
- The History log's gap check no longer walks the whole log up to 15 times, and waits while you are in a fight.
- The auto-demote alert window no longer opens in the middle of a fight. The sound plays; the window opens when the fight is over.
- Column widths are measured right at any UI scale and on 1440p and 4K screens.

## 2026.12.23.04
- Mails the addon sends by itself (demotion, kick, welcome and raffle mails) now wait while you have a mail of your own started. Gold, a C.O.D. amount or items left in your started mail could have gone out with the addon's mail, and your started mail was emptied. Chat says once that mails are waiting.
- Bank alerts: an alert more than two days old no longer closes itself as "put back" when the same member takes one stack and returns it.
- Bank tab, Rescan: with the History log turned off it wiped every bank alert. It now says that it needs the History log and changes nothing.
- Auto-demote, raffle payments by mail, the raffle draw and ticket confirmations now ask the game to write the saved file right away, so a game crash soon after no longer loses them (or repeats the demotion at the next login).
- Raffle: old bank deposits and gold mails are cleaned up again once no raffle in the list needs them. A drawn raffle left in the list kept every deposit for ever.
- Inactive members: the scan works out each rank's limit once and reads the full row only for members over their limit. Same list, about a tenth of the work.
- The report window is made ahead of time after login only when this character opened it in the last 7 days (needs LibFury 2026.12.23.03).

## 2026.12.23.03
- New settings box "On-screen notes": one switch for every notice that can show on screen by itself (automatic actions, bank alerts, bank hoppers and watchlist, bank space, Guild Crier reminder, inactive members at login, raffle, returning members, trader bids). Unticked, the notice only goes to chat.

## 2026.12.23.02
- Bank tab: "Mark all seen" also takes the open alerts off Fury's Command Center ("waiting for a warn or demote") until one of them gets worse.

## 2026.12.23.01
- Members and inactivity: new "On screen" switch under Alert at login. Off keeps the login notice about members over their limit in chat only.

## 2026.12.22.14
- Calendar tab: the details panel on the right is dark like the rest of the window (it was bright white and hard to read).

## 2026.12.22.13
- Shorter freeze when the world shows after a login: the History log (up to 20,000 events) is read in small pieces right after the load instead of all at once during it. Guild history reading starts once it is read, a second or two later.

## 2026.12.22.11
- Shorter load screen with a full History log: at the 20,000 event limit the whole log was sorted and written again at every login. The saved lines are now reused.
- Calendar tab colors: an event's kind is found from whole words only ("available" no longer reads as PvP, "tournament" as social), and trial and dungeon names are looked for first, so "Moon Hunter Keep" is a dungeon.
- Events tab: for an event opened from the Calendar tab, the time put in guild chat and whisper texts ({time}, {date}) now ends with your guild's time zone word from the Weekly events mail ("8:00 PM Central").
- Windows Calendar helper 1.1.2 (separate download): sign-ups are asked for once an hour, and every 15 minutes only for events that start within a day. Helper 1.1.1: closing the sign-in window ends the wait, one unreadable event no longer stops the run, Forget also removes the sign-in window's Discord login.

## 2026.12.22.10
- New Calendar tab (after Events): your guild's sesh calendar as a month grid (or a list), colored by kind. Hover for a quick look, click for details: Open in Events (fills the Events tab with the event; Paste sign-ups adds the names), Post in guild chat, Copy for Discord, Invite signed up.
- Calendar tab buttons: Tonight in chat, Update Message of the day... (asks first, replaces only its own block), Weekly guild mail (fills the Weekly events mail from the calendar), Paste calendar (pasting still works), Sesh link....
- Sign-ups from sesh: sign in to sesh in the Calendar helper (it opens a small sesh window; log in and click your server) and it reads each event's sign-ups. The sign-in lasts 7 days; the helper reminds you before it runs out. The details show them, and Open in Events fills the sheet with them.
- Weekly guild mail, the date picker and the Calendar's weekday row show the weekday names again ("[Wednesday, Dec 23]" instead of "[, Dec 23]"). The game's own weekday names only exist at character select, so GT now has its own in every language.
- New Windows Calendar helper (separate download on GitHub, not in the addon): reads each guild's sesh calendar link every 15 minutes and writes the events for the Calendar tab. New events show at your next login or /reloadui.

## 2026.12.22.03
- Smoother first seconds after a login or /reloadui: the list rows made ahead of time are made one at a time instead of four.

## 2026.12.22.02
- Behind the scenes: the list rows made ahead of time are no longer all finished in one go when something refreshes the window while it is closed. Nothing changes on screen.

## 2026.12.22.01
- History tab: much faster to open and redraw. Hover text and right-click menus are made when you use them, the log is sorted once per change, and returns are matched with less work.
- Opening the window and the Members tab: list rows are made ahead of time while you stand idle after login, member menus are made when you right-click, and column widths are measured once per text.
- Command Center counts (inactive members): worked out in the background at most every 5 minutes, so the strip no longer pauses the game once a minute.

## 2026.12.21.15
- Export / copy while Stealth mode hides gold amounts: the copy box no longer shows raw icon codes (like |t18:18:...|t), and the columns are copied with tabs (shown with | on screen) like every other export.

## 2026.12.21.14
- Export / copy and the bank report copy windows: the hint line shows the | mark again ("The | marks are only on screen"). The game hid it as a formatting character.

## 2026.12.21.12
- Big numbers use the grouping mark of your game language (12,345 in English, 12.345 in German). The lines written to guild notes stay as they were.

## 2026.12.21.11
- With Fury's Tank or Healer Toolset and Command Center: the Before the pull tile says when your group role is not the role you signed up as on the event you pasted (from four hours before its start to four hours after).

## 2026.12.21.10
- The same words work after every Fury command now: `/fgt move` unlocks every Fury window on the game screen so you can drag it, and `options` or `config` open the settings like `settings` does. The help list ends with the same two lines in every Fury addon.

## 2026.12.21.09
- **Start here guide rebuilt** (12 steps, one job per step, short numbered lines). The bank is two steps now (Catch bank theft, Keep the bank tidy), each guild's limits and days sit next to the switch they belong to, Recruiting has its own step with the Applications log switch, and LibHistoire and the keys are one line each on the last step. New try-it buttons: Open the Members tab, Open the Trader tab, Open Recruiting settings, Rehearse draw show, Open the Guild tab and Open the Crier menu. The last step now lists what is off as well as what is on.
- Guide fixes: the bank sliders have the same names as on the Guild rules page (Items: warn at, Items: demote at) and show the real starting value (demote at 50) before a guild is ticked; the day sliders are named like the settings (Officer limit, Member limit, Recruit limit); the Member anniversaries tip points to Guild rules > 10; the all-guilds Inactive switch is gone from the guide (each guild has its own).
- Reworded in the guide and on the Guild rules page: "Nothing happens unless you switch it on. Auto-demote is the only thing that changes ranks."
- README (all 7 languages): new Start here section with the 12 steps, the Guild tab in At a glance, all 12 keys, ten numbered Guild rules parts, LibFury 2026.12.21.07, and a fuller answer on what can run by itself. New ESOUI page layout with a banner and icons (docs/images).

## 2026.12.21.08
- Trader sales per day, hour, item and buyer are no longer counted twice when you reload the UI while the trader history is still being read the first time.
- Raffle: a payment that comes in after the winners were drawn (for example after End and draw now) no longer gets tickets in the drawn raffle. It goes on the Unassigned payments list with the reason, so you can decide what to do with it.
- Forget old rank on the Removed list now stays forgotten after a reload. A rank set for a member who came back also clears their old rank for good.
- Weekly events mail: a sesh calendar paste of a whole month on the 17th or later is no longer read as next month. A copy that starts with the last days of the month before is read right too.
- Guild mail: when the game gave no answer but the mail went out anyway, sending the same mail again is refused, so the guild gets no second copy.
- Other game languages: the Group Finder listing picks Veteran or Normal with the game's own words, the Command Center's anniversaries tile opens its list, and a Trader bid at the same amount as another no longer gets two notes saying so.

## 2026.12.21.07
- History tab opens much faster: working out "Log goes back to" checked your guild list once for every saved history line (20,000 times on a big log, about 0.6 s, measured with ESO Profiler). It now checks once per guild.

## 2026.12.21.06
- Texts that go to other players now follow your game language: raffle chat and Discord posts, the winner mail and ticket confirmation mails, the bank watch mail subjects, and the trader sales mail, shout-out and top ten post. An English game sends exactly the same words as before. A ticket confirmation subject you never changed now follows your language too; one you typed yourself stays as you wrote it. Dates in mails show as numbers (2026-12-21) in other languages, since the game only names months in English for addons.

## 2026.12.21.05
- Smaller and faster to load: English texts load once (an English game read them twice before), the translator notes moved out of the addon to docs/lang-notes.txt on GitHub, and the language files use one table each. The language files are about a fifth smaller. Common words (Start here, Open settings, Clear, Select all and others) now come from LibFury, so they read the same in every Fury addon. English is unchanged; a few translated words changed to match the other addons.
- Code tidy (from Baertram's suggestions): fonts and the game language come from LibFury constants, action bar and trait numbers use the game's own constants, and the ESO theme for XML windows is one LibFury helper. Needs LibFury 2026.12.21.04. Needs a full game restart (new file lang/strings.lua).

## 2026.12.21.04
- **Trader bids not placed** (Fury's Command Center tile): in the last 24 hours before bidding closes, the bids on your Trader bidding list that aren't in yet, per guild where you may bid. Click opens the Trader tab.

## 2026.12.21.03
- Guild mail: typing in Notes at the top (and the other Guild mail boxes) no longer stops half a second after each key. The box kept its cursor only until the mail was rewritten.

## 2026.12.21.02
- Guild bank junk always asks before it clears or deconstructs. The "Ask before starting" switch in its box is gone (Restack keeps its own).

## 2026.12.21.01
- Full code review, fixes: the mail reminder window now really appears; "Sales by hour" with no sales no longer errors; a raffle's winners are only cleared when the prize text really changed; Demote refuses a member at or above your rank or already at the lowest rank with a clear line; "Give back old rank" only offers ranks you may give; a full reset also clears the history gap check.
- No automatic chat fill-in (milestones, recruit welcome) while you are in combat.

## 2026.12.20.06
- **Member anniversaries per guild.** The milestone days, Every year after that too and the message moved from the Member anniversaries box to each guild's box on the Guild rules page (10. Member anniversaries), so each guild can have its own. What you had before carries over to every guild. To leave a guild out, empty its days and untick Every year after that too. Copy rules from another guild copies them too. The other anniversary options (only while online, put it in the chat box, ding) stay on the main page for all guilds.

## 2026.12.20.05
- **Bank: who to ignore is a rank checklist.** Guild rules > 3. Bank: who to ignore now shows one checkbox per rank of that guild instead of the "Ignore the top N ranks" slider and the rank names box. Your old settings carry over: the top ranks you had and any rank names you listed come up ticked. A tick follows its rank if the rank is renamed or moved. The @names box is unchanged.

## 2026.12.20.04
- **Returning members stand out.** For 14 days after someone with an old rank joins again, their name is gold with the game's returning player icon on the Members tab, and their tooltip shows the old rank. Former members who apply or are invited are marked the same way on the Recruit tab's Applications view.
- **Recruit tab > View: Removed** shows the same Removed list as the Members tab.
- The comeback notice (Members and inactivity settings) now shows on screen as well as in chat, for every returning member.

## 2026.12.20.03
- **Old ranks of people who left.** Guild Toolset now keeps the rank of everyone who leaves or is kicked. Members tab > Show: **Removed** lists them with that rank, when they left and who kicked them (search, export). When one of them joins again, right-click them for **Give back old rank** (asks first). People who left before this version get their rank from the roster history Guild Toolset already has, when it shows one. New setting in Members and inactivity: a chat line when someone comes back.

## 2026.12.20.02
- **Add member on the Members tab.** A new button opens the game's own guild invite box for the guild shown (the Recruiting tab's guild when several are shown). The tip names the guild.

## 2026.12.20.01
- **Dates in your language.** Day and month names in dates on screen now come in the game's language instead of always English. English is unchanged. Needs LibFury 2026.12.20.02.
- **Smoother translations.** Sentences in German, French, Spanish, Russian, Japanese and Chinese that were joined from older pieces were reread and reworded so they read as one natural sentence (word order, agreement, counts, punctuation). English is unchanged.

## 2026.12.19.14
- **Texts cleaned up for translators.** Sentences that were built from several pieces are now one whole text each (with whole singular and plural versions), and names the game already has (gear slots, settings pages, qualities, weekdays and more) now come from the game itself, so every language shows the game's own word. Fewer texts to load. English reads exactly as before.

## 2026.12.19.13
- **Translations use the game's own words.** German, French, Spanish, Russian, Japanese and Chinese texts now use the exact terms the game's client shows for its menus, windows, items, stats and qualities (for example German "Fundbericht", Spanish "gremio"). English is unchanged.

## 2026.12.19.12
- ESO theme: the Restack progress bar is the game's tan instead of solid white.

## 2026.12.19.11
- **Translations:** texts that were still English in the code now follow your game language: date picker lengths (no English "s" on plurals), Bank watch words (per day, in Xh, on a date, warn by mail/whisper, stacks and items, the demote rule), and the tooltips on window buttons. German keeps capital letters where the code wrote a word in lower case. The Bank tab Level column is wider. English is unchanged.
- Also in this build (2026.12.19.10): context notes on every English text for translators, and German fixes after a review.

## 2026.12.19.09
- **New: Theme box.** Pick "Fury's theme" or the "ESO theme" (the game's own look) for all Fury addons at once, or for Guild Toolset alone. Its windows, lists, Guild Crier, alerts and chat lines follow it after a reload of the UI. Needs LibFury 2026.12.19.05.
- Also in this build (2026.12.19.05 to .08): Turn on auto invite fills to the event's group; trial tag in event posts; guild bank junk marks by item name; Members tab items on Events tab names.

## 2026.12.19.04
- **New: German, French, Spanish, Russian, Japanese and Chinese.** The addon now shows its texts in the language your game client uses. Every text moved into lang/en.lua, with one file per language next to it. These are first translations, using the game's own terms where possible; better wording is welcome. English is unchanged.
- Saved logs, guild mails, raffle posts and Guild Crier messages you already made stay as they were written.
- Needs a full game restart (not just /reloadui) the first time, because new files were added. Needs LibFury 2026.12.19.04 or newer.
