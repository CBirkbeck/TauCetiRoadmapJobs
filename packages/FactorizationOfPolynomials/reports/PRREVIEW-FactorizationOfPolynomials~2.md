# Review of FactorizationOfPolynomials (pull request #4773 at 382c2d7)

**Verdict:** accepted

**Summary.** Accepted: every statement, Check and worked example was recomputed at its degenerate cases and none was found false; the file elaborates at the pins with `sorry` as its only warning; the new supplier citation in 1.0 (PolynomialRemainderSequencesAndResultants 4.2) resolves at that roadmap's open head to the statement the README attributes to it, and the dependency check shows no upward or cyclic supply. The three small corrections of the previous review are repaired. There are no small corrections and two format notes, neither blocking. None of the five cited textbooks could be read legally, so no source locator was checked against its text; that, the scope and the relation to the author's own formalization are left to the human reviewers.

## N01 — The two definitions of 1.2 no longer carry the finiteness of `K`

Since Layers 1 and 3 moved to `[Finite K]` and `Nat.card K`, `Polynomial.distinctDegreeRemainder` and `Polynomial.distinctDegreeFactor` (`Suggested.lean`, lines 182 and 189) elaborate with `[Field K] [DecidableEq K]` only: their bodies mention `Nat.card K`, which needs no instance. Over an infinite field `Nat.card K = 0`, so the definitions are total there with `X ^ 0 ^ (i + 1) - X = 1 - X` in place of `X^(q^(i+1)) − X`. No statement is affected, since each of the four theorems about them carries `[Finite K]`. Would a clause in the two docstrings say that the definitions are meant for a finite `K` and take this value otherwise?

## N02 — `Suggested.lean` carries more than the headline statements

As at the previous head: its docstring names 14 headline theorems, and the file also admits 35 supporting statements, proves 7 API lemmas, derives 3 corollaries from admitted targets and ends with 14 `#check` lines. All are labelled and none closes with one tactic, so nothing misleads; the house form keeps supporting statements in the README only.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.0 squarefree part, `p`-th power part | all 5821 nonzero `f`: degree ≤ 8 over 𝔽₂, ≤ 6 over 𝔽₃, ≤ 4 over 𝔽₅; `f = 0`; `p = 0` | 0 failures of either identity; `0/0 = 0 = C 0 · ∏`; filter keeps all factors, `w = u/u = 1` | holds | none |
| 1.0 against its supplier | `X(X+1)³` over 𝔽₃; `X^p − t` over 𝔽_p(t) | `e g′ ≠ 0` only for `X`: `v = X` both ways; `g′ = 0`: supplier gives `v = 1`, perfectness excludes it here | the perfect-field case of the supplier's statement | none |
| 1.0 Check over 𝔽₂, `a b² c² d⁶ e⁸` | iterate the step | `v = a`, root `b c d³ e⁴`; then `b c d`, root `e²`; then `1`, root `e`; then `e`; 4 steps ≤ 1 + log₂ 49 | agrees | none |
| 1.1 gcd formula, roots | `P = 0`; `2X` over 𝔽₃ with `X²`; `X²` | `gcd 0 f` = normalize `f` = all factors; gcd `X`; `gcd(X, X²) = X ≠ X²` | holds; squarefree needed | none |
| 1.2 distinct-degree factorization | all monic squarefree `f`: 129 over 𝔽₂ (degree ≤ 7), 244 over 𝔽₃ (degree ≤ 5); `2X` over 𝔽₃ | every `gᵢ` equals the product of degree-`i` factors, `∏ gᵢ = f`, 0 failures; `f₁ = 2 ≠ 1` | holds for monic squarefree | none |
| 2.1 Berlekamp's identity | `X² + X`, `h = X`; `X²`, `h = 0`; `2X` over 𝔽₃ | `X(X+1)`; `X² · 1`; product `X ≠ 2X` | holds; monic needed | none |
| 2.2 structure, dimension | `f = 0`; unit `f`; `X²` over 𝔽₂ | fixed points are constants and `g^e ∣ 0` for all `e` forces `h` constant; zero ring, only `e = 0`; `{0, 1}`, dimension 1 | iff holds both ways; `f ≠ 0` needed for dimension | none |
| 2.3 rank of `Q − I` | all monic `f`: 126 over 𝔽₂ (degree 1–6), 120 over 𝔽₃ (degree 1–4); `f = 1` | rank + distinct factors = degree, 0 failures; empty matrix `0 + 0 = 0` | holds for every monic `f` | none |
| 2.4 separation by a basis | `X²(X+1)` over 𝔽₂; `2X² + 2X` over 𝔽₃; `f = 0` | `x⁴ = x²`, `x² ↦ (0, 1)`; `x ↦ (0, 2)`, all 9 residues fixed; no factors, vacuous | holds for all `f` | none |
| 3.1 dichotomy | `q = 3`, `g = X`; `q = 4`, `d = 2`, `e = 7` | `a = 1`: `g ∣ a − 1`, `a = 2`: `g ∣ a + 1`; `a⁷ = 1` only for `a = 1` since gcd(7, 15) = 1 | holds; odd `q` needed | none |
| 3.2 equidistribution, proper splittings | `q = 3`: `X(X+1)`, `X(X+1)(X+2)`, `(X²+1)(X²+X+2)`; `q = 5`, `r = 3`; `X(X²+1)`, exponent 4; `r = 0` | patterns 1 each of 4, 2 proper; 1 each of 8; 16 each of 64, `64 = 64`; 8 each, `192 = 192`; 8, 8, 0, 0 of 16; `1 · 1 = 1`, `0 = 0` | holds; equal degrees needed | none |
| 3.3 characteristic two | `q = 2`, `X(X+1)`, `m = 1`; `g = X³+X+1`, `m = 2`; `r = 0` | 4 residues, 4 patterns; `a + a² ∈ {0, 1}` for 2 of 8; `1 · 1 = q⁰` | holds; `q^d = 2^m` needed | none |
| 4.1 Hensel step | `X⁴ − 1`, `m = 5`; `2X² + 3X + 2`, `m = 2`; `f = 0`; `m = 0`, `1` | `r = −30`, `h′ ≡ X − 7`, `g′h′ = X⁴ − 50X² + 49`; `g′ = 2X+3`, `s′g′ + t′h′ − 1 = −(2X+2)²`; `g, h` constants, `h′ = 1` | holds with no condition on `lc(f)` | none |
| 4.2 existence | `p = 6`: `X² + 3X + 8`; `p = 0`, `1`; `k = 0`; `2X² + X`, `p = 2` | `(X+7)(X−4) = f − 36`; `f = g h` exact, trivial; `(2X+1) X` exact | holds for every natural `p` | none |
| 4.2 uniqueness, composite `p` | all classes with `deg g ≤ 1`, `deg h = 1`: `p = 4, 6, 9, 10` at `k = 2`, `p = 4` at `k = 3`; `X · X` modulo 2 | 2048, 15552, 354294, 400000, 131072 classes, at most 1 lift each; `(7, 32)` unique of 36; two lifts `(0,0)`, `(2,2)` when not coprime | holds without primality | none |
| 4.3 several factors | empty family; `2X + 2`, `p = 2`; rescaling to monic `F` | `f` constant; `2 − 4b ≢ 0 (4)`; `lc(f) F ≡ f`, `F ≡ ∏ uᵢ (p)`, the monic case of ComputationalNumberTheory 1.26 | holds | none |
| 4.4 transfer | `u = 3X² + X − 4`, `p = 3`, `l = 2`; `(X−1)(X−6)`, `p = 5` | `(3X+4)(6X+7) = 18X² + 45X + 28 ≡ 1 (9)`; remainder `5 ≢ 0 (25)` | holds; squarefree modulo `p` needed | none |
| 5.1 balanced residues, divisor bound | `M = 7, 2, 1, 0` | `bmod 5 7 = −2`, `bmod 10 7 = 3`; residues modulo 2 are `−1, 0`; `0`; identity | agrees with `Int.bmod` | none |
| 5.2 Zassenhaus recombination | `X² − 1`, `p = 3`; `X² + 2`, `p = 3`, `l = 1`; `f = ±1` | `2 · 4 · √2 ≈ 11.3`: 9 fails, 27 holds; residue `X² − 1 ≠ f`; index type empty, `S = ∅` | holds | none |
| 5.3 Swinnerton-Dyer | `k = 0, 1, 2`; modulo 2, 3 | `X`; `X² − 2`; `(x²+1)² − 12x² = X⁴ − 10X² + 1`; `(X+1)⁴`; `(X²+1)²`; first resultant argument of even degree, no sign | holds | none |
| 6.1 size reduction | `((1,0),(3/2,1))`; `(1,0),(1/2,1)` against `(1,0),(0,1)` | `μ₁₀ = 3/2`, after `b₁ − 2b₀`: `−1/2`; same Gram–Schmidt vectors, different `ℤ`-spans | holds | none |
| 6.2 exchange, potential | `((2,0),(1,1))`; `((2,0,0),(1,1,0),(0,0,1))`; dependent `((1,0),(2,0),(0,1))` | `4 → 2`, `1 < 2`; `16 → 8 < 12`; norms² `1,0,1 → 4,0,1`, both products 0; ratio `‖d‖²/‖c*ⱼ‖² < 3/4` | holds | none |
| 6.3 existence of reduced bases | `((2,0),(1,1))` against `((1,1),(1,−1))`; `n = 0, 1`; exchanged norm at `k` | Lovász `2 ≤ 1` fails; `3/2 ≤ 2` holds, same determinant 2; new `‖·‖ₖ ≤ ‖c*ⱼ‖ ≤ M`, stays in the finite set | holds | none |
| 7.1 resultant bound, common factors | `Res(2, 3X)`, `Res(X²+1, X)`, `Res(0, c)`; `f = g = m`; `m = 5`, `u = X − 2`; constant `g` | `4 = 4`, `1 < 2`, `1 = 1`; coprime, both constant; `50 ≥ 25`; `m = ±g` or hypotheses contradictory | holds; "not both constant" needed | none |
| 7.3 first vector | `u = X − 34967`, `m = 7⁶`; `m = 2`, `u = X`, `g = X² − 3X − 2`; `deg g = 0` | `34967² + 34967 + 1 ≡ 0 (7⁶)`, `1296 < 7¹²`; `(X, X², 2)` reduced (norms² 1, 1, 4), `2⁴ · 14⁴ ≥ 4`; lattice `ℤm`, `b₀ = ±g` | holds | none |
| 8.1 norm | `P = y² − 2`: `x − α`, `α`, `x² − 2`; `P = 1`; `P = y²` | `x² − 2`; `−2`; `(x² − 2)²`; empty resultant 1 = `g⁰`; `N(x − α) = x²` | holds for monic `P` | none |
| 8.2 norms of irreducibles | `f = x − α`; `x − 1`; `α(x − 1)` | `G = x² − 2`, `k = 1`; `G = x − 1`, `k = 2`; `−2(x−1)²`, associated to `(x−1)²` | holds up to a unit, as now stated | none |
| 8.3 shifts | `P = y² − 2`, `f = x² − 2`; 𝔽₃(t), `f = x² − α` | roots `(±1 ± s)√2`, repeats exactly at `s ∈ {−1, 0, 1}`; 4 mixed pairs, each linear in `s`: at most 4 bad `s` ≤ 8 | holds | none |
| 8.4 Trager | `x² − 2x − 1`, `s = 0, 1, 2`; constant `f` | `N = f²`; `(x² − 2x − 7)(x − 1)²`; `((x−1)² − 18)((x−1)² − 2)` squarefree; empty product, `f ~ 1` | holds | none |

- Downstream use: Zassenhaus recombination (5.2), 7 clauses: primitive `f` → Mathlib `IsPrimitive`; `p ∤ lc · disc` → Mathlib `Polynomial.discr`, Tau Ceti `Polynomial.separable_map_zmod_iff_not_dvd_discr`; bound → 5.1; lifted factors → 4.3; balanced residue → `balancedMod` (5.1); primitive part → Mathlib `primPart`; transfer to `p^l` → 4.4.
- Downstream use: first vector of a reduced basis (7.3), 5 clauses: factor lattice and its basis → 7.2; reduced basis of that lattice → 6.3 with `coeffVector`; short-vector inequality → GeometryOfNumbersAndQuadraticArithmetic 5.1.4; common factor → 7.1; hypothesis on `u` → 4.4.
- Downstream use: Trager's factorization (8.4), 4 clauses: `L = AdjoinRoot P` → Mathlib; norm → `adjoinRootNorm` (8.1), Tau Ceti `AdjoinRoot.norm_mk_eq_resultant`; powers of irreducibles → 8.2; squarefree norm after a shift → 8.3.
- Earlier remarks (the previous review had no finding): uniqueness in 4.2 now "for every natural number `p`", `hp` dropped: repaired; 4.3 now "one step from 1.26 by rescaling": repaired; overview now "up to a constant factor, a power of an irreducible polynomial": repaired; Layers 1 and 3 on `[Finite K]`, `Nat.card K`: repaired; the size of `Suggested.lean`: unchanged (N02).
- Source locators checked against the text: 0 (see Not verifiable).
- Library declarations opened at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): the 14 pinned by `#check`; Tau Ceti `frobeniusFixedSubalgebra` (declared under `[Fintype K]`, `FieldTheory/Finite/Frobenius.lean`), `IsCoprime.eq_zero_of_mul_add_mul_eq_zero` (any commutative ring, `RingTheory/Polynomial/DegreeLT.lean`), `Polynomial.separable_map_zmod_iff_not_dvd_discr`, `Polynomial.prod_supNorm_le_two_pow_mul_supNorm_prod`, `TauCeti.Multiquadratic.card_aut_adjoin_sqrt_primes`, `OrthonormalBasis.norm_det_le_prod_norm`, `AdjoinRoot.norm_mk_eq_resultant`; Mathlib `FiniteField.roots_X_pow_card_sub_X`, `FiniteField.frobeniusAlgHom`. No Berlekamp, distinct-degree, Hensel-factor, Swinnerton-Dyer, LLL or factor-lattice declaration at the pins.
- Cross-roadmap citations resolved: on main, ComputationalNumberTheory 0.15, 1.22–1.28, 1.26, 1.26a; GeometryOfNumbersAndQuadraticArithmetic 5.1.1–5.1.4 (its two definitions equal the local copies token for token); ClassicalArithmeticCompletion 3.15; EffectiveDiophantineMethods 1.2; FormalLaurentPuiseux 5.2; LatticePackingsAndPerfectForms 1.8; CharacterSumsOverFiniteFields 3.2; FiniteReductiveGroups 5.1; SieveMethodsAndPrimePatterns 0.10. At open heads, PolynomialRemainderSequencesAndResultants 3.1, 3.2, 4.1, 4.2 (its "Every field" item states the multiplicities in `gcd(f, f′)` and the quotient form with `e P′ ≠ 0`, as the supplier contract here says), 4.3, 7.1; PolynomialsOverFiniteFields 1.1, 2.1; HKZAndSlideReducedBases 2.1.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FactorizationOfPolynomials/Suggested.lean`: 49 `declaration uses sorry`, no other warning or error. Elaborated signatures of all 71 declarations compared with the README: `[PerfectField K]` and `[CharP K p]` present in both statements of 1.0; `[Finite K]` present in every theorem of Layers 1 and 3 and absent from the two definitions of 1.2 (N01); nothing else differs.
- One-tactic probe on a scratch copy (`rfl`, `simp`, `omega`, `tauto`, `infer_instance`): 0 of 49 admitted statements close (46 fail, 3 time out).
- Dependency check: `depcheck: 47 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder. Pull request text against the head: the counts (49 admitted of which 48 owned and 14 headline, 7 proved, 3 derived, 10 definitions, 2 local copies, 14 `#check`), the dependency on the open roadmap consumed in 1.0 and the supplier list agree with the files.

Overlap check: read PolynomialRemainderSequencesAndResultants, PolynomialsOverFiniteFields, HKZAndSlideReducedBases, PolynomialDecompositionAndRittTheory, GroebnerEliminationAndBezout (open) and ComputationalNumberTheory, GeometryOfNumbersAndQuadraticArithmetic (main). The squarefree part `f / gcd(f, f′)`: owner PolynomialRemainderSequencesAndResultants 4.2, over every field; 1.0 states its perfect-field case as consumed and owns the `p`-th power part and the reduction through `p`-th roots, which that roadmap's scope hands to 1.0; one direction of supply. Lifting of coprime monic factors modulo `p^k`: owner ComputationalNumberTheory 1.26; Layer 4 owns the non-monic and composite-modulus statements. `lllCoefficient`, `IsLLLReduced` and the short-vector inequality: owner GeometryOfNumbersAndQuadraticArithmetic 5.1; the existence of LLL-reduced bases is owned here. Nothing else shared; a search of all roadmaps on main and at open heads for Berlekamp's identity, distinct-degree factorization, the Swinnerton-Dyer polynomials, Hadamard's bound for the resultant and the norm method found no other owner.

Source independence: 0 passages compared with 0 of 5 sources (no text readable); largest share von zur Gathen–Gerhard, 37 of 51 citations in the layers; its contents compared at chapter level only, from the publisher's public page: Layers 1–3 fall in Ch. 14, Layers 4–5 in Ch. 15, Layers 6–7 in Ch. 16, Layer 8 in none, so not one to one; by the README's own page numbers the order inside the chapters differs (1.0 at pp. 394–426 before 1.1 at p. 380; Layer 2 at pp. 401–402 before Layer 3 at pp. 384–385; 5.3 at p. 441 after Layer 4 at pp. 445–451). Its section-level contents were not readable.

Research link: the layers state the correctness theorems of Berlekamp (1970), Cantor–Zassenhaus (1981), Lenstra–Lenstra–Lovász (1982) and Trager (1976), as the README's references give them; this rests on the README only.

## Not verifiable

- von zur Gathen–Gerhard, *Modern Computer Algebra*, 3rd ed. (sampled targets 1.0, 1.1, 2.3, 3.2, 4.1, 4.2, 5.3, 6.1, 6.3): not among the operator's local texts; the sources service found no legal copy (publisher page only).
- Lidl–Niederreiter, *Finite Fields*, 2nd ed. (sampled targets 2.1, 2.3, 2.4): same result.
- Winkler, *Polynomial Algorithms in Computer Algebra* (sampled targets 8.2, 8.3, 8.4): resolves only to a paywalled page.
- Pohst–Zassenhaus, *Algorithmic Algebraic Number Theory* (8.2, 8.4) and Mignotte–Ştefănescu (6.2): the sources service found no legal copy.
- 5.1 cites no source locator (Mathlib and Tau Ceti declarations only, opened at the pins). The README flags no locator as unverified.
- The description's sentence that every locator was read in the cited edition could not be confirmed.
- The comparison of statements with lean-POLY at commit `be3d095` in *Prior formalization*: that repository was not opened.

Automatic checks set aside as false positives: the rule that a finite field is given by `[Finite K]` and not `[Fintype K]` flagged Layer 2 of `Suggested.lean`; there the instance is forced, because Tau Ceti's `frobeniusFixedSubalgebra` is declared under `[Fintype K]` and 2.1 takes a product over the elements of `K`.

## Source issues

- none

## For the human reviewers

- **Not tested.** No source text was readable: the 51 source citations in the layers (37 into von zur Gathen–Gerhard) are unchecked against the books; wording was not compared, and the arrangement only against that book's chapter titles.
- **Scope.** All five located sources are textbooks; the theorems are those of papers from 1970–1982 (README, References). The subject is the mathematics behind factoring algorithms; the README excludes running times and executable procedures.
- **Licence.** *Prior formalization* says most statements are formalized, many in the same form, in lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, by the pull request's author) at commit `be3d095`; the repository was not opened here.
