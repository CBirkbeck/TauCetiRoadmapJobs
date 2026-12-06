# Review of SurfaceBundlesAndMappingClassGroupsOfSpheres (pull request #3775 at 8d06f81)

**Verdict:** needs changes

**Summary.** Changes are needed: there are five findings, all P2. On the mathematics, a Check in §5.2 says that the opposite transport convention would still give a homomorphism when it gives an anti-homomorphism, and §6.1 identifies bundles over graphs with a GraphsOfSpaces total space using data that the supplier's definition rules out. The other three are ownership defects: §1.1 and Layer 5 plan again the puncture extension, the absolute mapping class group and its outer action, which SurfaceGroupCharacterVarieties owns on main; §4.1 and `Suggested.lean` plan again GeometricTopology §5.2's isotopy classification of torus homeomorphisms; and SurfaceTopology is cited as a supplier. There are also nine small corrections and five format notes, and the human reviewers are asked to note that Farb–Margalit, the source cited most, could not be read legally.

## R01 (P2) — The §5.2 Check says the inverse-transport convention still gives a homomorphism, but it gives an anti-homomorphism

This Check exists to pin the direction of the monodromy, so a reader who calibrates conventions against it is told the wrong algebra. The Check is in §5.2, line 671: "With the opposite convention `ρ(γ) = [e⁻¹ ∘ τ_γ⁻¹ ∘ e]` the map would still be a homomorphism for Mathlib's product".

In Mathlib `γ * δ = δ.trans γ`, and the Conventions (line 103) give `τ_{γ.trans δ} = τ_δ ∘ τ_γ`, so `τ_{γ * δ} = τ_γ ∘ τ_δ`. For this map that gives `ρ'(γ * δ) = [e⁻¹ τ_δ⁻¹ τ_γ⁻¹ e] = ρ'(δ) ρ'(γ)`. A witness is the three-sheeted covering of the figure-eight with `ρ(a) = (0 1)` and `ρ(b) = (1 2)`: there `ρ'(ab) = (1 2)(0 1)`, while `ρ'(a)ρ'(b) = (0 1)(1 2)`. This also contradicts the Conventions' own sentence at lines 104–105.

The smallest fix: "with the opposite convention the map `γ ↦ ρ(γ)⁻¹` would be an anti-homomorphism for Mathlib's product, and would give the mapping torus of §5.3 the monodromy `[φ⁻¹]`".

## R02 (P2) — §6.1 identifies `E(Γ, φ)` with a GraphsOfSpaces total space whose data cannot exist as written

This identification is what lets §6.1 and §6.2 item 4 compute `π₁` from GraphsOfSpaces §3.3. An implementer cannot write down the graph of spaces it names. In §6.1, lines 739–741, `E(Γ, φ)` "is the total space of the graph of spaces of the GraphsOfSpaces roadmap (§§2.1, 2.2) with every vertex and edge space `F`, `α = id` and `ω = φ e`".

GraphsOfSpaces §2.1, at its head, defines `α e := ω (rev e)`. So `ω = φ` on every dart forces `α e = φ(rev e) = (φ e)⁻¹`, which is the identity only when `φ e = id`. If one still takes `ω_e = φ e` on every dart, transport along `e` in that total space is `(φ e)²`, not `φ e`.

Separately, GraphsOfSpaces §2.2 identifies the cylinders of `e` and `rev e` by the identity (`edgeCast`) and `t ↦ 1 − t`. Here they are identified by `(x, s)_e ∼ (φ e x, 1 − s)_{rev e}`, so at best `E(Γ, φ)` is homeomorphic to a total space; it is not literally one.

A wording that holds: "choose one dart `e` in each geometric edge, and let `𝕏_φ` have every space `F`, `ω_e = φ e` and `ω_{rev e} = id` (so `α_e = id`). The map that is the identity on the vertex copies and on the cylinders of the chosen darts is a homeomorphism over `|Γ|` from `E(Γ, φ)` onto the total space of `𝕏_φ`."

## R03 (P2) — §1.1 and Layer 5 plan objects that SurfaceGroupCharacterVarieties owns on main

Each of these objects now has two owners, and Layer 5 points at unmerged Mathlib work for objects a roadmap on main already plans. SurfaceGroupCharacterVarieties (on main) owns the extension theorem in §2.2 (restriction `Homeo(Σ, P) → Homeo(Σ ∖ P)` is an isomorphism, and every ambient isotopy of `Σ ∖ P` extends uniquely and fixes `P`) and the permutation homomorphism with kernel `PMod` in §2.3. In §2.1 it owns `Mod^±(X) = (X ≃ₜ X)/Homeo₀(X)` for every space `X`, the isotopies being those whose level-preserving total map is a homeomorphism, which is this README's "`G`-isotopy" for `G = F ≃ₜ F`; in §3.3 it owns the outer action `Ψ_x : Mod^±(X) → Out(π₁(X, x))`. This README instead proves the extension across punctures again in §1.1 (lines 126–131), and Layer 5 (lines 613–618, 659–660) and the supplier contracts (lines 901–905) take the absolute mapping class group and its action on `Out(π₁ F)` from two open Mathlib pull requests; the module docstring of `Suggested.lean` gives the same reason for stating nothing about them. MappingClassGroupsAndCanonicalRepresentations §0.2 already states that every permutation of the punctures of `Σ_{g,b,p}` is realized.

The smallest fix: in §1.1, cite SurfaceGroupCharacterVarieties §§2.2–2.3 and keep as this roadmap's own only the refinement with isotopies fixing `∂F`; in Layer 5's structure-group paragraph and in §5.2, cite §2.1's `Mod^±(F)` for `G = F ≃ₜ F` and §3.3's `Ψ_x`, with a "From SurfaceGroupCharacterVarieties" contract. This roadmap keeps `π₀G` for proper subgroups `G`.

## R04 (P2) — §4.1 and `Suggested.lean` plan GeometricTopology §5.2's isotopy classification of torus homeomorphisms again

As written, this roadmap cannot be completed without proving a theorem another roadmap owns, and the theorem now has two places. In §4.1, lines 495–498, under "Prove:", is the bullet "(restatement, in the notation here, of GeometricTopology §5.2's classification, which this roadmap consumes and does not build again) every self-homeomorphism of `T²` is isotopic … to a unique `L_A`". `existsUnique_isotopic_torusHomeomorph` then puts the same statement in the acceptance test.

GeometricTopology §5.2 on main states exactly this: every homeomorphism of `S¹ × S¹` is isotopic to the homeomorphism induced by its action on `H₁`. The GraphManifolds head already cites this roadmap's §4.1 for it in its supplier contracts.

The smallest fix: turn the bullet into a citation of GeometricTopology §5.2 (in the notation here) and take it out of "Prove:". Then drop `existsUnique_isotopic_torusHomeomorph`, naming it in the module docstring as GeometricTopology's. If a torus statement should stay in the file, the smooth classification by `TauCeti.Diffeotopy` is this roadmap's own and would be the one to state.

## R05 (P2) — SurfaceTopology is cited as a supplier and an owner, although the project does not take it as a supplier

The project does not accept SurfaceTopology as a supplier. Citing it makes this pull request's dependency list wait on SurfaceTopology's open pull request, although nothing here uses it. It appears in §4.1, lines 481–482 ("SurfaceTopology Layer 9 states the topological and PL versions"), in the first bullet of Scope and ownership (line 859), and in a supplier subsection "From SurfaceTopology … cited for comparison only" (lines 965–969).

The torus mapping class groups are owned by GeometricTopology §§1.7.2 and 5.2, and the general theory by MordellLawrenceVenkatesh Layer LV.5 and MappingClassGroupsAndCanonicalRepresentations Layer 0, all of which are already cited. Delete the clause in §4.1, the name in the Scope bullet, and the subsection.

## C01 — The overview's torus statement claims an isotopy fixing an unspecified marked point, which fails for most points

Line 24 says "also through maps fixing a marked point when it fixes one". Take `x = (1/3, 0)`: then `f = τ_x ∘ L_{−I} ∘ τ_{−x}` fixes `x`, but `L_{−I}(x) = (2/3, 0)`, so no isotopy to `L_{−I}` can fix `x`. §4.1 (line 499) states the version for homeomorphisms fixing `0`. Write "through homeomorphisms fixing `0` when it fixes `0`".

## C02 — The guide's statement about which layers are independent is out of date

Lines 61–62 say "Layers 1 to 3 are independent of Layers 4 to 6 except that §6.3 uses §1.2". But §3.4 needs §4.1 (line 463), §6.3 needs §2.4 (line 834), and the surface instances of Layer 5 use §1.2. Add the first two exceptions.

## C03 — The last sentence of §1.2 item 3 does not describe the version §2.4 uses

Lines 175–176 say "The same holds for the stabilizer of one hole capped without a marked point". §2.4 caps the `n` inner holes of `D^{(n)}` and leaves the outer circle fixed and uncapped. There the kernel is `ℤⁿ` for every `n ≥ 1`, including the annulus `n = 1`, where `2g − 2 + b = 0` (as §2.4's own Check shows). State that version: cap all holes but one fixed circle; the kernel is free abelian on the twists about the capped holes, for every `n ≥ 1`.

## C04 — The band count in §6.2 uses a genus that a non-orientable base does not have

`B` is "a compact connected smooth surface with nonempty boundary" with "`r = 2g + b − 1` bands" (lines 774–775). For the Möbius band (one band, `b = 1`) this would need `g = 1/2`. Write `r = 1 − χ(B)`, or assume `B` orientable of genus `g`.

## C05 — The model disc degenerates at `n = 0`

Line 72 makes `D` "the closed disc of radius `n` about `(n − 1)/2`". For `n = 0` this is the single point `−1/2`, yet §1.4 and "for every `n`" in §2.3 treat `D_0` as a disc. Radius `n + 1`, with base point `(n − 1)/2 − (n + 1)i`, works for every `n` and keeps the holes of §2.4 inside.

## C06 — §2.1 composes `plane_braid` in the wrong direction

Line 260 says `artin` "is the composite of 11A's `plane_braid` with the push map". But ReductiveGroups' `plane_braid` goes from `π₁(Conf_n(ℂ))` to `TauCeti.BraidGroup n`. So `artin` is the push map composed with the inverse of `plane_braid`, after comparing `Conf_n(ℂ)` with `Conf_n(int D)`.

## C07 — `halfTwistRep_injective_and_range` asks only for GeometricTopology §4.2.8 (Artin.F) transported

The README's own route (lines 308–322) obtains this statement from Artin.F through `halfTwistAut i = ι ∘ A_i⁻¹ ∘ ι` and the mirror `m`. As an acceptance test it therefore checks that transport, not Artin's theorem `B_n ≅ Mod(D_n)`, which cannot be stated at the pins. If it is kept as the calibration of the two conventions, its docstring would say so.

## C08 — The docstring's reason for leaving out Layer 5 covers less than it claims

The existence half of §5.3 for `G = F ≃ₜ F` needs no `π₀G`. Take the statement of `exists_homeomorph_torusBundle` with an arbitrary fibre `F` in place of `Torus` and `TauCeti.MappingTorus φ` for some `φ : F ≃ₜ F`: it elaborates at the pins (checked on a copy). Either state it, or say in the docstring why only the torus case is stated.

## C09 — The description's list of suppliers is incomplete

The description says "It builds on MordellLawrenceVenkatesh Layer LV.5, GeometricTopology §§1.3, 1.7.2, 4.2.8, 5.2 … and 11.2.1, …". It leaves out ReductiveGroups 11A, FreeGroupsAndLimitGroups §2.2, DifferentialGeometry 5.5, GeometricTopology §§1.7 and 4.12, and AlgebraicTopology §1.3, all of which the README cites as suppliers. Add them, and SurfaceGroupCharacterVarieties once R03 is repaired.

## N01 — `Suggested.lean` imports seven Mathlib submodules instead of the single line `import Mathlib`

A copy with `import Mathlib` followed by the five `TauCeti.*` modules elaborates unchanged.

## N02 — The README cites Mathlib pull requests by number and says "if they land"

These are at lines 614, 618, 660 and 901–905. They go away with the repair of R03.

## N03 — Proposed names are written in backticks

`artin`, `act`, `cap` and `halfTwistAut` are backticked although `Suggested.lean` does not declare them (line 252). Writing them in prose keeps backticks for declared names.

## N04 — The name `torusBundleFundamentalGroup` does not match its conclusion

It concludes `Nonempty (… ≃* …)`. A name `nonempty_…`, or stating the map, would match the file's other `nonempty_`/`exists_` names.

## N05 — "Geometric dart" (line 736) is neither GraphsOfSpaces' term nor Tau Ceti's

GraphsOfSpaces has one cylinder per dart, indexed by its geometric edge.

## Questions for the author

- §3.2 cites Magnus (1934) for the presentation of `Mod(S_{0,n})` without a theorem or page. Which statement there is meant? The paper resolves only to a paywalled page, so it could not be checked.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §1.1 `Mod(F,P) ≅ Mod(F∖P)`, permutation map | `S²`, `|P|=3`; `D`, `|P|=2` | `Mod(S_{0,3}) → S_3` bijective; `H_0` isotopic to id moving points, infinite order in `Mod(D_2)=ℤ` | true; owner on main | R03 |
| §1.2 item 1 `Mod^free(Σ_{g,b,0}) ≅ Mod(Σ_{g,0,b})` | `(0,1),(0,2),(1,1),(0,3)` | `1=1`; `ℤ/2=ℤ/2`; `B_3/⟨Δ⁴⟩=SL₂(ℤ)`; `S_3=S_3` | true | none |
| §1.2 item 3 capping kernel `ℤ^b` | annulus; `Σ_{1,1}`; `D^{(1)}` outer kept | annulus kernel `ℤ` (not `ℤ²`); `Σ_{1,1}` kernel `⟨Δ⁴⟩≅ℤ`; `D^{(1)}` kernel `ℤ` though `2g−2+b=0` | true; disc version unstated | C03 |
| §1.2 Check exchanging class | `([θ],t)↦([−θ],1−t)` | Jacobian `diag(−1,−1)`, det `+1` | true | none |
| §1.3 `H̃² = T_{∂N}T_1⁻¹T_2⁻¹` | rotation angles | outer annulus `+2π` gives `T_{∂N}`; each hole `−2π` gives `T_j⁻¹` | true | none |
| §1.4 low complexity | `S_{0,2}`, `D_2` | rotation by `π` about an equatorial axis swaps poles, det `+1`; `H_0²=T_{∂D}` infinite order | true | none |
| Conventions: twist sign | GT formula on `T²` | `T_a(b)=b+a` gives `[[1,1],[0,1]]`; `T_b(a)=a−b` gives `[[1,0],[−1,1]]`; MLV twist is the inverse (MCGCR §0.3) | true | none |
| Conventions: push | ccw loop around a puncture | left push-off bounds a once-punctured disc, so `Push(c_j)=T_{d_j}`; matches MLV §5.20 Check after inversion | true | none |
| §2.2 `act(H_i)` formulas | arcs rotated in the annulus around `[z_i,z_{i+1}]` | arc to `z_i` becomes arc to `z_{i+1}`; arc to `z_{i+1}` becomes `x_{i+1}` then arc to `z_i` | true | none |
| §2.2 Checks | `n=2` | `h(x_1x_0)=x_1x_0` and `h²(x_j)=c x_j c⁻¹`, `c=x_1x_0` (both by `decide` on a copy) | true | none |
| §2.2 `halfTwistAut i = ι A_i⁻¹ ι` | on `x_i`, `x_{i+1}` | gives `x_{i+1}` and `x_{i+1}x_ix_{i+1}⁻¹` | true | none |
| §2.3 / `halfTwistRep_injective_and_range` | `n=0,1,3` | `n=0` trivial; `n=1` range `{id}`, condition forces `φ=id`; `n=3` braid relation on `x_2` both `x_2x_1x_0x_1⁻¹x_2⁻¹` | true | C07 |
| §2.3 route `A_{k,n}` | conjugating curve | `σ_{n−1}⋯σ_{k+1}` drags `z_{k+1}` below, so the curve passes below the middle points | true | none |
| §2.4 centre; framed `n=1` | `n=2`; `n=1` | `Mod(D_2)=ℤ` centre generated by `H_0`, so `n≥3` is needed; annulus group `ℤ = ℤ¹⋊B_1` | true | none |
| §3.1 genus-zero Birman | `n=2,3` | `PMod(S_{0,4})≅F_2`; `ℤ → PMod(S_{0,3})=1` not injective | true | none |
| §3.2 identity `Δ_n² = X·Δ'²` | `n=2,3` | `σ_0²=σ_0σ_0`; `(ab)³ = abba·bb` using `aba=bab` | true | none |
| §3.2 presentation | `n=2,3,4` | `ℤ/2`; `σ_0↦(01)`, `σ_1↦(12)` kills all relators, order 6; `σ_0σ_1σ_2` a 4-cycle, order 4 | true | none |
| §3.3 image in `Out` | `n=3`; mixed signs | swap sends `c_3` to `(c_2c_1)⁻¹ ~ c_3`; `Σε_j c_{πj} ∈ ℤΣc_k` forces equal signs | true | none |
| §3.4 `Mod(S_{0,4})` | matrices, fixed points | `[[1,1],[0,1]][[1,0],[−1,1]][[1,1],[0,1]]=[[0,1],[−1,0]]`, square `−I`; `L`: `e_2↔e_3`; `y=1/4` separates `{e_0,e_1}` | true | none |
| §4.1 / `existsUnique_isotopic_torusHomeomorph` | uniqueness via homotopy | true by GT §5.2 and Tau Ceti `existsUnique_homotopic_torusHomeomorph`; statement is GT §5.2's | duplicate | R04 |
| §4.3 `π₁` convention | `SmoothMappingTorus`, `MappingTorus` | Mathlib `t g t⁻¹` = loop at height 1 = `φ_*g`; Hatcher model gives `φ⁻¹_*` | true | none |
| §4.3 `H₁` Checks | `A=−I`, `[[1,n],[0,1]]`, `[[2,1],[1,1]]` | `ℤ⊕(ℤ/2)²`; `ℤ²⊕ℤ/|n|`; `det(A−I)=−1`, so `ℤ` | true | none |
| `torusBundleFundamentalGroup` | `det A=−1`; generator inverted | `ℤ²⋊_Aℤ ≅ ℤ²⋊_{A⁻¹}ℤ` by `(n,g)↦(n,g⁻¹)`; `zpowersHom` acts by `A` (columns) | true | N04 |
| `nonempty_homeomorph_torusBundle_iff` | eigenvalue-1 classes, `det=−1` | `I`: `ℤ³`; `[[1,n],[0,1]]`: `ℤ²⊕ℤ/n`; `diag(1,−1)`: `ℤ²⊕ℤ/2`; swap: `ℤ²`; `H₃=ℤ` or `0` separates | true on `GL₂(ℤ)` | none |
| §4.4 Checks | `T(k)`, `diag(1,−1)` | `T(1)³=T(0)²=−I`; `[[1,2],[−1,−1]]²=−I`; conjugation gives `[[2,−1],[−1,1]]` | true | none |
| §4.4 source | Hatcher, Notes, Thm 2.6 | source: diffeomorphic iff conjugate to `ψ^{±1}` in `GL₂(ℤ)`, for `SL₂(ℤ)`, p. 46; README says the same | true | none |
| `exists_homeomorph_torusBundle` | general `F` probe | torus case true by §5.3 with `π₀Homeo(T²)=GL₂(ℤ)`; arbitrary-`F` version elaborates | true | C08 |
| `exists_homeomorph_prod_unitInterval` | arbitrary `F`; Möbius | finitely many trivializations glue over `[0,1]`; Möbius band over `S¹` nontrivial | true | none |
| `fundamentalGroup_fiberBundle_exact` | Hopf; two-point fibre | `ℤ→1` not injective when `π₂(S²)≠0`; connected double cover of `S¹` not onto on `π₁` | true, hypotheses needed | none |
| §5.2 convention Check | figure-eight, `ρ(a)=(01)`, `ρ(b)=(12)` | `ρ'(ab)=(12)(01)` against `ρ'(a)ρ'(b)=(01)(12)` | false | R01 |
| §5.3 Checks | `F=Fin k`, `F=ℝ` | partitions of `k`; `π₀Homeo(ℝ)` has 2 elements, so cylinder and Möbius band | true | none |
| §6.1 GraphsOfSpaces data | `ω_e=φ e` on all darts | GOS `α_e=ω_{rev e}=(φ e)⁻¹≠id`; transport `(φ e)²` | interface fails | R02 |
| §6.1 gluing consistency | `s=0,1` | `(x,0)_e ∼ (φ e x,1)_{rev e} ∼ (x, src e)`; `(x,1)_e ∼ (φ e x, tgt e)` | true | none |
| §6.2 band count | Möbius band | `χ=0`, one band, needs `g=1/2` | needs orientable | C04 |
| Overview: marked torus | `x=(1/3,0)`, `L_{−I}` | conjugate fixes `x`; `L_{−I}(x)=(2/3,0)≠x` | needs "fixing 0" | C01 |
| Model disc | `n=0` | radius `0`: `D` is a point | degenerate | C05 |

- Downstream use: `nonempty_homeomorph_torusBundle_iff` (GraphManifolds §3.4, FourDimensionalTorusSurgery), 6 clauses. `M_A` → Tau Ceti `TauCeti.MappingTorus` with `torusHomeomorph`; homeomorphism and `IsConj` → Mathlib; `π₁(M_A)` → §4.3 and GraphsOfSpaces §6.3; `H₁`, `H₃` → §4.3 and Tau Ceti `wang_exact₁`; the unique surjection to `ℤ` → §4.4 route; eigenvalue-1 normal forms → §4.4 route.
- Downstream use: classification of `G`-bundles over the circle and over surfaces with boundary (FourDimensionalTorusSurgery §5.2), 6 clauses. `G`-bundle → Layer 5 preamble over Mathlib `FiberBundle`; `π₀G` → Layer 5 preamble (SurfaceGroupCharacterVarieties §2.1 for `G = F ≃ₜ F`, R03); monodromy → §5.2; triviality over cubes → §5.1; mapping-torus models → Tau Ceti `MappingTorus`, `SmoothMappingTorus`; disc with bands and corners → GeometricTopology §1.7, DifferentialGeometry 5.5b, Tau Ceti `ManifoldTotalSpace`. In Lean, the existence half for an arbitrary fibre elaborates at the pins (C08).
- Downstream use: Artin's theorem `B_n ≅ Mod(D_n)` (overview headline), 6 clauses. `B_n` → Tau Ceti `BraidGroup`; `Mod(D_n)` → MordellLawrenceVenkatesh §5.9; `H_i` → §1.3; `artin` → §2.1 via `BraidGroup.lift`; Birman sequence → MappingClassGroupsAndCanonicalRepresentations §0.3; faithfulness → GeometricTopology §4.2.8 Artin.F. No Lean carrier exists for `Mod(D_n)` at the pins, and the docstring says so.
- Source locators checked against the text: Hatcher, *Notes on Basic 3-Manifold Topology*, Theorem 2.6 (printed p. 46; Hatcher3M lines 1550–1653); Hatcher, *Algebraic Topology*, Example 2.48 and its mapping-torus convention (HatcherAT lines 6588–6617). Farb–Margalit, Steenrod, Artin and Magnus could not be read legally (see below).
- Library declarations opened at the pin: 27 Tau Ceti names, all present (`BraidGroup` with `sigma`, `lift`, `permHom`, `permHom_surjective`, `pureSubgroup`, `strandIncl`; `MappingTorus` with `mk_apply_add_one`, `proj`, `localProduct`; `SmoothMappingTorus.flow_one_mk`, `homeomorphMappingTorus`; `wang_exact₁`, `wangCokernelEquiv`; `ContMDiffFiberBundle`, `ManifoldTotalSpace`, `contMDiff_proj`; `TopCat.mem_serreFibrations_of_exists_trivialization`; `Isotopic`, `Diffeotopy`, `alexanderIsotopyClosedBall`; `prodFundamentalGroupMulEquiv`, `AddCircle.instChartedSpace`; `SerreGraph`, `torusHomeomorph`, `existsUnique_homotopic_torusHomeomorph`, `fiberBundleCoreOfGroupCocycle`), and 7 Mathlib names by `#check` (`FundamentalGroup.mul_def`, `ModelWithCorners.boundary_prod`, `lebesgue_number_lemma`, `CongruenceSubgroup.Gamma`, `Matrix.ProjectiveSpecialLinearGroup`, `AddCircle.homeomorphCircle`, `Bundle.Trivialization.coordChange`).
- Cross-roadmap citations resolved, all present: on main GeometricTopology §§1.3, 1.7, 1.7.2, 4.2.8, 4.12, 5.2, 8.4, 11.2.1, MordellLawrenceVenkatesh §§5.1, 5.4, 5.7, 5.9–5.11, 5.13, 5.15, 5.17, 5.19–5.21, MappingClassGroupsAndCanonicalRepresentations §§0.1–0.4, AlgebraicTopology §§1.3, 5.2, 5.5, ReductiveGroups 11A (`PlaneBraidAcceptance.halfTwistLoop`, `plane_braid` in its `Suggested.lean`), FreeGroupsAndLimitGroups §2.2, DifferentialGeometry 5.5, TopologicalKTheory T6.4; at the GraphsOfSpaces head §§2.1, 2.2, 3.3, 5.4, 6.3; the consumers GraphManifolds and FourDimensionalTorusSurgery cite §§4.1–4.4, 5.3, 6.2, all present here.
- Dependency check: `depcheck: 46 roadmaps, 226 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: it elaborates with eight `sorry` warnings and nothing else, and so does a copy with `import Mathlib`. `#check @` on all eight theorems agrees with the README statements, with no binder lost; nothing was changed. All eight theorems survive the one-tactic probe (`rfl | simp | infer_instance | decide | trivial`).
- Automatic checks: the import checks became N01 and the `Nonempty` naming check became N04; the hits on the excluded-roadmaps list became R05; the TeX hits were set aside (below).
- Overlap check: read MappingClassGroupsAndCanonicalRepresentations, SurfaceGroupCharacterVarieties, TeichmullerGeometry (main) and GraphsOfSpaces, GraphManifolds, FourDimensionalTorusSurgery, TanglesLongKnotsAndSatellites, SurfaceGroupCharacterVarieties at #3797 (open, ids §§2.1–2.3, 3.3 unchanged); shared: puncture extension, `Mod^±(F)` and its outer action, owner SurfaceGroupCharacterVarieties §§2.1–2.3, 3.3 (R03); topological torus isotopy classification, owner GeometricTopology §5.2 (R04); van Kampen and `π₁` of mapping tori, owner GraphsOfSpaces §§3.3, 6.3 (correctly cited); nothing else shared.

Source independence: 6 passages compared with 2 sources (Hatcher3M, HatcherAT), none shared. The largest share is Farb–Margalit, with 11 of 24 in-text locators; its text and table of contents could not be read legally, so wording and arrangement were not checked against it. The layer order is the one the dependencies force: Layer 2 needs §§1.3–1.4, Layer 3 needs §§2.3–2.4, and Layer 6 needs §§5.1–5.4.

Research link: Layers 2–4 are classical results that the GraphManifolds and FourDimensionalTorusSurgery roadmaps consume, the latter for the fibred case of knot surgery: Artin's theorem (Artin 1947; Birman 1974), Magnus's presentation of `Mod(S_{0,n})` (1934) and the torus-bundle classification (Hatcher, *Notes*, Theorem 2.6). Layers 5–6 are Steenrod's (1951) classification over one-dimensional bases. This rests on the README.

## Not verifiable

- Farb–Margalit, *A Primer on Mapping Class Groups* (§§2.1, 2.2.2, 2.2.5, 4.2, 5.1.3, 9.1, 9.1.3, 9.1.4, 9.2, Theorems 8.8, 9.1, Propositions 2.6, 2.7): DOI landing page paywalled; author-page copy unreachable (math.utah.edu 403, Georgia Tech host not resolving).
- Steenrod, *The Topology of Fibre Bundles*, §§11, 13, 18: no legal copy found.
- Artin, *Theory of braids*, Theorems 14–16: JSTOR landing page only.
- Magnus 1934, Math. Ann. 109: resolves only to a paywalled publisher page.
- Birman 1974 and Earle–Eells 1969: cited without a sampled locator; not fetched.

Automatic checks set aside as false positives: the TeX-syntax hits at README lines 393–394, which lie inside a single code span broken across a line.

## Source issues

- none

## For the human reviewers

- Not tested: Farb–Margalit, the source with the largest share of the locators (11 of 24), could not be read legally (paywalled; the author-page copy was unreachable), so wording and arrangement were not compared against it.
