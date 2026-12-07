# Review of GeometricTopologyPartII (pull request #3784 at 75a136a)

**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review are repaired: the hyperbolicity of atoroidal pieces is now a target of §9.1 with a route from geometrization that I checked step by step against the pinned definitions; the topological lens space classification is restricted to dimension three; the fibred face theorem carries the hypothesis that excludes torus bundles; and the gloss of the Euler class inequality says "connected". There are three small corrections and one question, none blocking. One point is left to the human reviewers: the proofs of the cyclic surgery and Gordon–Luecke theorems now rest on geometrization, which GeometricTopology states and whose proof no roadmap plans.

## C01 — The pointer to Boyer–Zhang in §5.1 is attached to the lattice description, which that page does not contain

In §5.1 (line 903) the vertices and edges of the tree are given by lattice classes with representatives `L ⊃ L' ⊃ ϖ L`, cited as "Serre, *Trees*, as recalled in Boyer–Zhang, §4, p. 759". A reader who opens p. 759 finds no lattices: the page says that a discrete valuation gives an action of `SL₂(F)` on a tree, with a reference to Serre, and that each vertex stabiliser is conjugate in `PGL₂(F)` to `PSL₂(𝒪_v)`. So the page supports the next clause of the same sentence, the one on stabilisers (and its `GL(2, F)`-conjugacy, which the previous round asked for), not the construction.

Move the Boyer–Zhang pointer to the stabiliser clause, and cite Serre for the lattice description by his own chapter and section.

## C02 — The guide to the layers says Layer 8 needs only GeometricTopology Layers 8 and 11, but §8.3 needs the CerfTheory roadmap

The overview (line 94) says "Layer 8 (the JSJ theorems and Waldhausen's isotopy theorem) needs only GeometricTopology Layers 8 and 11". The *Needs:* line of §8.3 (line 1233) lists "the CerfTheory roadmap (Cerf's theorem)", through which the statement on `π₀` of the diffeomorphism group and the `T³` theorem are deduced, and GeometricTopology 1.7.2. Someone who orders the work from the guide would start §8.3 before its supplier exists.

Say in the guide that §§8.1–8.2 need only GeometricTopology Layers 8 and 11 and that §8.3 needs in addition the CerfTheory roadmap.

## C03 — Several route inputs lost their citation instead of gaining a locator

The previous round asked for locators on citations of whole books. In this head those citations are deleted, so some statements now have no source at all:

- §3.2 (line 663): openness at `χ₀` "follows from the classical-topology open mapping theorem for a quasi-finite dominant morphism to a smooth variety", with no reference, no supplier section and no pinned declaration. Either restore the reference with its section, or derive the openness inside the roadmap: by §4.1 the functions `u_i` are coordinates on the branched double cover near `χ₀`, and `I_{μ_i} = ±2 cosh(u_i / 2)` is a nonconstant holomorphic function of `u_i` alone, so `(I_{μ_1}, …, I_{μ_k})` is open there (no cycle: §3.3 uses only the dimension statement of §3.2, and §4.1 uses §3.3).
- §12.1 (lines 1495–1532): the plumbing construction and its four items (well-definedness, homotopy type, intersection form, boundary and the homotopy-sphere criterion) now cite no literature, only suppliers. Restore one reference for the construction in dimension `2n` with its chapter or section.
- §4.2 (line 750) and Layer 10, step 5 keep one located source each (Thurston §§4.4 and 5.8 with Purcell's Chapter 6; Milnor, Lemma 12.6), so nothing is missing there.

## Questions for the author

- §5.3 (line 946) states that the dual surface can be chosen `∂`-incompressible for every compact orientable irreducible `M̄`. With torus boundary this follows from incompressibility (Hatcher, Lemma 1.11). Boyer–Zhang's definition of an essential surface (§2) and their Proposition 4.7 do not include `∂`-incompressibility. Is the statement meant only for torus boundary, as in the rest of Layer 5? Culler–Shalen's Proposition 2.3.1 could not be read, so I could not see what it gives for boundary of higher genus.

## Verified sound

Previous review, finding by finding.

- R01 (hyperbolicity of the atoroidal piece unowned): repaired. §9.1 now has the target "if `M̄` is a compact connected orientable irreducible `3`-manifold whose boundary is a nonempty union of tori, atoroidal … and not Seifert fibred, then its interior carries a complete hyperbolic metric of finite volume", with a route from `TauCeti.GeometrizationConjecture` through the double. Checked against the pin: `IsGeometricTorusDecomposition` has pieces Seifert fibred or `IsFiniteVolumeHyperbolic` (no `Sol` piece), tori incompressible and locally flat; GeometricTopology 7.3 states that finite-volume hyperbolic manifolds are `IsAtoroidal`; an inclusion-minimal subfamily that is an `IsTorusDecomposition` is an `IsJSJDecomposition` by definition; the uniqueness clause of `JSJTheorem` gives the ambient isotopy. The *Needs:* line and the scope paragraph are corrected.
- R02 (Chapman unowned): repaired. "In dimension three (`n = 2`) the same condition characterizes homeomorphic lens spaces"; `nonempty_lensSpace_homeomorph_iff` is now stated for `Fin 2`; the docstring and the scope section put the higher-dimensional topological form outside the roadmap.
- R03 (fibred faces on torus bundles): repaired. "if no fibration of `M` over the circle has fibre a sphere, disc, annulus or torus", with the `T³` negative control and the `Σ_g × S¹` Check.
- R04 ("connected"): repaired. "every embedded closed connected oriented surface `S` with `χ(S) ≤ 0`".
- C01 and C02 of that review: repaired (the comparison with RG2.2.4 is restricted to local fields; "`GL(2, F)`-conjugates of `SL(2, 𝒪_v)`"). C03: partly, see C03 above. N01: applied (`Matrix.smulVecHom`). The question on `n = 1` in §7.5 is answered by the change to "`n ≠ 0, 2`"; the question on §5.3 stands.

| Statement | Instances tried | Values computed (source or library side / roadmap side) | Result | Change |
|---|---|---|---|---|
| 1.2 lifting | `ℤ/2 × ℤ/2`; figure-eight | lifts `diag(i, −i)`, `[[0,1],[−1,0]]` anticommute; `Hom(π₁, ±1) = ±1`, two lifts | holds | source not readable |
| 2.1 points of `X_k(Γ)` (`exists_semisimple_of_traceFunction`, `exists_conj_of_trace_eq`) | char 2, `Γ = ℤ`, `t = 0`; `Γ = ℤ/2`; trivial `Γ` | `a + a⁻¹ = 0 ⇒ a = 1`, unique; `t(g)² = 2t(1) = 0`; middle identity derived | true | none |
| 2.2 irreducible, reducible | trefoil; MPvL §2.1.1 | source: equal characters and one irreducible give conjugacy (C–S 1.5.2) / README same; `y = 1 = r − 1` at `r = 2` | holds | none |
| 2.3 knot groups, `PSL₂` | MPvL §2.1.1–2.1.2 | source: `X^a ≅ 𝔸¹`, `X^na` closed, `H²(Γ, μ₂) = 0`, quotient by `Hom(Γ, μ₂) = μ₂`, even traces / README same | holds | none |
| 3.1 dimension bound | Thurston Thm 5.6, Lemmas 5.6.1–5.6.2; count | `χ(N) = −k`, `m − p = 1 + k`, `3m − 3p − 2k = k + 3`, minus 3 gives `k` | holds | none |
| 3.2 openness at `χ₀` | route input | no source, supplier or pinned declaration; `I_μ = ±2cosh(u/2)` open in `u` by §4.1 | statement holds, input uncited | C03 |
| 3.3 infinitesimal rigidity | Porti Thms B.1, B.7, Cor. B.4, Prop. 4.20(c)(i); parabolic `ℤ²` | source: one cusp, `(2,0)`: `dim H¹ = 1`, `H¹(M,∂M) → H¹(M)` zero / README `k = 1`; `Z¹ = 4`, `B¹ = 2` | holds | none |
| 3.4 `PSL₂` canonical component | MPvL §2.1.2 | source: `X₀ → Y₀` induced by the `μ₂`-quotient / README degree one or two | holds | none |
| 4.3 Neumann–Zagier | Hodgson–Masai Remark 2.1, (2.3), (3.3), (5.1), Ex. 5.1; Garoufalidis–Zagier §2 | source: `−v = Σ c_n uⁿ`, `c₁ = −τ`, odd; m004 `τ = −2√3 i` / README same; `Q(0,1) = 12/(2√3) = 2√3` | holds | none |
| 4.4 (`hyperbolic_dehn_surgery`) | Thurston Thm 5.8.2, Thm 4.7 | source: neighbourhood of `(∞,…,∞)`; six exceptions `(1,0),(0,1),(1,1),…,(4,1)` / README `∞, 0, ±1, …, ±4` | true | none |
| 4.5 (`hyperbolic_dehn_surgery_volume`) | Thurston Thm 6.5.6; Hodgson–Masai Prop. 2.2 | source: `v(M₁) > v(M₂)`; `ΔV = π²/Q + O(Q⁻²)` / README same; `−½∫₀^{2π} α/Q dα = −π²/Q` | holds | none |
| 5.1 tree | `diag(ϖ, ϖ⁻¹)`; `[[1, ϖ⁻¹],[0,1]]`; Boyer–Zhang p. 759 | translation length 2; fixes `[𝒪 ⊕ ϖ𝒪]`; source has stabilisers `PGL₂(F)`-conjugate, no lattices | holds; pointer misplaced | C01 |
| 5.2 ideal points | Boyer–Zhang pp. 757–759 | source: valuation at ideal point extends to `F`, tautological `P`, element fixes a vertex iff `f_γ(x)` finite / README same | holds | none |
| 5.3 dual surfaces | Boyer–Zhang §2, Prop. 4.7, Thm 4.3 | source: `φ_x ≡ 0` gives closed surface, else unique slope `r` with `f_r(x)` finite; "essential" without `∂`-incompressible | holds for torus boundary | question |
| 5.4 seminorm | Boyer–Zhang Prop. 5.2; figure-eight | balanced finite polygon, vertices multiples of boundary slopes; `‖(1,0)‖ : ‖(0,1)‖ = 2 : 8`, vertices `±(4,1)`, `±(−4,1)` | holds | none |
| 7.1 normal form | `r = 2`; `r = m² + m⁻²` | `AB⁻¹ = [[1,m],[0,1]]`; second common eigenvector has eigenvalues `m⁻¹`, `m`, excluded for conjugate `a, b` unless `m = ±1` | holds | none |
| 7.2 character curve | MPvL §2.2.2, Prop. 2.1 | source: coordinates `(t_{ab⁻¹}, t_a) = (r₀, λ₀ + λ₀⁻¹)` / README `(r, x)` | holds | none |
| 7.4 MPvL theorems | Thms 1.1, 1.2, Cor. 1.5; `(2,−2)`, `(4,2n)`, `(4,4)` | `3·1 − 1 − 1 + 0 = 1`; `(2−1)(|n|−1)`; `|n| − 1 = 1`; source lists figure-eight and `J(4,4)` as genus one | holds | none |
| 7.5 peripheral traces | figure-eight | `h → τ² = (−2√−3)² = −12` | holds | none |
| 8.2 relative JSJ | Hatcher Thm 1.9 | source: compact irreducible orientable, minimal collection unique up to isotopy / README same with boundary | holds | none |
| 8.3 (`exists_diffeotopy_of_homotopic`, `existsUnique_diffeotopic_torusLinear`) | `torusLinear` first coordinate; guide to layers | `A₀₀x₀ + A₀₁x₁ + A₀₂x₂` by `simp`; *Needs:* lists CerfTheory, guide does not | true | C02 |
| 9.1 cyclic surgery, hyperbolicity of atoroidal pieces | solid torus, `T² × I`; `Sol`; `T(2,3)` | both Seifert, excluded; pinned decomposition has no `Sol` piece; `Δ(5, 7) = 2` | holds given geometrization | human reviewers |
| 9.2 Gordon–Luecke | unknot | `1/n` fillings are `S³` | holds, depends on 9.1 | source not readable |
| 10 lens spaces (`nonempty_lensSpace_diffeomorph_iff`, `…_homeomorph_iff`) | `m = 7`; `m = 5`, `n = 3`; `q = (1, q)` | `2 ≡ 3²`; cubes mod 5 are `1,3,2,4`; `σ = id`: `q′ = ±q`; transposition: `q′ = ±q⁻¹` | true | none |
| 11.1 Thurston norm, fibred faces | trefoil; `T³`; `Σ_g × S¹`; no fibration | `x = 1`; `x = 0`, excluded by hypothesis; slab `|b| ≤ 1/(2g−2)`, fibred iff `b ≠ 0`; both sides empty | holds | source not readable |
| 11.3 Euler class inequality | `T³ → T² → S²`; pinned predicate | `2 > 0 = −χ(T²)`; `[ConnectedSpace S]` in `TauCeti.EulerClassBounded` | holds | none |
| 12.1 plumbing | `n = 1`; `D(TS²)`; `E₈`, `n = 4`; triangle | `[[0,1],[−1,0]]`; `e = 2 = |H₁(ℝP³)|`; `det = 1`; `0` and `−4` | holds; no literature source | C03 |

- Downstream use: hyperbolic Dehn surgery with volumes (consumer GeometricTopology 7.3), 6 clauses: `M` → `TauCeti.IsFiniteVolumeHyperbolic`; compact core → GeometricTopology 7.3; slopes → `TauCeti.Slope`; filling → `TauCeti.DehnFilling` (one knot; `k` cusps not statable, said in the docstring); volume → `TauCeti.hypVolumeOfMetric`, `cuspedVolume`; finiteness → `Set.Finite`.
- Downstream use: `π₀ Diff(T³) ≅ GL₃(ℤ)` (consumer FourDimensionalTorusSurgery), 5 clauses: `T³` → `Torus3`; diffeomorphism → Mathlib `Diffeomorph`; isotopy → `TauCeti.Diffeotopy`; `GL₃(ℤ)` → Mathlib `GL`; linear map → `torusLinear` through `Matrix.smulVecHom`.
- Downstream use: cyclic surgery (consumer GeometricTopology 5.4), 6 clauses: irreducible → `TauCeti.IsSphereBoundsBall`; not Seifert → `TauCeti.IsSeifertFibered`; cyclic `π₁` → Mathlib `IsCyclic`; distance → GeometricTopology 5.1; norm curve → §§4.6, 5.4; hyperbolicity of the atoroidal piece → §9.1's new target, from GeometricTopology 8.6 (`geometrization_conjecture` in its `Suggested.lean`).
- Source locators checked against the text: 34 (Porti Thms B.1, B.7, Cor. B.4, Prop. 4.20; Boyer–Zhang pp. 740, 757–759, §2, Props 4.7, 5.2; MPvL Thms 1.1, 1.2, Cor. 1.5, §§2.1.1, 2.1.2, 2.2.2, Prop. 2.1, (4)–(6), Prop. 3.8, (12), Prop. 4.4; Hodgson–Masai Remark 2.1, (2.3), (3.3), (5.1), Example 5.1; Garoufalidis–Zagier §2; Hatcher Thm 1.9, Lemma 1.11, Props 1.12–1.14; Thurston Thms 4.7, 5.6, 5.8.2, 6.5.6, Lemmas 5.6.1, 5.6.2).
- Library declarations opened at the pin: `TauCeti.GeometrizationConjecture`, `TauCeti.IsGeometricTorusDecomposition` (`TauCeti/LowDimTopology/Geometrization.lean`); `TauCeti.IsAtoroidal`, `TauCeti.IsPeripheralTorus`, `TauCeti.IsTorusDecomposition`, `TauCeti.IsJSJDecomposition`, `TauCeti.JSJTheorem` (`TauCeti/LowDimTopology/JSJDecomposition.lean`); `Matrix.smulVecHom`, `Matrix.smulVecHom_apply` (`TauCeti/Topology/Algebra/Module/Matrix.lean`).
- Cross-roadmap citations resolved this round: GeometricTopology 7.3 (atoroidality of finite-volume hyperbolic manifolds), 8.5, 8.6 and `geometrization_conjecture`, `cyclic_surgery_theorem` in its `Suggested.lean`; RicciFlow (scope); the SchurWeyl and SurfaceGroupCharacterVarieties sections that only their open revisions define are named in the description. No roadmap on the forbidden list is cited.
- Elaboration: `lake env lean` of `TauCetiRoadmap/GeometricTopologyPartII/Suggested.lean` gives ten `sorry` warnings and nothing else. On a copy, none of the ten theorems closes by `rfl`, `trivial`, `simp`, `infer_instance` or `decide`; `#check` of the two changed signatures agrees with the README; no binder lost.
- Dependency check: `depcheck: 51 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Nothing in the pull request lies outside the roadmap folder. The title and the description agree with the head (the description names the geometrization route, the restriction of the homeomorphism classification to dimension three, and the two open revisions).

Overlap check: read TanglesLongKnotsAndSatellites, GeometricTopology (main and its open revisions), FourManifolds, TeichmullerGeometry (scope only). Riley normal form, Riley polynomial and the groups of `J(k, l)`: TanglesLongKnotsAndSatellites, cited here. Statements of the Dehn surgery, cyclic surgery, Gordon–Luecke, JSJ, lens space, Thurston norm theorems and of geometrization: GeometricTopology; proofs here, except geometrization. The `E₈` plumbing in dimension four: FourManifolds §1.6. The hyperbolicity of atoroidal pieces with torus boundary: no other roadmap on main or at an open head states it; owner here. Nothing shared with TeichmullerGeometry.

Source independence: 13 passages compared with 7 sources (Thurston's notes, Hatcher, Porti's survey, Boyer–Zhang, Macasieb–Petersen–van Luijk, Hodgson–Masai, Garoufalidis–Zagier), nothing shared beyond forced formulas, hypothesis lists and statements of a dozen words; largest share Thurston's notes, about 24 of about 165 locators; contents compared with the table of contents of Thurston's notes (chapters 3–6): independent (Layer 1 takes development from Goldman, Layers 3–4 draw on §§4.4–4.5, 5.5–5.8, 5.11 and 6.5 out of order as their *Needs:* lines force, and Layers 2 and 5–12 have no counterpart there). Goldman's book and the texts listed under Not verifiable could not be compared.

Research link: Layers 3–7 and 9 prove the deformation and character-variety theory of Thurston 1979, Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Cooper–Culler–Gillet–Long–Shalen 1994, Boyer–Zhang 1998 and Macasieb–Petersen–van Luijk 2011; §12.3 proves Piccirillo 2020. Basis: the README, and Thurston's notes, Boyer–Zhang and Macasieb–Petersen–van Luijk, which I read.

## Not verifiable

- Culler–Shalen 1983 (§§2.1, 2.2, 3.2, 5.1–5.3) and Thurston's norm memoir (§11.1, Theorems 1, 2 and 5): no legal copy found; the first was checked only as Boyer–Zhang and Macasieb–Petersen–van Luijk restate it, the second not at all.
- Culler 1986 (§1.2): paywalled; cited by its locator alone.
- Thurston 1982, Theorem 2.6 (§9.1): not read; checked only through Boyer–Zhang, p. 740, which states it as the README does.
- Serre, *Trees* (§5.1), Goldman's book and Canary–Epstein–Green (§§1.1, 1.3), Culler–Gordon–Luecke–Shalen 1987 (§§4.6, 5.4, 9.1), Cooper–Culler–Gillet–Long–Shalen 1994 (§2.4, Layer 6), Neumann–Zagier 1985 (checked through Hodgson–Masai), Waldhausen 1968 (§8.3), Gordon–Luecke 1989 (§9.2), Milnor 1966 (Layer 10), Hoste–Shanahan (§7.5), Piccirillo's two papers (§12.3): not read this round; the previous round found no legal copy of the first eight.

## Source issues

- none

## For the human reviewers

- Scope: §9.1 derives the hyperbolicity of atoroidal pieces from `TauCeti.GeometrizationConjecture`, so the proofs of the cyclic surgery and Gordon–Luecke theorems rest on geometrization. GeometricTopology states it (`geometrization_conjecture`) and assigns its proof to RicciFlow; RicciFlow's README says geometrization is not part of it.
- Scope: GeometricTopology 8.5.2 uses the cyclic surgery theorem and says "Neither geometrization nor closed hyperbolization is a premise"; with §9.1's route that sentence no longer holds for the finished library. The alternative is a roadmap for Thurston's hyperbolization of Haken manifolds, which the README lists as "not here".
- Not tested: Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Thurston's norm memoir, Goldman's book, Gordon–Luecke 1989 and Milnor 1966 could not be read from a legal place; their locators and wording were not compared. Thurston's notes, the largest share, were read.
