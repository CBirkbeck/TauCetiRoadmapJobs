# Review of GrowthFragmentationSpinesAndIntrinsicArea (pull request #6199 at 378f77e)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: `Suggested.lean` imports the Lean module of GrowthFragmentations, which is still an open pull request (#5770), so the file does not build at this head. The mathematics held up: every sampled statement, the worked example and the triangulation rates were recomputed and agree, and on a scratch copy that prepends the supplier files the 64 declarations elaborate with `sorry` as the only warning. There are one small correction and two format notes, none blocking. Three points are left for the human reviewers (statements proved here beyond the cited sources, the unmerged supplier, a linked third-party formalisation).

## R01 (P2) — `Suggested.lean` imports the module of a roadmap that is not on main, so it does not build at this head

An implementer or a later roadmap cannot check any of the 22 statements against the pins: the acceptance test does not compile. Line 4 of `TauCetiRoadmap/GrowthFragmentationSpinesAndIntrinsicArea/Suggested.lean` is `import TauCetiRoadmap.GrowthFragmentations.Suggested`; the folder `TauCetiRoadmap/GrowthFragmentations/` exists neither at this head nor on main (it is added by the open pull request #5770), and the targeted build `lake build TauCetiRoadmap.GrowthFragmentationSpinesAndIntrinsicArea.Suggested` stops with "bad import 'TauCetiRoadmap.GrowthFragmentations.Suggested'". The description says as much ("The base alone lacks that import").

The statements themselves are not at fault: on a scratch copy that prepends the `Suggested.lean` files of PopulationDynamics, RungeKuttaOrderTheoryAndBSeries, BienaymeGaltonWatsonTrees, PositiveSelfSimilarMarkovProcesses and BranchingRandomWalks (main) and of GrowthFragmentations (head `4d4e3c4` of #5770), the file elaborates with no error and 22 `sorry` warnings. The smallest change is to the branch, not the text: once GrowthFragmentations is on main, merge main into this branch (or stack the branch on that of #5770 so that the folder is present), and confirm the targeted build. Nothing in the README or in the statements needs to change for this.

## C01 — The two covariance clauses of `area_measure` hold for every family of paths by unfolding, so they ask an implementer for nothing

In `Suggested.lean` (the last two conjuncts of `area_measure`, lines 288–291), `intrinsic β X` is `boundary (fun u ↦ area β (below X u))`, `area` is a `liminf` of `level`, and `level q n X` reads only the time-zero values `X u 0`. `Cadlag.ofFun f` evaluated at `0` is `f 0` on both branches of its definition (pinned Tau Ceti, `TauCeti/Probability/Process/SkorokhodSpace/Basic.lean`, `ofFun`), so `(scale a c (X u)) 0 = c * X u 0` for every `X`, and `(change (b - a) (X u)) 0 = X u 0` whenever `X u 0 > 0` or `X u` is the zero path. The scaling clause is therefore `boundary (c^β • f) = c^β • boundary f`, and the clock clause is an equality of the same function of the same numbers. §3.4 of the README says this itself ("the changed path has the same initial value"), yet argues through clock endpoints and regular paths as if the limits could change.

If the two clauses are sanity checks on the definition, say so in the docstring and in §3.4. If the content meant is that the measure on rays is the same object for the system at another clock power or scale, the statements that carry it are about the height profile: `profile β (fun u ↦ scale a c (X u))` is `c^β` times the image of `profile β X` under `t ↦ c^a t`, and the profile at clock power `b` is the one read on the changed paths, whose births are recomputed (GrowthFragmentations §3.1).

## N01 — The README writes its mathematics in TeX (`$…$` and `$$…$$`, about 900 delimiters, with `\mathbb`, `\mathcal`, `\widehat`, `\begin{cases}`)

The repository's convention is Unicode in the prose with code spans or indented code blocks for formulas, since the rendered page and the generated pages do not process TeX. The formulas can be transcribed without changing any statement (`E_x[A | F̄_t] = A_t + ∑_u z_u(t)^β`, `κ(q) = Ψ(q) + D(q)`).

## N02 — The module docstring of `Suggested.lean` does not say whether every headline theorem is stated

It calls the signatures illustrations of "the main targets". One sentence saying that all headline theorems of the README are stated here (none is left out as not statable at the pins) would let a reader use the file as the acceptance test.

## Questions for the author

- §3.2 (the `L^p` bound for `1 < p < γ/β` and the failure at `p = γ/β`) uses only the branching-random-walk structure of the birth sizes and the one-family moment of §3.1: the recursion `E Z_{n+1}^p ≤ m(βp) E Z_n^p + C E[J^p] max(1, E Z_n^{p−1})` never looks at a cell path. Is it meant to stay here, or to be a unit of BranchingRandomWalks Layer 3 (stated for a family law with `m(t) = m(pt) = 1`-type hypotheses) that §3.2 cites? I could not decide this from the two scope sections; BranchingRandomWalks states the martingale criterion and the zero event but no moment theorem.
- The references give [BBCK] as arXiv v2 only. Is the numbering used (Lemma 2.3, Lemma 3.6, Theorem 3.7, Propositions 4.1 and 4.6, Theorems 4.2 and 4.7, pages) that of the journal version as well? I read only the arXiv text.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 marked system, `lift_spine` | dyadic example, θ = 1 and 3; zero letter | total weight D(θ)/(−Ψ(θ)): 4/4 = 1 and 1/1 = 1; letters are `r i + 1`, so a zero letter gives an empty cone | agrees | none |
| 1.2 `cone_density` | u = []; u = [j]; sum over j; zero letter | x^θ = x^θ; x^θ·Ŝ = E[1_F d_j^θ]; sum gives x^θ·m(θ) = x^θ; 0 = 0 | agrees | none |
| 1.3 `temporal_palm` ([BBCK] Props 4.1, 4.6) | t = 0, f = 1; a = 0 lower root; a > 0 lower root | x^θ both sides; x·P̂(t<h) = x = E M_1(t); both sides < x^β | agrees with source | none |
| 2.1 `one_switch` | dyadic θ = 1, 3; triangulation | c − k = −d: −3 − 1 = −4, 0 − 1 = −1; rates 8/3 and 2/3; daughter value e^{E_L + m} = pre-jump size × (1 − e^y) | agrees | none |
| 2.2 `marked_law` ([BBCK] Thms 4.2, 4.7) | exponent of η at θ = 1; a = 0; α = −a | 2(2^q−1)+8(2^{−q}−1) = κ(1+q), zero at q = 2; clock is identity, lifetime ⊤; ∫e^{−αη} = ∫e^{aη} | agrees with source | none |
| 2.3 `side_kernel` | switch from 5 with daughter 2; missing slot | record path jumps 5 → 2, loss 3 = mother's remainder, side law S_3; missing slot S_0 = zero system | agrees | none |
| 2.4 `reconstruct` | generation offsets; t = 0 | remainder n, its later daughter n+1 (wrong offset gives n+2); state = one atom (x, 0) | agrees | none |
| 3.1 `family_moment` | dyadic, p = 1, 2, 3 = r | D(β)/(−Ψ(βp)): 4/4, 4/4, 4/1, all finite; Ψ(1), Ψ(2), Ψ(3) = −4, −4, −1 < 0 | consistent | none |
| 3.2 `area_limit` | dyadic first-event recursion | E W = 0.2 + 0.8 = 1; E W² = 0.8·E W² + 0.4 = 2; third moment: m₃ = m₃ + 1.2, so ∞ at p = 3 = γ/β; P(W=0) = 1/8 | agrees | none |
| 3.3 `extend_flow` | masses 1/2 at [1], [3]; f [] = 0; word with 0 | slots 0 and 2 carry the mass; zero measure, unique; cone empty and f = 0 | both directions hold | none |
| 3.4 `area_measure` | scaling by c; clock change; diffuseness, dyadic p = 2 | level scales by c^β for every X; time-zero values unchanged; ∑_n 2·(1/2)^n < ∞ | true; two clauses definitional | C01 |
| 4.1 `area_bias` | B = univ; B = F × C_u; upper root | x^β = E A; reduces to 1.2 with E[A_u \| G_n] = B_u^β; P̂(M_n ≤ ε) ≤ ε/x^γ | agrees | none |
| 4.2 `mean_profile` ([Ged, Area] Lemma 2) | B = univ; dyadic a = 1, x = 1; a = 0 | x^β = x^β; 1/(−κ(2)) = 1/2; lifetime ⊤ on both sides | agrees with source at x = 1 | none |
| 4.3 `continuous_profile` | a = 0 as control | ρ = A·δ_∞ has an atom, so a > 0 is needed; E C^{(γ−β)/a} = e^{κ(γ)} = 1 contradicts C < 1 | consistent | none |
| 5.1 `read_births` | birth m → m − d; upward jump; killing; t = 0 | ΔH_{n−1} = (m−d)^q − m^q < 0, ΔH_n = d^q, weight d^θ; one sign only; one sign only; 0 = 0 | agrees | none |
| 5.2 `level_projection` ([BBCK] Lemma 3.6 proof) | t = 0; daughter born at t | x^θ = E Z_{n+1}(θ) since m(θ) = 1; counted in B_{n+1} only | agrees with source | none |
| 5.3 `project_area` ([BBCK] Thm 3.7(i)) | means; a = 0 | upper: x^γ both; lower: E[A_t + M_β(t)] = x^β; A_t = 0 and E M_β(t) = x^β | agrees with source | none |
| 5.4 `future_area` | t = 0; mean | x^β·W has the law of A; M_β(t)·E W = M_β(t) | consistent | none |
| 5.5 `homogeneous_limit` ([BBCK] Thm 3.7(ii), α = 0) | dyadic a = 0 | E M_1(t) = x for all t, limit mean x; δ < 1 since ages are positive | agrees with source | none |
| 6.1 `triangulation_area` | u = √((1−z)/z) | (1−z)²ν(dz) → 2(1+u²)du, integral 8/3; (1−z)³ν(dz) → 2u²du, integral 2/3; r = 3/2; β + a = 5/2 < 3 | agrees | none |
| Worked example | Ψ, κ, roots, table, zero probability | κ(1) = 2+8−10 = 0, κ(3) = 8+2−10 = 0, m(2) = 2/4; rates 2,4,4 and 8,1,1; 8s² − 9s + 1 = 0 gives 1/8 | agrees | none |

Downstream use: the spine law with its sides ([BBCK] Theorems 4.2 and 4.7; taken from the Summary), 5 clauses: cell system → GrowthFragmentations §1.2; biased law with a ray → §1.1 (`hat`); shifted driver and Poisson marks → GrowthFragmentations §5.2 and §2.1–2.2 (`noiseLaw`, `comparison`); Lamperti clock → PositiveSelfSimilarMarkovProcesses §§2.1–2.3, 4.3; conditional side systems → §2.3 (`side_kernel`).

Downstream use: `E_x[A | F̄_t] = A_t + ∑_u z_u(t)^β` ([BBCK] Theorem 3.7(i); Summary), 5 clauses: two roots → `Roots`; area A → §3.2 (`area`); ray measure and A_t → §§3.3–3.4, `accrued`; marked past → GrowthFragmentations §2.2 (`past true t`); live power sum → GrowthFragmentations `mass`. Stated as `project_area`.

Downstream use: `x^β Ŝ^β(dX, dℓ) = S_x(dX) A_X(dℓ)` ([BBCK] §4.3; Summary), 3 clauses: biased law → §1.1; system law → GrowthFragmentations §1.2; measure on rays → §3.4. Stated as `area_bias`. All three are in the Lean file; none is written against a carrier that is missing, apart from the import of R01.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | GrowthFragmentations §§1.1–1.2, 3.1, 3.3, 4.1–4.2 | yes, head of #5770 | yes | ranks, system, scaling, daughter moment, unit-cell coupling, transform |
| 1.1 | BranchingRandomWalks §§1.1, 2.1, 3.3 | yes, main | yes | addresses, tilted slot law, marked field (`spineLaw`) |
| 1.2 | GrowthFragmentations §§1.2, 4.1, 4.3 | yes, #5770 | yes | `preLevel` is §4.3 |
| 1.3 | GrowthFragmentations §§1.1–1.2, 2.1–2.2, 3.3 | yes, #5770 | yes | `prefixAt` and the root budget are §3.3 |
| 1.3 | PositiveSelfSimilarMarkovProcesses §1.1 | yes, main | yes | restart |
| 1.3 | SkorokhodSpace §1.4 | yes, main | yes | Borel evaluations |
| 2.1 | GrowthFragmentations §§1.1, 5.2 | yes, #5770 | yes | |
| 2.1 | PositiveSelfSimilarMarkovProcesses §§4.1, 6.2 | yes, main | yes | killing, fixed-time moments |
| 2.1 | StableSupremumLadder §1.2 | yes, main | yes | compensation formula for any Lévy law with a triplet |
| 2.1 | SkorokhodSpace §§1.4–1.5 | yes, main | yes | stop, shift, concatenation |
| 2.1 | LevyProcesses §1.1 | yes, main | yes | continuity in probability is in the definition |
| 2.2 | GrowthFragmentations §§3.1, 5.2 | yes, #5770 | yes | `Shifted`, `shiftedLaw` |
| 2.2 | PositiveSelfSimilarMarkovProcesses §§2.1–2.3, 4.1–4.3 | yes, main | yes | inverse clock, additivity, forward representation |
| 2.3 | GrowthFragmentations §§1.1–1.2, 3.1, 4.1 | yes, #5770 | yes | |
| 2.3 | PositiveSelfSimilarMarkovProcesses §§1.1, 2.3 | yes, main | yes | |
| 2.3 | SkorokhodSpace §§1.4–1.5 | yes, main | yes | |
| 2.4 | GrowthFragmentations §§1.1, 2.1 | yes, #5770 | yes | marked state |
| 2.4 | SkorokhodSpace §§1.2, 1.4 | yes, main | yes | |
| 3.1 | GrowthFragmentations §§1.1, 3.1–3.3, 4.2 | yes, #5770 | yes | strict convexity is §3.2 |
| 3.1 | PositiveSelfSimilarMarkovProcesses §§1.1, 6.2 | yes, main | yes | |
| 3.1 | StableSupremumLadder §1.2 | yes, main | yes | |
| 3.2 | GrowthFragmentations §§1.2, 3.1, 4.1–4.3 | yes, #5770 | yes | |
| 3.2 | BranchingRandomWalks §§1.2, 1.4, 3.1–3.2 | yes, main | yes | §3.2 gives the zero event when E N > 1 |
| 3.4 | GrowthFragmentations §§1.2, 3.1, 4.2 | yes, #5770 | yes | |
| 3.4 | PositiveSelfSimilarMarkovProcesses §§2.1–2.3 | yes, main | yes | |
| 4.1 | GrowthFragmentations §§1.2, 4.3 | yes, #5770 | yes | |
| 4.2 | GrowthFragmentations §§3.1–3.2, 5.2 | yes, #5770 | yes | `shifted_exponent` gives e^{κ(q)} |
| 4.2 | PositiveSelfSimilarMarkovProcesses §§4.2–4.3, 6.2 | yes, main | yes | perpetual criterion needs no moments |
| 4.3 | GrowthFragmentations §§1.2, 5.2, 6.3 | yes, #5770 | yes | extinction for a > 0 |
| 5.1 | GrowthFragmentations §§1.1–1.2, 2.1, 3.1, 6.2 | yes, #5770 | yes | `maxima` |
| 5.1 | PositiveSelfSimilarMarkovProcesses §§4.1, 4.3 | yes, main | yes | |
| 5.1 | StableSupremumLadder §1.2 | yes, main | yes | |
| 5.1 | SkorokhodSpace §§1.2, 1.4 | yes, main | yes | |
| 5.2 | GrowthFragmentations §§2.1–2.2, 3.3, 4.2, 6.2 | yes, #5770 | yes | |
| 5.3 | GrowthFragmentations §§1.2, 3.2, 4.3, 6.1 | yes, #5770 | yes | upper-root martingale needs an interior q, present |
| 5.4 | GrowthFragmentations §§2.1–2.3, 3.1, 6.1 | yes, #5770 | yes | |
| 5.5 | GrowthFragmentations §§3.1, 6.1–6.2 | yes, #5770 | yes | |
| 6.1 | GrowthFragmentations §§1.2, 3.1, 6.5 | yes, #5770 | yes | triplet, domain q > 3/2, roots 2 and 3 |

Dependency check output: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)` (no UPWARD or CYCLE line; GrowthFragmentations is a new roadmap in an open pull request, the other five suppliers are on main).

Overlap check: read GrowthFragmentations, BranchingRandomWalks, PositiveSelfSimilarMarkovProcesses, MarkovBranchingTrees; nothing shared (GrowthFragmentations' scope section puts intrinsic area and spinal decompositions in physical time outside itself; BranchingRandomWalks owns the family spine, cited in §1.1; MarkovBranchingTrees excludes growth-fragmentations). ExchangeablePartitions, StableHeightProcess, StableSupremumLadder and SpectrallyPositiveLevyProcesses were searched for "intrinsic area", "spinal decomposition" and "Esscher" only: no hit. Ownership against the other open pull requests was checked by that search, not by reading each.

- Source locators checked against the text: 17 (15 in [BBCK], arXiv v2; [Ged, Profile] p. 5; [Ged, Area] §4.1, Lemma 2, p. 8); all found where cited, with the hypotheses the README attributes to them.
- Library declarations opened at the pins: 18 (Tau Ceti `Cadlag.ofFun`, `renewalCountNat`, `renewalCountNat_eq_iff`, `arrival`, `ae_tendsto_arrival_atTop_of_expMeasure`, `hasIndepIncrements_renewalCountNat_of_expMeasure`, `hasLaw_renewalCountNat_sub_renewalCountNat_poissonMeasure`, `lintegral_compoundPoissonMeasure`, `measurable_infinitePi`, `map_infinitePi_comp_injective`, `Measure.exists_map_frestrictLe_eq`, `nnvolume`; Mathlib `generateFrom_measurableCylinders`, `isPiSystem_measurableCylinders`, `ext_of_generate_finite`, `Measurable.measure_of_isPiSystem`, `Integrable.tendsto_ae_condExp`, `Integrable.tendsto_eLpNorm_condExp`); all exist.
- Cross-roadmap citations resolved: 38 rows above, none missing.
- Elaboration: the file itself fails on its import (R01); on the scratch copy with the suppliers prepended, 0 errors and 22 `sorry` warnings; `#check @name` run for all 64 declarations, every binder the README states is present (nothing changed).
- One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 22 theorems of the scratch copy: none closes.
- Change outside the folder: none.

Source independence: 23 passages compared with 3 sources, none shared; largest share BBCK, 15 of 17 locators; contents compared with BBCK (§§2.1–2.3, 3.1–3.3, 4.1–4.3, 5, 6): independent (Layers 1–2 ↔ §4.1 and §4.3, Layer 3 ↔ §2.3, Layer 4 ↔ §4.3, Layer 5 ↔ §3.3, in another order and with other scope).

Research link: Layers 1–5 state, with weaker hypotheses, the spinal decompositions, intrinsic area measure and temporal martingale identities of Bertoin, Budd, Curien and Kortchemski (arXiv 1605.00581) and the area profile studied by Ged (arXiv 1709.03610, 1908.03746); Layer 6 is their triangulation case. Rests on the README's references and the three texts read.

## Not verifiable

- The journal version of [BBCK]: only arXiv v2 was read, so the agreement of its numbering and pages with the published article was not checked.
- The triangulation driver of Bertoin–Curien–Kortchemski (the source behind GrowthFragmentations §6.5): not a source of this README and not read; §6.1 was checked against GrowthFragmentations §6.5 and by direct integration only.
- GrowthFragmentations itself is under its own review; its sections were read for what they state, not re-verified.

Automatic checks set aside as false positives: the report that the name `BranchingRandomWalks.spineLaw` occurs nowhere (it is a declaration of the `Suggested.lean` of BranchingRandomWalks on main, which the search of the pinned libraries does not cover).

## Source issues

- **Misprint** in BBCK at §2.3, p. 13: the source says the distance on the boundary of the Ulam tree is the exponential of minus the infimum of the generations where two leaves share an ancestor; it should be the supremum (the infimum is always zero); affects nothing.
- **Misprint** in BBCK at §2.3, p. 10, proof of Theorem 3.7(ii), p. 19, and §4.3, p. 27: the source says uniform integrability and the moments of the Malthusian martingale are in "Lemma 4.2"; it should be Lemma 2.3 (no Lemma 4.2 exists); affects nothing.
- **Gap** in BBCK at Theorem 3.7(ii), p. 18–19: the source says the martingale is bounded in every L^p below the ratio of the roots, citing the moment equivalence; it should restrict to non-geometric cells or give another argument, since Lemma 2.3(ii) assumes them; affects the proof.
- **Gap** in BBCK at the proof of Theorem 3.7(i), p. 19: the source says the sum of birth weights of generation n+1 born by time t converges to the area of leaves born by t "by definition"; it should give a limiting argument (the events are not cylinders); affects the proof.

## For the human reviewers

- Scope: §§3.1–3.2, 4.3, 5.1 and 5.4 state results beyond the cited texts (geometric cells, the endpoint moment, no derivative hypotheses at the roots, profile continuity, the conditional law of remaining area); their proofs are the README's own sketches.
- Scope: the references are arXiv versions only (BBCK v2, Ged v3 and v1); the README names no journal reference.
- Not tested: the only supplier of cell systems, GrowthFragmentations, is an open pull request of the same author (#5770); this review assumed its sections as written at head `4d4e3c4`.
- Licence: the scope section links two declarations of a third-party GitHub repository (maix00/BranchingProcess, commit `3688735`) as related Lean work; the Lean names here differ; its licence was not read.
