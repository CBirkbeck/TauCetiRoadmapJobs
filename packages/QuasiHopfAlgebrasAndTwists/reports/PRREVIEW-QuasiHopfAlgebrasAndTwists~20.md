# Review of QuasiHopfAlgebrasAndTwists (pull request #5372 at 8ad0fc3)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `8ad0fc3`: the folder is as the previous review accepted it, and this round read the rewritten title and description against the head and against the change from `main`. Both small corrections of the previous review are applied in the description; one remains, that the description no longer names the two suppliers the revision adds. Accepted with no finding, one small correction and no format note; the questions left to the human reviewers are those of the previous review.

## C01 — The description does not say that the revision adds two suppliers

Against `main`, the supplier contracts gain two subsections, "From CohomologyOfGroups" and "From BraidedFusionAndModularData" (`README.md` lines 667–672 and 683–689), and the needs lines of 4.3 and 4.4 cite them (lines 517 and 580–581); neither roadmap is named in the README on `main`. The description names PivotalSpherical §§8.1–8.3 and the pinned declarations, and speaks of "Gauss-sum comparisons" and a "cohomology-annihilation theorem", but names neither roadmap, so a reader who orders merges or checks suppliers does not learn of the two new edges. Both are on `main` and their sections state what is used (table below), so nothing is wrong with the edges themselves.

A sentence that would be right, after the paragraph on 4.4: "The revision adds two suppliers, both on main: CohomologyOfGroups §6.1 (normalized cochains, used in §4.4) and BraidedFusionAndModularData §§2.3 and 3.1 (modularity of the centre of a spherical fusion category and Gauss sums, used in §4.3)."

## Previous findings

The previous report (of `8ad0fc3`) had no finding; its two small corrections, for the record:

- C01 — repaired: the description now reads "fixes the multiplication cocycle `b_a` in §4.2 by an explicit formula with its normalization and twisted cocycle identity as targets" and lists "§§2.1, 2.2, 3.2 and 4.2".
- C02 — repaired: the description now reads "both name the §4.3 and §4.4 end results; the module documentation also names the double and simple-module carriers they require", as `README.md` lines 14–17 and `Suggested.lean` lines 13–17 have it.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.4 finite-root representative `α′=α·δγ` (description: "complete normalized finite-root family") | general `n=|G|`; `G=C₂`, `α(1,1,1)=−1` | `α′ⁿ=αⁿ·δ(γⁿ)=δd·δ(d⁻¹)=1`. `C₂`: normalized 2-cochains have one free value `c(1,1)`, `δc(1,1,1)=c(1,1)c(1,1)⁻¹=1`; `α²=1`, `d=γ=1`, `α′=α` in `μ₂` | holds |
| 4.4 class-equation bound `d_j≤(k−j+1)d₁⋯d_(j−1)`, `|G|≤Q^(2^(Q−1))` (description: "exact projective-simple rank filter … coverage") | `G=1`; `C₂`; `S₃` | `G=1`: `r=1`, `Q=1`, bound `1`. `C₂`: `r=4≥3`; `R=3` gives `Q=2`, bound `4≥2`; `R=2` gives `Q=1`, excludes `C₂`. `S₃`: `1/2+1/3+1/6=1`; `2≤3`, `3≤4`, `6≤6`; `r=8≥5`, bound `4⁸≥6` | holds |
| 4.3 row orthogonality consumed from `FDRep.char_orthonormal` (description: "under its algebraically closed/invertible-order hypotheses") | `C₂` over ℂ, trivial and sign characters | `(1/2)(1·1+1·1)=1`; `(1/2)(1·1+1·(−1))=0`; the declaration's section has `[IsAlgClosed k]`, `[Fintype G]`, `[Invertible (Nat.card G : k)]` | holds |
| 4.4 use of `groupCohomology.natCard_nsmul_eq_zero` (description: "same-universe … over ℤ") | signature at the pin | `{k G : Type u} [CommRing k] [Group G]`, `x : groupCohomology A (n+1)`, `Nat.card G • x = 0`; `ℤ` and `Fin n` are both in `Type` | as described |

The rows for the untouched statements stand as in the previous review, of `8ad0fc3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | CohomologyOfGroups §6.1 | on main, "6.1 Normalized cochains and the extension filtration" | yes: normalized cochains `C̄ⁿ(G,M)` | unchanged this round; not named in the description (C01) |
| 4.3 | BraidedFusionAndModularData §§2.3, 3.1 | on main, "2.3 The modular centre", "3.1 Gauss sums" | yes: modular centre of a spherical fusion category over ℂ; `τ±` | unchanged; not named in the description (C01) |
| 4.3 | PivotalSpherical §§8.1–8.3 | on main, "8.1 The category", "8.2 Pivotal structures", "8.3 Spherical structures" | yes | unchanged; named in the description |
| 4.3 | InductionRestriction §§7.2–7.4 | on main, all three headings | yes: projective representations, twisted group algebra, the extension of a factor set | unchanged |
| 4.3, 4.4 | HopfBraidingAndDoubles §§1.1, 2.2, 3.1–3.2 | on main | yes | unchanged; as in the previous review |

- Source locators checked against the text: none new (no folder change; the seeded sample falls in no changed passage).
- Library declarations opened at the pin: 6 (`FDRep.char_orthonormal` in `Mathlib/RepresentationTheory/Character.lean`; `groupCohomology.natCard_nsmul_eq_zero` in `TauCeti/RepresentationTheory/Homological/GroupCohomology/Corestriction.lean`; `sum_conjClasses_card_eq_card` in `Mathlib/GroupTheory/ClassEquation.lean`; the three `Module.Basis` positive-character declarations in `TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Character.lean`).
- Cross-roadmap citations resolved: the 5 rows above, 11 section headings found on main; the tool lists no citation or Lean name found nowhere.
- Record: against the merge base, 0 headings removed, 4 added; 0 Lean declarations removed, added or restated; 0 layers removed or retitled; nothing changed outside the folder.
- Dependency check: `depcheck: 36 roadmaps, 149 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates at the pins, `sorry` the only warning (lines 77 and 86), run once the compiled Mathlib on the worker was readable again.
- Pull request text: title and every paragraph of the description read against the head and the diff against `main`; the head named in the closing line is the live head, and the hosted run it links reports success at that head; one small correction (C01).

Overlap check: read HopfBraidingAndDoubles (main and its open revision), TensorFibreFunctorsAndReconstruction, GenericQuantumGroupTensorCategories; nothing shared on main. The open revision of HopfBraidingAndDoubles states the class-equation bound for the untwisted double; 4.4 here owns the twisted family, of which that is the case `α=1` (left to the human reviewers). Another open pull request touches this folder's metadata and merges cleanly with this one.

Source independence: changed passages only; the folder has no changed passage this round, so no new wording to compare with a source; largest share [EGNO], 19 of 66 citations; arrangement not compared (no layer added, removed or reordered). [Kassel] could not be read.

Research link: Drinfeld's quasi-Hopf algebras and gauge twists as in Etingof–Gelaki–Nikshych–Ostrik (2015) and Kassel (1995); the twisted double of Dijkgraaf–Pasquier–Roche (1990), its modular data in Coste–Gannon–Ruelle (2000), and the congruence property of Dong–Lin–Ng (2015); consumed by TensorFibreFunctorsAndReconstruction. Rests on the README's sources and the five texts read.

## Not verifiable

- [Kassel] Chapter XV locators (untouched text), and the description's statement that they were checked on printed pp. 369–376 and 379–381: the book is behind the publisher's paywall; no legal copy found.
- [DLN] printed pp. 2124 and 2128 (untouched text), and the description's "§1.3, pp. 2128–2129": only the arXiv version was read, whose pages are numbered from 1; the journal's host is one the sources service does not read.

Automatic checks set aside as false positives: the targeted build stopped because the compiled Mathlib on the worker was unreadable (object files written by another Lean release, then rebuilt); no line of the roadmap is involved: the file elaborates at the pins with `sorry` the only warning, and the hosted build of this head succeeds.

## Source issues

- none

## For the human reviewers

- Not tested: [Kassel] Chapter XV (15 of 66 citations, the source lines of 2.1, 2.2, 3.2 and 4.2) could not be read; its numbers, pages and wording were not compared.
- Scope: 4.3 states its congruence and Galois conclusion conditional on [DLN] Theorem II, which no roadmap on `main` plans (`README.md` lines 486–492). Whether a roadmap should own that theorem is a planning decision.
- Scope: 4.4 and an open revision of HopfBraidingAndDoubles both prove the class-equation bound, here for all `α` with `Q=⌊(R+1)/2⌋`, there for `α=1`. Which keeps it after both merge is yours to decide.
- Scope: `README.md` 2.2, 2.3 name NonsymmetricTannakaReconstruction, an open pull request listed in the description as a dependency. Whether this revision waits for it is a merge-order decision.
- Scope: 4.4 describes a bounded family with a rank filter and disclaims a runtime claim (`README.md` lines 557–578). Whether this is mathematical background or a computational procedure is yours to judge.
