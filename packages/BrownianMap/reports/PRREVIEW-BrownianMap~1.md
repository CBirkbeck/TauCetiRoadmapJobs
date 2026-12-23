# Review of BrownianMap (pull request #7914 at beae32b)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason, and it is not the mathematics: at this head `Suggested.lean` cannot be built and 22 supplier citations do not resolve, because the branch predates BrownianSnake on main and imports PositiveLabelledTrees, which only an open pull request has. Every sampled statement was checked against Le Gall's texts and recomputed, and none was found false; on a probe copy with main merged and the two open suppliers added, the file elaborates with `sorry` as its only warning. There are two small corrections and three format notes, and nothing is left for a human to decide.

## R01 (P2) — At this head the Lean file does not build and the BrownianSnake citations do not resolve

An implementer who checks out this head cannot elaborate a single target. `TauCetiRoadmap/BrownianMap/Suggested.lean` lines 2 and 4 import `TauCetiRoadmap.BrownianSnake.Suggested` and `TauCetiRoadmap.PositiveLabelledTrees.Suggested`; neither file is in the tree at `beae32b`, and the build stops with "bad import" for both. The first is on main (BrownianSnake landed after the merge base `a32ef73`); the second exists only at the head of the open pull request that adds PositiveLabelledTrees. For the same reason all 22 citations of BrownianSnake on the `*Needs:*` lines (README lines 84, 119, 162, 182, 218, 248, 268, 338, 440, 544, 615, 835, 848) read as citations of a roadmap that does not exist in this tree, so the sections cannot be scheduled.

The text itself is sound on this point: on a probe copy of the head with main merged and the README and Lean file of BrownianSnakeExcursions and PositiveLabelledTrees added from their open heads, the module builds (42 `sorry` warnings, nothing else), and the section check reports no cycle and no unresolved citation. The smallest change is to merge main into the branch, which clears the BrownianSnake import and all 22 citations. The import of PositiveLabelledTrees (`positiveLaw`, `RootedQuad`, `forgetMark`) can only build once that roadmap is on main, so this pull request has to land after it and be re-elaborated then; the description's dependency list already says so.

## C01 — The Lean `traversal` states less than §5.2 asks under that name

Section 5.2 (README lines 487–498) asks, under `traversal`, for the two probability bounds and, on the second event, for the inequality `R̄ₙ(k,l) ≥ R̄ₙ(j,l) + k − j − δₙh − 2` for `j ≤ k ≤ i`, `0 ≤ l ≤ i`, with its transpose (U, Lemma 4.3, (17)). The Lean theorem (`Suggested.lean` line 393) states only the two bounds. The missing inequality is the one §5.4 applies in each branch (the last clause of `succeeds`), and `traversal_window` quantifies its own `δ`, so nothing in the file links the two. Either add the clause to the second event of `traversal`, or say in its docstring that it states the two probability bounds only and that (17) is a README target.

## C02 — Three sections state results of the cited papers without a locator

Sections 3.1, 3.2 and 4.1 give no source, so a reader cannot tell which statements are Le Gall's and which are derived here. The places, as read: §4.1 is U §2.6 (the definition of the simple geodesics and the identity `Γ(r) = p(S_r)`, before and after Theorem 2.4); the two ball bounds of §3.2 are U (38)–(39) in the proof of Proposition 6.1, the upper one being G Corollary 6.2 (the derivation from the occupation moments is the roadmap's own and can be said to be); the invariance of §3.1 is G Theorem 8.1, used in the form U (46). Adding these in parentheses at the claims would do.

## N01 — Mathematics is written with TeX delimiters throughout

The README uses `$…$` and `$$…$$` on almost every line (for instance lines 3–5, 60–65, 147–150, 591–592). The house style is Unicode with ASCII in code spans, and an indented code block for a display.

## N02 — About twenty Lean names do not appear in the README

For example `star_radial`, `cut_bounds`, `zero_sets`, `holder_comparison`, `simple_geodesic`, `visit_bound`, `separation`, `local_failure`, `pair_law` and `identification_of_pair_law` are declared in `Suggested.lean` and named nowhere in the README, so a prose statement cannot be matched to its formal one. Naming each at its statement (as §§2.3 and 6.3 already do for theirs) would fix it. The references would also be easier to use with their journals: Ann. Probab. 41 (2013) 2880–2960 for U, Invent. Math. 169 (2007) 621–670 for L, Acta Math. 205 (2010) 287–360 for G.

## N03 — The Check of §1.1 does not separate the two-arc cost from the one-arc cost

In the Check (lines 86–90) both arcs between `0` and `1/2` reach `−1`, so a definition using only the direct arc gives the same value `2`. One that tells them apart: with `z = (0, 0, −1, 0, 0)` at the five knots, `s = 1/4`, `t = 3/4`, the direct arc has minimum `−1` and cost `2`, the arc through the root has minimum `0`, so `A_z(1/4, 3/4) = 0` while `d_z(1/4, 3/4) = 2`.

## Supplier citations

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BrownianSnake §§1.2, 3.2 | yes, main | yes | `Compatible` for every continuous `g`; `reroot` with recentring |
| 1.1 | ContinuumRandomTrees §§2.1–2.2 | yes, main | yes | `codingMin` over `[min s t, max s t]`, `codingDist` |
| 1.3 | BrownianSnake §3.1 | yes, main | yes | `IsSnakeLaw`, existence and uniqueness |
| 1.3 | GromovHausdorffProkhorov §§2.4, 3.2, 4.4, 7.1 | yes, main | yes | §3.2 gives `2η` for distortion `2η`, hence the 1-Lipschitz class map |
| 2.1 | BienaymeGaltonWatsonTrees §2.3 | yes, main | yes | contour addresses |
| 2.1 | PlanarMaps §§1.3, 1.5–1.7, 2.1–2.4 | yes, main | yes | §2.4 has the directed contour bound with `+2` |
| 2.1, 2.2 | BrownianSnake §4.1 | yes, main | yes | `scaledContours`, `labelScale = (9/(8n))^{1/4}` |
| 2.2 | BrownianSnake §6.1 | yes, main | yes | `d_Q(b_i, b(c_i)) ≤ 2` |
| 2.3 | BrownianSnake §§4.1, 5.2 | yes, main | yes | joint contour and label limit |
| 2.3 | BrownianSnakeExcursions §6.1 | yes, open head | yes | no common one-sided minima, unique minimum |
| 2.3 | ContinuumRandomTrees §§4.3–4.4 | yes, main | yes | excursion law; `T_{2e}` convention |
| 2.3 | SkorokhodSpace §2.2 | yes, main | yes | almost sure realisation on a Polish space |
| 3.1 | BrownianSnake §§4.2, 6.1 | yes, main | yes | corner rotation as a permutation; uniform sampling with error `2m/(n+2)` |
| 3.1 | PlanarMaps §§2.3, 4.5 | yes, main | yes | CVS; uniform pointed law |
| 3.1 | PositiveLabelledTrees §1.1 | yes, open head | yes | `forgetMark`, `RootedQuad` |
| 3.1 | GromovHausdorffProkhorov §7.3 | yes, main | yes | sampled distance matrices |
| 3.2 | BrownianSnake §3.1 | yes, main | yes | Hölder exponent below 1/4 in time |
| 3.2 | BrownianSnakeExcursions §6.2 | yes, open head | yes | moments `C_{k,δ} ε^{4k−δ}` for `0 < δ ≤ 1` |
| 3.3 | BrownianSnake §§2.3, 5.4 | yes, main | yes | branch increments; rerooting invariance |
| 3.3 | BrownianSnakeExcursions §§5.3, 6.1 | yes, open head | yes | `ε²` crossing mass with barrier `ε/8`, also minimum-rooted |
| 3.3 | ContinuumRandomTrees §§2.2, 4.3 | yes, main | yes | |
| 4.1 | BrownianSnakeExcursions §6.1 | yes, open head | yes | |
| 4.2 | PositiveLabelledTrees §§1.1, 2.3–2.4, 3.1, 3.3 | yes, open head | yes | `positiveLaw n 1` is uniform on labels `≥ 0`; §§3.1, 3.3 read at their openings |
| 4.2 | BrownianSnake §§2.4, 6.1 | yes, main | yes | `ancestralValue` |
| 4.2 | BrownianSnakeExcursions §§5.3, 6.1 | yes, open head | yes | |
| 5.1 | BrownianSnakeExcursions §6.1 | yes, open head | yes | support of the depth is `[0, ∞)` |
| 5.2 | BrownianSnake §§2.2–2.3, 5.2, 6.1 | yes, main | yes | |
| 5.2 | PlanarMaps §§1.2–1.4, 2.3, 4.5 | yes, main | yes | |
| 5.2 | ContinuumRandomTrees §4.3 | yes, main | yes | |
| 5.3 | BrownianSnake §3.2 | yes, main | yes | `reverseCode` preserves the law |
| 5.3 | BrownianSnakeExcursions §§2.1–2.3, 3.1, 4.1–4.2, 6.1 | yes, open head | yes | §§2.1–4.2 read at their openings |
| 5.4 | BrownianSnakeExcursions §§3.1, 4.2, 6.1 | yes, open head | yes | |
| 5.5 | BrownianSnakeExcursions §4.3 | yes, open head | yes | U Lemma 2.2 for `0 < ε < μ/2`, both directions |
| 6.1 | BrownianSnakeExcursions §6.1 | yes, open head | yes | |
| 6.3 | BrownianSnake §6.1 | yes, main | yes | |
| 6.3 | PositiveLabelledTrees §1.1 | yes, open head | yes | |
| 6.3 | PlanarMaps §§1.3, 2.3, 3.2, 4.5 | yes, main | yes | §3.2: `n + 2` pointings of each rooted class |
| 6.3 | GromovHausdorffProkhorov §§3.1, 6.1 | yes, main | yes | bound `η + max(η, ε)`; `toGHSpace` 1-Lipschitz |
| 6.3 | SkorokhodSpace §2.2 | yes, main | yes | |
| 6.4 | BrownianSnake §3.1 | yes, main | yes | |

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 arc cost and chain distance (`arcCost`, `star_greatest`, `star_radial`) | Check data `g=(0,1,0,1,0)`, `z=−g`; compatible `z=(0,1,0,−1,0)`; `s=t`; `t=s*` | `A(0,½)=0+0+2=2`, `d_g(0,½)=0` so `D*=0`; `d_g(¼,¾)=2`; `A(¼,¾)=1−1+2=2 ≥ |z(¼)−z(¾)|=2`; `A(s,s)=0`; `A(s,s*)=z(s)−z(s*)` | holds for every continuous pair; U (2.4) formula | N03 |
| 1.3 class map (`dist_projection_le`) | `A=B`; distortion `‖A−B‖=2η`, coupling on the diagonal | supplier bound `η+max(η,0)=2η=‖A−B‖`; `0` at `A=B` | 1-Lipschitz | none |
| 2.1 cut graph (`cut_bounds`), U §3.1 (i)–(iv) | root with leaves `−1, 0`; `n=0` | visits `0,−1,0,0,0`; `d=2`; closed: children adjacent; cut: `3 = −1+0+2+2`; mark at 2 from root in both | Check true, bound tight | none |
| 2.2 grid (`IsGrid`) | diagonal cell at `a=b=½`; consecutive visits | `¼(0+d+d+0)=d/2`; tree neighbours at map distance `≤2` (closed), `≤3` (cut), giving `4aₙ`, `6aₙ` | as stated | none |
| 3.1 `marked_law` | finite map: mark uniform given rooted map; root after uniform corner rotation | error of the vertex sampling `2m/(n+2) → 0`; G Thm 8.1, U (46) | supported | C02 |
| 3.2 `ball_bounds` | Markov at order `k`, `b=r^{4−δ}`, loss `δ/2` | exponent `4k−δ/2−(4−δ)(k+1) = (k+1)δ−4−δ/2`, positive for large `k`; lower bound from exponent `1/(4+δ)<1/4` | as stated | C02 |
| 3.4 `holder_comparison`, U Prop 6.1 | `D=0`; last-exit centres | `0^{1−δ}=0` and `D*=0` there; centres `l`-separated, half-balls inside radius `2l`; count `≤ C l^{−2δ}` | matches U | none |
| 4.1 `simple_geodesic`, U §2.6 | `r=0`; `s=0` | `descend z s 0 = s`; `φ₀(r)=S_r`; cost `r′−r` by the arc bound and the radial lower bound | matches U | C02 |
| 4.3 `all_simple`, U Thm 2.4 | start point with several representatives | conclusion quantifies over a representative `t` of `s`, as U's "simple geodesics" | matches U | none |
| 5.1 `separation`, U Lemma 3.4 | conditional version, size in `[v⁴n, 2v⁴n]` | `M^{1/4} ∈ [vh, 2^{1/4}vh]`: depth `[10vh, 13.1vh] ⊂ [10vh,15vh]`; range `[2^{1/4}vh, 9vh]` inside every `[M^{1/4}, 9M^{1/4}]` | consistent | none |
| 5.2 `traversal`, U Lemmas 4.1, 4.3 | constants | `4a/3 = 2(a − a/3)`; `Nε>2` with `N=⌊2/ε⌋+1`; second event indexed from the mark | matches U | C01 |
| 5.3 `Scales.Valid`, `good_scales`, U Lemma 5.1 | feasibility; U's printed λ-condition | `α/3<b<a<α/2`, small `b′,w,h′−l,λ`; window `((b+h′), (a+l)(1+λ)^{−1/4})` nonempty iff README's inequality; `15α<1.5<2<h′` | README's condition is the one U's proof uses | source issue |
| 5.5 `local_failure`, U Lemma 5.3 | `ε<m≤r`; eight steps of width `ε/4` | `r−ε>0`; threshold `−r+ε+√ε/2 < −r+√ε` for `ε<¼` | matches U (30) | none |
| 6.2 `identification`, U Thm 7.2 | increments `0,−1,+1,0` at unit mesh | exceptional edges: 2; counted vertices: only the third (`c−1 < c+1` both sides); bound `2 ≤ 1+1` | Check true | none |
| 6.3 `finite_comparison` | `n` faces; prototype `n+1` | distortion `‖Dₙ−B‖+4aₙ+4aₙ=2η`, error `2/(n+2)`; `η+max(η,ε) ≤ 2η+ε`; prototype `2/(n+3)`, `labelScale (n+1)` | as stated | none |
| 6.3 `tendsto_rootedQuad_brownianMap`, U Thm 1.1 | `q=4` | `c₄=(9/(4·2))^{1/4}=(9/8)^{1/4}`; `λ₂=1/√2`, so height scale `1/√(2n)`; label variance `(2/3)·√(2n)·(9/8)^{1/2}n^{−1/2}=1` per unit | matches U | none |
| 6.4 `pair_law`, `identification_of_pair_law`, U Cor 7.3 | `D′=D*`; `D′≤D*` with equal sampled law | `E[φ(D*)−φ(D′)]=0` for strictly increasing bounded `φ` forces equality a.e., then everywhere by continuity | holds without a pseudometric hypothesis on `D′` | none |

- Source locators checked against the text: 24 (U: Theorems 1.1, 2.3, 2.4, 7.2, Propositions 3.1, 3.2, 6.1, Lemmas 2.2, 3.4, 4.1–4.3, 5.1–5.3, 7.1, Corollary 7.3, §§2.4, 2.6, 3.1, equations (17)–(23), (28), (30)–(37), (64)–(70); G: Lemma 5.1, Propositions 6.3, 7.1–7.2, Theorems 7.4, 7.6, 8.1, Corollary 8.3; L: Lemma 2.4, Theorem 3.4, Propositions 4.2–4.3, (20)–(23)).
- Library and supplier declarations opened: `codingMin`, `codingDist`, `firstArgmin` (ContinuumRandomTrees `Suggested.lean`), `Compatible`, `IsSnakeLaw`, `reverseCode`, `labelScale`, `scaledContours` (BrownianSnake `Suggested.lean`), `positive`, `positiveLaw`, `RootedQuad`, `forgetMark`, `cvs_atRoot` (PositiveLabelledTrees at its open head).
- Cross-roadmap citations resolved: 40 rows above, all found; dependency check: `depcheck: 98 roadmaps, 417 edges, 0 problem(s)`; no reverse citation of BrownianMap in BrownianSnakeExcursions or PositiveLabelledTrees.
- Section check at the head: 22 unresolved lines, all BrownianSnake (R01); on the probe copy with the suppliers present: `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED`; citation signs: 0 problems.
- Elaboration: fails at the head (R01); on the probe copy the targeted build completes with 42 `sorry` warnings and no other; `#check @name` for all declarations compared with the README; five one-tactic probes (`simp` on `existsUnique_starMap`, `existsUnique_quadMap`, `isClosed_chain_sublevel` and two others) closed nothing.
- Downstream use: GHP convergence of uniform rooted quadrangulations (`tendsto_rootedQuad_brownianMap`), 6 clauses: rooted classes → PositiveLabelledTrees §1.1; uniform law → Mathlib `uniformOn`; measured vertex class → §6.3 with PlanarMaps §1.6 and GromovHausdorffProkhorov §2.4; scale → BrownianSnake §4.1; limit law → §§1.1–1.3 with BrownianSnake §3.1; convergence in law → GromovHausdorffProkhorov §§4.4, 7.1.
- Downstream use: joint convergence of contour, labels and distances (`tendsto_distances`), 3 clauses: coded pair → BrownianSnake §4.1; interpolated distances → §2.2; limit `(e, Z, D*)` → §§1.1–1.2. Gromov–Hausdorff corollary (`tendsto_rootedQuad_gh`), 1 further clause: forgetting the measure → GromovHausdorffProkhorov §§2.4, 6.1.
- Filed text: none found.
- Overlap check: read PositiveLabelledTrees, BrownianSnakeExcursions, BrownianSnake, PlanarMaps; nothing shared (PlanarMaps §4.7 cuts disks into slices with sides of lengths `i−1` and `i`, a different object from the two equal seams of §2.1; BrownianSnake §§6.2–6.3 own the discrete radius and two-vertex law, §6.4 here the law of the chain distance).

Source independence: 20 passages compared with 3 sources, none shared; largest share U, 21 of 28 locators; contents compared with U: independent (U §6 sits in Layer 3, U §§3.1 and 3.3 are split between Layers 2 and 5, Layers 1 and 4 have no section of U; the order 5.1–5.5, 6.1–6.2 is forced by the `*Needs:*` lines).

Research link: The headline is Le Gall (2013), Theorem 1.1 for quadrangulations, with the measure added; §6.4 is the two-point identity (Corollary 7.3) that the same paper uses in its §8 to pass to triangulations. Rests on the README's references and on U as read.

Scope: mainstream mathematics — probability; Le Gall, Ann. Probab. 41 (2013) 2880–2960 (venue on the text's title page), Invent. Math. 169 (2007) 621–670 and Acta Math. 205 (2010) 287–360 (Crossref); no cited work is the pull request author's; lowest rung is three roadmaps on main.

## Filed text

Filed text: none found.

## Not verifiable

- The build at the head itself: it stops at the imports (R01); the statements were elaborated only on the probe copy described there.
- The extraction of U read here drops overlines; that Lemma 4.3, (17) and (27) index the two seams from the distinguished vertex was inferred from the proof (the reversed-path notation and the comparison of `γₙ(i ∧ Δₙ)` with the second map's seam), not read from the glyphs.
- G was read in the author's revised version of June 2009 (64 pages), as the README cites it; its numbering was not compared with the Acta Mathematica printing.
- The description's separate Lean proofs and its finite checks are not in the pull request; only the count was recomputed (`1 + 3 + 18 + 135 + 1134 + 10206 = 11497` labelled trees with at most five edges).
- BrownianSnakeExcursions §§2.1–2.3, 3.1, 4.1–4.2 and PositiveLabelledTrees §§3.1, 3.3 were read at their openings and in their Lean signatures, not line by line.

Automatic checks set aside as false positives: the two code-font names reported as claimed and undeclared (the oscillation bound and the crossing-mass bound in the supplier contracts) are declarations of BrownianSnakeExcursions' Lean file at its open head, cited as that supplier's and not claimed as this roadmap's.

## Source issues

- **Misprint** in U at §5, the choice of λ before the events `E_ℓ`, printed p. 43: the source says λ is chosen with `α₂+β₂ < (1+λ)^{1/4}(α₁+β₁)`, which already follows from `α₁+β₁ > α₂+β₂`; it should be `(1+λ)^{1/4}(α₂+β₂) < α₁+β₁`, the condition under which Lemma 4.3 is applied in the proof of Lemma 5.2; affects the proof.

## For the human reviewers

- none
