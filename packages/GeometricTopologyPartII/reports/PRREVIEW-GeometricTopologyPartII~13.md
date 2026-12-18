# Review of GeometricTopologyPartII (pull request #3784 at 01721b4)

**Verdict:** needs changes

**Summary.** Changes are needed in §9.2, which this head rewrote. Its deduction of the theorem on complements starts from a homeomorphism of exteriors, while the theorem it claims (`gordon_luecke`) assumes a homeomorphism of open complements, and nothing supplies the passage between the two; and the same deduction is claimed by GeometricTopology 8.1 as revised in the pull request this one depends on, so the theorem has two owners. The three small corrections of the previous review are repaired. There are three new small corrections and one format note, none blocking, and one question carried over. The Lean file could not be elaborated in this session (the pinned package directory was missing); the human reviewers' points are the two on geometrization from the previous round.

## R01 (P2) — §9.2 deduces the theorem on complements from a homeomorphism of exteriors, and nothing provides the step from complements to exteriors

An implementer who follows §9.2 (lines 1315–1320) proves a statement about exteriors and cannot conclude `gordon_luecke`. The route begins "for nontrivial knots `K`, `J` with a homeomorphism `h : X_K ≃ₜ X_J` of exteriors". The target it names, `gordon_luecke` in GeometricTopology's `Suggested.lean`, has as hypothesis a homeomorphism of the open complements, `(range K)ᶜ ≃ₜ (range J)ᶜ`, and GeometricTopology 8.1 states it the same way ("knots with homeomorphic complements"). A homeomorphism of open complements does not restrict to the exteriors: it need not carry a tubular neighbourhood to a tubular neighbourhood. That the interior of a compact `3`-manifold with torus boundary determines the manifold is a theorem about the uniqueness of the collar of the end, not a formality. I searched GeometricTopology 5.1, 5.2, 8.1 and 8.5.2 and DehnSurgeryIntersectionGraphs §§6.1–6.2: they give the deformation retraction of the complement onto the exterior and the comparison of fundamental groups, which serve the unknot case, and nothing that turns a homeomorphism of complements into one of exteriors. The *Needs:* line of §9.2 lists no such item either.

Add the step to §9.2 as a target with its source: tame knots in `S³` with homeomorphic complements have homeomorphic exteriors (the reference usually given is Edwards, *Concentricity in 3-manifolds*, Trans. Amer. Math. Soc. 113 (1964); I did not open it, so the locator is yours to supply). Then begin the route from a homeomorphism of complements. If the deduction is left to GeometricTopology 8.1 as R02 allows, the step is owed there, and §9.2 should say so.

## R02 (P2) — The deduction of `gordon_luecke` has two owners: §9.2 here and GeometricTopology 8.1 as revised by the pull request this one depends on

A reader cannot tell which roadmap proves that knots are determined by their complements. This head says it is proved here: "Deduce the theorem on complements, GeometricTopology 8.1's `gordon_luecke`" (§9.2, line 1315); the disposition table gives "8.1 | Gordon–Luecke theorem on complements | here, Layer 9.2" (line 1725); the consumers' paragraph says GeometricTopology consumes it "(8.1, from Layer 9.2)" (line 1698); the summary lists it among the theorems GeometricTopology "states and assigns to this roadmap" (line 40); and the Lean docstring counts it among those "whose proofs are targets here".

Pull request #7224 (DehnSurgeryIntersectionGraphs), which the description lists as merging first, also revises GeometricTopology. At its head, GeometricTopology 8.1 reads: the proofs of the first two "are targets of this layer, and the third is deduced below from the Gordon–Luecke filling theorem, whose proof is DehnSurgeryIntersectionGraphs §6.2"; its paragraph on GeometricTopology, Part II no longer lists the Gordon–Luecke theorem; and the scope section of DehnSurgeryIntersectionGraphs says "the deduction of the complement form (`gordon_luecke`) stay there", that is, in GeometricTopology. (On main today GeometricTopology 8.1 still gives the proof to Part II, by another route.) Once #7224 merges, the three sentences above are false and the deduction is planned twice. The part of it for nontrivial knots is already GeometricTopology 8.1's extension theorem on main; what §9.2 adds is the unknot case.

Choose one owner. Within this folder the smallest change is: in §9.2 say that the complement form is GeometricTopology 8.1's deduction from DehnSurgeryIntersectionGraphs §6.2 and is cited, not proved, here; change the table row's owner to GeometricTopology 8.1; drop the item from the consumers' paragraph, the summary, the guide, the "owns" list and the Lean docstring. The unknot case can stay as a Check. If instead the deduction is to stay here, the revision of GeometricTopology in #7224 and the scope sentence of DehnSurgeryIntersectionGraphs must hand it to this roadmap, and the description should say so.

## C01 — §9.1 describes CGLS Theorem 2.0.1 as a statement about a boundary component; the supplier states it for an essential torus in the interior

In the route of §9.1 (line 1286) Theorem 2.0.1 is glossed as "a torus boundary component compressing in two fillings at distance at least two forces a cable space". DehnSurgeryIntersectionGraphs §4.3, which this head now cites for it, states: if an essential torus `S` in the interior of `M` compresses in `M(r)` and `M(s)`, then `Δ(r, s) ≤ 1` or `S` and `∂M` cobound a cable space. The statement about a torus of `∂M` is its Theorem 2.4.4, with a different conclusion (`M` is a cable space or `T² × I`). The supplier contract (line 1901) has the right form, and it is the one the toroidal case uses, the outermost JSJ torus being an essential torus in the interior. Use the contract's wording in §9.1.

## C02 — §9.2 says both supplier sections are consumed; the supplier contract says Property P is not

§9.2 (line 1313) says of DehnSurgeryIntersectionGraphs §6.2 and §6.5: "Both are consumed here as stated". The contract (line 1904) says §6.5 is "named in §9.2 and the disposition table and not consumed here", and the *Needs:* line of §9.2 lists only §6.2. Nothing in §9.2 uses Property P. Say in §9.2 that the filling theorem is consumed as stated and that §6.5 is named only for the disposition table.

## C03 — The description calls four suppliers open that are on main, and its summary block still lists Gordon–Luecke as a target

The description says the trace theorems are "in the SchurWeyl extension" and "the SurfaceGroupCharacterVarieties extension", each with a pull-request link, and counts GraphManifolds and CerfTheory among "the open sibling roadmaps". All four are on main: SchurWeyl §§10.6–10.10, SurfaceGroupCharacterVarieties §§0.5, 0.7, 4.1, 7.2, 7.3, GraphManifolds §§3.2, 5.1–5.6 and CerfTheory §5.3 resolve there. The open suppliers are DehnSurgeryIntersectionGraphs, EquivariantKhovanovHomology and TanglesLongKnotsAndSatellites. The summary block says "Further targets include Gordon–Luecke"; at this head only the complement form is claimed (and see R02). The text would be right as: "SchurWeyl Layer 10 and SurfaceGroupCharacterVarieties, both on main", "the roadmaps GraphManifolds and CerfTheory on main, and the open sibling roadmaps EquivariantKhovanovHomology, TanglesLongKnotsAndSatellites and DehnSurgeryIntersectionGraphs", and in the block "the theorem that knots are determined by their complements, from the Gordon–Luecke filling theorem".

## N01 — The guide to the layers does not place §8.4

The guide (lines 95–99) gives the needs of §§8.1–8.2 and §8.3 and mentions geometrization only under Layer 9.1; §8.4, now in Layer 8, needs GeometricTopology 7.3 and 8.6. One clause would do: "and §8.4 geometrization as GeometricTopology 8.6 states it".

## Questions for the author

- §5.3 (line 953) states that the dual surface can be chosen `∂`-incompressible for every compact orientable irreducible `M̄`. With torus boundary this follows from incompressibility (Hatcher, Lemma 1.11). Boyer–Zhang's Proposition 4.7 does not include `∂`-incompressibility. Is the statement meant only for torus boundary, as in the rest of Layer 5? Culler–Shalen's Proposition 2.3.1 could not be read.

## Verified sound

Previous review, remark by remark.

- C01 (Boyer–Zhang pointer in §5.1): repaired. The lattice description now cites "Serre, *Trees*, Chapter II, §1.1" and the stabiliser clause "Boyer–Zhang, §4, p. 759, for the action of `PSL(2, F)`"; BoyerZhang line 931 has the stabilisers conjugate in `PGL₂(F)` to `PSL₂(𝒪_v)` on printed p. 759.
- C02 (guide and §8.3): repaired. "needs only GeometricTopology Layers 8 and 11 in §§8.1–8.2, and in §8.3 also GeometricTopology 1.7.2 and the CerfTheory roadmap".
- C03 (uncited route inputs): repaired. §3.2 derives openness from §4.1 with Mathlib `AnalyticAt.eventually_constant_or_nhds_le_map_nhds` (present at the pin, `Mathlib/Analysis/Complex/OpenMapping.lean`); §12.1 cites "Browder, *Surgery on Simply-Connected Manifolds*, Chapter V" (not readable).
- The question on §5.3 stands (above).

| Statement | Instances tried | Values computed (source or library side / roadmap side) | Result | Change |
|---|---|---|---|---|
| 1.1 development (`exists_developingMap`, `exists_smul_of_isDevelopingMap`) | `−1 ∈ SL₂(ℂ)` on `ℍ³`; uniqueness on connected `M` | `−1` fixes all points, excluded by `hG`; `g D = g′ D` on an open image forces `g = g′` | true | Goldman not readable |
| 1.3 Ehresmann–Thurston | compactness dropped | open figure-eight complement: nearby nonparabolic `ρ` not holonomy of a complete structure (§4.2) | holds | sources not readable |
| 2.1 points of `X_k(Γ)` (`exists_semisimple_of_traceFunction`, `exists_conj_of_trace_eq`) | char 2, `Γ = ℤ/2`; `δ = 1` | `t(g)² = t(g²) + t(1) = 0`, rep trivial, trace `2 = 0`; `t(γ⁻¹) = t(γ)` without dividing by 2 | true | none |
| 2.3 knot groups, `PSL₂` | MPvL §§2.1.1–2.1.2 | source: `X^a ≅ 𝔸¹`, `X^na` closed, `H²(Γ, μ₂) = 0`, `Hom(Γ, μ₂) = μ₂` negates odd traces / README same | holds | none |
| 2.4 peripheral restriction | cyclic filling | characters of `M̄(α)` reducible, lie in `{I_α = 2}` | holds | CCGLS §2 not readable |
| 3.1 dimension bound | Thurston Thm 5.6, Lemmas 5.6.1–5.6.2 | `χ(N) = −k`, `m − p = 1 + k`, `3m − 3p − 2k = k + 3`, minus 3 gives `k` | holds | none |
| 3.2 openness at `χ₀` | product of one-variable maps | `u_i ↦ ±2cosh(u_i/2)` nonconstant, open; product of open maps open | holds | none |
| 3.3 infinitesimal rigidity | Porti Thms B.1, B.7, Cor. B.4, Prop. 4.20(c)(i) | source: one cusp, `k₁ + k₂` even, `k₁ ≠ k₂`: `dim H¹ = 1`; `H¹(M, T²) → H¹(M)` zero / README `k = 1` | holds | none |
| 3.4 `PSL₂` canonical component | MPvL §2.1.2 | source: map `X₀ → Y₀` from the `μ₂`-quotient / README degree one or two | holds | none |
| 4.2 completion | `(2, 0)`; `u = 0` | cone angle `π`, not a manifold; coefficient `∞` is the cusp; Purcell Ch. 6 is "Completion and Dehn Filling" | holds | none |
| 4.3 Neumann–Zagier | Hodgson–Masai Remark 2.1, (2.3), (3.3), (5.1), Ex. 5.1; Garoufalidis–Zagier §2 | source: `−v = Σ c_n uⁿ`, `c₁ = −τ`, even `c_n = 0`; m004 `τ = −2√3 i` / README same; `Q(0,1) = 12/(2√3) = 2√3` | holds | none |
| 4.4 (`hyperbolic_dehn_surgery`) | Thurston Thm 5.8.2, Thm 4.7 | source: neighbourhood of `(∞,…,∞)`; exceptions `(1,0),(0,1),(1,1),(2,1),(3,1),(4,1)` / README `∞, 0, ±1, …, ±4` | true | none |
| 4.5 (`hyperbolic_dehn_surgery_volume`) | incomplete `g₀`; Thurston Thm 6.5.6 | pinned `HyperbolicMetric` has a field `complete`, so an incomplete `g₀` of smaller volume is excluded; `−½∫₀^{2π} α/Q dα = −π²/Q` | true | none |
| 5.1 tree | `diag(ϖ, ϖ⁻¹)`; `[[1, ϖ⁻¹],[0,1]]` | trace valuation `−1`, translation 2; sends `ϖe₂ ↦ e₁ + ϖe₂`, fixes `[𝒪 ⊕ ϖ𝒪]`, not `[𝒪²]` | holds | none |
| 5.2 ideal points | Boyer–Zhang pp. 757–760 | source: valuation at ideal point extends to `F`, tautological `P`, `γ` fixes a point iff `f_γ(x)` finite / README same | holds | none |
| 7.1 normal form | `r = 2`; trace of `AB⁻¹` | `tr = 1 − (2 − r) + 1 = r`; dictionary `u = r − 2`: `u² + (3 − y)u + 3 − y = (1 − r)y + r² − r + 1` | holds | none |
| 7.3 groups of `J(k, l)` | MPvL (4)–(6) | source: `⟨a,b | a wⁿ = wⁿ b⟩`, `⟨a,b | a wⁿ b = w^{n+1}⟩` / README same | holds | none |
| 7.4 MPvL theorems | Thms 1.1, 1.2, Cor. 1.5; `(2,−2)`, `(4,2n)`, `(4,4)` | `3·1 − 1 − 1 + 0 = 1`; `(2 − 1)(|n| − 1)`; `|n| − 1 = 1`; source names figure-eight and `J(4,4)` as genus one | holds | none |
| 8.1 JSJ | Hatcher Thm 1.9, Lemmas 1.10–1.11, Props 1.12–1.14 | source: compact irreducible orientable, minimal collection unique up to isotopy / README closed case | holds | none |
| 8.3 (`exists_diffeotopy_of_homotopic`, `existsUnique_diffeotopic_torusLinear`) | `A ≠ A′`; `diag(−1,1,1)` | different action on `H₁`; orientation reversed, index two | true | none |
| 8.4 hyperbolicity of atoroidal pieces | solid torus, `T² × I` | both Seifert fibred, excluded; pinned decomposition pieces are Seifert or finite-volume hyperbolic | holds given geometrization | N01 |
| 9.1 cyclic surgery | `T(2,3)`; CGLS 2.0.1 against DehnSurgeryIntersectionGraphs §4.3 | fillings `5`, `7`: `Δ = 2`, `L(5, 9) = L(5,4)`, `L(7, 9) = L(7,4)`; 2.0.1 is for an essential torus in the interior | holds; gloss wrong | C01 |
| 9.2 Gordon–Luecke on complements | hypothesis of `gordon_luecke`; owner at the head of #7224 | Lean: `(range K)ᶜ ≃ₜ (range J)ᶜ` / README route: `X_K ≃ₜ X_J` of exteriors; GeometricTopology 8.1 there: "the third is deduced below" | route does not reach the target; two owners | R01, R02, C02 |
| 10 lens spaces (`nonempty_lensSpace_diffeomorph_iff`, `…_homeomorph_iff`) | `m = 1`; `k = 0`; `m = 7`; `m = 5`, `n = 3` | both sides true; `a = q′q⁻¹`; `2 ≡ 3²`; cubes mod 5 are `1,3,2,4`, classes `{±a}` against `{±1},{±2}` | true | none |
| 11.1 fibred faces | `T³`; `Σ_g × S¹` | `x = 0`, excluded; slab `|b| ≤ 1/(2g − 2)`, fibred iff `b ≠ 0` | holds | source not readable |
| 12.1 plumbing | `n = 1`; triangle; chain of `−2` | `[[0,1],[−1,0]]`; determinants `0` and `−4`; `|det| = k + 1` | holds | none |

- Downstream use: hyperbolic Dehn surgery with volumes (consumer GeometricTopology 7.3), 6 clauses: `M` → `TauCeti.IsFiniteVolumeHyperbolic`; compact core → GeometricTopology 7.3; slopes → `TauCeti.Slope`; filling → `TauCeti.DehnFilling` (one knot; `k` cusps not statable, said in the docstring); volume → `TauCeti.hypVolumeOfMetric`, `cuspedVolume`; finiteness → `Set.Finite`.
- Downstream use: `π₀ Diff(T³) ≅ GL₃(ℤ)` (consumers FourDimensionalTorusSurgery, DiffeomorphismGroupsOfThreeManifolds), 5 clauses: `T³` → `Torus3`; diffeomorphism → Mathlib `Diffeomorph`; isotopy → `TauCeti.Diffeotopy`; `GL₃(ℤ)` → Mathlib `GL`; linear map → `torusLinear` through `Matrix.smulVecHom`.
- Downstream use: knots are determined by their complements (consumer GeometricTopology 8.1, `gordon_luecke`), 5 clauses: knots → `TauCeti.SmoothCircleEmbedding`; homeomorphism of complements → no provider for the passage to exteriors (R01); filling theorem → DehnSurgeryIntersectionGraphs §6.2; extension over the filling → GeometricTopology 8.1; unknot case → GeometricTopology 8.1's knot-group theorem.
- Source locators checked against the text: 31 (Porti Thms B.1, B.7, Cor. B.4, Prop. 4.20; Boyer–Zhang pp. 757–760, Props 4.2, 4.7, 5.2; MPvL Thms 1.1, 1.2, Cor. 1.5, §§2.1.1, 2.1.2, 2.2.2, Prop. 2.1, (4)–(6); Hodgson–Masai Remark 2.1, (2.3), (3.3), (5.1), Example 5.1, footnote 1; Garoufalidis–Zagier §2; Hatcher Thm 1.9, Lemmas 1.10, 1.11, Props 1.12–1.14; Thurston Thms 4.7, 5.6, 5.8.2, 6.5.6, Lemmas 5.6.1, 5.6.2; Purcell Ch. 6).
- Library declarations opened at the pins: `TauCeti.HyperbolicMetric` with its field `complete` (`TauCeti/Geometry/Manifold/Riemannian/Hyperbolic.lean`), `TauCeti.IsFiniteVolumeHyperbolic`, `HasFiniteVolume` (`…/Hyperbolic/FiniteVolume.lean`), `TauCeti.hypVolumeOfMetric` (`…/Hyperbolic/Volume.lean`), `TauCeti.GeometrizationConjecture`, `TauCeti.IsGeometricTorusDecomposition` (`TauCeti/LowDimTopology/Geometrization.lean`), `Matrix.smulVecHom` (`TauCeti/Topology/Algebra/Module/Matrix.lean`), Mathlib `AnalyticAt.eventually_constant_or_nhds_le_map_nhds`.
- Cross-roadmap citations resolved this round: DehnSurgeryIntersectionGraphs §§4.3, 6.2, 6.5 and its `isEmpty_homeomorph_sphere_of_dehnFilling`, `not_simplyConnectedSpace_of_dehnFilling` (at the head of #7224); GeometricTopology 5.1, 5.2, 8.1, 8.5.2 and `gordon_luecke` (main and the head of #7224); SchurWeyl §§10.6–10.10; SurfaceGroupCharacterVarieties §§0.5, 0.7, 4.1, 7.2, 7.3; IntegralHeckeAndGaloisDeterminants 0.2, 0.5, 1.2; GraphManifolds §§3.2, 3.3, 5.1–5.6, 6.1–6.2; FourManifolds §§1.4, 1.6; CerfTheory §5.3; TanglesLongKnotsAndSatellites §§6.1–6.4; EquivariantKhovanovHomology §§7.4–7.5; FreeGroupsAndLimitGroups 4.6–4.9; MorseNovikov §4.1; SchemeAndStackFoundations §0.7. No roadmap on the forbidden list is cited. DehnSurgeryIntersectionGraphs does not cite this roadmap, so there is no cycle.
- Elaboration: not run in this session (see Not verifiable). The worker's targeted build of this head passed, and its elaborated types of the 17 declarations agree with the README statements, with no binder lost. Since the head the previous review elaborated, `Suggested.lean` changed only in its module docstring, so that round's one-tactic probes (no theorem closes by `rfl`, `trivial`, `simp`, `infer_instance` or `decide`) still apply.
- Dependency check: `depcheck: 41 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Nothing in the pull request lies outside the roadmap folder; the head merges with main without conflict.

Overlap check: read DehnSurgeryIntersectionGraphs, GeometricTopology (main and its revision in #7224), TanglesLongKnotsAndSatellites, GraphManifolds (scope and consumers), SurfaceBundlesAndMappingClassGroupsOfSpheres (searched for `T³`). The Gordon–Luecke filling theorem and Property P: DehnSurgeryIntersectionGraphs, cited here. The deduction of `gordon_luecke`: claimed here and by GeometricTopology 8.1 at the head of #7224 (R02). CGLS Theorem 2.0.1: DehnSurgeryIntersectionGraphs §4.3, cited here. Riley normal form and the groups of `J(k, l)`: TanglesLongKnotsAndSatellites, cited here. Plumbed three-manifolds: GraphManifolds, which names this roadmap for four-dimensional plumbings. `π₀ Diff(T³)`, the development theorem and the Ehresmann–Thurston principle: here; DiffeomorphismGroupsOfThreeManifolds, SeifertFiberedSpaces and GeometricConvergenceOfHyperbolicManifolds cite them. Nothing shared with SurfaceBundlesAndMappingClassGroupsOfSpheres.

Source independence: 13 passages compared with 7 sources (Thurston's notes, Hatcher, Porti's survey, Boyer–Zhang, Macasieb–Petersen–van Luijk, Hodgson–Masai, Garoufalidis–Zagier), nothing shared beyond forced formulas, hypothesis lists and statements of a dozen words; largest share Thurston's notes, about 21 of about 160 locators; contents compared with the table of contents of Thurston's notes (chapters 4–6): independent (Layers 3–4 draw on §§4.4, 5.6, 5.8, 5.11 and 6.5 out of order as their *Needs:* lines force, and Layers 1, 2 and 5–12 have no counterpart there). Goldman's book and the texts under Not verifiable could not be compared.

Research link: Layers 3–7 and 9 prove the deformation and character-variety theory of Thurston 1979, Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Boyer–Zhang 1998 and Macasieb–Petersen–van Luijk 2011; §12.3 proves Piccirillo 2020. Basis: the README, and Thurston's notes, Boyer–Zhang and Macasieb–Petersen–van Luijk, which I read.

Scope: mainstream mathematics — three-manifold topology: Culler–Shalen, Ann. of Math. 117 (1983); Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987); Gordon–Luecke, J. Amer. Math. Soc. 2 (1989); Piccirillo, Ann. of Math. 191 (2020), venues verified through Crossref; Boyer–Zhang, Ann. of Math. 148 (1998), from its running heads. No cited work is by the pull request's author.

## Not verifiable

- Elaboration of `Suggested.lean`: the directory of pinned packages that the checkout links to was absent during this session, so `lake env lean` stopped before reading the file. The pinned declarations were read on GitHub at the pinned commits instead.
- Goldman, *Geometric Structures on Manifolds* (§§1.1, 1.3): no legal copy reachable (the page of its author was refused as not naming him); Canary–Epstein–Green, Lemma 1.7.2 (§1.3): waived.
- Culler–Shalen 1983 (§§2.1, 2.2, 5.1–5.3), Culler–Gordon–Luecke–Shalen 1987 (§§4.6, 5.4, 9.1) and Gordon–Luecke 1989, Theorems 1 and 2 (§9.2): waived; checked only as Boyer–Zhang, Macasieb–Petersen–van Luijk and DehnSurgeryIntersectionGraphs restate them.
- Cooper–Culler–Gillet–Long–Shalen 1994, §2 (§2.4, Layer 6), Serre's *Trees* (§5.1), Browder, Chapter V (§12.1), Culler 1986 (§1.2), Thurston's norm memoir (§11.1), Milnor 1966 (Layer 10), Neumann–Zagier 1985 (through Hodgson–Masai only), Waldhausen 1968 (§8.3), Piccirillo's two papers (§12.3): not read.
- Edwards 1964, named in R01 as the usual reference: not opened.

## Source issues

- none

## For the human reviewers

- Scope: §8.4 derives the hyperbolicity of atoroidal pieces from `TauCeti.GeometrizationConjecture`, so the proof of the cyclic surgery theorem rests on geometrization, which GeometricTopology states and whose proof no roadmap plans (README lines 1252, 1745).
- Scope: GeometricTopology 8.5.2 uses the cyclic surgery theorem and says "Neither geometrization nor closed hyperbolization is a premise"; with §8.4's route that sentence no longer holds for the finished library.
- Not tested: Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Gordon–Luecke 1989, Goldman's book, Thurston's norm memoir and Milnor 1966 could not be read; their locators and wording were not compared. Thurston's notes, the largest share, were read.
