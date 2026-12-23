# Review of BrownianSnake (pull request #7888 at 85d5a2e)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed (covariances, the regrowth law, the rerooting composition, the Rayleigh mixing density, the Dyck height bound, the characteristic-function exponent, the sampling counts and the Lévy–Prokhorov bound) and each agrees with the text, with `Suggested.lean` and with the sources at their locators. There is one small correction and two format notes, none blocking. One question of reuse is left for a human: the README cites the pull request author's own Lean repository as an alternative route for §4.1.

## C01 — Five proved declarations of `Suggested.lean` follow in one term from their neighbours, so as targets they ask an implementer for nothing

`polishSpace_stoppedPath` (line 50) is `isClosedEmbedding_stoppedPath.polishSpace`; `isGδ_snakeCode` (line 97) and `polishSpace_snakeCode` (line 102) are an intersection and `IsGδ.polishSpace`; `polishSpace_history` (line 158) transports along the homeomorphism of `exists_reconstruction`; `continuous_stopHistory` (line 278) is `ContinuousMap.continuous_precomp` composed with the subtype inclusion. A reader of the acceptance file cannot tell these from the statements that carry content (the closed embedding, the Gδ property of compatibility, the reconstruction).

They are harmless and already proved. Would you either say in each docstring that it is a derived consequence kept as a sanity check of the definitions, or leave the statement to the README section that already makes it (§§1.1–1.3, 2.5)? The other proved statements (`tendsto_iff_uniform_stoppedDist`, `IsReconstruction.apply_eq_ancestralValue`, `reroot_inverse`) test the definitions against each other and are fine as they stand.

## N01 — The README writes its mathematics in TeX delimiters throughout

From the Summary on, formulas are written as `$…$` and `$$…$$` with TeX macros (for example the display in §1.1 and the Conventions list). The house style is Unicode in running text and a code span or an indented code block for a displayed formula; the same mathematics, no change of content.

## N02 — `Suggested.lean` imports two other roadmaps' modules

Lines 7–8 import `TauCetiRoadmap.ContinuumRandomTrees.Suggested` and `TauCetiRoadmap.PlanarMaps.Suggested`; the rule for this file is Mathlib modules and individual `TauCeti.*` modules only. The module docstring says plainly why (the coded tree, the excursion law, the labelled trees and the CVS predicate are those roadmaps' prototypes, and `distanceTrace` and `reroot` use two of their admitted continuity statements in proof fields), and the two suppliers on main do the same with BienaymeGaltonWatsonTrees, so this is noted for the maintainers rather than asked of the author.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 `stoppedDist`, closed embedding | zero paths of lengths 0 and 1; image of `(length, path)` | distance `1 + 0 = 1`; image is `{f(a) = f(a ∧ ℓ)}`, closed under evaluation limits | true; LG IV.4 p. 56 has this metric | none |
| 1.2 compatible domain is Gδ, not closed | `(q/k, q) → (0, q)`, `q = min(t, 1−t)` | `d_{q/k}(s,t)=0` iff `t ∈ {s, 1−s}`, `q(s)=q(1−s)`; limit `d_0 ≡ 0`, `q` nonconstant | Check true | none |
| 1.3 reconstruction | `g = q`, `z = −q`, `s = ½, ¼, ¾` | `W_½(a) = −min(a, ½)`; at ¼ and ¾ last visits `a` and `a` (or ¾ at `a = ¼`), both paths `−a` on `[0, ¼]` | true; inverse recovers formula since `m_ζ(τ, s) = a` | none |
| 2.1 `codingMin_posSemidef` | heights 0,2,1,3,0; times ¼, ¾ | diagonal 2, 3; off-diagonal `min` over `[¼,¾]` = 1; LGM level-set proof uses neither Hölder nor endpoints | true for every `g ≥ 0` | none |
| 2.2 label law and kernel | `g = 0`; `g = q` at ¼, ¾ | all variances 0, law `δ_0`; variances ¼, covariance `m_q = ¼`, equal variables | true; moment `(2k−1)!!(2C)^k|s−t|^{kγ}` checked | none |
| 2.3 regularity, branches, minima | polygon at ¼, ½, ¾; `g = 0`; slope argument for `b` | increments: variances `2+1−2 = 1`, `3+1−2 = 2`, covariance `1−1−1+1 = 0`; `b(t)−b(s) = 1` | true; minima argument valid for any continuous Gaussian field | none |
| 2.4 regrowth | polygon, `s = ¼`, `t = ¾`; `s = t`; `s = 0` | `m = 1`, `b = 2`, `Var X_3 = min(3,3,2) = 2`; `b = 0`; `Cov(z_r, W_t(h)) = min(m_g(r,s), m)` for `h ≥ m` | true, independent of `h` so cross-covariance 0 | none |
| 2.5 prefix locality | `g = q`, `u = ½` | stopped lifetime ends at ½, not a good contour; tip variance `q(½) = ½`; covariance `m_g(s∧u, t∧u)` uses `g` on `[0,u]` only | true | none |
| 3.1 snake law, history law | uniqueness of `ν`, embedding by `historyCode` | marginal densities fix `ν`; `historyCode` injective Borel onto codes, so the lifted measure is unique | true | none |
| 3.2 rerooting and reversal | `g = q, z = −q, u = ½`; `u = 1`; `u + v = 1`; zero contour, label 1 | new pair `(q, q)`; `R_1 = R_0 = (g, z − z(0))`; `fract(1) = 0`; `(0, 0)`; covariance `½(g′_s + g′_t − d_{g′}) = m_{g′}` | true, LGM Lemma 3.3 (5) gives composition | none |
| 3.3 mean of ISE | substitution `y = (2t−1)/√(t(1−t))` | `dy/dt = ½[t(1−t)]^{−3/2}`, `1/(t(1−t)) = y²+4`; integral `4h e^{−2h²}`; mean `√(π/8)` | true; LG IV.6 Prop. 10 at `p = 1` gives `4h e^{−2h²}` | none |
| 4.1 interpolated pair | 3-edge tree, steps 1.5 and 2.5; `n = 0` | heights 1.5, labels ½ and ½; `interpolate 0` is constant `f 0`, scale `(9/0)^{¼} = 0` in Lean | true | none |
| 4.2 corner rerooting | single edge labelled 0,1 | one step: labels 0, −1; two steps: identity; distance from `v_k` linear on each step (slopes ±1) | true | none |
| 4.3 moment bounds | `n = 1, 2, 4`; ballot count; `b_r/b_{n+1}` | `(n+1)/r = 2, 3, 5/2 ≤ 3`; `P(S_{2n+1} = −1) = b_{n+1}`; mass `≤ 12(h+1)²P(S_{i+1}=h+1)/(i+1)`; `(9/4)^p|s−t|^p` in a cell | true; formula agrees with LGM p. 15 | none |
| 5.1 conditional characteristic function | one increment; equal times, coefficients 1, −1 | `a_n²·(2/3)·√(2n) = 1`; factor `(1+2cos x)/3 = 1 − x²/3 + O(x⁴)`; exponent `a_n²√(2n)/3 = ½`; both sides 1 | true | none |
| 5.2 joint limit | geometric(½) | mean 1, variance 2, span 1; `C/√(n+1) ⇒ √2·V(b)`, times `√((n+1)/(2n))` gives `e` | true; LGM Thm 4.3 with real second coordinate | none |
| 5.3 history convergence | discrete codes | each `scaledContours x` is a code (4.1), reconstruction continuous on codes only | true | none |
| 5.4 fixed-time rerooting | `u = 1`; argmin time | `R_1 = R_0`; at argmin all labels ≥ 0 while fixed-time tip is negative w.p. ½ | true; LW remark after Thm 2.3 for `s ∈ [0,1)` | none |
| 6.1 statistics, sampling, profile | one edge, labels 0,0 and 0,1; star; `n = 1` pairs | distances 0,1,1 and 0,1,2; root–child distance 2; 6 pairs, 2 per vertex; preimages `2n` each of `2n(n+2)`; LP `≤ max(2a_n, 2/(n+2))` | true | none |
| 6.2 radius and profile | pointed classes | dart modulo vertex cycle, so uniform class is uniform map with uniform vertex; `R_n = max z − min z + a_n` | true; LGM Thm 6.1 (i), (iii) | none |
| 6.3 two uniform vertices | mass at distance 0 | `1/(n+2)`; `Z_u − min Z = −min Z^{[u]}`, then 5.4 and `Z =_d −Z` give `max Z` | true; LGM Thm 6.1 (ii) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2, 1.3, 2.1 | ContinuumRandomTrees §2.1 | yes | yes | `codingMin`, `codingDist`, `CodedTree.proj` |
| 2.3 | ContinuumRandomTrees §§1.1–1.2 | yes | yes | segments, common ancestor and distance formula |
| 2.3 | ContinuumRandomTrees §§2.1–2.2 | yes | yes | real tree, root distance, ancestor criterion |
| 2.3 | StochasticCalculus §1.1 | yes | yes | metric-parameter Chentsov, `N(ε) ≤ Cε^{−d}`, `γ < (q−d)/p` |
| 2.4 | ContinuumRandomTrees §2.2 | yes | yes | ancestors by last visits |
| 2.5 | ContinuumRandomTrees §4.2 | yes | yes | `stopAt` |
| 3.1 | ContinuumRandomTrees §§4.1–4.3, §5.5 | yes | yes | Vervaat transform, bridge, excursion uniqueness, Vervaat's theorem |
| 3.2 | ContinuumRandomTrees §§2.1–2.2, §§4.1–4.2, §5.5 | yes | yes | rerooting isometry, `cyclicShift`, unique bridge minimum |
| 3.3 | ContinuumRandomTrees §4.3 | yes | yes | one-time excursion density |
| 4.1 | BienaymeGaltonWatsonTrees §§1.1, 2.3 | yes | yes | address contour, `contourFunction`, common prefix |
| 4.1 | ContinuumRandomTrees §§2.1, 3.1, 4.1 | yes | yes | `addressDist`, `interpolate` |
| 4.1, 4.2 | PlanarMaps §§1.7, 2.1 | yes | yes | `contourAddr`, `LabelledTree`, trees as maps |
| 4.3 | BienaymeGaltonWatsonTrees §2.3; PlanarMaps §§2.1, 4.5 | yes | yes | Dyck words; uniform tree marginal |
| 5.1 | PlanarMaps §§2.1, 4.5 | yes | yes | increments bijection, conditional product law |
| 5.2 | BienaymeGaltonWatsonTrees §§2.3, 4.4 | yes | yes | geometric offspring gives uniform trees |
| 5.2 | ContinuumRandomTrees §§4.2, 5.3, 5.5 | yes | yes | contour limit `(2/σ)V(b)`, Vervaat |
| 5.2 | PlanarMaps §4.5 | yes | yes | tree marginal |
| 5.2, 5.3, 5.4, 6.2 | SkorokhodSpace §2.2 | yes | yes | almost sure realization on a Polish space |
| 6.1 | BienaymeGaltonWatsonTrees §2.3; ContinuumRandomTrees §3.1 | yes | yes | contour steps; `TreeVertex` |
| 6.1 | PlanarMaps §§1.3, 1.5–1.7, 2.1–2.4 | yes | yes | pointed classes, distance, closure, Props 5.8 and 5.9(i) |
| 6.2 | PlanarMaps §§2.3, 4.5 | yes | yes | CVS equivalence, uniform pointed law |
| 6.3 | PlanarMaps §4.5 | yes | yes | uniform vertex |

- Source locators checked against the text: 22 (LGM 14, LG 3, AL 1, U 2, LW 1 and the LGM page ranges of the reference list); all hold.
- Library declarations opened at the pins: 31 (Tau Ceti `Topology/PathSpace/Moore.lean`, `Probability/RandomField/GaussianField.lean`, `Probability/Process/Kolmogorov/{Basic,Chentsov,Edges}.lean`, `Probability/Process/PathLaw/Continuous.lean`, `Probability/RandomWalk/{Simple,Endpoints,HittingTime}.lean`, `Probability/Distributions/Geometric/Basic.lean`; Mathlib `Matrix.PosSemidef`, `levyProkhorovDist`, the kernel and tightness names); all exist under the cited names.
- Cross-roadmap citations resolved on main: 22 rows above, plus the four scope references (DGFloer §2.1, SecondOrderRandomFields §1.2, GaussianFieldsSupremaAndExcursions §§1.1–2.3, ClassicalErgodicTheory §3.4a), all present.
- Dependency check: `depcheck: 91 roadmaps, 373 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: exit 0, 53 warnings, all `declaration uses 'sorry'`; no `set_option`, no sorry'd data. Elaborated types of five statements (`IsLabelLaw.regrowth`, `IsLabelLaw.branch_increments`, `tendsto_condLabel_charFun`, `pointedStats_cvs`, `cvsSampleVertex_spec`) compared with the README: same hypotheses; the file has no `variable` block, so no binder is lost. One-tactic probe on eleven admitted statements: none closes.
- Headline theorems, all stated: `existsUnique_snakeLaw`, `IsSnakeLaw.existsUnique_history`, `exists_reconstruction`, `tendsto_scaledContours`, `tendsto_scaledHistory`, `IsSnakeLaw.map_reroot`, `tendsto_pointedStats`, `tendsto_dist_uniform_pair`.
- Downstream use: joint limit `(C_n/√(2n), a_n L_n) ⇒ (e, Z)`, 5 clauses: uniform labelled tree → PlanarMaps §2.1; contour → BienaymeGaltonWatsonTrees §2.3; label path → 4.1; limit law → 3.1; weak convergence on `E²` → Mathlib bounded continuous tests. Downstream use: distance of two uniform vertices `⇒ max Z`, 4 clauses: pointed class → PlanarMaps §1.3; scaled profile → 6.1; uniform law → PlanarMaps §4.5; limit → 3.1 and 5.4.
- Filed text: none found.

Overlap check: read BrownianSnakeExcursions, PositiveLabelledTrees, BrownianMap (open) and ContinuumRandomTrees (main); nothing shared: the three open roadmaps cite this one's sections and state that it owns codes, radius, profile and the two-vertex limit; ContinuumRandomTrees lists the Brownian snake as not treated.

Source independence: 22 passages compared with 5 sources, none shared; largest share LGM, 14 of 21 locators; contents compared with LGM (sections 2–6): independent, its §4 is spread over Layers 2, 4 and 5 and Layers 1 and 3 rest on AL, LG and LW.

Research link: Layers 2–5 are the Brownian snake limit of Chassaing–Schaeffer as stated in Le Gall–Miermont (2012), Theorem 4.3; Layer 6 is its Theorem 6.1; the ordered pair and the couplings are inputs to Le Gall's identification of the Brownian map (2013, Corollary 7.3). Rests on the sources read.

Scope: mainstream mathematics — Le Gall–Miermont, Clay Mathematics Proceedings (2012); Le Gall, Annals of Probability 41 (2013); Le Gall, Birkhäuser ETH lectures (1999); Abraham–Le Gall and Le Gall–Weill for one statement each. Venues read from the texts' own first pages; none is the pull request author's work.

## Filed text

Filed text: none found.

## Not verifiable

- Whether `Suggested.lean` shares statements with the repository named under Prior work: that repository was not opened.

## Source issues

- **Misprint** in LGM at Theorem 4.3, p. 24: the source says the convergence holds on continuous paths with values in the nonnegative quadrant; it should be nonnegative first coordinate and real second coordinate, since labels are signed; affects nothing.

## For the human reviewers

- Licence: the README's Prior work section links the pull request author's own repository (`igor-kortchemski/random-trees-lean`, file `BGW/Tree/ContourMetric.lean`) as an alternative proof route for §4.1. No statement rests on it; its licence and any reuse were not checked.
