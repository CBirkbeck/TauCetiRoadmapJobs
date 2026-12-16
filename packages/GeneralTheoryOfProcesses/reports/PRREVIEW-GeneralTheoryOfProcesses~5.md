# Review of GeneralTheoryOfProcesses (pull request #6410 at be55eb2)

**Verdict:** accepted

**Summary.** Accepted: no statement of the roadmap was found false or unsupported, the statements and Checks of the fifteen sampled sections and of the headline theorems were recomputed and hold, and `Suggested.lean` elaborates with `sorry` as its only warning. Three of the four small corrections of the previous review are applied (names, the unused section variable, the hypotheses of §4.5 and §2.6). There are two small corrections (classical statements still cited by chapter; one name presented as Tau Ceti's that the pinned library does not have) and four format notes, none blocking. Five points are left to the human reviewers, as before: the relation to StochasticCalculus and to the library declarations the roadmap asks to replace, the reuse of brownian-motion code, and the two main sources, which could not be read.

## C01 — Several classical statements are still cited by chapter or without a number

A locator that is a chapter does not let a reader find the statement. He–Wang–Yan is cited as "Chapter 1" for analytic sets and pavings (§1.6, opening), "IV §3" for the accessible and totally inaccessible parts (§1.10), "Chapter II" for optional sampling (§2.1, target 2), "Chapter VIII §2" (§2.4), "Chapter III §4 and Chapter VII" (§2.5) and "Chapter V" for the Doob–Meyer theorem (§3.2, target 3); Diestel–Uhl is cited with no number for the closure of uniformly integrable martingales (§2.2, target 4). The neighbouring citations show the form wanted (He–Wang–Yan 1.25–1.32, 4.5–4.8, 5.27; Beiglböck–Schachermayer–Veliyev Theorem 1.1). Give the theorem numbers for these seven.

## C02 — §3.2, target 2 presents a name as Tau Ceti's that the pinned library does not have

The sentence reads "(Tau Ceti `IsClassDL.uniformIntegrable_predictablePart`, `uniformIntegrable_martingaleSeqTop`)". The first is in `TauCeti/Probability/Martingale/DoobMeyer/UniformIntegrable.lean`; the second is declared neither in the pinned Tau Ceti nor in `Suggested.lean`, so a reader who looks for the uniform integrability of the martingale parts `M^n_⊤` in the library finds nothing. It is a proposed name for a statement this roadmap proves (the route derives it from the first: `M^n_⊤ = S_⊤ − A^n_⊤`). Move it out of the parenthesis that begins with "Tau Ceti", for instance "(Tau Ceti `IsClassDL.uniformIntegrable_predictablePart`; then `uniformIntegrable_martingaleSeqTop`)".

## N01 — The Lean file is the formalization's catalogue rather than the headline theorems

Unchanged: 264 declarations, of which 144 are sorried theorems. Every headline is stated and nothing is lost; the file would read as the acceptance test if it kept the headlines and the definitions they need.

## N02 — The example of a `## Provenance` docstring no longer renders

In the provenance section (README lines 4307–4312) the fenced block of the previous head became a double-backtick span that runs across a blank line, so the example shows stray backticks and its first line is glued to the text. Restore the fenced block.

## N03 — Sentences addressed to implementers

"**Take code from it.**" in the overview and the instructions of the provenance section describe how to work rather than the mathematics; the provenance section alone would carry them.

## N04 — Two points of naming and layout

§2.2, target 2 keeps the proposed names `HasRadonNikodymProp.prod`, `.withLpProd`, `.pi`, `.piLp`, `.of_antilipschitzWith`, while targets 1 and 3 and the Lean file now use the prefix of `TauCeti.HasRNP` (`InnerProductSpace.hasRNP`, `HasRNP.exists_withDensityᵥ_eq_of_forall_enorm_le`). Four lines of `Suggested.lean` are longer than 100 characters (1794, 2524, 2627, 2632).

## Previous findings

- C01 of the previous review (names): applied. `Suggested.lean` now declares `IsClassD.doob_meyer`, `IsClassDL.doob_meyer` and `IsLocalSubmartingale.locally_isClassD_real`; the README names `InnerProductSpace.hasRNP`, `HasRNP.exists_withDensityᵥ_eq_of_forall_enorm_le` and `Martingale.condExp_limitProcess_ae_eq_stoppedValue'` as the Lean file does. One prefix is left (N04).
- C02 (unused section variable): applied, "`omit [CompactIccSpace ι] in`" before `StieltjesFunction.borel_le_caratheodory`; the file elaborates with `sorry` as the only warning, so the sentence of the description is now true.
- C03 (locators by chapter): not changed (C01 above).
- C04 (hypotheses): applied. §4.5 now opens its targets with "From target 5 on, `ι` is an index of the conventions, `P` is finite and the filtration satisfies the usual conditions", and §2.6, target 5 reads "with `ι` Polish and `P` finite"; both agree with the elaborated types.
- Question (the sentence on submartingales in ordered Banach spaces, §2.6, target 2): the sentence is removed.
- N01 and N03: not changed (N01, N03 above). N02 (code spans over a line end): repaired, no line of the README has an unclosed span, apart from the block of N02 above.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.1 dense set, ceiling | ℕ; `[0,1]`, paths `0` and `1_{t=1}`; `D.ceil ∘ τ` | `denseSet ℕ = univ`; agree on `[0,1)`, differ at `1 ∈ denseSet`; `{ceil τ ≤ u} = {τ ≤ max D∩Iic u}` | holds | none |
| 0.2 jump | ℕ at `n`, at `0`; `f : ℕ → ℝ` with `leftLim` | `f n − f(n−1)`; `0`; `f t − leftLim f t = 0` at every `t` since `𝓝[<] t = ⊥` | holds | none |
| 1.3 predictable time | ℕ; `τ = 1` on `A`, `2` on `Aᶜ`, `𝓕_t` trivial for `t < 1` | `{τ=0} ∈ 𝓕_0`, `{τ ≤ n+1} ∈ 𝓕_n`; `{τ ≤ t} = ∅, A, Ω`; section of `[[τ]]` at `1` is `A ∉ 𝓕_{1−}` | holds | none |
| 1.6 capacities | `Measure.capacity`; Tau Ceti `IsChoquetCapacity` | fields `mono`, `iUnion_eq`, `iInter_isClosed_eq`: a `Capacity` for closed sets | holds | none |
| 1.7 début, sections | ℕ; Borel set with non-Borel projection | `{D ≤ n} = ⋃_{k≤n} E_k`; `A =ᵐ π(s)` cannot be `A = π(s)` | holds | none |
| 1.8 section theorems | ℕ, `ε = 0`; `Y = 1_{[[T]]}`, continuous law | début attained; `P(T = t) = 0`, `Y_T = 1 ≠ 0` | holds | none |
| 1.9 foretellable times | graphs `[[S_k]] ⊆ [[τ]]`, errors `2^{−k}` | `inf S_k = τ` on `⋃{S_k < ∞}`, of full measure in `{τ < ∞}`; attained | holds | none |
| 1.10 accessible times | ℕ; the time of 1.3 | graphs of constants cover; graph in those of `1` and `2`, not predictable | holds | none |
| 1.12 elementary integral | `1_{(0,1]} + 1_{(1,2]}` vs `1_{(0,2]}`; `sign(B_3−B_1) 1_{(1,3]}`; `]]σ,τ]]` on ℕ; normal form | `X_{t∧2} − X_0` both; `E\|N(0,2)\| = 2/√π`; `σ < i+1 ≤ τ ⇔ σ ≤ i < τ`; intervals with `t ≤ u′` or `s ≥ u` contribute `0` | holds | none |
| 2.7 class D and DL | `X = M + A`; last time; cofinal `t_n` | `E A_t = E X_t − E X_⊥`, bounded; stopping times `≤ ⊤` are all; `X^{t_n}` of class D | holds | none |
| 3.2 Doob–Meyer class D | finite order; stopped Poisson; BSV12 | `A_n = Σ_{k<n} E[S_{k+1} − S_k \| 𝓕_k]`; `A_t = αt`; BSV12 lines 15–23: right-continuous complete filtration, càdlàg, class D | holds | C02 |
| 3.4 class DL, local | `B²`; Poisson; ℕ | `B²_t − t`; `αt`; Mathlib `predictablePart` by target 4 | holds | none |
| 4.1 Stieltjes integral | ℕ; `f = 1_{[1,∞)}`, `v = id`; `v = 1` | `Σ B(v_k, f_k − f_{k−1})`; `1_{t≥1}`; `f(t) − f(⊥)`, no atom at `⊥` | holds | none |
| 4.4 projections | ℕ, `n = 0`, `1 ≤ n ≤ t`; deterministic Borel `f` | `𝓕_{0−} = 𝓕_0`; `E[M_n \| 𝓕_{n−1}] = M_{n−1}`; `(s,t] = (s,∞) \ (t,∞)` generate Borel | holds | none |
| 4.5 martingale at predictable times | single jump, `A ∈ 𝓕_s`; ℕ, `τ = n`; Poisson at `T` | `E[1_A ξ 1_{s<S≤t}] = 0 − 0` since `A∩{s<S}, A∩{t<S} ∈ 𝓕_{S−}`; `E[M_n − M_{n−1} \| 𝓕_{n−1}] = 0`; `ΔM_T = 1` | holds | none |
| 4.6 compensators | constant `ξ`; `1_{[[1,∞[[}`; ℕ; Tau Ceti `predictableMeasure` | `Aᵖ = A − A_⊥ = 0`; `Aᵖ = A`; `Σ_{k<n} E[A_{k+1} − A_k \| 𝓕_k]`; trim of `timeMeasure T × P` | holds | none |
| 4.7 Banach compensators | ℕ, any Banach `F`; `K_n = sign(A_n − A_{n−1})` | discrete compensator exists without RNP; `Σ \|A_k − A_{k−1}\| = Var`, `K_n ∈ 𝓕_{n−1}` | holds | none |
| 4.8 jumps of compensators | ℕ, `S = n`; `1_{[[1,∞[[}`; `ξ 1_{[[T,∞[[}`, `T` totally inaccessible | `E[A_n − A_{n−1} \| 𝓕_{n−1}]`; `1 = 1`; `P(T = ⊥) = 0`, jump `ξ 1_{S=T} = 0` a.s. | holds | none |
| 4.9 decomposition | compensated Poisson, `ε < 1`; jumps `≤ ε/2` | `B = N`, `C = λt`, `A = M`, small part `0`; `B = 0` | holds | none |
| Lean: Banach hypothesis of §4.7, §4.9 | `exists_isLocallySquareIntegrable_add`, `isPredictableCompensator_compensator` (no `CompleteSpace` binder) | Tau Ceti `HasRNP.completeSpace`: the property implies completeness | agrees with README | none |

- Downstream use: Doob–Meyer for class DL (§3.4, target 2), 7 clauses: index → Conventions; usual conditions → Mathlib `IsRightContinuous`, `IsComplete`; class DL → `TauCeti.IsClassDL`; càdlàg → Mathlib `IsCadlag`; martingale → Mathlib; predictable → Mathlib `IsStronglyPredictable`; `A ⊥ = 0` → statement. Stated in Lean, elaborates.
- Downstream use: compensator in a space with the Radon–Nikodym property (§4.7, target 6), 6 clauses: `HasRNP` → Tau Ceti, BochnerSpaces §7.2; finite and locally integrable variation → §4.2; predictable → Mathlib; local martingale → §2.6; uniqueness → §4.6 target 4; Doléans characterization → §3.3 and §4.6 target 8. Stated in Lean, elaborates.
- Downstream use: decomposition of local martingales (§4.9, target 6; SemimartingaleIntegration §3.1 uses it), 5 clauses: local martingale → §2.6; `HasRNP` → Tau Ceti; jumps → §0.2; locally square-integrable → §2.6; finite variation part → §4.2. Stated in Lean, elaborates.
- Source locators checked against the text: 2 (Beiglböck–Schachermayer–Veliyev Theorem 1.1 at BSV12 line 20, Lemma 2.1 at BSV12 line 88; BSV12 is the arXiv text 1012.5292); all other locators of the sample are into texts that could not be read.
- Library declarations opened at the pin: Mathlib `Martingale`, `condExp`, `StieltjesFunction.outer_Ioc` and `measure` (`DenselyOrdered`), `BoundedVariationOn.vectorMeasure` (`DenselyOrdered`), `Locally`, `locally_induction` hypotheses, `leastGE`, `hittingAfter`, `Set.enumerateCountable`, `IsCompactSystem`, `countableInfClosure`, `measurableSpace_le_predictable_of_measurableSet`, `UniformIntegrable.uniformIntegrable_of_ae_tendsto`; Tau Ceti `IsChoquetCapacity`, `debut`, `isStoppingTime_debut`, `measurableSet_debut_lt`, `Finance.simpleHolding`, `Finance.simpleGains`, `IsClassDL.uniformIntegrable_predictablePart`, `HasRNP`, `HasRNP.completeSpace`, `Filtration.predictableMeasure`, `Martingale.isClassDL_of_ae_isRightContinuous`, `isClassD_of_ae_eq_condExp`: all found except the name of C02.
- Elaboration: `Suggested.lean` elaborates with 144 `sorry` warnings and no other message; no `set_option`, no `sorry` in a definition. The Lean file differs from the head of the previous review by four lines (three names, one `omit`), so its one-tactic probe of all 144 sorried theorems (none closes) stands. The elaborated types of 19 headline and changed declarations were printed and compared with the README: no binder lost.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`. No change outside the four folders of the pull request. The title and description agree with the folder at this head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, §2.2, §4.7 | BochnerSpaces §7.2 | yes, on main | yes | the Radon–Nikodým property |
| §2.2 | BochnerSpaces §7.5 | yes, on main | yes | universality of `[0,1]`; reflexive spaces, separable duals |
| §2.2 | BanachValuedMartingales §4.1 | yes, on main | yes | generated martingales |
| §2.2 | BanachValuedMartingales §4.3 | yes, on main | yes | the Radon–Nikodým criterion |
| §1.12, §4.3 (prose) | SemimartingaleIntegration §1.1 | yes, same pull request | yes | consumer: martingale transforms |
| §2.6 (prose) | SemimartingaleIntegration §2.1 | yes, same pull request | yes | consumer: the Hilbert space of square-integrable martingales |
| §4.9 (prose) | SemimartingaleIntegration §3.1 | yes, same pull request | yes | consumer of the decomposition |
| §2.4, §3.1 (prose) | SemimartingaleIntegration Layer 6, §6.2 | yes, same pull request | yes | consumer: quasimartingales, mean variation along grids |
| §4.6 (prose) | PointProcessLikelihood §3.2 | yes, on main | yes | compensators and stochastic intensities |

Overlap check: read StochasticCalculus (on main and as amended at this head), BanachValuedMartingales and LevyItoDecomposition; predictable times, announcing sequences, the section theorems, Doob–Meyer, projections and compensators of processes are shared with StochasticCalculus, whose head states them as the `ℝ≥0` case and cites this roadmap, so this roadmap is the owner at the head (left to the human reviewers below); nothing shared with the other two. The two other open pull requests that carry StochasticCalculus merge cleanly with this one and do not change this folder.

Source independence: 6 passages compared with 1 source (Beiglböck–Schachermayer–Veliyev: the statement of §3.2 target 3, route steps 2, 3 and 5 of §3.2, the `L¹` Komlós lemma of §3.1, class D), none shared; largest share Métivier, 37 of 89 source citations; contents not compared with Métivier, whose text and table of contents could not be read (by the cited numbers alone the sections do not follow its order: 5, 4, 3, 6, 7, 8–9, 23, 13, 15, 13, 14, 13, 15, 23).

Research link: the roadmap states the general theory of processes of Dellacherie–Meyer (1978, 1982) and He–Wang–Yan (1992), with the Doob–Meyer proof of Beiglböck–Schachermayer–Veliyev (2012); it is the prerequisite of semimartingale integration (Bichteler–Dellacherie, Itô's formula) in SemimartingaleIntegration. Rests on the README and on the 2012 article.

## Not verifiable

- Métivier 1982 and He–Wang–Yan 1992: no legal open copy (searched the texts the worker holds, by title; the sources service found none in the earlier rounds). The locators of the sampled sections 1.3, 1.6, 1.10, 4.5, 4.6, 4.7 and 4.8 are into these two books.
- Jacod–Shiryaev 2003 (I.3.13, I.3.16), Dellacherie–Meyer IV.50, Bichteler A.5.8, Karatzas–Shreve Definition 1.4.8, Diestel–Uhl: books with no legal open copy.
- Komlós 1967: paywalled. Rao 1969: not fetched.
- The sampled sections 0.1, 0.2, 1.12, 3.4 and 4.1 carry no source locator; their statements were checked by computation and against the pinned libraries only.
- The brownian-motion repository and the Mathlib fork commit named in the provenance section were not opened; that the targets are proved there was not checked.

Automatic checks set aside as false positives: the phrase "the sections built so far" in the route of §1.7 is mathematics, not a remark about the state of the text; the definitions flagged for choosing their datum (the countable dense set, the two Stieltjes measures of bounded-variation functions, the martingale and predictable parts of a local submartingale) are definitions by choice from an existence statement, which is what the README specifies.

## Source issues

- none

## For the human reviewers

- Scope: StochasticCalculus on main owns these objects at time `ℝ≥0`; this pull request makes it a consumer of the new roadmap, while the merge order lists StochasticCalculus (line 229) before GeneralTheoryOfProcesses (line 489).
- Scope: §§0.3, 0.4, 1.3, 1.5, 2.1, 2.6, 2.7 ask to replace declarations of the pinned Tau Ceti (`TauCeti.IsPredictableTime`, `TauCeti.IsAnnouncingSequence`, the `ℝ≥0` files), and §0.3 rebuilds Mathlib's Stieltjes measures without `DenselyOrdered`.
- Licence: `Suggested.lean` (header "Copyright (c) 2026 Rémy Degenne") keeps definitions taken from brownian-motion files that the README's provenance table marks "redo from the mathematics" (co-authored files).
- Licence: the README tells implementers to copy code from brownian-motion and from a Mathlib fork commit (Apache 2.0), with an attribution scheme of its own (section "Implementation provenance").
- Not tested: Métivier 1982, the source with the largest share of the citations (37 of 89), and He–Wang–Yan 1992 (34): neither text nor table of contents could be read, so wording and arrangement were not compared with them.
