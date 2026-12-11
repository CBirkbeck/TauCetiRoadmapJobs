# Review of InverseGaloisAndArithmeticFundamentalGroupsPartII (pull request #5314 at 348ad1d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 171 changed lines since `8671a3a`. I checked the rewritten route of §2.6 (its discs as combinatorial balls, the extension fact (i), the star replacement (ii) and the count of bad simplices) by computation and against HW10 Proposition 7.2, the nine Tau Ceti declarations it now names at the pin, the supplier sections cited by the changed passages (GeometricTopology §§3.12–3.13, AlgebraicTopology §§5.10 and 8.21), the build and the dependency check. The previous review's finding is repaired and no finding remains. There are five small corrections, three of them on untouched text for a separate pull request, and no format notes; nothing is left for the human reviewers.

## C01 — §2.6's route uses two library facts and two elementary steps that its *Needs:* line does not name

An implementer who follows the *Needs:* line of §2.6 (lines 1058–1069) meets four steps of the route with nothing named for them. (a) Fact (ii) applies `PreAbstractSimplicialComplex.IsCombinatorialManifold.notMem_manifoldBoundary_iff`, whose hypothesis is a combinatorial manifold, to a combinatorial ball; the bridge is `PreAbstractSimplicialComplex.IsCombinatorialBall.isCombinatorialManifold` (`CombinatorialManifold/Link.lean`). (b) "whose realization is a disc" is `PreAbstractSimplicialComplex.IsCombinatorialBall.nonempty_homeomorph_closedBall` (`CombinatorialManifold/Realization.lean`); only the sphere version is listed. (c) "The cone is a combinatorial ball with boundary `L`": the ball is `join_ball`, but that `manifoldBoundary (L * {c}) = L` is no declaration at the pin (no statement about the boundary of a join exists there). It is true: a face `τ` of `L` has link `Lk_L(τ) * {c}`, a ball, and a face containing `c` has link `Lk_L(τ)`, a sphere or void. (d) AlgebraicTopology §8.21's criterion asks for a homeomorphism of the disc carrying `|T|` onto the boundary sphere; the pinned homeomorphism of (b) says nothing about where the boundary complex goes.

Adding the two declarations of (a) and (b) to the *Needs:* line, and a clause saying that (c) and (d) are proved in §2.6 (for (c), by the link computation above), would close this. Nothing stated is affected.

## C02 — The pull request's description predates the repair of §2.6 and omits this folder's Lean change

Under "Existing text to look at, not changed here", item (3) says that §2.6 "needs the links of interior simplices of its discs to be spheres, which neither AlgebraicTopology §8.21 nor the earlier contract states". At this head §2.6 is changed for exactly this: its discs are combinatorial balls built by starrings, with the sphere links taken from Tau Ceti. The item would read: "§2.6's route now builds its discs as combinatorial balls by starrings, so that the links of simplices off the boundary are spheres (Tau Ceti `PreAbstractSimplicialComplex.IsCombinatorialManifold.notMem_manifoldBoundary_iff`)", moved out of the list of unchanged text.

The paragraph on Lean files names two `Suggested.lean` files; a third is changed. It would add: "In `InverseGaloisAndArithmeticFundamentalGroupsPartII/Suggested.lean`, the proof inside `unmarkedStabilizer` names `LinearEquiv.coe_toLinearMap` for its deprecated alias `LinearEquiv.coe_coe`; no statement changes."

## C03 — Untouched text: README.md, throughout; sources are located by line numbers of a private text extraction

There are 64 locators of the form `<key> lines N` (for example "HW10 lines 1654–1663" and "HW10 lines 1645–1648" in §2.6, which the rewritten route carries over unchanged), and the References entries for EVW16, SMA59 and HAT91 say that their locators give a line of the cached text (lines 1956, 1966, 1972). A reader holding the article cannot resolve these. Each already has its theorem, section or printed page beside it, so the line clauses and the three References sentences can be deleted without loss.

## C04 — Untouched text: four supplier gaps declared on main remain

`gap:algtop-borel-construction` (AlgebraicTopology Layer 5), `gap:dga-graded-tor-spectral-sequences` (DGAInfinity Layer 5), `gap:geomtop-arc-isotopy-extension` (GeometricTopology §3.3) and `gap:reductive-salvetti-homotopy-type` (ReductiveGroups Layer 11B) are still open contracts. Each would be stated in its supplier as a new section at the end of the named layer, or here if it is special to this roadmap, and cited in place of the token.

## C05 — Untouched text: the contract of `gap:geomtop-arc-isotopy-extension` (Exact supplier contracts, line 1922) is false without two hypotheses

The contract asks for isotopy extension of arc systems disjoint except at common endpoints, with no condition on directions. Let `a` and `b` leave `∗ ∈ ∂F`, and let `b_t` be an isotopy of `b` relative to its endpoints, disjoint from `a` except at `∗`, from `b_0` transverse to `a` at `∗` to `b_1` tangent to `a` there. A diffeomorphism fixing `a` pointwise has injective derivative at `∗` fixing `a`'s direction, so it cannot carry `b_0`'s direction onto it; no ambient isotopy realizes `b_t`. The same holds for arcs tangent to `∂F`. When the statement is written it needs the hypotheses §2.2 already puts on its arcs (initial vector not tangent to the boundary, distinct tangent directions at common endpoints), and its cut-surface clause needs arcs sharing no point of `Λ` with the system. The pull request's description reports both points.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.6 (i): simplicial extension over a starred cone | `L` with flag `τ_1 ⊂ … ⊂ τ_k`; vertex `w ∈ L`; level vertex `x` | after starring `τ ∪ {c}`: simplices `α ∪ {v_τ1..v_τk}`, `α ⊆ τ_1`; open star of `w` projects into open star of `w`; of `x`, positive on vertices of its least `τ` | holds | none |
| §2.6 (i): starrings keep ball and boundary | faces `τ ∪ {c}`; faces not meeting `L` | both contain a vertex with sphere link, so not in `manifoldBoundary`; open star of `w ∈ L` unchanged by starring a face without `w` | holds | none |
| §2.6: boundary of the cone `L * {c}` | `j = 0`, `L` two points; general `τ ∈ L` | path of two edges, boundary its two ends; `Lk(τ) = Lk_L(τ) * {c}` ball, `Lk(τ ∪ {c}) = Lk_L(τ)` sphere | true, not pinned | C01 |
| §2.6 (ii): link of a `p`-simplex off the boundary | `n = j + 1`, `|σ| = p + 1 ≤ n`; `p = j + 1` | `notMem_manifoldBoundary_iff` gives a `(n − |σ|) = (j − p)`-sphere; top simplex: link void, replacement is one starring | holds | none |
| §2.6 (ii): `σ * Lk(σ) → ∂σ * D'` | starring at `σ`, then faces of `Lk(σ) * {c'}` containing `c'` or a later vertex | first gives `∂σ * (Lk(σ) * {c'})`; `stellarSubdivision_join_inr` gives `∂σ * D'`; `c'` has link `∂σ * Lk(σ)`, a sphere, so boundary kept | holds | none |
| §2.6: connectivity arithmetic | `k ≤ |Λ| − 2`, `d ≤ ⌊(p+1)/2⌋ ≤ p`, `p ≤ k + 1` | join `(|Λ| − d − 2)`-connected; `k − p ≤ |Λ| − p − 2`; `|Λ| − d − 2 ≥ −1`, so the join has a vertex for a void link | holds | none |
| §2.6: link maps into the join | link vertex `v` with `f(v)` an arc of `f(σ)`; with `f(v)` sharing an endpoint | first: `f(σ ∪ v) = f(σ)` bad of dimension `p + 1`; second: bad of dimension `p + 1`; both excluded by maximality | holds | none |
| §2.6: one bad simplex fewer, no new one | new simplex `α ∪ β`, `α ⊊ σ`, `β ∈ D'` with vertex `x ∉ Lk(σ)` | `x`'s arc ends in some `Λ_i`; arcs of a join simplex end at distinct points, off the `d` endpoints of `σ`; that endpoint is hit once | holds | none |
| §2.6 → AlgebraicTopology §8.21 criterion | `k = −1`; `T` an iterated barycentric subdivision | §8.21 allows such `T`, asks `|D| ≅ D^(k+1)` carrying `|S|` to the sphere; `k = −1`: a vertex | holds; boundary clause unnamed | C01 |
| Tau Ceti entry for combinatorial balls (lines 1769–1793) | nine names opened at the pin | definitions and statements as described; `IsCombinatorialManifold (n+1)`: vertex links `n`-sphere or `n`-ball; `manifoldBoundary`: all nonempty subfaces have ball links | agrees | none |
| Sample 3.2: EVW16 §5.3, p. 24 | EVW16 lines 1099–1111 | `H_p((A × c^n)//B_n) → H_p(Hur_n)` an isomorphism for `p < n − 2` | supports | none |
| §2.6 locators: HW10 Lemma 7.1, Proposition 7.2 | HW10 lines 1631, 1644–1667 | bad simplex defined through `f(σ)`; `Link(σ) ≃ S^(k−p)`; `d ≤ ⌊(p+1)/2⌋`; replacement on `∂σ * D^(k−p+1)` | supports | none |
| Contract entry §5.10 (lines 1875–1879) | AlgebraicTopology §5.10, third bullet | convergence for T1 terms, or `X_q = ∅` for `q > N`; `X(n)_q = ∅` for `q ≥ n` | agrees | none |
| `gap:geomtop-arc-isotopy-extension` contract | `b_t` from transverse to tangent at `∗` | `dφ_∗` injective, fixes `a`'s direction; cannot send `b_0`'s direction to it | false as stated | C05 |
| Suggested.lean, `unmarkedStabilizer` | elaboration at this head | exit 0; warnings: `sorry` at lines 476 and 493 only | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | GeometricTopology §3.13 | yes | yes | closed subgroup fixing `s`, preserving closed `P`; permutation of a finite `P` |
| §2.1 | GeometricTopology §3.12 | yes | yes | `TauCeti.DiscDiff 2` path connected with trivial `π_n`; straightening of compact families |
| §2.1 | GeometricTopology §3.3, §1.7.2 | yes | yes | restriction fibration; convention for `Mod(F)` |
| §2.1 | ReductiveGroups Layer 11A | yes | yes | plane configuration spaces and `TauCeti.BraidGroup` |
| §2.1 | AlgebraicTopology §8.1 | yes | yes | exact sequence of a based pair |
| §2.5 | GeometricTopology Layer 3 (§3.13), §1.7.2 | yes | yes | the group whose mapping classes act on arcs |
| §2.5, §2.6 | GeometricTopology §3.3 for arc systems | yes | no, inherited gap | C04, C05 |
| §2.6 | AlgebraicTopology Layer 4 | yes | yes | simplicial complexes and realization |
| §2.6 | AlgebraicTopology §8.21 | yes | yes | join bound; criterion with barycentric spheres; the converse is now proved in §2.6 as fact (i) |
| §3.2 | AlgebraicTopology §5.10 | yes | yes | skeleta; finite filtration |
| §3.2 | AlgebraicTopology Layer 5 (§5.5), Layer 8 | yes | yes, except Borel | Borel construction is the inherited gap (C04) |
| §3.2 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.2 | yes | yes | `Hur_n` |
| §3.4 | AlgebraicTopology §5.10, Layer 5 | yes | yes | `E¹`, `d¹` as alternating face sum, convergence |

- The previous review's remarks: R01 (sphere links unowned in §2.6) repaired, by the combinatorial-ball route checked above. Its C01 (contract entry for §8.21 one-directional) settled: the entry now adds the barycentric clause, and §2.6 no longer takes the converse from §8.21. Its C05 (deprecated `LinearEquiv.coe_coe`) repaired. Its C02–C04 lie in untouched text and are C03–C05 here.
- Source locators checked against the text: 4 (EVW16 §5.3; HW10 Lemma 7.1, Proposition 7.2 and its proof).
- Library declarations opened at the pin: 13 in `TauCeti/AlgebraicTopology/SimplicialComplex/` (`IsCombinatorialBall`, `IsCombinatorialSphere`, `IsCombinatorialManifold`, `manifoldBoundary`, `IsCombinatorialSphere.join_ball`, both `stellarSubdivision` theorems, `manifoldBoundary_stellarSubdivision_of_notMem`, `notMem_manifoldBoundary_iff`, `stellarSubdivision_join_inr`, `nonempty_homeomorph_sphere`, `nonempty_homeomorph_closedBall`, `IsCombinatorialBall.isCombinatorialManifold`) and `TauCeti.fatRealization.skeleton`.
- Cross-roadmap citations resolved: the 13 rows above, read at this head in the pull request's own supplier folders and on main.
- Automatic checks: all passed; the four inherited gaps are C04; the whole-Mathlib import is a note, not a remark. None set aside.
- Elaboration: exit 0, `sorry` the only warning (two declarations). No declaration added, removed or restated, so the signatures and the one-tactic probe stand as on main.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. No file changed outside the pull request's own folders.
- The README as a record: 6 layers, no heading removed, retitled or added; each removed gap token is replaced by the supplier section that states it.

Overlap check: read SurfaceBundlesAndMappingClassGroupsOfSpheres (open), InverseGaloisAndArithmeticFundamentalGroups (main), GeometricTopology and TeichmullerGeometry (main); nothing new shared. GeometricTopology consumes the same pinned combinatorial balls and spheres but states no extension of simplicial maps over them; the objects the change cites are owned by GeometricTopology §§3.12–3.13 and AlgebraicTopology §§5.10 and 8.21. Two tree-wide open pull requests conflict with this README; the description states the rule for them (the second to merge takes `main` in).

Source independence: changed passages only; 4 passages (facts (i) and (ii) of §2.6, its bad-simplex paragraph, the §5.10 contract entry) compared with 2 sources (HW10 lines 1649–1667, EVW16 lines 1099–1111), none shared beyond forced terms ("bad simplex of maximal dimension"); largest share EVW16, 117 of 146 source-key citations; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–4 build the arc resolution, its spectral sequence and the homological stability theorem for Hurwitz spaces of Ellenberg–Venkatesh–Westerland (2016), used for Cohen–Lenstra-type counts over function fields; the arc-complex connectivity is Hatcher–Wahl's. Rests on the README's summary and on EVW16 §5 and HW10 §7 as read.

## Not verifiable

- SMA59 Theorem B and Theorem 4, and PAL60 Theorem A, in §2.1: their locators are unchanged by this head and were not reopened; PAL60 is settled as uncertified.
- The printed page of EVW16 §5.3 (p. 24) was not read from a running head this round; the HW10 pages (34, 35) were.

## Source issues

- **Gap** in HW10 at Proposition 7.2, p. 35: the source takes the extension over the disc to be simplicial for some triangulation and uses that the link of a simplex is a sphere; it should require a combinatorial (PL) triangulation of the disc, for which links off the boundary are spheres; affects the proof.

## For the human reviewers

- none
