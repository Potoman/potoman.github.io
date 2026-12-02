+++
title = 'From a Bash Script to a LangGraph Orchestrator'
date = 2026-12-02T00:00:00+09:00
draft = false
type = 'posts'
tags = ['AI Agents', 'Claude Code', 'LangGraph', 'Python', 'Bash', 'Personal Project']
summary = "Why the factory's orchestrator moved from a 500-line Bash script to a LangGraph graph in Python, while the agents still run on my Claude subscription."

[cover]
  image = "factory-pipeline.png"
  alt = "Pipeline diagram of SmallSoftwareFactory after the switch to LangGraph"
  hiddenInSingle = true
+++

The [first version of the factory](/projects/small-software-factory/unsupervised-software-factory/) was scheduled by `scripts/factory.sh`, a Bash script of about 500 lines. It worked, but every new loop made it harder to follow. I replaced it with a Python orchestrator built on [LangGraph](https://github.com/langchain-ai/langgraph). `factory.sh` is still the entry point, but it only starts the Python package now.

The commands, stages, loops, prompts and exit codes are unchanged: only the way they are wired together changed.

![SmallSoftwareFactory pipeline](factory-pipeline.png)

## Why LangGraph

**It's more maintainable.** Each stage of the pipeline is a node (`check`, `implement`, `branch_test`, `fix`, `merge`, `regression`, and the factory-change stages), and each route between them is a small function. The diagram above maps almost one to one to the graph's edges. In Bash, the same logic was spread across nested loops and exit codes. Adding a stage is now adding a node and an edge.

**Exchanges between agents are standardized.** Everything the stages pass to each other lives in one typed state: the requirement, its kind, the branch, the attempt number, the last verdict, the test report. Each node reads the state and returns only what it changes. Before, this was a set of shell variables that any part of the script could overwrite.

**The pipeline is more robust on an interruption.** Every temporary worktree is created in a Python context manager, so it is removed even if the run is stopped with Ctrl-C or crashes. `master` only moves with a `git merge --ff-only` from the graph's own nodes, so an interruption never leaves it half-merged: at worst a branch stays open and can be tested again with `factory.sh test <branch>`.

## Why not LangChain

LangGraph doesn't need LangChain, and I didn't use it. LangChain would call the models through the Claude API, which is paid by the token. For a discovery project like this one, I don't want to pay for every token my agents consume.

Instead, each node still launches the agent as a headless Claude Code session:

```python
subprocess.run(
    ["claude", "-p", "--agent", agent, "--permission-mode", permission_mode,
     "--disallowedTools", "Bash(git push:*)", "--output-format", "text"],
    input=prompt, cwd=workdir, ...
)
```

The agents run on my Claude Code login, under my subscription, with no API key. The graph only reads the `VERDICT:`, `BRANCH:` and `KIND:` lines at the end of their output to decide the next node.

**Stack:** Python, LangGraph, uv, Claude Code, Git, Docker

**Source:** [github.com/Potoman/SmallSoftwareFactory](https://github.com/Potoman/SmallSoftwareFactory)
