# Review of GraphManifolds (pull request #3772 at c23cc09)

**Verdict:** needs changes

**Summary.** The verdict is needs changes. All eight findings of the previous review are repaired, and the Lean file now elaborates with `sorry` as its only warning and states nothing I could refute. Five new findings remain, all in the prose: Waldhausen's classification in 6.3 is false for Seifert fibred manifolds with several fibrations (two decorated graphs for `S³`); the definition of a reduced decomposition in 4.3 quantifies over the fibrations in the wrong direction, and no reduced decomposition exists for an Anosov torus bundle although 4.3 and 6.2 say one does; 2.8 claims a fibration over the circle that fails for `ℝP³ # ℝP³`; and the normal-form uniqueness of 6.4 lacks its orientation hypothesis. There are six small corrections and two format notes. The human reviewers decide only about the sources that could not be read, Neumann (1981) above all.

## R01 (P1) — The classification of 6.3 is false for Seifert fibred manifolds with more than one Seifert fibration

Section 6.3 (lines 727–732) says that two manifolds with reduced decompositions are orientation-preservingly homeomorphic exactly when their decorated graphs differ by a graph isomorphism, changes of sections, reversal of a fibre orientation, or the exchange of the two fibrations of a twisted `I`-bundle over the Klein bottle. Nothing excludes a decomposition with one closed piece, and 6.2 says that for a Seifert fibred `M` the minimal decomposition is empty, so that case is in scope.

Take `S³`. The Hopf fibration gives the one-vertex decorated graph with invariant `M(0; 0; (1, −1))`, `e = −1` (2.4, Check *Hopf*). The weighted fibration of 3.3 with `p = 2`, `q = 3` gives the one-vertex graph with `M(0; 0; (2, 1), (3, −1))`, `e = −1/6`. Both decompositions are reduced in the sense of 4.3 (no edge, and the piece is neither `T² × [0, 1]` nor a solid torus). None of the four listed moves applies to a graph with one vertex and no edge and no Klein-bottle piece, so the theorem as stated says the two copies of `S³` are not homeomorphic. The same happens for every manifold of Hatcher [Hat], Theorem 2.3 (c)–(e), printed p. 37: lens spaces, the prism manifolds `M(0, 0; 1/2, −1/2, α/β) = M(−1, 0; β/α)`, and the double of the twisted `I`-bundle.

Smallest change: state 6.3 for manifolds that are not Seifert fibred (the Seifert fibred ones are classified by 2.6 together with GeometricTopology 8.4's list of non-unique fibrations), or add to the moves the exchanges of fibrations of Hatcher's Theorem 2.3 (c)–(e) for a graph with a single closed vertex. The Summary's sentence on the "classification of graph manifolds by their decorated decomposition graphs" (lines 26–27) would carry the same restriction.

## R02 (P2) — "Reduced" in 4.3 chooses the fibrations that minimise the edges with matching fibres, so a decomposition that can be amalgamated counts as reduced

The definition (lines 524–527) asks that no edge have `p_e = 0` "after choosing, on each piece with more than one Seifert fibration, the fibration […] that minimizes the number of such edges". That is: there is some choice of fibrations with no matching edge. Reduction needs the opposite: no choice of fibrations makes an edge match, because any such choice allows the amalgamation of 4.3.

Witness. Let `K` be the twisted `I`-bundle over the Klein bottle, with its two fibrations (Hatcher, Theorem 2.3 (b)): fibre `f` of the circle bundle over the Möbius band, and fibre `h` of the fibration over the disc with two cone points of order 2. On `∂K`, `Δ(f, h) = 1` (in `π₁(K) = ⟨x, y | x y x⁻¹ = y⁻¹⟩` the boundary torus has basis `x², y`, and `h = x²`, `f = y`). Glue `K` to a Seifert piece `Q` with at least two boundary tori by `φ` with `φ(h) = ±h_Q`. With the fibration `h` on `K`, `p_e = 0` and `K ∪ Q` amalgamates into one Seifert piece (`Q` with two more fibres of multiplicity 2). With the fibration `f`, `p_e = |φ(f) · h_Q| = Δ(f, h) = 1`. The minimising choice is `f`, so the decomposition with the piece `K` is reduced as defined, and so is the amalgamated one. The same manifold then has two reduced decorated graphs with different numbers of vertices, which contradicts 6.3 also for manifolds that are not Seifert fibred, and the tori of this "reduced" decomposition are not the JSJ tori (6.2).

Smallest change: "no edge has `p_e = 0` for any choice of Seifert fibrations of the pieces".

## R03 (P2) — An Anosov torus bundle has no reduced decomposition, although 4.3 says every decomposition reduces to one and 6.2 says the minimal one is reduced

Section 4.3 forbids a piece `T² × [0, 1]` in a reduced decomposition "unless `M` itself is one of these" and then asserts "Every decomposition reduces to a reduced one by amalgamation and absorption" (lines 527–528). Section 6.2 asserts that for `M` not Seifert fibred the decomposition cut out by the minimal tori "is reduced (§4.3) after subdividing a piece glued to itself" (lines 712–713).

For `T_A` with `|tr A| > 2` both fail. `T_A` is a graph manifold and is not Seifert fibred (Convention 11, 3.4). In any decomposition of `T_A` without solid-torus pieces, every piece `N` has `π₁`-injective boundary (2.7), so `π₁(N)` embeds in `ℤ² ⋊_A ℤ` (4.5) and contains a `ℤ²`. A compact Seifert piece with boundary and solvable group is `T² × [0, 1]` or the twisted `I`-bundle over the Klein bottle, and the Klein bottle group `⟨x, y | x y x⁻¹ = y⁻¹⟩` does not embed in `ℤ² ⋊_A ℤ`: if `y ∈ ℤ²` then `A^k y = −y` for some `k ≠ 0`, impossible since `A^k` has no eigenvalue `−1`; if `y ∉ ℤ²` the images of `x y x⁻¹` and `y⁻¹` in `ℤ` differ. So every piece is `T² × [0, 1]` and no decomposition of `T_A` is reduced. More generally, 4.1 represents every self-gluing by inserting a product piece, which 4.3 then forbids; and on that product piece a fibration can always be chosen with `p_e = 0` on one side.

Smallest change: in 4.3, exempt from both conditions the product pieces inserted by 4.1's subdivision of a self-gluing (recording the gluing matrix of the self-gluing across the product piece), and say so in 6.2 and in 6.3's decorated graph; or define "reduced" for the torus families of 6.1, where no subdivision occurs.

## R04 (P2) — In 2.8, "`e(M) = 0`, and then `M` fibres over the circle with periodic monodromy" fails over a nonorientable base

Layer 2 allows nonorientable bases (Convention 7). Take the circle bundle with orientable total space over `ℝP²` with `e = 0`, `M(−1; 0; (1, 0))`. By 2.7's presentation its group is `⟨a, h | a h a⁻¹ = h⁻¹, a² = 1⟩ = ℤ/2 ∗ ℤ/2`, so `M = ℝP³ # ℝP³` (GeometricTopology 8.4 lists it among the reducible Seifert fibred spaces). It has `e = 0` and a horizontal surface, the separating sphere that double covers the base. But `H₁(M; ℤ) = (ℤ/2)²` is finite, so `M` admits no map onto the circle with connected fibre and does not fibre over the circle. Hatcher's Proposition 2.2(b) (printed p. 35) gives only the equivalence with the existence of a horizontal surface; cut along it, `M` is a bundle or a union of two twisted `I`-bundles.

Smallest change: "and then, when the base is orientable, `M` fibres over the circle with periodic monodromy" (lines 396–397).

## R05 (P2) — The uniqueness of the normal form in 6.4 holds for orientation-preserving homeomorphism only

The sentence "two graphs in normal form give homeomorphic manifolds exactly when they are isomorphic" (lines 743–744) is false without orientation. The chains `(−4, −2)` and `(−2, −2, −3)` are both in normal form (all weights `≤ −2`, no move applies; [VW25], Definition 2.14) and are not isomorphic. Their manifolds are `L(7, 2)` and `L(7, 5)` (`7/2 = [4, 2]⁻`, `7/5 = [2, 2, 3]⁻`; determinants `7` and `−7`), which are homeomorphic by an orientation-reversing map since `5 ≡ −2 (mod 7)`, and not by an orientation-preserving one since `5 ∉ {2, 4}`. The Summary (lines 30–31) has the statement right.

Smallest change: "give orientation-preservingly homeomorphic manifolds exactly when they are isomorphic".

## C01 — "Half lives, half dies" in 1.2 needs the tori to be the whole boundary

As written (lines 162–165), "`M` orientable with boundary tori `T₁, …, T_r`" allows further boundary components, since 1.2 defines a boundary torus as any torus component. Then the kernel need not have dimension `r`: for the boundary connected sum of `T² × [0, 1]` with a solid torus, with `T = T² × {0}`, the map `H₁(T; ℚ) → H₁(M; ℚ) = ℚ³` is injective, so the kernel is `0` and `r = 1`. Say "whose boundary is the union of the tori `T₁, …, T_r`".

## C02 — The Check *Klein bottle base* of 2.1 is about a Möbius-band base

The Check (lines 249–250) describes the orientable circle bundle over the Möbius band, whose total space is the twisted `I`-bundle over the Klein bottle; its base is the Möbius band. The label would read *Möbius band base*.

## C03 — The route of the interior comparison in 2.1 uses GeometricTopology 8.5.1 outside its hypotheses

The route (lines 240–242) takes boundary parallelism of the ends from GeometricTopology 8.5.1, which is stated for compact orientable irreducible manifolds with incompressible torus boundary; its own Check says the solid torus lies outside these hypotheses. The target of 2.1 covers every compact connected `N` with torus boundary, the solid torus included. The step actually needed is that a torus in a collar `T² × [0, 1]` separating its ends is parallel to them; would you cite it from GeometricTopology 8.3–8.4 (essential surfaces in Seifert fibred spaces) or state it as an input here?

## C04 — TanglesLongKnotsAndSatellites does not consume the sections the README and the description say it does

*Downstream consumers* (lines 784–786) says that roadmap consumes §§1.3, 2.7, 3.2 and 3.3, and the description says this roadmap "supplies torus gluing and cable-space results to TanglesLongKnotsAndSatellites". At its open head that roadmap names GraphManifolds once, in its scope, as the owner of the Seifert structures of cable spaces and torus-knot exteriors, and says its own cable spaces "carry no Seifert structure here"; no *Needs:* line or supplier contract cites these sections. Say that it defers those Seifert structures to this roadmap.

## C05 — Several targets still carry no locator, and 5.2 and 5.5 cite Neumann without a number

Carried over in part from the previous review. No source is given for the relative Euler number and its additivity (2.4–2.5), the cable-space computation (3.2), `H₁` and the graph of groups (4.4–4.5), the homology of `M(Γ)` and the star plumbings (5.3–5.4), or the characterization of 6.1. In 5.2 and 5.5 "[Neu81]" stands without a section or theorem number. 6.4 now has its numbers.

## C06 — Two Lean statements are the one-piece case and a transport along a homeomorphism

`isGraphManifold_of_isSeifertFibered` is the decomposition with one piece and `Homeomorph.isGraphManifold_iff` transports the structure fields; neither closes by `simp`, but neither is a headline. Would you mark them as sanity checks of the definition in their docstrings?

## N01 — In `Suggested.lean` the Layer 5 section comment (line 169) comes after Layer 6; README order puts it before

## N02 — Wording slips: "Four neighbours matter most" introduces six (line 33); a full stop is missing after "all exceptional ones" (line 105) and before "the fibre slope is `6`" (line 448)

## Questions for the author

- Does [Wal67], II, (9.4) Satz carry a list of exceptions (Seifert fibred manifolds, torus bundles)? The text could not be read here; R01–R03 were checked by computation and against Hatcher's Theorem 2.3.
- In 5.6, the R8 of [NS12], §4.2.8, is stated for dash-arrows, at which the Euler number is not defined, while the arrows of 5.1–5.2 carry boundary sections. Absorbing a genus-0 vertex of weight `e_w` with one arrow leaves a boundary slope at distance `|e_w|` from the fibre of its neighbour, which is a boundary section only for `|e_w| = 1`. Is the move meant for `M(Γ)` without its sections? Neumann's own R8 could not be read.
- Are Theorem 1.5 of [JN83] (2.6), Theorem 3.6 of [Sco83] (2.7) and Propositions 3.1, 3.2 and 4 of [Mos71] (3.3) the numbers of the published texts? None could be read here.

## Verified sound

Previous findings at this head: R01 repaired (field `mem_boundary_of_mem_range`; "a boundary point of `Nᵢ` whose boundary component is a torus contained in `Nⱼ`"; the Heegaard witness is now the Check *Whole tori*). R02 repaired (`relEulerNumber` is gone; the docstring names the theorems of 2.4–2.6 as not statable). R03 repaired (6.1 *Needs:* cites GeometricTopology 8.5, 8.5.1 only; the dependency check reports no cycle). R04 repaired ("Define `M ∪_φ N` as the GraphsOfSpaces roadmap §6.2's gluing"; scope lists the quotient and seam as that roadmap's). R05 repaired (2.1 *Interior comparison*, `isSeifertFibered_interior_iff`; route detail in C03). R06 repaired (`exists_ambientIsotopy_of_isMinimalGraphTorusDecomposition`). R07 repaired ("periodic orientation-preserving homeomorphism of a compact orientable surface"; the reflection is a negative Check). R08 repaired ("`σ · σ' = −1` and `σ' = σ − h`"). C01–C04, C06, C08, C09, N01 repaired; C05 repaired (the Check now speaks of the fibration extending); C07 partly (C05 above); N02 recurs for another layer (N01 above).

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 1.2 boundary tori | knot exterior; solid torus; `T²×I ♮ D²×S¹` | kernel dims `1`, `1`; third: `H₁(T) → ℚ³` injective, kernel `0 ≠ r = 1` | true when `∂M` is all tori; C01 |
| 1.4 Dehn filling | meridian-fixing torus maps | `[[1, n], [0, ±1]]` extend over `D² × S¹`; GeometricTopology 1.7.2 present on main | sound |
| 2.1 interior comparison (Lean) | closed `N`; solid torus; `T² × I` | interior `= N`; open solid torus fibred, `N` fibred; charts are onto open subsets of the closed model, so open manifolds admissible | true; C03 |
| 2.4 homology identity | `V(0,1)`, `σ = μ + nλ` | `σ = nλ = n h`; `q₀ = −β h`; `e = −β = n` | true |
| 2.5 additivity | `φ(μ₁) = μ₂ + nλ₂`, `φ(λ₁) = −λ₂` | det `−1`; `e = 0 + n`; `H₁ = ℤ/n` | true |
| 2.6 Poincaré Check | Neumann and CombinatorialHeegaardFloer data | `−(−1 + 1/2 + 1/3 + 1/5) = −1/30`; `−2 + 1/2 + 2/3 + 4/5 = −1/30` | true |
| 2.7 | `M(−1; 0; (1, 0))`; `L(n, 1)` cover | group `ℤ/2 ∗ ℤ/2`, fibre of infinite order; `(1/n)(−n) = −1` | true |
| 2.8 horizontal surfaces | `ℝP³ # ℝP³` | `e = 0`, horizontal `S²`; `H₁ = (ℤ/2)²` finite, no fibration over `S¹` | first claim true (Hatcher 2.2(b)); second R04 |
| 3.2 cable spaces | `C(1, 2)`, `σ = μ + λ`, `σ' = −λ` | `aq − bp`: `1`, `1`; `e = 1/2`, `−1/2`; `σ · σ' = −1`; general `σ = bλ`, `h = qλ`, `e = b/q` | true |
| 3.3 trefoil | `(2, 1), (3, −1)` | `−1/2 + 1/3 = −1/6 = −1/(pq)` | true |
| 4.1 decomposition (Lean) | Heegaard solid tori; Anosov bundle in two product pieces; closed hyperbolic | disc contact fails the torus clause; two shared tori pass; hyperbolic: no decomposition | excludes the wrong model |
| 4.3 gluing matrix | plumbing edge; `K ∪ Q` | `a = d = 0`, `b = c = −ε`, det `−1`, `p = 1`; `p = 0` with `h`, `p = 1` with `f` | matrix true; "reduced" R02, R03 |
| 4.5 graph of groups | Anosov bundle; solid-torus piece | `ℤ² ⋊_A ℤ`; `ℤ² → ℤ` not injective, pre-graph of groups cited | true |
| 5.2 plumbed manifold | one vertex `k`; chain `(e₁, e₂)` | circle bundle `e = k`, `S³` at `−1`; `det = e₁e₂ − 1` | true; Neumann unread |
| 5.3 homology | vertex relation; triangle, weights 1 | `e_v h_v + Σ ε_e h_w = 0` from `σ = −ε h_w`; dets `0` and `−4` | true |
| 5.3 Lean matrix | loop of sign `ε`; edge of a simple graph | two darts give `2ε`; one dart `v → w` gives `1`, Tau Ceti's `diagonal + adjMatrix` | agrees with README |
| 5.4 star plumbing | `Σ(2, 3, 5)` | centre `−(−1 + 3) = −2`; legs `2/1, 3/2, 5/4`; `e = −2 + 1/2 + 2/3 + 4/5 = −1/30` | true |
| 5.5 every graph manifold plumbed | edge with `p = 1`; `p = 0` | plumbing edge is Convention 9; `p = 0` amalgamates first | sound; Neumann unread |
| 5.6 moves | `(−2, −1) → (−1)`; list against [NS12] §4.2.1 | `−2 − (−1) = −1`; R0(a), R1, R3, R5, R6, R7, R2/4, R0(b)′, R8 all there | matches |
| 6.1 headline (Lean) | `S³`; Sol bundle; closed hyperbolic | `n = 0`: both sides true; one torus, `T² × (0,1)` fibred, two-piece decomposition: both true; both false | consistent |
| 6.2 uniqueness (Lean) | Seifert `M`; Sol bundle | both families empty; one fibre torus, unique up to isotopy; minimal graph families are JSJ families | consistent; prose on "reduced" R03 |
| 6.3 classification | `S³`: Hopf and `(2, 3)` fibrations | graphs `(1, −1)` and `(2, 1), (3, −1)`; no listed move relates them; same manifold | false, R01 |
| 6.4 Neumann | chains `(−4, −2)`, `(−2, −2, −3)` | `L(7, 2)`, `L(7, 5)`; dets `7`, `−7`; `5 ≡ −2`, `5 ∉ {2, 4}` | first claim matches [NS12]; normal form R05 |

- Source locators checked against the text: 13. Hatcher: Proposition 2.1 (printed p. 34), Proposition 2.2 (p. 35), Theorem 2.3 (p. 37), Theorem 2.6 (§2.2, p. 46). [NS12] §4.2.1 (NS12 lines 1090–1149) and §4.2.8 (lines 1237–1255). [Shi24] §2.2 (lines 237, 321). [VW25] Theorems 2.9, 2.17, Lemma 2.16, Definition 2.14 (lines 434, 479, 517, 520). Not readable: [Neu81] (9 citations), [Wal67] (3), [Mos71] (3), [NR78] (3), [JN83] (2), [Sco83] (1).
- Library declarations opened at the pin: `TauCeti/LowDimTopology/SeifertFibration.lean` (`SolidTorus`, `fiberSetoid`, `IsSeifertChart`, `IsSeifertFibration`); `TauCeti/LowDimTopology/JSJDecomposition.lean` (`IsPeripheralTorus`, `IsAtoroidal`, `IsTorusDecomposition`, `IsJSJDecomposition`, `JSJTheorem`); `TauCeti/LowDimTopology/Plumbing/IntersectionForm.lean` (`PlumbingGraph`, `intersectionMatrix`); `TauCeti/Combinatorics/Graph/Serre/Basic.lean` (`SerreGraph`, `SimpleGraph.toSerreGraph`); `TauCeti/LowDimTopology/DehnSurgery/Slope.lean` (`BoundaryTorus`); `IsIncompressible`, `IsLocallyFlat`, `IsSphereBoundsBall`, `AmbientIsotopy`. The other names of the Tau Ceti contract were found by name.
- Cross-roadmap citations resolved: GeometricTopology on main (1.3, 1.7, 1.7.2, 4.11, 5.1, 5.2, 5.4, 8.1–8.5, 8.5.1, 11.2); AlgebraicTopology (1.3, 1.4, 2.6, 3.4, 5.4, 6.3, 6.4, Layer 6); FreeGroupsAndLimitGroups (4.1–4.5, 4.7); CombinatorialHeegaardFloer (Convention 9, §4.7); GraphsOfSpaces at its open head (Layer 1, §§3.3, 5.1, 6.2); SurfaceBundlesAndMappingClassGroupsOfSpheres at its open head (§§4.1, 4.4). All exist.
- Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives seven `sorry` warnings and nothing else. `#check @` on the three structures and on the uniqueness and interior theorems: no binder lost; the types agree with the README.
- Probes: `intersectionMatrix_ofPlumbingGraph` is closed neither by `rfl` nor by `simp` with the three definitions; `isGraphManifold_of_isSeifertFibered` and `Homeomorph.isGraphManifold_iff` are not closed by `simp` (C06).
- Downstream use: 6.1 closed case (Summary, Lean), 6 clauses: closed orientable irreducible `M` → pinned instances, `TauCeti.IsSphereBoundsBall`; JSJ decomposition → `TauCeti.IsJSJDecomposition`; graph manifold → 4.1 `IsGraphManifold`; Seifert pieces → `TauCeti.IsSeifertFibered` on components; JSJ uniqueness → hypothesis `TauCeti.JSJTheorem`; open component ↔ compact piece → 2.1.
- Downstream use: Neumann's theorem (6.4; consumed by GeometricTopologyPartII §12.2), 5 clauses: `M(Γ)` → 5.2; moves → 5.6; every graph manifold plumbed → 5.5; Waldhausen's classification → 6.3 (R01–R03); oriented homeomorphism → `Homeomorph` with `TauCeti.HomologicalOrientation`. Downstream use: additivity of `e` (2.5), 5 clauses: pieces → `TauCeti.IsSeifertFibration`, 2.1; gluing → 1.3 with GraphsOfSpaces §6.2; boundary sections → `TauCeti.Slope`, Convention 1's `M : Type`; `e` → 2.4; fibre-preserving isotopy → 2.1 collars.

Overlap check: read TanglesLongKnotsAndSatellites, GraphsOfSpaces, GeometricTopologyPartII, FourDimensionalTorusSurgery, GeometricTopology (main and its open revision), CombinatorialHeegaardFloer, FourManifolds, and SurfaceBundlesAndMappingClassGroupsOfSpheres. The quotient spaces and bicollared seams of gluings belong to GraphsOfSpaces §6.2, and this roadmap cites them. Smooth gluing along tori up to the matrix of the gluing map belongs to SurfaceBundlesAndMappingClassGroupsOfSpheres §4.2 and GeometricTopology 1.3; the topological manifold structure of the gluing is owned here. The JSJ theorems are stated by GeometricTopology 8.5 and 8.5.1 and proved by GeometricTopologyPartII; four-dimensional plumbing is GeometricTopologyPartII §12.2's; the Seifert structures of cable spaces and torus-knot exteriors are owned here, the cable spaces as spaces by TanglesLongKnotsAndSatellites; the combinatorial star plumbing is CombinatorialHeegaardFloer §4.7's. FourDimensionalTorusSurgery and FourManifolds share nothing. No object has two owners.

Source independence: 10 passages compared with 4 sources (Hatcher: 2.6, 2.8, 4.3, 3.4 and Convention 5; [NS12]: the list of moves and the sufficiency statement in 5.6 and 6.4; [VW25]: the normal form in 6.4; [Shi24]: 5.6), none shared beyond the standard names of Neumann's moves. Largest share Neu81, 9 of 30 locators; its text and contents could not be read. Contents compared with Hatcher (4 of 30): independent, its §§2.1–2.2 fall inside Layers 2 and 3.4 and nothing maps one to one.

Research link: The roadmap develops Waldhausen's graph manifolds (Waldhausen 1967) and Neumann's plumbing calculus (Neumann 1981), which Némethi–Szilárd (2012) use for boundaries of Milnor fibres and Van Why (2025) extends to contact plumbing calculus; GeometricTopologyPartII §12.2 consumes Layer 5. This rests on the README's references and on [NS12] §4.2 and [VW25] §2 as read.

## Not verifiable

- Neu81 (5.2, 5.5, 5.6, 6.4, Conventions 7 and 9): the publisher's page refused the sources service; its statements were checked only through [NS12], [Shi24] and [VW25].
- Wal67 (Convention 11, 6.2, 6.3): paywalled publisher; cited by locator only.
- Mos71 (3.3): the publisher's host is in no licence class; not read.
- Sco83 (2.7): the publisher's page refused; no legal copy found.
- JN83 and NR78 (Convention 5, 2.6): no legal copy located in the previous round; not searched for again.

Automatic checks set aside as false positives: the TeX-syntax hit on README line 371, which lies inside an inline code span that continues onto line 372; and the report that `NeumannPlumbingGraph.ofPlumbingGraph` occurs nowhere, which is declared in this roadmap's `Suggested.lean`.

## Source issues

- **Error** in VW25 at Theorem 2.17: the source says graphs in normal form are isomorphic exactly when their manifolds are diffeomorphic; it should be orientation-preservingly diffeomorphic, as the chains `(−4, −2)` and `(−2, −2, −3)` show; affects a stated result.

## For the human reviewers

- Not tested: Neumann 1981 (Trans. AMS 268), the source with the largest share of locators (9 of 30), could not be read; neither wording nor arrangement of Layers 5 and 6.4 was compared against it.
- Licence: Waldhausen 1967, Neumann–Raymond 1978, Moser 1971, Scott 1983 and Jankins–Neumann 1983 were not read; their locators in 2.6, 2.7, 3.3, 6.2 and 6.3 are unverified.
