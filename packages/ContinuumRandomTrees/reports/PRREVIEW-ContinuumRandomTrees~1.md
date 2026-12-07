# Review of ContinuumRandomTrees (pull request #4331 at 9a0083c)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the Brownian bridge's unique minimum, the normalized Brownian excursion and Vervaat's theorem are owned here and, as the case `α = 2`, by the open roadmap SpectrallyPositiveLevyProcesses, and neither text names the other. No stated result was found false: every statement and Check I recomputed holds, the file elaborates with `sorry` as its only warning, and all supplier citations resolve on main. There are three small corrections and one format note, none blocking; a human should read the licence note on the author's own prior formalization and note that five paywalled sources could not be read.

## R01 (P2) — The Brownian case of the bridge's minimum, the normalized excursion and Vervaat's theorem has two owners, this roadmap and SpectrallyPositiveLevyProcesses, with no statement of which owns what

An implementer of either roadmap cannot tell whether Vervaat's theorem for the Brownian bridge is proved once or twice, by which route, or how the two normalized excursions are related; and a consumer (a roadmap on stable trees, say) would meet two unrelated statements of one theorem.

The scope paragraph here (README, "Scope and ownership", lines 1244–1249) owns "the density of the Brownian bridge on `[0, a]`", "the uniqueness of the minimum of the Brownian bridge, the normalized excursion through its marginals" and "Vervaat's theorem" (4.2, 4.3, 5.5). The open pull request #4397 adds `TauCetiRoadmap/SpectrallyPositiveLevyProcesses/README.md`, whose scope (lines 935–936) owns "the stable bridge, the uniqueness of its minimum and Vervaat's theorem" for `1 < α ≤ 2`. Its 6.1 defines the bridge by the same prefix density `p_{1−t}(−X_t)/p_1(0)` and its Check reads "`α = 2`: `√2` times the Brownian bridge" (line 779); its 6.2 proves the unique minimum; its 6.3 (lines 815–817) proves that the Vervaat image of the bridge is the normalized excursion `N^{(1)}`, with the Check "`α = 2`: `√2` times Vervaat's theorem" (line 897); its 5.2 Check says `N^{(1)}` at `α = 2` is `√2` times the normalized Brownian excursion (line 689). So at `α = 2`, with `X = √2 B`, its 5.2, 6.1, 6.2 and 6.3 are this roadmap's 4.3, 4.2 (both parts) and 5.5, on another carrier (laws on `D([0,1];ℝ)` and the excursion through Itô's measure, against a random variable in `C([0, 1])` and the excursion through its marginals) and by another route. Neither README mentions the other, and nobody owns the comparison (that `V(b)` of 5.5 has the law of `N^{(1)}/√2` read in `C([0, 1])`).

The smallest repair is a paragraph in "Scope and ownership", of the kind already written for SkorokhodSpace 3.4: name SpectrallyPositiveLevyProcesses 5.2 and 6.1–6.3, say in one clause how the statements kept here differ (the carrier, the definition of the excursion, the route through uniform plane trees), and say which roadmap states the comparison at `α = 2`. This pull request is the earlier of the two, so no supplier edge towards the other roadmap is needed; the comparison can be left, by name, to it.

## C01 — No target produces a process satisfying the Brownian-bridge hypothesis, so nothing in the roadmap shows that the statements of Layers 4 and 5 are about something

Every statement of 4.2–5.5 is quantified over a `b` with `IsBrownianBridge b P`, and the Conventions say (line 136) that "StochasticCalculus 1.2 and 1.4 provide one". StochasticCalculus 1.4 specifies the bridge law and its covariance in prose and has no declaration; its `Suggested.lean` states only `exists_wienerMeasure`, on `C(ℝ≥0, ℝ)`, with Mathlib's `IsBrownianReal`. The step from there to a centred `IsGaussianProcess` on `[0, 1]` with covariance `s ∧ t − st` (and to `IsBrownianOnUnit`) is short, but it is nobody's item. The statement `∃ P : Measure C(I, ℝ), IsBrownianBridge (fun ω ↦ ω) P` elaborates against the file as it is. An item of 4.2 would settle it: from the coordinate process `ω` of Wiener measure, `t ↦ ω(t) − t ω(1)` on `[0, 1]` satisfies the bridge hypothesis and the restriction of `ω` satisfies the Brownian one.

## C02 — The equation number `(2.28)` of Duquesne–Le Gall is the revised version's, while the README says its equation numbers are the monograph's

In 5.3, step 1 (line 996), "DLG's condition (2.28), p. 52" is the condition `liminf g^{(p)}_{[δγ_p]}(0)^p > 0` of Theorem 2.3.1. That is its number in the authors' revised version, where the convergence is (2.29). In arXiv:math/0509558v1 the same condition is (2.27) and (2.28) is the convergence. The two versions agree on (1.7), (2.4) and on every theorem number cited. I could not read the Astérisque volume, so I cannot say which numbering is the printed one; saying in "How to read the build" and in the References that equation numbers, like page numbers, are those of the revised version is true in either case.

## C03 — The description's list of suppliers omits StochasticCalculus 0.1, and its list of related roadmaps omits SpectrallyPositiveLevyProcesses

The description says "**StochasticCalculus** 1.2, 1.4, 1.5, 6.1, 6.2"; the README also consumes 0.1 (the generation of the Borel σ-algebra of `C(I, ℝ)` by evaluations and uniqueness from finite-dimensional laws) in 4.2 and 4.3 and lists it in the supplier contracts. Under "Related roadmaps that are not suppliers" the description would name SpectrallyPositiveLevyProcesses once R01 is settled.

## N01 — `Suggested.lean` imports two other roadmaps' modules

Lines 3–4 import `TauCetiRoadmap.BienaymeGaltonWatsonTrees.Suggested` and `TauCetiRoadmap.GromovHausdorffProkhorov.Suggested`, where the rule is `import Mathlib` followed by individual `TauCeti.*` modules only. Both suppliers on main do the same with their own suppliers, and the description says so; the statements need `PlaneTree`, `sizeConditionedLaw` and `RootedGHPSpace`, which exist nowhere else.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `IsRealTree`, `range_eq_treeSegment` | `a = b`; `ℝ²`; circle; two points; empty | `Icc 0 0` gives one map; no injective `Path a a`; `x` with `d(a,x)+d(x,b)=d(a,b)` forces `[[a,x]]∩[[x,b]]={x}` | holds |
| 1.2 ancestors, `a ∧ b` | `[0,1]` rooted at `½`; tripod; uniqueness of `c` | `0 ∧ 1 = ½`; leaves at distance `2`; `[[ρ,c]]=[[ρ,c']]` gives `c=c'` by antisymmetry | holds |
| 1.3 four-point condition | star with 4 unit edges; unit square; `{0,1,2,3}`; route `⇐` | pairings `4,4,4`; `2√2 > 2`; `(z|w)_x ≥ (y|z)_x ⇔ xy+zw ≤ xw+yz`; `(c|b)_a = δ`, `D−(p|a)_b = δ` | holds |
| 1.4 `Λ`-tree axioms | circle `2π`; four-cycle; `x = z` in (T2) | half-circles meet in 2 points; quarter turns `2π > π`; four-cycle pairings `4, 2, 2`; `S∩S'={y}`, `x=z` forces `x=y=z` | holds; FreeGroupsAndLimitGroups 9.2 has (T2), (T3), 0-hyperbolicity |
| 2.2 `isRealTree_codedTree`, root distance | `g ≡ 1`; `g(s) = −s`; `g − min g` | `d ≡ 0 ≠ 1`; `0 − 1 + 2 = 1 ≠ −1`; `d_g` invariant under constants | holds; LG Thm 2.2 p. 272, LGM Thm 3.1 p. 17 read |
| 2.1 `codingDist` triangle, mass | any continuous `g`; tent; two half-tents | needs `m(s,t)+m(t,u) ≤ g(t)+m(s,u)`, true in each order; mass of `[[ρ,p(h/2)]]` is `h`; `½+½−0 = 1` | holds |
| 2.3 Lipschitz bounds | tent vs `0`; `h = g/2` on tent | `d_GH = ½ ≤ 2`; `‖g−h‖ = ½`, bounds `1`, `3`; supplier bound `3η` with `2η = 4‖g−h‖` | holds; ADH (8) at `σ_f = σ_g` gives `6‖f−g‖` |
| 2.4 scaling | `a = 0`; `a = 2` tent | `d_{ag} = a d_g`; point class both sides; segment of length `2` | holds |
| 3.1 `addressDist`, embedding | cherry; `[1,1]`, `[1,2]`; `n = 1` | `2`; `2` against `4` through root; addresses start at `1` in supplier; no truncation since prefix `≤ min` length | holds |
| 3.2 bound `2a + 1/n` | `n = 1`; `node [leaf]`, `a = 1` | `δ = 0`, `r = a`, `p = a + 1/n`: `0 + a + a + 1/n`; TV of uniform on `n−1` vs `n` is `1/n`; `5/2` | holds |
| 4.1 `vervaat` and discrete identity | `sin 2πs`; two-minimum path; `w=[0,1]`; `w=[1,0]`; `τ+t = 1, 2` | `1−cos 2πt`; `0,2,0,1,0` vs `0,1,0,2,0`; tent `½−|t−½|` both sides; grid `0,½,0`; `fract = 0`, `ĝ(0)=ĝ(1)` | holds |
| 4.1 against SkorokhodSpace 3.4 | loop `ĝ`, `g₁+t ≤ 1` and `> 1` | second case `ĝ(g₁+t−1)+ĝ(1)−m−ĝ(0) = ĝ({g₁+t})−m` | agree |
| 4.2 bridge density, unique minimum | one time `a`; `a = 0`; `a = 1` | ratio `(1−a)^{−1/2}e^{−x²/(2(1−a))} = p_{1−a}(x,0)/p_1(0,0)`; density `1`; no density | holds |
| 4.3 `excursionDensity` | `p = 0`, `t = ½` | `q_½(x)² · 2√(2π) = (8√2/√π)x²e^{−2x²}`; mass `1`; mean `√(2/π)` | holds; LGM (1) p. 11 read |
| 4.4 CRT | `σ = 1`; `σ² = 2` | `T_{2e}`; `T_{√2 e}`, LG Thm 2.5 `(2n)^{−1/2}` gives `T_e` | consistent |
| 5.1 Łukasiewicz bridge | `n=3`, `a=½`; span `2`; reversal | paths `−½`, `0` at `a`; `n` odd forced; reversed path `−1−W_{n−k}` | consistent; Li, V, Ka not read |
| 5.2 conditioned path | `c = σ√n` in 4.1 | path `= V(bridge path) − t/(σ√n)`; supplier rotates by `vervaatIndex` | consistent; MM not read |
| 5.3 joint limit, walk–height estimates | `[2,2,0,0]`; `node [node [leaf], leaf]`; `q_m` recursion; `R_n` | height `1` vs `2`; `b_i = 0,1,2,5`, offsets `0,−1/12,−1/6,1/12`; `1/q_{m+1} ≥ 1/q_m + c`; `R_n ≤ C_α` | holds |
| 5.4 Aldous | `a = n^{−1/2}` in 3.2; `σ² = 2` | `2n^{−1/2} + 1/n → 0`; limit `T_{√2 e}`; `scale σ⁻¹ (crtClass)` by 2.4 | holds; A3 not read |
| 5.5 Vervaat | walk killed at `−1`; reflection | `1 → 1` in two steps: `½ − 0`; `P(S_m=y−x) − P(S_m=y+x)` with `a=x`, `b=x−y ≤ a` | holds; V not read; LGM pp. 12–14 read |
| R01 | scope here against SpectrallyPositiveLevyProcesses 5.2, 6.1–6.3 at `α = 2` | same prefix density, unique minimum, Vervaat identity up to `√2` and carrier | two owners |

- Source locators checked against the text: 59 (LG 19, LGM 15, ADH 4, K 10, DLG 11), each at the cited theorem or equation and page; 5 sources not read.
- Library declarations opened at the pin: `Measure.map` and its probability instance (`Mathlib/MeasureTheory/Measure/Map.lean`, `…/Typeclasses/Probability.lean`), `Metric.gromovProduct`, `IsGaussianProcess.isProbabilityMeasure`, `HasGaussianLaw.aemeasurable`, `memLp_two_of_variance_ne_zero`, `GromovHausdorff.GHSpace.Rep`, `ghDist`, `Measure.uniformOfFinset`, `levyProkhorovDist`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsGeodesicSpace`, `TauCeti.mem_geodesicPaths_iff_isGeodesicSegment`, `TauCeti.isGeodesicSpace_iff_exists_mem_geodesicPaths`. No real tree, four-point condition, Vervaat transform or Brownian bridge in either pinned library.
- Cross-roadmap citations resolved on main: 64 names and sections over 14 roadmaps, each in the cited section; none missing.
- Dependency check: `depcheck: 51 roadmaps, 248 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/ContinuumRandomTrees/Suggested.lean`: 38 `sorry` warnings and nothing else. `#check @name` for every declaration compared with the README: no binder lost (the four standing hypotheses of 5.1–5.4 are carried by `include`). One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 38 admitted theorems: none closes. The data definitions depend on `sorryAx` only through proof fields (triangle inequalities, continuity), as the description says.
- Headline theorems (coding, four-point characterization, closedness, bridge minimum and Vervaat, the two invariance principles, Aldous): all stated in the Lean file; none declared not statable.
- Downstream use: Aldous's theorem (README summary), 8 clauses: critical → PopulationDynamics 1.1; `σ² > 0` → Mathlib `variance`; span `1` → BienaymeGaltonWatsonTrees 4.2; conditioned tree → 4.2 there; rescaled class → 3.1; state space → GromovHausdorffProkhorov 5.3; limit class → 2.1, 4.1; bridge → StochasticCalculus 1.4 (see C01).
- Downstream use: the law of the CRT (4.4, for the consumers named under "Downstream consumers"), 4 clauses: `crtClass` → 4.4; measurability → 2.4, 4.1, 4.2; independence of `b` → 4.4 prose with StochasticCalculus 0.1, 1.4; a bridge exists → C01. Scratch statement `P.map (fun ω ↦ crtClass (vervaat (b ω))) = P'.map (fun ω ↦ crtClass (vervaat (b' ω)))` elaborates with no further instance.

Overlap check: read BienaymeGaltonWatsonTrees, GromovHausdorffProkhorov, SkorokhodSpace (main), PlanarMaps, SpectrallyPositiveLevyProcesses, StableLocalLimitTheorems (open; InjectiveMetricSpacesAndTightSpans and FormalLagrangeInversion searched, not read in full); the three on main hand real trees, the transform on `C([0,1])`, the excursion and the CRT to this roadmap; Brownian bridge minimum, normalized excursion and Vervaat's theorem are shared with SpectrallyPositiveLevyProcesses with no single owner (R01).

Source independence: 10 passages compared with 5 sources (LG, LGM, ADH, K, DLG), none shared beyond formulas and the definition of a real tree; largest share LG, 28 of 105 locators; contents compared with LG: independent (Layers 1, 2 correspond to LG 2.1, 2.2, Layer 5 to LG 1.3–1.6 in the opposite order, Layers 3 and 4 to no section; the order is forced by 2.2 needing 1.3 and 5.4 needing 2.4, 3.2). V, A3, MM, Ka and Li could not be read.

Research link: the headline is Aldous's theorem (Aldous 1993) in the Gromov–Hausdorff–Prokhorov form, with Le Gall (2005), Duquesne–Le Gall (2002) and Kortchemski (2013) for the route; the CRT is the starting object of the Brownian map (Le Gall–Miermont 2012). Rests on the README's sources and the texts read.

## Not verifiable

- V (Vervaat 1979): Theorem 1 p. 143, Theorem 2, Lemma 0 and `π(f)` p. 144, cited in the Conventions, 4.1, 4.2, 5.1, 5.2, 5.5; Project Euclid gave no readable copy.
- A3 (Aldous 1993): Theorem 23 p. 280, cited in the Conventions (the contour indexing and the bound `σ n^(−1/2)`), 4.4, 5.3, 5.4; not readable.
- MM (Marckert–Mokkadem 2003): Proposition 1 and Theorems 1–3, pp. 1659–1660, cited in 5.2, 5.3; not readable.
- Ka (Kaigh 1976): (2.5) pp. 116–117 and §1 p. 115, cited in 4.3, 5.1; not readable.
- Li (Liggett 1968): §1 p. 559 and Theorem 4 p. 564, cited in 5.1; the journal's host is not one the sources service reads.
- The printed Astérisque numbering of DLG (C02).
- The Mathlib pull request named in the description and the contents of the author's library random-trees-lean were not opened.

Automatic checks set aside as false positives: the check that every backticked name of the roadmap's own is declared in `Suggested.lean` flagged `isRealTree_of_fourPoint`, which in the "Prior work" section is a declaration of the author's external library, not a name of this roadmap.

## Source issues

- **Misprint** in LGM at formula (1), p. 11 of arXiv:1101.4856v2: the source says the last killed transition density has time index `t_p − t_1`; it should be `t_p − t_{p−1}`; affects nothing.

## For the human reviewers

- Licence: `Suggested.lean` shares names and definition bodies with random-trees-lean (github.com/igor-kortchemski/random-trees-lean, `v1.0.1`, Apache-2.0); the README's "Prior work" section lists them and says the pull request's author wrote that library. The repository was not opened.
- Licence: DLG was read from the page of one of its authors (Le Gall, Université Paris-Saclay), as the README's reference gives it.
- Not tested: V, A3, MM, Ka and Li could not be read; their locators, and the wording of 5.1 against Li, were not checked. LG, the source with the largest share, was read.
