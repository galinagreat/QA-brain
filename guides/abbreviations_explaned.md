# Abbreviations explained

Every abbreviation used across the QA brain, in plain English. Grouped by what you'll bump into first.

If you spot something in a file that isn't here, add it — this table is meant to grow with the project.

---

## Everyday shorthand

| Short | What it means | Where you'll see it |
|-------|---------------|---------------------|
| **QA** | Quality Assurance — the whole discipline this brain is for | Everywhere |
| **SDLC** | Software Development Life Cycle — the full flow from idea to release | Guides, transitions |
| **AC** | Acceptance Criteria — the checkable conditions that decide "done" for a story | User stories, test cases |
| **TC** | Test Case (identifier: `TC-NNN`) | Test-case artifacts, RTM |
| **DEF** | Defect / bug (identifier: `DEF-NNN`) | Defect log, release readiness |
| **TBD** | To Be Determined — a value we don't have yet, kept visible instead of guessed | Requirements, templates |
| **ID** | Identifier — the unique name of a thing, e.g. `FR-001` | Every register |

---

## The core documents this brain produces

| Short | Full name | What it is |
|-------|-----------|------------|
| **TSD** | Test Strategy Document | The "why and what we'll test" overview — audience, scope, approach, risks. Written for release approvers and stakeholders |
| **TPD** | Test Plan Document | The "how we'll test" detail — test types, environments, entry/exit criteria, coverage design. Written for the team executing tests |
| **TDR** | Test Decision Record | A short document that captures one important QA decision (why we won't automate X, why we accept risk Y) with the date and owner. Once approved, it becomes read-only history |
| **RTM** | Requirements Traceability Matrix | The living link table: each requirement → its acceptance criteria → the test cases that cover it → executions → defects. Answers "why did we test this?" and "what has coverage?" |

---

## Living registers (things you keep updated as work happens)

**RAID** is one log with four kinds of row:

| Short | Stands for | Meaning |
|-------|-----------|---------|
| **RAID** | Risks / Assumptions / Issues / Dependencies | The all-in-one project log; `raid-log.md` in `core/artifacts/` |
| **R-NN** | Risk | Something bad that *might* happen |
| **A-NN** | Assumption | Something you are treating as true without proof yet |
| **I-NN** | Issue | Something bad that *already has* happened |
| **D-NN** | Dependency | Something outside your control that this work needs |

Other registers:

| Short | Meaning | Where it lives |
|-------|---------|----------------|
| **AI-NN** | Action Item — a to-do owned by the QA lead that improves the brain itself (finish a section, resolve a question). **Not** artificial intelligence in this repo | `core/qa-processes/action-register.md` |
| **OQ#n** | Open Question — something not yet known; disappears from the list when answered | `core/qa-processes/open-question-register.md` |
| **SH-NN** | Stakeholder — one row per person/role who has skin in the project | `core/artifacts/stakeholder-register.md` |

---

## Requirement and problem-space IDs

These appear in `core/1.QA-CONTEXT.md` and get cited by test cases, TDRs, and reports.

| Short | Meaning | Example |
|-------|---------|---------|
| **FR-NNN** | Functional Requirement — what the system must *do* | `FR-012: user can reset password by email` |
| **NFR-NNN** | Non-Functional Requirement — how well it must do it (speed, security, usability) | `NFR-003: login completes in under 2 seconds at 95th percentile` |
| **CON-NNN** | Constraint — a limit you can't change (regulation, contract, tech stack) | `CON-001: must run on client's on-prem servers` |
| **DR-n** | Driver — the business reason the work is happening ("why now") | `DR-1: new EU regulation deadline` |
| **Gn** | Goal — a business outcome this work should deliver | `G1: cut customer support tickets by 30%` |
| **UC-NNN** | Use Case — a named scenario of a user interacting with the system | `UC-004: process refund request` |
| **PM-NN** | Process Model — a documented AS-IS or TO-BE process flow. **Not** Project Manager | `PM-02: order fulfillment flow` |
| **Pn** | Phase — one delivery slice (sprint, release, milestone) | `P1-discovery-baseline` |

**Watch out:** `DR-n` is a **Driver** (business reason). `D-NN` is a **Dependency** (RAID). Same letter, different registers.

---

## Standards and testing frameworks

You'll see these named in agent prompts as the "we follow this standard" reference.

| Short | Full name | What it's used for |
|-------|-----------|--------------------|
| **ISTQB** | International Software Testing Qualifications Board | The main QA certification body; the test-terminology dictionary the brain follows |
| **ISO** | International Organization for Standardization | Global standards body; here mostly the ISO 25010 quality model |
| **IEC** | International Electrotechnical Commission | Co-publishes some ISO standards (e.g. ISO/IEC 25010, 25012) |
| **IEEE** | Institute of Electrical and Electronics Engineers | Publishes IEEE 29148, the standard for how to write a requirement |
| **BPMN** | Business Process Model and Notation | The industry-standard notation for drawing process flows (the swimlane style with pools/lanes/tasks) |
| **DMN** | Decision Model and Notation | Sister standard to BPMN, for decision tables — including the "hit policy" that says which row wins when several match |
| **IDEF0** | Integration DEFinition (function modeling) | Alternative process-modelling notation, sometimes used alongside BPMN |
| **BDD** | Behavior-Driven Development | The Given/When/Then style of writing test scenarios (Gherkin format) |

---

## Analysis techniques (acronyms in prompts)

The agents apply these named techniques when they analyze inputs. Knowing the letters helps you read agent outputs.

| Short | Stands for | What it does |
|-------|-----------|--------------|
| **MoSCoW** | Must / Should / Could / Won't (have) | Priority buckets for requirements. If a story is "Won't", it's out of scope on purpose, not forgotten |
| **INVEST** | Independent, Negotiable, Valuable, Estimable, Small, Testable | The 6-point sanity check for a user story. A story failing any letter goes back to the PO |
| **GQM** | Goal → Question → Metric | Method to make sure every metric answers a real question that serves a real goal (no orphan KPIs) |
| **SIPOC** | Suppliers, Inputs, Process, Outputs, Customers | A one-page scoping tool before drawing a process flow — who feeds it, who gets what out of it |
| **DOWNTIME** | Defects, Overproduction, Waiting, Non-utilised talent, Transport, Inventory, Motion, Extra-processing | The 8 kinds of waste in lean thinking — used to name a pain point precisely instead of just calling it "slow" |
| **RACI** | Responsible, Accountable, Consulted, Informed | Role-clarity matrix for who does what on a task |

---

## Technical / process shorthand

| Short | Meaning | Notes |
|-------|---------|-------|
| **CI** | Continuous Integration | Developer automation that builds and tests every commit |
| **CI/CD** | Continuous Integration / Continuous Delivery (or Deployment) | The full pipeline from commit to production. You mostly interact with test results out of CI |
| **MCP** | Model Context Protocol | The way Claude connects to external tools (Jira, Confluence, filesystem). If someone says "add an MCP", they mean a plugin that gives Claude access to a system |
| **HLA** | High-Level Architecture | The big-picture design — boxes and lines, no code |
| **LLD** | Low-Level Design | The detailed design — actual class/table/interface specs. Delivery teams own this; the QA brain references it, doesn't hold it |
| **XOR** | Exclusive OR | A decision-diamond in a flow that goes down *exactly one* branch, never both |
| **API** | Application Programming Interface | The contract between two systems talking to each other. Postman tests these |
| **MVP** | Minimum Viable Product | The smallest release that's still worth shipping |
| **KPI** | Key Performance Indicator | A metric the business actually watches (not just any number) |
| **BFF** | Backend For Frontend | A backend service tailored to one frontend (e.g. a mobile-app-specific API layer). Comes up in the ABCR-WEB2 Postman collection |

---

## Placeholder patterns you'll see

These aren't abbreviations — they're **templates** in file bodies that mean "fill this in".

| Pattern | Means |
|---------|-------|
| **NN** | Two-digit number placeholder (e.g. `R-NN` → real ID looks like `R-07`) |
| **NNN** | Three-digit number placeholder (`FR-NNN` → `FR-014`) |
| **YYYY-MM-DD** | Date in ISO format (`2026-08-25`) |
| **`> TODO:`** | A blockquote in a template file saying what belongs in that section — replace when you fill it |
| **§N** | Section N of the shared skeleton (`§3.4` = section 3.4). Sections are numbered the same across BASELINE and TARGET so gap analysis is a §-to-§ comparison |

---

## A note on the identifier scheme

The letter-dash-number pattern (`FR-014`, `TDR-002`, `R-07`) is the brain's memory. Every important thing gets an ID exactly once, in one register; everything else refers to it by that ID rather than restating the whole thing. If you find the same fact written in two places, one of the two is a bug and it's usually the one *without* the ID.
