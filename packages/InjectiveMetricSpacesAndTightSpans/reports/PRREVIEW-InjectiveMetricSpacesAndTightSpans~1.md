# Review of InjectiveMetricSpacesAndTightSpans (pull request #3911 at 1b83c0d)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of Layers 1–4 was re-derived, including the empty space, the one-point space, points at distance `0` and the universe bookkeeping; both sources support the text at every sampled locator; every numerical Check reproduces exactly; `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections (two about ContinuumRandomTrees, which is on main and is not acknowledged; one about the `core` key) and one format note, none blocking. Two points are left for the human reviewers.

## C01 — The reason given for leaving out "complete ℝ-trees are hyperconvex" no longer holds: a roadmap on main defines real trees on Mathlib metric spaces

A reader of Scope and ownership (line 531) is told that the statement of [Lang, Prop. 2.1] "needs an ℝ-tree predicate on Mathlib metric spaces", which reads as "nobody has one". ContinuumRandomTrees, on main, defines exactly that in its 1.1: a real tree as a predicate on a Mathlib `MetricSpace`, built on the same `TauCeti.IsGeodesicSpace` this roadmap uses (its `Suggested.lean` declares it as `IsRealTree`). The pull request's description repeats the sentence under **Boundaries**.

The smallest change is to the reason, not to the scope: say that the statement is not treated here and that the predicate it would be stated with is ContinuumRandomTrees 1.1. Stating it as a target of Layer 2 with `*Needs:* ContinuumRandomTrees §1.1` would also be consistent with the merge order (ContinuumRandomTrees is on main); that is the author's choice.

## C02 — At `δ = 0` on a metric space, the four-point predicate of 4.5 is the four-point condition of ContinuumRandomTrees 1.3, and the README does not say so

Scope and ownership names CATZeroSpaces as the only neighbouring roadmap. ContinuumRandomTrees 1.3 (on main) defines the four-point condition `d(x, y) + d(z, w) ≤ max(d(x, z) + d(y, w), d(x, w) + d(y, z))` on metric spaces; renaming the points `(x, y, z, w) ↦ (w, x, y, z)` turns it, term by term, into `IsFourPointHyperbolic 0` here. CoarseGeometryOfGroupsDictionary (on main) already describes this roadmap's predicate from its side and proves in its 3.1 the Gromov-product equivalence with `δ = 2δ'` that the Conventions here state (lines 79–81). The predicate here is the more general one (a constant, pseudometric spaces), so it is a kept variant and not a duplicate, but a reader cannot tell that from this README.

One clause in Scope and ownership would do: that `IsFourPointHyperbolic 0` on a metric space is the four-point condition of ContinuumRandomTrees 1.3, that the Gromov-product form with its constant is CoarseGeometryOfGroupsDictionary 3.1, and that neither roadmap supplies this one.

## C03 — `metadata.toml` has no `core = true`

The file holds only `topic = "math.MG"`. The roadmap is metric geometry, one of the core areas, and its neighbours with the same topic (CATZeroSpaces, GromovHausdorffProkhorov) carry the key; without it, workers that choose among core roadmaps pass this one over. Add the line `core = true` after the topic.

## N01 — The `*Needs:*` line of 3.1 omits the Mathlib names its route uses for the map into `ℓ^∞(Y, ℝ)`

The contractibility step of 3.1 uses "the isometry `k` of 2.3", whose construction needs `memℓp_infty`, `lp.norm_eq_ciSup` and `BoundedContinuousFunction.norm_eq_iSup_norm`; 2.3 lists them and 3.1 does not. Either list them in 3.1 as well or make the construction of `k` a short item that both cite.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 extremal below admissible | `{v,w}`, `d=1`, `s=(1,1)`; empty `X` | minimal elements below `(1,1)`: `(t,1−t)`, `t∈[0,1]`; empty: `f=s`. Chain infimum admissible: `d ≤ g x+g y < h x+h y+2ε` | holds; PMG Obs. 3.9 p. 32 | none |
| 1.2 characterisation | `(1,1)` on `{v,w}`; `(½,½,½)` and `(1−x,1+x,1+x)` on the equilateral triple | `1+1=2 > 1+ε`; `½+½=1`; `f b+f q ≥ 2 > 1`. Three-point "two equalities" rule re-derived incl. `f a=0`, `d(a,b)=0` | holds both directions; PMG 3.10, 3.11(b)(c) pp. 33–34; Lang (3.1) p. 10 | none |
| 2.1 hyperconvex ⇒ injective | `t=∅`; `b` at distance `0` from `t`; `ℓ^∞` and Euclidean plane, centres `(0,0),(2,0),(1,2)`, radii `1,1,3/2` | `S=∅` gives a point; `ℓ^∞` distances `2,2,2 ≤ 2,5/2,5/2`, common point `(1,½)` at `1,1,3/2`; Euclidean: only `(1,0)`, at `2 > 3/2` | holds; PMG 3.14 (c)⇒(a) pp. 35–36; Lang p. 7 | none |
| 2.2 equivalences | empty `Y`; one point; `{v,w}`; universes `u`, `max u v` | empty: none of (1)–(3); one point: all; `(½,½) ≠ (0,1),(1,0)`, balls `B[v,½],B[w,½]` disjoint. `s c ≤ r + d(c,c) = r` | holds; PMG Thm 3.14 pp. 35–36 | none |
| 2.3 absolute retracts | two points at distance `0`; `{0,1} ⊆ [0,1]`; empty `Y` | no left inverse through one point; no continuous surjection `[0,1] → {0,1}`; empty `Y`: `ρ : PUnit → Y` impossible | holds; Lang Prop. 2.2 p. 7 | none |
| 3.1 complete, geodesic, contractible | `ℚ`; circle, three balls radius `π/3`; `dist x y = 0` | arcs `[−π/3,π/3],[π/3,π],[π,5π/3]` no common point, distances `2π/3 ≤ 2π/3`; `ℓ=0`: all distances `0 = |s−t|·0`; sum `sℓ+(t−s)ℓ+(1−t)ℓ=ℓ` | holds; PMG semisol. 3.3 p. 78; Lang pp. 5–7 | N01 |
| 3.2 fixed point | swap of two points at distance `0`; `x ↦ x+1` on `ℝ`; `D=0` | swap: no fixed point (metric needed); translation: none (bounded needed); `Z ∩ B[s y,R]` invariant since `d(s z,s y) ≤ d(z,y) ≤ R`; `diam Y' ≤ R` | holds; PMG Ex. 3.7, semisol. p. 79 | none |
| 4.1 tight span and metric | equilateral triple (step `1/8`); `K₂,₂`; empty `X` | 13 grid points `(t,1−t,1−t)`+permutations; across legs `x+y`; `K₂,₂`: 41 points at step `1/4`; empty: `⨆ = 0 = dist`; `|f p − 0| = f p` | holds; PMG ➊ p. 37; Lang (3.2) p. 10 | none |
| 4.2 Isbell | four points `5,7,6,6,9,5`; `f = ē p`; empty `X` | pair sums `10,16,12`; sides `2,3`; whiskers `1,2,1,2`; `d₁₃ = 1+5+1`, `d₂₄ = 2+5+2`; chain `σ f + s p > f p − ε` rechecked | holds; PMG Prop. 3.23, Lemma 3.24 pp. 38–39 | none |
| 4.3 envelope, rigidity | empty `X`; one point; `(±1,0),(0,±1)` in `(ℝ²,ℓ^∞)` | `ℓ^∞` distances `2,2,1,1,1,1` = `K₂,₂`; `ē p = (0,2,1,1)` gives `(a,b)=(0,−1)`: rhombus proper; `g x ≤ f x` so `g=f` | holds; Lang Thm 3.3(1)(2) pp. 12–13; PMG Thm 3.27 pp. 39–40 | none |
| 4.4 uniqueness | two points at distance `1`; pseudometric `X` with `d(x,x')=0`; `E` in another universe | `ē x = ē x'` and `e x = e x'` (both targets metric); `J∘I = id`; range of `I` hyperconvex ⊇ `range e`, so `= E`; reflection excluded | holds; Lang Thm 3.3(3) p. 13; PMG 3.27, Ex. 3.28 pp. 40, 81 | none |
| 4.5 hyperbolicity | empty `X`, `δ=−1`; `16/12/10` space (step `½`); tree `3,6,7,5,6,3`; rhombus | `0 ≤ −1` fails; 71 points, constant `4 = 16−12`; tree: 19 points, constant `0`; rhombus: constant `2 = 4−2`; geodesic step `f v < δ+ε` | holds; Lang Prop. 1.3 p. 4, proof pp. 31–32 | C02 |
| Conventions, hyperbolicity normalisation | Lang (1.3); PMG p. 39; Gromov product | Lang `+δ`; PMG `+2δ` (half of ours); Gromov `δ'` ↔ four-point `2δ'` | agrees with CoarseGeometryOfGroupsDictionary Conventions | none |
| Scope, ℝ-tree sentence | ContinuumRandomTrees 1.1, 1.3 on main | real-tree predicate on `MetricSpace` exists there; its four-point condition equals `IsFourPointHyperbolic 0` after renaming points | reason out of date | C01, C02 |

- Source locators checked against the text: 20 of [PMG] (Lecture 3 pp. 31–41, semisolutions pp. 78–81) and 19 of [Lang] (pp. 4–14, 31–32); all hold.
- Library declarations opened at the pins: 27 Mathlib (among them `LipschitzOnWith.extend_lp_infty`, `zorn_le_nonempty₀`, `Minimal`, `UniformFun.edist_def`, `UniformFun.edist_le`, `EMetricSpace.toMetricSpace`, `contractible_iff_id_nullhomotopic`, `Metric.gromovProduct`) and 6 Tau Ceti (`TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment` with `dist_source_apply`, `dist_apply_target`; `TauCeti.kuratowskiEmbedding`, `TauCeti.isometry_kuratowskiEmbedding`); all exist in the files the README names. Neither library has hyperconvexity, injective metric spaces or a tight span.
- Cross-roadmap citations resolved: the `*Needs:*` lines cite no other roadmap, so the table `| section | cites | found | states what is used? | note |` has no row. Prose mentions resolved: CATZeroSpaces (main), ContinuumRandomTrees 1.1 and 1.3 (main), CoarseGeometryOfGroupsDictionary Conventions and 3.1 (main), DiversitiesAndTheirTightSpans (open; cites this roadmap).
- Automatic checks: all passed. The dependency check reported 115 roadmaps, 520 edges, 0 problems, no UPWARD or CYCLE line. The section check is unavailable in this checkout. Nothing changes outside the folder.
- Elaboration: `Suggested.lean` elaborates; 14 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. The 25 elaborated signatures were compared with the README statements (universes `u`, `max u v` as stated; no binder lost). One-tactic probe (`rfl`, `simp`, `infer_instance`, `exact?`) on all 14 theorems: none closes.
- Filed text: none found.

Downstream use: `tfae_hyperconvex`, 4 clauses: pseudometric `Y` → Mathlib; hyperconvex → Conventions/2.1 definition; injective at universe `max u v` → Conventions; extremal functions are distance functions → 1.1, 1.2.

Downstream use: `IsInjectiveEnvelope.existsUnique_isometryEquiv`, 4 clauses: tight span and `embed` → 4.1; envelope → 4.3; metric `E` in any universe → 2.1 at every universe; unique `≃ᵢ` over `X` → 4.3 rigidity.

Downstream use: `isFourPointHyperbolic_tightSpan`, 4 clauses: four-point predicate → Conventions/4.5; `δ ≥ 0` → Check of 4.5; nonempty geodesic `X` → Tau Ceti `TauCeti.IsGeodesicSpace`; distance to `embed x` → 4.1.

Overlap check: read DiversitiesAndTheirTightSpans, CATZeroSpaces, CoarseGeometryOfGroupsDictionary, GromovHausdorffProkhorov, ContinuumRandomTrees; the real-tree predicate and the four-point condition at `δ = 0` on metric spaces are owned by ContinuumRandomTrees (1.1, 1.3); the Gromov-product form of hyperbolicity by CoarseGeometryOfGroupsDictionary (3.1); the four-point condition with a constant on pseudometric spaces, hyperconvexity and the metric tight span by this roadmap; diversities by DiversitiesAndTheirTightSpans. Nothing is owned twice (C01, C02 ask for the acknowledgement).

Source independence: 14 passages compared with 2 sources, none shared (the inequality chains of 1.2, 4.2 and 4.5 use the sources' letters, which the mathematics forces); largest share PMG, 20 of 39 locators; contents compared with PMG Lecture 3 (sections A–F): independent (PMG A's exercises are Layer 3, placed after Layers 1–2 because 3.1 needs 2.1; PMG D and E and Lang Prop. 1.3 are merged in Layer 4).

Research link: Lang (J. Topol. Anal., 2013) proves 4.5 as his Prop. 1.3 and uses it with the envelope of 4.3–4.4 to make hyperbolic groups act on their injective hulls (his Theorem 1.4); Layers 2 and 4 are Aronszajn–Panitchpakdi (1956) and Isbell (1964). Rests on Lang's text, §1.

Scope: mainstream mathematics — metric geometry. Lang, J. Topol. Anal. 5 (2013) (venue read in Petrunin's bibliography); Petrunin, SpringerBriefs in Mathematics, Springer 2023 (arXiv journal reference); Aronszajn–Panitchpakdi, Pacific J. Math. 6 (1956) and Isbell, Comment. Math. Helv. 39 (1964), as cited there. No source is the author's own.

## Filed text

Filed text: none found.

## Not verifiable

- The README's account of the outside formalizations (the formal-papers repositories and atlas-lean, Scope lines 542–614): one file was opened (`PaperLib/Topology/MetricSpace/IsbellHull.lean`, whose declarations and definition of extremal functions are as described); the other files, the commits and the "does not prove" claims were not checked.
- Aronszajn–Panitchpakdi (1956) and Isbell (1964) were not read; the README cites them through [PMG] and [Lang] only, and no locator into them is given.
- The published pagination of Lang's article was not compared with arXiv v2; the README cites the arXiv version's pages, which were the ones checked.
- The section check could not be run: it is unavailable in this checkout.

## Source issues

- **Misprint** in PMG at semisolution 3.21(b), printed page 80: the source says the extremal functions on the equilateral triple take the values `1 ± x`; it should be `½ ± x`, so that two of the pair sums are `1`; affects nothing.
- **Misprint** in PMG at semisolution 3.6(a), printed page 79: the source says the truncated metric is the maximum of the distance and `2R`; it should be the minimum; affects nothing.

## For the human reviewers

- Licence: the README (Scope, lines 604–614) describes `facebookresearch/atlas-lean`, whose licence file it says restricts machine-learning use. Nothing is taken from it; the description itself is the only use.
- Licence: `Suggested.lean` states results that `google-deepmind/formal-papers` proves under other names and in other shapes (`Metric.IsHyperconvex`, `Metric.IsbellHull`). In the one file opened the names and definitions differ from ours; the others were not opened.
