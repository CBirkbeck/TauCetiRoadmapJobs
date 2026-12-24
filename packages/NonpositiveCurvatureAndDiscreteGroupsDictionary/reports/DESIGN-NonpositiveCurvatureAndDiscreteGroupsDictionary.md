# DESIGN-NonpositiveCurvatureAndDiscreteGroupsDictionary

Design of the dictionary roadmap `NonpositiveCurvatureAndDiscreteGroupsDictionary`: README at
`packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/design/README.md`, plan at
`packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/design/plan.json`, sources at
`packages/NonpositiveCurvatureAndDiscreteGroupsDictionary/sources.toml`.

## What the design covers

Seven layers, 28 sections, 107 Checks, one supplier addition (design summary of the worker's
`design_summary`: "7 layers, 28 targets, 107 tests, 1 gap (1 for suppliers)").

- Layer 1 (§§1.1–1.3): the Busemann cocycle of a CAT(0) space with horospheres; the asymptotic
  boundary of a subset of a space with a bordification (cone topology, Gromov bordification, the
  half-space model of `ℍ^{n+1}`); the closed convex hull `CH(Λ)` of a closed set of ideal points of a
  proper CAT(−1) space.
- Layer 2 (§§2.1–2.6): Poincaré series and critical exponent of any isometric action; the convex
  core; the rank `k_p = 2δ_{Γ_p}` of a parabolic fixed point in a normalized rank-one symmetric space
  with Khalil's convention for `k_max`, `k_min`; conformal and Patterson–Sullivan densities; the space
  of geodesic lines with Hopf coordinates (supporting); the product measures `m_{μ,ν}`, the
  Bowen–Margulis–Sullivan measure and its quotient by unfolding.
- Layer 3 (§§3.1–3.3): eigenvalue moduli and `i`-, `θ`-proximality over a complete valued field,
  `Θ`-proximality on `G/P_Θ`; the limit cone; the growth indicator function.
- Layer 4 (§§4.1–4.5): invariant random subgroups; the invariant random subgroup of a closed subgroup
  with an invariant probability; stationary random subgroups; conjugate limits; confined subgroups
  with both forms of confinement.
- Layer 5 (§§5.1–5.5): chamber complexes and galleries with the empty panel in dimension `0`;
  thickness; type functions; the simplicial Coxeter complex (supporting); Euclidean Coxeter complexes
  in the filed form and in Kleiner and Leeb's reflection-generated form.
- Layer 6 (§§6.1–6.4): buildings in the filed (thick) form and buildings of type `(W, S)`, the Weyl
  distance; residues; strongly transitive actions; the Davis realization.
- Layer 7 (§§7.1–7.2): Euclidean buildings with Kleiner and Leeb's axioms EB1–EB4; Weyl sectors and
  subsectors.

The two filed definitions that other roadmaps already state are cited, not restated: CAT(κ)
(CATZeroSpacesPartII §3.1) and asymptotic geodesic rays (CoarseGeometryOfGroupsDictionary §3.2,
CATZeroSpacesPartII §12.1). The Jordan projection, which the filed text places "after §2.4" of
RealSemisimpleLieGroups, is a supplier addition at the end of RealSemisimpleLieGroups Layer 2.

## Decisions, and corrections to the triage

- **Section numbering.** The triage's 3.1 (Jordan projection) moved to RealSemisimpleLieGroups as
  the filed text asks (the filed "Builds on" names "§2.3–§2.4 with the Jordan projection planned after
  §2.4": a filer's addition to another roadmap, carried as filed). The triage's 3.2–3.4 are 3.1–3.3.
  Everything else keeps the triage's numbers.
- **Simplicial maps exist at the pin.** The triage said neither library has a bundled simplicial map.
  Tau Ceti has `PreAbstractSimplicialComplex.SimplicialMap` (`AlgebraicTopology/SimplicialComplex/Maps.lean`,
  maps of vertex types sending faces to faces, with identity, composition, restriction). Simplicial
  isomorphisms are taken as simplicial maps with a simplicial inverse; no own carrier is planned.
- **Independence of the Busemann cocycle from the ray** is proved here (1.1) rather than cited from
  BH99: convexity and the Lipschitz bound make `b(c′(t)) + t` constant along an asymptotic ray, and the
  quadrilateral inequality of CATZeroSpaces §1.3 gives `A + B ≤ 0`, so `b′ = b − A`. Completeness is not
  used. A Check shows the CAT(0) hypothesis is needed (the plane with the maximum norm).
- **Weyl sectors (7.2).** The triage said the filed `f(y + Δ)` is a KL97 *Weyl chamber*. That holds
  only when the hyperplanes bounding `y + Δ` are walls (KL97, §4.1.1: a Weyl chamber is a Weyl
  polyhedron, an intersection of half-apartments). In general the filed sector is a KL97 *Weyl cone*
  whose boundary at infinity is a chamber. The API states both comparisons; the `1/4` Check shows the
  difference.
- **Product measures (2.6).** Khalil's (2.2) asserts that `m_{μ,ν}` is invariant under the geodesic
  flow for conformal densities of arbitrary dimensions `s₁, s₂`. It is not when `s₁ ≠ s₂`: Roblin
  (Rob03, §1C, p. 12) gives `(g^t)_* m_{ν,μ} = e^{(δ_ν − δ_μ)t} m_{ν,μ}`. With this roadmap's
  convention (μ on the forward end) the flow multiplies `m_{μ,ν}` by `e^{(s′ − s)τ}`; a Check on `ℝ`
  computes `e^{(s₁ − s₂)a} da ↦ e^{(s₂ − s₁)τ} e^{(s₁ − s₂)a} da`. The Bowen–Margulis–Sullivan measure
  has equal dimensions and is invariant, as filed.
- **Quotient measure (2.6).** Defined by unfolding (`∫ f dm = ∫ Σ_γ f(γc) dm_Γ`) and Riesz–Markov
  (`RealRMK.rieszMeasure`), which needs no hypothesis on stabilizers; Roblin's fundamental-domain
  formula needs `m` to give no mass to lines fixed by nontrivial elements, which fails in general (a
  Fuchsian group extended by the reflection in its plane, in `ℍ³`).
- **Tree atlas (7.1, second Check).** With `W_aff = {x ↦ ±x + 2n}` (walls `ℤ`), the atlas of all
  isometric embeddings sending `ℤ` to vertices violates EB4 (the chart `t ↦ f(t + 1)` gives the
  coordinate change `t ↦ t − 1`). The Check fixes the atlas to charts sending `n` to a vertex of type
  `n mod 2`.
- **The empty panel (5.1).** Mathlib's complexes have no empty face. Panels are defined as `d`-element
  subsets of chambers, the empty set for `d = 0`, so that the rank-one Coxeter complex (two points) is
  a thin chamber complex and rank-one buildings (Dav08, Example 18.1.4) are buildings.
- **Discreteness of random subgroups.** Stated as "almost every subgroup is discrete" (an `ae`
  statement, no measurability needed), with the Borel and open forms as API for first countable and
  Lie groups.
- **Stationarity for general locally compact `G`.** Stated through continuous functions on the compact
  `Sub(G)`; for second countable `G` it is the setwise equation of the filed text (API).
- **Growth indicator finiteness.** The bound `ψ_Γ ≤ 2ρ` (LWW26, §2.2) is a cited remark; the design
  does not plan volume growth of symmetric spaces.
- **No target rests on a cited remark.** The Weyl distance (6.1) and the equivalence of `δ(C, D) ∈ W_J`
  with `J`-galleries (6.2), on which residues and the Davis realization depend, have routes here
  (rigidity of apartment isomorphisms fixing a chamber, the retraction onto an apartment, and Dav08,
  Proposition 4.1.1 and Corollary 4.1.2 for reduced words in `W_J`) instead of AB08 citations. The
  Bowen–Margulis–Sullivan measure (2.6) is defined from any invariant conformal density of dimension
  `δ_Γ`, so it does not rest on the cited existence theorem of Patterson.

## Adversarial pass

One row per statement; values computed.

| Statement | Instances tried | Values | Result | Change |
|---|---|---|---|---|
| 1.1 definition of `β_ξ` and Tau Ceti sign | `ℝ`, `c(t) = t`, `x = 0`, `y = 1` | `busemann c y = y`; `β = 1 − 0 = 1`; opposite sign gives `−1` | holds | sign witness in Conventions |
| 1.1 independence of the ray | `ℝ²` asymptotic rays `(t, 0)`, `(t, 1)`; max-norm plane `(t, t)`, `(t, t + 1)` | Euclidean: both cocycles `y₁ − x₁`; max norm: `busemann` `min(y₁, y₂)` vs `min(y₁, y₂ − 1)`, at `x = (0,0)`, `y = (0,10)`: `0` vs `1` | holds in CAT(0), fails without | non-example Check added |
| 1.1 route step `b(c′(t)) = A − t` | `ℝ²`, `c(t) = (t, 0)`, `c′(t) = (t, 1)` | `b(y) = −y₁`; `b(c′(t)) = −t`, `A = 0` | holds | bound `[−D, D]` corrected in the route |
| 1.1 quadrilateral step `A + B ≤ 0` | `ℝ`: `c(t) = t`, `c′(t) = t − 1` | `A = b(c′(0)) = 1`, `B = b′(c(0)) = −1`, `A + B = 0` | holds | none |
| 1.1 Check upper half-plane | `x = i`, `y = 2i`, `ξ = ∞` | `log(2/1) = log 2`; `d(i, iT) − d(2i, iT) = log T − log(T/2) = log 2` | holds | none |
| 1.1 Check rays asymptotic | `x + ie^t`, `x′ + ie^t`, `x − x′ = 1` | `cosh d = 1 + 1/(2e^{2t}) → 1` | holds | none |
| 1.1 equivariance on `ℝ` | `g(x) = −x` | `β_{−∞}(−x, −y) = −x + y = β_{+∞}(x, y)` | holds | Check rewritten |
| 1.2 asymptotic boundary, empty for bounded sets | ball of `ℍ²` of radius `1` about `i` | closure compact in `ℍ²`, no ideal point | holds | none |
| 1.2 horoball Check | `{y ≥ 1}` in `ℍ³` | points `(x, y)` with `y ≥ 1`; limits in `ℝ² × {0}` impossible; `∞` reached | holds | none |
| 1.2 vertical rays | `t ↦ (x, e^{±t})` | `d((x,a),(x,b)) = abs(log(b/a))`; limits `∞` and `(x, 0)` | holds | none |
| 1.3 `CH` two points | `Λ = {0, ∞}` in `ℍ²` | imaginary axis, closed and convex | holds | none |
| 1.3 one point | `Λ = {∞}` | no line with both ends at `∞`; `Hull = ∅` | needs two points | non-example Check |
| 1.3 half-space description | `Λ = ℝ̂` boundary circle of a vertical plane in `ℍ³` | intersection of the two half-spaces bounded by that plane: the plane | holds | none |
| 1.3 `n = 1` comparison | `TauCeti.UpperHalfPlane.idealConvexHull` | defined as intersection of closed half-planes containing the set at infinity | agrees with the half-space item | none |
| 2.1 critical exponent finite group | trivial group | `P(s) = 1` for all `s`; `δ = inf [0, ∞) = 0` | holds | none |
| 2.1 free group | `F₂` on 4-regular tree | `N(n) = 2·3ⁿ − 1`; `P(s) < ∞` iff `3e^{−s} < 1`; `δ = log 3 ≈ 1.0986` | holds | none |
| 2.1 base point | `ℝ`, `Γ = ℤ`, `o = 0`, `o′ = 1/2` | `P(s, 0) = coth(s/2)`; `P(s, 1/2) = Σ e^{−s abs(n)} = coth(s/2)`; within `e^{±s}` | holds | filed Check 3 direction corrected |
| 2.1 orbit growth | `ℤ` on `ℝ` | `N(R) = 2⌊R⌋ + 1`, `R⁻¹ log N → 0 = δ` | holds | none |
| 2.1 not metrically proper | infinite group acting trivially | `N(0) = ∞`, `P(s) = ∞`, `δ = ∞` = limsup | holds | none |
| 2.1 scaling | `⟨z ↦ z + 1⟩` on `ℍ²` | `δ = 1/2`; metric `×2`: `δ = 1/4` | holds | Check added |
| 2.2 convex core cyclic | translation length `ℓ = log 2` (`z ↦ 2z`) | axis `iℝ_{>0}`, quotient a circle of length `log 2` | holds | none |
| 2.2 parabolic | `⟨z ↦ z + 1⟩` | `Λ = {∞}`, one point | no core | non-example Check |
| 2.3 rank real | `PSL₂(ℤ)` cusp | `cosh d(i, i + n) = 1 + n²/2`, `Σ (n²)^{−s}`-type, `δ = 1/2`, `k = 1` | holds | none |
| 2.3 rank complex | Heisenberg lattice in `H²_ℂ` | Cygan ball volume `r⁴`, `d ≈ 2 log r`, `N(R) ≍ e^{2R}`, `δ = 2`, `k = 4` vs Hirsch length `3` | holds | none |
| 2.3 normalization | `ℍ²` Killing metric `2(dx² + dy²)/y²` | distances `×√2`, `δ = 1/(2√2)`, `2δ = 1/√2 ≠ 1` | normalization needed | Conventions witness `√8` vs `2` |
| 2.3 no cusps | cocompact `Γ` | `k_max = k_min = δ_Γ` by Khalil's convention | convention stated | added to the definition |
| 2.4 conformal density sign | `ℝ`, `ν_x = e^{sx}δ_{+∞}` | `ν_y/ν_x = e^{s(y − x)} = e^{sβ_{+∞}(x, y)}` | holds | Conventions witness |
| 2.4 Poisson kernel | `ℍⁿ` ball, `x = rξ` | `P = ((1 + r)/(1 − r))^{n−1} = e^{(n−1)d(0, x)}` | holds | none |
| 2.4 trivial group dimension `0` | any `ν` | `ν_y = e^0 ν_x` | constant family | none |
| 2.4 zero family | `ν_x = 0` | would be a density of every dimension | excluded | "nonzero" in the definition (Rob03) |
| 2.4 normalization of Patterson's measures | `PSL₂(ℤ)` on `ℍ³`, `o = (0,1)`, `x = (i,1)` | `e^{β_ξ(o,x)} = (ξ² + 1)/(ξ² + 2)`; `ν_x(ℝ̂) = (1/π)∫dξ/(ξ² + 2) = 1/√2` | masses vary | normalize by the series at `o` |
| 2.5 Hopf flow | `ℝ`, line `a + t` | coordinates `(+∞, −∞, a)`, flow `a + τ` | holds | Conventions witness |
| 2.5 Hopf on `ℍ²` | `c(t) = ie^{t + τ}`, `o = i` | `β_0(ie^τ, i) = τ` | holds | Check |
| 2.6 base point independence | general | `e^{δβ(o′,o)}·e^{δβ(o,o′)} = 1` | holds | none |
| 2.6 flow factor | `ℝ`, `μ_x = e^{s₁x}δ_{+∞}`, `ν_x = e^{−s₂x}δ_{−∞}` | density `e^{(s₁ − s₂)a}`; pushforward `e^{(s₂ − s₁)τ}` times it | invariant iff `s₁ = s₂` | Khalil's general claim not adopted |
| 3.1 proximal | `diag(2, 1, 1/2)`, `diag(2, 2, 1/4)`, rotation by `π/2` | moduli `2>1>1/2`; `2=2>1/4`; `1=1` | as filed | none |
| 3.1 exterior power | `Λ² diag(2, 2, 1/4)` | `4, 1/2, 1/2` | proximal | none |
| 3.1 eigenvalue in `K` | real `g` with moduli `2 > 1` | top eigenvalue real (`±2`) | holds | API |
| 3.1 inverse | `diag(2, 1, 1/2)⁻¹ = diag(1/2, 1, 2)` | moduli `2, 1, 1/2`: `1`- and `2`-proximal | `i ↔ d − i` holds | API |
| 3.1 `p`-adic | `diag(p, 1)` over `ℚ_p` | moduli `1/p` and `1`; attracting line `ℚ_p e₂` | holds | Check |
| 3.1 attracting fixed point | unipotent `[[1,1],[0,1]]` | `uⁿ[−n : 1] = [0 : 1]` | pointwise but not uniform | uniform definition; non-example Check |
| 3.2 limit cone | `⟨diag(e, 1, e⁻¹)⟩` | `μ(γⁿ) = abs(n)(1, 0, −1)` | ray | none |
| 3.2 finite `Γ` | trivial group | `μ(Γ) = {0}` | `{0}` | none |
| 3.2 `ι` | `SL₃`, `(1, 0, −1)` | `ι(a) = (−a₃, −a₂, −a₁) = (1, 0, −1)` | invariant | Check |
| 3.3 growth indicator finite `Γ` | trivial group | every `τ_C = −∞` | `−∞` off `0` | none |
| 3.3 rank one | `⟨diag(2, 1/2)⟩ ⊂ SL₂(ℝ)` | `‖μ(γⁿ)‖ = abs(n)·const`, `δ = 0`, `ψ = 0` on the ray, `−∞` on the other half | holds | Check |
| 4.1 Dirac at normal | `N = {±I}` in `SL₂(ℝ)` | `c_g(N) = N` | invariant | none |
| 4.1 `Sub(ℝ)` | `aℤ` | `a → 0`: `ℝ`; `a → ∞`: `{0}` | `[0, ∞]` | none |
| 4.2 normal `Λ` | `ℤⁿ ⊂ ℝⁿ` | `φ` constant | `δ_{ℤⁿ}` | none |
| 4.2 normalizer statement | `H ⊲ G`, `g ∉ H·Z_G(H)` | conjugation by `g` need not preserve `ν_Λ` | precise statement `H·Z_G(H)` | filed clause made precise |
| 4.3 `δ_g` | `g = diag(2, 1/2)`, `⟨g⟩` | `g⟨g⟩g⁻¹ = ⟨g⟩`; `k⟨g⟩k⁻¹ ≠ ⟨g⟩` for rotation `k` | stationary, not invariant | none |
| 4.4 conjugate limits | `ℤ` in `x ↦ ax + b` | conjugates `tℤ`; limits `tℤ`, `ℝ`, `{1}` | filed check incomplete | Check corrected |
| 4.5 two forms | `ℤ` in the affine group; centre of `SL₂(ℝ)` | `tℤ → {1}`; `{±I}` meets `C = {−I}` | not confined; confined | none |
| 4.5 Fraczyk–Gelander form | Lie groups, no small subgroups | first power of `h_n` leaving `U₀` lies in `Ū₀Ū₀ ∖ U₀` | equivalent | API with route |
| 5.1 chamber complex | two triangles sharing a vertex | `#(C ∩ D) = 1 < 2` | not adjacent | none |
| 5.1 `d = 0` | two vertices | `#(C ∩ D) = 0 = d` | adjacent with the empty panel | Conventions witness and Check |
| 5.2 thickness | `C_n`; Heawood; tetrahedron | degrees `2`; `3`; each edge in `2` triangles | thin; uniform `3`; thin | none |
| 5.2 EK24 "thick" | tree of degrees `3, 4` | at least `3`, not uniform | thick, not EK24-thick | Check |
| 5.3 type function | line at `ℤ`, translation by `1` | `n ↦ n mod 2` changes | not type-preserving | none |
| 5.3 triangle | three vertices, two types | pigeonhole | none exists | none |
| 5.3 Bruhat–Tits | `diag(ϖ, 1)` | `ω(det) = 1`, odd | swaps types | none |
| 5.4 Coxeter complex | `S₃` | `6` chambers, `3 + 3` vertices | hexagon | none |
| 5.4 `W = ℤ/2` | `S = {s}` | `W/W_∅` two vertices | two points, `d = 0` | none |
| 5.5 walls | `T = ℤ`, `W = {±1}` | fixed point of `x ↦ −x + n` is `n/2` | walls `(1/2)ℤ` | none |
| 5.5 coweight lattice | `P^∨ ⋊ S₃`, type `A₂` | `cα^∨ ∈ P^∨` forces `2c, −c ∈ ℤ`, so `c ∈ ℤ`; index `3` | not reflection-generated | non-example Check; KL97 form added |
| 6.1 building | `(q+1)`-tree, `q = 2` | `3` edges per vertex; lines `≅ Σ(D_∞)` | thick, type `Ã₁` | none |
| 6.1 Coxeter complex as building | `Σ(S₃)` with one apartment | thin; (B1), (B2) trivially | thin building of type `(S₃, S)` | general form added |
| 6.2 residues | Fano building | each point on `3` lines | `7 + 7` residues of `3` chambers | none |
| 6.2 `J = S` | spherical building | whole set; no simplex of cotype `S` | simplicial description for `J ⊊ S` | reworded |
| 6.3 strongly transitive | cyclic translation of the tree | preserves only its axis | not transitive on lines | none |
| 6.4 Davis realization | `D_∞`, `W = ℤ/2`, free Coxeter group on 3 | subdivided tree; segment of `2` edges; subdivided `3`-regular tree | as filed | none |
| 7.1 EB4 | tree, charts without type condition | `t ↦ t − 1 ∉ {±x + 2n}` | fails | atlas specified |
| 7.1 thickness | `ℝ`, one apartment | each wall bounds `2` half-apartments | not thick | Check |
| 7.2 subsector | `Δ = [0, ∞)²`, `y = 0`, `y′ = (1, 2)` | `y′ ∈ Δ`, `y′ + Δ ⊆ Δ` | holds | none |
| 7.2 KL97 terms | walls `(1/2)ℤ`, `y = 1/4` | no wall at `1/4`, `W_aff(1/4)` trivial | KL97 sectors at `1/4` are `ℝ` | Check |
| RSLG addition, Jordan projection | `diag(2, 1, 1/2)`; rotation; `[[1,1],[0,1]]` | `(log 2, 0, −log 2)`; `0`; `0` while `μ(uⁿ) ≈ 2 log n` | as specified | contract Checks |

## Notions moved down from later roadmaps

None. No roadmap later in the merge order owns a notion this roadmap needs. The Jordan projection
goes the other way: it is an addition to RealSemisimpleLieGroups, which is on main.

## Proposed Part IIs

None. The theorems the filed text leaves out (Patterson–Sullivan theory, Benoist and Quint, Stuck–
Zimmer, structure of buildings) are the subject of later roadmaps that would cite these sections; no
existing roadmap is extended in its own direction.

## Gaps and supplier additions

- `gap:jordan-projection`, supplier `RealSemisimpleLieGroups`, section *Layer 2: real rank, restricted
  Weyl group, hyperbolic elements and real forms* (a new section at the end of the layer, §2.6). Needs:
  the Jordan decomposition of an element of a connected Lie group with semisimple Lie algebra and its
  Jordan projection to the closed chamber, with the API and Checks listed in the README's supplier
  contract (Qui02, §§II.2.4–II.2.5). Needed by 3.1 and 3.2. On `*Needs:*` lines it is cited in the
  title form "RealSemisimpleLieGroups Layer 2 (its section on the Jordan projection, which this roadmap
  adds)"; the supplier contract writes `RealSemisimpleLieGroups §2.6`. No open pull request adds a
  §2.6 to RealSemisimpleLieGroups (`roadmaps overlaps RealSemisimpleLieGroups`: only #6774, which adds
  §5.8).

## Ownership and overlaps

Ownership was checked against main, the 89 board roadmaps listed in `open-pull-requests.md`, the 450
open roadmap pull requests (`roadmaps grep`), and the board's packages, by object:

- "invariant random subgroup", "stationary random subgroup", "confined subgroup", "Jordan projection",
  "growth indicator", "Busemann cocycle", "asymptotic boundary", "strongly transitive", "Weyl sector",
  "thick building": no match anywhere.
- "Bowen–Margulis–Sullivan": no match. "conformal density": GeometricallyFiniteKleinianGroups §11.2
  (`ℍ³`, Kleinian groups), recorded as a narrower form in Downstream consumers.
- "critical exponent": GeometricallyFiniteKleinianGroups §11.1 (`ℍ³`); other hits are uses.
- "chamber complex", "Coxeter complex": uses only (FiniteReductiveGroups, TensorProductCombinatorics,
  SmoothRepresentationsOfLocalGroupsPartII), no definition.
- "Davis complex": RightAngledArtinGroupsAndSpecialCubeComplexes and CATZeroCubeComplexes (open,
  kim-em) use the cubical Davis complex of right-angled Coxeter groups; not the realization of a
  building.
- "Euclidean building": mentions only.
- "Busemann function": ContinuousRankLatticesAndFiltrationsPartII and LatticeSystemsWithRealScalingAndPlaces
  use Tau Ceti's `TauCeti.busemann` with the same sign remark; no cocycle at ideal points.
- Board packages: no package defines any of these notions (system `grep` over all 2072 package
  folders; the hits are category-theoretic "limit cones" and a KL97 reference).

The census claim that no roadmap states the 28 definitions is stale for two of them, CAT(κ) and
asymptotic rays, which are cited.

## Merge order and suppliers

`gate --candidate` places this roadmap after HigherTeichmullerTheoryDictionary (position 517). Its
suppliers that are not on main:

- HigherTeichmullerTheoryDictionary (#6376), in the merge order at 517: §§3.1, 3.2, 5.1, 5.2 and its
  Conventions.
- CATZeroSpacesPartII (#7160), GromovHyperbolicGroups (#7168) and LatticesInLieGroups (#7217): open
  new-roadmap pull requests by another author, not in the merge order. They must merge, or enter the
  merge order, before this roadmap. The depcheck does not flag them; they are named here for the
  maintainers. None of them cites this roadmap, so there is no cycle.

## Sources

No source was fetched in this job; every work cited was already in `sources.toml` from the triage.
The manifest's `locator` and `cited_for` fields were updated to the design's sections and locators.
Locators were checked in the worker's extractions: Kha26 (§2.1 p. 7, §2.3 p. 8 with (2.1)–(2.2),
§3 after (3.1) p. 10, §3.1 p. 10; Kha26 lines 313–513), Rob03 (§1A p. 7, §1B pp. 9–10, Théorème 1.1
p. 10, §1C pp. 11–13; printed page = marker − 6; Rob03 lines 280–620), Sul79 (§1 pp. 173–176,
construction (6) p. 175, Theorem 1 p. 176; printed page = marker + 169; Sul79 lines 115–225), Qui02
(§§II.1.1, II.2.4–II.2.7, III.1.2; cited by section, the author's copy paginates differently from the
journal; Qui02 lines 193–664, 1251–1294), LWW26 (§1 display before Theorem 1.4; §2.2 p. 9; LWW26 lines
210–217, 409–429), Tso26 (§2 p. 3; Tso26 lines 100–107), FG23 (§1.2, Theorem 1.9 and the sentence
after it, §2.3; FG23 lines 55–102, 145–150), Gel18 (§1, Definition 2.1, §2.1 items (1)–(2), p. 4; Gel18
lines 18–27, 112–126), AGV14 (Definition 2; AGV14 lines 62–64), GL23 (§1 p. 2; GL23 lines 86–89), EK24
(§5.1, Definitions 5.1, 5.2, 5.8, 5.13, Example 5.4, pp. 21–22; EK24 lines 1080–1151), KL97 (§4.1.1
pp. 149–150, §4.1.2 pp. 150–151; printed page = marker + 113; KL97 lines 1319–1389), Dav08 (Theorem
4.1.6 p. 45, Example 5.2.7 p. 68, §7.2 pp. 125–126, §18.1 pp. 328–330, §18.2 p. 336, §18.3 p. 338;
Dav08 lines 2018–2027, 2877–2887, 5232–5288, 13177–13260, 13476–13488, 13556), OP25 (Main Corollary
p. 2, §4; OP25 lines 60–62, 292–294), Bis25 (pp. 6, 24, 28; Bis25 lines 187–209, 897–904,
1010–1026), Sta24 (§1; uses KL97's definitions, no "Weyl sector").

Sources not read: AB08 and BH99, settled as uncertified and cited by chapter (AB08 Chapters 3–6,
Theorem 4.131 only as EK24 cites it; BH99 Part II, Chapter 8). No `needs-references.toml` is written:
nothing is missing.

## Checks run

- `gate --candidate … --only NonpositiveCurvatureAndDiscreteGroupsDictionary`:

  ```text
  candidate: NonpositiveCurvatureAndDiscreteGroupsDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
  depcheck: 88 roadmaps, 360 edges, 0 problem(s)
  ```

  No UPWARD or CYCLE line.
- `gate --sections …`:

  ```text
  sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HigherTeichmullerTheoryDictionary (#6376 at 7263ed5); GromovHyperbolicGroups (#7168 at b78d487); LatticesInLieGroups (#7217 at 6d68aca)
  sections: 0 finding(s) against 8ea83c6325cc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  The check does not read CATZeroSpacesPartII's head: a copy of the README with the nonexistent
  `CATZeroSpacesPartII §3.97` on a `*Needs:*` line also gave 0 findings. On a scratch tree with main's
  suppliers and the heads of the four open-PR suppliers, the content repository's reader
  (`gen_umbrella.Tree.refs`) resolves all 68 CATZeroSpacesPartII citations, reports `§3.97` as
  unresolved in the negative control, and reads the own ids of every `*Needs:*` line exactly as
  written. Its only unresolved citation is `RealSemisimpleLieGroups §2.6` in the supplier contract
  prose, the addition this roadmap makes.
- `validate_plan`: no problems. `design_summary`: 7 layers, 28 targets, 107 tests, 1 gap (1 for
  suppliers). `gates.readme_targets`: 28.
- Worker sign check (`depgraph.sign_problems`): none. Scans (`scan_process_residue`, `scan_latex`,
  `scan_pr_numbers`, `scan_private_paths`, `scan_layer_ids`, `scan_target_ids`): none.
- `roadmaps resolve`: no cross-roadmap citation or Lean name found nowhere. Library names were also
  checked by hand at the pins (Mathlib `9a422c5`, Tau Ceti `f98bd9c`); `IsOpenEmbedding` was corrected
  to `Topology.IsOpenEmbedding`.

## End goal

The filed "Why it matters" names no end goal (it counts papers that need the definitions), and no
consumer roadmap names one. The Summary names none.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Critical exponent of a discrete group | §2.1 | reworded: stated for every isometric action (filed setting a special case); Check 3 plain slip corrected (the displayed inequality gives the lower bound; the upper bound uses it with `o`, `o′` exchanged) |
| Proximal element | §3.1 | reworded: over fields complete for an absolute value (local fields included); "attracting fixed point" made precise (uniform); the Jordan projection is the filed addition to RealSemisimpleLieGroups |
| Limit cone | §3.2 | same; for subsets of `G` in HigherTeichmullerTheoryDictionary's class, which contains the filed connected semisimple groups with finite centre |
| Growth indicator function | §3.3 | same |
| Invariant random subgroup | §4.1 | same; discreteness as "almost every subgroup is discrete" |
| Lattice invariant random subgroup | §4.2 | reworded: for closed subgroups with an invariant probability (lattices included); "invariant whenever the ambient conjugation preserves it" made precise as invariance under `H·Z_G(H)` |
| Discrete stationary random subgroup | §4.3 | reworded: the equation `ν = ∫ g_*ν dμ(g)` read through continuous functions, setwise for second countable `G` |
| Conjugate limit of a subgroup | §4.4 | same; Check 1 corrected as a plain slip (the conjugates `tℤ` are themselves conjugate limits) |
| Confined subgroup | §4.5 | same |
| Rank of a parabolic fixed point | §2.3 | same; Khalil's convention `k_max = k_min = δ_Γ` without cusps added to complete the definition |
| Conformal density | §2.4 | reworded: nonzero measures (as Roblin); Patterson's construction made precise (normalization by the series at the base point, the slowly growing weight) |
| Bowen–Margulis–Sullivan measure | §2.6 (with §2.5) | reworded: built from the product measure `m_{μ,ν}` on the space of geodesic lines of a proper CAT(−1) space, `T¹H` in the Riemannian case (2.5); the quotient by unfolding; finiteness for geometrically finite groups a cited remark |
| Asymptotic geodesic rays | cited: CoarseGeometryOfGroupsDictionary §3.2 and CATZeroSpacesPartII §12.1 | the definition, the equivalence relation and the bounded-distance form are CoarseGeometryOfGroupsDictionary §3.2 (which defines asymptoty by finite Hausdorff distance and proves the bounded form); the ray from each base point is CATZeroSpacesPartII §12.1; the three filed Checks are Checks of §1.1 |
| Asymptotic boundary | §1.2 | reworded: the visual boundary with the cone topology is cited (CoarseGeometryOfGroupsDictionary §3.2, CATZeroSpacesPartII §12.2); the asymptotic boundary of a subset is defined for every bordification |
| CAT(κ) space | cited: CATZeroSpacesPartII §3.1 | `IsCATSpace κ X` is the filed definition, read on two sides through a common vertex; filed Check 1 is its `isCATSpace_zero_iff`, Check 3 its §§3.3–3.4 (rescaling, trees), and Check 2 (the octant) is the Conventions witness here |
| Hyperbolic convex hull | §1.3 | same: the closure of HigherTeichmullerTheoryDictionary §5.2's `Hull`, with the three filed characterizations as API |
| Convex core | §2.2 | same |
| Busemann function | §1.1 | same; independence of the ray proved here |
| Chamber complex | §5.1 | reworded: the empty panel for `d = 0` |
| Thickness of a chamber complex | §5.2 | same |
| Euclidean Coxeter complex | §5.5 | same (the filed `T ⋊ W` form); Kleiner and Leeb's reflection-generated form added beside it |
| Building | §6.1 | same (the filed thick form is "building"); buildings of type `(W, S)`, thick or not, added beside it; filed Check 4 kept, with the added clause that the Coxeter complex is a thin building of its type |
| Type function of a chamber complex | §5.3 | same |
| Residue of a building | §6.2 | reworded: the simplicial description for `J ⊊ S` (no simplex has cotype `S`) |
| Strongly transitive action on a building | §6.3 | same |
| Apartment of a Euclidean building | §7.1 | reworded: Kleiner and Leeb's axioms EB1–EB4 stated; the filed "any two points lie in the image of one chart" is the consequence of EB3, stated as API; Check 2's atlas specified |
| Weyl sector | §7.2 | same; KL97's terminology recorded in the API and a Check |
| Davis realization of a building | §6.4 | same; for buildings of type `(W, S)`, which include the Coxeter complex |

Citations of the filed "Builds on" line, carried: RealSemisimpleLieGroups §§2.3–2.4 (in the
addition), §4.4, §5.5, §§5.3, 5.6, 5.7 and Layer 5; the Jordan projection after §2.4 (the addition);
CoarseGeometryOfGroups, now CoarseGeometryOfGroupsDictionary on main (§§2.2, 3.2, 3.3, 5.3, 5.4);
CATZeroSpaces (§§1.3, 2.1, 3.1, 3.3, 5.2; it has Busemann convexity, not Busemann functions);
HyperbolicDynamicsAndThermodynamicFormalism §§9.3 and 10.4; GeometricTopology §7.1;
FuchsianOrbifoldsPartII §0.2; ReductiveGroupsPartII RG2.1.4 and RG2.2 (instances); ArithmeticKTheory
§3.2; DistanceRegularGraphsCodesAndPolygons (its thickness is in its Conventions and Layer 8);
ReflectionInvariantTheory §3.1; RepresentationTheory/RootSystems and KleinianGroups (Scope);
PolyhedralAndCubicalComplexes, now PolyhedralAndCubicalComplexesDictionary (Scope: its §3.1 is not
needed); order complexes (Tau Ceti `TauCeti.AbstractSimplicialComplex.orderComplex`). The filed
"AdelicAlgebraicGroups §3.4 (lattices in locally compact groups)" is a plain slip: §3.4 is adelic
reduction; lattices are Tau Ceti's `Subgroup.IsLattice` with ProbabilisticAndMetricNumberTheory
§4.9a and LatticesInLieGroups §1.1, and AdelicAlgebraicGroups Layer 3 is named in Scope for
arithmetic lattices.

## Beyond the filed text

- Supporting sections: §2.5 (space of geodesic lines, flow, Hopf coordinates) and §5.4 (the
  simplicial Coxeter complex).
- Generalizations beside the filed statements: critical exponent of any isometric action;
  conformal densities on proper CAT(−1) spaces; the product measures `m_{μ,ν}` and their flow factor;
  proximality over complete valued fields and `Θ`-proximality on `G/P_Θ`; the invariant random
  subgroup of a closed subgroup with an invariant probability; buildings of type `(W, S)`;
  reflection-generated Euclidean Coxeter complexes.
- Proved API not in the filed text: independence of the Busemann cocycle from the ray;
  `CH(Λ_Γ)` as the smallest closed convex invariant set; the Fraczyk–Gelander form of confinement in
  groups without small subgroups; uniqueness of type functions up to permutation; subsectors within one
  chart.
- Added Checks: the max-norm plane (1.1); the semicircle (1.2); one ideal point (1.3); scaling (2.1);
  the parabolic group without core (2.2); the line and the normalization of Patterson's measures (2.4);
  Hopf coordinates on `ℝ` and `ℍ²` (2.5); the flow factor on `ℝ` (2.6); `ℚ_p` and the unipotent (3.1);
  rank one (3.3); `SL₂(ℤ)` (4.2); `d = 0` (5.1); EK24's thickness (5.2); the coweight lattice and the
  Bruhat–Tits apartment (5.5); the tree's atlas and thickness of `ℝ` (7.1); KL97 at `1/4` (7.2).
- Statements about the literature, each from a source opened: EK24's nonstandard "spherical, affine,
  hyperbolic" and its uniform "thick"; EK24's third building axiom without the shared chamber;
  Khalil's flow-invariance claim for unequal dimensions (Rob03 §1C gives the factor); Stadler's paper
  uses KL97's definitions and not the term "Weyl sector".

## Doubts about the filed text

- *Euclidean Coxeter complex.* The filed `W_aff = T ⋊ W` with any `W`-invariant `T` admits groups not
  generated by reflections (the coweight lattice of type `A₂`), while Kleiner and Leeb's Euclidean
  buildings, which the filed text invokes for apartments, need reflection-generated groups. The filed
  definition is kept; the reflection-generated form is added and used for Euclidean buildings.
- *Building and Davis realization.* The filed building is thick, while the filed Davis realization is
  applied to the Coxeter complex, which is thin (as filed Check 4 itself says). Both are kept; the
  general building of type `(W, S)` is added so that the Davis realization applies.
- *Kleiner–Leeb's axioms.* The filed "among them that any two points lie in the image of one chart" is
  not one of KL97's axioms; it follows from EB3.
- *Weyl sector.* The filed term "Weyl sector" for `f(y + Δ)` at an arbitrary `y` differs from KL97's
  "Weyl sector with tip `p`" except at special points. Kept as filed, with the comparison stated.
- *Plain slips corrected:* critical exponent Check 3 (inequality direction), conjugate limit Check 1
  (omits the conjugates as limits), "AdelicAlgebraicGroups §3.4" (wrong section).
- *Statuses.* The filed text gives no statuses (no formal developments named); nothing to report.

No text read in this job asked for any action outside the job.
