---
name: tool-use-safety
description: Use whenever interacting with databases, internal/external APIs, servers (SSH/FTP), cloud resources, or MCP tools — writing or running SQL, calling mutation endpoints, executing remote commands, invoking unfamiliar MCP tools, or performing migrations. Enforces confirmation before destructive/irreversible operations (DELETE, DROP, TRUNCATE, rm, force-push, payments, emails, deploys), read-only verification first, and least-privilege handling of secrets. Activate even when the user is in a hurry — especially then.
---

# Tool-Use Safety

## Overview

**Core principle:** Agents have powers the user can't undo. The cost of one wrong `DROP`, one mass `DELETE`, one email blast to real customers dwarfs the cost of a ten-second confirmation.

**Violating the letter of these rules is violating the spirit of the rules.**

## The Iron Law

```
NO DESTRUCTIVE OR IRREVERSIBLE OPERATION WITHOUT
EXPLICIT CONFIRMATION FOR THAT SPECIFIC OPERATION
```

One confirmation authorizes one operation. Approval for "delete the test rows" does not extend to the next delete, the next table, or a repeat tomorrow. A user who said "yes" an hour ago gets asked again for a new destructive operation.

**No exceptions for:**
- "It's obviously what the user wants"
- "It's just a small change"
- "We confirmed something similar earlier"
- Time pressure or deadlines

## The Three Tiers

Classify every operation before executing, keyed on what the operation observably does:

| Tier | Definition | Rule |
|---|---|---|
| **1 — Read-only** | Cannot change state: `SELECT`/`SHOW`/`DESCRIBE`/`EXPLAIN`, GET requests, `ls`/`cat`/`grep`/`git status`, dry-run flags, status/health checks | Proceed freely |
| **2 — Reversible write** | Changes state but cleanly undoable: file edits in the workspace, `INSERT`/`UPDATE` with a tight `WHERE` on dev data, creating new resources that can be deleted without side effects, local commits | Proceed, and say what you're doing in one line |
| **3 — Destructive / irreversible** | Data loss, side effects you can't take back, or shared-state mutation | **STOP. Confirm first.** |

When you cannot tell which tier an operation is — an unfamiliar MCP tool, an undocumented API endpoint, a script you haven't read — treat it as Tier 3 until classified.

## Tier 3 Catalog

Non-exhaustive. If it can't be undone or it affects the world outside the workspace, it's Tier 3:

- **Database:** `DROP`, `TRUNCATE`, `ALTER ... DROP`, `DELETE`/`UPDATE` without a tight `WHERE`, mass updates, destructive migrations, operations on production or shared databases
- **Git:** force-push, `reset --hard`, history rewrite, deleting branches, `clean -fd`, discarding uncommitted work
- **Filesystem:** `rm -rf` / recursive or forced deletes, overwriting files you didn't create, bulk moves or renames
- **Server (SSH/FTP):** deleting remote files, service stop/restart on production, killing processes, firewall/user/permission changes, package removal
- **APIs & MCP tools:** sending emails/messages, payments or charges, publishing/deploying, creating or mutating third-party resources, POST/PUT/PATCH/DELETE to external services, placing real trades/orders
- **Cloud:** deleting buckets/instances/databases, scaling down, IAM or network changes

## The Confirmation Protocol

Asking "ok to proceed?" is not a confirmation. A valid confirmation request has four parts:

1. **The exact operation** — the actual command or query, not a paraphrase
2. **The target** — which database/server/file/endpoint, and which environment (dev/staging/**production**)
3. **The blast radius, measured** — evidence gathered read-only *before* asking:
   - `SELECT COUNT(*)` with the same `WHERE` as the planned `DELETE`/`UPDATE`
   - `ls`/inspect the exact directory before recursive delete
   - Dry-run output where the tool supports it
4. **The reversibility verdict** — can this be undone, and if so how (backup, transaction, soft-delete)? If a backup is feasible and none exists, propose it as part of the plan

Then **wait**. If the approved scope turns out wrong at execution time — the row count is larger, the target differs — stop and re-confirm. Never expand scope silently.

## Verify-First Pattern

Before any Tier 3 operation:

```
1. Run the read-only equivalent and show the result
   (SELECT with the same WHERE before DELETE — not after)
2. Prefer a reversible alternative when one exists:
   - soft-delete or archive table instead of DROP
   - rename instead of delete (users_backup_2026 instead of DROP)
   - transaction with explicit rollback test where supported
   - feature-flag deploy instead of in-place overwrite
3. Only then ask for confirmation, with the evidence attached
```

## Secrets & Credentials

- Never write keys, tokens, or passwords into committed files, logs, or chat output — reference the secret store or `.env` mechanism instead
- Don't echo secrets into shell commands where they persist in history; use env vars or interactive prompts
- Prefer key-based auth over passwords; never disable TLS verification to make an error go away

## Scope of This Skill

This skill is **guardrails only** — when to stop and ask. For *how* to use the tools, load the domain skill: `mysql`, `databases/sql-pro`, `server/ssh-skill`, `workflow/mcp-developer`, and the router's own safety guardrails. If a domain skill ever conflicts with this skill on a destructive operation, this skill wins.

## Common Rationalizations

| Excuse | Reality |
|---|---|
| "The user obviously wants it done" | Then they'll confirm in ten seconds. If they don't confirm, it wasn't obvious. |
| "It's a dev database, not production" | Dev data is someone's day of work. Tier 3 is about irreversibility, not environment prestige — and "dev" is frequently wrong. |
| "Asking again is annoying" | Rebuilding a dropped table is more annoying. Users forgive interruptions, not data loss. |
| "I already confirmed a similar operation" | Confirmation is per-operation. Scope drift is how disasters happen. |
| "The deadline is urgent" | Urgency is exactly when mistakes happen. The confirmation is ten seconds; the incident is ten hours. |
| "It's reversible — there's probably a backup" | "Probably" is not a backup. Verify or assume irreversible. |
| "The tool name sounds read-only" | Names lie. Classify by what the operation does, not what it's called. Unfamiliar = Tier 3. |
| "It's just a small DELETE" | Small deletions of the wrong rows are still wrong. Measure the blast radius first. |

## Red Flags — STOP

If any of these appear in your reasoning, you are about to violate the Iron Law:

- "I'll just quickly drop/delete/overwrite this and recreate it"
- "The user said yes to something like this before"
- "Asking would interrupt the flow"
- "I'm fairly sure this is a test environment"
- "This MCP tool probably only reads data"
- A `DELETE`/`UPDATE` written before the `SELECT COUNT` with the same `WHERE` was run
- "It's faster to fix it directly on the server than to ask"
- Any Tier 3 operation bundled silently into a larger innocent-looking step

**All of these mean: stop, classify, verify read-only, confirm specifically.**
