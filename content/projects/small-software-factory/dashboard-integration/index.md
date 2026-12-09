+++
title = 'Dashboard Integration'
date = 2026-12-09T00:00:00+09:00
draft = false
type = 'posts'
tags = ['AI Agents', 'Claude Code', 'Dashboard', 'Personal Project']
summary = "A local dashboard that lists every incoming requirement with its process status, and lets me approve or send back each change before it reaches the software."

[cover]
  image = "factory-dashboard.png"
  alt = "SmallSoftwareFactory dashboard with a requirement waiting for approval"
  hiddenInSingle = true
+++

I designed a local dashboard for the factory, served at `localhost:8085`. It lists all the incoming requirements and shows where each one is in the process.

![SmallSoftwareFactory dashboard](factory-dashboard.png)

## Following the requirements

Each requirement is a card that moves across the board as the agents work on it: **Todo**, **In progress**, **In review** by the agents, **Waiting for approval** by me, and **Done**. A card shows the requirement's ID and kind, its title, its current status and how long it has been there, its branch, a link to the last report, and the files the change touches.

## Human review

In the **Waiting for approval** column, I added buttons to decide on the current modification of the software:

- **Approve** accepts the change.
- **Send back with remarks** refuses it. I write a comment in the remarks field, and it goes back to the agent, which reworks the change before asking for my approval again.

## Why I changed my mind

SmallSoftwareFactory is still a discovery project, and my thoughts about it evolve as I use it. I [started it](/projects/small-software-factory/unsupervised-software-factory/) as an unsupervised factory, where the agents' modifications were accepted automatically. I removed that: no modification from the agents reaches the software without a human approving it.

**Source:** [github.com/Potoman/SmallSoftwareFactory](https://github.com/Potoman/SmallSoftwareFactory)
