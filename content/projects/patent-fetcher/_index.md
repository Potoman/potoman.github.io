+++
title = 'Patent Fetcher Agent'
shortTitle = 'PatentFetcher'
date = 2026-12-01T00:00:00+09:00
draft = false
tags = ['Python', 'LLM', 'RAG', 'PostgreSQL', 'Ollama', 'MCP', 'Docker', 'Personal Project']
summary = "An agent that automatically fetches patents by CPC code, stores them in a database, builds a RAG from them and questions them with a local LLM such as Qwen, all packaged as a skill."
status = 'Finished'
+++

The goal of this project is to build an agent that automatically fetches patents by CPC code, stores them in a database, builds a RAG from them, and uses a local LLM such as Qwen to question them. The whole pipeline is then packaged as a skill, so it can be reused from an AI assistant.

Keeping up with a technical field through patents is slow: a single CPC code can see a few hundred new publications per month, each with pages of claims. Instead of reading everything, the agent lets me ask questions to the patents directly:

- **Fetch.** Publications are selected by CPC code, country and date, then their text, figures and PDF are downloaded into a local database.
- **Index.** Each patent is split into passages (abstract, claims, description), embedded and stored in PostgreSQL with pgvector, so that only new or changed patents need to be processed on each update.
- **Ask.** An MCP server exposes search tools over this base. A local model run by Ollama calls them on its own and answers with publication numbers, so nothing leaves the machine.
- **Skill.** The last step wraps the whole pipeline as a skill, so an AI assistant can fetch, update and question the patents on demand.

See [Patent Fetcher and local LLM to question them](/projects/patent-fetcher/patent-fetcher-and-local-llm/) for how it works.
