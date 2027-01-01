![Fury's Guild Toolset](docs/images/banner.png)

# Fury's Guild Toolset

[English](README.md) | [Deutsch](README.de.md) | **Français** | [Español](README.es.md) | [Русский](README.ru.md) | [日本語](README.jp.md) | [简体中文](README.zh.md)

**Site web :** guides, vidéos et nouveautés. [toolset.furyous.me](https://toolset.furyous.me/addons/guild.html) (en anglais)

*Traduction automatique du README anglais. En cas de différence, l'original anglais fait foi. L'addon affiche ses textes dans la langue de votre client de jeu.*

*Ceci est le guide complet. La [page ESOUI](https://www.esoui.com/downloads/info5063.html) en donne la version courte. Téléchargez-le là-bas ou dans Minion.*

**À propos de l'IA :** le code de cet addon a été écrit avec l'aide d'un assistant de programmation IA (Claude d'Anthropic), à partir de mes conceptions et de mes instructions. Je teste chaque version en jeu dans mes propres guildes avant sa sortie, et je la maintiens. Signalez tout problème dans les commentaires.  

*Banque, liste des membres, marchand, recrutement, tombolas et événements. Une fenêtre, vos règles.*

**Tutoriel vidéo :** nouveau dans la boîte à outils ? Voyez comment tout fonctionne dans ma vidéo. [La regarder sur YouTube](https://www.youtube.com/live/Mu5XLmR2MXA) (en anglais).  

**Conçu pour les chefs et les officiers qui font tourner une guilde.** Il surveille vos banques de guilde, vos listes de membres, votre marchand et votre boutique de guilde, vous prévient quand quelque chose demande votre attention, et vous laisse vous en occuper en un ou deux clics. Il vous aide aussi à faire de la publicité, recruter, accueillir les nouveaux membres, organiser des tombolas et remplir vos événements de guilde à partir des inscriptions Discord (sesh ou n'importe quelle feuille d'inscription).  

### Vos cinq premières minutes

1. Installez l'addon et les cinq bibliothèques (voir **Ce qu'il vous faut** plus bas), puis lancez le jeu.
2. Tapez `/fgt` dans le chat et appuyez sur Entrée. La fenêtre du rapport s'ouvre.
3. La première fois, le guide **Commencer ici** s'ouvre aussi. Suivez-le. Chaque étape contient les vrais interrupteurs.
4. Dans le guide, cochez les guildes dont vous vous occupez, puis activez ce que vous voulez.
5. Si la dernière étape indique que quelque chose attend un rechargement, cliquez sur **Recharger pour appliquer**.

### Configuration guidée : Commencer ici

Commencer ici est un petit guide avec les vrais interrupteurs de l'addon. Ce que vous réglez dans le guide est vraiment réglé. Il a 7 étapes et prend environ 2 minutes.

- Il s'ouvre tout seul la première fois que vous ouvrez la fenêtre du rapport.
- **Retour**, **Suivant** et **Passer** sont en bas. **Passer** ferme le guide pour de bon, le X seulement pour l'instant. Cliquez sur un point pour aller à une étape.
- Rien ne s'active tout seul. Certains interrupteurs portent la mention **(conseillé)** comme bonne première configuration pour un officier, mais chacun reste désactivé tant que vous ne cliquez pas dessus.
- La première et la dernière étape ont un bouton pour la vidéo d'introduction.
- La dernière étape montre ce qui est activé et ce qui ne l'est pas.
- Vous le voulez à nouveau ? Cliquez sur **Commencer ici** à côté du titre de la fenêtre, ou tapez `/fgt start`.

Les 7 étapes :

1. **Bienvenue dans Fury's Guild Toolset** : Diriger une guilde, c'est beaucoup de travail. Guild Toolset surveille vos guildes à votre place.
2. **Choisissez vos guildes** : Cochez les guildes que vous aidez à diriger. Les alertes viennent seulement des guildes cochées.
3. **Protégez la banque de guilde** : Voyez qui prend trop dans la banque et qui rejoint la guilde juste pour la vider.
4. **Connaissez vos membres** : Trouvez les membres qu'on ne voit plus. Félicitez ceux qui restent.
5. **Faites grandir votre guilde** : Trois aides pour une guilde bien occupée. Activez seulement celles que vous utilisez.
6. **Petits plus pratiques** : De petites aides qui font gagner du temps. À prendre ou à laisser.
7. **C'est prêt** : Bravo. Voici ce que vous avez activé.

Rien ne se passe tant que vous ne l'activez pas. La rétrogradation auto est la seule chose qui change les rangs.

### Sortez vos données du jeu

ESO garde les registres de votre guilde enfermés dans le jeu. Ici, chaque onglet a un bouton **Exporter / copier** : les effectifs, les membres inactifs, les alertes de banque, les sauteurs de banque, la liste de surveillance, l'historique de la banque et des membres, les semaines du marchand et les ventes des membres sortent tous en texte à coller directement dans Excel, Google Sheets ou Discord.

- **Tout démarre désactivé.**  Rien ne tourne, n'alerte, ne journalise ni n'envoie de courrier tant que vous ne l'activez pas : vous activez seulement ce que vous voulez. Une mise à jour garde vos paramètres tels quels.
- **Vous gardez le contrôle.**  Rien n'est fait à un membre sans votre clic, sauf si vous activez vous-même la rétrogradation auto ou les invitations automatiques. Il ne chasse jamais personne et ne publie jamais dans le chat de lui-même : le texte du chat attend dans la zone de chat que vous appuyiez sur Entrée, et les courriers s'ouvrent en attendant votre envoi, sauf si vous réglez ce courrier pour qu'il parte automatiquement.
- **Léger pour le serveur.**  L'historique de guilde passe par **LibHistoire**, comme le demande la communauté des addons d'ESO. Pas d'interrogation répétée. Il ne lit l'historique que dans les guildes que vous cochez, donc LibHistoire a moins à télécharger.

### Ce qu'il vous faut

Il vous faut cinq petites bibliothèques. Elles sont gratuites, et l'addon ne se charge pas sans elles. Cherchez chacune dans Minion et installez-la.

- **LibHistoire** (AddOn version 1112 ou plus récente), de sirinsidiator. Elle télécharge l'historique de guilde.
- [LibAddonMenu-2.0](https://www.esoui.com/downloads/info7-LibAddonMenu.html) (version 43 ou plus récente). Elle crée les pages de paramètres.
- [LibFury](https://www.esoui.com/downloads/info5161-LibFury.html) (2026.12.29.08 ou plus récente). Elle contient l'apparence, les fenêtres contextuelles et les fenêtres de réglages que partagent tous les addons Fury.
- [LibCustomMenu](https://www.esoui.com/downloads/info1146-LibCustomMenu.html) (7.3.0 ou plus récente), de votan. Elle crée les menus du clic droit.
- [LibAsync](https://www.esoui.com/downloads/info2125-LibAsync.html) (3.1.6 ou plus récente), de votan, Sharlikran et Dack. Elle étale le travail de l'addon pour que votre jeu reste fluide.

L'addon est conçu pour le clavier et la souris. Il n'est ni conçu ni testé pour le mode manette.

**Facultatif :** [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) affiche les compteurs de cet addon sur sa barre et une carte dans sa fenêtre (candidatures, alertes de banque, avertissements ou rétrogradations à faire, membres inactifs, joueurs surveillés, la tombola, les anniversaires et les ventes du marchand). Avec sa boîte de réception activée, les alertes de cet addon y laissent aussi une ligne, pour que vous puissiez rattraper ce qui s'est passé pendant votre absence.

## En un coup d'œil

*Chaque partie a son propre onglet dans la fenêtre du rapport et sa propre section plus bas.*  

- **Alertes de banque :** repérez les membres qui prennent plus que vos règles ne le permettent. Avertissez-les, rétrogradez-les ou retirez-les depuis un seul menu. Une pile remise entière ne compte pas. La rétrogradation automatique, si vous l'activez pour une guilde, rétrograde à votre limite et vérifie que le jeu a bien changé le rang.
- **Membres et Inactifs :** toute votre liste de membres avec tout ce que montre celle du jeu, plus le temps dans la guilde et le temps au rang, et tous ceux qui sont partis trop longtemps pour leur rang. Un bouton Ajouter un membre. Les membres retirés gardent leur ancien rang sur une liste, et ceux qui reviennent ressortent pour que vous puissiez le leur rendre. Une promotion peut envoyer vos règles de banque au membre par courrier, si vous l'activez.
- **Anniversaires des membres :** à 30, 90 ou 365 jours dans la guilde (votre propre liste, réglée pour chaque guilde), des félicitations attendent votre Entrée dans la discussion de guilde.
- **Méchants :** les gens qui rejoignent, vident la banque et partent, votre liste de surveillance sur toutes vos guildes, et les listes noires de vos guildes.
- **Rapport de banque :** après un vol à la banque, tout ce qu'un membre a pris et remis, avec ses dates d'arrivée et de départ, prêt à copier.
- **Historique :** l'historique de guilde du jeu pour toutes vos guildes cochées à la fois, avec recherche, dates, et ce qui a été pris et ce qui est revenu.
- **Place en banque, regroupement et bric-à-brac :** une alerte quand une banque est presque pleine, un bouton qui réunit les piles partielles, et un bouton qui vide le bric-à-brac que vous avez marqué.
- **Guilde :** les écrans de guilde du jeu dans un seul onglet : message du jour, À propos, votre annonce dans la Recherche de guilde, et les rangs et permissions.
- **Marchand :** les résultats hebdomadaires du marchand, ce que chaque marchand a vraiment coûté et ce que chaque membre a vendu. Les enchères sont votre propre liste de marchands et de montants, avec une touche pour passer au suivant et une vérification que vos offres sont bien parties.
- **Communications :** Messages enregistrés (un menu de messages tout prêts pour la guilde, la zone et les chuchotements) avec chaque message modifié directement sur la page, et Courrier de guilde : voyez les courriers en cours, modifiez-les ou supprimez-les, écrivez-en un nouveau, ou envoyez les événements de la semaine avec un rappel.
- **Recrutement :** jusqu'à cinq annonces de zone enregistrées, une tournée des zones, un tableau des zones et annonces qui amènent des membres, un journal de chaque candidature avec acceptation en un clic, des invitations depuis les chuchotements, et des messages de bienvenue pour les nouveaux membres.
- **Tombola :** des tickets achetés par dépôts en banque ou or envoyé par courrier (ou offerts), des numéros qui ne bougent jamais, un tirage au sort avec spectacle à l'écran, et les gagnants prêts à publier.
- **Événements :** lisez les inscriptions Discord (sesh ou n'importe quelle feuille), voyez qui est venu, remplissez les places vides, annoncez le groupe dans la Recherche de groupe, et copiez la composition pour ESO Logs.
- **Calendrier :** votre calendrier sesh en grille mensuelle avec détails au survol et au clic, Ce soir dans la discussion de guilde, Copier pour Discord, le Message du jour et le courrier de guilde hebdomadaire à partir de lui. L'assistant de calendrier de [Fury's Tools](https://toolset.furyous.me/windows-tools/), un programme Windows gratuit, lit sesh toutes les 15 minutes ; le collage marche toujours sans lui.
- **Command Center :** facultatif : [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) affiche les compteurs de cet addon sur son bandeau et une carte dans sa fenêtre.

## Pour commencer

1. Installez les cinq bibliothèques (voir **Ce qu'il vous faut** plus haut). L'addon ne se charge pas sans elles.
2. Connectez-vous et tapez `/fgt`. La première fois, le guide **Commencer ici** s'ouvre avec la fenêtre. Plus tard : cliquez sur **Commencer ici** à côté du titre de la fenêtre, ou tapez `/fgt start`.
3. Dans le guide, cochez les guildes dont vous vous occupez. Les alertes de banque, de sauteurs, d'inactivité et d'espace en banque n'ont lieu que dans celles-ci.
4. Activez les fonctions que vous voulez, quelques-unes à la fois. Posez la souris sur l'une d'elles pour voir ce qu'elle fait.
5. Dans les étapes **Repérer les vols en banque** et **Qui ne vient plus**, choisissez une guilde et réglez ses bases : les niveaux d'avertissement et de rétrogradation de banque, et les jours hors ligne pour chaque rang. Toutes les règles de chaque guilde sont sur la page de paramètres Règles de guilde. **Copier les règles de** donne en un clic à une guilde les mêmes règles qu'une autre.
6. Configurez LibHistoire pour qu'elle ne télécharge que l'historique dont vous vous servez (voir **Configurer LibHistoire** plus bas). La dernière étape du guide renvoie ici.
7. À la fin, si quelque chose attend un rechargement, cliquez sur **Recharger pour appliquer** (il demande d'abord). Fermer les paramètres de Guild Toolset avec un tel changement en attente demande aussi.
8. Chaque fonction a son propre onglet. Un onglet qui n'a encore rien à lister explique à quoi il sert, et son bouton **Configurer** ouvre les paramètres de cette fonction.

Chaque choix du guide se trouve aussi dans les paramètres de Guild Toolset (`/fgtsettings`), avec tous les détails.

## Configurer LibHistoire

**LibHistoire** (de sirinsidiator) télécharge l'historique de guilde pour chaque addon qui l'utilise. Par défaut, elle télécharge chaque guilde et chaque catégorie qu'un addon lit, et chaque requête au serveur peut prendre des minutes. Dites-lui de ne télécharger que ce dont vous vous servez, et l'historique qui compte pour vous reste à jour bien plus vite. C'est recommandé, pas obligatoire.  

1. Ouvrez la fenêtre de guilde du jeu (**G**) et son **Historique**. La fenêtre d'état de LibHistoire s'ouvre à côté : vos guildes en haut, les catégories d'historique de la guilde choisie en dessous.
2. Cliquez sur une guilde dans la fenêtre de LibHistoire, puis sur l'icône d'engrenage au bout à droite de la ligne d'une catégorie, puis sur **Request Mode**. **Automatic** : elle télécharge pendant qu'un addon lit cette catégorie. **Force off** : elle ne télécharge jamais. **Force on** : elle télécharge toujours, même si aucun addon ne la lit (inutile pour cette boîte à outils).
3. Dans les guildes dont vous vous occupez (celles que vous avez cochées dans le guide Commencer ici), laissez **Effectifs**, **Objets de banque**, **Or de banque** et **Marchand** sur **Automatic**. La boîte à outils lit ces quatre-là : Effectifs pour Membres et Inactifs, les dates d'arrivée, l'accueil, les sauteurs de banque et les anniversaires des membres ; Objets de banque et Or de banque pour les alertes de banque, la rétrogradation auto et le journal d'historique ; Or de banque pour la tombola ; Marchand pour les onglets Marchand et Ventes des membres.
4. Réglez **Déblocages**, **Personnalisation** et **Guerre d'alliance** sur **Force off**. La boîte à outils ne les lit que quand vous choisissez cette catégorie dans l'onglet Historique (la liste **Toutes** les laisse de côté), et avec Force off ces vues montrent ce que LibHistoire a déjà enregistré.
5. Dans les guildes dont vous ne vous occupez pas, réglez chaque catégorie sur **Force off**, sauf si un autre de vos addons en a besoin (un addon qui suit les prix peut lire **Marchand** dans vos guildes de commerce). La boîte à outils ne lit aucun historique dans une guilde que vous n'avez pas cochée, elle ne le demande donc jamais à LibHistoire.
6. LibHistoire enregistre ces choix **pour chaque compte**. Faites-le une fois sur chaque compte avec lequel vous jouez.
7. **Rattrapage :** les catégories sur Automatic se rattrapent toutes seules après une absence (après une longue pause, cela peut prendre un moment ; la fenêtre de LibHistoire montre où elle en est). Une catégorie sur **Force off** ne reçoit pas de nouvel historique ; un œil barré à côté de son nom dans la fenêtre de LibHistoire l'indique. Remettez-la sur **Automatic** quand vous la voulez à nouveau, et elle se rattrape toute seule.

## S'y retrouver

**La fenêtre du rapport**

- Les onglets sont groupés par tâche : la rangée du haut concerne la guilde, vos membres et votre marchand (Guilde, Membres, Inactifs, Recruter, Événements, Tombola, Marchand), la rangée du bas la banque et les communications (Banque, Méchants, Historique, Communications).
- Un onglet dont la fonction est désactivée a un nom grisé. Ouvrez-le pour voir ce qu'il fait et un bouton **Configurer** qui ouvre les paramètres de cette fonction.
- **Faites un clic droit sur n'importe quelle ligne** pour voir ce que vous pouvez en faire : chuchoter, envoyer un courrier, définir le rang, chasser, écarter et plus. La ligne en haut de chaque onglet vous le rappelle.
- Dans chaque onglet, le menu du clic droit d'un membre se termine par **Chasser** et **Chasser et liste noire** quand il est dans votre guilde, que vous avez le droit de retirer des membres et que son rang est inférieur au vôtre. Si ce n'est pas un membre, vous avez **Liste noire dans (guilde)** pour chaque guilde dont vous pouvez modifier la liste noire. Les deux demandent d'abord. S'il est dans plusieurs de vos guildes, chaque guilde a sa propre ligne.
- Pour copier le @nom de quelqu'un, faites un clic droit sur sa ligne > **Copier @nom**. Le nom s'affiche sélectionné dans une petite fenêtre ; appuyez sur Ctrl+C.
- Clic droit sur la ligne d'un membre > **Voyager vers @nom** vous amène jusqu'à lui (comme Voyager vers le joueur du jeu), et **Visiter @nom (résidence principale)** vous emmène dans sa maison principale. Survolez une option de menu pour voir ce qu'elle fait.
- **Survolez** n'importe quel bouton, onglet, en-tête de colonne ou ligne pour une courte infobulle ou tous les détails.
- Les petites icônes de la barre de titre sont vos autres addons Fury : clic gauche sur l'une pour ouvrir cet addon, clic droit pour ses paramètres.
- Cliquez sur un en-tête de colonne pour trier, et encore une fois pour inverser. Les onglets avec une zone de recherche ont un petit X pour l'effacer.
- Les listes déroulantes Guilde et Rang acceptent plusieurs coches. Dans Membres, Méchants et Candidatures, Ctrl+clic ou Shift+clic choisit plusieurs lignes ; le bouton **N sélectionné(s)** agit sur toutes (il demande d'abord, une à la fois).
- **Exporter / copier** copie avec des tabulations entre les colonnes, pour qu'un tableur le répartisse en colonnes tout seul.
- L'engrenage en haut à droite ouvre les paramètres de l'onglet où vous êtes (par exemple la page Messages enregistrés dans l'onglet Communications, la page Règles de guilde dans Membres). Les onglets sans paramètres propres ouvrent la page principale.

**Les pages de paramètres**

- Échap > Réglages > Extensions, ou `/fgtsettings`. Il y a six pages, qui commencent toutes par « Fury's Guild Toolset » :
- **Fury's Guild Toolset** (page principale) : quatre groupes de cases. À configurer d'abord (1. Guildes dont recevoir les alertes, 2. Première analyse et réanalyse), Banque, Membres et marchand, et Pages à part, avec un bouton qui ouvre chacune des autres pages.
- **- Règles de guilde :** une case **Règles pour (guilde)** pour chaque guilde cochée, avec les mêmes dix parties numérotées dans chaque case, et Réanalyser les alertes en haut.
- **- Recrutement**, **- Tombola**, **- Événements** et **- Messages enregistrés :** tout ce qui concerne ces fonctions.

**Commandes**

Les anciens noms (`/gt`, `/gtsettings`, `/crier`) fonctionnent toujours.

- `/fgt` : ouvrir ou fermer la fenêtre du rapport.
- `/fgt start` : ouvrir le guide Commencer ici.
- `/fgt guild, bank, badguys, history, members, inactive, trader, sales, auto, recruit, raffle, events, crier` : ouvrir cet onglet.
- `/fgtsettings` (ou `/fgt settings`) : ouvrir les paramètres.
- `/fgt report @name` : ouvrir le rapport de banque de ce membre.
- `/fgt tour` : lancer ou arrêter la tournée des zones de recrutement.
- `/fgt raffle add @name 3 (reason)` et `/fgt raffle remove @name 3` : modifier à la main les tickets de tombola de quelqu'un.
- `/fgt congrats` : mettre dans le chat la félicitation d'anniversaire de membre suivante.
- `/fcrier` : le menu des messages enregistrés. `/fcrier next` publie le message suivant, `/fcrier reset` relance la rotation.
- `/fgt status` : combien d'historique est chargé par guilde, et les plus gros retraits. `/fgt guilds` : quelles guildes ont les alertes activées.
- `/fgt reset` : reconstruire les alertes à partir de l'historique journalisé avec vos paramètres actuels (ce que vous avez déjà fait est conservé). `/fgt reset full` : effacer le journal et les totaux du marchand et retélécharger la période de rétrospective (les paramètres et la liste de surveillance sont conservés ; il demande d'abord, car il recharge l'interface).

**Touches**

- Appuyez sur Échap, cliquez sur **Commandes**, puis sur **Fury's Addons**. Sous **Fury's Guild Toolset**, il y a 12 touches : ouvrir ou fermer la fenêtre du rapport, ouvrir ou fermer le menu des messages, publier le message enregistré suivant, mettre l'annonce de zone dans le chat, lancer ou arrêter la tournée des zones, aller à la prochaine zone prête, passer à l'annonce enregistrée suivante, mettre la prochaine félicitation d'anniversaire dans le chat, aller au prochain marchand de votre liste, regrouper la banque de guilde, vider les rebuts marqués de la banque de guilde, et déconstruire les rebuts de banque de guilde à un atelier d'artisanat.

## Onglet Guilde

*La guilde dans son ensemble, comme les écrans Accueil de la guilde, Annonce de guilde et Rangs du jeu. Une guilde à la fois (liste déroulante Guilde).*

- **Affichage : Description et msg du jour :** lisez et modifiez le message du jour et la description. **Enregistrer** demande d'abord. **Publier le message du jour dans le chat de guilde** le met dans la zone de chat pour que vous l'envoyiez. Une ligne indique les membres, le marchand, la forteresse revendiquée et les candidatures en attente. Avec une forteresse revendiquée, **Abandonner la forteresse** ouvre la confirmation du jeu lui-même.
- **Affichage : Annonce de guilde :** chaque champ de l'écran d'annonce de guilde du jeu (listée ou non, orientation, activités, rôles, personnalité, langue, PC minimum, heures de jeu, accroche, message de recrutement). **Enregistrer l'annonce** demande d'abord et enregistre tout d'un coup. **Copier l'annonce depuis** remplit le formulaire à partir d'une autre de vos guildes. **Mettre le lien de guilde dans le chat** ajoute le lien cliquable de l'outil de recherche de guildes du jeu.
- **Affichage : Rangs et permissions :** choisissez un rang dans la liste déroulante **Rang** pour voir chacune de ses permissions, chacune avec une case à cocher. Cliquez sur une permission pour l'activer ou la désactiver pour ce rang. **Modifier le rang** renomme le rang, change son icône, le déplace, ajoute un rang en dessous ou le supprime si personne ne l'a. Chaque changement demande d'abord, puis enregistre tous les rangs d'un coup, comme le jeu. **Exporter / copier** donne chaque rang face à chaque permission.
- Chaque partie demande la même permission de rang que dans le jeu (Modifier le message du jour, Modifier la description, Modifier le recrutement, Modifier les permissions de guilde, Release AvA Resource). Sans elle, les cases sont en lecture seule.
- Nouveau aussi dans d'autres onglets : les lignes de Méchants ont **Modifier la note de liste noire** et **Retirer de la liste noire** ; Recruter > Candidatures a **Annuler l'invitation** pour les invitations pas encore acceptées ; Membres a **Nommer maître de guilde** pour le maître de guilde, sur quelqu'un un rang en dessous (demande deux fois).
- Communications > Courrier de guilde a une liste déroulante **Affichage** : **Courriers actifs** (chaque courrier de guilde encore en circulation, avec Lire, Modifier, Copier et Supprimer sur chaque ligne), **Créer un nouveau message** (écrire et envoyer n'importe quel courrier de guilde aux rangs que vous choisissez) et **Événements de la semaine** (le courrier du calendrier sesh). **Modifier** ouvre un courrier envoyé ; **Remplacer le courrier** envoie ensuite le nouveau et supprime l'ancien, car le jeu ne peut pas changer un courrier déjà envoyé. Tout le monde le reçoit comme un nouveau courrier.

## Alertes de banque

*Repérez les membres qui prennent plus dans la banque de guilde que vos règles ne le permettent.*  

**L'activer**

- Dans les paramètres de Guild Toolset, cochez vos guildes sous **Guildes dont recevoir les alertes** et activez **Alertes de banque > Activer les alertes de banque**, puis rechargez. (Le guide Commencer ici a les mêmes interrupteurs.)
- Sur la page **Règles de guilde**, réglez les limites de chaque guilde avec les curseurs **Objets : avertir à**, **rétrograder à** et **chasser à** : X piles par jour (0 = jamais). La rétrogradation démarre à 50 ; l'avertissement et le renvoi démarrent désactivés.
- Cochez les rangs de vos banquiers et officiers de réapprovisionnement sous **Ignorer ces rangs** (une case par rang de cette guilde) et ajoutez vos personnages de banque sous **Ignorer ces @noms**. Les 2 rangs les plus hauts sont cochés dès le départ.
- Facultatif : les retraits d'or, avec leurs propres curseurs **Or : avertir à**, **rétrograder à** et **chasser à** (tous démarrent à 0, ce qui veut dire que l'or n'est pas surveillé), compter les objets au lieu des piles, ou une fenêtre glissante en heures au lieu de minuit à minuit.

**L'utiliser**

- Vous recevez une alerte dans le chat et à l'écran au moment où ça arrive pendant que vous êtes en ligne, et un résumé à la connexion.
- L'onglet **Banque** (`/fgt bank`) liste tous ceux qui dépassent une limite : combien de piles et d'objets ils ont pris, et combien sont revenus. Les alertes que vous n'avez pas encore regardées sont marquées **NOUVEAU** ; la marque disparaît quand vous quittez l'onglet ou fermez la fenêtre, ou avec **Marquer comme vue** (clic droit) ou **Tout marquer comme vu**. Les alertes vues restent dans la liste jusqu'à ce que vous vous en occupiez. Survolez pour la liste complète des objets.
- Clic droit sur une alerte pour **Chuchoter**, **Courrier**, **Avertir** (par chuchotement ou courrier), **Rétrograder**, **Définir le rang**, **Ajouter à la note de guilde**, **Chasser**, **Chasser et liste noire** et **Écarter**. Tout ce qui modifie la guilde demande d'abord.
- Avertir et Rétrograder ouvrent un message prérempli : la date, ce qu'ils ont pris, et vos règles de banque (tirées de votre message enregistré « Guild Bank 101 », sauf si vous écrivez les vôtres). Chaque texte peut être modifié dans les règles de la guilde.
- Facultatif, pour chaque guilde : **Envoyer les règles de banque à la promotion**. La personne que vous promouvez avec Guild Toolset reçoit un courrier de félicitations avec vos règles de banque, le seuil d'avertissement actuel et ce qui attend ceux qui abusent de la banque. Seulement pour les rangs qui peuvent retirer de la banque ; le texte est modifiable.

**Bon à savoir**

- Une pile remise en entier dans les 72 heures (réglable) ne compte pas. Une pile en partie utilisée compte quand même. Une alerte qui repasse sous toutes les limites une fois les piles revenues (par exemple après que quelqu'un a regroupé la banque) quitte la liste toute seule.
- Les dépôts ne comptent jamais : approvisionner la banque ne déclenche donc jamais rien.
- La première fois, l'addon remonte 30 jours en arrière (modifiable avec **Premier lancement : rétrospective**, jusqu'à 365 jours, avant la première lecture d'une guilde). Les anciens retraits apparaissent comme des alertes à examiner ; rien n'est fait à personne pour eux.
- Après avoir modifié les limites, cliquez sur **Réanalyser les alertes** (page principale) ou tapez `/fgt reset`.

## La rétrogradation auto et l'onglet Auto

*Facultatif : laissez l'addon rétrograder quelqu'un dès qu'il atteint la limite de rétrogradation d'une guilde.*  

**L'activer**

- Sur la page **Règles de guilde**, dans les règles de cette guilde, activez **Rétrograder auto au seuil de rétrogradation**. Chaque guilde est séparée.
- Facultatif, au même endroit : **Envoyer automatiquement le courrier de rétrogradation** et **Noter la raison dans sa note de guilde**.
- Facultatif, sur la page principale sous **Actions automatiques** : **Fenêtre d'alerte pour les rétrogradations auto** (une grande fenêtre qui reste jusqu'à ce que vous la fermiez). **Tester la fenêtre d'alerte** vous montre à quoi elle ressemble.

**L'utiliser**

- Chaque rétrogradation auto est expliquée dans le chat : ancien et nouveau rang, la règle atteinte, et chaque retrait.
- L'onglet Banque n'indique **rétrogradé (auto)** qu'une fois le nouveau rang confirmé par le jeu. Sinon, l'addon essaie encore une fois ; ensuite l'alerte est rouverte et indique **NON rétrogradé, à faire à la main**. La note de guilde, le courrier et les lignes de chat arrivent environ 10 secondes après la dernière entrée de banque lue, pour que leurs chiffres soient complets.
- **Historique > Auto** (`/fgt auto` ; Afficher, Guilde et la recherche affinent la liste) garde tout ce que l'addon a fait de lui-même, avec la raison : rétrogradations auto, courriers de rétrogradation et sauteurs de banque ajoutés à la liste de surveillance. Il indique si le serveur a confirmé le nouveau rang et le courrier. Si un courrier a échoué, faites un clic droit pour l'envoyer.

**Bon à savoir**

- Seuls les retraits faits après l'activation comptent. Il ne touche jamais à quelqu'un de votre rang ou au-dessus, ni à quelqu'un de vos listes d'ignorés.
- Au plus 5 par session, toutes guildes confondues (modifiable sous **Alertes de banque**).
- Chasser et la liste noire demandent toujours votre clic. L'addon ne chasse jamais personne de lui-même.

## Membres et Inactifs

*Voyez toute votre liste de membres, et qui est hors ligne depuis trop longtemps.*  

**Onglet Membres**

- `/fgt members` : le rang de chaque membre, son temps dans la guilde, son temps au rang, sa dernière connexion et sa note de guilde (survolez une ligne pour sa dernière promotion). Les dates d'arrivée et de rang viennent de tout l'historique des membres que LibHistoire a enregistré pour la guilde et du journal d'historique propre à la boîte à outils (la première fois, la lecture peut prendre une minute) ; quiconque est arrivé ou a reçu son rang avant le plus ancien historique disponible affiche **avant** cette date. Les listes déroulantes choisissent **Afficher** (Tout le monde, En ligne ou Hors ligne), **Rang**, **Groupe** et **Guilde** ; recherche et tri. Les membres hors ligne sont affichés un peu estompés, pour que ceux en ligne maintenant ressortent. **Ajouter un membre** ouvre la fenêtre d'invitation de guilde du jeu. **Afficher : Partis** liste les personnes parties ou chassées, avec le rang qu'elles avaient ; quand l'une d'elles revient, clic droit > **Rendre l'ancien rang** (demande d'abord). Les réglages Membres et inactivité peuvent aussi afficher une ligne de discussion à leur retour. Les membres de retour s'affichent en or avec l'icône de joueur de retour du jeu pendant 14 jours (ainsi que les anciens membres qui postulent, dans la vue Candidatures de l'onglet Recruter) ; **Vue : Partis** dans l'onglet Recruter montre la même liste.
- Clic droit sur un membre pour lui chuchoter ou lui envoyer un courrier, **Inviter dans le groupe**, **Inviter aux Récits de Gloires**, **Ajouter en ami**, **Modifier la note** (la case de note du jeu lui-même), **Promouvoir**, **Rétrograder**, **Définir le rang**, **Chasser** ou **Chasser et liste noire**. Chaque changement de rang et chaque renvoi demande d'abord.

**Activer les alertes d'inactivité**

- Sur la page **Règles de guilde**, dans les règles de chaque guilde, activez **Alertes d'inactivité**.
- Réglez les limites : au départ, 30 jours hors ligne pour les officiers, 21 pour les membres, 14 pour les recrues. Pour chaque rang, choisissez quelle limite s'applique, ou aucune vérification.
- Facultatif, sur la page principale sous **Membres et inactivité** : **Alerte à la connexion** vous dit combien dépassent la limite.

**Anniversaires des membres**

- Activez **Anniversaires des membres** sur la page de paramètres principale (ou dans le guide Commencer ici) et rechargez. Cela démarre désactivé.
- Quand un membre d'une guilde dont vous recevez les alertes atteint 30, 90 ou 365 jours dans la guilde (votre propre liste de jours, plus chaque année ensuite si vous voulez), une félicitation va dans la zone de chat de cette guilde pour que vous appuyiez sur Entrée. Si vous êtes en train de taper, vous recevez un lien [Say congrats] à la place.
- Vous préférez choisir le moment vous-même ? Désactivez **La mettre seule dans la zone de chat** : vous recevez une seule ligne de chat avec jusqu'à 3 liens [Say congrats] à cliquer un par un (une fois par connexion), et **Son quand une est en attente** joue un court son avec.
- Par défaut, il attend que le membre soit en ligne, pour qu'il la voie. Les félicitations en attente sont sur le bouton **Anniversaires** de l'onglet Membres (la tuile du Command Center ouvre cette liste), et `/fgt congrats` (ou une touche) met dans le chat la suivante pour quelqu'un en ligne. Un nom reste sur la liste jusqu'à ce que votre propre ligne qui le nomme apparaisse dans le chat de guilde : appuyer sur Échap ne fait donc rien perdre.
- Écrivez votre propre message : `{member}`, `{guild}`, `{time}` (« 30 jours » ou « 1 an ») et `{days}` sont remplis.
- **Chaque guilde a ses propres jours et son message :** page Règles de guilde > cette guilde > **10. Anniversaires des membres** (jours, **Chaque année ensuite aussi**, message). Vos réglages d'avant s'appliquent d'abord à chaque guilde. Pour ignorer une guilde, videz ses jours et décochez **Chaque année ensuite aussi**.
- Les dates d'arrivée viennent de l'historique des membres (Temps dans la guilde dans l'onglet Membres) : les membres arrivés avant votre plus ancien historique des membres sont donc laissés de côté. Un palier compte le jour même ou jusqu'à 3 jours après, et chacun n'est proposé qu'une fois.

**Onglet Inactifs**

- `/fgt inactive` : les membres qui dépassent la limite de leur rang, depuis combien de temps ils sont dans la guilde, et combien de places chaque guilde a de libres (sur 500).
- Clic droit pour un **courrier « vous nous manquez »**, un courrier vide, **Modifier la note**, **Promouvoir**, **Rétrograder**, **Définir le rang**, **Chasser**, **Chasser et liste noire** ou **Écarter**. Un membre écarté revient s'il dépasse à nouveau la limite après s'être connecté.
- Astuce : choisissez Rang : Recrue et triez par Hors ligne pour passer les recrues en revue de la plus inactive à la moins inactive.

**Bon à savoir**

- Le jeu n'enregistre pas quand quelqu'un a reçu son rang, donc les dates de rang viennent de l'historique des membres. Les changements plus anciens s'affichent comme « depuis avant le (date) ».

## Courriers d'exclusion et de liste noire

*Facultatif : expliquez par courrier aux gens pourquoi ils ont été retirés.*  

**L'activer**

- Sur la page **Règles de guilde**, dans les règles de chaque guilde sous **Courrier lors d'un renvoi ou d'une liste noire**, activez **Courrier aux membres chassés pour inactivité** et/ou **Courrier aux membres mis sur liste noire**, et modifiez les textes si vous voulez.

**L'utiliser**

- **Chasser** dans l'onglet Inactifs leur explique par courrier pourquoi (jours hors ligne et leur limite) et qu'ils seront les bienvenus s'ils reviennent dans le jeu.
- **Chasser et liste noire** ou **Liste noire** dans n'importe quel onglet ouvre une fenêtre de confirmation avec une case de raison, préremplie pour vous. La raison devient leur note de liste noire et va dans le courrier.
- Le bouton **Envoyer le courrier** de la fenêtre de confirmation saute le courrier pour une personne. Survolez-le pour lire le courrier. Le courrier part après votre clic sur Confirmer, avec l'affranchissement normal.
- Dans le texte du **courrier de renvoi** : `<<1>>` est leur @nom, `<<2>>` la guilde, `<<3>>` les jours hors ligne et `<<4>>` leur limite.
- Dans le texte du **courrier de liste noire** : `<<1>>` est leur @nom, `<<2>>` la guilde et `<<3>>` la raison.

## Sauteurs de banque et liste de surveillance

*Repérez les gens qui rejoignent, vident la banque et repartent.*  

**L'activer**

- Activez **Sauteurs de banque et liste de surveillance > Activer le rapport des sauteurs** (page de paramètres principale).
- Sur la page **Règles de guilde**, réglez au bout de combien de temps un départ compte (48 heures au départ), et si vous voulez **Ajouter automatiquement les sauteurs à la liste de surveillance** et **Alerte quand une personne surveillée ou sur liste noire rejoint**.

**L'utiliser**

- L'onglet **Méchants** (`/fgt badguys`) est une seule liste, une ligne par personne. **Niveau** : **Sur liste noire** (la liste noire du jeu de ces guildes), **Sauteur (nouveau)** (arrivé et parti dans votre limite) ou **Surveillance** (votre propre liste de surveillance, partagée par toutes vos guildes, ne bloque rien). **Mis sur liste noire par** nomme l'officier qui l'a mis sur liste noire (un nom par guilde), lu dans l'historique de guilde et gardé pour de bon ; il indique inconnu pour quiconque a été mis sur liste noire avant le début de l'historique enregistré sur votre PC. **Remarque** contient les notes de liste noire, les sauts et votre raison de surveillance. **Afficher**, **Guilde** et la zone de recherche affinent la liste.
- Clic droit pour écarter un saut, surveiller, chuchoter, envoyer un courrier, chasser ou mettre sur liste noire. La mise sur liste noire reprend la note de sauteur ou la raison de surveillance. **Liste noire pour tous les nouveaux sauteurs** les traite tous, en demandant une seule fois.
- Vous recevez une alerte quand une personne surveillée ou sur liste noire rejoint l'une de vos guildes.

## Rapport de banque

*Après un vol à la banque de guilde : tout ce qu'un membre a pris et mis dans la banque, prêt à publier sur Discord, à envoyer à un autre chef de guilde ou à joindre à un ticket ZOS.*  

**L'utiliser**

- Clic droit sur un membre dans n'importe quel onglet > **Rapport de banque pour @nom**, ou tapez `/fgt report @name`. Rien à activer.
- Le haut indique quand il est arrivé et qui l'a invité (ou a accepté sa candidature), quand il est parti ou a été chassé et par qui, combien de temps il est resté dans la guilde, et son rang.
- Quatre cases font le total : objets pris, remis, or pris et ce qu'il a déposé, et la période couverte.
- Chaque événement avec s'il a été remis, ou **Affichage : par objet**.
- **Période** démarre à « depuis son arrivée ». Aussi : les 7, 30 ou 90 derniers jours, tout ce qui existe, ou des dates que vous choisissez.
- **Copier le rapport** : le rapport complet pour un ticket ZOS, un autre chef de guilde ou un tableur. Chaque heure est dans votre heure et en UTC, les nombres sont bruts, et les colonnes sont séparées par des tabulations (affichées comme | à l'écran).
- **Copier pour Discord** : une courte publication avec les objets totalisés et les heures en codes horaires Discord, pour que chaque lecteur voie sa propre heure. Chaque partie est un seul message Discord, de moins de 2 000 caractères.
- **Chasser ou liste noire...** (**Liste noire...** une fois parti) ouvre la fenêtre habituelle qui demande d'abord.

## Historique

*L'historique de guilde de vos guildes cochées en un seul endroit, présenté comme l'historique de guilde du jeu, avec en plus la recherche, les dates et l'association des objets remis.*  

**L'activer**

- Activez **Journal d'historique et export > Tenir un journal d'historique** (page de paramètres principale). Les événements d'effectifs, d'objets de banque et d'or de banque sont gardés 90 jours au départ (jusqu'à 40 000).

**L'utiliser**

- `/fgt history` l'ouvre. La liste déroulante **Catégorie** en bas choisit **Toutes**, puis **Guerre d'alliance, Auto, Or de banque, Objets de banque, Personnalisation, Effectifs, Marchand** ou **Déblocages**.
- Les listes déroulantes à côté choisissent :

- **Type** : les sous-catégories du jeu (Dépôts, Retraits, Marchand engagé) et d'autres plus fines, comme A rejoint, Exclu, Promotions et rétrogradations, Renvois et liste noire, ou **Retraits non remis**.
- **Quand** : aujourd'hui, les 24 dernières heures, 7, 30 ou 90 jours, tout ce qui est gardé, ou **Choisir les dates...** pour des dates précises sur un calendrier.
- **Guilde** : une guilde ou toutes à la fois.
- **Vue** : **Événements** (une ligne chacun), **Pris / remis** (objets de banque additionnés par membre et par objet : pris, remis, gardés), **Par membre**, **Par jour** ou **Par vendeur** (Marchand).
- **Vues rapides** : un clic pour les questions courantes, comme « Retraits non remis (7 jours) », « Arrivés (7 jours) » ou « Enchères et engagements de marchand ».

- Chaque catégorie affiche ses propres colonnes, comme le jeu : **Marchand** affiche vendeur, acheteur, objet, prix et taxe (et **Vue : Par vendeur** les totalise par vendeur) ; **Déblocages**, **Personnalisation** et **Guerre d'alliance** affichent les termes du jeu. **Vue** ne propose que ce qui convient à la catégorie.
- La zone de recherche trouve un membre, le membre visé par l'action, un objet, un rang ou un marchand.
- Cliquez sur un en-tête de colonne pour trier. Clic droit sur une ligne pour lui chuchoter ou lui envoyer un courrier, voir tout son historique, l'ajouter à la liste de surveillance, ouvrir les Alertes de banque, ou le chasser.
- **Objets de banque** associe chaque retrait à ce que le même membre a remis dans le délai de remise de la guilde : « remis après 4 min », « 3 sur 5 remis » ou « non remis ».
- La ligne du haut dit toujours ce que vous regardez et jusqu'où remonte le journal. **Exporter / copier** vous donne exactement les lignes affichées.
- Les dépôts et retraits des effectifs, des objets de banque et de l'or de banque viennent du propre journal du Toolset, ils remontent donc plus loin que ce que garde le jeu. **Marchand**, **Déblocages**, **Personnalisation**, **Guerre d'alliance**, ainsi que les enchères de marchand engagé et l'héraldique, sont lus dans l'historique enregistré par LibHistoire quand vous choisissez cette catégorie, et ne sont pas copiés dans votre fichier de sauvegarde (les seules ventes au marchand peuvent se compter par milliers chaque semaine). Si LibHistoire n'a pas encore téléchargé une catégorie pour une guilde, la ligne du haut le dit ; **Vues rapides > Recharger depuis LibHistoire** la relit.
- **Vérification des trous :** les événements sautés par LibHistoire sont ajoutés depuis l'historique de guilde du jeu.
- Le journal est enregistré sous une forme très compacte (un journal complet de 40 000 événements prend environ 1,0 Mo), ainsi même un journal complet garde votre fichier de sauvegarde léger. Si vous mettez à jour depuis une version antérieure à 1.28.0, votre journal est transféré à votre première connexion, chaque événement est vérifié, et l'ancienne copie reste 7 jours comme sauvegarde (**Journal d'historique et export > Supprimer l'ancienne sauvegarde du journal** la supprime plus tôt).

## Espace en banque

*Sachez quand une banque de guilde se remplit.*  

**L'activer**

- Activez **Espace en banque > Alerte quand une banque de guilde est presque pleine** (page de paramètres principale). Le seuil d'alerte de chaque guilde (90 % au départ) se trouve sur la page **Règles de guilde**.

**L'utiliser**

- Ouvrez chaque banque de guilde une fois. Le jeu n'indique le remplissage d'une banque que lorsqu'elle est ouverte, le compte se met donc à jour à chaque ouverture.
- L'onglet **Banque** a une ligne par banque : espace, retraits du jour, dernier regroupement (aussi une tuile du Command Center).

## Camelote de banque de guilde

*Marquez les rebuts dans une banque de guilde, puis videz-les entièrement d'un seul bouton.*  

**L'activer**

- Activez **Paramètres de Guild Toolset > Rebuts de banque de guilde** (page de paramètres principale). Désactivé au départ.
- Fonctionne dans les guildes où votre rang peut retirer des objets de la banque de guilde. Gardez 2 emplacements de sac libres pendant l'opération.

**L'utiliser**

- Dans une banque de guilde, faites un clic droit sur un objet et choisissez **Mettre aux rebuts de banque de guilde**. La marque vaut pour l'objet : chaque pile identique compte, y compris celles déposées plus tard. Un nouveau clic droit le démarque. **Tout démarquer** se trouve dans la case des paramètres.
- Un bouton **Vider les rebuts de banque de guilde** apparaît sur la barre de touches en bas de cette banque de guilde, avec le nombre de piles marquées qu'elle contient. Il demande d'abord et dit ce qui arrivera à chaque pile, puis les retire une par une.
- Les objets déconstructibles attendent dans votre sac. Au prochain atelier d'artisanat ou assistant de déconstruction qui peut les prendre, un bouton **Déconstruire les rebuts de banque de guilde** apparaît sur la barre de touches.
- Les objets qu'un marchand achète sont marqués comme rebuts dans votre sac, pour être vendus avec le reste de vos rebuts.
- Tout le reste est détruit.
- Les deux boutons peuvent recevoir une touche dans Commandes > Fury's Addons > Fury's Guild Toolset.

**Bon à savoir**

- Chaque pile retirée apparaît dans l'historique de guilde comme un retrait de votre part.
- Les objets que vous portez sur vous (sac ou sac d'artisanat) ne sont jamais touchés : ce qui sort de la banque est séparé à part avant d'être marqué ou détruit. S'il ne peut pas être séparé, il reste dans votre sac et le chat le nomme.
- Si la banque se ferme, l'opération s'arrête et nomme dans le chat tout objet de la banque encore dans votre sac.

## Regroupement de la banque de guilde

*Réunissez les piles partielles d'un même objet, pour qu'une banque de guilde contienne 1 pile pleine là où elle en avait 3 petites.*  

**L'activer**

- Activez **Regroupement de la banque de guilde > Bouton Regrouper à la banque de guilde** (page de paramètres principale). Désactivé au départ.
- Fonctionne dans les guildes où votre rang peut à la fois retirer et déposer à la banque de guilde. Gardez 2 emplacements de sac libres pendant l'opération.

**L'utiliser**

- Ouvrez une banque de guilde. Un bouton **Regrouper** apparaît sur la barre de touches en bas, avec le nombre d'objets et de piles qui peuvent être réunis (quand il n'y a rien à regrouper, il affiche « Rien à regrouper : réanalyser », et un clic revérifie la banque). Cliquez dessus, ou attribuez-lui une touche dans Commandes > Fury's Addons > Fury's Guild Toolset.
- Il demande d'abord, puis traite un objet à la fois avec une petite fenêtre de progression. À la fin, la fenêtre affiche un résumé : objets regroupés, piles réunies, emplacements libres de la banque avant et après, et emplacements libérés. **Arrêter** termine l'objet en cours, pour que rien de la banque ne reste dans votre sac.

**Bon à savoir**

- Le jeu ne peut pas déplacer d'objets à l'intérieur d'une banque de guilde, chaque objet est donc retiré dans votre sac puis redéposé en piles pleines. Chaque mouvement apparaît dans l'historique de guilde comme un retrait et un dépôt de votre part. Les Alertes de banque comptent une pile redéposée entière comme remise.
- Les objets que vous portez sur vous (sac ou sac d'artisanat) restent à vous : seul ce qui est sorti de la banque y retourne.
- Si la banque se ferme, l'opération s'arrête et nomme dans le chat tout objet de la banque encore dans votre sac.

## Marchand et ventes des membres

*Les résultats hebdomadaires du marchand, et ce que chaque membre a vendu.*  

**L'activer**

- Activez **Marchand et ventes > Tenir les totaux hebdomadaires du marchand et de la banque** (page de paramètres principale). 12 semaines sont gardées au départ (jusqu'à 52).

**Onglet Marchand**

- `/fgt trader` : pour chaque guilde et chaque semaine de marchand (à partir du changement de marchands du mardi) : votre marchand, les ventes et la taxe, ce que le marchand a vraiment coûté (chaque enchère marquée gagnée ou remboursée), les recettes face au coût en vert ou en rouge, et l'or entré et sorti.
- **Vue** choisit la liste : Semaines, Marchands (les recettes de chaque marchand l'ont-elles payé), Ventes par jour, Cette semaine vs la précédente, Semaine projetée, Vente moyenne et vendeurs, Meilleurs vendeurs, Meilleurs objets, Meilleurs acheteurs et Ventes par heure. Cliquez sur un en-tête de colonne pour trier, utilisez la zone de recherche pour filtrer, et **Quand** pour choisir les semaines. Les objets et les acheteurs sont gardés pour les 4 dernières semaines, uniquement pour les guildes cochées dans les paramètres de guilde.
- La ligne du haut affiche votre marchand actuel, les ventes et la taxe du jour, l'or de la banque et le prochain changement de marchands.

**Enchères de marchand (Marchand > Vue : Enchères et Historique des enchères)**

- **Vue : Enchères** est votre propre liste de marchands sur lesquels enchérir, à côté des enchères que le jeu indique comme placées cette semaine (la même liste que Voir les enchères hebdomadaires du jeu). Vous choisissez les marchands, leur ordre et vos montants ; Guild Toolset n'en suggère jamais aucun. **Ajouter un marchand** choisit parmi tous les marchands de guilde par zone ; clic droit sur une ligne pour taper votre montant prévu, la monter ou la descendre, vous y téléporter ou la retirer.
- La colonne **Remarque** vérifie seulement que les enchères ont été placées comme prévu : pas encore placée, en dessous ou au-dessus de votre plan, deux enchères du même montant, ou une enchère placée mais absente de votre liste. La ligne du haut dit quand les enchères se ferment, combien d'enchères prévues sont placées, l'or qu'elles bloquent et si la banque (au dernier comptage) couvre le reste.
- **Vérifier les enchères** interroge de nouveau le jeu et indique dans le chat où en sont les enchères. **Marchand suivant** (aussi sur une touche) vous emmène au premier marchand de votre liste sans enchère placée ou avec une enchère sous votre plan : téléportations gratuites d'abord (groupe, guilde, amis), et il demande avant une téléportation qui coûte de l'or.
- **Vue : Historique des enchères** montre chaque marchand sur lequel votre guilde a enchéri pendant les semaines gardées : combien de fois l'enchère a gagné, perdu (ce marchand est parti plus cher) ou n'a jamais été ouverte (une enchère plus haute de votre part a gagné avant), le dernier montant gagnant à cet endroit et le plus haut montant perdant. **Afficher** choisit toutes, perdues, non ouvertes ou gagnées.
- Paramètres **Enchères de marchand** (tous désactivés au départ) : annoncer votre montant prévu dans le chat quand vous parlez à un marchand, le remplir dans la zone d'enchère du jeu (vous appuyez toujours vous-même sur Enchérir), et une petite alerte quand les enchères se ferment dans moins de 24 heures et que des enchères prévues manquent.
- La liste des marchands a été écrite à la main à partir de connaissances publiques sur le jeu ; un marchand d'une zone plus récente est appris la première fois que vous lui parlez. La téléportation indique aussi à quelle distance se trouve chaque marchand de l'oratoire où vous êtes arrivé.

**Ventes des membres (Marchand > Vue)**

- `/fgt sales` : ce que chaque membre a vendu au magasin de guilde et la taxe rapportée, pour une semaine ou toutes les semaines enregistrées.
- Clic droit pour chuchoter, envoyer un courrier (les vendeurs reçoivent un mot de félicitations prérempli), les citer dans le chat de guilde, ou les chasser. **Publier le top 10** place les meilleurs vendeurs dans la zone de chat de guilde.

## Messages enregistrés

*Un menu cliquable de messages prêts à l'emploi pour la guilde, la zone et les chuchotements.*  

**L'utiliser**

- `/fcrier` (ou l'onglet Communications, Messages enregistrés, ou une touche) ouvre le menu. Cliquez sur un message pour le mettre dans la zone de chat, puis appuyez sur Entrée.
- `/fcrier next` (ou une touche) publie le message suivant de la rotation. La rotation parcourt votre liste dans l'ordre et rien n'est oublié ni regroupé : sur un tour, chaque message est publié aussi souvent que son poids l'indique, et les passages d'un message plus lourd sont répartis régulièrement, jamais à la suite. Elle se souvient de sa place entre rechargements, connexions et personnages, et un message de rappel que vous n'avez pas envoyé revient au rappel suivant.

**La régler**

- Tout ce qui concerne un message se trouve dans l'onglet **Communications**, **Messages enregistrés**. Remplacez les messages d'exemple et les 19 astuces pour nouveaux joueurs par les vôtres : **Modifier** ouvre un message à côté de la liste (texte, section, canal, rotation, déplacer, copier, supprimer), **Nouveau message** ou **Ajouter** en commence un, et le menu **Section** renomme, déplace, préfixe ou supprime toute une section.
- En option : un **Rappel de rotation** toutes les X minutes. Il garde son rythme malgré les déconnexions et les rechargements.
- Les changements sont dans le menu et la rotation dès que vous cliquez sur **Enregistrer**, sans recharger l'interface. La page de paramètres **Messages enregistrés** contient les options communes : guilde, menu détaché, rappel, et import ou réinitialisation de la liste de départ.
- Les mises à jour ne remplacent jamais vos messages. **Importer les nouvelles astuces** ajoute les astuces d'une version plus récente.

## Recrutement

*Faites de la publicité dans les zones, invitez et accueillez les nouveaux membres. Chaque partie est désactivée tant que vous ne l'activez pas.*  

**La régler**

- Ouvrez la page de paramètres **Recrutement** (ou le bouton sous Recrutement dans `/fgtsettings`).
- Choisissez la guilde pour laquelle vous recrutez, écrivez jusqu'à cinq annonces de zone par guilde (`{guild}` devient le nom de la guilde), et activez les parties voulues.

**Annonces enregistrées**

- Enregistrez jusqu'à cinq annonces de zone par guilde et choisissez l'**Annonce utilisée**. **Changer d'annonce** sur l'onglet Recruter, ou sa touche, passe à la suivante.
- **Changer d'annonce tout seul** fait la rotation pour vous : l'annonce suivante après chaque publication, ou l'annonce suivante à chaque lancement de la tournée. Les annonces vides sont sautées.
- Publier à la main l'une de vos annonces enregistrées compte aussi comme une publication d'annonce.

**Journal des candidatures**

- Activez **Tenir un journal des candidatures de guilde** sur la page Recrutement. **Vue : Candidatures** sur l'onglet Recruter (ou un clic sur Candidatures dans la barre d'état) liste chaque candidature : @compte, personnage, niveau, ce qu'ils ont écrit, quand ils ont postulé, et ce qui s'est passé (acceptée, refusée, mise en liste noire, retirée, expirée, arrivé plus tard) et par qui.
- Clic droit sur une ligne : Accepter (un clic), Refuser (demande d'abord, avec votre message et une case pour le mettre en liste noire), Chuchoter, Courrier, Liste noire. Filtres, Accepter tout en attente (demande d'abord) et Exporter / copier en bas.

**Tableau des scores du recrutement**

- Cochez **Activer le tableau des scores du recrutement** sur la page Recrutement. Il compte vos publications d'annonce et les nouveaux membres qu'elles amènent.
- Une arrivée compte pour votre annonce de l'une de deux façons. Correspondance de zone : vous l'avez publiée dans la zone où se trouve le nouveau membre, dans les 30 minutes avant son arrivée (modifiable). Par le temps : vous l'avez invité ou avez accepté sa candidature, et c'était votre dernière publication dans ces minutes avant qu'il vous chuchote pour la première fois ou que vous l'invitiez, même s'il accepte des heures plus tard. Les autres arrivées sont comptées à part.
- **Vue : Tableau des scores** sur l'onglet Recruter liste vos annonces et vos zones, les meilleures d'abord : publications, arrivées, comment chaque arrivée a été attribuée (correspondance de zone ou par le temps) et combien de publications chaque arrivée a demandé. Survolez une ligne pour voir qui est arrivé. Clic droit sur une annonce pour l'utiliser. Changez le texte d'une annonce et la nouvelle formulation a son propre score, vous voyez ainsi laquelle fonctionne.
- La liste des zones affiche aussi les arrivées de chaque zone. Elle couvre les 30 derniers jours au départ (jusqu'à 90).

**Recrutement auto** (annonces de zone et tournée des zones)

- **Annonce dans le chat** (un bouton sur l'onglet Recruter, ou une touche) met votre annonce dans le chat de zone ; appuyez sur Entrée. Cette zone passe alors en recharge (15 minutes au départ, jusqu'à 4 heures), et publier là-bas trop tôt demande d'abord.
- **Lancer la tournée :** chaque fois que vous appuyez sur Entrée sur votre annonce, vous voyagez vers la prochaine zone prête, via un membre de la guilde, un ami ou une maison que vous y possédez, et l'annonce vous attend à l'arrivée. Rien ne bouge tant que vous ne publiez pas. Si un saut échoue, il essaie la personne suivante, puis la zone suivante. Si vous êtes en combat, il attend la fin du combat puis voyage.
- L'onglet **Recruter** (`/fgt recruit`) liste chaque zone comme prête ou en recharge. Clic droit sur l'une d'elles pour y voyager, effacer sa recharge ou l'exclure de la tournée. **Réinitialiser les minuteurs** en bas de l'onglet (ou clic droit sur n'importe quelle zone) efface la recharge de toutes les zones à la fois, après confirmation.

**Invitations et pistes**

- Clic droit sur un nom dans le chat pour **Inviter dans (guilde)**.
- **Pistes par chuchotement :** quand quelqu'un chuchote un mot-clé (inv, invite, join, guild au départ), vous recevez un lien [Invite] et une ligne sur l'onglet Recruter. Personne n'est invité sans votre clic, sauf si vous cochez **Inviter automatiquement** (désactivé au départ) : l'invitation part alors tout de suite, avec une ligne de chat indiquant qui a été invité. Une invitation par personne ; chuchoter de nouveau dans les 10 minutes n'en envoie pas d'autre.
- **Avis d'arrivée :** qui est arrivé, combien de places restent, et un avertissement quand la guilde est presque pleine ou n'a pas de marchand.

**Accueil**

- Choisissez une guilde sous **Paramètres d'accueil pour**, cochez **Accueillir les nouveaux membres dans cette guilde**, et écrivez son message et son courrier de bienvenue. Chaque guilde a les siens.
- Quelqu'un qui arrive pendant que vous êtes en ligne reçoit la bienvenue dans la zone de chat de guilde ; appuyez sur Entrée. Quelqu'un arrivé pendant que vous étiez hors ligne reçoit un courrier de bienvenue qui s'ouvre pour que vous l'envoyiez (ou qui part tout seul, si vous activez **Envoyer le courrier de bienvenue automatiquement**).
- Les courriers qui partent tout seuls attendent que d'autres addons utilisant la boîte aux lettres (comme Writ Crafter qui récupère les courriers des employés) aient fini, et sont tentés jusqu'à 3 fois avant qu'on vous signale un échec.

**Barre d'état**

- En option : une petite barre que vous pouvez déplacer n'importe où, avec les zones publiées (par exemple 5/23), l'annonce enregistrée utilisée (cliquez dessus pour changer d'annonce), les candidatures en attente et si les pistes par chuchotement sont à l'écoute. Affichez-la pendant la tournée des zones ou en permanence.

## Tombola

*Vendez des tickets de tombola contre de l'or et tirez les gagnants. Fonctionne aussi sans guilde, pour des groupes de décoration, de mode ou autres.*  

**La régler**

- Ouvrez la page de paramètres **Tombola** (ou le bouton dans la case Tombola des paramètres de Guild Toolset, `/fgtsettings`) et activez **Activer la tombola** ; rechargez quand c'est demandé.
- Choisissez la guilde de la tombola (ou « (aucune guilde) » pour le courrier seul), et si ce sont les **dépôts en banque de guilde**, l'**or envoyé par courrier** ou les deux qui achètent des tickets.
- Listez les lots, un par ligne : le premier va au gagnant du tirage 1, et ainsi de suite. Réglez le prix du ticket, le nombre de gagnants, un seul gain par personne, une limite facultative par personne, et quand les ventes commencent et finissent : **Choisir la date et l'heure de début** et **Choisir la date et l'heure de fin** ouvrent un calendrier où vous cliquez sur un jour et réglez l'heure.

**La lancer**

- Sur l'onglet **Tombola** (`/fgt raffle`), cliquez sur **Lancer les ventes** (ou laissez arriver votre heure de début). L'onglet affiche le compte à rebours jusqu'à la fin.
- La ligne du haut tient un total courant : tickets vendus, nombre d'acheteurs et or payé pour ceux-ci.
- **Annoncer en guilde** place l'annonce dans la zone de chat de guilde ; **Texte pour Discord** vous donne un texte à coller dans Discord, avec une ligne par détenteur et ses numéros de tickets. Les deux incluent les totaux courants, tout comme les publications des gagnants.
- Chaque dépôt ou courrier achète son montant divisé par le prix du ticket ; le reste est ignoré (avec des tickets à 1 000 po, 5 600 po en achètent 5). Les simples dons comptent aussi.
- Pour l'or envoyé par courrier, ouvrez votre boîte aux lettres : chaque courrier d'or est compté une fois et affiché dans le chat. Ouvrez-la encore une fois après la fin des ventes.
- L'or qu'on vous envoie par courrier compte pour la personne qui l'a envoyé. Quand vous déposez ensuite cet or dans la banque de guilde, votre dépôt ne vous achète aucun ticket tant que tout l'or reçu par courrier n'a pas été transmis : avec 100 000 po reçues par courrier et 101 000 po déposées, 1 000 po sont à vous. La ligne du haut montre ce que vous avez transmis et ce que vous détenez encore.
- Les numéros de tickets ne changent jamais une fois attribués. Les nouveaux tickets reçoivent toujours les numéros qui suivent ceux de tous les autres, donc quelqu'un qui rachète plus tard détient des numéros répartis dans la liste. Les tickets que vous retirez à la main enlèvent du tirage les numéros les plus hauts de cette personne.
- Clic droit sur un acheteur et choisissez **Ajouter des tickets...** ou **Retirer des tickets...**, tapez combien, et confirmez ; ou excluez-le du tirage. Pour donner des tickets à quelqu'un qui n'en a pas acheté (un assistant, par exemple), faites un clic droit sur lui dans l'onglet **Membres** et choisissez **Donner des tickets de tombola...**. Chaque changement est journalisé.

**Tirer les gagnants**

- À la fin des ventes, cliquez sur **Tirer les gagnants** (ou **Finir et tirer** pendant les ventes). Chaque tirage choisit un ticket au hasard.
- **Fin proche** (paramètres de la tombola, désactivé au départ) : une fenêtre une fois par tombola quand ses ventes entrent dans les dernières heures que vous choisissez (12 par défaut), pour que vous puissiez le rappeler à la guilde.
- **Confirmations de tickets** (paramètres de la tombola, désactivé au départ) : un courrier à chaque détenteur de tickets disant que sa commande a été reçue, qu'il ait payé par dépôt en banque ou par courrier, avec le nombre de tickets qu'il détient, leurs numéros et la date de fin des ventes. **Envoyer les confirmations** en haut de l'onglet Tombola envoie un courrier à tous ceux qui n'en ont pas encore reçu pour tous leurs tickets : il demande d'abord, puis les envoie un par un en arrière-plan (environ un toutes les 15 secondes, affranchissement normal) ; cliquez de nouveau pour arrêter. La colonne Résultat montre qui est confirmé. **Quand un paiement arrive** choisit ce qui se passe à chaque nouveau paiement : rien (vous utilisez le bouton), une ligne de chat avec un lien **[Envoyer la confirmation]** qui ouvre le courrier pour que vous appuyiez sur Envoyer, ou **L'envoyer automatiquement**. Clic droit sur un acheteur pour lui envoyer une confirmation ou le marquer comme confirmé à la main. L'objet et le texte sont modifiables à votre guise.
- **Spectacle du tirage** (dans les paramètres de la tombola, désactivé au départ) : **Tirer les gagnants** ouvre la fenêtre du spectacle en attente, sans rien encore tiré, pour qu'elle reste à l'écran (ou en stream) jusqu'à ce que vous soyez prêt. **Démarrer** tire les gagnants ; la fenêtre fait alors un compte à rebours, fait défiler les noms des acheteurs et révèle chaque gagnant avec une fanfare, un à la fois, avec une ligne de texte (READY, COUNTDOWN, DRAWING, WINNER) et une case cochée pour chaque gagnant montré. **Gagnant suivant** lance le suivant. **Plein écran** couvre tout l'écran pour le stream, et **Restaurer la fenêtre** ramène la fenêtre, à tout moment, même en plein spectacle (Paramètres de la tombola > Spectacle du tirage : ouvrir en plein écran retient votre choix). Fermer le spectacle avant Démarrer ne tire rien. La fenêtre de rapport s'efface pendant le spectacle pour ne pas dévoiler les gagnants en stream. **Rejouer le spectacle** sur l'onglet Tombola le rejoue. **Répéter le spectacle** (onglet Tombola, paramètres de la tombola, ou `/fgt raffle rehearse`) s'ouvre de la même façon ; son Démarrer choisit de faux gagnants, pour que vous puissiez l'essayer (ainsi que le plein écran) avant de passer en direct : rien n'est tiré, enregistré, publié ni envoyé par courrier.
- **Gagnants au chat de guilde** et **Gagnants pour Discord** publient les résultats. Clic droit sur un gagnant pour lui envoyer son lot par courrier, ou pour tirer un remplaçant s'il ne peut pas le prendre.
- **Nouvelle / autres tombolas > Nouvelle tombola** range la tombola terminée et ouvre les paramètres de la suivante.

**Plusieurs tombolas à la fois**

- **Nouvelle / autres tombolas > Ajouter une autre tombola à vendre en même temps** vous donne une autre tombola avec ses propres lots, prix, horaires, tirage et publications. Le même bouton permet de passer d'une tombola à l'autre.
- Des tombolas dans des guildes différentes ne partagent jamais de dépôts en banque. Deux tombolas qui prennent des dépôts dans la même banque de guilde ont besoin de prix différents : un dépôt compte pour la tombola dont le prix le divise exactement, utilisez donc des prix impairs comme 1 001 po et 1 003 po (une nouvelle tombola en reçoit un automatiquement).
- Deux tombolas qui prennent le courrier en même temps ont chacune besoin d'un **mot-clé de l'objet du courrier** ; un courrier compte pour la tombola dont le mot-clé figure dans son objet.
- Tout ce qui n'est pas clair va dans **Paiements non attribués** (dans le menu Nouvelle / autres tombolas). Clic droit pour le compter pour une tombola ou l'ignorer. Une tombola ne tire pas tant qu'un élément non attribué pourrait lui appartenir.

## Événements

*Voyez qui s'est inscrit à un événement de guilde sur Discord et qui est vraiment venu, puis remplissez les places vides. Lit les publications du bot sesh et les feuilles d'inscription propres à votre guilde. Fonctionne pour les épreuves avec des limites Tank, Healer et DPS, et pour les cours ou tout événement sans limite. Événements est désactivé au départ.*  

**L'activer**

- Ouvrez la page de paramètres **Événements** (ou le bouton dans la case Événements des paramètres de Guild Toolset, `/fgtsettings`) et cochez **Activer les Événements**.
- Sous **Guildes où faire l'annonce**, cochez les guildes qui doivent recevoir vos annonces pour les places libres.
- **Formation du groupe (minutes avant le début)** est le moment où votre groupe commence à se former (15 minutes avant l'heure de début par défaut). Avant, les annonces demandent aux gens de s'inscrire. À partir de là, elles demandent des remplaçants.
- **Invitation auto** (invitation par code) a son propre onglet **Invitation auto**, juste après Événements (l'onglet affiche **Invitation auto (ACTIVÉE)** ou **(COMPLET)** pendant qu'elle tourne) : **Activer** / **Désactiver**, la zone **Code**, **Remplir jusqu'à**, **Écouter dans** et le renvoi des membres hors ligne, avec Comment ça marche à côté. Elle se trouve dans LibFury, donc Fury's Quality of Life affiche la même chose dans sa propre fenêtre : un seul réglage et une seule écoute pour les deux. **Remplir jusqu'à** choisit jusqu'où elle va : **Groupe dynamique** remplit le groupe (jusqu'à la taille d'un événement collé, ou 12), puis se met en pause (**COMPLET**) et se remet à l'écoute d'elle-même quand une place se libère, jusqu'à ce que vous la désactiviez ; **Le groupe de l'événement** (seulement avec un événement collé) remplit le groupe de l'événement puis se désactive ; **IA (2)**, **Groupe (4)** et **Épreuve (12)** remplissent le groupe jusqu'à cette taille puis se désactivent. Choisi pendant qu'elle est active, le changement est immédiat. **Écouter dans** choisit les chats où le code compte : **Tout**, **Chat public** (dire, crier et chaque canal de zone) et chacune de vos guildes (leur canal des officiers aussi) ; les chuchotements comptent toujours. La première fois que vous cochez Chat public avec un code court, une note unique explique ce que cela implique. La ligne **Annonce du code** garde autant d'annonces que vous voulez : choisissez-en une dans sa liste déroulante, avec **Ajouter**, **Modifier**, **Copier** et **Supprimer** à côté. **Copier** met l'annonce choisie, une courte ligne qui dit aux gens de taper le code, dans votre zone de chat, prête à coller. Elle se désactive quand vous quittez ou dissolvez le groupe, et démarre toujours désactivée quand vous vous connectez ou rechargez.
- **Renvoyer les membres hors ligne** (désactivé au départ ; sur l'onglet Invitation auto) : tant que l'Invitation auto est active ou en pause et que vous menez le groupe, toute personne du groupe hors ligne depuis le nombre de minutes que vous réglez (10 au départ) est retirée du groupe, pour libérer la place pour quelqu'un qui tape le code. Une ligne de chat indique qui et depuis combien de temps elle était hors ligne.
- Modifiez si vous le souhaitez les textes du chuchotement, du courrier et de l'annonce de guilde (une annonce pour les inscriptions, une pour les remplaçants). {name}, {event}, {time} (le temps restant avant le début, comme « 3d 4h 30m from now », juste dans tous les fuseaux horaires), {date}, {need}, {cp}, {code} et {me} sont remplis pour vous. {event} reçoit aussi l'épreuve que nomme le post, comme "Saturday Vet Training Trials (vRG)", quand le titre ne la nomme pas.

**Lire les inscriptions**

- Dans Discord, sélectionnez la feuille d'inscription (une publication sesh ou celle de votre guilde) depuis son titre jusqu'au dernier nom sous le dernier rôle, et appuyez sur Ctrl+C.
- Sur l'onglet **Événements** (`/fgt events`), cliquez sur **Coller les inscriptions**, cliquez dans la zone, appuyez sur Ctrl+V, puis sur **Lire les inscriptions**. Le chat vous dit combien d'inscriptions ont été lues, quand l'événement commence à votre heure, et combien ont été associées à des comptes.
- **Publications sesh :** l'addon lit le titre, l'heure, le PC requis ("160 CP"), les addons requis, et chaque section d'inscription avec sa limite : "Tank (1 / 2)", "DPS (1 / 8)", "Standby (0)" ou "Attendees (4)". N'importe quel nombre de tanks ou de DPS fonctionne, de même qu'une section sans limite. Le **Waitlisted (3)** de sesh juste sous les noms d'un rôle est la liste d'attente de ce rôle (affichée comme « liste d'attente DPS »), et **Standby** est pour les personnes qui peuvent jouer n'importe quel rôle. Aucune des deux n'est comptée comme manquante ni ne reçoit d'invitation. Une fois le groupe formé, Copier pour Discord mentionne la liste d'attente d'un rôle incomplet, et Standby quand un rôle quelconque l'est.
- **Votre propre feuille :** la ligne 1 est toujours le titre. Les balises ont deux-points : **Time:** avec le fuseau horaire écrit en toutes lettres ("Time: Sat Nov 28 1:00 PM CT", "Time: 2026-11-28 13:00 CT" ou "Time: 28.11.2026 13:00 CET" ; CT, ET, PT, CET, UTC+2 et d'autres fonctionnent, et l'heure d'été est prise en compte), **CP:** ("CP: 600") et **Duration:**. Les rôles s'écrivent "Name (have / need)" avec les noms dessous, un par ligne, sous la forme @name ou "Name (@Account)". Les lignes que l'addon ne connaît pas sont sautées, et les lignes au-dessus du premier rôle forment la description.
- Les noms de rôle contenant Tank, Heal ou DPS comptent comme ces rôles de groupe. Tout autre nom de rôle (Plar, Kite, Portal) est votre propre rôle et compte dans la taille du groupe. **Standby**, **Tentative**, **Absent** et les **Fills** de sesh ne sont jamais des rôles. Pour un cours ou tout événement sans rôles, utilisez une ligne **Attending (0 / 20)** (ou simplement "Attending" sans limite) avec les noms dessous.
- **Copier le modèle** (dans la fenêtre Coller les inscriptions) s'ouvre sur une page expliquant comment les feuilles sont lues, puis vous donne des feuilles vierges dans ce format à copier dans Discord, avec une heure d'exemple dans votre propre fuseau horaire : une épreuve avec vos propres rôles (MT, OT, GH, KH, DPS et un rôle Portal à vous), une épreuve avec Tank, Healer et DPS, un donjon, et un cours avec Attending. Choisissez-en une avec **Partie suivante**, cliquez sur **Tout sélectionner** et appuyez sur Ctrl+C. Mélangez à votre guise les balises et rôles de différents exemples. Tout nom placé avant (have / need) est un rôle, vous pouvez donc les renommer, en ajouter ou en retirer.
- **Heure Discord** (dans la même fenêtre) : tapez une date et une heure ("Sat Nov 28 8:00 PM CT") et obtenez des codes horaires Discord à copier. Discord les affiche dans le fuseau horaire de chaque lecteur, avec un compte à rebours, et l'addon les relit quand vous collez la feuille.
- **Les feuilles d'autres guildes** sont lues du mieux possible : un rôle par ligne ("MT: @Briar", "DD @Rumple", "R Plar: @Revan (Cantgetright86)"), un rôle sans nom est une place libre, et un plan boss par boss qui répète les rôles sans noms ne compte que la première série. Les notes sur l'équipement et les mécaniques sont sautées.
- Quand l'événement est terminé, cliquez sur **Effacer** pour vider l'onglet. Les comptes que vous avez associés aux noms Discord sont gardés pour l'événement suivant.

**Qui est là, qui manque**

- Chaque inscription apparaît comme **Dans le groupe**, **Dans le groupe comme (autre rôle)**, **En ligne, pas dans le groupe** ou **Hors ligne** (avec depuis combien de temps), plus son rang de guilde, son rôle de groupe et ses PC. Des PC sous le minimum requis s'affichent en rouge. Pour les personnes présentes dans plusieurs de vos guildes, le rang vient d'une guilde cochée sous Guildes où faire l'annonce ; survolez la ligne pour les autres.
- Les personnes de votre groupe qui ne se sont pas inscrites apparaissent comme **Pas inscrit**.
- Les noms sont associés aux @comptes de vos guildes et de vos amis par le nom (lettres fantaisie, emoji et espaces sont ignorés). Un @nom sur une feuille est souvent un nom Discord, il est donc recherché aussi. "Name (@Account)" utilise le compte écrit là, "@Revan (Cantgetright86)" essaie aussi le nom entre parenthèses, et quand aucun nom ne correspond exactement mais qu'un seul compte a un nom ressemblant ("zephyrus" dans @zephyrus_eso), c'est celui-là qui est utilisé ; l'infobulle de la ligne le signale. Si une association est fausse ou manque, clic droit sur la ligne > **Définir le compte**. **Définir le compte (le taper)** propose, pendant que vous tapez, des noms de vos guildes, amis, groupe et contacts récents ; cliquez sur l'un d'eux ou utilisez les flèches et Tab. Un nom que vous tapez est vérifié à l'enregistrement et enregistré avec l'orthographe du jeu ; s'il est introuvable, l'addon le dit et propose des noms proches, et **Enregistrer quand même** le garde tel que tapé. L'addon s'en souvient pour chaque événement.
- La ligne du haut affiche les inscriptions de chaque section et combien sont là, ainsi que les places libres :
- Avant la formation du groupe : **Places d'inscription libres** (par exemple « 1 tank, 6 DPS »), les places pour lesquelles personne ne s'est inscrit. Chaque inscrit garde sa place.
- Une fois le groupe en formation (heure de début moins les minutes des paramètres) : **Besoin maintenant** (par exemple « 1 tank, 1 healer, 7 DPS »), ce qui manque à votre groupe, de sorte que les inscrits qui ne sont pas venus comptent aussi comme places libres.

**Relancer les absents**

- Faites un clic droit sur une inscription pour **Chuchoter** (le texte attend dans le champ de discussion), **Inviter** dans le groupe, ou **Courrier** (le courrier s'ouvre pour que vous l'envoyiez). Si la personne est dans l'une de vos guildes sous votre rang et que votre rang peut promouvoir ou rétrograder, le menu a aussi **Définir le rang** (une ligne par guilde) ; il demande d'abord. Le menu a aussi les autres entrées de l'onglet Membres : **Ajouter en ami**, **Inviter aux Récits de Gloires**, **Voyager vers**, **Visiter la résidence principale**, **Rapport de banque**, **Donner des tickets de tombola**, et pour chacune de vos guildes où elle se trouve **Modifier la note**, **Promouvoir**, **Rétrograder**, **Nommer maître de guilde** et **Souhaiter la bienvenue dans le chat de guilde** là où votre rang le permet. Chaque changement demande d'abord.
- **Inviter en ligne** envoie une invitation de groupe à chaque inscrit qui est en ligne et pas dans votre groupe (hors Standby).
- **Copier pour Discord** vous donne un message Discord tout prêt avec titres, emoji et l'heure de début affichée dans le fuseau horaire de chaque lecteur. Avant que le groupe se forme, il montre les places libres et qui s'est inscrit ; une fois formé, qui manque encore. Les noms sont écrits comme des mentions Discord (**@nom**), donc Discord notifie ces personnes. Les rôles sont écrits aussi comme des mentions de rôle Discord : les places libres en **@Tank**, **@Healer** et **@DPS**, et la liste des inscrits avec les noms de rôle de la feuille (**@MT**, **@Portal**...), si bien qu'un serveur ayant des rôles de ces noms est notifié. Standby, Tentative, Absent et Attending ne sont pas des rôles et restent tels quels. Un menu vous laisse choisir l'un ou l'autre ; celui qui convient au moment est en premier. Les événements sans limite (participants seulement) disent toujours qu'il reste de la place.

**Remplir les places vides**

- Avec **Invitation auto** activée, quiconque tape votre code d'invitation dans une discussion que vous écoutez, ou vous le chuchote, reçoit une invitation de groupe (dans les discussions cochées sous Écouter dans, sur l'onglet Invitation auto). Sans événement collé, cela marche à tout moment, jusqu'à un groupe complet. Avec un événement collé et **Le groupe de l'événement** choisi dans Remplir jusqu'à, cela commence dès que vous l'activez, même avant que le groupe se forme (jusqu'à 2 heures après l'heure de début), et s'arrête à la taille du groupe de l'événement. L'annonce de remplacement donne le code aux gens ; tant qu'Inviter par code est désactivé, l'annonce omet le code. Personne n'est invité quand le groupe est plein, quand vous n'êtes pas chef de groupe, ou, avec Le groupe de l'événement, quand ses CP (tels que sa guilde les montre) sont sous l'exigence du message ; vous recevez à la place une ligne de discussion qui dit pourquoi.
- **Trouver du monde** en bas de l'onglet Événements contient les moyens de remplir les places : **Annoncer dans les guildes** et **Copier pour Discord** (chacun avec son court menu) et **Annonce de Recherche de groupe**.
- **Copier pour ESO Logs** (son propre bouton en bas de l'onglet Événements) vous donne une ligne à coller dans le champ de description de l'application Archon quand vous envoyez un log, sous la forme `vLC Friday Fun Run with nUber` : l'épreuve, le titre de l'événement et la guilde. L'épreuve est celle où vous êtes au moment de copier (vétéran ou normal), sinon celle que nomme la feuille d'inscription. La guilde est la première guilde cochée pour Annoncer dans les réglages des Événements (omise si le titre la nomme déjà).
- **Annoncer dans les guildes** met une annonce dans le champ de discussion de chaque guilde cochée, l'une après l'autre. Appuyez sur Entrée pour chacune. Choisissez le type dans le menu : **Demander des inscriptions** (avant l'événement, pour les places sans inscrit) ou **Demander des remplaçants, maintenant** (une fois le groupe formé, pour les absents et les places vides). Celui qui convient au moment est en premier.
- **Recherche de groupe** montre une annonce à vérifier : la première ligne est son titre (le nom de l'événement, coupé à la limite de la Recherche de groupe de 5 mots, lettres et espaces seulement), le reste la description de la feuille. Elle tire l'épreuve du message ("Sunspire", "vSS") et l'inscrit en Vétéran sauf si le message dit normal (ou "nSS"), règle votre difficulté en conséquence, choisit le style de jeu (Éducatif quand le message dit trainer ou training, Speed Run pour un zerg ou un loot run, Standard sinon), Chat vocal requis avec VOICE REQUIRED dans la description (et dans le titre quand le jeu l'accepte) quand le message dit learn, fixe le minimum de CP, et règle les rôles du groupe sur les limites d'inscription (2 tanks, 2 soigneurs, 8 DPS pour une épreuve quand le message ne dit rien). Modifiez-la, puis appuyez sur **Créer l'annonce**. Vous acceptez les candidats dans la fenêtre Recherche de groupe du jeu.

**Courrier des événements de la semaine**

- Ouvrez l'onglet **Communications** et cliquez sur **Courrier de guilde** sous les onglets.
- Sur la page du calendrier sesh, sélectionnez depuis le premier numéro de jour jusqu'au dernier événement, copiez (Ctrl+C), collez dans la zone de gauche (Ctrl+V). Le courrier de droite s'écrit tout de suite. Chaque numéro de jour, nom d'événement et heure est lu ("8pm" devient "8 PM"). Le mois ne figure pas dans la copie, le premier numéro de jour est donc pris comme la date portant ce numéro la plus proche d'aujourd'hui.
- **Afficher : 7 prochains jours** (par défaut) ne garde que les événements d'aujourd'hui jusqu'au même jour la semaine suivante, de sorte que coller un mois entier donne quand même une semaine. **Tout le texte collé** les garde tous.
- Le courrier de droite est écrit à partir du **modèle de courrier** de la guilde et peut être modifié à la main. Le compteur indique combien des 700 caractères d'un courrier de guilde sont utilisés (les codes couleur et l'icône comptent aussi). **Aperçu** le montre avec ses couleurs et son icône, comme le jeu l'affiche, avec Envoyer... pour passer à l'envoi. Si le courrier dépasse 700 caractères, il est ajusté : d'abord les jours sans événement sont retirés, puis les couleurs des titres des jours, puis l'icône. Vos événements et vos notes ne sont jamais coupés, et la ligne sous le courrier dit ce qui a été retiré.
- **Modifier le modèle** (pour chaque guilde) : **Objet** ({dates} devient les dates de la semaine, comme Dec 16-19), **Fuseau horaire**, **Dernières lignes** (atténuées), **Invitation Discord** ({invite} dans les dernières lignes ; une ligne avec {invite} est omise tant qu'elle est vide), **Ligne d'en-tête** ({guild} devient le nom de la guilde), **Apparence** (Par jour : un en-tête [Wednesday, Dec 16] par jour avec ses événements dessous ; Jours en bannière : en-têtes == WEDNESDAY, DEC 16 == ; Agenda : le nom du jour avec ses événements en retrait dessous ; Heure d'abord : 8 PM  -  Wed Dec 16  -  événement ; Compact : une ligne par jour, ses événements joints par / ; Une ligne par événement : "Wed Dec 16, 8 PM Central - Wednesday Training Trial". Tous sauf le dernier indiquent le fuseau horaire une fois, à la fin. **Jours vides** : les omettre, ou les afficher avec « Aucun événement » pour que le courrier couvre toute la semaine), **Couleurs** (une couleur de titre pour l'en-tête, les en-têtes de jour et l'objet, et une couleur de note pour les libellés des notes du haut : Violet Fury, or, bleu ciel, vert, sarcelle, rouge, orange, rose, blanc, argent ou aucune) et **Icône** (Calendrier, Guildes, Héraldique, Succès, Étoile de champion, Courrier, Logement, Bouclier de tank, une bannière d'alliance ou aucune, en taille Petite, Moyenne ou Grande).
- **Notes en haut** (côté gauche, cette semaine seulement) : des lignes comme « Spécial : chasse aux captures d'écran des fêtes (voir Discord) » vont en haut du courrier, le mot avant les deux-points en couleur. Elles ne sont pas enregistrées dans le modèle, et Effacer les vide.
- **Guilde** et **Rangs** choisissent qui le reçoit : tous les rangs, ou seulement les rangs que vous cochez. Seuls les rangs ayant la permission **envoyer et supprimer le courrier de guilde** du jeu peuvent envoyer ; les guildes où le vôtre ne le peut pas sont atténuées.
- **Envoyer le courrier de guilde** demande d'abord, puis envoie un courrier de guilde avec le courrier de guilde du jeu. Le dernier courrier hebdomadaire envoyé par le Toolset dans cette guilde est d'abord supprimé, il n'y en a donc jamais qu'un. Les courriers que vous avez écrits vous-même ne sont jamais touchés. Une guilde peut avoir 5 courriers de guilde à la fois, et chacun dure 14 jours.
- **Rappel** (pour chaque guilde, désactivé au départ) : **Chaque semaine** un jour donné, ou **Chaque mois** à une date (du 1er au 28, ou Dernier jour), à une heure de votre propre horloge. À l'échéance, une petite fenêtre propose **Ouvrir**, **Plus tard aujourd'hui** (redemande dans 2 heures) et **Passer cette fois**. Si vous n'étiez pas connecté à ce moment-là, elle apparaît à votre prochaine connexion. Envoyer le courrier compte comme fait. Il n'envoie jamais rien de lui-même.

## Calendrier

Le calendrier sesh de votre guilde dans Guild Toolset : une grille mensuelle comme celle de sesh, chaque événement coloré selon son type (épreuve, donjon, JcJ, social). Survolez un événement pour un coup d'œil, cliquez dessus pour les détails à droite.

**Vidéo :** voyez comment le calendrier, sesh et l'onglet Événements fonctionnent ensemble. [Voir sur YouTube](https://www.youtube.com/watch?v=VsZIev_NruY) (en anglais).

- **Affichage :** Mois ou Liste. **Afficher :** Tout, ou un type. **Guilde :** le calendrier de quelle guilde.
- **Détails de l'événement :** Ouvrir dans Événements (lire ses inscriptions), Publier dans la discussion de guilde, Copier pour Discord (les heures s'affichent dans le fuseau de chaque lecteur), Inviter les inscrits.
- **Ce soir dans le chat :** met « Tonight: ... » dans votre ligne de discussion de guilde. Vous appuyez sur Entrée.
- **Mettre à jour le Message du jour... :** écrit les événements à venir dans le Message du jour de la guilde, après avoir demandé. Seul le bloc écrit par Guild Toolset est remplacé ; le reste du message reste.
- **Courrier de guilde hebdo :** remplit Communications > Courrier de guilde > Événements de la semaine à partir du calendrier.
- **Coller le calendrier :** marche toujours sans l'assistant : copiez le calendrier du site sesh et collez-le.

### Assistant de calendrier

Les addons ne peuvent pas aller sur Internet, donc un petit assistant Windows lit sesh pour Guild Toolset. Installez-le une fois :

1. Dans Discord, tapez `/link` dans n'importe quel canal du serveur de votre guilde. Sesh répond avec le lien de votre calendrier. Gardez-le privé.
2. En jeu : onglet Calendrier > **Lien Sesh...**, collez le lien, et dites oui au rechargement.
3. Prenez [Fury's Tools](https://toolset.furyous.me/windows-tools/), un programme Windows gratuit pour tous les addons Fury. Activez-y **Guild Toolset Calendar Helper** et ouvrez-le. **Read now** lit sesh une fois. **Run by itself** le lit toutes les 15 minutes, sans fenêtre.

**Inscriptions (facultatif) :** cliquez sur **Sign in to sesh** dans l'assistant : une petite fenêtre sesh s'ouvre, vous vous connectez avec Discord et cliquez sur votre serveur, et dès lors les inscriptions de chaque événement suivent, si bien que **Ouvrir dans Événements** remplit la feuille. La connexion dure 7 jours ; l'assistant vous prévient avant qu'elle n'expire.

Le jeu prend les nouveaux événements à votre prochaine connexion ou `/reloadui`. Chaque PC garde sa propre copie, donc plusieurs officiers peuvent le faire tourner.

## Questions

**Va-t-il chasser, mettre en liste noire ou inviter des gens de lui-même ?**  
Rien ne se passe tant que vous ne l'activez pas. La rétrogradation auto est la seule chose qui change les rangs. Les renvois, la liste noire et les annonces de Recherche de groupe demandent toujours votre clic, et les renvois et mises en liste noire demandent confirmation. Quelques autres choses peuvent tourner toutes seules, chacune avec son propre interrupteur, désactivé au départ : inviter quelqu'un qui tape votre code d'invitation d'événement et exclure du groupe les membres hors ligne (onglet Invitation auto), inviter quelqu'un qui chuchote un mot-clé de recrutement (Inviter automatiquement sous Recrutement), envoyer le courrier de bienvenue, envoyer le courrier de rétrogradation après une rétrogradation auto, ajouter les sauteurs à la liste de surveillance, et envoyer les confirmations de tickets de tombola quand un paiement arrive.  

**Je viens de l'installer et j'ai déjà une pile d'alertes. A-t-il fait quelque chose ?**  
Non. La première fois, il remonte 30 jours en arrière pour que vous puissiez examiner les anciens retraits. Rien n'est fait à personne pour ceux-là.  

**Pourquoi Avertir met-il le texte dans ma zone de chat au lieu de l'envoyer ?**  
Les addons ne peuvent pas envoyer de messages de chat. Appuyez sur Entrée pour l'envoyer. Les courriers s'ouvrent remplis et vous appuyez sur Envoyer.  

**Mes banquiers sont sans cesse signalés.**  
Cochez leur rang sous **Ignorer ces rangs** ou ajoutez leur @nom sous **Ignorer ces @noms** dans les règles de cette guilde (page Règles de guilde), puis tapez `/fgt reset`.  

**Je ne vois pas de section Règles pour ma guilde.**  
Cochez-la sous Guildes dont recevoir les alertes dans les paramètres de Guild Toolset (ou dans le guide Commencer ici) et rechargez. Les sections Règles pour se trouvent sur la page Règles de guilde.  

**Pourquoi Espace en banque affiche-t-il « pas encore compté » ?**  
Le jeu n'indique le remplissage d'une banque de guilde que lorsqu'elle est ouverte. Ouvrez chaque banque de guilde une fois.  

**Dois-je être en ligne pour qu'il fonctionne ?**  
Les addons ne tournent que lorsque vous êtes connecté. Tout ce qui s'est passé pendant votre absence est pris en compte à votre prochaine connexion.  

**Mon rang peut-il utiliser les menus ?**  
Les menus font ce que le jeu permet à votre rang. Si votre rang ne peut pas rétrograder, chasser ou inviter dans cette guilde, le jeu ne le permettra pas.  

## Plus de Fury

- [Fury's Account Sync](https://www.esoui.com/downloads/info5106.html) : alignez vos autres comptes de ce PC sur votre compte principal : réglages, touches, réglages d'addons et builds.
- [Fury's Addon Test Bench](https://www.esoui.com/downloads/info5329-FurysAddonTestBench.html) (alpha) : pour les auteurs d'addons et les curieux : quel addon provoque des erreurs, et lequel coûte du temps.
- [Fury's Armory Toolset](https://www.esoui.com/downloads/info5236-FurysArmory.html) : plus de builds que l'arsenal n'a d'emplacements : des variations illimitées de compétences, barres, attributs, équipement et points de champion, chargées avec une liste de contrôle pas à pas.
- [Fury's Character Toolset](https://www.esoui.com/downloads/info5078.html) : chaque personnage sur un seul tableau : lignes de compétences, artisanat, recherche, commandes quotidiennes, bourse et équipement.
- [Fury's Command Center](https://www.esoui.com/downloads/info5131.html) : une petite bande de compteurs en direct venant de tous vos addons Fury (candidatures, alertes de banque, commandes, place dans le sac et plus), et une fenêtre avec une carte pour chacun.
- [Fury's DPS Toolset](https://www.esoui.com/downloads/info5271-FurysDPSToolset.html) (bêta) : pour les DPS : une barre de rotation qui montre votre prochaine compétence, une relecture de votre rotation après chaque combat, et deux feuilles qui disent quoi corriger en premier.
- [Fury's Healer Toolset](https://www.esoui.com/downloads/info5265.html) (bêta) : pour les soigneurs : les bonus de groupe d'un coup d'œil, des alertes pour ce dont le groupe a besoin, et une analyse de chaque combat et de chaque mort.
- [Fury's Inventory Toolset](https://www.esoui.com/downloads/info5099.html) : chaque objet que vous possédez dans une seule liste, sur tous vos personnages, la banque et vos maisons, avec export vers Excel.
- [Fury's Quality of Life](https://www.esoui.com/downloads/info5115.html) : un addon plein de petites aides : des corvées faites pour vous, des alertes à temps, moins de fenêtres de confirmation, vos propres barres et fenêtres, et un chat qui a de la mémoire.
- [Fury's Tank Toolset](https://www.esoui.com/downloads/info5134-FurysTankTools.html) : pour les tanks : un avertissement quand votre cible n'est pas provoquée, une liste de provocations avec minuteurs, une jauge, votre atténuation face aux plafonds, et un bilan complet de chaque combat enregistré.

Tous gratuits ici sur ESOUI et dans Minion.  

## Bugs, idées et source

Les rapports de bugs et les idées sont les bienvenus dans les commentaires.  
Code source : [GitHub](https://github.com/AlbertHoffpauir/FurysGuildToolset)

<!-- md-only -->
## Remerciements

- L'historique de guilde est lu via **LibHistoire** de sirinsidiator (Artistic License 2.0).
- Les pages de paramètres utilisent **LibAddonMenu-2.0** de Seerah et sirinsidiator.
- Les menus du clic droit utilisent **LibCustomMenu** de votan.
- Détails de l'API du jeu tirés du wiki ESOUI et du code source de l'interface d'ESO de ZeniMax.
- Merci à Dack pour ses retours de relecture de code sur la bonne façon de lire l'historique de guilde.
- La tournée des zones (onglet Recruter) part de l'idée de **AutoRecruit** de peniku8 et SirNightstorm. Le code est le mien ; merci pour l'idée.
- Le regroupement de la banque de guilde part de l'idée de **Roomba** de Masteroshi430, Wobin, CrazyDutchGuy, Ayantir et silvereyes. Le code est le mien ; merci pour l'idée.
- Les messages enregistrés étaient d'abord mon propre addon séparé, « Fury's Guild Crier », et fait maintenant partie de cette boîte à outils.
- Licence : libre d'utilisation et de partage à des fins non commerciales sous la **PolyForm Noncommercial License 1.0.0** (le fichier LICENSE sur GitHub). Le vendre, ou tout autre usage commercial, nécessite une licence séparée de ma part : envoyez-moi un message privé sur ESOUI.
<!-- /md-only -->

## Licence

Libre d'utilisation et de partage à des fins non commerciales sous la **PolyForm Noncommercial License 1.0.0** (le fichier LICENSE sur GitHub). Le vendre, ou tout autre usage commercial, nécessite une licence séparée de ma part : envoyez-moi un message privé sur ESOUI.

## Disclaimer

This Add-on is not created by, affiliated with or sponsored by ZeniMax Media Inc. or its affiliates. The Elder Scrolls® and related logos are registered trademarks or trademarks of ZeniMax Media Inc. in the United States and/or other countries. All rights reserved.
