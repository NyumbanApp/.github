# Delivery Lead Contract

**Applies to:** NyumbanApp engineering, all projects
**Status:** Active
**Related:** [Branch Naming Contract](./branch-naming-contract.md) · [In Progress Contract](./in-progress-contract.md) · [In Review Contract](./in-review-contract.md) · [Definition of Done Contract](./definition-of-done-contract.md)

---

## Purpose

The Delivery Lead exists so the CTO can express product intent while a single accountable person turns that intent into tracked, well-formed, assigned work across every project.

The role is a **player-coach**: the Delivery Lead still writes code. Coordination is a minority; the remainder is implementation. This role does **not** remove a developer from the delivery pool.

---

## Scope

The Delivery Lead owns delivery coordination across **all** NyumbanApp projects.

---

## Responsibilities

### 1. Ticket creation from CTO intent

The CTO expresses intent via email (or agreed channel). The Delivery Lead converts each intent into a GitHub issue:

- Title in `Type | Area | Summary` format
- Acceptance criteria from the CTO's intent copied into the issue body and refined for clarity
- Sidebar fields set: **Type**, **Priority**, **Area**, **Assignee**
- Added to the correct project board with **Status** set (Backlog or Todo)

### 2. Intake SLA

Every CTO intent becomes a GitHub issue within **24 hours**, and the issue link is sent back to the CTO. Nothing remains only in email — the GitHub issue is the source of truth.

### 3. Acceptance criteria clarity

Before assigning, the Delivery Lead ensures AC is unambiguous. If intent is unclear, the Lead pushes back to the CTO for clarification rather than passing a vague ticket to a developer.

### 4. Assignment by expertise

The Delivery Lead assigns each issue to the developer best suited by expertise, respecting the WIP limit in the [In Progress Contract](./in-progress-contract.md) (at most one sole-assignee issue In Progress per board).

### 5. Board ownership

The board reflects reality at all times. The Delivery Lead runs the weekly (~15 min) board hygiene: promote Backlog → Todo, drain QA, ensure every active card has assignee + Priority + Area, flag WIP-limit breaches and every card that has remained in **Failed** for more than two working days, and close issues once Done (the closer can be QA).

Weekly hygiene also lists **CTO sole-path** tickets and tracks the post-merge second look: the Delivery Lead (Jamal for security) reads the merged diff within **5 working days**. A `No post-review: <reason>` comment covers the case where disclosure is not safe. If sole path becomes routine, revisit the rule with the CTO. Guardrails: [In Review Contract](./in-review-contract.md).

### 6. QA coordination

- **Product-critical project tasks:** **QA or the CTO** may perform acceptance and close after a pass. The Delivery Lead ensures work reaches QA correctly and routes every post-merge QA failure from **QA** to **Failed**. The Lead does not exclusively own product-critical sign-off.
- **Non-critical project tasks:** when a **QA** role is staffed, **QA** performs acceptance against the AC. The Delivery Lead **coordinates** — ensuring the card reaches **QA** and routing every post-merge QA failure from **QA** to **Failed**. After a pass, **QA or the Delivery Lead** may close (QA typically closes when they posted PASS). The Lead does not exclusively close.
- **Fallback (QA unstaffed / unavailable):** the Delivery Lead coordinates QA as before — performing it or delegating to the assigned developer against the AC — with CTO spot-checks, and may close after a pass. A post-merge QA failure moves from **QA** to **Failed**.

If a card in **Failed** already has **Urgent** or **High** priority, the Delivery Lead may interrupt the developer's current sole-assignee work only in this order:

1. Comment on the current issue explaining the interruption.
2. Move the current card from **In Progress** to **Todo**.
3. Only then move the Failed card to **In Progress**.

This bounded interruption authority does not authorize the Delivery Lead to set or change priority. Priority remains set by the CTO at intake, and the Delivery Lead does not re-prioritize without the CTO. Failed-card pickup otherwise follows the [In Progress Contract](./in-progress-contract.md).

The QA seat is **optional/operational**. Intake, board ownership, and delivery must keep working if the seat is empty.

QA acceptance rules follow the [Definition of Done Contract](./definition-of-done-contract.md). Issue comment format: [QA pass/fail comment template](../process/qa-pass-fail-comment-template.md).

---

## Boundaries — what the Delivery Lead does NOT do

- Does **not** exclusively own product-critical sign-off. **QA or the CTO** may pass and close those; the Lead still routes work into **QA** and every post-merge QA failure to **Failed**.
- Does **not** exclusively close non-critical work after a pass. When QA is staffed, **QA or the Delivery Lead** may close; the Lead still coordinates.
- Does **not** replace the **QA** role when that seat is staffed for day-to-day acceptance.
- Does **not** re-prioritize work without the CTO. Priority is set by the CTO at intake.
- Does **not** replace peer review. Code review is distributed via CODEOWNERS and branch protection; the Lead reviews only as a normal code owner, not as a dedicated reviewer.
- Does **not** get a sole path. Only the CTO may implement, review, QA, and close alone, and only under the [In Review Contract](./in-review-contract.md) sole path.
- Does **not** stop coding. This is a player-coach role, not a full-time management role.

---

## Continuity (bus factor)

The delivery process is documented so it does not depend on one person's memory. If the Delivery Lead is unavailable, weekly hygiene and intake can be run by a designated backup (default: the CTO) using this contract and each coding repo's process workflow (example: [`github-workflow.md`](https://github.com/NyumbanApp/nyumban-mobile-app-frontend/blob/main/docs/process/github-workflow.md); backend uses `docs/process/git-workflow.md`).

---

## Access

The Delivery Lead holds the platform access required to support delivery and releases (store consoles and cloud console), granted at least-privilege and recorded in the team access register. Specific credentials and scopes are not defined in this contract.

---

## In one line

The CTO defines *what* and *why*; the Delivery Lead turns it into tracked, assigned, well-formed work and owns the board — while still shipping code.
