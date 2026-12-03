<!-- Read this file when the work is an Insight that needs more than a one-line
     register row, or when the Work Package is Evolution — a change to MAY, KNOW,
     or HOW. The Ramp and Delivery Cycle stay in SKILL.md; this file does not
     repeat them. -->

# Evolution

Evolution is the Hingepoint flow applied to the organisation's own rules. It introduces
no new process. Rule changes travel as ordinary Work Packages.

## Insights

An Insight is a recorded observation about MAY, KNOW, or HOW (what AI may do, what it is
given to know, how humans and AI work): a deficiency, a risk, or an opportunity for
improvement. Anyone — human or AI — may register one at any time.
One sentence is enough. An Insight **blocks nothing**. It is not a Hingepoint and not a
sixth Hingepoint type.

Where a rule acutely blocks or endangers work, register a Technical or Compliance
Hingepoint instead. Rule maintenance inside an owner's own authority stays informal.
Project context still evolves through Shaping and Re-Shaping.

The Insight Register is for observations that **cross a boundary** — and only those:

- the observer lacks the authority to change the rule,
- the change affects the shared baseline and therefore other work units,
- the change touches governance or security,
- a local observation recurs and should become a wider rule.

Recurring Flow Downtime patterns are a second source of Insights.

Register an Insight instead of silently working around a weakness. Do not ask permission
before adding a row.

## The Insight Register

One file per project or Rulebase — not per Work Package. Copy
`assets/insight-register-template.md`. Create it when the repo adopts this Skill (ask
where it should live; suggest `hingepoint/insight-register.md`). If the file is missing
when the first Insight is written, create it then.

Status: `registered` · `accepted` · `declined (reason)` · `deferred` ·
`resolved (<Work Package>)`.

`resolved (<WP>)` is written when that Evolution Work Package's Acceptance resolves.
The row is then **frozen**. If the same weakness returns, add a **new** row whose Source
names the predecessor. Do not edit the frozen row. Do not reopen a `declined` Insight
by mutating it — that is also a new row if the owner's answer no longer holds.

Triage looks at rows that are not `resolved` and not `declined`.

## Rule ownership and triage

Each rule class has an owner (a responsibility, not a job title): MAY, KNOW, HOW. In a
small organisation one person may own all three.

Owners triage asynchronously: `accepted`, `declined` with a reason, or `deferred`. A
declined Insight is still an answer. The agent does not triage unless it *is* the owner
in this session.

## Evolution Work Packages

Accepted Insights are bundled — a cluster, or one significant Insight — into a normal
Work Package. The Intent describes the observed problems. Shaping specifies the rule
change, including a governance and security spec when MAY moves. Generation edits the
affected artifacts. Verification and Validation test the changed rules. The **Rule
Owner** resolves Acceptance.

When that Acceptance resolves, set every bundled Insight to `resolved (<this WP>)`.

## The Rulebase

Rule artifacts live in a versioned, central Rulebase. Larger organisations layer a
baseline and declared overlays. The agent does not invent a rollout programme.
