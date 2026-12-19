# Review of PlanarQuasiconformalMaps (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 80 changed lines since `7bd4391`. There is no finding: the two corrected overview sentences now carry exactly the hypotheses of §§3.3 and 7.2 and of their Lean statements, every formula rewritten from `\overline{…}` to `conj(…)` and the corrected Dehn-twist Check of §6.3 recompute correctly on explicit maps, and the Tau Ceti declaration brought into §§1.2 and 7.1 states the homeomorphism of closures they use, which the one it replaces does not. There is one small correction (about untouched §2.5 and the description's pointer to it) and no format notes. The only point left for a human is that the books carrying most of the locators could not be read.

## C01 — Untouched text: README §2.5. The item whose route needs the extension of §7.1 is Mori's theorem, the first item, not the last item that the description names

The description's "Left open" bullet says that the route to the last item of §2.5 needs the reflection of §7.1. A later repair that follows it would look at the wrong statement.

- The last item (quasisymmetry) and the third (circular distortion) are about maps of `ℂ` onto `ℂ`. The route at lines 436–438 applies to them as written: it takes a ring separating `{z₀, z₁}` from `{z₂, ∞}`, bounds its modulus by §1.3, and lets §2.4 change it by at most `K`.
- Mori's theorem (line 424) is about a self-map of `𝔻`, which is not defined at `∞` or at points outside the disc. The route reaches it only after `f` is extended to the sphere by `F(1/z̄) = 1/conj(F(z))` with the same maximal dilatation, and that extension is the first item of §7.1.
- §2.5's *Needs:* line (line 440) has only §§1.3 and 2.4.

A separate pull request would correct the description's "its last item" to "its first item, Mori's theorem". It would also either add §7.1 to §2.5's *Needs:* line, with a clause in the route for the extension, or give another route. Adding the need creates no cycle of sections: the chain §7.1 → §3.3 → §§2.3, 3.1, 3.2 → §§2.1, 2.2, 2.4, 2.6 → §§1.1–1.3 never reaches §2.5. Layer 2's Dependencies would then name Layer 7. As the description says, the choice is the author's.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Overview: solution onto `𝔻` on a simply connected domain whose complement has ≥ 2 points (§3.3, `exists_isQuasiconformalOn_image_eq_ball`) | `U = ℂ`, `U = 𝔻`, `U = ℂ ∖ (−∞, 0]` | `ℂ`: complement `{∞}`, no qc map onto `𝔻` (§3.3 Check, Tao Prop. 37). Lean `hne : U ≠ univ` means ≥ 2 complement points for `U ⊆ ℂ` | hypothesis needed; overview, §3.3 and Lean agree | none |
| Overview: boundary values of a qc self-map of `ℍ` fixing `∞` (§7.2, `exists_isQuasisymmetric_boundary_values`) | `f = −1/z`; `f(x+iy) = (1+a)x + i(1−a)y`, real `\|a\| < 1` | `−1/z`: boundary map sends `0` to `∞`, not a map `ℝ → ℝ`. Affine: `x ↦ (1+a)x`, ratio `1`. Lean: `Tendsto f (cocompact ⊓ 𝓟 ℍ) (cocompact)` | hypothesis needed; agrees with §7.2 and Lean | none |
| §2.2 chain rule | `f = z + a z̄`, `u(w) = w̄` | `(u∘f)_z = ā`; formula `0 + conj(a)`. `(u∘f)_z̄ = 1`; formula `0 + conj(1)` | holds | none |
| §2.2 inverse | `f = e^{iθ}(z + a z̄)` | direct `μ_{f⁻¹} = −a e^{2iθ}`; formula `−(e^{iθ}/e^{−iθ}) a`, the same | holds | none |
| §2.2 quotient, dilatation of a quotient | `f = z + a z̄`, `g = z + b z̄` | `g∘f⁻¹ = ((1 − bā)w + (b − a)w̄)/(1 − \|a\|²)`, so `μ = (b − a)/(1 − āb)`; formula identical with factor `1` | holds | none |
| §2.2 conformal factors | `h = z²`, `μ_f = c` | `conj(h′)/h′ = z̄/z`, so `μ_{f∘h} = c z̄/z`, as in §2.2's Check | holds | none |
| §§3.1, 5.1 chart `ζ = 1/z` | `h(ζ) = 1/ζ`, `μ = c` | `h′ = −ζ⁻²`, `conj(h′)/h′ = ζ²/conj(ζ)²`; coefficient `c ζ²/conj(ζ)²`, modulus `\|c\|` | holds | none |
| §3.2 two symmetries | `μ = a` real and `a = i/2`; `μ = c z/z̄`, `c` real | `conj∘φ∘conj` has coefficient `conj(μ(z̄))`; `R∘φ∘R` (`R = 1/z̄`) has `conj(μ(1/z̄)) z²/z̄²`, both fixing `0, 1, ∞`. `z\|z\|^{α−1}` satisfies `φ(1/z̄) = 1/conj φ(z)` | both hold | none |
| §3.3 disc, `ν` outside `𝔻` | `\|z\| < 1` | `ν(1/z̄) = conj(μ(z)) z²/z̄² = conj(ν(z)) z²/z̄²`: second symmetry of §3.2 | holds | none |
| §4.1 pullback formula | `g = z²`, `μ = c`; `g = z + a z̄`, `μ = 0`; `g = iz` | `c z̄/z`; `a`; `conj(i)/i = −1` | matches the three Checks | none |
| §5.1 conformal change of variable | `v = z̄` (`ν = 1`); `h = 2w`, `h = iw` | `∂̄(v∘h) = 2 = conj(2)`, `−i = conj(i)`; `∂̄((v∘h)/h′) = 1`, `−1`, equal to `conj(h′)/h′` | holds | none |
| §6.1 reflection | `F = conj∘f∘conj`; `f = z + a z̄`, `a` real | `F_z = conj(f_z(z̄))`, `F_z̄ = conj(f_z̄(z̄))`, `μ_F(z̄) = conj(μ_f(z))`; `a` real gives `F = f` | holds | none |
| §6.3 Dehn-twist Check | `s_j = r_j`; against `r = (1, 4)`, `s = (1, 2)` | `s_j = r_j`: `L(x) = x`, `H(re^{iθ}) = r e^{i(θ + 2πτ)}`. Other `s`: `L(x) = x/2`, `\|H(z)\| = \|z\|^{1/2}` | added hypothesis needed | none |
| §7.1 reflection to the sphere | `F = (z − a)/(1 − āz)` | `F(1/z̄) = (1 − a z̄)/(z̄ − ā) = 1/conj F(z)` | holds | none |
| §§1.2, 7.1 Tau Ceti input | old against new declaration | old: continuous on the closed disc, bijective on the open one, no boundary injectivity. New: also `closedBall 0 1 ≃ₜ closure Ω` agreeing with `g` | new one states what is used | none |
| §2.5 Mori's theorem (C01) | `f : 𝔻 → 𝔻`; `f : ℂ → ℂ` | route's ring separates `{z₀, z₁}` from `{z₂, ∞}`: needs `f` at `∞`; maps of `ℂ` fix `∞` | first item needs extension, last does not | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.2 | TeichmullerGeometry §7.4 | yes, on main | yes: composition and inverse laws | only notation changed |
| §2.4 | QuasiregularMaps §5.2 | yes, on main and at this head | yes: `ACL^p` equals continuous `W^{1,p}_loc` | this PR changes QuasiregularMaps only by removing gap tokens |
| §3.1 | TeichmullerGeometry §7.4 | yes | yes: chart invariance | |
| §3.2 | TeichmullerGeometry §7.4 | yes | yes: `measurable_riemann_mapping`, normalized at `0` and `1` | |
| §6.1 | QuasiregularMaps §5.1 | yes | yes: `ACL`, `ACL^p` | |
| §6.1 | QuasiregularMaps §5.2 | yes | yes | |
| §6.3 | QuasiregularMaps §2.7 | yes | yes: `C¹` maps with `‖df‖ⁿ ≤ K J` are quasiregular | |

- Source locators checked against the text: 4 (Tao, *246C notes 2*, Definition 22, Exercise 36 (ii) and Proposition 27 for §2.4; Proposition 37 for §3.3). Venues of Shishikura87 and DouadyHubbard85 were read on their Numdam title pages.
- Library declarations opened at the pins:
  - Tau Ceti `TauCeti.exists_homeomorph_closedBall_closure_of_isJordanCurve_frontier` (`TauCeti/Analysis/Complex/Conformal/Jordan/Approach.lean`).
  - Tau Ceti `TauCeti.exists_continuousOn_closedBall_bijOn_ball_of_isJordanCurve_frontier` (`TauCeti/Analysis/Complex/Conformal/Caratheodory.lean`, still present; it is replaced because it lacks boundary injectivity).
  - Mathlib `MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul` and `MeasureTheory.lintegral_image_eq_lintegral_abs_det_fderiv_mul` (`Mathlib/MeasureTheory/Function/Jacobian.lean`). The first was already on §5.1's *Needs:* line, and the change adds it to the contracts.
- Cross-roadmap citations resolved: the 7 rows above. For consumers: QuasiconformalDeformationsOfRationalMaps on main; SurfaceSubgroupsOfHyperbolicThreeManifolds §3.6 at its open head (cites §§3.1, 6.1); GeometricallyFiniteKleinianGroups §10.4 at its open head.
- Record: 0 headings removed or added, 7 layers kept with their titles, no item removed. The one deletion is a sentence of Scope and ownership naming two roadmaps that are not on main as consumers. At their heads one cites §6.1, and the other restates §7.2 instead of citing it. The deletion removes no statement.
- Automatic checks: all passed. The dependency check gave `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`; the section check gave `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 16 `sorry` warnings and no error; the `#check @name` file of all 26 declarations elaborates without error. `Suggested.lean` is unchanged by this pull request, and the two headlines touched by the overview edit carry `U ≠ univ` and the `Tendsto … cocompact` hypothesis. `metadata.toml` has `math.CV` and `core = true`.
- Overlap check:
  - Read: QuasiregularMaps and QuasiconformalDeformationsOfRationalMaps (main), and GeometricallyFiniteKleinianGroups and SurfaceSubgroupsOfHyperbolicThreeManifolds (open).
  - Scanned for quasisymmetry, Beltrami and removability: ConformalMapping and HyperbolizationOfHakenManifolds (open). FatouComponentsOfRationalMaps was not read, since the change adds no object.
  - Shared: GeometricallyFiniteKleinianGroups §10.4 restates the boundary values of §7.2. The owner is this roadmap, on main; that open roadmap should cite §7.2. Nothing else is shared.
- Source independence: changed passages only. 9 passages compared with 2 sources (Tao246C2, Shishikura87), none shared; the changed text is formulas and hypotheses. Largest share: Ahlfors, *Lectures on Quasiconformal Mappings*, 14 of 52 source citations (not readable). Contents not compared, since no layer was added, removed or reordered.
- Research link: §§4.3 and 6.2 are the fundamental lemma of quasiconformal surgery (Shishikura 1987, §3, Lemma 1) and Rickman's lemma as used by Douady and Hubbard (1985, §I.5, Lemma 2). Layers 3–6 are what QuasiconformalDeformationsOfRationalMaps applies to rational maps. This rests on the README overview and those two sources, read.
- Scope: mainstream mathematics — corrections only; no section, target or source added. Headlines rest on Ahlfors, Lectures on Quasiconformal Mappings (AMS, 2006), Lehto–Virtanen (Springer, 1973), Beurling–Ahlfors (Acta Math. 96, 1956), Shishikura (Ann. Sci. ÉNS 20, 1987) and Douady–Hubbard (Ann. Sci. ÉNS 18, 1985); the last two verified on Numdam.

## Not verifiable

- §§4.1 and 6.3 (Branner and Fagella, *Quasiconformal Surgery in Holomorphic Dynamics*, Chapters 1 and 2): a paywalled book, not in the sources cache.
- §§2.4, 7.1 and 7.2, the locators into Ahlfors' *Lectures* and Lehto–Virtanen: paywalled books, not in the sources cache.
- §7.2, Beurling–Ahlfors 1956: the sources service resolves its DOI only to a paywalled publisher page.
- C01: the proof of Mori's theorem in Ahlfors, Chapter III, Section C could not be read. The remark rests on the route the README itself gives.

## Source issues

- none

## For the human reviewers

- The source with the largest share of locators, Ahlfors' *Lectures on Quasiconformal Mappings* (14 of 52), and the other books cited (Lehto–Virtanen, Branner–Fagella) could not be read legally. The wording of the changed passages, which are formulas and hypotheses, was not compared with them.
