# Review of FormalLagrangeInversion (pull request #4333 at 051a80f)

**Verdict:** accepted

**Summary.** Accepted: no statement was found false or unsupported, and the five small corrections and two format notes of the previous review are all repaired at this head. Every headline was recomputed on small and degenerate cases, including the newly stated weighted cycle lemma for all `n ≤ 6`, `0 ≤ k ≤ n + 2` with symbolic weights, and `Suggested.lean` elaborates at the pins with `sorry` as its only warning. There are two small corrections and two format notes, none blocking. The locators into Gessel were read; those into Stanley EC2, Goulden–Jackson, Graham–Knuth–Patashnik, Sambale, Good, Kauers–Paule and Lando could not be, and that and one licence question are left to the human reviewers.

## C01 — Two of the fifty open statements follow in one step from their neighbours and ask an implementer for nothing

On a copy of `Suggested.lean`, `eq_powOf_iff` closes by `rw [← logOf_powOf hf a]; exact (logOf_inj hg (constantCoeff_powOf hf a)).symm`, which is Tau Ceti's `PowerSeries.logOf_inj` applied to two lemmas the file already proves; and `powOf_neg_mul_powOf` closes by `rw [← powOf_add hf, neg_add_cancel, powOf_zero]`, one rewrite from the target `powOf_add`. None of the other 48 open statements closes by `simp` or `rfl`.

The file already separates thirteen proved sanity checks from the targets. These two would sit with them: prove them in place like the thirteen (the second then depends on `powOf_add` only), or say in their docstrings that they are corollaries of `logOf_inj` and of `powOf_add`, so that the count of fifty targets is a count of fifty pieces of work.

## C02 — Two citations of Gessel omit the restriction under which the source states the result

In 5.3 (README line 620) the weighted cycle lemma is stated for all `k, n ≥ 0` and cited to Gessel's Lemma 4.5.2 "with its application to weighted sequences". Gessel's lemma assumes the sum is `−k < 0`, that is `k ≥ 1`; the cases `k = 0`, `n = 0` and `k > n` are covered only by the README's own route (which does treat them, correctly). In 4.5 (line 473) the Laurent form is cited to Gessel's Theorem 2.1.1, (2.1.1), without the qualifier the same citation carries in 4.1, 4.2 and 4.4: Gessel works over an integral domain containing `ℚ`, divides by `n` and requires `n ≠ 0`.

Elsewhere the README says what the source proves and that the wider statement is "by the route below"; adding "for `k ≥ 1`" in 5.3 and "over an integral domain containing `ℚ`, for `n ≠ 0`; over a commutative ring by the route below" in 4.5 makes these two citations match.

## N01 — The docstring of `logOf_powOf` promises more than the statement

It says that `f ^ a` "is the only series with constant coefficient `1` and this logarithm"; the statement is only `logOf (powOf f a) = a • logOf f`, and the uniqueness is `eq_powOf_iff`. Move the clause to that declaration's docstring.

## N02 — Two section comments of `Suggested.lean` carry other titles than the README's layers

"Layer 5: the cycle lemma, plane trees and forests" and "Layer 7: tree series" against the README's "the cycle lemma and plane trees" and "tree series and forest counts".

## Verified sound

Earlier findings (previous review, at 316d8b6): it had no findings; its remarks at this head are

- C01 (junk value of `powOf`): repaired. The Conventions now read "for `f(0) ≠ 1` its value is unspecified, and no theorem uses that case except `powOf_zero`".
- C02 (reason in the negative control of 3.3): repaired. "since `f²` has order at least `2`, so that `[X¹] f² = 0`".
- C03 (one-step statements): repaired another way. The thirteen statements are proved in the file, and the Conventions and the module docstring call them "API of the owned definitions and sanity checks of them, not targets".
- C04 (weighted cycle lemma without a Lean statement): repaired. `nsmul_finsum_prod_map_isForestCode` is stated with `v.sum + k = n`, for all `k, n`.
- C05 (description out of date on consumers): repaired. The description and *Downstream consumers* name BellPolynomialsAndRiordanArrays, FiniteOperatorCalculus and EulerAndNorlundPolynomials with the sections each cites; the citations were found at those heads.
- N01 (imports): repaired, `import Mathlib` and six `TauCeti.*` modules. N02 (broken paragraphs): repaired.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `powOf`, laws | `(1+X)^(1/2)` to degree 5; its square; `a = 0` any `f` | `1, 1/2, −1/8, 1/16, −5/128, 7/256`; `1 + X`; `exp` at `0` is `1` | holds | C01, N01 (form of two declarations) |
| 1.2 binomial series | `a = 1/2`, `n = 3`; rising factorial; ODE `(1+X)y′ = ay` | `1/16`; `5/16`; `(n+1)c_{n+1} + n c_n = a c_n` holds for `c_n = C(a,n)` | holds | none |
| 1.3 roots | `m = 2`, `f = 1+X`; `m = 1`; sign | `(1+X)^(1/2)` squares to `1+X`; `f`; `−(1+X)^(1/2)` second root with `g(0) = −1` | holds | none |
| 2.2 linear equation | `a = 2, c = 3`; `a = 1/(1−X), c = 1`; `c = 0` | `3·2ⁿ/n! = 3, 6, 6, 4, 2`; `exp(−log(1−X)) = 1/(1−X)`; `0` | holds both ways | none |
| 2.3 nonlinear equations | `y′ = 1+y²`, `y(0)=0`; `y′ = y²`, `y(0) = 1`, `0` | `1, 1/3, 2/15, 17/315` (from `y² = X² + 2X⁴/3 + 17X⁶/45`); `1/(1−X)`; `0` | holds | none |
| 3.1 Jacobian, chain rule | `g = (2x₁+x₂+x₁x₂, x₁−x₂+x₁²)`, `h = (x₁+x₂², x₂−x₁x₂)` | `J(g) = [[2,1],[1,−1]]`, `J(h) = 1`, `J(g(h)) = [[2,1],[1,−1]]` | holds | none |
| 3.2 inverse function theorem | same `g` over `ℚ`; over `ℤ`; empty index set; zero ring | `g(k) = X` and `k(g) = X` to degree 6, `[x₁]k₁ = 1/3`; `det = −3` not a unit; both sides true; both true | holds both ways | none |
| 3.3 implicit function theorem | `a = y−x−y²`; `a = y−cx`; `a = y²−x` | `X+X²+2X³+5X⁴`; `cX`; `[X¹]f² = 0 ≠ 1` | holds | none |
| 4.1 solution operator | `φ = (1+X)²`, `2+X`, `X+3X²`, `5`, `0`, `1+X+X²` | `1,2,5,14,42`; `2,2,2,2,2`; `0`; `5X`; `0`; `1,1,2,4,9` | holds | none |
| 4.2 residue form, field | `g = X−X²`, `3X+X²`; `H = X⁻²+3X⁻¹+1−X+5X³`; `n ∈ [−4,6]` | all 22 instances equal; `3[X³]ḡ = 6`; `[X¹]ḡ = 1/3` for `3X+X²` | holds | none |
| 4.3 Lagrange inversion | six `φ` above × `H ∈ {X, 1+X²−3X³, 1}`, `1 ≤ n ≤ 9`; powers `0 ≤ k ≤ n` | all equal; `3[X³]f = 15 = C(6,2)`; `n[Xⁿ]fᵏ = k[Xⁿ⁻ᵏ]φⁿ` in all cases | holds | none |
| 4.4 second form | same 18 pairs, `0 ≤ n ≤ 9` | all equal; `φ = (1+X)²`, `H = 1`, `n = 2`: `6 = 6`; `n = 0`: `H(0) = H(0)` | holds | none |
| 4.5 Laurent form | `φ ∈ {1+X, (1+X)², 2+X}`, Laurent `H` above, `n ∈ [−4,6]`; powers `k ∈ [−3,3]`, `n ∈ [−3,5]`; `H = X⁻¹`, `n = −1` | all equal; all equal; `−1 = −1` | holds | C02 (citation) |
| 4.6 residue form, ring | `H = X`, `n = 1`; `n = 0`; the Checks of 4.2 | `[X¹]ḡ = ([X¹]g)⁻¹ = 1/3`; `0 = [X⁻¹]H′ = 0`; as in 4.2 | holds | none |
| 5.1 cycle lemma | `⟨3,−5,2,−2,3,0⟩`; `[1]`; `[1,−1]`; `[3,−1]`; all 1687 lists of length `≤ 5`, entries in `[−3,3]`, sum 1; 4000 random | `1`; `1`; `0`; `1`; always `1`; always `1` | holds | none |
| 5.2 tree and forest expansions | symbolic `φ_d`, `k ≤ 3`, `n ≤ 6`, against sums over codes | all equal; `[X³]f = φ₀²φ₂ + φ₀φ₁²`; `[X³]f² = 2φ₀²φ₁`; `k = 0`: `1` at `n = 0` | holds | none |
| 5.3 weighted cycle lemma | symbolic weights, `n ≤ 6`, `0 ≤ k ≤ n+2` | all equal; `(3,1)`: `3(w₀²w₂ + w₀w₁²)` both; `(3,0)`: `0` and `0·(10 words)`; `(2,3)`: `0, 0`; `(0,0)`: `0·1 = 0·1` | holds | C02 (citation) |
| 6.1 multivariate solution | `φ₁ = 1+x+2y`, `φ₂ = eˣ(1+y)²`; `φ = (2+y+xy, 3−x+y²)` | `f₁ = x+x²+2xy+x³+4x²y+4xy²`, `f₂ = y+xy+2y²`; `(xᵢ/φᵢ)(f) = xᵢ` in both | holds | none |
| 6.2 Good's formula | both `φ` above, `n₁+n₂ ≤ 4`; without the determinant; `φ = X` | all 30 equal, `(1,1)`: `5 = 5` and `22 = 22`; `3 ≠ 4`; `0 ≠ 1` so the unit hypothesis is needed | holds | none |
| 6.2 route identity | `θⱼ φᵖ = φᵖ(pⱼ − ∑ᵢ pᵢMᵢⱼ)` with Piola | `∑ⱼθⱼ(φᵖ adjⱼₖ) = ∑ⱼpⱼφᵖadjⱼₖ − pₖφᵖ det M` | route sound | none |
| 7.1 Fuss–Catalan | `s = 0..3`, `n ≤ 9`; powers `r ∈ {1/2, −1, 3, −5/3, −2s, 2}` | `1,1,0,…`; `1,1,1,…`; `1,1,2,5,14,42`; `1,1,3,12,55,273`; `C = 1+XCˢ`; powers all equal; `s=2, r=−2, n=1`: `−2` | holds | none |
| 7.2 tree function | `n ≤ 9`, `k ≤ n`; `e^(aT)` at `a = 3/7` | `T = Xe^T`; all equal, `3[X³]T² = 6`; `a(a+n)ⁿ⁻¹/n!` for `n ≤ 9` | holds | none |
| 7.3 rooted forests | brute force on `K_n`, `0 ≤ k ≤ n ≤ 5`; `R = {1,3}`, `n = 4` | `n·# = k nⁿ⁻ᵏ` in all 21 cases; `n = 3`: `0, 3, 2, 1`; `8 = 2·4` | holds | none |
| Scope, reversion coefficients | `k = −1` in the integer powers | `s[Xˢ]f⁻¹ = −[Xˢ⁺¹]φˢ`; `F₁ = f₁`, `F₂ = f₂ + f₀f₁`, `F₀ = f₀` | agrees with AsymptoticExpansions 2.3 | none |

- Source locators checked against the text: 9, all in Gessel2016 (arXiv v1): the coefficient-ring convention of §1.1 (line 35), Theorem 2.1.1 with (2.1.1) and (2.1.4) (lines 86–98), (2.1.7) and (2.1.9) (lines 119–124), the residue proof of §4.1 (lines 1488–1508), Lemma 4.5.1, Lemma 4.5.2 and its application (lines 1682–1709). Each supports the statement as the README qualifies it, except as in C02. Journal page numbers not checked.
- Library declarations opened at the pin: Mathlib `PowerSeries.substInvOfIsUnit`, `constantCoeff_substInvOfIsUnit`, `coeff_one_substInvOfIsUnit`, `subst_substInvOfIsUnit_left`, `eq_substInvOfIsUnit_of_subst_eq_X` (it takes `P.subst Q = X`, as the route of 4.1 uses it), `coeff_subst_finite'`, `map_subst`, `binomialSeries`, `binomialSeries_coeff`, `LaurentSeries.derivative`; Tau Ceti `MvPowerSeries.primitive` (coefficient `(n i : ℚ)⁻¹ • coeff (n − eᵢ)`), `pderiv_primitive`, `coeff_primitive_pderiv`, `eq_primitive_iff`, `TauCeti.LaurentSeries.substAlgHom`, `substAlgHom_comp_substAlgHom_apply`, `substAlgHom_X`, `coeff_neg_one_substAlgHom_mul_derivative` (no characteristic hypothesis), `LaurentSeries.coeff_neg_one_derivative`, `PowerSeries.map_substInvOfIsUnit`, `logOf_mul`, `logOf_inj`, `subst_exp_logOf`, `logOf_subst_exp`, `exists_pow_eq_of_constantCoeff_eq_pow` (field, `(n : K) ≠ 0`, existence only, as 1.3 says).
- Duplication at the pins: no Lagrange inversion, Lagrange–Bürmann, formal powers, Fuss–Catalan numbers, tree function, plane trees, Łukasiewicz paths, rooted forests, Jacobian at the origin, or formal inverse or implicit function theorem in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 25 section citations in 12 roadmaps on main, each found with the cited content (BienaymeGaltonWatsonTrees 1.1, 2.1, 2.4, 2.6, 3.5, 4.1; LaplacianSpectraAndSpanningTrees 2.1, 2.2; SpanningTreesAndShortestPaths 5.1, 5.2; BranchingProcessesAndRandomGraphs 1.1; FormalLaurentPuiseux 1.3, 2.1, 3.1, 5.2; AsymptoticExpansions 1.4, 2.3; ReducibilityIdealsAndUltrafilterPatching 4.8; SpecialFunctionsStruve 6.2, 6.3; ColemanPowerSeries 2.16; RungeKuttaOrderTheoryAndBSeries 2.4; DiophantineApproximationAndTranscendence 5.1, 5.3; SpecialFunctionsOrthogonalPolynomialsGeneral 10.3), and §5.2 of the open AnalyticCombinatoricsSingularityAnalysis. The nine local copies agree with the definitions in the two suppliers' `Suggested.lean`. The three consumers' citations of 1.1, 4.1, 4.3 and 7.2 were found at their open heads.
- Dependency check: `depcheck: 50 roadmaps, 246 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` exit 0, 50 `sorry` warnings, no other warning and no error. Signatures read against the README: every hypothesis is an explicit binder or an instance the statement uses; none lost. One-tactic probe (`simp`, `rfl`, and the two hand-written steps of C01) on a copy: 2 of 50 close.
- Pull request text read against the head: counts (63 statements, 50 open, 13 proved, 9 owned definitions, 9 copies), pins (`1b1ccf4`, `2fd255d`), layers, suppliers and consumers all agree; nothing to correct.
- Downstream use: Lagrange inversion with its power corollary, as cited by BellPolynomialsAndRiordanArrays 3.1 and FiniteOperatorCalculus 5.3, 5 clauses: `φ, H` arbitrary over a commutative ring → Mathlib `PowerSeries`; `f` → 4.1 `lagrangeSolution` with `eq_lagrangeSolution`; `H(f)` → Mathlib `subst` with `constantCoeff_lagrangeSolution`; `H′` → Mathlib derivative; `n ≥ 1` → hypothesis. In `Suggested.lean`; the power corollary is prose, the case `H = Xᵏ`.
- Downstream use: residue form for a compositional inverse, 6 clauses: `g(0) = 0`, `[X¹]g` unit → hypotheses; `ḡ` → Mathlib `substInvOfIsUnit`; `H(ḡ)` → 4.5 `substOfIsUnit` with `isUnit_coe_substInvOfIsUnit`; `H′` → Mathlib `LaurentSeries.derivative`; `g⁻ⁿ` → unit by `isUnit_coe_of_isUnit_coeff_one`; `n ∈ ℤ` → binder. In `Suggested.lean`.
- Downstream use: `powOf` with its laws, as cited by EulerAndNorlundPolynomials, 3 clauses: `ℚ`-algebra → binder; `exp`, `logOf` → Mathlib; exponent, product, derivative and substitution laws → 1.1. In `Suggested.lean`.

Overlap check: read SymbolicMethodAndCombinatorialClasses, EulerAndNorlundPolynomials, BellPolynomialsAndRiordanArrays, HadamardProductsAndDFiniteSeries, FiniteOperatorCalculus (open), BienaymeGaltonWatsonTrees, ExponentialFormulaAndLabelledStructures, FormalLaurentPuiseux (main); nothing shared: `lagrangeSolution`, `powOf` and the formal tree function are owned here and cited by the three open consumers; the cycle lemma on natural-number words, the coding of forests and the count by type are BienaymeGaltonWatsonTrees'; Laurent substitution and residues over a field are FormalLaurentPuiseux's; ExponentialFormulaAndLabelledStructures says it does not treat Lagrange inversion; the tree functions of AnalyticCombinatoricsSingularityAnalysis 5.2 are convergent series with nonnegative real coefficients, an analytic statement. A search of all open heads and main for Lagrange inversion, Lagrange–Bürmann, Fuss–Catalan, the tree function and the declared names found no second owner.

Source independence: 7 passages compared with 1 source (Gessel2016: the statements of 4.1, 4.3, 4.4 and 4.6, the routes of 4.2 and 5.3, the statement of 5.3), none shared; largest share Stanley EC2, 15 of 53 layer locators; its text and table of contents could not be read, so the contents were compared with Gessel's (forms, applications, proofs: no one-to-one mapping onto the seven layers) and with Stanley EC2 only through the sections the README cites from it (5.3 and 5.4, which reach Layers 4, 5 and 7).

Research link: the headline targets are the forms of Lagrange inversion surveyed in Gessel (2016) and Good's multivariate formula (Good 1960); the open roadmaps BellPolynomialsAndRiordanArrays and FiniteOperatorCalculus use 4.1, 4.3 and 7.2 for Riordan arrays and Rota's operator calculus. Rests on Gessel2016 §§2 and 4 and on those roadmaps' supplier contracts.

## Not verifiable

- Stanley, *Enumerative Combinatorics* Vol. 2, 2nd ed. (15 locators; sampled 4.2, 4.5, 4.6, 5.2, 7.1): a book, not in the texts held for this roadmap.
- Goulden–Jackson, *Combinatorial Enumeration* (12 locators; sampled 1.2, 2.2, 4.1, 4.4, 6.1): a book, not held.
- Graham–Knuth–Patashnik, *Concrete Mathematics* (9 locators; sampled 5.1, 7.1): a book, not held.
- Sambale, journal version (6 locators; sampled 1.2, 3.2): paywalled and recorded as cited by locator alone; the References now state that its numbers and pages are the journal's, which was not checked.
- Stanley EC1 Example 1.1.11 (sampled 2.2), Lando Theorem 5.10 (sampled 2.3), Kauers–Paule Theorem 2.9, Good 1960 Theorems 9 and 10: not held.
- Journal page numbers of Gessel (2016): only arXiv v1 was read; theorem, lemma and equation numbers are those cited.
- The statement that lean-COMB at commit 8341dcc proves most of the roadmap: the repository was not opened.
- 3.1 (sampled) carries no source locator; it is a definition and a chain rule proved by the stated route, checked by computation only.

Automatic checks set aside as false positives: the check that every backticked name of the roadmap's own is declared in the Lean file flagged a Mathlib lemma on the finiteness of substitution sums whose name ends in a prime; it exists at the pin in Mathlib's power-series substitution file and the file pins it by `#check`.

## Source issues

- **Gap** in Gessel2016 at Theorem 2.1.1 (arXiv v1 p. 2): the source says the kernel may be any power series while the test series are Laurent and `n` any integer; it should require a nonzero constant term of the kernel for Laurent test series, as its next paragraph assumes; affects nothing.

## For the human reviewers

- **Not tested.** Stanley EC2 (2nd ed.) has the largest share of the locators (15 of 53) and could not be read: wording and arrangement were not compared against it. Goulden–Jackson (12) and Graham–Knuth–Patashnik (9) were not read either.
- **Licence.** The README (*Prior formalization*) says the author's repository lean-COMB (stated Apache-2.0, commit 8341dcc) proves most of the roadmap, and `Suggested.lean` shares declaration names with it (for example `lagrangeSolution_eq`, `map_lagrangeSolution`, `existsUnique_subst_eq_zero`); the repository was not opened.
