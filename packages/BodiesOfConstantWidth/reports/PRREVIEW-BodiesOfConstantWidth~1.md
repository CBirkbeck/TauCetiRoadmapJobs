# Review of BodiesOfConstantWidth (pull request #3360 at a5ef653)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the route of the Blaschke–Lebesgue theorem (2.3) runs through four results that no layer, supplier or pinned declaration provides, one of which the scope paragraph lists as not treated, and through general Reuleaux polygons, which the roadmap does not define. Every other statement survived the degenerate-case pass, and the Hynd locators agree with the text. There is one small correction (Jung's theorem already has an owner on main) and one format note; one licence question is left for a human.

## R01 (P2) — The route of 2.3 uses the area formula, the approximation by Reuleaux polygons and the reduction of the number of arcs, none of which is a target, and the scope paragraph excludes the second

An implementer of 2.3 has no intermediate statement to prove: everything between Layer 1 and the final inequality is a citation of Hynd, and a citation is not a supplier. Step 1 of the route (README lines 384–389) needs that the planar support function is `C¹` with Lipschitz derivative and that the area is `(1/2) ∫ (h² − h′²)`; the README itself says of the Green's-theorem step that "an implementer has to supply that step". Step 2 (lines 390–392) needs the uniform approximation of `h` and `h′` by those of Reuleaux polygons, while the scope paragraph (lines 436–437) lists "the approximation of plane constant-width sets by Reuleaux polygons as a statement of its own" under Not treated. Step 3 (lines 393–395) is about arbitrary Reuleaux polygons with `N` arcs, but the roadmap defines only the regular ones (`reuleauxPolygon`), so the object the induction runs over does not exist here. In the source the approximation (Hynd2024 lines 552–555) is itself proved from a converse characterization of support functions (Proposition 2.7, line 272) and from injectivity of the boundary parametrization (Proposition 2.14 (iv), line 421), neither of which the route names.

The smallest change keeps 2.3 and its route and adds the inputs to Layer 2 as targets with their hypotheses and the locators already in the References: a definition of a Reuleaux polygon of width `w` (finitely many arcs of radius `w`, constant width); the regularity of the planar support function and the area formula for a nonempty compact convex plane set of constant width (Hynd, Propositions 2.5 and 2.17, Remark 2.18); the approximation (Proposition 3.1, with what its proof uses), removed from Not treated; and the statement that the Reuleaux triangle has the least area among Reuleaux polygons of the same width (Lemmas 3.2–3.3 and pp. 19–21). The `*Needs:*` line of 2.3 then names these instead of "Hynd, §§2–3". A route whose inputs are all owned (Harrell's variational proof is already in the References) would serve equally.

## C01 — Jung's theorem, which the Examples of Layer 1 use and the scope paragraph lists as not treated, is a target of TopologicalDataAnalysis on main

A reader of the scope paragraph (line 439) and of the closing sentence of "Prior formalization" (lines 470–471) is sent to an outside repository for Jung's theorem, although TopologicalDataAnalysis §6.1 on main states it as a target: a finite set of diameter `δ` in a `d`-dimensional Euclidean space lies in a ball of radius `δ √(d/(2(d+1)))` (its README, lines 897–902). The Example (lines 288–289) needs it for a compact convex `K`, which is more than the finite case. Say in the scope paragraph that Jung's theorem for finite sets is TopologicalDataAnalysis §6.1, and that the Example needs its extension to compact sets (by the finite intersection property of the balls of radius `w √(n/(2(n+1)))` about the points of `K`).

## N01 — 1.3, 1.4 and 1.5 carry "(Proved here.)" and no reference

The four characterizations, the completion theorem and the concentric in- and circumball are classical; a reader cannot tell this from the text or compare the statements with the literature. Hynd's bibliography lists two standard places (Chakerian and Groemer's survey; Martini, Montejano and Oliveros's book); I did not open either, so this is an offer, not a required locator.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `HasConstantWidth`, support function, width | `K = ∅`; zero space; disc radius `w/2`; a point | `h_∅ = toReal ⊥ = 0`; empty sphere gives every `w`; disc: `⟪c,u⟫ + w/2 + (−⟪c,u⟫ + w/2) = w`; point: `0` | agrees with MeanWidthAndCauchyFormulas §§1.1–1.2 (definitions identical on main; Barbier's hypothesis there unfolds to this predicate) | none |
| 1.1 double normals | `w = 0`; zero space; non-convex `K`; square `[0,1]²` | `⟪x−y,u⟫ = w ≤ ‖x−y‖ ≤ diam K = w`, Cauchy–Schwarz equality gives `x−y = wu`; square: `(1,1)−(0,0)` not a multiple of `(0,1)` | holds; convexity not needed, as stated | none |
| 1.1 Lipschitz bound | `u = v`; disc; Reuleaux triangle on one vertex arc | sum of two expansions: `‖x−y‖² ≤ w⟪x−y,u−v⟫`; `u=v` gives `x=y`; disc `(w/2)‖u−v‖`; triangle `w‖u−v‖` (sharp) | holds; Hynd2024 line 423–424 is the weaker `≤ |θ₁−θ₂|` | none |
| 1.2 strict convexity | zero space; `w = 0` point in `ℝ²`; circle | zero space: `K = E`, interior `= E`; point: width `0`, interior empty; circle: widths `w`, no interior | holds; `w > 0` and convexity both needed | none |
| 1.3 TFAE | `w < 0`; `w = 0`; point; dimension 1; circle; zero space; triangle side 1 | `w<0`: (a) widths `≥0`, (b) ball empty, (c) intersection empty, (d) `diam ≥ 0`: all false. Point: all four iff `w=0`. Circle: (a),(b) true, (c) gives the disc. Triangle: diam `1`, min width `√3/2` | holds; (c)⇒(a) route rechecked step by step (cone closed, `λ ≥ 1`, `‖y−p‖² ≤ w²`) | none |
| 1.4 completion | `A = ∅`; `w = 0`; zero space; a line; `w < 0` | `A=∅`: one point lies in the family, `M ≠ ∅`; `w<0`: hypothesis `diam A ≤ w` false; line: `diam = 0`, not bounded; segment has two completions | holds | none |
| 1.5 concentric balls | `r < 0`; point `K`; Reuleaux triangle; square; zero space | triangle: `ρ = w/√3`, `ρ²+w²+2ρw cos(5π/6) = ρ²`, at `π`: `(w−ρ)²`, so `R + r = w`; square: `√2 + 1` vs widths `[2, 2√2]`; zero space `w=−1`: `0 > −1` fails | holds; `Nontrivial` needed and present in Lean | none |
| 2.1 definitions and constant width | `n = 1, 3, 4`; `w = 0`; `w < 0` | longest diagonal `2ρ sin(πm/n) = 2ρ cos(π/(2n)) = w`; `n=3`: `ρ = w/√3`; `n=4`, `w=1`: `ρ² = 1−√2/2`, widths `2−2ρ = 0.9176` and `√(4−2√2) = 1.0824`; `n=1`: `ρ = w/0 = 0`, width `2w` | holds; arcs `±I_k` of length `π/n` tile the circle (`−I_k` is `I_{k+m}` shifted by `π/n`) | none |
| 2.2 area | `n = 3, 5, 7, 9`; `w = 0`; `w < 0` | polygon `nρ² sin(π/n)cos(π/n)` plus segments `(w²/2)(π − n sin(π/n))` equals `(w²/2)(π − n tan(π/(2n)))`; `n tan(π/(2n))`: `1.7321, 1.6246, 1.5977, 1.5869`; Hynd's value `π/2 − (N/2)(1−cos)/sin` is the same | holds | none |
| 2.3 Blaschke–Lebesgue | `w = 0`; `w < 0`; disc; regular pentagon; frontier of the triangle | `w=0`: `0 ≤ 0`; `w<0` impossible in `ℂ`; disc `π/4 = 0.7854 ≥ 0.7048`; pentagon `0.7585 ≥ 0.7048`; frontier: area `0`, so convexity needed | statement true; route inputs unowned | R01 |
| Layer 1 Example (Jung) | `n = 1` | `R ≤ w/2`, `r ≥ w/2`: the segment | true; owner on main not cited | C01 |
| Layer 2 Example (upper bound) | disc | `diam K = w`, isodiametric gives `π w²/4`; equality case needs closed, bounded, nonempty: satisfied | holds; both Tau Ceti names exist | none |

- Source locators checked against the text: 10 of Hynd2024 (Propositions 2.5, 2.14 (v), 2.17, Remark 2.18, Examples 2.10, 2.19, Proposition 3.1, Lemmas 3.2–3.3, the proof on pp. 19–21, §2.1 p. 7, the introduction p. 2), all on the pages given; Harrell2000 Corollary 2 on p. 6.
- Library declarations opened at the pin: 30 Mathlib names of the supplier contracts, all present with the hypotheses the README attaches (for example `Metric.dist_le_diam_of_mem` needs boundedness, `Topology/MetricSpace/Bounded.lean` line 497; `zorn_subset_nonempty`, `Order/Zorn.lean` line 152; `convexHull_diam`, `Analysis/Normed/Module/Convex.lean` line 166); 2 Tau Ceti names in `TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean` (lines 73 and 213).
- Cross-roadmap citations resolved on main: MeanWidthAndCauchyFormulas §1.1, §1.2, §4.4 with the three declaration names; ConvexAnalysisAndDuality §2.1; the three copied definitions are identical to those on main.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 8 `sorry` warnings and nothing else. The elaborated types of the 14 declarations were compared with the README statements: no binder lost, generality equal (1.1 without finite dimension, 1.3 and 1.5 with `Nontrivial`, 1.4 without).
- One-tactic probe on a scratch copy (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded): none of the 8 theorems closes. Headlines (characterizations, completion, concentric balls, Blaschke–Lebesgue) are all stated; no padding found.
- The automatic checks all passed; none was set aside.
- Pull request text read against the head: it says the roadmap is new, names both suppliers and the counts (8 theorems, 6 definitions); nothing contradicted.

Overlap check: read MeanWidthAndCauchyFormulas, Isoperimetry, IntegralGeometryOfConvexBodies, IlluminationAndCoveringByHomothets, TopologicalDataAnalysis; the support function and width are owned by MeanWidthAndCauchyFormulas and cited, the isodiametric inequality is Tau Ceti's and cited, Jung's theorem is owned by TopologicalDataAnalysis §6.1 and not cited (C01); the constant-width predicate, completion, Reuleaux polygons and Blaschke–Lebesgue have no other owner.

Source independence: 9 passages compared with 2 sources, none shared beyond formulas; largest share Hynd2024, 10 of 13 locators; contents compared with Hynd2024 (§1 introduction, §2 support function with 2.1–2.2, §3 approximation by Reuleaux polygons): independent, Layer 1 has no counterpart there and Layer 2 is ordered by its own dependencies (2.1, then 2.2, then 2.3).

Research link: 2.3 is the theorem of Blaschke (1915) and Lebesgue (1914), with modern proofs by Harrell (2000) and Hynd (2024); Hynd's introduction notes that its analogue in dimension three is open (Anciaux and Guilfoyle, 2011). Rests on the README's references and Hynd2024.

## Not verifiable

- Blaschke 1915 and Lebesgue 1914 were not opened (no legal copy sought beyond the bibliographic data in Hynd2024 lines 926–927 and 944–945, which agree with the README); they are cited for attribution only.
- The three outside Lean developments described under "Prior formalization" were not opened; nothing in the roadmap depends on them.
- Ownership was checked against the open pull requests through the search of their READMEs and Lean files at their heads.

## Source issues

- **Misprint** in Hynd2024 at Example 2.19, p. 13: the source says the `N`-sided regular Reuleaux triangle; it should be the `N`-sided regular Reuleaux polygon; affects nothing.
- **Misprint** in Hynd2024 at the proof of the Blaschke–Lebesgue theorem, p. 20: the source says the new polygon has two fewer vertices than itself; it should be two fewer than the original polygon `P`; affects nothing.

## For the human reviewers

- **Licence.** README lines 444–445 and 470–471 invite an implementer to reuse Jung's theorem from atlas-lean, which the README describes as Apache-2.0 with a notice restricting use for model training; the repository was not opened here.
- **Scope.** The one source read for 2.3 is an arXiv expository note (Hynd2024, v2 of 2024); the primary papers of Blaschke and Lebesgue were not read. The subject has refereed literature (Hynd2024 bibliography, 14 entries).
