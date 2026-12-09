# Review of CombinatorialConvexPolytopes (pull request #4859 at e4e47fd)

**Verdict:** needs changes

**Summary.** Changes are needed for one reason: the Euler relation for polytopes has two owners, RandomTessellations 3.1 on main and 2.1 here, and the Scope section says so without settling it. No stated result was found false: every statement was instantiated on degenerate and small cases (empty set, point, segment, polygons, cube, octahedron, cross-polytope, cyclic polytopes) and the Checks recomputed, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and three format notes, none blocking. Three of the six sources (Ziegler's lecture notes, which carry half the locators, Bruggesser–Mani and McMullen) could not be read from a legal place, which is left to the human reviewers.

## R01 (P2) — The Euler relation for polytopes is owned twice: by RandomTessellations 3.1 on main and by 2.1 here

An implementer cannot tell which roadmap the relation is built in, and a roadmap on main keeps an ownership claim that this text overrides without a citation in either direction. RandomTessellations on main lists, under "Owned here" in its Scope, "the Euler relation for polytopes as a prose target (3.1)", and its 3.1 uses it as a route input for `incidenceNumber_euler`. The Scope section here says both "This roadmap owns: … the Euler–Poincaré relation (2.1)" (line 422) and "RandomTessellations 3.1 owns the Euler relation for polytopes as a prose target … and 2.1 is that relation" (lines 438–442), and files RandomTessellations under "Consumers", although RandomTessellations cites no section of this roadmap (no roadmap on main or in an open pull request does).

A roadmap on main is earlier than an open one, so the sentence that must change is here. The smallest change: in Scope, name RandomTessellations 3.1 as the owner on main of the relation for polytopes in Euclidean space `Eucl d` (an unstated route input there), and say in one clause how 2.1 differs and why it is kept: it is the statement for hulls of finite sets in any finite-dimensional real normed space, counted by `faceNumber`, with its own route (Hliněný's induction), and it specialises to the Euclidean count because for a polytope the nonempty exposed faces are compact. Drop "Consumers." as the label for RandomTessellations. Handing the prose target over to 2.1 is a revision of RandomTessellations, not part of this pull request.

## C01 — `CombinatoriallyEquivalent` is declared in `Suggested.lean` and used by no statement

The Lean file is the acceptance test, and its definitions are those a stated theorem needs. `CombinatoriallyEquivalent` (line 58) occurs in no theorem of the file and in no target of the README; it appears only in Conventions and in the sentence about OrderAndChainPolytopes. Either state a target that uses it (for instance that `cyclicPolytope d T` and `cyclicPolytope d T'` are combinatorially equivalent when `|T| = |T'|`, which needs Gale evenness and so a new README target), or keep the notion in Conventions as prose and leave it out of the Lean file.

## C02 — The predicate `IsEulerian` is cited as "EulerianPosetsAndCdIndex 2.1", where that README has zeta-polynomial reciprocity

A reader who follows the citation (Conventions line 68, Layer 2 Dependencies line 265, the supplier contract line 554) finds in §2.1 of the supplier the reciprocity `Z(P, −x) = (−1)^n Z(P, x)`; the predicate is defined in its Conventions (the bullet "Eulerian") and declared as `IsEulerian` in its `Suggested.lean`, whose docstring carries the tag 2.1. The declaration at the supplier's head agrees with the copy here character for character, and `dehnSommerville` agrees with the quoted contract. Cite "EulerianPosetsAndCdIndex, Conventions (Eulerian), `IsEulerian`" for the predicate; 2.2 for `dehnSommerville` is right as it stands.

## C03 — The description calls three roadmaps "verified consumers"; none of them cites this roadmap

"It supplies three verified consumers: RandomTessellations 3.1 …; EulerianPosetsAndCdIndex …; and OrderAndChainPolytopes" reads as if those roadmaps depend on this one. At their present texts RandomTessellations owns its Euler relation itself (R01), EulerianPosetsAndCdIndex lists polytope face lattices under "Not treated here", and OrderAndChainPolytopes 1.1 names facets and face lattices without a supplier. Text that would be right: "Three roadmaps state or use these notions without a carrier for them: …; none cites this roadmap yet."

## N01 — The bracketed labels "[New.]" and "[Upstreaming.]" are not defined in the README

They end every target's statement, and their meaning (no Lean proof in an outside library, or proved in PaperLib or atlas-lean) is given only in the pull request's description. One sentence in Conventions or at the head of "Prior formalization" would define them.

## N02 — Three places describe a future edit rather than a fact

"copied in `Suggested.lean`" with "to be replaced by that declaration" (Layer 2 Dependencies, the supplier contract for 2.1, and the docstring of `IsEulerian`) will be out of date once the supplier's module can be imported. "The same predicate as `IsEulerian` of EulerianPosetsAndCdIndex, restated here because a roadmap's module is not importable" says the same without a tense.

## N03 — References lists Pak's Theorem 25.1, which no layer cites

Only Theorems 8.1 and 25.3 are used (3.3 and 2.5). Either cite 25.1 where it is used or drop it from the entry.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `faces_spec` | `∅`; point; face `∅` of a face | `faces ∅ = {∅}` (proved in a scratch file); `conv ∅ = ∅`; faces of `∅` are `{∅}` | holds | none |
| 1.2 `face_graded` | `∅ < {v}`; square, vertex to `P` | ranks `0 < 1`; rank gap `3 − 1 = 2`, two edges between | holds | none |
| 1.3 `vertexFigure_faces` | `P = {v}` with `l = 0, c = −1`; `F = {v}`, edge, `P` | `Q = ∅`; ranks `0+1 = 1`, `1+1 = 2`, `dim P + 1`; `G = ∅` only from `{v}` | holds | none |
| 2.1 `euler_poincare` | point, segment, polygon, cube, 4-cross-polytope, `∅` | `1`; `2−1`; `n−n+1`; `8−12+6−1`; `8−24+32−16+1`; `∅` gives `0 ≠ 1` (excluded) | holds | R01 on ownership |
| 2.1 route, `d ≥ 3` | Hliněný §3, charges (8), (9) | `(−1)^{k+1} + 2·(½ + ½(−1)^k) + 0 = 1`; hypotheses dims `k−1, k` as cited | agrees with source | none |
| 2.2 `isEulerian_face` | `∅`; octahedron `[v, P]`; `F = ∅` case of route | `μ = 1`; `1−4+4−1 = 0`; `1 − Σ(−1)^k f_k(G) = 0` | holds | C02 on the citation |
| 2.3 3-polytope bounds | tetrahedron, cube, square pyramid | `(6≤6, 4≤4, 6≤6, 4≤4)`; `(12<18, 6<12, 12=12, 8=8)`; `(8<9, 5<6)` twice | holds; equality cases match | none |
| 2.4 polygon angle sum | triangle, square, hexagon; `F ⊆ {v}` | `π`, `2π`, `6·2π/3 = 4π = (6−2)π`; `sSup ∅ = 0` | holds | none |
| 2.5 Descartes | cube, tetrahedron, octahedron, prism; route | `8·π/2`; `4·π`; `6·2π/3`; `6·2π/3`; `2π(f_0 − f_1 + f_2) = 4π` | holds; Pak Thm 25.3 states it | none |
| 3.1 `properFace_simplex` | point (`F = ∅`); segment; polygon edge; `S = ∅` | no facet needed; `conv ∅ = ∅`, rank `0 = |S|`; edge rank `2 = |S|` | holds | none |
| 3.2 `hVector_symm` | `∅`, point, segment, `n`-gon, octahedron, 4-cross-polytope | `(1)`; `(1)`; `(1,1)`; `(1,n−2,1)`; `(1,3,3,1)`; `(1,4,6,4,1)` | holds | none |
| 3.2 route | supplier 2.2 with `n = d+1`, `W_i = f_{i−1}` | `g(X−1) = (−1)^d g(−X)`; both `x^d H(1/x)` and `H(x)` equal `(1−x)^d g(x/(1−x))` | holds | none |
| 3.3 simple Dehn–Sommerville | cube `k = 0..3`; segment `k = 1`; point; `∅` | `1=1`, `−3=−3`, `3=3`, `−1=−1`; `−1=−1`; `1=1`; `0=0` | holds; equals Pak Thm 8.1 | none |
| 3.4 `shelling` | square, pentagon, tetrahedron, octahedron (enumerated); segment | `16 = 4·2²`, `40 = 5·2³`, `24`, `4224` shellings; segment has none (so `d ≥ 2`) | holds | none |
| 3.5 `cyclicPolytope_spec` | `d = 0, 1` with `|T| = d+1`; `d = 2`; `C(6,3)`, `C(8,4)`, `C(9,6)` | `h = (1)`; `(1,1)`; `(1,n−2,1)`; `(1,3,3,1)`; `f = (8,28,40,20)`; `f = (9,36,84,117,90,30)` | holds | none |
| 3.6 `upperBound` | `∅`, point, segment, `n`-gon, octahedron, 4-cross-polytope | `1≤1`; `1≤1`; `2≤(n−1)(n−2)`; `3≤3, 6≤12, 3≤15`; `(1,4,6,4,1) ≤ (1,4,10,4,1)` | holds; `h`-bound equals Gallier Thm 7.14 | none |
| 3.6 route, first relation | octahedron, `P/v` a square | `6·1 = 3+3`; `6·2 = 6+6`; `6·1 = 3+3` | holds | none |
| Conventions: simple and simplicial | `∅`, point, segment, polygon | no facets, no vertices; `0` edges `= 0`; `1 = 1`; `2 = 2` | as stated | none |

- Source locators read at the text and found to support the statements: 8 (Hliněný §3 with (8), (9); Gallier Thms 7.4, 7.8, Cor 7.5(2), Props 7.9, 7.10; Pak Thms 8.1, 25.3). Not readable: Ziegler (18 numbered results), Bruggesser–Mani (4), McMullen (3 page ranges).
- Library declarations opened at the pin: 24 Mathlib names of the supplier contract, all present (`IsExposed` in `Mathlib/Analysis/Convex/Exposed.lean` with `B.Nonempty → ∃ l : StrongDual 𝕜 E, …`, so `∅` and `A` are exposed and nothing forces closedness; `IsExposed.sInter` takes a `Finset`); `TauCeti.IsConvexPolyhedron` in `TauCeti/Analysis/Convex/Polyhedron/Basic.lean`; no polytope faces in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 6 (EulerianPosetsAndCdIndex `IsEulerian` and 2.2 `dehnSommerville` at its open head; RandomTessellations 3.1 and its Scope; IntegralGeometryOfConvexBodies "beyond scope" list; OrderAndChainPolytopes 1.1; ConvexAnalysisAndDuality 1.3). All quotations are verbatim.
- Automatic checks: all passed. Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else. One-tactic probe (`simp`, `rfl`, `infer_instance`) on a scratch copy: none of the 14 theorems closes. Elaborated types of all 31 declarations compared with the README: they agree; `IsEulerian` keeps neither `[Fintype P]` nor `[BoundedOrder P]`, as the supplier's declaration does, which changes no statement.
- Downstream use: Euler relation for RandomTessellations 3.1, 4 clauses: polytope → `IsConvexPolytope`; `k`-faces → `faceNumber` (same exposed, nonempty, `finrank (vectorSpan)` conditions; compactness from 1.1); range `k ≤ d` → `faceDim`; identity → 2.1.
- Downstream use: face lattice Eulerian for EulerianPosetsAndCdIndex, 4 clauses: carrier → `Face P`; `Fintype`, `BoundedOrder`, `GradeMinOrder ℕ` with grade `faceRank` → built from 1.1 and 1.2 (route of 3.2); predicate → supplier's `IsEulerian`; conclusion → 2.2. The supplier's `dehnSommerville` specialised to `Face P` elaborates in a scratch file with exactly these instance arguments.
- Downstream use: upper bound theorem, 5 clauses: simplicial → `IsSimplicialPolytope`; `d` → `faceDim`; `n` → `ncard` of `extremePoints`; comparison polytope → `cyclicPolytope d T`, `|T| = n`; inequality → 3.6 (from 3.2, 3.4, 3.5).

Overlap check: read EulerianPosetsAndCdIndex, MobiusFunctionsOfLattices, DelaunayTriangulations, UnimodularTriangulationsAndKnudsenMumfordWaterman, BernsteinKushnirenkoRootCounts, IntegerPolyhedraAndTotalUnimodularity, and RandomTessellations; shared objects: the predicate `IsEulerian` and Dehn–Sommerville for Eulerian posets, owner EulerianPosetsAndCdIndex (cited); the Euler relation for polytopes, owned by RandomTessellations 3.1 on main and by 2.1 here (R01); BernsteinKushnirenkoRootCounts has its own one-line predicate for nonempty polytopes in `Fin n → ℝ` and no faces, so no second owner of a result; nothing else shared.

Source independence: 8 passages compared with 3 sources (Hlineny2016, Gallier2008, Pak2009), none shared (the route of 2.5 is not Pak's, and that of 3.2 is not Gallier's); largest share ZieglerDiscGeoI, 12 of 24 citation sites; its text and table of contents could not be read, so contents were not compared with it.

Research link: 3.6 is McMullen's upper bound theorem (McMullen 1970), proved through line shellings (Bruggesser–Mani 1971); 2.2 supplies polytope face lattices to the Eulerian-poset theory (Stanley, Bayer–Billera, Bayer–Klapper) of EulerianPosetsAndCdIndex. Rests on the README's references and Gallier §7.4.

## Not verifiable

- ZieglerDiscGeoI (Lemma 2.23, Props 2.25, 2.26, 2.30, 2.32, Cor 2.27, Thms 2.36, 2.43, Cors 2.44, 2.45, Lemma 2.41, Cor 3.59, Thm 3.73, Def 3.77, Lemmas 3.89, 3.90): the host of the cited URL is in no licence class and the URL does not show an author's page; text requested.
- BruggesserMani1971 (Lemma 2, Proposition 2 and Corollary, Proposition 3): the journal's landing page is on a host in no licence class; text requested.
- McMullen1970 (pp. 181–183): publisher page refused (HTTP 403); text requested. The inequality of 3.6 and the formula of 3.5 were checked by computation only.
- The declaration names and commits quoted from outside Lean repositories in "Prior formalization" (PaperLib, kalai-three-pow-five, atlas-lean, proof_arena, the AFP entry): no copy was read.

## Source issues

- **Misprint** in Gallier2008 at §7.4, before Definition 7.6, printed page 130: the source says that for 3-polytopes `f_1 ≤ 6n − 3`; it should be `f_1 ≤ 3n − 6`; affects nothing.
- **Misprint** in Gallier2008 at the proof of Corollary 7.5(2), printed page 119: the source describes a point beyond `v` through facets "containing x", the outside point; it should be facets containing `v`; affects nothing.

## For the human reviewers

- Not tested: Ziegler's notes carry half the locators (12 of 24 citation sites) and are unpublished preliminary lecture notes on a university course wiki; neither wording nor arrangement was compared with them.
- Licence: the cited copies of Ziegler's notes (FU Berlin wiki) and of Bruggesser–Mani (`journals.msp.org`) are on hosts the sources service could not classify.
- Licence: the README (Scope, "Relation to PaperLib") says `faceRank` and the condition of `IsShelling` coincide in content with definitions of google-deepmind/formal-papers (Apache-2.0); that repository was not read, so the Lean was not compared with it.
- Scope: R01 turns on a rule of precedence; whether the Euler relation should instead move from RandomTessellations to this roadmap is a decision about a roadmap on main.
