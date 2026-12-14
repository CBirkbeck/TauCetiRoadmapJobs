# Review of MobiusFunctionsOfLattices (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 95 changed lines since `d091f12`. Every changed citation was opened at this head or at the pin and each cited section or declaration exists and states what is used; the mathematics of the changed routes of 4.1 and 6.3 is sound and `Suggested.lean` elaborates. One finding blocks: the change makes this roadmap a consumer of GradedPosetsAndGeometricLattices (directly in 6.3, and through ExponentialStructuresAndPartitionLattice in 4.1), while that roadmap consumes six sections of this one, so the two roadmaps now supply each other. There are two small corrections (one in untouched text) and one format note; two points are left for the humans.

## R01 (P2) — This roadmap and GradedPosetsAndGeometricLattices now supply each other, so neither can be placed before the other

A roadmap has one direction of supply; with the change no order of the three roadmaps involved satisfies every supplier list, and two statements this roadmap proved by itself on `main` now wait on a roadmap that waits on it.

The head adds `### From TauCetiRoadmap.GradedPosetsAndGeometricLattices` (§1.4, for 6.3; `README.md` lines 694–697) and `### From TauCetiRoadmap.ExponentialStructuresAndPartitionLattice` (§1.1, for 4.1; lines 682–685). In the other direction, `TauCetiRoadmap/GradedPosetsAndGeometricLattices/README.md` has `### From TauCetiRoadmap.MobiusFunctionsOfLattices` (lines 763–767) listing §§1.1, 1.2, 2.1, 2.2–2.3, 3.1 and 4.1, used by its §§2.1, 2.3, 4.3, 4.5, 5.2, 5.3. And `TauCetiRoadmap/ExponentialStructuresAndPartitionLattice/README.md` §1.1 needs GradedPosetsAndGeometricLattices §1.2 (line 131), so 4.1 here → ExponentialStructuresAndPartitionLattice §1.1 → GradedPosetsAndGeometricLattices → 4.1 here (its §4.5 is "MobiusFunctionsOfLattices §4.1 along the isomorphism of §1.2"). No single section lies on a cycle (GradedPosetsAndGeometricLattices §§1.1–1.4 need nothing from this roadmap), but the roadmaps do. The rule is that supply runs one way, each roadmap citing only roadmaps that come before it in the merge order, so that each can be built on what is already there; here neither of the two roadmaps can come first. The mechanical test of that direction, run over 24 roadmaps and 100 citation edges, reports no problem; the mutual citation was found by reading the two supplier lists.

On `main` both objects were this roadmap's own: 6.3 graded the lower sets by cardinality with its instance (still proved in full in `Suggested.lean`, lines 168–201, and the docstring of the new roadmap's copy says its proof "is that of MobiusFunctionsOfLattices' `Suggested.lean`"), and Step 2 of 4.1 wrote out the product decomposition of `[σ, π]` on `Setoid`. The smallest repair keeps them here: restore the sentence of 6.3 that names the instance and Step 2 of 4.1 as they are on `main`, drop the two new `### From` subsections and the two *Needs* and Dependencies entries, and let GradedPosetsAndGeometricLattices §1.4 and the `Setoid` form of ExponentialStructuresAndPartitionLattice §1.1 cite 6.3 and 4.1 here (the Scope bullet can still say where the `Finpartition` forms and the cover description live). The other way round, moving every section of GradedPosetsAndGeometricLattices that uses this roadmap out of it, is a much larger change.

## C01 — The description does not say that this roadmap gains two suppliers and hands over four scope items

The description's bullet reads "the grading of lower sets, flag vectors and the interval decomposition of the partition lattice are cited from where they are now stated". A reader cannot tell from it that the roadmap now depends on two roadmaps this pull request adds, or that the Scope changed. Text that would be right at this head: "MobiusFunctionsOfLattices: Weisner's theorem is cited by its Tau Ceti name `IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`; flag vectors are cited from EulerianPosetsAndCdIndex §1.2; 6.3 and 4.1 now take the grading of lower sets from GradedPosetsAndGeometricLattices §1.4 and the interval decomposition from ExponentialStructuresAndPartitionLattice §1.1 (two new suppliers); the Scope names GradedPosetsAndGeometricLattices as owner of the Möbius algebra, the crosscut theorem and characteristic polynomials, and PPartitionsAndBinomialPosets §1.4 for the flag h-vector of the subspace lattice." If R01 is repaired as offered, the supplier clause goes.

## C02 — Untouched text: `Suggested.lean`, 2.3 (`mu_sign`, line 62): the hypothesis `s ≤ t` is not needed for the Lean statement

Carried over from the earlier reviews; the change does not touch it. When `s ≰ t`, Mathlib's `IncidenceAlgebra.apply_eq_zero_of_not_le` gives `μ(s, t) = 0` and the left side is `0 ≥ 0`. The hypothesis could be dropped, or kept so that the Lean reads as the README's "for all `s ≤ t`".

## N01 — The README no longer names the instance that `Suggested.lean` still declares and proves

`instGradeMinOrderLowerSet` (lines 168–201 of `Suggested.lean`) is no longer named in the README, and the Mathlib contract line for 6.3 now lists only `LowerSet`, while that proof uses `LowerSet.Iic`, `Set.ncard` and `Nat.covBy_iff_add_one_eq`. Name the local copy in 6.3 as `flagF` and `flagH` are named, or keep the old contract line; the repair of R01 offered above settles it.

## Previous findings

- none: the previous report (of `ffbd870`, on the pull request that added the roadmap) had no finding. Its small correction is not applied and is C02 above.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, flag vectors | EulerianPosetsAndCdIndex §1.2 | yes, `### 1.2 Flag vectors` | yes | `flagF`, `flagH` bodies identical to the copies here |
| 4.1 | ExponentialStructuresAndPartitionLattice §1.1 | yes | yes: `Setoid.nonempty_orderIso_Icc`, `[Finite α]`, `σ ≤ π` | that section needs GradedPosetsAndGeometricLattices §1.2 (R01) |
| 6.1 | EulerianPosetsAndCdIndex §1.2 | yes | yes | — |
| 6.3 | EulerianPosetsAndCdIndex §1.2 | yes | yes | — |
| 6.3 | GradedPosetsAndGeometricLattices §1.4 | yes | yes: `LowerSet P` graded by `Set.ncard` for finite `P`, covers add one minimal element | supplier consumes this roadmap (R01) |
| Layer 6 Dependencies | EulerianPosetsAndCdIndex 1.1, 1.2 | yes | yes | — |
| Scope | GradedPosetsAndGeometricLattices 5.1–5.2, 4.5, 5.3, 1.4 | yes | yes (Möbius algebra, crosscut theorem, `∑ μ(⊥, π) X^(#π) = descPochhammer`, `χ_P`, lower sets) | ownership statements, not supplies |
| Scope | PPartitionsAndBinomialPosets §1.4 | yes | yes: `β(S) = Σ Q^(inv w)`, [EC1, Thm. 3.13.3] | — |

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| 4.1 Step 2 through the `Setoid` interval decomposition | `1∣2∣3∣45 ≤ 123∣45`; `12∣3 ≤ ⊤`; `σ = π`; empty `α` | interval has 5 elements / `5·1`; `μ = 2·1 = 2`. Second: 2 elements / `Setoid` on 2 blocks; `μ = −1` / `(−1)¹·1!`. Empty: one point, `μ = 1` | sound; an order isomorphism of bounded orders sends `σ, π` to `⊥, ⊤` | none |
| 4.1 Step 1 with the renamed Weisner theorem in the order dual | `n = 3`, `e = 12∣3` | hypothesis `¬a ≤ c` in the dual reads `e ≠ ⊤`; `μ(⊥,⊤) = −2·μ(y_c,⊤) = −2·(−1) = 2` / `(−1)²·2! = 2` | sound | none |
| 2.2 with `sum_filter_sup_eq_mu_eq_zero` (`c = s`, `d = u`) | `B₂`, `a = {1}`; `a = ⊥` | `μ(⊥,{2}) + μ(⊥,⊤) = −1 + 1 = 0`; with `a = ⊥` the sum is `μ(⊥,⊤) = 1 ≠ 0` | contract hypotheses as stated; `¬a ≤ c` needed | none |
| Weisner contract line | declaration at the pin | `[AddCommGroup 𝕜] [One 𝕜] [SemilatticeSup α] [LocallyFiniteOrder α] [DecidableEq α]`, `(ha : ¬a ≤ c)`, sum over `Icc c d` with `x ⊔ a = d` | README line agrees word for word | none |
| 6.3 with the grading of lower sets cited | two-element antichain | grades `0,1,1,2`; `∅ < {a,b}` not a cover (difference 2); `β({1}) = 2 − 1 = 1` / one extension with word `21` | sound | R01 (ownership only) |
| 6.1 flag vectors as EulerianPosetsAndCdIndex §1.2 | `B₂`; 3-chain | `α({1}) = 2`, `β({1}) = 1`; chain `α({1}) = 1`, `β({1}) = 0` on both sides | copies agree | none |
| Scope: identity (3.38) owned elsewhere | `n = 3` | `X³ − 3X² + 2X` / `X(X−1)(X−2)` | the cited section states it | none |

- Source locators checked against the text: 6 in or beside changed passages (EC1 line 15222, Example 3.10.4, p. 318; line 15910, Thm. 3.13.1, p. 336; line 15932, Thm. 3.13.3, p. 337; line 15040, Thm. 3.9.2, p. 314; line 15089, Cor. 3.9.4, p. 315; line 15269, (3.38), p. 319). Of the seeded sample, 2.2, 4.1 and 6.3 fall in the change; the other nine targets are untouched and stand as verified in the previous review.
- Library declarations opened at the pin: `IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero` in `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`; the former name `sum_filter_sup_eq_top_mu_bot_eq_zero` no longer occurs there.
- Cross-roadmap citations resolved at this head: 8 rows above, all found.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line (see R01 for what it does not show).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12, one per theorem); no `set_option`, no sorried data; the two docstring changes and the instance docstring are the only Lean changes. The elaborated types of the declarations were compared with the README: the four definitions of Layer 6 (`flagF`, `flagH`, `IsRLabeling`, `numChainsWithDescents`) do not carry the finiteness binders, as on `main`, and need none (`Nat.card`); every theorem carries them.
- Record against the merge base: 6 layers before and after, no layer or item removed or retitled; 4.1 keeps its statement, only its route shrinks.
- Automatic checks: all passed at this head.

Overlap check: read EulerianPosetsAndCdIndex, TuttePolynomialAndArrangements, SymmetricChainDecompositions, DifferentialPosets, CombinatorialConvexPolytopes, MatroidKazhdanLusztigPolynomials, and the pull request's own GradedPosetsAndGeometricLattices, ExponentialStructuresAndPartitionLattice, PPartitionsAndBinomialPosets; flag vectors: EulerianPosetsAndCdIndex; the grading of lower sets and the `Setoid` interval decomposition: this roadmap on `main`, handed by this change to GradedPosetsAndGeometricLattices and ExponentialStructuresAndPartitionLattice (R01); nothing else shared.

Source independence: changed passages only: 6 passages compared with 1 source (EC1, at Example 3.10.4, Thm. 3.13.1, Thm. 3.9.2, Cor. 3.9.4, (3.38), Thm. 3.13.3), none shared (the changed text cites roadmap sections and states no source passage); largest share EC1, all locators; contents not compared, since the change adds, removes and reorders no layer.

Research link: Rota's sign theorem (Rota 1964) and the R-labeling theorem with rank-selected Möbius invariants (Stanley, EC1 §§3.13–3.14) are stated here; GradedPosetsAndGeometricLattices, PPartitionsAndBinomialPosets and FiniteGroupInvariants §5.1 use them. Rests on the README and those roadmaps.

## Not verifiable

- The four outside repositories credited in untouched Scope text were not opened in this review; the change does not touch those lines.

Automatic checks set aside as false positives: the listing of declarations read the words "instance of" in the new docstring of the lower-set grading as a declaration named `of`, and reported it as added and as an unknown identifier; no such declaration exists and the file elaborates.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says the pull request's roadmaps were written from Stanley's book and from the Apache-2.0 repository `AxiomMath/EnumerativeCombinatorics`; the passages changed in this folder cite no file of it and change no Lean statement.
- **Scope.** The roadmap rests on one textbook (EC1, author's version of 15 July 2011); its second reference (Rota 1964) is cited through it.
