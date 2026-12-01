# LangGraph Cyber Advisory Agent — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build a public portfolio/demo that closes my overall LangGraph / RAG / agentic-workflow / evaluation / tracing knowledge gap (not tied to any single job's posting gap). Running locally on titan.

**Architecture:** LangGraph Python agent with OpenAI-compatible endpoint (LiteLLM on titan); Qdrant vector DB; local embeddings; MITRE ATT&CK + NIST SP 800-53 public data; pytest eval harness comparing two models; tracing (Arize Phoenix or Langfuse).

**Tech Stack:** Python (uv), LangGraph, Qdrant (Docker), LiteLLM endpoint, pytest, Docker Compose, public STIX/catalog datasets, GitHub publish.

## Global Constraints

- Public data only (MITRE ATT&CK STIX, NIST SP 800-53 rev5); nothing from client work.
- Target machine: titan (local GPU/memory constraints apply to model choice).
- W2/recruiting context: this is a demo for XX development, not a client deliverable.
- Plan file: ~/code/isaackehle/langgraph-prototype/plan.md (this file).
- Source spec: /Users/isaac/Documents/tech/upskilling/projects/LangGraph prototype on titan - build plan.md

---

### Task 1: Scaffold repo + compose

Files:

- Create: `~/code/isaackehle/langgraph-prototype/README.md`
- Create: `~/code/isaackehle/langgraph-prototype/docker-compose.yml` (Qdrant + tracing)
- Create: `~/code/isaackehle/langgraph-prototype/pyproject.toml` (uv)
- [ ] Step 1: `mkdir` repo; `uv init`
- [ ] Step 2: write `docker-compose.yml` with Qdrant + Phoenix services
- [ ] Step 3: verify LiteLLM endpoint reachable from titan; log URL + model names
- [ ] Step 4: commit (`feat: scaffold repo, compose, endpoint check`)

### Task 2: Data ingestion (public sources)

Files:

- Create: `ingest/attck_stix.py`
- Create: `ingest/nist_800_53.py`
- Modify: `docker-compose.yml` (Qdrant collection config)
- [ ] Step 1: download MITRE ATT&CK enterprise STIX; chunk; embed
- [ ] Step 2: load NIST SP 800-53 rev5 control catalog; chunk; embed
- [ ] Step 3: load into Qdrant with source metadata
- [ ] Step 4: commit

### Task 3: LangGraph agent (route → retrieve → answer → self-check)

Files:

- Create: `agent/graph.py`
- Create: `agent/tools.py` (ATT&CK technique lookup by ID; export report with interrupt)
- [ ] Step 1: routing node
- [ ] Step 2: retrieval node with citations
- [ ] Step 3: self-check (retry/refuse) node
- [ ] Step 4: human-in-the-loop export tool (LangGraph interrupt)
- [ ] Step 5: commit

### Task 4: Evaluation harness

Files:

- Create: `tests/eval_golden.py` (~30 questions)
- Create: `tests/metrics.py` (retrieval hit, LLM-judge correctness, citation presence, refusal, latency)
- Modify: `README.md` (results table)
- [ ] Step 1: build golden set
- [ ] Step 2: score retrieval + answers against two models
- [ ] Step 3: write results to README
- [ ] Step 4: commit

### Task 5: Tracing + publish

Files:

- Modify: `README.md` (architecture diagram, tradeoffs, GitHub link)
- Modify: `.github/workflows/ci.yml` (optional)
- [ ] Step 1: verify tracing container shows runs
- [ ] Step 2: push to GitHub; link from LinkedIn/resume
- [ ] Step 3: final commit

## Blockers / Risks

- Titan GPU/memory limits model choice — confirm before Task 3.
- CI poly / clearance not required for this demo (public data only).
- Stop after Task 1 before continuing (per source spec kickoff prompt).
