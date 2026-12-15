# Review of GeneralTheoryOfProcesses (pull request #6410 at c0b3098)

**Verdict:** accepted

**Summary.** Accepted: no statement of the roadmap was found false or unsupported, the two findings of the previous review are repaired (the Stieltjes measure of §0.3 now has a real body, and the announcing-sequence restatements of §1.5 carry the hypotheses under which they hold), and `Suggested.lean` elaborates with no `sorry` in a definition. There are four small corrections (names that differ between the README and the Lean file, among them the Doob–Meyer headline; one build warning that is not a `sorry`; locators still given by chapter; hypotheses the Lean statements carry and the README targets do not repeat) and three format notes, none blocking, and one question for the author. Five points are left to the human reviewers: the relation to StochasticCalculus on main and to the Tau Ceti and Mathlib declarations the roadmap asks to replace, the reuse of brownian-motion code, and the two main sources, which could not be read.

## C01 — Several results carry one name in the README and another in `Suggested.lean`, the Doob–Meyer headline among them

A reader who searches the Lean file for the name the README gives finds nothing, and one name is attached to two different statements. The README names the decompositions `IsClassD.doob_meyer` (§3.2, target 3, line 2773) and `IsClassDL.doob_meyer` (§3.4, target 2, line 2942); the Lean file declares `ClassD.doob_meyer` and `ClassDL.doob_meyer` (lines 1830 and 1908). In §2.7, target 6, the real statement is `IsLocalSubmartingale.locally_isClassD_real` and `IsLocalSubmartingale.locally_isClassD` is the Banach-lattice one (lines 2636–2639); the Lean file gives the second name to the real statement (line 1793). In §2.2 the README writes `HasRadonNikodymProp.of_isReflexive` and `HasRadonNikodymProp.exists_withDensityᵥ_eq_of_forall_enorm_le`, the Lean file `InnerProductSpace.hasRNP` and `HasRNP.exists_withDensityᵥ_eq_of_forall_enorm_le`; in §2.3, target 9, `Martingale.condExp_limitProcess_ae_eq'` against `Martingale.condExp_limitProcess_ae_eq_stoppedValue'`.

Use one name for each; renaming the two Lean theorems to `IsClassD.doob_meyer` and `IsClassDL.doob_meyer` finishes the renaming that the README already made.

## C02 — The Lean file builds with one warning that is not a `sorry`, and the description says there is none

`TauCeti.StieltjesFunction.borel_le_caratheodory` (line 207) is proved, and its proof does not use the section variable `[CompactIccSpace ι]`, so the build reports an unused section variable. The description says the four files build "with only `sorry` warnings". Writing `omit [CompactIccSpace ι] in` before the theorem removes the warning: I elaborated the file with that line and the definition `TauCeti.StieltjesFunction.measure` and everything after it still elaborate, with `sorry` the only warning.

## C03 — Several classical statements are still cited by chapter or without a number

A locator that is a chapter does not let a reader find the statement. He–Wang–Yan is cited as "Chapter II" for optional sampling (§2.1, target 2), "Chapter VIII §2" (§2.4), "Chapter III §4 and Chapter VII" (§2.5) and "Chapter V" (§3.2, target 3); Diestel–Uhl is cited with no number for the closure of uniformly integrable martingales (§2.2, target 4); the local uniform integrability of local martingales and the local square-integrability under bounded jumps (§2.6, targets 4 and 5) have no locator. The two Beiglböck–Schachermayer–Veliyev numbers asked for last time are now given and are right (Theorem 1.1, Lemma 2.1). Give the theorem numbers for the rest.

## C04 — Some README targets do not repeat hypotheses that their Lean statements carry

In §4.5, target 5 says "On an index of the conventions, `P` finite, usual conditions", and targets 6, 7 and 8 (unbounded predictable times, local martingales, a predictable càdlàg martingale has no jumps) say nothing; their Lean statements (`Martingale.condExp_jumpAt_eq_zero`, `IsLocalMartingale.setIntegral_jumpAt_eq_zero`, `Martingale.ae_forall_jump_eq_zero`) all assume a Polish index, a finite measure and the usual conditions. In §2.6, the header says "`P` is finite where stated" and the bounded-jump statement of target 5 does not state it, while `IsLocalMartingale.isLocallySquareIntegrable_of_jump_le` assumes it. A reader cannot tell whether the README claims more than the Lean file. Say once, at the head of the targets of §4.5, that the standing hypotheses of target 5 hold from there on, and add "`P` finite" to the sentence of §2.6.

## N01 — The Lean file is the formalization's catalogue rather than the headline theorems

It has 148 theorems (4 proved, 3 of them private helpers) and 117 definitions, structures and instances. Every headline is stated and none of the 144 sorried theorems closes with one tactic, so nothing is lost; the file would read as the acceptance test if it kept the headlines and the definitions they need.

## N02 — Code spans broken across a line end

In the routes of §2.4 (lines 2200–2201, 2243–2244, 2259–2260) and §2.7 (lines 2654–2655) a code span runs over the line break, so `_{…}` subscripts fall outside it in some renderers. Keep each span on one line.

## N03 — Sentences addressed to implementers

"**Take code from it.**" in the overview and the instructions of the provenance section describe how to work rather than the mathematics; the provenance section alone would carry them. The roughly 600 names in code font that the Lean file does not declare are now covered by the sentence in the Conventions that calls them proposed names.

## Questions for the author

- §2.6, target 2 says that stability "fails for submartingales with values in an ordered Banach space, whose stopped values need not be integrable". Is there an example? On `ℕ` a value at a bounded stopping time is a finite sum of integrable terms, so one must come from continuous time; the README gives none and I could not construct one, so I could not check the sentence.

## Previous findings

- R01 (the Stieltjes measure was `sorry`): repaired. Line 214 now reads `f.outer.toMeasure (StieltjesFunction.borel_le_caratheodory f)`; no definition, instance or structure field of the file contains `sorry`; `approximable_of_secondCountableTopology` is a theorem; the proof fields of the `SimpleProcess` instances are proved.
- R02 (`sup σ n = τ` on every dense index): repaired. §1.5, target 5 now restates it "wherever `τ ω ≠ ⊤`" and restates `isStoppingTime_limit` "on a densely ordered index with at least two points"; both recomputed below.
- C01 (names of §2.7): repaired in the README; the Lean names of the Doob–Meyer theorems were not renamed (C01 above).
- C02 (reference list): repaired. Karatzas–Shreve and Bichteler are listed, Protter is gone.
- C03 (locators): partly repaired (C03 above).
- N01, N03, N04: not changed (N01–N03 above). N02: repaired by the sentence in the Conventions.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 0.2 jump | ℕ at `n`, at `0`; `⊥`; `f` zero before `t`, no jump | `f n − f(n−1)`; `0`; `leftLim f ⊥ = f ⊥`; covering case `f t = f s = 0` | holds | none |
| 0.3 Stieltjes measure (Lean body) | bottom element; `a ⋖ b` | Mathlib `length` removes `botSet`, so mass of `{⊥}` is `0`, not `∞`; `Ioc a b = {b}` mass `f b − f a` | holds | none |
| 0.4 infimum of stopping times; clopen hitting | ℕ; `[0,1]` hit only at `1` | `{inf τ = i} = {inf τ < i}ᶜ ∩ ⋃{τ n ≤ i}`; `1 ∈ denseSet`, union over `d < t` plus `{X t ∈ s}` | holds | none |
| 1.3 predictable time | ℕ; two-valued time on `A` | `{τ = 0} ∈ 𝓕_0`, `{τ ≤ n+1} ∈ 𝓕_n`; section of `[[τ]]` at `1` is `A ∉ 𝓕_{1−}` | holds | none |
| 1.4 optional σ-algebra | ℕ; `]]ρ,∞[[` | generated by `{n} × A`; union over `u ∈ denseSet` in `(ρ, t]` of `[u,∞) × {ρ < u}` | holds | none |
| 1.5 `Announces`, `announces_iff` | ℕ `u = 0, t = 1`; `[0,1]` `u = 1, t = ⊤`; one-point index; test path `1_{[v,∞)}` | announces in each; `sup = 1 ≠ ⊤` only at `τ = ⊤`; `{τ = ⊥} = ⋂{σ n = ⊥}` needs two points | holds as restated | none |
| 1.5 announced ⇒ predictable | `[0,1]`, `τ = ⊤`, `σ = 1`; `τ = 1`, `σ = 1 − 1/n` | `⋂ ]]σ n,∞[[ = ∅ = [[⊤,∞[[`; `= {1} × Ω` | holds | none |
| 1.6 capacities | `Measure.capacity`; Tau Ceti `IsChoquetCapacity` | outer measure: capacitable iff null-measurable; pinned structure is downward continuous on closed sets | holds | none |
| 1.8 section theorems | ℕ, `ε = 0`; `Y = 1_{[[T]]}`, continuous law | début `{D ≤ n} = ⋃_{k≤n} A_k`; `P(T = t) = 0`, `Y_T = 1` | holds | none |
| 1.10–1.11 accessible times, jumps | ℕ; `1_A 1_{[1,∞)}` | graphs of constants cover; jump set `{1} × A`, accessible, not predictable | holds | none |
| 1.12 elementary integral | `sign(B_3 − B_1) 1_{(1,3]}`; `]]σ,τ]]` on ℕ | `E\|N(0,2)\| = 2/√π`; `σ < i+1 ≤ τ ⇔ σ ≤ i < τ` | holds | none |
| 2.1 optional sampling | `X_t = 1_{t=U}`; `X_j = −2^j 1_{[0,2^{−j})}` on `ℕ ∪ {∞}` | `E X^U_t = min(t,1)`; martingale on ℕ, `E\|X_j\| = 1`, bound `2·0 − (−1) = 1` | holds | none |
| 2.2 RNP Check | `X_n = 2^n 1_{I_n(ω)}` in `L¹` | martingale; `‖X_{n+1} − X_n‖ = 1/2 + 1/2 = 1` | holds | none |
| 2.3 uniform integrability | `ξ_n = 2^n 1_{[0,2^{−n})}`; last time `T` | `E ξ_n = 1`, limit `0`; `X_T = E[Z \| 𝓕_T] = Z` | holds | none |
| 2.4 quasimartingales | `X_t = 1_{t>1}`; martingale, `E\|ΔX\| = 1` | right limit at `1` is `1 ≠ X_1`; variation bound `0`; `\|y\| = 2y⁺ − y` | holds | none |
| 2.6 local martingales | Cauchy `ξ`, `τ_n = ⊤` on `{\|ξ\| ≤ n}`; càdlàg `X` | stage `ξ 1_{\|ξ\|≤n}` bounded; same sequence gives the path clause | holds | hypothesis (C04) |
| 2.7 class D and DL | Brownian motion; inverse Bessel(3); `X = M + A` | `E\|B_n\| = √(2n/π)`; local martingale of class DL is a martingale; `E A_t = E X_t − E M_⊥` | holds | names (C01) |
| 3.1 Komlós `L¹` | `f_n = n 1_{[0,1/n]}`; `(−1)^n` | integral `1`, a.e. limit `0`; averages `0`; BSV12 line 88 (Lemma 2.1) | holds | none |
| 3.2 Doob–Meyer class D | finite order; stopped Poisson | `A_n = Σ_{k<n} E[S_{k+1} − S_k \| 𝓕_k]`; `A_t = αt`; BSV12 lines 20–23 (Theorem 1.1) | holds | names (C01) |
| 3.3 uniqueness | `g(x) = x²/(1+x²)`; Poisson vs `αt` | `g(y) − g(x) = φ(x,y)(y − x)`, `φ(x,x) = g′(x)`; adapted pair differs | holds | none |
| 3.4 class DL, local | `B²`; Poisson | `B²_t − t`; `αt`; `M − M′ = A′ − A` from the identity | holds | names (C01) |
| 4.1 Stieltjes integral | ℕ; `f = 1_{[1,∞)}`, `v = id`; right-continuous `f` | `Σ B(v_k, f_k − f_{k−1})`; value `1` for `t ≥ 1`; Dirac weight at `⊥` is `0` | holds | none |
| 4.3 integral process | `V = 1_{[[⊥,τ]]}`; predictable `A`, `V` | `A_{t∧τ} − A_⊥`, also `0 = 0` on `{τ = ⊥}`; left-limit process plus `B(V, ΔA)` | holds | none |
| 4.4 projections | ℕ, `τ = n`, `τ = 0`; rectangle `[a,b] × F` | `M_{n−1} = E[M_t \| 𝓕_{n−1}]`; `𝓕_{0−} = 𝓕_0`; `1_{[a,b]}(τ) M_{τ−}` | holds | none |
| 4.5 martingale at predictable times | single jump, `A ∩ {t < S} ∈ 𝓕_{S−}`; Poisson at `T` | `E[1_A ξ 1_{s<S≤t}] = 0 − 0`; `ΔM_T = 1` at a non-predictable time | holds | hypotheses (C04) |
| 4.6–4.8 compensators | constant `ξ`; `1_{[[1,∞[[}`; jump at predictable `S` | `Aᵖ = 0`; `Aᵖ = A`; `ΔC_S = E[ΔA_S \| 𝓕_{S−}]` on `{‖ΔC_S‖ ≤ n} ∈ 𝓕_{S−}` | holds | none |
| 4.9 decomposition | compensated Poisson, `ε < 1`; jumps `≤ ε/2` | `B = N`, `C = λt`, `A = M`, small part `0`; `B = 0` | holds | none |

- Downstream use: Doob–Meyer for class DL (§3.4, target 2), 7 clauses: index → Conventions; usual conditions → Mathlib; class DL → `TauCeti.IsClassDL`; càdlàg → Mathlib `IsCadlag`; martingale → Mathlib; predictable → Mathlib `IsStronglyPredictable`; `A ⊥ = 0` → statement. Stated in Lean, elaborates.
- Downstream use: compensator in a space with the Radon–Nikodym property (§4.7, target 6; SemimartingaleIntegration cites §4.6 and §4.7), 6 clauses: `HasRNP` → Tau Ceti, BochnerSpaces §7.2; finite and locally integrable variation → §4.2; predictable → Mathlib; local martingale → §2.6; uniqueness → §4.6 target 4; Doléans characterization → §3.3 and §4.6 target 8. Stated in Lean, elaborates.
- Downstream use: decomposition of local martingales (§4.9, target 6; SemimartingaleIntegration §3.1 cites it), 5 clauses: local martingale → §2.6; `HasRNP` → Tau Ceti; jumps → §0.2; locally square-integrable → §2.6; finite variation part → §4.2. Stated in Lean, elaborates.
- Source locators checked against the text: 2 (Beiglböck–Schachermayer–Veliyev Theorem 1.1 at BSV12 line 20, Lemma 2.1 at BSV12 line 88); the others are into texts that could not be read.
- Library declarations opened at the pin: Mathlib `StieltjesFunction.length`, `outer`, `outer_Ioc`, `outer_trim`, `borel_le_measurable` (`Mathlib/MeasureTheory/Measure/Stieltjes.lean`), `BoundedVariationOn.vectorMeasure` (`Mathlib/MeasureTheory/VectorMeasure/BoundedVariation.lean`), the localization lemmas of `Mathlib/Probability/Process/LocalProperty.lean`; Tau Ceti `IsClassD`, `IsClassDL`, `IsChoquetCapacity`, `IsPredictableTime`, `IsAnnouncingSequence`, `ElementaryIntegrand`, `HasRNP.hasRNPWith`, `MemLp.tendsto_eLpNorm_condExp`, and about 45 further names of §0.4, §1.4, §2.2, §2.6 and §3.1, all found.
- Elaboration: `Suggested.lean` elaborates with 144 `sorry` warnings and the one warning of C02. One-tactic probe (`rfl`, `simp`, `infer_instance`, with and without `intros`) on all 144 sorried theorems: none closes. The elaborated types of all declarations were printed and the definitions and the theorems of the table compared with the README: no section binder is lost.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`. No change outside the four folders of the pull request.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions, §2.2, §4.7 | BochnerSpaces §7.2 | yes, on main | yes | defines the property through Lebesgue measure on `[0,1]` |
| §2.2 | BochnerSpaces §7.5 | yes, on main | yes | universality for finite measures; reflexive spaces and separable duals |
| §2.2 | BanachValuedMartingales §4.1 | yes, on main | yes | forward `Lᵖ` convergence of generated martingales |
| §2.2 | BanachValuedMartingales §4.3 | yes, on main | yes | equivalence with the Radon–Nikodym property |
| §1.12, §4.3 (prose) | SemimartingaleIntegration §1.1 | yes, same pull request | yes | martingale transforms; target 7 is the agreement with the Stieltjes integral |
| §2.6 (prose) | SemimartingaleIntegration §2.1 | yes, same pull request | yes | the Hilbert space of square-integrable martingales |
| §4.9 (prose) | SemimartingaleIntegration §3.1 | yes, same pull request | yes | consumer of the decomposition |
| §2.4, §3.1 (prose) | SemimartingaleIntegration Layer 6, §6.2 | yes, same pull request | yes | Rao's decomposition; §6.2 target 11 uses the `L²` Komlós lemma |
| §4.6 (prose) | PointProcessLikelihood §3.2 | yes, on main | yes | owns `IsCompensator` for marked point processes |

Overlap check: read StochasticCalculus (on main and as amended at this head), BanachValuedMartingales, OptimalStopping, PointProcessLikelihood and LevyItoDecomposition; predictable times, announcing sequences, the section theorems, Doob–Meyer, projections and compensators of processes are shared with StochasticCalculus, whose head states them as the `ℝ≥0` case and cites this roadmap in 128 places, so this roadmap is the owner at the head; compensators of marked point processes stay with PointProcessLikelihood; nothing shared with the other three.

Source independence: 6 passages compared with 1 source (Beiglböck–Schachermayer–Veliyev), none shared; largest share Métivier, 38 of 103 source citations; contents not compared with Métivier, whose text and table of contents could not be read (by the cited numbers alone the sections do not follow its order: 5, 4, 3, 6, 7, 8–9, 23, 13, 15, 13, 14, 13, 15, 23).

Research link: the roadmap states the general theory of processes of Dellacherie–Meyer (1978, 1982) and He–Wang–Yan (1992), with the Doob–Meyer proof of Beiglböck–Schachermayer–Veliyev (2012); it is the prerequisite of semimartingale integration (Bichteler–Dellacherie, Itô's formula) in SemimartingaleIntegration. Rests on the README and on the 2012 article.

## Not verifiable

- Métivier 1982 and He–Wang–Yan 1992: no legal open copy; the sources service found none. All locators of the sampled sections 1.4, 1.6, 1.8, 2.1, 4.4, 4.5 and 4.9 are into these two books.
- Jacod–Shiryaev 2003, Dellacherie–Meyer IV.50, Diestel–Uhl, Karatzas–Shreve Definition 1.4.8, Bichteler A.5.8: books with no legal open copy.
- Komlós 1967: paywalled. Rao 1969: not fetched.
- The sampled sections 0.2, 0.4, 2.3, 2.6, 3.4, 4.1 and 4.3 carry no source locator; their statements were checked by computation and against the pinned libraries only.
- The brownian-motion repository and the Mathlib fork commit named in the provenance section were not opened; that the targets are proved there was not checked.

Automatic checks set aside as false positives: the phrase "the sections built so far" in the route of §1.7 is mathematics, not a remark about the state of the text; the definitions flagged for choosing their datum (the countable dense set, the two Stieltjes measures of bounded-variation functions, the martingale and predictable parts) are definitions by choice from an existence statement, which is what the README specifies.

## Source issues

- none

## For the human reviewers

- Scope: StochasticCalculus on main owns these objects at time `ℝ≥0`; this pull request makes it a consumer of the new roadmap, while the merge order lists StochasticCalculus (line 228) before GeneralTheoryOfProcesses (line 485).
- Scope: §§0.3, 0.4, 1.3, 1.5, 2.1, 2.6 ask to replace declarations of the pinned Tau Ceti (`TauCeti.IsPredictableTime`, `TauCeti.IsAnnouncingSequence`, the `ℝ≥0` files) "with no compatibility aliases", and §0.3 rebuilds Mathlib's Stieltjes measures without `DenselyOrdered`.
- Licence: `Suggested.lean` (header "Copyright (c) 2026 Rémy Degenne") keeps definitions marked "Definition from brownian-motion … by" other authors (Kexing Ying, Raphael Coelho, Etienne Marion, Yongxi Lin), from files the README marks "redo"; the `SimpleProcess` proof fields are "adapted from" such a file.
- Licence: the README tells implementers to copy code from brownian-motion and from a Mathlib fork commit (Apache 2.0), with an attribution scheme of its own (section "Implementation provenance").
- Not tested: Métivier 1982, the source with the largest share of the citations (38 of 103), and He–Wang–Yan 1992 (34): neither text nor table of contents could be read, so wording and arrangement were not compared with them.
