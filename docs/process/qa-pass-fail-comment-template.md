# QA pass / fail comment template

Copy into the **GitHub issue** comment when work is in **QA**. Test against the acceptance criteria on the issue. Role title **QA** only — except a **CTO sole path** ticket, where the CTO posts this same template.

## Reminders

- Test the **AC** — if it is not on the issue, it is out of scope or a new ticket.
- On a CTO sole path ticket, the CTO uses this template unchanged (`## QA: PASS` / `## QA: FAIL`). The declaration is a separate comment, before work starts: `CTO sole path: <reason>`. See the [In Review Contract](../contracts/in-review-contract.md).
- **FAIL** requires evidence. A screenshot or short recording is preferred for UI failures. Logs, command output, or error traces are accepted for backend, CI, and security failures. Paste inline or attach to the comment.
- **PASS** can stay short.
- After **PASS**, QA **may** move to **Done** and close the issue (product-critical: QA or CTO).
- Unclear AC → comment and ping the Delivery Lead; do not invent scope.

Related: [Definition of Done](../contracts/definition-of-done-contract.md) · [Delivery Lead](../contracts/delivery-lead-contract.md)

---

## FAIL

```text
## QA: FAIL
Issue: #N
AC failed:
- [ ] <paste the AC checkbox / line>

Steps:
1. …
2. …

Expected: …
Actual: …

Evidence: <screenshot, recording, logs, or command output>
```

After posting the FAIL details and evidence, move the card from **QA** to **Failed**.

---

## PASS

```text
## QA: PASS
Issue: #N
Checked AC: all listed on the issue
Notes: none / minor non-blocking: …
→ Done: closed after PASS
```
