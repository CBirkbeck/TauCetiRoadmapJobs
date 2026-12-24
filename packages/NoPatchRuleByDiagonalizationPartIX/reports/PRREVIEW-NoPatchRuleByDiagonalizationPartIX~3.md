# Review of NoPatchRuleByDiagonalizationPartIX (pull request #8418 at b8dec75)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one sentence changed since `e99fe8b` (the Numbering bullet of Conventions) is now true and repairs the earlier C01, and the description's sentence on the sparse-minor class repairs C02; the title and description agree with the head. No small correction; 2 format notes carried from the previous review, neither blocking. The two questions for the human reviewers (arrangement after the library's modules, reuse of Apache-2.0 declarations) stand.

## N01 — `Nat.testBit` and `Int.testBit` are listed under "From Mathlib" but are not Mathlib declarations

Carried, not repaired (`README.md` line 913). `Nat.testBit` is in Lean core and `Int.testBit` in Batteries (`Batteries/Data/Int.lean` at the pin); Mathlib only re-exports them. NoPatchRuleByDiagonalization §1.4 words it "Batteries' `Int.testBit`, through Mathlib"; the same wording fits here.

## N02 — Layer 0 counts 46 inequalities; 45 distinct ones are listed

Carried, not repaired (`README.md` line 38, "states the 46 such inequalities", and the description, "the 46 budget inequalities"). The layer lists 44 labelled items, of which (A6) is two inequalities: 45. The figure 46 = 14 + 32 counts goals of the library, (S2) closing two of them, as 0.4 itself says. "46 goals, 45 distinct inequalities" would be exact.

## Previous findings

The previous report has no finding (R); its small corrections and format notes are accounted for here.

- C01 — repaired: "holds the statement numbered §N(x) in the text this roadmap was written from, x being the m-th letter" (`README.md` line 31); no citation by other parts is claimed any more.
- C02 — repaired: the description now reads "Of the three classes, sparse minors alone remain a hypothesis here; NoPatchRuleByDiagonalizationPartII gives their route."
- N01 — not repaired: line 913 unchanged; written again above.
- N02 — not repaired: line 38 and the description unchanged; written again above.

## Verified sound

| statement | probe | README | computed or read | result |
| --- | --- | --- | --- | --- |
| Conventions, Numbering (changed) | the bullet's correspondences against the filed text (board issue 40917) | §1(c) is 1.3; §3(c) is 3.3; §4(a), §4(b) are 4.1, 4.2; theorem of §7 is 7.3; §10 is 10.1; §11 is 11.1 | filed §1(c) "(GA) holds" ↔ heading 1.3 "The class (GA)"; §3(c) (MS) ↔ 3.3; §4(a) balance iff, §4(b) emission at 8k ↔ 4.1, 4.2; §7, §10, §11 unlettered theorems ↔ 7.3, 10.1, 11.1 | true |
| 1.3 (GA), cited by the changed bullet | cubic closure at the least fuel f = 4096 | costs ≤ f(n+1) when f(n)³ ≤ f(n+1) | 1024·4096² = 17,179,869,184 ≤ 4096³ = 68,719,476,736 | holds |
| Description against the head | constants and suppliers | Q = B(10^902), depth 10^905·T, cost B(10^100) at width B(1000), (N·L)-sparse, 1/4-near; nine suppliers | same constants in the Summary and 3.3; the nine roadmaps of "Depends on" are exactly those under "Exact supplier contracts" | agrees |

The rows for untouched statements stand as in the previous review, of `e99fe8b`.

- Change since `e99fe8b`: 1 line of `README.md` (the Numbering bullet); no section, target, source, `*Needs:*` line or Lean statement changed; nothing changed outside the folder (outside-folder diff empty).
- Search of every roadmap on main and at the open heads for "Part IX §": no hit; the changed bullet no longer asserts such citations.
- Dependency check: `depcheck: 108 roadmaps, 497 edges, 0 problem(s)`; no UPWARD, no CYCLE.
- Section check: `sections: 0 finding(s) against 5006ff29e224`, suppliers read at the heads of their open pull requests.
- Elaboration of `Suggested.lean`: five `sorry` warnings (lines 752, 773, 900, 908, 921), nothing else; the worker's automatic checks all passed at this head.
- Fingerprints: no unit of the folder changes fingerprint against main; the roadmap is new.
- Filed text: one paragraph compared (the changed bullet, against the numbering of §§1–11 of board issue 40917); departures: none.
- The changed bullet cites no other roadmap, so no table of supplier citations is owed this round; the previous review's table stands.

Overlap check: read NoPatchRuleByDiagonalization, NoPatchRuleByDiagonalizationPartX, NoPatchRuleByDiagonalizationPartIV; looms, kits, the classes and PA_φ are owned by NoPatchRuleByDiagonalization (§§3.3–4.3) and cited here; the routes of (GA), (MS), (I3_φ), regular looms and socket charges are owned here; nothing owned twice. The change touches no ownership.

Source independence: changed passages only; 1 passage compared with 1 source (OAI26lib), none shared: the bullet is the roadmap's own bookkeeping and cites no source. The diff adds, removes or reorders no layer, so the arrangement was not compared again (largest share OAI26lib, 34 of 34 locators, as before).

Research link: The roadmap writes the routes of (I3_φ), (GA) and (MS) in the diagonal argument against the patch rule of the OpenAI Math Release formal library (OpenAI, 2026), whose `no_patch` feeds conditional statements on divisor classes of surfaces over finite fields and on Ш over function fields; rests on the README's Summary and on OAI26lib (PhaseA, Final), both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics, importance and fit: all headlines are carried by openai/math, Tensor/Diagonal (PhaseA, PhaseALoom, SeparatorNumeric, SeparatorMeso), read at 25d68c0. Field: combinatorics of port maps and circuit costs, mathematics. No cited author is the pull request's author.

## Not verifiable

- The exact goal forms of the reconstructed cost inequalities (C1)–(C10) of 0.4 and (D1)–(D7) of 0.5 (untouched; as in the previous review): the library closes them without printing them.
- OAI26lib files SeparatorConstruction, DiskCable and DiskSpec, named in the References, were not opened; no changed passage cites them.

## Source issues

- none

## For the human reviewers

- **Arrangement.** Layers 1–11 follow OAI26lib's modules (SeparatorGraded/Numeric, SeparatorFast, SeparatorMeso, SocketCharge, PhaseALoom, PhaseABus, PhaseAWeave, PhaseA, PhaseALoomHost, PhaseASpeed) in import order; the Dependencies force that order, and no wording is shared.
- **Licence.** OAI26lib is Apache-2.0, its copyright placeholder unfilled. `Suggested.lean` definitions `Loom.Weavable`, `Loom.Valid`, `Loom.Neat`, `Loom.Regular`, `Receipt`, `ticket`, `money`, `socketCharge` share names and content with PhaseALoom.lean and SocketCharge.lean of openai/math; encodings differ.
