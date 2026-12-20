# Review of SymbolicMethodAndCombinatorialClasses (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 1134 changed lines since `04537b0`. Accepted: no finding. Every statement the change adds (0.1, the new item of 2.1, 2.4–2.10, 6.5, and their 51 Lean declarations) was recomputed on degenerate and non-domain instances and is true as written; the locators into Stanley EC1, Beck–Sanyal, Beck–Robins and Sambale were read at the text and hold; the supplier sections cited exist on `main` and state what is used; the file elaborates. There are four small corrections and five format notes, none blocking; one of each concerns untouched text. One question of licence (agreement of four Lean statements with a cited Apache-2.0 formalization) is left to the human reviewers.

## C01 — `fwdDiff_ringChoose` follows in one step from the library, so as a target it asks an implementer for nothing

The first item of 2.10 and its Lean statement, `Δ C(n, k + 1) = C(n, k)` on `ℤ` with `Ring.choose`, close by `ext; simp [fwdDiff, Ring.choose_succ_succ]` (tried on the built file); `Ring.choose_succ_succ` is already on the *Needs* line of 2.10. Among the headline statements of the file it reads as a result to be proved. The smallest change: keep the sentence in 2.10 as a step of the route for Newton's expansion and drop the `sorry`d declaration, or prove it in the file as a helper, as `injective_aeval_inv_X` is.

## C02 — 2.10 does not say how its Newton expansion relates to ClassicalArithmeticCompletion 3.38

ClassicalArithmeticCompletion 3.38 on `main` owns the Gregory–Newton expansion `f = ∑_{k ≤ N} (Δᵏf)(0) · C(X, k)` of a polynomial `f ∈ K[X]` over a field of characteristic `0`. Section 2.10 states the neighbouring fact for functions: for `f : ℤ → G`, `G` an abelian group, `Δ^{d+1} f = 0` if and only if `f(n) = ∑_{j ≤ d} C(n, j) · Δʲf(0)` on all of `ℤ`. The two are different statements (an identity of polynomials there; a characterisation of functions with values in a group here, with the converse), so nothing is duplicated, but a reader of "Consumed, not restated" and "Nearby owners" finds no mention of 3.38 and cannot tell. One sentence under "Nearby owners" would settle it, for instance: "ClassicalArithmeticCompletion 3.38 owns the Gregory–Newton expansion of a polynomial in `K[X]`; 2.10 is the form for functions on `ℤ` with values in an abelian group, with its converse."

## C03 — The eventual form for products in 2.9 assumes `P ≠ 0`, which neither its truth nor its route needs

In "Products, eventual form" (README line 663) and in `exists_quasipolynomial_eventually_of_mul_prod` (`hP : P ≠ 0`): for `P = 0` the series is `0`, the quasipolynomial `q = 0` agrees with `f` everywhere, it is the only one that agrees at all large `n`, and the last clause is vacuous, since `natDegree 0 = 0 = n + ∑ N_j` has no solution with `∑ N_j ≥ 1`. The hypothesis can be dropped in both places; if it is kept for the uniqueness sentence, that sentence holds for `P = 0` as well.

## C04 — Untouched text: README 2.3 and `PowerSeries.eval_one_eq_factorial_mul_leadingCoeff` ask for a field of characteristic `0` where every commutative ring will do

Carried from the previous review, in text this change does not touch (README 2.3, "The numerator at 1"): `P(1) = d! · lead p` holds over every commutative ring by the route the README gives (over `ℤ/2`, `p = n`: `(1 − x)² ∑ n xⁿ = x`, `P(1) = 1 = 1! · 1`). It is a remark for a separate pull request.

## N01 — The values `Sequences.IsRational.ratFunc` and `MvPowerSeries.IsRational.frac` are defined by choosing a presentation (`hf.choose`, `hF.choose`); the docstrings say so and `ratFunc_eq`, `frac_eq` state independence, so nothing rests on the choice. A definition as the element of `K(x)` with the given Laurent expansion would have the same content; no change is required.

## N02 — Conventions, "Sequences on `ℕ` and `ℤ`" (README line 99): "`Polynomial.reflect d Q`, which is `Q.reverse` when `Q(0) ≠ 0`". Mathlib defines `Polynomial.reverse f` as `reflect f.natDegree f`, so for `d = natDegree Q` the two agree for every `Q`; what `Q(0) ≠ 0` gives is that `Q.reverse` has degree `d`.

## N03 — The Dependencies paragraph of Layer 2 (README line 767) writes `ClassicalArithmeticCompletion 2.27` without a section sign beside `ClassicalArithmeticCompletion §§2.1, 2.26`; `§2.27` would match the *Needs* lines of 2.4–2.7.

## N04 — The docstring of `Sequences.IsRational.existsUnique_reduced` says "A nonzero rational series has exactly one presentation"; the statement and README 2.6 cover the zero series too (`P = 0`, `Q = 1`).

## N05 — Untouched text: in the exact-degree corollary of 2.3, "degree exactly `d`" fails for `f = 0`, `d = 0` if degree is read as `natDegree`; a Check "`f = 0`: `P = 0`, and `0` has no degree" would pin the convention (carried from the previous review).

## Verified sound

Previous review (at `abb8baf`): it had no finding. Its C01 is repaired: 2.1 and the docstring now read "(Stanley EC1, recurrence (4.2), is the case `Q₀ = 1` over `ℂ`)". Its C02 is repaired: the description now lists "Thm 4.1.1 (i) ⇔ (ii) for every `Q` in §2.1" under this folder. Its N01 is repaired: the module docstring lists `PowerSeries.coeff_mul_mk_eq_zero_iff`. Its C03 and N02 lie in untouched text and are C04 and N05 above.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 sums, `summable_iff_tendsto_order` | `F j = xʲ`; `F j = 1`; zero ring; `ℝ` usual topology, `2^{−j}` | summable, orders `j → ⊤`; partial sums `n` not eventually constant; all `0`; summable with orders `0` (needs discreteness) | true | none |
| 0.1 products, `multipliable_one_add_iff_tendsto_order` | `G j = xʲ`; `G j = x`; `G 0 = −1` | converges; coefficient of `x` in `∏_s` is `#s`, no limit; products vanish, multipliable (needs `G j(0) = 0`) | true | none |
| 2.1 arbitrary `Q` (`coeff_mul_mk_eq_zero_iff`) | `Q = 2 − x`, `f ≡ 1` and `2⁻ⁿ`; `Q = 0`; zero ring | `2,1,1,…` and `2f(n+1) − f(n) = 1`: both fail; `2⁻ⁿ`: both hold; `0 = 0` both sides | true | none |
| 2.4 `invX_algebraMap_eq`, `intDegree_invX` | `P = 1 + 2x`, `d = 1, 3`; `1/(1 − x)`, `k = 0`; `x²/(1 − x)` | `1 + 2/x = x⁻¹(x + 2) = x⁻³(x³ + 2x²)`; `−x/(1 − x)` has `intDegree 0`; `1/(x(x − 1))` has `−2` | true | none |
| 2.4 value of a rational series, `ratFunc_eq`, `of_mul` | `f = ∑ xⁿ` with `(Q, P) = (1 − x, 1)` and `(x − x², x)`; `f = x`, `g = x`, `h = 1` | both give `1/(1 − x)`; `h = 1` rational though `g(0) = 0` | true | none |
| 2.4 polynomial reciprocity (`negSeries_eval_mul_one_sub_X_pow`) | `f = m`, `p = 1`; `f = 1`, `p = 1`; `p = 0`; 200 random `f` over `ℤ/4`, `ℤ/6`, `p ≤ 3` | `−x = −x`; `x − x² = x − x²`; `cx = cx`; all agree to order 26 | true | none |
| 2.4 `invVars_one_sub_monomial`, `invVars_invVars` | `β = (1, 1)`; `β = 0`; `σ` empty | `1 − 1/(x₁x₂) = −(x₁x₂)⁻¹(1 − x₁x₂)`; `0 = 0`; identity | true | none |
| 2.5 unique extension (`existsUnique_int_extension`) | Fibonacci, `p = X² − X − 1`; `p = X`, `f = 1, 0, 0, …`; `p = c` a unit | `F(−1..−7) = 1, −1, 2, −3, 5, −8, 13`; no extension (only `0` on `ℤ`); only `f = 0` both sides | true | none |
| 2.5 exponential polynomials on `ℤ` | `p = (X − 1)²`, `P₁ = a + bX`; `p = 0` | `(S − 1)²(a + bn) = 0` at `n = −3`; `rootMultiplicity = 0` forces `P_θ = 0` | true | none |
| 2.6 finite prefix (`exists_degree_lt_iff_eq_exceptionalCorrection`) | `(1 + x²)/(1 − x − x²)`; `Q = 1`, `P = 1 + x`; `P = 0` | `L = −1`, remainder `2 − x`, corrected `2, 1, 3, 4, 7`; `f₁ = −P`, `R = 0`; `f₁ = 0` | true | none |
| 2.6 lowest terms (`existsUnique_reduced`) | `f = 0`; `(1 − x)/(1 − x)²` | `(0, 1)` only, since `IsCoprime 0 Q` forces `Q` a unit; `(1, 1 − x)` | true | none |
| 2.6 minimal recurrences (`aeval_shift_tail_eq_zero_iff`) | six `P/Q` over `ℚ`, tails `k = 0..3`, least annihilator by rank | `(1 + x²)/(1 − x − x²)`: orders `3, 2, 2, 2`; `1/1`: `1, 0, 0, 0`; `(1 + 2x⁵)/(1 − x)`: `6, 5, 4, 3`; all equal `max(e − k, 0) + deg Q` | true | none |
| 2.6 minimality criterion | `P = 0`, `Q = 1`; `P = 0`, `Q = 1 − x`; `(1 − x)/(1 − x)²` | coprime, minimal polynomial `1 = Q.reverse`; not coprime, `1 ≠ X − 1`; `X − 1 ≠ (X − 1)²`, `deg P₁ = 0 < 1` | true | none |
| 2.7 cleared form (`negSeries_mul_reflect`) | `f ≡ 1`, `Q = 1 − x`; `d = 0`; 200 random `Q` over `ℤ/6` with unit end coefficients | `(x/(1 − x))(x − 1) = −x = −reflect 1 (1)`; both `0`; all agree to order `40 − d` | true | none |
| 2.7 reciprocity (`ratFunc_negSeries`) | `f(n) = n`; `Q = x` | `F̄ = −x/(1 − x)² = −F(1/x)`; `Q = x` forces `f = 0`, and `Q(0) ≠ 0` is what makes `F·Q = P` a rational presentation | true | none |
| 2.7 first nonzero values (`value_at_neg_sub_natDegree`) | `f = C(n + 2, 2)`, `Q = (1 − x)³`, `P = 1`; `d = 0` | `f(−1), f(−2) = 0`, `f(−3) = 1 = −(−1)⁻¹ · 1`; printed `β₃ = 0`; `f = 0`, vacuous | true | none |
| 2.7 improper fractions | `(1 + x²)/(1 − x − x²)` | `g = 2, 1, 3, 4`, `g(−1) = −1`; `L(1/x) − F(1/x) = (x − 2x²)/(x² − x − 1) = −x + ⋯` | true | none |
| 2.8 `quasipolynomials`, uniqueness, least quasiperiod | `n mod 2`; `ZMod 2`, `n ↦ n`; `N = 0`; zero function | constituents `0, 1`, least `2`; `X, X` and `0, 1` both work (needs characteristic `0`); `ZMod 0 = ℤ`, everything; least `1` | true | none |
| 2.9 denominator `(1 − x^N)^{d+1}` (`exists_quasipolynomial_iff`) | `⌊n/2⌋ + 1`, `N = 2`, `d = 1`; `f = 0` | `P = 1 + x`, degree `1 < 4`; `P = 0`, `natDegree 0 < N(d + 1)` | true | none |
| 2.9 products, exact and eventual | `1/((1 − x²)(1 − x³))`; `(1 + x²)/(1 − x²)`; `P = 0` | `1, 0, 1, 1, 1, 1, 2, 1`, quasiperiod `6`, degree `≤ 1`; differs from `1 + (−1)ⁿ` only at `n = 0 = deg P − 2`; `q = 0`, last clause vacuous | true | C03 |
| 2.9 `exists_quasipolynomial_iff_dvd`, `leastQuasiperiod_dvd_iff` | `1/(1 + x²)` over `ℚ`; `(1 + x)/(1 − x²)`; `f = 0`, `Q = c` | `1 + x² ∤ (1 − x²)^m`, `∣ 1 − x⁴`, least `4`; reduced `1/(1 − x)`, least `1`; `Q ∣ 1`, least `1` | true | none |
| 2.9 multiplicities (`rootMultiplicity_inv_eq`) | `n/2 + 3/4 + (−1)ⁿ/4`, `Q = (1 − x)²(1 + x)`; `p_γ = 0` | root `1` double, `deg p₁ = 1`; root `−1` simple, `deg p₋₁ = 0`; multiplicity `0` | true | none |
| 2.9 reciprocity (`negSeries_quasipolynomial`) | `⌊n/2⌋ + 1`; 100 random constituents over `ℤ/6`, `N ≤ 4`, `d ≤ 2` | `q(−1..−7) = 0, 0, −1, −1, −2, −2, −3`; `(1 − x²)² F̄ = −x³ − x⁴ = −reflect 4 (1 + x)`; all agree | true | none |
| 2.10 `fwdDiff_ringChoose` | `n = −1`, `k = 1` | `C(0, 2) − C(−1, 2) = 0 − 1 = −1 = C(−1, 1)` | true; one-step | C01 |
| 2.10 Newton on `ℤ`, polynomial and quasipolynomial criteria | `(n³ − n)/3`; `n` on `ℕ` extended by `0`; `C(n, 2)` over `ℤ` | `Δʲf(0) = 0, 0, 2, 2`, `2C(n, 2) + 2C(n, 3)` matches for `−9 ≤ n < 9`; `Δ²f(−1) = 1`; `Δ³ = 0`, not in `ℤ[X]` | true | C02 |
| 6.5 `twoRowSteps`, bijection, peaks | `n = 0`; `0 1 / 2 3`; `0 2 / 1 3`; shape `(2, 1)`; enumeration `n ≤ 4` | empty word; `UUDD`, one peak at `j = 1`; `UDUD`, peaks at `0, 2`; `UDU` not Dyck; `1`; `1, 1`; `1, 3, 1`; `1, 6, 6, 1` | true | none |
| 2.3 `P(1) = d! · lead p` (untouched) | `ℤ/2`, `p = n` | `(1 − x)² ∑ n xⁿ = x`, `P(1) = 1 = 1! · 1` | true beyond stated generality | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ClassicalArithmeticCompletion 2.27 | yes, on main | yes: `LinearRecurrence.ofMonic p`, order `natDegree p`, coefficients `−p.coeff i`, over a commutative ring | |
| 2.4 | ClassicalArithmeticCompletion §2.26 | yes, on main | yes: `Sequences.IsRational` (`Q(0) ≠ 0`, `f·Q = P`), subring, image of `K(X)` in the Laurent series | the local copy in the Lean file agrees word for word |
| 2.4 | HadamardProductsAndDFiniteSeries §2.3 | yes, on main | yes: `MvPowerSeries.IsRational` (`Q ≠ 0`, `Q·F = P`), sums and products | definition unchanged by this pull request's additions to 2.3 |
| 2.5 | ClassicalArithmeticCompletion §2.27 | yes, on main | yes: for monic `p` the characteristic polynomial of `ofMonic p` is `p` | |
| 2.6 | ClassicalArithmeticCompletion §§2.1, 2.26 | yes, on main | yes: minimal polynomial as monic generator of the ideal of generating polynomials, `1` for the zero sequence, divisibility criterion; rationality | same annihilation convention `(Xⁱg) ⋆ s = 0` |
| 2.7 | ClassicalArithmeticCompletion §2.26 | yes, on main | yes: rationality with a denominator of nonzero constant term | |

- Source locators checked against the text: 21. Stanley EC1 (author's version of 15 July 2011): Propositions 1.1.8–1.1.9, p. 15; Proposition 1.9.2, p. 87; Lemma 3.15.11, p. 347; Corollary 4.2.1, Proposition 4.2.2, (4.8), pp. 539–540; the backward recurrence, p. 540; Proposition 4.2.3, Corollary 4.2.4, the remark before Proposition 4.2.5, pp. 541–542; §4.4 and Proposition 4.4.1, p. 546; Notes, p. 597. Beck–Sanyal: Propositions 4.1.3 (p. 107), 4.1.5 (p. 110), (4.1.12) and Theorem 4.1.6 (p. 111), Corollary 4.1.8 (p. 112), §4.3 (p. 116), §4.5 and Proposition 4.5.1 (pp. 120–121). Beck–Robins: §3.8 and Lemma 3.24, p. 80. Sambale: Lemma 2.10 and the paragraph before it. Of the seeded sample, 0.1, 2.4, 2.8 and 2.10 lie in the change and are among these; the other sampled sections are untouched and unaffected.
- Library declarations opened at the pins: Tau Ceti `TauCeti.RatFunc.branchPointAut`, `branchPointAut_swap_zero_two_X`, `branchPointAut_swap_zero_two_symm` (`TauCeti/FieldTheory/RatFunc/Mobius.lean`), `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, `LinearRecurrence.isSolution_eval_mul_pow` (`TauCeti/Algebra/LinearRecurrence/ClosedForm.lean`), `TauCeti.sum_eval_mul_pow_eq_iff` (`TauCeti/Algebra/LinearRecurrence/ExponentialPolynomial.lean`), `TauCeti.StandardYoungTableau` (`TauCeti/Combinatorics/Young/StandardTableau/Basic.lean`); Mathlib `Polynomial.reverse`, `Polynomial.reflect` (`Mathlib/Algebra/Polynomial/Reverse.lean`), `fwdDiff_choose` (`Mathlib/Algebra/Group/ForwardDiff.lean`, the statement on `ℕ`), the four convergence lemmas of `Mathlib/RingTheory/PowerSeries/PiTopology.lean`, and eleven further names of the new *Needs* lines, all present. Neither library has quasipolynomials, the converse convergence criteria, the substitution `xᵢ ↦ xᵢ⁻¹` on `FractionRing (MvPolynomial σ K)` or the reciprocity statements.
- Cross-roadmap citations resolved: 7 (table above), all on `main`. The roadmap names no supplier that is not on `main`; LatticePointEnumeration, LabelledPosetsAndRankSelection and TableauEnumeration appear as consumers only.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04537b094da9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates against the pins with `sorry` as the only warning and no error; no `set_option`, no sorried data. The elaborated types of the 51 new declarations were compared with the README items: generalities agree (commutative ring for the cleared forms, field for the values in `K(x)`, field of characteristic `0` for 2.9 and the last two items of 2.10, abelian group for Newton's expansion); no binder lost.
- One-tactic probe (`simp`, `rfl`, `simp_all`, `aesop`, and `ext; simp [fwdDiff, Ring.choose_succ_succ]`) on 35 new `sorry`d theorems against the built module: one closes (C01).
- Record: the head keeps every layer, heading and declaration of the merge base (0 headings and 0 declarations removed; Layer 0 is a new id). The 24 deleted lines are sentences of the overview, the guide, the Dependencies of Layers 2 and 6, the scope and the references, each replaced by a longer one.
- Downstream use: Popoviciu's reciprocity (`ratFunc_negSeries`), 5 clauses: `f : ℤ → K` annihilated by `reflect d Q` → Conventions and 2.5; `Q(0) ≠ 0` → hypothesis; rationality of both series → ClassicalArithmeticCompletion §2.26; value in `K(x)` → 2.4 `ratFunc`; `x ↦ 1/x` → 2.4 `invX` on Tau Ceti's automorphism. Downstream use: quasipolynomial denominators (`exists_quasipolynomial_iff`, `exists_quasipolynomial_of_mul_prod`), 4 clauses: constituents on `ZMod N` → 2.8; degree bound → 2.8; agreement at every `n ≥ 0` → the statement; proper fraction → 2.3 and 2.6.

Overlap check: read ExponentialFormulaAndLabelledStructures, StirlingLahAndBellNumbers, FormalLagrangeInversion (main), TransferMatrixMethod and FiniteOperatorCalculus (open), and for the changed objects ClassicalArithmeticCompletion 2.1, 2.26, 2.27, 3.38 and HadamardProductsAndDFiniteSeries 2.1–2.3; shared: the rationality predicates (owners ClassicalArithmeticCompletion 2.26 and HadamardProductsAndDFiniteSeries 2.3, copied here as declared), the minimal polynomial of a sequence (owner ClassicalArithmeticCompletion 2.1, computed here), the Gregory–Newton expansion (polynomial form owned by ClassicalArithmeticCompletion 3.38, function form here: C02); nothing else shared. No other open pull request changes this folder.

Source independence: changed passages only: 14 passages compared with 4 sources (Stanley EC1, Beck–Sanyal, Beck–Robins, Sambale), none shared beyond formulas; largest share stanley-ec1, 25 of 83 locators; the diff adds one layer (Layer 0) and seven sections to Layer 2, compared with the contents of stanley-ec1: independent (2.3 ↔ §4.3 stands before 2.6–2.7 ↔ §4.2, 2.4 draws on §3.15 and 2.10 on §1.9; the order 2.4 → 2.7 → 2.9 is forced by the *Needs* lines of 2.7 and 2.9).

Research link: Sections 2.4–2.9 are the rational-series reciprocity and quasipolynomial theory of Stanley 2012, §§4.2–4.4, and Beck–Sanyal 2018, §§4.1 and 4.5, the input to Ehrhart–Macdonald reciprocity and Ehrhart quasipolynomials (Beck–Robins 2015, §3.8). Rests on the README's consumers and on the three texts as read.

Scope: mainstream mathematics — the added targets are stated in Stanley, Enumerative Combinatorics 1, 2nd ed. (Cambridge University Press, 2012), Beck–Sanyal (American Mathematical Society, GSM 195, 2018) and Beck–Robins (Springer, 2015); publishers read from the Springer and AMS notices in the texts, Cambridge from the README; no source is the pull request author's.

## Not verifiable

- Kauers–Paule, *The Concrete Tetrahedron*, Theorem 3.1, p. 47 (2.10) and Theorem 4.3, p. 74 (2.6): no legal copy read.
- Stanley, *Catalan Numbers*, item 168, p. 44, and Stanley EC2, Proposition 7.10.3 (c)–(d) (6.5): no legal copy read; the statement of 6.5 was checked by enumeration instead.
- Beck–Sanyal was read in the authors' version of 4 October 2018, whose running heads give the pages the README cites; the pagination of the printed AMS volume was not read. Stanley EC1 was read in the author's version of 15 July 2011, which the README cites for the new locators.
- The description's statements about the other folders of the pull request were not checked here.

Automatic checks set aside as false positives: the record of fingerprint changes under `goals/fingerprint-changes/` was reported as a change outside the roadmap folder, although the repository requires it for the sections this pull request changes; two Tau Ceti declarations (`LinearRecurrence.isSolution_eval_mul_pow`, `LinearRecurrence.isSolution_iff_aeval_charPoly_apply`, on the *Needs* line of 2.5) and one Mathlib declaration (`PowerSeries.coeff_subst'`) were read as names of this roadmap's own that the Lean file fails to declare.

## Source issues

- **Misprint** in stanley-ec1 at Corollary 4.2.4 (ii), p. 542 of the author's version of 15 July 2011: the source says the first nonzero value at negative arguments is minus the inverse of `α_d` times `β_s`; it should be `β_{d−s}`, the leading coefficient of `P`, as its own proof computes; affects a stated result.
- **Misprint** in stanley-ec1 at Proposition 1.9.2 (b), p. 87 of the author's version of 15 July 2011: the source says the sum runs over `i` while the summand is written in `k`; it should be a sum over `k` from `0` to `d`; affects nothing.
- **Gap** in beck-sanyal at the remark after Proposition 4.5.1, p. 121 (authors' version of 4 October 2018): the source says a reduced fraction gives a quasipolynomial exactly when every zero of the denominator is a root of unity; it should also require the numerator to have smaller degree, as `(1 + z²)/(1 − z²)` shows at `n = 0`; affects a stated result.

## For the human reviewers

- Licence: four Lean statements agree in name and statement with AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1, credited in the README's provenance): `fwdDiff_ringChoose` (`Counting/FiniteDifference.lean`), `exceptionalCorrection` with its criterion (`RationalSeries/ExceptionalSet.lean`), `negSeries_mul_reflect` (`RationalSeries/Reciprocity.lean`).
