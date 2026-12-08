# Review of IrreducibilityCriteriaAndPrimeDivisors (pull request #4760 at c323372)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false, misstated or unowned. Every statement was instantiated at its degenerate cases, the numerical Checks that exact integer arithmetic reaches were recomputed and agree, the Prasolov locators were read in the author's Russian edition, and every supplier citation resolves on main. There are three small corrections (the hypothesis `n > 2m` of Ljunggren's irreducibility statement is not needed; Coleman's lemma is attributed to a paper the README says was not read; five proved statements ask an implementer for nothing) and three format notes, none blocking. Schinzel, Pólya–Szegő, Mignotte–Ştefănescu, Coleman and the English edition of Prasolov could not be read, and three questions are left for the human reviewers.

## C01 — Ljunggren's irreducibility statement holds for all `0 < m < n`, so its hypothesis `n > 2m` only removes cases

A consumer with `x⁵ − x⁴ + 1`, or with `x^{2m} ± x^m − 1`, cannot apply `irreducible_X_pow_add_C_mul_X_pow_add_C` (4.2, README line 489; `hmn : 2 * m < n` in `Suggested.lean`) and has to pass to the mirror by hand, although the README's own route proves these cases. The route is the common-root statement of 4.1, which is stated for `0 < m < n`, and Mathlib's `Polynomial.IsUnitTrinomial.irreducible_of_coprime'`, which has no condition on the exponents. A common root `z` of the trinomial and its mirror has `zⁿ = ε'ω` and `zᵐ = εε'ω̄` with `ω` a primitive cube root of unity (the three terms and their inverses both sum to zero), and with `w = z^d` this is solvable exactly when `3 ∣ n₁ + m₁` and `ε^{n₁} ε'^{n₁+m₁} = 1`, which is the exceptional pattern. I checked this for all `1740` trinomials with `0 < m < n ≤ 30`: a common root with the mirror exists exactly in the `226` cases of the pattern.

The smallest change is `0 < m < n` in the irreducibility statement (README and Lean); the exceptional factorization keeps `n > 2m`. The sentence "`n = 2m` falls outside the classification" (line 480) is then true of the factorization only: for `n = 2m`, `ε' = −1` the trinomial is not exceptional and is irreducible, as Prasolov's proof also says.

## C02 — Coleman's lemma and divisibility are attributed to a paper the README says it did not read, with no locator

A reader cannot tell whether the statement of 3.3 that every Newton slope of `eₙ` is `−(pᵗ − 1)/((p − 1)pᵗ)` with `t ≥ k` (line 397) is Coleman's or the roadmap's: the references say "cited by title, not read" (line 1086), and the three statements of 3.3 after the first carry no theorem or page number. The mathematics is sound: I recomputed the polygon for `p ∈ {2, 3, 5, 7}` and `1 ≤ n < 60` (236 cases: vertices at `N_t`, slopes of the stated form with `t ≥ k`, each width a multiple of the denominator) and checked the inequality `s_p(j) ≥ s_p(N_{t+1}) + (j − N_{t+1})/pᵗ` by hand.

Either read the paper (L'Enseignement Mathématique 33 (1987), 183–189) and give the number of the lemma and its page, or say that the argument is the roadmap's own, after Coleman, and drop "cited by title, not read", which describes how the text was written and not the mathematics.

## C03 — Five statements of `Suggested.lean` are proved in the file and ask an implementer for nothing

`MvPolynomial.specialize_X_inl` and `MvPolynomial.specialize_X_inr` close by `simp` from the definition, `MvPolynomial.newtonPolytope_add_subset` in five lines from `support_add`, `IsSchurExceptional.exists_prod_X_sub_C_add_one_eq_sq` exhibits the two squares that the first two Checks of 3.2 already compute, and `Polynomial.den_dvd_count_newtonSlopes` composes two pinned Tau Ceti lemmas. The README nevertheless calls the first of the Newton-polytope lemmas "The target of this section" (line 100), and the completion criterion (line 894) counts all five among the statements to be proved.

They are marked "Proved" already; it would be enough to call them sanity checks of the definitions in 1.1, 3.2, 3.3 and 7.1 rather than targets, or to keep them in the README as Checks. The three derived corollaries (`irreducible_of_osada`, `irreducible_of_brauer`, `infinite_primeDivisors`) are not concerned.

## N01 — Several targets carry no source locator

The segment criterion (1.3), Jordan's lemma and the roots modulo `p` (6.4, 6.1) and the integral irreducible specialization (7.2, first bullet) are stated without a theorem or page number, so a reader cannot find a published statement to compare with. A standard reference for each would do.

## N02 — Three statements about univariate polynomials are named in the `MvPolynomial` namespace

`MvPolynomial.exists_monic_resolvent`, `MvPolynomial.exists_irreducible_map_eval` and `MvPolynomial.exists_prime_forall_not_isRoot_map_eval` take a `Polynomial` (over `A`, or over `MvPolynomial (Fin r) K`); a search under `Polynomial` will not find them.

## N03 — A few phrases describe how the text was produced

"cited by title, not read" (line 1086), "at commit `ee86ee8`" (line 1066) and the paragraph of the Conventions counting the statements that "carry no `sorry` of their own" will read oddly in a year; the mathematics does not need them.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Newton polytope, sums | `f = 0`; `x+1`, `−x+y` | `C(0) = ∅`; `C(f+g)` = segment `(0,0)–(0,1)` ⊊ hull | sound | none |
| 1.2 Ostrowski, extreme points, direction space | 6400 pairs over `{1,x,y,xy}`; `ℤ/4`; `f = 0`; `n = 0` power | vertices, vertex coefficients, span sum agree in 6400; cancellation 2816; dimension not additive 4768; `∅ + C = ∅`; `0·C(f) = {0}` needs `f ≠ 0` | sound | none |
| 1.3 Segment criterion | `x²+y³`, `x²−y²`, `xy+x`, `x^p+y^p` in char `p` | third lattice point `a_g + b_h` strictly between; `(1,1)` on segment; `x ∣ f`; interior points present in char `p` | sound | N01 |
| 1.4 Laurent polytope | `(x⁻¹+y)(x−y⁻¹)`; `x·x⁻¹`; origin adjoined | product `xy − x⁻¹y⁻¹`, segment `(−1,−1)–(1,1)`; `{1}+{−1}={0}`; with origin `[−1,1] ≠ {0}` | sound; differs from MixedHodgeModules 10.4 `conv({0} ∪ supp)` | none |
| 2.1 Osada | degree 0, 1; `x²+x+2`; `x²+x−2`; family size | `f = 1` forces `p = 1`, excluded; equality `2 = 1+1`, modulus `√2`; root `1`; family has 1128 members | sound; hypotheses as in Prasolov (Russian Thm 7.4) | none |
| 2.2 Brauer | `n = 1`; identity for `(z−1)f`; Rouché margin; unit circle | root `c₁ ≥ 1`; `b₁ = 1+b₂+⋯+bₙ₊₁`; the Rouché margin expands as stated and is `> 0` for `1<R≤3/2`; `w = 1`, `f(1) < 0`; 209 sequences | sound | none |
| 2.3 Perron (consumed) | ClassicalArithmeticCompletion 3.45, 3.39 | strict: `n ≥ 2`, `a₀ ≠ 0`; equality with `f(±1) ≠ 0` | cited statements match | none |
| 3.1 Pólya | `k = 0`; `n ≤ 8`; `(x²−5x+5)⁴` | `|c| ≥ 1`; bounds `1/2, 1/2, 3/4, 3/2`; `k!/2ᵏ` nondecreasing for `k ≥ 1`; value 1 only at 1, 2, 3, 4 | sound | none |
| 3.2 Schur's products | `∅`, `n = 1`; subsets of `{−4..4}`; `(x−1)²(x−2)²−1` | `2` irreducible, `0` not; 7 + 6 = 13 exceptional sets; `(y−1)(y−2)−1 = y²−3y+1`; factors `(x²−3x+1)(x²−3x+3)` | sound; Prasolov Problem 2.6 agrees | none |
| 3.3 Truncated exponential | `n = 0`; `n = 12, p = 2`; 236 polygons; sign of slopes | `e₀ = 1`; hull `(0,0),(8,−7),(12,−10)`, slopes `−7/8`, `−3/4`; all 236 as stated; Tau Ceti `X − C α` has slope `−v α` | sound | C02 |
| 4.1 Exceptional trinomials, common roots | all `0<m<n≤30`; `n = 2m`; `(36,18,−1,1)` | pattern ⟺ common root in 1740 of 1740; `z³ⁿ = ε'`, `z³ᵐ = εε'`; `Φ₁₀₈ = Φ₆(x¹⁸)` | sound | none |
| 4.2 Ljunggren | 840 trinomials `2m<n≤30`; `x¹⁰+x²−1`; `xⁿ+x+1` at `n = 0,1,2` | 98 exceptional, quadratic divides 98, printed factor fails 11, opposite sign divides 0; `(x⁴−x²+1)(x⁶+x⁴−1)`; `x+2`, `2x+1` irreducible | sound; holds beyond `n > 2m` | C01 |
| 5.1 Fixed divisor | `f = 1`; `d = 0`; `x³−x`; `6x`; counts | `d ∣ 1`; `d = 0` forces `f = 0`; `6C(x,3)+6C(x,2)`; 6 ∤ 1!; `7⁴−1 = 2400`, `2400−80−80 = 2240` | sound | none |
| 5.2 Rational functions | `(x²+1)/(x+1)`; pole; `x/2` | integer iff `n+1 ∣ 2`: `−3,−2,0,1`; `eval = 0` at `−1`; polynomial, not integer-valued | sound | none |
| 6.1–6.2 Prime divisors, common ones | constants 0, 1, 6; `x/2`; empty family; `x²+1`, `x²−2` | none, none, `{2,3}`; `f(2p) = p`; all primes; `2` and `p ≡ 1 (8)` below 200: 9 primes; `221, 841, 1861, 3281` | sound; ArithmeticDynamics 6.17 states what is used | none |
| 6.3 Rational roots, Schur's example | expansion; `p = 2, 3` | `x⁶−11x⁴+36x²−36`; `f(0) = −36` | sound | none |
| 6.4 Jordan, primes without roots | one point; infinite `G`; `x³−2` | identity fixes it; finite image in `Sym(α)`; `31 = 4+27`, `43 = 16+27` are the exceptions, so `7,13,19,37` | sound | N01 |
| 7.2 Integral specialization, Lemma 2 | `r = 0`; `deg H = 0, 1`; `H = y²−t` over `ℚ(√2)` | `H` itself; `H = 1` not irreducible; `G = y⁴−(2t+4)y²+(t−2)²`; degree count `n·deg H` | sound; IG.2.5 states the two inputs | none |
| 7.3 Resolvent | `deg F = 1`; `x²−t`; `x⁴−2(t+2)x²+(t−2)²` | `R = 1`; `(y−c)²−t`; roots `±√t±√2`, 100 values `t ≡ 3 (8)`, `|t| ≤ 400` | sound; `g_S` takes values in `k` at fewer than `d` integers | none |
| 7.4 Theorem 46, one parameter | `s = 0`; `r = 0`; `h = 0`; `t ≡ 17 (21)` | `rename inl` surjective, forces `h = 0`; a point; first step only; 48 values with `|t| ≤ 500` | sound | none |

- Source locators: 13 Prasolov locators read in the author's Russian third edition (Example 6.3, Theorems 7.2–7.5 with the Lemma, Lemmas 8.1–8.2, Theorems 8.2–8.3 and the remark after, 9.1, Problem 2.6, 12.1, 12.2, 21.6), whose numbering maps item by item to the English one the README cites; the English page numbers were not checked.
- Library declarations opened at the pins: 22 (the 15 Mathlib declarations pinned by `#check`, and `Polynomial.Monic.irreducible_of_card_outer_roots_eq_one`, `TauCeti.rouche_add`, `Polynomial.analyticOrderAt_eval`, `Polynomial.newtonSlopes_X_sub_C`, `Polynomial.newtonSlopes_le_of_dvd`, `Polynomial.den_dvd_natDegree_of_dvd`, `NumberField.Chebotarev.infinite_frobeniusPrimeSet`); the other Tau Ceti names of the supplier contracts exist in the files named.
- Cross-roadmap citations resolved on main: ClassicalArithmeticCompletion 3.1, 3.2, 3.6, 3.9, 3.10, 3.21, 3.28, 3.30, 3.31, 3.35, 3.38, 3.39, 3.43, 3.45, 3.57; ArithmeticDynamics 6.17; InverseGaloisAndArithmeticFundamentalGroups IG.2.4, IG.2.5, IG.2.7; NonnegativePolynomialsAndSumsOfSquares 1.2; MixedHodgeModulesAndIrregularHodgeTheory 10.4.
- Dependency check: `depcheck: 45 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line; all seven named roadmaps are on main.
- Elaboration: `Suggested.lean` elaborates at the pins with `sorry` warnings and the `#check` output only. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `decide`, `omega`, `exact?`) on a copy: none of the 38 admitted statements closes.
- Signatures: the elaborated types of all declarations were compared with the README; nothing lost (the one apparent lost `[CommSemiring R]`, on the resolvent, is the bound variable `R` of the statement, not the section variable).
- Automatic checks: all passed at this head.
- Downstream use: Theorem 46 (7.4; the README's last headline and the statement of Schinzel's book it is built to reach), 7 clauses: number field → Mathlib `NumberField`; irreducible `Fⱼ` → `MvPolynomial (Fin r ⊕ Fin s) K`; involves some `xₖ` → not in the range of `rename Sum.inl`; specialization → 7.1 `MvPolynomial.specialize`; class `t ≡ b (mod a)` → `Int.ModEq`; no root on a class → 7.2 (6.4, IG.2.5); irreducible from no root → 7.3 and the Tau Ceti Kronecker substitution. Stated in `Suggested.lean`.

Overlap check: read CyclotomicPolynomialsAndMahlerMeasure, PolynomialRemainderSequencesAndResultants, NewtonPolygons, NonnegativePolynomialsAndSumsOfSquares, FormalLaurentPuiseux; the Newton polytope of a polynomial is owned by NonnegativePolynomialsAndSumsOfSquares 1.2 (cited); Kronecker's theorem is used here only as the Mathlib declaration; the divisibility of a face's width by the slope denominator is a Tau Ceti lemma that NewtonPolygons 6 also takes as an input; nothing has two owners. A search of all open heads and main for Ljunggren, Osada, Brauer's criterion, Ostrowski's theorem on polytopes, the truncated exponential, the fixed divisor, Schur's products and Hilbert's theorem on a progression found no other statement of them.

Source independence: 8 passages compared with 1 source (Prasolov, Russian third edition; the README's routes for Osada (b), Brauer, the rational functions and Ljunggren differ from the source's, the others are condensed in the roadmap's words), none shared; largest share Prasolov, 29 of 69 locators; contents compared with Prasolov: Layers 2, 3, 4 stand in the order of its subsections on a dominant coefficient, small values and trinomials, with the same scope in Layer 2 only (Perron, Brauer, Osada), a wider one in Layer 3 and a narrower one in Layer 4, and Layers 1, 5, 6, 7 come from other sources: independent. The English edition of Prasolov and the texts of Schinzel, Pólya–Szegő, Mignotte–Ştefănescu and Coleman could not be read.

Research link: Layer 7 is Theorem 46 of Schinzel (2000, §4.4), Layer 1 Ostrowski's theorem on Newton polytopes as in Schinzel §1.10, Layer 3.3 Coleman's (1987) Newton-polygon proof of Schur's theorem, Layer 4 Ljunggren's theorem as in Prasolov (2004); this rests on the README's references, of which only Prasolov was read.

## Not verifiable

- Schinzel, *Polynomials with Special Regard to Reducibility* (§1.8 Theorem 15, §1.9 Lemmas 1–2, §1.10 Definition 9, Theorem 18, Corollaries 3 and 5, §4.4 Definition 21, Theorem 46, Lemmas 1–2): a Cambridge University Press book with no open copy; not in the sources cache. The statements of 1.2, 1.4, 7.2–7.4 were checked mathematically only, and the claim that the print of Theorem 46 omits the condition on `xₖ` was not checked.
- Pólya–Szegő, Part VIII, Problems 85, 86, 93, 98, 100–102, 108, 118, 121–123 and the solutions cited: a Springer book, not in the cache.
- Mignotte–Ştefănescu, Propositions 1.8.6–1.8.7: a Springer book, not in the cache.
- Coleman (1987): the sources service found no legal copy.
- Prasolov, English edition: the printed pages 51–191 cited, and the claim that Theorem 5.1.6 prints a union; the Russian third edition (Theorem 21.6) prints the intersection.

## Source issues

- **Error** in Prasolov, *Polynomials* at Example 2.1.6, p. 51 (Russian third edition, Example 6.3, p. 62): the source says Eisenstein's criterion applies to `n!(1 + x + ⋯ + xⁿ/n!)` at any prime `p ≤ n < 2p`; it should be restricted to `n = p`, since `p` must divide the coefficient `n` of `xⁿ⁻¹`, and composite `n` needs another proof; affects the proof.
- **Error** in Prasolov, *Polynomials* at Theorem 2.3.5, p. 63 (Russian third edition, Theorem 8.3, p. 77): the source says the quadratic factor of an exceptional trinomial has middle sign `ε^m ε'^n`; it should be `ε^{m₁} ε'^{n₁}` with `m₁ = m/d`, `n₁ = n/d`, as `x¹⁰ + x² − 1 = (x⁴ − x² + 1)(x⁶ + x⁴ − 1)` shows; affects a stated result.
- **Error** in Prasolov, *Polynomials* at Theorem 2.3.5, p. 63 (Russian third edition, Theorem 8.3, p. 77): the source says the exceptional clause holds for `n ≥ 2m`; it should be `n > 2m` there, since for `n = 2m`, `ε' = 1` the trinomial is the quadratic factor itself, with no irreducible cofactor; affects a stated result.
- **Gap** in Prasolov, *Polynomials* at Theorem 2.2.6, p. 57 (Russian third edition, Theorem 7.3, pp. 69–70): the source says irreducibility follows once exactly one root lies outside the closed unit disc; it should be preceded by the exclusion of roots on the unit circle, which a factor with constant term `±1` could otherwise carry; affects the proof.

## For the human reviewers

- Scope: 17 of the 69 source locators of the layers are problems of Pólya–Szegő, and 3.2 is Prasolov's Problem 2.6; sections 3.2, 5.1, 5.2 and 6.1–6.4 are stated from problem-book exercises (`README.md`, Layers 3, 5, 6).
- Licence: the README says most statements are formalised in `github.com/bjbraams/lean-POLY` (Apache-2.0, the author's own; `POLY/Irreducibility/*.lean`, `POLY/IntegerPolynomial/*.lean`); I did not compare `Suggested.lean` with those files.
- Not tested: the wording and contents comparison used the Russian third edition of Prasolov from the author's page; the English edition the README cites (29 of 69 locators) and the other four sources were not read. Layer 2 has the subject and the three results of Prasolov's subsection on a dominant coefficient.
