# Review of ChordalSLEInteriorPoint (pull request #10935 at 58eefd6)
**Verdict:** needs changes

**Summary.** Changes are needed because `diffusion` leaves the filtration unspecified. Its independence clause cannot be applied directly to the stopped driver history. The review also found one small correction and two format notes. The endpoint comparison with Bonanno’s Lean file remains for human verification.

## R01 (P2) — The filtration in `diffusion` need not be the stopped driver filtration.

A caller cannot use the increment independence in `Suggested.lean`, lines 102–110, directly for an arbitrary event known at physical time t(s). Section 2.1, lines 156–158 and 178–183, specifies that filtration. Lean asks for some G to which both processes are adapted and relative to which B is Brownian. Indeed, set B₀ identically to zero and shrink G to the raw joint filtration of B and `position`. All the displayed conditions persist. At zero this gives σ(W₀), since V₀ = arsinh((x−W₀)/y). The event {W₁ = 0} is absent from σ(W₀) but belongs to the augmented past at zero, being Borel and null for κ > 0.

Keep the existing conclusions and insert the following conjunct after the existential binders. It elaborated with `TauCeti.Probability.Process.Filtration.AmbientNullAugmentation`. The stopped σ-algebra is defined in `Mathlib/Probability/Process/Stopping.lean`, line 446. The simultaneous almost-sure equality allows the exceptional-set modification in §1.2, lines 145–147.

```lean
(let F := (Filtration.ambientNullAugmentation (sle κ) brownianFiltration).rightCont
 ∃ τ : ℝ≥0 → Driver → WithTop ℝ≥0, Monotone τ ∧
   (∀ᵐ W ∂sle κ, ∀ s, τ s W = ↑(physicalTime W z s)) ∧
   ∃ hτ : ∀ s, IsStoppingTime F (τ s), ∀ s, G s = (hτ s).measurableSpace) ∧
```

## C01 — The section pointer for `position` leads to the inverse clock.

The docstring in `Suggested.lean`, line 89, sends readers to §1.2. Change it to §2.1, where the signed coordinate is introduced at README lines 156–157.

## N01 — The README uses TeX throughout.

Use Unicode or code spans for the mathematics, including the passage integral at lines 14–17.

## N02 — The Lean header imports another roadmap’s prototype.

In `Suggested.lean`, line 4, use `TauCeti.Analysis.ODE.Maximal` and `TauCeti.Probability.BrownianMotion.WienerMeasure` with the necessary local specializations of the supplier’s definitions. Keep the attribution to the chordal roadmap.

## Verified sound

| Statement | Instances tried | Computed from definitions | Claimed or required | Result | Change |
|---|---|---|---|---|---|
| 1.1 before, before_top | T=1,∞ | tₙ=1−1/n approaches 1 from below, tₙ=n escapes | 𝓝[<]1 pulled back, atTop | agree | — |
| 1.1 rational test | f(t)=1−t, T=1 | for t>1−1/n error <1/n | same rational tail, closed bound ≤1/n extends | agree | — |
| 1.1 imagePoint, angle, heightTime, conformalRadius, observations | W=0, z=2i, t=3/4 then 1 | (i,π/2,log 2/2,1), then (0,0,0,0) | derivative modulus 2, then all guards false | agree | — |
| 1.1 clock_rates | previous slit at t=0,3/4 | s′=1/4,1 and (log R)′=−1,−4 | inverse squared heights 1/4,1 and −4 times these | agree | — |
| 1.1 lastRadius, radius_criterion | W=0, z=2i and 1+i | lim R=0 and √2 by g²=z²+4t | common disk impossible and radius 1/2 works | both directions | — |
| 1.1 Rouché | derivative ≥1/2, r=1/8, target modulus 1/64 | remainder plus target ≤3/64 | linear modulus ≥4/64 | strict | — |
| 1.2 physicalTime, clock_exhaustion | W=0, z=2i, s=0,log 2/2,∞ limit | t=1−exp(−4s) gives 0,3/4,1 | Y=2,1,0 in limit, T=1 | agree | — |
| 1.2 caps and empty infimum | s(t)=min(t,2), level 1 then 2 | strict inverses 1,∞ | agreement through m=1, empty NNReal infimum 0 off exhaustion | agree | — |
| 1.2 log equation | κ=4, Z=i | drift 0, noise 2i | angle variance rate 4, log-modulus variance rate 0 | agree | — |
| 2.1 position, diffusion | κ=6, x=y=1, W₀=0 | V₀=log(1+√2), drift 1/√2, variance 6 | L (3.15) gives 6(2/3−1/2)/√2, variance 6 | agree | — |
| 2.1 diffusion filtration | W(t)=0 and W(t)=t | same (B₀,V₀)=(0,arsinh(x/y)) in raw version | augmented time zero distinguishes W₁=0 | weaker | R01 |
| 2.1 scale | κ=4,8,12 | S′=sech v,1,cosh(v)^(1/3) | drift multipliers 2−2,0,−2+2 | all zero | — |
| 2.1 passageProb, angle_law, toRight | κ=4, z=1+i | positive-end mass (π/4+π/2)/π=3/4 | θ→0 gives 3/4, θ→π gives 1/4 | agree | — |
| 2.1 passage_order, reflected, symmetric | κ=4, z=−1+i,i,1+i,2+2i | ratios −1,0,1,1 | probabilities 1/4,1/2,3/4,3/4 | agree | — |
| 2.1 integrability | κ=8, cutoff ±L | mass 2 arsinh L grows as 2 log(2L) | divergent, Lean total integral 0 outside hypotheses | excluded | — |
| 2.2 phases | κ=2,6,8,12 | log t′/s limits 2,−2,−4,−4 | T infinite only at 2, R* positive at 2,6 | agree | — |
| 2.2 survives_four | z=i, l=−n, u=1 | first lower hit bound 1/(n+1)→0 | collision probability 0 after countable upper levels | agree | — |
| 2.2 returns | κ=8, δ=1/128 | drift 0, Doob bound 4κδ=1/4 | success ≥3/4, n failures ≤4⁻ⁿ | agree | — |
| 2.3 prob_four | z=1+i | Cauchy mass 3π/4 divided by π | 1−(π/4)/π=3/4 | agree | — |
| 2.3 angleClock, exitAngle, angle_four | z=i, R=2/e, test b(s)=−s | A=1, first exit π/2 | log(2/R)=1, π/2+b(π/2)=0 | agree | — |
| 2.3 radius_four | z=i, b=0,1/2 | martingale boundary factors 1,cosh(π/2) | moments 1,0.398537 | agree | — |
| 3.1 trace_phases | κ=6,8 with tip | (finite T,R*>0), (finite T,R*=0) | positive separation, γ(T)=z respectively | agree | — |
| 3.1 area_zero | κ=6, each compact time interval | integral of point-hit probability over ℍ is 0 | countable sum 0, real line adds 0 | agree | — |
| 3.1 no_pockets | κ=8 with tip, t=0 and missed open ball | initial hull ∅, ball contains ≥1 rational mark | initial relative trace ∅, missed rational marks 0 | ball impossible | — |
| 3.1 dense_trace | κ=9, boundary x=0 | i/n hit for every n on one full event | distance to 0 ≤1/n, closure contains 0 | agree | — |
| 3.2 ray, ray_limits | zero driver, t=1, a=π/2 | i√(r²+4)→2i, norm→∞ | γ(1)=2i and escape | agree | — |
| 3.2 onRight, side_iff | t=0, W₀=0, z=1+i,i,−1+i | right component, empty component, left component | angles π/4,π/2,3π/4 give true,false,false | agree | — |
| 3.2 stable_side | K=[π/4,3π/4], ∅ | at θ=π/8 all true, 7π/8 all false | limiting sides true,false, empty K imposes 0 tests | agree | — |
| 3.2 passesLeft, passage | κ=8/3, z=1+i | density integral (1+1/√2)/2 | (1+x/‖z‖)/2≈0.853553 | agree | — |

- Seven sampled sections, 14 distinct numbered results and equations checked in S v2 pp. 3–5 (Theorem 2, Lemma 3, (2)–(5)), L pp. 164–167 ((3.11)–(3.15), Theorem 3.2.4) and RS v4 pp. 29–31 (Theorem 6.4, Lemma 6.5). L pp. 162–163 also give the half-radius and its rate. The cosh transform and ray criterion have local derivations.
- Six Tau Ceti declarations under `TauCeti/` in `Analysis/ODE/Maximal.lean` 130,251, `Analysis/Complex/Conformal/Rouche.lean` 339, `Analysis/Complex/HolomorphicFunctions/Montel/Basic.lean` 65, `Probability/BrownianMotion/WienerMeasure.lean` 272 and `Probability/Process/Filtration/AmbientNullAugmentation.lean` 50.
- Ten Mathlib declarations under `Mathlib/` in `Probability/BrownianMotion/Basic.lean` 302, `Probability/Process/Adapted.lean` 107, `Probability/Process/Filtration.lean` 270, `Probability/Process/Stopping.lean` 73,446, `Topology/Connected/Basic.lean` 502, `Topology/Instances/ENNReal/Lemmas.lean` 151, `Analysis/SpecialFunctions/Arsinh.lean` 54, `Analysis/Complex/Schwarz.lean` 249 and `Analysis/Complex/Liouville.lean` 46.
- 46 supplier references resolved to 25 sections on main. No upward edge, new supplier gap, changed fingerprint or change outside the folder. Probability is marked core.
- Targeted build passed. Direct elaboration gave only 20 admission warnings. All 38 `#check @` signatures retained their binders. None of 20 admissions closed by `rfl`, `infer_instance` or `simp`. No matching pinned theorem. The two marked sanity checks use other targets.
- The stronger statement and the coupling application also elaborated with the supplier’s carrier definitions specialized directly to the pins. The PR description matches the three added files. Three form checks concern TeX delimiters, TeX commands and the roadmap import.
- Filed text: none found.

```text
depcheck: 159 roadmaps, 1118 edges, 0 problem(s)
sections: 0 finding(s) against c11bd46dc781 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ChordalSchrammLoewnerEvolution §1.1 | yes | yes | 62–100, lifetime, causality, joint survival and collision |
| 1.1 | ChordalSchrammLoewnerEvolution §1.2 | yes | yes | 102–133, inverse, spatial derivatives, tip and expansions |
| 1.1 | ChordalSchrammLoewnerEvolution §2.1 | yes | yes | 190–220, stopped inverse observations |
| 1.2 | ChordalSchrammLoewnerEvolution §1.1 | yes | yes | 62–100, lifetime, causality, joint survival and collision |
| 1.2 | ChordalSchrammLoewnerEvolution §2.2 | yes | yes | 229–257, scaled Wiener law and hull events |
| 1.2 | StochasticCalculus §0.2 | yes | yes | 355–380, predictable versions |
| 1.2 | StochasticCalculus §0.3 | yes | yes | 454–462, ambient null sets and completion transport |
| 1.2 | StochasticCalculus §0.4 | yes | yes | 477–489, continuous hitting times |
| 1.2 | StochasticCalculus §1.3 | yes | yes | 732–736, filtered increments |
| 1.2 | StochasticCalculus §2.2 | yes | yes | 897–917, maximal bounds and convergence |
| 1.2 | StochasticCalculus §2.3 | yes | yes | 981–993, sampling with uniform integrability |
| 1.2 | StochasticCalculus §2.4 | yes | yes | 1026–1034, local martingales |
| 1.2 | StochasticCalculus §3.3 | yes | yes | 1389–1401, Brownian L² integral |
| 1.2 | StochasticCalculus §3.4 | yes | yes | 1428–1446, localization and stopped integrals |
| 1.2 | StochasticCalculus §5.1 | yes | yes | 1780–1804, open-domain Itô, real and imaginary parts |
| 1.2 | StochasticCalculus §7.1 | yes | yes | 2518–2526, strict inverse on usual basis via §0.3 |
| 2.1 | StochasticCalculus §1.3 | yes | yes | 732–736, filtered increments |
| 2.1 | StochasticCalculus §2.2 | yes | yes | 897–917, maximal bounds and convergence |
| 2.1 | StochasticCalculus §2.3 | yes | yes | 981–993, sampling with uniform integrability |
| 2.1 | StochasticCalculus §2.4 | yes | yes | 1026–1034, local martingales |
| 2.1 | StochasticCalculus §3.3 | yes | yes | 1389–1401, Brownian L² integral |
| 2.1 | StochasticCalculus §3.4 | yes | yes | 1428–1446, localization and stopped integrals |
| 2.1 | StochasticCalculus §4.1 | yes | yes | 1585–1602, continuous bracket and square compensation |
| 2.1 | StochasticCalculus §5.1 | yes | yes | 1780–1804, open-domain Itô, real and imaginary parts |
| 2.1 | StochasticCalculus §5.5 | yes | yes | 1893–1928, adapted Lévy characterization |
| 2.1 | StochasticCalculus §7.1 | yes | yes | 2518–2526, strict inverse on usual basis via §0.3 |
| 2.2 | StochasticCalculus §1.4 | yes | yes | 759–769, sublinear growth by inversion |
| 2.2 | StochasticCalculus §2.2 | yes | yes | 897–917, maximal bounds and convergence |
| 2.2 | StochasticCalculus §2.3 | yes | yes | 981–993, sampling with uniform integrability |
| 2.2 | StochasticCalculus §2.4 | yes | yes | 1026–1034, local martingales |
| 2.2 | StochasticCalculus §4.1 | yes | yes | 1585–1602, continuous bracket and square compensation |
| 2.2 | StochasticCalculus §6.1 | yes | yes | 1964–2002, restart at finite stopping times |
| 2.2 | StochasticCalculus §6.2 | yes | yes | 2076–2099, almost sure level hitting |
| 2.2 | StochasticCalculus §7.2 | yes | yes | 2538–2555, Brownian representation and finite-clock extension |
| 2.3 | StochasticCalculus §4.1 | yes | yes | 1585–1602, continuous bracket and square compensation |
| 2.3 | StochasticCalculus §5.1 | yes | yes | 1780–1804, open-domain Itô, real and imaginary parts |
| 2.3 | StochasticCalculus §7.2 | yes | yes | 2538–2555, Brownian representation and finite-clock extension |
| 3.1 | ChordalSchrammLoewnerEvolution §1.2 | yes | yes | 102–133, inverse, spatial derivatives, tip and expansions |
| 3.1 | ChordalSchrammLoewnerEvolution §1.3 | yes | yes | 135–157, nested increments and slit |
| 3.1 | ChordalSchrammLoewnerEvolution §4.3 | yes | yes | 452–466, measurable tip for κ≠8 |
| 3.1 | ChordalSchrammLoewnerEvolution §5.1 | yes | yes | 470–503, generation and rectangle for every tip |
| 3.1 | ChordalSchrammLoewnerEvolution §5.2 | yes | yes | 505–546, path law and trace away from eight |
| 3.2 | ChordalSchrammLoewnerEvolution §1.2 | yes | yes | 102–133, inverse, spatial derivatives, tip and expansions |
| 3.2 | ChordalSchrammLoewnerEvolution §2.1 | yes | yes | 190–220, stopped inverse observations |
| 3.2 | ChordalSchrammLoewnerEvolution §5.1 | yes | yes | 470–503, generation and rectangle for every tip |
| 3.2 | ChordalSchrammLoewnerEvolution §5.2 | yes | yes | 505–546, path law and trace away from eight |

Downstream use: Fixed-point phases and trace consequences (Summary, §§2.2 and 3.1), 6 clauses: fixed z∈ℍ and κ>0 under scaled Wiener law → ChordalSchrammLoewnerEvolution §§1.1, 2.2; T=∞ iff κ≤4 and R*>0 iff κ<8 almost surely → §2.2 `phases`; every tip avoids by positive distance below eight or hits at T from eight → §3.1 `trace_phases`; area zero below eight → §3.1 `area_zero`; every relative hull equals the visited interior at all times from eight → §3.1 `no_pockets`; existence and density above eight → ChordalSchrammLoewnerEvolution §4.3 and §3.1 `dense_trace`.

Downstream use: Left passage (Summary and GaussianFreeFieldSLE4Coupling §4.2, README lines 345–352), 5 clauses: 0<κ<8, fixed z∈ℍ, any almost-sure tip choice → §3.2 `passage`; eventual vertical side → §3.2 `side_iff`, `stable_side`; completed event and normalized integral → §§2.1, 3.2 `angle_law`, `passage`; at four T=∞ and angle limit at ordinary infinity → §§1.1, 2.2 `before_top`, `survives_four`; probability 1−arg(z)/π → §2.3 `prob_four`. The specialization elaborated with no measurability assumption on the choice.

Downstream use: Radius transform at four (PR description and §2.3), 4 clauses: z∈ℍ, R₀=2y and terminal infimum → §1.1; eternal survival with positive limiting radius → §2.2; Brownian exit clock and independent continuation under the product law → §2.3 `angle_four` and StochasticCalculus §7.2; every b≥0 and the normalized cosh quotient → §2.3 `radius_four`.

Overlap check: read GaussianFreeFieldSLE4Coupling (#10939, README lines 345–352, 421–427, consumes this roadmap’s survival, angle and passage), ChordalConformalRestriction (#10685, shares the flow and tip owned by ChordalSchrammLoewnerEvolution), ChordalSchrammLoewnerEvolution (also owns driver, law, hull and real marks), PositiveSelfSimilarMarkovProcesses (main and #6810), GrowthFragmentations, GrowthFragmentationSpinesAndIntrinsicArea and BrownianSnakeExcursions (distinct lifetimes and clocks). StochasticCalculus owns the general time change. The marked height clock and SLE interior phases belong here.

Source independence: 19 passages compared with 3 sources, including the opening, clock localization, scale substitution, radius transform and ray argument. No shared expression or reused materials found. S has 4 of 10 locator groups counting ranges once per mention, L 3, RS 2 and Bonanno 1. S has no contents page. Its full sequence Theorem 1 → Theorem 2 → Lemma 3 → proofs differs from the layers forced by §§1.2, 2.1–2.2 and 3.1–3.2. L’s contents and RS’s headings also differ. Bonanno’s file was unavailable.

Research link: Schramm (2001), S pp. 3–6, applies the κ=6 passage probability to critical triangular-lattice percolation. Rohde and Schramm (2005), RS §6, use fixed-point swallowing to distinguish SLE phases. The field coupling in #10939 uses eternal survival at four.

Scope: mainstream mathematics — Probability. Publisher records verify [Schramm, ECP 6 (2001)](https://doi.org/10.1214/ECP.v6-1041), [Rohde–Schramm, Annals of Mathematics 161 (2005)](https://annals.math.princeton.edu/2005/161-2/p07) and [Aru, PTRF 163 (2015)](https://link.springer.com/article/10.1007/s00440-014-0597-1) for passage, phases and the conformal-radius diffusion. Lawler supplements these. No author or repository owner matches igor-kortchemski. Layer 1 uses pinned ODEs through ChordalSchrammLoewnerEvolution.

## Not verifiable

- Bonanno, `InteractingSLE/Frozen/SLE8/ContinuousTrace.lean`, line 22 at bd7b80b, was unavailable through the sources service at the cited GitHub URL. No target uses that trace existence result.

## Source issues

- **Error** in S at Theorem 2, p. 3: the source includes κ=0 in a formula dividing by κ; it should require 0<κ<8, treating the vertical slit separately; affects a stated result.
- **Misprint** in S at Theorem 2, p. 3: the source gives 1/2+x/‖z‖ at κ=8/3, exceeding one at 1+i; it should give (1+x/‖z‖)/2; affects nothing.
- **Misprint** in S at Lemma 3, p. 4: the source puts the swallowed point in a bounded component of the union of line and trace; it should use the complement of that union; affects the proof.
- **Misprint** in L at §3.2, p. 163: the source sends the marked point to infinity in the first angle limit; it should send time to infinity with the mark fixed; affects nothing.
- **Error** in L at Theorem 3.2.4, p. 165: the source says the angle reaches zero almost surely below eight; it should say it reaches either endpoint, each having probability 1/2 at κ=4 and z=i; affects the proof.
- **Gap** in L at Theorem 3.2.4, p. 166: the source leaves lifetime divergence at κ=4 to a drift comparison without the requisite estimate; it should justify divergence, for example by the stopped log-modulus bound in §2.2 of the roadmap; affects the proof.
- **Error** in L at Theorem 3.2.4, p. 167: the source gives 2a−1/2 as the limiting absolute speed for all κ>4, negative at κ=12; it should give max(2a−1/2,0); affects the proof.

## For the human reviewers

- README lines 434–437 cite Bonanno’s endpoint comparison. The cited GitHub file could not be classified by the sources service. Verify its statement and any reuse against the repository licence.
- L, README lines 428–430, is an online manuscript on Lawler’s own page. No publication status was established for this version.
