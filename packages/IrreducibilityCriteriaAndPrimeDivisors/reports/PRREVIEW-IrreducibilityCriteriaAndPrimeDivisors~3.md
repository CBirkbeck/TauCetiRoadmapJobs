# Review of IrreducibilityCriteriaAndPrimeDivisors (pull request #4760 at 269767b)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false, misstated or unowned, and the six remarks of the previous review are repaired. Every statement was instantiated at its degenerate cases, every numerical Check that exact integer arithmetic or a root computation reaches was recomputed and agrees, the Prasolov locators were read in the author's Russian third edition, and every supplier citation resolves on main. There are one small correction (the zero count taken from Schinzel's Lemma 1 is a Mathlib lemma at the pin) and two format notes, none blocking. Schinzel, Pólya–Szegő, Mignotte–Ştefănescu, Lang and the English edition of Prasolov could not be read; one question is left for the author and three for the human reviewers.

## C01 — The zero count that 7.2 and 7.4 take from Schinzel's Lemma 1 is the Schwartz–Zippel lemma, which the pinned Mathlib has

An implementer who follows the route of 7.2 ("the zeros of `D` among these points are at most `deg D · (2N + 1)^(r−1)`", line 799) or the first step of 7.4 ("at most `deg P · p^(r−1) < p^r` zeros in `U^r`", line 886) will look for a statement to prove, since the only reference given is Schinzel, §4.4, Lemma 1, a book they may not hold. The pinned Mathlib has it: `MvPolynomial.schwartz_zippel_totalDegree` in `Mathlib/Algebra/MvPolynomial/SchwartzZippel.lean` bounds, for a nonzero polynomial in `n` variables over an integral domain and a finite set `S`, the number of zeros in `Sⁿ` divided by `#Sⁿ` by `totalDegree / #S`, which is the count used in both places (with `S` the integers of the box, and with `S` the image of `ℤ` in the residue field).

It would be enough to name the declaration beside the locator in both routes, on the `*Needs:*` lines of 7.2 and 7.4, and under *From Mathlib*.

## N01 — In 3.3 the file named after `Polynomial.den_dvd_card_newtonSlopes` is that of the other lemma

The first bullet of 3.3 (lines 395–397) names `Polynomial.den_dvd_card_newtonSlopes` and then `TauCeti/NumberTheory/NewtonPolygon/Irreducible.lean`; the declaration is in `TauCeti/NumberTheory/NewtonPolygon/Slopes.lean` (as *From Tau Ceti* says), and the file named holds `Polynomial.den_dvd_natDegree_of_dvd`, which the sentence describes without naming.

## N02 — Three routes use Mathlib theorems that their `*Needs:*` lines do not list

The route of 7.3 uses the fundamental theorem of symmetric polynomials (`MvPolynomial.esymmAlgEquiv`, `Mathlib/RingTheory/MvPolynomial/Symmetric/FundamentalTheorem.lean`), and those of 6.2 and 7.2 the primitive element theorem (`Field.exists_primitive_element`); neither is on the `*Needs:*` line or under *From Mathlib*.

## Questions for the author

- 6.2 says "Prasolov prints the union of the sets of prime divisors; his proof gives the intersection". The Russian third edition on the author's page (Theorem 21.6, p. 212; prasolov-polynomials line 6587) prints the intersection `M = M₁ ∩ ⋯ ∩ Mₙ`. Is the union a misprint of the English edition only? I could not read the English edition; if so, "the English edition prints" would say it exactly.

## Earlier remarks

The previous review (at c323372) had no finding. Its small corrections and format notes at this head:

- C01 (hypothesis `n > 2m` of Ljunggren's irreducibility): repaired. 4.2 now reads "for `0 < m < n`, a non-exceptional `xⁿ + εxᵐ + ε'` is irreducible", and the Lean statement has `(hm : 0 < m) (hmn : m < n)`; the factorization keeps `n > 2m`.
- C02 (Coleman attribution): repaired. 3.3 reads "The statement on the slopes and the statement on the degrees of factors are this roadmap's own: neither is quoted from a source"; the reference is gone.
- C03 (five proved statements counted as targets): repaired. Each is marked "Proved; not a target", and *Scope and ownership* reads "The statements marked *proved* are not targets".
- N01 (missing locators): repaired for the segment criterion (Schinzel, Theorem 18), Jordan's lemma (Lang, Chapter I, Exercise 15), the roots modulo `p` and the integral specialization.
- N02 (namespace of three univariate statements): repaired; they are `Polynomial.exists_monic_resolvent`, `Polynomial.exists_irreducible_map_eval`, `Polynomial.exists_prime_forall_not_isRoot_map_eval`.
- N03 (process phrases): repaired except "at commit `ee86ee8`" in *Prior formalization*, which locates an external repository and is left.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 Newton polytope, sums | `f = 0`; `x+1`, `−x+y`; `x²(3+x−x⁴)` | `C(0) = ∅`; sum `1+y`, segment `(0,0)–(0,1)` ⊊ hull; `[2,6]` | sound | none |
| 1.2 Ostrowski, extreme points, powers, direction space | 6400 pairs on `1,x,y,xy`; `f = 0`; `n = 0`; `ℤ/4`; zero ring | vertices, vertex coefficients, span sum agree 6400/6400; 2816 cancel; 4768 dimension ≠ sum; `∅+C=∅`; `0·C={0}` needs `f≠0`; `(2x+1)²=1` | sound | none |
| 1.2 extreme points of a Minkowski sum | arbitrary `A, B`, infinite dimension | `v=a+b`, `v=a'+b'` ⇒ `v` midpoint of `a+b'`, `a'+b` ⇒ `b=b'`; uses only `extremePoints_convexHull_subset` | sound | none |
| 1.3 Segment criterion | `x²+y³`, `x⁴y²+z³`, `x²−y²`, `xy+x`, `x^p+y^p` in char `p` | `a_g+b_h` a third lattice point; `gcd(4,2,3)=1`; `(1,1)` on segment; `x∣f`; interior points in char `p` | sound | none |
| 1.4 Laurent polytope | `(x⁻¹+y)(x−y⁻¹)`; `x·x⁻¹`; origin adjoined; `ℤ/4` | `xy−x⁻¹y⁻¹`, segment `(−1,−1)–(1,1)`; `{1}+{−1}={0}`; `[0,1]+[−1,0]=[−1,1]≠{0}` | sound; differs from MixedHodgeModules 10.4 (`conv({0} ∪ supp)`) | none |
| 2.1 Osada | degree 0, 1; family of 1128; equality family; three controls | `f=1` forces `p=1`; 1128 members, least modulus 1.06288, all irreducible; 128 equality cases, all irreducible; `(x+1)(x+2)`, `(x−2)(x+4)`, `(x−1)(x+2)` | sound; Prasolov Russian Thm 7.4 agrees | none |
| 2.2 Brauer | `n=1`; Rouché identity; unit circle; 209 sequences | root `c₁≥1`; margin `= Rⁿ⁻²(R−1)(c₁R+cₙ−R²)+cₙ(Rⁿ⁻²−1)` expands exactly; `w=1`, `f(1)<0`; one outer root in 209/209, gap 0.02371; moduli 0.7748, 0.8183, 0.8183, 1.9276 | sound | none |
| 2.3 Perron (consumed) | ClassicalArithmeticCompletion 3.45, 3.39 | strict: `n≥2`, `a₀≠0`; equality with `f(±1)≠0`; trinomial `|a|≥3 > 1+1` | cited statements match | none |
| 3.1 Pólya | `k=0`; `n=1..8`; `2(∏(x−i)+1)`; `(x²−5x+5)⁴` | `|c|≥1`; bounds `1/2,1/2,1/2,1/2,3/4,3/4,3/2,3/2`; `5!/2⁵=3.75`; value 1 only at 1,2,3,4 | sound; Prasolov Russian Thm 7.5 agrees | none |
| 3.2 Schur's products | `∅`, `n=1,2,3`; 512 subsets of `{−4..4}`; 127 and 128 subsets of `{−3..3}` | `2` irreducible, `0` not; discriminant `(a−b)²−4` square iff `|a−b|=2`; 13 exceptional = reducible, 0 mismatches; minus sign 0 reducible; squares 0 reducible | sound; Prasolov Problem 2.6 agrees | none |
| 3.3 Truncated exponential | `n=0`; `n=12,p=2`; 236 polygons; `n=1..20`; `4!e₄` | `e₀=1`; hull `(0,0),(8,−7),(12,−10)`; 236/236 vertices at `N_t`, slopes as stated with `t≥k`, widths multiples of denominators; all 20 irreducible; `3∤4`, `4∣24` | sound; sign agrees with Tau Ceti (`X−Cα` has slope `−vα`) | none |
| 4.1 Exceptional trinomials, common roots | algebra for all `0<m<n`; `n=2m`; `(36,18,−1,1)` | `u=zⁿ`, `w=εzᵐ`: `u+w=−ε'`, `uw=1` ⇒ `z³ⁿ=ε'`, `z³ᵐ=εε'`; pattern ⟺ `3∣n₁+m₁`, `ε^{n₁}ε'^{n₁+m₁}=1`; `Φ₆(x¹⁸)=Φ₁₀₈` | sound | none |
| 4.2 Ljunggren | 1740 trinomials `n≤30`; 840 with `2m<n`; `n=2m`; `xⁿ+x+1`, `n=0..39` | 226 exceptional, 1514 others all irreducible; 98 exceptional, factor divides and cofactor irreducible 98/98, printed factor fails 11, opposite sign divides 0; 30 = 11 + 19; iff holds 40/40 | sound | none |
| 5.1 Fixed divisor | `f=±1`; `x³−x`; `6x`; 2400 and 2240 families; `m=1..7` | `d∣1`; `6C(x,3)+6C(x,2)`; `6∤1!`; gcd of values = gcd of coordinates 2400/2400; divides `(deg f)!` 2240/2240; fixed divisor `m!` | sound | none |
| 5.2 Rational functions | `(x²+1)/(x+1)`, `|n|≤1000`; pole; `x/2` | integer exactly at `−3,−2,0,1`; `eval=0` at `−1`; polynomial, not integer-valued | sound | none |
| 6.1 Prime divisors | constants 0, 1, 6; `x/2`; `(x²+1)/3` | none, none, `{2,3}`; `f(2p)=p`; `n²+1≢0 (3)` | sound | none |
| 6.2 Common prime divisors, Schur | empty family; `x²+1`, `x²−2` below 200; elementary step | all primes; `2,17,41,73,89,97,113,137,193`; `221,841,1861,3281` | sound; ArithmeticDynamics 6.17 states what is used | none |
| 6.3 Rational roots, Schur's example | expansion; primes below 2000; `(2x−1)(x²+1)` below 60 | `x⁶−11x⁴+36x²−36`; a root modulo each of the 303 primes; `f(0)=−36`; none missed | sound | none |
| 6.4 Jordan, primes without roots | one point; infinite `G`; `x³−2`; `x²+1` | identity fixes it; finite image in `Sym(α)`; no root mod `7,13,19,37`; misses `3,7,11,19,23,31,43,47,59` | sound | none |
| 7.2 Integral specialization, Lemma 2 | `r=0`; `deg H=1`; `H=y²−t` over `ℚ(√2)`; `p=3,b=2`; `p=7,b=3` | `H` itself; no Lemma 2 needed; `G=y⁴−(2t+4)y²+(t−2)²`; squares `0,1`; cubes `0,1,6`; degree count `n·deg H` | sound; IG.2.5 states both inputs | C01 |
| 7.3 Resolvent | `deg F=1`; `x²−t`; `x⁴−2(t+2)x²+(t−2)²` | `R=1`; `(y−c)²−t`; irreducible at all 100 `t≡3 (8)`, `|t|≤400`; `x⁴−10x²+1` reducible mod every prime below 200; `g_S∈k` at fewer than `d` integers | sound | none |
| 7.4 Theorem 46, one parameter | `s=0`; `r=0`; `h=0`; `tx+1`; `t≡17 (21)` | `rename inl` surjective forces `h=0`; a point; first step only; class must avoid `t=0` (handled by `g₀`); 48 values, all irreducible | sound | C01 |

- Source locators read against the text: 14 of Prasolov, in the author's Russian third edition (Example 6.3; Theorems 7.2–7.5 and the Lemma; Lemma 8.2, Theorems 8.2, 8.3 and the remark after; 9.1; Problem 2.6; 12.1, 12.2; 21.6), which correspond item by item to the English numbers cited; English page numbers not checked.
- Library declarations opened at the pins: 17 Tau Ceti declarations in the files the README names (among them `Polynomial.Monic.irreducible_of_card_outer_roots_eq_one`, `Polynomial.newtonSlopes`, `Polynomial.newtonSlopes_X_sub_C`, `NumberField.Chebotarev.infinite_frobeniusPrimeSet`), the 15 Mathlib declarations pinned by `#check`, and `MvPolynomial.schwartz_zippel_totalDegree`, `MvPolynomial.esymmAlgEquiv`, `Polynomial.IsUnitTrinomial.irreducible_of_coprime'`.
- Cross-roadmap citations resolved on main: ClassicalArithmeticCompletion 3.1, 3.2, 3.6, 3.9, 3.10, 3.21, 3.28, 3.30, 3.31, 3.35, 3.38, 3.39, 3.43, 3.45, 3.57; ArithmeticDynamics 6.17; InverseGaloisAndArithmeticFundamentalGroups IG.2.4, IG.2.5 (both paragraphs read), IG.2.7; NonnegativePolynomialsAndSumsOfSquares 1.2; MixedHodgeModulesAndIrregularHodgeTheory 10.4.
- Dependency check: `depcheck: 46 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Elaboration: `Suggested.lean` elaborates at the pins with 38 `sorry` warnings and the `#check` output only; no `set_option`, no sorry'd data. One-tactic probe on a copy: `first | rfl | simp | omega | decide` closes 0 of 38, `exact?` closes 0 of 38.
- Signatures: the elaborated types of the 54 declarations were compared with the README; no section binder lost, and the generality agrees.
- Automatic checks: all passed at this head; numerical Checks recomputed with exact integer arithmetic (factorization modulo primes with a search for true factors) and root iteration.
- Downstream use: Theorem 46 (7.4, the last headline), 7 clauses: number field → Mathlib `NumberField`; irreducible `Fⱼ` → `MvPolynomial (Fin r ⊕ Fin s) K`; involves some `xₖ` → not in the range of `rename Sum.inl`; specialization → 7.1 `MvPolynomial.specialize`; class `t ≡ b (mod a)` → `Int.ModEq`; no root on a class → 7.2 (6.4, IG.2.5); irreducible from no root → 7.3 and the Tau Ceti Kronecker substitution. Stated in `Suggested.lean`.
- Downstream use: Ostrowski's theorem (1.2, the first headline), 3 clauses: polytope → local copy of NonnegativePolynomialsAndSumsOfSquares 1.2; no zero divisors → `NoZeroDivisors`; Minkowski sum → pointwise `+` on `Set (σ → ℝ)`. Stated in `Suggested.lean`.

Overlap check: read PolynomialDecompositionAndRittTheory, CyclotomicPolynomialsAndMahlerMeasure, PolynomialRemainderSequencesAndResultants, PositivstellensatzAndHilbertSeventeenth, NewtonPolygons, NonnegativePolynomialsAndSumsOfSquares, PadicExtensionFamilies; the Newton polytope of a polynomial is owned by NonnegativePolynomialsAndSumsOfSquares 1.2 (cited); Kronecker's theorem is used here only as the Mathlib declaration; nothing else shared. A search of main and of the open heads for Ljunggren, Osada, Ostrowski's theorem on polytopes, the truncated exponential polynomial, the fixed divisor of a polynomial, an element without fixed points, Theorem 46 and Hilbert's theorem on a progression found no other statement of them.

Source independence: 9 passages compared with 1 source (Prasolov, Russian third edition: the routes of 2.1, 2.2, 3.1, 4.1, 5.2, 6.2 and the statements of 2.1, 3.1, 4.2), none shared; the routes of 2.1(b), 2.2, 4.2 and 5.2 differ from the source's; largest share Pólya–Szegő, 17 of 49 locators in the layers (Prasolov 16, Schinzel 13); contents compared with Prasolov only: Layers 2, 3, 4 stand in the order of its subsections on a dominant coefficient, small values and trinomials, with another order inside Layer 2, a wider scope in Layer 3 and a narrower one in Layer 4, and Layers 1, 5, 6, 7 come from other sources: independent. Pólya–Szegő, Schinzel, Mignotte–Ştefănescu, Lang and the English edition of Prasolov could not be read.

Research link: Layer 7 is Theorem 46 of Schinzel (2000, §4.4) on Hilbert's irreducibility theorem; Layer 1 is Ostrowski's theorem on Newton polytopes as in Schinzel §1.10; Layer 4 is Ljunggren's theorem as in Prasolov (2004). This rests on the README's references; of these only Prasolov was read.

## Not verifiable

- Schinzel, *Polynomials with Special Regard to Reducibility* (§1.8 Theorem 15; §1.9 Lemmas 1–2; §1.10 Definition 9, Theorem 18, Corollaries 3, 5; §4.4 Definition 21, Theorem 46, Lemmas 1–2): no legal copy found; the sampled targets 1.2, 1.3, 1.4, 7.2, 7.3 were checked mathematically only, and so was the claim that the print of Theorem 46 omits the condition on `xₖ`.
- Pólya–Szegő, Part VIII, Problems 85, 86, 93, 98, 100–102, 108, 118, 121–123 and the solutions cited (sampled targets 3.1, 5.1, 5.2, 6.1, 6.2, 6.3): paywalled.
- Mignotte–Ştefănescu, Propositions 1.8.6–1.8.7, and Lang, Chapter I, Exercise 15, p. 76: no legal copy found.
- Prasolov, English edition: the printed pages 51–191, and the union in Theorem 5.1.6. In the Russian edition the exponents of the quadratic factor in Theorem 8.3 are illegible in the recognised text, so the deviation "`m`, `n` printed for `m₁`, `n₁`" was confirmed by computation only (the factor with `m`, `n` fails in 11 of 98 cases).

## Source issues

- **Error** in prasolov-polynomials at Example 6.3, printed p. 62 of the Russian third edition (English Example 2.1.6): the source says Eisenstein's criterion applies to `n!(1 + x + ⋯ + xⁿ/n!)` at a prime `p` with `p ≤ n < 2p`; it should be restricted to `n = p`, since `p` must divide the coefficient `n` of `xⁿ⁻¹`; affects the proof.
- **Error** in prasolov-polynomials at Theorem 8.3, printed p. 77 of the Russian third edition (English Theorem 2.3.5): the source says for `n ≥ 2m` every exceptional trinomial is the quadratic factor times an irreducible polynomial; it should be `n > 2m`, since for `n = 2m`, `ε' = 1` the trinomial is the quadratic factor itself; affects a stated result.
- **Gap** in prasolov-polynomials at Theorem 7.3, printed pp. 69–70 of the Russian third edition (English Theorem 2.2.6): the source says irreducibility follows once exactly one root lies outside the closed unit disc; it should first exclude roots on the unit circle, which a factor with constant term `±1` could carry; affects the proof.

## For the human reviewers

- Scope: 17 of the 49 source locators of the layers are problems of Pólya–Szegő, and 3.2 is also Prasolov's Problem 2.6; sections 3.2, 5.1, 5.2 and 6.1–6.3 are stated from problem-book exercises (`README.md`, Layers 3, 5, 6).
- Licence: the README says most statements are formalised in `github.com/bjbraams/lean-POLY` (Apache-2.0, the author's own; `POLY/Irreducibility/*.lean`, `POLY/IntegerPolynomial/*.lean`); `Suggested.lean` was not compared with those files.
- Not tested: Pólya–Szegő, the source with the largest share of the locators, was not read, nor were Schinzel, Mignotte–Ştefănescu, Lang or the English Prasolov; wording and contents were compared with the Russian third edition of Prasolov only.
