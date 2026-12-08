# Review of PolynomialRemainderSequencesAndResultants (pull request #4757 at 534751d)

**Verdict:** accepted

**Summary.** Accepted: every statement of the seven layers was recomputed at degenerate and small cases (zero polynomial, constants, equal degrees, junk indices, zero divisors, characteristics 2, 3, 5, 11, 31, formal degrees 0) and none failed; the resultant, discriminant, rank and signature formulas were recomputed exactly against Mathlib's Sylvester matrix, and all cross-roadmap and library citations resolve. There are three small corrections (the characteristic hypothesis of 4.2–4.3 is stronger than the mathematics needs, Davenport's inequality in characteristic 0 without coprimality, three admitted statements that ask nothing) and three format notes, none blocking. None of the nine cited books could be read legally, so no locator was checked against its text; that, and four further points, are left to the human reviewers.

## C01 — The hypothesis `deg f < char F` of 4.2–4.3 is stronger than the statements need, and the gcd formula has a form valid over every field

A reader takes from 4.2 and from the last section that the gcd with the derivative is only understood for `char F = 0` or `deg f < char F`. The proof route of 4.2 uses less: writing `f = Pᵉ h` with `P` monic irreducible and `P ∤ h`, `f′ = e Pᵉ⁻¹ P′ h + Pᵉ h′`, so the multiplicity of `P` in `gcd(f, f′)` is `e − 1` when `e ≠ 0` in `F` and `P′ ≠ 0`, and `e` otherwise. Hence, over every field and for `f ≠ 0`, `gcd(f, f′) = ∏_P P^{e_P − ε_P}` with `ε_P = 1` exactly when `e_P ≠ 0` in `F` and `P` is separable; the formula `∏ gᵢ^{i−1}` of 4.2 holds whenever every irreducible factor is separable and no multiplicity is divisible by `char F`, and Yun's invariants (4.3) hold whenever every irreducible factor is separable and every multiplicity is below `char F`. An instance the README's hypothesis excludes: over `GF(3)`, `f = X(X + 1)(X + 2)(X² + 1)` has degree `5 ≥ 3`, `f′ = 2(X⁴ + 1)`, `gcd(f, f′) = 1 = ∏ gᵢ^{i−1}`, and Yun's factors are `(f, 1, 1, 1, 1)`, the squarefree factors. The negative control of 4.2 (`X(X + 1)³` over `GF(3)`, gcd `(X + 1)³`) is the general formula with `ε = 0` at `X + 1`.

The smallest change: state the general form as a target or prose corollary of 4.2, with the present statement as its case, and either weaken the hypothesis of 4.3 to the one on multiplicities and separability or say that `deg f < char F` is a sufficient condition for it. In "Beyond this roadmap", the bullet on positive characteristic (line 985) would then say what is left out: 4.1 already gives the decomposition in every characteristic, and only its computation through `p`-th roots is outside.

## C02 — In characteristic 0 Davenport's inequality holds without coprimality, as the README's own account of Lang says, and that case is not a consequence of the stated target

5.2 (line 546) reports that Lang states the inequality "for nonconstant `f, g` with `f³ − g² ≠ 0`", with no coprimality, while the target `davenport` assumes `f, g` coprime; a reader who needs Lang's form cannot get it from `davenport`. It follows from 5.1: with `h = gcd(f³, g²)` and `k = f³ − g² ≠ 0`, apply 5.1 to `f³/h − g²/h − k/h = 0`. If the three terms are not all constant (in characteristic 0 their derivatives are then not all 0), `3 deg f − deg h + 1 ≤ deg f + deg g + deg k − deg h` and `2 deg g − deg h + 1 ≤` the same bound; adding gives `deg f + 2 ≤ 2 deg k`. If they are all constant, `deg k = 3 deg f`. Coprimality is needed in characteristic `p`, as the README's control over `GF(31)` shows (there the three quotients are `(X + 1)³¹, X³¹, 1`, with vanishing derivatives).

Would add this as a prose corollary of 5.1 ("in characteristic 0, for `f, g` not both constant with `f³ ≠ g²`"), or say in 5.2 that Lang's form without coprimality is not a target.

## C03 — Three admitted statements of `Suggested.lean` ask an implementer for nothing

`natDegree_xgcdRemainder_lt` is Mathlib's `Polynomial.degree_mod_lt` at one index: on a copy of the file it closes by writing `i = j + 1` and `exact natDegree_lt_natDegree h' (degree_mod_lt _ h)`. `dvd_pseudoRem` follows in two lines from `C_leadingCoeff_pow_mul_eq` (also elaborated on a copy), as the proof route of 2.1 says ("immediate"). `squarefreeFactor_eq_one` treats the boundary indices `i = 0` and `i > deg f` only. None of the other 38 admitted statements closes by `rfl`, `simp`, `simp_all` or `aesop`.

Would mark the three as sanity checks in their docstrings, or keep them in the README only (they are stated there in 3.2, 2.1 and 4.1).

## N01 — The determinant corollary of 6.1 uses inputs its `*Needs:*` line does not list

The corollary at formal degrees (lines 592–600) uses Mathlib's `Polynomial.resultant_add_mul_right`, `Polynomial.resultant_comm` and `Polynomial.resultant_eq_zero_of_lt_lt`, and its last sentence (invertibility exactly for coprime `f, g` with one of degree `n`) uses the criterion of 7.1 or `Polynomial.resultant_eq_zero_iff`. Would list them, the reference to 7.1 marked as used by the corollary only.

## N02 — "Swan's formula" has no reference to Swan

7.2 names the trinomial discriminant after Swan and cites only Prasolov's Example 1.3.11. The primary source would be R. G. Swan, *Factorization of polynomials over finite fields*, Pacific J. Math. 12 (1962), 1099–1106 (not opened for this review).

## N03 — In the proof route of 3.2 the reason given for `s₂` is not the reason

"at `i = 2` the formula for `s` holds also when `deg f < deg g`, because then `q₁ = 0`" (line 327): `s₂ = s₀ − q₁ s₁ = 1` for every pair, since `s₁ = 0`. What `q₁ = 0` gives is `r₂ = f`, which is what the step to `s₃ = −q₂` uses (the Check `f = X²`, `g = X⁵ + 1` shows it).

## Questions for the author

- 7.2 says that the sign `(−1)ˢ` printed in Prasolov's Example 1.3.10 is correct exactly when `r` or `s` is even. The README's sign `(−1)^{(r+1)s}` is right for Mathlib's resultant (recomputed for `0 ≤ r, s ≤ 6`). Is Prasolov's resultant in §1.3 normalised as Mathlib's (`Res(X − a, g) = g(a)`), so that the printed sign is a misprint and not a difference of convention? No legal copy of the book was found, so the page could not be read.
- 4.1 says that von zur Gathen–Gerhard state §14.6 "for monic `f` in characteristic `0`". Does the source also treat `char F > deg f` (or finite fields) there? If it does, the sentence attributing the condition `deg f < char F` to this roadmap alone would need a word. Not readable for the same reason.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 recurrence, adding a node, Newton's form | nodes `(1,3,4)` values `(2,0,5)` at `i = 1`; `n = 0`; non-injective `(0,1,0)` values `(1,2,5)` | `c(1,2) = (5 − (−1))/3 = 2`; `2X²−9X+9 − 2(X−1)(X−3) = 3 − X`; control: `2` vs `(−3−1)/0 = 0` | holds; controls fail as stated | none |
| 2.1 identity, degree, uniqueness, divisors | `X³+1` by `tX+1`; by `2X²+1`; `g = 0`; `ℤ/4`, `g = 2X`, `f = X²` and `f = X`; `deg f < deg g` | `q = t²X²−tX+1`, `r = t³−1`; `4f = 2X·g + (4−2X)`; `g = 0`: `r = 0`, `q = f` iff `f` constant; `ℤ/4`: `r = 0`, two quotients `1, 3` | holds, zero divisors included | none |
| 2.2 base change | `t ↦ 2`; `t ↦ 0` on `X²` by `tX+1`; constant `g` mapped to `0` | images `4X²−2X+1`, `7`, `8(X³+1) = q̄ḡ + 7`; control: `prem = 1` maps to `1`, `prem(X², 1) = 0` | holds under both degree hypotheses | none |
| 3.1 invariants at every index | `X³−1`, `X²−1` incl. junk `i = 3, 4`; `g = 0`; `f = 0` | `r = f, g, X−1, 0, X−1`; `s₃t₄ − t₃s₄ = −1 = (−1)³`; `gcd(0, X²+X+1) = gcd(f, t₃)` | holds for all `i` (division by `0` included) | none |
| 3.2 length, cofactor degrees, quotient sum, `xgcdAux` | `X³−1, X²−1`; `X², X+1`; `X⁴, X²+1`; `X², X⁵+1`; `X, X³`; `g = 0`; `f = g = X` | `deg s₃ = 1 = 2−1`; `deg t₃ = 4 = 4−0`; `s₃ = −X³`, `3 = 5−2`; sum `4 = 2−0+2`; control `t₂ = 0`, sum `4 ≠ 2` | holds; `deg g ≤ deg f` needed for `t` and the sum only | none |
| 3.3 signed and pseudo-remainder sequences | `X³, X²+1`; `g = 0`; `ℤ`: `X³+1, 2X²+1`; index `ℓ + 2` | `sturmSeq = [X³, X²+1, X, −1]` = `(−1)^{⌊i/2⌋} rᵢ`; `p = …, 4−2X, 36, 0` vs `r₂ = 1−X/2, r₃ = 9` (factor `4`); `p₄ = 0 ≠ r₄` | holds for `i ≤ ℓ` and `i ≤ ℓ+1` | none |
| 4.1 squarefree factors, existence, uniqueness | `3(X−1)³(X+2)²(X²+1)`; `f = 5`; `f = 0`; `m = 0`; `c = 0` | `(g₁,g₂,g₃) = (X²+1, X+2, X−1)`; `f = 0`: all `gᵢ = 1`, radical `1`; `c = 0` gives `h₁ = X` vs `g₁ = 1` | holds | none |
| 4.2 gcd with the derivative | `GF(11)`: `2X³(X+1)²(X+5)`; `GF(3)`: `X(X+1)³`, `X(X+1)(X+2)(X²+1)`, `(X+1)³`; `f = 0`, `f = 5` | `X²(X+1)`; `(X+1)³ ≠ (X+1)²`; degree `5 ≥ 3` yet gcd `1 = ∏ gᵢ^{i−1}`; `0/0 = 0 = C 0 · ∏` | holds; hypothesis not sharp | C01 |
| 4.3 Yun's invariants and correctness | `X⁴` over `ℚ`; `f = 0`; constant `f`; `i > deg f`; `GF(3)`: `X(X+1)³` | `v₁ = X`, `w₁ = 4`, `h = (1,1,1,X)`; `f = 0`: all `0`, `h = 0 ≠ 1`; `GF(3)`: `h = (X,1,1,1)` misses `g₃` | holds; `f ≠ 0` needed for correctness only | C01 |
| 5.1 Mason–Stothers with `n₀` | `X², 2X+1, −(X+1)²`; `GF(5)`: `X³, 1, −(X³+1)` and `X⁵, 1, −(X+1)⁵`; `a = 0`; `c = 0`; constants | `3 = 3`; `4 = 4`; control `6 > 2`; a zero entry forces all derivatives `0` | holds; `a, b, c ≠ 0` follows from the hypotheses | none |
| 5.2 Davenport | `X²+2, X³+3X`; one constant `1, X`; `GF(5)`: `X⁵, X⁵+1`; `GF(3)`, `GF(2)`; `GF(31)` non-coprime; `f = g = 1` | `3X²+8`, `4 = 4`; `2 ≤ 4`; `7 ≤ 30`; controls: degree `0`; `X³(X+1)²`, `14 > 10`; `2 ≤ 0` false | holds for coprime, not both constant, `2, 3 ≠ 0` | C02 |
| 6.1 rank and Euclidean step | 300 random pairs with common factors, equal degrees, `g = 0`; 400 random steps; size `0`; size `> deg f`; `deg g > deg f` | rank `= deg f − deg gcd` in all; step `rank = (n−m) + rank` in all; controls: rank `1 ≠ 2`, `0 ≠ 1` | holds | none |
| 6.1 determinant at formal degrees (prose) | 150 random pairs, `n ≤ 5`, leading coefficients zeroed at random | `det = (−1)^{n(n−1)/2} Res_{n,n}` with Mathlib's Sylvester matrix in all | holds | N01 |
| 6.2 signature step and Cauchy index | 400 random steps over `ℚ`; `X³−X, X²`; `X²−1, X²`; `(X−1)(X+2)(X²+1)` with `f′` and `f′X % f`; `f = X, g = 1` | step equal in all; `diag(0,1,1)`: `2` = jumps at `±1`; `[[0,1],[1,0]]`: `0`; `2`, `0`, reversed `−2`; `1 = Ind(1/X)` | holds; orientation `cauchyIndex f g` = index of `g/f` at the pin | none |
| 7.1 specialization criterion | `(aX+1, X²−1)`; `(aX, X−3)`; `(aX²+1, aX+1)`; `(X²+1, b)` at `(2,0)`; `(X, X+1)`, `(X, X²+1)` at `(2,2)`; `m = 0`; `(0,0)`; `deg f > m` | `1−a²`; `−3a`; `a(a+1)`; `b²`; `0`; `1`; `Res_{0,n}(c, g) = cⁿ`; control `Res_{0,0} = 1`; `Res_{1,1}(X²+X+1, X+1) = 0` | holds in each case of the route, `m = 0` or `n = 0` included | none |
| 7.2 binomial resultant | all `0 ≤ r, s ≤ 6`, six pairs `(a, b)` incl. `a = 0`, `b = 0` | Sylvester determinant `= (−1)^{(r+1)s}(a^{s/d} − b^{r/d})^d` in all 294; `(−1)ˢ` differs iff `r, s` odd | holds, `r = 0` or `s = 0` included | none |
| 7.2 Swan's formula | all `0 < k < n ≤ 9`, six pairs `(a, b)` incl. `a = 0`, `b = 0`; `k = n = 3` | `discr` from Mathlib's definition equals the formula in all 216; control `−216b² ≠ −108b²` | holds | N02 |

Downstream use: signature of the Bézout matrix as a Cauchy index (README "Downstream consumers", real-root counting), 5 clauses: Bézout matrix of size `deg f` → HypergeometricMotives §3.8, copied definition; signature → Mathlib `sigPos`, `sigNeg`, `Matrix.toQuadraticForm'`; real closed field → Mathlib `IsRealClosed`; `deg g ≤ deg f` → hypothesis of 6.2; Cauchy index of `g/f` → Tau Ceti `Polynomial.cauchyIndex`. Stated in Lean; elaborates.

Downstream use: vanishing of the specialized resultant (README "Downstream consumers", elimination), 5 clauses: resultant at formal degrees → Mathlib `Polynomial.resultant`; `m ≥ deg f`, `n ≥ deg g`, not both `0` → hypotheses of 7.1; `φ : A →+* K`, `K` algebraically closed → Mathlib; coefficients at `m`, `n` → `coeff`; common root → `eval` of `map φ`. Stated in Lean; elaborates.

Downstream use: squarefree decomposition with Yun's factors (README "Downstream consumers", factorization), 4 clauses: `gᵢ` → 4.1 `squarefreeFactor` on Mathlib's `normalizedFactors`; `f = lc(f) ∏ gᵢⁱ` and uniqueness → 4.1; characteristic hypothesis → `ringChar` (see C01); `hᵢ = gᵢ` → 4.3. Stated in Lean; elaborates.

- Source locators checked against the text: 0 of about 39; no cited text could be read legally.
- Library declarations at the pins: 37 located in Mathlib, the statements of 27 read (among them `Polynomial.sturmSeq`, `sturmSeq_cons`, `Polynomial.abc`, `Polynomial.flt`, `resultant_eq_zero_iff`, `resultant_add_right_deg`, `resultant_add_mul_right`, `exists_mul_add_mul_eq_C_resultant`, `Lagrange.interpolate_eq_add_interpolate_erase`, `Lagrange.coeff_eq_sum`, `xgcdAux_rec`, `sigPos`, `discr`, `sylvester`), 13 read in Tau Ceti (`cauchyJump`, `cauchyIndex`, `cauchyIndex_mod`, `cauchyIndex_derivative`, `cauchyIndex_derivative_mul_univ`, `cauchyIndex_univ_eq_add_cauchyIndex_neg_mod`, `tarskiQuery`, `getLast?_sturmSeq_associated_gcd`, `discr_map_of_natDegree_eq`, `Monic.prod_roots_eval_derivative`, the three discriminant evaluations); those read have the content the README gives.
- Cross-roadmap citations resolved: HypergeometricMotives §3.8 (definition identical character for character, `det_bezout` for exact degree `d`), SplinesAndMultiresolution §1.1–1.3 (Check value `4` agrees), ArithmeticDynamics §0.4, §0.12, §0.15, RealAlgebraicGeometry Layers 1–2, ZeroDimensionalIdeals §3 and §4.2; all on main, all as described.
- Duplication by object: no pseudo-division, Newton form, squarefree decomposition, Bézout matrix, binomial resultant or trinomial discriminant in the pinned Mathlib or Tau Ceti; Tau Ceti's `Polynomial.rootMultiplicity_gcd` and the root count of `gcd(p, p′)` are root-wise and in characteristic 0, weaker than 4.2.
- Dependency check: `depcheck: 45 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: every statement elaborates on a copy; the one-tactic probe (`rfl`, `simp`, `simp_all`, `aesop`) closes none of the 41 admitted statements; `#check @name` on the nine declarations of Layers 5–7 and two of Layer 2 shows every hypothesis of the README in the elaborated type, none lost.
- The pull request's text against the head: pins `1b1ccf4` and `2fd255d`, 41 admitted and 5 proved statements, 12 definitions and the copied `bezout`, the 16 headline theorems and the supplier list all agree with the files; no sentence contradicted.
- Overlap check: read RealRootCountingAndIsolation, UniformQuantifierEliminationForRealClosedFields, IrreducibilityCriteriaAndPrimeDivisors, PolynomialsOverFiniteFields, ZeroDimensionalIdeals (main and its open revision), RealAlgebraicGeometry, RungePhenomenonAndLebesgueConstants; nothing shared (RealRootCountingAndIsolation names the rank and signature of the Bézout matrix as not its targets, and both it and this roadmap copy `bezout` from HypergeometricMotives §3.8, its owner).

Source independence: 0 passages compared with 0 sources, since no cited text could be read legally; largest share von zur Gathen–Gerhard, 11 of 39 locator lines; contents compared with its publisher's table of contents: independent (Layer 1 ↔ Exercise 5.11, Layer 3 ↔ Ch. 3, Layer 4 ↔ §14.6, Layers 2, 5, 6, 7 not from it; no run in the same order).

Research link: Layer 6 is Basu–Pollack–Roy (2006), Theorem 9.4, the Bézoutian route to Hermite-type real root counting; Layer 5 is Mason–Stothers and Davenport's inequality (Lang 2002, Prasolov 2004); Layer 7 is the trinomial discriminant used for factorization patterns over finite fields. Rests on the README's sources and "Downstream consumers"; all are textbook results.

## Not verifiable

- Mignotte–Ştefănescu §1.7.3, (36) and Remark, p. 51 (1.1): no legal copy found.
- von zur Gathen–Gerhard, Exercise 5.11; Algorithm 3.6; Lemmas 3.8 and 3.10; p. 51; Algorithms 14.19, 14.21; Theorem 14.20; Lemma 14.22; Theorem 14.23 (1.1, 3.1, 3.2, 4.1–4.3): publisher's page only, not open.
- Winkler, Theorem 2.2.2 and Definition 2.2.1; Bourbaki, Ch. IV §1 no. 6, Proposition 10; Mishra, Theorem 5.2.1 (2.1): paywalled.
- Lang, Ch. IV §7, Theorem 7.1 and p. 195; Prasolov, Theorems 4.3.1–4.3.3, Examples 1.3.10–1.3.11, p. 135 (5.1, 5.2, 7.2, 1.1): no legal copy found; the misprint the README reports in Example 1.3.10 was not seen.
- Basu–Pollack–Roy, Notation 9.3, Theorem 9.4, Lemmas 9.5 and 9.7, Corollaries 9.8–9.9, Proposition 9.10 (6.1, 6.2): an author's page was tried and timed out (the README says the online version is numbered differently).
- Cox–Little–O'Shea, Ch. 3 §6, Propositions 5–6, Corollary 7, (8) (7.1): paywalled.
- 2.2 and 3.3 carry no source locator; they were checked by computation only.

## Source issues

- none

## For the human reviewers

- **Not tested.** None of the nine cited books could be read legally (von zur Gathen–Gerhard has the largest share, 11 of 39 locator lines). No locator or wording was compared with a text; only its public table of contents was.
- **Scope.** All nine sources are textbooks or monographs; the subject is classical computer algebra (Euclidean algorithm, squarefree decomposition, resultants, Bézoutian). The README cites no research article.
- **Scope.** 2.1, Layer 3 and 4.3 state the pseudo-division loop, the extended Euclidean algorithm and Yun's algorithm as recursively defined sequences with identities and no cost statement; whether that is "mathematical background of an algorithm" is for a human to decide.
- **Scope.** 4.2–4.3 assume `char F = 0` or `deg f < char F`; README line 985 leaves the other case to no owner. C01 gives the form valid over every field; whether the general-library principle requires it is a human's call.
- **Licence.** The README's "Prior formalization" says the Lean names follow the author's own lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, commit ee86ee8, e.g. `POLY/Division/PseudoDivision.lean`); the repository was not opened for this review.
