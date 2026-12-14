# FIX-DESIGN-HigherTeichmullerTheoryDictionary~2

Repair of the review REV-DESIGN-HigherTeichmullerTheoryDictionary (3 findings, 8 small corrections,
3 format notes). Files changed: `packages/HigherTeichmullerTheoryDictionary/design/README.md`,
`design/plan.json`, `sources.toml`. No supplier addition (`gaps` stays `[]`). 13 applied, 1 disputed.

## F01 (P1) — applied

7.2 "For `λ ∈ X_*(Z)`, `P(λ) = H`" → "`P(λ) = L(λ)` is the centraliser of `λ`, and `= H` exactly
when `H` fixes `λ`", via `λ(z)hλ(z)⁻¹ = (λ·(hλh⁻¹)⁻¹)(z)·h`. 8.1 "`P(λ) = L(λ) = H`" →
"`P(λ) = L(λ)` (7.2); `σ` itself is the reduction". Both `O(2)` Checks note `P(id) = SO(2) ≠ H`.
plan 7.2, 8.1 mirrored.

## F02 (P2) — applied

6.1 functoriality "carrying `K` into `K′`" → "commuting with the Cartan involutions `g ↦ (gᵀ)⁻¹`,
equivalently carrying `K` into `K′` and `𝔭` into `𝔭′`" (via `G^ℝ = K·exp(𝔭)`,
SurfaceGroupCharacterVarieties §5.3). New Check: the review's `g·diag(t, t⁻¹)·g⁻¹` has differential
`[[1, −2], [0, −1]]`; `diag(t, t⁻¹)` induces `(1, ℂ) → (SO₂(ℂ), 𝔭′^ℂ)`. plan 6.1 API 4, Check 7.

## F03 (P2) — applied

9.1: S-equivalence is "in the formulation of this roadmap"; BCGGO24 §6.1 and GGM09 §3.2 now locate
only `M^α_L` (polystable classes, `α = 0`). Uniqueness claim → for `GL_n`, Lan14's Jordan–Hölder
filtrations give a polystable pair in each class (complement argument); uniqueness "is not stated in
the sources cited and is not a target" (Scope). 9.2's Remark 6.6 clause qualified alike.

## C01 (small correction) — disputed

The Summary keeps "supplies". After the review, the design was accepted (board `bf5c970d5`,
REV-DESIGN-CoarseGeometryOfGroupsDictionary~2, accepted) and inserted into the board merge order
(`7b6972c86`). Its README there has every cited section under the cited number, §3.3 included.
"Is planned to supply" would put process narrative into a timeless README, false once it merges.

## C02 (small correction) — applied

(a) 4.1 → "the inequality of GGKW17, Theorem 1.3(3), without its boundary maps; BPS19 §8.5 calls it
θ-domination". (b) 4.3 split by direction: ⇒ GGKW17 (1)⇒(3), BPS19 Prop. 4.5, KLP17 Thm 1.1/Rem.
1.2(ii); ⇐ BPS19 Prop. 4.9, Thm 8.4, KLP17 Rem. 1.2(i)–(ii). (c) Hyperbolicity restricted to
`GL_d(ℝ)` and the two semisimple settings. Pattern: 4.4, Scope.

## C03 (small correction) — applied

1.1 API, *Needs*, Layer 1 Dependencies and Tau Ceti contracts now cite
`Projectivization.instCompactSpace`, `mk_eq_mk_iff_of_norm_eq_one`, `linearProjectionDomain` with
`isOpen_linearProjectionDomain`, `normalizedRep` with `continuousOn_normalizedRep`. Kept as targets:
the topology of `S(V)`, hemispheres, the chart as a homeomorphism onto `{f = 1}` (inverse
`v ↦ [v]`). plan 1.1 prerequisites and API 1–3 mirrored.

## C04 (small correction) — applied

6.1 independence route gains: in a realization `K` determines `𝔭`, the Killing-orthogonal
complement of `𝔨` on the derived algebra and the Lie algebra of the maximal `ℝ`-split central torus
on the centre (a skew-symmetric matrix with real eigenvalues is zero). The `ℂˣ` negative control of
RealSemisimpleLieGroups §5.4 is cited for why `K` alone fails. plan 6.1 API 3.

## C05 (small correction) — applied

5.2 "Hyperbolicity is CoarseGeometryOfGroupsDictionary §3.1, Checks" → "Cited, not proved here:
every geodesic triangle of the hyperbolic plane is `log(1 + √2)`-slim (§3.1, Checks); the plane is
geodesic, so Gromov hyperbolic by §3.3". §3.3 added to 5.2 *Needs*, Layer 5 Dependencies, the
supplier contract and plan (5.2 prerequisites, supplier sections).

## C06 (small correction) — applied

ConvexAnalysisAndDuality §1.2 (Minkowski–Carathéodory) removed from 2.3 *Needs*, Layer 2
Dependencies, the Scope supplier sentence, the supplier contract and plan (2.3 prerequisites;
supplier sections `["§1.1"]`). §1.1 stays, used by 2.2, so the gate edge to that roadmap remains.

## C07 (small correction) — applied

3.1 "(GGKW17, (2.9)–(2.10), p. 17)" → "(GGKW17, §2.5.2, p. 23, the paragraph before Fact 2.34, with
the opposition involution of (2.9), p. 17)". The two sentences (GGKW17 lines 1075–1076) end that
paragraph; Fact 2.34 follows at line 1078, Remark 2.35 at line 1080. sources.toml locator updated,
"(2.10)" dropped.

## C08 (small correction) — applied

Conventions: `GL(V)` is Mathlib's `LinearMap.GeneralLinearGroup ℝ V`, topologised inside `End(V)`;
`PGL(V) = GL(V)/ℝ^×` with the quotient topology, defined in 1.1, with a new API item (Hausdorff
topological group, continuous action, route given). For `V = ℝ^d` it is Mathlib's
`Matrix.ProjGenLinGroup` with Tau Ceti's `Matrix.ProjGenLinGroup.instTopologicalSpacePGL`.

## N01 (format note) — applied

3.1 now defines compatible pairs: `gP_Θg⁻¹ ∩ hP_Θ⁻h⁻¹` parabolic (GGKW17, Definition 2.10, p. 14).
New Checks: in `SL₃` compatible iff the line lies in the plane; in rank one iff equal. 4.2 cites
"Remarks 2.32(b)–(c)" and points "compatible" to 3.1. plan 3.1, 4.2 and GGKW17 locator mirrored.

## N02 (format note) — applied

5.2 "`Γ` is naively convex cocompact when" → "We call `Γ` naively convex cocompact when … The name is
taken from the projective notion of DGK24, Definition 1.9, p. 7 (5.4); Kha26 does not use it."
plan 5.2 statement and DGK24 `cited_for` mirrored.

## N03 (format note) — applied

1.1 "(DGK24, §2.1, p. 16; BV25, §3.1, p. 21, …)" → "(BV25, §3.1, p. 21, opening paragraph and
Definition 3.3)". DGK24 §2.1 stays cited in 1.2 for affine charts. plan 1.1 locator, BV25 locator and
`cited_for` mirrored.

## Checks run

Dependency check after the last edit, with the merge order of this branch:

    candidate: HigherTeichmullerTheoryDictionary is not in the merge order yet; checked as if placed after LengthSpacesAndPointedLimitsDictionary (the intake inserts it when its design is accepted)
    depcheck: 25 roadmaps, 103 edges, 0 problem(s)

and with a scratch copy of the board's current `merge-order/ORDER.txt`, whose last line is
CoarseGeometryOfGroupsDictionary:

    candidate: HigherTeichmullerTheoryDictionary is not in the merge order yet; checked as if placed after CoarseGeometryOfGroupsDictionary (the intake inserts it when its design is accepted)
    depcheck: 25 roadmaps, 104 edges, 0 problem(s)

No UPWARD or CYCLE line in either. Both counts equal those at the reviewed head: the new §3.3
citation adds no roadmap edge, and §1.1 keeps the ConvexAnalysisAndDuality edge.

- `roadmaps resolve` on the README: no Lean name found nowhere; one lead, "CoarseGeometryOfGroupsDictionary
  §4.3: no roadmap … on main or in an open pull request". It is the board-accepted design of C01, not
  yet a roadmap pull request; it was a lead at the reviewed head too.
- `validate_plan(plan, "HigherTeichmullerTheoryDictionary")`: `[]` (also `[]` on the original).
  plan.json edited by script with asserted old values, written as `json.dumps(…, indent=1)` plus
  newline, the original layout; round trip checked.
- `sources check` on `sources.toml`: 0 problems (20 sources).
- No `Suggested.lean` at the design stage, so nothing was elaborated.
- Names in new text opened at the pins: Tau Ceti `TauCeti/Topology/Algebra/Projectivization.lean`
  (`isOpen_linearProjectionDomain` l. 97, `continuousOn_normalizedRep` l. 264, `instT2Space` l. 310,
  `instCompactSpace` l. 337), `TauCeti/LinearAlgebra/Projectivization/UnitSphere.lean:27`
  (`mk_eq_mk_iff_of_norm_eq_one`), `TauCeti/Topology/Algebra/Matrix/GeneralLinearGroup/ProjGenLinGroup.lean:73`
  (`instTopologicalSpacePGL`); Mathlib `Mathlib/LinearAlgebra/GeneralLinearGroup/Basic.lean:35`
  (`LinearMap.GeneralLinearGroup`), `Mathlib/LinearAlgebra/Matrix/GeneralLinearGroup/Projective.lean:40`
  (`Matrix.ProjGenLinGroup`).
- Source places re-read for the new text: BPS19 §8 standing hypotheses, §8.5 and Theorem 8.4 (p. 46),
  Propositions 4.5 (p. 20) and 4.9 (pp. 21–22); KLP17 Theorem 1.1, Remark 1.2 and its standing
  hypotheses; GGKW17 Definition 2.10, Remarks 2.32, §2.5.2–2.5.3; Lan14 p. 4; BCGGO24 pp. 39–40;
  GGM09 p. 25; BV25 p. 21; DGK24 p. 16.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1, Conventions | Tau Ceti and Mathlib names above | yes, at the pins | yes | C03, C08 |
| 2.3 | ConvexAnalysisAndDuality §1.2 | — | — | removed (C06) |
| 5.2 | CoarseGeometryOfGroupsDictionary §3.1, Checks | yes, accepted design on the board | yes: cites DK18 Proposition 4.67 for `log(1 + √2)`-slim triangles | cited, not proved (C05) |
| 5.2 | CoarseGeometryOfGroupsDictionary §3.3 | yes, same | yes: Rips `δ` implies `3δ` for geodesic spaces | new (C05) |
| 6.1 | RealSemisimpleLieGroups §5.4 | yes, on main | yes: conjugacy of maximal compacts; `ℂˣ` negative control | route completed (C04) |
| 6.1 | SurfaceGroupCharacterVarieties §§5.1, 5.3 | yes, on main | yes: morphisms of data; `G^ℝ = K exp(𝔭)` uniquely | F02 |
| 7.2, 8.1 | Tau Ceti `TauCeti.Cocharacter.parabolic`, `levi` | yes, at the pin | yes | unchanged; F01 is about their values |

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.2 central cocharacters (F01) | `O(2)`, `λ = id`; `𝔾_m`; `GL_n`, `λ = z·1` | reflection `r`: `λ(z)rλ(z)⁻¹ = λ(z²)r`, no limit at `0`; `𝔾_m`, `GL_n`: `λ` fixed, `P = H` | `P(λ) = L(λ)` always; `= H` iff `H`-fixed | API rewritten, Check extended |
| 8.1 stable ⇒ polystable | `O(2)`, `V = 0`, `M ⊕ M⁻¹`, `deg M = 0` | equality only for `λ ∈ Z_V = X_*(Z)`; `P(id) = L(id) = SO(2)`; orientation is the reduction | holds | proof step |
| 6.1 functoriality (F02) | `g·diag(t, t⁻¹)·g⁻¹`, `g = [[1, 1], [0, 1]]`; `diag(t, t⁻¹)` | `g⁻¹ = [[1, −1], [0, 1]]`; `df(1) = [[1, −2], [0, −1]]`, not symmetric; `diag`: `1 ↦ diag(1, −1)` | `K`-condition insufficient; involution condition suffices | hypothesis, Check |
| 6.1 equivalence of the two conditions | `f(k exp X) = f(k) exp(df X)` | `θ′f(k exp X) = f(k) exp(−df X) = f(θ(k exp X))` | holds | route |
| 6.1 independence (C04) | `ℂˣ` with `θ₀`, `θ₁`; `GL₁(ℝ)`, `ℝ_{>0}` | both `K = U(1)`, `𝔭 = ℝ` vs `ℝ(1 − i)`; central `𝔭 = ℝ` = split torus | `K` alone insufficient; realization fixes `𝔭` | route |
| 3.1 compatible (N01) | `SL₃`, line `ℓ`, plane `W`; rank one | `ℓ ⊆ W`: Borel; `ℓ ⊄ W`: `S(GL₁ × GL₂)`, reductive, not parabolic; rank one: parabolic iff equal | compatible iff `ℓ ⊆ W`; iff equal | definition, Checks |
| 3.1 `P_Θ⁻ ~ P_{ι(Θ)}` (C07) | `SL₃`, `Θ = {α₁}` | `ϑ(P_{α₁})` fixes `span(e₂, e₃)`; antidiagonal `w₀` sends it to `span(e₁, e₂)`, fixed by `P_{α₂}` | holds | locator |
| 4.1 hyperbolicity (C02) | `ℤ² → SL₂(ℝ)`, `(m, n) ↦ diag(2^m, 2^{−m})` | `gap₁ = 2·abs(m)·log 2`, zero on `(0, n)` | not Anosov, as `ℤ²` is not hyperbolic | restricted to source settings |
| 4.3 both directions | `ℤ`, `diag(2, 1/2)` | Cartan form `c = 2 log 2`; flow form `A = 1`, `a = 2 log 2` | consistent | locators split |
| 4.4 openness | `ℤ → SL₂(ℝ)` | Anosov iff `abs(tr) > 2`, open in `SL₂(ℝ)` | holds | wording |
| 5.2 `ℍ²` hyperbolic (C05) | ideal triangle `−1, 1, ∞`, point `1 + 2i` | `sinh d = 4/4 = 1` to the unit semicircle, `sinh d = 2/2 = 1` to `Re z = −1`; `d = log(1 + √2)` | matches cited constant; §3.3 gives `3δ` | cite §3.3 |
| 9.1 existence (F03) | genus ≥ 1, non-split `0 → O → W → O → 0`, `φ = 0` | JH filtration `O ⊆ W`, graded `O ⊕ O`, slope `0 = μ`; Rees family `t·e` | class contains `O ⊕ O` | proved for `GL_n` |
| 9.1 complement | `O ⊕ O`, diagonal `O` | complement `O ⊕ 0`, `φ`-invariant as `φ = 0` | holds | none |
| 1.1 `PGL(V)` (C08) | `V = ℝ²` | `ℝ^× = {a·1}` closed (zero set of off-diagonal entries and `a − d`) | Hausdorff quotient | new API item |
| 1.1 fibres (C03) | `V = ℝ²`, `±e₁` | same point, unit norm, antipodal | agrees with `mk_eq_mk_iff_of_norm_eq_one` | cite |

## For the maintainer

- Questions for the author. (1) `Z_V` follows BCGGO24, Definition 6.1 (centre of the Lie algebra),
  as the review notes; the `O(2)` Check of 8.1 now says that every semistable oriented torsor, `M ⊕
  M⁻¹` included, is α-stable. Switching to `H`-fixed cocharacters is a design choice no source read
  settles; left to the human reviewers. (2) The 4.4 locus is empty for non-hyperbolic `Γ` exactly
  for the targets of 4.1's cited item; no API line added, since other targets have no cited
  statement.
- Ownership: no roadmap on main or in an open pull request defines `PGL(V)` with its topology for an
  abstract `V` (`roadmaps grep`); 1.1 owns it, on Tau Ceti's matrix instance.
- The restrictions in 4.1, 4.3 and 4.4 drop no target: they qualify cited items only.
- No name another roadmap cites changed (the design is not on main). New name in plan: `IsCompatible` (3.1).
