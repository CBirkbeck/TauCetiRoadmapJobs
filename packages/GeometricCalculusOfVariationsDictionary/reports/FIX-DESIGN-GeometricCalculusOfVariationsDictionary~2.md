# FIX-DESIGN-GeometricCalculusOfVariationsDictionary~2

Repair of the design after the review `REV-DESIGN-GeometricCalculusOfVariationsDictionary` (six
findings F01–F06, five small corrections C01–C05, four format notes N01–N04). Files changed:
`packages/GeometricCalculusOfVariationsDictionary/design/README.md`, `design/plan.json`,
`sources.toml`. Every finding was checked against the sources (worker extractions), the supplier
roadmaps on main or at their open heads, and the pinned Tau Ceti.

## F01 (P2) — applied

2.4: "For Dir-minimizing u the limit exists because I_x is nondecreasing" → "either u ≡ Q[[0]] on
some ball about x (I_x defined for no small r), or H_x(r) > 0 on (0, dist(x, ∂Ω)) and I_x is
nondecreasing, so the limit exists", citing DeLellisSpadaro2011 Theorem 3.15 and, for special maps,
DeLellisHirschMarcheseStuvard2022 Theorem 9.2. New negative-control Check: the zero map. Plan 2.4
statement, locator and tests updated.

Evidence: DeLellisSpadaro2011 line 2249 (Theorem 3.15, two alternatives) and Remark 3.14 (line
2245: H(r) = 0 forces f ≡ 0 on B_r); DeLellisHirschMarcheseStuvard2022 line 1218 (Theorem 9.2:
u⁺ ≡ u⁻ ≡ Q[[0]] on B_ρ(x), or H > 0 on ]0, ρ[ and the limit exists). 2.3's definition is local,
so both theorems apply on every ball B_s(x), s < dist(x, ∂Ω), and the union over s gives the
dichotomy on (0, dist(x, ∂Ω)).

## F02 (P2) — applied differently

1.5 first bullet: "u(y) = |y|^α · u(y/|y|) for y ≠ 0" → "on B_R, for one (equivalently every)
0 < r < R, u(y) = (|y|/r)^α · u(r y/|y|) for 0 < |y| < R, and moreover u(0) = Q[[0]] when α > 0",
with a Check of the square-root map at r = 1/4. Plan 1.5 API and a test updated.

Why differently: the review's formula alone is not equivalent to homogeneity when 0 ∈ Ω and α > 0.
The definition at y = 0 requires u(0) = t^α · u(0) for all t > 0. Instance: α = 1, u(y) = Σ_i [[L_i y]]
for y ≠ 0 and u(0) = Q[[e]], e ≠ 0; the formula holds for every 0 < |y| < R, but u(2 · 0) = Q[[e]] ≠
Q[[2e]] = 2 · u(0). The clause is added and the instance is stated in the bullet. Proof of the
corrected bullet: for homogeneous u put z = r y/|y| ∈ B_R and t = |y|/r; conversely
u(ty) = (t|y|/r)^α u(r y/|y|) = t^α u(y) for y ≠ 0, and the added clause covers y = 0. The reference to
DeLellisSpadaro2011 (3.41) is kept as "compare", since there the map is Dir-minimizing and
continuous at 0 (and the source's display lacks the factor ϱ^{−α}, as the review notes).

## F03 (P2) — applied

2.2 route: "G_s(u, T) is the Euclidean norm of the three factor distances, a Lipschitz function of
Sobolev functions (SobolevMapsBetweenManifolds §2.1)" → |a| = sup_θ ⟨θ, a⟩ over a countable dense
set of unit vectors θ ∈ ℝ³, each with derivative bound (ψ_{j,1}² + ψ_{j,2}² + ψ_{j,3}²)^{1/2}, with
|a| ≤ a₁ + a₂ + a₃ ∈ Lᵖ, closed by the infimum step of 2.1 (the review's second option).
SobolevMapsBetweenManifolds §2.1 is removed from 2.2's *Needs:*, the Layer 2 Dependencies, the
Scope ("Cited, not restated") and the supplier contracts. The plan's 2.2 prerequisite and the
supplier's section list are updated.

Evidence: SobolevMapsBetweenManifolds §2.1 on main states (a)–(d) for C¹ outer maps and ends "General
Lipschitz outer maps are not covered …". The pinned Tau Ceti has only C¹ chain rules
(`HasWeakFDerivOn.contDiff_comp_of_lipschitzWith`, `MemW1pLoc.contDiff_comp_of_bounded_fderiv`).

Same pattern elsewhere: (i) the infimum step in 2.1's route, which 2.2 now uses, was stated without
the hypothesis that the infimum lies in Lᵖ, and it is false without it (g_i ≡ −i on a bounded Ω has
infimum −∞). It now reads "when it lies in Lᵖ" and names its inputs: finite minima through the
positive part, Tau Ceti `TauCeti.W1p.posPart` (`Analysis/Sobolev/W1p/ChainRule.lean:850`, p ≠ ∞,
gradient 1_{u>0}∇u), and the decreasing limit by weak compactness. That name is added to 2.1's
*Needs:* and to "From Tau Ceti". (ii) The first Check of 2.1 ("|u − T| is Sobolev for Sobolev u") is
the same composition with a norm. It now names the same supremum argument.

## F04 (P2) — applied

Layer 3 Dependencies: "3.2 uses Varifolds Layers 1–3 and §5.2, … and GeometricMeasureTheory Layer 5
and §7.3" → "Varifolds §§1.2, 1.3, 1.4, 2.2, 3.1 and 5.2, …, GeometricMeasureTheory Layer 5 and
GeometricMeasureTheory §7.3", as 3.2's *Needs:* line has it. Same paragraph (N04 and pattern): 3.3
now cites "GeometricCurrents §§G4e, G4f and G4h" (the old range G4e–G4h included §G4g, which 3.3's
*Needs:* does not cite). 3.4 adds GeometricCurrents §§G4e and G4h, and 3.5 adds GeometricCurrents
§§G1 and G4e, matching their *Needs:* lines. The Scope line "GeometricMeasureTheory Layer 5 and §7.3"
names the roadmap again before §7.3. The `### From TauCetiRoadmap.GeometricMeasureTheory` entry
stands under its roadmap's heading and is unchanged.

## F05 (P2) — applied

Maniá Check of 5.6: "E … contains 1; … b = min E is positive, E ∩ [0, b] = {b}" → "E contains 0 and
1; u(x) ≤ Kx < x^{1/3} on (0, K^{−3/2}), so E ∩ (0, 1] is closed in (0, 1], contains 1 and misses
(0, K^{−3/2}); its least element b ≥ K^{−3/2} > 0, E ∩ (0, b) = ∅, u(b) = u(0) + ∫_0^b u′ = 0". Added
the value 8/105 at u = x. Plan test updated.

## F06 (P2) — applied

2.1 bullet "*Lipschitz test functions.* For bounded Ω, u ∈ W^{1,p} exactly when …" → stated for
every open Ω, as filed. DeLellisSpadaro2011 Proposition 4.1 is cited "for bounded Ω". The route is
given for Ω of finite measure or p = ∞ (|φ ∘ u| ≤ |φ(Q[[0]])| + Lip(φ)|u| ∈ Lᵖ). The bullet adds
that for infinite measure and p < ∞ both classes are empty (second Check; φ ≡ 1 ∉ Lᵖ(Ω)). The
plan API is updated. The first Check (Q = 1, bounded Ω) keeps its restriction, as the review says.

Evidence: DeLellisSpadaro2011 line 2741 (Proposition 4.1 with "Ω open and bounded"). Boundedness is
used there only to put constants in Lᵖ, and finite measure gives that too. The review's emptiness
argument was rechecked: G(u, Q[[e]]) ≥ √Q − |u| ≥ √Q/2 on {|u| ≤ √Q/2}, which has infinite measure
when |u| ∈ Lᵖ and |Ω| = ∞.

## Small corrections and format notes

All applied. None is disputed.

- C01: 4.3 and the Scope now name AllenCahnPhaseTransitions §1.1 (read at its open head) as where
  the potentials belong. They state that its class (C², W ≥ 0, zeros exactly ±1, W″(±1) > 0)
  contains Guaraco's, with the proof (a zero is a minimum, hence a critical point; W(γ) = 0 would
  force infinitely many critical points), and that its surface tension ∫√(2W) is σ_W. This is prose
  only, with no *Needs:* edge: that roadmap is an open pull request outside the merge order.
- C02: 4.2 now uses spt², the support modulo 2 of GeometricCurrents §G4g, in the definition and in
  the first Check, with the example spt 2[[σ]] = σ, spt²(2[[σ]]) = ∅. §G4g is added to 4.2's *Needs:*,
  to the Layer 4 Dependencies and to the plan's prerequisites and supplier sections.
- C03: the planned "Constancy modulo p" (README contracts and plan `gaps` entry) now covers
  nonorientable U for every p: T is the class of multiplicity c with 2c ≡ 0 mod p, independent of
  the orientation. So T = 0 for odd p, and T is 0 or [[U]] for p = 2.
- C04: 3.3 cites GeometricCurrents §G4f for independence of the orientation and for mass vol(M).
  That [[M]] is a cycle modulo 2 is now the converse clause of the planned constancy section
  ("conversely each of these classes has boundary 0 modulo p"), which 3.3 cites.
- C05: 1.6 now says that a generalised-C¹ map whose one-sided derivatives match crosswise (called
  C¹ "in the classical sense" by MinterWickramasekera2024, Remark (2) after Definition 1.3) is C¹ in
  1.6's sense, because near C_f the crosswise-glued sheets are C¹. The sentence no longer identifies
  the two notions. Checked against the source (lines 614–647).
- N01: "Note that two maps in 𝒫_k can have different domains" → "The domain is not fixed: members of
  𝒫_k may be defined on different complexes."
- N02: "(Zhou2020 Section 5, the double-cover remark, citing Marques–Neves)" → "(Zhou2020 Section 5;
  its Introduction and Section 1 credit the double cover to Marques–Neves)". Zhou2020 lines 150–152
  are the Introduction and line 439 is Section 1. The locator in `sources.toml` is updated.
- N03: the Scope now cites GasparGuaraco2018 (Section 1 and Theorem 6, where l_p = 2σ⁻¹ lim inf c_ε(p)
  is introduced). The `sources.toml` locator is corrected to that: it read "Definition 3.1 (the
  phase-transition spectrum)", but that definition is the ℤ/2-index.
- N04: "a map Φ : X → Z is a k-sweepout" → "a continuous map". The Dependencies of Layer 3 are done
  under F04.

## Checks run

Dependency check (`gate --candidate … --only GeometricCalculusOfVariationsDictionary`):

```
candidate: GeometricCalculusOfVariationsDictionary is not in the merge order yet; checked as if placed after PolyhedralAndCubicalComplexesDictionary (the intake inserts it when its design is accepted)
depcheck: 89 roadmaps, 381 edges, 0 problem(s)
```

No UPWARD or CYCLE line. This is the run on the final README. An earlier run during the repair
printed "93 roadmaps, 391 edges, 0 problem(s)". The unmodified README of the design commit, run at
the same time as the final one, also gives "89 roadmaps, 381 edges". So the change in counts comes
from the checked environment, not from this repair.

Section check (`gate --sections …`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: HarmonicMapsDictionary (#7289 at 1e55253); PolyhedralAndCubicalComplexesDictionary (#6414 at 03c1044)
sections: 0 finding(s) against b776b237acdf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Citation resolver (`roadmaps resolve` on the edited README): "Cross-roadmap citations found nowhere:
None. Lean names found nowhere: None." That includes the new `TauCeti.W1p.posPart`, which was also
opened at the pin.

`Suggested.lean`: there is none at the design stage, so there was nothing to elaborate and no
`#check` file. No gate failures were listed for this round.

## Adversarial pass (changed and added statements)

| Statement | Instances | Values computed | Result |
|---|---|---|---|
| 1.5 polar form (new) | √z on B₁, r = 1/4, z = 1/2; Q[[a]], α = 0; u = Σ[[L_i y]] off 0 with u(0) = Q[[e]], α = 1; special (S, −1) | (4·½)^{1/2} · (±½) = ±√½ = square roots of ½; α = 0: Q[[a]] both sides, any u(0) allowed; t = 2 at y = 0: Q[[e]] vs Q[[2e]], G = √Q|e| ≠ 0 | holds with the u(0) clause; the instance refutes it without the clause (now in the bullet) |
| 2.4 dichotomy | Q[[0]]; Q[[c]], c ≠ 0; √z; harmonic P of degree d | H ≡ 0 (first alternative); H = Q|c|²·|∂B_r| > 0, D = 0, I ≡ 0 nondecreasing; I ≡ ½; I ≡ d | holds; zero map added as a Check |
| 2.1 Lipschitz tests, every open Ω | Ω = ℝ^m, p = 2; Ω = ⋃_k B(k e₁, 2^{−k}) ⊆ ℝ² (unbounded, measure π/3); Ω = ℝ^m, p = ∞, u = Q[[0]] | both classes empty (φ ≡ 1 ∉ L²); u = Q[[0]]: G(u, T) = |T| ∈ W^{1,2}, φ ∘ u constant; G(u, T) ≡ |T| ∈ W^{1,∞} on both sides | holds |
| 2.1 infimum step | g_i ≡ −i on a bounded Ω; g_i = |x| + 1/i on (−1, 1) | inf = −∞ ∉ Lᵖ (excluded by the added hypothesis); inf = |x| ∈ W^{1,p}, |∂| = 1 ≤ 1 | hypothesis "lies in Lᵖ" needed; added |
| 2.2 route by sup | u = ([[x]] + [[−x]], sign x), T = (2[[0]], 1) | a = (√2|x|, 0, 0) for x > 0, (0, √2|x|, 0) for x < 0; |a| = √2|x| = G_s(u, T); bound (2 + 0 + 0)^{1/2} = √2 = |∂(√2|x|)|; a = 0 at x = 0, where the norm is not C¹ | holds without a chain rule |
| 2.1 Check 1 by sup | u(x) = (x, 0) on (−1, 1), T = 0 | |u| = |x| = sup_θ θ₁x; |∂|u|| = 1 ≤ |∂u| = 1 | holds |
| 3.3 [[M]] attributions | M = ℝP² (nonorientable), p = 2 | §G4f: class depends only on Γ = M, M²([[M]]) = area; converse clause with c = 1, 2c ≡ 0 mod 2 gives a cycle | holds |
| Planned constancy mod p | open Möbius band U with p = 3, 4, 2; disc with p = 5, c = 3 | c ≡ −c: c = 0; c ∈ {0, 2} (orientation change adds 4[[A]] ≡ 0); c ∈ {0, 1}; oriented, 3[[U]] any c, ∂ = 0 in U | holds; converse for p = 4, c = 2: 2[[U]]⌞V ≡ 2[[V]] mod 4, boundary 0 |
| 4.2 spt² | T = 0, T₁ = 2[[σ]] with σ ⊄ U | spt(T₁ − T) = σ ⊄ U while spt²(T₁ − T) = ∅ ⊆ U; T₁ is the zero class | spt² makes the condition depend only on the class |
| 4.3 / C01 inclusion | W = (1 − t²)²/4; W = (1 − t²)²(1 + |t|³) | in both classes, ∫√(2W) = (4/3)/√2 = 2√2/3 = σ_W; second is C², not C³, W″(±1) = 8 · 2 = 16 > 0, so it lies in AllenCahnPhaseTransitions §1.1 only | inclusion strict, as stated |
| 5.6 Maniá | u = x (K = 1); u = min(2x, 1) (K = 2) | E = {0, 1}, b = 1, value ∫(x − x³)² = 1/3 − 2/5 + 1/7 = 8/105; E = {0, 2^{−3/2}, 1}, b = 2^{−3/2} = K^{−3/2} | holds; bound b ≥ K^{−3/2} sharp |
| 1.6 / C05 | [[x]] + [[−x]]; [[0]] + [[|x|]] | glued sheets x, −x are C¹, jet continuous; one-sided slopes {0, 1} vs {−1, 0}, no crosswise match, not differentiable in 1.6 | consistent with 1.10's Checks |

## Filed text

| Filed section | In the roadmap | Status |
|---|---|---|
| Almgren frequency function | 2.4 | corrected: F01. Filed: "I_x(0) = lim I_x(r), which exists because I_x is nondecreasing by Almgren's monotonicity theorem". Now: for Dir-minimizing u, either u ≡ Q[[0]] near x (no frequency), or H_x > 0 on (0, dist(x, ∂Ω)) and I_x is nondecreasing, so the limit exists. The filed Checks 1–4 are unchanged. |
| Q-valued Sobolev map | 2.1 | reworded: the "equivalently" (Lipschitz test function) clause is again carried for every open Ω, as filed (F06), with the remark that both classes are empty for infinite measure and p < ∞. |
| Homogeneous Q-valued map | 1.5 | same. The design's polar-form bullet, which the filed text does not have, is corrected (F02). |
| Almost minimizing varifold | 4.2 | reworded: the filed "spt(T_i − T) ⊆ U" is read as the support modulo 2 of GeometricCurrents §G4g (C02), the only reading under which it is a condition on classes modulo 2. |
| Cohomological sweepout | 3.4 | reworded: "a map Φ" → "a continuous map Φ" (N04), the continuity Φ* presupposes. |
| Differentiable Q-valued map | 1.6 | same. Only the design's sentence comparing with MinterWickramasekera2024 changed (C05). |
| Lavrentiev gap | 5.6 | same. Only the argument of the design's third Check changed (F05). |
| Scope (Allen–Cahn functionals "in PhaseTransitionsAndFreeBoundaries") | 4.3, Scope | No roadmap of that name exists on main or open (checked: `roadmaps list`, main's `TauCetiRoadmap/`). The objects stay stated here; the sentence on where they belong now names AllenCahnPhaseTransitions §1.1 (C01). This is a comparison in prose, not a supplier citation. |

## Beyond the filed text

- 1.5: the condition u(0) = Q[[0]] for α > 0 in the polar form, and its counterexample.
- 2.4: the zero-map non-example Check, and the special-map citation DeLellisHirschMarcheseStuvard2022
  Theorem 9.2.
- 2.1: the hypothesis "lies in Lᵖ" and the inputs of the infimum step (Tau Ceti `TauCeti.W1p.posPart`),
  and the empty-class remark for infinite measure.
- 2.2: the supremum route for the Euclidean norm.
- 4.3, Scope: the comparison with AllenCahnPhaseTransitions §1.1.
- Planned GeometricCurrents addition "Constancy modulo p": the nonorientable case for every p
  (2c ≡ 0 mod p) and the converse cycle clause.

## Doubts about the filed text

None beyond F01, which is settled above on the mathematics.

## For the maintainer

- The design no longer consumes SobolevMapsBetweenManifolds §2.1. It newly consumes GeometricCurrents
  §G4g (4.2) and Tau Ceti `TauCeti.W1p.posPart` (2.1).
- The package lane writes the planned constancy addition to GeometricCurrents Layer G4 in its widened
  form: any p, the nonorientable case with 2c ≡ 0 mod p, and the converse that these classes are
  cycles. The plan's `gaps` entry carries the same statement.
- AllenCahnPhaseTransitions is named in prose only (4.3, Scope). It is an open pull request outside
  the merge order, so it is no supplier and adds no dependency.
- No section id of this roadmap changed, and no name other roadmaps cite was renamed.
- Ownership against open pull requests: the one new comparison (double-well potentials) was checked
  against AllenCahnPhaseTransitions at its open head. No other ownership changed this round.
