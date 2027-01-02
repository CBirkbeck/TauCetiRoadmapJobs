# FIX-DESIGN-SurfaceEnergyAndPathLifts~2 — repair of the design after REV-DESIGN-SurfaceEnergyAndPathLifts

Files changed: `packages/SurfaceEnergyAndPathLifts/design/README.md`,
`packages/SurfaceEnergyAndPathLifts/design/plan.json`. `sources.toml` is unchanged (no new source).

## REV-DESIGN-SurfaceEnergyAndPathLifts/F01 (P2) — applied

Verified: (R1) makes Reg(f) open, so X ∖ Reg(f) is closed; for f(z) = |z|^(1/2) it is {0}, not
open. §1.2(c) needs only measurability. §1.4 route: "on the open complement of Reg(f)" → "on the
measurable set X ∖ Reg(f) (closed, Reg(f) being open by (R1))". This is also the filed wording
(filed §2, route (C1): "the measurable set X ∖ Reg(f)"). No other occurrence of "open complement".

## REV-DESIGN-SurfaceEnergyAndPathLifts/F02 (P2) — applied

Verified: for v = 0 the quotients d(f(0), f(0))/t are 0, so σ_0(0) = 0; for v ≠ 0 they are
t^(−1/2)|v|^(1/2) → ∞, so σ_0(v) = κ. §2.1 Check: "no speed in any direction … so σ_0 is the
constant κ" → "no speed in any direction v ≠ 0 (… → ∞), so σ_0(v) = κ for every v ≠ 0, while
σ_0(0) = 0, as for every map". Same repair in plan test `metricSpeed_sqrt_default` (2.1a).

## REV-DESIGN-SurfaceEnergyAndPathLifts/F03 (P2) — applied

Verified: m is chosen per chart and per u, tied only by μ(c(u)) = ∫_u max(m, 0) dA; m = 7/2 on
{Re z < 0}, 9/2 on {Re z ≥ 0} integrates to 4π over B(0, 1) and exceeds 2 + √2 ≈ 3.414. §4.2
Check: the "forced to be 4" sentence → attainment gives m ≤ 2 + √2 a.e. on u, so
∫_u max(m, 0) ≤ (2 + √2)π < 4π; non-uniqueness of m noted. Pattern: §4.5 Check rewritten the
same way; plan test `frame_attained_sum_fails` (4.2) updated.

## Small corrections and format notes

All applied; none disputed.

- **C01.** Verified at the pinned Tau Ceti: `TauCeti.taylorSeries_add`, `_mul`, `_sum`, `_pow`,
  `_const`, `_congr`, `TauCeti.constantCoeff_taylorSeries` (`TauCeti/Analysis/Analytic/TaylorSeries.lean`),
  `DifferentiableOn.norm_coeff_taylorSeries_le_of_forall_mem_ball_norm_le` and
  `DiffContOnCl.norm_coeff_taylorSeries_le_of_forall_mem_sphere_norm_le`
  (`TauCeti/Analysis/Complex/Taylor/CauchyEstimate.lean`, lines 79 and 91: complete normed algebra
  target, `DiffContOnCl ℂ f (ball c R)`, bound on `sphere c R`). §5.1 now states the identification
  T_z f = TauCeti.taylorSeries f z as the claim and the ring laws as its consequences (they stay as
  statements, as in the filed text, which itself derives them from the cited laws). §5.2: (b′) is
  marked as the Tau Ceti open-disk estimate through the identification; (b) also cites
  `DiffContOnCl.norm_coeff_taylorSeries_le_of_forall_mem_sphere_norm_le` (route, *Needs:*, supplier
  contracts). In the plan, target 5.2c is removed; (b′) is an API line of 5.2b marked "not a target of
  its own", 5.2b gains the prerequisites `target:5.1b` and the two Tau Ceti estimates, and 5.2c's
  test `cauchy_open_geometric` moves to 5.2b (its other test, "5.2b follows from 5.2c", is dropped).
  No other plan entry cited 5.2c. 5.1b's statement is reordered the same way (name kept).
- **C02.** Scope and ownership: "… are SurfaceEnergyAndPathLiftsPartII's" → "… are outside this
  roadmap; they are planned as SurfaceEnergyAndPathLiftsPartII". Confirmed: no folder, open pull
  request or board package of that name. Summary and Downstream consumers unchanged (filed text).
- **C03.** Conventions: "one fixed universe" → "the lowest universe, the one that contains ℂ, so that
  ℂ itself is a surface and §1.4 can test a charge on maps ℂ → M" (filed §1(a): "the lowest, in the
  collection"). Plan 1.3a: "(in a fixed universe)" → "(in the lowest universe, which contains ℂ)".
- **C04.** Plan 4.1b and 4.2 hypotheses: "Borel σ-algebra (any measurable structure)" / "Borel
  σ-algebra" → "any measurable structure". Checked: the calculus uses only (μ + μ′)(t) = μ(t) + μ′(t)
  and (kμ)(t) = kμ(t), which hold for every set t (measures as outer measures), and additivity of
  lower integrals of a.e.-measurable nonnegative functions.
- **N01.** §2.3 route: the stray code span removed; the formula is plain Unicode.
- **N02.** §2.2 item (e) relabelled (d); "item (d) of the density's theory" → "The conformal change of
  the density is §2.3"; every citation of it in the README updated (§2.2 route, §3.1 route
  "§2.2(d)", §3.2 route "§2.2(a) and (d)"). The plan does not use the letter.
- **N03.** §3.6 Korevaar–Schoen item: target letter X → M (the README's own letter for targets), in
  the item, in `## Exact supplier contracts` (From HarmonicMapsDictionary, §1.2 line) and in plan 3.6c.

## Questions for the author (answered; not findings)

- **Layer of the metric differentiation theorem.** Considered GeometricMeasureTheory Layer 2. Kept
  Layer 1: Layer 2 is about rectifiable subsets of Euclidean space (tangent planes, area and coarea),
  and its opening makes its differentiability lemmas targets for its own (Euclidean-valued) targets;
  the metric differentiation theorem concerns Lipschitz maps into metric spaces, and Layer 1 owns
  the metric speed of curves into metric spaces (§1.1), its one-dimensional case. The planned entry,
  the brief's list and the README citations are unchanged.
- **Atlas in (R3) of the planned chart calculus.** The reading with an arbitrary atlas is false:
  on ℝ with the smooth groupoid and the pseudometric |x^(1/3) − y^(1/3)|, the homeomorphism
  x ↦ x^(1/3) (not in the maximal atlas) is an isometry onto ℝ, so as a map into ℝ it lies in Lip
  everywhere, but composed with the identity chart it is not Lipschitz at 0, so 0 ∉ Reg. The formal
  library's `GoodMetric` (RS/RSCore.lean) asks the bi-Lipschitz property of the surface's own charts.
  The planned addition now reads "every chart of some family of charts of the maximal atlas of G
  covering X", with this instance added as a Check; the plan's gap detail says the same.

## Checks

Dependency check (`gate --candidate … --only SurfaceEnergyAndPathLifts`):

```
candidate: SurfaceEnergyAndPathLifts is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1122 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections …`), run twice, both times:

```
sections: the check itself failed (no copy of the content checkout to check in: error: invalid object 100644 0d0479f5e9821536354b5d994d56ace5d6b12fcf for 'TauCetiRoadmap/AlgebraicTopology/Suggested.lean'
error: invalid object 100644 0d0479f5e9821536354b5d994d56ace5d6b12fcf for 'T); nothing was checked, and this is not a finding against the roadmap
```

The check could not run in this checkout; nothing in the roadmap was changed for it. The repair adds
no section, renames no section id and adds no cross-roadmap citation to a *Needs:* line; the only
*Needs:* change is a Tau Ceti declaration in §5.2. (The review's run on the unrepaired text reported
"sections: 0 finding(s)".)

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere. The
one new library name, `DiffContOnCl.norm_coeff_taylorSeries_le_of_forall_mem_sphere_norm_le`, was
opened at the pin (file and line above). A design has no `Suggested.lean`, so nothing was elaborated.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.4 route (C1), set X ∖ Reg(f) | f = \|z\|^(1/2) on ℂ; f constant | Reg = ℂ ∖ {0}, complement {0}: closed, Borel, not open; constant: complement ∅ | measurable in every case; openness fails | F01 |
| §2.1 Check, \|z\|^(1/2) at 0 | v = 0; v = 1; v = i | quotients 0 → σ_0(0) = 0; t^(−1/2) → ∞, σ_0(1) = κ; same for i | the old "σ_0 is the constant κ" fails at v = 0 | F02 |
| §4.2 Check, sum of frame-attained costs | ℓ¹ identity f, f ∘ ρ, u = B(0, 1); m ≡ 4; m = 7/2 \| 9/2 | q̄ + q̄′ = 2 + \|sin 2θ\| + \|cos 2θ\|, max 2 + √2 ≈ 3.414 at θ = π/8; measure 2π + 2π = 4π; both m integrate to 4π; attainment: ∫ ≤ 3.414π < 4π | conclusion true; m not unique | F03 |
| §4.5 Check, (0, A) not attained | identity chart, u = B(0, 1) | δ = 0 forces q = 0; attained m = 0 a.e. gives ∫ = 0 ≠ π = A(u) | true | F03 pattern |
| Conventions, lowest universe | surfaces in `Type`; in `Type 1` | ℂ : `Type`, so ℂ is a surface; in `Type 1` only `ULift ℂ` is, and §1.4(a) about maps ℂ → M cannot be stated | lowest universe needed | C03 |
| plan 4.1b/4.2, any measurable structure | X with the trivial σ-algebra {∅, X}; k = 0 | μ(c(u)) read as outer measure; (μ + μ′)(t) = μ(t) + μ′(t) for every t; 0 · μ = 0 | calculus holds | C04 |
| §5.1 identification and laws | w² at 1; id at 2; f = \|w\|² (not analytic) at 0 | coefficients 1, 2, 1 on both series; T_2 id = 2 + X; for \|w\|², laws not claimed (analyticity hypothesis) | true | C01 |
| §5.2(b) via Tau Ceti sphere form | wⁿ, z = 0, r = 1, B = 1; 1/(1 − w), r = ½; n = 0 | coefficient 1 = B/rⁿ; on \|w\| = ½, \|f\| ≤ 2, 1 ≤ 2 · 2ⁿ; \|f(z)\| ≤ B | true (the bound on the circle bounds the disk by the maximum principle, so no conflict with (b)) | C01 |
| §5.2(b′) via Tau Ceti ball form | 1/(1 − w) on B(0, 1); on B(0, ½) | unbounded on B(0, 1): hypothesis fails; < 2 on B(0, ½): coefficients 1 ≤ 2 · 2ⁿ | true | C01 |
| planned (R3), maximal-atlas charts | X = E with its own chart and the norm; ℝ with the pseudometric \|x^(1/3) − y^(1/3)\| and chart x ↦ x^(1/3) | identity chart is an isometry, in every maximal atlas, Reg = Lip; cube-root chart outside the maximal atlas: Lip(x^(1/3)) = ℝ, Reg = ℝ ∖ {0}; the identity chart is not bi-Lipschitz at 0 for that pseudometric, so the amended hypothesis fails | amended statement true, old reading false | question 2 |
| §2.2(d), §3.6 letter M | none (relabelling, renaming) | no value changes | unchanged | N02, N03 |

## What the maintainer should know

- The plan loses target 5.2c (`norm_coeff_taylorAt_le_of_ball`); its statement stays in the README as
  (b′), now marked as the Tau Ceti estimate through the identification of §5.1, and its proposed
  name is kept as an API line of 5.2b. No other roadmap cites these ids (the design is not on main).
- §2.2's measurability item is now (d) (formerly (e)). Nothing outside this README cites it.
- The planned QuasiregularMaps addition's (R3) is now restricted to charts of the maximal atlas;
  the package writes the unit with that hypothesis.
- The section check could not run (the content checkout reports an invalid object); it should be
  rerun by the worker.
- Ownership against open pull requests: this repair adds no new construction; nothing was re-checked.

## Filed text

| Filed section | Where it is | Row |
|---|---|---|
| Preamble (ii), (R3) | planned QuasiregularMaps addition (Exact supplier contracts) | reworded: "a covering atlas" stated precisely as a covering family of charts of the maximal atlas of G |
| §1(a) charges, universe clause | Conventions | same ("the lowest" universe, as filed; the design had "one fixed universe") |
| §2(b) route (C1) | §1.4 route | same (now "the measurable set X ∖ Reg(f)", as filed) |
| §4(e) measurability | §2.2(d) | moved (relabelled from §2.2(e)) |
| §6 Relation, Korevaar–Schoen | §3.6 | reworded (target letter M) |
| §7(b), (c) frame tests and calculus, hypotheses | §§4.1, 4.2 and plan 4.1b, 4.2 | same (any measurable structure, as filed) |
| §9 conventions, ring laws | §5.1 | reworded: the identification with TauCeti.taylorSeries stated first, the laws as its consequences and as the translated laws of ClassicalArithmeticCompletion §2.5, as the filed text derives them |
| §9(b) Cauchy bound | §5.2(b) | same; its route now also cites Tau Ceti `DiffContOnCl.norm_coeff_taylorSeries_le_of_forall_mem_sphere_norm_le` |

## Beyond the filed text

- The Checks changed (§2.1 on |z|^(1/2), §4.2 on sums of frame-attained costs, §4.5 on (0, A)) are
  the design's own and are not in the filed text; each is recomputed above.
- The new Check in the planned QuasiregularMaps addition (cube-root pseudometric on ℝ).
- (b′) of §5.2 stays the design's addition, now marked as a consequence of the library.

## Doubts about the filed text

None new.
