<!-- Template for plan.md. Copy once every spec carries a current sign-off mark, fill in
     the placeholders, then delete this comment. -->

# Plan — <Work Package name>

Derived from `spec.md` revision <n>.

## Revision & sign-off

<!-- The last entry below is this document's current revision. While it's unsigned, it may
     be freely rewritten — nothing here is durable until it's signed off and committed.
     Write the description once, when it's ready for Plan Calibration; don't update it
     after every draft pass. Once the entry carries its sign-off mark and is committed,
     don't edit it again: a further change adds a new entry, never an edit to the old one —
     there is no separate "awaiting calibration" label to remove, since whether a revision
     is signed is read off whether a mark is nested under it, not stated in words. Once
     signed off, the entry below gains a nested mark, e.g.:
- **Revision 1 — <what this revision covers>.**
  - Plan Calibration: approved at revision 1 — <name>, <date>
-->

- **Revision 1 — <what this revision covers, e.g. what it derives from the spec>.**

## Constraints from the human

<!-- What the human stated at Planning that the signed spec(s) don't say — deadlines,
     availability, work waiting downstream, goals beyond the spec. "Nothing you don't
     already know" is a complete answer. -->

## Milestones

<!-- Scope each milestone so it's demonstrable and validatable on its own. -->

**M1 · <what it delivers, in words>**

## Tests and test data

<!-- Delete if none. -->

## Mocks and probes

<!-- Delete if none. -->

## Deployment activities

<!-- Delete if none. -->

## Dependencies

<!-- Delete if none. -->

## Ordering rationale

<!-- What this order front-loads, what it therefore defers, and why — weighed against the
     four ordering principles and any constraint the human stated. -->

## Hingepoints

<!-- No table here: `hingepoint-register.md` (`assets/hingepoint-register-template.md`)
     already carries every field a plan-level table would need, plus status and the
     Flow-Uptime timestamps this file doesn't — a second table would drift from it. This is
     how this Plan satisfies the Guide's requirement (§7.3) that a Plan define planned
     Hingepoints: by reference, not by a duplicate table. Reference each one above, at the
     point in the plan where it becomes relevant, by ID and enough words to be understood —
     never only by ID.
     Every Plan's last planned Hingepoint is Acceptance (a DECISION: the named person
     confirms the result satisfies the Intent). Reference it in words here; the register
     row must name whom its input is needed from — "the working human" is valid only if
     stated. Delete this comment once at least one Hingepoint has been placed and
     referenced above. -->

## Known unknowns — disposition

<!-- Every known unknown from Shaping gets exactly one: resolved now, placed as a
     Hingepoint, de-risked by a probe scheduled before the work that depends on it, or
     accepted with a stated reason. -->

| Known unknown (from spec) | Disposition |
|---|---|

## Gates

Per milestone: generation → 6a self-review → 6b <on | off, per plan> → 6c architect review
against spec §2 and §3 → validation against spec §1 and §4 → one commit.

## Order

<!-- The milestone/Hingepoint sequence in one line. -->

## Out of scope

<!-- Delete if none. -->
