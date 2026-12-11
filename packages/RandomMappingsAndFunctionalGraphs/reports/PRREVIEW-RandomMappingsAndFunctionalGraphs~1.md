# Review of RandomMappingsAndFunctionalGraphs (pull request #5438 at 53c8d6c)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every identity of Layer 1 was recomputed by brute force over all maps for `n ≤ 5`, the series identities of Layer 2 and the constants of Layer 3 were recomputed by hand and numerically, every supplier section and library declaration the routes use was opened and states what is used, and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections (a page number, and an attribution with no reference) and one format note, none blocking. One question is left for a human: the host of Cameron's lecture notes could not be classified, so Joyal's bijection (1.7) was checked as mathematics but not against its cited source.

## C01 — Figure VII.7 of Flajolet–Sedgewick is on p. 462, not p. 463

In 1.4 (line 183) the means of the rho, cycle and tail lengths are cited as "Flajolet–Sedgewick, Figure VII.7, p. 463". In the authors' edition the figure stands at the top of the page headed 462, above the start of section VII.3.3 and equation (36) (FS lines 23499–23508); p. 463 carries Figure VII.8 and the prose that explains the table. The book itself refers to "Figure VII.7, p. 462" in Example VII.11. A reader sent to p. 463 finds the picture of a random mapping instead of the table.

Write "Figure VII.7, p. 462" in 1.4. The entry in the References ("(35)–(36) and Figure VII.7, pp. 462–463") is correct as it stands, and so is the bare "Figure VII.7" in 1.5.

## C02 — The count of connected maps is attributed to Katz, but no cited source mentions Katz

The Summary (line 17, "1.2; Katz") and the docstring of `card_connected` ("Katz; Flajolet–Sedgewick, (50)") credit Katz. Section 1.2 itself cites only Flajolet–Sedgewick (50), p. 130, and neither Flajolet–Sedgewick nor the Flajolet–Odlyzko preprint contains the name (searched in both texts), so a reader cannot follow the attribution.

Either add the paper to the References with a locator (presumably L. Katz, "Probability of indecomposability of a random mapping function", Ann. Math. Statist. 26 (1955); I did not open it) and cite it in 1.2, or drop the name in the two places.

## N01 — The module docstring counts three verbatim copies and lists four

The docstring of `Suggested.lean` says "Three definitions are verbatim local copies" and then names `treeFunction`, `egf`, `deltaDomain` and `deltaDomainAt` (the README and the description say four). "Four definitions, from three roadmaps" would agree with the file. The line comments "to be replaced by that declaration" above each copy describe a later edit rather than the mathematics; the docstrings beside them already say what the copies are.

## Verified sound

Adversarial table (values computed by this review; "brute force" is an enumeration of all `nⁿ` maps for `n = 1, …, 5`).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `mul_card_periodicPts_eq` | `n=3`, `C={0}`; by `k` for `n ≤ 5`; `n=0`; `k=0`, `k>n` | `3·3 = 1·1·9`; `n=3`: 9, 12, 6 maps, sum 27; `n=0`: `0·1 = 1·0·1`; `k>n`: `descFactorial = 0` both sides | holds | none |
| 1.2 `card_connected` | `n = 0,…,5` | 0, 1, 3, 17, 142, 1569 on all three sides; `n=0`: `0⁰·Q(0) = 0`, `0!·(empty sum) = 0`, no connected graph on the empty type | holds | none |
| 1.3 `sum_ncard_periodicPts`, `sum_numComponents` | `n ≤ 5` | cyclic totals 1, 6, 51, 568, 7845 `= nⁿQ(n) = n·#connected`; component totals 1, 5, 38, 390, 5049 `= ∑ C(n,k)(k−1)! nⁿ⁻ᵏ` | holds | none |
| 1.4 `card_lt_rhoLength`, `sum_rhoLength` | `n ≤ 5`, `x = 0`, all `k ≤ n+1` | `n=3`: 27, 18, 6, 0; `∑ρ = 51`, `∑μ = 39`, `∑λ = 12`; `n=1`: `2·1 = 1+1`, `0+1 = 1`; `k ≥ n`: `(n−1).descFactorial k = 0` | holds | none |
| 1.5 `sum_card_inDegree_eq`, limit | `n ≤ 5`, all `r`; `n=1` | `n=3`: 24, 36, 18, 3 (sum 81); `n=1`: `r=0` gives `1·1·0¹ = 0`, `r=1` gives `0⁰ = 1`; limit `(1/r!)·e⁻¹·1` | holds | none |
| 1.6 `card_idempotent` | `n = 0,…,5` | 1, 1, 3, 10, 41, 196; `n=0` uses `0⁰ = 1` | holds | none |
| 1.7 `exists_equiv_isTree_prod` | `n=1`, `n=2`; count | `n=1`: one map, one tree, `a=b`; `n=2`: `id ↦ (0,1)`, `swap ↦ (1,0)`, constants `↦ (0,0), (1,1)`; `nⁿ⁻²·n² = nⁿ` | holds; inverse construction checked by reading | none |
| 2.1 `egf_connected_and_components` | coefficients `n ≤ 5`; `k=0`; `k=2`, `n=2,3` | `[Xⁿ]K = 0, 1, 3/2, 17/6, 71/12, 523/40`; `k=0`: only the empty map has 0 components, egf `= 1 = K⁰`; `[X²]K² = 1`, `[X³]K² = 3` give 1 and 9 maps | holds | none |
| 2.2 `egf_sum_periodicPts_and_components` | degree ≤ 3 | `(X + 3X² + 17/2 X³)(1 − 2X − X² − X³) = X + X² + 3/2 X³`; `(X + 5/2 X² + 19/3 X³)(1 − X − X²) = X + 3/2 X² + 17/6 X³` | holds | none |
| 3.1 `exists_deltaDomain_treeFunction` | supplier instance `c n = 1/n!`, `τ = 1`; the disc inside the domain; `n=0` terms | `τ/φ(τ) = e⁻¹`, `(2e/e)^(1/2) = √2`; `Re(z/ρ − 1) < 0` on the disc so `|arg| > π/2 > φ₀`; `Re u^(1/2) ≥ sin(φ₀/2)|u|^(1/2)`; steps 4 and 6 re-derived | holds | none |
| 3.2 `ramanujanQ_isEquivalent` | `n = 3`; `n = 10², 10³, 10⁵` | `(3!/27)(1+3+9/2) = 17/9`; ratio `Q/√(πn/2)` = 0.97421, 0.99167, 0.99916; `Q − √(πn/2)` = −0.3232, −0.3301, −0.3330; `√(πn/2)/2 = √(πn/8)` | holds | none |
| 3.3 `sum_numComponents_isEquivalent` | `n = 6`; `n = 10², 10³, 10⁵`; the constant | `78960/46656 = 1.692`; mean `− ½ log n` = 0.6764, 0.6483, 0.6365; `½ log 2 + γ/2 = 0.6352`; `√(2πn)·n^(−1/2)/(2√(2π)) = 1/2` | holds | none |
| Scope: `Q(n) + θ(n) = n! eⁿ/(2nⁿ)` | definition of `TauCeti.ramanujanTheta` | `θ(n) = (n!/nⁿ)(eⁿ/2 − ∑_{k<n} nᵏ/k!)` and step 1 of 3.2 give the identity; `θ → 1/3` matches −0.3330 | holds | none |
| C01: page of Figure VII.7 | FS lines 23499–23566 | table under the head "462"; (36) on the same page; head "463" follows, with Figure VII.8 | README 1.4 says p. 463 | C01 |

Supplier citations of the sections (all suppliers on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | FormalLagrangeInversion §7.3 | yes | yes | `mul_card_rootedForests_top (n) (R : Finset (Fin n))`, every `R`, as quoted in the contracts |
| 1.1 | LaplacianSpectraAndSpanningTrees §2.1 | yes | yes | `rootedForests`: acyclic, each vertex reaches exactly one root; matches step 3 |
| 1.2 | FormalLagrangeInversion §7.3 | yes | yes | used through step 5 of 1.1 |
| 1.7 (Check) | SpanningTreesAndShortestPaths §5.2 | yes | yes | `card_isTree`, `n^(n−2)` for nonempty finite types |
| 2.1 | FormalLagrangeInversion §7.2 | yes | yes | `treeFunction_eq : T = X * (exp A).subst T`; local copy of `treeFunction` is character for character |
| 2.1 | ExponentialFormulaAndLabelledStructures §1.1 | yes | yes | `k`-block form with `c 0 = 0`; `conn(0) = 0` holds; local `egf` identical |
| 2.2 | FormalLagrangeInversion §7.2 | yes | yes | functional equation only |
| 3.1 | FormalLagrangeInversion §7.2 | yes | yes | as above |
| 3.1 | AnalyticCombinatoricsSingularityAnalysis §1.1 | yes | yes | `deltaDomain`, `deltaDomainAt` identical to the local copies |
| 3.1 | AnalyticCombinatoricsSingularityAnalysis §5.2 | yes | yes | `treeFunction_exists` has the uniqueness clause step 2 uses; `treeFunction_singularExpansion` needs aperiodicity, met by `c 0, c 1 ≠ 0` |
| 3.3 | AnalyticCombinatoricsSingularityAnalysis §2.2 | yes | yes | `standardFn α β z = (1−z)^(−α) λ(z)^β`, `λ(z) = −log(1−z)/z`; `standardCoeff_expansion` for all `α, β, N` |
| 3.3 | AnalyticCombinatoricsSingularityAnalysis §3.3 | yes | yes | error `‖u‖^(−A) log^B`, conclusion `ρ⁻ⁿ n^(A−1) log^B n`; `A = 1/2`, `B = 0` gives `O(eⁿ n^(−1/2))` |
| Scope | SymbolicMethodAndCombinatorialClasses §4.3–§4.4 | yes | yes | labelled sets and labelled cycles; named as an alternative route only |

- Downstream use: `card_connected` with `ramanujanQ_isEquivalent` (Summary and FS (50)), 5 clauses: finite type → Mathlib `Fintype`; functional graph → `functionalGraph` (Conventions); connected → Mathlib `SimpleGraph.Connected`; `Q(n)` → `ramanujanQ`; `e⁻ⁿ ∑_{k<n} nᵏ/k! → 1/2` → Tau Ceti `TauCeti.tendsto_exp_neg_mul_sum_range_atTop`.
- Downstream use: `card_lt_rhoLength` (Summary; the birthday-type law behind Pollard's rho heuristic), 3 clauses: orbit → Tau Ceti `Function.forwardOrbit`; rho length → `rhoLength`; count → `Nat.card` of a subtype.
- Downstream use: `sum_numComponents_isEquivalent` (FO Theorem 2 (i)), 5 clauses: components → `numComponents`; generating function → 2.2; continuation with `Re(1 − y) > 0` → 3.1; transfer → AnalyticCombinatoricsSingularityAnalysis §3.3; scale → §2.2.
- Source locators checked against the text: 11 in Flajolet–Sedgewick (II.5.2 with (48)–(50) pp. 129–130, idempotent maps p. 131, Example VII.3 p. 449, (35)–(36) p. 462, Figure VII.7), 7 in Flajolet–Odlyzko (section 1 Assertion 5, section 2, Proposition 1 with (11), Theorem 2 with (23)–(27), Theorem 3, Theorem 4 (i)), by statement words and position.
- Library declarations opened at the pins: 20 Mathlib (among them `Equiv.Perm.card_of_cycleType`, `PowerSeries.logOf`, `Real.tendsto_one_add_div_pow_exp`, `Stirling.factorial_isEquivalent_stirling`, `Complex.hasSum_taylorSeries_neg_log`), 9 Tau Ceti (`Function.forwardOrbit`, `Function.mem_forwardOrbit_iff_exists_lt_ncard`, `Function.range_iterate_of_card_le`, the two Lagrange–Bürmann theorems, `TauCeti.tendsto_exp_neg_mul_sum_range_atTop`, `TauCeti.ramanujanTheta` and its two theorems); all exist with the statements the README gives.
- Cross-roadmap citations resolved: 13 (table above), plus PoissonApproximation, BallsIntoBinsAndTwoChoices and ArithmeticDynamics as named boundaries, all on main.
- Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates; 15 warnings, all `declaration uses sorry`. The 25 elaborated types were compared with the README statements: no binder lost, casts and natural subtractions as the README says. One-tactic probe (`simp`, `rfl`) on a scratch copy: none of the 15 theorems closes.
- Duplication by object: no count of maps by cyclic points, components, rho length, in-degree or idempotency in the pinned Mathlib or Tau Ceti, nor in another roadmap on main or open; the pinned Tau Ceti's finite-dynamics files give structure only.
- Automatic checks: all passed at this head.

Overlap check: read AnalyticCombinatoricsSingularityAnalysis, ExponentialFormulaAndLabelledStructures, FormalLagrangeInversion (main), LambertWFunction, FactorizationStatisticsOfRandomPolynomials (open); nothing shared: the formal tree function is FormalLagrangeInversion §7.2, the analytic one AnalyticCombinatoricsSingularityAnalysis §5.2, and LambertWFunction leaves both there.

Source independence: 9 passages compared with 2 sources (Flajolet–Sedgewick, Flajolet–Odlyzko), none shared; largest share Flajolet–Sedgewick, 12 of 24 locators; contents compared with Flajolet–Sedgewick: independent (its material sits in II.5.2, VI.7 and VII.2–VII.3; the layers are exact counts, formal series, asymptotics, and Layer 1 is bijective where the book uses generating functions). Cameron's notes could not be read.

Research link: the targets are the exact and first-order forms of Flajolet–Odlyzko (1990), Theorems 2–4, and of Flajolet–Sedgewick (2009), Example VII.3 and section VII.3.3, which underlie the random-mapping heuristic for Pollard's rho method; rests on the README and on both texts as read.

## Not verifiable

- Cameron, "Enumerative Combinatorics 10: Cayley's Theorem", section 10.2 (cited in 1.1 and 1.7): the sources service places the host in no licence class and found no other legal copy; the notes are in no cached text. The mathematics of 1.7 was checked independently (table above).
- Flajolet–Odlyzko, formulas and printed numerals: the authors' preprint arrives as PostScript, from which only the words could be read. Theorem and equation labels were confirmed by order and by the statements in words (page positions 3, 6, 8–9, 10, 11 of the file agree with the README); the formulas were checked through Flajolet–Sedgewick, which states the same ones. Equation (2), cited in 2.1, was not located.

## Source issues

- **Misprint** in Flajolet–Sedgewick, *Analytic Combinatorics* (authors' online edition) at Figure VII.7, p. 462: the source says the mean number of nodes of in-degree `k` is asymptotic to `n e^(−k)/k!`; it should be `n e^(−1)/k!`, as Flajolet–Odlyzko, Theorem 4 (i), and the row for terminal nodes give; affects nothing.

## For the human reviewers

- Licence: Cameron's LTCC lecture notes (README References, cited for 1.1 and 1.7) are hosted on the course centre's site, which the sources service could not classify; the text was not read. Whether that host is an acceptable place for the citation is yours to decide.
