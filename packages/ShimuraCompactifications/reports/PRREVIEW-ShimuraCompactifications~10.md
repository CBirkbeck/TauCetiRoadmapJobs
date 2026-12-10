# Review of ShimuraCompactifications (pull request #5133 at 0bd3bce)

**Verdict:** accepted

**Summary.** An incremental re-review of the 23 lines changed since `9b1c071`, together with the pull request's title and description. The change names the completions of ScatteringDiagrams §§0.1, 0.3 and 4.1 in `limit` of 0.22 and in the regular case of 0.23, which was the previous review's first small correction; each new sentence was recomputed and each cited section was read on `main`, and the description was checked against this head, including its cycle figures. Nothing false or unsupported was found, so the folder is accepted; one small correction and two format notes remain from the previous review, all on untouched text and none blocking. One licence question is left to the human reviewers.

## C01 — Untouched text: 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 are proved in the pinned Tau Ceti but carry no *In Tau Ceti:* line, and `Suggested.lean` restates 8.5 with `sorry`

For a separate pull request, in `README.md` (0.19 and 8.1–8.8) and `Suggested.lean`: a reader takes these items for open work.

| item | Tau Ceti declaration |
|---|---|
| 8.1 | `NumberField.Units.exists_mem_one_lt_and_forall_ne_lt_one` |
| 8.2 | `NumberField.not_isTotallyPositive_iff_exists_lt_zero` |
| 8.3 | `TauCeti.HilbertCusp.exists_mem_sum_lt_of_not_isTotallyPositive` |
| 8.5 | `TauCeti.HilbertCusp.bounded_cusp_support_is_positive` (coefficients in any `MonoidWithZero`) |
| 8.7 | `TauCeti.HilbertCusp.sub_one_mul_apply_zero_eq_zero` |
| 8.8 | `TauCeti.HilbertCusp.apply_zero_eq_zero_of_isLeftRegular` |
| 0.19 | `TauCeti.Toric.completedChartCoeffEquiv` with `TauCeti.Toric.completedChartCoeff_mul` |

The name `TauCeti.Toric.completedChart_coeff` of 0.19 exists nowhere, while 0.23 cites the real declaration. The repair is an *In Tau Ceti:* line on each item, and dropping the 8.5 restatement from `Suggested.lean` with the docstring sentence that announces it; the items themselves stay.

## N01 — The Dependencies paragraphs of Layers 0 and 8 do not list the library inputs of the new sections

Layer 0's paragraph (lines 910–914) now names ScatteringDiagrams but still lacks what 0.22–0.23 use from the libraries (Tau Ceti `TauCeti.NovikovSeries`, `TauCeti.PositiveDegrees`, `TauCeti.Toric.completedChartCoeffEquiv`; Mathlib `MvPowerSeries`, `HahnSeries`, `AdicCompletion`), and Layer 8's lacks `TauCeti.HilbertCusp.unitMultiplier` and `TauCeti.CyclotomicPhase.tracePhase`. The needs lines and supplier contracts carry them; a closing sentence in each paragraph would complete it.

## N02 — In the Check of 0.22 on `P = ℤ/2` the restriction `R ≠ 0` comes one clause late

"so `f ↦ f(0)` is not multiplicative, and for `R ≠ 0` the series …" (lines 807–809): over the zero ring, which (0-a) allows, the map is multiplicative. Moving "for `R ≠ 0`" before "`f ↦ f(0)`" covers both clauses.

## Previous findings

- none: the review of `9b1c071` had no finding (no R01).
- Its small correction C01 (the completions of 0.22–0.23 should name ScatteringDiagrams §0.3 and §4.1) is repaired: `limit` of 0.22, the regular case of 0.23, both needs lines, Layer 0's Dependencies and the supplier contracts now cite §§0.1, 0.3, 4.1.
- Its C02, N01 and N02 concern text this change does not touch; they are C01, N01 and N02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.22 `limit`: `I_S`, `S = {ℓ < k}`, is an *AlgFiltration* | `k = 0`; `e_p e_q`; `P = ℕ`, `ℓ = id` | `{ℓ<0} = ∅` since `ℓ ≥ 0`, so `I_∅ = R[P]`; `ℓ(p)≥j`, `ℓ(q)≥k` give `ℓ(p+q) ≥ j+k`; `I_k = (x^k)` | decreasing, multiplicative, `I^0 = A`; ideals since `{ℓ<k}` closed | none |
| 0.22 `limit`: its completion is the limit | §0.3 completion `lim_k A/I^{k+1}A`; a finite closed `S` | `S ⊆ {ℓ < max ℓ(S) + 1}`; `{ℓ<k+1}` finite by (L) | the family is cofinal among finite closed sets; `ℕ`: `lim R[x]/(x^{k+1}) = R[[x]]` | none |
| 0.22 `limit`: degree completion of §4.1 | §4.1 with `Q = P`; `k = 0` | span of `z^{q+n}`, `δ(n) ≥ k`: contains `z^p` for `δ(p) ≥ k` (`q=0`), and `δ(q+n) ≥ k` as `δ(q) ≥ 0` | equals `I_{{δ<k}}`; `δ : N → ℤ` on a lattice gives (L) in `ℚ ⊗ N` | none |
| 0.23 regular case via *principalCompletionEquiv* | `r=1, s=1`; `r=n, s=0` | `MvPolynomial (Fin 1) R[y^{±1}]` along `(x)`: `R[y^{±1}][[x]]`; `s=0`: `MvPowerSeries (Fin n) R` | agrees with the two special cases and the ray Check of 0.23 | none |

The rows of the previous review for untouched statements stand as in that review, of `9b1c071`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.22 | ScatteringDiagrams §0.3 | yes, on `main` | yes: *AlgFiltration*, its completion as `lim_k A/I^{k+1}A`, *AlgFiltration.completionSubalgebra* for `R`-algebras | commutative case of two-sided ideals |
| 0.22 | ScatteringDiagrams §0.1 | yes, on `main` | yes: *PositiveDegrees*, `δ : N → ℤ` positive on `P ∖ {0}` with finite cutoffs | §0.1 allows any abelian group; 0.22 says "on a lattice", which (L) needs |
| 0.22 | ScatteringDiagrams §4.1 | yes, on `main` | yes: `R[[Q]]` as the §0.3 completion, "`Q = P` gives the degree completion", `R` a commutative `ℚ`-algebra | hypotheses restated exactly |
| 0.23 | ScatteringDiagrams §0.3 | yes, on `main` | yes: *principalCompletionEquiv* for a commutative ring, a lattice `M` and finite `I` | `I = Fin r`, `M = ℤ^s` |
| 0.23 | AnalyticToricGeometry Layer 0 | yes (completed roadmap) | yes: Gordan's lemma, as in the previous review | unchanged citation on a changed line |

- Source locators: the changed passages cite no source; none of the fifteen seeded targets lies in or depends on a changed passage.
- Cross-roadmap citations resolved: 5 (table above), ScatteringDiagrams read at `main` (§§0.1, 0.3, 3.1, 4.1, its scope and supplier contracts). It cites no other roadmap as a supplier and does not cite this one.
- Library declarations: the change adds none; the Mathlib names §0.3 uses for *principalCompletionEquiv* (`MvPowerSeries.toAdicCompletionAlgEquiv`, `MvPolynomial.idealOfVars`) were already in 0.22's needs line.
- Record: against the merge base, 442 insertions and 4 deletions; each of the 4 old lines changed only by text appended at its end (Layer 0 Dependencies, the ownership paragraph, the Mathlib and Tau Ceti contract entries). No layer or heading removed.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 34 roadmaps, 170 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line.
- Elaboration: `Suggested.lean` (unchanged) gives two `sorry` warnings only; the two elaborated types agree with 8.5 and 8.55, no binder lost.
- Pull request text: title and description read against this head. Twelve sections in four roadmaps (2+4+4+2) agrees with the table; the note on the new supplier agrees with 0.22–0.23; `gen_umbrella.py --stats` at this head gives 84 dependencies dropped in 29 components and 470 ids not resolved, and 84 in 29 at the merge base, as stated; every roadmap the folder's new sections cite is on `main`. No correction.
- Overlaps: no id cited here is dropped by an open pull request; the eight open pull requests that also change this roadmap merge cleanly.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups and, by object, ScatteringDiagrams; completions of filtered algebras, the degree completion and *principalCompletionEquiv*: ScatteringDiagrams §§0.3, 4.1, now cited by 0.22–0.23; the series ring on a monoid with finite decompositions without a degree: this roadmap, 0.22; Novikov series: Tau Ceti, cited by 0.22; nothing else shared.

Source independence: changed passages only; 4 passages compared with 0 sources (the changed passages cite none; they were set beside ScatteringDiagrams §§0.1, 0.3, 4.1, another roadmap of this repository, and share only the proposed names they cite), none shared; largest share Dimitrov, as in the previous review; contents not compared, since the change adds, removes and reorders no layer.

Research link: 8.58–8.59 present Dimitrov's (2004) ring of `q`-expansions (Définition 8.4, Proposition 8.5) as semi-invariants in the series ring of the totally positive cone; 0.23 describes the completed toric charts in which Dimitrov's and Lan's (2013) expansions live. Rests on the README's summary and Dimitrov pp. 546–547.

## Not verifiable

- none

Automatic checks set aside as false positives: a hand run of the checks on this folder alone reports the pull request's three other roadmap folders (AbelianSchemesAndArithmeticModuli, AutomorphicBundles, SchemeAndStackFoundations) as changes outside the folder; they are the pull request's own folders, each with its own review, and nothing else outside the four folders changes.

## Source issues

- none

## For the human reviewers

- Licence: the description says the list of sections came from surveying a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12) and that nothing was ported. This folder adds no Lean; its proposed names were not compared with that repository.
