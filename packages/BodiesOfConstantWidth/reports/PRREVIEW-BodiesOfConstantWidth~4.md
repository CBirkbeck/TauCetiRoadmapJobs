# Review of BodiesOfConstantWidth (pull request #3360 at d751c9b)

**Verdict:** accepted

**Summary.** Accepted: no finding. The move to the pinned Tau Ceti's support function and width leaves every statement as it was, the two small corrections of the previous review are repaired (the Example on the area bounds now assumes convexity; the angle ordering in step 4 of 2.6 is now derived, and the identity it uses was recomputed), and all twelve sections survived recomputation at the degenerate cases. There is one small correction (1.1 is called "not a target" although three later sections need it and no library has it) and two format notes, none blocking; one scope question is left for a human.

## C01 — 1.1 is called "not a target", but 1.2, 2.4 and 2.6 need it and the pinned Tau Ceti does not contain it

A reader planning the work takes "This is a consequence of Tau Ceti and not a target" (1.1, line 88; also the Summary, line 39, and Scope, lines 666–667) to mean that nothing has to be added to the library for 1.1. But the `*Needs:*` lines of 1.2, 2.4 and 2.6 list 1.1, the pinned Tau Ceti has no statement on support points of sets of constant width (`TauCeti/Analysis/Convex/Width.lean` and `SupportFunction.lean` stop at `IsCompact.isGreatest_widthFunction_sphere` and `IsCompact.isGreatest_realSupportFunction`), and the forty-line proof stands in `TauCetiRoadmap/BodiesOfConstantWidth/Suggested.lean`, which the library does not import. So the double-normal identity and the Lipschitz bound still have to enter the library before 1.2 can be proved there; what differs from the other sections is only that the proof is already written.

The smallest change is one clause in those three places, for instance "1.1 is proved in `Suggested.lean` from Tau Ceti's width lemmas; its proof moves to the library as it stands", in place of "not a target". The proof itself is fine where it is (it elaborates at the pins with no warning).

## N01 — The ball Example of Layer 1 could name the pinned declaration

`Set.realSupportFunction_closedBall` (`TauCeti/Analysis/Convex/SupportFunction.lean`: for `r ≥ 0`, `h(u) = ⟪c, u⟫ + r ‖u‖`) is exactly the value the Example computes; with it the width `w` of `closedBall c (w/2)` is one line.

## N02 — In 2.7 the locator "Hynd, p. 2" supports only the remark that the number of arcs is odd

The source states the oddness there without proof, and does not treat the passage from a finite set `V` of centres to the vertices at all (its Reuleaux polygons are given by their arcs). The sentence "take `V` with no disc superfluous; its points are the vertices of `P`" is true and follows from 1.1: a centre `v` whose disc is needed carries an arc of the boundary, the points of that arc have `v` as their opposite support point, so `v ∈ P` is a corner; conversely the points opposite a corner `q` form an arc of the circle about `q`, which lies in finitely many circles about points of `V` only if `q ∈ V`. A clause saying so would mark the step as the implementer's.

## Verified sound

Earlier remarks (previous review, at 8b4ce16, accepted): C01 repaired: "let `K ⊆ ℂ` be nonempty, compact, convex, of constant width `w` … every such `K` has area in `[(π − √3) w²/2, π w²/4]`". C02 repaired: "Hynd asserts this ordering; it follows from `diam K_δ = w`", with the identity `‖z_i + w u(t) − γ(θ_{i−1} + π)‖² = w² (1 + 4 sin d (sin d − sin(t − φ_i + d)))`, recomputed below. N01 repaired ("pp. 13–16"). N02 repaired (`Metric.isClosed_cthickening`, `MeasureTheory.Measure.addHaar_smul`, `MeasureTheory.Measure.addHaar_affineSubspace`). N03 (no reference for 1.3–1.5) not taken up; not raised again.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `Set.realSupportFunction`, `Set.widthFunction` | `∅`; unbounded direction; zero space | `⨆` over `∅` is `⊥`, `toReal = 0`; `⊤.toReal = 0`; empty sphere, every `w` | as the README says; nonempty, compact, `Nontrivial` assumed where needed | none |
| 1.1 support points (proved in Lean) | `u = v`; square; disc; zero space; `w = 0` | `‖x−y‖² ≤ w⟪x−y,u−v⟫`; `u=v`: `x=y`; square `(1,1)` not a multiple of `(0,1)`; disc `(w/2)‖u−v‖`; proof elaborates, no warning | holds | C01 (wording) |
| 1.2 strict convexity | point (`w=0`); circle; zero space; `[a, a+w] ⊆ ℝ` | point: interior empty; circle: width `w`, no interior; zero space `K = E`; segment: interior `(a, a+w)` | holds; `w>0`, convexity needed | none |
| 1.3 TFAE | `[0,1] ⊆ ℝ` with `w=1, 2`; point; `w<0`; circle | `w=1`: `K−K=[−1,1]`, `⋂[x−1,x+1]=[0,1]`; `w=2`: `⋂=[−1,2]`, `z=1.5` within `2` of all: four false; circle: (a),(b) true, (c) gives disc | holds | none |
| 1.4 completion | `A=∅`; zero space; line; `w<0` | `A=∅`, `w≥0`: a point then Zorn; zero space `K={0}`; line `diam=0` unbounded; `w<0` contradicts `diam ≥ 0` | holds | none |
| 1.5 concentric balls | Reuleaux triangle; square; zero space `w=−1` | `ρ²+1−2ρ(√3/2) = 0.3333 = ρ²` at `5π/6`; `0.1786 = (1−ρ)²` at `π`; square `√2+1 ∉ [2, 2√2]`; zero space `0 > −1` | holds; `Nontrivial` in Lean | none |
| 2.1 regular Reuleaux polygons | `n=3,5,7,9`, `w=1, 2.5`; `n=4`; `n=1` | widths from the Lean definition `1.0000` / `2.500` (radial scan, error `≤ 4·10⁻⁴`); `n=4`: `0.9176`, `1.0824`; `n=1`: `ρ=0`, width `2` | holds | none |
| 2.2 area | `n=3,5,7,9`, `w=1, 2.5` | quadrature on the Lean definition `0.7048, 0.7585, 0.7719, 0.7773` (and `4.4048, 4.7406, 4.8247, 4.8583`) equal the formula; `n tan(π/2n)`: `1.7321, 1.6246, 1.5977, 1.5869`; `5 tan(π/10) = √(25−10√5) = 1.62460` | holds | none |
| 2.3 Blaschke–Lebesgue | disc; pentagon; `w=0`; frontier of triangle | `0.7854`, `0.7585` vs `0.7048`; `0 ≤ 0`; frontier area `0` (convexity needed) | holds; inputs 2.6, 2.7 | none |
| 2.4 regularity | Reuleaux triangle at `θ=π/6`; point; square | both formulas `h = 1/2`, `h′ = −1/(2√3)`; `h(0)+h(π) = 1`; point `h″+h=0`; square one-sided `∓1` | holds without convexity | none |
| 2.5 converse | disc; `h = 1/2 + cos(3θ)/4`; `w=0`; `w<0` | `h″+h = 1/2 − 2cos 3θ` (`−1.5` at `0`); `Re z ≤ 1/√3 = 0.577 < 0.75`; `w=0`: `∫(h″+h)=0` forces `h = ⟪p,u⟫`; `w<0`: `∫ = πw < 0` | holds | none |
| 2.6 approximation | disc, `n=4,8,16`; identity of step 4 at three random `(d, t, φ)` | `|V| = 9, 17, 33`; deviations `0.0196, 0.0048, 0.0012` (bounds `1.571, 0.785, 0.393`); widths `1.0000`; identity: `2.47998=2.47998`, `1.52934=1.52934`, `1.09589=1.09589`; `d<0`: `sin(s+d) > sin d` on `(d, π−d)` | holds; ordering now derived | none |
| 2.7 least area | pentagon, heptagon; 9-gon of 2.6; `w=0`; tangent discs | `0.7585`, `0.7719`, `0.7755` all `≥ 0.7048`; `{0}` vs point `0 ≤ 0`; `{w}` has width `0` | holds; minimal `V` = corners (argument in N02) | N02 |
| Layer 1 Example (Jung) | `n=1`; hypotheses of the Tau Ceti theorem | `ρ = w/2`; theorem: nonempty finite set, pairwise `≤ δ`, radius `δ√(n/(2(n+1)))`, as used | holds | none |
| Layer 2 Example (bounds, Barbier) | disc; MeanWidthAndCauchyFormulas §4.4 hypotheses | `π/4 = 0.7854`; §4.4 needs `finrank = 2`, nonempty compact convex: all given by 2.1; `n` arcs of angle `π/n`, radius `w`: `πw` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 Examples (and Scope, supplier contracts) | MeanWidthAndCauchyFormulas §4.4 | yes, on main, `### 4.4 Barbier's theorem`, `euclideanHausdorffMeasure_frontier_eq_of_constant_width` | yes: `finrank ℝ E = 2`, nonempty compact convex of constant width `w` gives boundary length `π w` | used in an Example only; its "Not treated" list names the Blaschke–Lebesgue theorem |

- Downstream use: Blaschke–Lebesgue (2.3; the item MeanWidthAndCauchyFormulas lists as not treated), 5 clauses: `K ⊆ ℂ` nonempty compact convex → Mathlib; constant width `w` → `HasConstantWidth` on Tau Ceti `Set.widthFunction`; Reuleaux triangle → `reuleauxPolygon 3 w` (2.1); area → Mathlib `volume`; inequality → 2.6, 2.7. Stated in `Suggested.lean`.
- Downstream use: characterizations (1.3), 5 clauses: nontrivial finite-dimensional `E`, `K` nonempty compact convex → Mathlib; (a) → `HasConstantWidth`; (b) pointwise `K − K` → Mathlib; (c), (d) balls, `Metric.diam` → Mathlib. Stated in `Suggested.lean`.
- Source locators checked against the text: 17 of Hynd (p. 2; §2.1, p. 7; Lemma 2.4; Propositions 2.5, 2.7, 2.14 (iv), (v), 2.17; Remark 2.18; Examples 2.10, 2.19; Proposition 3.1 with steps 1–3, (3.1) and pp. 15–16; Lemmas 3.2, 3.3; the proof on pp. 19–21 with (3.2)), all on the printed pages given; Harrell, Corollary 2, on p. 6 (its line 259).
- Library declarations opened at the pin: the 42 Mathlib names of the supplier contracts elaborate under their full names; Tau Ceti `Set.realSupportFunction`, `TauCeti.supportFunction`, `IsCompact.isGreatest_realSupportFunction` (`TauCeti/Analysis/Convex/SupportFunction.lean`), `Set.widthFunction`, `Set.widthFunction_nonneg` (bounded), `Set.widthFunction_eq_realSupportFunction_sub` (bounded), `IsCompact.isGreatest_widthFunction_sphere` (`Nontrivial`, compact) (`TauCeti/Analysis/Convex/Width.lean`), `TauCeti.exists_mem_convexHull_dist_le_mul_sqrt_finrank` (`TauCeti/Analysis/InnerProductSpace/Jung.lean`), both isodiametric statements (`TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean`), each with the hypotheses the README attaches. No constant-width, Reuleaux or Blaschke–Lebesgue declaration at either pin.
- Cross-roadmap citations resolved on main: MeanWidthAndCauchyFormulas §4.4 (one section, one name).
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean` at the pins: 11 `sorry` warnings and nothing else; 1.1 is proved. The 17 elaborated types were compared with the README statements: no binder lost (1.1 without finite dimension, 1.2 and 1.4 with it, 1.3 and 1.5 also `Nontrivial`, 2.4 without convexity, 2.6 with it).
- One-tactic probe on a scratch copy (`rfl`, `simp` with the five definitions unfolded, `infer_instance`, `tauto`): none of the 11 sorried theorems closes. The four headlines (characterizations, completion, concentric balls, Blaschke–Lebesgue) are stated; nothing is named as not statable and nothing needs to be.
- The automatic checks all passed; none was set aside. The pull request's title and description were read against the head: new roadmap, 11 targets with `sorry`, 1.1 proved, 5 definitions, both library suppliers and MeanWidthAndCauchyFormulas §4.4, the pins: nothing contradicted.

Overlap check: read MeanWidthAndCauchyFormulas, IntegralGeometryOfConvexBodies, Isoperimetry, BorsukPartitionProblem, IlluminationAndCoveringByHomothets; Barbier's theorem is owned by MeanWidthAndCauchyFormulas §4.4 and cited; the support function, the width, Jung's theorem for finite sets and the isodiametric inequality are the pinned Tau Ceti's and cited; IlluminationAndCoveringByHomothets lists bodies of constant width as not treated and BorsukPartitionProblem uses Jung's theorem only; the constant-width predicate, completion, Reuleaux polygons and Blaschke–Lebesgue have no other owner.

Source independence: 11 passages compared with 2 sources, none shared (longest common run 4 words); largest share Hynd2024, 17 of 18 locators in the layers; contents compared with Hynd2024 (§1, §2 with 2.1–2.2, §3): independent. Layer 1 and 2.1–2.2 have no counterpart; 2.4–2.7 stand in the order their `*Needs:*` lines force (2.6 needs 2.4 and 2.5; 2.3 needs 2.6 and 2.7); the routes of 2.3 (parallel sets), 2.4 (second-order argument) and 2.5 (variation of constants) are not the source's.

Research link: 2.3 is the theorem of Blaschke (1915) and Lebesgue (1914), with later proofs by Harrell (2000) and Hynd (2024); Hynd's introduction points to the three-dimensional analogue, which the README's scope names as open. Rests on the README's references and Hynd2024.

## Not verifiable

- Blaschke 1915 and Lebesgue 1914 were not opened; they are cited for attribution only.
- The area comparison of 2.7 was read in Hynd2024 (Lemmas 3.2–3.3, pp. 17–21); Lemma 3.2 rests on a figure and was not re-proved here.
- The outside Lean developments described under "Prior formalization" were not opened; nothing in the roadmap depends on them.
- The object files of the Tau Ceti modules for Jung's theorem and the isodiametric inequality are not built on this machine: those three statements were read in the source at the pin, not elaborated.

## Source issues

- **Misprint** in Hynd2024 at Proposition 2.7, proof, p. 8: the source says the conclusion was explained in the proof of Proposition 2.7; it should be the proof of Proposition 2.1; affects nothing.
- **Gap** in Hynd2024 at Proposition 2.5, proof, p. 8: the source says that an essentially bounded second derivative makes the first derivative Lipschitz; it should first show the derivative is absolutely continuous; affects the proof.
- **Misprint** in Hynd2024 at Proposition 3.1, proof step 1, p. 14: the source says `h_δ″ + h_δ` has numerator `h″ + h + 2δ` and lower bound `2δ/(1 + 2δ)`; it should be `h″ + h + δ` and `δ/(1 + 2δ)`; affects nothing.
- **Gap** in Hynd2024 at Proposition 3.1, proof step 2, (3.1), p. 14: the source says the two angles lie in order inside `[θ_{i−1}, θ_i]`, as an observation; it should be derived (it follows from the diameter being one); affects the proof.
- **Error** in Hynd2024 at Proposition 3.1, proof, p. 16: the source says the two terms on the middle interval are `θ_i − θ` and `θ − ψ_i`, with sum at most `π/n`; it should be `θ_i − θ` and `ψ_i − θ`, with sum at most `2π/n`; affects the proof.
- **Misprint** in Hynd2024 at Example 2.19, p. 13: the source says the `N`-sided regular Reuleaux triangle; it should be the `N`-sided regular Reuleaux polygon; affects nothing.

## For the human reviewers

- **Scope.** The one source read for 2.4–2.7 is an arXiv expository note (Hynd2024, v2), whose proofs have the gaps listed under Source issues; the primary papers of Blaschke and Lebesgue were not read. The subject has refereed literature (Hynd2024 bibliography).
- **Licence.** README "Prior formalization" (lines 687–692) describes atlas-lean as Apache-2.0 with a notice restricting use for model training; the repository was not opened here, and the README says nothing is taken from it.
