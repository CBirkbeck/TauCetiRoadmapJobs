# Review of MultivariateResultantsAndDiscriminants (pull request #7190 at 2be5613)
**Verdict:** needs changes

**Summary.** Needs changes. Six primality statements in `Suggested.lean` are false when the set of variables is empty; they include the headline irreducibility of the resultant and of the discriminant. A Check in §3.4 is also false. §§4.1 and 4.4 restate Tau Ceti's point multiplicities and Stickelberger's formula (owned by ZeroDimensionalIdeals), and §4.2 restates the Bézout count of GroebnerEliminationAndBezout §6.3. §2.1 and §4.5 each list the other as a need. Finally, the existence of the discriminant depends on a primitivity result that no section states and that Busé–Jouanolou take from an unpublished preprint. There are seven small corrections and two format notes, none blocking; nothing is left for a human to decide.

## R01 (P1) — Six primality statements are false when the index type `σ` is empty

When `σ` is empty, the inertia ideal is the unit ideal, and the universal resultant and the universal discriminant are both `1`. So an implementer cannot prove `isPrime_inertiaIdeal_genericForm` (line 99), `prime_map_universalResultant` (138), `prime_universalResultant` (142) or `prime_universalDiscriminant` (479) as written. The same goes for `prime_map_universalDiscriminant` (483), whose hypothesis `ringChar k ≠ 2 ∨ Odd 0` holds over `ℚ`, and for `exists_prime_sq_eq_map_universalDiscriminant` (488), whose hypotheses hold over `𝔽₂` because `0` is even.

Here is why. For `σ = Empty` the ideal of the variables is `0`, so `(f) : 𝔪¹ = ⊤`. Hence `inertiaIdeal (genericForm k d) = ⊤`, `resultantIdeal = (1)`, and the normalised generator is `1`. The discriminant `D` then satisfies `d⁰ D = 1`, so `D = 1`. A short Lean proof elaborated against the file at the pins, with no `sorry`, establishes three facts for `d : Empty → ℕ`:
- `inertiaIdeal (genericForm k d) = ⊤`;
- `¬ (inertiaIdeal (genericForm ℤ d)).IsPrime`;
- `¬ Prime (universalResultant d)`, using `Classical.epsilon_spec` with the witness `1`.

Layer 6 of the README assumes `n ≥ 1` (line 778), but the Lean signatures drop that assumption. §1.2 (line 130) and §2.2 (line 298) state primality with no `n ≥ 1` at all.

Fix: add `[Nonempty σ]` to the six declarations, and say `n ≥ 1` in the primality statements of §1.2 and §2.2.

## R02 (P2) — The second Check of §3.4 has the degrees in the wrong order, and is false whenever `m ≠ n`

The Check at line 432 claims `resultant ![m, n] ![X 1 ^ n, X 0 ^ m] = (−1)^{mn}`. But `resultant d F` reads only the coefficients of degree `d 0 = m` of `F 0 = X₁ⁿ`, and all of them are `0` when `m ≠ n`. By the scaling rule of §3.2 with `t = 0`, the value is then `0ⁿ · Res = 0`. For `m = 2, n = 1` the Check claims `1`.

Tau Ceti's `binaryResultant_X_pow_X_pow_swap` has the degrees `(n, m)` for the pair `(X₁ⁿ, X₀ᵐ)`. Likewise, `resultant_perm` with the swap gives `resultant ![n, m] ![X 1 ^ n, X 0 ^ m] = (−1)^{mn}`. Write `![n, m]`.

## R03 (P2) — §4.1 sets up its own multiplicity of a point, and §4.4 re-derives Stickelberger's formula, although Tau Ceti already has both and ZeroDimensionalIdeals owns them

This gives one object two owners. The Poisson formula is stated with a new carrier, `localMultiplicity` (a length passed through `toNat`, line 273), that no existing API mentions. An implementer would therefore rebuild the splitting into local rings and the sum of the multiplicities.

At the pin, `TauCeti/RingTheory/MvPolynomial/ZeroDimensional/Multiplicity.lean` declares:
- `MvPolynomial.pointMultiplicity`, the dimension of the localized quotient;
- `pointMultiplicity_eq_zero_of_notMem`, `pointMultiplicity_pos_iff` and `finsum_mem_pointMultiplicity_eq_finrank`. These are the facts §4.1 lists at lines 512–516.

`Stickelberger.lean` declares `MvPolynomial.charpoly_lmul_eq_finprod`. Up to sign, its constant coefficient is exactly the evaluation `N(f̃_last) = ∏ f̃_last(ξ)^{μ_ξ}` in the route of §4.4 (lines 660–667). The finiteness of `Z` is `Ideal.finite_zeroLocus` (`TauCeti/RingTheory/MvPolynomial/ZeroLocus.lean`).

ZeroDimensionalIdeals, on main, owns these results as §2.1 and §2.3, and its open revision keeps both ids. Yet line 949 lists "local multiplicities of zero-dimensional systems" as owned here.

Fix:
- Drop §4.1's definition and targets.
- In §4.4 and in the supplier contracts, cite those declarations and ZeroDimensionalIdeals §§2.1 and 2.3.
- In `Suggested.lean`, replace `localMultiplicity (…) ξ` by `MvPolynomial.pointMultiplicity (chartIdeal F) ξ`, importing `TauCeti.RingTheory.MvPolynomial.ZeroDimensional.Multiplicity`. `resultant_eq_mul_prod` written this way elaborates at the pins.

## R04 (P2) — §4.2's finiteness and Bézout count over a field restate GroebnerEliminationAndBezout §6.3, along with its route

GroebnerEliminationAndBezout §6.3 (`finrank_quotient_eq_prod_totalDegree`) states the following. Over any field, if the leading forms of `f₁, …, f_r ∈ k[x₁, …, x_r]` generate an ideal of finite codimension, the quotient is finite-dimensional, of dimension `∏ deg fᵢ`. Its route is §4.2's steps (c)–(f):
- the leading forms are regular, by its §6.2;
- the Hilbert series is `∏ (1 + ⋯ + T^{dᵢ−1})`, by its §6.1 through Tau Ceti's `TauCeti.GradedAlgebra.mk_finrank_quotientPiece_of_isWeaklyRegular`;
- the degree is lowered by Koszul syzygies.

Under `ρ₀ ≠ 0`, step (b) gives `(F̄)` finite codimension. Also each `F̄ᵢ ≠ 0`, so `deg f̃ᵢ = dᵢ` and the leading forms of the `f̃ᵢ` are the `F̄ᵢ`. Therefore §6.3 gives both `finite_quotient_chartIdeal` and `finrank_quotient_chartIdeal`. LinesOnSurfacesInThreeSpace likewise names GroebnerEliminationAndBezout as the owner of Bézout for `n` equations.

Fix:
- Keep step (a), the version over a ring that §4.3 uses, and step (b).
- Replace (c)–(f) by a citation of GroebnerEliminationAndBezout §6.3.
- Add that roadmap to §4.2's `*Needs:*` line and to the supplier contracts.

## R05 (P2) — §2.1 and §4.5 each list the other as a need, so the two sections cannot be ordered

§2.1's `*Needs:*` paragraph (lines 281–283) ends with "the definition `macaulayMatrix` of §4.5". §4.5's paragraph (line 710) needs §§2.1–2.2. Layer 2's Dependencies repeat the edge (line 313). The repository README reads every sentence of a needs paragraph as a need, so §2.1 waits for §4.5, which waits for §2.1.

Fix: define `macaulayRow` and `macaulayMatrix` in §2.1, where step 1 first uses them, and let §4.5 refer back to §2.1 for the definition. §4.5 already needs §2.1.

## R06 (P2) — Layer 6's proof sketches rest on Busé–Jouanolou results that no section states

**The primitivity behind the discriminant.** The existence target `exists_universalDiscriminant`, the non-zero-divisor statement and §6.6 ("with the primitivity of §6.1", line 910) all need the primitivity of `Res(∂₁f, …, ∂_{n−1}f, f)` over `ℤ[U]`. The README mentions it only inside a proof sketch, as "their Corollary 4.3, from the regularity … in their Proposition 4.2" (lines 793–795). In fact Busé–Jouanolou (p. 39) derive Corollary 4.3 from Proposition 4.2 *and* from [Jou92, Proposition 3.12.4.2]. That reference is an unpublished IRMA Strasbourg preprint of 1992, which the README neither cites nor replaces.

**The inputs of the irreducibility theorem.** The proof sketch of §6.4 (lines 868–872) uses three results that are not targets:
- Corollary 4.17 (p. 46), the primality of the degree-zero inertia ideal of `(f, ∂f)`;
- Theorem 4.25 (p. 51), the Zariski-weight valuation, which uses the reduced resultants of Proposition 4.24;
- the Hessian argument of their §4.6.

Fix: state these as targets of Layer 6 with their locators, as §1.3 does for Busé's lemmas.
- Put the primitivity in §6.1, with a proof that does not depend on [Jou92]. For instance, show nonvanishing modulo each prime `p` by specialization. For `p ∤ d`, take `∑ Xᵢ^d`: its partials `d Xᵢ^{d−1}` (`i < n`) and the form itself have no common nonzero zero over `𝔽̄_p`, so §3.6 applies. For `p ∣ d`, take the form of their Example 4.12, whose resultant is a power of `U` modulo `d` by their (4.3.2).
- Put Corollary 4.17 in §6.3, and Theorem 4.25 and the Hessian lemma in §6.4.

## C01 — `resultant_map`, `discriminant_map` and `genericForm_isHomogeneous` hold by unfolding the definitions, so as targets they ask nothing

Each closes in one tactic against the file:
- `resultant_map`: `simp [resultant, coeffEval, MvPolynomial.aeval_def, MvPolynomial.coeff_map, MvPolynomial.eval₂_comp_left, Function.comp_def, RingHom.ext_int (φ.comp (Int.castRingHom R)) (Int.castRingHom S)]`;
- `discriminant_map`: the same call with `discriminant, formCoeffEval` in place of the first two names;
- `genericForm_isHomogeneous`: `exact MvPolynomial.IsHomogeneous.sum _ _ _ fun s _ ↦ MvPolynomial.isHomogeneous_monomial _ s.2`.

Mark them as sanity checks in their docstrings, or leave them to the README's API lists.

## C02 — The proof sketch of §4.1 cites `IsArtinianRing.equivPi`, but that is the reduced case and gives a product of fields

At the pin, `IsArtinianRing.equivPi [IsReduced R] : R ≃ₐ[R] ∀ I : MaximalSpectrum R, R ⧸ I.asIdeal`. The splitting into localizations is `MaximalSpectrum.toPiLocalizationEquiv`, and the dimension count is `IsArtinianRing.finrank_eq_sum_primeSpectrum`. Cite those at lines 519, 526 and 998; the point is moot if R03's fix removes the sketch.

## C03 — "it is finite when `ξ` is an isolated zero" (line 510) fails over a field that is not algebraically closed

Over `ℝ`, `x² + y²` has `0` as an isolated real zero. But `ℝ[x, y]` localized at `(x, y)` and taken modulo `x² + y²` has dimension 1, so its length is infinite and `localMultiplicity` returns the junk value `0`. Say "isolated in the zero set over an algebraic closure"; this too is moot under R03's fix.

## C04 — The introduction to Layer 4 (line 496) cites the wrong proof for the quotation of Jouanolou's Proposition 2.7

Busé–Jouanolou quote it in the proofs of Proposition 3.11 (p. 15) and Theorem 3.25 (p. 31). The proof of Theorem 4.18 does not use it. Replace 4.18 by 3.25.

## C05 — Busé–Dedieu is cited by descriptive names that the paper does not use

The names are "Theorem on principal elimination", "Theorem on the resultant situation" and "Proposition on the weight `α_k`", at lines 300, 357–366, 389, 461–462 and 1064–1066. In §1.1 of v3 the paper numbers these results:
- (1.4): the criterion over a field;
- (1.7): principality, irreducibility and multihomogeneity, with the scaling rephrased just after it;
- (1.8): divisibility;
- (1.9): the weight `α_k`.

Cite these numbers.

## C06 — "Downstream consumers" (lines 927–938) lists six roadmaps on main, none of which uses this one

The six are ArithmeticDynamics, SymmetricPolynomialsAndBinaryForms, AnalyticNumberTheoryPartII, ArithmeticStatisticsPartI, GenusOneCurvesAndJacobians and SchemeAndStackFoundations. They use Tau Ceti's binary resultant and `formDiscr`, so a reader would wrongly place them after this roadmap in the supply order. Say instead that their sections are the case `n = 2` of §§3.1, 3.3, 3.6, 6.2 and 6.5, under a heading such as "Related roadmaps".

## C07 — The scope bullet at lines 973–975 credits Chow forms to the wrong roadmap

Chow forms are constructed in AlgebraicModuliForArithmeticGeometry (its Chow coefficient scheme), and ChowFormsAndHeightsOfSubvarieties says it takes them from there. No roadmap owns resultants of `n + 1` forms on a variety other than `ℙⁿ`. Credit the Chow forms to AlgebraicModuliForArithmeticGeometry and the heights to ChowFormsAndHeightsOfSubvarieties, and say that resultants on other varieties lie outside this roadmap.

## N01 — About thirty theorems of `Suggested.lean` have no docstring

Examples are `prime_universalResultant`, `resultant_perm`, `resultant_update_mul`, `discriminant_linearSubst` and `prime_universalDiscriminant`. One line of mathematics each would let a reader match them to the README.

## N02 — Busé–Jouanolou is cited by its arXiv v1 title

The paper appeared as "On the discriminant scheme of homogeneous polynomials", Math. Comput. Sci. 8 (2014), 175–234. Record that beside v1, which stays the version the locators refer to.

## Questions for the author

- §3.1 (multiplicativity), §3.3 (divisibility and generalized divisibility) and §3.5 (base change "in general") give as their proof sketch only a locator in Jouanolou's memoir. Is a sketch intended? Divisibility, for example, seems to follow from §2.1. Over the generic `F` with generic cofactors, `(G) ⊆ (F)` makes `Res(G)` a degree-zero inertia form of `F`, and `resultantIdeal_genericForm` over `k = ℤ[cofactor coefficients]` makes it a multiple of `Res(F)`. I could not check the memoir's §§5.7, 5.12 and 6.2, because the publisher's page is paywalled.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| §1.1 generic forms, `map_coeffEval_genericForm` | `Fin 2`, `(1,1)`; `Fin 3`, `(2,2,2)`; `(X₀+1, X₁)` | `CoeffIndex` has 4 and 18 elements; `X₀+1` read as `X₀` | holds | none |
| §1.2 inertia ideal, one variable, primality | `(X₀²,X₁²)`; `(X₀,X₀)`; `σ` empty | `resultantIdeal = ⊤`; `= ⊥`; `inertiaIdeal = ⊤` for empty `σ` (Lean proof) | primality false for empty `σ` | R01 |
| §2.1 `exists_universalResultant` | `n=1`; `d=(1,1)`; `d=(0,0)`; empty `σ` | `U`; the 2×2 determinant, value 1 at `(X₀,X₁)`; `(U₀,U₁)` not principal; `r = 1` | holds | none |
| §2.2 `prime_universalResultant` | empty `σ` | generator `1`, a unit (Lean proof) | false | R01 |
| §3.1 elementary transformations, multiplicativity | `Res(X₀X₁, X₀+X₁)` | `1·(−1) = −1`; `det[[0,1],[1,1]] = −1` | holds | none |
| §3.2 scaling, multidegree, isobarity | `Res(tX₀,X₁)`; `Res(X₀²,tX₁³)`; `d=(1,1)`, weight `α₀` | `t`; `t²`; both monomials of weight `1 = ∏ d` | holds | none |
| §3.3 linear changes, linear combinations | `M = diag(t,1,…,1)` on `(Xᵢ^{dᵢ})`; `n=2` against ArithmeticDynamics §0.10 | `t^{∏d} = det^{∏d}`; transposed convention, same determinant | holds | none |
| §3.4 `resultant_perm` and its Check | swap, `d=(1,1)`; `d=(2,1)`, `(X₁, X₀²)` | `−1 = (−1)¹`; Check says `1`, value `0` by §3.2 with `t=0` | Check false | R02 |
| §3.5 base change, hyperplane | `n=1`: `aX^d`, `bX^e`; `Res(F, X₁)` | `ab^d` both sides; coefficient of `X₀^m` both ways | holds | none |
| §3.6 vanishing criterion, radical | `(X₀²+X₁², X₀³+X₀X₁²)` over `ℚ`; empty `σ` | `Res = 0`, zeros `(±i,1)`; `1 ≠ 0` and no `x ≠ 0` | holds | none |
| §4.2 Bézout count | `(X₀²−X₂², X₁²−X₂²)`; `(X₀X₁, X₀(X₁−X₂))` | `dim 4 = 2·2`; `ρ₀ = 0`, `A_F = K[x₁]` | holds; duplicates GroebnerEliminationAndBezout §6.3 | R04 |
| §4.3 norm formula | `X₀−aX₁` with `X₀−cX₁`; `X₁` with `X₀^e` | `a−c` both sides; `Res = (−1)^e` against `0`, so the hypothesis is needed | holds | none |
| §4.4 Poisson formula | `(X₀−X₂, X₁−X₂, F₃)`; `(X₀², X₁−X₂, F₃)`; `n = 0` | `F₃(1,1,1)`; `F₃(0,1,1)²` with multiplicity 2; `c = c` | holds; multiplicity duplicates Tau Ceti | R03 |
| §4.5 `det_macaulayMatrix` | `n=2`, `d=(1,1)`, `t=2`; `n=1`, `t ≥ d`; empty `σ` | `a(ae−bc) = (ae−bc)·a`; `c = c·1`; `1 = 1·1` | holds | none |
| §5.1 `resultant_unique` | `5X³`; `d = 0` (no positivity) | `5`; generator `U`, so `Res` is the constant | holds | none |
| §5.2 `resultant_fin_two` | `(X₀²+2X₁², X₀X₁)`; `(X₀^m, X₁^n)` | `2·1 = 2` (Sylvester); `1 = 1` | holds | none |
| §6.1 definition | `n=1`; `n=2,d=2`; `X₀²+X₁²+X₂²`; `X₀X₁+X₂²` | `U`; `4ac−b²`; `4`; `−1`; `a(1,d)=1`, `a(2,d)=d−2`, `a(3,2)=1` | holds | none |
| §6.2 scaling, hyperplane, invariance | `n=d=2`; `f̄ = aX₀²`; `M = diag(t,1)` | `t²`; `a(4ac−b²)` from Poisson with `ρ₀ = (2a)²`; `t²(4ac−b²)` | holds | none |
| §6.3 vanishing criterion | `aX^d`; `X₀X₁+X₂²`, `X₀²+X₁²+X₂²` over `𝔽₂`; `X₀³+X₁³` over `𝔽₃` | `a`; `−1` smooth, `0` singular; `0` with zero `(1,−1)` | holds | none |
| §6.4 primality | `𝔽₂`, `n=d=2`; `n=1`; empty `σ` | `b²`, a square; `U` prime; `D = 1`, not prime | false for empty `σ`; inputs unowned | R01, R06 |
| §6.5 `discriminant_fin_two` | `d=2`; `d=3`, `X₀³+X₁³` | `(−1)(b²−4ac) = 4ac−b²`; Example 4.11 gives `27`, `formDiscr = −27`, sign `−1` | holds | none |
| §6.6 base-change divisibility | `n=1`: `aX^m`, `bX^e`; `f = X₀X₁` | `ab^m ∣ ab^m`; `−Res(g)² ∣ Disc(g₀g₁)` | holds; primitivity unowned | R06 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.1 Check | ArithmeticDynamics §0.9 | yes (main) | yes: `Res(X₀X₁, X₀+X₁) = −1` | |
| §3.3 Check | ArithmeticDynamics §0.10, §0.13 | yes | yes: `det(A)^d`, `det(A)^{d²}` | transposed convention |
| §5.2 Check | ArithmeticDynamics §0.4 | yes | yes: `Res_{2,2}(X₀²+2X₁², X₀X₁) = 2` | |
| Summary, consumers | SymmetricPolynomialsAndBinaryForms §5.4 | yes | yes: binary quadratic, cubic and quartic forms | not a consumer (C06) |
| consumers | AnalyticNumberTheoryPartII §5.4 | yes | yes: binary-cubic discriminant | not a consumer |
| Summary, consumers | ArithmeticStatisticsPartI §0.3 | yes | yes: binary quartics | not a consumer |
| consumers | GenusOneCurvesAndJacobians | yes | yes: binary quartic invariants | |
| consumers | SchemeAndStackFoundations | yes | yes: Jacobian certificate for hypersurfaces | |
| scope | PolynomialRemainderSequencesAndResultants | yes | yes: specialization, binomial and trinomial | |
| scope | RealRootCountingAndIsolation | yes | yes: subresultants | |
| scope | GroebnerEliminationAndBezout Layer 2 | yes | yes: elimination by resultants | its §6.3 is restated (R04) |
| scope | BernsteinKushnirenkoRootCounts Layer 1 | yes | yes: mixed volumes | |
| scope | ChowFormsAndHeightsOfSubvarieties | yes | heights yes; Chow forms no | C07 |

- Downstream use: `resultant_eq_zero_iff`, 5 clauses: field `K` → Mathlib `Field`; `dᵢ ≥ 1`, `Fᵢ` homogeneous → Mathlib `MvPolynomial.IsHomogeneous`; `resultant d F` → §2.1 `exists_universalResultant`, `resultant`; nonzero common zero over `K̄` → Mathlib `AlgebraicClosure`, `aeval`; proof → §§3.2–3.3, Tau Ceti `TauCeti.exists_homogeneous_coordinate_certificate`.
- Downstream use: `resultant_eq_mul_prod`, 6 clauses: `K` algebraically closed → Mathlib `IsAlgClosed`; no zero at infinity → `eval` hypothesis, equivalent to `ρ₀ ≠ 0` by §3.6; dehomogenized forms → Tau Ceti `TauCeti.dehomogenize`; finite `Z` → Tau Ceti `Ideal.finite_zeroLocus`; `μ_ξ` → §4.1 `localMultiplicity`, which should be Tau Ceti `MvPolynomial.pointMultiplicity` (R03); `ρ₀` → §3.5.
- Downstream use: `discriminant_fin_two`, 4 clauses: `d ≥ 2`, `F` homogeneous → Mathlib; `discriminant d F` → §6.1 `exists_universalDiscriminant`, which rests on the unowned primitivity (R06); dehomogenization `aeval ![X, 1]` → Mathlib; `formDiscr` → Tau Ceti `Polynomial.formDiscr`.
- Source locators checked against the text: 48 in all. Busé–Jouanolou 24; Busé, RR-5918, 9; Busé–Mourrain 8; Busé–Dedieu 5; D'Andrea 2.
- Library declarations opened at the pins: about 20 in Mathlib (the discriminant, the resultant, Artinian rings, localizations, determinants, the Nullstellensatz); about 25 in Tau Ceti (binary resultants, `formDiscr`, linear substitutions, dehomogenization, Cohen–Macaulay, freeness, point multiplicities, Stickelberger).
- Cross-roadmap citations resolved on main: 13, all present. The ids of ZeroDimensionalIdeals and GroebnerEliminationAndBezout used by R03 and R04 are unchanged in the open revision.
- Automatic checks: text scanners, with 12 hits set aside below; dependency check `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`; the targeted build passes.
- Elaboration: `lake env lean` on `Suggested.lean` gives 50 `sorry` warnings and nothing else. I compared the elaborated types of all 72 declarations with the README. Dropped section binders occur only on definitions that do not need them (`CoeffIndex`, `coeffEval`, `inertiaIdeal`, the Macaulay definitions, which take decidable equality from `LinearOrder`), and no stated hypothesis is lost.
- Lean probes: the empty-`σ` refutations (three, with no `sorry`), the three one-tactic proofs of C01, and the Poisson statement with `MvPolynomial.pointMultiplicity`, all elaborated at the pins.

Overlap check: read ZeroDimensionalIdeals (main and its open revision), LinesOnSurfacesInThreeSpace (open) and GroebnerEliminationAndBezout (main). Two objects are shared: the multiplicity of a point and Stickelberger's formula (owner ZeroDimensionalIdeals §§2.1, 2.3, realised in Tau Ceti), and the Bézout count for `n` equations (owner GroebnerEliminationAndBezout §6.3). LinesOnSurfacesInThreeSpace shares nothing. A search of all open and main roadmaps for the universal resultant, the Macaulay matrix and the discriminant of a form finds no other owner.

Source independence: 14 passages compared with 4 sources (Busé–Jouanolou, Busé, Busé–Mourrain, Busé–Dedieu); none shared beyond the formulas and step order the proofs force. The largest share is Busé–Jouanolou, about 35 of 80 locators. Contents compared with Busé–Jouanolou's table of contents: independent. §§6.1–6.4 follow its §§4.2–4.5 in the order the needs lines force (6.2 and 6.3 need 6.1; 6.4 needs 6.1–6.3); 6.5 is new, 6.6 is moved after 6.4, and Layers 1–5 do not map onto it.

Research link: the universal resultant and discriminant over `ℤ` are Jouanolou's (1991) and Busé–Jouanolou's (2014) objects. Busé–Mourrain (2009) use them for iterated resultants and discriminants, and Busé–Dedieu for weight properties in projective enumerative geometry. This rests on the README's References and the texts read.

Scope: mainstream mathematics — headline targets stated in Jouanolou, Adv. Math. 90 (1991), confirmed in two sources' bibliographies; Busé–Jouanolou, Math. Comput. Sci. 8 (2014), by a library catalogue record (arXiv v1 read); Busé–Mourrain, Math. Comp. 78 (2009), by the arXiv journal reference. No source author matches `kim-em`.

## Not verifiable

- Jouanolou, *Le formalisme du résultant*, Adv. Math. 90 (1991): the publisher's page is paywalled. Its locators were checked only as Busé–Jouanolou, Busé–Mourrain and Busé–Dedieu cite them.
- Macaulay, *Some formulae in elimination*, Proc. London Math. Soc. 35 (1902): no legal copy found (the publisher returned 403). §4.5 was checked against D'Andrea §3.4.
- Jouanolou, *Résultant et résidu de Grothendieck*, IRMA preprint (1992), cited inside Busé–Jouanolou's Corollary 4.3: not sought.

Automatic checks set aside as false positives: the TeX-syntax scanner flagged twelve subscripts and exponents at README lines 288–289, 308–309, 792 and 806. All of them lie inside inline code spans that continue onto the next line, which the scanner reads one line at a time.

## Source issues

- **Misprint** in Busé–Jouanolou (arXiv:1210.4697v1) at Proposition 4.15, proof, p. 44: the source writes `Res(∂f(g))` as `Res(g)^{(m−1)^n} Res(∂f)`, then writes the power of `m` with `a(m,d)` and writes `∂_{X1}` for each `i`; it should be `Res(∂f)^{d^{n−1}}`, `m^{a(n,m) d^{n−1}}` and `∂_{Xi}`; affects nothing.
- **Misprint** in Busé, RR-5918 (HAL inria-00077120v3) at the proof of Theorem 3.8, p. 23: the source cites "corollary 4.4" and "proposition 4.4" for the fact that a nonzero inertia form outside the ideal involves the chosen coefficient; it should be Corollary 3.12; affects nothing.
- **Misprint** in D'Andrea (arXiv:math/0107181) at the references, p. 42: the source gives Macaulay's paper as volume 33 of Proc. London Math. Soc.; it should be volume 35 (DOI 10.1112/plms/s1-35.1.3); affects nothing.

## For the human reviewers

- none
