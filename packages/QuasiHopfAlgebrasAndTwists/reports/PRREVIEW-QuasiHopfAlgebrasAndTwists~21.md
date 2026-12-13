# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 8ad0fc3)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `8ad0fc3`: the folder is as the previous review accepted it, and this round read the title and the description, as they stand now, against the head and against the change from `main`. The one small correction of the previous review is applied: the description now names the two suppliers the revision adds. Accepted with no finding, no small correction and no format note; the questions left to the human reviewers are those of the previous review.

## Previous findings

The previous report (of `8ad0fc3`) had no finding; its one small correction, for the record:

- C01 — repaired: the description now reads "The revision adds two suppliers, both on main: CohomologyOfGroups §6.1 (normalized cochains, used in §4.4) and BraidedFusionAndModularData §§2.3 and 3.1 (… used in §4.3)."

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.3 projective class relation `χ(tat⁻¹)=η(t,a)χ(a)`, `η(t,a)=b(t,t⁻¹)/(b(t,a)b(ta,t⁻¹))` (description: "owns the projective column relation with its η(t,a) phase") | general normalized `b`; `t=1`; `b=1` | `x_t x_a = b(t,a)x_(ta)`, `x_(ta)x_(t⁻¹)=b(ta,t⁻¹)x_(tat⁻¹)`, `x_t⁻¹=b(t,t⁻¹)⁻¹x_(t⁻¹)`; trace gives `χ(a)=η⁻¹χ(tat⁻¹)`. `t=1`: `η=1`. `b=1`: `η=1` | holds |
| 4.2 formula `b_a(h,g)=α(a,h,g)α(h,h⁻¹ah,g)⁻¹α(h,g,(hg)⁻¹ahg)` and 4.3's `b_a(a,h)=b_a(h,a)` on `C_G(a)` (description: "explicit formula") | `h∈C_G(a)`; `α=1` | `b_a(a,h)=α(a,a,h)α(a,a,h)⁻¹α(a,h,a)=α(a,h,a)`; `b_a(h,a)=α(a,h,a)α(h,a,a)⁻¹α(h,a,a)=α(a,h,a)`. `α=1`: `b_a=1` | holds |
| Description: "The revision adds two suppliers" | supplier subsections at the head and on `main` | head has 8 `### From` subsections, `main` 6; the two added are CohomologyOfGroups and BraidedFusionAndModularData, each named 0 times on `main`; both folders are on `main` | as described |
| Description: "changes README.md, Suggested.lean's module documentation and the docstring of `IsQuasiBialgebra`" | diff of `Suggested.lean` against `main` | 3 hunks: the module docstring's title, its closing sentences on 4.3 and 4.4, one docstring; 0 declarations removed, added or restated | as described |

The rows for the untouched statements stand as in the previous review, of `8ad0fc3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | CohomologyOfGroups §6.1 | on main | yes: normalized cochains | unchanged this round; now named in the description |
| 4.3 | BraidedFusionAndModularData §§2.3, 3.1 | on main | yes: the modular centre, Gauss sums | unchanged; now named in the description |
| 4.3 | PivotalSpherical §§8.1–8.3 | on main | yes | unchanged; named in the description |

- Source locators checked against the text: none new (no folder change; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: none new; the six of the previous review stand.
- Cross-roadmap citations resolved: the three rows above against `main`; the tool lists no citation or Lean name found nowhere.
- Record: against the merge base, 0 headings removed, 4 added (4.3, 4.4 and the two supplier subsections); 0 Lean declarations removed, added or restated; 0 layers removed or retitled; nothing changed outside the folder.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (lines 77 and 86).
- Pull request text: the title and every paragraph of the description read against the head and the diff against `main`: it says the pull request revises a roadmap on `main`, names the sections added (4.3, 4.4) and specified (1.2, 2.2, 4.2), the unchanged declarations and the two added suppliers; the head in its closing line is the live head. No sentence contradicted.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles states the class-equation bound for the untwisted double; 4.4 here owns the twisted family, of which that is the case `α=1` (left to the human reviewers). Another open pull request touches this folder's metadata and merges cleanly with this one.

Source independence: changed passages only; the folder has no changed passage this round, so no new wording to compare with a source; largest share [EGNO], 19 of 66 citations; arrangement not compared (no layer added, removed or reordered). [Kassel] could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik (2015) and Kassel (1995); the twisted double of Dijkgraaf–Pasquier–Roche (1990), its modular data in Coste–Gannon–Ruelle (2000), and the congruence property of Dong–Lin–Ng (2015); consumed by TensorFibreFunctorsAndReconstruction. Rests on the README's sources and the five texts read.

## Not verifiable

- [Kassel] Chapter XV locators (untouched text), and the description's statement that they were checked on printed pp. 369–376 and 379–381: the book is behind the publisher's paywall; no legal copy found.
- [DLN] printed pp. 2124 and 2128 (untouched text), and the description's "§1.3, pp. 2128–2129": only the arXiv version was read, whose pages are numbered from 1.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV (15 of 66 citations, the source lines of 2.1, 2.2, 3.2 and 4.2) could not be read; its numbers, pages and wording were not compared.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (`README.md` lines 486–492). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound, here for all `α` with `Q=⌊(R+1)/2⌋`, there for `α=1`. Which keeps it after both merge is yours to decide.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request listed in the description as a dependency. Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 describes a bounded family with a rank filter and disclaims a runtime claim (`README.md` lines 557–578). Whether this is mathematical background or a computational procedure is yours to judge.
