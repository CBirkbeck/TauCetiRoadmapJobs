# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 8ad0fc3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `b54c9ef`: the previous review had no finding, and both of its format notes are repaired, one sentence of 4.4 and one docstring, with no formula, hypothesis, locator, supplier or Lean statement touched. The class-equation bound that the reworded sentence of 4.4 rests on was recomputed on small cases. Accepted with no finding and one small correction, about the description; the questions left to the human reviewers are those of the previous review.

## C01 — Two sentences of the description say that `Suggested.lean` changes only its module documentation

The first paragraph ("The cumulative PR changes README.md and Suggested.lean's module documentation") and the closing line ("Suggested.lean changes only its module documentation") leave out the docstring of `IsQuasiBialgebra`, which this head changes against `main` ("including the actual pentagon" became "including the pentagon"); the second paragraph of the same description says so. Writing "its module documentation and the docstring of `IsQuasiBialgebra`" in both places makes the three agree. No declaration is affected.

## Previous findings

The previous report (of `b54c9ef`) had no finding; its two format notes, for the record:

- N01 — repaired: the docstring of `IsQuasiBialgebra` in `Suggested.lean` (line 35) reads "Full normalized quasi-bialgebra laws, including the pentagon."; "actual" occurs nowhere in the folder.
- N02 — repaired: 4.4 (line 564) reads "Prove both validity of every pair of the finite family and coverage of every allowed pair"; the family is the one the preceding sentences define.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.4 bounded finite family (sentence reworded: "every pair of the finite family") | `R=0,1,2,3,5`; `G=1, C₂, S₃` | `R=0`: `r_α≥1`, no pair. `R=1,2`: `Q=1`, `n≤1`, trivial group, `r=1`. `R=3`: `Q=2`, `n≤4`; `C₂` has `r=4>3`, excluded by the rank filter, not the bound. `R=5`: `Q=3`, `n≤81` | consistent; "the finite family" is the group structures on `Fin n` with normalized `μ_n`-valued cocycles passing the rank filter |
| 4.4 class-equation bound `d_j≤(k−j+1)d₁⋯d_(j−1)`, `d_j≤k^(2^(j−1))` (context of the changed line) | `S₃`, `k=3`, centralizer orders `2,3,6`; `C₂`, `k=2`, orders `2,2` | `S₃`: `1/2+1/3+1/6=1`; `2≤3`, `3≤2·2=4`, `6≤1·6` (equality); against `3,9,81`. `C₂`: `1/2+1/2=1`; `2≤2`, `2≤1·2` | holds |
| `IsQuasiBialgebra` (docstring reworded, body untouched) | the body's fifth conjunct | it is the pentagon on `H ⊗ (H ⊗ (H ⊗ H))`, so "including the pentagon" describes the definition | docstring true |

The rows for the untouched statements stand as in the previous review, of `b54c9ef`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | CohomologyOfGroups §6.1 | on main, "6.1 Normalized cochains and the extension filtration" | yes: normalized cochains | citation unchanged; one sentence of 4.4 reworded |
| 4.4 | HopfBraidingAndDoubles §§3.1–3.2 | on main, "3.1 Categorical and coordinate constructions", "3.2 Braided equivalence and factorizability" | yes: the ordinary double, compared at `α=1` | citation unchanged |

- Source locators checked against the text: none new (the change adds or alters no locator; the seeded sample falls in no changed locator).
- Library declarations opened at the pin: `sum_conjClasses_card_eq_card` in `Mathlib/GroupTheory/ClassEquation.lean`, named in the needs line of 4.4.
- Cross-roadmap citations resolved: the 2 rows above, both headings found on main.
- Record: no layer, heading or item removed against the merge base (0 headings removed, 4 added; 0 Lean declarations removed, added or restated); nothing changed outside the folder.
- Elaborated signatures: unchanged from the previous head (the Lean diff is one docstring); none lost a binder.
- Automatic checks: all passed (a note on `import Mathlib`, not a remark). Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (lines 77 and 86).
- Pull request text: title and description read against this head and the change against `main`; one small correction (C01), no change left unstated.

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles states the class-equation bound for the untwisted double; 4.4 here owns the twisted family, of which that is the case `α=1` (left to the human reviewers). Another open pull request touches this folder's metadata and merges cleanly with this one.

Source independence: changed passages only; 2 reworded passages (one sentence of 4.4, one docstring), each an exchange of a few words in the roadmap's own earlier text, so no new wording to compare with a source; largest share [EGNO], 19 of 66 citations; arrangement not compared (no layer added, removed or reordered). [Kassel] could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik (2015) and Kassel (1995); the twisted double of Dijkgraaf–Pasquier–Roche (1990), its modular data in Coste–Gannon–Ruelle (2000), and the congruence property of Dong–Lin–Ng (2015); consumed by TensorFibreFunctorsAndReconstruction. Rests on the README's sources and the five texts read.

## Not verifiable

- [Kassel] Chapter XV locators (untouched text): the book is behind the publisher's paywall; no legal copy found.
- [DLN] printed pp. 2124 and 2128 (untouched text): only the arXiv version was read, whose pages are numbered from 1.
- The description's statement that the hosted build is pending: not opened; the local elaboration passes.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV (15 of 66 citations, the source lines of 2.1, 2.2, 3.2 and 4.2) could not be read; its numbers, pages and wording were not compared.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (`README.md` lines 486–492). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound, here for all `α` with `Q=⌊(R+1)/2⌋`, there for `α=1`. Which keeps it after both merge is yours to decide.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request listed in the description as a dependency. Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 describes a bounded family with a rank filter and disclaims a runtime claim (`README.md` lines 557–578). Whether this is mathematical background or a computational procedure is yours to judge.
