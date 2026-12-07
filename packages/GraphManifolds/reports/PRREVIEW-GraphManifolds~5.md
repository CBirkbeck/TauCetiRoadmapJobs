# Review of GraphManifolds (pull request #3772 at c73ebb1)

**Verdict:** needs changes

**Summary.** The verdict is needs changes. All five findings of the previous review are repaired, and the Lean file elaborates with `sorry` as its only warning. Two new findings remain, both in the prose: the homology identity of 2.4 ("sum of the boundary sections = `e` times the fibre"), repeated in the Summary, fails over a nonorientable base (the twisted `I`-bundle over the Klein bottle), and Neumann's theorem in 6.4 is stated for every plumbing graph of 5.1, negative genera included, with the reduced list of moves that the cited source gives only for graphs with all genera `≥ 0`. There are four small corrections and no format notes. The human reviewers decide only about the sources that could not be read, Neumann (1981) above all.

## R01 (P2) — The homology identity of 2.4 fails when the base is nonorientable

Section 2.4 (*Homology*, lines 314–316) asserts, for every Seifert piece of Layer 2, that `Σⱼ σⱼ = Σᵢ qᵢ` in `H₁(M; ℤ)` and hence `Σⱼ σⱼ = e(M; σ) · h` in `H₁(M; ℚ)`, and in `H₁(M; ℤ)` without exceptional fibres. The Summary repeats it (lines 16–18). Layer 2 allows nonorientable bases (Convention 7; 2.1, Check *Möbius band base*; 2.3), and there the identity is false, so an implementer would be asked to prove a false statement and 4.4 would import it for such pieces.

Take `K`, the circle bundle with orientable total space over the Möbius band: one boundary torus, no exceptional fibre. `π₁(K) = ⟨a, h | a h a⁻¹ = h⁻¹⟩`, so `H₁(K; ℤ) = ℤ a ⊕ (ℤ/2) h`, and the boundary torus has basis `a², h`. Every boundary section is `σ = ±2a + n h` in `H₁(K)`. The right-hand side `e(K; σ) · h` lies in `(ℤ/2) h` and is `0` rationally, while `σ = ±2a ≠ 0` in `H₁(K; ℚ)`. The first relation fails as well: `q₀ = −β₀ h` is torsion and `σ` is not. The reason is that a section over a nonorientable `B₀` is not an integral 2-chain bounding `Σ σⱼ − Σ qᵢ`; the relation there is the one of 2.7 with the cross-cap generators, `Σⱼ σⱼ + 2 Σ aᵢ = Σᵢ qᵢ` up to the sign conventions.

Smallest change: add "when the base is orientable" to the *Homology* bullet of 2.4 and to the Summary's sentence, and state the cross-cap form for a nonorientable base (or point to 2.7 for it). Section 5.3 already restricts to genera `≥ 0`.

## R02 (P2) — Neumann's theorem in 6.4 is stated for graphs with negative genera, with a list of moves the cited source gives only for genera `≥ 0`

Section 6.4 (lines 785–787) says that closed plumbed manifolds `M(Γ)`, `M(Γ′)` are orientation-preservingly homeomorphic exactly when the graphs are related by the moves of 5.6, citing "[Neu81], (3.2)(i), as cited in [NS12], §4.2.1". The graphs of 5.1 have `g_v ∈ ℤ`, with `g_v < 0` a nonorientable base and orientable total space (Convention 7, 5.2), and 5.5 needs them, since a piece may have a nonorientable base. The list of 5.6 is R0(a), R0(b)′, R1, R3, R5, R6, R7 and the composite R2/4.

In [NS12] that list and its sufficiency are stated for "orientable plumbing graphs", which §4.1.1 characterises by `g_v ≥ 0` for every vertex, with the same reference to [Neu81], (3.2)(i) (NS12 lines 898–900 and 1090–1104). The moves left out, R2 (`ℝP²`-absorption) and R4 (unoriented handle absorption), are exactly those that act at a vertex of negative genus; [VW25], §2.4, item (2), describes R2 as replacing a leaf of genus `−1` and weight `δ` by two leaves of weights `2δ₁`, `2δ₂`, with no change of the manifold. Example: the one-vertex graph `g = −1`, `e = 0` gives `ℝP³ # ℝP³` (2.8, Check), and so does the disjoint union of the vertices `(2)` and `(−2)`. The chain of moves I can write between them is R3⁻¹ (split off a `0`-vertex), then R2 (`δ = 0`, leaves `2` and `−2`), then R6; it passes through R2, which 5.6 does not list. So for graphs with a negative genus the "exactly when" of 6.4 is not supported by its locator. For the same reason the first sentence of 5.6, that the full list "also covers orientation-reversing operations and non-orientable plumbed manifolds", misdescribes what the omitted moves are for in this roadmap, where every `M(Γ)` is oriented.

Smallest change: either state 6.4's first claim for graphs with all `g_v ≥ 0` (as 5.3 does), or add R2, R4 and R0(b) to 5.6 for graphs with negative genera and cite the general theorem ([Neu81], Theorem 3.1, restated as [VW25], Theorem 2.9) for them.

## C01 — In 6.2, uniqueness of the Seifert fibration "up to isotopy" is attributed to GeometricTopology 8.4, which states uniqueness up to fibre-preserving homeomorphism

Lines 749–752 say a homeomorphism is isotopic to one that is fibre-preserving on every piece "whose Seifert fibration is unique up to isotopy (GeometricTopology 8.4)". GeometricTopology 8.4 (and Hatcher's Theorem 2.3 behind it) gives uniqueness up to fibre-preserving homeomorphism only. The isotopy statement is Waldhausen's [Wal67], II, (10.1) Satz (Wal67 line 1119), with its own list of exceptions. Cite that for the isotopy, and keep GeometricTopology 8.4 for the list of pieces with several fibrations.

## C02 — R8 in 5.6 is a move for boundary tori without sections, while the arrows of 5.1–5.2 carry sections

Section 5.6 (lines 700–701) adds "R8 (annulus absorption) and the arrow rules of [NS12], §4.2.8". There R8 is stated for dash-arrows, at which the Euler number is declared irrelevant (NS12 lines 1249–1255), and [Shi24], §2.2, notes that the calculus for graphs with framed boundary drops R8 (Shi24 lines 321–324). With the sections of 5.2 the move leaves the class: absorbing a genus-0 leaf `w` of weight `e_w` with one arrow into its neighbour `v` puts the arrow's section at `ε(h_v − e_w σ_v)`, at distance `|e_w|` from the fibre of `v`, so it is a boundary section of `v` only for `|e_w| = 1`. As a statement about `M(Γ)` without its sections it is true. Say that R8 is meant for `M(Γ)` with the sections forgotten, or restrict it.

## C03 — In 4.3, "an irreducible `M` with incompressible boundary that is not Seifert fibred has one" omits "graph manifold"

Lines 546–548. As written the sentence covers a closed hyperbolic manifold, which has no datum at all (6.1, Check *Hyperbolic*). "an irreducible graph manifold `M` with incompressible boundary …" is what 6.2 proves.

## C04 — Several targets still carry no locator

Carried over. No source is given for the additivity of 2.5, the cable-space computation of 3.2, the homology sequence and the graph of groups of 4.4–4.5, or the characterization of 6.1; 5.5 cites "[Neu81]" without a theorem or section number.

## Questions for the author

- Does [Neu81], (3.2)(i), restrict to graphs with all `g_v ≥ 0`, as [NS12], §4.1.1 reports? Neumann's paper could not be read here; R02 rests on [NS12] and [VW25].
- Are Theorem 1.5 of [JN83] (2.6), Theorem 3.6 of [Sco83] (2.7) and Propositions 3.1, 3.2 and 4 of [Mos71] (3.3) the numbers of the published texts? None could be read here.

## Verified sound

Previous findings at this head: R01 repaired (6.3 now "for graph manifolds that are neither Seifert fibred nor torus bundles over the circle"; the two fibrations of `S³` are a Check). R02 repaired ("no edge has `p_e = 0` for any choice of Seifert fibrations of its end pieces"). R03 repaired ("a piece `T² × [0, 1]` occurs only as the single piece of a datum with one loop"; 6.2 "with a loop at each piece glued to itself"; `|tr A| ≠ 2` recomputed). R04 repaired ("When the base is orientable … `M` fibres over the circle"; `ℝP³ # ℝP³` is a Check). R05 repaired ("give orientation-preservingly homeomorphic manifolds exactly when they are isomorphic"). C01, C02, C04, C06, N01, N02 repaired; C03 repaired (the route cites GeometricTopology 8.4 and Hatcher, Proposition 1.12); C05 partly (C04 above).

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 1.1 intersection pairing | `∂(D² × S¹)`, outward normal first; factor swap | `(∂_x, ∂_y, ∂_θ)` positive, so `μ · λ = +1`; swap: `λ · μ = −1`, degree `−1` | true |
| 2.2 Seifert pair | `V(p, q)`, `σ = aμ + bλ` | `qσ − bh = (qa − bp)μ = μ`; `(α, β) = (q, −b)`, `βp ≡ 1 (mod q)` | true |
| 2.3 sections | cokernel of restriction, orientable and nonorientable `B₀` | `H²(B₀, ∂B₀; ℤ_w) ≅ H₀(B₀; ℤ) = ℤ` since `w` is the orientation character | true |
| 2.4 definition, change of section, filling | `V(0, 1)`, `σ = μ + nλ`; `σ + kh` | `q₀ = σ`, `μ = q₀ − n h`, `e = n`; then `n + k`; filling `L(n, 1)`, `e = n` | true |
| 2.4 homology identity | `V(0, 1)`; `K` over the Möbius band | `σ = nλ = e h`; `K`: `σ = ±2a + nh`, `e h ∈ (ℤ/2)h`, `2a ≠ 0` rationally | false for nonorientable base, R01 |
| 2.5 additivity | `φ(μ₁) = μ₂ + nλ₂`, `φ(λ₁) = −λ₂` | det `−1`; `0 + n`; `H₁ = ℤ/n` | true |
| 2.6 Poincaré Check | both notations | `1 − 1/2 − 1/3 − 1/5 = −1/30`; `−2 + 1/2 + 2/3 + 4/5 = −1/30`; normalization `(1, 2) → (1, −1)` | true |
| 2.7 group, homology, covers | `Σ(2,3,5)`; `M(0; 0; (1, b))`; `S³ → L(n, 1)`; `ℝP³ # ℝP³` | `(1/30)·30 = 1`; `ℤ/b`; `(1/n)(−n) = −1`; fibre `h = a·(ah)` of infinite order | true |
| 2.8 horizontal surfaces | orientable base; `ℝP³ # ℝP³` | coherent fibre orientation: one crossing sign, no separation; `H₁ = (ℤ/2)²`, no fibration | true |
| 3.1 products, circle bundles | Euler number `k` over genus `g` | `M(g; 0; (1, −k))`, `e = −(−k) = k`; Hopf `(1, 1)`, `e = −1` | true |
| 3.2 cable spaces | `C(1, 2)`, `σ = μ + λ`, `σ′ = −λ` | `aq − bp = 1, 1`; `e = 1/2, −1/2`; `σ · σ′ = −1`, `σ′ = σ − h` | true |
| 3.3 trefoil | `(2, 1), (3, −1)` | `−1/2 + 1/3 = −1/6 = −1/(pq)` | true |
| 4.1 decomposition (Lean) | Heegaard solid tori; three pieces on one torus | disc contact fails the torus clause; invariance of domain excludes three pieces in a manifold | excludes the wrong model |
| 4.3 gluing matrices, reduced | plumbing edge; loop with `A`; `ℝP³ # L(3, 2)` | `a = d = 0`, `b = c = −ε`, det `−1`; `A` fixes a slope iff `tr = ±2`; `ℤ/2 ∗ ℤ/3` has no `ℤ²` | true; wording C03 |
| 4.4 first homology | lens gluing; Anosov bundle | `ℤ/n`; rank `1 = 0 + rank H₁(Γ)` | true |
| 5.1 plumbing graphs (Lean) | loop; simple graph | two darts give `2ε`; one dart `v → w` gives `1`; not closed by `rfl` or `simp` | agrees with README |
| 5.2 plumbed manifold | one vertex `k`; chain `(e₁, e₂)` | `S³` at `−1`, `S² × S¹` at `0`; `det = e₁e₂ − 1` | true; [NS12] §4.1.2 read |
| 5.3 intersection matrix, homology | one vertex with a loop; triangle | monodromy `[[0,1],[−1,−e]]`, `det(A − I) = e + 2`; dets `0` and `−4` | true |
| 5.4 star plumbing | `Σ(2, 3, 5)` in both variables | centre `−(−1 + 3) = −2`; legs `2/1, 3/2, 5/4`; Schur `−2 + 59/30 = −1/30` | true |
| 5.6 moves | `(−2, −1) → (−1)`; R8 with sections | `−2 − (−1) = −1`; arrow section at distance `|e_w|` from `h_v` | moves match [NS12]; C02 |
| 6.1 headline (Lean) | `S³`; Sol bundle; closed hyperbolic | `n = 0`, both sides true; one torus, both true; both false | consistent |
| 6.2 uniqueness (Lean) | Seifert `M`; parallel tori; Sol bundle | empty subfamily works, so `n = 0`; parallel pair not minimal; one fibre torus | consistent; citation C01 |
| 6.3 classification | reduced datum: tori and pieces; `S³` Check | no solid torus piece, so tori incompressible, `M` irreducible; `(1, 1)` gives `e = −1` | true as restricted; exclusions match [Wal67] II (9.1) |
| 6.4 Neumann | chains `(−4, −2)`, `(−2, −2, −3)`; `g = −1`, `e = 0` | `7/2`, `7/5`; `5 ≡ −2`, `5 ∉ {2, 4}`; `ℝP³ # ℝP³` reached via R2 only | normal form true; first claim R02 |

- Source locators checked against the text: 21. Hatcher: Proposition 1.12 (printed p. 20), §1.2 pp. 22–23, Proposition 2.1 (p. 34), Proposition 2.2 (p. 35), Theorem 2.3 (p. 37), Theorem 2.6. [Wal67] II: (6.2), (8.1) Satz, (9.1), (9.4) Satz, (10.1) Satz (Wal67 lines 52, 547, 797, 885, 1119). [NS12]: §4.1.2, §4.2.1, §4.2.8, Proposition 4.4.2, §5.3.5 with (5.3.6)–(5.3.7) (NS12 lines 901, 1090, 1237, 1446, 2089). [VW25]: Theorem 2.9, Lemma 2.12, Definition 2.14, Lemma 2.16, Theorem 2.17. [Shi24] §2.2.
- Library declarations opened at the pin: `TauCeti/LowDimTopology/SeifertFibration.lean` (`SolidTorus`, `fiberSetoid`, `IsSeifertChart`, `IsSeifertFibered`); `TauCeti/LowDimTopology/Plumbing/IntersectionForm.lean` (`PlumbingGraph.intersectionMatrix`, `diagonal + adjMatrix`); `TauCeti/Geometry/Manifold/Basic.lean` (`IsCompactConnectedThreeManifold`); the other names of the Tau Ceti contract found by name. No graph-manifold, relative Euler number or Neumann plumbing declaration exists at the pins.
- Cross-roadmap citations resolved: GeometricTopology on main (1.3, 1.7, 1.7.2, 4.11, 5.1, 5.2, 5.4, 8.1–8.5, 8.5.1, 11.2); AlgebraicTopology (1.3, 1.4, 2.6, 3.4, 5.4, 6.3, 6.4); FreeGroupsAndLimitGroups (4.1–4.5, 4.7); CombinatorialHeegaardFloer (Convention 9, §4.7); GraphsOfSpaces at its open head (Layer 1, §§3.3, 5.1, 6.2); SurfaceBundlesAndMappingClassGroupsOfSpheres at its open head (§§4.1, 4.4); GeometricTopologyPartII (Layers 8, 9, §12.2, as consumer). All exist.
- Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else. The elaborated types of all twelve declarations were compared with the README; no binder is lost and nothing changed.
- Probes: `intersectionMatrix_ofPlumbingGraph` is closed neither by `rfl` nor by `simp` with the definitions unfolded; the other four theorems are the roadmap's results.
- Downstream use: 6.1 closed case (Summary, Lean), 6 clauses: closed orientable irreducible `M` → pinned instances, `TauCeti.IsSphereBoundsBall`; JSJ decomposition → `TauCeti.IsJSJDecomposition`; graph manifold → 4.1 `IsGraphManifold`; Seifert pieces → `TauCeti.IsSeifertFibered` on components; JSJ uniqueness → hypothesis `TauCeti.JSJTheorem`; open component ↔ compact piece → 2.1.
- Downstream use: Neumann's theorem (6.4; GeometricTopologyPartII §12.2), 5 clauses: `M(Γ)` → 5.2; moves → 5.6 (R02 for `g_v < 0`); every graph manifold plumbed → 5.5; Waldhausen's classification → 6.3; oriented homeomorphism → `Homeomorph` with `TauCeti.HomologicalOrientation`. Downstream use: additivity of `e` (2.5), 5 clauses: pieces → `TauCeti.IsSeifertFibration`, 2.1; gluing → 1.3 with GraphsOfSpaces §6.2; boundary sections → `TauCeti.Slope`; `e` → 2.4; fibre-preserving isotopy → 2.1 collars.

Overlap check: read TanglesLongKnotsAndSatellites, GraphsOfSpaces, GeometricTopologyPartII, FourDimensionalTorusSurgery, GeometricTopology (main and its open revision), CombinatorialHeegaardFloer, FourManifolds and SurfaceBundlesAndMappingClassGroupsOfSpheres. Quotient spaces and bicollared seams of gluings: GraphsOfSpaces §6.2, cited here. Torus bundles and their classification: SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4, cited. JSJ theorems: stated by GeometricTopology 8.5, 8.5.1, proved by GeometricTopologyPartII. Four-dimensional plumbing: GeometricTopologyPartII §12.2. Seifert structures of cable spaces and torus-knot exteriors: owned here. Combinatorial star plumbing: CombinatorialHeegaardFloer §4.7. No object has two owners.

Source independence: 11 passages compared with 5 sources (Hatcher: 2.1, 2.4, 2.8, 4.3; [Wal67] II: 4.3, 6.2, 6.3; [NS12]: 5.2, 5.4, 5.6; [VW25]: 6.4; [Shi24]: 5.6), none shared beyond the standard names of Neumann's moves. Largest share Neu81, 9 of 40 locators; its text and contents could not be read. Contents compared with Hatcher (8 of 40) and [Wal67] II (§§6–10): independent, nothing maps one to one.

Research link: The roadmap develops Waldhausen's graph manifolds (Waldhausen 1967) and Neumann's plumbing calculus (Neumann 1981), which Némethi–Szilárd (2012) use for boundaries of Milnor fibres and Van Why (2025) for divisor boundaries; GeometricTopologyPartII §12.2 consumes Layer 5. This rests on the README's references and on [Wal67] II, [NS12] §4 and [VW25] §2 as read.

## Not verifiable

- Neu81 (5.2, 5.5, 5.6, 6.4, Conventions 7 and 9): not readable legally; its statements were checked only through [NS12], [Shi24] and [VW25].
- Wal67, part I (Convention 11, "the definition (I, introduction)"): only part II was readable; the definition was checked at II, (6.1).
- Wal67 II, (9.1.2): the scan's line is illegible; read through (8.1.1) and (9.2.4)(f) as the bundle over the once-punctured projective plane with one solid torus.
- Mos71 (3.3), Sco83 (2.7), JN83 and NR78 (Convention 5, 2.6): not read; cited by locator only.

## Source issues

- **Error** in VW25 at Theorem 2.17: the source says graphs in normal form are isomorphic exactly when their manifolds are diffeomorphic; it should be orientation-preservingly diffeomorphic, as the chains `(−4, −2)` and `(−2, −2, −3)` show; affects a stated result.

## For the human reviewers

- Not tested: Neumann 1981 (Trans. AMS 268), the source with the largest share of locators (9 of 40), could not be read; neither wording nor arrangement of Layers 5 and 6.4 was compared against it.
- Licence: Neumann–Raymond 1978, Moser 1971, Scott 1983, Jankins–Neumann 1983 and part I of Waldhausen 1967 were not read; their locators in 2.6, 2.7, 3.3 and Convention 11 are unverified.
