---
title: "Vibe coding: an old-timer's feedback"
author: Guillaume Moulard
categories: ["AI", "Developer Tools", "Code Quality", "Automation"]
date: 2026-11-20T00:00:00.000+02:00
tags: [vibe coding, IA, Claude Code, wikipedia2book, pi-appliance, wikipedia, "code-review", "automation", "ai-agents", "developer-tools", "code-quality", "meta-programming", "claude", "copilote", "subagents", "Made In Dauphine",  "Eric Voltzenlogel"]
draft: false
type: "post"
url: "/en/posts/rex-vibe-coding-old-man"
---

# Vibe coding: an old-timer's feedback

Teaser: is your coding velocity 1, 16 or 40???

I started in computing at a time when HTML existed only in Tim Berners-Lee's laboratory at CERN in Geneva. Since then I have lived through several decades of technological change, each with its share of promises, breaks and, sometimes, alarming predictions about the imminent disappearance of the developer's job.

I saw the arrival of **higher-level programming languages**, which gradually moved developers away from hardware and low-level constraints. What once required deep knowledge of the machine could now be expressed in a few instructions. Some already saw a devaluation of the profession; it was mostly a release of time spent on the most technical tasks.

I also knew the **4GLs (fourth-generation languages)**. With tools like SQL, Oracle Forms or Informix-4GL, the ambition was no longer to program every instruction, but to describe what you wanted and let the tool take care of part of the mechanics. We were gradually moving from imperative programming, where you had to explain to the machine how to do it, to a declarative approach, where you expressed the expected result. Some were already announcing the end of the traditional developer. In reality, these tools mostly moved the developer's work towards data modelling, functional design and mastery of business rules.

Then came **integrated development environments and RAD (Rapid Application Development) tools**. I am thinking in particular of **NSDK from Nat System**, which offered a complete environment, a dedicated language, graphical components and mechanisms to quickly develop complex professional applications. You no longer started from a blank page to write every line of code: the environment provided much of the architecture and mechanisms needed. It was already a form of industrialization of software development, with a promise of productivity and standardization.

I then saw the rise of **frameworks and software libraries**. Why reinvent what already exists? We now had reusable components, proven application structures and ever more sophisticated tools. The developer became more of an assembler of software bricks, but also had to master ever more abstractions.

I lived through the revolution of **free software and Open Source**, which profoundly changed the way we work. Communities, code repositories and shared libraries made the developer a player in a collective ecosystem, able to build on the work of thousands of others.

The arrival of the **Web** was another major break. Computing went from a relatively closed world of centralized systems and applications reserved for specialists to an open and interconnected universe. We had to learn to think in pages, links, browsers, protocols and soon distributed applications.

Then **Cloud Computing** upended our relationship with infrastructure. No more need to own and physically administer servers: resources could be provisioned on demand, deployments automated and capacity scaled almost instantly. The job extended towards DevOps, architecture and system operations.

I also saw the successive promises of **No Code and Low Code**, which announced that everyone would soon be able to create their own applications without knowing how to program. Here again, the developer did not disappear. Their role moved towards design, integration, customization and managing the complexity that these tools could not handle.

All these changes have one thing in common: they automated part of the work, lowered some technical barriers and moved the developer's added value. They changed the tools, the methods and the expected skills, but they never removed the need to understand a problem, design a solution and guarantee its quality.

**Vibe coding**, with the arrival of artificial intelligence models able to produce code from natural-language instructions, is nevertheless a break of a different nature. For the first time, I no longer feel I merely have a better tool or one more level of abstraction. I feel I can directly multiply my ability to design, experiment and build.

It is the first time I feel truly **augmented** in my development practice.

Vibe coding is the latest revolution. But unlike the previous ones, I do not experience it only as a transformation of my profession: I experience it as an extension of my own abilities.

After all these years watching tools and methods evolve, I thought I had learned to put technological revolutions into perspective. This time, I must admit I am stunned.

## Last year: fumbling around

For a year, I started using AI in my daily developer life, at first quite occasionally. I asked it to modify a file, create a small function, write a script, produce Terraform code or develop an API. I took the result, integrated it into my development environment, tested, corrected and started again.

It was already useful. This colleague had a considerable advantage: it freed me from the constraints of syntax. No more need to keep in mind all the subtleties of a language, its conventions, libraries or quirks. I could concentrate more on the logic, the expected result and the problem to solve, rather than on the exact way to translate my intention into instructions the machine understands.

I saved time on repetitive tasks, I could explore technical solutions faster and I sometimes discovered approaches I would not have thought of spontaneously. But the experience was still fairly fragmented. The AI answered a request, produced a piece of code, then waited for the next one. It did not always have the overall context of the project, did not necessarily know the dependencies or existing conventions, and could propose solutions that were technically plausible but unsuited to the application.

So I remained the one who made the link between the different productions, who understood the architecture, checked consistency and handled integration. The AI assisted me in writing code, but did not yet really take charge of development.

With hindsight, I realize I was essentially using it as an improved code generator. I asked it to produce technical elements, without yet really entrusting it with the achievement of a goal. That is precisely what was about to change with vibe coding.

## Wikipedia2Book: twelve days, 370 changes

The trigger came in November 2026 with [Wikipedia2Book](https://wikipedia2book.toolforge.org/).

The starting point was modest. Wikipedia used to let you gather articles into a "book" and download it as a PDF. That feature was discontinued in 2017. I just wanted to gather into a single PDF the articles I had written about the wrecks of the roadstead of Saint-Pierre, in Martinique, sunk during the eruption of Mount Pelée in 1902. The idea fitted in one line: something like `cat pdf2 >> pdf1`.

Except that with these tools, adding one more feature is so easy that I added many: cover, table of contents, chapters, eight Wikimedia projects, twelve languages, volumes… Oops! Maybe that is too much!

The numbers:

- first line written on **7 November 2026**, from a specification first drafted with ChatGPT;
- version 1.0 online on Toolforge on **12 November**;
- in twelve days, **more than 370 changes and 13 versions**;
- about **12,000 requests** received between 12 and 17 November.

I told the story of the tool itself in a post on [Diff](https://diff.wikimedia.org/), the Wikimedia community blog. Here, I want to talk about the way of working.

What changed compared with the previous year is the harness: Claude Code is not a chat window, it is an environment where the AI reads all the code, modifies it, runs the tests and checks the result in a browser. A feature described in the morning is generally written, tested, documented and online by the evening.

Speed does not mean shortcuts: everything is in a [public repository](https://github.com/gmoulard/wikipedia2book/), every change is a readable commit, about thirty test files run before every deployment, and the specification follows the code.

## pi-appliance: two days

A quicker feedback this time: 2 days to bring to life an old idea that I had not managed to realize in 4 years!

Vibe coding is a real game changer here!

## Two projects to measure the change

To measure concretely what *vibe coding* changes in the way I develop, I relied on two quite different personal projects.

The first, [**Wikipedia2Book**](https://github.com/gmoulard/wikipedia2book), is a web application that composes PDF books from Wikipedia articles: searching, selecting and organizing the articles, structuring them into chapters and volumes, then generating the books.

The second, [**pi-appliance**](https://github.com/gmoulard/pi-appliance), is of a different nature. It turns a Raspberry Pi into a real personal appliance, able to host various services and make them reachable from the Internet. A much more cross-cutting project, touching software development, Linux, networking, security, administration and even hardware.

To put some figures on these achievements, I used [OctoCounts](https://octocounts.com), which analyzes GitHub repositories and counts lines of code with the Tokei tool.

On 20 November 2026, Wikipedia2Book represents **12,048 lines of code**, spread over 50 files and 9 languages. pi-appliance reaches **27,343 lines of code**, spread over 153 files and 10 languages. In total, that is nearly **40,000 lines of code**, in 203 files, not counting comments and blank lines.

The detailed reports are available here:

- [OctoCounts – Wikipedia2Book](https://octocounts.com/github/gmoulard/wikipedia2book/tree/main)
- [OctoCounts – pi-appliance](https://octocounts.com/github/gmoulard/pi-appliance/tree/master)

These counts give a snapshot of the code in each repository at a given moment. The measurement rules exclude in particular some directories identified as containing tests, documentation or generated code. It is therefore not a direct measure of productivity, but a first indicator of the size of the achievements.

### A few figures

| KPI on 20 November 2026 | Wikipedia2Book | pi-appliance | Together |
|---|---:|---:|---:|
| Lines of code (SLOC) | 12,048 | 27,343 | **39,391** |
| Comment lines | 1,587 | 3,680 | 5,267 |
| Total lines | 15,059 | 33,129 | **48,188** |
| Files analyzed | 50 | 153 | **203** |
| Languages | 9 | 10 | — |
| Average lines of code per file | 241 | 179 | 194 |

### Velocity: what the Git history says

To go beyond simply counting lines, I also analyzed the full Git histories of both projects. This measures the pace of development, the periods of activity and the frequency of integrated changes.

Wikipedia2Book was developed between 7 and 20 November 2026. In fourteen calendar days, the `main` branch recorded **409 commits**.

The case of pi-appliance is particularly interesting. The project had existed since 2018, but I had gradually abandoned it. I really picked it up again on the **morning of 19 November 2026**, at 7:49. In less than two calendar days, the `master` branch recorded **106 commits**: 56 on 19 November and 50 on 20 November.

It would therefore be misleading to compute pi-appliance's velocity since 2018. That date is the birth of the project, not its current development period. For this comparison, I only keep the restart period.

| Development KPI | Wikipedia2Book | pi-appliance |
|---|---:|---:|
| Start of the studied period | 7 November 2026 | 19 November 2026 |
| Last observed activity | 20 November 2026 | 20 November 2026 |
| Calendar duration | 14 days | 2 days |
| Commits on the main branch | **409** | **106** |
| Commits per calendar day | 29.2 | 53 |
| Days with activity | 14 | 2 |
| Current lines of code | 12,048 | 27,343 |

These figures must obviously be interpreted with caution: a commit does not necessarily correspond to a feature, nor to a comparable unit of work. They nevertheless give an interesting indication of the pace at which both projects evolved.

### What I really want to measure

The number of lines of code and the number of commits are not enough to assess velocity. What interests me more is the ability to turn an idea into an operational feature, then consolidate it into a usable product.

So I keep several complementary indicators to go further:

| KPI | What it measures | Why it is interesting |
|---|---|---|
| Commits per week and per month | Frequency of integrated changes | Measures the pace of activity |
| Features delivered per month | Number of identifiable new features | Measures functional throughput |
| Idea → feature delay | Time between the first trace of an idea and its availability | Measures speed of realization |
| Fixes / evolutions | Split between new features, fixes and refactoring | Measures the consolidation effort |
| Tests | Effort spent on validation | Assesses the quality of the result |
| Documentation | Evolution of technical and user documentation | Measures the level of finish |
| Versions published | Frequency of identified deliveries | Measures the ability to deliver regularly |

The commit messages, file changes and changelogs still need to be analyzed more finely to establish these indicators. I prefer not to give them figures until this classification is done.

### What I take from it

These two projects are complementary. Wikipedia2Book illustrates the rapid creation of a complete web application. pi-appliance shows that it is also possible to take up an old project, review its technical choices and give it a new dimension in a very short time.

What interests me in this feedback is ultimately not the number of lines written. It is the distance travelled between an idea and a working product. These two projects let me experiment with AI-assisted development at a scale large enough to meet the real subjects of software engineering: architecture, consistency, security, tests, documentation, ergonomics and maintenance.

And above all, to see that I can now complete projects that I would probably have left aside before, for lack of time or availability. The change is not measured only by how fast one writes code, but also by everything one becomes able to achieve.

## I am not alone: the explosion of projects

What I experience at my own scale also shows in the numbers. In [“We're all building sailing software now?”](https://www.blur.se/2026/12/19/vibe-coding-sailing-software/), published on 19 December 2026, the Swedish blog blur.se measures the wave in one specific field: sailing software.

![New GitHub repositories per week: 12 in 2024, 91 between 5 October and 13 December 2026; about 8 times growth for sailing, 6 times for golf and motor racing](/img/vibe-coding-explosion-en.svg)

- **About 91 new public GitHub repositories a week** were about sailing over the last ten weeks (909 repositories from 5 October to 13 December 2026), against about 12 a week in 2024: almost **eight times as many**.
- Golf and motor racing grew almost as fast, **about six times**, over the same period: it is not specific to sailing.
- On 1 June 2026, Strava said it had **241,000 developers** on its API, up from 185,000 a year earlier, and that applications to its developer program were up **448%** so far that year.
- On the boat side, Signal K, the open server for boat data, had **752 plugins and web apps** on 15 December 2026, and 302 of them had a release in the last 90 days. The blog listed **1,425 tools** in a directory.

These numbers should be read with care: they come from a keyword search in the GitHub API, and the author himself notes that the words also catch some repositories about other things.

The author, who invests in software start-ups, draws a conclusion that I find right: when anyone can build the tool, **code is no longer what protects a product**. What is left is data, distribution, trust and liability, especially for software that can help steer a boat at night. AI writes the code, but not the support, the trust or the distribution.

My own case is part of it: NautiLink, my application for sailing at sea, is one drop in this wave. It is also why I spend so much time on rules, tests and field checks: writing code is no longer the hard part.

## My method today, in five steps

With Wikipedia2Book, then with my next project, [pi-appliance](https://www.pi-appliance.com/) (turning a Raspberry Pi into a small personal server, for the general public), I ended up settling on a way of working. It comes down to five steps.

### 1. The product specification, in a Markdown file

Everything starts with a `specification.md` file: who the product is for, what it must do, what it does not do. No code, no technical choices at the start: the *what* and the *for whom*. For pi-appliance, the sentence that counts is: "the target audience is the general public; everything is done from a web console, without a command line".

This file is the reference. It lives in the repository, next to the code, and the AI reads it before every change.

### 2. Asking Claude to ask me questions

This is the step I underestimated most. Rather than asking "write this for me", I ask: "ask me all the questions needed to clarify this specification".

And the questions pour in: what minimum hardware? What happens if the user forgets their password? Are updates automatic? Should we ask before erasing the data of an uninstalled application?

Each answer becomes a decision, written in the specification. On pi-appliance, this step produced **about thirty decisions** before the first line of code: Go for the console, Pi 5, 4, 3 B+ and Zero 2 W, Wi-Fi access point at first boot, updates offered but never automatic, nightly backup, etc.

The AI is much better at finding the holes in a specification than at guessing what I have in mind.

### 3. A TODO by themes, in a Markdown file

Once the specification is stable, I have a `TODO.md` built, split by themes and in build order. For pi-appliance:

- **0. Repository cleanup** — the project had existed since 2018 as prototypes; the old had to be removed, the secrets lying around in the history changed, a licence chosen (AGPL-3.0);
- **1. Decisions** — all the answers from step 2, ticked one by one;
- **2. Stage 1 — Local**: the system image, the console, the application marketplace (Nextcloud, website, DokuWiki, Etherpad, WireGuard);
- **3. Stage 2 — Internet**: the `<name>.pi-appliance.com` address, opening to the internet, the relay when the box does not cooperate;
- **4. Stage 3 — The rest**: backups, updates, alerts…;
- **5. The www.pi-appliance.com site**.

Each line has an identifier (`TODO-2.51`…) and points to the section of the specification it implements. When a task is done, it is ticked and the specification goes from "target" to "done".

### 4. Letting Claude handle all the themes as sub-tasks

Here I let go: I ask Claude to take a whole theme and handle it as sub-tasks, each in its own session, with its tests and its commit.

It is spectacular. It is also where **it burns all my tokens**. Several agents that read the specification, the code and the TODO, run the tests and review themselves: the usage bill climbs fast. It is the real cost of the method, and you have to know it before starting.

To make it sustainable, I wrote *skills* shared between my projects (style rules, specification synchronization, publishing a version): the AI does not reinvent the rules in every session.

### 5. I test, and I add entries to the TODO

Then I take over again. I test for real: on real books for Wikipedia2Book, on a real Raspberry Pi for pi-appliance. And every problem, every idea becomes a new line in the TODO. The loop starts again at step 4.

That is where I am on pi-appliance: nearly a hundred tasks ticked, about forty open, and I decided to **stop adding features** until everything has been proven on a real Pi. The code written by the AI passes the tests; real hardware does not read the specification.

### 6. And now, building the infrastructure for the agents

My method is starting to take shape, but I am far from having explored all the possibilities. I discovered a few interesting tricks to organize the work of LLMs, give them context and split tasks between several agents. But there is still a huge amount to imagine and try in the infrastructure that guides them effectively and lets us take full advantage of their capabilities.

Others, probably far more experienced than me in this field, are already working on much more structured environments.

I notably discovered the work of "Lauren Tan (@poteto)" (https://x.com/poteto), with her article "The Complete Guide to pstack, Pt. 1 – Verification is all you need" (https://x.com/poteto/article/2094457600259842065).

With pstack she proposes an infrastructure to make agents more autonomous and reliable. It relies in particular on a Verification Skill to test features, a CLI to drive the application and a Feature Map to give agents a structured knowledge of the product. The goal: let agents carry out, test and fix their own work using tools and verification scenarios rather than mere instructions.

What strikes me in this approach is that it considers the agents' tools, skills and working environment as real software infrastructure in its own right.

It is probably one of the next steps in my own experimentation. After learning to better describe, split and delegate the work, I will have to learn to build the environment that will let agents work in an ever more autonomous, reliable and efficient way.

I am only at the beginning of this exploration!

## What I take from it

During a conversation at the [Made In Dauphine ceremony](https://www.dauphine-alumni.org/fr/prix-made-in-dauphine) with [Eric Voltzenlogel](https://www.linkedin.com/in/ericvoltzenlogel/), he told me his development teams had measured velocity gains above a factor of 16. For my part, my feeling is even more spectacular: I would put the gain around a factor of 40!

With vibe coding, I end up doing more software engineering than coding. I spend less time writing lines of code and more time thinking, designing, deciding, checking and keeping the whole consistent. The specification becomes almost the real source code: if it is vague, the AI produces vagueness, but it does so very fast! I also discovered that one of the most effective tricks is to ask the AI to ask me questions before starting. It helps me clarify my need, spot omissions and explore leads I would not necessarily have thought of.

For a dyslexic person like me, it is also wonderful to simply speak French to my development tool. Being able to explain an idea in my own words, describe a problem, formulate an intention without fighting spelling, the syntax of a language or its conventions is a real liberation. I can finally concentrate on what I want to build rather than on how to write it. It is not a detail: it is a new form of accessibility to software creation.

The other considerable change is that I can finally do things that I could no longer do and/or would probably never have taken the time to develop before. Performance test benches, security coverage audits and validations, SSO, polished interfaces, administration tools, particularly complete technical and user documentation… All the elements that make the difference between a prototype and a truly finished product, but that are often postponed for lack of time or means. Today, I can consider them and implement them. I no longer just develop the essential features: I can also take care of everything that makes the quality of the product.

Obviously, all this has a cost. There is the cost of the tokens consumed. I burned through all the tokens in the world... My Copilot pro account and 2 Claude Code pro accounts. I still have a lot to learn!!! I am starting to have a few leads: avoid making the AI systematically reread the whole project, do not put documentation in the code!, give it only the context needed for the task, split complex requests into coherent steps and keep clear documentation of the decisions made. Finally, it is better to take a few minutes to prepare a precise request than to multiply exchanges to correct a badly aimed answer. In short, you have to learn to manage your token consumption the way you learn to optimize the use of your computing resources. The AI can work fast, but that does not exempt you from working smartly.

Finally, we must not forget that field tests remain human. The AI can check that the code does what is written, but it is up to me to check that what is written is actually useful. It can produce, analyze, test and document; it does not replace the judgement of the person who knows the need and the users.

You have to learn to use these new tools. But learning new tools has been my daily life as a computer scientist since the beginning. The difference, this time, is that I can do things that I would probably never have taken the time to develop before, and that I take a lot of pleasure in doing it.

And for a dyslexic person like me, being able to simply explain in French to your machine what you want to build is simply wonderful.

The old-timer still has beautiful days ahead of him.
