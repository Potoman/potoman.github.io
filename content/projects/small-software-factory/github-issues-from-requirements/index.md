+++
title = 'Create GitHub Issues from Requirement Description'
date = 2026-12-10T00:00:00+09:00
draft = false
type = 'posts'
tags = ['AI Agents', 'Claude Code', 'GitHub', 'Git', 'Personal Project']
summary = "Each requirement is now a GitHub issue, created from its description. Its development opens a pull request, and accepting the requirement merges it."

[cover]
  image = "github-issue.webp"
  alt = "A requirement of the factory as a GitHub issue, with its pull request"
  hiddenInSingle = true
+++

The factory now works with GitHub. I describe a requirement in Claude Code, and it becomes a GitHub issue with the label `factory`. Its development then goes through a pull request.

![A requirement as a GitHub issue, with its pull request](github-issue.webp)

## The requirement commands

A single command, `/sf:requirement`, follows a requirement from its creation to its acceptance:

| Command | What it does |
|---|---|
| `/sf:requirement list` | lists the requirements with their issue number, title and status: open, with a pull request, or merged |
| `/sf:requirement show <issue>` | prints the issue of a requirement |
| `/sf:requirement new <need>` | creates the GitHub issue from the description |
| `/sf:requirement start <issue>` | starts the development, up to the pull request |
| `/sf:requirement comment <issue> <remarks>` | sends the pull request back to the agent with my remarks |
| `/sf:requirement accept <issue>` | accepts the requirement and merges its pull request |

For the issue above, it looks like this:

```
/sf:requirement new After a Ping, print a Pong.
/sf:requirement start 14
/sf:requirement comment 14 <what to change>
/sf:requirement accept 14
```

**Creation and development are separate.** `new` only creates the issue. I can write several requirements, edit them on GitHub, and start each one when I want.

**The issue number identifies the requirement everywhere.** Issue 14 becomes the requirement `REQ-014`, and all the commands take this number.

## Accepting a requirement is accepting a pull request

`start` runs the agents on my machine: they check the requirement, implement it on its own branch and test it. Once the tests pass, the factory pushes the branch and opens a pull request linked to the issue. Then it waits for me.

- With `comment`, my remarks are added to the pull request. The agent reworks the branch, which is tested again, and the pull request is updated.
- With `accept`, the factory merges the pull request into `master`, which closes the issue. It then retests all the requirements on `master`.

So when I accept a requirement, I accept a GitHub pull request. The Approve button of the [dashboard](/projects/small-software-factory/dashboard-integration/) does the same thing, and I can also use the Merge button on GitHub.

**Source:** [github.com/Potoman/SmallSoftwareFactory](https://github.com/Potoman/SmallSoftwareFactory)
