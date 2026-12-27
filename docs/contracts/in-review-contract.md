# In Review Contract

**Status:** Active  
**Applies to:** All NyumbanApp engineering contributors  
**Boards:** All NyumbanApp Engineering boards

---

## Purpose

NyumbanApp separates **code review** from **acceptance QA**.

This contract defines how we use the **In Review** status on our GitHub project boards. In Review means a pull request is open and ready for (or receiving) peer review. It is **not** the same as QA: QA verifies acceptance criteria after merge.

Pipeline: `Backlog → Todo → In Progress → In Review → QA → Done`.

---

## The rule

An issue may be in **In Review** only when:

1. There is an **open** pull request linked to that issue, and
2. The PR Linked issue section uses exactly one of: `Refs #N` (preferred for product work), `Related to #N`, or `Closes #N` (docs/process/chore with QA skip only), and
3. The board status matches reality (no In Review without an open PR; no lingering In Progress after a ready PR is open).

**In Review is code review + CI readiness.** Product acceptance belongs in **QA** after merge ([Definition of Done](./definition-of-done-contract.md)).

---

## CTO sole path

The CTO may implement, review, QA, and close a ticket alone **only** when every guardrail below holds. No other role gets a sole path. This is the only exception to peer review and to "developers do not self-move to Done".

Ordinary product-critical QA (QA or the CTO accepting after a normal review) is **not** this path.

| Guardrail | Rule |
|-----------|------|
| Sensitive scope only | Security, secrets, payments and money movement, infra and credentials, legal and privacy. Not routine features. |
| Declared up front | Issue comment **before work starts**: `CTO sole path: <reason>` |
| CI still green | Lint and tests must pass. No skipped checks. |
| QA evidence still posted | CTO uses the normal [PASS / FAIL template](../process/qa-pass-fail-comment-template.md) on the issue |
| Second look after merge, where safe | Delivery Lead (or Jamal for security) reads the merged diff within **5 working days**. If disclosure is not safe, the CTO writes `No post-review: <reason>` on the issue. |
| Visible | Delivery Lead lists sole-path tickets in weekly hygiene ([Delivery Lead Contract](./delivery-lead-contract.md)). If it becomes routine, revisit the rule. |

Peer review is a written rule. This GitHub plan does not enforce branch protection on private repos, so the issue comment is what makes the path visible. A sole-path PR still links exactly one board issue. The CTO may merge it when CI is green; there is no second approving review.

---

## Linking the issue (important)

| Work type | PR keyword | Issue on merge |
|-----------|------------|----------------|
| Product / user-facing | `Refs #N` or `Related to #N` | Stays **open** → card moves to **QA** |
| Docs / process / pure chore with documented QA skip | `Closes #N` allowed | Delivery Lead (or CTO) closes after documented QA skip (repos disable auto-close on linked merge) |

Do **not** use `Closes #N` on product PRs. Auto-close skips the QA stage.

`Refs #N` is required for product PRs. After the PR is opened, automation adds a GitHub **Development** link for `Refs #N` / `Related to #N` so the board **Linked pull requests** column fills. Do not rely on the text mention alone.

Coding repos keep **Auto-close issues with merged linked pull requests** **disabled**. That way a Development link fills the board without closing the issue on merge. If a misconfigured repo still auto-closes a `Refs` / `Related to` issue, automation **reopens** it with a QA comment.

Manual Development → “Link a pull request” remains a fallback, not the primary path.

---

## When to move to In Review

Move an issue to **In Review** when you:

1. Have opened a non-draft pull request (or marked a draft **Ready for review**), and
2. Have filled the PR template (summary, steps to test, checklist), and
3. Have linked the board issue with `Refs #N` (or allowed alternative above), and
4. Believe the change is ready for someone else to review.

Keep the issue in **In Progress** while the PR is still a draft or not ready for reviewers.

---

## What reviewers check

Reviewers (another developer when possible; lead is fine while the team is small) should check:

- Scope matches the issue — no drive-by refactors
- Acceptance criteria on the issue are addressed in the change
- PR **Steps to test** are clear enough to exercise the change
- CI is green (or an explained, acceptable skip)
- No secrets or credentials committed
- Branch name matches the [Branch Naming Contract](./branch-naming-contract.md) and the linked issue number

Reviewers do **not** need to complete full product / acceptance QA. That happens in **QA** after merge.

When review feedback requires changes on an open PR, the reviewer uses GitHub **Request changes** and the linked card stays **In Review** while the developer addresses the feedback. **Failed** is reserved for post-merge QA failures; review feedback does not move the card to Failed.

---

## When to merge

Merge only when:

1. Required CI checks are green (or an agreed exception is documented on the PR), and
2. Review feedback is addressed (approve or explicit lead override), and
3. The PR still links exactly one board issue.

**CTO sole-path PR** (issue has `CTO sole path: <reason>` commented before work started). Merge only when:

1. **All required CI checks are green.** No skipped checks and no documented CI exception.
2. The PR still links exactly one board issue.

No second approving review is required. The CTO may merge.

After merge for product work: the card moves to **QA**; the issue stays **open**. Developers do **not** close the issue or move it to **Done**, except the CTO on a declared sole path.

---

## After merge (hand-off to QA)

| Outcome | Action |
|---------|--------|
| QA pass | **QA, Delivery Lead, or CTO** (per the [DoD](./definition-of-done-contract.md) split) moves to **Done** and **closes** the issue |
| QA fail | Comment what failed with the required QA evidence, then move the card from **QA** to **Failed** |
| Docs/chore with `Closes #N` + QA skip comment | May already be closed; confirm Done hygiene |

The recovery path is `QA → Failed → In Progress → In Review → QA`. When the developer picks up the Failed card under the [In Progress Contract](./in-progress-contract.md), they move it to **In Progress**, open a fix PR linked to the failed product issue with `Refs #N`, and move the card to **In Review** when that PR is ready for review. After the fix PR merges, the card returns to **QA**.

---

## Developer responsibilities

- Move to **In Review** when the PR is ready for reviewers (not while still drafting)
- Use `Refs #N` for product work so merge does not close the issue
- Confirm **Linked pull requests** filled after open (automation adds the Development link for `Refs` / `Related to`; sidebar connect is the fallback)
- Respond to review comments promptly
- Keep board status honest
- After merge, leave the issue for QA — do not self-close product issues, except the CTO on a declared sole path

---

## Reviewer responsibilities

- Review within a reasonable time (prefer same day when possible for launch work)
- Leave actionable feedback on the PR
- Approve when the change is safe to merge; request changes when it is not
- Do not treat review approval as Definition of Done

---

## Project lead responsibilities

- Ensure In Review cards have an open linked PR (**Linked pull requests** filled by Development automation, not `Refs` text alone)
- Cover review when no peer is available
- After merge, ensure cards land in **QA** and are not left Done/closed early
- Weekly hygiene: scan In Review and QA columns (including empty **Linked pull requests**)
- Weekly hygiene lists CTO sole-path tickets and whether the post-merge second look happened within **5 working days** (Delivery Lead, or Jamal for security; `No post-review: <reason>` when disclosure is not safe)

---

## Enforcement

**Phase 1 (current):** PR template defaults to `Refs #`; CI accepts `Refs` / `Related to` / `Closes` (exactly one). After open, automation adds a Development link for `Refs` / `Related to`. Coding repos disable auto-close on merged linked PRs; a backup Action reopens `Refs` / `Related to` issues if a repo still auto-closes. Lead and peers still apply this contract in review.

**Phase 2 (later, if needed):** Branch protection — require status checks and at least one approving review before merge.

**Phase 3 (later, only if agreed):** Stronger CI (e.g. reject `Closes #` on product PRs without an explicit QA-skip signal).

---

## Related documents

- [In Progress Contract](./in-progress-contract.md)
- [Definition of Done Contract](./definition-of-done-contract.md)
- [Branch Naming Contract](./branch-naming-contract.md)
- [GitHub issue workflow](https://github.com/NyumbanApp/nyumban-mobile-app-frontend/blob/main/docs/process/github-workflow.md)
- [NyumbanApp org defaults](https://github.com/NyumbanApp/.github)

---

## Summary

| Principle | Practice |
|-----------|----------|
| In Review ≠ QA | Review is pre-merge; acceptance is post-merge |
| Link without auto-close | Product PRs use `Refs #N` |
| Board shows the PR | Development link (automated for `Refs` / `Related to`) fills **Linked pull requests** |
| Status matches reality | Open ready PR ↔ In Review |
| QA or Lead/CTO closes after pass | Done means verified, not merely merged |
| Sole path is narrow | CTO only; sensitive scope; `CTO sole path: <reason>` before work; CI green; QA template; second look within 5 working days |
| Manual first | Required reviews / hard Closes bans come later |
