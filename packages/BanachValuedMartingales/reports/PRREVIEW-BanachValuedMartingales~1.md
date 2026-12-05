# Review of BanachValuedMartingales (pull request #3628 at c5b66f3)

**Verdict:** accepted

**Summary.** Accepted: the adversarial pass found no false or unsupported statement, the constants in §§2.3, 5.2, 6.2, 6.3, 7.2 and 8.1 recompute to the stated values, and every supplier section resolves on main. There are three small corrections and three format notes, none blocking, and one question about a source's numbering. The book that carries 26 of the 33 source locators (Analysis in Banach Spaces I) is behind a paywall, so its locators and its table of contents were not checked against the text; that is left for the human reviewers.

## C01 — Twenty-five Tau Ceti declarations named in the README exist only after the pinned Tau Ceti commit

A reader who looks for them in the library the Lake manifest pins finds nothing, and the sentence that opens the supplier contracts ("The Lake manifest specifies the dependencies used by the suggested Lean statements") suggests that the manifest is where to look. The pin is the commit of 4 November 2026; the links in the README point at commits of 3 and 4 December, where I found each name I opened (for example `TauCeti.HasRNP` and `TauCeti.hasRNP_def`, `MeasureTheory.martingale_sum_range`, `MeasureTheory.Martingale.stoppedProcess_of_countable_range`, `MeasureTheory.Martingale.eLpNorm_biSup_eNorm_le`, `TauCeti.mul_setLIntegral_lt_maximalFunction_le` with constant `5 ^ finrank`, `TauCeti.uncenteredMaximalFunction_le_two_pow_mul_maximalFunction`). At the pin none of the following occurs: `martingale_sum_range`, `Martingale.stoppedProcess_of_countable_range`, `Martingale.eLpNorm_biSup_eNorm_le`, `Supermartingale.stoppedProcess`, `Supermartingale.condExp_stoppedValue_ae_le`, `StronglyAdapted.martingale_iff_setIntegral_eq`, `HasRNP`, `hasRNP_def`, `condExpLinftyCLM`, `CompatibleCouple.ComplexMethodSpace`, `ComplexMethodSpace.ofPiLp`, `CompatibleCouple.KMethodSpace`, `Probability.integral_norm_sum_smul_sq_eq_sum_norm_sq`, `rademacherMoment_smul_le`, `rademacherMoment_le_kahaneConst_mul`, `eLorentzNorm_top_eq_iSup_mul_measure_rpow`, `dyadicMaximalFunction`, `uncenteredMaximalFunction`, `uncenteredMaximalFunction_le_two_pow_mul_maximalFunction`, `mul_setLIntegral_lt_maximalFunction_le`, `lintegral_rpow_maximalFunction_mul_le`, `lintegral_tsum_maximalFunction_rpow_le`, the two `lintegral_rpow_tsum_maximalFunction_rpow_le_of_…` theorems and `setLAverage_enorm_sub_setAverage_rpow_le_of_bmoSeminorm_le`.

Nothing stated becomes false: `Suggested.lean` already avoids them (the interval density condition is written out in `rnp_iff_bounded_martingale_convergence`, and the module docstring says the interpolation theorem of §7.1 waits for the two interpolation spaces). The smallest change is one sentence under "Exact supplier contracts" saying that the linked Tau Ceti declarations are those of the linked commits, which are later than the manifest's pin, and that the Lean file uses only what the pin has.

## C02 — The Gundy and Davis statements in Lean assume a backward limit that §4.1 proves always exists

§5.1 says the decomposition is constructed "for every `L¹` martingale on ℤ", and §5.2 assumes only that the running maxima lie in one `Lᵖ`. In `Suggested.lean`, `gundy_decomposition` and `davis_decomposition` both take a function `u` and the hypothesis that `fₙ → u` almost everywhere as `n → −∞`. Under the other hypotheses this limit exists by `backward_Lp_limit` (at `p = 1` for Gundy, at the assumed exponent for Davis), so the hypothesis restricts nothing, but the prose and the formal statement differ in form and an implementer cannot tell which is meant. Either say in §§5.1–5.2 that the backward value is supplied as an input (as §1.2 does), or quantify `u` existentially in the two conclusions.

## C03 — Two fully proved declarations of `Suggested.lean` mention no object of the roadmap

`tendsto_sum_Ioc_differences` (telescoping of a two-sided sequence in a topological group) and `exists_dual_lift_of_bound_below` (a Hahn–Banach lift through an operator bounded below) are general library lemmas, proved in the file, about free variables only. As acceptance tests they ask an implementer for nothing. They are sound and may stay as proved auxiliaries if the docstrings say so; otherwise the README sentences in §4.1 and §7.2 that describe them carry the content.

## N01 — Two links in the README point at open Mathlib pull requests

"Banach-valued forward convergence (Mathlib proposal)" in §4.1 and "Ordered-vector stopping (Mathlib proposal)" in the supplier contracts cite pull-request numbers; a reader a year from now cannot tell what they became. State the result needed, or drop the links.

## N02 — No target lists what it needs

Cross-layer use is only in the prose (for example §6.3 uses §5.2 and §2.2, §7.1 uses §6.3 and §2.2, §8.2 uses §2.3 and §4.1). A `*Needs:*` line per subsection would let an implementer see the order without reading every proof sketch.

## N03 — Several library names are given without their namespace

`Adapted.isStoppingTime_hittingBtwn`, `Submartingale.stoppedProcess`, `Integrable.tendsto_ae_condExp`, `condExp_indicator`, `convexHull_pi` and `exists_extension_norm_eq` are in `MeasureTheory` or other namespaces at the pin; the other library names in the README are fully qualified.

## Questions for the author

- Kemppainen is cited by "Theorem 6.2, p. 21" (Gundy decomposition) and "Theorem 6.7, p. 25" (equivalence of the RMF conditions). In the arXiv version (0912.3358v3), the only one I could read, the Gundy decomposition is Theorem 6.1 and the equivalence is Theorem 6.6; Theorem 5.1 has the same number. Do the cited numbers and pages agree with the Studia Mathematica version? If so, a word saying that the published numbering is cited would save a reader of the arXiv text the search.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `RelativeExpectation`, `MartingaleOnCover`, `martingaleOnCover_iff` | integrable levels, cover = whole space; `L∞` level on infinite measure | cover `{univ}` gives Mathlib's `Martingale`; proof in file elaborates | sound |
| 1.2 `stop_start` | `ℓ¹`-valued, N equiprobable atoms, start at initial time | `‖e_ω − mean‖₁ = (1−1/N)+(N−1)/N = 2(1−1/N)`; factors 1, 2, 2 | sound |
| 2.1 `weighted_doob` | weight `w` against `w★`; soft threshold at `λt` | strong and weak-weak: `min_λ λ^(1−p)/((p−1)(1−λ)) = p′ᵖ` at `λ = 1/p′`; hard threshold would give `p^(1/p)p′` | sound, constant `p′` |
| 2.2 `exists_weak_doob_counterexample` | `h = 1_(0,1) t^(−1/p)`, p = 3, t = 0.3 | weak norm 1; Hardy average / h = 1.5 = `p′`; atom `(0,nδ]` gives factor `t/(t+δ)` | sound |
| 2.3 `adapted_johnNirenberg`, `johnNirenbergFactor` | `p = q = 1`; `η = (m/(m+q))ᵐ` | `η^(−1/q) = (1+q/m)^(m/q)`, `(1−η^(1/m))⁻¹ = 1+m/q`, `K(1,1) = 8` | sound |
| 3.1 `paleyWalsh_difference_repr` | level `n+1` as function of `n+1` bits | conditional mean over the new bit forces oddness in `rₙ` | sound |
| 3.2 `paleyWalsh_approximation`, dyadic lemmas | `f = 0`, `n = 0`; Haar-order `dyadicFiltration` at `2ʲ` | model exists on any set of positive finite mass; level `2ᵏ` is generation k at the pin | sound |
| 3.3 `exact_scalar_transform_refinement` | constant `v₀ = c`, nonconstant `f₀` | `c g₀ + c(g_{t₀} − g₀) = c f₀`; one split atom carries one coefficient | sound |
| 4.1 `forward_conditional_limits`, `backward_Lp_limit` | dyadic half-line, averages of `1_[0,1)` | `L¹` norm stays 1; `|avg| ≤ ‖f‖ₚ|I|^(−1/p) → 0` for finite p | sound, `p = 1` exception as stated |
| 4.3 `rnp_iff_bounded_martingale_convergence` | density clause against `HasRNP` at the linked commit; band martingales | same predicate up to `IsFiniteMeasure` ↔ `variation univ < ∞`; band j bounded by j | sound |
| 5.1 `gundy_decomposition` | constants against Kemppainen (arXiv Thm 6.1) | `2λ, 4, 3, 4` on both sides; `‖g‖ₚᵖ ≤ (2λ)^(p−1)·4‖f‖₁` | sound |
| 5.2 `davis_decomposition`, `davis_jump_factor_sharp` | N-ary tree, `ℓ¹`-valued | jump `2(1−1/N)`; variation `≤ Mₙ+Aₙ`, `‖Aₙ‖ₚ ≤ p‖Mₙ‖ₚ` gives `p+1`, `p+2` | sound |
| 6.1 `exists_difference_on_split`, `normalize_transform_coefficients` | band `h ≈ α ≤ 1/2` | `‖d‖ₚᵖ = (1−α)ᵖα + αᵖ(1−α) ≤ 2 max(αᵖ,(1−α)ᵖα)`: factor `2^(1/p)` | sound |
| 6.2 good-λ, weak-one, Cotlar | `θ = 1+q/p`, `δ = (θ−1)/(3α+L)`; Gundy at `λ = t/(cK)`; `δ = 1/2` | `4(3e+1) = 36.62 < 37`; `(√10+√8)² = 35.89 ≤ 36`; Cotlar `46.63 ≤ 48` (best 42.43) | sound |
| 6.3 `extrapolate_maximal_transform`, `compare_strong_transform` | p ≥ 1; `s = 1/p+1/q ≤ 1` | `37(p+2)+(p+1) = 38p+75 ≤ 113p`; `8(3e+1) = 73.24 < 74`; `pp′D = p/q+p′/q′` | sound |
| 7.1 projection, duality, Bochner transfer | `s = 1`; `s ≤ r` and `s > r` in `Lʳ(T)` | `2(r/s)^(1/s)` at `s = 1` is `2r`; Minkowski in `L^(r/s)` gives `min(s,r)`; duality loses 2 | sound |
| 7.2 `polydisc_sign_hull_iff`, counterexample | `xⱼ(e) = eⱼζʲ`, n = 8, 64, 512 | ratio `n / sup_φ Σ|cos| = 1.5307, 1.5702, 1.57079 → π/2` | sound |
| 7.3 `rmf_of_binary_tests`, `rmf_change_exponent` | Hilbert fibre; Kemppainen Thm 5.1 and equivalence theorem | `𝔼‖Σ rⱼaⱼfⱼ‖² = Σ|aⱼ|²‖fⱼ‖² ≤ max‖fⱼ‖²` | sound |
| 8.1 `exists_adjacent_cube`, `weighted_cube_maximal` | 200 000 random intervals; nesting `k′ = 2k+(−1)ʲa` | 0 failures; `r < 2h/3` meets ≤ 2 points of `(h/3)ℤ`; `3ᵈ·3ᵈ = 9ᵈ`; `2ᵈ·5ᵈ = 10ᵈ` | sound |
| 8.2 `cube_relative_moments` | `q ≥ 1`, `q < 1`; tail bound at the pin | child factor `2^(d/q)`, `(1+2ᵈ)^(1/q)`; `1+2ε/(c−ε) ≤ 2` iff `ε ≤ c/3` | sound |
| `transform_boundedness_iff` (headline) | reverse implications at `q = 1, 2` | `weak ≤ ‖t‖ ≤ ‖sup‖gⱼ‖‖`, `‖u‖ ≤ f★` under generation | sound |

Downstream use: UMD constant `‖Σ εⱼ dfⱼ‖ₚ ≤ β‖f‖ₚ` and its independence of p, 5 clauses: martingale on a σ-finite filtration → `MartingaleOnCover` (§1.1); finite difference sequence → `FiniteTest` (§6.1); sign transform → `transformAt` with `vⱼ = εⱼ·id` (§6.1); `Lᵖ` norm → Mathlib `eLpNorm`; change of exponent → `compare_strong_transform` (§6.3). A 15-line probe statement of both elaborates against the file with no further hypothesis.

Downstream use: Radon–Nikodým criterion, 3 clauses: interval density property → BochnerSpaces §7.2 (written out in Lean); bounded martingale and its convergence → `BoundedMartingalesConverge` (§4.3); dyadic interval filtration → `TauCeti.unitInterval.dyadicFiltration` at the pin.

Overlap check: read OperatorsOnBochnerSpaces, BochnerSpaces, StochasticCalculus (and BanachSpaceTheory §B6.Cotype2); nothing shared. OperatorsOnBochnerSpaces leaves the sharp Doob constant and the operator-valued pull-out rule to the martingale roadmap; StochasticCalculus §2.2 has the scalar Doob inequality on probability spaces, of which §2.1 here is the weighted σ-finite Banach-valued form. Ownership against the 46 open pull requests whose files were available was searched by object (Gundy, Davis, martingale type, Rademacher maximal function, Paley–Walsh, adjacent grids): no second owner.

Source independence: 3 passages compared with 2 sources (Kemppainen arXiv v3, Friz–Zorin-Kranich arXiv v2), none shared; largest share AiB I, 26 of 33 locators; contents not compared with AiB I, whose text and table of contents could not be read. From the README's own locator ranges the layers are not a run of its sections: Layer 3 draws on 3.1.8–10 and 3.6, Layer 7 on 3.5.23–30, 3.2.9–24 and 3.6.8–12, Layer 8 on 3.2.25–31.

Research link: Layers 5–6 are the Gundy and Davis decompositions and the extrapolation of martingale transforms that the UMD theory of Hytönen–van Neerven–Veraar–Weis (2016) rests on; §7.3 is Kemppainen's (2011) Rademacher maximal function; Friz–Zorin-Kranich (2023) use the Davis decomposition. Rests on the README's scope section and the two texts read.

- Source locators checked against the text: 4 (Kemppainen Thm 5.1, Gundy statement, equivalence theorem; Friz–Zorin-Kranich Thm 2.1); 29 not readable.
- Library declarations opened at the pin: 19 (Mathlib 14, Tau Ceti 5); a further 12 opened at the linked later Tau Ceti commits.
- Cross-roadmap citations resolved on main: 11 roadmaps, 17 sections, 4 heading anchors; all present.
- Dependency check: `depcheck: 52 roadmaps, 231 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Changes outside the folder: none.
- Elaboration: `Suggested.lean` elaborates with `sorry` the only warning (71 admitted theorems, 6 proved).
- One-tactic probe (`rfl`, `intros; trivial`, `simp`) on all 71 admitted theorems: none closed.
- Elaborated signatures compared with the README for all 112 declarations; the 9 flagged for a dropped binder are definitions (`diff`, `runningMax`, `rotationAverage` and the like) whose types do not need it.

## Not verifiable

- AiB I, Chapter 3 and Proposition 2.4.17 (26 locators, including those of all 15 sampled targets): the publisher's page is paywalled; no text read.
- AiB I errata, pp. 166, 182, 194, 214: the authors' page timed out.
- Gundy, Theorem 3.1, pp. 134–138: the Project Euclid landing page offered no file.
- Chatterji, Theorem 6, pp. 31–35: the journal's host is in no licence class known to the sources service.
- Fefferman–Stein, Theorem 1: JSTOR, not readable.
- Kemppainen, published theorem and page numbers: only arXiv v3 was read (see the question above).

## Source issues

- none

## For the human reviewers

- **Not tested.** AiB I carries 26 of the 33 source locators and is paywalled: neither the wording nor the arrangement of the README was compared with its text or its table of contents.
- **Licence.** `Suggested.lean` opens with a copyright line naming an individual and Apache 2.0; other roadmap files on main may or may not carry one.
- **Scope.** The pull request's description says the roadmap covers "the subject of Chapter 3 of Volume I" of one book and announces a separate repository stating the book's results; the README itself does not say it follows the book.
