---
title: "My Claude Code strategy: it all comes down to size"
author: Guillaume Moulard
categories: ["AI", "Developer Tools", "Automation"]
date: 2026-12-22T00:00:00.000+02:00
tags: [vibe coding, IA, Claude Code, agents, subagents, skills, CLAUDE.md, wikipedia2book, pi-appliance, nautilink, roadlink, "ai-agents", "developer-tools", "claude"]
draft: false
type: "post"
url: "/en/posts/claude-code-strategy-project-size"
---

# My Claude Code strategy: it all comes down to size

Teaser: the method that gives you a 40x gain on a small project wastes your time on a big one, and the other way round. Here is how mine changed in five weeks.

A month ago I wrote [my old-timer's feedback on vibe coding](/posts/rex-vibe-coding-old-man) (in French). I described a five-step method: specification, questions, TODO, sub-tasks, tests. I thought it was stable.

It was not. Since then I have started two big projects, [NautiLink](https://github.com/gmoulard/nautilink) and [Roadlink](https://github.com/gmoulard/roadlink), and my method has been rewritten several times. Every rewrite had the same cause: **the project had grown, and what worked before no longer did.**

This article tells that story, with its strengths and its weaknesses. The common thread is simple: there is no single best strategy with Claude Code, only a strategy that fits the size of what you are building.

## Before: an assistant in a chat window

In 2025, AI is a colleague you ask questions: Cursor and Terraform, Amazon Q and Lambda, then a first [sub-agent workflow with opencode](/subagentic-workflow-opencode) and automatic review with CodeRabbit. I give it a piece of a task, I get a piece of code back, I glue it together.

Here the project fits in my head, so no strategy is needed. The weak point is that **I am the only one holding the context**: the AI forgets everything between conversations, and I am the one ensuring consistency.

## Small project: Wikipedia2Book, one file is enough

[Wikipedia2Book](https://github.com/gmoulard/wikipedia2book) is my first project really built with Claude Code. Today it is about 14,000 lines of Python and 11,000 of JavaScript. All the context fits in one file: `CLAUDE.md`, which Claude Code reads at the start of every session.

My `CLAUDE.md` tells the story of the application, the principles never to break (stateless server, Wikimedia's download policy, request limits), where each module lives and how to run the tests. Next to it, a functional specification and a technical specification, which are the reference.

What works well:

- **Zero ceremony.** I describe a feature in the morning; by the evening it is written, tested and online.
- **`CLAUDE.md` acts as a team memory.** When a trap is discovered ("do not go back to `prop=links`, it brings the bug back"), it is written down once and never happens again.
- **About thirty test files** check what the AI did, in my place.

What works less well: by adding rules over time, `CLAUDE.md` became a monster. Some paragraphs are several hundred words long and describe a whole module. Every session rereads it in full, so **every session pays for its size in tokens**. And the bigger it gets, the less evenly the AI applies each rule. That is the first limit of the method: a single context file does not scale.

## Medium project: pi-appliance, adding a plan

[pi-appliance](https://github.com/gmoulard/pi-appliance) ([site](https://www.pi-appliance.com/)), which turns a Raspberry Pi into a small personal server, is bigger: about 70,000 lines of Go and 20,000 of JavaScript, covering system, network, security and hardware. One context file is no longer enough. You need a **plan**.

This is where the method of my first article was born: a `specification.md`, questions asked by the AI to fill in the gaps, then a `TODO.md` split by themes and build order, each line having an identifier. Claude no longer receives "build the project" but "do this line, which implements this section of the specification".

What it brings: the work becomes **resumable**. I can stop, come back three days later, and any session knows where we stand by reading the TODO.

What it costs: the specification has to stay true. As soon as the code moves on without it, it becomes a lie, and the AI, which believes it, produces code consistent with the lie. I had to invent synchronization rules, then a skill to apply them.

## Big project: NautiLink, you need a system

NautiLink is another order of magnitude: a mobile application (Android and iPhone), a web application, a server, a showcase site, and a complete specification. In raw lines, tests included: more than 50,000 of Go for the server, more than 60,000 of Dart for the app, and about 18,000 lines of Markdown documentation.

At this size, what breaks is no longer the code, it is **the consistency of everything around the code**. So I built a system, step by step.

### The specification becomes the source of truth

The repository holds numbered business rules (`RG-NAV-05`), open questions (`Q-12`), dated decisions (`D-07`, several hundred today) and an explicit order of priority when documents disagree: rules first, then decisions, then the requirements document. The most important instruction is also the shortest: **a discrepancy between two documents is a defect; report it and fix it, never choose silently.**

A rule is written in one place only; the other documents cite it by its identifier. And if a behaviour has not been decided, the AI is not allowed to invent it: it asks me, my answer becomes a traced decision, and the rule is written afterwards.

### One action, one card, one commit

The TODO has one line per action. The detail lives in a separate card, with the objective, the acceptance criteria and a report. There are several hundred of them. Actions are grouped into batches, and each action produces one commit.

The states are precise: `[~]` in progress, `[x]` done. And one state I added on purpose, `[?]`: all automatic checks have passed, **only a human observation remains**. I do not want the AI to tick "done" in my place for something only a human can judge, for example how it looks on a real phone.

### Agents that share the work

Instead of doing everything in one giant session, I separated the roles:

- a `todo` agent that orchestrates a batch and returns only short reports;
- a `developpeur` agent that carries out **a single** action;
- a `testAndDoc` agent that reviews the work, adds the tests, checks security and updates the documentation.

The principle is to **give each agent a small context**, not the whole project. It also protects my budget: for the orchestration agent I asked for a low reasoning effort, because its job is to dispatch, not to think hard.

### Skills shared between repositories

The rules that repeat from one project to the next were moved out of the projects: code style, specification synchronization, releasing a version, deployment, TODO management, and a skill used to ask for clarification instead of guessing. They live in a separate repository, [claude_skills](https://github.com/gmoulard/claude_skills), included as a submodule in each project.

The whole method (TODO, batches, cards, identifiers, agents, versions) is described in a [management technical note](https://github.com/gmoulard/claude_skills/blob/main/docs/note-technique-gestion_fr.md) (in French).

Each project keeps in its `CLAUDE.md` only **its own parameters**: where the version file is, which command runs the tests, which branch is production. The skills stay generic.

### Scaling problems, and how I fixed them

Every rule of this system comes from an incident:

- **Number conflicts.** When several sessions and several agents work in parallel, they give the same `D-453` to two decisions. New identifiers are therefore timestamped, for example `D-19dec26-16:31-810`, and old ones stay as they are, never renumbered.
- **Forgotten versions.** What I call "continuous versioning": every commit that changes a deployed component also changes its version, in the same commit, without me asking.
- **Work going in every direction.** I drop my ideas, unsorted, in an inbox file. Before working, the agent reads it, turns each request into an action or a question, then removes it from the file.

## Several projects sharing a server: Roadlink

[Roadlink](https://github.com/gmoulard/roadlink) is a second application that reuses NautiLink's server. This is a new situation: **one project depends on another's specification**.

The solution is in the convention. A shared rule stays in NautiLink and is cited with the `NL-` prefix (`NL-RG-PAR-15`). In the order of priority, NautiLink's rules come right after Roadlink's. And one safety instruction: NautiLink's main branch updates the production server, so we work on a branch there and never merge without my approval.

A [technical documentation](https://github.com/gmoulard/NautiLink-techDoc), published separately, is regenerated at every change to NautiLink's documentation.

## The big picture

| Size | Example | What holds the project together | The trap |
|---|---|---|---|
| One task | script, Terraform, Lambda | my head | I am the only one holding the context |
| Small | Wikipedia2Book | a `CLAUDE.md` and a specification | the file swells, every session pays for it |
| Medium | pi-appliance | specification, TODO by themes | the specification drifts from the code |
| Big | NautiLink | rules, decisions, cards, agents, skills | the cost of ceremony and tokens |
| Several projects | Roadlink + NautiLink | prefixes and priorities across repositories | a copied rule that diverges |

## The strengths

- **Resuming.** A project stopped for three weeks reopens without loss, because everything is written down: the state, the decisions and the reason for the decisions.
- **Traceability.** For any rule, I can find the question asked, my answer, the decision and the commit.
- **More precise answers.** An AI that is forbidden to invent asks better questions.
- **Quality of finish.** Security, benchmarks, documentation and tests: everything I never took the time to do before is now part of the process.

## The weaknesses

I should also be honest about what does not work.

- **Tokens.** The more agents, cards and documents there are to reread, the more it costs. The system reduces each agent's context, but it multiplies the number of agents. I have not finished optimizing.
- **Ceremony.** To fix a typo, going through a card, a batch and a validation is absurd. At that size, a system designed for a big project is a brake. I learned it the hard way.
- **Documentation drift.** The whole system relies on documentation faithful to the code. If a rule is updated on one side and not the other, the AI follows the wrong one. I spend a non-trivial amount of time detecting discrepancies.
- **`CLAUDE.md` keeps growing.** Even with skills, my context files remain long. They need a real cleanup, and I have not done it yet.
- **Field testing stays human.** The AI checks that the code does what is written. Knowing whether what is written is useful, on a real boat, with a real phone, remains my job. Hence the `[?]` state.
- **A strong dependence on my way of working.** These conventions are mine. Another developer would find it hard to get in without explanations.

## What I take from it

The most useful lesson of these five weeks is this: **the right question is not "what is the best method with Claude Code?" but "what is the smallest system that keeps my project consistent at this size?"**

- For a script or a small tool: nothing, a conversation is enough.
- For a small project: a short `CLAUDE.md` and a specification.
- For a medium project: add a TODO and skills.
- For a big project: numbered rules, cards, agents with separate roles, and a human who validates.

It is not a progression you must follow to the end. It is a slider. Each layer I added had a precise reason, and each layer costs tokens and time. If your project does not suffer from the problem a layer solves, do not install it.

I keep adapting my method. The next step is to do some cleaning, and maybe to build, as in the pstack work mentioned in my previous article, an environment where agents can check their own work. The old-timer has not finished learning.

For further reading, the repositories: [Wikipedia2Book](https://github.com/gmoulard/wikipedia2book), [pi-appliance](https://github.com/gmoulard/pi-appliance), [NautiLink](https://github.com/gmoulard/nautilink), [Roadlink](https://github.com/gmoulard/roadlink) and [claude_skills](https://github.com/gmoulard/claude_skills) (the skills). And for the system in detail, the [management technical note](https://github.com/gmoulard/claude_skills/blob/main/docs/note-technique-gestion_fr.md) (in French).
