# Review of BrownianSnakeExcursions (pull request #7912 at 94cffe8)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason only: the branch was cut before BrownianSnake reached main, so at this head `Suggested.lean` imports a module the tree does not contain and every `*Needs:*` citation of BrownianSnake resolves to nothing. Merging main repairs both; on a copy with main merged the file builds and the section and dependency checks are clean. The mathematics was recomputed section by section (normalisations, hitting mass, Bessel dimensions, Green densities, the constant 2/21) and every readable locator was checked against its source, with no defect found. There are no small corrections and two format notes; nothing is left for a human to decide.

## R01 (P2) — At this head `Suggested.lean` imports a module that is not in the branch, so the file does not build and the BrownianSnake citations cannot be resolved

A reader who checks out this head cannot elaborate a single statement: line 4 of `TauCetiRoadmap/BrownianSnakeExcursions/Suggested.lean` is `import TauCetiRoadmap.BrownianSnake.Suggested`, and the branch's tree has no `TauCetiRoadmap/BrownianSnake/` folder (its merge base with main is `a32ef7334`, which predates the commit `ff58ad07f` that added BrownianSnake to main). The build stops with "bad import", and for the same reason each of the 22 `*Needs:*` citations of BrownianSnake (§§1.1, 1.3, 2.3–2.5, 3.1–3.2, 5.4, in the Needs lines of 1.1, 1.2, 2.1, 2.2, 3.2, 4.3, 5.3, 6.1 and 6.3) names a roadmap the tree does not have, so the sections cannot be scheduled.

Nothing in the folder itself is wrong. On a copy of the branch with main (`6396935`) merged in, `lake build TauCetiRoadmap.BrownianSnakeExcursions.Suggested` completes with `sorry` as the only warning of the file (47 admitted theorems, as the description says), the section check reports 0 lines, and the dependency check reports 0 problems. The two `lake-manifest.json` files are identical, so no pin moves.

The smallest change is to merge main into the branch and push. The description's Checks paragraph ("The base alone lacks the imported prototype") then describes an earlier state and should say that BrownianSnake is on main.

## N01 — The README writes its mathematics in TeX delimiters

Inline `$…$` and display `$$…$$` are used throughout (from line 6 on, about 600 formulas). The house style is Unicode with ASCII in code spans, and an indented code block for a display; the content repository's rendering and its text checks expect that.

## N02 — `realize` and `truncateRun` pick their value with `Exists.choose`

Both definitions (lines 113 and 460 of `Suggested.lean`) choose a run from an existence statement. The chosen object is unique in each case (a Moore path is determined by its length and values; a continuous run by its values at the nonnegative rationals), so nothing is ambiguous, but an implementer cannot unfold either definition. `realize` could be built directly from the length and sample functions under a continuity hypothesis, and `truncateRun` through the unique continuous extension from a dense set.

## Verified sound

Scope: mainstream mathematics — Le Gall, Birkhäuser 1999; Duquesne–Le Gall, Astérisque 281 (2002); Le Gall, Ann. Probab. 41 (2013); Le Gall–Weill, Ann. IHP Probab. Stat. 42 (2006); Le Gall, Invent. Math. 169 (2007); Le Gall–Paulin, GAFA 18 (2008); Abraham–Le Gall, JEMS 20 (2018); Le Gall, EJP 27 (2022). Venues verified in Crossref records and U13's running heads.

Step 0 evidence. Field: probability (path-valued Markov processes, excursion theory). Published mathematics: each headline is stated in a refereed source read at its locator (table below). Personal mathematics: every cited work is by Le Gall with Duquesne, Weill, Paulin or Abraham; none is by the pull request's author. Importance and fit: the oscillation lemma, crossing estimate and occupation moments are inputs of Le Gall's uniqueness proof for the Brownian map (U13, Appendix), and the conditioning theorem is Le Gall–Weill; the lowest rung is the BrownianSnake roadmap on main and Tau Ceti's Wiener measure, Moore paths and Poisson random measures at the pin.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 coherent runs, duration | constant run of length one; trivial run | `sSup` of unbounded set in ℝ≥0 is 0; of empty set 0; README says both | agrees with Lean `duration` | none |
| 1.2 restart family `IsRestartLaw` | w(u)=u∧2, min 1, lifetime 3 | tip mean w(1)=1, variance 3−1=2; old endpoint would give mean 2 | Check true; growth rule fixes finite marginals recursively | none |
| 2.1 duration disintegration | tail of σ; Laplace exponent; index-two conversion | ∫_a^∞ da/(2√(2π)a^{3/2})=1/√(2πa); ∫(1−e^{−λσ})=√(λ/2); n=2^{−1/2}(ω/√2)_* n₂ | matches LG99 and U13 p. 2951 normalisation 1/(2h) | none |
| 2.2 symmetries, prefix density | F=1; t=0; dilation by a | 2√(2π)∫q_t q_{1−t}=1; max density 2e^{−1/2}/(1−t); image mass √a/(2h) | true; SPLP §5.3 constant 1/(2√π)·1/√2 agrees | none |
| 2.3 restart in an excursion | T=0 on infinite mass | restriction to {0<T<σ} reduces to bands σ>b, b↓0 | matches LG99 IV.4 after Thm 6 | none |
| 3.1 Poisson grafts | \|w\|=a Laplace transform; \|w\|=0 | exp(−2a√(λ/2))=exp(−a√(2λ)); zero intensity, no branches | matches LG99 Lemma V.5, LG14 Lemma 3 | none |
| 3.2 Lebesgue-marked time | lifetime in (b,c) | ∫_0^∞ q_s(a)ds=1, so mass c−b | true | none |
| 4.1 hitting mass | r=1; doubling; both-sides variant | u=3/(2x²): u″=9/x⁴=4u²; 3/2; ÷4; exp(−4∫u) gives u″=8u² | matches LG14 (1), U13 (62) | none |
| 4.2 path at first hit | h=x^{−2}; potential of BES(7); return from 2r | ½h″=3h/x², drift −2/x, dimension −3; G(x,r)=(2/5)r·min(1,(r/x)⁵); 2^{−5} | matches LG14 Lemma 4, DLG02 (4.28), U13 p. 2951 | none |
| 4.3 oscillation (headline) | graft rates | 2·3/(2(2h)²)=3/(4h²); 2·3/(2(√ε/2)²)=12/ε; E T_u=u²/7 gives O(√ε) | statement equals U13 Lemma 2.2 with [S_{r−ε},S_r] | none |
| 5.1 exit mass, special Markov (headline) | one-mark mean; K_h | ∫da P(τ<a<τ+η)/η=1; time in (h,2h) mean h, per piece 2h², so N[K_h]=1/(2h) | matches Abraham–Le Gall (8), Prop. 13 | none |
| 5.2 exit exponent | q→∞; coefficient √(8/3); semigroup; hit of c | 3/(2d²); 3/(8d²); flow of u″=4u²; u_{x−b}(3/(2(b−c)²))=3/(2(x−c)²) | matches Abraham–Le Gall (9)–(10) | none |
| 5.3 subtree crossings (headline) | grid y∈[b+h/2,b+3h/4], h≤ε<2h; generic interval (l,r) | y−h/4≥b+ε/8, y≤b+ε; Chernoff exp(−cη/(2h²)); graft inside [l,r] with margin on [l,v] | Le Gall 2007 Lemmas 2.4, 5.3; extension to all (l,r) derived | none |
| 6.1 minima | endpoints 0,1; same vertex twice; α=2^{−2n/5} | Z negative at once near 0; second visit is one-sided minimum of e; 2ⁿ·α³=2^{−n/5} summable | matches Le Gall–Paulin Lemmas 3.1–3.2 | none |
| 6.2 occupation moments | Green density; G1; band scaling | jump −7c=−2, c=2/7; G1=x²/5; (2ε)^{4p−2}m_p; exponent 4k−2k/p | consistent with Le Gall 2022 Prop. 9 at ε=1 | none |
| 6.3 conditioning (headline) | forest integral; F=1 | (2/7)·z·1/(3z)=2/21; E J_ε=P(D<ε) by rerooting, mean (2/21)ε⁴ at every duration | matches Le Gall–Weill Thms 1.1–1.2 | none |
| `Suggested.lean` at this head (R01) | head; copy with main merged | head: bad import; merged: builds, 47 `sorry`, no other warning of the file | finding R01 | merge main |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | BrownianSnake §1.1 | yes (main) | yes | stopped-path metric, Polish, Borel instance |
| 1.2 | BrownianSnake §2.4 | yes | yes | erase and grow at fixed lifetime |
| 1.2 | StochasticCalculus §§6.1–6.2 | yes | yes | `brownian_strongMarkov`, reflection |
| 2.1 | BrownianSnake §§1.3, 2.4–2.5, 3.1 | yes | yes | histories, `historyCode`, `IsSnakeLaw`, unique history law |
| 2.1 | ContinuumRandomTrees §§4.3, 5.5 | yes | yes | normalized excursion, Vervaat |
| 2.1 | SpectrallyPositiveLevyProcesses §§1.4, 4.1–4.3, 5.1–5.2, 5.4, 6.3 | yes | yes | excursion measure, lifetime disintegration, shape |
| 2.1 | StochasticCalculus §6.2 | yes | yes | interval exits |
| 2.2 | BrownianSnake §§2.4–2.5, 3.2 | yes | yes | locality of the past, reversal |
| 2.2 | ContinuumRandomTrees §4.3 | yes | yes | `hittingDensity` |
| 2.2 | SpectrallyPositiveLevyProcesses §5.3 | yes | yes | prefix density, p₁(0)=1/(2√π) at α=2 |
| 2.3 | SpectrallyPositiveLevyProcesses §4.4 | yes | yes | Markov property under n |
| 3.1 | SpectrallyPositiveLevyProcesses §§3.1, 4.1–4.2 | yes | yes | infimum, Itô's excursion theorem |
| 3.1 | StochasticCalculus §6.2 | yes | yes | reflection |
| 3.2 | BrownianSnake §2.3 | yes | yes | branch increments |
| 3.2 | ContinuumRandomTrees §4.3 | yes | yes | excursion densities |
| 4.1 | StochasticCalculus §§5.1, 6.1–6.2 | yes | yes | Itô on an open domain stopped before its boundary |
| 4.2 | StochasticCalculus §§5.1, 5.4, 6.1–6.2, 6.5, 7.3–7.4, 9.2, 9.4 | yes | yes | §9.4 radial Bessel, integer d≥2, positive start; §6.5 uniform exit law from balls |
| 4.3 | BrownianSnake §§3.1–3.2 | yes | yes | `reverseCode`, `IsSnakeLaw.map_reverseCode` |
| 5.1 | SpatialPointProcessFoundations §5.2 | yes | yes | Laplace functional without finiteness assumption |
| 5.1 | StochasticCalculus §§5.1, 6.1–6.2 | yes | yes | |
| 5.3 | BrownianSnake §§2.4, 3.2, 5.4 | yes | yes | `ancestralValue`, `reroot`, `IsSnakeLaw.map_reroot` |
| 5.3 | ContinuumRandomTrees §§2.1–2.2, 4.1 | yes | yes | re-rooting in §2.2, `firstArgmin` |
| 6.1 | BrownianSnake §§2.3–2.4, 3.1–3.2, 5.4 | yes | yes | distinct minima on separated compacts |
| 6.1 | ContinuumRandomTrees §§2.1–2.2, 4.1–4.3 | yes | yes | |
| 6.1 | StochasticCalculus §§5.1, 5.4, 6.1–6.2, 7.3–7.4, 9.4 | yes | yes | |
| 6.2 | SpatialPointProcessFoundations §§5.2–5.3, 6.1 | yes | yes | Mecke, factorial moments, restriction |
| 6.2 | StochasticCalculus §§5.1, 6.1–6.2 | yes | yes | |
| 6.3 | BrownianSnake §§3.2, 5.4 | yes | yes | |
| 6.3 | ContinuumRandomTrees §4.1 | yes | yes | |
| 6.3 | SpatialPointProcessFoundations §§5.2–5.3, 6.1 | yes | yes | |

Dependency check output (run on the head's README): `depcheck: 98 roadmaps, 418 edges, 0 problem(s)`.
Section check output on the copy with main merged: `sections: 0 finding(s)`; at the head it prints 22 `UNRESOLVED: … BrownianSnake §x: no roadmap has that name` lines (R01).

- Source locators checked against the text: 24 (LG99 IV.1, IV.4, Prop. IV.2, Prop. IV.5, Thm IV.6, Lemma V.5; DLG02 Thm 4.6.2, (4.28); LG14 (1), Lemmas 3–4, Thm 5; U13 Lemma 2.2, Lemma 5.1, (62), pp. 2950–2959; Abraham–Le Gall (8), Prop. 13, (9)–(10); Le Gall 2007 Lemmas 2.4, 5.3; Le Gall–Paulin Lemmas 3.1–3.2, §4; Le Gall 2022 Prop. 9; Le Gall–Weill Thms 1.1–1.2, Lemmas 3.5–3.6).
- Library declarations opened at the Tau Ceti pin `f98bd9c`: `MoorePath` (`Topology/PathSpace/Moore.lean`), `wienerMeasure` (`Probability/BrownianMotion/WienerMeasure.lean`), `IsPoissonRandomMeasure` (printed: it requires `Measurable N`, finite-mass independence and the infinite clause), `IsPoissonRandomMeasure.exists_isMarkovKernel_marking` (`Marking.lean`), `IsKolmogorovProcess.exists_continuous_modification` (`Chentsov.lean`), `ENNReal.expNeg`.
- Cross-roadmap citations resolved: 30 rows above, all on main; no library near-match for any of the 47 targets.
- Elaboration: on the copy with main merged, 47 `sorry` warnings and no other; the file has no `variable` block, so every binder is in its declaration's own signature; the Borel structure on `Run` resolves to `ContinuousMap.measurableSpace` with `instBorelSpaceContinuousMap`.
- One-tactic probe: each of the 47 admitted theorems was tried with `rfl`, `simp`, `infer_instance`, `trivial`; none closes. No padding.
- Downstream use: U13 Lemma 2.2 (`hit_oscillation`, `code_oscillation`), 5 clauses: unit law → §2.1 `UnitLaw`; first hits → §4.1 `hit`; strip r∈[μ,A], ε<μ/2 → §4.3; time cutoff 1−κ → §2.2; reversed code → BrownianSnake §3.2.
- Downstream use: conditioned limit (`minDepth_asymptotic`, `tendsto_conditioned_snake`), 4 clauses: normalized law → BrownianSnake §3.1 `IsSnakeLaw`; depth D → §6.1 `minDepth`; constant 2/21 → §6.3; rerooted limit → BrownianSnake §3.2 `reroot` with ContinuumRandomTrees §4.1 `firstArgmin`.
- Downstream use: subtree crossing (`crossing_mass_subtrees`), 4 clauses: subtree intervals → `SubtreeCrossings`; ancestral labels → BrownianSnake §2.4 `ancestralValue`; exit masses → §§5.1–5.2; minimum-rooted code → BrownianSnake §§3.2, 5.4.

Overlap check: read BrownianSnake (main), PositiveSelfSimilarMarkovProcesses (main), GrowthFragmentations (main), BrownianMap (open) and PositiveLabelledTrees (open); nothing shared. BrownianSnake's scope leaves the σ-finite excursion law, exit measures, the special Markov property, positive conditioning and uniqueness of the minimizing time outside itself; the two open roadmaps cite this one by section; StochasticCalculus §9.4 owns radial Bessel processes from a positive start and this roadmap takes only the start at zero.

Source independence: 14 passages compared with 9 sources, none shared beyond formulas the mathematics forces; largest share LG99 and U13, 4 each of 20 locators; contents compared with LG99: independent (its chapters IV–V cover part of Layers 1–3 and 5 in another order and scope; Layers 4 and 6 are not in it). Le Gall 1995 could not be read.

Research link: Layers 4–6 state the snake estimates that Le Gall 2013 (uniqueness of the Brownian map) and Le Gall 2007 use, and the conditioning theorem of Le Gall–Weill 2006; the README's consumers section and the open BrownianMap and PositiveLabelledTrees roadmaps cite them. Rests on the sources read.

## Filed text

Filed text: none found.

## Not verifiable

- Le Gall (1995), Proposition 2.3, Lemmas 2.5–2.7 and Corollary 2.8, cited in 5.1 as a comparison: the article is behind the publisher's paywall (Crossref gives Probab. Theory Related Fields 102, 393–432). The statement of 5.1 itself was checked in Abraham–Le Gall, Proposition 13, which attributes it to that article's Theorem 2.4.
- Elaboration at the head itself: impossible for the reason of R01; every Lean check above is on the copy with main merged.

Automatic checks set aside as false positives: the check on the form of imports, for the line importing the BrownianSnake roadmap module (BrownianSnake's own file on main imports the ContinuumRandomTrees and PlanarMaps modules the same way, and the merged tree builds).

## Source issues

- none

## For the human reviewers

- none
