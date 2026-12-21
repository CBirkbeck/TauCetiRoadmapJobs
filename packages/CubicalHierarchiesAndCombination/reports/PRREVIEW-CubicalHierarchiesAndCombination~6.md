# Review of CubicalHierarchiesAndCombination (pull request #7241 at dafc864)
**Verdict:** needs changes

**Summary.** One prerequisite is still missing: the revised largeness proof needs the existence of a quasiconvex free subgroup of rank two. The relative-quasiconvexity definition and the other requested repairs are corrected; the dependency and section checks, targeted build and direct Lean elaboration pass. There are no small corrections or format notes. The earlier source-access and ownership questions remain for human reviewers.

## R01 (P2) — The revised largeness proof needs a quasiconvex free subgroup whose existence is not supplied

The new route in `TauCetiRoadmap/CubicalHierarchiesAndCombination/README.md`, §0.9, lines 481–483, starts with “a quasiconvex free subgroup of rank two”. Canonical completion produces a virtual retraction once such a subgroup exists; it does not produce that subgroup. Neither §0.1 nor the other listed inputs of §0.9 states its existence.

The cited route makes the missing step explicit: in pull request #7239, `TauCetiRoadmap/RightAngledArtinGroupsAndSpecialCubeComplexes/README.md`, §6.4, lines 1433–1441, invokes its §0.7, whose free-subgroups item, lines 481–485, supplies a quasiconvex rank-two free subgroup in every non-elementary hyperbolic group. GromovHyperbolicGroups §6.4 states the general result through independent loxodromics. These remain open roadmaps, rather than inputs supplied by this roadmap's listed prerequisites. The pinned `FreeGroup.injective_lift_of_ping_pong_pair` also requires the elements and their ping-pong domains; it does not construct them or prove quasiconvexity.

Add that general existence statement to §0.1, with its source and proof inputs, retaining GromovHyperbolicGroups Layer 6 as its owner, and cite the item in the largeness route. This completes the repair without using the consumer's theorem that cubulated hyperbolic groups are virtually special.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — partly repaired: §0.9 now assumes virtual compact specialness and avoids Agol's theorem; the replacement route omits the free-subgroup existence input identified above.
- R02 — repaired: §0.5, line 296, requires a finite generating set of `G`, rather than merely a relative generating set.
- C01 — repaired: the equivalence paragraph is in §4.2; §1.3 lists §2.2; Layer 2 drops its reverse dependency; §2.1 lists FreeGroupsAndLimitGroups §4.5.
- C02 — repaired: §0.7, lines 364–366, permits the cellular projection to lower cube dimension.
- C03 — repaired: §0.7, lines 379–382, proves properness from cocompactness and finite vertex stabilizers.
- C04 — repaired: the scope paragraph, lines 2328–2330, and the description both say that RelativelyHyperbolicGroupsAndDehnFilling states the theorem inside the route of §6.3.
- N01 — repaired: §6.5 and the supplier contract use `TauCeti.GraphOfGroups.π₁.exists_vertexHom_eq_of_isOfFinOrder`.
- N02 — repaired: §0.9 defines fully clean complexes through their identity maps; §8.1 refers to the last wallspace condition.
- N03 — repaired: the docstring of `IsVirtuallyConvexInRAAG.exists_isFullyElliptic_induced` is wrapped.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.5 relative quasiconvexity | `F(a,b)`, peripherals `⟨a⟩,⟨b⟩`, `H=⟨ab⟩` | For `S={a,b}`, alternating prefixes have distance 0 or 1 from `H`; the former `S=∅` is excluded. | previous counterexample removed | full generating set |
| 0.5 elementary peripheral families | `G=ℤ`, `H=2ℤ`, peripherals empty or `(G)` | Empty: Cayley geodesics have maximum distance 1 from `H`; `(G)`: geodesic vertices are endpoints, distance 0. | both conventions agree | definition repaired |
| 0.7 convex projection | square onto its bottom edge; edge onto a vertex | `(1,1)↦(1,0)`, one separating hyperplane; image dimensions `2↦1` and `1↦0`. | cellular collapse allowed | terminology repaired |
| 0.7 properness converse | translations of `ℤ` on the cubical line; trivial action on a point | Line: stabilizer size 1, displacement ball size `2r+1`; point: stabilizer and radius-zero displacement set both infinite. | finite-stabilizer condition separates examples | converse supplied |
| 0.9 fully clean identity | one-edge circle; two-edge circle | First: two outgoing germs share one hyperplane. Second: two outgoing germs meet two different hyperplanes. | false; true, respectively | definition clarified |
| 0.9 largeness route | `F₂`; index-two subgroup of `F₂`; cyclic boundary case | Retraction is identity for `F₂`; index-two free subgroup has rank `1+2=3`; cyclic groups have no nonabelian free subgroup. | route works once its subgroup exists | R01: existence input missing |
| 1.3 hierarchy of spaces | circle cut at a point | Vertex and edge fundamental groups are 1; one loop gives `1∗₁=ℤ=π₁(S¹)`. | group hierarchy uses 2.2 | prerequisite added |
| 2.1 one-edge splitting | translations of `ℤ` on its line | One vertex orbit, one geometric edge orbit, both stabilizers 1; resulting HNN group `1∗₁=ℤ`. | supplier covers comparison | §4.5 added |
| 4.1/4.2 transfer of undistortedness | `K=6ℤ ≤ L=2ℤ ≤ G=ℤ` | On `6n`, intrinsic lengths are `abs(n)`, `3 abs(n)`, `6 abs(n)`; both intermediate inclusions are undistorted. | elementary transfer supports induction | equivalence moved to 4.2 |
| 4.2 distortion control | `BS(1,2)`, `a^(2^n)` | Edge length `2^n`; ambient length at most `2n+1`; no affine upper bound of the required direction. | both hierarchy definitions exclude it | no changed signature |
| 5.3 rewrapped Lean statement | `G=S₃`, peripheral `(G)`, leaf hierarchy | Choose `G₀=1`, index 6; induced peripherals and terminal group are 1, edge set empty. | quantified finite-index conclusion holds | docstring only |
| 6.3 transferred quasiconvexity | `F₂=ℤ∗₁ℤ` | Edge lengths 0; factor lengths unchanged; resulting Cayley tree has slim-triangle constant 0. | induction fits 4.2 | pointer corrected |
| 6.5 torsion route | `C₂∗C₃ → C₂×C₃` | Vertex kernels 1; quotient order 6; kernel free of rank `1−6(1/2+1/3−1)=2`. | torsion-free subgroup has index 6 | pinned namespace corrected |
| 6.6 affected relative definition | `G=ℤ`, `P=(G)`, `H=2ℤ` | Relative constant 0; peripheral intersection `H`; ordinary quasiconvexity constant 1. | MP12 implication applies | scope attribution corrected |
| 8.1 final wallspace condition | `ℝ`, wall `{0}`, closed half-lines | Halfspace union `ℝ`, intersection `{0}≠∅`; the partition-equality condition has false antecedent. | last condition is vacuous | pointer clarified |
| 9.2 hierarchy induction | `F₂=ℤ∗₁ℤ`; `ℤ²=ℤ∗ℤ` | First: edge intersections 1, terminal circles special, resulting rose special. Second: edge self-intersection `ℤ` infinite. | first applies; second excluded | transfer pointer corrected |

Rows for untouched statements stand as in the previous review, of `3f2a6d3`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | CoarseGeometryOfGroupsDictionary §§4.2, 6.1, 6.2 | yes, main | yes | quasiconvexity, fine graphs, relative-family definition and elementary cases |
| Layer 1 Dependencies | GraphsOfSpaces Layers 2–6 | yes, main | yes | total spaces, van Kampen, classifying realization, injectivity, bicollared cutting |
| Layer 1 Dependencies | GeometricTopology §§8.3, 8.3.1 | yes, main | yes | Haken hierarchies, with boundary patterns in §8.3.1 |
| 2.1 | FreeGroupsAndLimitGroups §4.5 | yes, main | yes | one-edge amalgam and HNN comparisons |
| 2.1 | FreeGroupsAndLimitGroups §§4.7, 4.8 | yes, main | yes | Bass–Serre tree and structure theorem |
| Layer 2 Dependencies | FreeGroupsAndLimitGroups Layer 4 | yes, main | yes | group splittings; no reverse need on hierarchy-of-spaces constructions |
| 4.2 | FreeGroupsAndLimitGroups §§4.3, 4.5 | yes, main | yes | normal forms and one-edge identifications |
| 0.9 route | RightAngledArtinGroupsAndSpecialCubeComplexes §6.4 | yes, #7239 | route stated there | ownership comparison; its §0.7 supplies the input missing here |
| Scope, 6.6 | RelativelyHyperbolicGroupsAndDehnFilling §6.3 | yes, #7204 | yes | MP12 Theorem 1.1 is expressly stated in its route |

- Source checks: 15 locators across six texts: Osi06 Definition 4.9/Proposition 4.10; AGM16 Definitions 3.9/7.3, Lemma 3.20, Corollary 3.21, Lemma 10.6; Agol13 Theorem 1.1/Corollary 1.2; Roller98 Theorems 2.2/2.7/2.8 and Lemma 2.11; HW14 Remark 2.3; MP12 Theorem 1.1.
- Library declarations opened: two, `TauCeti/GroupTheory/GraphOfGroups/BassSerre/Torsion.lean:62` and `TauCeti/GroupTheory/FreeGroup/PingPong.lean:83`; the latter assumes ping-pong data and supplies no quasiconvexity.
- Cross-roadmap checks: nine rows above; ownership scopes read for all nine roadmaps named in the overlap line below.
- Automatic checks: every worker check passed, including the supplier-gap check and targeted build; no failed check was set aside.
- Rerun dependency check: `depcheck: 59 roadmaps, 208 edges, 0 problem(s)`.
- Rerun section check: `sections: 0 finding(s) against 328cbd6e9868 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Targeted build passed, with 21 sorry warnings and a module-system advisory; direct elaboration passed with only 21 sorry warnings. No change outside the roadmap folder; review left the worktree unchanged.
- All 73 `#check @name` commands elaborated on a scratch copy; affected types match the README. Code outside comments is identical to `3f2a6d3`, so its one-tactic tests stand. The title and description match this head.

Overlap check: read CubulatedHyperbolicGroupsAreVirtuallySpecial, CATZeroCubeComplexes, RelativelyHyperbolicGroupsAndDehnFilling, RightAngledArtinGroupsAndSpecialCubeComplexes, VirtualPropertiesOfThreeManifoldGroups, GromovHyperbolicGroups, GraphsOfSpaces, CoarseGeometryOfGroupsDictionary and FreeGroupsAndLimitGroups. Changed objects retain their owners: special-group largeness and cleanness, RightAngledArtinGroupsAndSpecialCubeComplexes; convex projections and cubical actions, CATZeroCubeComplexes; relative quasiconvexity and MP12, RelativelyHyperbolicGroupsAndDehnFilling; quasiconvex free subgroups, GromovHyperbolicGroups; graphs of spaces, GraphsOfSpaces; metric and relative definitions, CoarseGeometryOfGroupsDictionary; Bass–Serre comparisons, FreeGroupsAndLimitGroups. Hierarchies and their combination remain here; Agol's cubulated-group theorem belongs to its consumer. The new route's missing local input is R01.

Source independence: changed passages only — seven passages compared with six sources, with no copied expression identified; largest share remains AGM16, approximately 70 of 223 locators as counted previously. No layer was added, removed or reordered, so the previous arrangement comparison stands. Haglund–Wise 2008 was unavailable for the added fully-clean clarification; the earlier Haglund–Wise 2012 and Hsu–Wise 2015 limitations stand.

Research link: Layers 4 to 9 supply the malnormal special combination and malnormal quasiconvex hierarchy theorems that Agol–Groves–Manning (2016) use to reprove Wise's malnormal special quotient theorem, and that Agol (2013) uses for the virtual Haken theorem; README summary and AGM16 §§2, 6.

Scope: mainstream mathematics — Agol–Groves–Manning, Forum Math. Pi 4 (2016); Haglund–Wise, Ann. of Math. 176 (2012); Hsu–Wise, Invent. Math. 199 (2015); Bigdely–Wise, Michigan Math. J. 62 (2013). The Annals and Springer records verified by resolving their DOIs, the others as their arXiv texts give them; no cited author is the pull request's author.

## Not verifiable

- The added fully-clean wording against Haglund–Wise 2008, Definitions 6.1–6.2: the prior legal-access search found only paywalled text.
- The changed pointer in §9.2 against Wise's October 2012 manuscript, Theorem 11.2: the manuscript remains unread; the internal transfer argument was checked.
- Earlier source-access limits remain for Haglund–Wise 2012, Hsu–Wise 2015, BH99, DK18, GdlH90, Coornaert–Delzant–Papadopoulos, Ol'shanskii, Kapovich, Bestvina–Feighn, GMRS, Sageev, Ser80, Weh73 and Hag08; no new source request was made.

## Source issues

- **Misprint** in Osi06 at Definition 4.9, printed p. 71: the source says the distance bound uses an unintroduced vertex `u`; it should be the quantified vertex `v`; affects nothing.
- **Misprint** in Osi06 at Proposition 4.10, printed pp. 71–72: the source says the conclusion concerns `Q` after introducing subgroup `R`; it should be `R` throughout; affects nothing.
- **Error** in AGM16 at Definition 7.3, printed p. 32: the source says relative generation suffices for the ordinary `d_S` bound; it should require full finite generation or a separately chosen proper metric; affects nothing.
- **Error** in AGM16 at Definition 7.3, printed p. 32: the source says the relative Cayley graph is fine; it should use the coned-off graph for fineness, since `(ℤ,{ℤ})` gives infinitely many triangles through each relative-Cayley edge; affects nothing.
- **Misprint** in AGM16 at the proof of Lemma 10.6, printed p. 39: the source says the original vertex groups are quotients of the new ones; it should say the new groups are quotients of the original groups; affects nothing.

## For the human reviewers

- Layer 0 (README lines 151–544) restates parts of eight roadmaps that are open pull requests, each section naming its owner. Once those merge, its ten sections duplicate roadmaps on main.
- Not tested: sections 8.1–8.8 cite Hsu–Wise 2015, §§2–8, and Layer 7 cites Haglund–Wise 2012, §§3–9. Neither text could be read, so wording and arrangement were not compared with them.
- Licence: Wise's manuscript of October 2012 is cited by its own numbering (README lines 2483–2487); the README gives its publication as Annals of Mathematics Studies 209 (2021). The manuscript was not read.
