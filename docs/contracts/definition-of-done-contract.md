# Definition of Done Contract

**Status:** Active  
**Applies to:** All NyumbanApp engineering contributors  
**Boards:** All NyumbanApp Engineering boards  

---

## Purpose

NyumbanApp needs a consistent definition of when work is genuinely complete.

This contract defines how we use the **Done** status on our GitHub project boards. It ensures that completed work has been implemented, verified, reviewed where required and is ready for its intended outcome.

Moving an issue to **Done** signals that the agreed scope has been fully delivered and no further work is expected for that issue.

---

## The rule

An issue may only be moved to **Done** when all applicable completion requirements have been satisfied.

**Merge alone is not Done.** After a PR merges, the card moves to **QA**. Moving to **Done** requires a QA pass **or** a documented QA skip on the issue (for example `QA skip: docs-only` for docs, process, or pure chore/config). User-facing / product work must go through QA.

### Who performs QA

- **Product-critical project tasks:** **QA or the CTO** may perform acceptance and close after a pass. The Delivery Lead ensures work reaches QA correctly and routes every post-merge QA failure from **QA** to **Failed**.
- **Non-critical project tasks:** when a **QA** role is staffed, **QA** performs acceptance against the acceptance criteria. After a pass, **QA or the Delivery Lead** may close (QA typically closes when they posted PASS). The Delivery Lead coordinates by routing work into **QA** and routing every post-merge QA failure from **QA** to **Failed**.
- **Fallback (QA unstaffed / unavailable):** the Delivery Lead coordinates QA — performing it or delegating to the assigned developer against the acceptance criteria — with CTO spot-checks. The Delivery Lead (or CTO) may close after pass. A post-merge QA failure moves from **QA** to **Failed**.
- **CTO sole path:** sensitive tickets only (security, secrets, payments and money movement, infra and credentials, legal and privacy). The CTO may self-QA and close after posting the normal PASS / FAIL template. Guardrails and comment formats are in the [In Review Contract](./in-review-contract.md). This is not the ordinary product-critical path.

The QA seat is optional/operational; the pipeline must work without it.

See the [Delivery Lead Contract](./delivery-lead-contract.md) for intake, assignment, and board ownership.

At minimum:

- The agreed acceptance criteria have been completed.
- Quality Assurance (QA) has passed, **or** a documented QA skip is on the issue where skip is allowed.
- Any required Pull Request has been approved and merged where applicable.
- Required documentation has been updated where applicable.
- The completed work is ready for its intended outcome, such as publishing, release, deployment, operational use, implementation or handover.

Pipeline order: `Backlog → Todo → In Progress → In Review → QA → Done`.

On QA fail, move the card from **QA** to **Failed** with an issue comment describing what failed. The card leaves **Failed** only when the developer picks up the fix under the [In Progress Contract](./in-progress-contract.md) WIP rule. The recovery path is `QA → Failed → In Progress → In Review → QA`. Open a follow-up fix PR as needed. Developers do not self-move to **Done** after merge. **Exception — CTO sole path:** on a declared sensitive ticket the CTO may self-QA and close. The declaration (`CTO sole path: <reason>`) is made before work starts. If a post-merge second look is not safe, the CTO also writes `No post-review: <reason>`. Full guardrails: [In Review Contract](./in-review-contract.md).

---

## Definition of Done

Done means the agreed work has been completed, all applicable quality checks have passed, required code has been merged where applicable and the completed work is ready for its intended outcome.

Depending on the task, this may include:

- Publishing
- Release
- Deployment
- Operational use
- Implementation
- Handover to another team
- Completion of an agreed business deliverable

---

## Completion checklist

| Requirement | Required? |
|-----------|-------------|
| Acceptance criteria completed | Yes |
| QA passed, or documented QA skip (docs/process/chore only) | Yes |
| Pull Request merged (where applicable) | Yes |
| Required documentation updated | Where applicable |
| Required approvals obtained | Where applicable |
| Ready for its intended outcome | Yes |
| Outstanding release or delivery blocking issues | No |

**CTO sole path:** the checklist above applies with three changes:

| Requirement | Sole path |
|-------------|-----------|
| Pull Request approved | **Not required.** No second approving review |
| Required CI checks | **All green, no skips**, no documented CI exception |
| QA | **CTO posts QA PASS** on the issue (PASS / FAIL template). **No QA skip**, including for docs-only work |

---

## When to move to Done

Move an issue to **Done** only when you have:

1. Completed the agreed scope of work.
2. Merged the approved Pull Request where applicable (card should be in **QA** after merge).
3. Confirmed QA passed, **or** left a documented QA skip comment where skip is allowed.
4. Updated any required documentation.
5. Obtained any required approvals.
6. Confirmed the completed work is ready for its intended outcome.

On a **CTO sole path** ticket, steps 2, 3 and 5 change: the PR merges without a second approving review, with all required checks green and no skips, and the issue closes only after the CTO posts **QA PASS**. QA skip is not allowed.

**Who moves QA → Done and closes the issue:**

- **Product-critical:** **QA or the CTO** after they pass it.
- **Otherwise:** **QA or the Delivery Lead** after a QA pass (QA typically closes when they posted PASS). After a documented QA skip, or when QA is unstaffed, the Delivery Lead (or CTO) closes.
- **CTO sole path:** the **CTO**, after the PASS template, and only when `CTO sole path: <reason>` was commented before work started.

Do not move to **Done** simply because development finished or the PR merged. Product PRs use `Refs #N` so merge does not auto-close.

---

## When NOT to move to Done

Do **not** move an issue to **Done** if:

- Acceptance criteria remains incomplete.
- Required QA has not been completed.
- QA has failed.
- A required Pull Request is still open.
- Required code has not been merged.
- Required approvals are outstanding.
- Critical defects remain unresolved.
- The completed work is not ready for its intended outcome.

Instead, keep the issue in the appropriate workflow stage until those requirements have been completed.

---

## Developer responsibilities

Developers should:

- Complete all agreed acceptance criteria.
- Ensure appropriate quality before requesting QA.
- Respond to review feedback promptly.
- Merge approved Pull Requests where applicable.
- Keep issue status aligned with reality (In Progress → In Review; after merge the card is in **QA**).
- Use `Refs #N` on product PRs so merge does not close the issue ([In Review Contract](./in-review-contract.md)).
- **Do not** move work to **Done** after merge — developers do not self-close product issues. QA, the Delivery Lead, or the CTO closes after acceptance (or after a documented QA skip), per the QA split above. The only self-close is the CTO on a declared sole path.

---

## QA responsibilities

When the **QA** role is staffed, QA should:

- Test the agreed acceptance criteria (product-critical and non-critical).
- Record the outcome (pass / fail) on the issue using the [QA pass/fail comment template](../process/qa-pass-fail-comment-template.md).
- Raise defects before an issue is moved to **Done**.
- Confirm that the completed work satisfies the agreed quality standard.
- After PASS, **may** move the issue to **Done** and close it.

Product-critical: QA or the CTO may pass and close. Non-critical: QA or the Delivery Lead may close after pass (QA typically closes when they posted PASS). Documented QA skip: Delivery Lead (or CTO) still closes. See **Who performs QA**.

---

## Delivery Lead and CTO responsibilities

**Delivery Lead** should:

- Ensure the Definition of Done is consistently applied across boards.
- Route product-critical work to QA (or the CTO) for acceptance; QA or the CTO may pass and close. Move every post-merge QA failure from **QA** to **Failed**.
- Coordinate non-critical QA: when QA is staffed, ensure work reaches QA; QA or the Lead may close after pass. When QA is unstaffed, perform or delegate acceptance against AC and may close. In either staffing path, move every post-merge QA failure from **QA** to **Failed**.
- Return issues to the correct workflow stage if moved to **Done** prematurely.
- Run weekly board hygiene so Status reflects reality (drain QA / close once Done — closer can be QA). List CTO sole-path tickets and track the post-merge second look within **5 working days** (Jamal reads security diffs; `No post-review: <reason>` when disclosure is not safe). If sole path becomes routine, revisit the rule.

**CTO** should:

- May perform acceptance and close product-critical project tasks after a pass (QA may also pass and close these).
- May implement, review, self-QA, and close alone only on the sole path in the [In Review Contract](./in-review-contract.md).
- Spot-check non-critical QA as needed.
- Set priority at intake; the Delivery Lead does not re-prioritize without the CTO.

---

## Enforcement

**Phase 1 (Current):** Manual - contributors, Delivery Lead, QA (when staffed), and CTO apply this contract through normal project reviews.  

**Phase 2 (later, if needed):** Reporting and dashboards identify issues moved to **Done** before satisfying the required conditions.  

**Phase 3 (later, only if agreed):** GitHub automation may validate completion requirements before allowing workflow completion.  

Automation should support good engineering practice rather than replace it.

---

## Related documents

- [Delivery Lead Contract](./delivery-lead-contract.md)
- [In Progress Contract](./in-progress-contract.md)
- [In Review Contract](./in-review-contract.md)
- [GitHub Issue Workflow](https://github.com/NyumbanApp/nyumban-mobile-app-frontend/blob/main/docs/process/github-workflow.md)
- [NyumbanApp Organisation Defaults](https://github.com/NyumbanApp/.github)
- [GitHub Projects](https://github.com/orgs/NyumbanApp/projects)

---

## Summary

| Principle | Practice |
|-----------|----------|
| Complete the agreed work | Acceptance criteria satisfied |
| Verify quality | QA pass or documented skip (QA or CTO for product-critical; QA or Delivery Lead for day-to-day when staffed; Delivery Lead coordinates / fallback otherwise) |
| Merge approved code | Pull Request merged where applicable (`Refs #N` keeps issue open for QA) |
| Ready for its intended outcome | Ready for publishing, release, deployment, implementation, operational use, or handover |
| Status reflects reality | Done means genuinely complete; QA or Lead/CTO closes the issue after pass per the QA split |
| Sole path is the only self-close | CTO only, on a declared sensitive ticket, with the QA template still posted |
