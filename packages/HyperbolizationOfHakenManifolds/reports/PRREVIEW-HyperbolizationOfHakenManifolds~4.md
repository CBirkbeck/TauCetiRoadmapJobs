# Review of HyperbolizationOfHakenManifolds (pull request #7252 at 6d116c2)
**Verdict:** needs changes

**Summary.** All five findings of the previous review are repaired, and no false statement was found in the mathematics this round. Two findings remain, both about ownership and supply, both P2. First, sixty needs cite seven roadmaps that are not on main, so those sections cannot be scheduled. Second, Layers 1, 2 and 9 state as their own several results that roadmaps on main, Tau Ceti and one open roadmap already state. There are four small corrections, one format note, one question for the author and three points for the human reviewers.

## R01 (P2) — Sixty needs cite seven roadmaps that are not on main, so the sections that carry them cannot be scheduled

**Why it matters.** The repository schedules work from the `*Needs:*` lines and resolves a cited roadmap only among the roadmaps of its tree. For these sixty citations it finds no roadmap of that name, so the roadmap cannot be merged or scheduled section by section until they resolve.

**How I know.** The citations by supplier, none of which is on main:

- GeometricallyFiniteKleinianGroups: 25
- TamenessAndTheCoveringTheorem: 12
- CharacteristicSubmanifoldsOfThreeManifolds: 9
- GeometricConvergenceOfHyperbolicManifolds: 7
- ResidualFinitenessAndSubgroupSeparability: 4
- GeometricTopologyPartII: 2
- GeometrizationAndItsConsequences: 1

The first is at line 268 (1.4, Selberg's lemma) and the last in 11.6; nearly every section from 3.3 on carries one. Every cited section does exist at the head of its own open pull request, and states what is used. The defect is only that the supply is not yet on main.

**Smallest change.** Two routes, which can be mixed:

- Repoint what main already states. Selberg's lemma is BallQuotientsAndComplexHyperbolicLattices §6.3 on main, with the torsion-free form in characteristic 0. That serves 1.4, 5.5, 7.2 and 10.1 once the passage from `GL` to `PSL(2, ·)` is added: take the preimage in `SL(2, ·)`, four lines.
- For the rest, either hold the pull request until the supplier is on main, or state the statement used in a section of this roadmap, with a sentence saying in which roadmap and layer it belongs.

I found no owner on main for geometric finiteness, `AH(G)`, tameness or pared manifolds. KleinianGroups on main stops at Dirichlet domains and covolumes.

## R02 (P2) — Layers 1, 2 and 9 state as this roadmap's own five results that main, Tau Ceti or an open roadmap already states

**Why it matters.** An object with two owners gets formalised twice, or with two sets of conventions. The scope section claims "Teichmüller spaces … for finite-type surfaces" and "the equivariant Dehn's lemma, loop, sphere, annulus and torus theorems" outright, and none of the roadmaps below is cited.

**How I know.**

- **1.1, uniformization of punctured surfaces** ("extending TeichmullerGeometry §4.5 by the same route", line 174). ComplexCurveModuli §0.4 on main opens by saying it owns finite-type uniformization for every stable punctured component, and constructs the complete finite-area metric of curvature −1 in each conformal class.
- **1.1 and 1.2, `Teich(S)` for punctured `S`.** MappingClassGroupsAndCanonicalRepresentations §2.3 on main proves, for `2g − 2 + n > 0`, that `T(g, n)` is a contractible complex manifold of dimension `3g − 3 + n` on which the pure mapping class group acts properly discontinuously, by Fenchel–Nielsen coordinates identifying it with `ℝ^{6g−6+2n}`. Sections 1.1 and 1.2 ask for the same three statements (lines 177–180 and 206–208).
- **1.3, the collar lemma** (line 225). ComplexCurveModuli §6.2 on main proves the cusp and geodesic collar coordinates, the collar-width formula and the disjointness of short simple geodesics.
- **2.5, the mapping torus** (line 366). `M_φ` is defined by hand as a quotient of `S̄ × [0, 1]`. Tau Ceti has `TauCeti.MappingTorus` (`TauCeti/Topology/MappingTorus/Basic.lean`), and GraphManifolds §3.4 on main proves from it that the mapping torus of a periodic orientation-preserving homeomorphism is Seifert fibred, which is one direction of 2.5's first equivalence.
- **9.2, the equivariant disc and sphere theorems** (line 1194). MinimalSurfacesInThreeManifolds, an open roadmap, has them as its §6.4 (the equivariant Dehn's lemma and loop theorem, Meeks–Yau, for the whole boundary) and §6.6 (the equivariant sphere theorem). The form of 9.2 relative to an invariant subsurface `F`, and its annulus and torus theorems, are not there.

**Smallest change.**

- In 1.1–1.3, cite ComplexCurveModuli §§0.4 and 6.2 and MappingClassGroupsAndCanonicalRepresentations §2.3 on the `*Needs:*` lines, and say in one clause what each section adds. That is: the full group `Mod(S)`, properness of the marked length map, `Q(X)` and the Teichmüller metric, and Mumford's criterion.
- In 2.5, define `M_φ` as `TauCeti.MappingTorus` and cite GraphManifolds §3.4 for the periodic direction.
- In 9.2 and the scope list, name MinimalSurfacesInThreeManifolds §§6.4 and 6.6 as the owner of the disc and sphere theorems, and claim only the relative, annulus and torus forms.

Both roadmaps on main are earlier in the merge order, so the first two changes add no upward edge.

## C01 — Convention 3 says CharacteristicSubmanifoldsOfThreeManifolds §1.5 has the embedded-annulus wording; it has Thurston's

Convention 3 says its definition of pared acylindrical "differs from the embedded-annulus wording of CharacteristicSubmanifoldsOfThreeManifolds §1.5" (lines 111–112). At that roadmap's head, §1.5 defines pared acylindrical by `π₁`-injective maps of cylinders, as here, and carries the same pair-of-pants Check. The sentence would be true as "is that of CharacteristicSubmanifoldsOfThreeManifolds §1.5".

## C02 — The Schottky Check of 3.3 needs the axes fixed, not at bounded distance

The Check (line 479) takes `ρ_n(a), ρ_n(b)` loxodromic of translation length `n` "and axes at bounded distance", and concludes that the limit is the Cayley tree with edge length 1. If the axes cross at an angle `e^{−n/4}`, they are at distance 0 and fellow-travel for a length of about `n/2` (about `n/4` on each side of the crossing). After rescaling by `1/n`, the two limit axes then share a segment of length `1/2`, and the tree is not the Cayley tree of `{a, b}`. With two fixed distinct axes, independent of `n`, the Check holds.

## C03 — The route to the conjugacy theorem of 9.2 starts from a surface that the equivariant theorems above it do not supply

The route (line 1221) takes "an `H`-invariant hierarchy from the equivariant theorems above". Those theorems give equivariant compressing discs, spheres, annuli and tori. A closed hyperbolic `N` has none of these, so the first cut, along a closed incompressible surface whose translates are equal or disjoint, comes from none of them. The route sketch for the surface theorems (least PL area, exchange and roundoff) covers that case. Adding "a two-sided incompressible surface" to the list of surfaces in the statement would close the route.

## C04 — `metadata.toml` lacks `core = true`

The file has only `topic = "math.GT"`. The repository's README asks a roadmap in topology to add `core = true` after the topic, as GeometricTopology and TeichmullerGeometry do on main. Without the key, workers that pick core roadmaps pass this one over.

## N01 — Five targets cite a paper or a chapter without a theorem number

They are 3.1 (Culler–Morgan, two theorems), 3.2 (Bestvina–Feighn), 5.4 (Maskit, "the chapter on combination theorems"), 7.2–7.3 (Sullivan) and the first theorem of 8.1 (McMullen 1989). The other layers cite by number.

## Questions for the author

- Section 3.2 states the Bestvina–Feighn theorem with a splitting over an extension of "the stabilizer of a nondegenerate arc" by a cyclic group. Guirardel, in the remark after his Corollary 5.2, says his own result gives the full arc stabilizer and that this contrasts with Bestvina–Feighn's Theorem 9.5, where the group only fixes an arc. Is the full stabilizer intended? Section 6.1 needs only that the group is abelian-by-cyclic, which either form gives. I could not read Bestvina–Feighn (paywalled).

## Verified sound

Previous findings, each checked against this head:

- R01 (Andreev conditions): repaired. 10.2 (a) and 10.3 now read "angle sum at least `π`", and 10.2 has condition (c) with a two-part Check. 11.3 says why (c) holds for its balls.
- R02 (conjugacy on Seifert manifolds): repaired. 9.2 now assumes a finite-volume hyperbolic interior, and the `S × S¹` example is a Check.
- R03 (pseudo-Anosov limits): repaired. Convention 7 fixes the action; 2.4, the Check of 7.1 and the lemma in 7.4 use `[μ_u]` consistently.
- R04 (`AH` of a finite-volume manifold): repaired in the Checks of 5.1 and 6.2.
- R05 (two Checks): repaired in 2.5 (Klein bottle case) and 7.5 (Nil).
- C01–C04 and N01–N05: all applied.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.2 Thurston's compactification (sample) | Dehn twist witness against Thurston1998II Thm 2.2 and remark (lines 334–357) | `ℓ_{τⁿX}(ν) ≈ n·i(ν,γ)ℓ_X(γ)`; `i(cτⁿβ, ν) ≈ cn·i(β,γ)i(γ,ν)`; ratio 1 for `c = ℓ_X(γ)/i(β,γ)` | holds; source matches | none |
| 2.4 Nielsen–Thurston | `A = (2 1; 1 1)`; Convention 7's action | `A⁻ⁿβ/λⁿ → (i(β,μ_u)/i(μ_s,μ_u))μ_s`; `ℓ_{AⁿX}(β) ~ λⁿ` ⇒ `[μ_u]`; Thurston's Thm 2.5 has `μ_s` with the opposite action | holds | none |
| 2.5 mapping tori | `φᵏ` reversing `γ`; Thurston1998II Prop 2.6 | Klein bottle `K`; `π₁K → π₁M_φ` injective; `∂N(K)` not ∂-parallel since `π₁M_φ` contains free groups | holds | R02 (definition) |
| 3.1 real trees (sample) | `ℤ` on `ℝ`; `g²` fixing `x` | `ℓ(n) = |n|`; midpoint of `[x, gx]` fixed; dihedral actions have non-abelian `ℓ`, covered | holds; source unreadable | N01 |
| 3.2 splitting theorem (sample) | `ℤ³ → ℝ` injective | trivial arc stabilizers, no cyclic splitting; second alternative, over `ℤ²` | holds; relative form confirmed in Guirardel p. 3 | question |
| 3.3 Morgan–Shalen | axes crossing at angle `e^{−n/4}`, length `n` | overlap `≈ n/2`, rescaled `1/2` ≠ Cayley tree | Check imprecise | C02 |
| 3.4 divergent sequences (sample) | `G = ℤ`, translation `1/n`; bounded displacement | `ε_n = n`, limit trivial, not faithful; bounded ⇒ converges, faithful by Jørgensen–Chuckrow | holds | none |
| 4.3 length on `ML` (sample) | Fuchsian `ρ`; `(A, B)`-quasi-isometry | `ℓ_ρ = ℓ_X`; stable length gives `ℓ' ≤ Aℓ` | holds; Otal unreadable | none |
| 5.1 Checks | closed hyperbolic `M`; `S̄ × I` | `kΓ = ℚ(tr Ad)` non-real ⇒ `[ρ] ≠ [ρ̄]`; two points by Mostow; `S̄ × I` has an orientation-reversing map inducing the identity on `π₁` | holds | none |
| 5.3 Bers' inequality | Fuchsian; Thurston1998II Prop 1.3 | `½(1/ℓ + 1/ℓ) = 1/ℓ`; `ℓ_qf < 2ℓ_X` | holds; source matches | none |
| 5.4 combination (sample) | index convention; rank-two cusp at `∂S` | `B₂/H` is a boundary component of `Γ₁`; a `ℤ²` meeting `H` in `ℤ` is excluded, and `∂S` lies on annuli of `P` | consistent; Maskit unreadable | N01 |
| 6.2 compactness | Thurston1998I Thms 1.2, 7.1, pared (a)–(d) (lines 142–148, 1104–1125) | map-based acylindricity; `∂₀M = ∅` gives at most two points | holds; source matches | none |
| 6.3 bounded image | Kent Thms 41, 42 and proofs (lines 1862, 1905–1915) | hypotheses and the three-step route match | holds | none |
| 7.1 double limit | Thurston1998II Thm 4.1; `(φⁿX, φ⁻ⁿY)` | `ε_nℓ(ν_n) ≤ 2ε_nℓ_{X_n}(μ_n)/t_n → 0`; limit `([μ_u], [μ_s])` binds | holds | none |
| 7.2 conical full measure (Lean) | trivial and finite `Γ`; parabolic point; constant `γ_n` | `limitSet = ∅ ≠ univ`; `a = b` fails; constant `γ` impossible | holds | none |
| 7.3 Sullivan rigidity (sample) | quasi-Fuchsian; lattice | Beltrami differentials on `Ω` give `Teich × Teich`; lattice case is Mostow–Prasad | holds; Sullivan unreadable | N01 |
| 7.4 mapping tori (sample) | Thurston1998II Thm 0.1 and proof (lines 47–55, 836–880); Convention 7 | `ρ_n∘φ_* = qf(φ⁻ⁿ⁻¹X, φⁿ⁻¹X̄)`; `K = e^{2d(X, φX)}`; `χ(∂C) = 2χ(M_φ) = 0` | holds; source matches | none |
| 8.3 contraction | `S̄ × I` glued by `φ` | `τσ` an isometry; fixed point iff `φ` periodic | holds; McMullen unreadable | none |
| 9.1 gluing (sample) | double of acylindrical `M`; all components interval bundles | Fuchsian fixed point; mapping torus or semi-bundle goes to 7.4–7.5; McMullen-atoroidal excludes periodic and reducible | holds; Morgan unreadable | none |
| 9.2 conjugacy (sample) | `S × S¹`, `ℤ/5`, rotations `1/5`, `2/5`; closed hyperbolic `N` | `×2` on `ℤ/5` against `±1` on the centre; no disc, sphere, annulus or torus for the first cut | statement holds; route gap | C03, R02 |
| 10.1 patterns (sample) | vertex `(2,2,7)`; three `π/7` mirrors | order 28, an element of order 14; `+cos` eigenvalues 2.80, 0.099; Tits `1 − 2cos(π/7) = −0.80` | holds; Morgan unreadable | none |
| 10.2 Andreev | bipyramid with `2π/5` poles and `(π/2, π/4, π/4)`; with `π/2` poles and `(π/2, π/4, π/5)`; RHD Thm 1.4, Prop 1.5 | sums `13π/10`, `21π/20`, equator `π`; equator `19π/20`, (c) fails at `x`; (c) fails ⇒ 5 vertices | holds; source matches | none |
| 10.3 circles on surfaces (sample) | Thurston's notes 13.7.1–13.7.3, 13.6.5, pp. 13.48–13.61 | (ii) has `≥ π`; `l_k ∈ (max R, R_i + R_j]`; limit `−Σ(π − Θ) + 2πχ` | holds; every locator matches | none |
| 10.4 gluing realizations (sample) | no mirrors; ball with two discs | `Q` trivial gives 9.1; discs become whole components in `M̃`; Kent's introduction names the orbifold trick | holds; Morgan and McMullen unreadable | none |
| 11.1 hierarchies (sample) | genus-two handlebody; solid torus with annulus of winding `p > 1` | `Σg²`: 4→1→0 and 4→2→1→0; `p > 1` not pared (cylinder through `ℓ`) | holds; Morgan unreadable | none |
| 11.3 ball case | fine pattern on `S²`; component of `Zᵢ` | at least 8 faces; at least 6 faces; both more than 5, so not the bipyramid | holds | none |
| 11.4 pared (headline, sample) | pants `× I`; pants `× S¹`; solid torus, `T² × I` | `GF` a point; vertical annulus not into `P`; tube and cusp are convex of finite volume | holds | none |
| 11.5 closed Haken (headline, Lean) | Seifert over `S²(2,3,7)`, `e = 0`; `#check` | Haken, atoroidal, `ℤ² ≤ π₁`; excluded by `hS` and by the iff; binders match | holds | none |
| 11.6 torus boundary (headline, Lean) | open solid torus; `T² × ℝ`; compact `N` | both Seifert, excluded; compact excluded by `hnc` | holds | none |
| 11.7 totally geodesic (headline) | `P₀ × I` | figure-eight cylinder essential; double `P₀ × S¹` Seifert | holds | none |
| 1.1–1.3 Teichmüller space | `(g, n) = (0,3), (1,1)`; other owners | dimension 0 and 1; same statements in ComplexCurveModuli §§0.4, 6.2 and MappingClassGroupsAndCanonicalRepresentations §2.3 | true; owned elsewhere | R02 |
| 1.4 orbifolds | pentagon, square, `S²(2,3,7)`; notes 13.3.4, 13.3.6 | `1 − 5/4 = −1/4`; `0`; rigid | holds | none |

Citations of other roadmaps, resolved at main or at the head of the cited roadmap's open pull request:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | TeichmullerGeometry §§3.3, 4.5, 7.1–7.3 | yes | yes | closed surfaces; see R02 for punctured |
| 1.2 | TeichmullerGeometry §§2.1–2.4, 7.4, 7.5 | yes | yes | headings resolved |
| 1.3 | TeichmullerGeometry §§3.3, 7.1 | yes | yes | headings resolved |
| 1.4 | TeichmullerGeometry §8.4 | yes | yes | dimension of fixed loci |
| 1.4, 5.5, 7.2, 10.1 | ResidualFinitenessAndSubgroupSeparability §3.3 | yes | yes | read: torsion-free subgroups for `PSL(2, ℂ)`, `PSL(2, ℝ)`; not on main (R01) |
| 2.1 | TeichmullerGeometry §8.1 | yes | yes | heading resolved |
| 2.5 | GeometricTopology §§8.3, 8.4 | yes | yes | headings resolved |
| 3.1, 3.2 | FreeGroupsAndLimitGroups §§4.6, 9.2, 9.3 | yes | yes | headings resolved |
| 3.3 | GeometricTopologyPartII §2.1 | yes | yes | not on main (R01) |
| 3.3, 3.4, 5.1 | GeometricConvergenceOfHyperbolicManifolds §§2.1–2.3, 6.1 | yes | yes | §2.3 read; not on main (R01) |
| 3.3, 3.4, 6.1 | GeometricallyFiniteKleinianGroups §§1.4, 2.3 | yes | yes | not on main (R01) |
| 4.3, 6.2 | TamenessAndTheCoveringTheorem §3.3 | yes | yes | not on main (R01) |
| 4.3, 5.3, 5.4 | GeometricallyFiniteKleinianGroups §§4.3, 8.1, 10.1, 10.2 | yes | yes | not on main (R01) |
| 5.1, 5.2 | GeometricallyFiniteKleinianGroups §§4.3, 6.1, 6.2, 7.3, 7.4, 9.1–9.3 | yes | yes | §7.4 read: `Λ ≠ Ĉ` only, as 5.2 now says |
| 5.1 | GeometricTopology §7.2 | yes | yes | Mostow rigidity |
| 5.2, 6.2, 7.5, 9.2, 9.3 | GeometricTopology §§7.3, 8.3, 8.3.1 | yes | yes | §8.3.1 item 1 read |
| 5.2, 7.3 | TeichmullerGeometry §7.4 | yes | yes | heading resolved |
| 5.5, 11.3 | TamenessAndTheCoveringTheorem §8.4 | yes | yes | read: torsion-free, infinite covolume; both uses satisfy it |
| 6.1 | GeometricTopologyPartII §5.3 | yes | yes | read: dual essential surfaces |
| 6.1, 10.1, 11.1 | CharacteristicSubmanifoldsOfThreeManifolds §§1.5, 2.1 | yes | yes | §1.5 read (C01) |
| 6.3 | TamenessAndTheCoveringTheorem §§4.1–4.3, 7.5, 8.1 | yes | yes | not on main (R01) |
| 6.3 | GeometricConvergenceOfHyperbolicManifolds §2.4 | yes | yes | not on main (R01) |
| 7.2 | TamenessAndTheCoveringTheorem §§9.1, 9.4 | yes | yes | §9.4 read: no positive superharmonic function iff `Λ = Ĉ` |
| 7.2, 7.3, 7.4 | GeometricallyFiniteKleinianGroups §§2.1, 4.1, 7.3, 9.1 | yes | yes | Lean copies of §§2.1, 4.1 compared |
| 7.4 | TamenessAndTheCoveringTheorem §§1.4, 4.1 | yes | yes | not on main (R01) |
| 7.4 | GeometricTopology §§8.3, 8.3.1 | yes | yes | headings resolved |
| 7.5, 11.5, 11.6 | CharacteristicSubmanifoldsOfThreeManifolds §5.3 | yes | yes | read: torus theorem and the topological form of pared |
| 8.1 | GeometricallyFiniteKleinianGroups §7.1 | yes | yes | not on main (R01) |
| 8.3, 11.6 | CharacteristicSubmanifoldsOfThreeManifolds §6.4 | yes | yes | read: incompressible boundary |
| 9.1 | GeometricallyFiniteKleinianGroups §4.4 | yes | yes | not on main (R01) |
| 10.1 | CATZeroSpaces §4.2 | yes | yes | fixed point theorem |
| 10.1 | GeometricallyFiniteKleinianGroups §4.3 | yes | yes | not on main (R01) |
| 10.4 | FreeGroupsAndLimitGroups §§4.7, 4.9 | yes | yes | §4.9 read: finitely generated elliptic groups fix a vertex |
| 11.1 | GeometricTopology §8.3.1 | yes | yes | item 1 read |
| 11.5, 11.6 | GeometricTopology §§7.2, 7.3, 11.2 | yes | yes | headings resolved |
| 11.6 | GeometrizationAndItsConsequences §1.3 | yes | yes | read; `HasTorusEnds` copy identical |

- Downstream use: 11.5 closed Haken hyperbolization, 7 clauses: closed 3-manifold → Mathlib `ChartedSpace`, `IsManifold`, `CompactSpace`; connected → `ConnectedSpace`; orientable → `TauCeti.Orientable`; Haken → `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold`; atoroidal → `TauCeti.IsAtoroidal`; not Seifert → `TauCeti.IsSeifertFibered`; conclusion → `TauCeti.IsHyperbolic`.
- Downstream use: 11.6 torus boundary, 8 clauses: torus-ended → `HasTorusEnds` (GeometrizationAndItsConsequences §1.3, identical copy); noncompact → `CompactSpace`; irreducible → `TauCeti.IsSphereBoundsBall`; atoroidal, not Seifert, orientable, connected → as above; conclusion → `TauCeti.IsFiniteVolumeHyperbolic`.
- Downstream use: 11.4 pared uniformization, 6 clauses: pared `(M, P)` → Convention 3 and CharacteristicSubmanifoldsOfThreeManifolds §1.5; Haken → Convention 2 and GeometricTopology §8.3; not virtually abelian → GeometricallyFiniteKleinianGroups §2.3; geometrically finite → GeometricallyFiniteKleinianGroups §4.3; parabolics `= P` → 5.1; Kleinian manifold → GeometricallyFiniteKleinianGroups §6.1. Four of the six providers are not on main (R01).
- Source locators checked against the text: 39. Thurston1998II: Thm 0.1 and its proof, Prop 1.3 and remark, Thm 2.2 and remark, Props 2.3, 2.4, 2.6, Thms 2.5, 4.1. Thurston1998I: Thms 1.2, 7.1, pared (a)–(d), both definitions of acylindrical. Kent2010: Thms 3, 4, 41, 42 and proofs, the orbifold trick. RHD2007: Thm 1.4, Prop 1.5. ThurstonNotes13: 13.3.3–13.3.6, 13.6.1–13.6.5, 13.7.1–13.7.4, pp. 13.44–13.61. Guirardel2008: the relative form and the remark after Corollary 5.2.
- Library declarations opened at the pin: `TauCeti.IsAtoroidal`, `TauCeti.IsPeripheralTorus` (LowDimTopology/JSJDecomposition.lean); `TauCeti.IsSeifertFibered` (LowDimTopology/SeifertFibration.lean); `TauCeti.HyperbolicMetric`, `TauCeti.IsHyperbolic` (Geometry/Manifold/Riemannian/Hyperbolic.lean); `TauCeti.IsFiniteVolumeHyperbolic` (…/Hyperbolic/FiniteVolume.lean); `TauCeti.IsPossiblyNonorientableClosedHakenThreeManifold` (Geometry/Manifold/Haken.lean); `TauCeti.IsSphereBoundsBall` (Geometry/Manifold/Irreducible.lean); `TauCeti.MappingTorus` (Topology/MappingTorus/Basic.lean).
- Cross-roadmap citations resolved: 71 section ids in 12 roadmaps, every one to a heading, on main or at the open head. Copies of `HasTorusEnds`, `limitSet` and `IsConicalLimitPoint` compared with their owners' `Suggested.lean`: identical bodies.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings and nothing else. `#check @` of the seven declarations matches the README's binders, and none lost a hypothesis. The one-tactic probe (`rfl`, `trivial`, `simp`, `infer_instance`, `aesop`) closes none of the four theorems.
- Dependency check: `depcheck: 50 roadmaps, 173 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Section check: 60 lines, all of the form `UNRESOLVED: … <Roadmap> §x.y: no roadmap has that name`, for the seven roadmaps of R01; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Overlap check: read TamenessAndTheCoveringTheorem, GeometrizationAndItsConsequences, CharacteristicSubmanifoldsOfThreeManifolds, GeometricallyFiniteKleinianGroups, ScalarCurvatureAndHyperbolicVolume, TeichmullerGeometry, GeometricTopology, GraphManifolds; also ComplexCurveModuli, MappingClassGroupsAndCanonicalRepresentations, MinimalSurfacesInThreeManifolds, KleinianGroups. Shared: the hyperbolization statements of 11.5–11.7, owner GeometrizationAndItsConsequences §§3.5, 4.2, 5.3 (cited as owner here); finite-type uniformization and collars, owner ComplexCurveModuli; `T(g, n)`, owner MappingClassGroupsAndCanonicalRepresentations; mapping tori of periodic maps, owner GraphManifolds; equivariant disc and sphere theorems, owner MinimalSurfacesInThreeManifolds (R02).

Source independence: 22 passages compared with 6 sources (Thurston1998II, Thurston1998I, Kent2010, RHD2007, ThurstonNotes13, Guirardel2008), none shared beyond what the mathematics forces. The closest is the list of complementary regions in 2.3. Largest share of locators: Morgan 1984, 72 mentions among about 650 numbered locators and the whole of Layers 9–11. Contents compared with Morgan's section numbers as the README cites them, his text being unreadable: Layer 10 draws on §§5–6 and 14–15 and Layer 11 on §§4 and 16, with Theorem 14.2 placed after §15's results and §4 after both, as the needs of 10.4 and 11.3 force. Independent.

Research link: Layers 5–11 are the proof of Thurston's hyperbolization theorem for Haken manifolds as written by Morgan (1984), McMullen (1990), Otal (1996, 1998) and Kapovich (2001), with Thurston's compactness (1986) and double limit theorems. The line rests on the README's references and on Kent2010's introduction and §7.

Scope: mainstream mathematics — Morgan, *The Smith Conjecture*, Pure Appl. Math. 112, Academic Press 1984; Thurston, Ann. of Math. 124 (1986); McMullen, Invent. Math. 99 (1990); Otal, Surveys in Differential Geometry III, Int. Press 1998, and SMF/AMS Texts 7 (2001); Kapovich, Birkhäuser 2001. Venues read in Kent2010's bibliography; no source is the pull request author's.

## Not verifiable

- Morgan 1984: no legal copy. Covers every Morgan locator of Layers 9–11, including the sampled 9.1, 10.1, 10.4, 11.1 and 11.4.
- McMullen, *Iteration on Teichmüller space* and *Amenability, Poincaré series and quasiconformal maps*: the sources service did not accept the hosting page as the author's own. Covers 8.1–8.3, 10.4 and 11.7.
- Otal 1998 (publisher returned HTTP 403) and Otal's book on fibred manifolds: locators of 4.3, 7.4, 9.2, 9.3 and 10.1.
- Bestvina–Feighn 1995 (paywalled), Culler–Morgan 1987 and Skora 1996 (HTTP 403): 3.1, 3.2, 4.2.
- Sullivan 1981 (host in no licence class), Maskit 1988, Zimmermann 1982, Jaco–Rubinstein 1989, Hempel 1976, Fathi–Laudenbach–Poénaru, Penner–Harer, Waldhausen 1968: no legal copy. Covers 7.2, 7.3, 5.4, 9.2, 11.1 and 2.1.

Automatic checks set aside as false positives: the citation scanner read "McMullen, §6" in the second Check of 8.2, a section of McMullen's paper, as the name of a roadmap.

## Source issues

- **Misprint** in Thurston1998II at proof of Theorem 0.1, p. 19: the source says the pairs (φ⁻ⁿg, φⁿg) tend to (μ_s, μ_u); it should be (μ_u, μ_s), by its own Theorem 2.5; affects nothing.
- **Misprint** in Thurston1998II at Proposition 2.4, p. 10: the source says the second bound is on the length of "μ − 2"; it should be the length of μ₂; affects nothing.
- **Misprint** in ThurstonNotes13 at proof of Theorem 13.7.1, p. 13.60 (electronic version 1.1): the source says the sum of π − Θ(e) over a link of length five or more exceeds "eπ"; it should be 2π; affects nothing.

## For the human reviewers

- Sections 11.5–11.7 state again, with a proof free of Ricci flow, theorems that GeometrizationAndItsConsequences owns (§§3.5, 4.2, 5.3), and `Suggested.lean` restates 11.6. Whether the project wants the second proof is a scope decision (README lines 45–53).
- Seven suppliers are open pull requests (R01); the description lists them as merging first. Whether this roadmap waits for them or states their results itself is a scheduling decision.
- Not tested: Morgan 1984 carries the largest share of the locators and could not be read, so wording and arrangement were compared only against its section numbers as the README cites them.
