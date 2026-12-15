# FIX-PKG-PolyhedralAndCubicalComplexesDictionary~2: repair report

Review settled: `REV-PKG-PolyhedralAndCubicalComplexesDictionary` (findings F01, F02; small
corrections C01, C02; one question for the author). The review's adversarial table calls the two
findings R01 and R02; they are F01 and F02 below.

## F01 (P2) — applied

6.3: "a cube C_μ of Y of the same dimension, g : C_λ → C_μ" → "a cube C_μ of Y, a face G of C_μ
of the dimension of C_λ, g : C_λ → G"; link map and its well-definedness restated through G. 5.2:
corner simplices glued by canonical isometries between faces, as in 5.1. New 5.2 Check.

Verification. By 2.1 the cells of a complex are the images of faces of the C_λ, and a subcomplex is
indexed by faces, so the whole-cube reading excluded the inclusion of the boundary 4-cycle into the
square indexed by itself (no 1-dimensional C_μ), refuting the 6.3 Check, and made the notion depend
on the index family. HW08, Definition 2.1, p. 4, asks for an isometry onto a cube of the CW complex
Y, whose cubes are all its closed cells: the face reading. In 5.2 the old text glued a face of a
corner simplex to "the corner of the face of C_λ", which has no simplex of its own when the face is
not a model cube; for the one-square torus indexed by its square this left four disjoint link
edges, against the 5.2 Check (a 4-cycle).

Pattern sweep: every gluing or map through model cells (`C_μ`, "canonical isometry h", "onto a
cube"): 5.1 and 8.1 already glue faces by canonical isometries G → G′; 2.1's strictness clause
(p(C_λ) ∩ p(C_μ) a face of each) is equivalent to the all-cells form for regular complexes, faces of
one cell meeting in a face; 4.1's products, 7.4's automorphisms and 9.3's covering of the
Klein-bottle square are unaffected. The 6.3 API (continuity, composites, coverings are local
isometries) and its three Checks, and the five 5.2 Checks, were recomputed under the new reading
(table below).

## F02 (P2) — applied

The kernel theorem for two-cell attachments and the wedge-of-circles presentation move to a supplier
addition, AlgebraicTopology §1.7 "Attaching 2-cells along loops" (`additions/two-cell-attachments.md`,
recorded in `additions.json`). 9.2 cites it; Scope, contracts, Summary, Dependencies follow.
`ker_map_incl_twoCellAttachment` leaves `Suggested.lean`, whose docstring now says why nothing is
stated.

Verification. The statement concerns an arbitrary space and arbitrary based loops (Hatcher,
Proposition 1.26 (a), p. 50, read at Hat02 line 2266; Corollary 1.28, p. 52, line 2353): nothing in
it is special to cube complexes, and AlgebraicTopology Layer 1 on main is van Kampen's theorem with
its group-presentation corollaries (§1.4 "Derive … group-presentation corollaries", §1.5 the wedge
of circles). No roadmap on main or at an open head states it (searched `TwoCellAttachment`,
"two-cell attachment", "Proposition 1.26"; FreeGroupsAndLimitGroups §2.2 cites Proposition 1.26 only
for a combinatorial face presentation of polygonal complexes, not the topological kernel); the
pinned Tau Ceti has surjectivity (`TauCeti.TwoCellAttachment.surjective_map_incl`) and
`TauCeti.subsingleton_homotopyGroup_cellAttachment` (π_n killed, Hausdorff X), no kernel statement.
AlgebraicTopology is on main and not completed; its Layer 1 is unchanged at the heads of the three
open pull requests that touch it, and its last unit is §1.6, so §1.7 is the next free id (the only
"1.7" tokens in it are "Theorems 1.7 and 1.8" of a source). Its `Suggested.lean` carries no Layer 1
signature, so the unit has no `.lean` file.

The unit, in AlgebraicTopology's style: needs §1.3, §1.4 (Hatcher's two-open cover A, B) and §1.5;
the kernel statement for any X, with Hatcher's route and the reduction to the path component of x
(kept from 9.2); the wedge presentation with its second route through `TauCeti.classifyingSpace`;
two new Checks (commutator loop: normal closure versus cyclic subgroup; a point plus a disjoint
circle). The locators are those this README gives, in the supplier's form ("Hatcher, …, p.50").
9.2 keeps its four two-cell Checks, now marked as Checks of the cited statement, and keeps the
Hatcher locators at the citation.

## C01 (small correction) — applied

9.2: "HW08, Definition 2.12, pp. 7–8" → "HW08, §2.3, p. 8, where it is ART(Γ)" for the complex
(HW08 line 317, printed p. 8); Definition 2.12 stays in 9.1 for the group. `sources.toml` HW08
locator gains "§2.3 (p. 8, the cube complex ART(Γ) of a graph)".

## C02 (small correction) — applied

4.1 "Low dimensions": the correspondences with Serre graphs and four-sided polygonal complexes now
hold "up to the choice of the index family" (one edge indexed by itself, or by itself and its two
end points), a graph giving the complex indexed by its vertices and edges.

## Question for the author (not a finding)

Immersions and coverings of Serre graphs (6.1): FreeGroupsAndLimitGroups on main (Layer 2, §§2.1–2.11)
defines neither (no "immersion" or "locally injective" in its README), so nothing is duplicated; no
edit made. Whether to offer them to that layer as a supplier addition is left to the maintainers.

## Adversarial pass (changed and added statements)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 5.2 Link(x), face gluing | one-square torus indexed by its square; two squares on one edge; two squares on two consecutive edges; `∂[0,1]³`; rose with n petals; isolated vertex; `[0,1]³` | corners (0,0): a–b, (1,0): ā–b, (1,1): ā–b̄, (0,1): a–b̄, a 4-cycle of length 4·π/2 = 2π; path of 2 edges through the common germ (old reading: 2 disjoint edges); bigon of length π; 3 vertices 3 edges, empty triangle; 2n points (flip excluded by (a)); empty; one octant triangle | holds | definition repaired, Check added |
| 6.3 combinatorial map | ∂square → square indexed by itself; square tiling → one-square torus; segment → one-petal rose; point → interior point of an edge; square folded onto an edge | each edge onto an edge face, germs 2 ↦ 2 injective, image not full (link edge in Y, none in X); links 4-cycles ↦ 4-cycles bijectively; f(0) = f(1) = v, combinatorial; no 0-dimensional face contains an interior point: not combinatorial; dimension 2 ≠ 1: not combinatorial | holds | definition repaired |
| 6.3 well-definedness | two choices g : C_λ → G ⊆ C_μ, g′ : C_λ → G′ ⊆ C_μ′ | p_Y ∘ (g′ ∘ g⁻¹) = p_Y on G, so g′ ∘ g⁻¹ is the unique canonical isometry of 2.1 | holds | restated |
| 6.3 composites | g₁ : C_λ → G ⊆ C_μ, g₂ : C_μ → G₂ ⊆ C_ν | g₂ restricted to G is an isometry onto a face of G₂, a face of C_ν, of dimension dim C_λ | holds | none |
| 4.1 low dimensions (C02) | one edge indexed by itself / by itself and its ends; empty complex; one vertex | same graph (2 vertices, 2 darts); empty graph; one vertex, no dart | holds up to index family | wording |
| §1.7 kernel (addition) | ι empty; X = S¹, γ twice around; X = S¹, γ once around; wedge a, b, γ = a; X = point, constant loops; discrete {x, y}; point ⊔ circle | ker ⊥ = normalClosure ∅; 2ℤ, π₁ = ℤ/2; ℤ = normalClosure {1}, π₁(D²) = 1; ⟨⟨a⟩⟩ ∋ b a b⁻¹ ∉ ⟨a⟩, quotient ℤ; trivial = trivial; both 1; both 1, circle's ℤ in another component | holds | moved here as addition |
| §1.7 wedge presentation | S = ∅; S = {s}, γ once around; S = {a, b}, γ = a·b·a⁻¹·b⁻¹ | trivial; ⟨s ∣ s⟩ = 1 = π₁(D²); class b⁻¹a⁻¹ba = ⁅b⁻¹, a⁻¹⁆ by `mul_def`, normal closure [F, F], quotient ℤ² | holds | none |
| §1.7 Check, cyclic subgroup not normal | w = b⁻¹a⁻¹ba | a w a⁻¹ = a b⁻¹ a⁻¹ b (reduced, length 4); length-4 elements of ⟨w⟩ are w and w⁻¹ = a⁻¹b⁻¹ab, neither equal | holds | Check added |
| §1.7 route, arbitrary X | path from x in Y; T = times in the attachment to the path component X₀ | centres closed in Y (Tau Ceti `isClosed_centres`); near a non-centre time the radial push gives a path in X, so T is open and closed, 0 ∈ T, T = [0, 1] | holds | none |
| 9.2 π₁(S_Γ) via §1.7 | one edge {s, t}; n isolated vertices; empty graph | class t⁻¹s⁻¹ts, normal closure of ⁅s,t⁆, ℤ²; free of rank n; trivial | holds | citation |

## Checks run

- **Elaboration.** `lake env lean packages/PolyhedralAndCubicalComplexesDictionary/Suggested.lean`
  from the content checkout: exit 0, no messages. The file has no declarations and no
  `set_option`; its header imports `Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup`
  and `Mathlib.Topology.MetricSpace.Pseudo.Defs` (both present at the pin), the library areas of
  the fundamental group of 9.3 and of the string pseudometrics of 2.2 and 7.3.
- **`#check` of every declaration.** The file declares nothing, so there is nothing to compare;
  the deleted `ker_map_incl_twoCellAttachment` is cited by no roadmap on main, at no open head and
  in no board package (`roadmaps grep --fixed`: no match).
- **Dependency check** (`gate --depcheck … --movable`):

      depcheck: 29 roadmaps, 119 edges, 0 problem(s)

  No UPWARD, CYCLE or `moved:` line. AlgebraicTopology is on main, so the new citation is no edge
  of the merge order.
- **Supplier addition check.** The worker's `additions.package_problems` run locally on the package
  against the content checkout's `TauCetiRoadmap/`: `0 problems` (unit applies at the end of
  AlgebraicTopology Layer 1 as §1.7, and the README cites `AlgebraicTopology §1.7`).
- **Citations.** `roadmaps resolve` on the README: no cross-roadmap citation or Lean name found
  nowhere.
- **Gate failures listed in the brief:** none were listed. The worker's check then reported
  `no-imports=1: no import line`: the two `public import` lines above were added to the header of
  `Suggested.lean`, nothing else changed in it. The package gate, run on a scratch copy of the
  folder, reports `imports=0 no-imports=0 … OK` (every counter 0).

## Cross-roadmap citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.2 | AlgebraicTopology §1.7 | added by this package (`additions/two-cell-attachments.md`) | yes: the kernel for any space and based loops, and the wedge presentation | supplier on main, Layer 1, id checked free |
| Scope, contracts | AlgebraicTopology §1.7 | as above | yes | — |
| §1.7 (addition) | AlgebraicTopology §1.3, §1.4, §1.5 | yes, on main | yes: based presentation of a cover (generation), two-open based van Kampen, wedge-of-circles free-group equivalence | same layer, earlier units |

## Ownership and sources

- Ownership against open work: checked against main, the board packages and the 31 open roadmap
  pull requests listed in the brief (through `roadmaps grep`/`show`/`overlaps`); no other owner of
  the two-cell kernel, so the owner is AlgebraicTopology Layer 1 on main.
- Sources: Hat02 (Proposition 1.26 (a), p. 50; Corollary 1.28, p. 52) and HW08 (§2.3, p. 8) read in
  the worker's cache; no new source and no `needs-references.toml` entry.

## For the maintainer

- AlgebraicTopology gains §1.7 at the end of Layer 1 (no line of it changes). If another package or
  pull request adds a §1.7 there first, the second to merge renumbers its addition and its
  citations (here 9.2, Scope and the AlgebraicTopology contract).
- `Suggested.lean` now states nothing: every headline needs polyhedral or cube complexes, which
  neither library has; the docstring names each and the missing carrier. It keeps two Mathlib
  imports, since the worker's check refuses a file with no import line.
- `additions.json` changed from empty to one record; `design/plan.json` `gaps` stays `[]`.
