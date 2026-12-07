# Review of StirlingLahAndBellNumbers (pull request #4336 at a96f487)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the number of cycles of a permutation (fixed points counted), its invariance lemmas and the sign formula of 3.1 are already in the pinned Tau Ceti as `TauCeti.orbitCount`, the realisation of BelyiMaps 0.5 on main, and the roadmap defines and states them again without citing either. Every identity, Check and negative control was recomputed and none is false; `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and four format notes, none blocking. None of the six cited books could be read from a legal place, so no source locator was checked against its text; that, and the textbook scope, are left to the human reviewers.

## R01 (P2) — The number of cycles of 3.1, its API and the sign formula are already in the pinned Tau Ceti as `TauCeti.orbitCount` (BelyiMaps 0.5), and are defined and stated again here without a citation

An implementer of 3.1 would build a second definition of the same number, with a second copy of five lemmas, beside the one the library and a roadmap on main already have; and a reader of 3.1 is told the opposite of the facts ("the statement for `numCycles` is owned here as API", README line 282; "Layer 3 uses Layer 1 … and Mathlib", line 350).

At the pinned Tau Ceti (2fd255d), `TauCeti/GroupTheory/Perm/OrbitCount/Basic.lean` declares `TauCeti.orbitCount σ`, the number of classes of `Equiv.Perm.SameCycle σ`, and proves `Equiv.Perm.orbitCount_eq_card_parts_partition` (`orbitCount σ = σ.partition.parts.card`, which is word for word the body of `Equiv.Perm.numCycles`), `TauCeti.orbitCount_one`, `TauCeti.orbitCount_conj`, `Equiv.Perm.orbitCount_le_card`, `Equiv.orbitCount_permCongr` and `Equiv.Perm.sign_eq_neg_one_pow_card_sub_orbitCount` (`sign σ = (-1)^(card α - orbitCount σ)`). These are `numCycles_one`, `numCycles_conj`, `numCycles_le_card`, `numCycles_permCongr` (the lemma `Suggested.lean` proves) and `sign_eq_neg_one_pow_numCycles`. BelyiMaps on main, 0.5 "Cycle data", states the cycle count with fixed points and the sign identity and names these declarations on its `*Tau Ceti:*` line. The README mentions neither `orbitCount` nor BelyiMaps.

The smallest change: in 3.1 cite BelyiMaps 0.5 and the Tau Ceti declarations for the definition, the identity, conjugation, the bound, relabelling and the sign (a `### From Tau Ceti` entry and a line under "Consumed, not restated"), drop `Equiv.Perm.numCycles` and those five statements from `Suggested.lean`, and state the count, which nobody has, on the library's carrier. This elaborates at the pins with `import TauCeti.GroupTheory.Perm.OrbitCount.Basic`:

```lean
theorem card_orbitCount_eq_stirlingFirst {α : Type*} [Fintype α] [DecidableEq α] (k : ℕ) :
    Nat.card {σ : Equiv.Perm α // TauCeti.orbitCount σ = k} =
      Nat.stirlingFirst (Fintype.card α) k := by
  sorry
```

The route of the count then transports along `Fintype.equivFin` by `Equiv.orbitCount_permCongr`; the Checks of 3.1 stand as they are. The pull request's "Ownership" paragraph needs the same sentence.

## C01 — The description calls ExponentialFormulaAndLabelledStructures an open pull request that must merge first; it is on main

The description lists it under "Open PRs" ("ExponentialFormulaAndLabelledStructures (#3561, checked at head 6386894)"), has the line "depends on: #3561", and the generated `depends-on` block repeats it. Main now carries that roadmap, with the sections 1.1, 2.1, 2.2 and 2.3 as the README cites them (I resolved each). The text that would be right: list it under "On main" with the two other suppliers and drop the dependency; the `depends-on` block then has nothing to list.

## C02 — Eleven statements of `Suggested.lean` hold by `rfl` or one `simp`, so they ask an implementer for nothing

On a copy of the file, `rfl` or `simp` with the definition unfolded closes `signedStirlingFirst_zero`, `signedStirlingFirst_zero_succ`, `signedStirlingFirst_succ_zero`, `signedStirlingFirst_eq_zero_of_lt`, `Nat.lah_zero`, `Nat.lah_zero_succ`, `Nat.lah_succ_zero`, `Nat.lah_succ_succ` (the four defining equations of `Nat.lah` are its equation lemmas), and `Equiv.Perm.numCycles_eq_card_cycleType_add`, `numCycles_one`, `numCycles_conj` (these three leave with R01 or become one-line consequences of `Equiv.Perm.orbitCount_eq_card_parts_partition`). The other 38 admitted statements stay open under the same probe. If the boundary values are kept as sanity checks of the definitions, say so in their docstrings; otherwise the README items of 1.1 and 6.1 already carry them and the Lean copies can go.

## C03 — The Summary lists the expansion of powers in rising factorials among the results proved, but it is stated nowhere in `Suggested.lean`

The Summary (line 12) gives `Xⁿ = ∑ₖ (-1)^(n-k) S(n, k) X^(k↑)` over every ring beside the falling form; 1.3 then calls it a prose corollary, and "Scope and ownership" says the Lean file "is not an exhaustive acceptance test". A reader matching the Summary to the Lean file finds one of its statements missing. It is statable at the pins in four lines (this elaborates):

```lean
theorem X_pow_eq_sum_stirlingSecond_mul_ascPochhammer {R : Type*} [Ring R] (n : ℕ) :
    (Polynomial.X ^ n : Polynomial R) = ∑ k ∈ Finset.range (n + 1),
      ((-1) ^ (n - k) * (Nat.stirlingSecond n k : Polynomial R)) * ascPochhammer R k := by
  sorry
```

Either state it, or take it out of the Summary's list and leave it with the corollaries of 1.3. The sentence about the acceptance test would then read that the file states every headline of the Summary.

## N01 — `Suggested.lean` opens with `module` and 24 `public import Mathlib.<submodule>` lines; the house form is the single line `import Mathlib` followed by the `TauCeti.*` modules used. `TauCeti.NumberTheory.Padics.MahlerBasis.Polynomial` and `TauCeti.Probability.Distributions.Poisson.Basic` are imported only for a `#check`.

## N02 — The last section of `Suggested.lean` ("Supplier contracts: declarations named in the README") holds some eighty `#check` lines and no declaration: it is a catalogue of names, which the README's supplier contracts already are.

## N03 — The counting forms after 3.1 (`∑_σ y^(numCycles σ) = y^(n↑)`) are derived from 1.2, which the `*Needs:*` line of 3.1 does not list (it lists 1.1 only).

## N04 — The README names its first supplier only as "the roadmap on the exponential formula and labelled structures"; now that it is on main it can be cited by name and link, as the other two suppliers are.

## Questions for the author

- GKP's table of generating functions for special numbers: is it Table 351 on p. 351 rather than "Table 352 … p. 352" (4.1, 4.2, 4.3, References)? I recall 351 but had no legal copy to check.
- Stanley's Proposition 1.4.4 with (1.37) is cited here at p. 33 (4.5) and by ClassicalArithmeticCompletion 2.39 on main at p. 40. Are these the printed second edition and the author's online version? If so, would you say in References which pagination the page numbers follow? I could not open either.

## Verified sound

Values computed by hand and by a brute-force script (permutations, maps and set partitions up to size 6, recurrences up to 9, exact rationals for series up to `X⁸`).

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 recurrence, boundary, triangle | `n ≤ 8`, `k ≤ 9`; `k = n`, `k > n` | `s(3,·) = (0,2,-3,1)`; `s(n+1,n+1) = 1 = s(n,n) - n·0`; `k > n`: `0 = 0` | holds | none |
| 1.2 coefficients of factorial powers | `n = 3, 4`; index reversal | `X^(3↑) = X³+3X²+2X`; `X^(4↓) = X⁴-6X³+11X²-6X`; `[X]X^(3↑) = 2 ≠ 3` | holds | none |
| 1.3 powers in falling factorials | `n = 0, 2, 3` | `n = 3`: `X + 3(X²-X) + (X³-3X²+2X) = X³`; `n = 0`: `1 = 1` | holds | C03 (rising form) |
| 1.4 orthogonality, both orders | `n, m ≤ 8`; `(3,1)` | `1·1 + 3·(-1) + 1·2 = 0`; unsigned sum `1+3+2 = 6` | holds | none |
| 1.4 coordinates; inversion | `f = X²+1`; `a = 1`, `b = ϖ` | coordinates `(1,1,1)`; `∑ s(3,k)ϖₖ = 2 - 6 + 5 = 1` | holds | none |
| 2.1 binomial recurrences | `n ≤ 8`, `m ≤ 9`; `n = 0` | `S(4,2) = 3+3+1 = 7`; `[4 2] = 2+6+3 = 11`; `S(1,2) = 0 = S(0,1)` | holds | none |
| 2.2 special values | `n = 0, …, 6` | `2ⁿ-1 = 0,1,3,7,15,31,63`; `n!Hₙ = 0,1,3,11,50,274,1764`; truncated `2⁰-1 = 0 = S(1,2)` | holds | none |
| 2.3 power sums | `m < 7`, `n < 9`; `m = 0` | `m=2,n=4`: `14 = 6 + 8`; `m = 0`: `n = n` | holds | none |
| 3.1 sign, count | `Fin n`, `n ≤ 5`, all permutations; `Fin 0` | counts on `Fin 3`: `(0,2,3,1)`; signed on `Fin 4`: `(0,-6,11,-6,1)`; `Fin 0`: `1 = [0 0]` | holds | R01 (carrier) |
| 3.2 surjections | `n ≤ 5`, `k ≤ 4`; empty domain or codomain | `(3,2)`: `6 = 2·3`; `(0,0)`: `1 = 1`; `(2,0)`: `0 = 0`; `(0,2)`: `0 = 0` | holds | none |
| 4.1 column to bivariate | `[n k]`, `y = -1`; `L = 1` control | `n!`-scaled coefficients `1,-1,0,…` of `1 - X`; `k > n` forced `0`; control satisfies hypothesis, left side `1` | holds | none |
| 4.2 first-kind egf, signed and unsigned | `k ≤ 4`, to `X⁸`; `k = 0` | `k=2,n=3`: `2·3/6 = 1 = 2·(1/2)`; `[X²]log(1+X) = -1/2` vs `[2 1]/2 = 1/2` | holds | none |
| 4.3 rational generating function | `k ≤ 4`, to `X⁸`; `k = 0` | `k = 0`: `1·1 = 1`; `k = 1`: `(X+X²+⋯)(1-X) = X` | holds | none |
| 4.4 symmetric-function forms | `n ≤ 6`, `j ≤ n`; `k ≤ 4`; `k = 0` | `e₂(0,1,2,3) = 11 = [4 2]`; `h₂(1,2) = 7 = S(4,2)`; `e₂(1..4) = 35 = [5 3]`; `n=0,j=1`: `1 ≠ 0` | holds with `j ≤ n` | none |
| 4.5 Eulerian to Stirling | `n ≤ 6`, `m ≤ n`; `n = 0`; `m > n` | `(3,2)`: `6 = 0+4+2`; `(0,0)`: `1 = 1`; `(1,2)`: `0` vs `1` | holds with `m ≤ n` | none |
| 4.5 Worpitzky, polynomial form, against supplier 2.39(d) | `n ≤ 6`, `x ≤ 7`; `n = 0` | `n = 2`: `C(x,2)+C(x+1,2) = x²`; reindexing `k = n-1-j` gives the supplier's `C(n+q-j,n)` | agree | none |
| 5.1 row sums | `n ≤ 11` | `ϖ₀..₁₀ = 1,1,2,5,15,52,203,877,4140,21147,115975`; `ϖ₄ = 0+1+7+6+1` | holds | none |
| 5.2 Dobiński at real `r` | `(n,r) = (0,1), (2,1), (3,2), (2,-1)` | `2.71828… = e`; `5.43656… = 2e`; `162.5592341764743 = 22e²`; `≈ 0 = e⁻¹(-1+1)` | holds | none |
| 5.3 congruence for prime powers | `p ∈ {2,3,5,7}`, `m ≤ 2`, `n ≤ 11`; modulus 4 | `p=3,m=2,n=0`: `21147 ≡ 0 ≡ 3`; reading `ϖ(pm)`: `203 ≡ 2`; mod 4: `3 ≠ 2` | holds | none |
| 6.1 Lah recurrence, closed form, bridge | `n, k ≤ 8`; `k = 0`; `n < k` | `L(4,·) = (0,24,36,12,1)`; `L(n+1,n) = n(n+1)`, at `n = 0`: `0`; division form at `(1,0)`: `1 ≠ 0` | holds | none |
| 6.2 ordered-block partitions | sets of size `≤ 5`; `s = ∅` | counts equal `L(n,k)`; totals `1,1,3,13,73,501,4051`; `∅`: `1 = L(0,0)` | holds | none |
| 6.3 inverse relations, Stirling product | `n, m ≤ 8` | `(2,1)`: `0 - 2 + 2 = 0` and `2 - 2 = 0`; `L(5,2) = 240`; reversed product `250` | holds | none |
| 6.4 Lah egf | `k ≤ 4`, to `X⁸` | `k=2,n=3`: `2·6/6 = 2 = [X³]X²(1+2X+⋯)` | holds | none |
| Definition of `signedStirlingFirst` against `(-1)ᵏ[n k]` | `(3,1)` | `2` vs `-2`; excluded by `coeff_descPochhammer` | determined | none |
| Definition of `numCycles` against `card cycleType` | `Fin 3` | `(0,2,3,1)` vs `(1,5,0,0)`; equals library `orbitCount` by `orbitCount_eq_card_parts_partition` | determined | R01 |
| Local copies of supplier definitions | `egf`, `Complex.lah`, Eulerian numbers | bodies of `egf` and `Complex.lah` equal the suppliers' `Suggested.lean` text; `A(3,·) = (1,4,1)`, `A(0,0) = 1` as supplier 2.18 | agree | none |

- Downstream use: orthogonality and inversion (README "Downstream consumers", first two bullets), 4 clauses: `S(n,k)` → Mathlib `Nat.stirlingSecond`; `s(n,k)` → 1.1; finite sums over `k ≤ n` → `Finset.range`; commutative ring → binder of `forall_eq_sum_stirlingSecond_iff`.
- Downstream use: permutations of an `n`-element type with `k` cycles number `[n k]` (Summary), 3 clauses: finite type with decidable equality → binders; number of cycles → `TauCeti.orbitCount` at the pin (R01), the statement given in R01 elaborates; `[n k]` → Mathlib `Nat.stirlingFirst`.
- Downstream use: column generating functions of `s`, `[· ·]`, `L` (consumed by BellPolynomialsAndRiordanArrays 5.4, 6.4 at its open head), 4 clauses: `egf` → supplier 1.1, local copy; `log(1/(1-X))` → Mathlib `PowerSeries.logOf (mk 1)`; `log(1+X)` → Mathlib `PowerSeries.log`; `ℚ`-algebra → section binders, present in the elaborated types.
- Source locators checked against the text: 0 of 48 (no cited text could be read legally).
- Library declarations opened at the pins: Mathlib `Combinatorics/Enumerative/Stirling.lean` and `Bell.lean`, `PowerSeries.logOf` (`RingTheory/PowerSeries/Log.lean`), `Equiv.Perm.parts_partition`; Tau Ceti `OrbitCount/Basic.lean` (7 declarations), `PowerSeries.logOf_eq_mk_iff`, `PowerSeries.derivative_mk_inv_smul`, `sum_Ico_descPochhammer_eval`, `mk_aeval_hsymm_eq_prod_mk_pow`, `hasSum_descFactorial_poissonMeasure`; all 80 names of the `#check` section elaborate. No `lah`, Eulerian number, surjection count or Stirling coefficient lemma at either pin.
- Cross-roadmap citations resolved on main: ExponentialFormulaAndLabelledStructures 1.1, 2.1, 2.2, 2.3; ClassicalArithmeticCompletion 2.18, 2.39(b), (d); SpecialFunctionsGamma 4.3 (statement over `ℂ`, recurrence used in its route only, as the README says).
- Elaboration: `Suggested.lean` elaborates, 49 `sorry` warnings, no error, no `set_option`, no sorry'd data. `#check`-level comparison of the 58 elaborated types with the README: no binder lost (the one flagged, on the surjection count, declares its own types and needs no decidable equality).
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is last in the merge order; its three suppliers are on main.
- One-tactic probe: 11 of 49 admitted statements close (C02).
- Changes outside the folder: none.

Overlap check: read EulerAndNorlundPolynomials, FiniteOperatorCalculus, BellPolynomialsAndRiordanArrays, SymbolicMethodAndCombinatorialClasses, FormalLagrangeInversion (open), ExponentialFormulaAndLabelledStructures, SpecialFunctionsOrthogonalPolynomialsGeneral (main); the first three cite this roadmap as a supplier and own nothing it states; set partitions counted by `S(n,k)` and the second-kind and Bell exponential generating functions: owner ExponentialFormulaAndLabelledStructures, cited here; the number of cycles with fixed points and its sign identity: owner BelyiMaps 0.5 (main), not cited here (R01).

Source independence: 0 passages compared with 0 sources (no cited text could be read from a legal place); largest share GKP, 16 of 48 locators; contents not compared with GKP: its table of contents was not opened.

Research link: none found. The README cites six textbooks and no research article; its "Downstream consumers" names Riordan arrays and Bell polynomials, umbral calculus, and Euler and Nörlund polynomials, which are three open roadmaps. The line rests on the README.

## Not verifiable

- [GKP] Graham–Knuth–Patashnik, all 16 locators (1.2, 1.3, 1.4, 2.1, 2.2, 3.1, 3.2, 4.1, 4.2, 4.3, 4.5, 6.1): no legal copy found by the sources service.
- [St] Stanley, EC1, all 11 locators (1.2, 1.3, 1.4, 3.1, 3.2, 4.3, 4.4, 4.5): the service found no legal copy and did not accept the author's page from the URL alone.
- [Ch] Charalambides, all 9 locators (1.1, 4.2, 4.4, 6.1, 6.3, 6.4): no legal copy found.
- [Co] Comtet, all 7 locators (4.1, 4.3, 4.4, 5.1, 5.2, 5.3, 6.3), including the exercise cited for Touchard's congruence for prime powers: resolves only to a paywalled page.
- [MS] Mansour–Schork, both locators (5.2): publisher page in no licence class.
- [Ai] Aigner, all 3 locators (6.1, 6.2, 6.3): no legal copy found.
- So for each target of the sample (1.1, 1.2, 1.4, 2.2, 3.1, 3.2, 4.1, 4.2, 4.4, 4.5, 5.1, 5.2, 5.3, 6.2, 6.3) the mathematics was recomputed, and the theorem number, page and hypotheses in the source were not checked.
- The description's statements about Tau Ceti after the pin, lean-COMB and atlas-lean: not opened.

Automatic checks set aside as false positives: the list of 23 Lean names "found nowhere" in the pinned libraries consists of this roadmap's own declarations (`Nat.lah`, `Equiv.Perm.numCycles` and their lemmas), which `Suggested.lean` declares.

## Source issues

- none

## For the human reviewers

- **Not tested.** GKP has the largest share of the locators (16 of 48); neither its text nor its table of contents was read, and no other cited book was either, so wording and arrangement were compared with no source.
- **Scope.** All six sources are textbooks (README, References); the headline theorems are classical identities of the Stirling, Bell and Lah numbers, and the README names no research article that uses them.
- **Licence.** The README ("Prior formalization") says the author's lean-COMB (Apache-2.0, commit 8341dcc) proves most targets and lists declarations there with the names used in `Suggested.lean` (`coeff_ascPochhammer`, `X_pow_eq_sum_stirlingSecond_mul_descPochhammer`, …); the repository was not opened.
- **Pin.** The description says Tau Ceti after the pin already has `Nat.lah` with most of 6.1, the evaluated form of 1.3, the Lah expansions over every ring and the Eulerian numbers; at the pin none exists, so these become citations at the next pin bump.
