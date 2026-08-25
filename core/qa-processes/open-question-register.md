# Open Question Register

Live registry of **what is not yet known**. A concluded question's row is deleted — its answer lands in its home (QA-BASELINE, QA-TARGET, QA-CONTEXT, or a TDR). No archiving in place.

Agents add rows with `OQ#n` IDs; the QA lead concludes them. Every row must carry a cross-link to its owning AI-NN action, TDR, or RAID item where one exists.

---

## Open questions

| ID | Question | Raised by | Due / trigger | Owning cross-link | Notes |
|----|----------|-----------|---------------|-------------------|-------|

> TODO: Populate as open questions are surfaced during test analysis and analysis runs.

---

## Numbering

`OQ#n` — sequential integer. Concluded rows are deleted; the number is never reused (gaps in the sequence show where questions were resolved).

## Lifecycle

`open` → concluded (answer confirmed, row deleted, answer lands in its home layer). The commit message records what the question was and where the answer landed.
