# Review of PolynomialsOverFiniteFields (pull request #4762 at 5584ae0)

**Verdict:** accepted

**Summary.** Accepted: no statement, Check or route step was found false, and every one of the 37 admitted statements survived instantiation at its degenerate cases and, where a finite computation decides it, an exhaustive recomputation. There are three small corrections and two format notes, none blocking. None of the five cited books could be read from a legal place, so no source locator was checked against its text; that, the classical textbook scope and the overlap of names with the author's own earlier formalization are left to the human reviewers.

## C01 — The three unfolding statements hold by `rfl`, so as statements of the acceptance file they ask an implementer for nothing

`order_def`, `isPermutationPolynomial_iff` and `isLinearized_iff` in `TauCetiRoadmap/PolynomialsOverFiniteFields/Suggested.lean` (lines 117, 259, 384) are proved by `rfl` or `Iff.rfl`, and the five closure statements beside them (`IsPermutationPolynomial.comp`, `isPermutationPolynomial_X`, `IsLinearized.add`, `IsLinearized.C_mul`, `isLinearized_monomial`) are proved in two or three lines. The file and the README already say that these eight are not targets, which is the right label; a reader of the file as the acceptance test still meets eight declarations that test nothing about the finished roadmap.

The smallest change is to keep them marked as they are and say in the module docstring that they are sanity checks of the three definitions, or to move the three unfolding statements to the README as the wording of the definitions. None of the 37 admitted statements is affected: each was tried with `rfl`, `simp`, `simp_all`, `omega`, `infer_instance` and `exact?`, and none closes.

## C02 — Two Checks of Layer 4 say "over `𝔽₄`" for polynomials that are `2`-polynomials and not `4`-polynomials

In the Checks of 4.2 (README line 506), "Over `𝔽₄`, `X⁴ + X² = (X² + X)²` has the roots `0, 1`, each of multiplicity `2`, its trailing degree" is true for `q = 2` with coefficient field `𝔽₄`; read with `q = 4` the polynomial is not a `q`-polynomial at all, since the exponent `2` is not a power of `4`, and the negative control of 4.1 makes exactly that point about `X²`. The composition Check of 4.1 (line 478), `(X² + X) ∘ (X² + X) = X⁴ + X` "over `𝔽₄`", has the same ambiguity. Writing "for `q = 2`, over `𝔽₄`" in both removes it.

## C03 — Three deferrals in *Scope and ownership* point to roadmaps by subject and not by name

"A roadmap on factorization of polynomials" (line 743), "a roadmap on polynomial composition" (line 748) and "a roadmap on solving equations by radicals" (line 757) give a reader nothing to look up. The first two exist as open roadmaps, FactorizationOfPolynomials and PolynomialDecompositionAndRittTheory, and both already cite this roadmap by name for the density bound, the order of a polynomial and the Dickson criterion of 3.3. Naming them makes the border two-sided. For the third I found no roadmap of that subject on main or among the open ones; if none is meant, say that the density of factorization patterns is outside this roadmap and planned, without assigning it.

## N01 — The Lean section that holds Layer 1 is called `Layer2`

`section Layer2 … end Layer2` (lines 80 and 103 of `Suggested.lean`) stands under the comment `## Layer 1`; `Layer1` or `IrreducibleCount` would match.

## N02 — Two layer-level dependency lists omit a Tau Ceti input their sections name

The *Dependencies* of Layer 2 lists Mathlib only, while 2.3 needs Tau Ceti's `Polynomial.monicIrreduciblesOfDegree`; that of Layer 3 names the Dickson file and not `TauCeti/FieldTheory/Finite/PowerSums.lean`, which 3.2 needs.

## Verified sound

Adversarial table. "Exhaustive" means recomputed here by a script over the stated range.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 density `qⁿ ≤ 2n N_q(n)` | 44 prime powers `q ≤ 128`, `1 ≤ n ≤ 40`; `n = 0` | no violation; equality only at `(2,2)`: `4 = 2·2·1`; `n = 0`: `1 ≤ 0` false, excluded by `0 < n` | holds | none |
| 1.1 route | `(q,n) = (2,2),(3,2),(2,3)` | Möbius sums `2, 6, 6`; `qⁿ = 4, 9, 8`; `qⁿ ≥ 16 ⇒ 2q^(n/2) ≤ qⁿ/2` | holds | none |
| 1.2 uniform asymptotics | same range, `M = 10, 10², 10⁴, 10⁸`; constant `(2,2)`; `n = 0` | max errors `1/4, 1/11, 1/101, 1/10201`, each `< 2/√M`; ratio `1/2`; `n = 0`: error `1 ≤ 2` | holds | none (`M = 10` is attained at `(2,4)` as well as `(4,2)`) |
| 2.1 `order`, divisibility, quotient form | `f = 0`, `f = 1`, `X`, `c = 0`, `X − 2` over `ℚ` | `order 0 = 0`, `0 ∣ c ⟺ c = 0 ⟺ X^c = 1`; `order 1 = 1 = orderOf` in the zero ring; `order X = 0` | holds | none |
| 2.1 `order_lcm`, `order_reverse`, bound | all pairs of degree `≤ 3` over `𝔽₂` incl. `0`; `m = 0` | lcm identity on all 256 pairs; `order 1 = 1 > q⁰ − 1 = 0` excluded by `m ≥ 1` | holds | none |
| 2.2 root order, `order ∣ q^m − 1`, degree from order, `order_pow` | `X − 1`; `X³+X+1`; quartic of order 5; `(X²+X+1)³`; `b ≤ 7` on 7 irreducibles over `𝔽₂` | `ZMod 1`: `orderOf = 1 = deg`; `ord₇(2) = 3`; `ord₅(2) = 4`; order `12 = 3·2²`; all `order_pow` instances agree | holds | none |
| 2.3 cyclotomic criterion and count | `m ≤ 6`, `0 ≤ e < 70` over `𝔽₂`; `e = 0`; `e = 1`; `p ∣ e`; `Φ₂₄` | count identity holds in every case; `e = 0`: both sides `0`; `e = 1, m = 1`: `1 = φ(1)`; `Φ₂₄ ≡ (X²+X+1)⁴` | holds | none |
| 2.4 minimal-polynomial form | `deg f = 0`; `X`, `X − 1` over `𝔽₂` | `finrank = 0` impossible, vacuous; `X`: `orderOf 0 = 0 ≠ 1`; `X − 1`: `1 = 1` | holds | none |
| 2.4 order form | all monic `f`, degree `≤ 6`, over `𝔽₂`; `f = 1`; `2X²+2X+1` over `𝔽₃` | primitive counts `1,1,2,2,6,6` both sides; `order 1 = 1 ≠ 0`; non-monic control has order `8` | holds | none |
| 2.4 constant-term form | all monic `f`, degree `1..6`, over `𝔽₂` (constant `c = 0` allowed); `X²+2`, `X³+X²+2` over `𝔽₃`; route with `k ≥ 2` | equivalence on all 126; `r = 2 ≠ 4`; `r = 13`, order of `1` is `1`; `d ≤ ∏(q^(mᵢ)−1)/(q−1) < R` | holds | none |
| 3.1 degree `≤ 1`, reduction | `2X` over `ℤ`; `X^q`; counts for `q = 2,3,5` | not onto; remainder `X`; `2, 6, 120` permutations among polynomials of degree `< q` | holds | none |
| 3.2 Hermite, second form, Corollary 7.5, power sums | every polynomial of degree `< q`, `q = 2, 3, 5`; a sample of 22258 for `q = 7`; `q = 2` | all four criteria agree with bijectivity in every case; `q = 2`: range of `t` empty, "one root" exact | holds | none |
| 3.2 power-sum route | general | `n(b) ≡ −S_{q−1}` for every `b` when `S_t = 0`, `t ≤ q − 2`; nonzero forces `n(b) ≥ 1` | holds; `≠ 0` suffices | none |
| 3.3 monomials, 7.10, 7.11 | `q = 3,5,7` (7.10, all `g` of degree `≤ 2`); `q ≤ 19` odd prime (7.11); `k = 0`, `r = 0` | all agree; `q = 3`: no `a` works and `a² − 1 ∈ {2,0,0}`; `X⁰` constant with `gcd(0,1) = 1` | holds | none |
| 3.3 Dickson criterion | `q ∈ {2,3,5,7,11,13}`, all `a ≠ 0`, `k < 40`; `k = 0`; `a = 0` | all agree; `D₀ = 2`, `gcd(0, q²−1) ≠ 1`; `a = 0`: `X³` on `𝔽₂` vs `gcd(3,3)` | holds | none |
| 4.1 `IsLinearized` and consumed facts | `0`; `X²` with `q = 4`; composition | supplier 1.2 states additivity, linearity and composition for `∑ aᵢ X^(qⁱ)` over an `𝔽_q`-algebra | matches supplier | none |
| 4.2 subspace of roots, multiplicity | `L = 0`; `X^q − X`; `X^(q²) − X^q`; `X^(q²)` | `rootSet 0 = ∅`, excluded by `L ≠ 0`; multiplicities `1, q, q²` = trailing degrees | holds | C02 (wording) |
| 4.3 permutation criterion, subspace polynomials | `L = 0`; five pairs `(q, F)`; `X³` on `𝔽₄` | `0`: both sides false; subspace counts `5,16,67,7,6`; `6·4, 168, 180·16, 48·9` = `24,168,2880,432` | holds | none |
| 5.1 Lemma 6.10 | `d = n`; `d = 0`; empty subspace; lines for `x₁x₂` | `G = 0`; points `1 ≡ 1`; `0 ≡ 0`; `deg G < (n−d)(q−1)` since top terms cancel; lines give `2` vs `1` | holds | none |
| 5.1 Warning's second theorem | 128 polynomials over `𝔽₂` in 3 variables; 729 over `𝔽₃` in 2; 256 pairs; `d ≥ n`; empty family | `127, 703, 211` with a zero, no violation, `43, 25, 197` equalities; bound `1`; `N = qⁿ` | holds | none |
| 5.2 norm form, sharpness | `𝔽₄/𝔽₂`, `𝔽₉/𝔽₃`, `n = 0`, `n = 1`, `x²+y²` over `𝔽₅` | `x²+xy+y²`; `x²+y²`; zero polynomial on the one-point space; `1 + 4 = 0` | holds | none |
| 6.1 order of the Galois group | `f = 0`, constants, `(X²+X+1)²`, `(X²+X+1)(X³+X+1)` | empty multiset: `lcm = 1`, splitting field `K`; `2`; `6` | holds | none |

Downstream use: density bound (cited by the open FactorizationOfPolynomials), 4 clauses: finite field → Mathlib `Finite`; `N_q(n)` → Tau Ceti `Polynomial.monicIrreduciblesOfDegree`; `n ≥ 1` → 1.1; inequality → 1.1, stated in Lean.

Downstream use: Dickson criterion (cited by the open PolynomialDecompositionAndRittTheory), 4 clauses: `D_k(X,a)` → Mathlib `Polynomial.dickson 1 a k`; `a ≠ 0` → 3.3; permutation polynomial → 3.1 definition; `gcd(k, q²−1) = 1` → 3.3, stated in Lean.

Downstream use: Warning's second theorem, 4 clauses: family and total degree → Mathlib `MvPolynomial.totalDegree`; common zero → hypothesis of 5.1; `q^(n−d)` with natural subtraction → Conventions; count → `Nat.card`, stated in Lean.
- Source locators checked against the text: 0 of the 58 named citations (see *Not verifiable*).
- Library declarations opened at the pins: the 15 pinned by `#check` in the file (all elaborate), and in Tau Ceti `Polynomial.monicIrreduciblesOfDegree`, `Polynomial.ncard_monicIrreduciblesOfDegree_one` (`TauCeti/RingTheory/Polynomial/Monic/Irreducible.lean`), `TauCeti.FiniteField.sum_pow_of_lt` (`TauCeti/FieldTheory/Finite/PowerSums.lean`), `Polynomial.dickson_one_eval₂_add` (`TauCeti/Algebra/Polynomial/Dickson.lean`), `AddSubgroup.additivePolynomial`, and the cycle-type theorem of `TauCeti/FieldTheory/GaloisGroups/FrobeniusOrbits.lean`. No pinned declaration states permutation polynomials, the order of a polynomial, linearized polynomials, Warning's second theorem or the order of the Galois group over a finite field.
- Cross-roadmap citations resolved: FiniteReductiveGroups 5.1 (formula and bounds for `n ≥ 2`, as cited), SieveMethodsAndPrimePatterns 0.10 (`jΠ_q(j) ≤ q^j`, `j ≥ 1`), AdditivePolynomialsAndWoundUnipotentGroups 1.2 and 2.3 at its open head, and the ten border citations of *Scope and ownership*; all exist with the stated content.
- Dependency check: `depcheck: 45 roadmaps, 155 edges, 0 problem(s)`; no upward or cyclic edge.
- Elaboration: `Suggested.lean` elaborates with 37 `sorry` warnings and nothing else; the elaborated types of all 50 declarations were compared with the README statements, and no section hypothesis is lost (`[Finite K]`, `[Algebra K F]` are present where needed).
- One-tactic probe: 0 of 37 admitted statements close.

Overlap check: read FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory, PolynomialRemainderSequencesAndResultants, RiffleShufflesAndFiniteFieldPolynomials and CharacterSumsOverFiniteFields (main and its open revision); nothing shared. The first two name this roadmap as owner of the density bound, the order of a polynomial and the Dickson permutation criterion; the open revision of CharacterSumsOverFiniteFields adds a section on the two-sided bound for `N_q(n)`, which this roadmap consumes and does not state.

Source independence: 0 passages compared with 0 sources, since none of the five cited texts could be read; largest share Lidl–Niederreiter, 49 of 58 named citations; contents compared with Lidl–Niederreiter at chapter level only (publisher's public contents page): Layers 2, 3, 4, 5 ↔ Ch. 3, 7, 3, 6, not the source's order; section titles not readable.

Research link: the README names no research result that uses its targets; *Beyond this roadmap* lists exceptional polynomials, Carlitz's conjecture and the primitive normal basis theorem as what lies past it, without authors or years. Two open roadmaps (FactorizationOfPolynomials, PolynomialDecompositionAndRittTheory) cite its targets. Rests on the README.

## Not verifiable

- Lidl–Niederreiter, *Finite Fields* (all locators of Layers 2 to 5 and of the sampled sections 2.1–5.2): no legal copy; the publisher's page is closed and nothing else was found.
- von zur Gathen–Gerhard, Lemma 14.38 and Theorem 14.2 (1.1, 1.2, Scope): no legal copy; publisher's page closed.
- Lang, Chapter V, Theorem 5.5; Prasolov, Theorem 5.4.5; Pohst–Zassenhaus, (9.40) (6.1): no legal copy found.

Automatic checks set aside as false positives: the rule that a finite field is given by `[Finite K]` and not `[Fintype K]` flagged the last section of Layer 3, where the three statements contain a sum over `K` or Mathlib's `quadraticChar`, both of which need `Fintype`; the README's Conventions say so.

## Source issues

- none

## For the human reviewers

- **Not tested.** Lidl–Niederreiter carries 49 of the 58 named citations; its text could not be read, so wording and section-level arrangement were not compared with it. Chapter order was compared and differs.
- **Scope.** The headline theorems are classical results of refereed textbooks (Lidl–Niederreiter 1997; von zur Gathen–Gerhard 2013). The README names no current research that uses them; two open roadmaps cite its targets.
- **Licence.** README, *Prior formalization*: the author's repository lean-POLY (stated Apache-2.0). Its file on permutation polynomials shares at least eight declaration names with `Suggested.lean` (for example `isPermutationPolynomial_iff_hermite`); statements were not compared line by line.
