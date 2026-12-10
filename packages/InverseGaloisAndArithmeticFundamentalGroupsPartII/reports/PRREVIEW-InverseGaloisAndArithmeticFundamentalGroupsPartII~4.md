# Review of InverseGaloisAndArithmeticFundamentalGroupsPartII (pull request #5314 at 1b86216)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 80 changed lines since `8671a3a`. I checked the four supplier gaps that the change turns into citations against the new supplier sections (GeometricTopology §§3.12–3.13, AlgebraicTopology §§5.10 and 8.21), the rewritten route sentence and Check of §2.1, the Tau Ceti entry for the thick realization, the locators of the changed sections, the build and the dependency check. There is one finding. §2.6 now cites AlgebraicTopology §8.21 for its disc-filling step, but that step applies §8.21's criterion to the link of a bad simplex, the link has to be a sphere for this, and nothing cited says it is. There are five small corrections: one on the new §8.21 contract entry, and four on untouched text that belong in a separate pull request. There are no format notes, and nothing is left for the human reviewers.

## R01 (P2) — §2.6's route applies §8.21's criterion to the link of a bad simplex, and nothing cited says that link is a sphere

The change closes the join-connectivity gap of §2.6 by citing AlgebraicTopology §8.21. The step that uses it cannot be carried out from what is cited, so an implementer of §2.6 reaches a step that no section owns. The route (§2.6, lines 1019–1024) takes a bad simplex σ of maximal dimension p in the triangulated disc. It says that "its link maps into the join" of the cut pieces' complexes, and that the join's connectivity "allows the star of the bad simplex to be replaced by a join". Filling the link map over a disc with §8.21's criterion needs two things. First, the link must be a finite complex whose realization is a (k − p)-sphere: §8.21 asks for "every finite complex S with |S| homeomorphic to S^k" (AlgebraicTopology README, line 4889). Second, the retriangulated complex must again be a (k + 1)-disc, so that the induction on bad simplices can continue. HW10 Proposition 7.2, p. 35, uses both: the link of σ is a (k − p)-sphere and its star is ∂σ ∗ D^(k−p+1). §8.21 gives the disc only as "a subdivision of the cone S*{c}" (line 4894) and says nothing about the links of its faces. The pull request's description records the same gap among the existing text to look at (its item 4).

Most of the input is already in Tau Ceti at the pin. A face of a combinatorial manifold that is not on its boundary has a combinatorial-sphere link (`PreAbstractSimplicialComplex.IsCombinatorialManifold.notMem_manifoldBoundary_iff`), and a combinatorial sphere realizes to a round sphere (`PreAbstractSimplicialComplex.IsCombinatorialSphere.nonempty_homeomorph_sphere`). Two facts are missing: that the disc of §8.21's criterion can be taken to be a combinatorial (k + 1)-ball with boundary S, and that retriangulating the star of σ as ∂σ ∗ D′ keeps it one. They could go in a new section at the end of AlgebraicTopology Layer 8, after §8.21, or in a sentence of §2.6 itself. Either way, add them and the two declarations to the *Needs:* line of §2.6 (line 1028).

## C01 — The new contract entry for AlgebraicTopology §8.21 names one direction of the criterion; §2.6 uses both

The entry (lines 1815–1818) says that a complex is `m`-connected when every simplicial map from a triangulated sphere extends over a triangulated disc. §2.6's first step goes the other way: a map of the sphere into the contractible `F(S; Δ, Λ)` is extended simplicially over a disc. §8.21 states both directions. The entry would be complete with one more clause: "and conversely, every simplicial map from a triangulated `k`-sphere into an `m`-connected complex, `k ≤ m`, extends simplicially over a subdivided cone".

## C02 — Untouched text: README.md, throughout; sources are located by line numbers of a private text extraction

There are 64 locators of the form `<key> lines N`, for example "HW10 lines 1645–1648" in §2.6 (line 1027). The References entries for EVW16, SMA59 and HAT91 also say that their locators give a line of the cached text (lines 1887, 1898, 1904). A reader holding the article cannot resolve these. Every such locator already has its theorem, section or printed page beside it, so the line clauses and the three References sentences can be deleted without losing anything.

## C03 — Untouched text: four supplier gaps declared on main remain

`gap:algtop-borel-construction` (AlgebraicTopology Layer 5), `gap:dga-graded-tor-spectral-sequences` (DGAInfinity Layer 5), `gap:geomtop-arc-isotopy-extension` (GeometricTopology §3.3) and `gap:reductive-salvetti-homotopy-type` (ReductiveGroups Layer 11B) are still open contracts, used across Layers 0–5. Each would be stated in its supplier as a new section at the end of the named layer, or stated here if it is special to this roadmap, and cited in place of the token.

## C04 — Untouched text: the contract of `gap:geomtop-arc-isotopy-extension` (Exact supplier contracts, line 1854) is false without two hypotheses

As written, the contract asks for isotopy extension of arc systems that are disjoint except at common endpoints, with no condition on directions. This fails when arcs may be tangent at a common endpoint. Let `a` and `b` leave `∗ ∈ ∂F`, and let `b_t` be an isotopy of `b` rel endpoints, disjoint from `a` except at `∗`, from `b_0`, which leaves `∗` in a direction other than `a`'s, to `b_1`, which is tangent to `a` there. A diffeomorphism fixing `a` pointwise has an injective derivative at `∗` that fixes `a`'s direction, so it cannot carry `b_0` to `b_1`; no ambient isotopy realizes `b_t`. The same argument with `∂F` in place of `a` covers arcs tangent to the boundary.

When the statement is written, it needs the hypotheses that §2.2 already puts on its arcs: an initial vector not tangent to the boundary, and distinct tangent directions at common endpoints. Its cut-surface clause also needs arcs that share no point of `Λ` with the system. Two arcs that end at an endpoint `p ∈ Λ` of a system arc, one on each side of it, are isotopic in `F` by turning about `p`, but in the cut surface they do not end at a common point. The pull request's description reports both points.

## C05 — Untouched text: Suggested.lean, line 458, uses a deprecated lemma, so the file elaborates with a warning besides `sorry`

In the equivariance proof inside `unmarkedStabilizer`, the `simp only` list names `LinearEquiv.coe_coe`. The pinned Mathlib deprecates it as an alias of `LinearEquiv.coe_toLinearMap` (`Mathlib/Algebra/Module/Equiv/Defs.lean`). With that one name replaced, the file elaborates with the two `sorry` warnings and nothing else.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.1 *Needs:* → GeometricTopology §3.13, `Diff(D, P; ∂D)` closed, setwise | `P = ∅`; `P = {p}`; `n = 2` | `P = ∅`: `DiscDiff 2` itself; `P = {p}`: permutation map trivial; `n = 2`: `σ_1` swaps `P_1, P_2`, image `S_2` | holds | none |
| §2.1 route → GeometricTopology §3.12, `π_0 = π_1 = 0` | `n = 1, 2`; annulus as control | `n = 1`: `π_1 Conf_1 = 0`, `Mod` trivial; `n = 2`: `π_1 Conf_2 = ℤ ≅ Mod(D, P)`; annulus: `π_0 Diff(A, ∂A) = ℤ`, not onto | holds | none |
| §2.1 sentence "passes from it … within `Diff_c(D)`" | last sentence of §3.12's straightening | if `F(k)` is the identity near `∂M`, so are every `F_s(k)` and `G_s(k)` | agrees | none |
| §2.1 Check: twist `f` joined to the identity | `j = 1, 2`; `s = 0, 1` | `φ(1 − 1/j) = e^(−j²) > 0`, so `f ∉ Diff_c`; `s = 0` gives `id`, `s = 1` gives `f`; `φ` flat at `1` | holds | none |
| §2.6 *Needs:* → AlgebraicTopology §8.21, join bound | `K = L` two points; `|Λ| = 3`, `k = 1`, `p = d = 1` | square is a circle, 0-connected, bound `0`; pieces' join `(3 − 1 − 2) = 0`-connected `≥ k − p = 0`; edge link `S⁰` | holds | none |
| §2.6 route against §8.21's criterion | link of a bad `p`-simplex of the `(k + 1)`-disc | criterion needs `|S| ≅ S^(k−p)`; §8.21's disc is a subdivided cone; links of its faces unstated | unowned | R01 |
| §3.2, §3.4 *Needs:* → AlgebraicTopology §5.10 | semisimplicial point; `X(3)`, `G` trivial, `p = 0` | point: `d¹ = 0` (odd `q`), `1` (even `q ≥ 2`), `E² = k` at `(0,0)`; `X(3)`: `E²_(0,0) = k = H_0(Hur_3)`, `E²_(1,0) = E²_(2,0) = 0` | holds | none |
| Contract entry §5.10: `X(n)_q = ∅` for `q ≥ n` | `n = 0, 1, 2` | `A(n)_q = ∅` for `q ≥ n` (§2.3), Borel of `∅` empty; `X(1)_1 = ∅`; `‖X(2)‖ = ‖X(2)‖_1` | holds | none |
| Tau Ceti entry: `TauCeti.fatRealization.skeleton` | pinned `TauCeti/AlgebraicTopology/FatRealization/Skeleton.lean` | `skeleton (n : ℕ) : Set (fatRealization X)` in `TauCeti.fatRealization`; `isPushout_skeleton`, `isColimitSkeleton` present | holds | none |
| Contract entry §8.21, the criterion | §2.6's first step, sphere into contractible `F` | uses "connected ⇒ extension"; entry states only "extension ⇒ connected"; §8.21 states both | incomplete | C01 |
| Sample 2.1: EVW16 §2.1, p. 8 | EVW16 lines 354–368 | `π_0 Diff⁺(Σ, ∂Σ) ≅ B_n ≅ π_1(Conf_n)`, `σ_j` a half twist; printed page 8 | supports | none |
| Sample 3.2: EVW16 §5.3, p. 24 | EVW16 lines 1099–1111 | `(A × c^n)//B_n → Hur_n` an isomorphism on `H_p`, `p < n − 2`; printed page 24 | supports | none |
| Sample 3.4: EVW16 Proposition 5.1, p. 23 | EVW16 lines 1049–1052 | `E¹_qp = (K(M_p)_(q+1))_n`, convergence for `p + q < n − 2`; printed page 23 | supports | none |
| §2.6 locators: HW10 Lemma 7.1, Proposition 7.2, Definition 3.4 | HW10 lines 1631, 1644, 724 | printed pages 34, 35, 16; the proof uses `Link(σ) ≃ S^(k−p)` (line 1659) | supports | none |
| `gap:geomtop-arc-isotopy-extension` contract | `a`, `b` from `∗`; `b_t` from transverse to tangent | `dφ_∗` is injective and fixes `a`'s direction, so it cannot send `b_0`'s direction there | false as stated | C04 |
| Suggested.lean, proof in `unmarkedStabilizer` | copy with `LinearEquiv.coe_toLinearMap` in its place | original: deprecation at 458 and `sorry` at 475, 492; copy: `sorry` only | warning real | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | GeometricTopology §3.13 | yes | yes | marked-disc bullet: closed subgroup of `DiscDiff 2`; permutation map constant on path components |
| §2.1 | GeometricTopology §3.12 | yes | yes | `DiscDiff 2` path connected, `π_n` trivial for `n ≥ 1`; straightening keeps collar-fixing members |
| §2.1 | GeometricTopology §3.3 | yes | yes | restriction fibration with local sections |
| §2.1 | GeometricTopology §1.7.2 | yes | yes | convention for `Mod(F)`; `Mod(D²)` trivial |
| §2.1 | ReductiveGroups Layer 11A | yes | yes | plane configuration spaces, `π_1 ≅ TauCeti.BraidGroup` |
| §2.1 | AlgebraicTopology §8.1 | yes | yes | exact sequence of a based pair (Tau Ceti `TauCeti.BasedTopPair`) |
| §2.5 | GeometricTopology Layer 3 (§3.13) | yes | yes | the group whose mapping classes act on arcs |
| §2.5, §2.6 | GeometricTopology §3.3 for arc systems | yes | no, inherited gap | C03, C04 |
| §2.5, §2.6 | GeometricTopology §1.7.2 | yes | yes | cutting along a proper arc |
| §2.6 | AlgebraicTopology Layer 4 | yes | yes | simplicial complexes and their realization |
| §2.6 | AlgebraicTopology §8.21 | yes | partly | join bound and criterion yes; the link of a bad simplex being a sphere no |
| §3.2 | AlgebraicTopology §5.10 | yes | yes | skeleta; finite filtration since `X(n)_q = ∅` for `q ≥ n` |
| §3.2 | AlgebraicTopology Layer 5 (§5.5), Layer 8 | yes | yes, except Borel | Serre spectral sequence; Borel construction is the inherited gap |
| §3.2 | InverseGaloisAndArithmeticFundamentalGroups §IG.5.2 | yes | yes | `Hur_n` |
| §3.4 | AlgebraicTopology §5.10, Layer 5 | yes | yes | `E¹`, `d¹` as alternating face sum, finite convergence, naturality in `k → k′` |

- Source locators checked against the text: 11, all in sections the change touches. EVW16: §2.1 p. 8, §5.3 p. 24, Proposition 5.1 p. 23, Proposition 5.6 p. 25. SMA59: Theorem B and Theorem 4. HW10: Lemma 7.1 p. 34, Proposition 7.2 p. 35, Definition 3.4 p. 16. HAT91: proof of the Theorem, p. 4. WAH08: Lemma 2.5.
- Library declarations opened at the pin: 12. In Tau Ceti: `TauCeti.fatRealization`, `.augment`, `.skeleton`, `.isClosed_skeleton`, `.isPushout_skeleton`, `.isColimitSkeleton`, `TauCeti.DiscDiff`, `PreAbstractSimplicialComplex.IsCombinatorialManifold.notMem_manifoldBoundary_iff`, `.isCombinatorialSphere_or_isCombinatorialBall_link`, `PreAbstractSimplicialComplex.IsCombinatorialSphere.nonempty_homeomorph_sphere`. In Mathlib: `LinearEquiv.coe_toLinearMap` and its deprecated alias.
- Cross-roadmap citations resolved: the 15 rows above, read at this head in the pull request's own supplier folders and on main.
- Automatic checks: the build's extra warning is real (C05); the four inherited gaps are C03; the whole-Mathlib import is a note and not a remark. None set aside.
- Elaboration: exit 0, with warnings for the deprecation at line 458 and `sorry` at lines 475 and 492. The Lean file is unchanged since main (no declaration added, removed or restated), so the signatures and the one-tactic probe stand.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. No file changed outside the pull request's own folders.
- The README as a record: 6 layers and the same headings at the merge base and at this head. Each removed gap token is replaced by the supplier section that now states it; the three removed contract paragraphs reappear as entries for §§3.12, 3.13, 5.10 and 8.21.
- The previous review (of the pull request that added the roadmap) had one finding, that eleven Layer 1 targets were bold labels. It is repaired: `### 1.4 A balanced tensor estimate` is at line 476, and there are 19 `### 1.x` headings at the merge base and at this head. The pull request text was read against this head: no sentence about this folder is contradicted, and its item 4 agrees with R01.

Overlap check: read SurfaceBundlesAndMappingClassGroupsOfSpheres (open), InverseGaloisAndArithmeticFundamentalGroups (main and its open revisions), ArithmeticStatisticsPartVIII and GeometricTopology. The changed objects (`Diff(D, P; ∂D)`, relative Smale for the 2-disc, the skeletal spectral sequence of a thick realization, join connectivity) are owned by GeometricTopology §§3.12–3.13 and AlgebraicTopology §§5.10 and 8.21, and are cited here. DiffeomorphismGroupsOfThreeManifolds uses `TauCeti.DiscDiff` in dimension three only. The open SurfaceBundlesAndMappingClassGroupsOfSpheres plans `B_n ≅ Mod(D_n)`, which §2.1 of this roadmap, on main and untouched, owns.

Source independence: changed passages only. Six passages (the §2.1 route sentence and Check, and the contract entries for §§3.12, 3.13, 5.10 and 8.21) were compared with three sources (SMA59 lines 15–17 and 124–129, EVW16 lines 1099–1111 and 1165–1167, HW10 lines 1649–1665). None shares more than three consecutive words, and those that are shared are forced (for example "fix the boundary pointwise"). The largest share is EVW16, 117 of 145 source-key citations. No layer is added, removed or reordered, so the comparison of contents stands as at the roadmap's merge: independent.

Research link: Layers 2–4 build the arc resolution, its spectral sequence and the stability theorem of Ellenberg–Venkatesh–Westerland (2016, Theorem 6.1), which feeds Cohen–Lenstra-type counts over function fields; this rests on the README's summary and EVW16 §§5–6.

## Not verifiable

- PAL60 Theorem A (in §2.1's untouched route): settled as uncertified and cited by its locator; not read.
- Agreement of EVW16's arXiv numbering with the published article: only the arXiv text was available.

## Source issues

- **Error** in EVW16 at §5.2 and Proposition 5.6, pp. 23 and 25: the source sets `A_q = B_n/L_q` for every `q`, which is nonempty for `q ≥ n`; it should be `B_n/L_q` for `q < n` and empty for `q ≥ n`, since a `q`-simplex needs `q + 1` distinct endpoints; affects a stated result.
- **Gap** in HW10 at Lemma 7.1 and Proposition 7.2, pp. 34–35: the source takes `Δ_0` finite only; it should be finite and nonempty, since with `Δ_0` empty there are no arcs and the complexes are empty; affects a stated result.

## For the human reviewers

- none
