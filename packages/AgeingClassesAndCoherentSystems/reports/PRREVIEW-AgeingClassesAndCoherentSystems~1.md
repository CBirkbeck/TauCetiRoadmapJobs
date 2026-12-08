# Review of AgeingClassesAndCoherentSystems (pull request #4779 at 4ad4af7)

**Verdict:** needs changes

**Summary.** Changes are needed for one small finding: the route of 2.1 justifies a limit by an identity that holds for probability measures only, while the theorem is stated for finite measures. Every stated theorem, Check and worked value was recomputed and holds, including the Esary–Proschan bounds, the power and product inequalities and the S-shape over all 199 families closed upwards on at most four components. There are two small corrections and one format note, none blocking. Two of the three sources (the course note and the dissertation, which carry 13 of the 15 locators) could not be read from a legal place, so their locators are unverified, and the human reviewers have three questions on sources and licence.

## R01 (P2) — The route of 2.1 gets right-continuity of `S` from `S = 1 − cdf μ`, which is false for a finite measure that is not a probability measure

Theorem 2.1 and `isIFR_iff` are stated for a finite measure `μ`, but the `⇐` step for irrational weights (README line 329) says "`S = 1 − cdf μ` is right-continuous (`StieltjesFunction.right_continuous`)", and the *Needs:* line and the Mathlib contract list `ProbabilityTheory.cdf` for it. An implementer who follows the route proves the theorem only for probability measures.

For `μ = 2 δ_0` one has `S(−1) = 2`, while `1 − cdf μ (−1) ≤ 1`. In pinned Mathlib the identification `cdf μ x = μ.real (Iic x)` is `ProbabilityTheory.cdf_eq_real`, which assumes `IsProbabilityMeasure μ` (`Mathlib/Probability/CDF.lean`), and `(cdf μ).measure` is a probability measure for every `μ`. The limit itself is true for every measure: as `z_n ↓ z` the sets `Ioi z_n` increase to `Ioi z`, so `μ (Ioi z_n) → μ (Ioi z)` by continuity from below.

Smallest change: replace the reason by continuity from below along `Ioi z_n ↑ Ioi z` (or by `S = μ.real univ − μ.real (Iic ·)` for finite `μ`), and change the *Needs:* line of 2.1 and the `ProbabilityTheory.cdf` line of the Mathlib contracts to match. The statement of 2.1 and `isIFR_iff` need no change.

## C01 — Brown–Mol's "coherent set system" has no relevance condition, so their statement cited in 1.6 is not the README's, and is false as they state it

1.2 and 1.6 cite Brown–Mol, §1, p. 2, "for coherent systems". There a coherent set system is a family closed under supersets that omits `∅` and contains the full set: what this README calls a monotone system. Their second listed result (at most one fixed point in `(0, 1)` for order at least 2) fails under that definition for the family of sets containing component `0` on two components, where `h(p) = p`; this is the README's own Check in 1.6. A reader who matches the two uses of "coherent" will take 1.6 for a restatement of the source.

Would add one clause at the locator in 1.6, for example: "Brown–Mol's coherent set systems are our monotone systems; relevance is needed, see the Check below".

## C02 — The statement called "S-shape" allows `p₀ ∈ {0, 1}`, which the cited source does not call S-shaped

Brown–Mol (§1, p. 2) call a function S-shaped when it has a unique fixed point in the open interval, and state that case for systems in which no single component works alone and no single failure stops the system (`N_1 = 0`, `N_{n−1} = n`). Theorem 1.6 is the single-crossing property: its Checks give `p₀ = 1` for the series system and `p₀ = 0` for the parallel system, where `h(p) − p` has one sign on `(0, 1)`.

Would either say in 1.6 that "S-shape" here means at most one crossing, or add the interior case as a sentence: if no singleton works then `h(p) = O(p²)` near `0`, and if every set of `n − 1` components works then `1 − h(p) = O((1 − p)²)` near `1`, so `0 < p₀ < 1`.

## N01 — The description refers to a "screening note" a reader cannot find

"One correction to the screening note: NBU closure needs `h(pq) ≤ h(p) h(q)`" points at a text that is not in the pull request; the inequality and its Check (`7/16 ≤ 9/16`) are right. Would drop the reference or say what the note is.

## Questions for the author

- Could the Esary–Proschan bounds (1.3) and the IFRA closure theorem (3.1) also carry locators into the refereed literature (the papers of Esary–Proschan and of Birnbaum–Esary–Marshall, or the monograph of Barlow–Proschan)? I could read neither of the two texts they are cited to, so I could not check what those texts prove, and I give no locators from memory.
- 3.1 says "(Enger, Sats 4, for monotone systems.)". Does Enger state it for monotone systems, or for coherent ones with the extension made here? The text was not readable from a legal place.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 survival of a system | series and parallel on 2; `W = ∅`; `W` all sets | boxes `Ioi t`/`Iic t`: `∏S_i`; `1 − ∏(1 − S_i)`; `0 = 0`; `1 = 1` | holds for every family | none |
| 1.2 monotonicity; strict form | 199 up-families, `n ≤ 4`, random rational `p ≤ q`; dictator on 2 | `h(p∧q) ≤ h(p∨q)` always; dictator `h = p_0`, no dependence on `p_1` | holds; relevance needed for strict | none |
| 1.3 Esary–Proschan | 199 families × 6 points; bridge; 2-of-3; `W = ∅`; `∅ ∈ W` | bridge `441/1024 ≤ 1/2 ≤ 583/1024`; 2-of-3 `27/64 ≤ 1/2 ≤ 37/64`; `0,0,0`; `1,1,1`; bridge cuts recomputed | holds | none |
| 1.4 power inequality | 199 families, `α ∈ {0.3, 0.5, 0.9, 1}`; `{∅}`; parallel at `1/4` | `{∅}`: `0.866 > 0.5` (fails, as stated); parallel `0.661 ≤ 0.75`; two-variable lemma rederived via `(1+s)^α − s^α` | holds for up-families | none |
| 1.5 product inequality | 199 families; parallel `p = q = 1/2`; `{∅}` | `7/16 ≤ 9/16`; `{∅}`: `3/4 > 1/4`; identity expands to `p(1−q)B'(B−A) + (1−p)qB(B'−A')` | holds | none |
| 1.6 S-shape | all coherent families `n = 2, 3, 4` (2, 9, 114), Sturm count on `(0, 1)` | roots: 0 or 1 in every case (54 + 8 + 2 none; 60 + 1 one); sign `−` then `+`; `n = 1`: `h = p` | holds; `n ≥ 2` and relevance needed | C01, C02 |
| 2.1 IFR ⇔ conditional survival | `½δ_0 + ½δ_1`; `δ_0`; zero measure; `2δ_0` | `½δ_0+½δ_1` fails both sides (`x=−0.1, y=0.1, h=0.2`: `1/2 > 1/4`; `0.630 > 1/2`); `2δ_0`: `S(−1) = 2 ≠ 1 − cdf` | statement holds; route step false off probability | R01 |
| 2.2 IFR ⇒ IFRA ⇒ NBU ⇒ NBUE | `c·Exp(1)`, `c < 1`; `½δ_0 + ½δ_1` | `c^α > c`: probability hypothesis used; mixture: `0.707 > 0.5`, not IFRA | holds for probability laws | none |
| 2.3 convolution | `Exp(1) ∗ Exp(1)`; index shift in the route | `S(y−s)S(x−t) ≤ S(x−s)S(y−t)` is 2.1 at `x−t ≤ y−t`, shift `t−s`; `2/e = 0.7358 > √3/e = 0.6372` | route sound; supplier hypothesis is `IsIFR.2` verbatim | none |
| 2.4 mixtures | `½Exp(1) + ½Exp(2)`; weights `a = 0` | `S(2)S(0) − S(1)² = e⁻²(1 − e⁻¹)²/4 = 0.0135 > 0` | DFR, not IFR | none |
| 3.1 IFRA closure | empty `ι` (no monotone system); parallel of 3.3 | chain `h(S(αt)) ≥ h(S(t)^α) ≥ h(S(t))^α` uses 1.2, 1.4 with values in `[0, 1]` | holds | none |
| 3.2 NBU closure | parallel, `S_i(s) = S_i(t) = 1/2` | `h(1/4,1/4) = 7/16 ≤ (3/4)² = 9/16` | holds | none |
| 3.3 parallel exponentials | rates from `(i : ℝ) + 1`, `i : Fin 2`; `u = e⁻¹` | polynomial identity exact; `S(4)S(2) − S(3)² = 9.977·10⁻⁵`; quintic `= −0.544`; hazard maximum at `log(2+√5) = 1.4436` | IFRA, not IFR | none |

- Downstream use: IFRA closure (3.1), 5 clauses: finite `ι` → Mathlib `Fintype`; monotone `W` → 1.1 `IsMonotoneSystem`; IFRA probability laws → `IsIFRA`; independence → `Measure.pi`; system lifetime → 1.1 `lifetime`. Stated in `Suggested.lean`.
- Downstream use: Esary–Proschan bounds (1.3), 4 clauses: `W` closed upwards → Mathlib `IsUpperSet`; `p ∈ [0, 1]^ι` → hypothesis; minimal cuts and paths → 1.1; `reliability` → 1.1; proof input ImportanceSamplingAndVarianceReduction 4.1 on main, whose `Monotone f`, `MemLp f 2` hypotheses the route meets. Stated.
- Downstream use: IFR convolution (2.3), 3 clauses: `IsIFR` → Layer 2; `μ ∗ ν` → Mathlib; inputs 2.1 and StochasticOrders 3.1, 3.4 on main (probability measures; hypothesis `TauCeti.LogConcave fun x ↦ ρ (Ioi x)`, which a test `example` elaborated beside the file obtains as `h.2` from `IsIFR ρ`). Stated.
- Source locators checked against the text: 2 of 15 (both Brown–Mol §1, p. 2, printed page read from the page foot); 13 not readable (below).
- Library declarations opened at the pin: 19 Mathlib (all cited ones; `conv_dirac`, `conv_assoc`, `conv_comm` are the additive forms of `mconv_*` in `Mathlib/MeasureTheory/Group/Convolution.lean`) and 3 Tau Ceti (`TauCeti.LogConcave`, `TauCeti.LogConcave.mul`, `TauCeti.Probability.measureReal_Ioi_expMeasure`); pinned Tau Ceti has no hazard-rate order, ageing class or system of components.
- Cross-roadmap citations resolved: StochasticOrders 3.1, 3.4 and its Layer 5 and list of further work, on main and at the head of its open revision (ids unchanged); ImportanceSamplingAndVarianceReduction 4.1 on main. Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (16). One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) closes none of the 16 theorems. Elaborated signatures compared with the README: equal generality; the binders reported as dropped are `Fintype`/`DecidableEq` instances the definitions do not use.
- Automatic checks: all passed; none set aside.

Overlap check: read StochasticOrders (main and open revision), IdentifiabilityOfFiniteMixtures, GaussianTailsAndOrthantProbabilities; nothing shared (StochasticOrders owns the hazard-rate order and 3.4, cited here, and lists the ageing classes as outside its scope). A search of every open head and main for the objects (coherent system, reliability function, IFR/IFRA/NBU/NBUE, minimal cuts) finds no other owner.

Source independence: 7 passages compared with 1 source (Brown–Mol), none shared; largest share Enger, 7 of 15 locators (Mteza 6); contents of Enger and Mteza not readable, so wording and arrangement were not compared with them; by section numbers alone the README order does not follow either (1.1 ↔ Mteza §2.9, 1.2 ↔ §2.3, 1.3 ↔ §3.2; Enger's opening example is 3.3).

Research link: Layer 1 states the Esary–Proschan bounds and the fixed-point results of Birnbaum, Esary and Saunders (1961) that Brown and Mol (2017) compare node reliability against; Layers 2–3 are the ageing classes StochasticOrders names as the reliability side of its transform orders. Rests on the README and Brown–Mol §1.

## Not verifiable

- Enger, *Om IFRA-fördelningar* (locators of 1.4, 2.2, 3.1, 3.3): the only copy named is on a course page, not shown to be the author's own; the sources service found no legal copy.
- Mteza, MSc dissertation (locators of 1.1, 1.2, 1.3, Example 9): the repository of the awarding university is in no licence class known to the sources service.
- The declarations credited to PaperLib, atlas-lean and viridis-canon under "Prior formalization": those repositories were not opened.
- The description's sentence that Tau Ceti main has a hazard-rate order after the pin: only its absence at the pin was checked.

## Source issues

- **Error** in BrownMol at §1, second listed result of Birnbaum–Esary–Saunders, p. 2: the source says every coherent set system of order at least 2 has at most one fixed point in the open unit interval, with coherence defined without relevance; it should be restricted to systems in which every component is relevant (the sets containing one fixed element, order 2, have reliability `p`); affects nothing.

## For the human reviewers

- **Scope.** 13 of 15 locators point to a three-page KTH course note in Swedish (Enger) and an MSc dissertation (Mteza); the refereed literature is named once, second-hand (Birnbaum–Esary–Saunders 1961 "as cited by Brown–Mol"), in the README's References.
- **Licence.** Enger's note is on a course page and Mteza's dissertation on its university repository; neither host could be classified, and neither text states a licence that I could read.
- **Licence.** The README credits three outside Lean libraries (PaperLib, Apache-2.0; atlas-lean; viridis-canon) and says 2.2 restates PaperLib results in its own shape; the Lean was not compared with those files.
- **Not tested.** The two sources with the largest shares of locators (Enger 7, Mteza 6 of 15) could not be read, so wording and arrangement were compared with Brown–Mol only.
