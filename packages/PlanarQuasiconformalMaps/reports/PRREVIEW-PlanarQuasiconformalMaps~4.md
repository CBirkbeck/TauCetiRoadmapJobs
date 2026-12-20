# Review of PlanarQuasiconformalMaps (pull request #7280 at 70d7067)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 80 changed lines since `7bd4391`. There is no finding. The folder is the same text the previous review read, and the checks were made again at this head: the two corrected overview sentences carry the hypotheses of §§3.3 and 7.2 and of their Lean statements, every formula rewritten from `\overline{…}` to `conj(…)` and the corrected Dehn-twist Check of §6.3 recompute correctly on explicit maps, and the Tau Ceti declaration now cited in §§1.2 and 7.1 gives the homeomorphism of closures those sections use. There is one small correction, about untouched §2.5 and the description's pointer to it, and no format note. For a human: the books that carry most of the locators could not be read.

## C01 — Untouched text: README §2.5. The item whose route needs the extension of §7.1 is Mori's theorem, the first item, not the last item that the description names

The previous review raised this and it stands: the description's "Left open" bullet still says that the route to the last item of §2.5 needs the reflection of §7.1, so a later repair that follows it would look at the wrong statement.

- The third and last items (circular distortion, quasisymmetry) are about maps of `ℂ` onto `ℂ`. The route (lines 436–438) applies to them as written: it takes the ring separating `{z₀, z₁}` from `{z₂, ∞}`, bounds its modulus by §1.3 and lets §2.4 change it by at most the factor `K`.
- Mori's theorem (line 424) is about a map of `𝔻` onto `𝔻`, which is not defined at `∞` or outside the disc. The route reaches it only after the map is extended to the sphere by `F(1/z̄) = 1/conj(F(z))` with the same maximal dilatation, and that extension is the first item of §7.1.
- The *Needs:* line of §2.5 (line 440) has only §§1.3 and 2.4.

A separate pull request would correct the description's "its last item" to "its first item, Mori's theorem", and either add §7.1 to the *Needs:* line of §2.5 with a clause in the route for the extension, or give another route. Adding the need makes no cycle of sections: §7.1 needs §3.3, which needs §§2.3, 3.1, 3.2, and that chain never reaches §2.5. Layer 2's Dependencies would then name Layer 7.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Overview: solution onto `𝔻` on a simply connected domain with ≥ 2 complement points (§3.3, `exists_isQuasiconformalOn_image_eq_ball`) | `U = ℂ`, `U = 𝔻` | `ℂ`: complement `{∞}`; no qc map onto `𝔻` (Tao Prop. 37). Lean has `hne : U ≠ univ`, i.e. ≥ 2 complement points in the sphere | hypothesis needed; three texts agree | none |
| Overview: boundary values of a qc map of `ℍ` onto `ℍ` fixing `∞` (§7.2, `exists_isQuasisymmetric_boundary_values`) | `f = −1/z`; `f = (1+a)x + i(1−a)y` | `−1/z`: `0 ↦ ∞`, no boundary map `ℝ → ℝ`. Affine: `x ↦ (1+a)x`, ratio `1`. Lean: `Tendsto f (cocompact ⊓ 𝓟 ℍ) cocompact` | hypothesis needed; agrees | none |
| §2.2 chain rule | `f = z + a z̄`, `u(w) = w̄` | `(u∘f)_z = ā`, formula `conj(f_z̄) = ā`; `(u∘f)_z̄ = 1`, formula `conj(f_z) = 1` | holds | none |
| §2.2 inverse | `f = z + a z̄` | `f⁻¹(w) = (w − a w̄)/(1 − \|a\|²)`, `μ = −a`; formula `−(1/1)a` | holds | none |
| §2.2 quotient and its dilatation | `f = z + a z̄`, `g = z + b z̄` | `g∘f⁻¹ = ((1 − bā)w + (b − a)w̄)/(1 − \|a\|²)`: `μ = (b − a)/(1 − āb)`; formula the same | holds | none |
| §2.2 conformal factors; §4.1 pullback | `g = z²`, `μ = c`; `g = z + a z̄`, `μ = 0`; `g = iz` | `c·conj(2z)/(2z) = c z̄/z`; `a`; `conj(i)/i = −1` | match the Checks of §4.1 | none |
| §2.4 converse, `z ↦ conj(f(z))` | `f = z̄` | preserves every modulus, `f_z = 0`; `conj∘f = id` is `1`-qc | second alternative needed | none |
| §§3.1, 5.1 chart `ζ = 1/z` | `h = 1/ζ`, `μ = c` | `h′ = −ζ⁻²`, `conj(h′)/h′ = ζ²/conj(ζ)²`; modulus `\|c\|` | holds | none |
| §3.3 disc, `ν` outside `𝔻` | `\|z\| > 1` | `conj(ν(z)) z²/z̄² = μ(1/z̄) = ν(1/z̄)`: the second symmetry of §3.2 | holds | none |
| §5.1 conformal change of variable | `v = z̄`, `h = iw` | `v∘h = −i w̄`, `∂̄ = −i = conj(i)`; divided by `h′`: `−1 = conj(h′)/h′` | holds | none |
| §6.1 reflection | `f = z + a z̄`, `a` real | `F = conj∘f∘conj = f`, `μ_F(z̄) = a = conj(μ_f(z))` | holds | none |
| §6.3 Dehn-twist Check | `a₁ = θ`, `a₂ = θ + 2π`, `s_j = r_j`; `s ≠ r` | `L(x) = x`, angle `θ + 2πτ`: the stated `H`. With `s ≠ r`, `\|H(z)\| ≠ \|z\|` | added `s_j = r_j` needed | none |
| §7.1 reflection to the sphere | `F = (z − a)/(1 − āz)` | `F(1/z̄) = (1 − a z̄)/(z̄ − ā) = 1/conj F(z)` | holds | none |
| §§1.2, 7.1 Tau Ceti input | old and new declaration | old: continuous on closed disc, bijective on open disc only. New: also `closedBall 0 1 ≃ₜ closure Ω` agreeing with `g` | new one states what is used | none |
| §2.5 Mori's theorem (C01) | `f : 𝔻 → 𝔻`; `f : ℂ → ℂ` | route's ring has `∞` in one complementary component: needs `f` outside `𝔻`; maps of `ℂ` have it | first item needs §7.1, last does not | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | TeichmullerGeometry §7.4 | yes, on main | yes: composition and inverse of quasiconformal maps | only notation changed |
| §2.4 | QuasiregularMaps §5.2 | yes, on main and at this head | yes: `ACL^p` maps are the continuous Sobolev maps | this pull request changes other lines of QuasiregularMaps (Layer 1 and *Needs:* lines of Layer 2), not §5.2 |
| §3.1 | TeichmullerGeometry §7.4 | yes | yes: the chart-invariant notion | |
| §3.2 | TeichmullerGeometry §7.4 | yes | yes: the normalized solution | |
| §6.1 | QuasiregularMaps §§5.1, 5.2 | yes | yes: `ACL`, `ACL^p` | headings at this head unchanged |
| §6.3 | QuasiregularMaps §2.7 | yes | yes: `C¹` maps | heading at this head unchanged |
| §7.1 | (Tau Ceti only) | — | — | no roadmap cited |

- Previous review: no finding to repair; its C01 is unrepaired, lies in untouched text, and is C01 above. The folder does not differ between the head that review read and this one.
- Source locators checked against the text: 4 (Tao, *246C notes 2*, Definition 22, Exercise 36 (ii) and Proposition 27 for §2.4; Proposition 37 for §3.3; Tao246C2 lines 256, 298, 398, 404). The other sampled sections cite books that could not be read (below).
- Library declarations opened at the pins: Tau Ceti `TauCeti.exists_homeomorph_closedBall_closure_of_isJordanCurve_frontier` (`TauCeti/Analysis/Complex/Conformal/Jordan/Approach.lean`) and `TauCeti.exists_continuousOn_closedBall_bijOn_ball_of_isJordanCurve_frontier` (`TauCeti/Analysis/Complex/Conformal/Caratheodory.lean`); Mathlib `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul` and `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul` (`Mathlib/MeasureTheory/Function/Jacobian.lean`); the first of these is on the *Needs:* line of §5.1 and is now in the contracts.
- Record: 0 headings removed or added, 7 layers kept with their titles, no item removed. The one deleted sentence, in Scope and ownership, named two roadmaps that are not on main as users; it removes no statement.
- Automatic checks: all passed. `depcheck: 52 roadmaps, 177 edges, 0 problem(s)`; `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 16 `sorry` warnings and no error. The file is unchanged by this pull request; the elaborated signatures of the two headlines the overview edit touches carry `U ≠ univ` and the `Tendsto … cocompact` hypothesis. `metadata.toml` has `math.CV` and `core = true`.
- Overlap check: read QuasiregularMaps and QuasiconformalDeformationsOfRationalMaps (main, both changed by this pull request), FatouComponentsOfRationalMaps not read since the change adds no object; the previous round read GeometricallyFiniteKleinianGroups and SurfaceSubgroupsOfHyperbolicThreeManifolds (open), not read again. Shared: the boundary values of §7.2, which GeometricallyFiniteKleinianGroups §10.4 restates; the owner is this roadmap, on main. Nothing else shared.
- Source independence: changed passages only. 4 passages compared with 1 source (Tao246C2), none shared; the changed text is formulas and hypotheses. Largest share: Ahlfors, *Lectures on Quasiconformal Mappings*, 13 of 40 citing lines (not readable). Contents not compared, since no layer is added, removed or reordered.
- Research link: §§4.3 and 6.2 are the fundamental lemma of quasiconformal surgery (Shishikura 1987) and Rickman's lemma as Douady and Hubbard (1985) use it; Layers 3–6 are what QuasiconformalDeformationsOfRationalMaps applies to rational maps. This rests on the README overview and its sources list.
- Scope: mainstream mathematics — corrections only; no section, target or source added. Headlines rest on Ahlfors, Lectures on Quasiconformal Mappings (AMS, 2006), Lehto–Virtanen (Springer, 1973), Beurling–Ahlfors (Acta Math. 96, 1956), Shishikura (Ann. Sci. ÉNS 20, 1987) and Douady–Hubbard (Ann. Sci. ÉNS 18, 1985); the last two verified on Numdam.

## Not verifiable

- §§4.1 and 6.3 (Branner and Fagella, *Quasiconformal Surgery in Holomorphic Dynamics*, Chapters 1 and 2): a paywalled book, not in the sources cache.
- §§1.3, 2.1, 2.3, 2.4, 3.1, 3.2, 5.1, 5.2, 7.1 and 7.2, the locators into Ahlfors' *Lectures* and Lehto–Virtanen: paywalled books, not in the sources cache. The change alters no locator in them.
- §7.2, Beurling–Ahlfors 1956: only a paywalled publisher page.
- §§4.3 and 6.2 (Shishikura 1987, Douady–Hubbard 1985) are untouched by the change and were not read again this round.
- C01: the proof of Mori's theorem in Ahlfors, Chapter III, Section C could not be read; the remark rests on the route the README gives.

## Source issues

- none

## For the human reviewers

- The source with the largest share of locators, Ahlfors' *Lectures on Quasiconformal Mappings* (13 of 40 citing lines), and the other books cited (Lehto–Virtanen, Branner–Fagella) could not be read legally; the changed passages, which are formulas and hypotheses, were not compared with them.
