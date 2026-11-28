# Dual-Model-Airlock v2.0 🔱

> **Sovereign, Framework-Free IPC & REST Security Bridge Between Google Gemini, Claude Code CLI, Codex, and Aider.**  
> *Re-engineered zero-dependency alternative to AutoGen 0.4 — built for cross-model code execution, adversarial code review, and SKILL.md agent workflows.*

[![PyPI Version](https://img.shields.io/pypi/v/dual-model-airlock.svg?color=blue)](https://pypi.org/project/dual-model-airlock/)
[![Downloads](https://static.pepy.tech/badge/dual-model-airlock)](https://pepy.tech/project/dual-model-airlock)
[![CI Verify](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/ci-verify.yml/badge.svg)](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/ci-verify.yml)
[![Cross-Platform Matrix](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/cross-os-matrix.yml/badge.svg)](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/cross-os-matrix.yml)
[![CodeQL](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/codeql.yml/badge.svg)](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/codeql.yml)
[![Bandit](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/bandit-sast.yml/badge.svg)](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/bandit-sast.yml)
[![Security Scan](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/security-scan.yml/badge.svg)](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/security-scan.yml)
[![Docker GHCR](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/docker-ghcr.yml/badge.svg)](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/docker-ghcr.yml)
[![Package Publish](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/package-publish.yml/badge.svg)](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/package-publish.yml)
[![Dependency Review](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/dependency-review.yml/badge.svg)](https://github.com/TrishulaSoftware/Dual-Model-Airlock/actions/workflows/dependency-review.yml)
[![Website: Trishula Software](https://img.shields.io/badge/Trishula_Software-trishulasoftware.github.io-00e5ff?style=flat&logo=googlechrome&logoColor=white)](https://trishulasoftware.github.io)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Python: 3.10+](https://img.shields.io/badge/Python-3.10%2B-brightgreen.svg)](#)
[![Dependencies: Zero (Stdlib Only)](https://img.shields.io/badge/Dependencies-0%20(Pure%20Stdlib)-brightgreen.svg)](#)
[![Agent Skill: SKILL.md Ready](https://img.shields.io/badge/Agent%20Skill-SKILL.md%20Ready-d946ef.svg)](SKILL.md)

**Official Website & Sovereign Architecture Suite:** [**https://trishulasoftware.github.io**](https://trishulasoftware.github.io)

---

## ⚡ Why Dual-Model-Airlock?

Heavy multi-agent frameworks like **AutoGen 0.4** and **CrewAI** introduce massive dependency graphs (`25–35+` packages), breaking API churn, and hundreds of megabytes of actor overhead just to let one frontier model delegate a coding or verification task to another CLI agent.

**Dual-Model-Airlock v2.0** solves cross-model orchestration in **pure Python standard library (`0` third-party packages, `< 15 MB` RAM)**:
- **Multi-Agent CLI Auto-Discovery:** Automatically resolves installed CLI coding workers across Windows, macOS, and Linux (`claude`, `gemini`, `codex`, `aider`).
- **Adversarial Dual-Model Code Review (`review`):** Have Model A (e.g., Gemini Pro) write code and dispatch it through the Airlock to Model B (e.g., Claude Code CLI) for a structured 4-point security, concurrency, and bug audit.
- **Perimeter Security Gate (`AirlockSecurityPolicy`):** Neutralizes destructive shell patterns, enforces workspace `allowed_cwd_roots` sandboxing, gates raw shell execution, and protects the threaded REST gateway with Bearer token authentication (`AIRLOCK_API_KEY`) and a `1 MiB` payload ceiling.
- **Deterministic Process Control & Audit Receipts:** Tracks live OS `Popen` handles for real subprocess termination (`cancel_task`), detects modified git worktree artifacts automatically, and signs every execution with a SHA-256 `receipt_hash` + optional `JSONL` audit trail.
- **Native `SKILL.md` Compatibility:** Ships with a root [`SKILL.md`](SKILL.md) ready to drop into Claude Code, Cursor, Copilot, Antigravity, or **Agensi.io**.

---

## 🚀 Architecture Diagram

```mermaid
sequenceDiagram
    autonumber
    actor Dev as Developer / Orchestrator
    participant Gem as Commander Agent (Gemini / IDE)
    participant Air as Dual-Model-Airlock (Port 9090 / IPC)
    participant Gate as AirlockSecurityPolicy
    participant Wkr as CLI Worker (Claude Code / Gemini / Codex)

    Dev->>Gem: "Refactor engine & run cross-model security review"
    Gem->>Air: POST /v1/dispatch or /v1/review (Bearer Auth)
    Air->>Gate: Validate prompt, CWD sandbox & destructive patterns
    Gate-->>Air: Policy Approved
    Air->>Wkr: Popen(["claude", "-p", "..."], shell=False)
    Wkr-->>Air: stdout/stderr, exit code, modified git artifacts
    Air-->>Gem: AirlockResult + SHA-256 receipt_hash + JSONL audit log
    Gem-->>Dev: Verified multi-model synthesis & diff report
```

---

## 📦 Quickstart

### 1. Clone & Verify Environment (Zero `pip` Dependencies Required)
```bash
git clone https://github.com/TrishulaSoftware/Dual-Model-Airlock.git
cd Dual-Model-Airlock

# Discover installed local CLI coding agents (Claude Code, Gemini CLI, Codex, Aider)
python cli.py workers
```

*(Optional)* Install as a global/editable CLI command (`dual-model-airlock`):
```bash
pip install -e .
```

### 2. Dispatch a Cross-Model Task via CLI
```bash
# Execute directly through the local IPC bridge
python cli.py dispatch "Refactor vector_math.py for zero-copy memory safety" --worker claude

# Run a Dual-Model Adversarial Code Review on a file
python cli.py review airlock_bridge.py --worker claude --commander gemini-2.5-pro
```

### 3. Start the Threaded HTTP REST Gateway
```bash
python cli.py serve --port 9090 --api-key "my-secret-token" --audit-log airlock_audit.jsonl
```

#### Health & Worker Discovery Check
```bash
curl http://127.0.0.1:9090/health
```
```json
{
  "status": "online",
  "service": "Dual-Model-Airlock",
  "version": "2.0.0",
  "claude_available": true,
  "auth_enabled": true,
  "workers": {
    "claude": { "available": true, "binary": "/usr/local/bin/claude" },
    "gemini": { "available": true, "binary": "/usr/local/bin/gemini" },
    "codex":  { "available": false, "binary": null },
    "aider":  { "available": false, "binary": null },
    "mock":   { "available": true, "binary": "builtin://mock" }
  }
}
```

### 4. Python SDK Usage
```python
from airlock_core import AirlockTask, AirlockSecurityPolicy
from airlock_bridge import AirlockBridge

# Enforce workspace sandboxing and JSONL audit logging
policy = AirlockSecurityPolicy(
    allow_shell_worker=False,
    allowed_cwd_roots=["."]
)
bridge = AirlockBridge(policy=policy, audit_log_path="airlock_audit.jsonl")

# 1. Standard Task Dispatch
task = AirlockTask(
    prompt="Generate edge-case unit tests for token bucket rate limiter",
    commander="gemini-2.5-pro",
    worker="claude",
    timeout_sec=180
)
result = bridge.execute_task(task)
print(f"Status: {result.status.value} | Receipt: {result.receipt_hash}")
print(f"Artifacts Modified: {result.artifacts_generated}")

# 2. Dual-Model Adversarial Code Review
review_res = bridge.execute_review(
    target="airlock_server.py",
    commander="gemini-2.5-pro",
    worker="claude"
)
print(review_res.stdout)
```

---

## 🛡️ SWOT Hardening & Benchmark Matrix (v2.0)

| Capability | AutoGen 0.4 | CrewAI | Dual-Model-Airlock v2.0 |
| :--- | :---: | :---: | :---: |
| **External Dependencies** | 25+ packages | 35+ packages | **0 (Pure Python Standard Library)** |
| **Gemini ↔ Claude Code CLI Pipe** | Custom Actor Required | Not Native | **Native IPC + Threaded REST** |
| **Built-In Cross-Model Code Review** | Manual Setup | Manual Setup | **`cli.py review` & `POST /v1/review`** |
| **Perimeter Security Gate** | External | External | **`AirlockSecurityPolicy` + CWD Sandbox + Bearer Auth** |
| **Cryptographic Execution Receipts** | None | None | **SHA-256 `receipt_hash` + JSONL Audit Trail** |
| **Memory Footprint** | ~350 MB | ~600 MB | **< 15 MB** |
| **`SKILL.md` Agent Store Ready** | No | No | **Yes ([`SKILL.md`](SKILL.md) included)** |

---

## ⚙️ CI/CD, Security & Supply Chain

Every push and pull request to `main` is proven by **8 GitHub Actions workflows** (all jobs enforce `timeout-minutes: 10` and `cancel-in-progress: true` to protect the free-tier quota):

| Workflow | File | Triggers | What it proves |
| :--- | :--- | :--- | :--- |
| **CI Verify** | `ci-verify.yml` | push / PR | Zero-secret gate (`tokens.json`, `.env`, keys), `ruff` lint, syntax compile, full unit suite, CLI `workers` + `review` — Python 3.10 / 3.11 / 3.12 |
| **Cross-Platform Matrix** | `cross-os-matrix.yml` | push / PR | Same suite on Ubuntu, macOS and Windows (Python 3.11 / 3.12), `fail-fast: false` |
| **CodeQL SAST** | `codeql.yml` | push / PR / weekly | GitHub semantic analysis (`security-extended`, `security-and-quality`) → Security tab |
| **Bandit SAST** | `bandit-sast.yml` | push / PR / weekly | Python AST security linter, SARIF uploaded to Security → Code scanning |
| **Security Scan** | `security-scan.yml` | push / PR / weekly | TruffleHog verified-secret scan, `pip-audit`, zero-secret file gate |
| **Dependency Review** | `dependency-review.yml` | pull requests | Blocks PRs adding vulnerable (>= moderate) or non-permissive-licence dependencies |
| **Docker → GHCR** | `docker-ghcr.yml` | push to `main` / `v*.*.*` tags | Builds the hardened image and publishes it to GitHub Packages |
| **Package Publish** | `package-publish.yml` | `v*.*.*` tags / manual | PEP 517 `build`, `twine check --strict`, `SHA256SUMS`, GitHub Release assets, PyPI via OIDC Trusted Publishing |

> **Zero secrets in Git.** No API keys or tokens are stored in the repository. CI authenticates with the built-in `GITHUB_TOKEN` (GHCR) and OIDC (PyPI). Any CI-only secret belongs in *Settings → Secrets and variables → Actions*.

### 🐳 Container image (GitHub Packages)

```bash
docker pull ghcr.io/trishulasoftware/dual-model-airlock:latest

# Hardened runtime (read-only FS, no capabilities, resource-capped)
docker run --rm --read-only --cap-drop=ALL --security-opt=no-new-privileges \
  --memory=256m --cpus=1.0 --pids-limit=32 \
  --tmpfs /tmp:rw,noexec,nosuid,size=64m \
  ghcr.io/trishulasoftware/dual-model-airlock:latest workers
```

The image runs as a non-root user, exposes `9090` and ships a `/health` HEALTHCHECK. Add `--network=none` for fully isolated runs, and never bake `tokens.json`, `.env` or API keys into image layers. Tags: `latest`, `sha-<short>`, and semver (`1.2.3`, `1.2`) on release tags.

### 📦 Releasing

```bash
git tag v2.0.1 && git push origin v2.0.1
```

Tagging triggers `package-publish.yml` (wheel + sdist + `SHA256SUMS` attached to a GitHub Release, then PyPI via Trusted Publishing — configure the `pypi` environment and a Trusted Publisher for `dual-model-airlock` on PyPI first) and `docker-ghcr.yml` (semver image tags).

### 🔒 Reporting findings

Static-analysis results live under **Security → Code scanning**. Intentional patterns carry an inline justification (`# nosec`) — for example the `shell=False` subprocess calls gated by `AirlockSecurityPolicy`, and the http(s)-only URL helper in `cli.py`.

---

## 🧪 Running the Test Suite

```bash
python -m unittest discover -s . -p "test_*.py" -v
```

---

## 📜 License & Attribution

Distributed under the **MIT License**. Engineered by [**Trishula Software**](https://trishulasoftware.github.io).  
*Pierce The Heavens 🔱*
