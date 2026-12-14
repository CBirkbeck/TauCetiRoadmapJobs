<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/34554#issuecomment-7716253261 -->
Review (claude) of 5c87d45

Verdict: needs_changes

**Source independence:** 22 passages compared with 7 sources (BV25, DGK24, GGKW17, GW12, BPS19, GGM09, BCGGO24), none shared beyond what a definition or a formula forces (the nearest is "properly convex if its closure is convex", six words, R01); largest share GGKW17, 27 of 134 source citations in the Conventions and layers; contents compared with GGKW17: independent (its §2 runs word hyperbolic groups and the flow space, parabolic subgroups, the Cartan projection, Anosov representations by sections and then by maps; Layer 3 here runs flags, Cartan projection, flow spaces, and Layer 4 opens with the Cartan form). Sections 2.1–2.3 keep the order of BV25, Definitions 3.2–3.9, which the *Needs* lines force (2.2 needs 2.1, 2.3 needs 2.2).

**Research link:** Layers 1–5 are the vocabulary in which Guéritaud–Guichard–Kassel–Wienhard (2017), Danciger–Guéritaud–Kassel (2017), Blayac–Viaggi (2025) and Tsouvalas (2026) state their theorems; Layers 6–9 that of García-Prada–Gothen–Mundet i Riera (2009) and Bradlow–Collier–García-Prada–Gothen–Oliveira (2024). Rests on the README's consumer list and on these texts as read.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) As written in 1.2, every subset of `ℙ(V)` with convex closure is properly convex, and the cone description is then false

   In 1.2 (line 204–205) a subset is "convex when it lies in some affine chart `A_f` and its image in `{f = 1}` is convex. It is properly convex when its closure `Ω̄` in `ℙ(V)` is convex." The second sentence does not ask `Ω` to be convex (the definition for `S(V)` two lines below does say "moreover"). An implementer who writes the predicate as stated gets a different object, and cannot prove the first two API items of 1.2, the first of which is the first headline of the Summary.

   Instance: in the chart `x₀ = 1` of `ℙ(ℝ³)` let `Ω` be the open unit disc minus its centre. Its closure is the closed disc, which lies in the chart and is convex, so `Ω` is properly convex as written, and is a "properly convex domain". But `Ω` is not `ℙ(C)` for a convex cone `C` with salient closure: such a `ℙ(C)` is convex in the chart of any `f` positive on `C̄ ∖ {0}`, hence (chart independence, the first API item) convex in `x₀ = 1`, and `Ω` is not, since the segment from `(−½, 0)` to `(½, 0)` passes through the centre. The "two lifts" item fails on the same set. The wording comes from DGK24, §1.1, p. 3 and §2.1, p. 16 (DGK24 line 131–132, 655–657), where it is used for sets already taken to be convex.

   Smallest change: "It is properly convex when it is convex and its closure `Ω̄` in `ℙ(V)` is convex", in 1.2 and in the statement of 1.2 in `design/plan.json`. Tested on the instance: the punctured disc is not convex, so it is excluded; and for convex `Ω` with `Ω̄ ⊆ A_g` the form `g` has one sign on the convex cone over `Ω` and does not vanish on the closed cone minus `0`, so the closed cone is salient and the cone description holds. A negative-control Check with the punctured disc would pin the clause.

2. **F02** (P2) In 8.1, `P(λ)` for a real cocharacter is defined "by the signs of the weights", which gives the wrong group when `H` is disconnected, and the strata of real cocharacters are then not polyhedral cones

   The item "Real cocharacters" of 8.1 (line 1173–1181) defines `P(λ)`, `V(λ)`, `V(λ)⁰` and `deg(σ, λ)` for `λ ∈ X_*(T) ⊗ ℝ` "by the signs of the weights `⟨β, λ⟩`" and proves the comparison (the fourth headline of the Summary) from the sentence "the real `λ` with given `P(λ)`, `V(λ)` and `V(λ)⁰` form a relatively open rational polyhedral cone". The roadmap allows `H` with only `H⁰` reductive, and for such `H` the group `P(λ)` depends on more than the signs: by the repaired item of 7.2 an element of `N_H(T)` lies in `P(λ)` only if it fixes `λ`.

   Instance, from the roadmap's own Checks (7.2, line 1130–1135; 8.1, line 1222–1226): `H = O(2)`, `V = 0`, `T = SO(2)`, `X_*(T) ⊗ ℝ = ℝ`. There are no roots and no weights, so "the signs of the weights" give one group for every real `λ`; but `P(0) = O(2)` and `P(λ) = SO(2)` for integral `λ ≠ 0`. If that one group is `O(2)`, then `χ_λ` does not exist for `λ ≠ 0` (`X^*(O(2)) ⊗ ℚ = 0`, while its restriction to `T` should be `B(λ, ·) ≠ 0`), so `deg(σ, λ)` is undefined. With the integral values, the set `{λ : P(λ) = SO(2)}` is `ℝ ∖ {0}`, which is not convex, hence not a polyhedral cone. The comparison itself survives on this instance (both tests give `deg M = 0` for both orientations), so only the definition and the first step of the proof need the change.

   Smallest change: define `P(λ)` for real `λ` as `P(λ′)` for any rational `λ′` with the same signs of all weights `⟨β, λ⟩` and the same stabiliser in `N_H(T)` (equivalently, the group generated by the parabolic subgroup of `H⁰` given by the signs and the elements of `N_H(T)` fixing `λ`), and replace the first step by "the real `λ` with given `P(λ)`, `V(λ)` and `V(λ)⁰` form a subset that is open in a rational subspace of `X_*(T) ⊗ ℝ` and in which the rational points are dense; it is a rational polyhedral cone when `H` is connected". The three later steps use only density and openness in the span, so they stand. Tested on `O(2)`: the strata are `{0}` and `ℝ ∖ {0}`; `λ ↦ λ·deg M` is `≤ 0` on the rational points of the second for both orientations exactly when `deg M = 0`, and then vanishes on its span `ℝ`. The same wording is in the API of 8.1 in `design/plan.json`.

**Summary.** The repairs of the first round hold: twelve of the fourteen remarks are repaired as asked, one was disputed for a reason that I checked and that is correct, and none of the new text introduces an error. Two points still need a change, both in statements the Summary lists as headlines. The definition of a properly convex subset of `ℙ(V)` in 1.2 does not ask the set itself to be convex, so the cone description fails on a punctured disc; and the passage of 8.1 on real cocharacters defines `P(λ)` by the signs of the weights, which is wrong for disconnected `H` (the pattern of the first round's finding on central cocharacters), and is refuted by the `O(2)` Checks of 7.2 and 8.1. There are one small correction and four format notes, none blocking.

## C01 — With S-equivalence equal to isomorphism, the predicate of 9.2 is `IsCoarseModuliSpace` together with `IsUniform`, not `IsCoarseModuliSpace` alone

The second API item of 9.2 (line 1303–1304) says that in this case "the predicate is SchemeAndStackFoundations §1.23's `IsCoarseModuliSpace`". That section defines `IsCoarseModuliSpace π` as categorical and bijective on points over algebraically closed fields, and `IsUniform` separately (formation commutes with flat base change). The predicate of 9.2 asks for the categorical property "universally for flat base change", so it is the conjunction. Say "`IsCoarseModuliSpace` together with `IsUniform`"; the `GL₁` Check is unaffected.

## N01 — The non-archimedean `k`-Anosov condition of 4.1 carries no locator

The clause `ν_k(ρ(γ)) ≥ c|γ|_S − C` over a discretely valued field is this roadmap's formulation (GGKW17, Remarks 1.6(a) is cited in 3.2 for the Cartan projection only). Say so, as 9.1 does for S-equivalence.

## N02 — DGK24, Example 1.3 is stated for `p ≥ 2` and for "convex cocompact in the usual sense"

The last API item of 5.4 drops `p ≥ 2` and says "in the sense of 5.2", while 5.2 establishes its standing hypotheses (proper, CAT(0), Gromov hyperbolic) for the plane only. Keep the source's hypothesis and say that the usual sense is that of 5.2 once `ℍᵖ` is known to satisfy them.

## N03 — The supplier contract for ConvexAnalysisAndDuality lists a declaration no section uses

`exists_nontrivial_support_of_notMem_intrinsicInterior` (§1.1 there) is named in the contract; 2.2 uses only `exists_support_of_mem_frontier`. Drop it or name the item that needs it.

## N04 — The limit set of CoarseGeometryOfGroupsDictionary §5.1 is not among the comparisons

That section defines the limit set of an action by homeomorphisms as the accumulation points of orbits; 5.1 here defines a subset of `∂X` through the bordification. They are different objects with one name, and the supplier's own consumer list expects this roadmap to build its limit sets on its §§2.2, 3.1, 3.2. One line under "Comparisons, not suppliers" would stop a reader from identifying them.

## Questions for the author

- 8.1 keeps `Z_V ⊆ X_*(Z)` without invariance under `H`, so for `H = O(2)`, `V = 0` the bundle `M ⊕ M⁻¹` with `deg M = 0` is α-stable (the Check says so). BCGGO24, Definition 6.1 also uses the centre of the Lie algebra, and GGM09, §2.7 assumes `H^ℂ` connected, so no source read decides the disconnected case. Is the Check's outcome intended? I could not settle it from the texts.

## Verified sound

**The first round's remarks, one by one.**

- F01 (central cocharacters, 7.2 and 8.1): repaired. 7.2 now reads "For `λ ∈ X_*(Z)`, `P(λ) = L(λ)` is the centraliser of `λ` in `H` … So `P(λ) = H` exactly when `λ` is fixed by the conjugation action of `H`"; 8.1: "Then `P(λ) = L(λ)` (7.2), and `V(λ)⁰ = V(λ) = V` … so `σ` itself is the required reduction". Recomputed: `λ(z)hλ(z)⁻¹ = λ(z)·(hλh⁻¹)(z)⁻¹·h`; for `O(2)`, `λ(z) r λ(z)⁻¹ = λ(z²) r`.
- F02 (functoriality, 6.1): repaired. "A morphism `f` … that commutes with the Cartan involutions `g ↦ (gᵀ)⁻¹` of the chosen realizations, equivalently that carries `K` into `K′` and `𝔭` into `𝔭′`". Both directions of the equivalence recomputed from `G^ℝ = K·exp(𝔭)`.
- F03 (S-equivalence, 9.1 and 9.2): repaired. "S-equivalence, in the formulation of this roadmap"; "That each class contains exactly one isomorphism class of α-polystable pairs is not stated in the sources cited and is not a target here". The new argument that a direct sum of stable twisted Higgs bundles of one slope is α-polystable is correct (subobjects of a semisimple object in the abelian category of semistable objects of slope `μ` are direct summands).
- C01 (the supplier CoarseGeometryOfGroupsDictionary): disputed, and the reason holds. On the board's main branch its design is accepted (verdict file: accepted, 0 findings), it is the last line of the merge order, and its README has all nine cited sections under the cited numbers. Settled.
- C02: repaired ("the inequality of GGKW17, Theorem 1.3(3), p. 4, without its boundary maps; BPS19, §8.5, p. 46, calls it θ-domination"; 4.3 split by direction). C03: repaired (four Tau Ceti declarations cited in 1.1; all four exist at the pin). C04: repaired (the split-torus and Killing-form sentences; argument recomputed below). C05: repaired (§3.3 cited; "Cited, not proved here"). C06: repaired (§1.2 gone from 2.3, Layer 2 Dependencies and the contract). C07: repaired ("GGKW17, §2.5.2, p. 23, the paragraph before Fact 2.34", GGKW17 line 1075–1076). C08: repaired (`PGL(V)` defined in 1.1 with a route).
- N01: repaired (compatible pairs defined in 3.1; GGKW17 line 650–656). N02: repaired ("We call `Γ` naively convex cocompact"). N03: repaired (BV25 only, in 1.1).

**Dependency check** (no UPWARD or CYCLE line; the second run uses the merge order of the board's main branch, which lists CoarseGeometryOfGroupsDictionary):

    candidate: HigherTeichmullerTheoryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 26 roadmaps, 112 edges, 0 problem(s)

    candidate: HigherTeichmullerTheoryDictionary is not in the merge order yet; checked as if placed after CoarseGeometryOfGroupsDictionary (the intake inserts it when its design is accepted)
    depcheck: 26 roadmaps, 113 edges, 0 problem(s)

No supplier gap, no `set_option`, no machine path and no pull-request number in the README, the plan or the manifest; the plan's gap list is empty; the manifest has 20 entries, one per cited work. A design has no Lean file: this lane does not elaborate, and nothing was elaborated.

**Sources: the fifteen sampled targets.** The author flagged no locator as unverified. Opened at their places, all with the stated number and printed page and supporting the statement:

- 1.1, 2.1, 2.3: BV25, §3.1 and Definitions 3.1–3.6 (p. 21), 3.8–3.10, 3.12 (p. 22) (BV25 line 826–896); DGK24, §1.1 (pp. 3–4), Definition 1.1 and the paragraph after it (p. 4, DGK24 line 143–152), §2.1 (p. 16).
- 3.1, 3.3: GGKW17, Definition 2.10 with "in singular position" and the rank-one sentence (p. 14), Example 2.14 and (2.6) (p. 16), (2.9), Example 2.17, Fact 2.18 (p. 17), Remark 2.29 (p. 21), §2.1.3 (pp. 12–13), Fact 2.4 (p. 13), §2.5.2 (p. 23); GW12, footnote 1 (p. 11), Definition 2.6 (p. 12), Theorem 2.9 and the uniqueness sentence (p. 13).
- 4.1, 4.2, 4.3: GGKW17, Theorem 1.3 (p. 4), Definitions 2.30, 2.31, Remarks 2.32(b)–(c) (p. 22), Definition 2.33 and §2.5.3(1) (p. 23); BPS19, (3.2) and Theorem 3.2 (p. 7), Remarks 3.4–3.5 (p. 8), Propositions 4.5 and 4.9, §8.5 and Theorem 8.4 (p. 46); KLP17, Theorem 1.1 and Remark 1.2 (pp. 8–9); Tso26, §1 (p. 2), Definition 2.3 (p. 4); GW12, Definition 2.2 and Remarks 2.3, Remark 2.4 (p. 12), Definition 2.10, Remark 2.11 (p. 13), Lemmas 3.1, 3.3, Corollary 3.4 (p. 14), Theorem 5.13 (p. 28); Lab06, §2.0.7 (p. 9).
- 5.3, 5.4: DGK24, Definitions 1.9, 1.10, 1.11 (p. 7), Remark 1.2, Example 1.3 (p. 4), Examples 1.12, 1.13 (p. 8), Lemma 3.1 (p. 19), Example 4.1 (pp. 24–25), Corollary 4.10 (pp. 27–28).
- 6.2, 7.2, 8.1: GGM09, Lemma 2.5 (p. 7), §2.5 (p. 8), Definition 2.7 and §§2.6–2.7 (p. 9), Definition 2.9 (p. 10); BCGGO24, (6.1) (p. 38), Definition 6.1 (p. 39).
- 9.1, 9.2: BCGGO24, §6.1 and Remark 6.6 (p. 40); GGM09, §3.2, Theorem 3.4, Remark 3.5 (p. 25); Lan14, Jordan–Hölder filtrations and Theorem 1.1 (p. 4).

**Library declarations opened at the pins** (all exist under the cited names). Mathlib: `Projectivization.instTopologicalSpace` (`Topology/Algebra/Projectivization.lean`), `rayOfNeZero` (`LinearAlgebra/Ray.lean`), `LinearMap.GeneralLinearGroup` (`LinearAlgebra/GeneralLinearGroup/Basic.lean`), `Matrix.ProjGenLinGroup` (`LinearAlgebra/Matrix/GeneralLinearGroup/Projective.lean`), `ConvexCone.Salient` (`Geometry/Convex/Cone/Basic.lean`; "no nonzero `x` with `−x` in the cone"), `ProperCone` (`Analysis/Convex/Cone/Basic.lean`; a closed submodule over `ℝ≥0`, so pointed and not necessarily salient), `intrinsicInterior`, `intrinsicFrontier`, `IsExposed`, `Set.exposedPoints`, `IsExtreme`, `Set.extremePoints`, `LinearMap.singularValues` (indexed by `ℕ` from `0`), `LinearMap.singularValues_antitone`, `Group.Generators.wordLength`, `Group.Generators.normedGroup` (a `def`), `ProperlyDiscontinuousSMul`, `IsIsometricSMul`, `UpperHalfPlane.cosh_dist`. Tau Ceti: `Projectivization.instT2Space`, `Projectivization.instCompactSpace`, `Projectivization.isOpen_linearProjectionDomain`, `Projectivization.continuousOn_normalizedRep` (`Topology/Algebra/Projectivization.lean`), `Projectivization.linearProjectionDomain`, `Projectivization.normalizedRep` (`LinearAlgebra/Projectivization/Basic.lean`), `Projectivization.mk_eq_mk_iff_of_norm_eq_one` (`LinearAlgebra/Projectivization/UnitSphere.lean`), `Matrix.ProjGenLinGroup.instTopologicalSpacePGL`, the two KAK statements (`LinearAlgebra/Matrix/GeneralLinearGroup/Cartan/Basic.lean`), `TauCeti.existsUnique_monotone_mem_doubleCoset_diagGL_zpow`, `TauCeti.IsGeodesicSpace`, `TauCeti.IsGeodesicSegment`, `TauCeti.IsCATZeroSpace`, `TauCeti.instIsCATZeroSpace`, `TauCeti.Cocharacter.parabolic`, `TauCeti.Cocharacter.levi`, the two defining Hopf ideals, `parabolic_inf_oppositeCocharacter`, `levi_oppositeCocharacter`, the two `BialgHom.…_powCocharacter` statements, `TauCeti.HopfIdeal.IsCocharacterStable`, `InvertibleSheaf`, `InvertibleSheaf.eulerDegree`, `LineBundleClass`, `FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree`, `Subgroup.limitSet`, `Subgroup.limitSet_eq_idealBoundary_orbit`.

**Supplier citations** (every cross-roadmap citation, resolved now; CoarseGeometryOfGroupsDictionary at its accepted design, the others on main).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ConvexAnalysisAndDuality §1.1 | yes | yes | `exists_support_of_mem_frontier`; N03 |
| 2.4, 5.4 | CoarseGeometryOfGroupsDictionary §2.1 | yes | yes | cocompact `G·K = X`, quotient-cocompact |
| 3.1 | RealSemisimpleLieGroups §§3.3, 4.2, 4.3, 4.4 | yes | yes | the cell of `w₀` is open and dense in `G/P`; `Q_{Π′}`; Levi subgroups; flag manifolds |
| 3.1 | LieGroups Layer 9 | yes | yes | §§9.2, 9.4 |
| 3.1, 4.3 | SmoothBundlesConnections B1.4 | yes | yes | homogeneous spaces |
| 3.2 | RealSemisimpleLieGroups §5.5; LieGroups §9.5 | yes | yes | vector-valued distance; KAK |
| 3.3 | CoarseGeometryOfGroupsDictionary §§1.2, 2.1, 2.2, 3.1, 3.2, 4.1, 4.3 | yes | yes | `(L, C)`-quasi-isometric embeddings; metrically proper actions; bordification and convergence of sequences; `∂_S G`, `∂ℤ` has two points |
| 4.1 | CoarseGeometryOfGroupsDictionary §1.4 | yes | yes | word length, change of generators |
| 4.2 | CoarseGeometryOfGroupsDictionary §§3.2, 4.3 | yes | yes | |
| 4.4 | SurfaceGroupCharacterVarieties §4.2 | yes | yes | `pointwiseTopology` on `Γ →* G` |
| 5.1 | CoarseGeometryOfGroupsDictionary §§2.1, 3.1, 3.2 | yes | yes | extended product with the `δ`-inequality; isometries act on `X̄` by homeomorphisms |
| 5.2 | CoarseGeometryOfGroupsDictionary §§2.1, 2.2, 3.1, 3.2, 3.3 | yes | yes | §3.1 Checks cite slimness of all triangles with constant `log(1 + √2)`; §3.3: Rips `δ` gives `3δ` for geodesic spaces |
| 5.2 | CATZeroSpaces §§3.1, 6.1, 6.3 | yes | yes | |
| 6.1 | SurfaceGroupCharacterVarieties §§5.1, 5.3 | yes | yes | `𝐆` connected reductive, `G^ℝ` open in `𝐆(ℝ)`; `G^ℝ = K exp(𝔭)` uniquely; realizations depend on the embedding (its `SO(2)` Check) |
| 6.1 | LieGroups §§7.6–7.7 | yes | yes | |
| 6.1 | RealSemisimpleLieGroups §5.4 | yes | yes | conjugacy of maximal compact subgroups; the `ℂˣ` negative control is in its Checks |
| 6.2, 7.2 | ReductiveGroups §§6.1, 7.3 | yes | yes | |
| 7.1 | SchemeAndStackFoundations §§1.15, 1.16, 1.18, Layer 3 | yes | yes | |
| 7.2 | SchemeAndStackFoundations §§1.16, 3.3 | yes | yes | |
| 9.1 | SchemeAndStackFoundations §1.18 | yes | yes | |
| 9.2 | SchemeAndStackFoundations §§1.18, 1.23, 3.7 | yes | yes, with C01 | `IsCoarseModuliSpace` does not include `IsUniform` |

**Adversarial pass** (the changed passages, the sampled targets, the headlines and the targets the findings touch).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 properly convex, cone description (headline) | open disc minus its centre; simplex; `A_f`; empty set; a point with `dim V = 1` | closure = closed disc, convex; the set is not convex (segment `(−½, 0)`–`(½, 0)` meets the centre), so it is no `ℙ(C)`; simplex: closed cone salient; `A_f`: closure `ℙ(V)`; `∅ = ℙ(∅)`; a point is `ℙ(V)` itself, closure in the chart | definition admits a non-convex set; iff fails on it | R01 |
| 1.2 hemispheres, intersections | `S(V)`; antipodal pair; `dim V = 1` | `S(V) = S(V)` with `C = V` convex; pair `= S(ℝv)` convex, not properly; one point of the two-point sphere lies in `S_f` | true | none |
| 1.1 `PGL(V)` (new) | `V = ℝ²` | scalars closed and central; both quotient maps open, so the product is a quotient map | true | none |
| 2.1 hulls and relative boundary | point; segment in `ℙ(ℝ³)`; vertices of `Δ` | dimension `0`, relative boundary empty; interior in `ℙ(V)` empty, relative interior the open segment; hull in `Δ` of two vertices `= Δ ∩ edge = ∅` | true | none |
| 2.3 faces (headline) | ball; `Δ`; stadium at `(1, 1)` | faces are points; closed edge; top side `[(−1, 1), (1, 1)]`, the point extreme and not exposed; a non-extreme boundary point `p ∈ (a, b)` forces `a, b` into every supporting hyperplane at `p` | true, both directions of each iff | none |
| 2.4 lattice Check | `diag(λ^{n₀}, λ^{n₁}, λ^{n₂})`, `n₀ = −n₁ − n₂` | translation `log λ·(2n₁ + n₂, n₁ + 2n₂)`; determinant of `(2, 1), (1, 2)` is `3` | true | none |
| 3.1 compatible (new) | `SL₃`, line `ℓ`, plane `W`; rank one; `Θ = ∅` | `ℓ ⊆ W`: stabiliser of a full flag; `ℓ ⊄ W`: `S(GL₁ × GL₂)`; distinct or equal; `P_∅ = G`, the one pair is both | true | none |
| 3.2 gaps | `u_n`; `diag(e², 1, e⁻²)`; realification | `σ₁ − σ₂ = n`, `σ₁σ₂ = 1`, `σ₁ = (n + √(n² + 4))/2`; `−w₀μ = μ`; each singular value twice, complex `gap_k` = real `gap_{2k}` | true | none |
| 3.3 flow space | `ℤ` on `ℝ × {±}`; finite `Γ` | `ι̂φ_t(s, +) = (s + t, −) = φ_{−t}ι̂(s, +)`; two sequences with `d(γ_n m, γ′_n m) ≤ R` differ by the finite set `{γ : d(m, γm) ≤ R}`; `∂Γ⁽²⁾ = ∅` forces `Γ̂ = ∅` | true | none |
| 4.1 independence of `S`, conjugation, comparison (headline) | another generating family; conjugation by `h`; `ℤ → GL₂(R)`; finite `Γ` | `length_{S′} ≤ m·length_S`; `μ` changes by at most `2‖μ(h)‖`; `ν₁ = 0`; `C = c·max` | true | none |
| 4.2 boundary maps | `ℤ`, `diag(2, 1/2)` | `y ↦ y/4`; `ξ^±(+∞) = ℝe₁` in both flag manifolds, `ξ^±(−∞) = ℝe₂`; `(ξ⁺(+∞), ξ⁻(−∞)) = (ℝe₁, ℝe₂)` is the base pair; `(ξ⁺(η), ξ⁻(η))` equal lines, compatible | true; agrees with GGKW17, Definition 2.31 | none |
| 4.3 contraction sign | sheet `+` and `−`; trivial representation | `‖e/4‖_{(s+1,+)} = 4^{s+1}/4 = 4^s`: equivariant; backward flow `4^{s−t}`; sheet `−`: `4^{−s}`, `φ_{−t}(s, −) = (s + t, −)`, factor `4^{−t}`; constant family never contracts | matches GW12, Definition 2.10 and Remarks 2.3(a) | none |
| 5.2 hyperbolic plane (changed) | `z ↦ (1/Im z)[[norm², Re], [Re, 1]]` | determinant `(norm² − Re²)/Im² = 1`; `d(1, diag(eˢ, e⁻ˢ)) = √2·s` against `d(i, eˢi) = s` | true; hyperbolicity cited through §§3.1, 3.3 | none |
| 5.3 full orbital limit set | `Γ₂` on `Δ` | `diag(2^{2n}, 2⁻ⁿ, 2⁻ⁿ)x → [e₀]`; orbit of `[1 : 1 : 1]` meets the edge `x₂ = 0` only in ratios `2^k`, not `3` | true | none |
| 5.4 three notions | `Γ_λ` on `Δ`; boost on `B`; parabolic; `PO(1, 1)` | core `Δ`, torus; axis, circle; core empty; an interval of `ℙ¹` is strictly convex with C¹ boundary | true | N02 |
| 6.1 independence (changed) | central `X = X_sym + X_skew` in the split and anisotropic parts; `ℂˣ` | split part: real eigenvalues, so the skew part has eigenvalues `0` and is `0`; anisotropic part: imaginary eigenvalues, so the symmetric part is `0`; dimensions add up | `𝔭 ∩ 𝔷` is the split part in every realization | none |
| 6.1 functoriality (changed) | `f(k exp X)` | `θ′f(k exp X) = f(k) exp(−df X) = fθ(k exp X)`; conversely `f(K)` is `θ′`-fixed and `df` anticommutes on `𝔭` | true | none |
| 6.1 compact Check | `𝐆` connected (SurfaceGroupCharacterVarieties §5.1) | identity component of `𝐆(ℝ)` Zariski dense, closure `𝐆_ℂ` | true | none |
| 6.2 filtrations | `SL₂` adjoint; `e^{ts}` | weights `2, 0, −2`; `e^{ts} = λ(e^{−t/c})`, `t → +∞` is `z → 0` | true; agrees with GGM09, §2.5 and BCGGO24, (6.1) | none |
| 7.2 degrees | `GL_n`, `λ = diag(z·1_r, 1)` and `diag(1_r, z⁻¹·1)`; reflection identity; extension to `P(λ)` | entries scale by `z^{a_i − a_j}`: block upper triangular; `χ_λ = x₁ + ⋯ + x_r`, degree `deg F`; `−deg(W/F)`; `2B(λ, β^∨) = ⟨β, λ⟩B(β^∨, β^∨)`; determinant of the induced representation restricts to `χ^m`, `m = [P : P⁰]` | true | none |
| 7.2 central cocharacters (changed) | `O(2)`; `GL_n`, `z·1` | `P(id) = SO(2)`; `P = H` | true | none |
| 8.1 real cocharacters (headline) | `O(2)`, `V = 0`; `GL_n` | no weights, yet `P(0) = O(2) ≠ SO(2) = P(1)`; `X^*(O(2)) ⊗ ℚ = 0`; stratum `ℝ ∖ {0}` not convex; for `GL_n` strata are cones | definition and first proof step fail for disconnected `H`; conclusion holds | R02 |
| 8.1 `GL_n` (headline) | central `z^{±1}`; decreasing `a`; rescaled form `a·tr + b·tr` | `deg W = μn`; Abel sum `Σ (a_j − a_{j+1})(deg F_j − μj) + a_n(deg W − μn)`; rescaled: central test gives `b·deg W = bμn`, the rest `a(Σ a_i d_i − μΣ a_i) ≤ 0` | slope semistability; sign agrees with GGM09 (`deg − ⟨α, χ⟩ ≥ 0`) and BCGGO24 under `λ ↔ −c·s` | none |
| 8.1 vortices, `𝔾_m` | `φ ≠ 0`; `φ = 0` | tests `n > 0` only: `deg M ≤ α`; both signs: `deg M = α`, polystable, not stable | true | none |
| 9.1 existence (changed) | non-split `0 → O → W → O → 0`; `O ⊕ O` | line subbundles of degree `≤ 0`; Rees family `t·e`; diagonal `O` has complement `O ⊕ 0` | true | none |
| 9.2 predicate | `GL₁`; S-equivalence = isomorphism | `φ(ct) = φ(t)` forces constant `φ`; `Pic(X × 𝔸¹) = Pic X`; predicate = categorical + uniform + bijective | coarse and uniform | C01 |

**Headline statements.** The four of the Summary are stated in the layers with the same hypotheses: the cone description (1.2, with R01), faces and exposed points (2.3), independence of the generating set with the comparison for `GL_d(ℝ)` (4.1, 3.2), integral against real cocharacters and slope semistability (8.1, with R02).

Downstream use: "every representation in an open `Ω` is a quasi-isometric embedding and `Ω ∩ Anosov_k(Γ, SL_m(𝕂)) = ∅`" (Tso26, Theorem 1.2; from the README's consumer list), 6 clauses: finitely generated `Γ` with word length → Mathlib `Group.Generators.wordLength`; gap → 3.2; `k`-Anosov → 4.1; the locus and its topology → 4.4 with SurfaceGroupCharacterVarieties §4.2; quasi-isometric embedding → CoarseGeometryOfGroupsDictionary §1.2 with RealSemisimpleLieGroups §5.5; uniform lattices and free products → outside this roadmap, the consumer's.

Downstream use: "the action of `Γ` on `Ω` is convex cocompact" (DGK24, Definition 1.11), 5 clauses: infinite discrete `Γ ⊆ PGL(V)` → Conventions and 1.1; properly convex domain → 1.2 (R01); full orbital limit set → 5.3; hull in `Ω` → 2.1; compact quotient → CoarseGeometryOfGroupsDictionary §2.1.

Downstream use: "the moduli space of polystable `L`-twisted `G^ℝ`-Higgs bundles" (BCGGO24, §6.1), 6 clauses: real reductive datum → SurfaceGroupCharacterVarieties §5.1; isotropy datum → 6.1; pairs → 7.1; form `B` and degree → Conventions, 7.2; α-polystable → 8.1 (integral cocharacters; the real ones with R02); the set `M^α_L` and the predicate → 9.1, 9.2.

**Duplication.** Searched the READMEs on main and at the open heads by object (Anosov representations, properly convex sets, convex cocompactness, flow spaces of groups, Cartan projection of a real group, polystable pairs, S-equivalence of pairs): no other roadmap states them. The hits are different objects (Anosov diffeomorphisms and flows, polystable parabolic bundles in MappingClassGroupsAndCanonicalRepresentations, polystable formal schemes, the Cartan projection of a Lie algebra in TriangulineVarietyAndItsLocalModel). RealSemisimpleLieGroups cites GGM09 for `P_s` only. What Tau Ceti has of 1.1 is now cited.

Overlap check: read RealSemisimpleLieGroups, LieGroupsPartII, BallQuotientsAndComplexHyperbolicLattices, CATZeroSpaces, SurfaceGroupCharacterVarieties and CoarseGeometryOfGroupsDictionary; nothing shared (CoarseGeometryOfGroupsDictionary owns hyperbolic spaces, boundaries, hyperbolic groups and the limit set of a convergence action, lists Anosov representations and convex cocompactness as outside it and as this roadmap's subject; SurfaceGroupCharacterVarieties names a nonabelian Hodge and higher Teichmüller roadmap as a consumer).

Source independence: 22 passages compared with 7 sources (BV25, DGK24, GGKW17, GW12, BPS19, GGM09, BCGGO24), none shared beyond what a definition or a formula forces (the nearest is "properly convex if its closure is convex", six words, R01); largest share GGKW17, 27 of 134 source citations in the Conventions and layers; contents compared with GGKW17: independent (its §2 runs word hyperbolic groups and the flow space, parabolic subgroups, the Cartan projection, Anosov representations by sections and then by maps; Layer 3 here runs flags, Cartan projection, flow spaces, and Layer 4 opens with the Cartan form). Sections 2.1–2.3 keep the order of BV25, Definitions 3.2–3.9, which the *Needs* lines force (2.2 needs 2.1, 2.3 needs 2.2).

Research link: Layers 1–5 are the vocabulary in which Guéritaud–Guichard–Kassel–Wienhard (2017), Danciger–Guéritaud–Kassel (2017), Blayac–Viaggi (2025) and Tsouvalas (2026) state their theorems; Layers 6–9 that of García-Prada–Gothen–Mundet i Riera (2009) and Bradlow–Collier–García-Prada–Gothen–Oliveira (2024). Rests on the README's consumer list and on these texts as read.

## Not verifiable

- GLW26, LWW26, KLM24, LR24, GWZ20, S16, Yu23 and SS26 are cited for the list of downstream consumers (SS26 once in 7.1 for a name); their pages were not opened in this round.
- The standing hypotheses of BPS19, §8 and of KLP17 behind the restrictions in 4.1 and 4.3 were read only at the cited theorems and remarks, not through the sections that fix them.
- Whether the relation of 9.1 agrees with the S-equivalence of the GIT construction that BCGGO24, Remark 6.6 refers to: that work is not in the manifest, and the README claims nothing about it.

## Source issues

- **Misprint** in DGK24 at §1.1, printed p. 3, and §2.1, printed p. 16: the source says a subset is properly convex if its closure is convex; it should also ask the subset to be convex, as its use shows; affects nothing.
- **Misprint** in BCGGO24 at Definition 6.1, printed p. 39: the source says a pair is stable if the strict inequality holds for every element of the reduced compact Lie algebra, zero included, where both sides vanish; it should exclude zero; affects nothing.
- **Misprint** in BV25 at Definition 3.8, printed p. 22: the source says the closed face is the intersection of the convex set itself with the supporting hyperplanes, which is empty for an open set; it should use the closure; affects nothing.

## For the human reviewers

- Scope: a dictionary of definitions with no research theorem among its targets; its sources are refereed papers and arXiv versions of published papers (20 manifest entries, all from an open repository). Nothing unusual observed.
- Not settled: the supplier CoarseGeometryOfGroupsDictionary is an accepted design on the board and in its merge order, not yet a roadmap on main or in an open roadmap pull request; this roadmap can be ported only after it.
- Design choice: for disconnected `H`, α-stability as defined makes `M ⊕ M⁻¹` with `deg M = 0` a stable `O(2)`-torsor (8.1, last Check); the sources read treat connected groups or the Lie algebra only.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "5c87d456d71ce563fce4ab8fb5428ab6d8cd8a9b", "job": "REV-DESIGN-HigherTeichmullerTheoryDictionary~2", "model": "fable", "supplier_gaps": "add", "worker": "chris-x29"} -->
