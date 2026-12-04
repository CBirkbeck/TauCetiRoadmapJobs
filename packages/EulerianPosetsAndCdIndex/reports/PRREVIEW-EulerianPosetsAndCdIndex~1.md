# Review of EulerianPosetsAndCdIndex (pull request #3547 at a18d34c)

**Verdict:** needs changes

**Summary.** Changes are needed for one sentence: the route of 3.4 states the formula `μ_R(0̂, 1̂) = ∑_T (−1)^(#T + 1) α_R(T)` for every bounded graded poset, and it is false in rank 0. Every stated theorem, every Check and every route was recomputed and holds, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and one format note, none blocking. The source, Stanley's *Enumerative Combinatorics* volume 1, could not be read through a legal channel here, so no locator was checked against the text and the wording and arrangement were not compared with it: that is left to the human reviewers.

## R01 (P2) — The Hall-sum formula in the route of 3.4 is stated for every rank and fails in rank 0

In the paragraph on joins of 3.4 (line 395) the README says that "for a bounded graded `R` of rank `N`, `μ_R(0̂, 1̂) = ∑_T (−1)^(#T + 1) α_R(T) = (−1)^N β_R([N − 1])`", and calls this the coefficient of `b^(N−1)` in `Ψ_R` up to sign. For the one-element poset (`N = 0`) the only `T` is `∅`, so the middle expression is `−α(∅) = −1`, while `μ(0̂, 0̂) = 1` and `(−1)^0 β(∅) = 1`; there is also no `b^(−1)`. The first equality reads Hall's sum over chains from `0̂` to `1̂` with these two as distinct ends, which needs `0̂ ≠ 1̂`. An implementer who states the lemma as written proves a false statement.

The route only uses the formula for the intervals `[x, 1̂]` and `[0̂, z]`, of ranks `p', q' ≥ 1`, so nothing downstream changes. The smallest repair is "for a bounded graded `R` of rank `N ≥ 1`".

## C01 — The Summary says the theory is built "as Stanley presents it"

The opening paragraph (line 7) says the roadmap builds the theory "as Stanley presents it in *Enumerative Combinatorics*, volume 1". A roadmap's organisation is its own and it does not say that it follows a source; the layers here are in fact ordered by their dependencies (2.1 and 2.2 need 1.1; 3.3 needs 3.1; 3.4 needs 3.1 and 3.2), and 3.2, the lemma of 2.3 and the Vandermonde step of 3.4 are proved in the README. Would "on top of Mathlib's incidence algebra; the results are in Stanley's *Enumerative Combinatorics*, volume 1, cited by locator below" do? The same phrase ("following Stanley … Sections 3.12–3.17") opens the pull-request description.

## C02 — "Nothing about chains of a given length … is in Mathlib" overlooks `LTSeries`

The first bullet of Scope and ownership (line 436) says that nothing about chains of a given length is in Mathlib. Mathlib's `LTSeries` (`Mathlib/Order/RelSeries.lean`) is exactly a strictly increasing sequence with a `length`. What Mathlib lacks is the number `c_k(a, b)` of such chains between two elements. Say "no count of the chains of a given length between two elements", and, if wished, add one clause on why the count is taken over chain sets and not over `LTSeries`.

## C03 — The description names two different lemmas of the source as the one proved in the route of 2.3

The description's Sources paragraph says "Lemma 3.16.3, whose proof is only indicated, is proved in the route of 2.3 from Hall's theorem", and its AI-use paragraph lists "Lemma 3.16.4 from Hall's theorem" among the drafter's own proofs. The README (line 190) cites "Lemmas 3.16.3–3.16.4" and says "the lemma is proved here". The statement proved in the route is the sum over all chains `D` of `P \ Q`. Name the one lemma of the source whose statement that is, in both sentences of the description and in the locator of 2.3.

## N01 — Step 4 of the route of 3.1 does not say that the sum is `2Ψ_[s,u]`

Adding (3.81) and (3.83) gives `2Ψ_[s,u]` on the left; the text gives the coefficients and the free term `2 (c² − 2d)^(…)` of that sum without saying so (line 304). Write "adding gives `2Ψ_[s,u] = …`, and `2` is invertible in `ℚ`".

## Questions for the author

- The route of 2.4 reports that the proof of [EC1, Thm. 3.16.9] fails at the one-element interval. The computation is right as the README describes the printed formulas (`g + y f = x` there; in rank 1 the inversion gives `2x − x² ≠ 1`). Does the published second edition (2012) print the same proof, or only the author's version of 15 July 2011 that the locators refer to? I could not read either.
- The locators refer to the author's version of 2011. Do the numbers (Prop. 3.16.1–3.16.5, Cor. 3.16.6, Thm. 3.16.9, Thms. 3.17.1–3.17.2, equations (3.72)–(3.83)) agree with the published edition named in the References? I could not compare them.
- Scope and ownership places "the affine dimension `F_n − 1`" in [EC1, Thm. 3.17.2], and 3.4 cites the same theorem for the linear dimension `F_n`. Does the theorem state both? Not checked, for the same reason.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 values of `Z(a,b;x)` | `B_3`; 3-chain; `m = 0`; `a ≰ b`; one point | `B_3`: 0,1,8,27,64, `Z(−1) = −1 = μ`. Chain: `m + C(m,2)` = 0,1,3,6,10; `Z(−1) = 0 = μ`. `m = 0`: `c_0 = [a = b]` both sides | holds | none |
| `numChains` (Lean) | `a = b, k = 0`; `a < b, k = 0`; `a ≰ b` | 1; 0 (one element cannot contain both); 0 (`Icc` empty) — matches Conventions | holds | none |
| 2.1 reciprocity | `B_d`; rank 0; 3-chain (not Eulerian) | `(−x)^d = (−1)^d x^d`; `Z = 1`; chain `Z(−1) = 0` against `Z(1) = 1` | holds; hypothesis needed | none |
| 2.2 Dehn–Sommerville | octahedron `(1,6,12,8)`; cube `(1,8,12,6)`; `B_n`; `n = 0, 1` | octahedron both sides `8x³ − 12x² + 6x − 1`; cube difference `6x² − 6x`; `B_n` both `x^n − (x−1)^n`; `n = 0`: `0 = 0`; `n = 1`: `1 = 1` | holds; hypothesis needed | none |
| 2.2 route | `m = 0`; substitution `x ↦ −x` | `Z(1) − Z(0) = 1 = W_0·0^0`; sign `(−1)^(n+1) = (−1)^(n−1)`, parity `n−1+i ≡ n−1−i` | holds | none |
| 2.3 complementation | README's `Q` in `B_3`; all 64 `Q` of `B_3` by machine; `Q = {0̂,1̂}`; rank 1; rank 0 | `1 = (−1)^2·1`; all 64 agree; `−1 = (−1)^(n−1)(−1)^n`; rank 1: `−1 = (+1)(−1)`; rank 0: `1 ≠ −1` | holds; `0̂ ≠ 1̂` needed | none |
| 2.3 lemma (route) | sign count | `∑_{D ⊆ R(E)} (−1)^#D = [R(E) = ∅]`; Hall in `Q'`: `∑_D (−1)^#D = −μ_(Q')`; total sign `(−1)^(n+1)` | holds | none |
| 2.4 toric h symmetry | `B_1, B_2, B_3`; `Q_m`; octahedron; 3-cube; 3-chain; ranks 0, 1 in Lean | `1`; `1 + x`; `1 + x + x²`; `1 + (m−2)x + x²`; `(1,3,3,1)`; cube `(1,5,5,1)` with `g(square) = 1 + x`; chain `f = x`; ranks 0, 1: `f = 1`, bound `0` | holds; hypothesis needed | none |
| 2.4 route | coefficient comparison; odd `r'`; bottom element | `a_(j−1) − a_j = a_i − a_(i−1)` at `j = r'+1−i`; gap `j = k+1` gives `a_k − a_(k+1) = 0`; at `0̂`: `g + y f = x`, `F(0̂) = 1` | holds | none |
| 3.1 existence of the cd-index | `B_2, B_3, B_4`; `Q_2, Q_3, Q_5`; octahedron; cube; digon complex; 3-chain; rank 0 | `c`; `c² + d`; `c³ + 2cd + 2dc` (machine); `c² + (m−2)d` (machine); `c³ + (f_2−2)cd + (f_0−2)dc` gives `6cd+4dc`, `4cd+6dc`, digon `3cd+2dc` (Euler `4−7+5 = 2`); chain `Ψ = a ∉` image; `Ψ = 1` | holds; hypothesis needed | N01 |
| 3.1 route | (3.82) from (3.81); `H⁻¹ = μH`; step 4 | `Ψa = Ψ(a−b) + Ψb`; `∑_t μ(t,u) = δ`; `(a−b)² = c² − 2d`; `k` odd `c(c²−2d)^((k−1)/2)`, even `−(c²−2d)^(k/2)`; base `2Ψ = 2` | holds | N01 |
| 3.2 injectivity of `σ` | weight 2; top `b`-degree | after `a ↦ a − b`: `σ(c) = a`, `σ(d) = ab + ba − 2b²`; top part `(−2)^k τ(w)`, `τ` injective (even `b`-runs) | holds | none |
| 3.3 `β(S) = β([n−1] \ S)` | `Q_m`; `B_3`; 3-chain; `S = {0}` in `B_2` | `(1, m−1, m−1, 1)`; `(1,2,2,1)`; chain `1 ≠ 0`; `S ⊄ [n−1]`: `β({1}) = 1 ≠ β({0}) = 0`, so `hS` needed | holds | none |
| 3.4 dimension `F_n` | `n = 1..5` by machine on `P_w(m)`, `m = 2..n+1`; `n = 0` | ranks `1, 1, 2, 3, 5` = `F_1..F_5`, each `P_w(m)` checked Eulerian; `n = 0`: dimension 1 against `F_0 = 0`, so `1 ≤ n` needed | holds | none |
| 3.4 route, joins | `B_2 ∗ Q_3`; `B_1 ∗ B_2 ∗ Q_4`; `R` of rank 0 | Eulerian, rank 4, `Φ = c³ + cd`; Eulerian, rank 4, `Φ = c(c² + 2d)`; rank 0: `μ = 1` against `∑_T = −1` | route holds for ranks ≥ 1; sentence false at `N = 0` | R01 |
| `abWord`, `cdSubst` (Lean) | `abWord 3 {1}`, `abWord 1 ∅`, `abWord 0 ∅`, `cdSubst (ι 0)` | `b·a`; `1`; `1`; `a + b` — each proved by `simp` in a probe copy of the file | as README | none |
| `IsEulerian`, conventions | one point; 2-chain; 3-chain | Eulerian; Eulerian; `μ(0̂,1̂) = 0 ≠ 1` | as README | none |

- Downstream use: existence and uniqueness of the cd-index (Bayer–Klapper; the README's third headline), 5 clauses: finite bounded graded poset → Mathlib `BoundedOrder`, `GradeMinOrder`; Eulerian → `IsEulerian` (Conventions); ab-index → `flagF`, `flagH`, `abWord`, `abIndex`; substitution → `cdSubst`; uniqueness → 3.2 `cdSubst_injective`. All stated in `Suggested.lean`.
- Downstream use: Bayer–Billera dimension (fourth headline), 4 clauses: all Eulerian posets of rank `n` → `eulerianFlagHVectors` (over `Type`); zero extension off `[n−1]` → its body; span and dimension → Mathlib `Submodule.span`, `Module.finrank`; `F_n` → `Nat.fib`, with `1 ≤ n`.
- Source locators checked against the text: 0 of 23 (see Not verifiable).
- Library declarations opened at the pin: 16. Mathlib: `IncidenceAlgebra` instances `instSemiring`/`instRing` (any semiring or ring of coefficients), `mu_mul_zeta`, `zeta_mul_mu`, `moebius_inversion_bot`, `eulerChar` (`Combinatorics/Enumerative/IncidenceAlgebra.lean`); `Ring.choose_natCast`, `Ring.descPochhammer_eq_factorial_smul_choose`, `Ring.add_choose_eq`, `Ring.choose_zero_pos` (`RingTheory/Binomial.lean`); `Commute.add_pow` (`Data/Nat/Choose/Sum.lean`); `Polynomial.eq_of_infinite_eval_eq`; `Matrix.det_vandermonde`; `FreeAlgebra.instNoZeroDivisors` (`Algebra/FreeAlgebra.lean`); `FreeAlgebra.basisFreeMonoid`; `LTSeries`. Tau Ceti: `TauCeti.basisFreeMonoid_apply` (`LinearAlgebra/FreeAlgebra.lean`). No Eulerian poset, zeta polynomial, flag vector, cd-index or Dehn–Sommerville statement in either library.
- Cross-roadmap citations resolved: 3 (Peck orders: `GradeOrder ℕ`, no Möbius function; Symmetric functions Layer 5: quasisymmetric functions; Tutte polynomial: `IncidenceAlgebra.mu` of intersection posets). No supplier roadmap.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, 9 `sorry` warnings and nothing else; single `import Mathlib`, no `set_option`, no sorry'd data. One-tactic probe (`rfl`, `simp`, `simp [IsEulerian]`) closed none of the 9 theorems: no padding.
- Signatures: the elaborated types were compared with the README. Definitions drop instances their bodies do not use (`Fintype`, `DecidableEq`, `BoundedOrder`, `LocallyFiniteOrder`); every theorem keeps the full context, so no statement changes.
- Automatic checks: all passed at this head; nothing set aside.
- Overlap check: read DifferentialPosets, AmitsurLevitzki, PeckOrdersAndGaussianUnimodality, TuttePolynomialAndArrangements, SymmetricChainDecompositions; nothing shared (DifferentialPosets counts saturated chains from the bottom, a different object, and lists Eulerian posets as not treated). No other roadmap, on main or open, mentions Eulerian posets, the cd-index, zeta polynomials or flag vectors; no `Suggested.lean` on main declares one of this file's names.

Source independence: 0 passages compared with 0 sources, because EC1, the only source with locators (23 of 23), could not be read; contents not compared with EC1. By the README's own References line the layers draw on §3.12 with Prop. 3.8.5 (Layer 1), §3.16 (Layer 2) and §3.13, §3.17 with Cor. 3.16.6 (Layer 3): not a consecutive run, and the order is forced by 1.1 → 2.1 → 2.2 and 3.1, 3.2 → 3.3, 3.4.

Research link: the headlines are the generalized Dehn–Sommerville relations and the dimension theorem of Bayer and Billera (1985), the cd-index of Bayer and Klapper (1991) with the proof of Stanley (1994), and Stanley's toric h-vector; nonnegativity of the cd-index (Stanley, Karu) is named as the continuation. Rests on the README's References and Scope.

## Not verifiable

- All nine sampled targets (1.1, 2.1, 2.2, 2.3, 2.4, 3.1, 3.2, 3.3, 3.4) and every other locator into EC1: the sources service refused the author's-version URL given in the References (it could not show the page to be the author's own) and found no other legal copy, so theorem numbers, equation numbers and hypotheses were not checked against the text. The statements themselves were verified independently (table above). 3.2 has no locator: it is proved in the README.
- The gap the README reports in the printed proof of [EC1, Thm. 3.16.9]: the mathematics of the report is right, the claim about what is printed was not checked.
- The example "as in [EC1, after Thm. 3.17.1]" (the digon complex): its values were recomputed; that the source has this example there was not checked.
- Ownership against open pull requests was checked through the roadmap search over their heads, not by reading every folder.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC1 carries all 23 locators and could not be read here: the wording comparison and the comparison with its table of contents (Chapter 3, §§3.12–3.17) were not made. Someone holding the book should do both.
- **Licence.** The README cites the author's version at `math.mit.edu/~rstan/ec/ec1.pdf`; the sources service did not classify that host as an author's page. Whether that copy may be the cited text is a human's call.
- **Scope.** The roadmap rests on one textbook (Stanley, EC1, Chapter 3); the three research articles in the References are cited from it, not read. The Summary says the theory is built as Stanley presents it (C01).
- **Licence.** Scope and ownership names `facebookresearch/atlas-lean` (Philip Hall's theorem, `mu_eq_sum_chainCount`) and says its licence restricts machine-learning use and that nothing is taken; `numChains` was not compared with that repository.
