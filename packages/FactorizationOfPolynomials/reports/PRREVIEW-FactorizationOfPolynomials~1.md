# Review of FactorizationOfPolynomials (pull request #4773 at f289eb0)

**Verdict:** accepted

**Summary.** Accepted: every statement, Check and worked example was recomputed at its degenerate cases and none was found false, the file elaborates at the pins with `sorry` as its only warning, and the dependency check shows no upward or cyclic supply. There are three small corrections (an unused primality hypothesis in the uniqueness of 4.2, the relation of 4.3 to ComputationalNumberTheory 1.26, and one sentence of the overview that holds only up to a unit) and two format notes, none blocking. None of the five cited textbooks could be read legally, so no source locator was checked against its text; that and the scope are left to the human reviewers.

## C01 — The uniqueness of Hensel lifts in 4.2 holds for every natural number `p`, so its primality hypothesis is not needed

The overview says the lift exists for any modulus "and uniquely when `p` is prime", and `Polynomial.hensel_lift_int_unique` carries `hp : p.Prime` (4.2, README line 490; `Suggested.lean` line 373). A reader concludes that uniqueness fails or is unknown for composite moduli, while the existence statement beside it is deliberately stated for all `p`.

The README's own route proves the general case: with `g₁ − g₂ = p^j A`, `h₁ − h₂ = p^j B`, `deg B < deg h`, one gets `h A + g B ≡ 0` modulo `p`, and Tau Ceti's `IsCoprime.eq_zero_of_mul_add_mul_eq_zero` (`TauCeti/RingTheory/Polynomial/DegreeLT.lean`) is stated over an arbitrary commutative ring for a monic `g` coprime to `h`, so it applies in `(ZMod p)[X]` for any `p`; `p = 0` and `p = 1` are trivial. I also enumerated all lifts with `deg g ≤ 1`, `deg h = 1`: for `p = 6`, `k = 2` each of the 15552 classes (product modulo 36, reductions modulo 6, coprime modulo 6) has exactly one lift, and likewise for `p = 4`, `k = 2`. The smallest change: drop `hp` and "for `p` prime" in the uniqueness statement, or say in one clause why the prime case alone is stated.

## C02 — 4.3 follows from [ComputationalNumberTheory] 1.26 by rescaling with the inverse of `lc(f)` modulo `p^k`, which the text does not say

4.3 says of 1.26 that "It is not used here; 4.3 adds the leading coefficient `lc(f)` prime to `p`" (README line 543), and the Layer 4 dependencies say no roadmap is consumed. An implementer cannot tell from this that the added content is a unit rescaling: since `p ∤ lc(f)` and `deg f = ∑ deg uᵢ`, a monic `F ∈ ℤ[X]` with `lc(f) F ≡ f` modulo `p^k` exists, `F ≡ ∏ uᵢ` modulo `p`, and the pairwise lifting theorem of 1.26 (main, section 1.26: "the pairwise lifting theorem for a finite pairwise coprime monic factorization") applied to `F` gives the `vᵢ`. The README's own Check "One factor: `v = f / lc(f)` modulo `p^k`" is this step.

4.3 is still a legitimate target with its own route through 4.2. The smallest change is a sentence in 4.3 saying that it is also one step from 1.26 by this rescaling, so that the two roadmaps' implementers know one proof serves both.

## C03 — The overview's sentence on norms of irreducible polynomials holds only up to a unit

The overview says "the norm of an irreducible polynomial is a power of an irreducible polynomial over `K`" (README line 48), and the route of 8.4 repeats it. Read literally it fails for a non-monic `f`: with `P = y² − 2` over `ℚ` and `f = α (x − 1)`, multiplicativity and the README's Check `N(α) = −2` give `N(f) = −2 (x − 1)²`, which is not `G^k` for any irreducible `G ∈ ℚ[x]` (`k = 2` would need `√−2`). The statement of 8.2 is correct ("`N(f)` associated to `G^k`"); adding "up to a constant factor" in the overview makes the two agree.

## N01 — `[Fintype K]` in Layers 1 and 3 where the Mathlib criterion they rest on uses `[Finite k]` and `Nat.card`

`Irreducible.natDegree_dvd_iff_dvd_X_pow_card_pow_sub_X` is stated with `[Finite k]` and `Nat.card k`, so every use in Layers 1 and 3 converts `Fintype.card K`. In Layer 2 the instance is forced by Tau Ceti's `frobeniusFixedSubalgebra`, which itself takes `[Fintype K]`; there nothing can change. Would `[Finite K]` with `Nat.card K` serve in Layers 1 and 3 (`Suggested.lean` lines 158 and 286)?

## N02 — `Suggested.lean` carries more than the headline statements

Its docstring names 14 headline theorems; the file also admits 35 supporting statements, proves 7 API lemmas, derives 3 corollaries from admitted targets and ends with 14 `#check` lines. All are labelled, and none closes with one tactic (below), so nothing is misleading; the house form keeps supporting statements in the README only.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.0 squarefree part and `p`-th power part | `X(X+1)³`/𝔽₃; `f=0`; `f=3`/𝔽₅; `p=0`; `X^p−t`/𝔽_p(t) | `u=(X+1)³, v=X, w=u`; `0/0=0` both sides; `u=1,v=3,w=1`; filter keeps all, `w=1`; `v=1≠f` | holds; perfectness needed | none |
| 1.0 Check over 𝔽₂, `a b² c² d⁶ e⁸` | iterate the step | `v=a`, root `b c d³ e⁴`; then `b c d`, root `e²`; then `1`, root `e`; then `e` | agrees | none |
| 1.1 gcd formula, roots | `P=0`; `i=0`; `2X`/𝔽₃ with `X²`; `X²` | `gcd 0 f` = normalize `f` = all factors; gcd `X`; `gcd(X,X²)=X≠X²` | holds; squarefree needed | none |
| 1.2 distinct-degree factorization | `X⁴+X`/𝔽₂; `f=1`; `X²`; `2X`/𝔽₃ | `g₁=X²+X, g₂=X²+X+1, f₂=1`; empty product 1; `g₂=X` wrong; `f₁=2` | holds for monic squarefree | none |
| 2.1 Berlekamp identity | `X²+X`, `h=X`; `X²`, `h=0`; `2X`/𝔽₃, `h=0` | `X(X+1)`; `X²·1`; product `X≠2X` | holds; monic needed | none |
| 2.2 structure and dimension | `f=0`; unit `f`; `X²`/𝔽₂; `e=0` | fixed = constants, RHS forces `h` constant; zero ring, RHS trivial; `{0,1}`, dim 1; `g⁰∣f` clause trivial | iff holds both ways; `f≠0` needed for dimension | none |
| 2.3 rank of `Q−I` | `X²+X+1`, `X²+X`, `X²`/𝔽₂; `f=1` | ranks 1, 0, 1 with 1, 2, 1 factors, sum 2; empty matrix `0+0=0` | holds for monic `f` | none |
| 2.4 separation by a basis | `X²(X+1)`/𝔽₂; `2X²+2X`/𝔽₃; `f=0` | `x⁴=x²`, `x²↦(0,1)`; `x↦(0,2)`; no factors, vacuous | holds for all `f` | none |
| 3.1 dichotomy | `q=3,g=X`; `q=4,d=2,e=7` | `a=1`: `g∣a−1`, `a=2`: `g∣a+1`; `a⁷=1` only for `a=1` (gcd(7,15)=1) | holds; odd `q` needed | none |
| 3.2 equidistribution, proper splittings | `r=0`; `r=1`; `q=3,f=X(X+1)`; `f=X(X²+1)`, exponent 4 | `1·1=1`, `0·1=0·1`; `0=0`; 4 residues, 1 per pattern, 2 proper; patterns 8, 8, 0, 0 of 16 | holds; equal degrees needed | none |
| 3.3 characteristic two | `q=2,f=X(X+1),m=1`; `g=X³+X+1,m=2`; `r=0` | 4 residues ↔ 4 patterns; `a+a²∈{0,1}` for 2 of 8; `1·1=q⁰` | holds; `q^d=2^m` needed | none |
| 4.1 Hensel step | `X⁴−1, m=5`; `2X²+3X+2, m=2`; `f=0`; `m=0` | `r=−30`, `h'=X−32≡X−7`, `7⁴=2401≡1 (25)`, `182²≡−1 (625)`; `g'=2X+3,h'=X+2,s'=3,t'=−4X−6`, `s'g'+t'h'−1=−b²` | holds without condition on `lc(f)` | none |
| 4.2 existence and uniqueness | `p=6`: `X²+3X+8`; `p=0,1`; `k=0`; `p∣lc`: `2X²+X`; composite uniqueness by enumeration | `(X+7)(X−4)=f−36`; trivial; `(2X+1)X` exact; one lift per class for `p=6` and `p=4`, `k=2` | holds; uniqueness also for composite `p` | C01 |
| 4.3 several factors | empty family; `2X+2`, `p=2`; rescaling to monic `F` | `f` constant; `2−4b≢0 (4)`; `F≡∏uᵢ (p)` reduces to 1.26 | holds | C02 |
| 4.4 transfer | `u=3X²+X−4`, `p=3,l=2`; `(X−1)(X−6)`, `p=5` | `(3X+4)(6X+7)=18X²+45X+28≡1 (9)`; `g(6)=5≢0 (25)` | holds; squarefree mod `p` needed | none |
| 5.1 balanced residues, divisor bound | `M=7,2,1,0` | `bmod 5 7=−2`, `bmod 10 7=3`; residues mod 2 are `−1,0`; `0`; identity | agrees with `Int.bmod` | none |
| 5.2 Zassenhaus recombination | `X²−1,p=3`; `X²+2,p=3,l=1`; `l=0`; `f=±1` | `2·4·√2≈11.3`: `l=2` fails (9), `l=3` ok (27); residues `X²−1≠f`; bound `<1` impossible; `S=∅` | holds | none |
| 5.3 Swinnerton-Dyer | `k=0,1,2`; mod 2, mod 3 | `X`; `X²−2`; `(x²+1)²−12x²=X⁴−10X²+1`; `(X+1)⁴`; `(X²+1)²` | holds; `2^(0−1)=1` in ℕ matches `S₀` | none |
| 6.2 exchange step, potential | `((2,0),(1,1))`; `n=3` example; dependent `((1,0),(2,0),(0,1))`; `n≤1` | `4→2`, `1<2`; `16→8<12`; norms² `1,0,1→4,0,1`, products 0; potential 1 | holds; ratio `‖d‖²/‖c*ⱼ‖²<3/4` | none |
| 6.3 existence of reduced bases | `((2,0),(1,1))` vs `((1,1),(1,−1))`; `n=0,1`; route's exchanged `‖d_k‖` | Lovász `2≤1` fails; `3/2≤2` holds, same lattice; `‖d_k‖≤‖c*ⱼ‖≤M` keeps the member in the finite set | holds | none |
| 7.1 resultant bound, common factors | `Res(2,3X)`, `Res(X,1)`, `Res(X²+1,X)`, `Res(0,c)`; `f=g=m`; `m=5,u=X−2`; constant `g` | `2²=4`, `1=1`, `1<2`, `1=1`; coprime, both constant; `50≥25`; `m=±g` or impossible | holds; "not both constant" needed | none |
| 7.2–7.3 factor lattice, first vector | `u=X−34967,m=7⁶`; `m=2,u=X,g=X²−3X−2`; `deg g=0` | `34967²+34967+1≡0 (7⁶)`; exact LLL gives first vector `(1,1,1)`; `(X,X²,2)` reduced, `2⁴·14⁴≥4`; lattice `ℤm`, `b₀=±g` | holds | none |
| 8.1 norm | `P=y²−2`: `x−α`, `α`, `x²−2`; `P=y²−1`; `P=1` | `x²−2`; `−2`; `(x²−2)²`; `(x−1)(x+1)`; empty resultant 1, `g⁰=1` | holds for monic `P` | none |
| 8.2 powers of irreducibles | `f=x−1`; `f=α(x−1)` | `G=x−1,k=2`; `N=−2(x−1)²`, associated to `(x−1)²` only | 8.2 holds; overview loose | C03 |
| 8.3 shifts | `P=y²−2,f=x²−2`; `𝔽₃(t)` example | roots `(±1±s)√2`, repeats exactly at `s∈{−1,0,1}`; 4 mixed pairs, degree `2·4=8` in `s` | holds | none |
| 8.4 Trager | `x²−2x−1`, `s=0,1,2`; constant `f` | `N=f²`; `(x²−2x−7)(x−1)²`; `((x−1)²−18)((x−1)²−2)` squarefree; empty product, `f~1` | holds | none |

- Downstream use: Zassenhaus recombination (5.2), 7 clauses: primitive `f` → Mathlib `IsPrimitive`; `p ∤ lc·disc` → Mathlib `Polynomial.discr`, Tau Ceti `Polynomial.separable_map_zmod_iff_not_dvd_discr`; bound → 5.1; lifted factors → 4.3; balanced residue → `balancedMod` (5.1); primitive part → Mathlib `primPart`; transfer to `p^l` → 4.4.
- Downstream use: first vector of a reduced basis (7.3), 5 clauses: factor lattice and its basis → 7.2; reduced basis of that lattice → 6.3 with `coeffVector`; short-vector inequality → GeometryOfNumbersAndQuadraticArithmetic 5.1.4; common factor → 7.1; hypothesis on `u` → 4.4.
- Downstream use: Trager's factorization (8.4), 4 clauses: `L = AdjoinRoot P` → Mathlib; norm → `adjoinRootNorm` (8.1), Tau Ceti `AdjoinRoot.norm_mk_eq_resultant`; powers of irreducibles → 8.2; squarefree norm after a shift → 8.3.
- Source locators checked against the text: 0 of 54 (see Not verifiable).
- Library declarations opened at the pins (Mathlib `1b1ccf4`, Tau Ceti `2fd255d`): the 14 pinned by `#check`, and in Tau Ceti `frobeniusFixedSubalgebra` and its membership lemma (`FieldTheory/Finite/Frobenius.lean`), `IsCoprime.eq_zero_of_mul_add_mul_eq_zero` and `IsCoprime.exists_mem_degreeLT_mul_add_mul_eq` (`RingTheory/Polynomial/DegreeLT.lean`), `Polynomial.separable_map_zmod_iff_not_dvd_discr`, `Polynomial.prod_supNorm_le_two_pow_mul_supNorm_prod`, `TauCeti.Multiquadratic.card_aut_adjoin_sqrt_primes`, `OrthonormalBasis.norm_det_le_prod_norm`, `AdjoinRoot.norm_mk_eq_resultant`: all present with the stated form. No Berlekamp, Hensel-factor, Swinnerton-Dyer or LLL declaration at the pins.
- Cross-roadmap citations resolved: 12 on main (ComputationalNumberTheory 0.15, 1.22–1.28, 1.26, 1.26a; GeometryOfNumbersAndQuadraticArithmetic 5.1.1–5.1.4, whose two definitions match the local copies token for token; ClassicalArithmeticCompletion 3.15; EffectiveDiophantineMethods 1.2; FormalLaurentPuiseux 5.2; LatticePackingsAndPerfectForms 1.8; CharacterSumsOverFiniteFields 3.2; FiniteReductiveGroups 5.1; SieveMethodsAndPrimePatterns 0.10) and 8 at open heads (PolynomialRemainderSequencesAndResultants 3.1, 3.2, 4.1, 4.2, 4.3, 7.1; PolynomialsOverFiniteFields 1.1, 2.1; HKZAndSlideReducedBases 2.1).
- Elaboration: `lake env lean` on `TauCetiRoadmap/FactorizationOfPolynomials/Suggested.lean`: 49 `declaration uses sorry`, no other warning or error. Elaborated signatures of all 71 declarations compared with the README: no lost binder (`[PerfectField K]`, `[CharP K p]` present in both targets of 1.0).
- One-tactic probe on a scratch copy (`rfl`, `simp`, `omega`, `tauto`, `infer_instance`): 0 of 49 admitted statements close (46 fail, 3 time out).
- Dependency check: `depcheck: 45 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Pull request text against the head: the counts (49 admitted, 14 headline, 7 proved, 3 derived, 10 definitions, 2 local copies, 14 `#check`), the pins and the supplier list agree with the files.
- Overlap check: read PolynomialRemainderSequencesAndResultants, PolynomialsOverFiniteFields, HKZAndSlideReducedBases (open) and ComputationalNumberTheory, GeometryOfNumbersAndQuadraticArithmetic (main). Squarefree part `f / gcd(f, f′)`: PolynomialRemainderSequencesAndResultants 4.2 owns characteristic `0` and `deg f < p` over any field, this roadmap the perfect-field statement with multiplicities divisible by `p`; the common case is disclosed in 1.0 and neither contains the other. Lifting of coprime factors modulo `p^k`: ComputationalNumberTheory 1.26 owns the monic case, this roadmap the non-monic one (C02). `lllCoefficient`, `IsLLLReduced`: GeometryOfNumbersAndQuadraticArithmetic 5.1, copied locally under this roadmap's namespace; existence of LLL-reduced bases is owned here (main's Layer 5 excludes the reduction algorithm). Nothing else shared.

Source independence: 0 passages compared with 0 of 5 sources (no text readable); largest share von zur Gathen–Gerhard, 40 of 54 locators; its contents were not read. From the README's own page numbers the layers do not run in that book's order (1.0 cites pp. 394–426 before 1.1 at p. 380; Layer 2 at pp. 401–402 precedes Layer 3 at pp. 384–385; 5.3 at p. 441 follows Layer 4 at pp. 445–451), and Layer 8 rests on two other books.

Research link: the layers state the correctness theorems of Berlekamp (1970), Cantor–Zassenhaus (1981), Lenstra–Lenstra–Lovász (1982) and Trager (1976), as the README's references give them; this rests on the README only.

## Not verifiable

- von zur Gathen–Gerhard, *Modern Computer Algebra*, 3rd ed. (all sampled targets in 1.0, 1.2, 2.2, 2.3, 3.2, 3.3, 4.2, 5.2, 5.3, 6.2, 6.3, 7.1, 7.3): not among the operator's local texts; the sources service found no legal copy (publisher page only).
- Lidl–Niederreiter, *Finite Fields*, 2nd ed. (2.2, 2.3, 2.4): same result.
- Winkler, *Polynomial Algorithms in Computer Algebra* (8.1): resolves only to a paywalled page.
- Pohst–Zassenhaus (8.1) and Mignotte–Ştefănescu (6.2): not held locally; not fetched after the three failures above.
- The README flags no locator as unverified. The description's sentence that every locator was read in the cited edition could not be confirmed.
- The comparison of statements with lean-POLY at commit `be3d095` in *Prior formalization*: that repository was not opened.

## Source issues

- none

## For the human reviewers

- **Not tested.** No source text was readable: 54 locators (40 into von zur Gathen–Gerhard) are unchecked against the books, and wording and arrangement were not compared with them.
- **Scope.** All five located sources are textbooks; the theorems are those of papers from 1970–1982 (README, References). The subject is the mathematics behind factoring algorithms; the README excludes running times and executable procedures.
- **Licence.** *Prior formalization* says many statements are stated identically in lean-POLY (github.com/bjbraams/lean-POLY, Apache-2.0, by the pull request's author) at commit `be3d095`; the repository was not opened here.
