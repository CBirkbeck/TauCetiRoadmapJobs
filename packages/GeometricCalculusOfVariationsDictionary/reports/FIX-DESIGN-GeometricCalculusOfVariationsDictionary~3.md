# FIX-DESIGN-GeometricCalculusOfVariationsDictionary~3

Repair of the design after the review `REV-DESIGN-GeometricCalculusOfVariationsDictionary~2`. That
review has two findings (F01, F02), two small corrections (C01, C02) and three format notes
(N01–N03). Files changed: `packages/GeometricCalculusOfVariationsDictionary/design/README.md` and
`design/plan.json`. `sources.toml` is unchanged: no source was added or dropped, and the
Minter–Wickramasekera locator already lists Remarks (1)–(2) after Definition 1.3.

## F01 (P2) — applied

4.1, second Check: "form a sweepout, continuous in mass and without concentration of mass" → "form
a sweepout, continuous in the 𝐅-metric (3.2), hence in the flat topology, and without concentration
of mass". The Check now also says why the family is not continuous in mass: M(Φ(s) − Φ(s′)) for
disjoint slices tends to 2|Sⁿ|, while the flat norm is at most the volume of the slab. The plan's
4.1 test is updated.

Evidence. For s ≠ s′ the slices are disjoint round n-spheres, so the mass modulo 2 of the
difference is the sum of the two masses. For n = 1, s = 0 and s′ = 0.1 that is 2π(1 + √0.99) ≈ 12.53.
The difference bounds the zone {0 ≤ x₃ < 0.1}, of area 2π · 0.1 ≈ 0.63, so the flat norm tends to 0
as s′ → s. On masses at most |Sⁿ| the varifolds converge, and the 𝐅-metric metrizes that convergence
(3.2). At s → ±1 the mass tends to 0, and so does 𝐅(Φ(s), 0). So the family is 𝐅-continuous.

Pattern: "continuous in mass" occurs nowhere else. The other round-sphere Checks (3.4 first Check,
3.5 third Check, Summary statement 2) claim only flat continuity and nonconcentration.

## F02 (P2) — applied

6.1, second Check: "u ∘ Ψ_t⁻¹ = u − t⟨ξ, ∇u⟩ + O(t²) in C¹" → "+ r_t, with r_t supported in spt ξ
and o(t) in C¹". Added: an o(t) perturbation of this kind changes E(·; D) by o(t), since ∂F is bounded
on the bounded set of gradients involved. Added: O(t²) holds when D²u is Lipschitz, but not for
u = |x|^{5/2} with ξ ≡ 1 near 0, where r_t′(0) = −(5/2)t^{3/2}. The plan test is updated.

Evidence: r_t′(0) = u′(−t)·1 − u′(0) + t(ξu′)′(0) = u′(−t) + t·u″(0) = −(5/2)t^{3/2}, since u″(0) = 0.
At t = 0.01 this is −0.0025, against t² = 0.0001 (ratio 25 = 2.5 t^{−1/2}, unbounded) and t = 0.01
(ratio 0.25 = 2.5 t^{1/2} → 0). For u = x³, which is C^{2,1} near 0, r_t′(0) = 3t² = O(t²).

The o(t) claim holds uniformly. Off spt ξ, Ψ_t⁻¹ = id and ξ = 0, so r_t = 0 there. On spt ξ,
∇r_t = ∇u(Ψ_t⁻¹x)DΨ_t⁻¹ − ∇u + tD(ξ·∇u), and that is o(t) by the uniform continuity of D²u on a compact
neighbourhood. The conclusion of the Check stands, and so does 6.2's first Check, which cites it.

Pattern: no other remainder estimate in the README. The O(|h|) in 1.6's fourth Check is a bound on
linear maps, and it is right.

## Small corrections and format notes

All applied. None is disputed.

- C01: 1.6's sentence on generalised-C¹ maps moved to 1.10 as a bullet after the Remark (1) bullet.
  1.10 states and proves it, and its *Needs:* already lists 1.6. 1.6 keeps one prose sentence saying
  the classical-sense C¹ maps of MinterWickramasekera2024 (Remark (2) after Definition 1.3) are
  compared in 1.10. That sentence is a forward pointer, not a need. The plan gains the 1.10 API entry
  `crosswiseC1`, 1.10's locator adds Remark (2), and 1.6's locator note now reads "(compared in 1.10)".
  The moved statement was rechecked: for [[x]] + [[−x]], Df₁|Ω+(0) = −1 = Df₂|Ω−(0), so the
  crossing is C¹. For [[0]] + [[|x|]], Df₁|Ω+(0) = 0 ≠ −1 = Df₂|Ω−(0), so it is not, which agrees
  with the second Check of 1.10.
- C02: the Layer 6 Dependencies paragraph now says that the last Check of 6.2 compares the
  energy–momentum tensor with the stress–energy tensor of HarmonicMapsDictionary §4.3, and that the
  Check is the only use of that section. §4.3 was reread at that roadmap's open head:
  S_u = ½|du|²g − u*h, which for F = ½|z|² is T = ½|Du|² I − DuᵀDu. 6.2's *Needs:* line is unchanged,
  since a comparison in a Check is no prerequisite.
- N01: Summary statement 3 now reads "at most ℱ on W^{1,p} ∩ W^{1,q}". 5.5's first Check reads "for
  w ∈ W^{1,p}(U) ∩ W^{1,q}(U) … when U has finite measure the intersection is W^{1,q}(U)". The plan
  test is updated. Instance: on U = ℝ with p = 2 and q = 4, w = (1 + x²)^{−1/5} is in W^{1,4} but not
  in L², because w² ~ |x|^{−4/5}. So ℱ̄(w, U), which is defined only on W^{1,p}(U), is undefined
  there.
- N02: 4.3's second Check now names the potential of the first Check (γ = 0, W(0) = 1/4) and a
  closed M for the value vol(M)/(4ε). The plan test is updated.
- N03: 6.2 now uses ℝ^N for the values, as the Conventions fix for Layers 5–6. The pattern is
  repaired throughout 6.2: the statement (u : Ω → ℝ^N), the area Check (maps from Ω ⊆ ℝⁿ into ℝ^N,
  planar case n = 2, formerly ℝ^k into ℝ^m with k = 2) and the HarmonicMapsDictionary Check (twice).
  The area formula was recomputed with the new letters: for N = 1 and n = 2,
  ∂F(p) = p/√(1 + |p|²) = F p g⁻¹, with g⁻¹ = I − ppᵀ/(1 + |p|²).

## Adversarial pass on the changed statements

| Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|
| 4.1 Check 2, 𝐅-continuity of slices | n = 1, s = 0, s′ = 0.1; s → 1 | M(Φ(s) − Φ(s′)) = 2π(1 + 0.995) ≈ 12.53; flat ≤ 2π·0.1 ≈ 0.63; mass at s → 1: 2π(1 − s²)^{1/2} → 0 | 𝐅- and flat-continuous, not mass-continuous | clause replaced, witness added |
| 6.1 Check 2, remainder | u = \|x\|^{5/2}, ξ ≡ 1 near 0, t = 0.01; u = x³ | r_t′(0) = −0.0025 vs t² = 10⁻⁴, vs t = 10⁻²; for x³, 3t² | o(t), not O(t²) for C²; O(t²) for C^{2,1} | O(t²) → o(t), instance added |
| 6.1 Check 2, conclusion | F ∈ C¹, ‖∇r_t‖_∞ = o(t), spt r_t ⊆ spt ξ | \|E(u + tφ + r_t) − E(u + tφ)\| ≤ sup_K\|∂F\| · o(t) · \|spt ξ\| | inner variation = outer along −⟨ξ, ∇u⟩ | none |
| 5.5 Check 1 / Summary 3 | U = ℝ, p = 2, q = 4, w = (1 + x²)^{−1/5}; bounded U | w⁴ ~ \|x\|^{−8/5} integrable, w² ~ \|x\|^{−4/5} not; on bounded U, L⁴ ⊆ L² | ℱ̄(w, U) undefined for that w; statement needs W^{1,p} | W^{1,q} → W^{1,p} ∩ W^{1,q} |
| 4.3 Check 2 | W = (1 − u²)²/4 on closed M; M = ℝ^{n+1} | W(0) = 1/4, E_ε(0) = vol(M)/(4ε); infinite on ℝ^{n+1} | needs the named W and closed M | hypotheses stated |
| 6.2 statement and area Check (letters) | N = 1, n = 2, P = p row | g = I + ppᵀ, det g = 1 + \|p\|², F g⁻¹ = √(1 + \|p\|²)(I − ppᵀ/(1 + \|p\|²)); ∂F = p/√(1 + \|p\|²) | holds | ℝ^m, ℝ^k → ℝ^N, ℝⁿ |
| 1.10 moved bullet | [[x]] + [[−x]]; [[0]] + [[\|x\|]] | Df₁\|Ω+(0) = −1 = Df₂\|Ω−(0), Df₂\|Ω+(0) = 1 = Df₁\|Ω−(0); 0 ≠ −1 | C¹ / not C¹, matching 1.6 Checks | moved from 1.6 |
| 6.2 last Check vs HarmonicMapsDictionary §4.3 | F = ½\|z\|², flat target | ∂F(z) = z, T = ½\|Du\|² I − DuᵀDu = S_u | agrees | Dependencies sentence |

## Checks run

Plan: `validate_plan` returns `[]`. `design_summary` prints "design of
GeometricCalculusOfVariationsDictionary: 7 layers, 32 targets, 121 tests, 2 gaps (2 for suppliers)",
the same as for the unmodified head. The design commit's message said 119 tests; earlier rounds
added Checks.

Dependency check (`gate --candidate … --only GeometricCalculusOfVariationsDictionary`):

```
candidate: GeometricCalculusOfVariationsDictionary is not in the merge order yet; checked as if placed after PolyhedralAndCubicalComplexesDictionary (the intake inserts it when its design is accepted)
depcheck: 98 roadmaps, 418 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The unmodified head README, run at the same time, gives the same counts.
The difference from the review's 96 roadmaps and 416 edges comes from the checked environment.

Section check (`gate --sections …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HarmonicMapsDictionary (#7289 at 1e55253); PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044)
sections: 0 finding(s) against df3f1aa593a5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver (`roadmaps resolve` on the edited README): "Cross-roadmap citations found nowhere:
None. Lean names found nowhere: None."

`Suggested.lean`: there is none at the design stage, so there was nothing to elaborate and no
`#check` file to write. This round listed no gate failures.

## For the maintainer

No name or section id that another roadmap cites changed. The planned additions to GeometricCurrents
Layer G4 (`gap:mod-p-top-dimensional-constancy`, `gap:mod-p-small-fillings`) are unchanged.
HarmonicMapsDictionary was already a supplier, so the new Dependencies sentence adds no roadmap
edge, as the unchanged depcheck counts confirm.

## Beyond the filed text

Two Checks now carry witnesses that the filed text does not have. 4.1's second Check gives the mass
of the difference of two slices, to show the family is not continuous in mass. 6.1's second Check
gives the |x|^{5/2} instance, to show the C¹ remainder is not O(t²). The 1.10 bullet on
crosswise-matching maps is the design's text, moved from 1.6; it is not new.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Almgren–Pitts width, Check 2 | 4.1, second Check | same: the filed Check is carried; the clause F01 corrects ("continuous in mass") was the design's addition |
| Inner variation, Check 2 | 6.1, second Check | same: the filed Check is carried; the "since" clause F02 corrects was the design's addition |
| Lebesgue–Serrin–Marcellini relaxation, Check 1 | 5.5, first Check | corrected: N01. Filed: "ℱ̄(w, U) ≤ ℱ(w, U) for w ∈ W^{1,q}(U), by the constant sequence"; now "for w ∈ W^{1,p}(U) ∩ W^{1,q}(U) …", since ℱ̄(w, U) is defined only for w ∈ W^{1,p}(U), which W^{1,q}(U) does not give on U of infinite measure |
| Stationary point under inner variations (statement and Check 3) | 6.2 | reworded: u : Ω → ℝ^m is now ℝ^N, the letters of the Conventions for Layers 5–6 (N03); the filed Check 3 on maps Ω ⊆ ℝ² → ℝⁿ is the case n = 2 of the area Check, now written for maps Ω ⊆ ℝⁿ → ℝ^N |
| Differentiable Q-valued map | 1.6 | same: the sentence moved to 1.10 (C01) was the design's, not filed |
