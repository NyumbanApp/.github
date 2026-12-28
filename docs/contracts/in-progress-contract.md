# In Progress Contract

**Status:** Active  
**Applies to:** All NyumbanApp engineering contributors  
**Boards:** All NyumbanApp Engineering boards

---

## Purpose

NyumbanApp needs predictable delivery and enough discipline that work stays visible, owned, and finishable.

This contract defines how we use the **In Progress** status on our GitHub project boards. It supports the wider workflow: one issue per task, one board as source of truth, one pull request as proof of implementation.

---

## The rule

**Per board:** Each developer may have **at most one** issue in **In Progress** where they are an assignee **and** the issue has **exactly one assignee** (a *sole-assignee* issue).

Only sole-assignee cards currently in **In Progress** count toward this limit. Cards in **Failed** do **not** count toward the In Progress WIP limit.

| Situation | Allowed? |
|-----------|----------|
| First sole-assignee issue moved to In Progress on a board | Yes |
| Second sole-assignee issue In Progress on the **same** board | No — finish or park the current one first |
| Sole-assignee card in Failed while another sole-assignee card is In Progress | Yes — Failed is outside the In Progress WIP limit |
| Sole-assignee In Progress on Board A **and** sole-assignee In Progress on Board B | Yes — limits are **per board** |
| Issue with **2+ assignees** (collaborative work) | Exempt — does **not** count toward anyone's WIP limit |

---

## When to move to In Progress

Move an issue to **In Progress** only when you:

1. Have read the full issue (requirements, acceptance criteria, QA notes)
2. Are the assignee (or a co-assignee on a collaborative issue)
3. Have opened a branch from `main` and intend to implement now

Do **not** move issues to In Progress to "reserve" work you will start later.

---

## Before starting another sole-assignee task

If you already have one sole-assignee issue In Progress on a board, you must do one of the following before starting another sole-assignee issue on that board:

- Open a pull request and move the current issue to **In Review**, or
- Move the current issue back to **Todo** and leave an issue comment explaining why (blocked, reprioritized, etc.)

---

## Picking up a Failed card

A card in **Failed** records a post-merge QA failure. It stays outside the In Progress WIP count until the developer picks it up. A developer with an assigned Failed card takes that card before selecting a new **Todo** card.

### Ordinary pickup

- If the developer has no sole-assignee card in **In Progress**, they move the Failed card to **In Progress** before selecting a new Todo.
- If the developer already has a sole-assignee card in **In Progress**, the Failed card remains in Failed while the developer continues the current card.
- When the current card reaches **In Review**, the developer moves the Failed card to **In Progress** before selecting a new Todo.

This sequence keeps at most one sole-assignee card in In Progress.

### Multiple Failed cards

If a developer has more than one card in **Failed**, they pick them up in this order:

1. **Priority first:** Urgent before High before Medium before Low (matching the board Priority field).
2. **Oldest first within the same priority:** the card whose QA fail was recorded earliest goes before a later failure at the same priority.

The Delivery Lead confirms the order during weekly hygiene if it is unclear.

### Urgent/High interruption

Only when the Failed card has **Urgent** or **High** priority may the Delivery Lead interrupt the developer's current sole-assignee work. The Delivery Lead must perform these steps in order:

1. Comment on the current issue to explain the interruption.
2. Move the current card from **In Progress** to **Todo**.
3. Only then move the Failed card from **Failed** to **In Progress**.

The order is mandatory so the interruption never creates two sole-assignee cards in In Progress.

---

## Collaborative issues (multi-assignee)

Issues with **two or more assignees** are excluded from the WIP limit. They may remain In Progress without blocking assignees from other work.

**This exemption is for genuine pair or team work** — not for avoiding the limit. The project lead may return an issue to a single assignee if multi-assignee is misused.

---

## Developer responsibilities

- Keep board status honest: In Progress means you are actively implementing
- Link pull requests with `Refs #N` (product) and move to **In Review** when the PR is ready for reviewers ([In Review Contract](./in-review-contract.md))
- Raise blockers as **issue comments**, not WhatsApp threads
- Check your WIP before moving a new sole-assignee issue to In Progress

---

## Project lead responsibilities

- Review boards weekly for assignees with **2+ sole-assignee** issues In Progress on the same board
- Remind developers to align status with reality (e.g. In Review without an open PR)
- Approve rare exceptions to the WIP limit; document the reason on the issue
- Close the loop: merge → **QA** → verify acceptance → **Done** → close issue

---

## Enforcement

**Phase 1 (current):** Manual — developers self-enforce; lead reviews during weekly hygiene (~15 min).

**Phase 2 (later, if needed):** Report-only automation (daily summary of violations).

**Phase 3 (later, only if agreed):** Soft gates via GitHub Actions.

We introduce automation only after the team has practiced this contract manually and we have measured whether violations persist.

---

## Related documents

- [GitHub issue workflow](https://github.com/NyumbanApp/nyumban-mobile-app-frontend/blob/main/docs/process/github-workflow.md) — full delivery pipeline
- [In Review Contract](./in-review-contract.md)
- [Definition of Done Contract](./definition-of-done-contract.md)
- [NyumbanApp org defaults](https://github.com/NyumbanApp/.github) — PR templates and validation
- [GitHub Projects](https://github.com/orgs/NyumbanApp/projects) — all boards

---

## Summary

| Principle | Practice |
|-----------|----------|
| One sole-assignee task In Progress per board | Focus and predictable delivery |
| Collaborative issues exempt | Pair work without artificial blocking |
| Per-board limits | Parallel work across Board A, Board B, and Board C etc. |
| Manual first, automate later | Continuous improvement without unnecessary friction |
