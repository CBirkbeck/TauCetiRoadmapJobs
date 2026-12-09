# Review of GeometricCurrents (pull request #4935 at 5208391)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 195 changed lines since `ff31e05`. Accepted: no finding. The six new subitems G6.1–G6.6 were read against main's G6 sentence by sentence (every target of main's G6 is kept under the G6 heading, and the headline statement is unchanged), the new statements (the graphical ε-regularity acceptance theorem, the perimeter-layer decomposition, the cone descent and the flatness of minimizing hypercones through ambient dimension seven) were tested on instances, and every supplier section the new `*Needs:*` lines name was resolved on main. There are four small corrections and two format notes, none blocking; nothing is left for a human to decide.

## C01 — The `*Needs:*` line of G6.5 omits RiemannianGeometry R5, which its first sentence uses

An implementer who takes G6.5 from its `*Needs:*` line (line 1060: G6.1, G6.2, G6.3–G6.4) is not told that Simons' identity, the first target of the subitem (line 1063), is derived from the Gauss and Codazzi equations. The item graph of the same README does say so: "`{G6.1–G6.4, Riem R5 Gauss/Codazzi} → G6.5 → G6.6`" (line 1236), and the supplier table gives R5 "Gauss/Codazzi/Ricci". Adding "Riem R5a Gauss/Codazzi" to the `*Needs:*` line of G6.5 makes the two agree.

## C02 — The split also drops three guard clauses of main's G6, which the description does not say

The description presents the change as a split. Main's G6 has three exclusions that the head has nowhere: that one-sided sheets "do not acquire the two-sided inequality for all scalar functions", that "free-boundary conclusions are not inferred", and that nonnegativity of the normal Hessian is obtained on a smooth minimizer, "not by differentiating mass at an arbitrary nonsmooth current". None is a target, and nothing in the head becomes false without them, but each tells an implementer of G6.1 what the stability inequality does not give (on a closed one-sided sheet the constant function `φ ≡ 1` is not the length of any global normal section, since the normal line bundle has no nowhere-vanishing section). Either restore the three clauses in G6.1 (lines 842–844 and 862–863), or add a sentence to the description saying that they were removed.

## C03 — The perimeter-layer paragraph of G6.2 does not state the hypotheses under which its three claims hold

The paragraph at lines 898–904 says to "construct the local integer BV height and show that each superlevel boundary is a minimizing perimeter layer" and to construct "a finite family of layers", without saying for which currents. The height exists only when `∂T=0` in the chart ball, and finiteness needs minimality: the sum over `k ≥ 1` of the circles of radius `1/k²` about the origin of ℝ², all oriented alike, is a locally integral cycle of mass `2π·Σ 1/k² = π³/3`, its height is the number of circles around a point, and every ball about the origin meets infinitely many layers. The preceding paragraph supplies the intended hypotheses for the sequence `T_i`; one clause here ("for a locally integral (n−1)-current T, locally minimizing, with ∂T=0 in the ball") would make the paragraph claimable on its own, as the opening of G6 says each subitem is.

## C04 — The new acceptance theorem and the cone-descent statement carry no locator

The acceptance theorem of G6.3 (line 933) and the product splitting of tangent cones in G6.5 (lines 1064–1072) are stated with full hypotheses but without a place in the literature, so a reader cannot compare the normalisations chosen (the tilt excess as an operator-norm integral, the constants `ω_m`, `ρ < 1/2`) with a published statement. The References list Federer and Simon for "tangent cones and minimizing codimension-one regularity" without section numbers. A locator at each of the two statements, in the works already listed, would do; I did not open those books, so I name no number.

## N01 — Untouched text: README line 1091 and line 449, backticked names that `Suggested.lean` does not declare

`locallyMinimizingIntegralHypersurface_regular` and `integralCurrentHomologySingularIso` are in code font and declared nowhere; the Lean docstring says their theorems are not statable at the pins. "A theorem we call …" at each would tell a proposal from a declaration. For a separate pull request.

## N02 — Untouched text: README line 143 cites a Mathlib pull request by number

"Mathlib's area-formula design #39120" would outlast its number as a clause naming the statement meant. For a separate pull request.

## Previous findings

The previous review of this folder (of another pull request, at the head now on main) had no finding and no small correction. Its two format notes lie in text this change does not touch and are not repaired: N01 above (lines 449 and 1091 still read `integralCurrentHomologySingularIso` and `locallyMinimizingIntegralHypersurface_regular`) and N02 above (line 143 still reads "Follow Mathlib's area-formula design #39120").

## Verified sound

| Statement | Instances tried | Values computed (README side / check side) | Result | Change |
|---|---|---|---|---|
| G6.3 acceptance theorem: mass-ratio normalisation `‖T‖(B₁)/ω_m − 1` | flat plane through 0, g = Id, m = 1, 2 | m=1: length 2, ω₁ = 2, excess 0; m=2: area π, ω₂ = π, excess 0; tilt 0; u = 0 | hypotheses met, conclusion holds with bound 0 | none |
| G6.3: modulus tends to 0 with tilt excess | line through 0 at angle θ to P in ℝ² | tilt excess = 2 sin²θ; u = x·tan θ, ‖Du‖ = tan θ ≈ √(E/2), ρ⁻¹‖u‖_∞ = tan θ, [Du] = 0 | bound of the stated shape; → 0 as θ → 0 | none |
| G6.3: negative control | cone `{|x|=|y|}` in ℝ⁸ (m = 7) at 0; two crossing lines in ℝ² | cone: tilt excess to any P is scale-invariant and positive, density at 0 > 1, so no ε-smallness; crossing lines: a layer is a sector with a corner, not minimizing | theorem does not apply to either; consistent with G7 | none |
| G6.2 perimeter layers: sum of superlevel boundaries equals T | h with values 0,1,2; h with negative values; nested circles of radius 1/k² | `h = Σ_{k≥1} 1_{h≥k} − Σ_{k≤0} 1_{h<k}` and `∂⟦h<k⟧ = −∂⟦h≥k⟧` in the ball, so T = Σ_k ∂⟦h≥k⟧; circles: mass π³/3, infinitely many layers | true for minimizing cycles; finiteness needs minimality | C03 |
| G6.5 product splitting `D = ⟦ℝ⟧ × S` | D a plane containing v with multiplicity q; C of dimension 1 | plane = ℝv ⊕ W gives S = q⟦W⟧, dim W = m−1; for dim C = 1, S would be a 0-current, excluded by "dimension at least two" | as the Check says | none |
| G6.5 flatness, base of the induction (1-dimensional hypercones in ℝ²) | two lines through 0, heights 0,1,2,1 and 0,1,0,−1 around the sectors | layer `{h≥1}` is three sectors or one sector, boundary with a corner, shortened by a chord: not minimizing | only a line with constant multiplicity survives | none |
| G6.5 "through ambient dimension seven" against G6.6 `2≤n≤7` and G7 | n = 7, 8 | Simons' rigidity: hypersurface dimension ≤ 6, ambient ≤ 7; G7's singular minimizing cone is in ambient 8 = 4+4 | consistent; no overlap of ranges | none |
| G6.1 Check: variation of mass = `|q|` × variation of volume | q = −2 on a sheet Σ | mass measure of q⟦Σ⟧ is `|q|·vol_Σ` = 2 vol_Σ under every flow, so first and second variations scale by 2 | true | none |
| G6.6 headline `locallyMinimizingIntegralHypersurface_regular` (unchanged text) | base against head | statement lines 1091–1101 identical to main's; `2≤n≤7` kept | unchanged | none |
| Seeded: Lipschitz chains (G3a, untouched) | RiedwegSchaeppi2009 lines 191–215; LeuzingerYoung2017 lines 705–709 | §2.2 opens on p. 4, Definition 2.4 on p. 5, subgroup of integral Lipschitz chains, boundary Σ(−1)ʲ faces; LY p. 15 subcomplex | as cited | none |
| Seeded: Volume and mass (G3a, untouched) | LeuzingerYoung2017 lines 712–748 | p. 16: nonzero cᵢ, distinct maps, vol by Jacobian, mass Σ\|cᵢ\| vol, weighted integral (11), mass_Z | as cited ("through the Jacobian") | none |
| Seeded: Filling volume (G3a, untouched) | LeuzingerYoung2017 lines 749–758 | p. 16: FV_d(α) = inf of mass over fillings; function defined for (d−1)-connected Y, sup over cycles of mass ≤ V | as cited; README's remark on the dropped hypothesis accurate | none |
| `perimeter_simonsRegion_le` (unchanged) | elaboration | `4 ≤ m`, `Ω : Opens`, `NullMeasurableSet F`, `IsCompact K`, `K ⊆ Ω`, `symmDiff F (simonsRegion m) ⊆ K`; file has no `variable` | elaborates; README and Lean agree as before | none |

- Record comparison, main's G6 against the head: 14 moved or reworded blocks traced to G6.1–G6.6; no target removed; removed wording is the three guard clauses of C02, the sentence "The nonlinear minimizing-graph proof below consumes PDE directly", and the phrases "integer-height/sheet decomposition", "dimension reduction", "minimal-graph elliptic bootstrapping", each replaced by a fuller statement in G6.2, G6.5, G6.4. The G6 heading and its anchor are kept; the link to G6.6 resolves to the new heading.
- Source locators checked against the text: 5 (the three seeded targets of G3a, which the change does not touch); the changed passages carry none (C04). The four seeded Checks and the Acceptance theorem are those of G6.1, G6.2, G6.4, G6.5 and G6.3, rows above.
- Cross-roadmap citations of the new `*Needs:*` lines resolved on main: PDE §1.7 (A7), §2.1 (B8), §2.3 (B10), §3.1 (C12), §3.2 (C13, which has the strong maximum and comparison principles), §5.6 (E25), §5.7 (E26); RiemannianGeometry R5a, R5a.1, R5b; CalibratedGeometry C1; TopologicalKTheory T1.5; GeometricMeasureTheory G2–G6 (perimeter, coarea). 13 resolved, none missing.
- Roadmaps on main that cite "GeometricCurrents G6" (MinimalSurfaces, Varifolds, CalibratedGeometry, PositiveMass): the id G6 and each cited subject (Grassmann bundle and Radon compactness, monotonicity, one-sided maximum principle, Simons' identity and inequality, stationarity) are still under G6.
- Dependency check: `depcheck: 36 roadmaps, 156 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks on this head: all pass; the pull request changes nothing outside this folder.
- Elaboration: `lake env lean` on `Suggested.lean` prints only the `sorry` warning at line 58; the file is unchanged by this pull request, so the `#check` comparison and the one-tactic probe of the previous review stand.
- Description against the head: "six numbered milestones" (six `### G6.n` headings added), "Keep the existing G6 heading and the statement" (both unchanged), "The diff is confined to the GeometricCurrents README" (one file) agree; see C02 for what it leaves out.

Overlap check: read Varifolds, CalibratedGeometry, GeometricMeasureTheory (main), and MinimalSurfaces (main) which cites G6; nothing newly shared. Varifolds owns general varifolds and leaves Allard regularity to a Part II that is neither on main nor open; G6 keeps, as on main, the auxiliary varifold of an integral current and the regularity of minimizing boundaries; MinimalSurfaces consumes G6's maximum principle and Simons' identity. The open pull requests that carry copies of these folders change none of this.

Source independence: changed passages only; 5 changed passages (the acceptance theorem of G6.3, the layer paragraph of G6.2, the cone descent and the Check of G6.5, the Check of G6.4) set against the 5 cached sources by their terms (tilt, excess, tangent cone, product, transverse): none of the five sources treats these topics and no wording is shared; Federer and Simon, which do, are not in the cache and were not compared. Largest share of locators LeuzingerYoung2017, unchanged; the change adds subitems inside one layer and adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: G6 is the interior regularity of mass-minimizing hypersurfaces through ambient dimension 7 (Federer; Simon), with Bombieri–De Giorgi–Giusti's (1969) minimality of the Simons cones as sharpness in G7; G6–G7 feed the minimal-hypersurface proof of positive mass (PositiveMass Layer 3) and MinimalSurfaces. Rests on the README and on BombieriDeGiorgiGiusti1969.

## Not verifiable

- Federer, *Geometric Measure Theory*, and Simon's lectures: not in the sources cache and not opened; the new statements of G6.2, G6.3 and G6.5 were checked by computation, not against these texts.
- Whether the Mathlib pull request named at line 143 is contained in the pinned Mathlib was not determined.

## Source issues

- **Misprint** in LeuzingerYoung2017 at §2.4, equation (11), p. 16: the source says the integrand of the i-th summand is f composed with the whole chain α; it should be f composed with the i-th simplex αᵢ; affects nothing.

## For the human reviewers

- none
