# Review of MobiusFunctionsOfLattices (pull request #3906 at 5b600ec)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or proof route was found false. All twelve theorems were recomputed on degenerate and small instances, every cited library name resolves at the pins, and the supplier sections exist at the open head of EulerianPosetsAndCdIndex. There is one small correction and no format note, neither blocking. One thing is left for the humans: the single source, Stanley's EC1, could not be read through the project's sources service, so none of the 31 locators, the wording and the arrangement were compared with the text.

## C01 — The hypothesis `s ≤ t` of `mu_sign` is not needed for the Lean statement

In `TauCetiRoadmap/MobiusFunctionsOfLattices/Suggested.lean`, 2.3 (`mu_sign`, line 62) takes `hst : s ≤ t`, but the inequality holds without it: when `s ≰ t`, Mathlib's `IncidenceAlgebra.apply_eq_zero_of_not_le` gives `μ(s, t) = 0`, and the left side is `(±1) · 0 = 0 ≥ 0` whatever the truncated exponent `grade ℕ t - grade ℕ s` is. An implementer who applies the theorem then carries a side goal that buys nothing. The hypothesis could be dropped from the Lean signature, or kept so that the Lean reads as the README's "for all `s ≤ t`"; either is fine, and the README sentence is true as it stands.

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| 1.1 `mu_eq_of_orderIso_Icc` | empty intervals; `[∅,{1,2}]` vs `[{3},{1,2,3}]` in `B₃`; 4-chain vs `B₂` | `0 / 0`; `1 / 1`; non-isomorphic control `0` vs `1` | holds; control separates | none |
| 1.2 `mu_pi` | `ι` empty; two 2-chains; `x ≰ y` | `1 / 1` (empty product); `1 / (−1)(−1)`; `0 / 0` (one factor zero) | holds | none |
| 2.1 weak ⇒ upper semimodular | hexagon; route's rank inequality redone | hexagon: `x₁, x₂` cover `0̂`, `x₁ ⊔ x₂ = 1̂` covers neither, so hypothesis fails; minimal-counterexample step gives strict decrease of `ρ(S⊔T) − ρ(S⊓T)` | holds; Mathlib's weak class gives `a ⋖ a ⊔ b` only, matched | none |
| 2.2 `mu_eq_neg_sum_coatoms` | `a = u`; `Π₃`; hexagon (not semimodular) | `−1 / −μ(s,s) = −1`; `2 / −(−1−1)`; hexagon `1 / −0 = 0` | holds; control fails as stated | none |
| 2.3 `mu_sign` | `s = t`; `Π₃`; `F₂³`; hexagon; `s ≰ t` | `1`; `(−1)²·2 = 2`; `(−1)³·(−8) = 8`; hexagon `(−1)³·1 = −1 < 0`; `s ≰ t`: `0` | holds; hypothesis `hst` unused | C01 |
| 3.1 `mu_Icc_submodule` | `m = 0, 1`; `F₂²`; `F₂³` (16 subspaces); `F₄²`; codimension-1 `W` in infinite-dimensional `V` | `1 / 1`; `−1 / −1`; `2 / 2¹`; `−8 / −2³` (`m(m−1)` would give `−64`); `4 / 4¹`; `−1 / −1`; coatom count `q^(m−1)` from `(q^m − q^(m−1))/(q−1)` | holds | none |
| 4.1 `mu_setoid` | empty `α`; `σ = π`; `n = 2, 3, 4`; `1∣2∣3∣45 ≤ 123∣45`; `σ ≰ π` | `1 / 1` (no blocks); `1 / 1`; `−1, 2, −6`; `2 / 2·1`; `σ ≰ π`: left `0`, right `±∏(k−1)! ≠ 0`, so `h` is needed | holds | none |
| 5.1 `mu_eq_zero_of_forall_covBy_le` | 3-chain; pentagon `[0̂, b]` and `[0̂, 1̂]`; `u = s` | `0`; `0`; pentagon top `1` (no `u` exists); `u = s` with `s < t` contradicts existence of an atom | holds | none |
| 5.2 `mu_distribLattice` | `s = t`; `B_n`; chain of 3; `M₃`; `s ≰ t` | `1 / (−1)⁰`; `(−1)^n`; `0 / 0`; `M₃`: `2 ≠ (−1)³`; `s ≰ t`: left `0`, right `1`, so `hst` is needed | holds; control separates | none |
| `descentSet`, `IsRLabeling`, `numChainsWithDescents` | words of length 0, 1; `2 1 3`; constant labelling of `B₂` | `∅`, `∅`; `{1}`; two weakly increasing chains, so not an R-labelling | definitions fix the intended objects | none |
| 6.1 `flagH_eq_numChainsWithDescents` | `n = 0`; `B₃` by added element, `S = {1}`; constant labelling of `B₂` | `1 / 1`; `β = 3 − 1 = 2` / `213, 312`; control `β({1}) = 1` vs `0` chains | holds | none |
| 6.2 `neg_one_pow_mul_mu_…` | `n = 0`; `n = 1`; `B_n`; 3-chain labelled `1, 2` | `1 / 1`; `(−1)(−1) = 1 / 1` (descent set `∅ = Ioo 0 1`); `1 / 1`; `0 / 0`; parity `(−1)^(n+#T+1) = (−1)^(n−1−#T)` | holds | none |
| 6.3 `flagH_lowerSet` | `Q` empty; `Q`: `1<3, 2<3, 2<4`; `{x<y}` mislabelled | `1 / 1`; `α(∅,1,2,3,12,13,23,123) = 1,2,2,2,3,4,3,5`, `β = 1,1,1,1,0,1,0,0` / extensions `1234,1243,2134,2143,2413`; control `0` vs `1` | holds | none |
| Supplier use in 6.2 | `eval_zetaPoly` at the open head of EulerianPosetsAndCdIndex | third clause is `eval (−m) = (μ_ℚ)^m a b`; at `m = 1` it is Hall's theorem as the route uses it | matches | none |

- Downstream use: Rota's sign theorem (README headline, 2.3), 4 clauses: lattice → Mathlib `Lattice`; upper semimodular → Mathlib `IsUpperModularLattice`; grading → Mathlib `GradeOrder ℕ`; `μ` → Mathlib `IncidenceAlgebra.mu ℤ` with `LocallyFiniteOrder`.
- Downstream use: R-labeling theorem (README headline, 6.1), 5 clauses: finite bounded graded poset → Mathlib `BoundedOrder`, `GradeMinOrder ℕ`; R-labelling → `IsRLabeling` here; `β(S)` → `flagH` here, owner EulerianPosetsAndCdIndex 3.1; descent set → `descentSet` here; chain count → `numChainsWithDescents` here.
- Source locators checked against the text: 0 of 31 (see Not verifiable).
- Library declarations opened at the pin: 35 Mathlib names elaborated with `#check` in one scratch file, no error; `IsWeakUpperModularLattice` and `IsUpperModularLattice` read in `Mathlib/Order/ModularLattice.lean`; Tau Ceti `IncidenceAlgebra.sum_filter_sup_eq_top_mu_bot_eq_zero` read in `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`, and `TauCeti.NoncrossingPartition.mu_bot_top` in `TauCeti/Combinatorics/NoncrossingPartition/Mobius.lean`. The `Subsingleton (LocallyFiniteOrder α)` and distributive-implies-modular instances synthesise.
- Cross-roadmap citations resolved: 4 (EulerianPosetsAndCdIndex 1.1 and 3.1 at its open head, with `flagF` and `flagH` identical character for character; FiniteGroupInvariants §5.1, ArithmeticStatisticsPartIV §3.2 and TuttePolynomialAndArrangements on main).
- Duplication: neither pinned library has the invariance under interval isomorphisms, a product formula beyond two factors, the implication of 2.1, or a grading of `LowerSet`; no other roadmap, open or on main, states semimodular, partition-lattice, distributive or R-labeling results.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning; no `set_option`, no sorried data, single `import Mathlib`. One-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop`) closes none of the 12 theorems. Elaborated signatures compared with the README: the four definitions of Layer 6 keep only the binders their bodies use, and both theorems that use them keep `Fintype P` and the full instance list, so the README's finiteness is in the Lean statements.
- Dependency check: `depcheck: 50 roadmaps, 238 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head.

Overlap check: read EulerianPosetsAndCdIndex, DifferentialPosets, SymmetricChainDecompositions, PeckOrdersAndGaussianUnimodality, TuttePolynomialAndArrangements; flag f- and h-vectors and the zeta polynomial are owned by EulerianPosetsAndCdIndex (cited, and its Scope leaves R-labelings and distributive lattices untreated); nothing else shared.

Source independence: 0 passages compared with 0 sources, because the text of EC1 could not be read through the sources service; largest share EC1, 31 of 31 locators; contents compared with EC1: not compared (table of contents not read).

Research link: Rota's sign theorem (Rota 1964) and the R-labeling theorem with rank-selected Möbius invariants (Stanley, EC1 §3.13–3.14) are stated here; FiniteGroupInvariants §5.1 (Hall's vanishing theorem) is a dual case of 5.1 and TuttePolynomialAndArrangements uses the same Möbius functions. Rests on the README and those roadmaps.

## Not verifiable

- Every locator into EC1 (the twelve sampled targets and the rest): the sources service refused the address the README gives, since the address does not spell out the author's name, and found no other legal copy; a request for the text was recorded.
- Wording and arrangement against EC1: same reason.
- The four outside repositories named under prior formalization were not opened, so the statement that nothing is taken from them was not tested.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC1 carries all 31 locators and its text could not be read through the sources service; locators, wording and arrangement were not compared with it. The README gives the author's MIT page as where it was read.
- **Licence.** The README cites the author's version of 15 July 2011 of EC1 and says agreement with the printed 2012 edition is not claimed (`TauCetiRoadmap/MobiusFunctionsOfLattices/README.md`, References).
- **Licence.** The Scope names four outside formalisations, one with no licence file and one whose licence restricts machine-learning use; the README says nothing is taken from them. They were not opened in this review.
- **Scope.** The roadmap rests on one textbook; its second reference (Rota 1964) is cited through that textbook, not read.
