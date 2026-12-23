# Review of PositiveLabelledTrees (pull request #7913 at a152efd)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason that is not mathematical: at this head `Suggested.lean` does not build and seventeen supplier citations do not resolve, because the branch predates the arrival of BrownianSnake on main. Merging main repairs both; with main's suppliers in place the file elaborates with `sorry` as its only warning. Every statement I recomputed (the counts, the moment bound, the bias identity, the completion counts, the conditional drop estimate, the scalings) holds, and the locators into both sources are right. There are three small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — At this head the Lean file does not build and the BrownianSnake citations do not resolve, because the branch lacks BrownianSnake

`TauCetiRoadmap/PositiveLabelledTrees/Suggested.lean` line 1 imports `TauCetiRoadmap.BrownianSnake.Suggested`. The branch was cut at `a32ef7334`, which has no `TauCetiRoadmap/BrownianSnake/` folder, so the build of the module stops at "bad import" and nothing in the file is elaborated. For the same reason the seventeen citations of BrownianSnake on the `*Needs:*` lines of §§1.1, 1.3, 2.1, 2.2, 2.4, 3.1 and 3.2 (README lines 103, 177, 214, 242, 305, 345, 373) are read against a tree in which no roadmap has that name. The description says as much ("The base alone lacks the imported prototype"), but the acceptance test of the roadmap cannot run at the head that is under review.

BrownianSnake is on main now. I elaborated the file as it stands against main's `BrownianSnake`, `PlanarMaps`, `ContinuumRandomTrees` and `BienaymeGaltonWatsonTrees` Lean files (unchanged pins): it builds, with `sorry` the only warning, and each cited section (BrownianSnake §§1.1–1.3, 3.1, 3.2, 4.1–4.3, 5.2, 6.1) exists on main and states what is used. The smallest change is to merge main into the branch; no line of the README or the Lean file needs to change for it. The description's sentence about the base then goes too.

## C01 — The Summary does not say, at its start, what the roadmap is built for

The second paragraph ends "This estimate is used in the analysis of geodesics", and `## Downstream consumers` describes the transfer to geodesics of G §§4–5, but no sentence names the result served. A reader placing the roadmap learns only at line 26 that the conditional estimate is Le Gall's Lemma 5.5 for the geodesics of the Brownian map. One clause in the first two sentences would do: that the positive coding limit and the height-drop estimate are the two inputs from conditioned trees to the description of geodesics to the root in the Brownian map (G), as the consumers section already says.

## C02 — The targets of §§1.2, 1.3 and 2.1 carry no locator and do not say that they are proved here

`root_corner_count_le`, `mean_minima_le`, `positive_comparison`, `firstHit_law` and `giant_firstHit` have no source, and §2.3 says only that "the following route uses §1.2 in place of the general comparison estimates in C". A reader cannot tell whether to look for them in C. Each is derived in the text, and I recomputed them (table below), so a clause "(proved here; not in C)" at §1.2, §1.3 and §2.1 is enough, as PlanarMaps §1.4 does with "(Proved here.)".

## C03 — The label estimate of G's appendix is stated on p. 54, not p. 56

§3.2 cites "[G, pp. 56, 59]" and the reference list gives "the appendix on pp. 56–60". In the author's version the appendix opens on p. 54 with the lemma (moment bound (45) and its exponential consequence); p. 56 holds the end of its proof and p. 59 its use. Cite pp. 54–56 and 59, and the appendix as pp. 54–60.

## N01 — The README writes its mathematics in TeX

Inline `$…$` and display `$$…$$` are used throughout (some 300 formulas, with `\frac`, `\mathbb`, `\left`), where the house style is Unicode with code spans, and indented code blocks for displays.

## N02 — The Lean file imports another roadmap's module

The header is the single line `import TauCetiRoadmap.BrownianSnake.Suggested`, where the rule is Mathlib and `TauCeti.*` modules only. BrownianSnake on main does the same with PlanarMaps and ContinuumRandomTrees, and every carrier used here (`LabelledTree`, `scaledContours`, `reroot`, `History`, `PointedQuad`, `IsCVSEquiv`) lives in those files, so there is no short alternative; it is recorded here because the repository's push check reports such an import.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §1.1 `positiveLaw_spec`, `P_n(min ℓ ≥ 0) = 2/(n+2)` | n = 0, 1, 2 | 1/1; 2/3 (child −1, 0, 1); 9/18. Formula: 1, 2/3, 1/2 | holds |
| §1.1 Check, one edge | child label 1, 2 | minimum corners 2, 1; root-tail degrees 2, 1 | holds |
| §1.1 `cvs_atRoot`, sign `true` | `IsCVSEquiv` root `(0, !ε)`, mark `(d₀, false)` | ε = true: root `(0,false)`, same vertex as mark iff corner 0 minimal; ε = false: root at tree vertex | holds; sign pinned |
| §1.2 `root_corner_count_le` | n = 1, 2 | 1 + 2 = 3 ≤ B₂ = 9; 2+4+9+8 = 23 ≤ B₃ = 54 | holds |
| §1.2 root-face polynomial, n = 2 | Tutte's equation, coefficient of z² | 2u + 2u² + 3u³ + 2u⁴; sum 9 | matches Check |
| §1.2 23 minimum corners on nine trees | chains (5), cherries (4) | 4+3+2+1+1 = 11; 4+3+3+2 = 12; total 23 | matches Check |
| §1.2 `mean_minima_le`, `B_{n+1}/B_n` | n = 1, 2 | 9/2 = 6·3/4; 54/9 = 6·5/5; E_Q M = 3/2, 23/9 | holds |
| §1.3 `E_P M = 4n/(n+2)` | n = 1 | (1+2+1)/3 = 4/3 | holds |
| §1.3 `D_n(y) = E_P M · Q_n(y)/M(y)` | n = 2, constant labels | D₂ = 2·(2/4)(1/9) = 1/9; Q₂ = 2/9 | matches Check |
| §1.3 `positive_comparison`, constant 9 | n = 1, 2, ∞ | ratio 3(2n+1)(n+2)/(2n(n+3)) = 27/8, 3, → 3 | holds, ≤ 9 |
| §2.1 `firstHit_law` | chain 1,2,2 at b = 2; b = 1 at the root | fringe child ∈ {1,2,3}, 1/3 each; b = 1: both sides Q_n(A) | holds |
| §2.1 `giant_firstHit` | steps in [2ns, 2n(1−s)] | ≥ 2n(1−2s) − 2 steps, so m ≥ n(1−2s) − 1 ≥ (1−δ)n for 2s < δ | holds |
| §2.3 fringe code identity | scalings | √(2n)/√(2m) = λ^(−1/2); a_m/a_n = λ^(−1/4); offset a_n | holds |
| §2.3 `tendsto_positive` against C Thm 2.2 | σ² = 2, ρ² = 2/3 | σ/2 = 1/√2 gives C/√(2n); ((3/2)²·(1/2))^(1/4) = (9/8)^(1/4) | matches |
| §2.2 `tendsto_shifted_macroscopic` | event, n = 0 | `−a < sInf range` is D < a; scale 0 at n = 0 | holds |
| §2.4 `history_grid` | n ≥ 1, k ≤ 2n | lifetime \|v_k\|/√(2n), value a_n(1+ℓ) | consistent with `shifted 1` |
| §3.1 `count_prefix` | n = 2, k = 1; k = 0; k = 2n | (1,0),(0,1): 2+2 = 4; A₁(n); 1 | holds |
| §3.1 `count_suffix` | k = 0; k = 2n | 1; A₁(n) | holds |
| §3.2 `positive_lower_bound` | m = 0; i ≥ 1 | 1 ≥ exp(0); failure ≤ E‖Y‖⁴·(8m/9)/i⁴ | holds |
| §3.3 `conditional_drop` | n = 2, k = 1, r = 0, d = 1, q = 1 | no-drop probability 1/2; Σ(2m_j+1) = 2n−k+1 ≤ 2n since k ≥ 1; Markov 2n(r+1)/(dq) | holds |
| §3.3 `suffix_estimate` | q = ⌊η√n/2⌋, r = ⌊α√n⌋ | bound 2n·2α√n/(nδ·η√n/4) = 16α/(δη) times the constant | holds |
| §3.3 thresholds | G ≥ η, a_n·label ≥ β | C ≥ √2η√n; label ≥ (8/9)^(1/4)βn^(1/4) | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BienaymeGaltonWatsonTrees §§1.1, 2.3, 4.4 | yes, main | yes | plane trees, contour, geometric offspring gives uniform trees |
| 1.1 | PlanarMaps §§1.3, 2.1, 2.2, 2.3, 2.4, 3.2 | yes, main | yes | classes, labelled trees, closure, `IsCVSEquiv`, distances, counts |
| 1.1 | BrownianSnake §§4.1, 6.1 | yes, main | yes | absent at the branch's base (R01) |
| 1.2 | PlanarMaps §§1.3, 1.4, 3.1, 3.2, 3.5 | yes, main | yes | §3.5 gives j+1 insertions per disk of outer degree j |
| 1.3 | BrownianSnake §§3.2, 4.1, 4.2, 5.2 | yes, main | yes | `reroot` subtracts the label; `exists_cornerReroot` |
| 1.3 | BrownianSnakeExcursions §6.1 | yes, open head | yes | unique minimizing time, interior positivity |
| 1.3 | ContinuumRandomTrees §4.1 | yes, main | yes | `firstArgmin`, `measurable_firstArgmin` |
| 1.3 | SkorokhodSpace §2.2 | yes, main | yes | almost sure realization on Polish spaces |
| 2.1 | BienaymeGaltonWatsonTrees §§1.1, 2.3; PlanarMaps §2.1; BrownianSnake §4.1 | yes, main | yes | |
| 2.2 | BrownianSnake §5.2; BrownianSnakeExcursions §6.1; SkorokhodSpace §2.2 | yes | yes | D atomless with support [0,∞) |
| 2.3 | BrownianSnakeExcursions §6.3; ContinuumRandomTrees §4.1 | yes | yes | §6.3: law given D < ε converges to the rerooted code |
| 2.4 | BrownianSnake §§1.1, 1.2, 1.3, 3.1, 3.2, 4.1; SkorokhodSpace §2.2 | yes, main | yes | reconstruction homeomorphism |
| 3.1 | BienaymeGaltonWatsonTrees §§1.1, 2.3; PlanarMaps §§2.1, 3.2; BrownianSnake §4.1 | yes, main | yes | `positiveLabelCount` |
| 3.2 | BrownianSnake §§4.3, 5.2; BrownianSnakeExcursions §6.1 | yes | yes | §4.3 with p = 2 is the eighth-moment bound |

- Source locators checked against the text: C Theorem 2.2 (p. 8), Lemma 7.1 (p. 21), the specialization (p. 27); G p. 28 (the fields), Lemma 5.5 (p. 32), pp. 54–60 (appendix). All right except the page of C03.
- Library and supplier declarations opened: `IsCVSEquiv`, `RootedClass`, `PointedRootedClass`, `positiveLabelCount`, `tutte_planarMaps`, `vertexDegree`, `IsPlanar` (PlanarMaps); `reroot`, `cornerTime`, `exists_cornerReroot`, `labelScale`, `scaledContours`, `History`, `historyCode`, `PointedQuad` (BrownianSnake); `firstArgmin`, `cyclicShift` (ContinuumRandomTrees).
- Elaboration: fails at the head (R01); against main's supplier files it succeeds with `sorry` the only warning. One-tactic probe (`rfl`, `simp`, `intros; rfl`) on the 25 admitted theorems: none closes. `card_positive` is proved by `rfl` and is marked as a check in its docstring. The file has no `variable` block, so no binder is lost.
- Dependency check: `depcheck: 96 roadmaps, 410 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: 17 UNRESOLVED lines, all "BrownianSnake §x.y: no roadmap has that name", read against `a32ef7334` (R01); BrownianSnakeExcursions is read at its open head and resolves.
- Downstream use: `tendsto_positive`, 4 clauses: positive law → §1.1; scaling → BrownianSnake §4.1; snake law → BrownianSnake §3.1; rerooting at the first minimum → BrownianSnake §3.2 and ContinuumRandomTrees §4.1.
- Downstream use: `suffix_estimate`, 5 clauses: suffix atoms → §3.1 `atom`; ancestral labels → §1.1 `ancestor`; protection thresholds → §3.3; window and rounding → §3.3; constant → §3.2.
- Downstream use: `tendsto_positiveHistory` with `cvs_atRoot` (cited by the open BrownianMap roadmap, §§1.1, 2.3–2.4, 3.1, 3.3, all present), 3 clauses: histories → BrownianSnake §1.3; lift → `exists_positiveHistory`; root-tail mark → §1.1.
- Overlap check: read BrownianMap (open), BrownianSnakeExcursions (open), BrownianSnake and PlanarMaps (main); the continuous conditioning is owned by BrownianSnakeExcursions §6.3, rerooting and `PointedQuad` by BrownianSnake, `positiveLabelCount` and Schaeffer's rooted bijection by PlanarMaps §3.2, each cited; the discrete positive laws are owned here and consumed by BrownianMap; nothing has two owners.
- Filed text: none found.

Source independence: 7 passages compared with 2 sources, none shared; largest share G, 4 of 6 in-text locators; contents compared with G (§§1–9 and appendix): independent, only Layer 3 meets it, at the appendix.

Research link: The limit is Le Gall's conditional invariance principle (2006) for well-labelled trees, and §3.3 is Lemma 5.5 of Le Gall (2010), used there for geodesics in the Brownian map; rests on sources C and G as read, and on the README's consumers section.

Scope: mainstream mathematics — headline targets are Theorem 2.2 of Le Gall, Stochastic Process. Appl. 116 (2006) 539–567, and Lemma 5.5 of Le Gall, Acta Math. 205 (2010) 287–360; venues verified on the publishers' records; the sources' author is not the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The published versions' numbering was not compared with the author's versions the README cites; the README names the versions it cites.
- The description's "exact finite checks through six edges" were not reproduced; the instances in the table above go to two edges.
- BrownianSnakeExcursions was read at the head of its open pull request only.

## Source issues

- none

## For the human reviewers

- none
