# FIX-DESIGN-PolyhedralAndCubicalComplexesDictionary~2

Repair of the review REV-DESIGN-PolyhedralAndCubicalComplexesDictionary (design at 204585e): three
findings (F01–F03, P2), eight small corrections (C01–C08) and three format notes (N01–N03). All
three findings were verified and applied; every small correction was applied; N01 and N02 were
applied, N03 applied differently. Files changed: `packages/PolyhedralAndCubicalComplexesDictionary/design/README.md`,
`packages/PolyhedralAndCubicalComplexesDictionary/design/plan.json`,
`packages/PolyhedralAndCubicalComplexesDictionary/sources.toml`.

## F01 (P2) — applied

Verified at the Tau Ceti pin: `TauCeti.PresentationComplex.attachingLoop w` is `Quotient.out` of the
class of `w` (`TauCeti/AlgebraicTopology/ClassifyingSpace/PresentationComplex.lean`), so nothing
about the loop itself, and no homeomorphism of the square of S_Γ onto its cell, can be proved. The
proof of `fundamentalGroupMulEquiv` uses the loops only through
`circleFundamentalGroupMulEquiv_attachingLoop` (their classes).

Old → new (9.2): "2-skeleton homeomorphic to `TauCeti.PresentationComplex`" → "homeomorphic to
`TauCeti.TwoCellAttachment` along the counterclockwise boundary loops", plus a new API statement:
for any loops γ_i with classes w_i, π₁ of the attachment is the group presented by the w_i (Hat02,
Proposition 1.26 (a), p. 50; Corollary 1.28, p. 52), by the pinned proof's argument.

Beyond the suggested repair: Mathlib multiplies fundamental-group classes in the reverse order of
concatenation (`FundamentalGroup.mul_def`: `p * q = .of (q.asHom.trans p.asHom)`), so the class of
the boundary loop s·t·s̄·t̄ is t⁻¹s⁻¹ts = ⁅t⁻¹, s⁻¹⁆, not ⁅s, t⁆; it is the conjugate of ⁅s, t⁆⁻¹ by
(ts)⁻¹, so the normal closures agree. A route asking for "loops whose classes are the relators ⁅s, t⁆"
would fail on that point; the general statement is therefore phrased with arbitrary classes w_i
and the application names the class. Witness added to Conventions (Commutators) and to the
one-edge Check of 9.2. Needs line, Dependencies, scope ("owns" and "used from Tau Ceti") and
`### From Tau Ceti` updated; plan.json 9.2 prerequisites, API (new
`TauCeti.TwoCellAttachment.wedgeCircleFundamentalGroupMulEquiv` proposal), locator and the
`one_edge` test updated.

Ownership: no roadmap on main, on the board or at the open heads states π₁ of a two-cell attachment
along arbitrary representatives (searched `TwoCellAttachment`, `presentation complex`, Hatcher 1.26;
AlgebraicTopology §1.4 only says "derive … group-presentation corollaries", which does not state it;
ClassifyingSpaces consumes `TauCeti.PresentationComplex` as pinned). This job may edit only the
three package files listed in its brief, so no supplier addition could be written; the statement is
stated here as an API statement of 9.2, as the review suggests, and listed as owned in
`## Scope and ownership`. A maintainer who prefers it in AlgebraicTopology Layer 1 can move it as
an addition there later; nothing cites it outside this roadmap.

## F02 (P2) — applied

Verified: Lea13 Appendix A (Lea13 lines 1025–1042, p. 23) fixes unit cubes and all-right simplices,
takes simplicial and cubical complexes from Bridson–Haefliger I.7.40 (2)–(3), and defines the
pseudometric on connected complexes; Theorem A.6 (Lea13 line 1088, p. 24) is stated there. The ray
with edges 2^(−n) refutes the old wording.

Old → new (2.2): "for complexes of cubes or simplices with infinitely many shapes" → "for a
connected strict cube complex, or a connected strict complex of all-right spherical simplices
(Leary's cubical and simplicial complexes), of any dimension, d_K is a metric (Lea13, Appendix A,
p. 23), and"; Bridson's clause gains "connected"; the ray is a new Check.

Pattern: 7.2's completeness remark now says why Theorem A.6 applies (a CAT(0) cube complex is a
connected cubical complex, Theorem C.4, p. 31); "Not treated here" restates Bridson's theorem for
connected complexes and Leary's criterion for cubical and all-right simplicial complexes. plan.json
2.2 gains the test `ray_halving_edges`; sources.toml Lea13 locator now names Appendix A (p. 23).

## F03 (P2) — applied

Verified: 2.2 takes values in `ℝ≥0∞`, where `0 * ⊤ = 0`; two 0-cubes give d₁ = d₂ = ∞ and √0·∞ = 0.
With the convention of 2.1 (empty complex of dimension 0), X = ∅, Y = `[0,1]` gives 0 ≠ 0 + 1.

Old → new: Summary and 7.3 "in dimension at most n, d₂ ≤ d₁ ≤ √n·d₂" → "… at most n, for n ≥ 1 …"
(7.3 also records the n = 0 counterexample in its proof sketch); 4.1 "of dimension dim X + dim Y" →
"… when X and Y are nonempty". plan.json 7.3 statement and API, and 4.1 `prod`, updated.

Pattern: the only use of the product dimension, 7.4 (X × `[0,1]^(n−m)` with X CAT(0), hence
nonempty, and `[0,1]^0` a point), is unaffected; no other statement uses √n.

## C01 (small correction) — applied

Verified: ClassifyingSpaces' downstream list (`TauCetiRoadmap/ClassifyingSpaces/README.md`) names
"a right-angled Artin group from a cube complex" as a geometric `K(G, 1)` that is not one of its
pinned models, consuming its Layer 2. Old → new: "ClassifyingSpaces, which builds classifying spaces
of right-angled Artin groups …" → "A roadmap computing the homology of right-angled Artin groups
from S_Γ … would cite 9.1 and 9.2 here and ClassifyingSpaces Layer 2." plan.json `consumers` updated.

## C02 (small correction) — applied

Verified: `TauCeti.ArtinGroup M = PresentedGroup (artinRelationsSet M)`; with Mathlib's
`CoxeterSystem.braidWord`, entry 2 gives s t (t s)⁻¹ = ⁅s, t⁆, entries 0 and 1 give 1. New API
bullet *Artin–Tits groups* in 9.1 (A_Γ ≅ `TauCeti.ArtinGroup` of the matrix with 1, 2, 0), Needs
and Dependencies of 9.1, "Compared, not consumed" and `### From Tau Ceti` / `### From Mathlib`
(`CoxeterMatrix`) updated; plan.json 9.1 gains the API proposal `equivArtinGroup`.

## C03 (small correction) — applied

Verified: Mathlib `Prefunctor.IsCovering` (bijective on stars and costars); Tau Ceti has the dart
quiver `TauCeti.SerreGraph.toQuiver` and `TauCeti.SerreGraph.Hom.toPrefunctor`
(`Combinatorics/Graph/Serre/Basic.lean`). New API bullet *Coverings of quivers* in 6.1, with Needs,
Dependencies, "Compared, not consumed" and the contracts; plan.json 6.1 prerequisites and API. No
pinned notion of immersion of Serre graphs exists, so that definition stays this roadmap's.

## C04 (small correction) — applied

Old → new (5.1): "for each pair (λ, F) with F a face of C_λ" → "F a proper face of C_λ"; the
gluing clause now has G ⊋ F and G′ ⊋ F′ (Lk(F, F) is empty); the API bullet on Lk(C, C) says the
link of an isolated vertex is the empty complex. plan.json 5.1 statement and API updated.

## C05 (small correction) — applied

Verified: HW08 Definition 3.1 (HW08 line 367, p. 9) uses the open cubical neighbourhood; Mun25 §2.2
(Mun25 lines 330–335, p. 8) the immersion H × [−1,1] → X, an embedding for CAT(0) X by Mun25
Theorem 2.1 (line 338, p. 8). 8.1 now says the carrier is the image of Munro's immersion and the
closure of Haglund–Wise's N(H); the torus Check of 8.1 shows the immersion is not an embedding
there. plan.json 8.1 statement, locator and `torus` test; Mun25 locator gains Theorem 2.1.

## C06 (small correction) — applied

Old → new (4.1, *Low dimensions*): "The 1-dimensional cube complexes are the Serre graphs" / "The
2-dimensional cube complexes are the … `TauCeti.PolygonalComplex`es" → "of dimension at most 1
correspond to …" / "of dimension at most 2 correspond to …", plus one sentence on the eight choices
of starting corner and direction per face (Tau Ceti faces carry `side f : Fin (sides f) → E`).
plan.json 4.1 API updated.

## C07 (small correction) — applied

The definitional comparison moved into the definition paragraph of 9.3 as one sentence; the API
bullet is replaced by a statement with content: X is A-, HW- or C-special exactly when its
2-skeleton is (HW08, Remark 3.4, p. 11; HW08 line 454), special not being read in X². New Check:
the 3-torus is special while its 2-skeleton is A-special and not special (link K(2,2,2) has the
empty triangle s⁺t⁺u⁺). plan.json 9.3 API, locator and test `three_torus_skeleton`.

## C08 (small correction) — applied

Verified: no roadmap on main, on the board or at the open heads owns Bridson's theorem, the link
condition or Sageev's construction (`roadmaps grep` for Sageev, link condition, Cartan–Hadamard);
CATZeroSpaces' scope excludes CAT(κ) for κ ≠ 0 and has no polyhedral complexes or Cartan–Hadamard.
Summary, Downstream consumers and "Not treated here" now say the metric theory lies outside this
roadmap, is owned by no roadmap, and name what CATZeroSpaces does not treat.

## N01 (format note) — applied

4.1: "(Lea13, introduction, …)" → "(Lea13, Appendix C, p. 29, … ; Leary takes both definitions from
Bridson–Haefliger, Example I.7.40, as Appendix A, p. 23, and Appendix C say)" (Lea13 lines 1027–1028
and 1326–1328). plan.json 4.1 locator, sources.toml Lea13 and bridson-haefliger locators (Example
I.7.40, cited_for gains 4.1) updated.

## N02 (format note) — applied

LR24 Lemma 2.2 (the link condition, LR24 lines 651–656, p. 14) moved from the definition of 7.2 to
the cited remark of 7.1; plan.json 7.1/7.2 locators, the consumers table row of LR24 (7.1, 7.2) and
LR24's `cited_for` (7.2 → 7.1) updated.

## N03 (format note) — applied differently

The LW25 entry stays: it records the check that Li–Wang (arXiv v1) has no cubical complexes, which is
why it is absent from the consumers table, and removing it would only invite the check again. Its
`version_note` now says plainly that the README does not cite it and why it is recorded, replacing
the opaque "census claim".

## Checks

Dependency check (final text):

    candidate: PolyhedralAndCubicalComplexesDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 27 roadmaps, 114 edges, 0 problem(s)

No UPWARD or CYCLE line. The review counted 113 edges from its own index; only the count differs.

- Full gate on a scratch copy of the design (README, placeholder `Suggested.lean`, metadata): every
  check 0 except `depcheck=1` ("NOT IN ORDER", expected at the design stage) and `git=1` (the
  scratch tree is not a repository). A first run flagged a brace subscript on γ as TeX (`tex=2`); it is now written `γ_(s,t)`.
- `design.validate_plan`: no problems; "9 layers, 25 targets, 105 tests, 0 gaps" (103 → 105: the
  ray of 2.2 and the 3-torus 2-skeleton of 9.3).
- `sources check`: 0 problems.
- `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere. Library names, which
  it does not check, were grepped at the pins: all 21 names added this round exist
  (`TauCeti.TwoCellAttachment` and its three lemmas, `TauCeti.WedgeSum.lift`,
  `TauCeti.WedgeSum.circleFundamentalGroupMulEquiv(_expLoop)`, `Circle.expLoop`,
  `TauCeti.classifyingSpace`, `TauCeti.classifyingSpaceFundamentalGroupMulEquiv`,
  `TauCeti.ArtinGroup`, `TauCeti.SerreGraph.toQuiver`, `TauCeti.SerreGraph.Hom.toPrefunctor`,
  Mathlib `FundamentalGroup.mul_def`, `CoxeterMatrix`, `Prefunctor.IsCovering`, …).
- No `Suggested.lean` at the design stage, so no `#check @` file was elaborated.
- Sources: no new fetch was needed; Hat02 (already held) gives Proposition 1.26 (Hat02 line 2266,
  printed p. 50) and Corollary 1.28 (line 2353, p. 52); no `needs-references.toml` request.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers | ClassifyingSpaces Layer 2 | yes (main) | yes: (co)homology of a Hausdorff CW `K(G, 1)` with an identification Ψ | consumer mention, not a supplier |
| Summary; Not treated here | CATZeroSpaces | yes (main) | yes: its scope excludes CAT(κ), κ ≠ 0, and has no polyhedral complexes or Cartan–Hadamard | mention, not consumed |

No `*Needs:*` line citing another roadmap changed (1.1 and 3.1 are untouched).

## Adversarial pass (statements added or changed)

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 9.2 two-cell attachment, any loops | ι empty | attachment = wedge (`inclHomeomorphOfIsEmpty`); `PresentedGroup ∅` = F(S) | holds | none |
| same | S empty, loops constant | wedge a point, attachment a wedge of 2-spheres, π₁ = 1; F(∅) = 1 | holds | none |
| same | S = {s}, one loop of class s² | RP², π₁ = ℤ/2 = ⟨s ∣ s²⟩ | holds | none |
| same | backtracking loop s·s̄·s·t·s̄·t̄ vs s·t·s̄·t̄ | different loops, same class; same group | holds (reviewer's instance) | statement uses classes only |
| 9.2 class of CCW boundary loop | one edge {s, t} | path s·t·s̄·t̄; `mul_def` ⇒ class t̄·s̄·t·s; (ts)⁻¹⁅s,t⁆⁻¹(ts) = s⁻¹t⁻¹·tst⁻¹s⁻¹·ts = t⁻¹s⁻¹ts | holds; ≠ ⁅s, t⁆ | witness in Conventions and Check |
| 9.2 π₁(S_Γ) | empty graph; n isolated; one edge; K₃ | 1; F_n; ⟨s,t ∣ t⁻¹s⁻¹ts⟩ = ℤ²; ℤ³ via 3.3 | match the Checks | none |
| 2.2 Leary clause | ray, edges 2^(−n) | d(v_m,v_n) = 2^(1−m) − 2^(1−n); d(x, v_n) ≥ 2^(−k−1) for x ∈ [v_k,v_(k+1)], n ≥ k+2 | outside the clause (not unit); old wording failed | Check added |
| same | chain [0,1]⁰ ⊂ [0,1]¹ ⊂ ⋯ | infinite ascending chain; Leary's Cauchy sequence, no limit | incomplete, as stated | none |
| same | infinite fan, unit edges | no ascending chain; Cauchy sequences end in finitely many edges (2ε apart otherwise) | complete, as stated | none |
| 2.2 Bridson clause | two isolated vertices | one shape, d_K = ∞ | excluded by "connected" | "connected" added |
| 7.3 d₂ ≤ d₁ ≤ √n·d₂ | n = 0, two 0-cubes; n = 1 same; n = 2 square corners | ∞ ≤ 0 false; ∞ ≤ ∞; √2 ≤ 2 ≤ √2·√2 = 2 | n ≥ 1 needed and enough | n ≥ 1 |
| 4.1 product dimension | X = ∅, Y = `[0,1]`; X = point; X infinite-dim. nonempty | 0 vs 1; 0 + 1 = 1; ⊤ + k = ⊤ | "nonempty" needed | added |
| 5.1 proper faces | isolated vertex; vertex of a square | no cells (empty complex); arc of length π/2 | holds | none |
| 6.1 covering ⇔ `IsCovering` | segment → rose; rose → rose (identity); graph with no darts | ends 1 dart vs 2 (neither); bijective (both); vacuous (both) | agree | none |
| 9.1 A_Γ ≅ `ArtinGroup M_Γ` | one edge; two isolated vertices; M i i = 1 | ⁅s,t⁆, ⁅t,s⁆, 1: ℤ²; braidWord [] gives 1: F₂; s s⁻¹ = 1 | holds; M is a Coxeter matrix (symmetric, diagonal 1, off-diagonal 2 or 0 ≠ 1) | none |
| 8.1 carrier | square tiling, x = m + ½; one-square torus | strip [m, m+1] × ℝ = closure of (m, m+1) × ℝ; annulus onto torus, both boundary circles onto b | image/closure agree; not an embedding | Check extended |
| 9.3 2-skeleton | 3-torus S_(K₃); `∂[0,1]³`; Klein-bottle square | X² link K(2,2,2), triangle s⁺t⁺u⁺ not a simplex: A-special, not NPC; its own 2-skeleton: A-special, not NPC; 2-dim: same | as stated | Check added |
| 4.1 low dimensions | edgeless graph | a dimension-0 cube complex, now included by "at most 1" | holds | wording |

## For the maintainer

- The new API statement of 9.2 is general algebraic topology (Hatcher 1.26 on a wedge of circles,
  for arbitrary attaching loops). It is stated here because the brief of this job allowed edits to
  this package's three files only; AlgebraicTopology Layer 1 (van Kampen) would be its natural
  owner if it is ever moved as a supplier addition.
- Mathlib's `FundamentalGroup.mul_def` reverses concatenation. Any roadmap that reads a boundary
  word as a fundamental-group class (presentation complexes, surface words) meets the same trap.
- The review's questions for the author are not findings and changed nothing. On the second: LW24's
  morphisms preserve the orientations of edges and of the face cycles (Definitions 2.6, 2.12–2.13,
  LW24 lines 292–378), so they are the direction-preserving maps of 6.2, and the degree of 6.2 equals
  LW24's degree on them. On the first: Bridson–Haefliger I.7.40 is uncertified, so whether strictness
  of 2.1 is exactly its (3) is not checked against the text; LR24 §2.1.2 and Lea13 Appendix C are
  consistent with it.
- No name that another roadmap cites changed; plan API proposals renamed: 9.3
  `TauCeti.CubeComplex.isSpecial_iff` → `TauCeti.CubeComplex.isASpecial_iff_twoSkeleton`
  (README carries no backticked proposal names).
