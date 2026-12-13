# Review of CondensationInRandomTrees (pull request #5675 at 25e3cf4)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement and Check was recomputed (the finite identities on small trees and words, the conventions of the stable density and of total variation at the pins, the degenerate laws `δ₀` and `δ₁`, `n = 0, 1`), the sampled locators were read in Armendáriz–Loulakis, Denisov–Dieker–Shneer, Kortchemski (2015 and the CIRM notes), Stufler (both papers), Berger and Kortchemski–Richier, and `Suggested.lean` elaborates with its 52 `sorry` and none of them closes with one tactic. There are one small correction, three format notes and one question, none blocking. The journal edition of Janson's survey, Foss–Korshunov–Zachary, Bingham–Goldie–Teugels and Kortchemski–Vetter could not be read, which is left to the human reviewers.

## C01 — The same items of Janson's survey carry other numbers in the supplier this roadmap cites beside them

A reader who follows §4.3 to its supplier meets one lemma under two numbers. This README cites the journal edition ("Janson Lemma 15.9, (15.10), pp. 171–172" in §4.3, "Corollary 15.4 and Theorem 15.5, p. 169" in §3.2, "Theorems 11.4 and 11.7" in §3.3), and the note that opens the References says only that the numbers "differ from the first preprint". BienaymeGaltonWatsonTrees on main, which §§3.2, 3.3 and 4.3 name in their *Needs:* lines for these very steps, cites the same survey as arXiv:1112.0510v1: the cylinder formula is "J, Lemma 14.9, p. 65" in its §5.4, the partition identity "J, Theorem 14.5, p. 63" in its §4.1, the frequencies "J, §13" in its §4.7.

In the arXiv text the items this README uses stand at Lemma 14.9 with (14.10), Corollary 14.4 and Theorem 14.5, Theorems 10.4 and 10.7, Lemma 13.4, Lemma 16.1, Lemma 18.31, Theorem 18.33 and Example 18.36 with (18.136)–(18.145); §§3–8 (Lemma 3.1, (5.2)–(5.3), Theorems 7.1 and 7.10) carry the same numbers in both. One sentence in the References note would settle it: that BienaymeGaltonWatsonTrees cites the arXiv numbering, and that from the balls-in-boxes section on the journal's section number is one higher (with the items of the largest-degree section shifted by one as well, if that is what the journal shows).

## N01 — The summary and three displays are in LaTeX

The opening summary (lines 5–14) and the displays of §5.1 (lines 647–649), §7.1 (lines 1010–1013, 1019–1021) and §7.2 (lines 1061–1064) use `$…$` and `$$…$$` with `\frac`, `\mathbb`, `\xrightarrow`; the rest of the README is in Unicode with code spans. The roadmap site does not render TeX. Write these as the other formulas are written, for example `(Δ₁/n, Δ₂/n) → (1−m, 0)` in probability.

## N02 — Thirteen theorems of Layers 1 and 2 have no name in the README, and four layer titles differ between the two files

From Layer 3 on, each statement of the README carries the name of its Lean declaration; in Layers 1 and 2 only the definitions do. So `sumCond_singleton`, `MassRV.integrable_rpow`, `subexponentialMass_of_dyadic`, `MassRV.subexponentialMass`, `SubexponentialMass.fixed_power`, `SubexponentialMass.kesten`, `MassRV.ddsConditions`, `DDSConditions.sumMass_linear`, `sumMass_linear`, `sumMass_subcritical`, `sumCond_swapDrop_unique`, `tvDist_swapDrop_of_weight` and `tvDist_swapDrop_subcritical` cannot be matched to their prose statement by name. Naming each where it is stated, as §§3.1–7.3 do, would fix it. The section comments of Layers 4, 5 and 7 in `Suggested.lean` ("Local limits allowing an infinite number of children", "The tree seen from its largest vertex", "The Cauchy boundary") would also read better with the README's titles.

## N03 — The module docstring gives a bare commit hash

"Both comparisons use revision 343aa21f3952453092ec830da42a1435df96e46a" does not say of which repository. It is a commit of this repository older than the branch point. The four copied definitions and the two variation predicates agree with the suppliers' files on main as they are now, so the sentence can simply say that the copies agree with BienaymeGaltonWatsonTrees §§4.1–4.3 and InfinitelyDivisibleLawsAndTriangularArrays §6.1, without a hash that will go stale.

## Questions for the author

- In §3.3 (line 438) the division of the exponential bound for the indicator sums by the lower bound on `P(Sₙ = b)` is cited as "Janson (14.25)–(14.27), pp. 163–164". In arXiv:1112.0510v1 that step is (13.22)–(13.24), and (13.25)–(13.27) there are the case of the zero tilt and the proof of the next theorem. The other equation numbers of this README keep the preprint's number after the section shift ((10.7) ↔ (11.7), (14.10) ↔ (15.10), (18.136) ↔ (19.136)). Does the journal's §14 number three more displays before this step, or should the locator read (14.22)–(14.24)? The journal text could not be read here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 atoms of `sumCond`, prefix formula (sample) | fair 0/1 letters, `n=3`, `k=1`; prefixes `(0,0)`, `(1,1)`; `n=0`; null event | `q₃(1)=3/8`; `(1/4)(1/2)/(3/8)=1/3`; `j=2>k` gives `0`; `iidSumLaw μ 0 = δ₀`; zero measure and `x/0=0` agree | holds | none |
| 1.2 `MassRV.tail`, moments, `exists_massRV_with_mean` (sample) | `p_{2j}=c j⁻³`; cutoff construction, `m ≤ 1`; `θ<1` | tail `2c/k²`, odd atoms `0`; `1−t−m+u ≥ u−t > 0`; summability of `L(k)/k^θ` forces `θ ≥ 1` | holds; Check true | none |
| 1.3 dyadic criterion, `kesten` (sample) | middle of the convolution; the recursion; sites `K ≤ k < k₀` | `j ≤ k/2` gives `k ∈ (k−j, 2(k−j)]`, so `p_{k−j} ≤ p_k/c`; `Σ_{j≥K} p_j p_{k−j} ~ (1+P(ξ≥K))p_k`; absorbed by `q_r ≤ 1` | holds | none |
| 2.1 `DDSConditions.sumMass_linear` | `m=1/2`, `n=5`, `s=4`; exponents of step 2; `p_k=0` in the ratio test | `x=3/2`, window `(1/2,3/2]`, `ξ=2`, `S₅=4`; `n t^κ x^(Dδ) ≤ x^(1+Dδ−κ) log^κ x / a → 0`; `0/0=0` gives `|0−1| ≥ ε` | holds; DDS Cor. 2.1 at p. 7 | none |
| 2.2 `swapDrop`, `sumCond_swapDrop_unique` | `(4,1,4,2)`; `n=1`; fair letters `n=2`, `s=2`, `u=(1)` | `(2,1,4)`; `1·p_k/p_k·1` both sides (or `0=0`); `R=0`, weak inequality would give `4·(1/2)=2` | holds | none |
| 2.3 deletion criterion (sample) | common-measure bound; any real `θ`; normalisation of `tvDist` at the pin | `Σ|Q′−P| ≤ 2(1−Σ min(1,R)P)`; uses uniform convergence only; `tvDist` is the ℓ¹ sum, no factor ½ | holds; AL Thm 1 p. 3, (3.2)–(3.8) pp. 6–7 | none |
| 3.1 regimes, `existsUnique_boundaryLaw`, `boundaryLaw_mean` (sample) | `w_k=1/(k(k+1)(k+2))`; `k!`; `(3/4)δ₀+(1/4)δ₂`; both directions of each iff | `Φ(1)=5/4`, `Σk w_k=1/2`, `ν=2/5`; `ρ=0`; `2s²/(3+s²)=1` at `√3`; `r>0` charges some `k ≥ 2` | holds | C01 |
| 3.2 `allocationLaw_rotate`, `allocationLaw_eq_cond` (sample) | `n=3`, `w≡1`, `z=[2,0,0]`; `n=1`; `n=0` | `1/6 = (1/3)(1/2)`; Dirac at `[0]` both sides; both zero unless `b=0` | holds | none |
| 3.3 `allocationLaw_frequencies`, `ExcessLoad` | `w≡1`, `b=n`; type III exchange of `r` copies of `k` | capacity `⊤`, predicate false, `toReal` would give `0<1`; `((w_k/w₀)M^(−k)·2/ε)^r w₀^k → 0` | holds | question |
| 3.4 `allocationLaw_excess` | `K_n=n` at `b=n−1`; fixed `K` then `K_n → ∞` | load `0` identically; `a − Σ_{k≤K} kμ_k` decreases to `a−m` | holds | none |
| 4.1 `extendedTree_compactification` | stars with `r` leaves; presence against degree convergence | `d([])=∞` has mass `0`, then `1`; each direction of the equivalence checked on thresholds | holds | none |
| 4.2 `condensationLaw_depth` (sample) | total mass; the type II example; `m=0`; `m ≥ 1` | `(1−m)Σm^j=1`; root `∞` with `3/5`, degree two `2·(4/5)/24=1/15`; infinite star; zero measure | holds; Janson (5.3) counts spine nodes, depth is one less | none |
| 4.3 `simplyGeneratedLaw_subtree`, the local limit (sample) | `n=4`, `w≡1`: root alone, `d=1`; root with one child, `d=(1,1)`; `r=0` | `2/5 = 1·(4/3)·(6/20)`; `1/5 = 1·2·(2/20)`; `0=0` | holds | C01 |
| 5.1 `CyclicIID`, `CyclicIID.top_two` | `[1,3,0,0,0]`; `n=1`; `tvDist(0, P)` | `afterHub = [0,0,0,1]`, `swapDrop = [1,0,0,0]`; `Δ₁=0`, `Δ₂=0`; distance `1`, so admissibility is included | holds | none |
| 5.2 fluctuations (sample) | `α=2`; masses `c/k³`; stable parameters at the pin | `exp(−t²)`, variance `2`; `a_n ≍ √n`, `B_n² ~ (c/4) n log n`; skew `1`, location `s·tan(πα/2)` gives `(−it)^α` | holds | none |
| 5.3 depth, forest, remainder (sample) | `[1,3,0,0,0]`; the wrap index; `m=1` | `W = 0,−1,−2,−3,−3`, one weak record, depth `1`; first minimum at `n−1−h` with value `−X_h−Δ₁`; limit `0` | holds | none |
| 5.4 `height_tight` (sample) | the recursion; Kortchemski's formulation | `min(x, x²/2) ≤ x^(1+δ)`; "within `λ_n` for every `λ_n → ∞`" is tightness | holds | none |
| 6.1 marked identities (sample) | `p₀=p₁=1/2`, `Ω={0}`: one mark `d=0`; pair `d=e=1`, `n=1`; `δ₀`; `δ₁` | `1 = (1/2)·2`; `2 = (1/4)·8`; `1=1` and `0=0`; `0=0` | holds | none |
| 6.2–6.3 renewal limit, `omegaCount_mass`, `maxDegree_omega_localLimit` | `Ω=ℕ`; block mean; tails for finite `Ω` | `p_{⌊(1−m)n⌋}`; `E W = (m−1)/q`; `E[G]/(1−q) = 1/q`; Stufler (1.7) gives `f(n) q^α (1−m)^(−1−α) n^(−1−α)` | holds | none |
| 6.4 pointed trees (sample) | frame weights; string masses; index of the hub in the code | `Σ_d d p_d = m`; `(1−m)Σ m^j = 1`; ancestor `lo.length` in both `pointWithHub` and `matchesWindow` | holds | none |
| 6.5 `hubWindow_tendsto`, `uniformVertex_tendsto` (sample) | no frames; one frame below the hub; degree sum | `(1−m)² P(c)`; `(1−m)² p_{l+r+1} ∏P · P(c)` by the forest count; `v−(1+l+r)` with the hub at or below the root | holds | none |
| 7.1 `deficit_limits`, `sumMass_cauchy` | the missing mean; exponent bookkeeping | `d_n ≥ nΣ_{(a_n, Ka_n]} L(k)/k ~ a_n log K`; `n p_{⌊d_n⌋} ≥ c R^(−9/4)/a_n` | holds; Berger Thm 2.4, (2.10) | none |
| 7.2 `cauchy_top_two`, `critical_hub_escapes` (sample) | `p_k ~ c/(k² log² k)`, `m=1`; the centring of Kortchemski–Richier | `a_n ~ cn/log² n`, `d_n ~ cn/log n`; difference from their `−b_n` is `O(1)` | holds | none |
| 7.3 `cauchy_height` | masses `c/(k² log^p k)`; the two bounds | mean finite for `p>1`, `E ξ log ξ` finite iff `p>2`; `k−(1−(1−q)^k)/q ≥ k/2` when `kq ≥ 2` | holds | none |
| Worked examples | the three limits, the leaf count, the uniform vertex | `1−m = 3/5` three times; `(3/5)/(4/5) = 3/4`; `(3/5)² = 9/25` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes (main) | yes | uniform convergence for measurable `U` |
| 1.2 | StableLocalLimitTheorems §1.4 | yes (main) | yes | Potter's bounds, measurable regularly varying `U` |
| 3.1 | BienaymeGaltonWatsonTrees §§4.1–4.3 | yes (main) | yes | weights, tilts, `Ψ` with the one-sided endpoint value |
| 3.2 | BienaymeGaltonWatsonTrees §§2.1, 2.5, 4.1–4.3 | yes (main) | yes | `n Z_n = Σ ∏ w`, Vervaat bijection, admissibility for offspring laws |
| 3.3 | BienaymeGaltonWatsonTrees §§4.3, 4.7 | yes (main) | yes | 4.7 (a) only, with its span and third-moment hypotheses |
| 4.1 | BienaymeGaltonWatsonTrees §§1.1, 1.3–1.4 | yes (main) | yes | product topology of discrete factors |
| 4.2 | BienaymeGaltonWatsonTrees §3.1 | yes (main) | yes | independent field and `prune` |
| 4.3 | BienaymeGaltonWatsonTrees §§2.1, 2.4, 4.2–4.3, 5.4 | yes (main) | yes | 5.4 states the cylinder formula for full truncations; the general subtree is proved here |
| 5.1 | BienaymeGaltonWatsonTrees §4.2 | yes (main) | yes | Vervaat representation |
| 5.2 | InfinitelyDivisibleLawsAndTriangularArrays §§5.3, 6.1–6.3, 7.2, 7.4 | yes (main) | yes | criterion needs no mass at the cutoff; normings in 7.4 |
| 5.2 | StableLocalLimitTheorems §§1.2–1.4 | yes (main) | yes | `a_n = n^(1/α) L(n)`, `L` measurable |
| 5.3 | BienaymeGaltonWatsonTrees §§2.1–2.2, 2.4–2.5, 3.4 | yes (main) | yes | height formula by suffix minima; forest stopped at `−r` |
| 5.4 | BienaymeGaltonWatsonTrees §§3.2, 3.4 | yes (main) | yes | branching at a generation |
| 6.1 | BienaymeGaltonWatsonTrees §§2.1, 2.4, 3.4, 4.2 | yes (main) | yes | cycle lemma with `r ≥ 1` |
| 6.2 | StableLocalLimitTheorems §§1.1–1.4, 2.1 | yes (main) | yes | lattice theorem uniform over admissible integers |
| 6.3 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes (main) | yes | |
| 6.3 | StableLocalLimitTheorems §§1.2, 1.4 | yes (main) | yes | |
| 6.5 | BienaymeGaltonWatsonTrees §§2.1, 2.4 | yes (main) | yes | |
| 7.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1–6.3, 7.4 | yes (main) | yes | 7.4 covers every index below two, with truncated centring |
| 7.1 | StableLocalLimitTheorems §§1.3–1.4, 4.1 | yes (main) | yes | bound `a_n P(S_n ∈ [x, x+h]) ≤ C` |
| 7.3 | BienaymeGaltonWatsonTrees §3.2 | yes (main) | yes | |
| Exact supplier contracts | BienaymeGaltonWatsonTrees, InfinitelyDivisibleLawsAndTriangularArrays, StableLocalLimitTheorems | yes (main) | yes | the sections listed are those of the rows above |

- Source locators checked against the text: 30 at their stated place (AL line 145 and (2.4)–(2.6), (3.2)–(3.8); DDS lines 289, 660, 2050; Kort15 lines 95, 128, 150, 183, 334, 543, 558; KortCIRM lines 1246, 1366; StuflerMax lines 23, 32, 152, 221; StuflerReroot lines 230, 296, 387, 403; Berger lines 31–45, 173–180, 914; KR lines 183, 216, 237), and 15 statements of Janson's survey read in arXiv:1112.0510v1 at the corresponding preprint numbers (lines 325–349, 553–590, 863, 963, 1021, 1433–1493, 1519, 1587, 2574, 2985–2998, 3095–3107, 3437, 5573, 5662, 5965–6052).
- Library declarations opened at the pin: 24 (`MeasureTheory.tvDist` in `Mathlib/MeasureTheory/Measure/TotalVariation/Defs.lean`; `tvDist_eq_tsum_abs_singleton`, `tvDist_map_le`; `TauCeti.IsCanonical`, `LocallyFiniteTree`, `IsAddress`, `prune`, the Polish instance; `TauCeti.iidSumLaw`, `iidSumLaw_eq_convolutionPower`; `Measure.offspringMean` with its two theorems; `stableCharacteristicExponent`, `charFun_stableMeasure`, `stableS1Location`, `stablePDFReal`; `PlaneTree.fringe?`, `degreeAt`, `height`, `length_vertices`; and the 13 Mathlib names of the supplier contracts, all present). No regular variation, simply generated law or subexponential mass exists in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 22 (table above), all on main; none missing. The four copied definitions (`partitionFunction`, `simplyGeneratedLaw`, `sizeConditionedLaw`, `tiltedLaw`) and the two variation predicates are identical to the suppliers' Lean files on main.
- Dependency check: `depcheck: 35 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. The three suppliers are on main.
- Elaboration: `Suggested.lean` elaborates, 52 `sorry` warnings, no error. One-tactic probe (`rfl`, `infer_instance`, `simp`) on a copy: none of the 52 closes. The elaborated types of the 117 declarations were compared with the README; no declaration lost a binder. Nothing in the pull request lies outside the folder.
- Headlines: the two largest degrees (`cyclicIID_subcritical` with `CyclicIID.top_two`), the local limit (`tendsto_simplyGeneratedLaw_boundary`), fluctuations, depth, forest and height, the degree-count local limit, the uniform vertex and the Cauchy boundary are all stated in Lean; the pull request's text agrees with the head (26 sections, 52 admitted statements, three suppliers on main).
- Downstream use: the first goal of the summary, `(Δ₁/n, Δ₂/n) → (1−m, 0)`, 6 clauses: law on `ℕ` → Mathlib; regularly varying masses → §1.2 `MassRV`; `θ>1`, `m<1` → Tau Ceti `offspringMean`; `Tₙ` → `sizeConditionedLaw`; `Δ₁`, `Δ₂` → `maxDegree`, `secondDegree`; convergence → §5.1. Written as one statement on a copy of the file, it elaborates and is proved by `(cyclicIID_subcritical h hθ hm).top_two hm hε`.
- Downstream use: the local limit with an infinite outdegree, 5 clauses: weights → §3.1 `TreeWeights`; `ν<1` and its law → `IsBoundaryLaw`; the space → §4.1 `ExtendedTree`; the limit → §4.2 `condensationLaw`; admissible sizes → the filter `atTop ⊓ 𝓟 {n | 0 < Zₙ}`, nontrivial by §3.2.

Overlap check: read BienaymeGaltonWatsonTrees, StableLocalLimitTheorems, StableLevyTrees, BranchingRandomWalks, RandomWalksConditionedToStayPositive; nothing shared (BienaymeGaltonWatsonTrees leaves subcritical local limits, condensation and other conditionings out of its scope by name, and StableLocalLimitTheorems does the same for the one-big-jump local estimates).

Source independence: 16 passages compared with 9 sources, none shared; largest share Janson's survey, 19 of about 63 locators; contents compared with Janson (arXiv v1 table of contents): independent. Its allocation and tree sections are spread over Layers 3 and 4 in another order (§4.1 ↔ §6, §4.2 ↔ §5, §3.4 ↔ the largest-degree section), and Layers 1, 2, 5, 6 and 7 rest on other sources. The journal edition, FKZ, BGT and Kortchemski–Vetter could not be read.

Research link: The headline targets are Janson 2012 (local limit with a vertex of infinite degree), Kortchemski 2015 after Armendáriz–Loulakis 2011 and Jonsson–Stefánsson (largest degree, depth, height), Stufler (degree counts, uniform vertex), Kortchemski–Richier 2019 and Kortchemski–Vetter 2025 (Cauchy case); README references and the texts read here.

## Not verifiable

- Janson 2012, journal edition (all section, theorem, equation and page numbers in §§1.1, 3.1–3.4, 4.1–4.3, 5.2): the journal's host answers the sources service with a block page and its open deposit is the extended abstract. The statements were read in arXiv:1112.0510v1; the journal's numbers and pages were not.
- Foss–Korshunov–Zachary 2013 (Definitions 4.1, 4.6, Theorems 4.7, 4.11, 4.14, Corollary 4.10, pp. 76–85; sampled §1.3): paywalled publisher.
- Bingham–Goldie–Teugels (Theorems 1.5.2 and 1.5.6, pp. 22 and 25; sampled §1.2): paywalled. Kortchemski–Richier use the same two theorems for the same two facts, and StableLocalLimitTheorems on main gives Theorem 1.5.6 at p. 25.
- Kortchemski–Vetter 2025 (Theorems 1.1 and 3.1, pp. 2 and 6; sampled §7.2, and §7.3): the journal's host returns a block page and no other legal copy was found.
- The three repositories under *Prior formal work*: not opened.

## Source issues

- **Misprint** in Kortchemski 2015 at the remark after Theorem 4, p. 492: the source says the height divided by `ln n` tends to `ln(1/m)`; it should be `1/ln(1/m)`, as Theorem 4 itself gives; affects nothing.

## For the human reviewers

- **Not tested.** Janson's survey carries the largest share of the locators (19 of about 63). Only its first arXiv version could be read; the wording and contents comparison used that text, and the journal's numbering and pages are unchecked.
- **Licence.** `Suggested.lean` shares names (`swapDrop`, `tvDist_swapDrop_linear`) with the public repository "Random Trees in Lean" of the pull request's author, which the README names under *Prior formal work*; the repository and its licence were not read.
- **Licence.** Kortchemski's CIRM notes (Theorems 5.4 and 5.6, cited for comparison in §§2.1 and 2.4) are marked a preliminary version, unpublished, on the author's page.
