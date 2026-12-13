# Review of FactorizationOfPolynomials (pull request #4773 at f06c113)

**Verdict:** accepted

**Summary.** Accepted: every statement of the eight layers was recomputed on degenerate and small instances and none failed, the file elaborates at the pins with `sorry` as its only warning, and every cited roadmap section and library declaration exists and says what is used. Three of the four open-access accounts were read at their locators (Shoup, Lenstra–Lenstra–Lovász, Klüners) and agree with the README, except for one page number. There are one small correction and one format note, neither blocking. The five textbooks and Winkler's lecture notes could not be read legally, so their locators, the comparison of wording with them and two licence questions are left to the human reviewers.

## C01 — Klüners's Theorem 1 is on page 3, not page 2

A reader who opens the survey at the page given finds the introduction and the start of §2, not the coefficient bound. In the author's version at the cited address the theorem of Landau and Mignotte (Theorem 1) stands on the page with running head "The van Hoeij Algorithm for Factoring Polynomials 3", after the example `x⁴ − 11` modulo `125` (Klüners, its text, line 83; the page break is at line 75). The README has "Klüners, Theorem 1, p. 2" in the divisor bound of 5.1 (line 663) and "the coefficient bound (Theorem 1, p. 2)" in *References* (line 1432); the description's list of open-access accounts repeats it. Write `p. 3` in the three places. The other two locators into this text are right as they stand: §2 runs over pp. 2–3, and the polynomials of degree `2^ℓ` are on p. 3.

## N01 — `Suggested.lean` carries more than the headline statements

Its docstring names 14 headline theorems; the file also admits 35 supporting statements, proves 7 API lemmas, derives 3 corollaries from admitted targets and has 17 `#check` lines. All are labelled as what they are and nothing misleads; the house form keeps supporting statements in the README only.

## Previous findings

- The previous review, of `9044e70`, had no finding.
- Its format note on the size of `Suggested.lean`: not changed; written again as N01 (the 14 closing `#check` lines are now 17, placed at the head of the layer sections).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.0 squarefree part (sampled) | `f = 0`; `f = 3` over `𝔽_5`; `𝔽_3`, `X(X+1)³`; `p = 0` | `0/0 = 0 = C 0 · …`; `u = 1`, `v = 3`; `f′ = (X+1)³ = u`, `v = X`; `0 ∣ e` never, `v = lc · rad f` | true | none |
| 1.0 `p`-th power part (headline) | `𝔽_3`, `2X²(X+1)³(X+2)⁴`; `n = 0`; `𝔽_2`, `a b² c² d⁶ e⁸` | `v = 2X(X+2)`, `gcd(u, v⁹)` drops `X`, `(X+2)³`, `w = (X+1)³`; `1/1 = 1`; steps give `bcd`, `1`, `e` | true | none |
| 1.2 distinct-degree factors (headline) | `q = 2`, `X⁴ + X`; `f = X²`; `i = 0` | `g₁ = X² + X`, `g₂ = X² + X + 1`, `f₂ = 1`; `g₂ = X` (hypothesis needed); `g₀ = f` (excluded) | true | none |
| 2.1 Berlekamp's identity (headline) | `𝔽_2`, `X²`, `h = 0`; `𝔽_3`, `2X`, `h = 0` | gcds `X²`, `1`, product `f`; gcds `X, 1, 1`, product `X ≠ 2X` (monic needed) | true | none |
| 2.2 dimension (headline) | `𝔽_2`: `X² + X`, `X² + X + 1`, `X²`; unit `f`; `f = 0` | fixed residues 4, 2, 2: dimensions 2, 1, 1; zero ring, 0 = 0; `𝔽_q`, dimension 1 vs 0 factors (excluded) | true | none |
| 2.3 Petr–Berlekamp matrix (sampled) | `𝔽_2`: `X² + X + 1`, `X² + X`, `X²`, `1` | `Q − I` has column `(1,0)` for `x`, rank 1 = 2 − 1; `Q = I`, 0 = 2 − 2; `diag(0, −1)`, 1 = 2 − 1; empty, 0 | rank + count = degree in each | none |
| 3.1 sign of a residue (sampled) | `q = 3`, `g = X`; `q = 4`, `d = 2` | `a = 1`: `a − 1`; `a = 2`: `a + 1`; `e = 7`, `a⁷ = 1` only for `a = 1` of 15 units | true; oddness needed | none |
| 3.2 proper splittings (headline) | `q = 3`, `X(X+1)`; `r = 0`; `r = 1`; `X(X²+1)`, exponent 4 | 4 coprime residues, 2 proper: `2 · 2 = 1 · 4`; `0 · 1 = 0 · 1`; `0 = 0`; patterns 8, 8, 0, 0 (equal degrees needed) | true | none |
| 3.3 characteristic two (sampled) | `q = 2`, `X(X+1)`, `m = 1`; `g = X³ + X + 1`, `m = 2`; `f = 1` | 4 residues, 4 patterns, `1 · 4 = 2²`; `a + a² ∈ {0,1}` for 2 of 8; `1 · 1 = q⁰` | true; `m` must match | none |
| 4.1 Hensel step (sampled, headline) | `2X² + 3X + 2`, `m = 2`, `g = 2X + 1`, `h = X`; `X⁴ − 1`, `m = 5`; zero ring; `f = 0` | `q = r = 2`, `g* = 6X + 3`, `g′ = 2X + 3`, `h′ = X + 2`, `b = 2X + 2`, `s′ = 3`, `t′ = −4X − 6`, `−b² ≡ 0 (4)`; `7⁴ = 2401 ≡ 1 (25)`; route identity `g*h′ ≡ gh + e(sg + th)` checked | true over any commutative ring | none |
| 4.2 Hensel over `ℤ` (sampled, headline) | `p = 6`, `X² + 3X + 8`; `p = 0`; `p = 1`; `k = 0`; `X²` mod 4 | `(X+7)(X−4) = X² + 3X − 28 ≡ f (36)`; `(7, 32)`: `39 ≡ 3`, `224 ≡ 8 (36)`; `f = gh`; trivial; two lifts when not coprime; uniqueness step `B = h(tB − sA)` forces `B = 0` over any ring | true for every natural `p` | none |
| 4.4 transfer (sampled) | `X² − 1`, `g = X − 1`, `p = 3`, `l = 2`, `u = 3X² + X − 4`; `(X−1)(X−6)`, `p = 5`; `l = 0` | `(3X+4)(6X+7) = 18X² + 45X + 28 ≡ 1 (9)`; `X − 1 ≢ (X − 6)w (25)`; trivial | true; squarefree needed | none |
| 5.1 divisor bound (touched by C01) | Klüners's `x⁴ − 11` | his bound `C(m,i)‖f‖₂` gives 33 there; README's `2^(deg f)‖f‖₂` is weaker and follows | true | page number |
| 5.2 recombination (sampled, headline) | `X² − 1`, `p = 3`, `l = 3`; `X² + 2`, `p = 3`, `l = 1`; `f = ±1` | `2·4·√2 ≈ 11.3 < 27`, four subsets give four divisors; `2·4·√5 > 3`, `bmod(−1, 3) = −1`, candidates miss `f`; empty family, `S = ∅` | true; bound needed | none |
| 5.3 Swinnerton-Dyer (sampled, 2 headlines) | `k = 0, 1, 2`; mod 2, mod 3 | `X`; `X² − 2`; `(X² + 1)² − 12X² = X⁴ − 10X² + 1`; `(X+1)⁴`; `(X² + 1)²`; `2^(0−1) = 1` in `ℕ` | true | none |
| 6.2 potential (sampled, headline) | `((2,0),(1,1))`; `n = 3` with `(0,0,1)`; dependent `((1,0),(2,0),(0,1))`; `n ≤ 1` | `μ = 1/2`, `1 < 2`, `4 → 2`; `16 → 8 < 12`; ratio in general `‖d‖²/‖c*ⱼ‖² < 3/4`; products `0 = 0`; potential 1 | true | none |
| 6.3 existence (sampled, headline) | `((2,0),(1,1))` and `((1,1),(1,−1))`; `n = 0, 1` | same lattice `x + y` even; `μ = 0`, `(3/4)·2 ≤ 2`; exchanged norm at `j+1` is `≤ ‖b*ⱼ‖ ≤ M`, so the minimality route stays in its finite set | true | none |
| 7.2 factor lattice (sampled) | `u = X − 34967`, `m = 7⁶`; `u = X − 2`, `m = 5`; `u = 1`; `j = 0` | `34967² + 34967 + 1 = 1222726057 = 117649 · 10393`; `2² + 1 = 5`, `2² + 2 = 6`; all of degree `< j`; zero module | true | none |
| 7.3 first vector (headline) | `m = 2`, `u = X`, `g = X² − 3X − 2`; constant `g = ±m`, `j = 1`; `m = 0` | disc 17, basis `(X, X², 2)` orthogonal and reduced, `2⁴·14⁴ ≥ 4`, `g ∤ X`; lattice `mℤ`, `b₀ = ±m`; bound `< 0` impossible; exponent: `‖g‖^(2(j−1)) · (2^(j−1)‖g‖²)^(deg g)` | true | none |
| 8.1 norm (sampled) | `P = y² − 2`: `x − α`, `α`, `x² − 2`; `P = 1`; `P = y² − t` over `𝔽_2(t)` | `x² − 2`; `−2`; `(x² − 2)²`; empty resultant `1 = g⁰`; `x² − t` | true | none |
| 8.2 norms of irreducibles (sampled) | `x − α`, `x − 1`; `P = y²` | `G = x² − 2`, `k = 1`; `G = x − 1`, `k = 2`; `x² = (x − α)(x + α)` | true | none |
| 8.3 shifts (sampled) | `P = y² − 2`, `f = x² − 2`; `f = x²` | roots `√2(±1 ± s)`, coincidences exactly at `s ∈ {−1, 0, 1}`; `s = 2`: `(x² − 18)(x² − 2)`; square for every `s` | true; separability needed | none |
| 8.4 Trager (headline) | `x² − 2x − 1`, `s = 0, 1, 2`; unit `f` | `f²`; `(x² − 2x − 7)(x − 1)²`; `((x−1)² − 18)((x−1)² − 2)` squarefree; empty product | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.0 | PolynomialRemainderSequencesAndResultants 4.2 | yes, on main | yes: multiplicity `e − 1` or `e` in `gcd(f, f′)` and the quotient form, over every field, `f ≠ 0` | that section names 1.0 as its perfect-field case |
| Layer 6, 7.3 | GeometryOfNumbersAndQuadraticArithmetic 5.1.1, 5.1.2, 5.1.4 | yes, on main | yes: `μᵢⱼ`, reduced families at `3/4`, `‖b₀‖² ≤ 2^(n−1)‖x‖²` | consumed through the Tau Ceti declarations, opened at the pin |
| 4.2, 4.3 | ComputationalNumberTheory 1.26, 1.26a | yes, on main | yes: monic `f`, prime `p`, `k ≥ 1`, one monic pair over `ZMod (p^k)`, finite families | named as the monic case, not consumed |
| 6.3 | LatticePackingsAndPerfectForms 1.8 | yes, on main | yes: Hermite's inequality for real forms | for an extension the route does not rely on |
| Scope | FormalLaurentPuiseux 5.2; ClassicalArithmeticCompletion 3.15; EffectiveDiophantineMethods 1.2; CharacterSumsOverFiniteFields 3.2; FiniteReductiveGroups 5.1; SieveMethodsAndPrimePatterns 0.10; PolynomialsOverFiniteFields 1.1, 2.1; HKZAndSlideReducedBases 2.1 (open) | yes, each | yes, as borders | none is used |

- Downstream use: the number of irreducible factors from linear algebra (2.2, 2.3), 5 clauses: finite field → `[Fintype K]`; quotient → Mathlib `AdjoinRoot f`; fixed subalgebra → Tau Ceti `frobeniusFixedSubalgebra`; matrix → `berlekampMatrix` (2.3); count → `normalizedFactors`.
- Downstream use: every integer divisor from the factors modulo `p^l` (5.2), 6 clauses: primitive `f` → Mathlib; `p ∤ lc·disc` → Mathlib `discr`, Tau Ceti separability criterion; bound → 5.1; lifted factors → 4.3; transfer → 4.4; balanced residue → `balancedMod` (5.1).
- Downstream use: the irreducible factor as the first vector of a reduced basis (7.3), 5 clauses: lattice → `factorLattice` with its basis (7.2); reduced → Tau Ceti `IsLLLReduced`; existence → 6.3; short vector → Tau Ceti inequality; common factor → 7.1.
- Source locators checked against the text: 19 (Shoup 9, Lenstra–Lenstra–Lovász 7, Klüners 3); 18 agree, 1 page number is off (C01).
- Library declarations opened at the pin: 34 (15 Mathlib, 19 Tau Ceti), each in the file the README names; the statements of `IsLLLReduced`, `lllCoefficient`, `frobeniusFixedSubalgebra`, `IsCoprime.eq_zero_of_mul_add_mul_eq_zero`, `AdjoinRoot.norm_mk_eq_resultant`, `Matrix.one_le_det_of_map_eq_gram` and the short-vector inequality were read and agree with the supplier contracts.
- Cross-roadmap citations resolved: 13 roadmaps, 22 section ids, all present on main (one at an open head) with the content named.
- Elaboration: `lake env lean` on `TauCetiRoadmap/FactorizationOfPolynomials/Suggested.lean`: 49 `declaration uses sorry`, no other warning or error; no `set_option`, no sorry'd data; 69 declarations (49 admitted, 7 proved, 3 derived, 10 definitions), as the description counts them; their 69 elaborated types were compared with the README, and only the two definitions of 1.2 lack `[Finite K]`, which the README and their docstrings state.
- One-tactic probe on a copy of the file: with each `sorry` replaced by `first | (simp; done) | rfl | sorry`, all 49 admitted statements still use `sorry`; a second run adding `exact?` closed none of the Layer 6–8 statements whose result was kept (8 ran out of heartbeats).
- Dependency check: `depcheck: 29 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file changed outside the roadmap folder.
- Duplication by object: no declaration on Berlekamp's method, distinct-degree factors, Swinnerton-Dyer polynomials, size reduction, the exchange step or existence of reduced bases at the pinned Mathlib and Tau Ceti; no other roadmap, open or on main, states these targets.

Overlap check: read PolynomialsOverFiniteFields, PolynomialRemainderSequencesAndResultants, PolynomialDecompositionAndRittTheory (main), HKZAndSlideReducedBases, FactorizationStatisticsOfRandomPolynomials, GroebnerEliminationAndBezout (open), and ComputationalNumberTheory, GeometryOfNumbersAndQuadraticArithmetic (main). Shared objects: the squarefree part `f / gcd(f, f′)`, owner PolynomialRemainderSequencesAndResultants 4.2 (1.0 states its perfect-field case, as that section says); lifting of coprime monic factors modulo `p^k`, owner ComputationalNumberTheory 1.26; LLL-reduced families and the short-vector inequality, owner GeometryOfNumbersAndQuadraticArithmetic 5.1.

Source independence: 18 passages compared with 3 sources (Shoup, Lenstra–Lenstra–Lovász, Klüners), none shared; largest share von zur Gathen–Gerhard, 37 of 82 locators in the layers, text not readable; contents compared only through the README's own locators into it (Layer 1: §14.6 then §14.2; Layer 2: §14.8; Layer 3: §14.3; Layer 4: §§15.4–15.5; Layer 5: §15.6 then §15.3; Layers 6–7: Chapter 16; Layer 8: not in the book): not in the book's order, independent as far as this shows.

Research link: the layers state the correctness theorems of Berlekamp (1970), Cantor–Zassenhaus (1981), Lenstra–Lenstra–Lovász (1982) and Trager (1976), the classical base that van Hoeij's algorithm (Klüners's survey) builds on; rests on the README's references and on the Lenstra–Lenstra–Lovász and Klüners texts read.

## Not verifiable

- von zur Gathen–Gerhard, *Modern Computer Algebra*, 3rd ed.: no legal copy readable; its 37 locators in the layers, among them all those of 4.1 and 4.2, are unchecked.
- Lidl–Niederreiter, Winkler's book, Pohst–Zassenhaus, Mignotte–Ştefănescu: no legal copy readable; the book locators of 2.3 and 8.1–8.3 are unchecked.
- Winkler's lecture notes, chapter 5 (11 locators, in 2.1–2.4, 4.3, 5.2, 8.1–8.4): the address is a course page whose host is in no licence class and which names no author, so the text was not fetched.
- The description's comparison with lean-POLY at commit `be3d095`: the repository was not opened.

Automatic checks set aside as false positives: the rule that a finite field is given by `[Finite K]` and not `[Fintype K]` flagged Layer 2 of `Suggested.lean`; there the instance is forced, because Tau Ceti's `frobeniusFixedSubalgebra` is declared under `[Fintype K]` and 2.1 takes a product over the elements of `K`.

## Source issues

- **Misprint** in Klüners, *The van Hoeij algorithm for factoring polynomials* (author's version) at §2, p. 3: the source says a polynomial of degree `n = 2^ℓ` has Galois group the elementary abelian group with exponent `n`; it should be exponent `ℓ`, a group of order `n`; affects nothing.

## For the human reviewers

- **Not tested.** von zur Gathen–Gerhard has 37 of the 82 source locators in the layers and could not be read: wording and arrangement were not compared with it, beyond the order of the README's own locators.
- **Licence.** Winkler's lecture notes are cited at a course page of RISC Linz (README, *References*); the host could not be classified and the address names no author.
- **Licence.** *Prior formalization* says most statements are formalized, many in the same form, in lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, by the pull request's author); the repository was not opened here.
- **Scope.** The five located sources are textbooks and the theorems are those of papers from 1970–1982 (README, *References*); running times and executable procedures are excluded.
