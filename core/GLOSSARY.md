# GLOSSARY.md — Canonical Terminology

## Purpose

`GLOSSARY.md` is the source of truth for **how terms are named and what they mean** in this brain. It exists to stop terminology drift — the same process, role, system, or concept being written under different names across inputs and artifacts.

Agents consult this file to use canonical names and to recognise variants. When an agent meets a term that is undefined here, or that conflicts with a canonical entry, it must **raise an ambiguity flag rather than silently pick a spelling** (see `core/AGENT-RULES.md` → Terminology consistency rule).

This file governs naming. It does not replace `core/3.QA-TARGET.md` (domain rules) or `core/1.QA-CONTEXT.md` (project facts).

---

## Status convention

Reuses the `core/0.QA-METAMODEL.md` convention:

- **`confirmed`** — canonical name and meaning verified by an authoritative source or the QA lead.
- **`tentative`** — in use but not yet ratified; may change.
- **`ambiguous`** — meaning or correct form is unresolved; flagged for the QA lead.
- **`deprecated`** — an incorrect or superseded label; do not use (kept so old references stay traceable).

---

## How this file is maintained

- **The `discovery-synthesis-agent`** (reads raw input) is the primary capture point: it adds new terms, records variants with provenance, and flags ambiguities.
- **The `test-case-agent` / `test-plan-agent`** add or confirm terms they coin (process, role, and system names).
- **The `decision-record-agent`** (TDR) is the promotion authority when a term encodes a real process/system choice; pure spelling/naming is confirmed by the QA lead.
- **When to propose promotion.** A `tentative` term is proposed for `confirmed` once it recurs in a second independent session's synthesis, or enters a proposed TDR, a QA-TARGET entry, or a living artifact. Proposals are batched into the `fitness-review` brain-hygiene step; promotion itself stays the QA lead's call.
- Immutable TDRs that used an old variant are **not** edited — the **Variants seen** column keeps them traceable to the canonical term.

---

## Canonical terms

> TODO: Populate as terms are captured. Each row carries: the **canonical** term (bold, the one spelling every artifact uses), the **variants seen** in sources (transcript spellings, document labels, aliases — with a note on where each was seen), a concise **definition** at the right altitude (what it is, where it sits, what it is distinct from), its **status** (per the convention above, ideally with the date and who confirmed it), and the **source / owner** (the session, document, TDR, or QA lead ruling the entry traces to).

| Canonical | Variants seen | Definition | Status | Source / owner |
|-----------|---------------|------------|--------|----------------|

---

## Ambiguous / to-confirm

> TODO: Populate as ambiguities are flagged. Each row carries: the **term as seen** (the exact wording from the source), the **likely meaning** — including what conflicts and what would resolve it — its **status** (`ambiguous — confirm with client`, or `resolved` with a pointer to the canonical row it became), and the **source** where the term appeared.

| Term as seen | Likely meaning | Status | Source |
|--------------|----------------|--------|--------|

---

## Deprecated / incorrect labels

> TODO: Populate as incorrect or superseded labels are ruled on. Each row carries: the deprecated **label**, the canonical term to **use instead**, and the **reason** it is wrong or superseded.

| Label | Use instead | Reason |
|-------|-------------|--------|
