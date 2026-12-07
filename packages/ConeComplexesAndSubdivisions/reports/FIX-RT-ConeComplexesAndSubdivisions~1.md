# FIX-RT-ConeComplexesAndSubdivisions~1: repair of red-team round 1 (passes a and b)

Two findings (both P2), eight small corrections and five format notes. Two items appear in both reviews and are settled once each. Every item was checked against the cited source or sibling text before any edit. Both findings and every correction are applied. One format note is disputed (1b/N02). Files changed: `packages/ConeComplexesAndSubdivisions/README.md` and `packages/ConeComplexesAndSubdivisions/Suggested.lean`. `metadata.toml`, `sources.toml` and `design/plan.json` are unchanged.

## RT-ConeComplexesAndSubdivisions~1a/F01, RT-ConeComplexesAndSubdivisions~1b/C01 (P2) — applied

Second Check of 10.3. Old: "index 3, a prime, so every nonzero box point has the whole tetrahedron as carrier". New: prime index *and* unimodular proper faces, so the minimal face of index 3 is the tetrahedron. Added: facet minors, both box points, and a negative control (the triangle of 10.2: prime index, box point carried by an edge).

Evidence. hpps2021 lines 3412–3425: Lemma 4.21 gives a unique minimal face `F₀` of volume V, which may be proper, and part (2) concerns box points of `F₀` only. Recomputed for `v₀ = 0`, `v₁ = e₁`, `v₂ = e₂`, `v₃ = (1,1,3)`:
- The edge vectors `(1,0,0)`, `(0,1,0)`, `(1,1,3)`, `(−1,1,0)`, `(0,1,3)`, `(1,0,3)` are all primitive.
- The 2×2 minors of the facets are `(1,0,0)`, `(1,3,0)`, `(−1,0,3)`, `(−1,−3,3)`, each with gcd 1.
- The box points are `⅓(1,2,2,1)·(vᵢ,1) = (1,1,1,2)` and `⅓(2,1,1,2)·(vᵢ,1) = (1,1,2,2)`, with all coefficients nonzero.

Pattern: the route of 8.2 ("its proper faces are regular, so its nonzero box points lie in its relative interior"), the box-point bullet of 3.3 and the route of 10.3 already argue from unimodular proper faces, not from primality. No other occurrence.

## RT-ConeComplexesAndSubdivisions~1b/F01 (P2) — applied

Second bullet of 5.1. Old: "two of its cones meet in the cone of the common subchain …; its cells form the order complex …". New: cones over one zero cell meet in the cone of the common subchain, cones over different zero cells are disjoint, and the order complex needs exactly one zero cell. New Check: two disjoint rays.

Evidence and proof of the repaired statement. Let C and C′ be cones of `B(Σ)` for the chains c and c′, lying in the cells a and b of Σ. By 1.2, `σ_a ∩ σ_b` is the union of the `σ_d` with `d ≤ a, b`. The intersection `C ∩ σ_d` is the face of the simplicial cone C spanned by the `b(τ)` with `τ ≤ d`. Inside the fan `B(σ_d)`, two such faces meet in the cone of their common generators. So `C ∩ C′` is the union over `d ≤ a, b` of the cones of `c ∩ c′ ∩ ↓d`. If `c ∩ c′` is nonempty, `d = max(c ∩ c′)` gives the whole of `cone(c ∩ c′)`. If it is empty, `C ∩ C′` is the common apex when a and b share a zero cell, and empty when they do not.

Values computed:
- Two disjoint rays: `B(Σ) = Σ`, the rays are disjoint, and there are two zero cells against one empty chain.
- Quadrant: the 6 cells of `B` match the 6 chains of `{ρ₁, ρ₂ < Q}`.
- Two glued quadrants: the four cones `⟨rᵢ, b(Qⱼ)⟩` meet pairwise in `rᵢ`, in the ray through `b(Qⱼ)`, or in 0.

Pattern: 9.1 (intersection property "of a complex with one zero cell"), 5.2 ("exactly one zero cell"), 1.2 (third bullet, an empty union for different components) and the route of 11.1 (`C(X)` has one zero cell) were already correct. 6.3 makes no intersection claim.

## RT-ConeComplexesAndSubdivisions~1a/C01 (small correction) — applied

`rationalPolyhedron` → `rationalNormalPolyhedron`; its docstring says "rational-normal in the sense of ScatteringDiagrams §1.1, offsets need not be rational". The README says "rational-normal polyhedron" (rational normals, real offsets) in the Summary, overview, 7.1, 7.2, scope and the ScatteringDiagrams contract. The contract adds that the supplier's rational polyhedra ask rational offsets.

Checked at main: ScatteringDiagrams README §1.1, lines 596–598. The heading of 7.1 is kept.

## RT-ConeComplexesAndSubdivisions~1a/C02, RT-ConeComplexesAndSubdivisions~1b/N01 (small correction) — applied

Conventions and 1.3. Old: "(slicing function, Abramovich–Rojas §0.2)". New: "an integral slicing function in the sense of Abramovich–Rojas §0.2, where slicing functions are real-valued". The 1.3 citation was changed the same way.

Checked: abramovich-rojas1998 lines 141–143 (nonnegative, continuous, linear on cones, zero only at the origin, no integrality). The other citations of Abramovich–Rojas §0.2 (1.1, 2.1, 4.1, 4.2) concern other notions and are unchanged.

## RT-ConeComplexesAndSubdivisions~1a/C03 (small correction) — applied

Second Check of 4.1. Old: "`|x|` is convex and strictly convex for the fan". New: `|x|` is *absolutely* convex and strictly convex (slopes −1 and 1), and `−|x|` is not absolutely convex. Over the complex of the fan both are convex, each cell being one ray.

Checked: `−|0| = 0 > −1 = ½(−|−1| − |1|)`. HeightsRationalPointsAndObstructions §3.15 states its witness on the complete fan.

## RT-ConeComplexesAndSubdivisions~1a/N01, RT-ConeComplexesAndSubdivisions~1b/C02 (small correction) — applied

Downstream consumers. Old: "The toroidal family: ToricWeakFactorization (…". New: "The toroidal family, under proposed names (no roadmap states these subjects): ToricWeakFactorization (…". This matches the scope section's "(no roadmap states them)".

`roadmaps grep` finds none of the seven names on main or in an open pull request. The board index lists no package under these names.

## RT-ConeComplexesAndSubdivisions~1a/N02 (format note) — applied

7.1 locator. Old: "(Danilov §5.8, printed p. 115, for polytopes; …)". New: "(Danilov §5.8, printed p. 115, for polytopes, after dualising the cones it attaches to the faces; …)".

Checked: danilov1978 lines 756–761, where the cones `σ_Γ = ⋃ r(Δ − m)` lie in `M_ℚ`. For `[0,1]` the duals of the tangent cones `ℝ_{≥0}` and `ℝ_{≤0}` are the convention witness of the Conventions.

## RT-ConeComplexesAndSubdivisions~1b/C03 (small correction) — applied

First API bullet of 1.1. The bullet no longer lists "at most one arrow", which is axiom (iii) (ccuw2020 line 658). It now states the two consequences:
- No two distinct objects are isomorphic: an isomorphism onto `σ_b` and `id_b` have the same image, so axiom (ii) makes them equal.
- With (iii), "there is an arrow from a to b" is a partial order on the objects.

## RT-ConeComplexesAndSubdivisions~1b/C04 (small correction) — applied

Scope, UnimodularTriangulationsAndKnudsenMumfordWaterman bullet. Old: "Flag triangulations (…, Theorem 4.11 (4), Corollary 4.12)". New: "Flag and quadratic triangulations (…)". Checked: hpps2021 line 3103 (Corollary 4.12, quadratic triangulations of dilations). The sibling's not-treated list says "flag and quadratic triangulations".

## RT-ConeComplexesAndSubdivisions~1b/N02 (format note) — disputed

The proposed Check does not test the clause it is said to pin. The fan of faces of the quadrant at `x = (1,0)` gives four cones under both readings:
- The correct definition keeps `{0, ρ₂}` and adds `{0}+ℝx = ρ₁` and `ρ₂+ℝx = Q`.
- Dropping "`x ∉ C`" keeps all four faces and adds `ρ₁+ℝx = ρ₁` and `Q+ℝx = Q`.

The clause is already pinned by 3.3's first Check: without it, the quadrant at `(1,1)` keeps Q beside the two regular cones, which is not a fan.

## RT-ConeComplexesAndSubdivisions~1b/N03 (format note) — applied

ScatteringDiagrams contract. Old: "(`PointedCone.fg_iff_dualFG` over `ℝ`, …)". New: "(over `ℝ`, stated in that roadmap's `Suggested.lean` as `PointedCone.fg_iff_dualFG`, …)". Checked: ScatteringDiagrams `Suggested.lean` line 109 and README §1.1 line 634 at main. There is no such declaration at the pinned Mathlib or Tau Ceti.

## Checks

- **Elaboration.** `lake env lean packages/ConeComplexesAndSubdivisions/Suggested.lean`, run from the content checkout, elaborates with exactly four warnings, `declaration uses 'sorry'`, at lines 215, 238, 264 and 276. These are `exists_normalFan`, `exists_regular_projective_subdivision`, `exists_projective_unimodular_dilation` and `exists_projective_semistable_subdivision`. There are no errors. The three Tau Ceti imports were already built.
- **Signatures.** I put `#check @name` for all 20 declarations in one scratch file and elaborated it once. With `rationalPolyhedron` replaced by `rationalNormalPolyhedron`, the elaborated types match the earlier listing exactly, compared mechanically with whitespace normalised. No binder was lost or gained. Each type was compared with its README statement; the only change is the name.
- **Dependency check:**

```
depcheck: 48 roadmaps, 208 edges, 0 problem(s)
```

  There is no UPWARD, CYCLE or `moved:` line.
- **Citations.** `roadmaps resolve` on the edited README, against main and 381 open heads, lists no cross-roadmap citation and no Lean name found nowhere. The four earlier leads (`SlicingFunction`, `IsStarSubdivisionAt`, `IsIteratedStarSubdivision`, `fg_iff_dualFG`) are gone or explained: the first three are declared in `Suggested.lean`, and the last is now marked as the supplier's `Suggested.lean` name.
- **Names.** `rationalNormalPolyhedron` occurs nowhere on main, in any open roadmap pull request, or in the pinned Mathlib or Tau Ceti. Every Lean name of `Suggested.lean` appears in the README, and every backticked own name of the README is declared.

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 5.1, meeting of cones | two disjoint rays; quadrant; two glued quadrants; empty Σ | rays: common subchain ∅, intersection empty. Quadrant: chains `(ρ₁,Q)`, `(ρ₂,Q)` meet in the ray (1,1). Glued: `rᵢ`, ray `b(Qⱼ)`, or 0. Empty: vacuous | repaired form true; old form false on the rays |
| 5.1, order complex | quadrant; two rays; empty Σ | quadrant: 6 cells = 6 chains (∅, ρ₁, ρ₂, Q, ρ₁<Q, ρ₂<Q). Rays: 2 zero cells vs 1 empty chain. Empty Σ: 0 cells vs the empty chain | needs exactly one zero cell, now stated |
| 5.1, new Check | two rays; two glued quadrants | `B(Σ) = Σ` (a star at a ray generator of a ray is the identity); 6 pairwise intersections listed | true |
| 10.3, Check | the tetrahedron; the triangle of 10.2 | det 3. Facet minors `(1,0,0)`, `(1,3,0)`, `(−1,0,3)`, `(−1,−3,3)`. Box points `(1,1,1,2)`, `(1,1,2,2)` with coefficients `⅓(1,2,2,1)`, `⅓(2,1,1,2)`. Triangle: index 2, its box point `(1,1,1)` has coefficient 0 on `(0,0,1)` | true; the control separates "prime" from "prime with unimodular proper faces" |
| 1.1, first API bullet | ray r with two arrows to Q; two rays r, r′ with arrows both ways | the first breaks (iii). For the second, `id_{r′}` and `r → r′` both have image `σ_{r′}`, which breaks (ii) | consequences hold |
| 4.1, second Check | `|x|`, `−|x|`, relative and absolute | absolute: `|0| = 0 ≤ 1`, while `−|0| = 0 > −1`. Relative: each cell is linear; strictness is vacuous with one maximal cone per cell | true; now separates the two functions |
| `rationalNormalPolyhedron` | κ empty; `[0,1]` (n = ±1, b = 0, −1); `[√2, ∞)` | whole dual; `{0 ≤ u ≤ 1}`. For `[√2, ∞)`: cones `ℝ_{≥0}` (at √2) and `{0}`, support `ℝ_{≥0}` = dual of the recession cone, `h_P = √2·x` irrational | real offsets keep the fan rational; `exists_normalFan` unchanged |
| Danilov §5.8, dualised | `[0,1]` | tangent cones `ℝ_{≥0}`, `ℝ_{≤0}`, `ℝ` dualise to `ℝ_{≥0}`, `ℝ_{≤0}`, `{0}` | agrees with the convention witness |
| Slicing attribution | `a + 2b` and `√2·a + b` on the quadrant | both are slicing functions for Abramovich–Rojas; only the first is integral | wording now exact |

## Ownership and suppliers

There is no new supplier, no new target and no new `*Needs:*` line, and no notion moved between roadmaps. The rename touches only this roadmap's own declaration. No roadmap cites `rationalPolyhedron` (`roadmaps grep` on main and the open heads). The renamed name was checked for clashes against main, the open heads and the pins. Ownership of the other objects was not reopened: no finding concerned it, and the reviews searched it by object.

## For the maintainer

- The Lean name `rationalPolyhedron` is now `rationalNormalPolyhedron`. No other roadmap cites the old name. Older reports in `reports/` still mention it as a record of their round.
- I did not act on the items under "For the human reviewers" in either review (licence of the Resolution Lean project, preprint sources, `kkms1973` not tested).
- No text from the reviews or the sources asked for anything outside this job.
