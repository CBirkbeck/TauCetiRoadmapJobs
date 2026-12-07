# Review of StirlingLahAndBellNumbers (pull request #4336 at ae4c98c)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every identity, Check and negative control was recomputed and none is false; the proof routes of 3.1, 4.2, 4.4 and 5.3 were checked step by step against the library lemmas they name; `Suggested.lean` elaborates with 29 `sorry` warnings and nothing else, and no admitted statement closes in one tactic. There are no small corrections and three format notes, none blocking. None of the six cited books could be read from a legal place, so no source locator was checked against its text; that, the textbook scope, and the Tau Ceti declarations the description reports after the pin are left to the human reviewers.

**Earlier findings.** R01 (the cycle count restated beside `TauCeti.orbitCount`): repaired. 3.1 now reads "The number of cycles and its API are not owned here", the count is stated on `TauCeti.orbitCount`, BelyiMaps 0.5 has a supplier subsection, and `Equiv.Perm.numCycles` with its five lemmas is gone from the Lean file. C01 (ExponentialFormulaAndLabelledStructures called an open pull request): repaired, the description lists it under "On main" with no dependency. C02 (statements closing by `rfl` or `simp`): settled by the option offered, the sixteen API statements are proved and marked "Proved API", and the README says they are not targets. C03 (rising-factorial expansion absent): repaired, `X_pow_eq_sum_stirlingSecond_mul_ascPochhammer` is stated and 1.3 gives its route. N01 (imports): repaired. N02 (`#check` catalogue): partly, see N03. N03 (3.1 `*Needs:*`): repaired, 1.1 and 1.2 are listed for the prose corollaries. N04: repaired.

## N01 — Two dependency lines say more than the layers use

"Layer 1 uses Mathlib and Tau Ceti only" (Dependencies of Layer 1, line 206), but no `*Needs:*` line of 1.1–1.4 names a Tau Ceti declaration: Layer 1 uses Mathlib only. In 5.1 the `*Needs:*` line lists 1.4 beside 2.1 for the row-sum headline, whose route uses 2.1 and `Nat.bell_succ` alone; 1.4 serves only the prose corollary `∑ⱼ s(n, j) ϖⱼ = 1` and could be listed with the other corollary input.

## N02 — Three declarations carry two conclusions under one `∧`

`egf_stirlingFirst`, `hasSum_pow_mul_pow_div_factorial` and `sum_neg_one_pow_mul_lah_mul_lah` each state two results as a conjunction, so a consumer who wants the signed generating function, Dobiński's formula at `r = 1` or the second inverse relation has to project. Two theorems each would be usable directly; the README's "each with every conclusion the README attaches to it" would still hold.

## N03 — The `#check` lines at the end of each layer are a list of names

Some seventy `#check` lines pin supplier declarations "that no statement of this file uses". They do confirm that each name in the README exists at the pins, which the elaboration shows, but the README's supplier contracts already carry the list; the file would lose nothing as an acceptance test without them.

## Verified sound

Values computed by hand and by a script (exact integers and rationals; brute force over permutations up to size 6, maps, set partitions up to size 6; series to `X⁸`; floating point for 5.2).

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 definition, recurrence, triangle | `n ≤ 7`, `k ≤ n + 1` | `s(3,·) = (0,2,-3,1)`; `(-1)ᵏ[3 1] = -2 ≠ 2`; row sums `1,1,0,0,0` | holds; proved in Lean | none |
| 1.2 coefficients of factorial powers | `n ≤ 7`, all `k ≤ n + 1` | `X^(3↑) = X³+3X²+2X`; `X^(4↓) = X⁴-6X³+11X²-6X`; `k > n`: `0 = 0` | holds | none |
| 1.3 powers in falling and rising factorials | `n ≤ 7`; `n = 0` | `n=3`: `X+3(X²-X)+(X³-3X²+2X) = X³`; `n=2`: `(X²+X)-X = X²`; `n=0`: `1 = 1` | holds | none |
| 1.4 orthogonality, both orders; inversion | `n ≤ 7`, `m ≤ 8` | `(3,1)`: `1-3+2 = 0`; unsigned `6`; `∑ s(3,j)ϖⱼ = 2-6+5 = 1` | holds | none |
| 1.4 coordinates | `f = X²+1`, `N = 2` | coefficients `(1,0,1)` give `(1, 1, 1)` | holds | none |
| 2.1 binomial recurrences | `n ≤ 7`, `m ≤ 8`; `n = 0` | `S(4,2) = 3+3+1`; `[4 2] = 2+6+3 = 11`; unshifted `7 ≠ 1` | holds | none |
| 2.2 special values | `n = 0..7` | `2ⁿ-1 = 0,1,3,7,…` (no truncation at `n = 0`); `3!H₃ = 11 = [4 2]` | holds | none |
| 2.3 power sums | `m < 7`, `n < 9`; `m = 0` | `(2,4)`: `14 = 6+8`; `m = 0`: `n = n`; lower endpoint `0^((j+1)↓) = 0` | holds | none |
| 3.1 count on `TauCeti.orbitCount` | all permutations of `0..6` points | size 3: `(0,2,3,1)`; size 0: `1 = [0 0]`; size 4 signed: `(0,-6,11,-6,1)` | holds | none |
| 3.1 route | `Option α` step | `i = none`: `k → k+1` cycles; `i = some a`: `n` choices, same count; total `[n k] + n[n,k+1]` | matches recurrence | none |
| 3.2 surjections, explicit formula | `n ≤ 5`, `k ≤ 4`, empty types | `(3,2)`: `6`; `(0,0)`: `1`; `(2,0)`: `0`; `(0,2)`: `0`; route: `(k+1)(k+1)!S(n,k+1)+(k+1)k!S(n,k)` | holds | none |
| 4.1 columns to bivariate | `[n k]` with `y = -1`; `L = 1` control | `n!`-scaled coefficients `1,-1,0,0,0` of `1-X`; control: hypothesis holds, left side `1` | holds; `constantCoeff L = 0` needed | none |
| 4.2 first-kind generating functions | `k ≤ 4` to `X⁸`; `k = 0` | `k=2,n=3`: `2·3/6 = 1 = 2·(1/2)`; `[X²]log(1+X) = -1/2 ≠ 1/2` | holds | none |
| 4.2 route | `logOf_eq_mk_iff` at `f = mk 1`, `s = 1` | `mk 1 · mk 1 = mk (n+1) = d/dX (mk 1)`; coefficients `0, 1, 1/2, 1/3` | route sound | none |
| 4.3 rational generating function | `k ≤ 4` to `X⁸`; `k = 0` | `k=0`: `1·1 = 1`; `k=1`: `(X+X²+⋯)(1-X) = X` | holds | none |
| 4.4 symmetric-function forms | `n ≤ 6`, `j ≤ n`, `k ≤ 4`; `n = 0`, `k = 0` | `e₂(0,1,2,3) = 11`; `h₂(1,2) = 7`; `k=0`: `δₙ₀` both sides; `(n,j) = (0,1)`: `1 ≠ 0` | holds with `j ≤ n` | none |
| 4.5 Eulerian to Stirling | `n ≤ 6`, `m ≤ n`; `n = 0`; `(1,2)` | `(3,2)`: `6 = 0+4+2`; `(0,0)`: `1 = 1`; `(1,2)`: `0` vs `1` | holds with `m ≤ n` | none |
| 4.5 series of `mᵈ`, Worpitzky | `d = 1..5`; `n ≤ 6`, `x ≤ 7`; `d = 0` | `d=2`: `X+X²`; `d=0`: `1` vs `0`; `n=2`: `C(x,2)+C(x+1,2) = x²`; supplier form agrees for `q ≤ 7` | holds, `d ≥ 1` needed | none |
| 5.1 row sums | `n ≤ 13` against Mathlib's recurrence | `1,1,2,5,15,52,203,877,4140,21147,115975`; `ϖ₄ = 0+1+7+6+1` | holds | none |
| 5.2 Dobiński at real `r` | `(n,r) = (0,1),(2,1),(3,2),(2,-1),(0,-2),(4,0),(1,-3)` | `2.718281828`; `5.436563657`; `162.5592341764743`; `0`; `0.135335283`; `0`; `-0.149361205` both sides | holds, `0⁰ = 1` | none |
| 5.3 congruence for prime powers | `p ∈ {2,3,5,7,11}`, `m < 4`, `n < 12`, index `≤ 60` | `ϖ₉ mod 3 = 0 = 3 mod 3`; `ϖ₆ mod 3 = 2`; `ϖ₄ mod 4 = 3 ≠ 2` | holds | none |
| 5.3 route | induction on `m` | `φ(X^(k↓)) = ∑ s(k,j)ϖⱼ = 1`; `φ(X^p q) = φ((X+1)q)`; step adds `φ(q)` | route sound | none |
| 6.1 recurrence, closed form, bridge | `n, k ≤ 10`; `k = 0`; `n < k` | `L(4,·) = (0,24,36,12,1)`; `L(5,2) = 240`; `Complex.lah` equals the cast on `11 × 11` values | holds | none |
| 6.2 ordered-block partitions | sets of size `≤ 6`; `s = ∅`; `k > n` | counts equal `L(n,k)`; totals `1,1,3,13,73,501,4051`; `∅`: `1`; `k > n`: `0 = 0` | holds | none |
| 6.3 inverse relations, Stirling product | `n ≤ 7`, `m ≤ 8` | `(2,1)`: `0-2+2 = 0`; unsigned `4`; `∑[5 j]S(j,2) = 240`; reversed `250` | holds | none |
| 6.4 Lah generating function | `k ≤ 4` to `X⁸`; `k = 0` | `k=2,n=3`: `2·6/6 = 2`; `k=0`: `1 = 1`; without `k!`: `1/2 ≠ 1` | holds | none |
| Local copies of supplier definitions | `egf`, `Complex.lah`, Eulerian numbers | bodies of `egf` and `Complex.lah` equal the suppliers' Lean text on main; `A(4,·) = (1,11,11,1)`, `A(0,0) = 1` as supplier 2.18 | agree | none |
| Conventions: `logOf` | Mathlib definition at the pin | `logOf f = (log A).subst (f - 1)`, so `logOf (mk 1) = log(1/(1-X))` | as the README says | none |

- Downstream use: orthogonality and Stirling inversion (README "Downstream consumers"; BellPolynomialsAndRiordanArrays 6.4 at its open head), 4 clauses: `S(n,k)` → Mathlib `Nat.stirlingSecond`; `s(n,k)` → 1.1; sums over `k ≤ n` → `Finset.range`; commutative ring → binder of `forall_eq_sum_stirlingSecond_iff`.
- Downstream use: `∑_σ y^(c(σ)) = y^(n↑)` (prose corollary of 3.1), 3 clauses: finite type with decidable equality → binders; `c(σ)` → `TauCeti.orbitCount` at the pin; `y^(n↑)` → Mathlib `ascPochhammer` evaluated. Written in a scratch copy over a commutative semiring; it elaborates with no further hypothesis.
- Downstream use: the bivariate Lah generating function `exp(yX/(1-X))` (4.1 corollary; BellPolynomialsAndRiordanArrays 6.4), 4 clauses: `egf` → supplier 1.1 copy; columns → `egf_lah`; step → `egf_sum_mul_pow_eq_exp`; `constantCoeff (X · mk 1) = 0` → `simp`. In the scratch copy the corollary is a one-line term from the two headlines, as the README says.
- Source locators checked against the text: 0 of 50 (no cited text could be read legally).
- Library declarations opened at the pins (Mathlib 1b1ccf4, Tau Ceti 2fd255d): Mathlib `Combinatorics/Enumerative/Stirling.lean` and `Bell.lean` (all declarations), `PowerSeries.logOf`, `PowerSeries.mk_one_pow_eq_mk_choose_add`, `PowerSeries.mk_add_choose_mul_one_sub_pow_eq_one`, `ascPochhammer_eval_neg_eq_descPochhammer`, `descPochhammer_mul`; Tau Ceti `OrbitCount/Basic.lean` (`orbitCount`, `orbitCount_pos`, `orbitCount_mul_comm`, `orbitCount_add_one_eq_of_semiconj`, `orbitCount_mul_swap_add_one`, `orbitCount_permCongr`, the sign formula), `PowerSeries.logOf_eq_mk_iff`, `PowerSeries.derivative_mk_inv_smul`, `TauCeti.mk_aeval_hsymm_eq_prod_mk_pow`, `TauCeti.sum_Ico_descPochhammer_eval`. No Lah number, Eulerian number, surjection count, signed Stirling number or Stirling coefficient lemma at either pin. Every library name in backticks in the README occurs in the Lean file and elaborates.
- Cross-roadmap citations resolved on main: BelyiMaps 0.5 (cycle count with fixed points, comparison with `Equiv.Perm.partition`, conjugation and transport, sign identity, and its `*Tau Ceti:*` line naming `TauCeti.orbitCount`); ExponentialFormulaAndLabelledStructures 1.1, 2.1, 2.2, 2.3; ClassicalArithmeticCompletion 2.18, 2.39(b), (d), 2.2; SpecialFunctionsGamma 4.3; SpecialFunctionsGeneralizedHypergeometric 3.4; PadicDifferentialEquationsAndRigidCohomology RD.1.11; PadicFunctionalAnalysis. At open heads: BellPolynomialsAndRiordanArrays 5.4, 6.4, EulerAndNorlundPolynomials 5.3, 7.1, FiniteOperatorCalculus 6.5 cite the sections the README says they do.
- Elaboration: `Suggested.lean` elaborates; 29 `sorry` warnings, no error, no other warning; no `set_option`, no sorry'd data, `theorem` throughout; imports are `Mathlib` and four `TauCeti.*` modules present at the pin. Elaborated types of `egf_sum_mul_pow_eq_exp`, `egf_stirlingFirst`, `card_withBlockOrders_eq_lah` and `stirlingFirst_eq_aeval_esymm` compared with the README: the `ℚ`-algebra binders are present, nothing lost.
- One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded) on a copy: 0 of 29 admitted statements close.
- Dependency check: `depcheck: 50 roadmaps, 246 edges, 0 problem(s)`; no UPWARD or CYCLE line. The four supplier roadmaps are on main. Automatic checks on this head: all passed. Changes outside the folder: none.

Overlap check: read EulerAndNorlundPolynomials, FiniteOperatorCalculus, BellPolynomialsAndRiordanArrays, SymbolicMethodAndCombinatorialClasses, FormalLagrangeInversion (open), ExponentialFormulaAndLabelledStructures, SpecialFunctionsOrthogonalPolynomialsGeneral (main); the first three cite this roadmap as a supplier and state nothing it owns; the column-to-bivariate step of 4.1: owner here, BellPolynomialsAndRiordanArrays says its row-polynomial corollary is an instance and cites 4.1; set partitions counted by `S(n,k)` and the second-kind and Bell exponential generating functions: owner ExponentialFormulaAndLabelledStructures, cited here; the number of cycles with its sign identity: owner BelyiMaps 0.5, cited here; complex Lah numbers and the expansions over `ℂ`: owner SpecialFunctionsGamma 4.3, cited here.

Source independence: 0 passages compared with 0 sources (no cited text could be read from a legal place); largest share GKP, 17 of 50 locators; contents not compared with GKP, whose table of contents was not opened. From the README's own locators the layers are not one to one with it: GKP (6.8)–(6.31), pp. 261–266, are spread over Layers 1, 2 and 3, and Layers 5 and 6 rest on other books.

Research link: none found. The README cites six textbooks and no research article. Nearest uses in texts read: the Lah closed form in the Checks of PadicDifferentialEquationsAndRigidCohomology RD.1.11 (Dwork exponential module) and the Lah expansions of SpecialFunctionsGamma 4.3; the line rests on those READMEs and on this README's "Downstream consumers".

## Not verifiable

- [GKP] Graham–Knuth–Patashnik, 17 locators (1.2, 1.3, 1.4, 2.1, 2.2, 3.1, 3.2, 4.1, 4.2, 4.3, 4.5, 6.1): the sources service found no legal copy. The statement that Table 352 is on p. 352 in the first printing of the second edition could not be checked.
- [St] Stanley, 11 locators (1.2, 1.3, 1.4, 3.1, 3.2, 4.3, 4.4, 4.5): no legal copy found by citation, and the service did not accept the author's page from its URL. The README gives pages of the printed second edition; ClassicalArithmeticCompletion 2.39 on main cites Proposition 1.4.4 at p. 40 where this README has p. 33, and neither pagination was checked.
- [Ch] Charalambides, 10 locators (1.1, 4.2, 4.4, 6.1, 6.3, 6.4): no legal copy found.
- [Co] Comtet, 7 locators (4.1, 4.3, 4.4, 5.1, 5.2, 5.3, 6.3), including Chapter V, Exercise 11, cited for the congruence for prime powers: resolves only to a paywalled page.
- [MS] Mansour–Schork, 2 locators (5.2): publisher page in no licence class.
- [Ai] Aigner, 3 locators (6.1, 6.2, 6.3): no legal copy found.
- So for every target of the sample (1.1, 1.2, 1.3, 1.4, 2.1, 2.2, 3.2, 4.1, 4.2, 4.5, 5.1, 5.3, 6.1, 6.3, 6.4) the mathematics was recomputed and the routes checked, and the theorem number, page and hypotheses in the source were not.
- The description's statements about Tau Ceti after the pin, lean-COMB and atlas-lean: not opened.

Automatic checks set aside as false positives: the list of sixteen Lean names "found nowhere" in the pinned libraries (`Nat.lah` and its lemmas, `Complex.lah`, `Finpartition.WithBlockOrders`, the two special values of 2.2) consists of declarations that `Suggested.lean` itself makes, or of the local copy of a supplier's definition.

## Source issues

- none

## For the human reviewers

- **Not tested.** GKP has the largest share of the locators (17 of 50); neither its text nor its table of contents was read, and no other cited book was either, so wording and arrangement were compared with no source.
- **Scope.** All six sources are textbooks (README, References); the headline theorems are classical identities of the Stirling, Bell and Lah numbers, and the README names no research article that uses them.
- **Licence.** The README ("Prior formalization") says the author's lean-COMB (Apache-2.0, commit 8341dcc) proves most targets, with declaration names that `Suggested.lean` also uses (`coeff_ascPochhammer`, `X_pow_eq_sum_stirlingSecond_mul_descPochhammer`, …); the repository was not opened.
- **Pin.** The description says Tau Ceti after the pin has `Nat.lah` with most of 6.1, the evaluated form of 1.3, the Lah expansions over every ring and the Eulerian numbers. At the pin none exists; after a pin bump these targets become citations.
