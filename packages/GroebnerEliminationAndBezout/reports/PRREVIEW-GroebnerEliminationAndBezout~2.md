# Review of GroebnerEliminationAndBezout (pull request #4774 at 2150d22)

**Verdict:** accepted

**Summary.** Accepted: this head repairs all four remarks of the previous review, and a full second pass found no false statement, Check or route step; every worked example that was recomputed (the S-polynomial identities, the reduced bases of 3.1, the grevlex example of 5.3, the cone count for `(x², y³)`, the zeros of the two cubics) came out as written. There are two small corrections (a Check of 5.3 points at the wrong Check; four Checks give values that hold only outside small characteristic without naming the field) and one format note, none blocking. Four of the seven cited texts are behind paywalls, so their page and theorem numbers were not checked against the text; that, and the reuse of the author's own formalization, are left to the human reviewers.

## C01 — The last Check of 5.3 points at the wrong Check

In 5.3 (line 817) the negative control reads "the degree of the reduced basis is not bounded by `d`, as the first Check shows". The first Check of 5.3 is the identity between a cone and its fan, which says nothing about reduced bases. The Check that shows it is the fourth: the forms `x³ − yzw`, `xy − z²`, `x²z − y²w` of degree at most `3`, whose reduced grevlex basis contains `z⁵ − y⁴w` (recomputed: `S(xy − z², x²z − y²w)` gives `xz³ − y³w`, and its S-polynomial with `xy − z²` gives `z⁵ − y⁴w`; `z⁴` is not a leading monomial, since `z⁴ ≡ x²y²` is standard modulo `(x³, xy − z², x²z)`). Writing "as the Check on `z⁵ − y⁴w` shows" settles it.

## C02 — Four Checks state values that fail in small characteristic and do not name the field

A reader who takes the field of these Checks to be the "any field" or "any algebraically closed field" of the theorem they illustrate gets a wrong value in characteristic `2` or `3`:

- 2.1 (line 301) and 2.2 (line 335): "at `(2, 2)` … `x₀ = 1/2`". In characteristic `2` the point `(2, 2)` is `(0, 0)`, which is the negative control of the same two lists and does not extend.
- 6.3 (line 1013), circle and ellipse: `x²/4` needs `2` invertible, and in characteristic `3` it is `x²`, so the two equations coincide, the leading forms have an infinite quotient, and the dimension is not `4`.
- 6.4 (line 1134), "two charts": for the conic `x₁x₂ − x₀²` and the line `x₁ − x₂` at `[1 : 1 : 1]`, the chart of index `0` gives `k[y]/(y² − 1)` localized at `y = 1`. That has dimension `1` when `2 ≠ 0`; in characteristic `2`, `y² − 1 = (y − 1)²`, the line is tangent, and the dimension and the length are both `2`.

The theorems are unaffected, and the comparison "dimension equals length" of the last Check holds in every characteristic. Naming the field as the Checks on the two cubics now do ("over `ℚ`", or "in characteristic other than `2`", and "other than `2` and `3`" for 6.3) makes each Check true as written.

## N01 — The citation of Fulton for the bound over any field does not say that Fulton's field is algebraically closed

In 6.5 (line 1155) the bound over any field cites "Cox–Little–O'Shea IVA, §8.7, Theorem 7, p. 456, over `ℂ`; Fulton, §5.3, Corollary 3, p. 58". Fulton fixes an algebraically closed `k` from Chapter 3 on, so "over an algebraically closed field" belongs after the Fulton locator as "over `ℂ`" stands after the other.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 remainder `0` ⇔ `deg f`-representation | `f = 0`; `0 ∈ G` with `q₀ ≠ 0`; `G = {1, −1}` | Pinned bound is in `WithBot`, so `b = 0` imposes nothing; zero family serves both sides at `f = 0` | holds | none |
| 1.2 criterion below the lcm | `G = {2, 3}`; `{xy − 1, y² − 1}` lex; `0 ∈ G`; `g₁ = g₂` | `S(2,3) = 0`; `S = x − y`, lm `x` not divisible by `xy`, `y²`; `S(0, g) = 0`; `S(g, g) = 0` | holds | none |
| 1.3 first criterion | `g = 0`; `g = c`; `g = h`; `ℤ/4`: `x + 2y`, `2y + 1` | `S = (g − lt g)h − (h − lt h)g`; `S(c,h) = −c(h − lt h)`; over `ℤ/4` `S = −x`, `a = −1` forces `2b = 2`, `b = 0` | holds; control correct | none |
| 1.4 second criterion | `2x² + y`, `3y² + z`, `5xy + z`; `g₁ = 0`; both S-polynomials `0` | Both sides `15y³ − 10x²z`; identity expands to `b(c x^(γ−α) g₁ − a x^(γ−β) g₂)`; `b S = 0` gives `S = 0` | holds | none |
| 2.1 specialization (consumed) | `x₀y − 1`, `x₀z − 1`; `(2,2)`; `(0,0)`; degrees `0, 0` | `Res = z − y`; root `1/2` when `2 ≠ 0`; both leading coefficients vanish at `(0,0)`; empty Sylvester gives `1` | agrees with supplier 7.1 | C02 |
| 2.2 extension | `S = ∅`; `f` of degree `0` in `x₀`; `f*` constant in `x₀`; `ℝ`: `x₀² − y`, `x₀² − z` | `hc` fails; `f = lc f` in elimination ideal, contradiction; same for `f*`; `(−1,−1)` needs `±i` | holds | C02 |
| 3.1 radical membership | `(x², y³)` with `x + y`, `x − 1`; `ℤ/4`, `f = 2` | `(x+y)⁴ ∈ I`; `x = −w − 1`, `(w+1)² = 0`; `(2w − 1)(−2w − 1) = 1` | proved in file | none |
| 4.1 `hilbertPolynomial_bot`, uniqueness | `n = 0, 1, 2, 4`; `(x²)`; `(x − 1)` | `hilbertPoly 1 0 = 0`, HF `1,0,0`; `1`; `s + 1`; `C(s+3,3)`; `1,2,2,…`; `1,1,1,…` | holds | none |
| 4.2 dimension by independent variables | `J = ⊥`, `⊤`, twisted cubic | `n`; `⊥` versus supremum `0` (excluded); `2` | holds for proper `J` | none |
| 4.3 `dim = deg P + 1`, `P = 0` criterion | `(x)`, `(x²)` in `k[x,y]`; `n = 0`; `⊤`; `(x − 1)`; `(x,y,z)²` | `P = 1`, `2`: dim `1`; `P = 0` excluded; `⊥⁰ = ⊤ ≤ ⊤`; degree `0` but dim `0`; HF `1,3,0`, `r = 2` | holds; homogeneity needed | none |
| 4.4 projective weak Nullstellensatz | `σ` empty; `I = ⊤`; `(x² + y²)` over `ℝ`, `ℂ` | `ℙ` empty and `⊥¹ ≤ I`; `r = 0`; no real zero, `P = 2`; two zeros `[1 : ±i]` | holds; closure needed | none |
| 4.5 dimension theorem | `(x²)` in `ℂ[x,y]`; `⊥` in `ℂ[x]`; `(x,y)²` | `deg P = 0`, cone dim `1`; `P = 1`, dim `1`; `V = ∅` excluded (`k` has dim `0`) | holds | none |
| 5.1 Hermann, linear systems | no rows; no columns; `N = 0`; `d = 0` | `y = 0`; `b = 0`; constants; coefficientwise, degree `≤ D` | holds in these cases | none |
| 5.2 cofactors | `n = 0`; `S = {x − 1}`, `xᵏ − 1`; `n ≥ 1` | `d+3 > d+2` at `n = 0` (treated apart); cofactor degree `k − 1`; `(d+3)^(4ⁿ) ≤ (d+2)^(2·4ⁿ) ≤ (d+2)^(8ⁿ)` | holds | none |
| 5.3 homogeneous reduced bases | `N = 0`; `S = ∅`, `{0}`, `{1}`; grevlex example; `(x², y³)`; exact family `N = 1, 2` | `0 ≤ d+2`; `∅`, `{1}`; `z⁵ − y⁴w` by hand; counts `1,…,6`; `b = q+1`; `b = 3 ≤ 16`; Liang: `2D^(2^(N−1)) ≤ (d+2)^(3^N)` | holds | C01 |
| 5.4 all ideals | `n = 0`; `d = 0`; route arithmetic | degree `0`; `B + B²n!(B+1)ⁿ ≤ B^(3n+3)`; `3^(n+1)(3n+3) = 54, 243` at `n = 1, 2`; Liang: `2D^(2ⁿ) ≤ (d+2)^(3ⁿ)` | holds; `c` absolute in Lean | none |
| 6.1 one regular form | `d = 0`; `f = 0`; `I = ⊤`; `(x², y³)`; `(x², xy)` | `0 + HF = HF`; forces `I = ⊤`; `0 = 0`; `1,2,2,1,0`; series `1 − 2X² + X³` | holds | none |
| 6.2 regularity (consumed) | `(x, x)`; `(0, 1)`; `n = 0` | infinite quotient; `0` not regular; empty sequence | agrees with supplier 1.2 | none |
| 6.3 Bézout, `n` equations | `n = 0`; `(0, 1)`; `(1, y²)`; circle, ellipse; `xy − 1`, `xy + y − 2` | `1`; `0 = 0·0`; `0 = 0·2`; `x² = 0`, `y² = 1`: dim `4` when `6 ≠ 0`; dim `1`, hypothesis fails | holds | C02 |
| 6.4 multiplicities and lengths | chart indices; conic and tangent; cusp; two charts; `f = x₀x₂, g = x₀x₁`; `f = 0` | `(2,3)`, `(0,2)`, `(0,0)`; `k[x]/(x²)`; `3` and `2`; `1` (char ≠ 2), `2` (char 2); `0` versus `⊤`; both `0` | holds; hypotheses needed | C02 |
| 6.5 plane Bézout and bound | `f = 0, g = 1`; `m = 0`; the cubics; binomial identity | `m·0 = 0`; `Γ = 0`; `f, g` vanish at `[4/7 : −8/7 : 1]`, `[1:1:1]`, none on `z = 0`; `1` at `m = n = 1, d = 2` | holds | N01 |

- Downstream use: plane Bézout (`bezout_plane`, the Summary's last headline), 6 clauses: forms → Mathlib `MvPolynomial.IsHomogeneous`; relatively prime → Mathlib `IsRelPrime`; projective zeros → 4.4 on Mathlib `Projectivization`; finiteness → 6.5; multiplicity → 6.4 on ZeroDimensionalIdeals 2.1 and Tau Ceti's charts; sum `m n` → 6.5 through 6.1, 4.4 and ZeroDimensionalIdeals 2.3. Stated in `Suggested.lean`; elaborates.
- Downstream use: `dim k[x]/I = deg P + 1`, 4 clauses: homogeneous ideal → Mathlib `Ideal.IsHomogeneous`; `P` → hypothesis on `hilbertFunction` (MacaulayHilbertFunctions, Conventions, item 3), existence from GroebnerGeometry 4.9, uniqueness 4.1; `P ≠ 0` → hypothesis; Krull dimension → Mathlib `ringKrullDim`. Stated; elaborates.
- Downstream use: degree bound for reduced bases, 4 clauses: reduced basis → Tau Ceti `MonomialOrder.IsReducedGroebnerBasis`; generators of degree `≤ d` → Mathlib `totalDegree`; every order and field → binders; absolute constant → `∃ c, ∀ F …`. Stated; elaborates.
- Previous review, remark by remark: C01 (no readable locator for 5.3) repaired, 5.3 and 5.4 now cite Liang, Corollaries 38 and 42; C02 (`hilbertPolynomial` by choice) repaired, the definition is gone and the Layer 4 theorems take `P` with the eventual-agreement hypothesis; C03 repaired, "for `P ≠ 0`, `deg P < n`"; N01 repaired, the cubic Checks say "over `ℚ`".
- Source locators checked against the text: 5 in Fulton (§3.3 Theorem 3, p. 37; §5.3 theorem, p. 57; Step 1 and Steps 1–3, pp. 57–58; Corollary 3, p. 58) and 3 in Liang (Corollary 38, p. 17; Corollary 42, p. 19; Dubé's bound in the introduction, p. 1), all correct.
- Library declarations opened at the pin: `MonomialOrder.IsRemainder` and `MonomialOrder.IsGroebnerBasis` (`TauCeti/RingTheory/MvPolynomial/Groebner/Basic.lean`), the two Buchberger theorems (`Buchberger.lean`), `MonomialOrder.IsReducedGroebnerBasis.isWeightedHomogeneous`, `MonomialOrder.exists_pos_weight_lt`, `TauCeti.ringKrullDim_eq_toNat_trdeg`; 20 further names located in their files; the 21 `#check` lines elaborate. Nothing at the pin states a target of this roadmap.
- Cross-roadmap citations resolved: GroebnerGeometry 1.4, 1.7, 1.8, 1.10, 4.3, 4.9; ZeroDimensionalIdeals 1.1, 1.2, 2.1, 2.3 (its `pointMultiplicity` identical to the copy); ReflectionInvariantTheory 1.2; AlgebraicModuliForArithmeticGeometry 1.5; CanonicalModelsAndGonality 2.2, 2.3, 4.3; SchemeAndStackFoundations 5.12; AffineMorseLefschetz 0.1–0.3; AlgebraicCurves 10.5; ArithmeticDynamics 0.4, 0.12; ArithmeticStatisticsPartV 3.28; MacaulayHilbertFunctions Conventions item 3 and 3.5 (open; `hilbertFunction` identical to the copy); PolynomialRemainderSequencesAndResultants 7.1 (open).
- Dependency check: `depcheck: 47 roadmaps, 173 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean`: no error, 21 `sorry` warnings and the `#check` output only. One-tactic probe (`rfl`, `simp`, `simp_all`, `infer_instance`, `omega`) on a copy closes none of the 21. Elaborated signatures compared with the README: no binder lost, generality equal. The automatic checks all passed.
- Pull request text read against the head: 31 theorems (21 admitted, 10 proved), 7 definitions, 21 `#check` lines, no Hilbert-polynomial definition, the Liang locators: all as the head has them.

Overlap check: read GroebnerGeometry, ZeroDimensionalIdeals, ToricIdealsAndMarkovBases (all on main); the eventual Hilbert polynomial is GroebnerGeometry 4.9's (not defined here) and `pointMultiplicity` is ZeroDimensionalIdeals 2.1's (copied and cited); nothing shared with ToricIdealsAndMarkovBases. A search of main and of the open heads for the first and second criteria, Rabinowitsch's trick, Hermann's bound, the extension theorem for ideals, Dubé's cone decompositions, the projective Nullstellensatz and Bézout's theorem found no owner beyond those the README names; `hilbertFunction` of CanonicalModelsAndGonality is the function of a coordinate model, a different object, named in the README's scope.

Source independence: 9 passages compared with 2 texts (Fulton: 5; Liang: the two corollaries, the introduction and its definitions of standard and exact cone decompositions against the README's cone families), none shared; largest share Cox–Little–O'Shea IVA, about 30 of 53 locators, whose text could not be read; contents compared with it through the section numbers the README cites only (Layers 1–3 ↔ §2.9, §§3.1–3.6, §4.2; Layer 4 ↔ §8.3 with §§9.2–9.5; Layer 5 ↔ nothing; Layer 6 ↔ §8.7): not a one-to-one run, Layer 4 precedes Layer 6 because 6.3–6.5 need 4.4: independent as far as this shows.

Research link: Layer 5 states degree bounds for Gröbner bases in the line of Hermann (1926), Dubé (1990), Mayr–Ritscher (2013) and Liang (2020), which sharpen them; Layers 4 and 6 are the dimension theorem and Bézout's theorem as in Cox–Little–O'Shea (2015) and Fulton (2008). Rests on the README's references and on Liang's and Fulton's texts.

## Not verifiable

- Cox–Little–O'Shea, *Ideals, Varieties, and Algorithms* (4th ed.): paywalled (Springer); its locators in 1.1–1.3, 2.1, 2.2, 3.1, 3.2, 4.1–4.5 and 6.5 were not checked against the text.
- Becker–Weispfenning, *Gröbner Bases*: paywalled (Springer); the definition before Theorem 5.64, Theorem 5.64, Lemma 5.66, Theorem 5.68, Exercise 5.69, Proposition 5.70 (1.1–1.4) not checked.
- von zur Gathen–Gerhard, *Modern Computer Algebra*: the publisher's page is on a host in no licence class; §21.7, formulas (12) and (13), Theorem 21.40, Notes 21.7 (5.1–5.4) not checked.
- Cox–Little–O'Shea, *Using Algebraic Geometry*: paywalled (Springer); Chapter 3, Theorem (5.5) (6.3) not checked.
- Dubé (1990): not read; the README uses no locator from it.
- 6.2 has no source locator of its own (it is consumed from ReflectionInvariantTheory 1.2).
- The multiplicities `5, 3, 1` of the two cubics and the dimensions `9` and `1` in the linear charts were not recomputed this round (no computer algebra system here); the zeros and the absence of zeros on `z = 0` were checked by substitution.
- The proofs of lean-POLY were not compiled.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` shares declaration names and statements with the pull request author's own lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, commit `ee86ee8`), for example `bezout_plane` and `exists_totalDegree_le_of_isReducedGroebnerBasis`. The README says so under *Prior formalization*.
- **Not tested.** Cox–Little–O'Shea IVA carries about 30 of the README's 53 source locators and could not be read: the wording was not compared with it, and the arrangement only through the section numbers the README cites.
- **Scope.** The exact constants of 5.1–5.4 (`(m + d + 2)^(4^N)`, `(d + 2)^(8^n)`, `(d + 2)^(3^N)`, `(d + 2)^(c^n)`) are those of the author's formalization; the refereed and arXiv literature states sharper bounds of the same shape (Dubé 1990; Liang 2020, Corollaries 38 and 42), which 5.3 and 5.4 now cite.
