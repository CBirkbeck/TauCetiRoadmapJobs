# Review of InverseGaloisAndArithmeticFundamentalGroupsPartII (pull request #5314 at 9189cff)

**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed in §2.6 since `348ad1d`, together with the pull request's title and description read against this head. The two steps §2.6 now proves itself (the boundary of the cone on a combinatorial sphere, and the homeomorphism of each ball onto a disc carrying `|T|` onto the boundary sphere) are correct, the three Tau Ceti declarations it newly names exist at the pin and say what is used, and the title and description agree with the folder's change. No finding; four small corrections, three of them carried over on untouched text, and no format notes. Nothing is left for the human reviewers.

## C01 — The supplier-contract entry for combinatorial balls no longer lists everything §2.6 takes from Tau Ceti

The *Needs:* line of §2.6 (lines 1058–1078) now names three more declarations: `PreAbstractSimplicialComplex.IsCombinatorialBall.isCombinatorialManifold`, `PreAbstractSimplicialComplex.IsCombinatorialBall.nonempty_homeomorph_closedBall` and, for the boundary-preserving homeomorphism, `PreAbstractSimplicialComplex.exists_homeomorph_stellarSubdivision`. The entry under *From Tau Ceti* that begins "Used in §2.6:" (lines 1779–1803) still lists the earlier nine only, so a reader who takes the contracts as the complete list of what is consumed misses three, and nothing there gives their files.

Adding them to that entry with their files would close this: `CombinatorialManifold/Link.lean` (a combinatorial `n`-ball is a combinatorial `n`-manifold), `CombinatorialManifold/Realization.lean` (the realization of a combinatorial `n`-ball is homeomorphic to the closed unit `n`-ball) and `Subdivision/Stellar/Homeomorph.lean` (the realization of a starring is homeomorphic to that of the complex before it, by the linear map that sends the new vertex to the barycentre of the starred face and fixes the old vertices).

## C02 — Untouched text: README.md, throughout; sources are located by line numbers of a private text extraction

Over sixty locators have the form `<key> lines N` (for example "HW10 lines 1654–1663" and "HW10 lines 1645–1648" in §2.6), and the References entries for EVW16, SMA59 and HAT91 say that their locators give a line of the cached text (lines 1966, 1976, 1982). A reader holding the article cannot resolve these. Each already has its theorem, section or printed page beside it, so the line clauses and the three References sentences can be deleted without loss.

## C03 — Untouched text: four supplier gaps declared on main remain

`gap:algtop-borel-construction` (AlgebraicTopology Layer 5), `gap:dga-graded-tor-spectral-sequences` (DGAInfinity Layer 5), `gap:geomtop-arc-isotopy-extension` (GeometricTopology §3.3) and `gap:reductive-salvetti-homotopy-type` (ReductiveGroups Layer 11B) are still open contracts. Each would be stated in its supplier as a new section at the end of the named layer, or here if it is special to this roadmap, and cited in place of the token.

## C04 — Untouched text: the contract of `gap:geomtop-arc-isotopy-extension` (Exact supplier contracts) is false without two hypotheses

The contract asks for isotopy extension of arc systems disjoint except at common endpoints, with no condition on directions. Let `a` and `b` leave `∗ ∈ ∂F`, and let `b_t` be an isotopy of `b` relative to its endpoints, disjoint from `a` except at `∗`, from `b_0` transverse to `a` at `∗` to `b_1` tangent to `a` there. A diffeomorphism fixing `a` pointwise has injective derivative at `∗` fixing `a`'s direction, so it cannot carry `b_0`'s direction onto it; no ambient isotopy realizes `b_t`. When the statement is written it needs the hypotheses §2.2 already puts on its arcs (initial vector not tangent to the boundary, distinct tangent directions at common endpoints), and its cut-surface clause needs arcs sharing no point of `Λ` with the system. The pull request's description reports both points.

## Previous findings

The review of `348ad1d` had no finding; its five small corrections are accounted for.

- C01 — repaired: "`…IsCombinatorialBall.isCombinatorialManifold` (a ball is a combinatorial manifold) … `…nonempty_homeomorph_closedBall` (the ball is a disc) … Two steps are proved here. The boundary of the cone `L * {c}` is `L` …". The contract entry did not follow: C01 above.
- C02 — repaired: the description's note "A consumer route built on combinatorial balls" describes §2.6 as it is, the item on §2.6 has left the list of unchanged text, and the paragraph on Lean files names the `unmarkedStabilizer` change.
- C03 — not repaired (untouched text): C02 above.
- C04 — not repaired (untouched text): C03 above.
- C05 — not repaired (untouched text): C04 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.6: boundary of the cone `L * {c}` is `L` | `j = 0`, `L = {a, b}`; `j = 1`, `L` a triangle's boundary; `τ` a top face of `L`; `τ = ∅` | `Lk(a) = {c}`, a 0-ball; `Lk(c) = L`, a sphere, so `{a,c}` is off the boundary; `Lk(a) =` path, a 1-ball; `Lk(τ) = {c}`; `Lk(τ ∪ c)` void | holds | none |
| §2.6: a starring's identification fixes points with no weight on the new vertex | the pinned formula at `x v = 0`; at `x = e_v` | `x i + x v · (…) = x i`; `e_v ↦` weight `1/|σ|` on each vertex of `σ`, `0` on `v`: the barycentre | holds | none |
| §2.6: each ball has a homeomorphism onto `D^(k+1)` carrying `|T|` onto the sphere | `k = 0`, `T` two points; starrings of (i) at `τ ∪ {c}` and at faces off `L`; of (ii) at `σ ∉ T` and faces with a vertex off `Lk(σ)` | cone is a segment, ends go to `S⁰`; every new vertex lies off `T`, so points of `|T|` have weight 0 on it and the composite is the identity on `|T|` | holds | none |
| §2.6 (ii) with the bridge now named | `n = j + 1`, `|σ| = p + 1 ≤ n` | ball is an `n`-manifold; then `notMem_manifoldBoundary_iff` gives a `(n − |σ|) = (j − p)`-sphere | holds | none |
| The three declarations newly named | opened at the pin | `IsCombinatorialBall K n → IsCombinatorialManifold K n`; realization of an `n`-ball `≃ₜ` closed unit ball of `EuclideanSpace ℝ (Fin n)`; homeomorphism with coordinates `stellarSubdivisionLinearMap σ v` | agree | C01 |
| HW10 Proposition 7.2, p. 35 | HW10 lines 1644–1667 | `k ≤ n − 2`; `Link(σ) ≃ S^(k−p)`; `d ≤ ⌊(p+1)/2⌋ ≤ p`; replacement on `∂σ * D^(k−p+1)` | supports | none |
| Title and description against the change | gap tokens removed from `main` to head, per README; files changed | 17 tokens leave 5 READMEs: 15 become citations (4 here, 12 of new units) and 2 are stated in ChromaticHomotopyTheory §5.0; 19 new units; 10 READMEs and 3 Lean files | agrees | none |

The rows of the previous review for untouched statements stand as in that review, of `348ad1d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6 | AlgebraicTopology Layer 4 | yes | yes | simplicial complexes and realization |
| §2.6 | AlgebraicTopology §8.21 | yes | yes | join bound; criterion with a homeomorphism of the disc carrying the boundary complex onto the sphere; unchanged since `348ad1d` |
| §2.6 | GeometricTopology §3.3 for arc systems | yes | no, inherited gap | C03, C04 |
| §2.6 | GeometricTopology §1.7.2 | yes | yes | convention for the mapping class group |

- Source locators checked against the text: 1 (HW10 Proposition 7.2 and its proof, with the printed page 35 read from the running head). The changed passage adds no locator; no target of the seeded sample falls in it except §2.6.
- Library declarations opened at the pin: 5 under `TauCeti/AlgebraicTopology/SimplicialComplex/` (`IsCombinatorialBall.isCombinatorialManifold` in `CombinatorialManifold/Link.lean`, `IsCombinatorialBall.nonempty_homeomorph_closedBall` in `CombinatorialManifold/Realization.lean`, `exists_homeomorph_stellarSubdivision` in `Subdivision/Stellar/Homeomorph.lean`, `stellarSubdivisionLinearMap` and `stellarSubdivisionLinearMap_apply` in `Subdivision/Stellar/Realization.lean`).
- Cross-roadmap citations resolved: the 4 rows above; AlgebraicTopology §§5.10 and 8.21 and GeometricTopology §§3.12 and 3.13 are present at this head, and the changes to those two READMEs since `348ad1d` touch none of them.
- Automatic checks: all passed on this head; the four inherited gaps are C03; the whole-Mathlib import is a note, not a remark.
- Elaboration: exit 0, `sorry` the only warning (two declarations). No declaration added, removed or restated since `348ad1d`.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. No file changed outside the pull request's own ten folders.
- The README as a record: no heading and no layer removed, retitled or added by the 14 lines.
- Title and description: read in full as they stand; every sentence about this folder (the four closed declarations, §2.1's sentence and Check, the Tau Ceti entry on skeleta, §2.6's route, the `unmarkedStabilizer` proof, the two declarations that stay) agrees with the head.

Overlap check: read SurfaceBundlesAndMappingClassGroupsOfSpheres (open), InverseGaloisAndArithmeticFundamentalGroups (main), GeometricTopology and TeichmullerGeometry (main); nothing shared. The changed lines state no new object: the cone-boundary and boundary-preserving homeomorphism are steps of §2.6's route, and no roadmap states either. Two tree-wide open pull requests conflict with this README; the description states the rule for them (the second to merge takes `main` in).

Source independence: changed passages only; 2 passages (the cone-boundary step and the boundary-preserving homeomorphism of §2.6) compared with 1 source (HW10 lines 1644–1667), none shared: the source has neither step; largest share EVW16, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–4 build the arc resolution, its spectral sequence and the homological stability theorem for Hurwitz spaces of Ellenberg–Venkatesh–Westerland (2016), used for Cohen–Lenstra-type counts over function fields; the arc-complex connectivity is Hatcher–Wahl's. Rests on the README's summary and on EVW16 §5 and HW10 §7 as read.

## Not verifiable

- SMA59 Theorem B and Theorem 4, and PAL60 Theorem A, in §2.1: their locators are unchanged by this head and were not reopened; PAL60 is settled as uncertified.
- The seeded sample outside the changed passage (Layers 0, 1, 3, 4 and 5 and §§2.3, 2.4) was not reopened: an incremental re-review checks it only where it falls in the change.

Automatic checks set aside as false positives: run by hand, the check for changes outside the folder reports the pull request's nine other roadmap folders as changes that are not supplier additions; they are the pull request's own folders, each with a review of its own, and the pull request changes nothing outside the ten.

## Source issues

- **Gap** in HW10 at Proposition 7.2, p. 35: the source takes the extension over the disc to be simplicial for some triangulation and uses that the link of a simplex is a sphere; it should require a combinatorial (PL) triangulation of the disc, for which links off the boundary are spheres; affects the proof.

## For the human reviewers

- none
