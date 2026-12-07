# Review of GraphManifolds (pull request #3772 at 6089adb)

**Verdict:** needs changes

**Summary.** The verdict is needs changes. Both findings of the previous review are repaired: the homology identity of 2.4 is now stated for orientable bases with the cross-cap form beside it, and the "exactly when" of 6.4 is restricted to graphs with all genera `≥ 0`. That restriction leaves one new finding: the normal-form half of 6.4 and of the Summary now reads as a statement inside the class of graphs with genera `≥ 0` and the moves of 5.6, where it fails, since Neumann's normal form of such a graph can have a vertex of negative genus and is reached only through R2 or R4, which 5.6 no longer proves. One small correction is carried over (missing locators); there are no format notes. The human reviewers decide only about the sources that could not be read.

## R01 (P2) — The normal form of 6.4 is not reached inside the graphs of genus `≥ 0` by the moves of 5.6

Section 6.4 (lines 801–807) now opens "Prove Neumann's theorem [Neu81] for plumbing graphs whose vertices all have genus `≥ 0`:" and continues, after the semicolon, "every plumbing graph reduces to Neumann's normal form"; the Summary (lines 29–33) says that two such graphs are homeomorphic exactly when "related by these moves, with a unique normal form", and the description of the pull request has "Neumann's oriented plumbing calculus for graphs whose genera are all nonnegative, with its normal form". Section 5.6 (lines 702–706) now proves invariance of `M(Γ)` only for the oriented moves and only on graphs with all genera `≥ 0`, and names R2 and R4 as outside them. An implementer is therefore asked to reduce a graph of genera `≥ 0` to normal form with moves that cannot do it, or, on the other reading, to use a normal form whose manifold nobody has shown equal to `M(Γ)`.

Take `Γ`: a vertex `v` of genus `1` and weight `k`, joined to a vertex of weight `−1` and genus `0` that carries two leaves of weight `−2`. All genera are `≥ 0`. By [VW25], Definition 2.14, item 3 (restating [Neu81], §4), a graph containing a `−1` vertex with two `−2` leaves is not in normal form unless its component is a chain ending in that fork, and `Γ` is not such a chain. The move that removes the fork is R2, drawn in [VW25], §2.4, item (2) (`δ₁ = δ₂ = −1`, `δ = −1`): it replaces `v` and the fork by one vertex of genus `1 # −1`, a nonorientable base, with weight `k`. That one-vertex graph has no edge, so no further move applies; by the uniqueness of 6.4 it is the normal form of `Γ`, and no graph with all genera `≥ 0` is. The oriented moves of 5.6 keep genera `≥ 0` ([NS12], §§4.1.1, 4.2.1), so they never reach it. The reduction of [VW25], Lemma 2.16 ([Neu81], Theorem 4.1) is by the full calculus.

Smallest change: in 6.4, close the restricted sentence after the "exactly when" and state the two normal-form claims separately, for every plumbing graph of 5.1 and Neumann's full calculus R0–R8, saying that the normal form of a graph with genera `≥ 0` may have a vertex of negative genus; in 5.6, add to the targets that R2, R4 and R0(b) preserve `M(Γ)` (for all graphs of 5.1), since the normal form is an invariant of the manifold only through them; and word the Summary and the description to match ("…related by these moves; under Neumann's full calculus every plumbing graph has a unique normal form"). With R2 and R4 proved, the "exactly when" could also be stated for all graphs of 5.1 by [VW25], Theorem 2.9, if that is preferred.

## C01 — Several targets still carry no locator

Carried over, unchanged at this head. No source is given for the additivity of 2.5, the cable-space computation of 3.2, the homology sequence and the graph of groups of 4.4–4.5, or the characterization of 6.1; 5.5 cites "[Neu81]" without a theorem or section number.

## Questions for the author

- Does [Neu81], §4, define the normal form exactly as [VW25], Definition 2.14, restates it (in particular the exceptional chain components of items 1 and 3)? Neumann's paper could not be read here; R01 rests on [VW25] and [NS12].
- Are Theorem 1.5 of [JN83] (2.6), Theorem 3.6 of [Sco83] (2.7) and Propositions 3.1, 3.2 and 4 of [Mos71] (3.3) the numbers of the published texts? None could be read here.

## Previous findings

- R01 — repaired: "When the base is orientable, `Σⱼ σⱼ = Σᵢ qᵢ`; … When the base is nonorientable, `2h = 0` and the first relation is `Σⱼ σⱼ + 2 Σₗ aₗ = Σᵢ qᵢ`"; the Summary says "over an orientable base"; a Möbius-band Check is added.
- R02 — repaired: "Prove Neumann's theorem [Neu81] for plumbing graphs whose vertices all have genus `≥ 0`"; 5.6 says the oriented calculus "is for graphs whose vertices all have genus `≥ 0`". The repair leaves the normal form misplaced: R01 above.
- C01 — repaired: the isotopy statement cites "[Wal67], II, (10.1) Satz, whose exceptions with nonempty boundary are these two and the solid tori"; GeometricTopology 8.4 is kept for the list.
- C02 — repaired: R8 is "for `M(Γ)` with the sections at the arrows forgotten", with the distance `|e_w|` stated.
- C03 — repaired: "an irreducible graph manifold `M` with incompressible boundary that is not Seifert fibred has one".
- C04 — not repaired: the passages are unchanged; C01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 2.4 homology, orientable base | `V(0, 1)`, `σ = μ + nλ`; section surface `S` over `B₀` | `∂S`: `σⱼ` positive, `qᵢ` negative as boundary of `M₀`, so `Σσ = Σq`; `σ = nλ = e h` | true |
| 2.4 homology, nonorientable base | Möbius band bundle `K`, `k = 0` | relator `c₀ = a² d` gives `q₀ = 2a + σ`; `q₀ = −β₀ h = e h`; `σ = −2a + e h`; `2h = 0` from `a h a⁻¹ = h⁻¹` | true |
| 2.4 Check *Möbius band base* | `K` | `H₁ = ℤa ⊕ (ℤ/2)h`; `σ = ±2a + nh` infinite order; `e h` of order `≤ 2` | true; separates the two forms |
| 2.7 abelianization | orientable and nonorientable relators | `Σq = Σσ`; `Σq = 2Σa + Σσ`: agree with 2.4 as changed | consistent |
| 4.3 reduced datum sentence | closed hyperbolic `M` | not a graph manifold, now outside the sentence | true |
| 5.6 R8 with sections | leaf `w` genus `0`, one edge, one arrow | `σ_a = e_w h_w − σ_edge ↦ ε(h_v − e_w σ_v)`; `Δ` with `h_v` is `|e_w|` | true as now worded |
| 5.6 scope of the oriented moves | R2 in [VW25] §2.4; R2/4 in [NS12] §4.2.1 | R2: `(g, k)` with fork `(δ; 2δ₁, 2δ₂)` → `(g # −1, k)`; R2/4 returns to genera `≥ 0` | true |
| 6.2 isotopy to fibre-preserving | [Wal67] II (10.1) exceptions with boundary | (10.1.1) solid tori; (10.1.5) `T² × I`; (10.1.8) Klein-bottle `I`-bundle | citation supports the sentence |
| 6.4 first claim | graphs with all `g_v ≥ 0` | [NS12] §4.1.1 `g_v ≥ 0`; §4.2.1 stability and sufficiency for the seven moves | true as restricted |
| 6.4 normal form | `(1, k)` — `(−1)` with leaves `−2, −2` | not normal by [VW25] Def. 2.14(3); R2 gives genus `1 # −1 < 0`; 5.6 moves keep `g ≥ 0` | R01 |

The rows of the previous review for the untouched statements stand as in that review, of `c73ebb1`.

- Source locators checked against the text this round: 7. [Wal67] II (10.1) Satz and its exceptions (Wal67 lines 1119–1165); [NS12] §4.1.1, §4.2.1, §4.2.8 (NS12 lines 898–900, 1090–1108, 1237–1255); [VW25] §2.4, Definition 2.14, Lemma 2.16 and Theorem 2.17 (VW25 lines 397–412, 479–521).
- Library declarations: `Suggested.lean` is unchanged since `c73ebb1`; no declaration was reopened.
- Cross-roadmap citations in the changed passages: GeometricTopology 8.4 (on main), unchanged in role. No other citation is added or removed.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings (lines 54, 150, 186, 196, 207) and nothing else.
- Pull request text: the description states the orientable-base restriction and the genus restriction; its phrase on the normal form is covered by R01. Nothing else is out of date.

Overlap check: read TanglesLongKnotsAndSatellites, GraphsOfSpaces, GeometricTopologyPartII, FourDimensionalTorusSurgery, GeometricTopology (main and its open revision), CombinatorialHeegaardFloer, FourManifolds and SurfaceBundlesAndMappingClassGroupsOfSpheres in the previous review; the change touches no ownership sentence, and the owners stand as recorded there (gluing quotients: GraphsOfSpaces §6.2; torus bundles: SurfaceBundlesAndMappingClassGroupsOfSpheres §4.4; JSJ theorems: GeometricTopology 8.5, 8.5.1; four-dimensional plumbing: GeometricTopologyPartII §12.2; star plumbing combinatorics: CombinatorialHeegaardFloer §4.7). No object has two owners.

Source independence: changed passages only: 5 passages compared with 3 sources ([Wal67] II: 6.2; [NS12]: 5.6 twice, 6.4; [VW25]: 5.6), none shared beyond the standard names of Neumann's moves. Largest share Neu81, as in the previous review; its text and contents could not be read. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: The roadmap develops Waldhausen's graph manifolds (Waldhausen 1967) and Neumann's plumbing calculus (Neumann 1981), which Némethi–Szilárd (2012) use for boundaries of Milnor fibres and Van Why (2025) for divisor boundaries; GeometricTopologyPartII §12.2 consumes Layer 5. This rests on the README's references and on [Wal67] II, [NS12] §4 and [VW25] §2 as read.

## Not verifiable

- Neu81 (5.2, 5.5, 5.6, 6.4, Conventions 7 and 9): not readable legally; its statements, the definition of the normal form included, were checked only through [NS12], [Shi24] and [VW25].
- Wal67, part I (Convention 11, "the definition (I, introduction)"): only part II was readable.
- Mos71 (3.3), Sco83 (2.7), JN83 and NR78 (Convention 5, 2.6): not read; cited by locator only.

## Source issues

- **Error** in VW25 at Theorem 2.17: the source says graphs in normal form are isomorphic exactly when their manifolds are diffeomorphic; it should be orientation-preservingly diffeomorphic, as the chains `(−4, −2)` and `(−2, −2, −3)` show; affects a stated result.

## For the human reviewers

- Not tested: Neumann 1981 (Trans. AMS 268), the source with the largest share of locators, could not be read; neither wording nor arrangement of Layers 5 and 6.4 was compared against it.
- Licence: Neumann–Raymond 1978, Moser 1971, Scott 1983, Jankins–Neumann 1983 and part I of Waldhausen 1967 were not read; their locators in 2.6, 2.7, 3.3 and Convention 11 are unverified.
