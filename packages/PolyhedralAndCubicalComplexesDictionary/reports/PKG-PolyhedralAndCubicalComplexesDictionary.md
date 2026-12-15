# PKG-PolyhedralAndCubicalComplexesDictionary

Package of the accepted design (REV-DESIGN~3, accepted, 0 findings, notes N01–N02 and two
questions for the author). Deliverables: `packages/PolyhedralAndCubicalComplexesDictionary/README.md`,
`Suggested.lean`, `metadata.toml` (`topic = "math.GT"`), `sources.toml` (two entries updated),
`additions.json` (`{"additions": []}`: the plan has no `gaps` entry and the package found no
supplier statement missing). `design/plan.json` is unchanged.

## Headline theorems

| headline (README section) | status | Lean name or what is missing |
|---|---|---|
| Attaching 2-cells to any space along loops at x: the kernel of the induced map on π₁ at x is the normal closure of the classes of the loops (9.2) | stated | `ker_map_incl_twoCellAttachment` (surjectivity is Tau Ceti `TauCeti.TwoCellAttachment.surjective_map_incl`) |
| Length structure: the string pseudometric of an M_κ-polyhedral complex is an extended pseudometric, a length structure, coarser than the weak topology (2.2) | not statable | no M_κ-polyhedral complex (cells glued along face isometries) at the pins; for κ ≠ 0 no angle-metric sphere and no hyperboloid distance in every dimension (Mathlib's sphere is chordal; Mathlib `UpperHalfPlane` and Tau Ceti's disc `hyperbolicDist` are 2-dimensional) |
| Subdivision and topology: K′ a complex of simplices with the same space and pseudometric, K″ simplicial, weak topology Hausdorff with a CW structure (3.2, 3.3) | not statable | same carrier |
| Salvetti complexes: nonpositively curved, special, π₁ ≃* A_Γ (9.2, 9.3) | not statable | cube complexes, their vertex links and hyperplanes |
| Cubical metrics: d₁ = combinatorial distance on vertices; d₂ ≤ d₁ ≤ √n·d₂ (7.3) | not statable | cube complexes and their ℓ¹/ℓ² string pseudometrics |
| FW_(n+1) ⇒ FW_n (7.4) | not statable | CAT(0) cube complexes and their automorphism groups |

Why not define cube complexes in the file: a cube complex is the roadmap's own construction
(index type, cubes, a setoid with the open-face injectivity condition (a) and the canonical face
isometries (b) of 2.1), and every non-statable headline needs more on top of it (the quotient
space, string pseudometrics, vertex links as complexes of simplices, hyperplanes as components of
the midcube complex, automorphism groups, simple connectivity of the weak topology). That is the
"heavy definition" and "long ad hoc encoding" the brief keeps out of `Suggested.lean`; the same
call was made for piecewise Riemannian complexes in LengthSpacesAndPointedLimitsDictionary 4.3. The
module docstring names each headline and its missing carrier. No weakened stand-in is stated (in
particular no 2-skeleton-only version of the Salvetti headline).

## Corrections and review notes applied

- **REV-DESIGN~3 N01 (applied).** 9.3 has a new Check, the two-sheeted cover of the Klein-bottle
  square: oriented walls {a₀, ā₁}, {a₁, ā₀}, {b₀, b₁}, {b̄₀, b̄₁}; link at v₀ the 4-cycle
  a₀, b₀, ā₁, b̄₀; direct self-osculation at (v₀; a₀, ā₁); with HW08 Corollary 3.8 (p. 13; HW08
  line 543), the base is not HW-special, which a two-sided-only reading would contradict. HW08's
  Lemma 3.7 proof (lines 532–536) argues with oriented walls, as the README does. HW08's locator in
  `sources.toml` now lists Corollary 3.8.
- **REV-DESIGN~3 N02 (applied).** The Commutators item of the Conventions, the two long lines of
  5.1 and the Dependencies of Layer 6 are rewrapped (also two long lines of 9.2's needs and of the
  Tau Ceti contract). No line now exceeds 104 characters.
- **Question 1 (universe).** Decided: a new Conventions item, "Universes": complexes are indexed
  by types of any universe; where a property of a group G quantifies over cube complexes (FW_n in
  7.4, special groups in 9.4) they are those indexed by types of the universe of G. 7.4 and 9.4 say
  so in their definitions. Witness in the Conventions: S_Γ for Γ on V is indexed by finite subsets
  of V, so it lies in the universe of V and of A_Γ. No claim of universe independence is made (it
  would need convex hulls in CAT(0) cube complexes, outside this roadmap).
- **Question 2 (strict = cubical).** LR24 §2.1.2, p. 13 (LR24 lines 569–582) defines a cubical
  complex as a complex of cubes in which every cube embeds and two cells are disjoint or meet in a
  cell; this is strictness of 2.1 (a cell of K inside the image of an embedded cube is the image of
  one of its faces, since open cells partition K). 4.1 now cites LR24 for "cubical complex" and
  keeps Leary's use of the term, whose definition Leary takes from Bridson–Haefliger, Example
  I.7.40 (3) (Lea13 lines 1027–1028 and 1327–1328), which is not held (uncertified). LR24 is now
  cited for 4.1 in `sources.toml`.
- **Generality of 9.2 (correction).** The design stated the two-cell theorem only for a wedge of
  circles. Hatcher's Proposition 1.26 (a) (Hat02 lines 2255–2268, printed p. 50) holds for any
  path-connected X, so the design narrowed the statement below its source. 9.2 now states it for
  every space X and loops at x (kernel = normal closure of the classes, `Subgroup.normalClosure`),
  with the wedge-of-circles presentation (Corollary 1.28, p. 52) as its consequence and Tau Ceti's
  presentation-complex argument kept as a second route for that case. Path-connectedness is not
  needed: Hatcher uses it only to join loops at other points to x (here all loops are at x), and
  a path from x in the attachment stays in the attachment of the path component of x (on a stretch
  avoiding the centres, the radial push of the punctured cells gives a path in X that near a
  centre runs on an attaching loop). The summary's Salvetti bullet names this fact; Scope's owned
  item says "the kernel of the map … induced by attaching 2-cells to a space along loops at a
  point". Four Checks were added (projective plane, wedge of two circles separating normal closure
  from generated subgroup, no loops, the two-point discrete space).
- **Guide to the layers** now opens "Of the layers below".

## What the README could not support

Nothing of the design was dropped except the duplication removal below. All statements of the
metric theory remain remarks attributed through LR24 and Lea13, as in the design (Bridson–Haefliger
uncertified).

## Notions moved down from later roadmaps

None. The suppliers are LengthSpacesAndPointedLimitsDictionary (§§2.1, 3.1, 4.1, 4.2; ORDER line
476, directly before this roadmap at line 477) and SpecialFunctionsRankOneSymmetricSpaces §2.1 (on
main).

## Duplication sweep and removals

Searched the pinned Mathlib and Tau Ceti by object (cube complex, cubical complex, Salvetti,
right-angled Artin, clique complex, flag complex, immersion of graphs, coverings, midcube,
property FW, polyhedral complex, two-cell attachments and their fundamental groups) and the roadmaps
on main and at the heads of the open roadmap pull requests with `roadmaps grep` (cube complex,
right-angled Artin, Salvetti, clique complex, flag complex, special cube, property FW, Proposition
1.26, two-cell attachment, normal closure of attaching loops).

- **Removed (6.1 API).** "An immersion maps paths without backtracking to paths without
  backtracking." Tau Ceti has it for morphisms injective on the darts issuing from each vertex
  (the immersion condition): `TauCeti.SerreGraph.Hom.isReduced_mapPath` and
  `TauCeti.SerreGraph.Hom.isReduced_mapPath_iff` (`TauCeti/Combinatorics/Graph/Serre/Path/Basic.lean`),
  and for cyclically reduced closed paths `TauCeti.SerreGraph.Hom.isCyclicallyReduced_mapPath_iff`
  (`TauCeti/Combinatorics/Graph/Serre/CyclicallyReduced.lean`). Cited in Scope ("Stated elsewhere
  and used here") and in the Tau Ceti contract.
- **Compared, added to Scope.** Tau Ceti `SimpleGraph.Hom.IsCovering`
  (`TauCeti/Combinatorics/SimpleGraph/Covering.lean`): coverings of simple graphs, required
  surjective; the coverings of 6.1 are maps of Serre graphs (loops, multiple edges) and need not be
  surjective (a component inclusion is one). Different objects, no removal.
- **Kept, owned here.** Hatcher 1.26 (a) in general form: Tau Ceti has only surjectivity
  (`TauCeti.TwoCellAttachment.surjective_map_incl`) and the presentation complex along its own
  `Quotient.out` loops (`TauCeti.PresentationComplex.fundamentalGroupMulEquiv`); FreeGroupsAndLimitGroups
  §6.0c (main) proves a purely combinatorial face presentation and says it needs "no topological
  fundamental-group comparison"; ClassifyingSpaces and AlgebraicTopology use the pinned
  presentation complex only. No other owner.
- Other hits are different objects, as in the design review: Khovanov cubes of resolutions
  (`TauCeti/KnotTheory/Khovanov/*`, EquivariantKhovanovHomology), the Salvetti model of a
  reflection arrangement (ReductiveGroups Layer 11), flag complexes of generalized maps
  (SurfaceTopology, never a supplier), GeometricTopology 7.4 (consequences of Agol's theorems, cube
  complexes out of scope), CoarseGeometryOfGroupsDictionary (says this roadmap owns cube
  complexes), ClassifyingSpaces (mentions a RAAG from a cube complex as a future consumer).

Ownership against the open pull requests was checked with `roadmaps grep`/`roadmaps show` over the
heads in the tool's index (313 open roadmap pull requests at the last run); `overlaps.md` lists no
pull request that changes this roadmap, drops an id it cites, or defines one only a revision has.

## Elaboration

`lake env lean packages/PolyhedralAndCubicalComplexesDictionary/Suggested.lean`, run from the
content checkout (pins: Mathlib 9a422c5, Tau Ceti f98bd9c, equal to the design's baseline), about
1 s on existing object files: exactly **1** `sorry` warning,

    Suggested.lean:64:8: warning: declaration uses `sorry`

and no other message. Header: `module`, `public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup`,
`public import TauCeti.AlgebraicTopology.FundamentalGroup.TwoCellAttachment`. `#min_imports` on a
scratch copy reports the imports minimal (the Mathlib line is re-exported by the Tau Ceti module and
kept as the module the statement's `FundamentalGroup.map` comes from).

`#check @` comparison (scratch copy, `pp.universes`): `ker_map_incl_twoCellAttachment.{u_1, u_2} :
∀ {X : Type u_1} [TopologicalSpace X] {x : X} {ι : Type u_2} (γ : ι → Path x x),
(FundamentalGroup.map (TauCeti.TwoCellAttachment.incl γ) x).ker = Subgroup.normalClosure
(Set.range fun i => FundamentalGroup.fromPath (Path.Homotopic.Quotient.mk (γ i)))`. Every binder
the README states is in the signature; no section `variable` is used; nothing changed after the
check. The README's generality (any X, any ι, loops at one point) equals the Lean signature's.

Full gate on a scratch copy of the three files: every check 0 (readme-ids-missing, latex, tex,
statement-hygiene, imports, metadata, layer-ids, depcheck, …) except `git=1` ("not a git
repository"), an artefact of the scratch copy.

Library names: a scratch script looked up the last component of every backticked name of the
README (104 names) as a declaration in the pinned Mathlib and Tau Ceti; the only names not found
are `Rescaled` (LengthSpacesAndPointedLimitsDictionary 2.1), `inter_face` (a field of
`TauCeti.FinitePolyhedralComplex`) and `ker_map_incl_twoCellAttachment` (this file). The names new
in this package were opened at the pin: `FundamentalGroup.map`, `FundamentalGroup.fromPath`
(Mathlib `AlgebraicTopology/FundamentalGroupoid/FundamentalGroup.lean`), `TauCeti.TwoCellAttachment.incl`,
`TauCeti.TwoCellAttachment.inclHomeomorphOfIsEmpty`, the three Serre-graph lemmas above,
`SimpleGraph.Hom.IsCovering`.

## Dependency check

    depcheck: 29 roadmaps, 119 edges, 0 problem(s)

No UPWARD, CYCLE or moved line. `roadmaps resolve` on the README: no cross-roadmap citation and no
Lean name found nowhere.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 (two-cell kernel) | Tau Ceti `TauCeti.TwoCellAttachment.surjective_map_incl`, `map_incl_fromPath` | yes (pin) | yes: surjectivity for every X; each γ i maps to 1 | library, not a roadmap |
| 6.1 / Scope | Tau Ceti `TauCeti.SerreGraph.Hom.isReduced_mapPath_iff`, `isCyclicallyReduced_mapPath_iff` | yes (pin) | yes, with hypothesis "injective on darts with a common source" | library |
| 1.1 (unchanged) | LengthSpacesAndPointedLimitsDictionary 2.1, 3.1; SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes (open new roadmap; main) | yes (checked by REV-DESIGN~3) | resolver finds both |

## Adversarial pass (statements written or changed, plus recomputed carried-over witnesses)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 9.2 kernel = normal closure (`ker_map_incl_twoCellAttachment`) | ι empty | attachment ≅ X (`inclHomeomorphOfIsEmpty`): ker = ⊥; normalClosure ∅ = ⊥ | holds | Check added |
| same | X = circle, γ = loop once around | Y a disc: π₁ = 1, ker = ℤ; normal closure of 1 in ℤ = ℤ | holds | none |
| same | X = circle, γ = loop twice around | Y = ℝP²: ker = 2ℤ, π₁(Y) = ℤ/2; normal closure of 2 = 2ℤ | holds | Check added |
| same, wrong variant "subgroup generated" | X = wedge of circles a, b; γ = a | ker = ⟨⟨a⟩⟩ ∋ b a b⁻¹; ⟨a⟩ = {aᵏ} ∌ b a b⁻¹ (reduced word of length 3); π₁(Y) = ℤ⟨b⟩ | normal closure needed | Check added |
| same, path-connectedness | X = {x, y} discrete, γ = constant loop at x | Y = S² ⊔ {y}; π₁(X, x) = 1 = π₁(Y, x); ker = 1 = normalClosure {1} | holds without path-connectedness | statement for any X |
| same | X = point, ι = ℕ, γ i = refl | Y a wedge of 2-spheres; both sides trivial | holds | none |
| same, orientation of loops | γ i replaced by its reverse | class inverted; normal closure unchanged | convention-free | none |
| 9.2 wedge form | S = {a}, γ = a twice | ⟨a ∣ a²⟩ = ℤ/2 = π₁(ℝP²) | holds | none |
| 9.2 wedge form, Salvetti square | S = {s, t}, γ = s·t·s̄·t̄ | class t⁻¹s⁻¹ts (`mul_def` reverses); ⟨s, t ∣ t⁻¹s⁻¹ts⟩ ≅ ℤ² since t⁻¹s⁻¹ts = 1 ⇔ st = ts | holds | none |
| Conventions, commutator witness | (ts)⁻¹·(ts t⁻¹s⁻¹)·(ts) | = s⁻¹t⁻¹ t s t⁻¹ s⁻¹ t s = t⁻¹s⁻¹ts = ⁅t⁻¹, s⁻¹⁆ | holds | rewrapped only |
| Conventions, universes | Γ on V : Type u; ℤ on the line; trivial group; Klein bottle group | S_Γ indexed by `Finset V : Type u`; line indexed by ℤ ⊔ ℤ in the universe of ℤ; a point (PUnit) in every universe; index-2 ℤ² via its torus | every Check of 7.4, 9.4 lies in the universe of its group | new item |
| 4.1 strict = LR24 cubical | one-square torus; two squares on two consecutive edges; `∂[0,1]³` | corners identified: not embedded, not strict; meet in two edges (not a cell): not strict; strict | both definitions agree on each | citation added |
| 9.3 Check, two-sheeted cover | link at v₀ from corners of the squares a₀b₁a₁b₀⁻¹ and a₁b₀a₀b₁⁻¹ | corners {a₀,b₀}, {ā₁,b̄₀}, {ā₁,b₀}, {a₀,b̄₀}: 4-cycle a₀–b₀–ā₁–b̄₀; parallelisms a₀∥ā₁, a₁∥ā₀, b₀∥b₁ | direct self-osculation at (v₀; a₀, ā₁); links map isomorphically (a₀↦a, ā₁↦ā, b₀↦b, b̄₀↦b̄), so a covering | Check added |
| 9.3, base under a two-sided-only reading | Klein-bottle square, link a–b–ā–b̄ | H_a one-sided (exempt), H_b indirect only, both embedded, every a-germ adjacent to every b-germ | would be HW-special, contradicting HW08 Cor 3.8 with the cover | Check text |
| 6.1 removal | Tau Ceti hypothesis vs immersion | `∀ e e', src e = src e' → mapE e = mapE e' → e = e'` = injectivity on darts at each vertex | same condition | bullet deleted, cited |
| Scope, `SimpleGraph.Hom.IsCovering` vs 6.1 covering | rose with one petal into the disjoint union of two roses | bijective on darts at each vertex (6.1 covering), not surjective | the notions differ | compared, not consumed |
| 4.2 counts (carried over) | I(2, 1) | q = 0, 1, 2: 1·1·16 = 16, 2·3·4 = 24, 1·9·1 = 9; χ = 1 | holds | none |
| 7.3 (carried over) | n = 0, 1, 2 | two 0-cubes: ∞ ≤ √0·∞ = 0 false (hence n ≥ 1); on an edge ℓ¹ = ℓ²; square diagonal √2 ≤ 2 ≤ √2·√2 | holds with n ≥ 1 | none |
| 3.2 Check (carried over) | subdivided triangle | 7 vertices, 6 + 6 = 12 edges, 6 triangles, χ = 1 | holds | none |
| 2.2 ray (carried over) | m = 0, n = 1; general | 1 = 2 − 1; Σ_{k=m}^{n−1} 2^(−k) = 2^(1−m) − 2^(1−n) | holds | none |
| 9.4 Klein bottle group (carried over) | ⟨a, b ∣ a b a b⁻¹⟩ | b a b⁻¹ = a⁻¹ ⇒ b² a b⁻² = a; normal form aᵐbⁿ; ⟨a, b²⟩ ≅ ℤ² of index 2 | holds | none |
| 1.1 witnesses (carried over) | e₁, e₂ in M_1¹, M_4¹; (0,1) at (1,0) ∈ ℍ¹ | π/2 and π/2 · 4^(−1/2) = π/4; [v, v] = 0 − 1 = −1 | holds | none |

## Sources

No new source was fetched; `needs-references.toml` was not written (nothing missing).
`sources.toml`: LR24 `cited_for` gains 4.1; HW08 `locator` gains Corollary 3.8 (p. 13; running
head of HW08 page 13 read at line 515). Locators used by the changes, read in the worker's
extractions: Hat02 lines 2255–2300 (Proposition 1.26 and its proof, printed p. 50), 2353
(Corollary 1.28, printed p. 52); HW08 lines 516–544 (Lemma 3.7, Corollary 3.8, p. 13); LR24 lines
569–582 (§2.1.2, p. 13); Lea13 lines 1025–1038 (Appendix A, p. 23) and 1326–1331 (Appendix C,
p. 29).

## Suspicious text

None found in the inputs read.
