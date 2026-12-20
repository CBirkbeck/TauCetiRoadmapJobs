# Review of RankAndOrderOfVanishingForRationalEllipticCurves (pull request #7620 at 06b5cfb)
**Verdict:** accepted

**Summary.** Accepted, with no findings: the bridge between the three readings of the order of a Dirichlet series, the Euler product over `Nat.Primes`, the two rank statements, modularity in coefficient form (Fricke normalisation included), the prime count with one constant and the deduction of the rank equality all check out against the pinned libraries, the supplier roadmaps on main and the cached sources. Every Check value recomputes as stated. There are two small corrections (the description's Dependencies sentence lists no roadmap; 4.1 (c) re-derives a bound that GeneralizedRiemannHypothesisFromWindowBounds §6.4 already states) and one format note, none blocking. The scope rests on maintainers' decision 1, and a licence question is left to the human reviewers.

## C01 — The description's Dependencies sentence promises a list of supplier roadmaps and gives none

The sentence "Dependencies (the roadmaps the README cites by name and section, and what they in turn need; the Lean imports none of them)." is followed by no roadmap. A reader of the description cannot tell what the roadmap rests on. Every supplier is on main, so the list could be given in one line: "Dependencies, all on main: EllipticCurveModularity Layers R29.3, R29.4 and R29.6; EllipticCurvePeriodsAndModularParametrizations §§3.2–3.4 and 3.7; EllipticCurves Layers 3 and 6 and §7.3; RiemannHypothesisStatementsAndConsequences §§9.2 and 9.9; GeneralizedRiemannHypothesisFromWindowBounds §5.2; ArithmeticStatisticsPartVI Layer 4 in Checks only."

## C02 — 4.1 (c) derives again a prime count that GeneralizedRiemannHypothesisFromWindowBounds §6.4 already states

GeneralizedRiemannHypothesisFromWindowBounds §6.4 (on main) states `θ(x) − x = O(√x log² x)` with no hypothesis. It gets this from RiemannHypothesisStatementsAndConsequences §9.9 at `σ = 1/2` and its own §5.2. Item 4.1 (c), line 599, reaches the same bound again through (b) and §5.2. The Scope list (line 921) names only §5.2, so the unconditional count appears to have two routes and no named owner. `P(1/2)` is that bound with one constant on `[1, ∞)`, by the step on `[1, y₀]` already in the route of (a). Citing GeneralizedRiemannHypothesisFromWindowBounds §6.4 in (c), on its *Needs:* line and in the Scope list, with that step kept, would leave one owner of the bound.

## N01 — Three Checks use sections that their *Needs:* lines do not list

These Checks use sections that the *Needs:* lines leave out:

- The third Check of 1.2 (line 218) uses the entire extension of 2.2 and the nonzero value `L(1)` from EllipticCurvePeriodsAndModularParametrizations §3.4.
- The first Check of 5.1 (line 669) uses the order 1 of 37a1 from that §3.4.
- The first Check of 5.4 (line 759) also uses that order.

Elsewhere the README marks such uses "for a Check only". The same marking would complete these three *Needs:* lines; none of the added items creates a cycle.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 independence, finite order, divergence | `a(n)=n!`; `a=δ₀`; `a≡1` | `σ_a=+∞`, series `≡0`, order ⊤; `σ_a=−∞`, series `≡0`; ζ orders −1 at 1, 0 at 0, 1 at −2 | holds | none |
| 1.2 (a): (M) ⇒ (C) and (V_τ) for all τ | `a≡1`, `z₀=0` | (M) n=0 by ζ; (C) on ℂ∖{1}; every convex U ⊇ {0} ∪ {Re>τ} contains pole 1, so (V_τ) is vacuous | holds | none |
| 1.2 (b), first clause | prime indicator, `z₀=2` | (C) n=0 since P(2)>0; (M) fails: log(1/(s−1)) singularity at 1 is neither bounded nor ≥ c/(s−1) | holds; hypothesis needed | none |
| 1.2 (b), second clause, τ ≥ σ_a | 11a1, τ=0 and τ=3/2, z₀=1 | τ=0: no pair, (V₀) holds for every n; τ=3/2: pair (ℂ,L), L(1)≈0.2538, n=0 only | holds; τ ≥ σ_a needed | none |
| Lean (M), (C), (V_τ) vs README | binders of the three defs | (C) = Tau Ceti IsContinuationOn: open, preconnected, meets Re>σ_a, agrees there; (V_τ) binders match line 172 | match | none |
| 2.1 coefficients, Euler product | 11a1 at 2, 11 | #Ẽ(𝔽₂)=5, a₂=−2; inverse of 1+2T+2T² gives 1,−2,2,0,−4; a₁₂₁=1 vs −10 by good recurrence; factors 8/13, 121/120 | holds | none |
| 2.1 junk-value Check | 11a1 at p=2,3,7,13 | #Ẽ=5,5,10,10, all ≡0 mod 5; a_p≡2 mod 5 for p≡1 mod 5, so Σ abs(a_n)/n diverges, E.LSeries 1=0 | holds | none |
| 2.2 L-functions | E.LSeries; truncated function | E.LSeries =0 on Re<1, ≠0 at 2: not entire; truncation has the Euler product but jumps at 1 | holds | none |
| 2.3 RI, Upper, Lower | rk=ℵ₀; 389a1 | frk=0; Lower true, Upper and RI false; (−1,1): 1+1=2=−1+1+2; (0,0) on curve | holds | none |
| 2.4 Lean equivalence | WeakBSD fields at pin | fields = (C) at z₀=1, n=finrank; HM at σ=3/2; MW from fg_point_of_numberField; 1.1 independence | holds | none |
| 3.1 coefficient form | 11a1; 32a2 at 2; 37a1 at 37 | c(4)=(−2)(−2)−2·1=2=a₄, c(121)=1; t₂=0, v₂=5; t₃₇=−1, v₃₇=1 | consistent with (ii) | none |
| 3.1 Fricke normalisation | Mathlib privateSlash, W_N | factor N·(Nz)^(−2)=N^(−1)z^(−2); W_N²=−N·I acts by N²·N^(−2)=1; slash without det gives f=N²f | holds; variant excluded | none |
| 3.2 modularity route | trivial character, weight 2 | Tau Ceti iff: coeff ≠0 ⇔ v_p(N)=max(1,v_p(cond))=1; atkinLehnerNormalizer N 2=1; 11a1 Fricke −1, sign +1 | holds | none |
| 4.1 prime count | y=1, 2; σ=1/2, 1 | y=1: 1 vs C; y=2: 1.3069 vs 4.0542·C; log² form gives 0 at y=1; P(1) with C=log 4 | holds | none |
| 4.1 Lean hypothesis | ZeroFreeRightOf at pin | body: order ≤0 right of σ; ζ meromorphic, pole order −1 allowed; = "no zero with Re s>σ" | match | none |
| 5.1 Rad ⇒ RB, ZF | 37a1; −L′/L; pole at 1 | x·L′/L(1+x)→1, clause for r≤1; −L′/L → −1 fails at c=1/2; pole → −1 fails r=0, c=−1/2 | holds | none |
| 5.2 completed function | L at −k; Γ(0); 11a1 | Λ(−k)=wΛ(2+k)≠0, 1/Γ(−k)=0; Γ(0)=0 forces Λ(0)=0 on ℂ; √11/(2π)=0.52786, Λ(1)≈0.13399 | holds | none |
| 5.3 vs library `Arithmetic` | definitions side by side | library: ∀E RankBound ∧ EllipticRH ∧ Radial, no hypothesis; here P(1/2) → …, ZF for RH (equivalent by 5.2) | weaker, as README says | none |
| 5.4 short model | 37a1 | X=4x, Y=8y+4 maps every integer point checked to y²=x³−16x+16; 4(−16)³+27·16²=−9472; (0,0)↦(0,4) | holds | none |
| 6.2 scaling direction | y²=x³+x/16+1/64 | u=1/2: a₄·16=1, a₆·64=1; u=2: a₄=1/256; 4a₄³+27a₆²=31/4096≠0 | holds | none |
| 6.3 (c) Lean | hypotheses and route | hA, hS, hP; uses 3.2, 6.1, 6.2, 2.4; simp, rfl, infer_instance each fail on all 7 theorems | holds; not padding | none |
| Description, Dependencies sentence | text vs README | sentence lists 0 roadmaps; README cites 6 roadmaps, all on main | incomplete | C01 |
| 4.1 (c) vs supplier | GRHFWB §6.4 | §6.4: θ(x)−x=O(√x log² x) unconditional; 4.1 (c) = same bound with one constant | second route | C02 |
| Needs of 1.2, 5.1, 5.4 | Checks at lines 218, 669, 759 | use §2.2 and ECPMP §3.4 values; Needs lines omit them | unlisted | N01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1, 3.2 | EllipticCurveModularity Layer R29.4, *The bad factors and all Dirichlet coefficients* | yes | yes: local polynomial at every prime, completion-to-ℚ_ℓ transport, recurrences | |
| 2.1 | EllipticCurveModularity Layer R29.6, *Elliptic coefficient summability* | yes | yes: summable on Re s > 3/2 | |
| 2.2, 2.4, 5.2 | EllipticCurveModularity Layer R29.6, *Continuation and the functional equation* | yes | yes: entire Λ, Λ(s)=wΛ(2−s), w=±1 | |
| 3.2 | EllipticCurveModularity Layer R29.3, *The newform of an elliptic curve* | yes | yes: F_E of level N_E, integer coefficients, trivial character | |
| 3.2 | EllipticCurveModularity Layer R29.6, *The three equivalent modularity formulations* | yes | yes: A_n(F)=a_n(E) for all n, unconditional | |
| 2.1, 2.2 | EllipticCurvePeriodsAndModularParametrizations §3.2 | yes | yes: product over primes of 𝓞_K, nonvanishing, positivity | |
| 2.2, 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.3 | yes | yes: convex continuations; entire one over ℚ | |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes: analytic rank, finite order | Checks also read its values |
| 5.2 | EllipticCurvePeriodsAndModularParametrizations §3.4 | yes | yes: 11a1 order 0, leading value ≈ 0.2538419 (its first Check) | Check only; √11/(2π)·0.2538419 ≈ 0.52786·0.25384 ≈ 0.1340, as 5.2 says |
| 2.4 | EllipticCurvePeriodsAndModularParametrizations §3.7 | yes | yes: weak assertion over K | |
| 2.3, 6.3 | EllipticCurvePeriodsAndModularParametrizations, worked examples `389.a1`, `5077.a1` | yes | yes: ranks 2 and 3 | Checks only |
| 3.2 | EllipticCurves Layer 3 | yes | yes: Hasse bound | |
| 2.4 | EllipticCurves Layer 6 | yes | yes: Mordell–Weil | |
| 2.4 | EllipticCurves §7.3 | yes | yes: statement of BSD over ℚ | realised by `WeierstrassCurve.WeakBirchSwinnertonDyer` |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.2 | yes | yes: ZeroFreeRightOf | |
| 4.1 | RiemannHypothesisStatementsAndConsequences §9.9 | yes | yes: at ℚ, θ(x)−x=O(x^σ log² x), constant independent of σ | |
| 4.1 | GeneralizedRiemannHypothesisFromWindowBounds §5.2 | yes | yes: RiemannHypothesis as a theorem | §6.4 also states the count (C02) |
| 2.4, 5.3, 5.4 | ArithmeticStatisticsPartVI Layer 4, *Heegner logarithm and low rank* | yes | yes: analytic rank ≤ 1 gives same algebraic rank over ℚ | Checks only |

- Downstream use: 2.4, `internalRankStatement_iff_meromorphicRankStatement`, 7 clauses: E elliptic → Mathlib; RI → 2.3 (IsLFunction 2.2, Euler product Conventions); HM → 2.3; weak predicate → Tau Ceti `WeierstrassCurve.WeakBirchSwinnertonDyer`; L-function existence → 2.2 from EllipticCurveModularity Layer R29.6; Mordell–Weil → Tau Ceti `WeierstrassCurve.Affine.fg_point_of_numberField`; order comparison → 1.2.
- Downstream use: 6.3 (c), 9 clauses: ArithmeticJointStatement → 5.3 (5.1); ShortModelJointStatement → 5.4 (3.1, Tau Ceti `WeierstrassCurve.shortCurve`, Mathlib `WeierstrassCurve.VariableChange`); P(1/2) → 4.1; RI, HM → 2.3; weak predicate → Tau Ceti; modularity → 3.2 (EllipticCurveModularity R29.3–R29.6, Tau Ceti newform API); Upper → 6.1; Lower → 6.2 (Mathlib `WeierstrassCurve.exists_variableChange_isShortNF`, Tau Ceti `WeierstrassCurve.smul_shortCurve`, `WeierstrassCurve.Affine.Point.addEquivVariableChange`, Mathlib `Module.le_rank_iff`); weak predicate and HM → 2.4.
- Downstream use: consumers of RI (rank zero iff `L(1) ≠ 0`; RI from the joint statements), 3 clauses: RI → 2.3; IsLFunction → 2.2; rank → Mathlib `Module.rank`. Both probe statements elaborate against the module.
- Source locators checked against the cached texts: OAI26BSD 17 (Theorems 1.1–1.3, Section 1, §1.1, p. 4, p. 11, Theorems 12.1, 13.6, 14.3, 15.1, Corollaries 16.1–16.9; page markers equal printed pages); OAI26RHE 2 (Theorem 1.1 p. 1, Corollary 1.4 p. 3); OAI26lib 43 declaration names in 23 files; OAI26CC 4 (`BSD.lean`, `BSD.json`).
- Library declarations opened at the pins: 72 names elaborated by `#check`, 10 printed, among them Tau Ceti `TauCeti.ZeroFreeRightOf` (`Analysis/Meromorphic/ZeroFree.lean`), `WeierstrassCurve.WeakBirchSwinnertonDyer` (`BirchSwinnertonDyer/Statement.lean`), `HeckeRing.GL2.Newform.qExpansion_coeff_prime_ne_zero_iff`; Mathlib slash (`ModularForms/SlashActions.lean`), `Chebyshev.theta` and `Chebyshev.theta_le_log4_mul_x` (`NumberTheory/Chebyshev.lean`).
- Cross-roadmap citations resolved on main: 18 (table above). None of them is to an open revision, and no open pull request drops any of them.
- Dependency check: `depcheck: 53 roadmaps, 180 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7aa8c96fd2d4`. All automatic checks passed. `Suggested.lean` elaborates with `sorry` as its only warning (7 theorems). `#check @name` for all 24 declarations matches the README's generality; no binder is lost.
- One-tactic probe (`simp`, `rfl`, `infer_instance` in place of each `sorry`): closes none of the 7 theorems. No `set_option`, no sorry'd data, `metadata.toml` has `core = true` for `math.NT`. No hidden or bidirectional characters.
- Copy check: 8-word runs of the README and `Suggested.lean` against 27 cached texts share only titles and Lean formula fragments.

Overlap check: read EllipticCurveModularity, RiemannHypothesisStatementsAndConsequences, EffectiveClassNumbers and CMRankZeroConverse (the closest lists), with RankZeroOneBSDPartII and GeneralizedRiemannHypothesisFromWindowBounds (on main) and TateShafarevichFiniteness (open); shared: the attached newform (owner EllipticCurveModularity, cited), prime counts under a zero-free half-plane (owner RiemannHypothesisStatementsAndConsequences §9.9, cited), the unconditional count (owner GeneralizedRiemannHypothesisFromWindowBounds §6.4, see C02), the low-rank theorem (owner ArithmeticStatisticsPartVI, cited), and 5077a1's rank-3 data (EffectiveClassNumbers states it; used here only in a Check, citing EllipticCurvePeriodsAndModularParametrizations); nothing else shared.

Source independence: 9 passages compared by eye with 4 sources (2.1 against OAI26BSD §1.1; 5.2 against OAI26RHE p. 1; 5.3 against OAI26BSD p. 4; 6.2 and Scope against OAI26BSD pp. 2 and 11; 3.1, 4.1, 5.1, 5.4 against their library files), plus 8-word runs of the whole folder against 27 texts, none shared; largest share OAI26lib, 19 of 39 citation groups; contents compared with OAI26lib's folder layout and with OAI26BSD's Parts I–II and Chapter 16: independent, the layer order being forced by the *Needs:* lines of 2.x, 5.x and 6.x.

Research link: Layers 5–6 deduce the rank part of the Birch–Swinnerton-Dyer conjecture (Birch and Swinnerton-Dyer 1965) from joint statements carried by OAI26BSD Theorems 1.2–1.3 and OAI26RHE Theorem 1.1 (2026). Layer 3 is the modularity theorem (Wiles 1995; Breuil–Conrad–Diamond–Taylor 2001), and Layer 4 von Koch's prime count. Rests on OAI26BSD p. 1 and the README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for the joint statements, the radial bound and both rank-statement forms, carried only by github.com/openai/math (OAI26BSD, OAI26RHE, OAI26lib, OAI26CC; unrefereed; built on its arithmetic tensor geometry, OAI26BSD p. 11). Field: number theory. Author OpenAI, not CBirkbeck. Lowest rung: pinned Mathlib and Tau Ceti.

## Not verifiable

- The venues of Wiles 1995 and Breuil–Conrad–Diamond–Taylor 2001 were taken from OAI26BSD's citations on p. 1, not opened; they bear only on the Research link line.

## Source issues

- none

## For the human reviewers

- Scope: the joint statements, the radial bound and both rank-statement forms have no refereed source. They rest on maintainers' decision 1 for github.com/openai/math, and the README's References mark all four sources "not refereed".
- Licence: in `Suggested.lean`, `MeromorphicRankStatement`, `InternalRankStatement`, `HasEulerProduct`/`IsLFunction`, `RadialBound` and `IsModularInCoefficientForm` restate the bodies of OAI26CC `WeakBSD` (Apache-2.0 header) and of OAI26lib `MainStatement`, `IsLFunction`, `HW.Radial`, `Atlas`/`StrongAt` under other names. The OAI26lib files carry no licence header, and the repository's licence was not read.
- 4.1 (c) and 6.3 (b) take `RiemannHypothesis` as a theorem from GeneralizedRiemannHypothesisFromWindowBounds §5.2, which rests on a formal proof, not on refereed literature. The Lean headline 6.3 (c) keeps `P(1/2)` as a hypothesis.
