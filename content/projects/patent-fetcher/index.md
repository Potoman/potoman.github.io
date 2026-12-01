+++
title = 'Patent Fetcher and local LLM to question them'
shortTitle = 'PatentFetcher'
date = 2026-12-01T00:00:00+09:00
draft = false
type = 'posts'
tags = ['Python', 'LLM', 'RAG', 'PostgreSQL', 'Ollama', 'MCP', 'Docker', 'Personal Project']
summary = "Download specific CPC codes from Google Patents, fill a database, create a PostgreSQL RAG from them, and use a Qwen LLM to question these patents locally."
status = 'Finished'
+++

Reading patents is slow: a few hundred new publications per month in a single CPC code, each with pages of claims. I wanted to keep up with a field without reading everything, and ask questions to the patents instead.

## How it works

```
Google Patents ──▶ patents.db ──▶ PostgreSQL + pgvector ──▶ MCP server ──▶ Qwen (local)
```

- **Fetch.** A BigQuery query (free sandbox tier) lists the publications for the chosen CPC codes, countries and dates. Each patent's text, figures and PDF are then downloaded from patents.google.com into a SQLite database. Missing drawings come from the EPO OPS API.
- **Index.** Every patent is split into Abstract, Claims and Description passages, embedded with `bge-m3`, and stored in PostgreSQL with pgvector, along with its country, dates, assignees and CPC codes for filtering. Updates are incremental: only new or changed patents are embedded.
- **Ask.** An MCP server exposes the base as tools: hybrid search (vector + keyword), reading around a passage, and a patent's bibliographic data. `qwen3:4b`, run by Ollama, calls these tools on its own and answers with publication numbers. Nothing leaves the machine.

Everything runs in Docker, on the GPU when there is one: about 30 minutes to index ~1,100 patents. The same MCP server also works with Claude when a stronger model is needed.

## Example

```
❯ Summarize in few line the claims of US-12674959-B2.

US-12674959-B2 (Yazaki, "Vehicle display device") has 5 claims:

- Claim 1: A head-up display with a housing that has an opening, an image
  display device, and a mirror that turns around an axis. On the back of the
  mirror, two ribs run along the axis, one nearest the upper edge and one
  nearest the lower edge. The region between them is a curved surface with no
  rib crossing it. The upper rib runs the full length of the mirror. This makes
  the mirror stiffer without leaving molding dents in the middle of the
  reflective surface.
- Claims 2 and 5: The upper rib (claim 2) and the lower rib (claim 5) are set
  back from the mirror's edge, with a curved surface in between.
- Claims 3 and 4: The top face of the upper rib, the side facing the opening,
  slopes down toward the rib's tip. This stops sunlight from reflecting off the
  rib and back out through the opening.
```

**Stack:** Python, BigQuery, PostgreSQL + pgvector, Ollama (Qwen3, bge-m3), MCP, Docker

**Source:** [github.com/Potoman/PatentFetcher](https://github.com/Potoman/PatentFetcher)
