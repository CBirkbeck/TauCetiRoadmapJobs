# Review of StableLevyTrees (pull request #5305 at 329f4ad)

**Verdict:** needs changes

**Summary.** One finding blocks acceptance, and it is about order, not mathematics: `Suggested.lean` imports the `Suggested` modules of StableSupremumLadder and StableHeightProcess, which exist only in two open pull requests, so the file does not build at this head. On a copy that prepends those two files at their open heads it elaborates, and no false statement, missing hypothesis or wrong locator was found in the sampled targets, the headline theorems or the 157 supplier citations. There are one small correction and two format notes, none blocking; the human reviewers have two points to read (a licence and an unread source).

## R01 (P2) — `Suggested.lean` does not build at this head: two of its imports name modules that only open pull requests contain

An acceptance test that cannot be elaborated tests nothing, and a reader who checks out this head cannot check any signature. Lines 5–6 of `TauCetiRoadmap/StableLevyTrees/Suggested.lean` import `TauCetiRoadmap.StableSupremumLadder.Suggested` and `TauCetiRoadmap.StableHeightProcess.Suggested`; neither folder is on main or in this branch, and the build of the module stops with "bad import" for both. The description says as much ("it builds upstream once #5302 and #5303 are on `main`").

The statements themselves are not the problem. On a copy that puts the two suppliers' `Suggested.lean` files, as they are at the heads of their pull requests, in front of this file, everything elaborates at the pins: `sorry` on the 25 targets, the five proved checks pass, and every elaborated signature carries the hypotheses its README statement names. The other three imported roadmap modules (ContinuumRandomTrees, FractalGeometry, SpectrallyPositiveLevyProcesses) are on main and build.

The smallest change is no change of text: once StableSupremumLadder and StableHeightProcess are on main, merge main into this branch (or base the branch on theirs now, so that the head contains the two modules), and the file builds as it stands. Restating their definitions here would duplicate them and is not asked for.

## C01 — The mixture law of the grafts before and after the mark, a headline of the summary, is given in §1.4 as a paragraph and is no item under "Prove"

The first headline says that, for `(μ, ν)` drawn from `M_a`, "the grafts before and after `s` are independent Poisson measures of intensities `μ(dt) ⊗ N` and `ν(dt) ⊗ N`". In §1.4 (lines 359–369) this is the paragraph "The mixture form", derived in one sentence from StableHeightProcess §4.5 and the Poisson item; the two items under "Prove" are the Poisson law of one killed height and the Laplace functional, and the latter determines the law of the sum `markedGrafts h s`, not of the pair (past, future). An implementer therefore finds the announced statement neither as a named target nor in `Suggested.lean`, and its test functions (Borel functions of the pair of point measures, which needs `k ↦ graftPointMeasure k` to be measurable into measures, as Route 2 proves for `k ↦ ⟨P^k, Φ⟩`) are left implicit.

Nothing is false and both ingredients are stated. Either would settle it: list the mixture law as a third item of §1.4 with its test functions (and name it in the module docstring as not restated in Lean, or state it), or say in the summary that the stated forms are the Poisson law of a killed height and the averaged Laplace functional, from which the mixture follows by StableHeightProcess §4.5.

## N01 — Two warnings besides `sorry`: `continuous_subtype_val` is deprecated at the pinned Mathlib

In `toUnit` (line 55) and `unitTime` (line 90); the pin asks for `continuous_subtypeVal`.

## N02 — Two page locators of DLG05 point one page early

In §1.4 (line 364) the mixture "given an auxiliary subordinator `U`" starts on p. 29 but its Poisson intensity `1_{[0,a]}(t) dU_t Θ(dT)` is on p. 30: "pp. 29–30". In §1.2 (line 194) the sentence that `ℓ^a` is the image of `dΛ^a_s` is in the proof of Theorem 4.2, p. 22; the theorem is on p. 21.

## Verified sound

Adversarial table (values computed on each side).

| statement | instances tried | README / Lean side | computed / source side | result | change |
|---|---|---|---|---|---|
| 1.1 stable tree, every lifetime | `α = 2`; `a = 8`, `α = 3/2`; coding on `[0, 2]` | mean root distance `0.8862`, `1.2533`; distances ×2, mass `8 = 2³` | `√2·√(π/8) = 0.8862`, `2·√(π/8) = 1.2533`; `8^{1/3} = 2`, `D = 3`; atom ½ at root | agree; DLG05 Def. 4.1 p. 18 read | none |
| 1.2 level occupation, uniqueness | `c = 0`; `g(s) = s`, `L^a = Leb`; negative levels; `a = 0` | uniqueness for `c < ∞`; carried by `{g = a}` at every `a` | `c = 0` forces `L^a = 0` a.e.; `Leb` family passes occupation, fails support; `Λ(ω, a) = 0` for `a < 0` | agree; DLG05 (29) p. 26, DLG (1.25) p. 36 read | N02 |
| 1.3 identification (headline) | piecewise linear `(0,0),(1,2),(2,1),(3,2),(4,0)`, `s = 3`; `g ≡ 0`; second example at `s = 1` | one atom at height 1, length 3/2; spine 5/2; total 4 | past excursion on `(1, 5/2)`; spine `(0,½] ∪ [2,4)`; `5/2 + 3/2 = 4`; `p(J)` mass 3 | agree; DLG05 (31) p. 28 read | none |
| 1.4 Poisson law and Laplace functional | `Φ = 0`; `Φ = λ`; `α = 2`; `A = 0`, `μ = cδ_0`, `μ = 0`; `f = λ1_{(c,d)}` in `M_a` | both sides 1; both 0; `exp(−α∫(…)^{α−1})` | `expNeg 0 = 1`; `∞^{α−1} = ∞`; `ψ'(u) = αu^{α−1}`; `ancestralExponent 2 u v = u + v`; `e^{−(d−c)λ^{α−1}} → 0` | agree with DLG05 Thm 4.5 p. 28, DLG Lemma 4.2.4 p. 102 | C01, N02 |
| 1.5 ball masses | `α = 2`; `r → ∞`; `λ = 0`; scaling by `ε` | `v' + v^α = λ`; `√λ tanh(r√λ)`; limit `λ^{1/α}`; tail `C y^{−(α−1)}` | `(v' + v^α)' = 0`, `v'(0) = λ`; `λ sech² = λ − v²`; `w' = ε^Dλ − w^α`; `α∫_0^1 (λr)^{α−1} dr = λ^{α−1}` | agree with DLG06 (21), (23)–(27) pp. 15–18 | none |
| 1.6 small balls | `α = 3/2`, `s = 2`; `s ≤ 0`; uncountably many `s` | dyadic bound `C 2^{−n/2}`; all `s < D` at once | `(D − s)(α − 1) = ½`; `μ ≤ 1 ≤ r^s`; monotone in `s` along `s_k ↑ D` | agree; DLG06 Prop. 5.1 with `g(r) = r^{s−D}` summable | none |
| 1.7 dimension (headline) | `α = 3/2`, `α = 2`, `α → 1+`; exponent `1/α` | `3`, `2`, `∞`; wrong bound `3/2` | `1/γ` with `γ ↑ 1 − 1/α`; FractalGeometry `upperBoxDim_image_le`, `measure_le_mul_hausdorffMeasure` hypotheses met by `E_k` | agree; DLG05 Thm 5.5 p. 35 (`η = γ = α`) | none |
| 2.1 padded contour | forest `node [leaf], leaf`; single leaf; letters after the forest | `0,1,0,0,0,0`; `K = 0,1,4` | `forestContourSeq` at `u = 0..5`: `0,1,0,0,0,0` (`K_3 = 6`); leaf: `0,0`; `K` strictly increasing for any word | agree; DLG p. 7, (2.34)–(2.35) p. 58 read | none |
| 2.2 extinction | `α = 3/2`, `δ = 2`; `α = 2` finite variance; Karamata index | `v = 1`; `1/δ`; index `α − 2 ≥ −1` | `(½·2)^{−2} = 1`; `2B_n²/(σ²δn) = 1/δ`; `G(x) ∼ x/((α−1)D(x))` from `xU/∫U → α − 1` | agree; DLG Thm 2.3.2 p. 53, proof pp. 57–58 read | none |
| 2.3 weak records | word `2,1,0`; geometric law; case `∫_0^1 rπ(dr)` | records `1, 2`, `H_3 = 1`; total mass 1 | `S = 0,1,1,0`; reversed `0,−1,−1,0` has one record; `Σ 2^{−j−1} = 1`; stable `π` has `∫_0^1 rπ = ∞` | agree; DLG (2.7), (2.8), (2.12), (2.13) pp. 47–48 read | none |
| 2.4 forest invariance principle (headline) | `α = 2`, `B_n = σ√(n/2)`; clock `nt` | limit `√2(B − I)`; `H_{t/2}` | `(σ/√(2n))·(2/σ)√n = √2`; lemmas (b), (c), (d) are DLG Lemmas 2.3.5, 2.3.3, 2.3.4 pp. 54–55 | agree; D03 half unread | none |
| 3.1 size asymptotics | `α = 3/2`, `d = 2`; `α = 2`; `j = 1` | `0.248855`, `0.4977`, `0.3733`, `0.7466`; `d/(σ√(2π))` | `1/(1.5·Γ(1/3)) = 0.24886`; `d/(√(4π)·σ/√2)`; `(1/d)∫_1^∞ s^{−1−1/α} ds = α/d` | agree with K Lemma 1, Lemma 3 (ii) (numbering in arXiv v3) | none |
| 3.2 tree with at least `n` vertices | event `{∀ k < n, 0 ≤ S_k}`; `α = 3/2` | `ζ₁ ≥ n`; `P(ζ > 2 | ζ > 1) = 0.630` | `−1 < S_k`; `2^{−2/3} = 0.630` | agree; DLG remark p. 62 and support of `dI` p. 62 read | none |
| 3.3 prefix weight | `G = 1`; scaling `c = 1 − a` | total mass 1; without `α`: `2/3` | `N(ζ > 1)/p₁(0) = α`; `q_1(xc^{−1/α}) = c q_c(x)` from `p_s(y) = s^{−1/α}p₁(ys^{−1/α})` | agree with K Prop. 6 (factor `θ` in arXiv v3, line 433) | none |
| 3.4 periodic prefix estimate | `j = o(B_n)`; off the coset; `a = ½` | `R_n → 1/(1 − a)`; `0`; `2` | `(jnB_n/(rB_r))/(jB_n/B_r) = n/r`; `Γ_a(0+) = α(1−a)^{−1−1/α}/(α(1−a)^{−1/α})`; limit `α(1−a)q_{1−a}/((1−a)∫)` | agree with K Lemma 2, (12) | none |
| 4.1 Łukasiewicz bridge | `d = 2`; `t = 1` | odd `n` only; endpoint `−1/B_n` | `Σξ = n − 1` with `ξ` even; `unitStepPath` reads `w(⌊nt⌋)/B` | consistent; D03 Lemmas 4.5–4.6 unread | none |
| 4.2 Duquesne's theorem (headline) | `node [leaf]`; `α = 2`; `H_n` | `½, 1` at `t = ¼`; `1, 0` at `t = ½`; `n/B_n² → 0` | contour `0,1,0`: `C_{0.5} = ½`, `C_1 = 1`, `C_2 = 0`; `heights.getD n 0 = 0`; `n^{1−2/α}L^{−2} → 0` | agree with K Thm 3 (arXiv v3); D03 Thm 3.1 unread | none |
| 4.3 Gromov–Hausdorff–Prokhorov limit (headline) | `n = 1000`, `B_n = n^{2/3}` | error `0.2 + 10^{−3}` | ContinuumRandomTrees `dist_scaledTreeClass_codedTreeClass_le`: `2a + 1/n` | agree; K Remark 2 read | none |
| Conventions | `α = 3/2`; Lévy measure; span-2 example | `p₁(0) = 0.248855`; `π(y,∞) = y^{−α}/(αΓ(−α))`; `ν{0} = 0.7432` | `Γ(−α) > 0` on `(1,2)`; `Σ 2k·k^{−1−α}/(2Z(α)) = 1`; `1 − 1.34149/5.22476 = 0.7432` | agree | none |
| `Suggested.lean` at the pins (R01) | this head; copy with the two suppliers' files prepended | build of the module | head: "bad import" twice. Copy: exit 0, `sorry` on 25 targets, 2 deprecation warnings | fails at this head only | R01, N01 |

Supplier citations of the `*Needs:*` lines (157), resolved on main and, for StableSupremumLadder and StableHeightProcess, at the heads of the pull requests that add them.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | StableHeightProcess §2.1 | yes (open head) | yes | `IsExcursionHeight`; statement read |
| 1.1 | StableHeightProcess §2.3 | yes (open head) | yes | `excursionHeightAt`, `IsExcursionHeight.ae_ae_eq_excursionHeightAt`; statement read |
| 1.1 | StableHeightProcess §2.4 | yes (open head) | yes | `IsExcursionHeight.ae_shape`; statement read |
| 1.1 | ContinuumRandomTrees §2.1 | yes (main) | yes | `CodedTree`, `CodedTree.proj`, `CodedTree.root`, `CodedTree.mass`, `codedTreeClass`; section and its named declarations present |
| 1.1 | ContinuumRandomTrees §2.2 | yes (main) | yes | `isRealTree_codedTree`, `dist_root_codedTreeProj`; section and its named declarations present |
| 1.1 | ContinuumRandomTrees §2.4 | yes (main) | yes | `measurable_codedTreeClass`, `codedTreeClass_smul`; statement read |
| 1.1 | SpectrallyPositiveLevyProcesses §5.1 | yes (main) | yes | section and its named declarations present |
| 1.1 | SpectrallyPositiveLevyProcesses §5.2 | yes (main) | yes | statement read |
| 1.1 | GromovHausdorffProkhorov §5.3 | yes (main) | yes | `RootedGHPSpace`; section and its named declarations present |
| 1.1 | GromovHausdorffProkhorov §5.4 | yes (main) | yes | `RootedGHPSpace.scale`; section and its named declarations present |
| 1.2 | StableHeightProcess §2.4 | yes (open head) | yes | `IsExcursionHeight.ae_shape_of_excursionMeasure`; statement read |
| 1.2 | StableHeightProcess §3.2 | yes (open head) | yes | `IsLevelLocalTime`, `levelApprox`; statement read |
| 1.2 | StableHeightProcess §3.3 | yes (open head) | yes | `IsExcursionHeight.exists_isLevelLocalTime`; statement read |
| 1.2 | SpectrallyPositiveLevyProcesses §4.1 | yes (main) | yes | `lifetime`; section and its named declarations present |
| 1.3 | StableHeightProcess §1.5 | yes (open head) | yes | `IsAncestralPairLaw`; statement read |
| 1.3 | StableHeightProcess §1.9 | yes (open head) | yes | `IsHeightProcess.ae_eq_zero_iff`; statement read |
| 1.3 | StableHeightProcess §2.2 | yes (open head) | yes | statement read |
| 1.3 | StableHeightProcess §3.2 | yes (open head) | yes | statement read |
| 1.3 | StableHeightProcess §3.4 | yes (open head) | yes | `killedHeight`; statement read |
| 1.3 | StableHeightProcess §4.5 | yes (open head) | yes | `IsExcursionHeight.lintegral_levelLocalTime_height_pair`; statement read |
| 1.3 | ContinuumRandomTrees §2.1 | yes (main) | yes | section and its named declarations present |
| 1.3 | ContinuumRandomTrees §2.2 | yes (main) | yes | section and its named declarations present |
| 1.3 | ContinuumRandomTrees §2.4 | yes (main) | yes | `measurable_codedTreeClass`; statement read |
| 1.3 | SpectrallyPositiveLevyProcesses §2.2 | yes (main) | yes | section and its named declarations present |
| 1.3 | SpectrallyPositiveLevyProcesses §4.2 | yes (main) | yes | section and its named declarations present |
| 1.3 | SpatialPointProcessFoundations §5.2 | yes (main) | yes | statement read |
| 1.4 | StableHeightProcess §1.5 | yes (open head) | yes | `IsAncestralPairLaw`, `ancestralExponent`; statement read |
| 1.4 | StableHeightProcess §1.6 | yes (open head) | yes | `IsHeightProcess`; statement read |
| 1.4 | StableHeightProcess §2.2 | yes (open head) | yes | `IsHeightProcess.ae_eq_excursionHeight`; statement read |
| 1.4 | StableHeightProcess §2.4 | yes (open head) | yes | statement read |
| 1.4 | StableHeightProcess §3.2 | yes (open head) | yes | statement read |
| 1.4 | StableHeightProcess §3.3 | yes (open head) | yes | statement read |
| 1.4 | StableHeightProcess §3.4 | yes (open head) | yes | statement read |
| 1.4 | StableHeightProcess §4.5 | yes (open head) | yes | statement read |
| 1.4 | SpectrallyPositiveLevyProcesses §4.2 | yes (main) | yes | section and its named declarations present |
| 1.4 | SpatialPointProcessFoundations §5.1 | yes (main) | yes | statement read |
| 1.4 | SpatialPointProcessFoundations §5.2 | yes (main) | yes | `expNeg`, `IsPoissonRandomMeasure.laplaceFunctional_eq_expNeg`; statement read |
| 1.4 | SpatialPointProcessFoundations §6.1 | yes (main) | yes | `IsPoissonRandomMeasure.map`; statement read |
| 1.5 | StableHeightProcess §3.2 | yes (open head) | yes | statement read |
| 1.5 | StableHeightProcess §3.3 | yes (open head) | yes | statement read |
| 1.5 | ContinuumRandomTrees §2.1 | yes (main) | yes | `codingDist`; section and its named declarations present |
| 1.5 | SpectrallyPositiveLevyProcesses §4.1 | yes (main) | yes | section and its named declarations present |
| 1.5 | SpectrallyPositiveLevyProcesses §4.3 | yes (main) | yes | statement read |
| 1.6 | StableHeightProcess §2.3 | yes (open head) | yes | statement read |
| 1.6 | SpectrallyPositiveLevyProcesses §5.2 | yes (main) | yes | statement read |
| 1.7 | StableHeightProcess §2.4 | yes (open head) | yes | statement read |
| 1.7 | FractalGeometry §2.1 | yes (main) | yes | `upperBoxDim`, `lowerBoxDim`; section and its named declarations present |
| 1.7 | FractalGeometry §2.2 | yes (main) | yes | `dimH_le_lowerBoxDim`; statement read |
| 1.7 | FractalGeometry §2.4 | yes (main) | yes | `upperBoxDim_image_le`; statement read |
| 1.7 | FractalGeometry §3.1 | yes (main) | yes | `measure_le_mul_hausdorffMeasure`; statement read |
| 2.1 | BienaymeGaltonWatsonTrees §1.1 | yes (main) | yes | `PlaneTree`, `PlaneForest`; section and its named declarations present |
| 2.1 | BienaymeGaltonWatsonTrees §2.1 | yes (main) | yes | `lukasiewiczPath`, `PlaneForest.degrees`; section and its named declarations present |
| 2.1 | BienaymeGaltonWatsonTrees §2.2 | yes (main) | yes | `PlaneForest.heights_getD_eq`; section and its named declarations present |
| 2.1 | BienaymeGaltonWatsonTrees §2.3 | yes (main) | yes | `PlaneTree.contour`, `PlaneForest.contour`; section and its named declarations present |
| 2.1 | ContinuumRandomTrees §5.3 | yes (main) | yes | `walkHeight`; statement read |
| 2.2 | PopulationDynamics §1.2 | yes (main) | yes | `IsGaltonWatson.pgf_eq_iterate`; section and its named declarations present |
| 2.2 | PopulationDynamics §1.4 | yes (main) | yes | statement read |
| 2.2 | BienaymeGaltonWatsonTrees §3.3 | yes (main) | yes | `isGaltonWatson_generationSize`; section and its named declarations present |
| 2.2 | InfinitelyDivisibleLawsAndTriangularArrays §5.3 | yes (main) | yes | `tendstoInDistribution_iff_levyTriplet`; statement read |
| 2.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes (main) | yes | `IsRegularlyVarying.tendstoUniformlyOn`; statement read |
| 2.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.2 | yes (main) | yes | `IsRegularlyVarying.integral`; statement read |
| 2.2 | SpectrallyPositiveLevyProcesses §1.4 | yes (main) | yes | statement read |
| 2.2 | StableLocalLimitTheorems §1.3 | yes (main) | yes | section and its named declarations present |
| 2.3 | StableSupremumLadder §2.3 | yes (open head) | yes | `IsSupExcursionMeasure`, `IsSupMarkovLocalTime.existsUnique_isSupExcursionMeasure`; section and its named declarations present |
| 2.3 | StableSupremumLadder §3.2 | yes (open head) | yes | `IsSupLocalTime`, `exists_isSupLocalTime`, `IsSupLocalTime.ae_eq`, `IsSupLocalTime.isSupMarkovLocalTime`; statement read |
| 2.3 | StableSupremumLadder §4.1 | yes (open head) | yes | `IsSupExcursionMeasure.lintegral_terminalJump`; statement read |
| 2.3 | StableSupremumLadder §4.2 | yes (open head) | yes | `recordWeight`, `IsSupLocalTime.tendsto_recordJumpCount`; statement read |
| 2.3 | InfinitelyDivisibleLawsAndTriangularArrays §5.3 | yes (main) | yes | statement read |
| 2.3 | SkorokhodSpace §1.2 | yes (main) | yes | `Cadlag.tendsto_iff_exists_orderIso`; section and its named declarations present |
| 2.3 | SkorokhodSpace §3.1 | yes (main) | yes | `Cadlag.continuous_runningSup`; section and its named declarations present |
| 2.4 | StableSupremumLadder §1.1 | yes (open head) | yes | `reverseAt`, `map_reverseAt`; statement read |
| 2.4 | StableSupremumLadder §3.2 | yes (open head) | yes | `IsSupLocalTime.exists_measurable_stop`; statement read |
| 2.4 | StableHeightProcess §1.2 | yes (open head) | yes | `tendstoInMeasure_heightApprox`; statement read |
| 2.4 | StableHeightProcess §1.6 | yes (open head) | yes | `IsHeightProcess`; statement read |
| 2.4 | ContinuumRandomTrees §5.3 | yes (main) | yes | `walkHeight`; statement read |
| 2.4 | SkorokhodSpace §1.2 | yes (main) | yes | `Cadlag.tendsto_iff_exists_orderIso`; section and its named declarations present |
| 2.4 | SkorokhodSpace §1.5 | yes (main) | yes | `Cadlag.concat`, `Cadlag.concat_stop_shift`, `Cadlag.continuousAt_concat`; section and its named declarations present |
| 2.4 | SkorokhodSpace §2.2 | yes (main) | yes | section and its named declarations present |
| 2.4 | SkorokhodSpace §2.5 | yes (main) | yes | section and its named declarations present |
| 2.4 | SkorokhodSpace §3.3 | yes (main) | yes | `Cadlag.continuousWithinAt_comp`; section and its named declarations present |
| 2.4 | SkorokhodSpace §4.4 | yes (main) | yes | `existsUnique_levyLaw`; section and its named declarations present |
| 2.4 | SkorokhodSpace §4.5 | yes (main) | yes | `tendstoInDistribution_stepPath_of_domainOfAttraction`; statement read |
| 2.4 | LevyProcesses §5.1 | yes (main) | yes | `IsLevyProcessInLaw.strongMarkov`; statement read |
| 2.4 | SpectrallyPositiveLevyProcesses §1.4 | yes (main) | yes | statement read |
| 2.4 | BienaymeGaltonWatsonTrees §3.3 | yes (main) | yes | `isGaltonWatson_generationSize`; section and its named declarations present |
| 2.4 | BienaymeGaltonWatsonTrees §3.4 | yes (main) | yes | `bgwLaw_degrees_eq`; statement read |
| 3.1 | StableLocalLimitTheorems §1.1 | yes (main) | yes | `HasMaximalSpan`; section and its named declarations present |
| 3.1 | StableLocalLimitTheorems §1.2 | yes (main) | yes | `exists_eq_stableMeasure`; section and its named declarations present |
| 3.1 | StableLocalLimitTheorems §1.3 | yes (main) | yes | `exists_isSlowlyVarying_norming`; section and its named declarations present |
| 3.1 | StableLocalLimitTheorems §1.4 | yes (main) | yes | `potter_bound`; section and its named declarations present |
| 3.1 | StableLocalLimitTheorems §2.1 | yes (main) | yes | `localLimit_stable_lattice`; statement read |
| 3.1 | StableLocalLimitTheorems §4.2 | yes (main) | yes | `localLimit_firstHit`; statement read |
| 3.1 | StableLocalLimitTheorems §4.3 | yes (main) | yes | statement read |
| 3.1 | SpectrallyPositiveLevyProcesses §1.4 | yes (main) | yes | `stableDensity`, `stableDensity_one_zero`, `isStableSpectrallyPositive_iff`, `IsStableSpectrallyPositive.map_eq_withDensity`; statement read |
| 3.1 | SpectrallyPositiveLevyProcesses §5.3 | yes (main) | yes | `firstPassageDensity`; statement read |
| 3.1 | BienaymeGaltonWatsonTrees §3.4 | yes (main) | yes | statement read |
| 3.1 | BienaymeGaltonWatsonTrees §3.5 | yes (main) | yes | statement read |
| 3.1 | BienaymeGaltonWatsonTrees §4.2 | yes (main) | yes | statement read |
| 3.1 | BienaymeGaltonWatsonTrees §4.5 | yes (main) | yes | section and its named declarations present |
| 3.2 | StableHeightProcess §1.9 | yes (open head) | yes | `IsHeightProcess.ae_eq_zero_iff`; statement read |
| 3.2 | StableHeightProcess §2.1 | yes (open head) | yes | statement read |
| 3.2 | StableHeightProcess §2.2 | yes (open head) | yes | `IsHeightProcess.ae_eq_excursionHeight`; statement read |
| 3.2 | SpectrallyPositiveLevyProcesses §2.2 | yes (main) | yes | `IsSpectrallyPositive.isLevyProcess_firstPassageBelow`; section and its named declarations present |
| 3.2 | SpectrallyPositiveLevyProcesses §2.4 | yes (main) | yes | `IsSpectrallyPositive.regular`; section and its named declarations present |
| 3.2 | SpectrallyPositiveLevyProcesses §3.1 | yes (main) | yes | `IsSpectrallyPositive.ae_continuous_runningInf`; section and its named declarations present |
| 3.2 | SpectrallyPositiveLevyProcesses §3.3 | yes (main) | yes | `IsSpectrallyPositive.runningInf_isLocalTime`; section and its named declarations present |
| 3.2 | SpectrallyPositiveLevyProcesses §4.2 | yes (main) | yes | section and its named declarations present |
| 3.2 | SpectrallyPositiveLevyProcesses §4.3 | yes (main) | yes | `IsExcursionMeasure.ae_apply_zero`; statement read |
| 3.2 | SpectrallyPositiveLevyProcesses §4.4 | yes (main) | yes | `IsExcursionMeasure.lintegral_stop_mul_shift`; section and its named declarations present |
| 3.2 | SpectrallyPositiveLevyProcesses §5.1 | yes (main) | yes | section and its named declarations present |
| 3.2 | LevyProcesses §5.1 | yes (main) | yes | statement read |
| 3.2 | BienaymeGaltonWatsonTrees §3.4 | yes (main) | yes | statement read |
| 3.2 | SkorokhodSpace §1.5 | yes (main) | yes | `Cadlag.stop`, `Cadlag.continuousAt_concat`; section and its named declarations present |
| 3.2 | SkorokhodSpace §2.2 | yes (main) | yes | section and its named declarations present |
| 3.2 | SkorokhodSpace §3.3 | yes (main) | yes | `Cadlag.comp`, `Cadlag.continuousWithinAt_comp`; section and its named declarations present |
| 3.3 | StableHeightProcess §1.1 | yes (open head) | yes | `heightApprox`, `heightApprox_stop`; statement read |
| 3.3 | StableHeightProcess §2.1 | yes (open head) | yes | `IsExcursionHeight`; statement read |
| 3.3 | StableHeightProcess §2.3 | yes (open head) | yes | statement read |
| 3.3 | SpectrallyPositiveLevyProcesses §2.3 | yes (main) | yes | section and its named declarations present |
| 3.3 | SpectrallyPositiveLevyProcesses §4.4 | yes (main) | yes | section and its named declarations present |
| 3.3 | SpectrallyPositiveLevyProcesses §5.1 | yes (main) | yes | `IsExcursionMeasure.measure_lt_lifetime`; section and its named declarations present |
| 3.3 | SpectrallyPositiveLevyProcesses §5.3 | yes (main) | yes | `firstPassageDensity`, `IsNormalizedExcursionLaw.lintegral_stop`; statement read |
| 3.4 | StableLocalLimitTheorems §1.3 | yes (main) | yes | section and its named declarations present |
| 3.4 | StableLocalLimitTheorems §4.2 | yes (main) | yes | statement read |
| 3.4 | BienaymeGaltonWatsonTrees §3.5 | yes (main) | yes | statement read |
| 3.5 | StableHeightProcess §2.3 | yes (open head) | yes | statement read |
| 3.5 | SpectrallyPositiveLevyProcesses §5.4 | yes (main) | yes | section and its named declarations present |
| 3.5 | BienaymeGaltonWatsonTrees §2.2 | yes (main) | yes | section and its named declarations present |
| 4.1 | StableLocalLimitTheorems §2.1 | yes (main) | yes | statement read |
| 4.1 | SpectrallyPositiveLevyProcesses §6.1 | yes (main) | yes | `IsStableBridgeLaw`, `existsUnique_isStableBridgeLaw`; statement read |
| 4.1 | SkorokhodSpace §1.3 | yes (main) | yes | statement read |
| 4.1 | SkorokhodSpace §2.5 | yes (main) | yes | section and its named declarations present |
| 4.1 | SkorokhodSpace §3.4 | yes (main) | yes | `CadlagUnit.unitStepPath`; statement read |
| 4.1 | SkorokhodSpace §4.5 | yes (main) | yes | statement read |
| 4.1 | BienaymeGaltonWatsonTrees §2.1 | yes (main) | yes | `lukasiewiczPath`; section and its named declarations present |
| 4.2 | StableHeightProcess §2.4 | yes (open head) | yes | statement read |
| 4.2 | SpectrallyPositiveLevyProcesses §5.3 | yes (main) | yes | statement read |
| 4.2 | SpectrallyPositiveLevyProcesses §5.4 | yes (main) | yes | section and its named declarations present |
| 4.2 | SpectrallyPositiveLevyProcesses §6.2 | yes (main) | yes | section and its named declarations present |
| 4.2 | SpectrallyPositiveLevyProcesses §6.3 | yes (main) | yes | section and its named declarations present |
| 4.2 | SkorokhodSpace §1.3 | yes (main) | yes | `Cadlag.restrictUnit`; statement read |
| 4.2 | SkorokhodSpace §2.1 | yes (main) | yes | section and its named declarations present |
| 4.2 | SkorokhodSpace §2.5 | yes (main) | yes | section and its named declarations present |
| 4.2 | SkorokhodSpace §3.4 | yes (main) | yes | statement read |
| 4.2 | StableLocalLimitTheorems §1.3 | yes (main) | yes | section and its named declarations present |
| 4.2 | BienaymeGaltonWatsonTrees §2.3 | yes (main) | yes | `PlaneTree.contourFunction`, `PlaneTree.contour_spec`, `PlaneTree.abs_contour_sub_heights_le`, `PlaneTree.foldr_max_contour`, `PlaneTree.mirror_spec`; section and its named declarations present |
| 4.2 | BienaymeGaltonWatsonTrees §2.5 | yes (main) | yes | `vervaatIndex`; section and its named declarations present |
| 4.2 | BienaymeGaltonWatsonTrees §4.1 | yes (main) | yes | `map_mirror_simplyGeneratedLaw`; section and its named declarations present |
| 4.2 | BienaymeGaltonWatsonTrees §4.2 | yes (main) | yes | `sizeConditionedLaw`, `sizeConditionedLaw_degrees_eq`; statement read |
| 4.2 | ContinuumRandomTrees §4.1 | yes (main) | yes | `interpolate`; statement read |
| 4.2 | SkorokhodSpace §2.2 | yes (main) | yes | section and its named declarations present |
| 4.3 | ContinuumRandomTrees §2.4 | yes (main) | yes | statement read |
| 4.3 | ContinuumRandomTrees §3.1 | yes (main) | yes | `scaledTreeClass`; statement read |
| 4.3 | ContinuumRandomTrees §3.2 | yes (main) | yes | `dist_scaledTreeClass_codedTreeClass_le`; statement read |
| 4.3 | GromovHausdorffProkhorov §5.3 | yes (main) | yes | section and its named declarations present |
| 4.3 | GromovHausdorffProkhorov §7.1 | yes (main) | yes | section and its named declarations present |
| 4.3 | MathematicalStatisticsAsymptotic §2.2 | yes (main) | yes | statement read |

- Source locators checked against the text: 71 (DLG 30, DLG05 18, DLG06 8, and 15 of K by number only: (0), hypotheses (i)–(iii), Theorem 1 (i), Lemmas 1–4, Proposition 6, (8)–(22), Theorems 2–3, Remark 2); the printed pages of DLG, DLG05 and DLG06 equal the page markers of their files.
- Library declarations opened at the pin: ContinuumRandomTrees `walkHeight`, `interpolate`, `scaledTreeClass`, `dist_scaledTreeClass_codedTreeClass_le`, `codedTreeClass_smul`; SkorokhodSpace `unitStepPath`, `restrictUnit`, `tendstoInDistribution_stepPath_of_domainOfAttraction`; FractalGeometry `upperBoxDim_image_le`, `measure_le_mul_hausdorffMeasure`, `dimH_le_lowerBoxDim`; SpatialPointProcessFoundations `IsPoissonRandomMeasure`, `.map`, `.laplaceFunctional_eq_expNeg`; three declarations of InfinitelyDivisibleLawsAndTriangularArrays, six of SpectrallyPositiveLevyProcesses, three of BienaymeGaltonWatsonTrees (each in that roadmap's `Suggested.lean`).
- Cross-roadmap citations resolved: 157 of 157 (section present; every named declaration occurs in the cited section and in the supplier's `Suggested.lean`).
- Elaboration: at this head the module fails on two imports; on the copy described in R01, `lake env lean` exits 0 with `sorry` on 25 declarations and two deprecation warnings. `#check @name` was run for all 57 declarations and each elaborated type compared with its README statement: the `include` lines carry `hα`, `hQ`, `hN`, `hh`, `hhm` (Layer 1) and `hα`, `hQ`, `hcrit`, `hB`, `hconv` (Layers 2–4) into every target that needs them; nothing changed.
- One-tactic probe: each of the 25 `sorry` targets with `first | rfl | simp | infer_instance`: none closes. The five proved declarations are marked as checks.
- Dependency check: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Duplication by object: no other roadmap, on main or open, declares or plans the stable tree, the graft point measure, the forest height or the padded contour; StableLocalLimitTheorems §§4.2–4.3 record the point asymptotic of §3.1 as a consequence "not a separate target", as this README says.
- Changes outside the folder: none.

Downstream use: Duquesne's theorem with the rooted Gromov–Hausdorff–Prokhorov limit (summary, §§4.2–4.3), 7 clauses: offspring law critical of span `d` → Conventions, BienaymeGaltonWatsonTrees §4.2 `offspringSpan`; `S_n/B_n → X₁` → `hconv`, SpectrallyPositiveLevyProcesses §1.4; sizes `n = di + 1` → `sizeConditionedLaw`; walk in `D([0,1])` → SkorokhodSpace §3.4 `unitStepPath`; height and contour in `C([0,1])` → ContinuumRandomTrees §4.1 `interpolate`, BienaymeGaltonWatsonTrees §2.3; limit `(X^exc, H^exc, H^exc)` → SpectrallyPositiveLevyProcesses §5.2, StableHeightProcess §2.3; tree class → ContinuumRandomTrees §3.1, §1.1 here.
Downstream use: the dimension of `T_α` (summary, §1.7), 4 clauses: `T_α` → §1.1 `stableTreeClass`, ContinuumRandomTrees §2.1; almost surely under `e` → `IsNormalizedExcursionLaw`; `dimH` → Mathlib; box dimensions → FractalGeometry §2.1.
Downstream use: the Laplace functional along an ancestral line (summary, §1.4; DLG05 Theorem 4.5), 5 clauses: marks sampled from `Λ^a` → StableHeightProcess §3.2–3.3; grafts → §1.3 `markedGrafts`; `Φ` Borel on `ℝ × C(ℝ≥0, ℝ)` → Mathlib; `e^{−∞} = 0` → SpatialPointProcessFoundations §5.2 `expNeg`; right side → `N`, `h`, `α`. The mixture law of the pair has no named target (C01).

Overlap check: read StableHeightProcess, StableSupremumLadder, DimensionOfBrownianPaths, SelfAffineCarpets, InfinitelyDivisibleLawsAndTriangularArrays (open), ContinuumRandomTrees, SpectrallyPositiveLevyProcesses, SkorokhodSpace (main); nothing shared: each of the first two, ContinuumRandomTrees, SpectrallyPositiveLevyProcesses, SkorokhodSpace and BienaymeGaltonWatsonTrees lists stable trees under "Not treated here" or names this roadmap as the consumer.

Source independence: 14 passages compared with 4 sources (DLG, DLG05, DLG06, K), none shared; largest share DLG, 33 of 108 citations; contents compared with DLG (its contents page; Chapter 2 has §§2.1–2.7): independent (§2.4 here merges its §§2.2–2.5, §§2.2–2.3 here are steps of its proofs, and Layers 1, 3, 4 rest on other sources). D03 could not be read.

Research link: the headlines are Duquesne–Le Gall (2002, 2005, 2006) on the stable tree and its dimension, and Duquesne (2003) by the route of Kortchemski (2013) on conditioned trees; the README's consumers name Addario-Berry–Donderwinkel–Kortchemski (arXiv:2311.06163). Rests on the README and on DLG, DLG05, DLG06, K as read.

## Not verifiable

- D03 (Duquesne, Ann. Probab. 2003), all 15 locators (§§1.1, 2.1, 2.4, 4.1, 4.2 and Conventions): the DOI's landing page gave no readable file and no arXiv version was found.
- K, printed page numbers (LNM 2078, pp. 537–558): only the arXiv version (v3, 16 pages) was read; its theorem, lemma and equation numbers agree with the README's, the pages could not be compared.
- Feller, vol. II, §XVII.5, Theorem 3, p. 580 (Layer 3, Examples): not read; K cites the same theorem.
- The description's statement that the file built "at the draft's earlier pins" with the suppliers merged locally: not reproducible here; the copy described in R01 was elaborated at this head's pins instead.

Automatic checks set aside as false positives: BienaymeGaltonWatsonTrees' `PlaneForest.heights_getD_eq` was read as a name this roadmap claims to declare, because `Suggested.lean` declares another name under `PlaneForest.` (its check `PlaneForest.contour_example`); the README cites it as the supplier's, with its section. The imports of roadmap modules that are on main (ContinuumRandomTrees, FractalGeometry, SpectrallyPositiveLevyProcesses) follow what those roadmaps' own files do.

## Source issues

- none

## For the human reviewers

- Licence: four short names of `Suggested.lean` (`forestHeight`, `forestHit`, `forestContour`, `recordCount`) also occur in the author's library random-trees-lean (tag `v1.0.1`, Apache-2.0), per README lines 1392–1394; that repository was not read.
- Not tested: D03, cited for the bridge (§4.1) and for the walk in §4.2, could not be read; wording and locators were not compared with it (15 of 108 citations).
