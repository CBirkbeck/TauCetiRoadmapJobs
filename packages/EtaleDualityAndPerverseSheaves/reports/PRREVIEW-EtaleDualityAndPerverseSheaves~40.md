# Review of EtaleDualityAndPerverseSheaves (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted with no blocking findings, no small corrections and two carried format notes. The folder has no changes since the accepted review of `ff00df2`, and the current title and description accurately cover its citation-only revision. The build, dependency and section checks pass; fingerprint classification remains unverifiable because the head conflicts with the branch it merges into. No question remains for a human decision beyond final approval.

## N01 — The slug after §AG2.1a.6 names no heading, anchor or declaration

In `TauCetiRoadmap/EtaleDualityAndPerverseSheaves/README.md`, §6.5, line 7019, “§AG2.1a.6 / contracting-hecke-trace-formula” leaves a reader searching for an identifier that is absent. `TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/README.md`, line 1098, calls the section “Contracting Hecke-correspondence trace formula”. The slug could be omitted or replaced with that title.

## N02 — The consumer sentence is labelled as a Check

The same bullet under **Checks.** at line 7019 reports downstream uses without testing a value or property. It would fit in the surrounding prose of §6.5.

## Previous findings

The review of `ff00df2` had no P1 or P2 findings. Its two format notes remain:

- N01 — not repaired: §6.5 still writes “§AG2.1a.6 / contracting-hecke-trace-formula” at line 7019; carried as N01.
- N02 — not repaired: the consumer sentence remains under **Checks.** at line 7019; carried as N02.

## Verified sound

| Statement | Instances tried | Values computed on the left | Values computed on the right | Result; change |
| --- | --- | --- | --- | --- |
| §6.5 trace formula cited by the PR's sole changed sentence | Identity correspondence on P² over F₂, constant Q₃ coefficients, n = 1, U = X | Frobenius trace: 1 + 2 + 4 = 7 | Seven rational points, each with stalk trace 1: (2³ − 1)/(2 − 1) = 7 | Equal; ram = 1 < 2. No change. |

The untouched statements' other adversarial rows stand as in the previous review of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.5 consumer sentence | AutomorphicGaloisRepresentationsPartII §AG2.1a.6 | Yes, on main, lines 1098–1140 | Yes: proper first leg, quasi-finite second leg, coefficient bounds, common Frobenius bound, and application of §6.5 with U = X | Consumer citation; no new supplier edge. |

- Changes: 0 lines since `ff00df2`; against the merge base, one citation replacement, no changed headings, layers, declarations or suppliers. Metadata retains `core = true`.
- Source locators newly checked: 0; none is added or changed, and none of the 15 seeded targets intersects the incremental diff.
- Cross-roadmap citations reopened: 1, the consumer above; 3 nearby scope sections reread. No new ownership claim or additional out-of-scope file change.
- All worker automatic checks passed, including the supplier-gap check; none was set aside. Direct targeted build passed; direct Lean elaboration gave only two `sorry` warnings. The build also emitted a Mathlib module-system notice.
- Four elaborated signatures compared with the unchanged declarations; both apparent missing `Category` binders are present as `Category.{u_2, u_1}`. No signature changed.
- Dependency check: `depcheck: 163 roadmaps, 1097 edges, 0 problem(s)`; no UPWARD or CYCLE. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- PR prose: “In the other changed READMEs only citations change, or names and numbers that belong to one” matches this folder. Its totals, 91 READMEs and 15 `Suggested.lean` files, match the diff. Shared-folder rebasing is stated; no description correction is needed for this folder.
- Filed text: none found.

Overlap check: read the scope sections of EtaleCohomologyFoundations, LefschetzPencilsAndVanishingCycles and FourierDeligneTransform, and AutomorphicGaloisRepresentationsPartII §AG2.1a.6. The incremental diff changes no ownership; the general trace formula remains EtaleDualityAndPerverseSheaves §6.5's, applied by the cited consumer. The earlier overlap audit otherwise stands.

Source independence: changed passages only; 0 changed roadmap passages, 0 new source comparisons. The earlier wording comparison stands. The previously recorded largest source is BBD-1982; its share was not recounted. No layer is added, removed or reordered, so arrangement was not compared again.

Research link: §6.5's Fujiwara–Varshavsky formula (Varshavsky 2007, Theorem 2.3.2, generalising Fujiwara's proof of Deligne's conjecture) is what AutomorphicGaloisRepresentationsPartII §AG2.1a.6 and EndoscopicTransferAndUnitaryTraceComparison §7.10a apply to PEL and Igusa Hecke correspondences. Rests on the README and those consumers' text.

Scope: mainstream mathematics — the change adds no section, target or source, so the check passes without more. Headlines rest on Beilinson–Bernstein–Deligne, Astérisque 100 (SMF, 1982), and Varshavsky, Geom. Funct. Anal. 17 (2007); venues as the README's reference list gives them, not re-verified at the publishers in this round.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint-change classification: the head conflicts with the branch it merges into, so no merged fingerprint report could be made; the record's kinds were not inferred.

## Source issues

- none

## For the human reviewers

- none
