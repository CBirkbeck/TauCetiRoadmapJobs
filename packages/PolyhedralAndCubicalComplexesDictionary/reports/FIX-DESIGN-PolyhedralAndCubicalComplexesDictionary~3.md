# FIX-DESIGN-PolyhedralAndCubicalComplexesDictionary~3

Repair of the review REV-DESIGN-PolyhedralAndCubicalComplexesDictionary~2 (design at f4ab4fa): one
finding (F01, P1), four small corrections (C01–C04) and two format notes (N01–N02). All were
checked against the sources, the roadmap's own conventions and SpecialFunctionsRankOneSymmetricSpaces on main, and all were
applied. Files changed: `packages/PolyhedralAndCubicalComplexesDictionary/design/README.md`,
`packages/PolyhedralAndCubicalComplexesDictionary/design/plan.json`,
`packages/PolyhedralAndCubicalComplexesDictionary/sources.toml`. (The review's tables call the
finding "R01" in two places; it is F01.)

## F01 (P1) — applied

Verified. Conventions fix `[x, y] = x₀y₀ − x₁y₁ − ⋯ − xₙyₙ` and ℍⁿ = {[x, x] = 1, x₀ > 0}. For
κ < 0 the span of a face F contains a point x of ℍⁿ, so N lies in the Lorentz-orthogonal complement
of x. The form has signature (1, n) and is positive on x, so it is negative definite on that
complement, and hence on N. Computed instance (the review's): in M_(−1)¹, C the segment from
(1, 0) to (cosh 1, sinh 1), F = {(1, 0)}. Then N = ℝ(0, 1), T = {(a, b) : b ≥ 0} (T contains
(cosh 1, sinh 1) − cosh 1·(1, 0) = (0, sinh 1)), and T ∩ N = ℝ≥0(0, 1). Since
[(0, 1), (0, 1)] = −1, the old definition gives the empty link, while −[·, ·] gives {(0, 1)}.
SpecialFunctionsRankOneSymmetricSpaces 2.1 on main says the metric the Lorentz form induces on
tangent spaces is `−[·, ·]`, the same sign.

Old → new (5.1): "N … for the inner product (κ > 0) or the Lorentz form (κ < 0), which is positive
definite on N. Lk(F, C) is the set of unit vectors of T ∩ N with the angle metric" → "⟨·, ·⟩_N is the
Euclidean inner product (κ ≥ 0) or −[·, ·] (κ < 0), positive definite on N (reason stated); Lk(F, C)
= {v ∈ T ∩ N : ⟨v, v⟩_N = 1}, angle metric arccos ⟨u, v⟩_N".

New Check of 5.1: the review's segment (link one point, dimension 1 − 0 − 1 = 0; empty for the
Lorentz form itself) and a hyperbolic triangle in M_(−1)² with vertices (1, 0, 0),
(cosh 1, sinh 1, 0), (cosh 1, sinh 1·cos θ, sinh 1·sin θ), 0 < θ < π. At (1, 0, 0) the link is an arc
of length θ. Here N = {x₀ = 0}, −[·, ·] on N is b² + c², the projections normalise to (0, 1, 0) and
(0, cos θ, sin θ), and arccos(cos θ) = θ. This is the triangle's angle at that vertex, because the
initial tangent of the geodesic from x to y is y − [x, y]x.

Pattern repaired. Conventions (Model spaces) now say that lengths and angles on the orthogonal
complement of a point of ℍⁿ use −[·, ·]. Witness: (0, 1) at (1, 0) has [v, v] = −1 and length 1.
The API bullet of 5.1 now says "the unit sphere of (N, ⟨·, ·⟩_N)". The Examples of Layer 5 add the
hyperbolic segment and the hyperbolic triangle. In plan.json, 5.1 has a new statement, its link API
statement is changed, and it has the new test `hyperbolic_segment`.

Other uses of the Lorentz form were checked and left unchanged:
- 1.1 (the sheet [x, x] = 1) is correct as written.
- 1.2 *Isometries* says the form is nondegenerate on spans of points of ℍⁿ. That is true: such a
  span contains a vector of positive square, so it has signature (1, k).
- 1.2 normalises by v ↦ v/√[v, v] on the open future cone, where [v, v] > 0. Correct.

The other Checks of 5.1 (polygon corner, square tiling, spherical arc, cube corner, triangle edge)
all have κ ≥ 0. Their values do not change. 5.2 and Layer 7 use links only for κ = 0.

## C01 (small correction) — applied

Verified. SpecialFunctionsRankOneSymmetricSpaces Conventions on main: "ℍⁿ (`n ≥ 1`; …)", and its
2.1 is stated under them. ℍ⁰ = {x₀ : x₀² = 1, x₀ > 0} = {1}. Old → new (1.1, first API bullet):
"For κ < 0 this is the statement of … 2.1 …" → "For κ < 0 and n ≥ 1 this is the statement of … 2.1
…; M_κ⁰ is one point".

Pattern repaired in two more places, which attributed the same statement to 2.1 without the
restriction:
- The *Agreement* bullet of 1.1 now reads "For κ < 0 and n ≥ 1".
- The supplier contract `### From TauCetiRoadmap.SpecialFunctionsRankOneSymmetricSpaces` now says
  "all for n ≥ 1. Used in 1.1 for κ < 0 and n ≥ 1".

In plan.json, the 1.1 API `instMetricSpace` is updated.

## C02 (small correction) — applied

Verified. Lin25 §2 runs over pp. 5–8 (Lin25 lines 181–370) and does not contain the word "special".
Its occurrences are in the introduction (Lin25 lines 9–163) and at line 614 (p. 14, "Another special
case", which is not about cube complexes). Old → new (9.3): "… Theorem 1.1, p. 2; Lin25, §2)" → "…
Theorem 1.1, p. 2)".

The plan.json 9.3 locator drops "Lin25 §2" and gains HW08 Example 3.3 (see C03). In sources.toml,
the `cited_for` of Lin25 drops 9.3. Lin25 §2 stays cited in 6.1 (immersions and coverings of
graphs, p. 5), where it applies. The consumers table row (6.1, 6.2, 9.4) never listed 9.3.

## C03 (small correction) — applied

Old → new (9.3): new API bullet *Salvetti complexes*: "For every simple graph Γ, finite or not,
S_Γ is special (HW08, Example 3.3, pp. 10–11)", with its argument. The Check now keeps only the
indirect self-osculation at (v; s⁺, s⁻). It adds that S_Γ is not C-special once Γ has a vertex, so a
definition forbidding all self-osculation would wrongly reject it.

The argument was recomputed:
- S_Γ is nonpositively curved (9.2).
- The cube of a k-clique has edges of k distinct labels, so no hyperplane meets a cube in two
  midcubes: the hyperplanes are embedded.
- The oriented wall of the oriented loop s is {s}, so the hyperplanes are two-sided, and the germs s⁺
  (dart s) and s⁻ (dart s̄) lie in different oriented walls: the self-osculation is indirect.
- In the square of {s, t}, with s horizontal, the corners (0,0), (1,0), (0,1), (1,1) pair
  (s⁺,t⁺), (s⁻,t⁺), (s⁺,t⁻), (s⁻,t⁻). So adjacent generators cross and never osculate, and
  non-adjacent ones osculate and never cross.

In plan.json, 9.3 gains the API proposal `TauCeti.salvettiComplex.isSpecial` (role example), and
its test `salvetti` is reworded. The proposed name is not backticked in the README, since there is
no `Suggested.lean` at the design stage.

## C04 (small correction) — applied

Verified in Lea13:
- Theorem C.9 (p. 33, Lea13 line 1469): a cube complex with arbitrary vertex links is locally
  CAT(0) exactly when its vertex links are flag simplicial complexes. Its proof (lines 1471–1474)
  takes C″ cubical, applies Theorem B.8 to the universal cover of C″, and concludes that the
  universal cover of C is CAT(0).
- Proposition C.6 (p. 31, line 1404): simplicial vertex links make C″ cubical.
- Theorem C.4 (p. 31, line 1377) assumes that C is CAT(0) as a metric space.
- Corollary C.11 (p. 33, line 1490) is derived from C.9.

Old → new:
- 7.1: "Leary proves the simply connected case for cubical complexes (B.8) and passes … by
  subdivision (C.11)" → "Leary proves it for cube complexes of any dimension (Theorem C.9, p. 33)",
  with the route through Proposition C.6 and Theorem B.8. Corollary C.11 is kept as a consequence.
- 7.2: "(Lea13, Theorems B.8 and C.4)" → "(Lea13, Theorem C.9, p. 33, whose proof shows that the
  universal cover … is CAT(0), through Theorem B.8)". The completeness clause now says "a cube
  complex that is CAT(0) as a metric space is a connected cubical complex, Theorem C.4".

Pattern repaired in two more places:
- 7.4 (finite groups have FW) cited B.11 with C.4 alone. C.4 needs the metric CAT(0) property
  first, so it now cites the remark of 7.2 (Theorems C.9 and C.4).
- "Not treated here" now cites Gromov's link condition as Lea13, Theorems B.8 and C.9.

In sources.toml, the Lea13 locator gains Proposition C.6 (p. 31) and Theorem C.9 (p. 33), and the
bridson-haefliger locator of Theorem II.5.20 gains Leary's Remark C.10.

## N01 (format note) — applied

Verified: the ℓ² metric is on p. 8 (Mun25 line 322) and the graph metric on the 0-cubes on p. 9
(Mun25 line 361, still in §2.2, which ends before §3 at line 385). Old → new (7.3): "Mun25, §2.2,
p. 8" → "Mun25, §2.2, pp. 8–9". The plan.json 7.3 locator is updated, and in sources.toml the Mun25
locator now reads "§2.2 (pp. 7–9)".

## N02 (format note) — applied

Verified: LengthSpacesAndPointedLimitsDictionary 4.2 (head of its open pull request) has the Check
"A ray of edges `[v_n, v_(n+1)]` of lengths `2^(−n)` … not complete". Old → new (2.2, ray Check):
"… Leary's criterion needs unit cells." → "… needs unit cells. (LengthSpacesAndPointedLimitsDictionary
4.2 has the same ray.)"

## Checks

Dependency check (the command of the brief):

    candidate: PolyhedralAndCubicalComplexesDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 27 roadmaps, 114 edges, 0 problem(s)

There is no UPWARD and no CYCLE line. No supplier was added and none removed.

Other checks:
- **Plan validation:** the worker's `design.validate_plan` returns `[]`, and `design_summary`
  reports "9 layers, 25 targets, 106 tests, 0 gaps". The one new test is `hyperbolic_segment`.
  plan.json is still written as `json.dumps(indent=1, ensure_ascii=False)`.
- **`roadmaps resolve` on the README:** it finds no cross-roadmap citation and no Lean name that is
  missing.
- **Elaboration:** a design has no `Suggested.lean`, so no `#check` file was elaborated, and no
  backticked name of this roadmap was added to the README.
- **Gaps and supplier additions:** none, and `gap:` / "must provide" do not occur.

Supplier citations in the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces 2.1 | yes (main) | yes, for n ≥ 1: `hyperboloid`, `hyperbolicDist`, "d is a metric on ℍⁿ", the Riemannian comparison | now restricted to n ≥ 1 (C01) |
| 2.2 (Check) | LengthSpacesAndPointedLimitsDictionary 4.2 | yes (open new roadmap, earlier in the order) | yes: the ray with edges `2^(−n)` | pointer only (N02) |
| 5.1 | none new | — | — | the sign of SpecialFunctionsRankOneSymmetricSpaces 2.1 was checked, not cited |

**Ownership:** the new API statement of 9.3, that S_Γ is special, is this roadmap's: it owns
Salvetti complexes and special cube complexes (Scope). `roadmaps grep -i salvetti` on main and at
the open heads finds only the Salvetti complex of a reflection arrangement (ReductiveGroups Layer
11), which is already compared and is a different object. Ownership against the open pull requests
was checked through that search over their heads.

## Adversarial pass

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 5.1 link, κ < 0 (old) | segment (1,0)–(cosh 1, sinh 1), F = {(1,0)} | N = ℝ(0,1); [(0,1),(0,1)] = −1; {v : [v,v] = 1} ∩ N = ∅ | fails | F01 |
| 5.1 link, κ < 0 (new) | same | −[v,v] = 1 at v = (0,1); link {(0,1)}; dim 1 − 0 − 1 = 0 | holds | Check added |
| 5.1 link angle, κ < 0 | triangle (1,0,0), (cosh 1, sinh 1, 0), (cosh 1, sinh 1 cos θ, sinh 1 sin θ); θ = π/2 and general θ | projections (0,1,0), (0,cos θ, sin θ); arccos(cos θ) = θ; at θ = π/2: π/2 | holds; at θ = π the points span a segment with (1,0,0) inside, so 0 < θ < π is needed | Check added |
| 5.1 positivity | x = (1,0,0) ∈ ℍ², v = (0, b, c) ⊥ x | [v,v] = −(b² + c²) < 0 for v ≠ 0 | −[·,·] positive definite | stated |
| 5.1, κ ≥ 0 Checks | arc e₁–(e₁+e₂)/√2; corner of `[0,1]³`; polygon angle α | {e₂}; octant with pairwise π/2; arc α | unchanged | none |
| Conventions witness | (0,1) at (1,0) ∈ ℍ¹ | [v,v] = −1, length 1 for −[·,·] | holds | added |
| 1.1, κ < 0, n = 0 | ℍ⁰ | {x₀ : x₀² = 1, x₀ > 0} = {1}; SFROSS ℍⁿ needs n ≥ 1 | one point; citation needs n ≥ 1 | C01 |
| 9.3 S_Γ special | Γ empty; one vertex; edge {s,t}; two isolated vertices; triangle | point; circle with one hyperplane, germs s⁺, s⁻ in walls {s}, {s̄}; 4 corners pair all s^±, t^±; no square, osculate; cube edges labelled s, t, u | special in each case | API added |
| 9.3 C-special of S_Γ | Γ one vertex | 1-skeleton a loop; self-osculation at (v; s⁺, s⁻) | not C-special | Check |
| 7.1 Leary C.9 | one-square torus; two squares on two consecutive edges | 4-cycle, flag simplicial ⇒ locally CAT(0); bigon not simplicial ⇒ not | agrees with 7.1 Checks | citation |
| 7.2 metric CAT(0) | `[0,1]^n`; one-edge loop | simply connected, flag ⇒ CAT(0) by proof of C.9; loop locally CAT(0), universal cover ℝ | holds | citation |
| 7.4 finite groups have FW | ℤ/2 flipping `[0,1]` | fixes 1/2 (B.11 on a CAT(0) cubical complex, by C.9 + C.4) | holds | citation |
| N01 Mun25 pages | §2.2 | ℓ² p. 8 (line 322); graph metric p. 9 (line 361); §3 at line 385 | pp. 8–9 | applied |

## For the maintainer

- No name that another roadmap cites changed. No section or layer was renumbered.
- The review's "Questions for the author" are left to a human and to the package stage, and nothing
  was changed for them: the universe of the complexes in FW_n, and whether strictness agrees with
  Bridson–Haefliger, Example I.7.40 (3), which is uncertified here.
- Nothing in the fetched or reviewed text was taken as an instruction.
