# Review of ConeComplexesAndSubdivisions (pull request #4702 at d10fca8)

**Verdict:** accepted

**Summary.** Accepted: the roadmap is ready for a human's final approval. This is an incremental re-review of the 90 lines changed since `b098b63`: the new section 10.4 (canonical refinements of lattice triangulations without the intersection property) is correct as stated, its route and both Checks were recomputed, and it provides what ToroidalSemistableReduction §1.3 asks of this roadmap. One small correction (a parenthesis in Downstream consumers that open roadmaps now contradict) and two format notes remain; none blocks. One fact is left to the human reviewers, as before: an outside Lean project already proves a Knudsen–Mumford–Waterman theorem for cone complexes.

## C01 — Downstream consumers says "no roadmap states these subjects" of a family that now has open roadmaps under those names

A reader takes the six names in the first bullet of Downstream consumers (line 1499, the bullet this change edits) as proposals with no text behind them, and so has no reason to check that 10.4 fits its consumer. The bullet opens "The toroidal family, under proposed names (no roadmap states these subjects)". Open roadmap pull requests now carry ToricWeakFactorization, ToroidalEmbeddings, ToroidalSemistableReduction, WeakFactorizationOfBirationalMaps, WeightedBlowUps and NormalizedLinksAndModelFunctions, and ToroidalSemistableReduction §1.3 states exactly the need that 10.4 answers (the canonical refinement `T_c`, its projectivity over cT and its unimodularity, without the intersection property). Dropping the parenthesis, so that the bullet opens "The toroidal family:", would make it true; the bullet could also name §1.3 of ToroidalSemistableReduction as the consumer of 10.4.

## N01 — In 2.1 (line 335) `Fan.ofCone σ_a` drops the `TauCeti.Toric` namespace and the two proof arguments of the library declaration; `TauCeti.Toric.Fan.ofCone` would match the supplier contracts.

## N02 — 10.4 carries no source locator of its own. One clause would tell a reader what is cited and what is new: the per-simplex statements are Haase–Paffenholz–Piechnik–Santos, Theorem 4.11 (1)–(3) and Lemma 4.24 (as in 10.1), and the form without the intersection property is this roadmap's, by the route given.

## Previous findings

The previous review, of `b098b63`, had no finding (no R-numbered point). Its small correction and format note:

- C01 — repaired: the description now reads "Normal fans and support functions supply the combinatorial part of toric gaps in MixedHodgeModulesAndIrregularHodgeTheory and KloostermanMomentsAndPotentialAutomorphy".
- N01 — not repaired: line 335 still has `Fan.ofCone σ_a`; repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed (roadmap ↔ check) | Result |
|---|---|---|---|
| 10.4, distinct vertices of a simplex | circle of two edges; one edge in a complex with a third vertex | cells below s ↔ faces of its cone (1.1), so 2 vertex cells below each edge; both edges share a, b but each has 2 distinct vertices | holds |
| 10.4 gluing | circle of two edges, `c = 2` | each pair `a ≤ s` taken separately; edge cut at midpoint restricts to the vertex on both ends; 2 + 2 = 4 edges, 4 vertices, a circle; index 1 each | holds |
| 10.4 projectivity (interval counts) | order `a < b < w`, s = edge a–w | 6 intervals: `{a},{a,b}` → `{a}`; `{w},{b,w}` → `{w}`; `{a,b,w}` → `{a,w}`; `{b}` → ∅ with `g(0) = 0`; so `n = 2, 2, 1`, all ≥ 1 | holds |
| 10.4 Check 1 | `x_a = 0, 1, 2`, `x_a + x_b = 2` | `g(x_a) + g(x_b) + g(2)` = 0+4+4, 1+1+4, 4+0+4 = 8, 6, 8; slopes −2, +2; midpoints both at position value ½(p_a + p_b), in no common edge | holds |
| 10.4 Check 2 | `x_a = 0, 1, 2`, `x_a + x_w = 2` | `2g(x_a) + 2g(x_w) + g(2)` = 12, 8, 12 (slopes −4, +4); 10.1 alone 8, 6, 8; both break only at 1 | holds |
| 10.4 same subdivision for weights `n_J ≥ 1` and 1 | triangle, `c = 2` | positive combination of convex summands is linear on a cone iff each is (4.1): same hyperplanes `x_0, x_1, x_2, x_0+x_1, x_1+x_2 ∈ ℤ`, the four cells of 10.1 | holds |
| 10.4 vertex order | positions `p_0 < p_1 < p_2`, Kuhn cell of `2·s` | consecutive vertices differ by `v_1 − v_0`, `v_2 − v_1` once each; increments `(p_1 − p_0)/2`, `(p_2 − p_1)/2`, both > 0; injective on each cell, same listing as 10.1 | holds |
| 10.4, `T_{cc'}` | edge, `c = c' = 2` | `T_2`: vertices at 0, 1, 2 (positions p_a, mid, p_b, increasing); refining each half at its midpoint gives points 0, …, 4 = `T_4` | holds |
| Layer 10 standing hypothesis (changed to "In 10.1–10.3") | 10.4 against it | 10.4 restates X, T and the order itself and applies 10.1 only to `T_{≤s}`, the complex of the fan of faces of one cone (1.4), which has the intersection property | consistent |
| Scope sentence "10.1–10.4 … that roadmap is their case of one full-dimensional polytope" | one polytope in `ℝ^d` | a triangulation of one polytope has the intersection property, so 10.4 there is the gluing of §3.2 of the supplier | holds |

The rows for every other statement stand as in the previous review, of `b098b63`.

- Source locators checked against the text this round: 2 (Haase–Paffenholz–Piechnik–Santos, Theorem 4.11, hpps2021 lines 3047–3060; Lemma 4.24 and the definition of A-equivalence, lines 3445–3459), both as 10.1 cites them and 10.4 uses them.
- Library declarations opened this round: none; the diff touches no library name and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved this round: ToroidalSemistableReduction at its open head (§1.3 and its contract "What ConeComplexesAndSubdivisions must provide", which 10.4 meets: `T_c`, projectivity over cT, unimodularity); the supplier contract with UnimodularTriangulationsAndKnudsenMumfordWaterman (§3.1, route of §4.2) is unchanged.
- Pull request text: title and description read against the head; the previous correction is made; "canonical refinements and index reduction" covers the new section; suppliers unchanged. Nothing to correct.
- Automatic checks: all passed on a rerun (one note on `import Mathlib`, not a remark). Dependency check: `depcheck: 31 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against the merge base (the head merged main since `b098b63`).
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 215, 238, 266, 278) and nothing else; the file is unchanged since `b098b63`, so the `#check @` comparison and the one-tactic probe of the earlier reviews stand.
- Overlap check: read UnimodularTriangulationsAndKnudsenMumfordWaterman, ToricWeakFactorization, ToroidalEmbeddings, ToroidalSemistableReduction, AnalyticToricGeometry, ScatteringDiagrams, ConvexAnalysisAndDuality; shared: the canonical triangulation of one dilated simplex and its gluing over a triangulation of one polytope, owned by UnimodularTriangulationsAndKnudsenMumfordWaterman (§§3.1–3.2), the complex forms 10.1–10.4 owned here; ToroidalSemistableReduction consumes 10.4 and states no copy of it; rational-normal polyhedra owned by ScatteringDiagrams and support functions by ConvexAnalysisAndDuality, as before.

Source independence: changed passages only: 2 passages (the statement and the route of 10.4) compared with 1 source (hpps2021, Theorem 4.11 with its proof, Lemma 4.24), none shared; largest share hpps2021, 21 of about 135 source mentions; contents compared with hpps2021 in the first review: independent (the diff adds a section to Layer 10 and adds, removes and reorders no layer).

Research link: Layers 9–11 state the combinatorial theorem of Kempf–Knudsen–Mumford–Saint-Donat (1973, Chapter III) behind semistable reduction, in the complex form of Karu (2000, Conjecture 1.5 over a one-dimensional base) and Adiprasito–Liu–Temkin (2019, Step 1 of Theorem 3.3); Layers 1, 5, 6 are the complexes of Abramovich–Caporaso–Payne (2015) and Abramovich–Temkin (2019, Lemma 3.4.1). Rests on the README and those sources, read there.

## Not verifiable

- kkms1973 (Chapter III, Theorem 4.1, cited in 11.2 through Abramovich–Rojas): paywalled, recorded uncertified; checked only as cited by Abramovich–Rojas and Karu.
- The description's account of earlier review rounds ("1 independent review round and 2 red-team rounds"): no record of it is among the files of this review.

## Source issues

- none

## For the human reviewers

- UnimodularTriangulationsAndKnudsenMumfordWaterman's Scope (at its open head) reports that the outside "Resolution" Lean project proves a KMW theorem for finite complexes of rational cones, the subject of 11.1–11.2. This README does not mention it; `Suggested.lean` was not compared with it.
