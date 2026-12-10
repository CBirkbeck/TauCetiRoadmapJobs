# Review of ShimuraCompactifications (pull request #5133 at 1d14962)

**Verdict:** accepted

**Summary.** An incremental re-review of the 61 lines changed since `0bd3bce`, together with the pull request's title and description. The change repairs the previous review's small correction: 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 now name the Tau Ceti declarations that prove them, each of which was opened at the pin and agrees with the item's statement, and `Suggested.lean` no longer restates 8.5. Nothing false or unsupported was found, so the folder is accepted; three small corrections (two on the description, one on an identifier another open pull request also takes) and two format notes carried from the previous review remain, none blocking. One licence question is left to the human reviewers.

## C01 — The description mentions the record line of 8.5 only, while the change adds one to six further items and withdraws two proposed names

"In that README, 8.5 keeps its statement and gains an *In Tau Ceti:* line naming the declaration." At this head 0.19, 8.1, 8.2, 8.3, 8.7 and 8.8 gain such a line as well, 0.19 and 8.5 no longer carry the proposed names `TauCeti.Toric.completedChart_coeff` and `HilbertCusp.bounded_cusp_support_is_positive`, and two sentences of the overview now say that 8.5 is a theorem of Tau Ceti. A reader of the description would not expect changes in Layer 0 or in 8.1–8.3, 8.7–8.8.

Text that would be right: "In that README, 0.19, 8.1–8.3, 8.5, 8.7 and 8.8 keep their statements and gain *In Tau Ceti:* lines naming the declarations that prove them; 0.19 and 8.5 no longer propose a name of their own, and the overview says that 8.5 is a theorem of Tau Ceti."

## C02 — The description's count of unresolved references, 470, is 463 at this head and at the merge base

"`gen_umbrella.py --stats` reports the same 84 dependencies dropped for cycles, 29 strongly connected components and 470 unresolved references for the GRH goal with and without this change". Run at this head and on a copy of the merge base `8ee26d4`, the script reports 84 dropped in 29 components and "ids not resolved: 463" in both. The claim that the change alters none of the three figures holds; only the number is out of date. Replace 470 by 463.

## C03 — The identifier 0.22 is also taken by the open pull request #4246, whose head conflicts with this one in this README

#4246 (the roadmap for log Calabi–Yau pairs) adds to Layer 0 a section "0.22 Normality and prime boundary divisors over a field"; this pull request adds "0.22 Formal series on a monoid with finite decompositions", and the two heads conflict in `TauCetiRoadmap/ShimuraCompactifications/README.md`. The description fixes no order between the two. The second to merge renumbers its addition and its citations (here those of 0.22 in 0.23, 8.58–8.59, Layer 0's Dependencies and the supplier contracts); a sentence in the description saying so would spare the later author the surprise.

## N01 — The Dependencies paragraphs of Layers 0 and 8 do not list the library inputs of the new sections

Untouched since the previous review. Layer 0's paragraph names ScatteringDiagrams but not what 0.22–0.23 use from the libraries (Tau Ceti `TauCeti.NovikovSeries`, `TauCeti.PositiveDegrees`, `TauCeti.Toric.completedChartCoeffEquiv`; Mathlib `MvPowerSeries`, `HahnSeries`, `AdicCompletion`), and Layer 8's lacks `TauCeti.HilbertCusp.unitMultiplier` and `TauCeti.CyclotomicPhase.tracePhase`. The needs lines and supplier contracts carry them; a closing sentence in each paragraph would complete it.

## N02 — In the Check of 0.22 on `P = ℤ/2` the restriction `R ≠ 0` comes one clause late

Untouched since the previous review. "so `f ↦ f(0)` is not multiplicative, and for `R ≠ 0` the series …" (lines 811–812): over the zero ring the map is multiplicative. Moving "for `R ≠ 0`" before "`f ↦ f(0)`" covers both clauses.

## Previous findings

- none: the review of `0bd3bce` had no finding (no R01).
- Its small correction C01 (no *In Tau Ceti:* lines on 0.19, 8.1–8.3, 8.5, 8.7, 8.8; 8.5 restated with `sorry`) is repaired: each item names its declaration, the name `TauCeti.Toric.completedChart_coeff` is gone, and `Suggested.lean` drops the 8.5 restatement and its import.
- Its N01 and N02 concern text this change does not touch; they are N01 and N02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.19 ↔ `TauCeti.Toric.completedChartCoeffEquiv`, `completedChartFamilies`, `completedChartCoeff_mul` | `r=1,s=0`; `r=2`: `∑x_1^n`, `∑x_1^n x_2^n`; `r=0` | `r=1`: condition empty, all families, `R[[x]]`; `(n,0)` has `a_2=0<1` infinitely often: excluded; `(n,n)`, `n<h`: finite; `r=0`: declaration assumes `Nonempty ι` | "some `a_i < h`" equals `a ∉ (h,…,h)+ℕ^r`; linear equivalence plus convolution, as 0.19; no localization or naturality lemma in the file, as the line says | none |
| 8.1 ↔ `NumberField.Units.exists_mem_one_lt_and_forall_ne_lt_one` | `ℚ(√2)`, `v = 1+√2`; `ℚ` | `|v| = 2.414 > 1`, `|v′| = 0.414 < 1`; `ℚ`: one place, hypothesis `1 < card` fails, units `±1` | declaration: `U.index ≠ 0`, at least two places, any number field; covers 8.1 | none |
| 8.2 ↔ `NumberField.not_isTotallyPositive_iff_exists_lt_zero` | `ξ = 0`; `ξ = √2` | `0`: not totally positive, no negative embedding, so `x ≠ 0` needed and present; `√2`: embeddings `±1.414` | iff under `x ≠ 0`; gives 8.2 | none |
| 8.3 ↔ `TauCeti.HilbertCusp.exists_mem_sum_lt_of_not_isTotallyPositive` | `ℚ(√2)`, `ξ = −√2`, `v = 1+√2`, `y = (1,1)` | `n=1`: `−8.243 + 0.243 = −8`; `n=2`: `−48.042 + 0.042 = −48` | tends to `−∞`; hypotheses `hU`, `1 < card`, `ξ ≠ 0`, not totally positive, `y_w > 0`, any `B`: identical to 8.3 | none |
| 8.5 ↔ `TauCeti.HilbertCusp.bounded_cusp_support_is_positive` | `ℚ(√5)`, `ξ = −1`, `u = φ^n`, `y=(1,1)`; `F = ℚ`, `a = 1_{−1}`; `R` with `0 = 1` | `−(φ^{2n}+φ^{−2n}) = −3, −7, −18`; over `ℚ`: `u² = 1`, bound `−y` holds, `−1` not positive, so degree `> 1` needed; trivial `R`: vacuous | declaration over `MonoidWithZero`, multipliers in `Rˣ`; README's commutative ring is a special case, and its parenthesis says so | none |
| 8.7 ↔ `sub_one_mul_apply_zero_eq_zero`; 8.8 ↔ `apply_zero_eq_zero_of_isLeftRegular` | `ℤ/4`, `c(u,0) = 3`, `a(0) = 2` | `(3−1)·2 = 4 = 0` with `a(0) ≠ 0`; `2·2 = 0`, so `2` is not left regular and 8.8 does not apply | 8.7 holds, 8.8's injectivity is exactly `IsLeftRegular (c u 0 − 1)` | none |
| 8.55 `proper_flat_globalFunctions_baseChange` (cited by the changed overview and docstring) | elaborated type read | binders `IsProper`, `Flat`, `LocallyOfFinitePresentation`, `GeometricallyReduced`, `GeometricallyConnected`, `g : T ⟶ S`, `U : T.Opens` all present | agrees with the overview's sentence; statement unchanged | none |

The rows of the previous review for untouched statements stand as in that review, of `0bd3bce`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.19 | AdicSpacesPartIII F0 | yes, on `main` ("Layer F0: formal geometry") | yes: completion of adic rings (F0.1); the new line only says the comparison is not in the named declarations | needs line unchanged |

- Source locators: the changed passages add no source locator; none of the fifteen seeded targets is changed (8.3's statement is untouched and its record line was checked against the library, not a source).
- Library declarations opened at the pin: 9 (`TauCeti/NumberTheory/ModularForms/Hilbert/Koecher`: 4; `TauCeti/NumberTheory/NumberField/Units/Dirichlet`: 1; `TauCeti/NumberTheory/NumberField/TotallyPositive`: 1; `TauCeti/Geometry/Toric/Algebraic/CompletedChart`: 3). All exist under the names the README gives.
- Cross-roadmap citations resolved: 1 (table above).
- Record: no layer or heading removed against the merge base; the one Lean declaration removed is the restatement of 8.5, which the pinned Tau Ceti proves and whose item stays in the README with its statement.
- Headlines: 8.55 is stated; 8.5 is named in the module docstring as proved in Tau Ceti; the geometric headlines are named there as not statable, unchanged.
- Automatic checks: all passed on the worker's run. Dependency check: `depcheck: 30 roadmaps, 155 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line. No file outside the pull request's four roadmap folders changes against the base.
- Elaboration: `Suggested.lean` gives one warning, the `sorry` of `proper_flat_globalFunctions_baseChange`; its elaborated type keeps every binder.
- Pull request text: title and description read against this head; C01–C03 above. Twelve sections in four roadmaps, the table of new sections, the removal of 8.5 from `Suggested.lean` with its import, and "every cited roadmap is on `main`" agree with the head.

Overlap check: read AutomorphicBundles, PerfectoidShimuraVarieties, HodgeTateAndCanonicalSubgroups; nothing shared beyond what the previous review records (completions of filtered algebras: ScatteringDiagrams §§0.3, 4.1, cited by 0.22–0.23). The files of #4246 were read only for its Layer 0 headings (C03).

Source independence: changed passages only; 7 passages (the record lines and the two overview sentences) compared with 0 sources, since they cite none and consist of declaration names and one clause each; none shared; largest share Dimitrov, as in the previous review; contents not compared, since the change adds, removes and reorders no layer.

Research link: 8.58–8.59 present Dimitrov's (2004) ring of `q`-expansions (Définition 8.4, Proposition 8.5) as semi-invariants in the series ring of the totally positive cone; 0.23 describes the completed toric charts in which Dimitrov's and Lan's (2013) expansions live. Rests on the README's summary and Dimitrov pp. 546–547.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Licence: the description says the list of sections came from surveying a public Lean development (github.com/liubaiying101/extended-riemann-hypothesis-totally-real-CM, pull request 12) and that nothing was ported. This folder adds no Lean; its proposed names were not compared with that repository.
