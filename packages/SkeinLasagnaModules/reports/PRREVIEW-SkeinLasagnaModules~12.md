# Review of SkeinLasagnaModules (pull request #3777 at 42259b2)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no finding remains. Monoidality is now stated for disjoint open sub-balls of an abstract 3-ball, with inclusion isomorphisms, and §§1.3, 1.5, 2.2 and 2.3 use that form consistently; the seven small corrections and the format note of the previous review are all applied. There is one format note and one question for the author, neither blocking. One fact about the sources is left for the human reviewers.

## N01 — The statement of Theorem 3.10 in §5.3 names neither the attaching link nor the sum over classes

"`S₀^𝓗(W₄; L)` is the quotient of the cabled module of `W₁` by the three-handle coequalizers" (§5.3, line 692). The source's statement is, for each class `α'`, a quotient of the direct sum over the classes `α` reducing to `α'` of the cabled modules `S₀^{𝓗,α}(W₁; K, L)`, `K` the attaching link of the two-handles of `W₂`. Would "the cabled modules of `(W₁; K, L)` of §5.2, `K` the attaching link of the two-handles, summed over the classes as above" do?

## Questions for the author

- §1.3 (line 255) computes `ι` and `μ` "through diffeomorphisms of the balls onto `ℝ³` that agree near the links". Is agreement on a closed ball containing the link meant? The disc theorem of GeometricTopology §3.3 gives that, and then two choices differ by a diffeomorphism of `ℝ³` fixing a ball, which is isotopic to the identity rel that ball (the restriction `Diff⁺(ℝ³) → Emb⁺(D³, ℝ³)` is a homotopy equivalence), so `ι` is independent of the choice. For diffeomorphisms agreeing only near the link, independence would need every loop of links to act trivially on `KhR_N`, which I could not check and the README does not claim.

## Previous findings

- R01 — repaired: "for disjoint abstract 3-balls `D₁, D₂` that are open subsets of `D` … maps `μ : 𝓗(D₁, L₁) ⊗_R 𝓗(D₂, L₂) → 𝓗(D, L₁ ⊔ L₂)`", with `ι : 𝓗(D', L) ≅ 𝓗(D, L)`; §2.2 names `X_T`; §1.5 uses a closed ball `C × [0, 1]`.
- C01 — repaired: "It is the zeroth homology of the blob complex of lasagna fillings."
- C02 — repaired: "If `𝓗` is over a field `k` and its monoidality maps are isomorphisms, one-handles are cut along their cocores".
- C03 — repaired: the filtered movie maps are under GlNLinkHomologyFunctoriality §9.1, which §1.4 lists; EquivariantGlNLinkHomology §6.1 is cited for "filtered Reidemeister equivalences".
- C04 — repaired: `w_S(L)` is "the *writhe*" throughout (Ren–Willis, §2.3, after (9)); `frᵢ` stays the framing coefficient.
- C05 — repaired: Theorem 3.10 stands in §5.3, "for every `𝓗`, from §§4.2, 5.2 and the above" (see N01).
- C06 — repaired: Conventions 3 defines framed tangles on KnottedSurfaceMovies §§1.1, 1.3, with a supplier contract and a scope line.
- C07 — repaired: "as a smooth manifold with boundary (… `TauCeti.ballExterior` is charted only as a topological manifold with boundary)".
- N01 — repaired: "(Morrison–Walker–Wedrich, Definition 5.3)".

## Verified sound

| Statement | Instances tried | Values computed (README / source or library) | Result | Change |
|---|---|---|---|---|
| §1.2(4) monoidality on sub-balls | trivial theory; `μ = 0`; `U ⊂ D' ⊂ D` for `KhR_N` | `ι = id`, `μ` = multiplication `R ⊗ R → R`, transitive, unital; `μ = 0` fails unitality `μ(1 ⊗ v) = v`; `ι` = identity of `R[X]/(X^N){1−N}` | determined, consistent | none |
| §1.2(4) target defined | disjoint open `D₁, D₂ ≅ ℝ³` in `D ≅ ℝ³`, compact links | each `Lⱼ` in a closed ball of `Dⱼ`; two disjoint closed balls in `ℝ³` are standard (GeometricTopology §3.3), so `L₁ ⊔ L₂` is split in `D` | defined | none |
| §1.2(4) against MWW §4.3 | MWW19 lines 844–859 | source: `B := B₁ #_∂ B₂`, split union, tensor product; README: any `D` containing both | agrees, README resolves the sum | none |
| §1.3 `ι`, `μ` for `KhR_N` | `D' ⊂ D`, closed ball `C ⊃ L` | charts of `D'`, `D` made equal on `C` by the disc theorem; fibre of `Diff⁺(ℝ³) → Emb⁺(D³, ℝ³)` contractible ⇒ independent of choice | holds for agreement on a ball | question |
| §1.4 filtered with `γ = 1 − N` | `U₀`, `N = 2`, birth | `j`-degree `(N−1)χ = 1`, so `q`-degree `−1 = −χ`; `q(1) = −1`; GlNLinkHomologyFunctoriality §9.1 states degree `(N − 1)χ`, Layer 9 over `ℂ` | agrees | none |
| §1.5 copairing in `C × [0, 1]` | `U₀`, `KhR_N` | `∂(C × [0,1])` rounded `≅ S³`; `χ(annulus) = 0`; terms `X^k ⊗ X^{N−1−k}` of degree `(1−N+2k) + (N−1−2k) = 0` | agrees | none |
| §2.2 tree complement | one input ball, `T` an arc; no input balls | `X_T` = closed 3-disc ∪ open collar `S² × [0,1)` ≅ `ℝ³`; outgoing `∂B ∖ N(T)` open disc; seam a 2-sphere; no inputs: `X_T` open disc | abstract 3-balls, as stated | none |
| §2.3 composite | sources and targets in order | `𝓗(∂Bᵢ) → 𝓗(∂Bᵢ∖{qᵢ}) → 𝓗(∂Bᵢ∖N(T)) → 𝓗(X_T) → 𝓗(∂B∖N(T)) → 𝓗(∂B∖{q}) → 𝓗(∂B)`; sphere, no inputs: degree `2(1−N) ≠ 0` ⇒ `0` | composable; Check true | none |
| §2.2–2.3 against MWW proof of Theorem 5.2 | MWW19 lines 943–961 | source: complement of `N` ≅ `ℝ³ × [0,1]`, `X` the boundary connect sum along `T`, evaluation and monoidality | agrees | none |
| §5.3 Theorem 3.10 | MWW22 lines 677–704; `W₄ = S⁴`, `m = n = p = 0` | proof uses Proposition 3.4, Theorems 3.2, 3.7 only (§§4.2, 5.2, 5.3 here, all for every `𝓗`); `S₀(B⁴; ∅) = R = S₀(S⁴)` | agrees, no field needed | N01 |
| Conventions 4 writhe | Hopf link framings `0`; `n`-framed unknot | `0 + 0 + 2·1 = 2` = two positive crossings of a blackboard-framed diagram; `n`; RW24 lines 528–530 define `w` as linking with the push-off | agrees | none |
| Conventions 7 degree of a filling | MWW19 line 1062; sphere, `N = 2` | `deg F = Σ deg vᵢ + (0, (1−N)χ(Σ))` in Definition 5.3; `(0, −2)` | agrees | none |
| Conventions 3 framed tangles | KnottedSurfaceMovies Conventions 1–2, §§1.1, 1.3 | compact oriented `M`, signed `E ⊂ ∂M`, oriented tangles, isotopy rel boundary; §1.3 glues along boundary subsurfaces | citations resolve | none |
| Overview one-handle clause | trivial theory over `k` | `k[H₂(S¹ × S³)] = k`; hypothesis now as in §§4.5, 5.4 | agrees | none |

The rows for the untouched statements stand as in the previous review, of `ca7d842`.

- Source locators checked against the text this round: 6 (Ren–Willis §2.3 after (9); Morrison–Walker–Wedrich §4.3, Proposition 4.15, proof of Theorem 5.2, Definition 5.3; Manolescu–Walker–Wedrich Theorem 3.10 with its proof), in arXiv:2402.10452v3, arXiv:1907.12194v3, arXiv:2206.04616v2. The seeded sample falls in the changed passages at 1.1, 1.3, 2.1–2.2, 5.4; the rest stands as before.
- Library declarations opened at the pin: `TauCeti.ballExterior`, `Topology.IsOpenEmbedding.ballExteriorChartedSpace` (TauCeti/Geometry/Manifold/Boundary/BallExterior.lean): a `ChartedSpace` on the half-space, no `IsManifold` instance.
- Cross-roadmap citations resolved: GlNLinkHomologyFunctoriality §9.1 and Layer 9 (open head); EquivariantGlNLinkHomology §6.1 (open head); KnottedSurfaceMovies Conventions 1–2, §§1.1, 1.3 (open head); GeometricTopology §1.3 (handle attachment "with the corner rounded") and §3.3 (the disc theorem for arbitrary centres) on main.
- Automatic checks: all passed. Dependency check: `depcheck: 49 roadmaps, 218 edges, 0 problem(s)`; no UPWARD or CYCLE line. The pull request changes nothing outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives no message; the file declares nothing (no `sorry`, no `set_option`), so there is no `#check` comparison and no one-tactic probe to run. The docstring's list of what is not statable is unchanged apart from the ball-exterior clause, which is accurate.
- The pull request's title and description agree with this head: a new roadmap, five open suppliers including KnottedSurfaceMovies, no declaration in `Suggested.lean`.
- Overlap check: read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, KnottedSurfaceMovies, SurfacesInFourManifolds, EquivariantGlNLinkHomology (open), KhovanovHomology, GeometricTopology, DiagrammaticCoherence (main). Tangles in three-manifolds rel boundary points: KnottedSurfaceMovies §§1.1, 1.3 (cited; framings added here). Filtered movie maps: GlNLinkHomologyFunctoriality §9.1 (cited). Writhe of framed links in abstract 3-spheres, lasagna operad, modules, blob complex: this roadmap only.

Source independence: changed passages only; 5 passages compared with 3 sources (Morrison–Walker–Wedrich, Manolescu–Walker–Wedrich, Ren–Willis), none shared beyond formulas and standard terms. Largest share Ren–Willis, about 30 of about 110 named citations; the diff adds, removes and reorders no layer, so the arrangement stands as compared in the previous review: independent.

Research link: Layers 2–5 build the skein lasagna modules of Morrison–Walker–Wedrich (2022) with the handle formulas of Manolescu–Neithalath (2022) and Manolescu–Walker–Wedrich (2023); Layer 7 is the Lee module and lasagna `s`-invariants with which Ren–Willis (2024 preprint) detect an exotic pair of knot traces. Rests on the README overview and Ren–Willis §1.

## Not verifiable

- Numbering in the journal versions of the sources: not read; the README cites the arXiv versions explicitly.
- Whether loops of links act trivially on `KhR_N` (the question above): no source read states it.

## Source issues

- **Misprint** in Morrison–Walker–Wedrich, arXiv:1907.12194v3, at Definition 5.3, p. 22: the source says the surface of a filling of `W` is properly embedded in `X` minus the balls; it should be `W` minus the balls; affects nothing.

## For the human reviewers

- Ren–Willis (arXiv:2402.10452v3), the source with the largest share of locators (about 30 of about 110), and Morrison–Walker–Wedrich, *Invariants of surfaces* (arXiv:2401.06600v3), are cited in README References as arXiv preprints only; the other sources carry journal references.
