# Review of HeightsRationalPointsAndObstructions (pull request #3027 at 9b33c79)

**Verdict:** accepted

**Summary.** An incremental re-review of the 18 lines changed since `382c87f`. The nine changed lines write out supplier names in `*Needs:*` clauses (`RG2` becomes ReductiveGroupsPartII with a section sign, `IG.2.4` becomes InverseGaloisAndArithmeticFundamentalGroups §IG.2.4); they are word for word the text of `main`, which the branch merged, and every section they cite exists and states what is used. No finding. One format note is carried, not blocking; nothing is left for a human to decide.

## N01 — The code-font names of the sections this pull request adds are proposed names that `Suggested.lean` does not declare

Examples: `projectiveCycleHeight_eq_chowSphericalHeight` (5.9b.1), `fekete_superadditive_error` (5.17d.1), `symmetricPower_maxSlope_bounds` (5.17f.2). A reader cannot tell a proposal from a declaration; a proposed name would be written in prose, or declared.

## Previous findings

- N01 — not repaired: the proposed names of 5.9b.1–5.17f.2 remain in code font without a declaration (N01 above).

The previous review had no finding and no small correction.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | ReductiveGroupsPartII §RG2.0.3 | yes | yes | "integral points and congruence subgroups": for a finitely generated algebra over the integers of a nonarchimedean local field, the integral points are compact open and are the points with integral values on a generating family; 2.2 uses this at each finite place |
| 2.4 | ReductiveGroupsPartII §RG2.0.1 | yes | yes | "the point topology": the initial topology of the evaluations on `Hom_k(A, R)`, with the embedding into `R^A`, no finiteness assumed |
| 2.6 | ReductiveGroupsPartII §RG2.0.1 | yes | yes | the same topology, for `R = 𝔸_K`; the diagonal is restricted along the embedding into a finite power |
| 2.11a | ReductiveGroupsPartII §RG2.0.1 | yes | yes | the same topology, for `R` a local field |
| 3.3b | ReductiveGroupsPartII §§RG2.1.5, RG2.3.7 | yes | yes | z-extensions; Lang's theorem and the lifting of points for a connected smooth kernel |
| 3.3b | AdelicAlgebraicGroups §4.1 | yes | yes | cited unchanged on the changed line; read in the previous review, and the section keeps its id and subject at this head |
| 3.8a | ReductiveGroupsPartII §§RG2.0a.1–RG2.0a.2 | yes | yes | the Weil restriction functor of an affine scheme, representable for a finite locally free ring map, and its group structure with `Res(G')(R) ≅ G'(k' ⊗ R)` |
| 3.8b | ReductiveGroupsPartII §RG2.3.7 | yes | yes | `H¹(𝔽_q, H) = 1` for smooth connected `H`; 3.8b applies it to the connected identity component only, the component quotient being treated apart |
| 5.7c | ReductiveGroupsPartII §RG2.3.7 | yes | yes | surjectivity of the Lang map, used for `GL_n` and additive groups, both smooth and connected |
| 5.13b | InverseGaloisAndArithmeticFundamentalGroups §IG.2.4 | yes | yes | "Hilbert subsets and Hilbert irreducibility": Hilbert subsets with closed-point membership, number fields are Hilbertian, permanence under finite extensions; 5.13b specializes at closed points with number-field residue field |

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 3.8b `torsor_adelicLift_of_localLifts`, its use of Lang (§RG2.3.7) | `H = G_m` over `𝔽_q`; `H = ℤ/2` constant | `G_m`: Lang map `g ↦ g^(q−1)` is onto `𝔽̄_q^×`, so `H¹ = 1`; `ℤ/2`: Lang map trivial, `H¹ = ℤ/2` | holds: 3.8b applies Lang to the connected part only, as the supplier requires |
| 2.2 `integralPoints` against §RG2.0.3 | `A₀ = O_K[x] ⊂ A = K[x]`; `A₀ = O_K[x, 1/x]` | points of `K_v` with `x ∈ O_v`: the unit ball, compact open; with `x, 1/x ∈ O_v`: `O_v^×`, compact open | agrees with the supplier's description by a generating family |
| 3.8a `finiteEtaleTorsor_domination`, `H = Res_(F/k)(G×F)` against §RG2.0a.2 | `F = ℤ/2` constant, `G = G_m` | `k' = k×k` is finite free of rank 2; `Res(G_m)(R) = (R×R)^× = G_m(R)²`; evaluation at 1 is the first projection onto `G` | holds; the restriction is representable |

No statement is changed by the diff; the rows for the untouched statements stand as in the previous review, of `382c87f`.

- Origin of the change: the nine changed lines (2.2, 2.4, 2.6, 2.11a, 3.3b, 3.8a, 3.8b, 5.7c, 5.13b) are identical to the README on `main`; the pull request's own change to the folder against `main` is the same 249 added and 7 removed lines the earlier reviews read. `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved at this head: 10 (the table above). ReductiveGroupsPartII was read at this head, where the pull request also changes it; §§RG2.0.1, RG2.0.3, RG2.0a.1, RG2.0a.2, RG2.1.5 and RG2.3.7 keep their ids and subjects.
- Seeded sample: none of the fifteen targets lies in the changed passages (5.7c is changed, the sampled 5.7b is not); no locator of a source is added or changed, and the README flags none as unverified.
- Record: no heading, layer, item or Lean declaration is removed or retitled by the change.
- Dependency check: `depcheck: 35 roadmaps, 163 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `declaration uses sorry` warnings and no error.
- Automatic checks: the worker's run passed every check.
- Pull request text: the sentences about this roadmap (it newly supplies SingularHermitianMetricsAndL2Methods and SlopesOfHermitianVectorBundles; 13 sections added, none removed, no Lean declaration changed) agree with the head; the change since `382c87f` is `main`'s and needs no sentence. One other open pull request changes this roadmap (the marking of the core roadmaps) and merges cleanly with this head.

Overlap check: read HeightsRationalPointsAndObstructionsPartII, ArakelovGeometryAndAbelianHeights and ArakelovGeometryAndAbelianHeightsPartII; nothing shared. The changed lines move no ownership: the point topology, integral points, Weil restriction and Lang's theorem stay with ReductiveGroupsPartII, Hilbert irreducibility with InverseGaloisAndArithmeticFundamentalGroups, and are cited.

Source independence: changed passages only: 9 passages compared, none adds or changes wording taken from a source (they change supplier names only); the arrangement was not compared again, since no layer is added, removed or reordered.

Research link: §§5.9b.1–5.17f.2 state the slope-method and Bergman-kernel theorems of Zhang 1995, Bost 2001, Gaudron 2008, Chen 2010, Gaudron–Rémond 2013, Berman 2004 and Hsiao–Marinescu 2014, which the README's finiteness route (Zhang's successive minima, Bogomolov, Vojta–Rémond) uses. Rests on the README's sections and the sources read.

## Not verifiable

- Poonen, Conrad, Borel–Serre, Skorobogatov 2009, Pink–Rössler 2004 and Billingsley, the sources named on the changed lines: not opened in this review; the change does not touch their locators.

## Source issues

- none

## For the human reviewers

- none
