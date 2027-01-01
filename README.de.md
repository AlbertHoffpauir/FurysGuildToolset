![Fury's Guild Toolset](docs/images/banner.png)

# Fury's Guild Toolset

[English](README.md) | **Deutsch** | [Français](README.fr.md) | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Website:** Anleitungen, Videos und Neuigkeiten. [toolset.furyous.me](https://toolset.furyous.me/addons/guild.html) (Englisch)

*Maschinelle Übersetzung des englischen README. Bei Abweichungen gilt das englische Original. Das Addon zeigt seine Texte in der Sprache deines Spielclients.*

*Das ist die vollständige Anleitung. Die [ESOUI-Seite](https://www.esoui.com/downloads/info5063.html) hat die Kurzfassung. Lade das Addon dort oder in Minion herunter.*

**KI-Hinweis:** Der Code dieses Addons wurde mit Hilfe eines KI-Programmierassistenten (Claude von Anthropic) nach meinen Entwürfen und Anweisungen geschrieben. Ich teste jede Version im Spiel in meinen eigenen Gilden, bevor sie erscheint, und ich pflege sie. Bitte melde jedes Problem in den Kommentaren.  

*Bank, Mitgliederliste, Händler, Rekrutierung, Verlosungen und Ereignisse. Ein Fenster, deine Regeln.*

**Video-Tutorial:** Neu beim Toolset? Sieh in meinem Video, wie alles funktioniert. [Auf YouTube ansehen](https://www.youtube.com/live/Mu5XLmR2MXA).  

**Gemacht für die Anführer und Offiziere, die eine Gilde am Laufen halten.** Es beobachtet deine Gildenbanken, Mitgliederlisten, deinen Gildenhändler und den Gildenladen, sagt dir, wenn etwas deine Aufmerksamkeit braucht, und lässt dich das mit ein, zwei Klicks erledigen. Es hilft dir auch beim Werben, Rekrutieren, Begrüßen neuer Mitglieder, bei Verlosungen und beim Füllen deiner Gildenereignisse aus Discord-Anmeldungen (sesh oder eine beliebige Anmeldeliste).  

### Deine ersten fünf Minuten

1. Installiere das Addon und die fünf Bibliotheken (siehe **Was du brauchst** unten), dann starte das Spiel.
2. Gib `/fgt` im Chat ein und drücke Enter. Das Berichtsfenster öffnet sich.
3. Beim ersten Mal öffnet sich auch die Anleitung **Hier starten**. Folge ihr. Jeder Schritt enthält die echten Schalter.
4. Hake in der Anleitung die Gilden an, um die du dich kümmerst, und schalte dann ein, was du willst.
5. Wenn der letzte Schritt sagt, dass etwas auf ein Neuladen wartet, klicke **Neu laden zum Anwenden**.

### Geführte Einrichtung: Hier starten

Hier starten ist eine kurze Anleitung mit den echten Schaltern des Addons. Was du in der Anleitung einstellst, ist wirklich eingestellt. Sie hat 7 Schritte und dauert etwa 2 Minuten.

- Sie öffnet sich von selbst, wenn du das Berichtsfenster zum ersten Mal öffnest.
- **Zurück**, **Weiter** und **Überspringen** sind unten. **Überspringen** schließt die Anleitung für immer, das X nur für jetzt. Klicke einen Punkt an, um zu einem Schritt zu springen.
- Nichts schaltet sich von selbst ein. Manche Schalter sind mit **(empfohlen)** markiert, als gute erste Einrichtung für einen Offizier, aber jeder bleibt aus, bis du ihn anklickst.
- Der erste und der letzte Schritt haben einen Knopf für das Einführungsvideo.
- Der letzte Schritt zeigt, was an und was aus ist.
- Noch einmal? Klicke **Hier starten** neben dem Fenstertitel, oder gib `/fgt start` ein.

Die 7 Schritte:

1. **Willkommen bei Fury's Guild Toolset**: Eine Gilde zu leiten ist viel Arbeit. Guild Toolset behält deine Gilden im Auge, damit du es nicht musst.
2. **Wähle deine Gilden**: Hake die Gilden an, die du mit leitest. Alarme kommen nur aus den angehakten Gilden.
3. **Schütze die Gildenbank**: Sieh, wer zu viel aus der Bank nimmt und wer nur beitritt, um sie zu leeren.
4. **Kenne deine Mitglieder**: Finde Mitglieder, von denen man nichts mehr hört. Feiere die, die bleiben.
5. **Lass deine Gilde wachsen**: Drei Helfer für eine Gilde, in der viel los ist. Schalte nur ein, was du nutzt.
6. **Praktische Extras**: Kleine Helfer, die Zeit sparen. Nimm sie oder lass sie.
7. **Alles bereit**: Gut gemacht. Das hast du eingeschaltet.

Nichts passiert, solange du es nicht einschaltest. Auto-Degradierung ist das Einzige, was Ränge ändert.

### Hol deine Daten aus dem Spiel

ESO hält die Aufzeichnungen deiner Gilde im Spiel verschlossen. Hier hat jeder Reiter einen Knopf **Export / Kopieren**: die Mitgliederliste, inaktive Mitglieder, Bankalarme, Hopper, die Beobachtungsliste, der Bank- und Mitgliederverlauf, Händlerwochen und Mitgliederverkäufe kommen alle als Text heraus, den du direkt in Excel, Google Sheets oder Discord einfügst.

- **Alles ist am Anfang ausgeschaltet.**  Nichts läuft, alarmiert, protokolliert oder verschickt Nachrichten, bis du es einschaltest, also schaltest du nur ein, was du willst. Bei einem Update bleiben deine Einstellungen, wie sie waren.
- **Du behältst die Kontrolle.**  Mit einem Mitglied passiert nichts ohne deinen Klick, außer du schaltest selbst Auto-Degradierung oder automatische Einladungen ein. Es wirft nie von selbst jemanden raus und postet nie von selbst im Chat: Chattext wartet im Chatfeld auf dein Enter, und Nachrichten öffnen sich für dein Senden, außer du stellst diese Nachricht auf automatisches Senden.
- **Schonend für den Server.**  Die Gildenaufzeichnungen kommen über **LibHistoire**, so wie es die ESO-Addon-Community wünscht. Kein Polling. Es liest den Verlauf nur in den Gilden, die du anhakst, so hat LibHistoire weniger herunterzuladen.

### Was du brauchst

Du brauchst fünf kleine Bibliotheken. Sie sind kostenlos, und ohne sie lädt das Addon nicht. Suche in Minion nach jeder einzelnen und installiere sie.

- **LibHistoire** (AddOn-Version 1112 oder neuer), von sirinsidiator. Sie lädt die Gildenaufzeichnungen herunter.
- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (Version 43 oder neuer). Sie erstellt die Einstellungsseiten.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.29.08 oder neuer). Sie enthält das Aussehen, die Pop-ups und die Einstellungsfenster, die alle Fury-Addons teilen.
- [LibCustomMenu](https://www.esoui.com/downloads/info1146-LibCustomMenu.html) (7.3.0 oder neuer), von votan. Sie erstellt die Rechtsklick-Menüs.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 oder neuer), von votan, Sharlikran und Dack. Sie verteilt die Arbeit des Addons, damit dein Spiel flüssig bleibt.

Das Addon ist für Tastatur und Maus gemacht. Für den Gamepad-Modus ist es weder gebaut noch getestet.

**Optional:** [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) zeigt die Zahlen dieses Addons in seiner Leiste und eine Karte in seinem Fenster (Bewerbungen, Bankalarme, fällige Warnungen oder Degradierungen, inaktive Mitglieder, beobachtete Spieler, die Verlosung, Jubiläen und Händlerverkäufe). Ist sein Posteingang eingeschaltet, hinterlassen die Alarme dieses Addons dort auch eine Zeile, so kannst du nachholen, was passiert ist, während du weg warst.

## Auf einen Blick

*Jeder Teil hat seinen eigenen Reiter im Berichtsfenster und seinen eigenen Abschnitt unten.*  

- **Bankalarme:** Erwische Mitglieder, die mehr nehmen, als deine Regeln erlauben. Verwarne, stufe herab oder entferne sie aus einem Menü. Ein ganz zurückgelegter Stapel zählt nicht. Die Auto-Herabstufung, wenn du sie für eine Gilde einschaltest, stuft an deiner Grenze herab und prüft, ob das Spiel den Rang wirklich geändert hat.
- **Mitglieder und Inaktive:** Deine ganze Mitgliederliste mit allem, was die Liste des Spiels zeigt, dazu Zeit in der Gilde und Zeit im Rang, und alle, die für ihren Rang zu lange weg sind. Ein Knopf Mitglied hinzufügen. Entfernte Mitglieder behalten ihren alten Rang auf einer Liste, und Rückkehrer fallen auf, damit du ihn zurückgeben kannst. Eine Beförderung kann dem Mitglied deine Bankregeln per Post schicken, wenn du das einschaltest.
- **Mitgliederjubiläen:** Bei 30, 90 oder 365 Tagen in der Gilde (deine eigene Liste, pro Gilde eingestellt) wartet ein Glückwunsch im Gildenchat auf dein Enter.
- **Bösewichte:** Leute, die beitreten, die Bank leeren und gehen, deine Beobachtungsliste über alle deine Gilden, und die schwarzen Listen deiner Gilden.
- **Bankbericht:** Nach einem Bankraub alles, was ein Mitglied genommen und zurückgelegt hat, mit Beitritts- und Austrittsdatum, fertig zum Kopieren.
- **Verlauf:** Der Gildenverlauf des Spiels für deine angekreuzten Gilden auf einmal, mit Suche, Daten, und was genommen wurde und was zurückkam.
- **Bankplatz, Stapeln und Trödel:** Ein Alarm, wenn eine Bank fast voll ist, ein Knopf, der Teilstapel zusammenlegt, und ein Knopf, der den markierten Trödel ausräumt.
- **Gilde:** Die Gildenbildschirme des Spiels in einem Reiter: Nachricht des Tages, Über uns, dein Eintrag in der Gildensuche, und Ränge und Berechtigungen.
- **Gildenhändler:** Wöchentliche Händlerergebnisse, was jeder Händler wirklich gekostet hat und was jedes Mitglied verkauft hat. Das Bieten ist deine eigene Liste von Händlern und Beträgen, mit einer Taste zum nächsten und einer Prüfung, ob deine Gebote angekommen sind.
- **Kommunikation:** Gespeicherte Nachrichten (ein Menü fertiger Gilden-, Gebiets- und Flüsternachrichten), jede Nachricht direkt auf der Seite bearbeitet, und Gildennachricht: Sieh die offenen Nachrichten, bearbeite oder lösche sie, schreibe eine neue oder verschicke die Ereignisse der Woche mit einer Erinnerung.
- **Rekrutierung:** Bis zu fünf gespeicherte Gebietsanzeigen, eine Gebietstour, eine Rangliste der Gebiete und Anzeigen, die Mitglieder bringen, ein Protokoll jeder Gildenbewerbung mit Annahme per Klick, Einladungen aus Flüstern und Begrüßungen für neue Mitglieder.
- **Verlosung:** Lose, gekauft mit Bankeinzahlungen oder per Post geschicktem Gold (oder geschenkt), Nummern, die sich nie verschieben, eine Zufallsziehung mit Ziehungsshow auf dem Bildschirm, und die Gewinner fertig zum Posten.
- **Ereignisse:** Lies Discord-Anmeldungen (sesh oder irgendein Blatt), sieh, wer gekommen ist, fülle die leeren Plätze, schreibe die Gruppe in der Gruppensuche aus und kopiere die Aufstellung für ESO Logs.
- **Kalender:** Dein sesh-Kalender als Monatsraster mit Details beim Überfahren und Klicken, Heute Abend im Gildenchat, Für Discord kopieren, Nachricht des Tages und die wöchentliche Gildennachricht daraus. Der Kalender-Helfer in [Fury's Tools](https://toolset.furyous.me/windows-tools/), einem kostenlosen Windows-Programm, liest sesh alle 15 Minuten; Einfügen geht auch ohne ihn.
- **Command Center:** Optional: [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) zeigt die Zähler dieses Addons auf seiner Leiste und eine Karte in seinem Fenster.

## Erste Schritte

1. Installiere die fünf Bibliotheken (siehe **Was du brauchst** oben). Ohne sie lädt das Addon nicht.
2. Logge dich ein und gib `/fgt` ein. Beim ersten Mal öffnet sich die Anleitung **Hier starten** mit dem Fenster. Später: klicke **Hier starten** neben dem Fenstertitel, oder gib `/fgt start` ein.
3. Hake in der Anleitung die Gilden an, um die du dich kümmerst. Bank-, Hopper-, Inaktivitäts- und Bankplatz-Alarme gibt es nur in diesen.
4. Schalte die Funktionen ein, die du willst, ein paar auf einmal. Halte die Maus über eine, um zu sehen, was sie tut.
5. Wähle in den Schritten **Bankdiebstahl erkennen** und **Wer still geworden ist** eine Gilde und richte ihre Grundlagen ein: die Grenzen für Warnen und Degradieren bei der Bank und die Tage offline für jeden Rang. Die vollständigen Regeln jeder Gilde stehen auf der Einstellungsseite Gildenregeln. **Regeln kopieren von** gibt einer Gilde mit einem Klick dieselben Regeln wie einer anderen.
6. Richte LibHistoire so ein, dass es nur den Verlauf herunterlädt, den du nutzt (siehe **LibHistoire einrichten** unten). Der letzte Schritt der Anleitung verweist hierher.
7. Wenn am Ende etwas auf ein Neuladen wartet, klicke **Neu laden zum Anwenden** (es fragt erst). Auch das Schließen der Guild Toolset-Einstellungen mit einer solchen Änderung fragt nach.
8. Jede Funktion hat ihren eigenen Reiter. Ein Reiter, der noch nichts anzuzeigen hat, sagt dir, wofür er da ist, und sein Knopf **Einrichten** öffnet die Einstellungen dieser Funktion.

Jede Wahl aus der Anleitung findest du auch in den Guild Toolset-Einstellungen (`/fgtsettings`), mit allen Details.

## LibHistoire einrichten

**LibHistoire** (von sirinsidiator) lädt die Gildenaufzeichnungen für jedes Addon herunter, das es nutzt. Ab Werk lädt es jede Gilde und jede Kategorie herunter, die irgendein Addon liest, und jede Serveranfrage kann Minuten dauern. Sag ihm, dass es nur herunterladen soll, was du nutzt, dann bleibt der Verlauf, der dir wichtig ist, viel schneller aktuell. Das ist empfohlen, nicht Pflicht.  

1. Öffne das Gildenfenster des Spiels (**G**) und dort die **Aufzeichnungen**. Das Statusfenster von LibHistoire öffnet sich daneben: oben deine Gilden, darunter die Verlaufskategorien der gewählten Gilde.
2. Klicke im Fenster von LibHistoire auf eine Gilde, dann auf das Zahnrad am rechten Ende der Zeile einer Kategorie, dann auf **Request Mode**. **Automatic**: es lädt herunter, während ein Addon diese Kategorie liest. **Force off**: es lädt nie herunter. **Force on**: es lädt immer herunter, auch wenn kein Addon sie liest (für dieses Toolset nicht nötig).
3. In den Gilden, um die du dich kümmerst (die du in der Anleitung Hier starten angehakt hast), lass **Mitglieder**, **Bankgegenstände**, **Bankgold** und **Händler** auf **Automatic**. Das Toolset liest diese vier: Mitglieder für Mitglieder und Inaktiv, Beitrittsdaten, Begrüßungen, Hopper und Mitgliederjubiläen; Bankgegenstände und Bankgold für Bankalarme, Auto-Degradierung und das Verlaufsprotokoll; Bankgold für die Verlosung; Händler für die Reiter Gildenhändler und Mitgliederverkäufe.
4. Stelle **Freischaltungen**, **Anpassung** und **Allianzkrieg** auf **Force off**. Das Toolset liest sie nur, wenn du diese Kategorie im Reiter Verlauf wählst (die Liste **Alle** lässt sie aus), und mit Force off zeigen diese Ansichten, was LibHistoire schon gespeichert hat.
5. In Gilden, um die du dich nicht kümmerst, stelle jede Kategorie auf **Force off**, außer ein anderes Addon von dir braucht sie (ein Addon, das Preise verfolgt, liest vielleicht **Händler** in deinen Handelsgilden). Das Toolset liest keinen Verlauf in einer Gilde, die du nicht angehakt hast, also fragt es LibHistoire nie danach.
6. LibHistoire speichert diese Auswahl **pro Account**. Mach das einmal auf jedem Account, den du spielst.
7. **Aufholen:** Kategorien auf Automatic holen nach einer Pause von selbst auf (nach einer langen Pause kann das eine Weile dauern; das Fenster von LibHistoire zeigt, wie weit es ist). Eine Kategorie auf **Force off** bekommt keinen neuen Verlauf; ein durchgestrichenes Auge neben ihrem Namen im Fenster von LibHistoire zeigt das. Stelle sie zurück auf **Automatic**, wenn du sie wieder willst, und sie holt von selbst auf.

## Dich zurechtfinden

**Das Berichtsfenster**

- Die Reiter sind nach Aufgabe gruppiert: die obere Reihe ist die Gilde, deine Leute und dein Gildenhändler (Gilde, Mitglieder, Inaktiv, Rekrutieren, Ereignisse, Verlosung, Gildenhändler), die untere Reihe ist die Bank und die Kommunikation (Bank, Bösewichte, Verlauf, Kommunikation).
- Ein Reiter, dessen Funktion ausgeschaltet ist, hat einen abgeblendeten Namen. Öffne ihn, um zu sehen, was er tut, mit einem Knopf **Einrichten**, der die Einstellungen dieser Funktion öffnet.
- **Rechtsklicke auf eine beliebige Zeile**, um zu sehen, was du damit tun kannst: anflüstern, anschreiben, Rang setzen, rauswerfen, verwerfen und mehr. Die Zeile oben in jedem Reiter erinnert dich daran.
- In jedem Reiter endet das Rechtsklick-Menü eines Mitglieds mit **Rauswerfen** und **Rauswerfen und ausschließen**, wenn es in deiner Gilde ist, du Mitglieder entfernen darfst und sein Rang unter deinem liegt. Ist die Person kein Mitglied, bekommst du **Ausschließen in (Gilde)** für jede Gilde, deren Ausschlussliste du ändern darfst. Beides fragt erst. Ist die Person in mehr als einer deiner Gilden, bekommt jede Gilde ihre eigene Zeile.
- Um den @Namen einer Person zu kopieren, rechtsklicke auf ihre Zeile > **@Namen kopieren**. Der Name erscheint markiert in einem kleinen Fenster; drücke Strg+C.
- Rechtsklicke auf die Zeile eines Mitglieds > **Reisen zu @name** bringt dich zu ihm (wie Zum Spieler reisen im Spiel), und **Hauptwohnsitz von @name besuchen** bringt dich zu seinem Haupthaus. Halte die Maus über eine Menüoption, um zu sehen, was sie tut.
- **Halte die Maus** über einen beliebigen Knopf, Reiter, Spaltenkopf oder eine Zeile, um einen kurzen Tipp oder alle Details zu sehen.
- Die kleinen Symbole in der Titelleiste sind deine anderen Fury-Addons: Linksklick öffnet das Addon, Rechtsklick seine Einstellungen.
- Klicke auf einen Spaltenkopf, um zu sortieren, und noch einmal, um umzukehren. Reiter mit Suchfeld haben ein kleines X zum Leeren.
- Die Auswahllisten Gilde und Rang erlauben mehrere Haken. In Mitglieder, Bösewichte und Bewerbungen wählst du mit Strg-Klick oder Umschalt-Klick mehrere Zeilen; der Knopf **N ausgewählt** wirkt auf alle (fragt erst, eine nach der anderen).
- **Export / Kopieren** kopiert mit Tabs zwischen den Spalten, so teilt eine Tabelle es von selbst in Spalten auf.
- Das Zahnrad oben rechts öffnet die Einstellungen für den Reiter, auf dem du bist (zum Beispiel die Seite Meine Nachrichten im Reiter Kommunikation, die Seite Gildenregeln in Mitglieder). Reiter ohne eigene Einstellungen öffnen die Hauptseite.

**Die Einstellungsseiten**

- Esc > Einstellungen > Erweiterungen, oder `/fgtsettings`. Es gibt sechs Seiten, alle beginnen mit „Fury's Guild Toolset“:
- **Fury's Guild Toolset** (Hauptseite): vier Gruppen von Feldern. Zuerst einrichten (1. Gilden für Alarme, 2. Erste Prüfung und neu prüfen), Bank, Mitglieder und Händler und Eigene Seiten, mit einem Knopf, der jede der anderen Seiten öffnet.
- **- Gildenregeln:** ein Feld **Regeln für (Gilde)** für jede angehakte Gilde, mit denselben zehn nummerierten Teilen in jedem Feld, und Alarme neu prüfen oben.
- **- Rekrutierung**, **- Verlosung**, **- Ereignisse** und **- Meine Nachrichten:** alles für diese Funktionen.

**Befehle**

Die alten Namen (`/gt`, `/gtsettings`, `/crier`) funktionieren weiterhin.

- `/fgt`: das Berichtsfenster öffnen oder schließen.
- `/fgt start`: die Anleitung Hier starten öffnen.
- `/fgt guild, bank, badguys, history, members, inactive, trader, sales, auto, recruit, raffle, events, crier`: diesen Reiter öffnen.
- `/fgtsettings` (oder `/fgt settings`): die Einstellungen öffnen.
- `/fgt report @name`: den Bankbericht für dieses Mitglied öffnen.
- `/fgt tour`: die Rekrutierungs-Zonentour starten oder stoppen.
- `/fgt raffle add @name 3 (reason)` und `/fgt raffle remove @name 3`: die Lose einer Person von Hand ändern.
- `/fgt congrats`: den nächsten Glückwunsch zum Mitgliederjubiläum in den Chat setzen.
- `/fcrier`: das Menü von Meine Nachrichten. `/fcrier next` postet die nächste Nachricht, `/fcrier reset` startet die Rotation neu.
- `/fgt status`: wie viel Verlauf pro Gilde geladen ist, und wer am meisten entnommen hat. `/fgt guilds`: in welchen Gilden Alarme an sind.
- `/fgt reset`: die Alarme mit deinen aktuellen Einstellungen aus dem protokollierten Verlauf neu aufbauen (was du schon erledigt hast, bleibt erhalten). `/fgt reset full`: Protokoll und Händlersummen löschen und den Rückblickzeitraum neu herunterladen (Einstellungen und Beobachtungsliste bleiben erhalten; es fragt erst, weil es die UI neu lädt).

**Tastenbelegung**

- Drücke Esc, klicke auf **Steuerung**, dann auf **Fury's Addons**. Unter **Fury's Guild Toolset** gibt es 12 Tasten: das Berichtsfenster öffnen oder schließen, das Nachrichtenmenü öffnen oder schließen, die nächste gespeicherte Nachricht posten, die Zonenwerbung in den Chat setzen, die Zonentour starten oder stoppen, zur nächsten bereiten Zone reisen, zur nächsten gespeicherten Werbung wechseln, den nächsten Jubiläumsglückwunsch in den Chat setzen, zum nächsten Händler auf deiner Liste reisen, die Gildenbank neu stapeln, markierten Gildenbank-Trödel ausräumen und Gildenbank-Trödel an einer Handwerksstation verwerten.

## Reiter Gilde

*Die Gilde als Ganzes, wie die Bildschirme Gilden-Startseite, Gildeneintrag und Ränge im Spiel. Eine Gilde auf einmal (Auswahlliste Gilde).*

- **Ansicht: Über uns und MOTD:** die Nachricht des Tages und Über uns lesen und bearbeiten. **Speichern** fragt erst. **MOTD im Gildenchat posten** setzt sie für dich ins Chatfeld zum Senden. Eine Zeile zeigt Mitglieder, Gildenhändler, beanspruchte Burg und offene Bewerbungen. Mit einer beanspruchten Burg öffnet **Burgbesitz aufgeben** die eigene Bestätigung des Spiels.
- **Ansicht: Eintrag in der Gildensuche:** jedes Feld des Bildschirms Gildeneintrag im Spiel (gelistet oder nicht, Schwerpunkt, Aktivitäten, Rollen, Persönlichkeit, Sprache, minimale CP, Spielzeiten, Überschrift, Rekrutierungsnachricht). **Eintrag speichern** fragt erst und speichert alles auf einmal. **Eintrag kopieren von** füllt das Formular aus einer anderen deiner Gilden. **Gildenlink in den Chat** fügt den anklickbaren Gildensuche-Link des Spiels hinzu.
- **Ansicht: Ränge und Berechtigungen:** wähle einen Rang in der Auswahlliste **Rang**, um jede seiner Berechtigungen zu sehen, jede mit einem Kontrollkästchen. Klicke auf eine Berechtigung, um sie für diesen Rang ein- oder auszuschalten. **Rang bearbeiten** benennt den Rang um, ändert sein Symbol, verschiebt ihn, fügt einen Rang darunter hinzu oder löscht ihn, wenn niemand ihn hat. Jede Änderung fragt erst und speichert dann alle Ränge auf einmal, wie im Spiel. **Export / Kopieren** liefert jeden Rang gegen jede Berechtigung.
- Jeder Teil braucht dieselbe Rangberechtigung wie im Spiel (Nachricht des Tages ändern, Gildenbeschreibung ändern, Gildenausschreibung bearbeiten, Gildenrechte bearbeiten, Allianzbetriebe freigeben). Ohne sie sind die Felder schreibgeschützt.
- Ebenfalls neu in anderen Reitern: Zeilen in Bösewichte haben **Notiz auf der Ausschlussliste bearbeiten** und **Von Ausschlussliste entfernen**; Rekrutieren > Bewerbungen hat **Einladung zurückziehen** bei noch nicht beantworteten Einladungen; Mitglieder hat **Zum Gildenmeister machen** für den Gildenmeister, bei jemandem einen Rang darunter (fragt zweimal).
- Kommunikation > Gildennachricht hat eine Auswahlliste **Ansicht**: **Aktive Nachrichten** (jede noch ausstehende Gildennachricht, mit Lesen, Ändern, Kopieren und Löschen in jeder Zeile), **Neue Nachricht erstellen** (eine beliebige Gildennachricht an die gewählten Ränge schreiben und senden) und **Wöchentliche Ereignisse** (die Kalendernachricht von sesh). **Ändern** öffnet eine gesendete Nachricht; **Nachricht ersetzen** sendet dann die geänderte und löscht die alte, weil das Spiel eine gesendete Nachricht nicht ändern kann. Alle bekommen sie als neue Nachricht.

## Bankalarme

*Erwische Mitglieder, die mehr aus der Gildenbank nehmen, als deine Regeln erlauben.*  

**Einschalten**

- Hake in den Guild Toolset-Einstellungen deine Gilden unter **Gilden für Alarme** an, schalte **Bankalarme > Bankalarme aktivieren** ein und lade neu. (Die Anleitung Hier starten hat dieselben Schalter.)
- Lege auf der Seite **Gildenregeln** die Grenzen jeder Gilde mit den Schiebereglern **Gegenstände: warnen ab**, **degradieren ab** und **rauswerfen ab** fest: X Stapel pro Tag (0 = nie). Degradieren beginnt bei 50; Warnen und Rauswerfen sind am Anfang aus.
- Hake die Ränge deiner Bankiers und Offiziere, die auffüllen, unter **Diese Ränge ignorieren** an (ein Kästchen pro Rang dieser Gilde) und trage Bank-Twinks unter **Diese @Namen ignorieren** ein. Die obersten 2 Ränge sind von Anfang an angehakt.
- Optional: Goldentnahmen, mit eigenen Schiebereglern **Gold: warnen ab**, **degradieren ab** und **rauswerfen ab** (alle beginnen bei 0, das heißt, Gold wird nicht beobachtet), Gegenstände statt Stapel zählen, oder ein gleitendes Zeitfenster in Stunden statt von Mitternacht bis Mitternacht.

**Benutzen**

- Du bekommst einen Chat- und Bildschirmalarm, sobald es passiert, während du online bist, und eine Zusammenfassung beim Einloggen.
- Der Reiter **Bank** (`/fgt bank`) listet alle über einer Grenze: wie viele Stapel und Gegenstände sie genommen haben und wie viele zurückkamen. Alarme, die du dir noch nicht angesehen hast, sind mit **Neu** markiert; die Markierung verschwindet, wenn du den Reiter verlässt oder das Fenster schließt, oder mit **Als gesehen markieren** (Rechtsklick) oder **Alle als gesehen markieren**. Gesehene Alarme bleiben in der Liste, bis du dich um sie kümmerst. Halte die Maus darüber für die vollständige Gegenstandsliste.
- Rechtsklicke auf einen Alarm für **Flüstern**, **Nachricht**, **Warnen** (per Flüstern oder Nachricht), **Degradieren**, **Rang setzen**, **Zur Gildennotiz hinzufügen**, **Rauswerfen**, **Rauswerfen und ausschließen** und **Verwerfen**. Alles, was die Gilde ändert, fragt erst.
- Warnen und Degradieren öffnen eine ausgefüllte Nachricht: das Datum, was genommen wurde, und deine Bankregeln (aus deiner gespeicherten Nachricht „Guild Bank 101“, außer du schreibst deine eigenen). Jeder Text lässt sich in den Regeln der Gilde ändern.
- Optional, für jede Gilde: **Bankregeln bei Beförderung schicken**. Wen du mit Guild Toolset beförderst, der bekommt eine Glückwunschnachricht mit deinen Bankregeln, der aktuellen Warngrenze und den Folgen bei Missbrauch der Bank. Nur für Ränge, die aus der Bank entnehmen dürfen; der Text lässt sich ändern.

**Gut zu wissen**

- Ein Stapel, der innerhalb von 72 Stunden (einstellbar) ganz zurückgelegt wird, zählt nicht. Ein teilweise verbrauchter Stapel zählt weiter. Ein Alarm, der unter jede Grenze fällt, sobald Stapel zurückkommen (zum Beispiel nachdem jemand die Bank neu gestapelt hat), verschwindet von selbst aus der Liste.
- Einzahlungen zählen nie, also löst das Auffüllen der Bank nie etwas aus.
- Beim ersten Mal blickt das Addon 30 Tage zurück (ändere das mit **Erster Start: Rückblick**, bis zu 365 Tage, bevor eine Gilde zum ersten Mal gelesen wird). Alte Entnahmen erscheinen als Alarme zum Prüfen; deswegen wird mit niemandem etwas gemacht.
- Klicke nach dem Ändern von Grenzen auf **Alarme neu prüfen** (Hauptseite) oder gib `/fgt reset` ein.

## Auto-Herabstufung und der Reiter Auto

*Optional: lass das Addon jemanden degradieren, sobald er die Degradierungsgrenze einer Gilde erreicht.*  

**Einschalten**

- Schalte auf der Seite **Gildenregeln** in den Regeln dieser Gilde **Automatisch degradieren ab der Degradierungsgrenze** ein. Jede Gilde ist getrennt.
- Optional, an derselben Stelle: **Degradierungsnachricht automatisch senden** und **Grund in der Gildennotiz vermerken**.
- Optional, auf der Hauptseite unter **Automatische Aktionen**: **Alarmfenster bei Auto-Degradierungen** (ein großes Fenster, das bleibt, bis du es schließt). **Alarmfenster testen** zeigt dir, wie es aussieht.

**Benutzen**

- Jede Auto-Degradierung wird im Chat erklärt: alter und neuer Rang, die gerissene Regel und jede Entnahme.
- Der Bank-Tab sagt erst dann **automatisch degradiert**, wenn das Spiel den neuen Rang bestätigt hat. Sonst versucht es das Addon noch einmal; danach ist der Alarm wieder offen und sagt **NICHT degradiert, bitte von Hand**. Gildennotiz, Nachricht und Chatzeilen kommen etwa 10 Sekunden nach dem letzten gelesenen Bankeintrag, damit ihre Zahlen vollständig sind.
- **Verlauf > Auto** (`/fgt auto`; Zeigen, Gilde und Suche grenzen ein) bewahrt alles auf, was das Addon von selbst getan hat, mit dem Grund: Auto-Degradierungen, Degradierungsnachrichten und zur Beobachtungsliste hinzugefügte Hopper. Es zeigt, ob der Server den neuen Rang und die Nachricht bestätigt hat. Ist eine Nachricht fehlgeschlagen, rechtsklicke, um sie zu senden.

**Gut zu wissen**

- Nur Entnahmen nach dem Einschalten zählen. Es rührt nie jemanden auf oder über deinem Rang oder auf deinen Ignorierlisten an.
- Höchstens 5 pro Sitzung über alle Gilden (ändere das unter **Bankalarme**).
- Rauswerfen und ausschließen braucht immer deinen Klick. Das Addon wirft nie von selbst jemanden raus.

## Mitglieder und Inaktiv

*Sieh deine ganze Mitgliederliste und wer zu lange offline ist.*  

**Reiter Mitglieder**

- `/fgt members`: Rang, Zeit in der Gilde, Zeit im Rang, zuletzt online und Gildennotiz jedes Mitglieds (halte die Maus über eine Zeile für die letzte Beförderung). Beitritts- und Rangdaten kommen aus dem gesamten Mitgliederverlauf, den LibHistoire für die Gilde gespeichert hat, und aus dem eigenen Verlaufsprotokoll des Toolsets (beim ersten Mal kann das Lesen eine Minute dauern); wer vor dem ältesten vorhandenen Verlauf beigetreten ist oder seinen Rang bekommen hat, zeigt „**vor** (Datum)“. Auswahllisten wählen **Zeigen** (Alle, Online oder Offline), **Rang**, **Gruppe** und **Gilde**; suchen und sortieren. Offline-Mitglieder werden etwas blasser gezeichnet, damit die, die gerade online sind, hervorstechen. **Mitglied hinzufügen** öffnet das Gildeneinladungsfenster des Spiels. **Zeigen: Entfernt** listet Personen, die gegangen sind oder rausgeworfen wurden, mit ihrem damaligen Rang; tritt jemand davon wieder bei, gibt Rechtsklick > **Alten Rang zurückgeben** (fragt erst) den Rang zurück. In den Einstellungen zu Mitgliedern und Inaktivität kann auch eine Chatzeile melden, wenn sie zurückkommen. Rückkehrer stehen 14 Tage lang in Gold mit dem Rückkehrer-Symbol des Spiels (auch ehemalige Mitglieder, die sich bewerben, in der Ansicht Bewerbungen des Reiters Rekrutieren); **Ansicht: Entfernt** im Reiter Rekrutieren zeigt dieselbe Liste.
- Rechtsklicke auf ein Mitglied, um es anzuflüstern oder ihm eine Nachricht zu schreiben, **In Gruppe einladen**, **Zu Ruhmesgeschichten einladen**, **Freund hinzufügen**, **Notiz bearbeiten** (das eigene Notizfeld des Spiels), **Befördern**, **Degradieren**, **Rang setzen**, **Rauswerfen** oder **Rauswerfen und ausschließen**. Jede Rangänderung und jeder Rauswurf fragt erst.

**Inaktivitätsalarme einschalten**

- Schalte auf der Seite **Gildenregeln** in den Regeln jeder Gilde **Inaktivitätsalarme** ein.
- Lege die Grenzen fest: am Anfang Offiziere 30, Mitglieder 21, Rekruten 14 Tage offline. Wähle für jeden Rang, welche Grenze gilt, oder keine Prüfung.
- Optional, auf der Hauptseite unter **Mitglieder und Inaktivität**: **Alarm beim Einloggen** sagt dir, wie viele über der Grenze sind.

**Mitgliederjubiläen**

- Schalte **Mitgliederjubiläen** auf der Haupteinstellungsseite (oder in der Anleitung Hier starten) ein und lade neu. Am Anfang ist es aus.
- Wenn ein Mitglied einer Gilde, von der du Alarme bekommst, 30, 90 oder 365 Tage in der Gilde erreicht (deine eigene Liste von Tagen, plus auf Wunsch jedes weitere Jahr), kommt ein Glückwunsch ins Chatfeld dieser Gilde, damit du Enter drückst. Während du tippst, bekommst du stattdessen einen Link [Gratulieren].
- Willst du den Moment lieber selbst wählen? Schalte **Von selbst ins Chatfeld setzen** aus: du bekommst eine Chatzeile mit bis zu 3 Links [Gratulieren], die du nacheinander anklickst (einmal pro Login), und **Ton, wenn etwas wartet** spielt dazu einen kurzen Ton.
- Standardmäßig wartet es, bis das Mitglied online ist, damit es den Glückwunsch sieht. Wartende Glückwünsche liegen hinter dem Knopf **Jubiläen** im Reiter Mitglieder (die Kachel im Command Center öffnet diese Liste), und `/fgt congrats` (oder eine Taste) setzt den nächsten für jemanden, der online ist, in den Chat. Ein Name bleibt auf der Liste, bis deine eigene Zeile mit diesem Namen im Gildenchat erscheint, also geht mit Esc nichts verloren.
- Schreib deine eigene Nachricht: `{member}`, `{guild}`, `{time}` („30 days“ oder „1 year“) und `{days}` werden ausgefüllt.
- **Jede Gilde hat eigene Tage und eine eigene Nachricht:** Seite Gildenregeln > diese Gilde > **10. Mitgliederjubiläen** (Tage, **Danach auch jedes Jahr**, Nachricht). Deine bisherigen Einstellungen gelten zuerst für jede Gilde. Um eine Gilde auszulassen, leere ihre Tage und entferne den Haken bei **Danach auch jedes Jahr**.
- Beitrittsdaten kommen aus dem Mitgliederverlauf (Zeit in Gilde im Reiter Mitglieder), also werden Mitglieder, die vor deinem ältesten Mitgliederverlauf beigetreten sind, ausgelassen. Ein Meilenstein zählt am Tag selbst oder bis zu 3 Tage später, und jeder wird einmal angeboten.

**Reiter Inaktiv**

- `/fgt inactive`: Mitglieder über der Grenze für ihren Rang, wie lange sie schon in der Gilde sind und wie viele Gildenplätze jede Gilde frei hat (von 500).
- Rechtsklicke für eine **„Wir vermissen dich“-Nachricht**, eine leere Nachricht, **Notiz bearbeiten**, **Befördern**, **Degradieren**, **Rang setzen**, **Rauswerfen**, **Rauswerfen und ausschließen** oder **Verwerfen**. Ein verworfenes Mitglied kommt zurück, wenn es nach dem Einloggen wieder über die Grenze kommt.
- Tipp: wähle Rang: Rekrut und sortiere nach Offline, um die Rekruten vom inaktivsten zum am wenigsten inaktiven durchzugehen.

**Gut zu wissen**

- Das Spiel speichert nicht, wann jemand seinen Rang bekommen hat, also kommen Rangdaten aus dem Mitgliederverlauf. Ältere Änderungen erscheinen als „seit vor (Datum)“.

## Mails bei Rauswurf und schwarzer Liste

*Optional: schicke Leuten eine Nachricht, warum sie entfernt wurden.*  

**Einschalten**

- Schalte auf der Seite **Gildenregeln** in den Regeln jeder Gilde unter **Nachricht bei Rauswurf oder Ausschluss** **Wegen Inaktivität Entfernte anschreiben** und/oder **Ausgeschlossene Mitglieder anschreiben** ein, und bearbeite die Texte, wenn du willst.

**Benutzen**

- **Rauswerfen** im Reiter Inaktiv schreibt der Person den Grund (Tage offline und ihre Grenze) und dass sie wieder willkommen ist, wenn sie ins Spiel zurückkehrt.
- **Rauswerfen und ausschließen** oder **Ausschließen** in jedem Reiter öffnet ein Bestätigungsfenster mit einem Feld für den Grund, schon für dich ausgefüllt. Der Grund wird zur Notiz auf der Ausschlussliste und steht in der Nachricht.
- Der Knopf **Nachricht senden** im Bestätigungsfenster lässt die Nachricht für eine Person aus. Halte die Maus darüber, um die Nachricht zu lesen. Die Nachricht geht raus, nachdem du auf Bestätigen klickst, mit normalem Porto.
- Im Text der **Rauswurf-Nachricht**: `<<1>>` ist der @Name, `<<2>>` die Gilde, `<<3>>` die Tage offline und `<<4>>` die Grenze.
- Im Text der **Ausschluss-Nachricht**: `<<1>>` ist der @Name, `<<2>>` die Gilde und `<<3>>` der Grund.

## Bank-Hopper und Beobachtungsliste

*Erkenne Leute, die beitreten, die Bank leeren und gehen.*  

**Einschalten**

- Schalte **Bank-Hopper und Beobachtungsliste > Hopper-Bericht aktivieren** ein (Haupteinstellungsseite).
- Lege auf der Seite **Gildenregeln** fest, wie schnell ein Austritt zählt (am Anfang 48 Stunden), und optional **Hopper automatisch zur Beobachtungsliste hinzufügen** und **Alarm, wenn eine beobachtete oder ausgeschlossene Person beitritt**.

**Benutzen**

- Der Reiter **Bösewichte** (`/fgt badguys`) ist eine Liste, eine Zeile pro Person. **Stufe**: **Ausgeschlossen** (die Ausschlussliste des Spiels für diese Gilden), **Hopper (neu)** (innerhalb deiner Grenze beigetreten und gegangen) oder **Beobachtet** (deine eigene Beobachtungsliste, gemeinsam für alle deine Gilden, schließt niemanden aus). **Ausgeschlossen von** nennt den Offizier, der die Person auf die Ausschlussliste gesetzt hat (ein Name pro Gilde), gelesen aus den Gildenaufzeichnungen und dauerhaft behalten; bei allen, die ausgeschlossen wurden, bevor der auf deinem PC gespeicherte Verlauf beginnt, steht unbekannt. **Hinweis** enthält Notizen der Ausschlussliste, Hops und deinen Beobachtungsgrund. **Zeigen**, **Gilde** und das Suchfeld grenzen die Liste ein.
- Rechtsklicke, um einen Hop zu verwerfen, zu beobachten, anzuflüstern, anzuschreiben, rauszuwerfen oder auszuschließen. Beim Ausschließen wird die Hopper-Notiz oder der Beobachtungsgrund eingetragen. **Alle neuen Hopper ausschließen** erledigt alle auf einmal und fragt einmal.
- Du bekommst einen Alarm, wenn jemand Beobachtetes oder Ausgeschlossenes einer deiner Gilden beitritt.

## Bankbericht

*Nach einem Raub in der Gildenbank: alles, was ein Mitglied aus der Bank genommen und hineingelegt hat, bereit zum Posten in Discord, zum Senden an einen anderen Gildenleiter oder zum Anhängen an ein ZOS-Ticket.*  

**Benutzen**

- Rechtsklicke in einem beliebigen Reiter auf ein Mitglied > **Bankbericht für @name**, oder gib `/fgt report @name` ein. Nichts einzuschalten.
- Oben steht, wann die Person beigetreten ist und wer sie eingeladen hat (oder ihre Bewerbung angenommen hat), wann sie gegangen ist oder rausgeworfen wurde und von wem, wie lange sie in der Gilde war und ihr Rang.
- Vier Felder fassen zusammen: genommene Gegenstände, zurückgelegte, genommenes Gold sowie Einzahlungen und den Zeitraum.
- Jedes Ereignis mit der Angabe, ob es zurückgelegt wurde, oder **Ansicht: nach Gegenstand**.
- **Zeitraum** beginnt bei „seit dem Beitritt“. Außerdem: die letzten 7, 30 oder 90 Tage, alles, was es gibt, oder selbst gewählte Daten.
- **Bericht kopieren**: der ganze Bericht für ein ZOS-Ticket, einen anderen Gildenleiter oder eine Tabelle. Jede Zeit steht in deiner Zeit und in UTC, Zahlen sind schlicht, und die Spalten sind durch Tabs getrennt (auf dem Bildschirm als | gezeigt).
- **Für Discord kopieren**: ein kurzer Beitrag mit zusammengezählten Gegenständen und den Zeiten als Discord-Zeitcodes, so sieht jeder Leser seine eigene Zeit. Jeder Teil ist eine Discord-Nachricht, unter 2.000 Zeichen.
- **Rauswurf/Ausschluss...** (**Ausschließen...**, sobald die Person gegangen ist) öffnet das übliche Fenster, das erst fragt.

## Verlauf

*Die Gildenaufzeichnungen deiner angehakten Gilden an einem Ort, aufgebaut wie die Gildenaufzeichnungen des Spiels, dazu Suche, Datumsauswahl und der Abgleich mit Zurückgelegtem.*  

**Einschalten**

- Schalte **Verlaufsprotokoll und Export > Verlaufsprotokoll führen** ein (Haupteinstellungsseite). Ereignisse zu Mitgliedschaft, Bankgegenständen und Bankgold werden anfangs 90 Tage aufbewahrt (bis zu 40.000).

**Benutzen**

- `/fgt history` öffnet ihn. Das Dropdown **Kategorie** unten wählt **Alle**, dann **Allianzkrieg, Auto, Bankgold, Bankgegenstände, Anpassung, Mitgliedschaft, Gildenhändler** oder **Freischaltungen**.
- Die Dropdowns daneben wählen:

- **Typ**: die Unterkategorien des Spiels (Einlagerungen, Entnahmen, Angeheuerter Händler) und feinere, etwa Beigetreten, Rausgeworfen, Beförderungen und Degradierungen, Rauswürfe und Ausschlussliste oder **Nicht zurückgelegte Entnahmen**.
- **Wann**: heute, die letzten 24 Stunden, 7, 30 oder 90 Tage, alles Aufbewahrte oder **Daten wählen...** für genaue Daten in einem Kalender.
- **Gilde**: eine Gilde oder alle auf einmal.
- **Ansicht**: **Ereignisse** (je eine Zeile), **Genommen / zurückgelegt** (Bankgegenstände pro Mitglied und Gegenstand zusammengefasst: genommen, zurückgelegt, behalten), **Nach Mitglied**, **Nach Tag** oder **Nach Verkäufer** (Gildenhändler).
- **Schnellansichten**: ein Klick für häufige Fragen, etwa "Nicht zurückgelegte Entnahmen (7 Tage)", "Beigetreten (7 Tage)" oder "Gildenhändler-Gebote und Anheuern".

- Jede Kategorie zeigt ihre eigenen Spalten, wie im Spiel: **Gildenhändler** zeigt Verkäufer, Käufer, Gegenstand, Preis und Steuer (und **Ansicht: Nach Verkäufer** summiert sie pro Verkäufer); **Freischaltungen**, **Anpassung** und **Allianzkrieg** zeigen die Worte des Spiels. **Ansicht** bietet nur an, was zur Kategorie passt.
- Das Suchfeld findet ein Mitglied, das Mitglied, das betroffen war, einen Gegenstand, einen Rang oder einen Händler.
- Klicke auf eine Spaltenüberschrift, um zu sortieren. Rechtsklicke eine Zeile, um die Person anzuflüstern oder ihr eine Nachricht zu schreiben, ihren ganzen Verlauf zu sehen, sie auf die Beobachtungsliste zu setzen, Bankalarme zu öffnen oder sie rauszuwerfen.
- **Bankgegenstände** gleicht jede Entnahme mit dem ab, was dasselbe Mitglied innerhalb der Zurücklegezeit der Gilde zurückgelegt hat: "nach 4m zurückgelegt", "3 von 5 zurückgelegt" oder "nicht zurückgelegt".
- Die oberste Zeile sagt immer, was du gerade siehst und wie weit das Protokoll zurückreicht. **Export / Kopieren** gibt dir genau die angezeigten Zeilen.
- Mitgliedschaft, Bankgegenstände sowie Einlagerungen und Entnahmen von Bankgold stammen aus dem eigenen Protokoll des Toolsets und reichen daher weiter zurück, als das Spiel sie aufbewahrt. **Gildenhändler**, **Freischaltungen**, **Anpassung**, **Allianzkrieg** sowie Gebote für Gildenhändler und Wappen werden aus dem gespeicherten Verlauf von LibHistoire gelesen, wenn du diese Kategorie wählst, und nicht in deine Speicherdatei kopiert (allein die Händlerverkäufe können Tausende pro Woche sein). Hat LibHistoire eine Kategorie für eine Gilde noch nicht heruntergeladen, sagt das die oberste Zeile; **Schnellansichten > Neu laden aus LibHistoire** liest sie erneut.
- **Lückenprüfung:** Ereignisse, die LibHistoire übersprungen hat, werden aus den Gildenaufzeichnungen des Spiels ergänzt.
- Das Protokoll wird dicht gepackt gespeichert (ein volles Protokoll mit 40.000 Ereignissen braucht etwa 1,0 MB), sodass selbst ein volles Protokoll deine Speicherdatei klein hält. Wenn du von einer Version vor 1.28.0 aktualisierst, wird dein Protokoll bei deinem ersten Login übertragen, jedes Ereignis wird geprüft, und die alte Kopie bleibt 7 Tage als Sicherung erhalten (**Verlaufsprotokoll und Export > Alte Protokollsicherung entfernen** entfernt sie früher).

## Bankplatz

*Wissen, wann eine Gildenbank voll wird.*  

**Einschalten**

- Schalte **Bankplatz > Alarm, wenn eine Gildenbank fast voll ist** ein (Haupteinstellungsseite). Die Alarmschwelle jeder Gilde (anfangs 90 %) steht auf der Seite **Gildenregeln**.

**Benutzen**

- Öffne jede Gildenbank einmal. Das Spiel zeigt nur, wie voll eine Bank ist, solange sie offen ist, daher wird der Stand jedes Mal aktualisiert, wenn du sie öffnest.
- Der Reiter **Bank** hat eine Zeile pro Bank: Platz, heutige Entnahmen, letztes Neustapeln (auch als Kachel im Command Center).

## Gildenbank-Trödel

*Markiere Trödel in einer Gildenbank und räume dann alles mit einem Knopf aus.*  

**Einschalten**

- Schalte **Guild Toolset-Einstellungen > Gildenbank-Trödel** ein (Haupteinstellungsseite). Es ist anfangs aus.
- Funktioniert in Gilden, in denen dein Rang Dinge aus der Gildenbank nehmen darf. Halte 2 Taschenplätze frei, solange es läuft.

**Benutzen**

- Rechtsklicke in einer Gildenbank einen Gegenstand und wähle **Als Gildenbank-Trödel markieren**. Die Markierung gilt für den Gegenstand: Jeder gleiche Stapel zählt, auch später eingelegte. Rechtsklicke ihn erneut, um die Markierung aufzuheben. **Alle Markierungen aufheben** steht im Einstellungsfeld.
- Ein Knopf **Gildenbank-Trödel ausräumen** erscheint in der Tastenleiste unten in dieser Gildenbank, mit der Anzahl der markierten Stapel darin. Er fragt erst und sagt, was mit jedem Stapel passiert, dann nimmt er sie einzeln heraus.
- Gegenstände, die sich verwerten lassen, warten in deiner Tasche. An deiner nächsten Handwerksstation oder deinem nächsten Verwertungs-Gehilfen, der sie annimmt, erscheint ein Knopf **Gildenbank-Trödel verwerten** in der Tastenleiste.
- Gegenstände, die ein Händler kauft, werden in deiner Tasche als Trödel markiert und mit deinem übrigen Trödel verkauft.
- Alles andere wird zerstört.
- Beide Knöpfe können eine Taste bekommen unter Steuerung > Fury's Addons > Fury's Guild Toolset.

**Gut zu wissen**

- Jeder herausgenommene Stapel erscheint in den Gildenaufzeichnungen als Entnahme durch dich.
- Gegenstände, die du bei dir trägst (Tasche oder Handwerksbeutel), werden nie angerührt: Was aus der Bank kommt, wird für sich abgetrennt, bevor es markiert oder zerstört wird. Lässt es sich nicht abtrennen, bleibt es in deiner Tasche und der Chat nennt es.
- Schließt sich die Bank, hört es auf und nennt im Chat alles aus der Bank, was noch in deiner Tasche ist.

## Gildenbank neu stapeln

*Teilstapel desselben Gegenstands wieder zusammenlegen, sodass eine Gildenbank 1 vollen Stapel hält, wo vorher 3 kleine lagen.*  

**Einschalten**

- Schalte **Gildenbank neu stapeln > Knopf Neu stapeln an der Gildenbank** ein (Haupteinstellungsseite). Es ist anfangs aus.
- Funktioniert in Gilden, in denen dein Rang in der Gildenbank sowohl entnehmen als auch einlagern darf. Halte 2 Taschenplätze frei, solange es läuft.

**Benutzen**

- Öffne eine Gildenbank. Ein Knopf **Neu stapeln** erscheint unten in der Tastenleiste, mit der Anzahl der Gegenstände und Stapel, die sich zusammenlegen lassen (gibt es nichts neu zu stapeln, lautet er "Nichts neu zu stapeln: neu prüfen", und ein Klick prüft die Bank erneut). Klicke ihn oder gib ihm eine Taste unter Steuerung > Fury's Addons > Fury's Guild Toolset.
- Er fragt erst und arbeitet dann einen Gegenstand nach dem anderen ab, mit einem kleinen Fortschrittsfenster. Am Ende zeigt das Fenster eine Übersicht: neu gestapelte Gegenstände, zusammengelegte Stapel, freie Plätze der Bank vorher und nachher und freigewordene Plätze. **Stopp** beendet den Gegenstand, der gerade dran ist, sodass nichts aus der Bank in deiner Tasche bleibt.

**Gut zu wissen**

- Das Spiel kann Gegenstände innerhalb einer Gildenbank nicht verschieben, daher wird jeder Gegenstand in deine Tasche genommen und als volle Stapel zurückgelegt. Jede Bewegung erscheint in den Gildenaufzeichnungen als Entnahme und Einlagerung durch dich. Bankalarme zählen einen ganz zurückgelegten Stapel als zurückgegeben.
- Gegenstände, die du bei dir trägst (Tasche oder Handwerksbeutel), bleiben deine: Nur was aus der Bank kam, geht wieder hinein.
- Schließt sich die Bank, hört es auf und nennt im Chat alles aus der Bank, was noch in deiner Tasche ist.

## Händler und Mitgliederverkäufe

*Wöchentliche Händlerergebnisse und was jedes Mitglied verkauft hat.*  

**Einschalten**

- Schalte **Händler und Verkäufe > Wöchentliche Händler- und Banksummen führen** ein (Haupteinstellungsseite). Anfangs werden 12 Wochen aufbewahrt (bis zu 52).

**Reiter Gildenhändler**

- `/fgt trader`: für jede Gilde und Händlerwoche (ab dem Händlerwechsel am Dienstag): dein Händler, Verkäufe und Steuer, was der Händler wirklich gekostet hat (jedes Gebot als gewonnen oder erstattet markiert), Einnahmen gegen Kosten in Grün oder Rot und Gold rein und raus.
- **Ansicht** wählt die Liste: Wochen, Händlerübersicht (hat sich jeder Händler über seine Einnahmen bezahlt gemacht), Verkäufe pro Tag, Diese Woche ggü. letzter, Hochgerechnete Woche, Durchschnittsverkauf und Verkäufer, Top-Verkäufer, Top-Gegenstände, Top-Käufer und Verkäufe nach Stunde. Klicke auf eine Spaltenüberschrift, um zu sortieren, nutze das Suchfeld zum Filtern und **Wann**, um die Wochen zu wählen. Gegenstände und Käufer werden für die letzten 4 Wochen aufbewahrt, nur für die in den Gildeneinstellungen angehakten Gilden.
- Die oberste Zeile zeigt deinen aktuellen Händler, die heutigen Verkäufe und die Steuer, das Bankgold und wann die Händler als Nächstes wechseln.

**Händlergebote (Gildenhändler > Ansicht: Gebote und Gebotsverlauf)**

- **Ansicht: Gebote** ist deine eigene Liste von Händlern, auf die du bieten willst, neben den Geboten, die laut Spiel diese Woche abgegeben sind (dieselbe Liste wie die Wochengebote-Ansicht des Spiels). Du wählst die Händler, ihre Reihenfolge und deine Beträge; Guild Toolset schlägt keinen davon vor. **Händler hinzufügen** wählt aus allen Gildenhändlern nach Zone; rechtsklicke eine Zeile, um deinen geplanten Betrag einzutippen, sie nach oben oder unten zu verschieben, dorthin zu reisen oder sie zu entfernen.
- Die Spalte **Hinweis** prüft nur, ob die Gebote wie geplant abgegeben wurden: noch nicht abgegeben, unter oder über deinem Plan, zwei Gebote mit demselben Betrag oder ein abgegebenes Gebot, das nicht auf deiner Liste steht. Die oberste Zeile sagt, wann die Gebotsphase endet, wie viele geplante Gebote abgegeben sind, wie viel Gold sie binden und ob die Bank (nach letzter Zählung) den Rest deckt.
- **Gebote prüfen** fragt das Spiel erneut und sagt im Chat, wie die Gebote stehen. **Nächster Händler** (auch per Taste) bringt dich zum ersten Händler auf deiner Liste, für den noch kein Gebot oder ein Gebot unter deinem Plan abgegeben ist: zuerst kostenlose Reisen (Gruppe, Gilde, Freunde), und vor einer Reise, die Gold kostet, fragt es.
- **Ansicht: Gebotsverlauf** zeigt jeden Händler, auf den deine Gilde in den aufbewahrten Wochen geboten hat: wie oft das Gebot gewonnen hat, verloren hat (der Händler ging für mehr weg) oder nie geöffnet wurde (ein höheres Gebot von dir hat vorher gewonnen), den letzten Betrag, der dort gewonnen hat, und den höchsten, der verloren hat. **Zeigen** wählt alle, verloren, nicht geöffnet oder gewonnen.
- Einstellungen für **Händlergebote** (anfangs alle aus): deinen geplanten Betrag im Chat nennen, wenn du mit einem Händler sprichst, ihn in das Gebotsfeld des Spiels eintragen (Bieten drückst du weiterhin selbst) und ein kleiner Alarm, wenn die Gebotsphase innerhalb von 24 Stunden endet und geplante Gebote fehlen.
- Die Händlerliste wurde von Hand aus öffentlichem Spielwissen geschrieben; einen Händler in einer neueren Zone lernt das Addon, wenn du zum ersten Mal mit ihm sprichst. Die Reise merkt sich außerdem, wie weit jeder Händler vom Wegschrein entfernt steht, an dem du angekommen bist.

**Mitgliederverkäufe (Gildenhändler > Ansicht)**

- `/fgt sales`: was jedes Mitglied im Gildenladen verkauft hat und welche Steuer das eingebracht hat, für eine Woche oder alle gespeicherten Wochen.
- Rechtsklick, um anzuflüstern, anzuschreiben (Verkäufer bekommen einen ausgefüllten Glückwunschtext), sie im Gildenchat zu erwähnen oder rauszuwerfen. **Top Ten posten** setzt die besten Verkäufer in das Gildenchatfeld.

## Meine Nachrichten

*Ein anklickbares Menü mit fertigen Nachrichten für Gilde, Zone und Flüstern.*  

**Benutzen**

- `/fcrier` (oder der Reiter Kommunikation, Gespeicherte Nachrichten oder eine Taste) öffnet das Menü. Klicke eine Nachricht an, um sie in das Chatfeld zu setzen, und drücke dann Enter.
- `/fcrier next` (oder eine Taste) postet die nächste Nachricht der Rotation. Die Rotation geht deine Liste der Reihe nach durch, und nichts wird ausgelassen oder gehäuft: In einer Runde wird jede Nachricht so oft gepostet, wie ihr Gewicht sagt, und die Einsätze einer schwereren Nachricht werden gleichmäßig verteilt, nie direkt hintereinander. Sie merkt sich ihre Stelle über Neuladen, Logins und Charaktere hinweg, und eine Erinnerungsnachricht, die du nicht gesendet hast, kommt bei der nächsten Erinnerung wieder.

**Einrichten**

- Alles zu einer Nachricht steht im Reiter **Kommunikation**, **Meine Nachrichten**. Ersetze die Beispielnachrichten und die 19 Tipps für neuere Spieler durch deine eigenen: **Ändern** öffnet eine Nachricht neben der Liste (Text, Abschnitt, Kanal, Rotation, Verschieben, Kopieren, Löschen), **Neue Nachricht** oder **Hinzufügen** beginnt eine neue, und das Menü **Abschnitt** benennt einen ganzen Abschnitt um, verschiebt ihn, setzt ein Präfix oder löscht ihn.
- Optional: eine **Rotationserinnerung** alle X Minuten. Sie behält ihren Takt über Logouts und Neuladen hinweg.
- Änderungen sind sofort nach **Speichern** im Menü und in der Rotation, ohne die UI neu zu laden. Die Einstellungsseite **Meine Nachrichten** enthält die Optionen für alle Nachrichten: Gilde, eigenes Menü, Erinnerung sowie Import oder Zurücksetzen der Startliste.
- Updates ersetzen nie deine Nachrichten. **Neue Tipps importieren** fügt Tipps aus einer neueren Version hinzu.

## Rekrutierung

*In Zonen werben, einladen und neue Mitglieder begrüßen. Jeder Teil ist aus, bis du ihn einschaltest.*  

**Einrichten**

- Öffne die Einstellungsseite **Rekrutierung** (oder den Knopf unter Rekrutierung in `/fgtsettings`).
- Wähle die Gilde, für die du rekrutierst, schreibe bis zu fünf Zonenwerbungen für jede Gilde (`{guild}` wird zum Namen der Gilde) und schalte die Teile ein, die du willst.

**Gespeicherte Werbungen**

- Speichere bis zu fünf Zonenwerbungen pro Gilde und wähle die **Aktive Werbung**. **Werbung wechseln** auf dem Reiter Rekrutieren oder die zugehörige Taste wechselt zur nächsten.
- **Werbungen selbst wechseln** rotiert für dich: die nächste Werbung nach jedem Post oder die nächste Werbung bei jedem Start der Tour. Leere Werbungen werden übersprungen.
- Wenn du eine deiner gespeicherten Werbungen von Hand postest, zählt das auch als Werbepost.

**Bewerbungsprotokoll**

- Schalte **Protokoll der Gildenbewerbungen führen** auf der Seite Rekrutierung ein. **Ansicht: Bewerbungen** auf dem Reiter Rekrutieren (oder ein Klick auf Bewerbungen in der Statusleiste) listet jede Bewerbung: @account, Charakter, Stufe, was die Person geschrieben hat, wann sie sich beworben hat und was passiert ist (angenommen, abgelehnt, ausgeschlossen, zurückgezogen, abgelaufen, später beigetreten) und durch wen.
- Rechtsklicke eine Zeile: Annehmen (ein Klick), Ablehnen (fragt erst, mit deiner Nachricht und einem Feld, um die Person auszuschließen), Flüstern, Nachricht, Ausschließen. Filter, Alle offenen annehmen (fragt erst) und Export / Kopieren unten.

**Rekrutierungsbilanz**

- Schalte **Rekrutierungsbilanz einschalten** auf der Seite Rekrutierung ein. Sie zählt deine Werbeposts und die neuen Mitglieder, die sie bringen.
- Ein Beitritt zählt auf eine von zwei Arten für deine Werbung. Zonentreffer: Du hast sie in der Zone gepostet, in der das neue Mitglied ist, innerhalb von 30 Minuten vor dem Beitritt (änderbar). Nach Zeit: Du hast die Person eingeladen oder ihre Bewerbung angenommen, und es war dein letzter Post innerhalb dieser Minuten, bevor sie dich zum ersten Mal angeflüstert hat oder du sie eingeladen hast, auch wenn sie Stunden später annimmt. Andere Beitritte werden getrennt gezählt.
- **Ansicht: Bilanz** auf dem Reiter Rekrutieren listet deine Werbungen und Zonen, die besten zuerst: Posts, Beitritte, wie jeder Beitritt angerechnet wurde (Zonentreffer oder nach Zeit) und wie viele Posts jeder Beitritt gebraucht hat. Fahre mit der Maus über eine Zeile, um zu sehen, wer beigetreten ist. Rechtsklicke eine Werbung, um sie zu verwenden. Änderst du den Text einer Werbung, bekommt der neue Text seine eigene Wertung, so siehst du, welcher wirkt.
- Die Zonenliste zeigt auch die Beitritte jeder Zone. Sie umfasst anfangs die letzten 30 Tage (bis zu 90).

**Auto-Rekrutierung** (Zonenwerbung und die Zonentour)

- **Werbung in den Chat** (ein Knopf auf dem Reiter Rekrutieren oder eine Taste) setzt deine Werbung in den Gebietschat; drücke Enter. Diese Zone geht dann in die Abklingzeit (anfangs 15 Minuten, bis zu 4 Stunden), und wer dort zu früh postet, wird erst gefragt.
- **Tour starten:** Jedes Mal, wenn du bei deiner Werbung Enter drückst, reist du zur nächsten bereiten Zone, über ein Gildenmitglied, einen Freund oder ein Haus, das du dort besitzt, und die Werbung wartet bei deiner Ankunft. Nichts bewegt sich, bis du postest. Schlägt ein Sprung fehl, versucht es die nächste Person, dann die nächste Zone. Bist du im Kampf, wartet es, bis der Kampf vorbei ist, und reist dann.
- Der Reiter **Rekrutieren** (`/fgt recruit`) listet jede Zone als bereit oder in Abklingzeit. Rechtsklicke eine, um dorthin zu reisen, ihre Abklingzeit zu löschen oder sie aus der Tour herauszunehmen. **Zonentimer zurücksetzen** unten auf dem Reiter (oder Rechtsklick auf eine beliebige Zone) löscht nach einer Rückfrage die Abklingzeit aller Zonen auf einmal.

**Einladungen und Interessenten**

- Rechtsklicke einen Namen im Chat für **Einladen in (Gilde)**.
- **Flüster-Interessenten:** Wenn dir jemand ein Stichwort flüstert (anfangs inv, invite, join, guild), bekommst du einen [Einladen]-Link und eine Zeile auf dem Reiter Rekrutieren. Niemand wird ohne deinen Klick eingeladen, außer du hakst **Automatisch einladen** an (anfangs aus): Dann geht die Einladung sofort raus, mit einer Chatzeile, wer eingeladen wurde. Eine Einladung pro Person; erneutes Flüstern innerhalb von 10 Minuten schickt keine weitere.
- **Beitrittshinweise:** wer beigetreten ist, wie viele Plätze frei sind und eine Warnung, wenn die Gilde fast voll ist oder keinen Händler hat.

**Begrüßungen**

- Wähle eine Gilde unter **Willkommens-Einstellungen für**, hake **Neue Mitglieder in dieser Gilde begrüßen** an und schreibe ihren Willkommensgruß und ihre Willkommensnachricht. Jede Gilde hat ihre eigenen.
- Wer beitritt, während du online bist, bekommt die Begrüßung im Gildenchatfeld; drücke Enter. Wer beigetreten ist, während du offline warst, bekommt eine Willkommensnachricht, die sich zum Senden für dich öffnet (oder von selbst rausgeht, wenn du **Willkommensnachricht automatisch senden** einschaltest).
- Nachrichten, die von selbst rausgehen, warten, bis andere Addons, die die Nachrichten nutzen (etwa Writ Crafter beim Abholen von Gehilfen-Nachrichten), fertig sind, und werden bis zu 3-mal versucht, bevor du erfährst, dass eine fehlgeschlagen ist.

**Statusleiste**

- Optional: eine kleine Leiste, die du überallhin ziehen kannst, mit geposteten Zonen (zum Beispiel 5/23), der aktiven gespeicherten Werbung (anklicken, um die Werbung zu wechseln), offenen Bewerbungen und ob Flüster-Interessenten gerade lauschen. Zeige sie während der Zonentour oder immer.

## Verlosung

*Verkaufe Lose für Gold und ziehe die Gewinner. Funktioniert auch ohne Gilde, für Behausungs-, Mode- oder andere Gruppen.*  

**Einrichten**

- Öffne die Einstellungsseite **Verlosung** (oder den Knopf im Feld Verlosung der Guild Toolset-Einstellungen, `/fgtsettings`) und schalte **Verlosung einschalten** ein; lade neu, wenn du gefragt wirst.
- Wähle die Gilde der Verlosung (oder "(keine Gilde)" nur per Post) und ob **Gildenbank-Einzahlungen**, **Gold per Post** oder beides Lose kaufen.
- Liste die Preise auf, einen pro Zeile: Der erste geht an den Gewinner von Ziehung 1 und so weiter. Lege Lospreis, Gewinner, einen Gewinn pro Person, ein optionales Limit pro Person und Beginn und Ende des Verkaufs fest: **Startdatum und -zeit wählen** und **Enddatum und -zeit wählen** öffnen einen Kalender, in dem du einen Tag anklickst und die Uhrzeit einstellst.

**Durchführen**

- Klicke auf dem Reiter **Verlosung** (`/fgt raffle`) auf **Verkauf jetzt starten** (oder warte auf deine Startzeit). Der Reiter zählt bis zum Ende herunter.
- Die oberste Zeile führt eine laufende Summe: verkaufte Lose, die Zahl der Käufer und das dafür gezahlte Gold.
- **In der Gilde ankündigen** setzt die Ankündigung in das Gildenchatfeld; **Text für Discord** gibt dir Text zum Einfügen in Discord, mit einer Zeile pro Losbesitzer samt seinen Losnummern. Beide enthalten die laufenden Summen, ebenso die Gewinner-Posts.
- Jede Einzahlung oder Nachricht kauft ihren Betrag geteilt durch den Lospreis; der Rest verfällt (bei Losen zu 1.000g kaufen 5.600g 5 Lose). Reine Spenden zählen auch.
- Für Gold per Post öffne deine Nachrichten: Jede Gold-Nachricht wird einmal gezählt und im Chat ausgegeben. Öffne ihn nach Verkaufsende noch einmal.
- Gold, das dir per Post geschickt wurde, zählt für den, der es geschickt hat. Legst du dieses Gold dann in die Gildenbank, kauft deine Einzahlung dir keine Lose, bis das ganze per Post erhaltene Gold weitergegeben ist: Bei 100.000g, die dir per Post geschickt wurden, und 101.000g Einzahlung gehören 1.000g dir. Die oberste Zeile zeigt, was du weitergegeben hast und was du noch hältst.
- Losnummern ändern sich nie, sobald jemand sie hat. Neue Lose bekommen immer die nächsten Nummern nach denen aller anderen, sodass jemand, der später erneut kauft, Nummern verteilt über die Liste hält. Lose, die du von Hand entfernst, nehmen die höchsten Nummern dieser Person aus der Ziehung.
- Rechtsklicke einen Käufer und wähle **Lose hinzufügen...** oder **Lose entfernen...**, gib die Anzahl ein und bestätige; oder nimm ihn aus der Ziehung heraus. Um jemandem Lose zu geben, der keine gekauft hat (etwa einem Helfer), rechtsklicke ihn auf dem Reiter **Mitglieder** und wähle **Lose schenken**. Jede Änderung wird protokolliert.

**Die Gewinner ziehen**

- Wenn der Verkauf endet, klicke auf **Gewinner ziehen** (oder während des Verkaufs auf **Beenden und jetzt ziehen**). Jede Ziehung wählt ein zufälliges Los.
- **Endet bald** (Verlosungseinstellungen, anfangs aus): ein Pop-up einmal pro Verlosung, wenn ihr Verkauf in die letzten Stunden eintritt, die du wählst (standardmäßig 12), damit du die Gilde erinnern kannst.
- **Losbestätigungen** (Verlosungseinstellungen, anfangs aus): eine Nachricht an jeden Losbesitzer, dass seine Bestellung angekommen ist, ob per Bankeinzahlung oder per Post bezahlt, mit der Zahl seiner Lose, ihren Nummern und dem Verkaufsende. **Bestätigungen senden** oben auf dem Reiter Verlosung schreibt jedem, der noch keine Bestätigung für alle seine Lose hatte: Es fragt erst und sendet sie dann einzeln im Hintergrund (etwa eine alle 15 Sekunden, normales Porto); klicke erneut, um anzuhalten. Die Spalte Ergebnis zeigt, wer bestätigt ist. **Wenn eine Zahlung ankommt** wählt, was bei jeder neuen Zahlung passiert: nichts (du nutzt den Knopf), eine Chatzeile mit einem Link **[Bestätigung schicken]**, der die Nachricht öffnet, damit du Senden drückst, oder **Automatisch senden**. Rechtsklicke einen Käufer, um ihm eine Bestätigung zu schicken oder ihn von Hand als bestätigt zu markieren. Betreff und Text kannst du ändern.
- **Ziehungsshow** (in den Verlosungseinstellungen, anfangs aus): **Gewinner ziehen** öffnet das Showfenster wartend, noch ohne Ziehung, sodass es auf dem Bildschirm (oder im Stream) stehen kann, bis du bereit bist. **Start** zieht die Gewinner; dann zählt das Fenster herunter, lässt die Namen der Käufer durchlaufen und enthüllt jeden Gewinner mit einer Fanfare, einen nach dem anderen, mit einer Wortzeile (READY, COUNTDOWN, DRAWING, WINNER) und einem abgehakten Feld für jeden gezeigten Gewinner. **Nächster Gewinner** startet den nächsten. **Vollbild** deckt den ganzen Bildschirm fürs Streamen ab, und **Fenstermodus** holt das Fenster zurück, jederzeit, auch mitten in der Show (Verlosungseinstellungen > Ziehungsshow: im Vollbild öffnen merkt sich deine Wahl). Schließt du die Show vor Start, wird nichts gezogen. Das Berichtsfenster tritt während der Show zur Seite, damit es die Gewinner im Stream nicht verrät. **Ziehungsshow wiederholen** auf dem Reiter Verlosung spielt sie erneut ab. **Ziehungsshow proben** (Reiter Verlosung, Verlosungseinstellungen oder `/fgt raffle rehearse`) öffnet sich genauso; ihr Start wählt Schein-Gewinner, sodass du sie (und den Vollbildmodus) ausprobieren kannst, bevor du live gehst: Nichts wird gezogen, gespeichert, gepostet oder verschickt.
- **Gewinner in den Gildenchat** und **Gewinner für Discord** posten die Ergebnisse. Rechtsklicke einen Gewinner, um ihm seinen Preis zu schicken oder einen Ersatz zu ziehen, falls er ihn nicht annehmen kann.
- **Neue / andere Verlosungen > Neue Verlosung** legt die beendete Verlosung weg und öffnet die Einstellungen für die nächste.

**Mehrere Verlosungen gleichzeitig**

- **Neue / andere Verlosungen > Weitere Verlosung zum gleichzeitigen Verkauf hinzufügen** gibt dir eine weitere Verlosung mit eigenen Preisen, Lospreis, Zeiten, Ziehung und Posts. Derselbe Knopf wechselt zwischen den Verlosungen.
- Verlosungen in verschiedenen Gilden teilen sich nie Bankeinzahlungen. Zwei Verlosungen, die Einzahlungen in dieselbe Gildenbank annehmen, brauchen verschiedene Preise: Eine Einzahlung zählt für die Verlosung, deren Preis sie genau vervielfacht, also nimm ungerade Preise wie 1.001g und 1.003g (eine neue Verlosung bekommt automatisch einen).
- Zwei Verlosungen, die gleichzeitig Nachrichten annehmen, brauchen jeweils ein **Stichwort im Betreff**; eine Nachricht zählt für die Verlosung, deren Stichwort in ihrem Betreff steht.
- Alles Unklare geht an **Nicht zugeordnete Zahlungen** (im Menü Neue / andere Verlosungen). Rechtsklicke, um es für eine Verlosung zu zählen oder zu ignorieren. Eine Verlosung zieht nicht, solange etwas Nicht-Zugeordnetes zu ihr gehören könnte.

## Ereignisse

*Sieh, wer sich in Discord für ein Gildenevent angemeldet hat und wer wirklich gekommen ist, und fülle dann die leeren Plätze. Liest Posts des sesh-Bots und die eigenen Anmeldelisten deiner Gilde. Funktioniert für Prüfungen mit Limits für Tank, Heiler und DPS und für Kurse oder jedes Event ohne Limit. Ereignisse ist anfangs aus.*  

**Einschalten**

- Öffne die Einstellungsseite **Ereignisse** (oder den Knopf im Feld Ereignisse der Guild Toolset-Einstellungen, `/fgtsettings`) und hake **Ereignisse einschalten** an.
- Hake unter **Gilden für Werbung** die Gilden an, die deine Werbung für offene Plätze bekommen sollen.
- **Gruppe sammelt sich (Minuten vor Beginn)** ist der Zeitpunkt, ab dem sich deine Gruppe bildet (standardmäßig 15 Minuten vor der Startzeit). Davor bittet die Werbung um Anmeldungen. Ab dann sucht sie Ersatz.
- **Auto-Einladung** (Einladen per Code) hat einen eigenen Reiter **Auto-Einladung** direkt nach Ereignisse (der Reiter zeigt **Auto-Einladung (AN)** oder **(VOLL)**, solange sie läuft): **Einschalten** / **Ausschalten**, das Feld **Code**, **Auffüllen bis**, **Hören in** und das Entfernen von Offline-Mitgliedern, mit So funktioniert es daneben. Sie liegt in LibFury, daher zeigt Fury's Quality of Life dasselbe in einem eigenen Fenster: eine Einstellung und ein Zuhörer für beide. **Auffüllen bis** wählt, wie weit sie geht: **Dynamische Gruppe** füllt die Gruppe auf (auf die Größe eines eingefügten Events oder 12), pausiert dann (**VOLL**) und hört von selbst wieder zu, wenn ein Platz frei wird, bis du sie ausschaltest; **Gruppe des Events** (nur mit eingefügtem Event) füllt die Gruppe des Events auf und schaltet sich dann aus; **IA (2)**, **Gruppe (4)** und **Prüfung (12)** füllen die Gruppe bis zu dieser Größe auf und schalten sich dann aus. Wählst du etwas, während sie an ist, wechselt sie sofort. **Hören in** wählt die Chats, in denen der Code zählt: **Alle**, **Öffentlicher Chat** (Sagen, Rufen und jeder Gebietskanal) und jede deiner Gilden (auch deren Offizierschat); Flüstern zählt immer. Wenn du Öffentlicher Chat zum ersten Mal mit einem kurzen Code anhakst, sagt ein einmaliger Hinweis, was das bedeutet. Die Zeile **Code-Anzeige** behält beliebig viele Anzeigen: Wähle eine im Dropdown, mit **Hinzufügen**, **Bearbeiten**, **Kopieren** und **Löschen** daneben. **Kopieren** setzt die gewählte Anzeige, eine kurze Zeile, die den Leuten sagt, dass sie den Code in deinen Chat schreiben sollen, fertig zum Einfügen. Sie schaltet sich aus, wenn du die Gruppe verlässt oder auflöst, und ist beim Login oder Neuladen immer aus.
- **Offline-Mitglieder entfernen** (anfangs aus; auf dem Reiter Auto-Einladung): Solange die Auto-Einladung an oder pausiert ist und du die Gruppe leitest, wird jeder in der Gruppe, der die eingestellten Minuten (anfangs 10) offline war, aus der Gruppe entfernt, sodass der Platz für jemanden frei wird, der den Code schreibt. Eine Chatzeile sagt, wer es war und wie lange die Person offline war.
- Ändere die Texte für Flüstern, Nachricht und Gildenwerbung, wenn du willst (eine Werbung für Anmeldungen, eine für Ersatz). {name}, {event}, {time} (wie lange es bis zum Start dauert, etwa "3d 4h 30m from now", in jeder Zeitzone richtig), {date}, {need}, {cp}, {code} und {me} werden für dich ausgefüllt. {event} bekommt auch die Prüfung, die der Post nennt, etwa "Saturday Vet Training Trials (vRG)", wenn der Titel sie nicht nennt.

**Die Anmeldungen lesen**

- Markiere in Discord die Anmeldeliste (einen sesh-Post oder die eigene deiner Gilde) von ihrem Titel bis zum letzten Namen unter der letzten Rolle und drücke Strg+C.
- Klicke auf dem Reiter **Ereignisse** (`/fgt events`) auf **Anmeldungen einfügen**, klicke in das Feld, drücke Strg+V und dann **Anmeldungen lesen**. Der Chat sagt dir, wie viele Anmeldungen gelesen wurden, wann das Event in deiner Zeit beginnt und wie viele Accounts zugeordnet wurden.
- **sesh-Posts:** Das Addon liest Titel, Zeit, CP-Anforderung ("160 CP"), benötigte Addons und jeden Anmeldeabschnitt mit seinem Limit: "Tank (1 / 2)", "DPS (1 / 8)", "Standby (0)" oder "Attendees (4)". Beliebig viele Tanks oder DPS funktionieren, ebenso ein Abschnitt ohne Limit. sesh's **Waitlisted (3)** direkt unter den Namen einer Rolle ist die Warteliste dieser Rolle (angezeigt als "DPS-Warteliste"), und **Standby** ist für Leute, die jede Rolle spielen können. Beide werden weder als fehlend gezählt noch eingeladen. Sobald sich die Gruppe bildet, pingt Für Discord kopieren die Warteliste einer Rolle, der Leute fehlen, und Standby, wenn irgendeiner Rolle Leute fehlen.
- **Deine eigene Liste:** Zeile 1 ist immer der Titel. Tags haben einen Doppelpunkt: **Time:** mit ausgeschriebener Zeitzone ("Time: Sat Nov 28 1:00 PM CT", "Time: 2026-11-28 13:00 CT" oder "Time: 28.11.2026 13:00 CET"; CT, ET, PT, CET, UTC+2 und andere funktionieren, und die Sommerzeit wird berücksichtigt), **CP:** ("CP: 600") und **Duration:**. Rollen sind "Name (have / need)" mit den Namen darunter, einer pro Zeile, als @name oder "Name (@Account)". Zeilen, die das Addon nicht kennt, werden übersprungen, und Zeilen über der ersten Rolle sind die Beschreibung.
- Rollennamen, die Tank, Heal oder DPS enthalten, zählen als diese Gruppenrollen. Jeder andere Rollenname (Plar, Kite, Portal) ist deine eigene Rolle und zählt zur Gruppengröße. **Standby**, **Tentative**, **Absent** und sesh's **Fills** sind nie Rollen. Für einen Kurs oder ein Event ohne Rollen nimm eine Zeile **Attending (0 / 20)** (oder einfach "Attending" ohne Limit) mit den Namen darunter.
- **Vorlage kopieren** (im Fenster Anmeldungen einfügen) öffnet sich mit einer Seite dazu, wie Listen gelesen werden, und gibt dir dann leere Listen in diesem Aufbau zum Kopieren nach Discord, mit einer Beispielzeit in deiner eigenen Zeitzone: eine Prüfung mit eigenen Rollen (MT, OT, GH, KH, DPS und eine eigene Portal-Rolle), eine Prüfung mit Tank, Heiler und DPS, ein Verlies und ein Kurs mit Attending. Wähle eine mit **Nächster Teil**, klicke auf **Alles auswählen** und drücke Strg+C. Mische Tags und Rollen aus verschiedenen Beispielen nach Belieben. Jeder Name vor (have / need) ist eine Rolle, also benenne sie um, füge welche hinzu oder entferne sie.
- **Discord-Zeit** (im selben Fenster): Gib Datum und Uhrzeit ein ("Sat Nov 28 8:00 PM CT") und erhalte Discord-Zeitcodes zum Kopieren. Discord zeigt sie in der eigenen Zeitzone jedes Lesers, mit Countdown, und das Addon liest sie zurück, wenn du die Liste einfügst.
- **Listen anderer Gilden** werden so gut wie möglich gelesen: eine Rolle pro Zeile ("MT: @Briar", "DD @Rumple", "R Plar: @Revan (Cantgetright86)"), eine Rolle ohne Namen ist ein offener Platz, und bei einem Plan Boss für Boss, der die Rollen ohne Namen wiederholt, zählt nur der erste Satz. Hinweise zu Ausrüstung und Mechaniken werden übersprungen.
- Wenn das Event vorbei ist, klicke auf **Leeren**, um den Reiter zu leeren. Die Accounts, die du Discord-Namen zugeordnet hast, bleiben für das nächste Event erhalten.

**Wer ist da, wer fehlt**

- Jede Anmeldung erscheint als **In der Gruppe**, **In der Gruppe als (andere Rolle)**, **Online, nicht in der Gruppe** oder **Offline** (mit Dauer), dazu ihr Gildenrang, ihre Gruppenrolle und CP. CP unter der Anforderung erscheinen rot. Bei Leuten in mehreren deiner Gilden kommt der Rang aus einer Gilde, die unter Gilden für Werbung angehakt ist; fahre mit der Maus über die Zeile für die anderen.
- Leute in deiner Gruppe, die sich nicht angemeldet haben, erscheinen als **Nicht angemeldet**.
- Namen werden über den Namen den @accounts in deinen Gilden und Freunden zugeordnet (verzierte Buchstaben, Emoji und Leerzeichen werden ignoriert). Ein @name in einer Liste ist oft ein Discord-Name, daher wird er auch nachgeschlagen. "Name (@Account)" nutzt den dort geschriebenen Account, "@Revan (Cantgetright86)" versucht auch den Namen in Klammern, und wenn kein Name genau passt, aber nur ein Account einen ähnlichen Namen hat ("zephyrus" in @zephyrus_eso), wird dieser verwendet; der Tooltip der Zeile sagt das. Ist eine Zuordnung falsch oder fehlt sie, Rechtsklick auf die Zeile > **Account setzen**. **Account setzen (eintippen)** schlägt beim Tippen Namen aus deinen Gilden, Freunden, deiner Gruppe und letzten Kontakten vor; klicke einen an oder nutze die Pfeiltasten und Tab. Ein eingetippter Name wird beim Speichern geprüft und in der Schreibweise des Spiels gespeichert; wird er nicht gefunden, sagt das Addon das und schlägt ähnliche Namen vor, und **Trotzdem speichern** behält ihn wie eingetippt. Das Addon merkt ihn sich für jedes Event.
- Die Zeile oben zeigt die Anmeldungen jedes Abschnitts, wie viele davon da sind und die offenen Plätze:
- Bevor sich die Gruppe bildet: **Offene Anmeldeplätze** (zum Beispiel "1 Tank, 6 DPS"), die Plätze, für die sich niemand angemeldet hat. Jeder, der sich angemeldet hat, behält seinen Platz.
- Sobald sich die Gruppe bildet (Startzeit minus die Minuten aus den Einstellungen): **Jetzt gebraucht** (zum Beispiel "1 Tank, 1 Heiler, 7 DPS"), was deiner Gruppe fehlt, sodass Angemeldete, die nicht gekommen sind, ebenfalls als offen zählen.

**Die Fehlenden anpingen**

- Rechtsklicke eine Anmeldung für **Flüstern** (der Text wartet im Chatfeld), **Einladen** in die Gruppe oder **Post** (die Nachricht öffnet sich zum Absenden). Ist sie in einer deiner Gilden unter deinem Rang und darf dein Rang befördern oder herabstufen, hat das Menü auch **Rang setzen** (eine Zeile pro Gilde); es fragt vorher. Das Menü hat auch die anderen Einträge des Mitglieder-Reiters: **Freund hinzufügen**, **Zu Ruhmesgeschichten einladen**, **Reisen zu**, **Hauptwohnsitz besuchen**, **Bankbericht**, **Lose schenken**, und für jede deiner Gilden, in der sie ist, **Notiz bearbeiten**, **Befördern**, **Herabstufen**, **Zum Gildenmeister machen** und **Im Gildenchat willkommen heißen**, wo dein Rang es erlaubt. Jede Änderung fragt vorher.
- **Online einladen** schickt jeder Anmeldung, die online und nicht in deiner Gruppe ist (nicht Standby), eine Gruppeneinladung.
- **Für Discord kopieren** gibt dir einen fertigen Discord-Beitrag mit Überschriften, Emoji und der Startzeit in der Zeitzone jedes Lesers. Bevor die Gruppe steht, zeigt er die offenen Plätze und wer angemeldet ist; sobald sie steht, wer noch fehlt. Namen werden als Discord-Erwähnungen geschrieben (**@Name**), also pingt Discord diese Leute an. Rollen werden ebenfalls als Discord-Rollenerwähnungen geschrieben: die offenen Plätze als **@Tank**, **@Healer** und **@DPS**, und die Anmeldeliste mit den Rollennamen des Blatts (**@MT**, **@Portal**...), sodass ein Server mit Rollen dieser Namen angepingt wird. Standby, Tentative, Absent und Attending sind keine Rollen und bleiben, wie sie sind. Ein Menü lässt dich eines von beiden wählen; das zur Zeit passende steht zuerst. Ereignisse ohne Limit (nur Teilnehmer) sagen immer, dass noch Platz ist.

**Die leeren Plätze füllen**

- Mit **Auto-Einladung** an bekommt jeder, der deinen Einladungscode in einem Chat tippt, in dem du mithörst, oder ihn dir zuflüstert, eine Gruppeneinladung (in den Chats, die unter Hören in auf dem Reiter Auto-Einladung angekreuzt sind). Ohne eingefügtes Ereignis geht das jederzeit, bis zur vollen Gruppe. Mit eingefügtem Ereignis und **Die Gruppe des Ereignisses** unter Auffüllen bis startet es, sobald du es einschaltest, auch bevor die Gruppe steht (bis 2 Stunden nach der Startzeit), und stoppt bei der Gruppengröße des Ereignisses. Die Ersatz-Anzeige nennt den Leuten den Code; solange Einladen per Code aus ist, lässt die Anzeige den Code weg. Niemand wird eingeladen, wenn die Gruppe voll ist, wenn du nicht Gruppenanführer bist oder, mit Die Gruppe des Ereignisses, wenn seine CP (wie die Gilde sie zeigt) unter der Anforderung des Beitrags liegen; stattdessen bekommst du eine Chatzeile mit dem Grund.
- **Leute finden** unten auf dem Reiter Ereignisse enthält die Wege, Plätze zu füllen: **In Gilden werben** und **Für Discord kopieren** (jedes mit eigenem kurzem Menü) und **Gruppengesuch**.
- **Für ESO Logs kopieren** (ein eigener Knopf unten auf dem Reiter Ereignisse) gibt dir eine Zeile zum Einfügen in das Beschreibungsfeld der Archon-App, wenn du ein Log hochlädst, in der Form `vLC Friday Fun Run with nUber`: die Prüfung, der Ereignistitel und die Gilde. Die Prüfung ist die, in der du beim Kopieren bist (Veteran oder normal), sonst die, die das Anmeldeblatt nennt. Die Gilde ist die erste für Werben angekreuzte Gilde in den Ereignis-Einstellungen (weggelassen, wenn der Titel sie schon nennt).
- **In Gilden werben** setzt nacheinander eine Anzeige ins Chatfeld jeder angekreuzten Gilde. Drücke für jede Enter. Wähle die Art im Menü: **Um Anmeldungen bitten** (vor dem Ereignis, für die Plätze, für die sich niemand angemeldet hat) oder **Ersatz suchen, jetzt dazukommen** (sobald die Gruppe steht, für Nichterschienene und leere Plätze). Das zur Zeit passende steht zuerst.
- **Gruppensuche** zeigt ein Gesuch zum Prüfen: Die erste Zeile ist sein Titel (der Name des Ereignisses, gekürzt auf das Limit der Gruppensuche von 5 Wörtern, nur Buchstaben und Leerzeichen), der Rest die Beschreibung des Blatts. Es entnimmt die Prüfung dem Beitrag ("Sunspire", "vSS") und trägt sie als Veteran ein, außer der Beitrag sagt normal (oder "nSS"), und stellt deine Schwierigkeit passend um, den Spielstil (Lehrreich, wenn der Beitrag trainer oder training sagt, Speedrun für einen Zerg- oder Loot-Lauf, sonst Standard), Sprachchat erforderlich mit VOICE REQUIRED in der Beschreibung (und im Titel, wenn das Spiel es annimmt), wenn der Beitrag learn sagt, setzt das CP-Minimum und setzt die Rollen der Gruppe auf die Anmeldelimits (2 Tanks, 2 Heiler, 8 DPS für eine Prüfung, wenn der Beitrag nichts sagt). Bearbeite es, dann drücke **Gesuch erstellen**. Bewerber nimmst du im Gruppensuche-Fenster des Spiels an.

**Wöchentliche Event-Nachricht**

- Öffne den Reiter **Kommunikation** und klicke unter den Reitern auf **Gildennachricht**.
- Markiere auf der sesh-Kalenderseite von der ersten Tageszahl bis zum letzten Event, kopiere (Strg+C) und füge es in das Feld links ein (Strg+V). Die Nachricht rechts wird sofort geschrieben. Jede Tageszahl, jeder Eventname und jede Uhrzeit wird gelesen ("8pm" wird zu "8 PM"). Der Monat ist nicht in der Kopie, daher wird die erste Tageszahl als das Datum mit dieser Zahl genommen, das heute am nächsten liegt.
- **Zeigen: Nächste 7 Tage** (der Standard) behält nur die Events von heute bis zum selben Tag nächste Woche, sodass das Einfügen eines ganzen Monats trotzdem eine Woche ergibt. **Alles Eingefügte** behält sie alle.
- Die Nachricht rechts wird aus der **Nachrichtenvorlage** der Gilde geschrieben und lässt sich von Hand ändern. Der Zähler zeigt, wie viele der 700 Zeichen einer Gildennachricht belegt sind (Farbcodes und das Symbol zählen mit). **Vorschau** zeigt sie mit ihren Farben und ihrem Symbol so, wie das Spiel sie zeigt, mit Senden..., um zum Senden weiterzugehen. Ist die Nachricht länger als 700 Zeichen, wird sie passend gemacht: Zuerst fallen die Tage ohne Events weg, dann die Farben der Tagesüberschriften, dann das Symbol. Deine Events und Notizen werden nie gekürzt, und die Zeile unter der Nachricht sagt, was weggelassen wurde.
- **Vorlage bearbeiten** (für jede Gilde): **Betreff** ({dates} wird zu den Daten der Woche, etwa Dec 16-19), **Zeitzone**, **Letzte Zeilen** (abgedunkelt), **Discord-Einladung** ({invite} in den letzten Zeilen; eine Zeile mit {invite} wird weggelassen, solange sie leer ist), **Überschriftzeile** ({guild} wird zum Namen der Gilde), **Aussehen** (Nach Tag: eine Kopfzeile [Wednesday, Dec 16] pro Tag mit seinen Events darunter; Banner-Tage: Kopfzeilen == WEDNESDAY, DEC 16 ==; Agenda: der Name des Tages mit seinen Events eingerückt darunter; Uhrzeit zuerst: 8 PM  -  Wed Dec 16  -  Event; Kompakt: eine Zeile pro Tag, die Events mit / verbunden; Eine Zeile pro Ereignis: "Wed Dec 16, 8 PM Central - Wednesday Training Trial". Alle außer dem letzten nennen die Zeitzone einmal, am Ende. **Leere Tage**: überspringen oder mit "Keine Ereignisse" zeigen, damit die Nachricht die ganze Woche abdeckt), **Farben** (eine Überschriftfarbe für die Überschrift, die Tageskopfzeilen und den Betreff und eine Notizfarbe für die Bezeichnungen der Notizen oben: Fury-Violett, Gold, Himmelblau, Grün, Blaugrün, Rot, Orange, Rosa, Weiß, Silber oder keine) und **Symbol** (Kalender, Gilden, Wappen, Errungenschaft, Champion-Stern, Nachricht, Behausung, Tank-Schild, ein Allianzbanner oder keins, in Klein, Mittel oder Groß).
- **Notizen oben** (linke Seite, nur diese Woche): Zeilen wie "Special: Holiday screenshot hunt (see Discord)" stehen oben in der Nachricht, das Wort vor dem Doppelpunkt farbig. Sie werden nicht in der Vorlage gespeichert, und Leeren leert sie.
- **Gilde** und **Ränge** wählen, wer sie bekommt: alle Ränge oder nur die angehakten. Nur Ränge mit der Spielberechtigung **Gildennachricht verwalten** können senden; Gilden, in denen deiner das nicht darf, sind abgedunkelt.
- **Gildennachricht senden** fragt erst und sendet dann eine Gildennachricht über die Gildennachrichten des Spiels. Die letzte Wochennachricht, die das Toolset in dieser Gilde gesendet hat, wird vorher gelöscht, sodass es immer nur eine gibt. Nachrichten, die du selbst geschrieben hast, werden nie angerührt. Eine Gilde kann 5 Gildennachrichten gleichzeitig haben, und jede hält 14 Tage.
- **Erinnerung** (für jede Gilde, anfangs Aus): **Jede Woche** an einem Tag oder **Jeden Monat** an einem Datum (1. bis 28. oder Letzter Tag), zu einer Uhrzeit nach deiner eigenen Uhr. Wenn sie fällig ist, bietet ein kleines Pop-up **Öffnen**, **Später heute** (fragt in 2 Stunden erneut) und **Diesmal überspringen**. Warst du da nicht eingeloggt, erscheint sie bei deinem nächsten Login. Das Senden der Nachricht zählt als erledigt. Sie sendet nie etwas von selbst.

## Kalender

Der sesh-Kalender deiner Gilde im Guild Toolset: ein Monatsraster wie bei sesh, jedes Ereignis nach Art gefärbt (Prüfung, Verlies, PvP, Geselliges). Überfahre ein Ereignis für einen schnellen Blick, klicke es für die Details rechts.

**Video:** Sieh, wie Kalender, sesh und der Reiter Ereignisse zusammenarbeiten. [Auf YouTube ansehen](https://www.youtube.com/watch?v=VsZIev_NruY) (Englisch).

- **Ansicht:** Monat oder Liste. **Zeigen:** Alle oder eine Art. **Gilde:** der Kalender welcher Gilde.
- **Ereignisdetails:** In Ereignisse öffnen (liest die Anmeldungen), Im Gildenchat posten, Für Discord kopieren (Zeiten in der Zeitzone jedes Lesers), Angemeldete einladen.
- **Heute Abend im Chat:** setzt „Tonight: ...“ in deine Gildenchat-Zeile. Du drückst Enter.
- **Nachricht des Tages ändern...:** schreibt nach Rückfrage die kommenden Ereignisse in die Nachricht des Tages der Gilde. Nur der Block, den Guild Toolset geschrieben hat, wird ersetzt; der Rest der Nachricht bleibt.
- **Wöchentliche Gildennachricht:** füllt Kommunikation > Gildennachricht > Wöchentliche Ereignisse aus dem Kalender.
- **Kalender einfügen:** geht weiterhin ohne den Helfer: Kopiere den Kalender der sesh-Website und füge ihn ein.

### Kalender-Helfer

Addons können nicht ins Internet, also liest ein kleiner Windows-Helfer sesh für Guild Toolset. Richte ihn einmal ein:

1. Tippe in Discord `/link` in irgendeinem Kanal des Servers deiner Gilde. Sesh antwortet mit deinem Kalender-Link. Halte ihn privat.
2. Im Spiel: Reiter Kalender > **Sesh-Link...**, füge den Link ein und sag Ja zum Neuladen.
3. Hol dir [Fury's Tools](https://toolset.furyous.me/windows-tools/), ein kostenloses Windows-Programm für alle Fury-Addons. Schalte darin **Guild Toolset Calendar Helper** ein und öffne ihn. **Read now** liest sesh einmal. **Run by itself** liest es alle 15 Minuten, ohne Fenster.

**Anmeldungen (optional):** Klicke im Helfer auf **Sign in to sesh**: Ein kleines sesh-Fenster öffnet sich, du meldest dich mit Discord an und klickst deinen Server, und von da an kommen die Anmeldungen jedes Ereignisses mit, sodass **In Ereignisse öffnen** das Blatt füllt. Die Anmeldung hält 7 Tage; der Helfer erinnert dich, bevor sie abläuft.

Das Spiel übernimmt neue Ereignisse bei deinem nächsten Login oder `/reloadui`. Jeder PC hält seine eigene Kopie, also können mehrere Offiziere ihn laufen lassen.

## Fragen

**Wirft es Leute von selbst raus, schließt sie aus oder lädt sie ein?**  
Nichts passiert, solange du es nicht einschaltest. Auto-Degradierung ist das Einzige, was Ränge ändert. Rauswerfen, Ausschließen und Gruppengesuche brauchen immer deinen Klick, und bei Rauswürfen und Ausschlüssen wird um Bestätigung gebeten. Ein paar andere Dinge können von selbst laufen, jedes mit eigenem Schalter, der aus beginnt: jemanden einladen, der deinen Event-Einladungscode schreibt, und Gruppenmitglieder entfernen, die offline sind (Reiter Auto-Einladung), jemanden einladen, der ein Rekrutierungsstichwort flüstert (Automatisch einladen unter Rekrutierung), die Willkommensnachricht senden, die Degradierungsnachricht nach einer Auto-Degradierung senden, Hopper auf die Beobachtungsliste setzen und Losbestätigungen verschicken, wenn eine Zahlung eingeht.  

**Ich habe es gerade installiert und schon einen Haufen Alarme. Hat es etwas getan?**  
Nein. Beim ersten Mal schaut es 30 Tage zurück, damit du ältere Entnahmen prüfen kannst. Deswegen wird gegen niemanden etwas unternommen.  

**Warum setzt Verwarnen den Text in mein Chatfeld, statt ihn zu senden?**  
Addons können keine Chatnachrichten senden. Drücke Enter, um ihn zu senden. Nachrichten öffnen sich ausgefüllt, und du drückst Senden.  

**Meine Bankiers werden ständig markiert.**  
Hake ihren Rang unter **Diese Ränge ignorieren** an oder trage ihren @name unter **Diese @Namen ignorieren** in den Regeln dieser Gilde ein (Seite Gildenregeln) und gib dann `/fgt reset` ein.  

**Ich sehe für meine Gilde keinen Abschnitt Regeln für.**  
Hake sie unter Gilden für Alarme in den Guild Toolset-Einstellungen an (oder in der Anleitung Hier starten) und lade neu. Die Abschnitte Regeln für stehen auf der Seite Gildenregeln.  

**Warum sagt Bankplatz "noch nicht gezählt"?**  
Das Spiel zeigt nur, wie voll eine Gildenbank ist, solange sie offen ist. Öffne jede Gildenbank einmal.  

**Muss ich online sein, damit es funktioniert?**  
Addons laufen nur, solange du eingeloggt bist. Alles, was während deiner Abwesenheit passiert ist, wird bei deinem nächsten Login nachgeholt.  

**Kann mein Rang die Menüs benutzen?**  
Die Menüs tun, was das Spiel deinem Rang erlaubt. Darf dein Rang in dieser Gilde nicht degradieren, rauswerfen oder einladen, lässt das Spiel es nicht zu.  

## Mehr von Fury

- [Fury's Account Sync](https://www.esoui.com/downloads/info5106.html): Bringe deine anderen Konten auf diesem PC auf den Stand deines Hauptkontos: Einstellungen, Tastenbelegung, Addon-Einstellungen und Builds.
- [Fury's Addon Test Bench](https://www.esoui.com/downloads/info5329-FurysAddonTestBench.html) (Alpha): für Addon-Autoren und Neugierige: welches Addon Fehler wirft und welches Zeit kostet.
- [Fury's Armory Toolset](https://www.esoui.com/downloads/info5236-FurysArmory.html): mehr Builds, als die Waffenkammer Plätze hat: unbegrenzt viele Variationen von Fähigkeiten, Leisten, Attributen, Ausrüstung und Championpunkten, geladen mit einer Schritt-für-Schritt-Checkliste.
- [Fury's Character Toolset](https://www.esoui.com/downloads/info5078.html): jeder Charakter auf einer Tafel: Fertigkeitslinien, Handwerk, Forschung, tägliche Schriebe, Geldbeutel und Ausrüstung.
- [Fury's Command Center](https://www.esoui.com/downloads/info5131.html): eine kleine Leiste mit Live-Zahlen aus all deinen Fury-Addons (Bewerbungen, Bankalarme, Schriebe, Taschenplatz und mehr) und ein Fenster mit einer Karte für jedes.
- [Fury's DPS Toolset](https://www.esoui.com/downloads/info5271-FurysDPSToolset.html) (Beta): für Schadensausteiler: eine Rotationsleiste, die deine nächste Fähigkeit zeigt, eine Wiedergabe deiner Rotation nach jedem Kampf und zwei Blätter, die sagen, was zuerst zu verbessern ist.
- [Fury's Healer Toolset](https://www.esoui.com/downloads/info5265.html) (Beta): für Heiler: Gruppenbuffs auf einen Blick, Alarme für das, was die Gruppe braucht, und eine Auswertung jedes Kampfes und jedes Todes.
- [Fury's Inventory Toolset](https://www.esoui.com/downloads/info5099.html): jeder Gegenstand, den du besitzt, in einer Liste, über alle deine Charaktere, die Bank und deine Häuser, mit Export nach Excel.
- [Fury's Quality of Life](https://www.esoui.com/downloads/info5115.html): ein Addon voller kleiner Helfer: Arbeiten, die dir abgenommen werden, Alarme zur rechten Zeit, weniger Pop-ups, eigene Leisten und Fenster und ein Chat mit Gedächtnis.
- [Fury's Tank Toolset](https://www.esoui.com/downloads/info5134-FurysTankTools.html): für Tanks: eine Warnung, wenn dein Ziel nicht verspottet ist, eine Spottliste mit Timern, eine Anzeige, deine Schadensminderung gegenüber den Obergrenzen und eine vollständige Auswertung jedes gespeicherten Kampfes.

Alle kostenlos hier auf ESOUI und in Minion.  

## Fehler, Ideen und Quellcode

Fehlerberichte und Ideen sind in den Kommentaren willkommen.  
Quellcode: [GitHub](https://github.com/AlbertHoffpauir/FurysGuildToolset)

<!-- md-only -->
## Danksagungen

- Die Gildenaufzeichnungen werden über **LibHistoire** von sirinsidiator gelesen (Artistic License 2.0).
- Die Einstellungsseiten nutzen **LibAddonMenu-2.0** von Seerah und sirinsidiator.
- Die Rechtsklick-Menüs nutzen **LibCustomMenu** von votan.
- Details zur Spiel-API aus dem ESOUI-Wiki und dem ESO-UI-Quellcode von ZeniMax.
- Danke an Dack für das Code-Review-Feedback dazu, wie die Gildenaufzeichnungen gelesen werden sollten.
- Die Zonentour (Reiter Rekrutieren) beruht auf der Idee von **AutoRecruit** von peniku8 und SirNightstorm. Der Code ist mein eigener; danke für die Idee.
- Das Neustapeln der Gildenbank beruht auf der Idee von **Roomba** von Masteroshi430, Wobin, CrazyDutchGuy, Ayantir und silvereyes. Der Code ist mein eigener; danke für die Idee.
- Meine Nachrichten begann als mein eigenes, separates Addon „Fury's Guild Crier“ und ist jetzt Teil dieses Toolsets.
- Lizenz: frei zu nutzen und weiterzugeben für nichtkommerzielle Zwecke unter der **PolyForm Noncommercial License 1.0.0** (die Datei LICENSE auf GitHub). Für den Verkauf oder jede andere kommerzielle Nutzung brauchst du eine separate Lizenz von mir: schick mir eine private Nachricht auf ESOUI.
<!-- /md-only -->

## Lizenz

Frei nutzbar und weitergebbar für nichtkommerzielle Zwecke unter der **PolyForm Noncommercial License 1.0.0** (die Datei LICENSE auf GitHub). Verkauf oder jede andere kommerzielle Nutzung erfordert eine separate Lizenz von mir: Schick mir eine private Nachricht auf ESOUI.

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
