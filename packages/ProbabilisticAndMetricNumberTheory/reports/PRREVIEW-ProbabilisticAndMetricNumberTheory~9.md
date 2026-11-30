# Review of ProbabilisticAndMetricNumberTheory (pull request #3267 at aef6e3e)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 99 changed lines since `00f252b`. The new §2.5a (five statements, one definition, six Checks), the Summary sentence, the scope and Mathlib-contract sentences and the six new declarations of `Suggested.lean` were checked against Tao's text at each locator, recomputed by hand and numerically, elaborated and probed; no finding. Two small corrections (one in the route for the leading coefficient, one about untouched text) and one format note, none blocking; nothing is left for a human to decide.

## C01 — The route for `weyl_sum_leading_coefficient_inverse` chooses a lag range to which `weyl_sum_lag_count` does not apply when δ is near 1, and treats only H = 0 as degenerate

An implementer following the route for s ≥ 2 (README §2.5a, line 2960) is told to "choose H = ⌊δ^(C′)N⌋ (if this is 0, then N ≤ δ^(−C′) and q = 1 works)" and then that "many h ∈ [1, H)" have a large correlation. Two cases are not covered. At δ = 1 (the first Check's phase n(n+1)/2 has δ = 1) the choice gives H = N for every C′, while `weyl_sum_lag_count` needs H ≤ δ²N/4 = N/4. And for 1 ≤ H < 10/(3δ²) the count (3/20)δ²H − 1/2 is not positive: at H = 1 the range [1, H) is empty, so there are no lags at all, although H ≠ 0.

The route is otherwise right, and the statement is not affected. The smallest change: take H = ⌊δ^(C′)N/4⌋ with C′ ≥ 2, and widen the parenthesis to "if H < 10δ^(−2), then N ≤ 44δ^(−C′−2) and q = 1 works". The same remark covers the hypothesis H ≥ 100/δ′ of `vinogradov_lemma`, which the route does not mention and which fails only in that small-N range.

## C02 — Untouched text: the scope paragraph says the finite van der Corput estimate belongs here, and ExplicitZetaBounds §4.2 states the same inequality as its own

This is for a separate pull request, and mostly for ExplicitZetaBounds. The scope paragraph of this README (line 7106, a sentence the change does not touch) says "The finite van der Corput estimate and the entropy-decrement argument belong here", and §2.5 (line 2839) states the inequality `H²|Σ b(n)|² ≤ (N + H − 1)(H·Σ|b(n)|² + 2Σ_{h<H}(H − h)|C(h)|)` for complex b. ExplicitZetaBounds on main states the same inequality in its §4.2 (its README lines 1198–1202, with the real part and then the modulus form) and lists "the finite van der Corput inequality for complex coefficients" among what it owns (its line 3593), without citing §2.5 here. The sentence this change adds beside it, that ExplicitZetaBounds Layer 4 owns "the derivative tests and the A-process with numerical constants for smooth phases", is true as far as it goes but leaves the shared inequality with two owners. ProbabilisticAndMetricNumberTheory is the earlier roadmap, so the repair is on the other side: ExplicitZetaBounds §4.2 cites §2.5 for the modulus form and keeps its real-part form and corollaries.

## N01 — `circlePolynomial` and `torusPolynomial` are the same formula on two carriers

`Suggested.lean` now has `circlePolynomial` (ℕ-indexed, `UnitAddCircle`, line 294) next to `torusPolynomial` (ℤ-indexed, `UnitAddTorus d`, line 258). One clause in the conventions paragraph of §2.5a saying that the first is the circle-valued, natural-index counterpart of the second (§2.6) would tell a reader that the two are meant to coexist.

## Verified sound

Previous review: it read the head `d311ebe` of another pull request and listed no finding, so there is nothing to recheck.

| Statement | Instances | Values | Result | Change |
|---|---|---|---|---|
| `weyl_sum_lag_count` (§2.5a) | derivation from §2.5 inequality; H=1; b≡1, δ=1; N=0; 7728 random (N≤60, linear, quadratic, noisy b) | (4/5)δ²H ≤ 1+2G+δ²H/2 gives G ≥ (3/20)δ²H−1/2; H=1: bound <0, range empty; b≡1: H−1 ≥ 0.15H−0.5; N=0 vacuous; minimum slack 0.35 | holds | — |
| `vinogradov_lemma` | α=0; α=1/2; α=1/q₀+θ; 1934 random admissible (α, ε, δ, N) | α=0: q=1, 0 ≤ bound; 1/2: q=2, ‖2α‖=0; 1/q₀+θ: θ ≤ 2ε/(q₀δN) forced, q=q₀ with C=2; numerically C=2.0 suffices | holds; matches Lemma 1.1.14 hypothesis by hypothesis | — |
| `weyl_sum_linear_inverse` | α=0; N=1, α=1/2; α=1/(2N), N=1,2,5,50 | α=0: 0 ≤ 1/(2δN); N=1: δ=1, bound 1/2 = ‖α‖ (sharp); modulus 1/sin(π/2N) = 1, 1.414, 3.236, 31.84 and sin(π/2N)/2 ≥ 1/(2N) | holds | — |
| `weyl_sum_leading_coefficient_inverse` | s=0; N=1; δ>1; P=n(n+1)/2; P=n^s/(4N^s), s=1,2,3, N=1,3,20 | s=0, N=1: q=1, ‖x‖ ≤ 1/2 ≤ Cδ^(−C) for C ≥ 1; δ>1 vacuous; n(n+1)/2: δ=1, ‖α₂‖=1/2, q=2 gives 0; sharpness sum ≥ N/√2 in all nine cases | holds; q and N^s both needed | — |
| `weyl_sum_coefficients_inverse` | s=0 (empty `Icc 1 0`); N=1; route unwound for j=s−1, s−2 | β_{s−1}=q₁^(s−1)α_{s−1}; β_{s−2}=q₁^(s−2)(α_{s−2}+(s−1)a·α_{s−1}), a ≤ N costs one factor N: δ^(−O(1))/N^(s−2) | holds; source's i=0 case is trivial (‖·‖ ≤ 1/2), so 1 ≤ j ≤ s loses nothing | — |
| Route of the leading coefficient | δ=1; H=1; top coefficient of P(n+h)−P(n) | δ=1: H=N > N/4; H=1: no lags; coefficient of n^(s−1) is s·h·α_s | route sound outside the two cases | C01 |
| `circlePolynomial` | n=0; s=0; README formula | n=0: 0^0•α 0 = α 0; s=0: α 0; `∑ j ∈ range (s+1), n^j • α j` equals the README's P(n) | definition is the README's | N01 |
| Summary sentence (Layer 2 guide) | against `weyl_sum_coefficients_inverse` | same hypothesis (modulus ≥ δN, n < N), same q ≤ Cδ^(−C), same Cδ^(−C)/N^j for 1 ≤ j ≤ s | agrees | — |
| §2.5 finite lag inequality as used in §2.5a | shift n ↦ b(n−1) on {1,…,N} | C(h) = Σ_{m<N−h} b(m+h) conj b(m), N+H−1 ≤ 5N/4 since H ≤ N/4 | the cited form gives the displayed (4/5)δ²H inequality | C02 (ownership only) |

- Source locators checked against the text: 6, all in TAO-HOFA-1.1 — Exercise 1.1.19 (line 767), Exercise 1.1.20 (line 772), Lemma 1.1.14 and its proof (lines 782–803), all printed p. 15; Exercise 1.1.21 (line 809) and Lemma 1.1.16 (line 819), printed p. 16; Proposition 1.1.13 (i) (line 683), printed p. 13; §1.1.2 begins at line 605. The seeded sample falls in no changed or affected passage.
- Library declarations opened at the pin: `UnitAddCircle.norm_eq` (Mathlib `Analysis/Normed/Group/AddCircle.lean`:223, `‖(x : UnitAddCircle)‖ = |x - round x|`), `geom_sum_eq` (`Algebra/Field/GeomSum.lean`:43), `Real.mul_abs_le_abs_sin` (`Analysis/SpecialFunctions/Trigonometric/Bounds.lean`:95), `add_pow` (`Data/Nat/Choose/Sum.lean`:76). No van der Corput or Vinogradov declaration in pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: ExplicitZetaBounds Layer 4 on main (README:1169, §4.2 at 1196, §§4.3–4.4 at 1244, 1276); it is named as a boundary, not as a supplier. Three open roadmaps consume §2.5a by name (PolynomialOrbitsAndCubeGroups, NilsequenceEquidistribution, GowersInverseTheorem); none restates it.
- Automatic checks: all passed on this head. Dependency check with `--movable`: `depcheck: 45 roadmaps, 389 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 71 warnings, all `declaration uses sorry`; imports are `Mathlib` and two `TauCeti.*` modules; no `set_option`. The elaborated types of the six new declarations were compared with the README statements: no binder lost, same generality. One-tactic probe (`rfl`, `simp [circlePolynomial]`, `infer_instance`) on the five new theorems: none closes.
- Record: the README at the merge base has 6 layers; the head keeps all, retitles none, adds the section 2.5a under a new id. No file outside the folder changes. Pull request text: title and description agree with the head (one section added, five statements and one definition, scope and contract sentences); nothing removed or renumbered.
- Overlap check: read ExplicitZetaBounds (main), PolynomialOrbitsAndCubeGroups and NilsequenceEquidistribution (open), and searched every roadmap on main and at the open heads, among them Equidistribution, ClassicalErgodicTheory, SieveMethodsAndPrimePatterns, RotationDiscrepancy and AnalyticNumberTheoryPartI, for Vinogradov's lemma, single-scale Weyl sums and van der Corput; the inverse theorems, the lag count and Vinogradov's lemma are owned here only (the two open roadmaps cite §2.5a and §2.5 by name); the finite van der Corput inequality is stated here (§2.5) and in ExplicitZetaBounds §4.2 (C02, untouched text).
- Source independence: changed passages only — 7 passages (five statements, the routes of `vinogradov_lemma` and `weyl_sum_coefficients_inverse`) compared with 1 source, none shared (longest common run 5 words, around a forced formula); largest share TAO-HOFA-1.1, 115 of 547 locators; contents not compared again, since no layer was added, removed or reordered.
- Research link: The README's headlines are Erdős–Kac, the Duffin–Schaeffer theorem (Koukoulopoulos–Maynard 2020), mass transference (Beresnevich–Velani 2006), Matomäki–Radziwiłł 2016 and Tao's 2016 logarithmic Chowla theorem; §2.5a is the abelian case of the Green–Tao single-scale nilpotent equidistribution theorem (TAO-HOFA-1.1 Remark 1.1.21, line 940).

## Not verifiable

- none in the changed passages: every locator the change adds is in TAO-HOFA-1.1, which was read. The waived sources are cited only in untouched text.

## Source issues

- none

## For the human reviewers

- none
