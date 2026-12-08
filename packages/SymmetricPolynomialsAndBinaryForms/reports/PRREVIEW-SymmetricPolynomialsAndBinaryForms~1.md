# Review of SymmetricPolynomialsAndBinaryForms (pull request #4778 at 7b2c589)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated result was recomputed on degenerate and small instances and none failed; the Lean file elaborates with `sorry` as its only warning, and none of its 21 admitted statements closes in one tactic. There are four small corrections and one format note, none blocking. Eight of the nine cited books could not be read from a legal place, so their locators are unchecked, and two questions are left for the human reviewers: the layout of Layer 4 against ReflectionInvariantTheory, and the reuse of the author's own formalization.

## C01 — The Lean statement of 3.2 asserts uniqueness only among symmetric quotients, the README among all quotients

The README bullet of 3.2 (line 349) says an alternating `f` is `Δ g` "for exactly one `g`, and `g` is symmetric". `IsAlternating.existsUnique_eq_alternant_mul` is `∃! g, g.IsSymmetric ∧ f = Δ * g`, whose uniqueness clause ranges over symmetric `g` only, so a proof of it does not exclude a second, non-symmetric quotient. The stronger form is true, by the regularity of `Δ` that the same subsection states as a prose target. Either state the Lean conclusion as existence of a symmetric `g` with `f = Δ * g` together with `∀ g', f = Δ * g' → g' = g`, or word the bullet as "exactly one symmetric `g`".

## C02 — ReflectionInvariantTheory 2.4 is not a special case of 4.4 as *Scope and ownership* says

The scope paragraph on basic invariants (lines 1016–1023) says that ReflectionInvariantTheory 2.2, 2.4 and 3.6 "are special cases of 4.2–4.5 here". Its 2.4 on main is stated for any bijective `MvPolynomial.aeval f`, "homogeneous or not", and adds the form for a representation that is not faithful (`ρ.pseudoreflectionSubgroup ⊔ ρ.ker = ⊤`); 4.4 here assumes `IsBasicInvariants` (homogeneous generators) and faithfulness. So neither statement contains the other. Say that 4.4 generalizes the field hypothesis of its 2.4 for homogeneous generators of a faithful action, and that the inhomogeneous and non-faithful forms remain there.

## C03 — The locator to Prasolov in 3.1 and 3.2 does not say that the source's proof inverts `2`

The other locators record the source's setting ("over `ℤ`", "over `ℂ`", "in characteristic `0`"); the two to Prasolov, Theorem 3.1.2, do not. In the text (Russian third edition, Theorem 11.2, printed p. 95, which is Theorem 3.1.2 of the English edition) the proof makes a linear change of variables in `x₁, x₂` with `u` proportional to `x₁ − x₂` and reads off `f₁(0, v, …) = 0`; that needs `2` invertible. The statement with `2` a non-zero-divisor, and its route by substitution and division by the monic `xᵢ − xⱼ`, are the roadmap's own. Add "where `2` is invertible" at the locator, as the README does for its other sources.

## C04 — The description's list of sources omits Derksen–Kemper

The description says "The sources are Macdonald …, Bourbaki …, Prasolov …, Lang …, Benson …, Smith …, Sturmfels … and Olver". The README also cites Derksen–Kemper, *Computational Invariant Theory*, Theorem 3.9.4, pp. 115–116, in 4.2 and 4.3 and in *References*, and it is the only source the README gives for the product of the degrees and the nonvanishing Jacobian over every field. Add it to the sentence.

## N01 — Three of the six proved statements in `Suggested.lean` are one-step facts or small computations

`isAlternating_alternant` is one rewrite by `TauCeti.rename_alternant`, and `sq_alternant_fin_two`, `sq_alternant_fin_three` expand two small cases and close by `ring`. They are marked as proved API and ask an implementer for nothing; they would sit as well in the README as Checks of 3.1 and 3.4, which already carry them.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `hsymmAlgHom_injective`, `_surjective` | `σ = ∅, n = 0`; `|σ| = 1, n = 2`; zero ring; 2, 3 variables | `Y₂ − Y₁²` in kernel at `n = 2 > 1`; `e₂ = h₁² − h₂`, `e₃ = h₁³ − 2h₁h₂ + h₃` | holds; bounds `n ≤ |σ|`, `|σ| ≤ n` needed |
| 1.2 `psumAlgHom_injective`, `esymm_two_notMem_adjoin_psum` | `ℤ`, `ℤ/4`, `𝔽₂`, zero ring, `n = 0` | `2(Y₁² − Y₂) ↦ 4x₀x₁ = 0` over `ℤ/4`; `p₂ = p₁²` over `𝔽₂`; `e₂ = (p₁² − p₂)/2` | holds; regular `n!` needed |
| 1.3 `exists_perm_of_sum_pow_eq` | `n = 0`; all 125 triples over `𝔽₅`; `𝔽_p`, `n = p` | each `(p₁, p₂, p₃)` class is one multiset; `(1,…,1)`, `(0,…,0)` agree when `n! = 0` | holds (proved; no `sorryAx`) |
| 2.1 `waringCoeff`, `prod_factorial_count_dvd` | all partitions of `k ≤ 12`; partition of `0` | `4, 4, 2, 4, 1` at `k = 4`; remainder `0` throughout; value `0` at `k = 0` | holds |
| 2.2 both Waring formulas | `0`–`5` variables, `k = 1..7`, random integer points; `k = 0` | both sides equal in all 126 cases; at `k = 0` right side `0`, left `|σ|` | holds; `k ≥ 1` needed |
| 3.1 `IsAlternating` | `n = 0, 1`; `𝔽₂`; `ℤ/4` | `1` alternating over `𝔽₂`, `2` over `ℤ/4`, neither divisible by `x₀ − x₁` | definition and controls correct |
| 3.2 division by `Δ` | `n = 0, 1`; zero ring; `f = Δ³`, `n = 2` | `Δ = 1` at `n ≤ 1`; `g = e₁² − 4e₂`; substitution sends a removed factor to `x_b − x_j`, regular | holds; see C01 |
| 3.3 `existsUnique_add_mul_alternant` | `n = 1`, `n = 2`, `f = x₀²x₁ + x₁²x₂ + x₂²x₀` | `x₀ = x₀ + 0·Δ = 0 + 1·Δ` at `n = 1`; `f − τf = −Δ`, so `h = −1/2` | holds; `n ≥ 2` needed |
| 3.4 discriminants | `(0, 1, 2)`; Lang's cubic formula with `aᵢ = (−1)ⁱeᵢ` | `Δ² = 4`, right side `36 − 32 = 4`; signs of `e₁³e₃`, `e₁e₂e₃` agree | holds (proved) |
| 4.1 rank over parameters | `n = 0`; `θ = x^m`; `θ = 0`; `θ = (x², y³)` | `finrank = 1 =` empty product; rank `m`; hypothesis fails; `(1+t)(1+t+t²)` is `6` at `t = 1` | holds |
| 4.2 `prod_degrees_eq_natCard` | `V = 0`; `S₃`; `GL₂(𝔽₃)`; trivial action of `ℤ/2` | `1 = 1`; `6`; `6 · 8 = 48 = |GL₂(𝔽₃)|`; `1 ≠ 2` | holds; faithfulness needed |
| 4.3 two Jacobian statements | `n = 0`; transvection group on `𝔽_p²`; `S₂` on `𝔽₂²`; Dickson for `GL₂(𝔽₂)`; `(x^p, y)` | `J = −x^(p−1)`; `x + y`; `x²y + xy²`; `det = 2` for `S₃` on `𝔽₃³`; `0` for the inseparable family | holds; derivation target rechecked step by step |
| 4.4 converse | `{±1}` on `𝔽₅²`; trivial `ℤ/2`; route degrees | no reflection and `(xy)² = x²y²`; `⊥ ≠ ⊤`; `deg det = ∑d − ∑e` | holds |
| 4.5 sum of degrees | `S₃`, `μ₃`, `(ℤ/2)²` on `ℚ`, `GL₂(𝔽₃)` | `6 = 3+3`; `3 = 1+2`; `2 ≠ 1+2`; 20 pseudoreflections, `14 ≠ 22` | holds; both hypotheses needed |
| 4.3 Check on subgroups | all subgroups of `GL₂(𝔽₃)` by closure | 55 subgroups; 15 not reflection-generated, orders `2; 4×3; 6×4; 8×4; 16×3` | counts agree |
| 5.1 `formInvariants`, `fg_formInvariants` | `n = 0, 1`; `d = 0`; `g = [[1,0],[1,1]]` | `SL₁` trivial gives `⊤`; `y ↦ x + y`, `a₀` of `(x+y)²` is `1` | definition as intended |
| 5.2 `Ω`, `Δ`, joint kernel | `d = 0`; `d = 2` in Lean; general `i` | `Ω a₀ = 0`, `Ω a₁ = 2a₀`, `Δ a₂ = 0` (integer, not truncated, index); `[Ω, Δ]aᵢ = (d − 2i)aᵢ` | holds |
| 5.3 Cayley–Sylvester, Hermite | `d, k ≤ 10`; `dk = 0`; quintic | `m(4,k) = 1,0,1,1,1,1,2,1,2`; symmetric for all 121 pairs; `m(5,12) = 3`; `1 − 0` at `dk = 0` | holds |
| 5.4 quadratic, cubic, quartic | `x⁴ − y⁴`; `f = (1,−2,5,7,−3)`; series to `k = 12` | `I = −12`, `J = 0`; `I = 31`, `J = −2959`; `m(2,k)`, `m(3,k)` match `1/(1−t²)`, `1/(1−t⁴)` | holds |

Downstream use: presentations of the symmetric polynomials on `h` and on `p`, 4 clauses: maps → `hsymmAlgHom`, `psumAlgHom`; injectivity → 1.1, 1.2 targets; surjectivity → proved in the file; bounds and `n!` → their hypotheses.
Downstream use: converse of Chevalley–Shephard–Todd with degree identities, 5 clauses: invariants → Tau Ceti `Representation.symmetricAlgebraInvariants`; basic invariants → ReflectionInvariantTheory 2.1 (copied verbatim, compared); pseudoreflections → `Representation.pseudoreflectionSubgroup` (its defining set is the `N` of 4.5); faithfulness and `|G|` invertible → hypotheses; forward theorem → Tau Ceti at the pin.
Downstream use: Cayley–Sylvester, 4 clauses: invariants of degree `k` → `binaryInvariantsOfDegree` over `formInvariants`; substitution → Tau Ceti `MvPolynomial.linearSubst`; box count → `boxPartitionCount`; characteristic `0` → `[CharZero K]`.

- Source locators checked against the text: 2 (Prasolov, Theorem 3.1.2 and its proof, read as Theorem 11.2 of the Russian third edition, printed p. 95, rendered page); the other 35 are in texts that could not be read.
- Library declarations opened at the pin: 34 Tau Ceti declarations named in the supplier contracts, each found in the file the README gives; `Representation.finrank_symmetricAlgebraInvariants`, the forward theorem, `inertia_quotient_pseudoreflectionSubgroup_eq_bot`, `mk_finrank_quotientPiece_span_singleton`, `linearSubst_mul`, `finrank_ker_toEnd_e_inf_eigenspace_add_finrank_eigenspace_add_two` and `Ideal.isUnramifiedAt_of_inertia_eq_bot` read in full. No pinned declaration proves a target: the pinned Tau Ceti has no theorem concluding `pseudoreflectionSubgroup = ⊤`, no `hsymm` or `psum` independence, no alternating polynomials, no invariants of forms.
- Cross-roadmap citations resolved on main: 21 sections of 14 roadmaps (ReflectionInvariantTheory 1.2, 2.1, 2.2, 2.4, 3.5, 3.6; SymmetricFunctions 1.2–1.5; SchurWeyl 7.5, 7.8, 7.9; PeckOrdersAndGaussianUnimodality 4.1–4.5; ArithmeticStatisticsPartIV 3.2; ArithmeticStatisticsPartI §0.3; ArithmeticStatisticsPartIII 2.2; AnalyticNumberTheoryPartII §5.4; KLRAlgebras 0.2; GroebnerGeometry 5.6; ClassicalArithmeticCompletion 6.9; ModularCurvesPartII 0.2; Foams 2.11; 8.14c of the unitary Shimura roadmap). The open revision that carries ReflectionInvariantTheory leaves its README as on main.
- Dependency check: `depcheck: 46 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line. Every supplier is on main.
- Elaboration: the file elaborates with `sorry` as the only warning; the one-tactic probe (`rfl`, `simp`, `infer_instance`, `simp_all`, `decide`, `exact?`) on a scratch copy closes none of the 21 admitted statements (18 fail, 3 time out). `#check` of every declaration compared with the README: two `def`s drop an unused `[DecidableEq σ]`, nothing else; no change needed. The four local copies agree character for character with the suppliers' definitions.
- Automatic checks: all passed at this head; nothing outside the roadmap folder is changed.
- Prior-formalization credit: four files of lean-POLY at `ee86ee8` fetched; `IsAlternating`, `psumAlgHom_injective` (there with `n!` a unit) and `esymm_two_notMem_adjoin_psum` are where the README says; licence file is Apache 2.0.

Overlap check: read ReflectionInvariantTheory (main and its open revision), SymmetricFunctions, SchurWeyl, SolvingPolynomialEquationsByRadicals and GroebnerEliminationAndBezout by search. `IsBasicInvariants`, the freeness over a system of parameters and the characteristic-`0` statements 2.2, 2.4, 3.5, 3.6: owner ReflectionInvariantTheory, cited here. The statements for `|G|` invertible (4.4, 4.5) and over every field (4.1–4.3): owner this roadmap, as kept variants whose difference *Scope and ownership* states. Stable symmetric functions, Newton's identity for `hₖ`: owners SymmetricFunctions and SchurWeyl, consumed. Cayley–Sylvester, Hermite reciprocity, Waring's formula and alternating polynomials occur in no other roadmap, open or on main.

Source independence: 2 passages compared with 1 source (Prasolov, statement and proof of Theorem 3.1.2), none shared, the README's proof taking another route; the further five passages required could not be compared, the other eight sources being unreadable. Largest share Benson and Macdonald, 8 of 37 locators each; neither table of contents could be read. By the locators alone, Macdonald's all lie in I §2 and serve Layers 1–2, Benson's in §§5.4, 7.2, 7.3 and serve Layer 4, so no run of layers maps onto a run of one source's chapters.

Research link: Layer 4 states the nonmodular converse of Chevalley–Shephard–Todd and the degree identities as in Benson 1993 and Derksen–Kemper 2015; Layer 5 Hilbert's finiteness theorem and the Cayley–Sylvester formula as in Sturmfels 2008 and Olver 1999. This rests on the README's citations; those texts were not read.

## Not verifiable

- Macdonald, *Symmetric Functions and Hall Polynomials*, I (2.8)–(2.14′), pp. 22–25 (1.1, 1.2, 1.4, 2.2): no legal copy; the sources service found none.
- Bourbaki, *Algebra* IV §6 (1.2, 1.3), and Lang, *Algebra*, p. 194 and Exercise IV.12 (3.4): resolve only to the publisher's paywalled page.
- Benson, Proposition 5.4.2, Theorems 7.2.1 and 7.3.1 (4.2–4.5), and Olver, Definition 2.20, Example 2.24, p. 39, Theorem 2.42 (5.1, 5.4): the publisher's host is in no licence class.
- Sturmfels, Proposition 1.1.3, Theorem 2.4.1, §3.6, Corollaries 4.2.8, 4.2.9, 4.4.1 (3.3, 4.4, 5.1, 5.3), and Derksen–Kemper, Theorem 3.9.4 (4.2, 4.3): paywalled.
- Smith, Proposition 4.4.3, p. 103 (4.2, 4.5): no legal copy found.
- Prasolov's English page number 81: only the Russian edition, on the author's page, is readable.
- The Check of 4.3 that the 15 subgroups of `GL₂(𝔽₃)` not generated by pseudoreflections fail the Hilbert function of a polynomial algebra in degrees up to `|G|`: the subgroup counts were recomputed, the Hilbert functions were not (the case of `GL₂(𝔽₂)` was, by Molien: `1, 0, 1, 2` against `1, 1, 1, 2`).
- The README records no source manifest, so no cached text was listed for this roadmap.

## Source issues

- none

## For the human reviewers

- **Scope.** Layer 4 states the converse of Chevalley–Shephard–Todd, `∏ dᵢ = |G|` and `∑ dᵢ = n + N` for `|G|` invertible or every field; ReflectionInvariantTheory 2.2, 2.4, 3.6 on main state them in characteristic `0` (README lines 1015–1023). Whether Layer 4 belongs in a Part II of that roadmap is yours to decide.
- **Scope.** Layers 1–3 are textbook algebra (Macdonald I §2, Lang Exercise IV.12, Prasolov §3.1); all nine sources are published books. No downstream consumer is named in the README.
- **Licence.** `Suggested.lean` shares names and statements with the author's own lean-POLY (Apache 2.0, commit `ee86ee8`), for example `esymm_two_notMem_adjoin_psum` in `POLY/Symmetric/PowerSum.lean`; the README discloses it under *Prior formalization*.
- **Not tested.** Benson and Macdonald hold the largest shares of the locators (8 of 37 each); neither text nor its table of contents could be read, so wording and arrangement were not compared with them.
- **Scope.** The description says Tau Ceti after the pin proves several targets (the product and sum of the degrees, the converse, division by the Vandermonde product). At the pin none is proved; the claim about later revisions was not checked.
