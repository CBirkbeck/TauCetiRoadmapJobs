# Review of GeometricConvergenceOfHyperbolicManifolds (pull request #7235 at 6f26f31)
**Verdict:** needs changes

**Summary.** Changes are needed, for two false sentences in Layer 5; the ten findings of the previous review are all repaired. The bijection claimed between orthogeodesics and invariant closed geodesics of a double omits a second family of such geodesics, and one Check describes the jump of a length count in the wrong direction. Both repairs change a few words and leave the other targets as they stand. There are no small corrections and one format note. Several cited classical papers could not be read legally, which is recorded for the human reviewers.

## R01 (P2) — Not every invariant closed geodesic of the double that crosses `∂A` twice is a doubled orthogeodesic

Item 3 of §5.3 (`TauCetiRoadmap/GeometricConvergenceOfHyperbolicManifolds/README.md:794–798`) claims a “bijection from orthogeodesics to the `τ`-invariant closed geodesics of `DA` that cross `∂A` exactly twice”. The map is injective but not onto. Anyone who counts the real spectrum of a double from this item misses closed geodesics, because the missing ones also have real complex length.

Let `P` be a boundary plane of the universal cover, `r` the reflection in it, and `γ ∈ Γ_A` with `γP ≠ P`. Put `h = rγ`. Then `h² = (rγr)γ` lies in `Γ_{DA}`. When `h²` is loxodromic, its closed geodesic is `τ`-invariant, with `τ` acting on it as a half-period shift. It crosses `∂A` twice, both times at one point and at equal oblique angles. It is real because the square of an orientation-reversing loxodromic isometry has no rotation.

An explicit case: `γ(z) = 4z`, `P` the hemisphere over the circle with centre `2` and radius `1/2`, and `A` the quotient by `⟨γ⟩` of the region outside all the hemispheres over `γ^k P`. On the real line `h(x) = (32x − 15)/(16x − 8)`, so the normalized trace of `h²` is `38` and its length is `2 arcosh 19 = 7.2738…`. The axis has endpoints `0.4594…` and `2.0406…`. It meets `γ⁻¹P` and `P` at points that `γ` identifies, making an angle of cosine `0.395…` with `P`. The doubled common perpendicular of `γ⁻¹P` and `P` has length `2 arcosh 15.875 = 6.9138…`, so this is a different geodesic. The construction does not depend on infinite volume: for compact `A` with nonempty boundary, every such `h²` is loxodromic.

Replace the last sentence of item 3 by: “This is a bijection from orthogeodesics to the closed geodesics of `DA` that cross `∂A` exactly twice, both times perpendicularly.” In item 6 (line 815), “meets `∂A` transversally in an even number `2m ≥ 2` of points” should likewise read “crosses `∂A` transversally an even number `2m ≥ 2` of times”, since the geodesic above crosses twice at a single point. Item 4 uses only injectivity and is unaffected.

## R02 (P2) — The Check on the cutoff `L` has the count jumping the wrong way

The first Check of §5.4 (`README.md:860–861`) supposes that `g` has length exactly `L` and its approximants have length slightly above `L`, and concludes that “the count of geodesics of length `≤ L` can drop in the limit”. In that situation the count rises. With approximant lengths `L + 1/n`, each approximant contributes `0` and the limit geodesic contributes `1`. An implementer reading this Check would expect the wrong semicontinuity.

Say instead that the count of geodesics of length `≤ L` “can jump up in the limit”. The hypothesis of the theorem, that `L` is not a length of the limit, is right and needs no change.

## Deferred findings

- D01 — stands.

## N01 — One symbol for two objects in §4.1

In the route of §4.1, `Ĉ` in “`N̂ ∖ Ĉ → N ∖ C`” is the preimage of the cores, while everywhere else `Ĉ` is the Riemann sphere. Another letter for the lifted cores would avoid the clash.

## Earlier review

- R01 — repaired: §6.3 item 7 now treats `k ≥ 1`, and says that for `k = 0` “this imposes no restriction on the index, and `0` is allowed”.
- R02 — repaired: §4.3 uses “the core's real length `|Re(r_i u_i + s_i v_i)|`”, and a Check shows the rotation tending to `π`.
- R03 — repaired: §3.2 compares `Γ_n ∩ C_R` with `Γ ∩ C_S` “With `S > R`”; §3.3 chooses “`S ≠ d(o, γo)` for every `γ ∈ Γ`”.
- R04 — repaired: §1.1 asks for “`x_n ∈ F_n` for all sufficiently large `n`”.
- R05 — repaired: the Summary says “if at least one cusp is filled” and “With a nonempty filled set and slopes fixed”.
- R06 — repaired: §5.1 excludes only “a nontrivial root of unity”.
- R07 — repaired: §6.1 says “the volume-to-area ratio less than `½` of tubes and equal to `½` of cusps”.
- R08 — repaired: §3.5 says “so LatticesInLieGroups §2.3 applies”, and the repeated Lean target is gone.
- R09 — repaired: §3.1 cites `MulAction.orbitRel.Quotient.dist_mk_mk_le` and `MulAction.orbitRel.Quotient.ball_mk`.
- R10 — repaired: §5.4's route and needs cite GeometricTopology §7.2.
- C01, C02 — repaired in the description and in §§5.2, 5.3 and the consumer list.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Kuratowski criterion | `F₀ = ∅`, then `{0}` | Fell limit `{0}`; tail selection `x_n = 0` | agrees | none |
| 1.2 closed subgroups | `⟨rotation 2π/n⟩`; `Γ(m!)` | limits: circle group; `{1}` | agrees | none |
| 1.3 item 0 | dihedral group of order 8; motions `az + c` | non-half-turns lie in the cyclic part; commutators translate by `(a−1)^k b ≠ 0` | agrees | none |
| 1.3 item 2 `discreteTopology_of_tendsto` | `⟨z + 1/n⟩`; `Γ(2+i)` conjugated by `z/n` | limits `ℝ` and `ℂ`, both fixing `∞` | exception needed | none |
| 1.3 item 4 `torsionFree_of_tendsto` | `g_n = e^{1/n}ωz` | limit contains `ωz`, order 3, and is indiscrete | discreteness needed | none |
| 2.2 `isClosed_discreteFaithful` | `ℤ`, `diag(e^{1/n}, e^{−1/n})` | limit trivial, not faithful | hypothesis needed | none |
| 2.2 lemma (a) | elliptic of order `m` | `4 − tr² = 4 sin²(π/m)`: `1` at `m = 6`, `0.753` at `m = 7` | threshold “at most 6” correct | none |
| 2.3 `t2Space_AH` | `z + 1` conjugated by `diag(t, t⁻¹)` | `z + t² → z` | non-elementary image needed | none |
| 2.4 geometric limits | `w_n = 1/n² + πi/n` | `n sinh w_n → πi`; `n sinh(n w_n) → −1` | translations `πi` and `1` | none |
| 3.1 quotient metric | `⟨2z⟩`; all translations | core length `log 2`; metric `abs(log(t/s))` | agrees | none |
| 3.2 `pointedGHConverges_of_tendsto` | `(1+1/n)ℤ → ℤ`, cutoffs 1 and 2 | cut at 1: `{0}` against `{−1,0,1}`; cut at 2: matched | larger cutoff works | none |
| 3.3 ball convergence | point of `B̄(o,4R)` moved at most `8R` | displacement at `o` at most `4R + 8R + 4R = 16R` | `S > 16R` suffices | none |
| 3.4 `isCompact_setOf_displacement` | `⟨e^{1/n}z⟩` | displacement `1/n`; limit all dilations | bound needed | none |
| 3.5 volume | `Γ(m!) → {1}`; fillings | `∞` against liminf `∞`; every term below the limit | only the liminf is bounded | none |
| 4.1 cone angles | coefficients `(2,0)`; `(3/2)(1,0)` | angles `π`; `4π/3` | only the first is `2π/n` | none |
| 4.2 orbifold fillings | figure-eight, `n(1,0)`, `n = 1,2,3` | `S³`; spherical at `π`; Euclidean at `2π/3` | all three excluded | none |
| 4.3 core length | `u = 2πi/(n(p+qτ))`, `ps − qr = 1` | `abs(Re(ru+sv)) = (2π/n)·abs(Im τ)/abs(p+qτ)²` | formula correct | none |
| 4.3 rotation Check | `(2m+1,2)`, `(m,1)` | determinant `1`; `mu + v = πi − u/2` | agrees | none |
| 4.4 monotonicity | `α = 2π/n` | `dV/dn = (−ℓ/2)(−2π/n²) = πℓ/n² > 0` | sign correct | none |
| 5.1 `finite_loxodromicClasses` | figure-eight fibre group, conjugates by `t^j` | equal lengths, distinct classes | finite covolume needed | none |
| 5.1 real traces | trace in `ℤ[ω]`, `tr² > 4` real | least `3`; `2 arcosh(3/2) = 1.92485` | agrees | none |
| 5.2 `sigma`, `realLengthSpectrum` | cyclic group, length `ℓ`; first lengths 1 and 2 | `2j` classes up to `jℓ`; sequence with 1 is larger | agrees | none |
| 5.3 item 3, onto | `γ = 4z`, `P` centre 2, radius 1/2 | invariant geodesic length `7.2738`; doubled perpendicular `6.9138` | fails | R01 |
| 5.3 item 6, crossings | the same geodesic | crossings 2; points of `∂A` met 1 | “points” fails | R01 |
| 5.3 item 5 | planes at distance `w`, height `t` | `arsinh(w/t) ≤ δ` gives `t ≥ w/sinh δ` | agrees | none |
| 5.4 count at `L` | approximants `L + 1/n` | counts `0`; limit `1` | direction fails | R02 |
| 5.4 item 2 | `γ_n → γ`, axes meeting a ball | limit axis exists; `γ` loxodromic of length below `L` | agrees | none |
| 6.1 tube volume | `ℓ = 1`, `tanh r = 1/2` | `V = π/3`, `area = 4π/3`, ratio `1/4` | agrees | none |
| 6.2 `exists_tendsto_covolume` | constant sequence; frames high in a cusp | same group and volume; indiscrete limit | thick framing needed | none |
| 6.3 `isClosed_hyperbolicVolumes`, `wellFoundedOn_hyperbolicVolumes` | nonincreasing volumes, limit `N` | terms `≥ vol(N)` and `≤ vol(N)` | eventually constant | none |
| 6.3 `finite_conjClasses_covolume_eq` | mirror images; volume 0 | at most two classes per isometry type; none | agrees | none |
| 6.3 `derivedSet_iterate_hyperbolicVolumes` | `k = 0`; Whitehead double covers | the set itself; cusps 2 and 3 at one volume | “at least `k`” needed | none |
| 6.3 `nonempty_orderIso_hyperbolicVolumes`, index | least volume; first one-cusped volume | indices `0`; `ω = ω¹·1` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | RandomClosedSetsAndBooleanModels §1.1 | main | yes | Fell topology, compactness, Kuratowski convergence |
| 1.2 | LatticesInLieGroups §2.2 | #7217 | yes | compact Hausdorff, continuous conjugation |
| 1.2 | KleinianGroups §§0.1–0.2, 1.1 | main | yes | action, isometries, proper discontinuity |
| 1.3 | BallQuotientsAndComplexHyperbolicLattices §4.4 | main | yes | closed subgroups of `GL_N(ℂ)` |
| 1.3 | GeometricallyFiniteKleinianGroups §§1.1, 1.3, 1.5, 2.3 | #7236 | yes | fixed sets of commuting elements in §1.3 |
| 1.3 | KleinianGroups §3.3 | main | yes | `2, 3 ∉ (2+i)`, norm 5 |
| 2.1 | GeometricallyFiniteKleinianGroups §9.3 | #7236 | yes | closed embedding for finite `S` |
| 2.2 | GeometricallyFiniteKleinianGroups §§1.3, 1.5, 2.3 | #7236 | yes | inequality with constant 1 |
| 2.3 | GeometricallyFiniteKleinianGroups §§1.3, 2.3 | #7236 | yes | fixed points |
| 2.4 | KleinianGroups §1.3 | main | yes | infinite index gives infinite covolume |
| 3.1 | KleinianGroups §§0.4, 1.1, 5.2 | main | yes | §5.2 is for cofinite groups; GeometricTopology §7.1 covers the rest |
| 3.1 | GeometricTopology §7.1 | main | yes | complete quotients |
| 3.2 | LengthSpacesAndPointedLimitsDictionary §§1.1, 1.3 | #6314 | yes | uniqueness for proper limits |
| 3.3 | GeometricTopology §7.1 | main | yes | quotient model |
| 3.3 | RiemannianGeometry R4 | main | yes | complete manifolds |
| 3.5 | LatticesInLieGroups §2.3 | #7217 | yes | semicontinuity on uniformly discrete families |
| 3.5 | HomogeneousDynamicsOnHyperbolicManifolds §1.5 | #7159 | yes | volume comparison; lattice iff finite volume |
| 3.5 | KleinianGroups §§1.2–1.3, 5.2 | main | yes | fundamental domains |
| 4.1 | GeometricTopologyPartII §1.1 | #3784 | yes | developing map, holonomy |
| 4.1 | GeometricTopology §1.1 | main | yes | collars |
| 4.1 | RiemannianGeometry R4 | main | yes | local isometries are coverings |
| 4.2 | GeometricTopologyPartII §§1.5, 4.1–4.5 | #3784 | yes | §4.5 omits finitely many slopes, as the README says |
| 4.2 | GeometricTopology §§5.2, 7.3 | main | yes | filling, rigidity |
| 4.3 | GeometricTopologyPartII §§1.3, 4.1–4.3, 4.5 | #3784 | yes | real core length in §4.5 |
| 4.4 | GeometricTopologyPartII §§1.3, 4.1, 4.5 | #3784 | yes | Schläfli formula |
| 4.4 | GeometricTopology §7.3 | main | yes | `2.0298…` |
| 5.1 | KleinianGroups §§0.1–0.2, 1.1–1.3 | main | yes | proper discontinuity |
| 5.1 | GeometricTopology §§7.3, 7.3.1 | main | yes | cusp ends |
| 5.1 | GeometricallyFiniteKleinianGroups §§1.1, 1.3–1.4 | #7236 | yes | complex length, closed geodesics |
| 5.1 | HomogeneousDynamicsOnHyperbolicManifolds §1.5 | #7159 | yes | finite generation in dimension 3 |
| 5.1 | BallQuotientsAndComplexHyperbolicLattices §6.3 | main | yes | nontrivial roots of unity, normal subgroup |
| 5.3 | GeometricTopology §§1.1, 1.3, 7.1, 7.3.1 | main | yes | collars, gluing, cusp lattices |
| 5.3 | RiemannianGeometry R4 | main | yes | completeness |
| 5.3 | GeometricallyFiniteKleinianGroups §1.4 | #7236 | yes | axis and length |
| 5.4 | GeometricallyFiniteKleinianGroups §1.4 | #7236 | yes | lengths |
| 5.4 | GeometricTopology §7.2 | main | yes | the Morse lemma in `ℍⁿ` |
| 6.1 | BallQuotientsAndComplexHyperbolicLattices §4.4 | main | yes | covering argument |
| 6.1 | GeometricallyFiniteKleinianGroups §§1.3, 2.3 | #7236 | yes | elementary groups |
| 6.1 | GeometricTopology §§7.3, 7.3.1 | main | yes | Klein-bottle cusp of the Gieseking manifold |
| 6.1 | KleinianGroups §5.2 | main | yes | quotient manifold |
| 6.2 | GeometricTopology §§5.2, 7.3 | main | yes | filling, rigidity |
| 6.3 | KleinianGroups §§5.1–5.2 | main | yes | `hyperbolicVolumes` |
| 6.3 | GeometricTopology §7.3 | main | yes | `3.6638…`, two cusps |
| 6.3 | GeometricTopologyPartII §§4.3–4.5 | #3784 | yes | fillings and volumes |

- Source locators read in the text: 28. In Thurston (printed pages): Theorem 5.8.2 and the Borromean example (pp. 104–105), 5.10.1–5.10.2, 5.11.1–5.11.2a, 5.12.1 and its closing example (pp. 113–120), 6.5.6, 6.6.1–6.6.2 and §6.6 (pp. 138–139), 9.1.1–9.1.8 (pp. 225–229), 13.3.2 (p. 310). In Calegari–Freedman–Walker: Definition 5.3, Lemma 5.4, (5.2.1)–(5.2.3), §5.3.
- Pinned declarations opened: `ClosedSubgroup` (Mathlib/Topology/Algebra/Group/ClosedSubgroup.lean:36); `Subgroup.IsTorsionFreeKleinian` (Kleinian/Basic.lean:84), `Subgroup.IsCofiniteKleinian` (Kleinian/Covolume.lean:133); `dist_mk_mk_le`, `ball_mk`, `dist_mk_mk_eq_zero_iff` (TauCeti/Topology/MetricSpace/Orbit/Quotient.lean:196–211).
- Supplier citations: 44 rows above, every external supplier on a needs line, read on main or at its open head.
- Automatic checks: all passed at this head; none set aside. Rerun: dependency check, 74 roadmaps, 264 edges, 0 problems; section check, 0 findings.
- Elaboration: 19 `sorry` warnings and no other diagnostic. The Lean file changed since the last review only by removing `covolume_le_liminf`.
- Padding probe: none of the 19 admitted theorems closes with `rfl`, `infer_instance`, `simp` or `assumption`.
- No other folder is changed by the pull request; the roadmap is new to main.
- Filed text: none found.

Headline coverage: closedness of `D(G)`, the comparison of algebraic and geometric limits, pointed convergence, compactness, finiteness of the length spectrum and the volume theorems are stated in Lean. Fillings, smooth ball convergence, doubles, spectrum convergence and the topological form of §6.2 are named in the module docstring with the missing carriers.

Downstream use: orbifold fillings converge to `M` (Summary; used by SurfaceSubgroupsOfHyperbolicThreeManifolds), 5 clauses: cusped `M` → GeometricTopology §7.3; coefficients → GeometricTopologyPartII §§4.1–4.3; Kleinian quotient → §§4.1–4.2; geometric convergence → §4.3; volumes → §4.4.

Downstream use: real spectrum and arcs for PositivityOfUniversalPairings §9.1, 5 clauses: `σ` and its order → §5.2; finite multiplicity → §5.1; double → §5.3 item 1; unique shortest orthogeodesic → §5.3 item 2; asymptotic planes and cutting into arcs → §5.3 items 5–6. That section does not cite item 3, so R01 does not break it.

Downstream use: thin part for TamenessAndTheCoveringTheorem, 3 clauses: Margulis constant → §6.1 first item; components for any volume → §6.1 second item; tubes with deep radius → §6.1 fourth item.

Overlap check: read GeometricallyFiniteKleinianGroups (owns elements, complex length, elementary groups, representation topology), TamenessAndTheCoveringTheorem (cites §6.1 for the thin part), SurfaceSubgroupsOfHyperbolicThreeManifolds (takes fillings from here), HyperbolizationOfHakenManifolds (takes `AH(G)` inputs from here), GeometricTopologyPartII (owns deformations, manifold surgery and volumes), KleinianGroups (owns the action, covolume, set of volumes), BallQuotientsAndComplexHyperbolicLattices (owns Zassenhaus and Selberg), GeometricTopology (owns rigidity and cusp geometry); no object has two owners.

Source independence: 16 passages compared with 2 sources (Thurston; Calegari–Freedman–Walker), none sharing wording; Thurston has the largest share of the locators, more than half. Its contents were compared: Layers 1–2 draw on Chapter 9, Layer 4 on Chapters 4, 5 and 13, Layer 6 on Chapters 5 and 6, so the order is not his; the needs lines force it. The other cited works could not be read.

Research link: the real length spectrum and doubles serve Calegari–Freedman–Walker's positivity theorem (2010, Definition 5.3 and Lemma 5.4, read); orbifold fillings and the thin part serve, by the README's consumer list, the roadmaps toward Agol's virtual Haken theorem.

Scope: mainstream mathematics — Kleinian groups and hyperbolic 3-manifolds: Calegari–Freedman–Walker (JAMS 23, 2010), Chuckrow (Ann. of Math. 88, 1968), Jørgensen (Amer. J. Math. 98, 1976), Benedetti–Petronio (Springer, 1992), Kapovich (Birkhäuser, 2001). Venues as checked in publisher records by the previous review; Kapovich's as cited.

Scope evidence: field, geometric topology; the central theorems are in the refereed works above, with Thurston's notes as the detailed locator; none of the cited authors is the pull request's author; the lowest layer is stated on carriers the pinned libraries already have.

## Not verifiable

- Jørgensen (1976), Chuckrow (1968), Jørgensen–Klein (1982), Jørgensen–Marden (1990): no legal readable text found in the previous review's search; the exact scope of §2.2 lemma (b) in particular is not certified.
- Canary–Epstein–Green, Benedetti–Petronio Chapter E, Gromov (Bourbaki 546), Kapovich Chapter 8, Marden Chapter 4: paywalled or without a legal copy; locators not certified.
- Cooper–Hodgson–Kerckhoff Theorem 3.20 and Hodgson–Kerckhoff (1998): not readable; GeometricTopologyPartII §4.5 cites the same theorem for the same formula.

## Source issues

- **Misprint** in Thurston at the fraction before inequality 5.11.2a, printed page 119: the source says boundary area over volume of a tube is below one half; it should be volume over boundary area; affects nothing.
- **Gap** in CFW at §5.3 applying Lemma 5.4, printed page 32: the source says the lemma applies directly with cusps; it should also treat essential arcs crossing annular cusps, which have no perpendicular representative; affects the proof.

## For the human reviewers

- Eleven cited works (listed under what could not be verified) were not readable legally, so their locators and wording were not compared; the most-cited source, Thurston's notes, was read with its table of contents.
