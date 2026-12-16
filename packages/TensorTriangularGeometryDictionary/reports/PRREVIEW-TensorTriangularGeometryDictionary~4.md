# Review of TensorTriangularGeometryDictionary (pull request #6567 at c6cafab)

**Verdict:** accepted

**Summary.** Accepted: no finding. The roadmap folder has not changed since the head the previous review accepted, and the pull request's addition to DGAInfinity is the same 46 lines after the merge of main. The title and description were read against this head: the validation clause of the previous review is repaired, and one sentence of the summary block is contradicted by the Lean signatures (one small correction); one format note is carried over. Neither blocks. Three points remain for the human reviewers.

## C01 — The description says the two spectrum theorems assume no shift compatibility, and both assume the Koszul-sign commutation of the tensor product with the shift

The summary block of the description says: "`spectralSpace_spc` and `exists_continuous_comparisonMap` assume neither shift compatibility nor essential smallness". Its first paragraph uses "commutes with the shift up to the Koszul sign" for the standing setting, so a reader takes the sentence to mean that these two statements drop that commutation. They do not: both carry the hypothesis `[(curriedTensor C).CommShift₂Int]` in `TauCetiRoadmap/TensorTriangularGeometryDictionary/Suggested.lean`, and at the pin `Functor.CommShift₂Int` is `Functor.CommShift₂` for the setup `CommShift₂Setup.int`, whose field `comm` makes the shift isomorphisms in the two variables commute up to `ε p q = (−1)^(p·q)` (`Mathlib/CategoryTheory/Shift/CommShiftTwo.lean`); at p = q = 1 that is the sign −1. What the two statements leave out is the second item of README 1.1, the compatibility of the associator, the unitors and the symmetry with the shift identifications, as the module docstring of the Lean file says.

The sentence would be right as: "`spectralSpace_spc` and `exists_continuous_comparisonMap` assume the shift commutation of the tensor bifunctor (`Functor.CommShift₂Int`) but neither the compatibility of the associator, unitors and symmetry with the shift nor essential smallness".

## N01 — The route of 8.1(v) states the Koszul vanishing criterion for one element and uses it for an ideal

Carried from the previous reviews, the text being unchanged. In 8.1(v) (README line 1161) "Hom*(c//r, z) and Hom*(c, z//r) both vanish exactly when r acts invertibly on Hom*(c, z)" is used for z//a with a finitely generated; adding "by induction on the generators of a" would say how.

## Previous findings

- The previous report (of `311e255`) has no R-numbered finding.
- C01 of that report (small correction) — repaired: the validation paragraph now reads "outside the roadmap folder the diff changes only `TauCetiRoadmap/DGAInfinity/README.md`, where it adds §5.6 and the three list entries named above", which is what the diff against the base shows.
- N01 (format note) — not repaired: README line 1161 still reads "Hom*(c//r, z) and Hom*(c, z//r) both vanish exactly when r acts invertibly on Hom*(c, z), so by (ii) z is L_V-local exactly when z//a = 0"; written again above as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Description: the two spectrum theorems "assume neither shift compatibility nor essential smallness" | the elaborated hypotheses of `spectralSpace_spc`, `exists_continuous_comparisonMap`; `CommShift₂Setup.int` at (p, q) = (1, 1), (0, 1) | both carry `CommShift₂Int`; ε(1, 1) = −1, ε(0, 1) = 1; no essential-smallness hypothesis | first half contradicted | C01 |
| DGAInfinity §5.6 (cited by 5.1(i)), unchanged by the merge of main | empty family; X = 0; D(ℤ), triangle ℤ → ℤ → ℤ/p | ⨁_∅ Hom(X, Y_i) = 0 = Hom(X, 0); Hom(0, −) = 0 on both sides; Hom(ℤ/p, ⨁_n ℤ/p) = ⨁_n ℤ/p | holds | none |
| Description: "merges cleanly with `main`", entry after ProfiniteCohomologyPartII, after McKaySkewGroup | three-way merge of this head with main (8cfa2e6); Downstream consumers of DGAInfinity at this head | 0 conflicts; lines 1934, 1936, 1938 are the McKaySkewGroup, ProfiniteCohomologyPartII and this roadmap's entries, in that order | as described | none |
| Description: outside the folder only `TauCetiRoadmap/DGAInfinity/README.md` changes | diff against the base | 4 files: 3 in the folder (1864 lines), DGAInfinity README (46 added, 0 removed: §5.6, one entry each in Downstream consumers, From Mathlib, References) | as described | none |
| Description: LocalizationOfDGCategories §0.3 in the Conventions, 3.1(iii), 8.1; §5.1 in a Check of 4.1; all other roadmaps on main | README citations of that roadmap; the nine supplier folders and ChromaticHomotopyTheory on main | §0.3 at lines 85, 528–533, 1123, 1174; §5.1 at 667, 675; §§0.3, 3.3, 5.1 exist at the head of #3788 (db5c3e3); eight suppliers and ChromaticHomotopyTheory on main, LocalizationOfDGCategories not | as described | none |

The rows of the earlier reviews stand for every statement of the folder, as in the previous review, of `311e255`: none changed.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.1(i) | DGAInfinity §5.6 | yes, added by this pull request, after §5.5 at the end of Layer 5 | yes: thickness of the compact objects, with its proof | identical to the text read at `311e255`; main's new §8.5 lies in another layer |

- Changed lines in the roadmap folder since `311e255`: 0. In `TauCetiRoadmap/DGAInfinity/README.md` the difference since `311e255` is main's own (its §8.5, its ProfiniteCohomologyPartII entry, three renamed library names); this pull request's addition against the base is the same 46 lines.
- Library declarations opened at the pin: 2 (`CategoryTheory.Functor.CommShift₂Int` and `CategoryTheory.CommShift₂Setup.int`, `Mathlib/CategoryTheory/Shift/CommShiftTwo.lean`).
- Description against the head: the summary block and every prose paragraph were compared with the README Summary, 1.1, the citations of LocalizationOfDGCategories, the supplier contracts, the Downstream consumers and the Lean file with its docstring. One sentence is contradicted (C01). The headline list of the prose agrees with the README Summary; the Balmer–Favi formula is named in the Lean docstring as not statable.
- Cross-roadmap citations resolved again: LocalizationOfDGCategories §§0.3, 3.3, 5.1 at the head of #3788; no citation or Lean name is found nowhere.
- `Suggested.lean` elaborates with four `sorry` warnings and nothing else. The automatic checks all pass on this head.
- Dependency check output: `depcheck: 36 roadmaps, 142 edges, 0 problem(s)`. Outside this folder and DGAInfinity the diff against the base is empty.
- Seeded sample: no section of it lies in a changed passage (there is none); the locators stand as checked in the full review.

Overlap check: read LocalizationOfDGCategories (open), GeneralAlgebraicKTheoryPartII and ChromaticHomotopyTheory (main); the graded centre and tensor-free central localization are owned by LocalizationOfDGCategories §§0.3, 5.1 and cited; finite chromatic localizations by GeneralAlgebraicKTheoryPartII §§4.5–4.6 and cited; the telescope separation by ChromaticHomotopyTheory, Part II; nothing has two owners.
Source independence: changed passages only: no passage of the folder changed, nothing to compare. As in the previous reviews: largest share Balmer2010, 28 of about 246 locators; contents compared with Balmer2010: independent.
Research link: the README's sources state their main theorems in this vocabulary: stratification of spectral Mackey functors (Barthel–Heard–Sanders 2023), Quillen stratification (Barthel–Castellana–Heard–Naumann–Pol 2025), permutation modules (Balmer–Gallauer 2025), isotropic points (Vishik 2024), cosupport (Barthel–Castellana–Heard–Sanders 2023). Rests on the README's Downstream consumers and those texts.

## Not verifiable

- HoveyPalmieriStrickland1997 (Thm 2.1.3(d), Thm 3.3.3, Appendix A): recorded as uncertified; each use is also carried by a source that was read.
- LocalizationOfDGCategories §§0.3, 3.3, 5.1 were read at the current head of #3788 and can change before it merges.
- The description's count of earlier review rounds, and its generated merge-order chain before #3788 (#2270, #5273), were not checked.

## Source issues

- **Gap** in Balmer2010 at Prop 4.2, p. 14: the source says locality is equivalent to the condition that a ⊗ b = 0 forces a or b ⊗-nilpotent; it should assume K ≠ 0, since for K = 0 the condition holds and the empty spectrum is not local; affects nothing.

## For the human reviewers

- 3.1(iii), 8.1 and a Check of 4.1 rest on LocalizationOfDGCategories, which exists only in another author's open pull request #3788; the description says #3788 must merge first.
- The pull request adds §5.6, a Downstream consumers entry, a From Mathlib line and a References entry to `TauCetiRoadmap/DGAInfinity/README.md`; its mathematics was checked, its owner may want to see it.
- HoveyPalmieriStrickland1997 is cited without a certified copy (`TauCetiRoadmap/TensorTriangularGeometryDictionary/README.md` lines 886, 966, 1668); every use is doubled by a source that was read.
