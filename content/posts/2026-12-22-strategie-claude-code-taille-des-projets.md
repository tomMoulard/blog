---
title: "Ma stratégie Claude Code : tout est une question de taille"
author: Guillaume Moulard
categories: ["AI", "Developer Tools", "Automation"]
date: 2026-12-22T00:00:00.000+02:00
tags: [vibe coding, IA, Claude Code, agents, subagents, skills, CLAUDE.md, wikipedia2book, pi-appliance, nautilink, roadlink, "ai-agents", "developer-tools", "claude"]
draft: false
type: "post"
url: "/posts/strategie-claude-code-taille-des-projets"
---

# Ma stratégie Claude Code : tout est une question de taille

Teaser : la méthode qui fait gagner un facteur 40 sur un petit projet vous fait perdre du temps sur un gros, et inversement. Voici comment la mienne a changé en cinq semaines.

Il y a un mois, j'écrivais [mon retour d'expérience de vieux bonhomme sur le vibe coding](/posts/rex-vibe-coding-old-man). Je décrivais une méthode en cinq étapes : spécification, questions, TODO, sous-tâches, tests. Je la croyais stable.

Elle ne l'était pas. Depuis, j'ai lancé deux gros projets, [NautiLink](https://github.com/gmoulard/nautilink) et [Roadlink](https://github.com/gmoulard/roadlink), et ma méthode a été réécrite plusieurs fois. Chaque réécriture avait la même cause : **le projet avait grossi, et ce qui marchait avant ne marchait plus.**

Cet article raconte cette évolution, avec ses points forts et ses points faibles. Le fil rouge est simple : il n'y a pas une bonne stratégie avec Claude Code, il y a une stratégie adaptée à la taille de ce que l'on construit.

## Avant : un assistant dans la fenêtre

En 2025, l'IA est pour moi un collègue qu'on interroge : Cursor et Terraform, Amazon Q et les Lambda, puis un premier [workflow à sous-agents avec opencode](/subagentic-workflow-opencode) et une relecture automatique avec CodeRabbit. Je donne un morceau de tâche, je récupère un morceau de code, je recolle.

Ici, le projet tient dans ma tête, donc aucune stratégie n'est nécessaire. Le point faible, c'est que **je suis le seul à tenir le contexte** : l'IA oublie tout d'une conversation à l'autre, et c'est moi qui assure la cohérence.

## Petit projet : Wikipedia2Book, un fichier suffit

[Wikipedia2Book](https://github.com/gmoulard/wikipedia2book) est mon premier projet vraiment mené avec Claude Code. Il pèse aujourd'hui environ 14 000 lignes de Python et 11 000 de JavaScript. Tout le contexte tient dans un seul fichier : le `CLAUDE.md`, que Claude Code relit à chaque session.

Mon `CLAUDE.md` y raconte l'application, ses principes à ne jamais casser (serveur sans état, politique de Wikimédia sur les téléchargements, limites de requêtes), où se trouve chaque module et comment lancer les tests. À côté, une spécification fonctionnelle et une spécification technique qui font foi.

Ce que ça donne de bien :

- **Zéro cérémonie.** Je décris une fonctionnalité le matin, elle est écrite, testée et en ligne le soir.
- **Le `CLAUDE.md` joue le rôle d'une mémoire d'équipe.** Quand un piège est découvert (« ne pas revenir à `prop=links`, ça réintroduit le bug »), il est écrit une fois et ne se reproduit plus.
- **Une trentaine de fichiers de tests** vérifient ce que l'IA a fait, à ma place.

Ce que ça donne de moins bien : à force d'y ajouter des règles, le `CLAUDE.md` est devenu un monstre. Certains paragraphes font plusieurs centaines de mots et décrivent un module entier. Chaque session le relit en entier, donc **chaque session paie cette taille en jetons**. Et plus il grossit, moins l'IA applique chaque règle avec la même attention. C'est la première limite de la méthode : un seul fichier de contexte ne passe pas à l'échelle.

## Projet moyen : pi-appliance, ajouter un plan

[pi-appliance](https://github.com/gmoulard/pi-appliance) ([site](https://www.pi-appliance.com/)), qui transforme un Raspberry Pi en petit serveur personnel, est plus grand : environ 70 000 lignes de Go et 20 000 de JavaScript, du système, du réseau, de la sécurité, du matériel. Un fichier de contexte ne suffit plus. Il faut un **plan**.

C'est là que naît la méthode de mon premier article : une `specification.md`, des questions posées par l'IA pour combler les trous, puis un `TODO.md` découpé par thèmes et par ordre de construction, chaque ligne ayant un identifiant. Claude ne reçoit plus « fais le projet », mais « fais cette ligne, qui réalise cette section de la spécification ».

Ce que ça apporte : le travail devient **reprenable**. Je peux m'arrêter, revenir trois jours plus tard, et n'importe quelle session sait où nous en sommes en lisant le TODO.

Ce que ça coûte : la spécification doit rester vraie. Dès que le code avance sans elle, elle devient un mensonge, et l'IA, qui la croit, produit du code cohérent avec le mensonge. Il a fallu inventer des règles de synchronisation, puis un skill pour les appliquer.

## Gros projet : NautiLink, il faut un système

[NautiLink](https://github.com/gmoulard/nautilink) est un autre ordre de grandeur : une application mobile (Android et iPhone), une application web, un serveur, un site de présentation, et une spécification complète. En lignes brutes, tests compris : plus de 50 000 de Go pour le serveur, plus de 60 000 de Dart pour l'application, et environ 18 000 lignes de Markdown de documentation.

À cette taille, ce qui casse n'est plus le code, c'est **la cohérence entre tout ce qui entoure le code**. J'ai donc construit un système, par étapes.

### La spécification devient la source de vérité

Le dépôt contient des règles métier numérotées (`RG-NAV-05`), des questions ouvertes (`Q-12`), des décisions datées (`D-07`, plusieurs centaines aujourd'hui) et un ordre de priorité explicite en cas d'écart : les règles d'abord, puis les décisions, puis le cahier des charges. La consigne la plus importante est la plus courte : **un écart entre deux documents est un défaut, il faut le signaler et le corriger, jamais choisir en silence.**

Une règle n'est écrite qu'à un seul endroit, les autres documents la citent par son identifiant. Et si le comportement n'est pas décidé, l'IA n'a pas le droit de l'inventer : elle me pose la question, ma réponse devient une décision tracée, et la règle est écrite ensuite.

### Une action, une fiche, un commit

Le TODO tient sur une ligne par action. Le détail vit dans une fiche à part, avec l'objectif, les critères d'acceptation et un compte rendu. Il y en a plusieurs centaines. Les actions sont groupées en lots, et chaque action donne un commit.

Les états sont précis : `[~]` en cours, `[x]` fait. Et un état que j'ai ajouté exprès, `[?]` : toutes les vérifications automatiques sont passées, **il ne reste qu'un constat humain**. Je ne veux pas que l'IA coche « terminé » à ma place pour une chose que seul un humain peut juger, par exemple le rendu sur un vrai téléphone.

### Des agents qui se répartissent le travail

Plutôt que de tout faire dans une session géante, j'ai séparé les rôles :

- un agent `todo` qui orchestre un lot et ne rend que des comptes rendus courts ;
- un agent `developpeur` qui réalise **une seule** action ;
- un agent `testAndDoc` qui relit le travail, ajoute les tests, vérifie la sécurité et met la documentation à jour.

Le principe est de **donner à chaque agent un petit contexte**, pas le projet entier. C'est aussi ce qui protège mon budget : pour l'agent d'orchestration, j'ai demandé un effort de raisonnement faible, parce que son travail est de dispatcher, pas de réfléchir.

### Des skills partagés entre les dépôts

Les règles qui se répètent d'un projet à l'autre sont sorties des projets : style de code, synchronisation de la spécification, publication d'une version, déploiement, gestion du TODO, et un skill qui sert à demander des précisions plutôt que de deviner. Ils vivent dans un dépôt à part, [claude_skills](https://github.com/gmoulard/claude_skills), inclus comme sous-module dans chaque projet.

Toute la méthode (TODO, lots, fiches, identifiants, agents, versions) est décrite dans une [note technique de gestion](https://github.com/gmoulard/claude_skills/blob/main/docs/note-technique-gestion_fr.md).

Chaque projet ne garde dans son `CLAUDE.md` que **ses paramètres propres** : où est le fichier de version, quelle commande lance les tests, quelle branche est la production. Les skills restent génériques.

### Les problèmes de passage à l'échelle, et comment je les ai réglés

Chaque règle de ce système vient d'un incident :

- **Des conflits de numéros.** Quand plusieurs sessions et plusieurs agents travaillent en parallèle, ils attribuent le même `D-453` à deux décisions. Les nouveaux identifiants sont donc horodatés, par exemple `D-19dec26-16:31-810`, et les anciens restent tels quels, jamais renumérotés.
- **Des versions oubliées.** Ce que j'appelle la « version continue » : tout commit qui change un composant déployé change aussi sa version, dans le même commit, sans que je le demande.
- **Du travail qui part dans tous les sens.** Je dépose mes idées en vrac dans un fichier de boîte de réception. Avant de travailler, l'agent le lit, transforme chaque demande en action ou en question, puis la retire du fichier.

## Ma stratégie de TODO

Le TODO est le cœur du système : c'est lui qui permet à une session qui ne sait rien de reprendre le travail. Mes règles tiennent en huit points.

1. **Une action = une ligne dans `TODO.md`, une fiche dans `item/`.** La ligne se lit d'un coup d'œil : état, identifiant, intitulé, section de la spécification et « Dépend de ». Tout le détail (objectif, périmètre, critères d'acceptation, tests attendus, compte rendu) est dans la fiche. Un agent ne lit que les fiches des actions qu'il traite, jamais le TODO entier.
2. **Des critères d'acceptation vérifiables.** Une action sans critère ne peut pas être déclarée terminée. Une fiche ne se supprime jamais, même après abandon.
3. **Cinq états, dont un pour l'humain.** `[ ]` à faire, `[!]` bloqué (avec la raison), `[~]` en cours, `[?]` à valider par une personne, `[x]` réalisé et validé. Règle d'or : on ne coche jamais `[x]` sans avoir constaté chaque critère.
4. **Les tests d'abord, le constat humain ensuite.** Quand toutes les vérifications automatiques sont passées, l'action passe en `[?]` et sa ligne part dans `Todo-a-valider.md`. Elle ne passe en `[x]` dans `Todo-done.md` qu'après mon constat, sur un vrai appareil.
5. **Des lots.** Un lot `LOT-n` regroupe 2 à 8 actions cohérentes (mêmes fichiers, même sujet), réalisables d'un seul tenant par l'agent. Une action appartient à un seul lot, et un lot ne dépend que de lots précédents. Je demande ensuite simplement : « Réalise LOT-3 avec l'agent todo ».
6. **Une boîte de réception.** Je note mes idées en vrac dans `Todo-ithem-for-todo.md`. Avant de travailler, l'agent transforme chaque ligne en action ou en question, puis la retire du fichier. Le fichier est vide en fin de travail.
7. **Un commit par action, TODO compris.** Le TODO et la fiche changent dans le même commit que le travail. L'historique Git raconte donc l'avancement.
8. **Trois fichiers, trois vues.** `TODO.md` pour ce qui reste, `Todo-a-valider.md` pour ce qui attend mon constat, `Todo-done.md` pour l'historique. Le TODO reste court, donc peu coûteux à relire.

Une ligne ressemble à ceci :

```markdown
- [ ] **[TODO-6may26-22:12-583](item/TODO-6may26-22h12-583.md)**: <action> (<section de la spécification>). Dépend de : TODO-6may26-20:00-101.
```

## Mes règles de nommage

Un nom bien choisi coûte zéro jeton et évite des erreurs. Mes règles :

**Les identifiants**

| Objet | Forme | Exemple |
|---|---|---|
| Règle métier | `RG-<DOMAINE>-<nn>` | `RG-NAV-05` |
| Scénario de test | `TS-<DOMAINE>-<nn>` | `TS-SOS-03` |
| Question ouverte | `Q-<horodatage>` | `Q-21dec26-08:57-47` |
| Décision | `D-<horodatage>` | `D-19dec26-16:31-810` |
| Action du TODO | `TODO-<horodatage>` | `TODO-6may26-22:12-583` |
| Lot | `LOT-n` | `LOT-3` |

- **Horodatage :** `<jour><mois><année>-<heure:minute>-<aléa>`, avec le jour sans zéro, le mois en trois lettres anglaises minuscules, l'année sur deux chiffres, l'heure en UTC et un aléa de 0 à 999. Il se prend à la création avec une commande, jamais à la main. Il remplace « le numéro suivant », qui créait des conflits entre agents en parallèle.
- **Jamais renumérotés, jamais réutilisés.** Les anciens identifiants (`D-453`, `TODO-4.88`) restent tels quels, sans conversion. Une règle abandonnée est barrée avec un renvoi vers la décision, une décision n'est jamais modifiée après coup, et une action abandonnée est cochée avec la raison.
- **Une ancre HTML en minuscules** à l'endroit où l'identifiant est défini (`<a id="rg-nav-05"></a>`), pour les liens entre fichiers.
- **Une information, un seul endroit :** une règle est écrite une fois, les autres documents la citent par son identifiant.
- **Entre dépôts,** le préfixe `NL-` pour citer une règle de NautiLink (`NL-RG-PAR-15`).

**Les fichiers**

- Minuscules, sans accents ni espaces, avec un préfixe numérique pour l'ordre de lecture (`02-regles-metier.md`). Les exceptions sont connues : `TODO.md`, `Todo-done.md` et `Todo-ithem-for-todo.md`.
- Le nom d'une fiche reprend l'identifiant, avec `h` à la place de `:` (`TODO-6may26-22h12-583.md`), car le `:` est interdit sous Windows.

**Le vocabulaire**

- Un glossaire fait foi : si un mot n'y est pas, on l'y ajoute avant de l'employer. Chez NautiLink, *ami* a remplacé *suiveur* et *contact SOS*.
- Les libellés d'interface sont écrits entre guillemets français, tels qu'affichés : « Démarrer navigation ».
- Les versions ont chacune leur numéro par composant (serveur, application, site), et la version change dans le commit qui change le composant.

Le but de ces règles est qu'un agent qui arrive sans mémoire puisse retrouver n'importe quelle information avec une recherche de texte, et qu'aucune décision ne se perde.

## Plusieurs projets qui partagent un serveur : Roadlink

[Roadlink](https://github.com/gmoulard/roadlink) est une seconde application, qui réutilise le serveur de NautiLink. C'est un nouveau cas de figure : **un projet dépend de la spécification d'un autre**.

La solution est dans la convention. Une règle commune reste dans NautiLink et se cite avec le préfixe `NL-` (`NL-RG-PAR-15`). Dans l'ordre de priorité, les règles de NautiLink arrivent juste après celles de Roadlink. Et une consigne de sécurité : la branche principale de NautiLink met le serveur de production à jour, donc on y travaille sur une branche et on n'y fusionne jamais sans mon accord.

Une [documentation technique](https://github.com/gmoulard/NautiLink-techDoc), publiée à part, est regénérée à chaque modification de la documentation de NautiLink.

## Je ne suis pas le seul à construire

Ma méthode doit aussi s'adapter à un monde où tout le monde construit. Dans [« We're all building sailing software now? »](https://www.blur.se/2026/12/19/vibe-coding-sailing-software/), publié le 19 décembre 2026, le blog suédois blur.se mesure la vague dans un domaine précis : les logiciels de voile.

![Nouveaux dépôts GitHub par semaine : 12 en 2024, 91 entre le 5 octobre et le 13 décembre 2026 ; croissance d'environ 8 fois pour la voile, 6 fois pour le golf et le sport automobile](/img/vibe-coding-explosion-fr.svg)

- **Environ 91 nouveaux dépôts GitHub publics par semaine** parlaient de voile sur les dix dernières semaines (909 dépôts du 5 octobre au 13 décembre 2026), contre environ 12 par semaine en 2024 : presque **huit fois plus**.
- Le golf et le sport automobile ont progressé presque autant, **environ six fois**, sur la même période : ce n'est donc pas propre à la voile.
- Strava indiquait le 1er juin 2026 avoir **241 000 développeurs** sur son API, contre 185 000 un an plus tôt, et des demandes d'accès au programme développeurs en hausse de **448 %** depuis le début de l'année.
- Côté bateau, Signal K, le serveur ouvert de données de bord, comptait **752 extensions et applications** au 15 décembre 2026, dont 302 avaient publié une version dans les 90 derniers jours. Le blog a recensé **1 425 outils** dans un annuaire.

Il faut lire ces chiffres avec prudence : ils viennent d'une recherche par mots-clés dans l'API de GitHub, et l'auteur précise lui-même que ces mots attrapent aussi quelques dépôts qui parlent d'autre chose.

L'auteur, qui est investisseur dans des start-ups logicielles, en tire une conclusion que je trouve juste : quand n'importe qui peut construire l'outil, **le code n'est plus ce qui protège un produit**. Il reste les données, la diffusion, la confiance et la responsabilité, surtout pour un logiciel qui peut aider à conduire un bateau de nuit. L'IA écrit le code, mais pas le support, ni la confiance, ni la distribution.

Cela rejoint ce que je constate : écrire du code n'est plus la partie difficile. NautiLink, mon application pour la navigation en mer, est une goutte dans cette vague, et c'est pour cela que je passe autant de temps sur les règles, les tests et le constat sur le terrain.

## Le tableau d'ensemble

| Taille | Exemple | Ce qui tient le projet | Le piège |
|---|---|---|---|
| Une tâche | script, Terraform, Lambda | ma tête | je suis le seul à tenir le contexte |
| Petit | Wikipedia2Book | un `CLAUDE.md` et une spécification | le fichier enfle, chaque session le paie |
| Moyen | pi-appliance | spécification, TODO par thèmes | la spécification dérive du code |
| Gros | NautiLink | règles, décisions, fiches, agents, skills | le coût de la cérémonie et des jetons |
| Plusieurs projets | Roadlink + NautiLink | préfixes et priorités entre dépôts | une règle copiée qui diverge |

## Les points forts

- **La reprise.** Un projet arrêté trois semaines se rouvre sans perte, parce que tout est écrit : l'état, les décisions et la raison des décisions.
- **La traçabilité.** Pour toute règle, je peux retrouver la question posée, ma réponse, la décision et le commit.
- **Des réponses plus précises.** Une IA à qui l'on interdit d'inventer pose de meilleures questions.
- **La qualité de finition.** Sécurité, bancs d'essai, documentation et tests : tout ce que je ne prenais pas le temps de faire avant fait maintenant partie du processus.

## Les points faibles

Il faut aussi être honnête sur ce qui ne va pas.

- **Les jetons.** Plus il y a d'agents, de fiches et de documents à relire, plus ça coûte. Le système réduit le contexte de chaque agent, mais il multiplie leur nombre. Je n'ai pas fini d'optimiser.
- **La cérémonie.** Pour corriger une faute de frappe, passer par une fiche, un lot et une validation est absurde. À cette taille, un système conçu pour un gros projet est un frein. Je l'ai appris à mes dépens.
- **La dérive documentaire.** Tout le système repose sur une documentation fidèle au code. Il suffit qu'une règle soit mise à jour d'un côté et pas de l'autre pour que l'IA suive la mauvaise. Je passe un temps non négligeable à détecter les écarts.
- **Le `CLAUDE.md` qui grossit.** Même avec les skills, mes fichiers de contexte restent longs. Ils ont besoin d'un vrai ménage, et je ne l'ai pas encore fait.
- **Le terrain reste humain.** L'IA vérifie que le code fait ce qui est écrit. Savoir si ce qui est écrit sert à quelque chose, sur un vrai bateau, avec un vrai téléphone, reste à ma charge. D'où l'état `[?]`.
- **Une dépendance forte à ma façon de faire.** Ces conventions sont les miennes. Un autre développeur y entrerait difficilement sans explications.

## Ce que j'en retiens

La leçon la plus utile de ces cinq semaines est la suivante : **la bonne question n'est pas « quelle est la meilleure méthode avec Claude Code ? », mais « quel est le plus petit système qui garde mon projet cohérent à cette taille ? »**.

- Pour un script ou un petit outil : rien, une conversation suffit.
- Pour un petit projet : un `CLAUDE.md` court et une spécification.
- Pour un projet moyen : ajoutez un TODO et des skills.
- Pour un gros projet : des règles numérotées, des fiches, des agents aux rôles séparés, et un humain qui valide.

Ce n'est pas une progression qu'il faut suivre jusqu'au bout. C'est un curseur. Chaque couche que j'ai ajoutée avait une raison précise, et chaque couche coûte des jetons et du temps. Si votre projet ne souffre pas du problème qu'elle résout, ne l'installez pas.

Je continue à adapter ma méthode. La prochaine étape est de faire le ménage, et peut-être de construire, comme dans le travail de pstack évoqué dans mon précédent article, un environnement où les agents peuvent vérifier eux-mêmes leur travail. Le vieux bonhomme n'a pas fini d'apprendre.

Pour aller plus loin, les dépôts : [Wikipedia2Book](https://github.com/gmoulard/wikipedia2book), [pi-appliance](https://github.com/gmoulard/pi-appliance), [NautiLink](https://github.com/gmoulard/nautilink), [Roadlink](https://github.com/gmoulard/roadlink) et [claude_skills](https://github.com/gmoulard/claude_skills) (les skills). Et pour le système en détail, la [note technique de gestion](https://github.com/gmoulard/claude_skills/blob/main/docs/note-technique-gestion_fr.md).
