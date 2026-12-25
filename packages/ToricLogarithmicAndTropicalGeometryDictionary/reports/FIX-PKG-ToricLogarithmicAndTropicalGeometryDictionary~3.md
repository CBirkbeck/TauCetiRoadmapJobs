# FIX-PKG-ToricLogarithmicAndTropicalGeometryDictionary~3

This round repairs the findings of REV-PKG-ToricLogarithmicAndTropicalGeometryDictionary~2. There
is one review. Its findings are F01–F03 and its format notes N01–N03; it has no small corrections.
Its tables also call F01–F03 "R01"–"R03"; those are the same findings.

## F01 (P2) — applied

Verified. GS-F §1.1 (printed p. 8) allows unbounded polyhedra but requires at least one vertex, and
says half-spaces are excluded (`gross-siebert-real-affine-complex` lines 289–291). Without this, the
review's instances hold. `P = {ℝ}` has no vertex. On `ℝ³` with the cells `ℝ × K`, the two fan
structures along `ℝ × 0` have the fans of `ℙ¹ × ℙ¹` and `F₁`; I recomputed this (table below).

Change, 3.2: "integral convex polyhedra, possibly unbounded." → "…, possibly unbounded, each with at
least one vertex: a line or a half-plane is not a cell … (GS-F §1.1, where the vertex is required)".
I wrote "half-plane", not the source's "half-space", because a one-dimensional half-space is a ray,
which has a vertex. A new Check in 3.2 gives both instances.

Pattern: the head of Layer 4 (a vertex `v ∈ τ`), 4.2 (the charts `V(v)` cover `X₀`) and the fourth
Check of 3.2 now hold as written. Every other cell in the roadmap is bounded or a strongly convex
cone with vertex 0. That covers the reflexive boundary, the cubes, the unit intervals of 4.4, the
hexagon prisms of 3.6 and the complete fan of 3.4, Checks. Lineality in 3.1, the localized fans of
Layer 4 and 7.2 is about fans and currents, not cells, and is intended.

## F02 (P2) — applied

Verified. ScatteringDiagrams §1.5 (on main) asks of a *PolyhedralGluing* that "the closed cells …
embed as a locally finite family with pairwise intersections empty or a single common face". In the
circle of two segments, which 3.2 admits (one morphism from each vertex to each edge), the two edges
meet in two vertices.

Change, 3.2: "It is a *PolyhedralGluing* …" → "When B is Hausdorff and the cells embed in B as a
locally finite family any two of which meet in the empty set or in a single common face, P is a
*PolyhedralGluing* …; the condition of at most one morphism is weaker (the circle of two segments)."
That lists §1.5's requirements in full.

The review left open whether Λ should be stated here for every complex. It is: Λ is the local system
of integral tangent vectors of the charts on `B ∖ Δ`, as in GS-F §1.1. On `B ∖ (Δ ∪ ∂B)` the charts
make a charted space for `TauCeti.Toric.integralAffineGroupoid`, whose transition maps are
`TauCeti.Toric.tangentLatticeChange`. Only "when P is a *PolyhedralGluing*" is it §1.5's
*IntegralAffinePolyhedralBase*, with §1.6's facet maps.

Pattern: the holonomy bullet of 3.3 now names Λ of 3.2 and compares it with §1.5 only for
*PolyhedralGluings*. The Scope sentence and the ScatteringDiagrams contract (§§1.5 and 1.6) say the
same. The 3.2 *Needs* line and the Tau Ceti contract gain the two Tau Ceti names. In 4.2, Check 2
said that two components meet "along the toric stratum of their common face", which is false for
the two-segment circle. It now says "along the toric strata of their common faces".

## F03 (P2) — applied

Verified. Over ℝ, `D = V(x² + 1) ⊂ 𝔸¹` is connected. π₀ commutes with base change
(Abramovich–Wise, Proposition 2.1.4, `abramovich-wise-birational-invariance` lines 276–283). So
`𝒜_X ⊗ ℂ` has two closed points (`±i`), while `𝒜_ℕ ⊗ ℂ` has one.

Change, first Check of 5.2: "X connected and D a nonempty connected smooth divisor" → "X smooth
and geometrically connected and D a nonempty geometrically connected smooth divisor … geometrically
connected". I added "smooth", which log smoothness requires. The Check now also gives the instance
over ℝ.

Pattern (5.2 over a field that is not algebraically closed, the review's question for the author):

- `X → Log` is not smooth over ℤ (`Spec ℚ → Spec ℤ` is not of finite presentation). It is smooth
  over `Log_k = Log × Spec k`, which is the reading of Abramovich–Wise, who work over k.
- An Artin fan over k is covered by the cones `𝒜_P ⊗ k`.
- `π₀(X/Log_k)` is an Artin fan when k is algebraically closed of characteristic zero
  (Abramovich–Wise §1.7, Lemma 2.3.1, Remark 2.3.4; the proof of Lemma 2.3.1 uses Proposition
  2.2.6, which splits étale covers of `B𝔾_m^r`). It need not be one otherwise: a new Check shows
  that over ℝ, `Spec ℂ` is not an Artin fan.
- The relative Artin fan sentence is restricted the same way, to the setting of ACGS §1.7.
- The first Check of 5.3, "smooth proper connected curve", → "geometrically connected", with
  distinct k-points as markings. Its new instance is `ℙ¹_ℂ` over ℝ.

## Format notes

- **N01** applied: line 30 of `Suggested.lean` is rewrapped. No line is longer than 100 characters.
- **N02** applied. The fan-structure definition of 3.2 now gives the fan first, then the zero set,
  then the integral affine condition, which is written as a statement about the lattice image. The
  pre-stable log curve of 5.3 is restated as a morphism with its properties, then the sections,
  then the condition on characteristic sheaves. No hypothesis is lost (rows below).
- **N03** applied: the number of segments in 4.2 is `l`, not k.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2 cells have a vertex | `{ℝ}`; a half-plane; the ray `[0, ∞)` in ℝ | no vertex; no vertex; vertex 0 | the first two excluded, the ray kept, hence "half-plane", not "half-space" | F01 |
| 3.2 two forms, `∂B = ∅` (Check) | `ℝ³`, cells `ℝ × K` | images of the quadrants under the shear: `Q2 ↦ ⟨(−1,1),(0,1)⟩`, `Q3 ↦ ⟨(−1,1),(0,−1)⟩`; the rays `e₁, e₂, −e₁+e₂, −e₂` (F₁), with one opposite pair against two; along `ℝ × ray(−e₁)` the quotient `(a,b) ↦ a+b` gives y on Q2 and Q3 for both | the instance is excluded by the vertex; new Check | F01 |
| same, with the vertex | the unit squares of `ℝ²` | vertex fans those of `ℙ¹ × ℙ¹`; along the edge `[0,1] × 0`, quotient by `e₁` from both ends gives y with the fan of `ℙ¹` | agree | none |
| 3.4 Check, complete fan as P | fan of `ℙ¹`: cells `{0}`, `ℝ_(≥0)`, `ℝ_(≤0)` | vertex 0 in every cell | still admitted | none |
| 3.2 *PolyhedralGluing*, conditional | circle of `l = 2, 3, 4` segments; reflexive triangle | `l = 2`: `e₁ ∩ e₂ = {v, w}`, not a face; `l = 3`: each pair one vertex; `l = 4`: opposite edges disjoint; triangle: each pair of edges one vertex | the claim is now made only for the last three | F02 |
| Λ on the charts of 3.2 | circle of 2 segments; focus-focus | charts `S_v = s`, `s − 1` and `S_w = s − 1`, `s`: all changes translations, holonomy +1; focus-focus holonomy `(u, v) ↦ (u, v − u)` | Λ defined in both; trivial and `κ = 1` | F02 |
| 3.3 holonomy bullet | focus-focus, `d_ω = (0, −1)`, `ď_ρ = du` | `m + 1·⟨m, du⟩(0, −1) = (u, v − u)` | true for Λ of 3.2 | F02 |
| 4.2 Check 2 (plural) | circle `l = 2`; standard simplex, `n = 2` | `X_(e₁) ∩ X_(e₂) = X_v ∪ X_w`, two points; three lines of `ℙ²`, each pair one point = stratum of the common vertex | true; the singular form failed for `l = 2` | F02 |
| 5.2 first Check | `(𝔸¹_ℝ, V(x²+1))`; `(ℙ¹_ℚ, {0})`; `(𝔸¹, 0)` | `D ⊗ ℂ = {±i}`, two closed points against one; strata `{0}` and `𝔸¹`, geometrically connected, fibres over `B𝔾_m` and over the open point connected | the first excluded; the others give `𝒜_ℕ ⊗ k` | F03 |
| 5.2 `X → Log_k` smooth | `k = ℚ`, `X = Spec ℚ` | `Spec ℚ → Spec ℤ` is not of finite presentation, so not smooth over `Log`; over `Log_ℚ` it is the open point, an isomorphism | `Log_k` needed | F03 pattern |
| 5.2 `𝒜_X` is an Artin fan | `k = ℝ`, `X = Spec ℂ`; `k = ℂ`, same X | `𝒜_X = Spec ℂ`. A strict cover forces `P = P^gp`, so `𝒜_P ⊗ ℝ = Spec ℝ`, and `Hom_ℝ(ℂ, ℝ) = ∅`. Over ℂ, `Spec ℂ = 𝒜_0 ⊗ ℂ` | not an Artin fan over ℝ; it is one over ℂ | F03 pattern; new Check |
| 5.2 relative Artin fans | `B = Spec ℂ` over ℝ | `𝒜_B = Spec ℂ`, not an Artin fan | the sentence is restricted to ACGS §1.7 | F03 pattern |
| 5.3 first Check | `ℙ¹_ℂ` over ℝ; `ℙ¹_ℝ` marked at 0; `x₁ = x₂ = 0` | geometric fibre `ℙ¹_ℂ ⊔ ℙ¹_ℂ`; `M̄ = ℕ` at 0; divisorial `ℕ` against `⊕ x_(i,*)ℕ = ℕ²` | the first and third excluded; the second is a log curve | F03 pattern |
| 3.2 fan structure, reordered (N02) | `ℝ`, unit intervals, `τ = {0}`: `S(x) = x`; `S(x) = 2x` | linear part `ℤ → ℤ = W ∩ ℤ`; `ℤ → 2ℤ ≠ ℤ` | the first is a fan structure, the second is not, as in GS-F (ii) | none |
| 5.3 definition, reordered (N02) | GS13 Definition 1.3, clause by clause | proper ✓, log smooth ✓, integral ✓, fs ✓, sections ✓, geometric fibres reduced and connected ✓, condition on U ✓ | same hypotheses | none |

## Checks

- **Elaboration.** `lake env lean packages/ToricLogarithmicAndTropicalGeometryDictionary/Suggested.lean`
  was run from the content checkout. It gave two warnings, `declaration uses 'sorry'`, at 84:8 and
  124:8, and nothing else. The file imports only Mathlib, so no Tau Ceti module was built.
- **Signatures.** I elaborated a scratch copy of the file once, with `#check @name` for the five
  declarations. The types of `fanRing`, `exists_fanRing_projections`, `IsStrictlyConvexOnFan`,
  `localModelAlgebra` and `exists_localModel_centralFibre` are unchanged, since only the docstring
  changed. They carry every binder and agree with 3.1, 3.4 and 4.4.
- **New Tau Ceti names.** `TauCeti.Toric.integralAffineGroupoid` is in
  `TauCeti/Geometry/Manifold/IntegralAffine/Basic.lean`, line 42. `TauCeti.Toric.tangentLatticeChange`
  is in `…/IntegralAffine/TangentLattice.lean`, line 34. I read both in the pinned checkout (TauCeti
  `f98bd9c`, the pin of `lake-manifest.json`). They were not elaborated: their object files are not
  built, and they are not imports of `Suggested.lean`.
- **Dependency check:** `depcheck: 131 roadmaps, 630 edges, 0 problem(s)`, with no UPWARD, CYCLE or
  moved line.
- **Section check:** `sections: citations of roadmaps not on main read against the head of the open
  pull request that adds each: MinimalModelProgramDictionary (#6482 at 392e33b);
  NormalizedLinksAndModelFunctions (#4796 at 2a6a106)` and `sections: 0 finding(s) against
  7a20c61f7c71`.
- **Citations:** `roadmaps resolve` gave "Cross-roadmap citations found nowhere: None" and "Lean
  names found nowhere: None". Names outside TauCetiRoadmap were checked by hand, as above.
- **Gate failures listed in the brief:** none.

## Beyond the filed text

- 3.2: a Check that the vertex is needed (the line ℝ; `ℝ³` with the fans of `ℙ¹ × ℙ¹` and `F₁`).
- 3.2: the local system Λ on the charts, for every complex (GS-F §1.1), with its Tau Ceti carrier.
  The *PolyhedralGluing* identification now has its conditions.
- 5.2: `Log_k`; Artin fans over k; the hypothesis under which `𝒜_X` is an Artin fan (Abramovich–Wise
  §1.7, Lemma 2.3.1, Remark 2.3.4); the `Spec ℂ`/ℝ Check; the `V(x² + 1)` instance.
- 5.3: the `ℙ¹_ℂ`/ℝ instance in the first Check.
- `sources.toml`: Abramovich–Wise gains §1.7, Proposition 2.1.4, Lemma 2.3.1 and Remark 2.3.4. I
  read all four (`abramovich-wise-birational-invariance` lines 214, 276, 363, 380).

## For the maintainer

- No Lean name changed, and no section id changed. Other roadmaps cite nothing that moved.
- `additions.json`, `additions/stacky-fans.md` and `design/plan.json` are unchanged. No `gaps` entry
  turned out to be stated already.
- The review's "question for the author" on 5.2 is settled in the README, as described under F03.
- The ScatteringDiagrams contract is narrower. §§1.5–1.6 are used only for complexes whose cells meet
  pairwise in at most one common face. Nothing is asked of ScatteringDiagrams.
- Ownership: Λ is stated only as a sentence of 3.2, from GS-F, on Tau Ceti's carrier. `roadmaps
  grep` finds no other roadmap, on main or open, that states the local system of an integral
  tropical manifold or of an integral affine manifold with singularities. Ownership against the open
  pull requests was checked with that tool.
- Nothing suspicious in the review text.

## Doubts about the filed text

None new.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Integral tropical manifold | 3.2 | corrected: F01. Filed: "cells integral polytopes, possibly unbounded". Now: "integral convex polyhedra, possibly unbounded, each with at least one vertex". The *PolyhedralGluing* sentence (F02), the local system Λ and the reordered fan-structure definition (N02) are beyond the filed text or reworded. |
| Maximally degenerate Calabi–Yau space | 4.2 | corrected: F02. Filed Check 2: "two components meet along the toric stratum of their common face". Now: "along the toric strata of their common faces", which covers the two-segment circle. The rest is the same; the segment count is renamed `l` (N03). |
