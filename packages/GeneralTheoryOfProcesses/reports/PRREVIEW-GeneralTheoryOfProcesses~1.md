# Review of GeneralTheoryOfProcesses (pull request #6410 at 579fa0f)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. The Stieltjes measure of §0.3 is declared in `Suggested.lean` with body `sorry`, so every Lean statement of Layers 3 and 4 that integrates against a path (the Doléans measure, the Stieltjes integral, the characterization of the compensator) is about an unspecified measure; and §1.5 claims that an announcing sequence has supremum `τ` on every densely ordered index, which fails on `[0, 1]` at `τ = ⊤`. There are three small corrections and four format notes, none blocking. Three points are left to the human reviewers: the relation to StochasticCalculus on main and to the Tau Ceti declarations the roadmap asks to replace, the reuse of brownian-motion code, and the two main sources, which could not be read.

## R01 (P2) — The Stieltjes measure of §0.3 is a definition whose body is `sorry`, and the statements of Layers 3 and 4 are stated through it

`TauCeti.StieltjesFunction.measure` (`Suggested.lean`, line 202) is `noncomputable def … : Measure ι := sorry`. `stieltjesMeasureOfMono`, `BoundedVariationOn.measureAux`, `BoundedVariationOn.stieltjesMeasure`, `kernelOfRightContAdaptedMono`, `doleansMeasureOfMono`, `stieltjesMeasureIic` and `stieltjesIntegral` are all built on it, so `integral_integral_stieltjesMeasureOfMono_eq_of_martingale`, `HasLocallyIntegrableVariation.lintegral_lintegral_compensator`, `compensator_eq_of_doleansMeasureOfMono_eq` and `HasIntegrableVariation.integral_stieltjesIntegral_compensator` state identities between integrals against a measure that the file does not determine: an implementer cannot test a construction against them. The definition also lost its hypotheses: its elaborated type is `[LinearOrder ι] → [TopologicalSpace ι] → [MeasurableSpace ι] → StieltjesFunction ι → Measure ι`, without the order topology, compact intervals, Borel structure and second countability that §0.3 assumes. The module docstring calls it "the one data-valued `sorry`".

A real body is available at the pin, since Mathlib's `StieltjesFunction.outer` needs no density: state the measurability of Borel sets for it as a theorem with `sorry`, `theorem … (f : StieltjesFunction ι) : ‹MeasurableSpace ι› ≤ f.outer.caratheodory`, and define the measure as `f.outer.toMeasure` of that theorem. I elaborated this at the pin with the section's instance binders; the definition then keeps all of them, and it is the construction §0.3 describes. The same rule applies to two smaller places. The instance `approximable_of_secondCountableTopology` (line 125) has body `sorry`; stated as a `theorem` it is an ordinary target of §0.1 (no statement of the file carries an `Approximable` hypothesis that would need the instance). The instances `instNeg`, `instAdd`, `instSub`, `instSMul`, `instAddCommGroup`, `instModule` and the definitions `ofGridSeq` and `map₂` of `SimpleProcess` have `sorry` in their proof fields; the data are real, so either prove the fields or keep only the definitions the stated theorems use.

## R02 (P2) — In §1.5, target 5, `sup σ n = τ` does not hold on every densely ordered index: it fails at `τ = ⊤` when the index has a last time

The target says that `IsAnnouncingSequence.iSup_eq` (`sup σ n = τ`) and `IsAnnouncingSequence.isStoppingTime_limit` "are restated for a densely ordered index, where they hold" (line 1063). Take `ι = [0, 1]`, an index of the conventions that is densely ordered, `τ = ⊤` and `σ n = 1` for all `n`. By the definition of `Announces` (and by `announces_iff`), `σ` announces `τ`: it is monotone, `σ n ≤ ⊤`, `σ n < ⊤`, and every time `v` satisfies `v ≤ σ n`. But `sup σ n = 1 ≠ ⊤` in `WithTop ι`. An implementer restating the Tau Ceti lemma as written would be proving a false statement.

The second lemma does hold there (`{τ ≤ t} = ⋂ {σ n ≤ t}` for `t < 1` and `{τ ≤ 1} = ⋂ {σ n < 1}`), and at finite `τ` the supremum is `τ` on any densely ordered index. The smallest repair is to state `iSup_eq` for a densely ordered index with no last time, or as `sup σ n ω = τ ω` where `τ ω ≠ ⊤`.

## C01 — Several results carry one name in the README and another in `Suggested.lean`

In §2.7 the comparison of the two forms of class D is `classD_of_uniformIntegrable_bounded_stoppingTime` in the README (target 1) and `isClassD_iff_uniformIntegrable_finite` in Lean, and the class DL criterion for martingales is `Martingale.classDL` in the README (target 2) and `Martingale.isClassDL` in Lean; the other names of that section (`ClassD.add`, `classD_iff_norm`, `ClassDL.classD`) use a third convention against `TauCeti.IsClassD`. A prose statement cannot then be matched to its formal one. Use one name for each.

## C02 — The reference list does not match the citations

Karatzas–Shreve (§2.7, "§1.4, Definition 1.4.8") and Bichteler (§1.6, "A.5.8") are cited and not listed under References; Protter is listed and cited nowhere. Add the two entries and drop or cite the third.

## C03 — The Doob–Meyer and Komlós sources are cited without their numbers, and several classical statements have no locator

§3.1 and §3.2 cite Beiglböck–Schachermayer–Veliyev 2012 by year only. In the arXiv version (1012.5292v1) the decomposition for class D on a compact interval is Theorem 1.1 and the `L¹` Komlós lemma for uniformly integrable sequences is Lemma 2.1; these are the numbers to give at §3.2 target 3 and §3.1 target 4. He–Wang–Yan is cited by chapter only in §2.1 ("Chapter II"), §2.4, §2.5 and §3.2 ("Chapter V"). Classical statements with no locator at all include the local square-integrability of a local martingale with bounded jumps (§2.6, target 5) and the local uniform integrability of local martingales (§2.6, target 4).

## N01 — The Lean file is a catalogue of the formalization, not a statement of the headline theorems

`Suggested.lean` has 143 theorems and 118 definitions, structures and instances, and its docstring describes "suggested forms, not an exhaustive checklist". The headline theorems are all there and none of the 143 closes with one tactic, so nothing is lost; but the file would read as the acceptance test if it kept the headlines and the definitions they need, and left API lemmas such as `stopIndicator_stopIndicator`, `jump_nat` and `IsCadlag.norm_sq` to the README.

## N02 — About 600 names in code font are declared nowhere

Targets list their API by name (`Announces.const_max`, `Finset.tendsto_ceil`, `ClassDL.locally_classD`, …) although `Suggested.lean` does not declare them, so a reader cannot tell a proposed name from a declaration of the file or of the pinned libraries. Say once that the names in the target lists are proposed names taken from the cited formalization, or write them in prose.

## N03 — Subscripts with braces outside code spans

The overview writes `𝓕_{k−1}`, `1_{[0, t]}`, `𝓕_{τ−}` in running text (lines 8, 41, 42, 50, 82), and a few code spans in §2.4 and §2.7 are broken across lines so that their braces fall outside. Put these in code spans.

## N04 — Sentences about the state of the code rather than the mathematics

"**Take code from it.**" (overview), "the names they have in the existing formalization cited in the last-but-one section" (Conventions), and "The existing formalization calls it `IsCompensator`" (§4.6) describe a moment in time; the provenance section already carries this information.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 time sets, `Approximable` instance | ℕ; `[0,1]` with top; `τ = ⊤` | ℕ: `denseSet = univ`, ceil eventually `τ`; `[0,1]`: `1 ∈ denseSet`, ceil `= 1`; `⊤ ↦ ⊤` | holds | body `sorry` (R01) |
| 0.2 jump | ℕ at `n`, at `0`; `⊥` | `f n − f(n−1)`; `f 0 − f 0 = 0`; `leftLim f ⊥ = f ⊥`, jump `0` | holds | none |
| 0.3 Stieltjes measure | ℕ, `{n+1}`, `{0}`; `a ⋖ b` | `f(n+1) − f n`; `0`; `Ioc a b = {b}` mass `f b − f a` | README holds | Lean body `sorry` (R01) |
| 1.1 stochastic intervals | constants; `[[τ]]` | `[[s,t[[ = [s,t) × Ω`; `[[τ]] = [[τ,∞[[ \ ]]τ,∞[[` | holds | none |
| 1.2 left-limit process | ℕ | `X₋ n = X(n−1)`, `𝓕_{n−1}`-measurable; "no jumps" on ℕ forces constant paths | holds | none |
| 1.3 predictable time | ℕ; the two-valued time on `A` | ℕ: `{τ=0} ∈ 𝓕_0`, `{τ ≤ n+1} ∈ 𝓕_n`; section of `[[τ]]` at 1 is `A ∉ 𝓕_{1−}` | holds | none |
| 1.4 optional σ-algebra | ℕ | generated by `{n} × A`, `A ∈ 𝓕_n`; optional = adapted | holds | none |
| 1.5 `Announces` | ℕ: `u = 0`, `t = 1`; `[0,1]`: `u = 1`, `t = ⊤`; `{0,1}`-valued `τ` | announces in each case; `sup u = 1 ≠ ⊤`; `τ` not a stopping time on ℕ | `iSup_eq` fails with a last time | R02 |
| 1.8 section theorems | ℕ, `ε = 0`; `Y = 1_{[[T]]}` | début `{D ≤ n} = ⋃_{k≤n} A_k ∈ 𝓕_n`; agreement at fixed times only | holds | none |
| 1.10–1.11 accessible times, jumps | ℕ; `1_A 1_{[1,∞)}` | every time on ℕ accessible; jump set `{1} × A` accessible, not predictable | holds | none |
| 2.1 optional sampling Checks | `X_t = 1_{t=U}`; `X_j = −2^j 1_{[0,2^{−j})}` | `E X^U_t = min(t,1)`; `E[X_{j+1} \| 𝓕_j] = X_j`, `E\|X_j\| = 1`, limit 0 | holds | none |
| 2.2 RNP Check | `X_n = 2^n 1_{I_n(ω)}` in `L¹` | martingale; `‖X_{n+1} − X_n‖ = 1/2 + 1/2 = 1` | holds | none |
| 2.6 local martingales | constant Cauchy `ξ`; `τ_n = ⊤` on `{\|ξ\| ≤ n}` | `1_{τ_n>⊥} X^{τ_n} = ξ 1_{\|ξ\|≤n}` bounded | holds | none |
| 2.7 class D comparison | second-countable order, no max | countable dense set is cofinal; `τ ∧ t_n → τ` eventually equal | holds | names (C01) |
| 3.1 Komlós `L¹` | `f_n = n 1_{[0,1/n]}`; `(−1)^n` | integral 1, pointwise limit 0, no `L¹` limit; averages 0 | holds; BSV12 line 88 (Lemma 2.1) | locator (C03) |
| 3.2 Doob–Meyer class D | finite order; stopped Poisson | `A_n = Σ_{k<n} E[S_{k+1} − S_k \| 𝓕_k]`; `A_t = αt` | holds; BSV12 lines 20–23 (Theorem 1.1) | locator (C03) |
| 3.3 uniqueness | ℕ; `N` vs `αt` | predictable martingale: `N_n = E[N_n \| 𝓕_{n−1}] = N_{n−1}`; adapted pair differs | holds | none |
| 3.4 class DL, local | `B²`; Bessel(3) inverse | `B²_t − t`; `−M` submartingale not DL | holds | none |
| 4.1 Stieltjes integral | ℕ; `f = 1_{[1,∞)}`, `v = id` | `Σ B(v_k, f_k − f_{k−1})`; value `1` for `t ≥ 1`; `∫ 1 df = f(t) − f(⊥)` | holds | measure `sorry` (R01) |
| 4.2 finite variation | ℕ predictable; `A_n = ξ 1_{n≥1}` | `ρ_n` stopping, variation `≤ n`; `{τ ≥ 1}` trivial so not in `𝒜_loc` | holds | none |
| 4.3 integral process | `V = 1_{[[⊥,τ]]}` | `A_{t∧τ} − A_⊥` | holds | none |
| 4.4 projections | ℕ | `ᵖX_n = E[X_n \| 𝓕_{n−1}]`, `ᵖX_0 = E[X_0 \| 𝓕_0]`; `ᵖ(M1_{[0,t]})_n = M_{n−1}` | holds | none |
| 4.5 martingale at predictable times | single jump, `A ∩ {s < S ≤ t} ∈ 𝓕_{S−}`; Poisson at `T` | `E[1_A ξ 1_{s<S≤t}] = 0`; `ΔM_T = 1` at non-predictable `T` | holds | none |
| 4.6 compensator | deterministic `a`; ℕ | `a − a(⊥)`; Doob predictable part | holds | Lean through `sorry` measure (R01) |
| 4.7 RNP existence | incomplete `F` | `m(A) = λ(A)x` has no density (integral 0): `HasRNP` forces completeness, Lean = README | holds | none |
| 4.8 jumps of compensators | `ξ 1_{t≥1}`, `ξ ∈ 𝓕_0` not integrable; `1_{[[1,∞[[` | hypothesis `ΔA_S` integrable fails; `ΔAᵖ_1 = 1` | holds | none |
| 4.9 decomposition | compensated Poisson, `ε < 1` | `B = N`, `C = λt`, `A = M`, `N`-part `0` | holds | none |

- Downstream use: Doob–Meyer for class DL (`ClassDL.doob_meyer`), 7 clauses: index → Conventions; usual conditions → Mathlib; class DL → `TauCeti.IsClassDL`; càdlàg → Mathlib `IsCadlag`; martingale → Mathlib; predictable → Mathlib `IsStronglyPredictable`; `A ⊥ = 0` → statement. Elaborates.
- Downstream use: compensator in a space with the Radon–Nikodym property (§4.7 target 6, used by SemimartingaleIntegration), 6 clauses: `HasRNP` → Tau Ceti, BochnerSpaces §7.2; finite and locally integrable variation → §4.2; predictable → Mathlib; local martingale → §2.6; uniqueness → §4.6 target 4; Doléans characterization → §3.3, through the measure of R01.
- Downstream use: decomposition of local martingales (§4.9 target 6, used by SemimartingaleIntegration §3.1), 5 clauses: local martingale → §2.6; `HasRNP` → Tau Ceti; jumps → §0.2; locally square-integrable → §2.6; finite variation part → §4.2. Elaborates.
- Source locators checked against the text: 2 (Beiglböck–Schachermayer–Veliyev Theorem 1.1 and Lemma 2.1); the other 85 are into texts that could not be read.
- Library declarations opened at the pin: Mathlib `StieltjesFunction.measure`, `outer`, `outer_Ioc`, `outer_trim` (`Mathlib/MeasureTheory/Measure/Stieltjes.lean`); Tau Ceti `IsClassD`, `IsClassDL` (`Probability/Martingale/ClassD.lean`), `HasRNP` (`MeasureTheory/VectorMeasure/RadonNikodymProperty/Basic.lean`), `IsPredictableTime`, `IsAnnouncingSequence` (`Probability/Process/Predictable/StoppingTime.lean`), `debut`, `stochasticIco_eq_sdiff`.
- Elaboration: `Suggested.lean` elaborates with 153 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `aesop`) on all 143 sorried theorems: none closes. The elaborated types of all 260 declarations were compared with the README; 19 lost a section binder, 18 harmlessly (definitions whose body does not use it, theorems that rebind `ι`), one is R01.
- Dependency check: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`.
- No change outside the four folders of the pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, §2.2, §4.7 | BochnerSpaces §7.2 | yes, on main | yes | defines `HasRNP`, names `hasRNP_iff_finite_measures` |
| §2.2 | BochnerSpaces §7.5 | yes, on main | yes | universality for finite measures; reflexive spaces and separable duals |
| §2.2 | BanachValuedMartingales §4.1 | yes, on main | yes | forward convergence of Banach-valued martingales |
| §2.2 | BanachValuedMartingales §4.3 | yes, on main | yes | equivalence with the Radon–Nikodym property |
| §1.12, §2.6, §3.1, §4.3, §4.9 (prose, no `*Needs:*`) | SemimartingaleIntegration §1.1, §2.1, §3.1, §6.2 | yes, same pull request | yes | consumer; §6.2 target 11 uses the `L²` Komlós lemma |
| §4.6 (prose) | PointProcessLikelihood §3.2 | yes, on main | yes | owns `IsCompensator` for marked point processes |

Overlap check: read StochasticCalculus (on main and as amended at this head), BanachValuedMartingales, OptimalStopping, PointProcessLikelihood; predictable times, announcing sequences, the section theorems, Doob–Meyer, projections and compensators of processes are shared with StochasticCalculus, whose head states them as the `ℝ≥0` case and cites this roadmap, so this roadmap is the owner at the head; compensators of marked point processes stay with PointProcessLikelihood; nothing shared with the other two.

Source independence: 6 passages compared with 1 source (Beiglböck–Schachermayer–Veliyev), none shared; largest share Métivier, 37 of 87 locators; contents not compared with Métivier, whose text and table of contents could not be read (by the cited section numbers alone the layers do not follow its order: 4–5, 3, 6, 7, 8–9, 23, 13, 23, 13–14, 15, 23).

Research link: the roadmap states the general theory of processes of Dellacherie–Meyer (1978, 1982) and He–Wang–Yan (1992), with the Doob–Meyer proof of Beiglböck–Schachermayer–Veliyev (2012); it is the prerequisite of semimartingale integration (Bichteler–Dellacherie, Itô's formula) in SemimartingaleIntegration. Rests on the README and on the 2012 article.

## Not verifiable

- Métivier 1982 (37 locators), He–Wang–Yan 1992 (34), Jacod–Shiryaev 2003 (8), Dellacherie–Meyer IV.50, Diestel–Uhl, Karatzas–Shreve, Bichteler: books with no legal open copy; the sources service found none.
- Komlós 1967 (DOI 10.1007/BF02020976): paywalled.
- Rao 1969 (Math. Scand. 24): the journal's page is on a host the sources service does not classify.
- The brownian-motion repository and the Mathlib fork commit named in the provenance section were not opened; that the targets are proved there was not checked.

Automatic checks set aside as false positives: the phrase "the sections built so far" in the route of §1.7 is mathematics, not a remark about the state of the text; the definitions flagged for choosing their datum (`denseCountable`, `stieltjesMeasure`, `martingalePart`, `predictablePart`) are definitions by choice from an existence statement, which is what the README specifies.

## Source issues

- none

## For the human reviewers

- Scope: StochasticCalculus on main owns these objects at time `ℝ≥0`; this pull request makes it a consumer of the new roadmap, while the merge order lists StochasticCalculus (line 228) before GeneralTheoryOfProcesses (line 482).
- Scope: §§0.3, 0.4, 1.3, 1.5, 2.6 ask to replace declarations of the pinned Tau Ceti (`TauCeti.IsPredictableTime`, `TauCeti.IsAnnouncingSequence`, `ElementaryIntegrand`, the `ℝ≥0` files) by general ones "with no compatibility aliases".
- Licence: `Suggested.lean` (header "Copyright (c) 2026 Rémy Degenne") takes definitions from brownian-motion files that the README marks "redo" for having other authors, e.g. `kernelOfRightContAdaptedMono` (line 1703, Yongxi Lin), `SimpleProcess` (Degenne, Zhu), `DiscreteApproxSequence` (Kexing Ying).
- Licence: the README tells implementers to copy code from brownian-motion and from a Mathlib fork commit (Apache 2.0), with an attribution scheme of its own (section "Implementation provenance").
- Not tested: Métivier 1982, the source with the largest share of the locators (37 of 87), and He–Wang–Yan 1992 (34): neither text nor table of contents could be read, so wording and arrangement were not compared with them.
