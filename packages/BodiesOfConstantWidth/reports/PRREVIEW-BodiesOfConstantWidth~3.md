# Review of BodiesOfConstantWidth (pull request #3360 at 8b4ce16)

**Verdict:** accepted

**Summary.** Accepted: no finding. The earlier blocking finding is repaired: the inputs of the Blaschke–Lebesgue theorem are now targets 2.4–2.7 with a definition of Reuleaux polygons, and their statements and routes survived recomputation at the degenerate cases and against Hynd's text (where the roadmap silently corrects two slips of the source). There are two small corrections (an Example sentence that drops "convex", and a step of 2.6 that the cited source asserts without proof) and three format notes, none blocking; one scope question is left for a human.

## C01 — The Example on the upper bound says "every plane set of constant width `w`" where the lower bound needs a nonempty compact convex set

A reader who takes the sentence at its word (Examples of Layer 2, line 619–620) gets a statement the roadmap itself refutes: the Check of 2.3 (line 411–412) gives the frontier of the Reuleaux triangle, compact, of constant width `w`, of area `0 < (π − √3) w²/2`. The Example also never introduces its `K`. Only the standing sentence of the Summary ("convex where needed") rescues it. Start the Example with "Let `K ⊆ ℂ` be nonempty, compact, convex, of constant width `w`" and end with "every such `K` has area in `[(π − √3) w²/2, π w²/4]`".

## C02 — Step 4 of 2.6 takes the angle ordering `θ_{i−1} ≤ φ_i ≤ ψ_i ≤ θ_i` from Hynd's (3.1), which the source states as an observation and does not prove

An implementer who opens the locator (line 539; Hynd2024 lines 580–583) finds no argument, and everything after it in steps 4 and 5 (the `C¹` gluing, the alternation of arc and vertex intervals, the lengths `≤ 2π/n`) depends on this ordering; the existence of exactly one admissible `z_i` is asserted there in the same way. The claim is true. Writing the arc of radius `w` from `a_{i−1}` to `a_i` as `z + w u(θ)`, `θ ∈ [φ, ψ]`, the chord fixes `(φ + ψ)/2` and `ψ − φ = 2 arcsin(‖a_i − a_{i−1}‖ / (2w)) < π`. If `φ < θ_{i−1}`, the circle about `z` crosses the circle of radius `w` about `γ(θ_{i−1} + π) = a_{i−1} − w u(θ_{i−1})` at `a_{i−1}` and leaves that disc for an arc longer than `π`, so `a_i` would be farther than `w` from `γ(θ_{i−1} + π)`, against `diam K_δ = w`; symmetrically `ψ ≤ θ_i`. One or two sentences to this effect in step 4 (or "(asserted there without proof; it follows from `diam = w` as follows …)") make the route self-contained.

## N01 — The locator "Proposition 3.1, pp. 13–15" stops a page early

The proof runs to p. 16 (Hynd2024 lines 629–639), and the estimate on `[φ_i, ψ_i]` that step 4 quotes "as in Hynd, p. 15" is completed there. Write pp. 13–16 in 2.6 and in the References. (The README's bound `2wπ/n` on that interval is the right one; see Source issues.)

## N02 — One Mathlib name is cited without its namespace

`isClosed_cthickening` (2.6 and the supplier contracts) is `Metric.isClosed_cthickening` at the pin (`Mathlib/Topology/MetricSpace/Thickening.lean`, line 212); the bare name resolves only with `Metric` open. Likewise `Measure.addHaar_smul` and `Measure.addHaar_affineSubspace` live in `MeasureTheory.Measure`.

## N03 — 1.3, 1.4 and 1.5 still carry "(Proved here.)" and no reference

These are classical (the four characterizations, completion, the concentric balls); a locator into Chakerian–Groemer or Martini–Montejano–Oliveros, both in Hynd's bibliography, would let a reader compare. An offer: neither text was opened here.

## Verified sound

Earlier findings: R01 (inputs of 2.3 unowned) repaired: "By 2.6 there is a Reuleaux polygon `P` of width `w` with `hausdorffDist P K ≤ ε` … By 2.7, `volume (reuleauxPolygon 3 w) ≤ volume P`", with 2.4–2.7 stated, `IsReuleauxPolygon` defined, and the area formula no longer used. C01 (Jung) repaired: "Jung's theorem for finite sets is part of TopologicalDataAnalysis §6.1". N01 not taken up (N03 above).

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 support points | `u = v`; square `[0,1]²`; disc; zero space | sum of expansions `2‖x−y‖² ≤ 2w⟪x−y,u−v⟫`; `u=v` gives `x=y`; square: `(1,1)` not a multiple of `(0,1)`; disc `(w/2)‖u−v‖` | holds, convexity not used | none |
| 1.2 strict convexity | point in `ℝ²` (`w=0`); circle; zero space | point: interior empty; circle: widths `w`, no interior; zero space `K=E` | holds; `w>0`, convexity needed | none |
| 1.3 TFAE | `w<0`; point; circle radius `w/2`; triangle side 1 | `w<0`: all four false; point: all iff `w=0`; circle: (a),(b) true, (c) gives disc; triangle: diam `1`, least width `√3/2` | holds; (c)⇒(a): `⟪y−l,u⟫ ≥ ‖y−l‖²/(2w)`, `‖y−p‖² ≤ w²` rechecked | none |
| 1.4 completion | `A=∅`; line; `w<0`; segment | `A=∅`: one point is in the family; line: `diam=0`, unbounded; `w<0`: `diam A ≤ w` false; segment: triangle and disc both complete it | holds | none |
| 1.5 concentric balls | Reuleaux triangle; square; zero space `w=−1`; `r<0`; point | `ρ²+w²−√3ρw=ρ²` at `5π/6`, `(w−ρ)²` at `π`; square `√2+1` vs widths `[2,2√2]`; zero space `0 > −1` | holds; `Nontrivial` present in Lean | none |
| 2.1 regular Reuleaux polygons | `n=1,3,4`; `w=0`; `w<0` | `n=3`: `ρ=w/√3`; `n=4`, `w=1`: `ρ=0.5412`, widths `2−2ρ=0.9176`, `√2(−ρ+√(2−ρ²))=1.0824`; `n=1`: `ρ=0`, width `2w` | holds | none |
| 2.2 area | `n=3,5,7,9`; `w=0` | `n=3`: polygon `0.4330` + segments `0.2718` = `0.7048 = (π−√3)/2`; `n tan(π/2n)`: `1.7321, 1.6246, 1.5977, 1.5869`; Hynd's value equal by `(1−cos x)/sin x = tan(x/2)` | holds | none |
| 2.3 Blaschke–Lebesgue | `w=0`; disc; pentagon; frontier of triangle | `0 ≤ 0`; `π/4=0.7854`, `0.7585` vs `0.7048`; frontier area `0`; route: `P ⊆ cthickening ε K`, limit `ε→0⁺` | holds; inputs now owned (2.6, 2.7) | none |
| 2.4 regularity | Reuleaux triangle at `θ=π/6`, `0`, `π`; square; point; non-convex `K` | both formulas `h=1/2`, `h′=−1/(2√3)`; `h(0)+h(π)=1/√3+1−1/√3`; `h″+h ∈ {0,1}`; square one-sided `∓1`; `g″(θ)=h″+h`, `h″(θ+π)=−h″(θ)` | holds without convexity (hull has the same `h`) | none |
| 2.5 converse | disc; `h=1/2+cos(3θ)/4`; `w<0`; `w=0` | disc `h″+h=w/2`; counterexample `h″+h=1/2−2cos3θ`, `Re z ≤ 1/√3 < 3/4`; `w<0`: `∫(h″+h)=πw<0` contradicts hypothesis; kernel identity `f=∫sin(φ−s)(f″+f)` rederived | holds | none |
| 2.6 approximation | disc `n=4,8,16`; circle `S`; `w=0`; gluing at `φ_i`, `π`, `2π` | `r=(−cos α+√(cos²α+3))/2`: deviations `0.0196, 0.0048, 0.0012`; `|V|=2n+1`; `h_δ″+h_δ ≥ δw/(1+2δ)`; middle bound `(θ_i−θ)+(ψ_i−θ) ≤ 2π/n`; values and derivatives agree at joins | holds; (3.1) unproved in source | C02, N01 |
| 2.7 least area | `w=0`; `w<0`; pentagon, heptagon; 9-gon of 2.6; two tangent discs | point vs `{0}`: `0 ≤ 0`; `w<0`: `P=∅` excluded; `0.7585`, `0.7719`, 9-gon `π/2−0.7953=0.7755`, all `≥ 0.7048`; tangent discs `{w}`, width `0` | holds; minimal `V` equals the corners (opposite point of an arc is its centre) | none |
| Definitions `HasConstantWidth`, `IsReuleauxPolygon` | `∅`; zero space; `closedBall 0 0 ∩ closedBall 1 0` | `h_∅=0`, width `0`; empty sphere: every `w`; empty intersection excluded by nonemptiness | determine the objects; wrong variant (no nonemptiness) excluded | none |
| Layer 1 Example (Jung) | `n=1` | `ρ=w/2`, inradius `≥ w/2`: a segment; TopologicalDataAnalysis §6.1 states the finite case | holds | none |
| Layer 2 Example (bounds) | disc; frontier of triangle | isodiametric `πw²/4` with `diam K=w`; frontier: area `0` below the lower bound | true only for convex `K` | C01 |

- Source locators checked against the text: 22 of Hynd2024 (Lemma 2.4, Propositions 2.5, 2.7, 2.14 (iv) and (v), 2.17, Remark 2.18, Examples 2.10, 2.19, Proposition 3.1 with steps 1–3 and (3.1), Lemmas 3.2–3.3, the proof on pp. 19–21, p. 2, §2.1 p. 7); all on the pages given except the end of Proposition 3.1 (N01). Harrell, Corollary 2, is on p. 6 of the arXiv text (its line 259).
- Library declarations opened at the pin: all 43 Mathlib names of the supplier contracts elaborate (three only with their namespace, N02), with the hypotheses the README attaches (for example `Metric.infDist_le_hausdorffDist_of_mem` needs a finite Hausdorff edistance, `AbsolutelyContinuousOnInterval.integral_mul_deriv_eq_deriv_mul` both factors absolutely continuous); both Tau Ceti names in `TauCeti/MeasureTheory/Measure/Lebesgue/Isodiametric.lean` (lines 73, 213). No constant-width, Reuleaux or Blaschke–Lebesgue declaration in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: MeanWidthAndCauchyFormulas §1.1, §1.2, §4.4 (three names; the three copied definitions are identical; Blaschke–Lebesgue is in its "Not treated" list), ConvexAnalysisAndDuality §2.1, TopologicalDataAnalysis §6.1 (Jung for finite sets).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `Suggested.lean` at the pins: 12 `sorry` warnings and nothing else. The 20 elaborated types were compared with the README statements: no binder lost, generality equal (1.1 without finite dimension, 1.3 and 1.5 with `Nontrivial`, 2.4 without convexity, 2.6 with it).
- One-tactic probe on a scratch copy (`simp` with the definitions unfolded; `rfl`, `infer_instance`, `tauto`): none of the 12 theorems closes. The four headlines (characterizations, completion, concentric balls, Blaschke–Lebesgue) are stated; no padding.
- The automatic checks all passed; none was set aside.
- Pull request text read against the head: new roadmap, both suppliers, 12 theorems and 8 definitions, 2.4–2.7 and the scope changes are all stated; nothing contradicted.

Overlap check: read MeanWidthAndCauchyFormulas, Isoperimetry, TopologicalDataAnalysis, IlluminationAndCoveringByHomothets, IntegralGeometryOfConvexBodies; support function and width are owned by MeanWidthAndCauchyFormulas and cited, Barbier's theorem likewise, the isodiametric inequality is Tau Ceti's and cited, Jung's theorem is TopologicalDataAnalysis §6.1 and cited; IlluminationAndCoveringByHomothets lists bodies of constant width as not treated; the constant-width predicate, completion, Reuleaux polygons and Blaschke–Lebesgue have no other owner.

Source independence: 12 passages compared with 2 sources, none shared (longest common run 4 words); largest share Hynd2024, 17 of 20 locators; contents compared with Hynd2024 (§1, §2 with 2.1–2.2, §3): independent. Layer 1 and 2.1–2.2 have no counterpart; 2.4–2.7 come in the order their dependency lines force (2.6 needs 2.4 and 2.5; 2.3 needs 2.6 and 2.7) and do not match its sections one to one; the routes of 2.4 (second-order argument), 2.5 (variation of constants) and 2.3 (parallel sets) differ from the source's.

Research link: 2.3 is the theorem of Blaschke (1915) and Lebesgue (1914), with later proofs by Harrell (2000) and Hynd (2024); Hynd's introduction notes that the analogue in dimension three is open (Anciaux and Guilfoyle, 2011). Rests on the README's references and Hynd2024.

## Not verifiable

- Blaschke 1915 and Lebesgue 1914 were not opened; they are cited for attribution only, and their bibliographic data agree with Hynd2024 lines 926–927 and 944–945.
- The reduction step of 2.7 was read in Hynd2024 (Lemmas 3.2–3.3, pp. 19–21) but its Lemma 3.2 (i) rests on a figure; the statement of 2.7 is the classical theorem restricted to Reuleaux polygons, and was not re-proved here.
- The outside Lean developments described under "Prior formalization" were not opened; nothing in the roadmap depends on them.

## Source issues

- **Misprint** in Hynd2024 at Proposition 2.7, proof, p. 8: the source says the conclusion was explained in the proof of Proposition 2.7; it should be the proof of Proposition 2.1; affects nothing.
- **Gap** in Hynd2024 at Proposition 2.5, proof, p. 8: the source says that an essentially bounded second derivative makes the first derivative Lipschitz; it should first show the derivative is absolutely continuous (for instance from semiconvexity of `h` and of `1 − h(· + π)`); affects the proof.
- **Misprint** in Hynd2024 at Proposition 2.14 (iv), proof, pp. 11–12: the source says the support function is linear on an interval from `ϕ₁` to `ϕ₁`; it should be from `ϕ₀` to `ϕ₁`; affects nothing.
- **Misprint** in Hynd2024 at Proposition 3.1, proof step 1, p. 14: the source says `h_δ″ + h_δ` has numerator `h″ + h + 2δ` and lower bound `2δ/(1 + 2δ)`; it should be `h″ + h + δ` and `δ/(1 + 2δ)`; affects nothing.
- **Gap** in Hynd2024 at Proposition 3.1, proof step 2, (3.1), p. 14: the source says the centre `z_i` exists and the two angles lie in order inside `[θ_{i−1}, θ_i]`, as an observation; it should be derived (it follows from the diameter being one); affects the proof.
- **Error** in Hynd2024 at Proposition 3.1, proof, p. 16: the source says the two terms on the middle interval are `θ_i − θ` and `θ − ψ_i`, with sum at most `π/n`; it should be `θ_i − θ` and `ψ_i − θ`, with sum at most `2π/n`; affects the proof.
- **Misprint** in Hynd2024 at Example 2.19, p. 13: the source says the `N`-sided regular Reuleaux triangle; it should be the `N`-sided regular Reuleaux polygon; affects nothing.
- **Misprint** in Hynd2024 at the proof of the Blaschke–Lebesgue theorem, caption on p. 20: the source says the new polygon has two fewer vertices than itself; it should be two fewer than the original polygon; affects nothing.
- **Gap** in Hynd2024 at the proof of the Blaschke–Lebesgue theorem, p. 20: the source says that the modified polygon has constant width is routine to check; it should give the verification (the new arcs pair with the new vertex); affects the proof.

## For the human reviewers

- **Scope.** The one source read for 2.4–2.7 is an arXiv expository note (Hynd2024, v2 of July 2024), whose proofs have the gaps listed under Source issues; the primary papers of Blaschke and Lebesgue were not read. The subject has refereed literature (Hynd2024 bibliography, 14 entries).
- **Licence.** README lines 659–660 and 686–687 describe atlas-lean as Apache-2.0 with a notice restricting use for model training, and mention its proof of Jung's theorem; the repository was not opened here.
