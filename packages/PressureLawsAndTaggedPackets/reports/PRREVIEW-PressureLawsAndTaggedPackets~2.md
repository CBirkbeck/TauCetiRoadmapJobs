# Review of PressureLawsAndTaggedPackets (pull request #7656 at 4300cfd)
**Verdict:** accepted

**Summary.** No blocking finding remains: the earlier omission of the tag rule is repaired, and the source sample, analytic normalizations and supplier interfaces checked here support the stated targets. There is one small correction to the description's generated merge-order block and no format notes. Human review of the adaptation of formal-library declarations remains appropriate.

## C01 — The generated merge-order block still omits RankAndOrderOfVanishing

The description's prose now correctly says that RankAndOrderOfVanishing (#7620) must merge first, but its `<!-- merge-order -->` block still lists only “#3027 (VonNeumannAlgebras) → **this pull request** (#7656).” Add #7620 to that block. The dependency is concrete: §2.11, line 658, and §3.8, line 986, of `TauCetiRoadmap/PressureLawsAndTaggedPackets/README.md` consume its §4.1. That section exists at #7620's head and supplies the stated uniform prime count. This is the remaining part of the previous C01; the prose repair already informs readers of the dependency.

## Verified sound

Previous review, finding by finding:

- R01 repaired: README line 29 says “Under the world rules and the tag rule”; `Suggested.lean` line 37 says “under WAPI (the world rules and the tag rule, §2.1)”. Both now agree with §2.1 and §5.8.
- C01 partly repaired: the description now says “RankAndOrderOfVanishing (#7620) must merge first”; the generated block remains as recorded above.
- C02 repaired: §3.3, line 794, explicitly qualifies its pointer “moment_mellin, for Galois `K`”. Its independent Mellin calculation remains for every number field.
- N01 repaired: the OAI26lib reference, line 1454, specifies “at commit `25d68c0`”.

The following computations test definitions, interfaces and theorem normalizations. Rows testing an interface do not assert that the interface has an instance. Numerical checks of explicit formulas are consistency checks, not proofs of the zero statements.

| statement | instances tried | left/construction | right/requirement | result; change |
| --- | --- | --- | --- | --- |
| 1.1 cells | point model; cut at zero | two projections at a zero cut sum to 0 | identity projection is 1 | Excluded by the cut restriction; none |
| 1.2 Λ | rank zero; slab (1,2) | rank zero: 0; slab mass 1/2, moment log 2 | 0; μ=1/2, ℓ=0.693147 | Agree; none |
| 1.2 normalization | half-space above c=2 | √(2π)E[g⁺]/2=1/2 | 1/c=1/2 | Agree; none |
| 1.3 point model | cuts with c positive/negative | projections at 0 are (1,0)/(0,1) | sum 1; product 0 | Laws hold in this test; none |
| 1.4 ghosts/depth | p=2,3; k=0 | ξ ghosts (0,−2)/(0,−24); no depth inequalities at k=0 | p−p=0; p−p^p; empty conjunction | Agree; none |
| 1.5 hits and tags | k=0; n=0; identity carrying | empty depth test; branch⁰=whole ring; implication P→P | Hit true; Tag true; Carries reflexive | Agree; none |
| 1.6 recoverability | one exact read at depth 1 | available for d≤1 | equality of that read determines its map | Agree; none |
| 1.7 flow rebate | empty request; one request of depth 0 under flow laws | empty sum 0; weight·(0−0)=0 | rebate 0 | Agree; none |
| 1.8 flow laws | empty test; zero-depth exact read | Q(empty)=0; 0≤Q(exact 0)≤0 | Q(exact 0)=0 | Consistent; none |
| 1.9 setup tags | order 0; smaller subband | branch⁰=whole ring; fewer quantified inner bands | tag true; inherited tag | Agree; none |
| 1.10 batches | one lane; ℚ(i), signal i | h=ht, e=entropy; Hartley coordinates ±1 | Cube iff e^w≥2 | Agree; none |
| 1.11 edge/target | reference band | edge=0.318257084; target_Q=0.050896665 | target_Q(i)=0.098843677 | Recomputed definitions; none |
| 2.1 rules | h=d=0; k=0 | required ghost norms ≤1; empty precision list | W entries have norm ≤1; true | Free and zero-precision cases agree; tag rule remains separate |
| 2.2 probing | m=k in incremental bound | (k−m)(mass·a+moment·b)=0 | no incremental cost | No subtraction mismatch; none |
| 2.3 grading | singleton alphabet; constant map | log 1=0; H(constant)=0 under flow laws | full entropy desk has e=0; kernel loss 0 | Consistent; none |
| 2.4 Angular | N empty, {e₁}, {−e₁} | weights 1,0,1; flank fees 1,0 | Gaussian first moment; empty/full positive chamber | Agree; none |
| 2.5 sensors | zero certificate functions; E_a(1), E_a(x) | θ; 1; 1/a | θ; normalized exponential moments | Agree for a>0; none |
| 2.6 harvest | empty entry family | μ=ℓ=breadth=0 | 0≤ht | Consistent with grading; none |
| 2.7 rebates | A=(1,2), r=1; B=(2,3); order 0 | overlap(A,A)=1/2; overlap(A,B)=0; tag fee 0 | μ_A=1/2; disjoint overlap 0 | Agree; none |
| 2.8 coupons | g=0,1; empty lane set | span=2,4; log singleton=0 | even spans; all lane sums 0 | Definition checks agree; admissible g remains ≥10 |
| 2.9 seed gate | m=L=a=1; b=(1,3/2) | rate=1/3; scale inequalities 1≤1≤2 | μ_b=1/3; fit ratio 1.5≤1.7 | Agree; none |
| 2.10 engines | K=ℚ(i); one owner with two embeddings | owner fibre size 2 | n_K=2 | Compatible; ℚ's singleton embedding cannot meet this design |
| 2.11 caps/coarse | m=0 in Caps; x=0 in prime bound | tag loss mℓ=0; prime error 1 | untagged cap; C≥1 | Allowed boundary cases; none |
| 2.12 packets | m=1,8,3 | discFactor=1,1,4 | dyadic/non-dyadic branches | Agree; none |
| 2.13 caps | ℚ(i) Hartley lattice; N=1 ball | covolume 1·2=2; interval volume 2R | √abs(d)=2; bound √(2πe)R≈4.133R | Correct determinant and inequality; none |
| 3.1 degree/theta | ℚ, J=ℤ, y=0, move x=2 | degree 0; moved degree −log2+log2=0 | invariant degree; weights e^(−π),e^(−4π) | Degree invariant, weight need not be; none |
| 3.2 charge/xi | s=0,1 | polynomial factor s(s−1)=0 | xi=pole at both endpoints | No fake endpoint zeros; none |
| 3.3 Mellin | ℚ, s=2 | ζ(2)/(2π)=π/12 | 2⁻¹Γ_ℝ(2)ζ(2)=π/12 | Agree; none |
| 3.4 entire completion | ℚ at s=0,1,2 | xi=1/2,1/2,π/6 | 2⁻¹ times completion=1/2,1/2,π/6 | Correct scale; none |
| 3.4 pole | ℚ(i), ℚ(√−3), ℚ(√2) | 1/8; 1/12; 0.440686794 | 2^(r₁+r₂−n)hR/w | Agree; none |
| 3.5 zero equivalence | a hypothetical zero β<1/2; cleared poles | reflected real part 1−β>1/2; xi endpoints positive | half-plane condition excludes reflection; no endpoint zero | Both directions use supplied symmetry; none |
| 3.6 spectrum | first rational zero; ℚ(i), s=2 | abs(ρ)abs(1−ρ)=1/4+14.1347²; factor 0.050660592 | denominator positive; 1/(2π²) | Correct multiplicities/normalization; none |
| 3.7 explicit formula | x=1; ℚ, x=1/2 | all zero summands 0; RHS −0.046899239 | RHS 0; terms −0.346573590+0.430486388−0.130812036 | Endpoint exact; interior agrees with stated Check |
| 3.7 arch/ramp | x=.37; ℚ(i), x=1/3 | arch₁=−0.658955681; ramp=log2/6 | x log x+(1−x)log(1−x); 0.115524530 | Agree; none |
| 3.8 effective primes | x=0 | abs(θ(1)−1)=1 | C e⁰(1+0)²=C | Requires C≥1, as stated; none |
| 4.1 glass/kernel | x=y; common shift u | numerator x−x=0; shift factors e^u e^(−u)=1 | glass(x,x)=0; invariant kernel | Agree; none |
| 4.2 glass formula | x=y=1 | glass=0 | every displayed term 0 | Agree; none |
| 4.3 diagonal | ℚ(i), reference band | −2L(2/3)=0.395374708 | 4 target=0.395374708 | Agree; none |
| 4.3 negative controls | ℚ, reference band; ℚ(i), (1,3) | 0.068234141; extra ramp log2/6 | 2 target_Q=0.101793330; kernel decrement log2/3 | Both restrictions matter; none |
| 4.4 zero criteria | real test exponent 1/4 | g=e^(t/4)≥0; transform residue +1 at 1/4 | lower bound holds; upper subexponential bound fails | Real-zero exception correctly placed; none |
| 5.1 shelves/amounts | D=10, refBand; t empty | .1≤1,1.5≤10,.1≤.5; energy=pairSum=0 | shelf true; total amplitude m | Agree; none |
| 5.2 merge | cyclic Galois group of order 2, c_i=c_j=0 | expected 2·[σ_i=σ_j]=2·1/2=1 | c_i c_j c_K+(1−c_i c_j)=1 | Correct averaging normalization; none |
| 5.3 shadow | t empty, m=1 | 0≤kernel(A,A)/2+H+η | law with energy=pairSum=0 | Empty case is weaker than height theorem; none |
| 5.4 shadow gives zeros | c=0,1,−1/n | Q≥−Bt; K≥−Bt; K≤nBt+(n+1)E | lower rational bound; two-sided field bound | Correct signs, no Galois input; none |
| 5.5 fading gives shadow | n·excess≤down+H, dev≤V | C·dev·energy≤CV·energy | shadow constant CV≥0 | Limit inequality preserves direction; none |
| 5.6 nonnegative height | harmonic weights, frequency 0; finite cancellation | energy=a_N/H_N→0; probe(0)=1; residual=0 on cancelled ordinates | surviving inequality 0≤2H | Zero frequency retained; none |
| 5.7 calibration | ε>0; n=2; short complex band | H=−2ε<0; down/n=m²target | shadow requires H≥0 | Contradiction has correct scaling; none |
| 5.8 destruction | compositional route; m=0 cap | caps for m=0; coarse→fade→shadow→Z(ℚ) | calibrated and P(1/2), under WAPI/Laws/Harvest/Rebates | All inputs named; none |

- Coverage: all 44 numbered sections, opening/conventions/ownership text, 41 Lean declarations and 8 headline theorem signatures read; no roadmap on the base, no removed record, no outside-folder changes, and `core = true`.
- Source sample: all 15 seeded sections compared with OAI26lib's cited definitions/statements, including API Setup/Angular, WAPI Rules/TagRules, Local Rebates, Caps.caps, Explicit.explicit, PNT.effective, Shadow.project/shadow/close and Line.Shadow.line; OAI26RHE §§3.6.11–3.6.12, Definition 3.135 and §3.8 read at printed pp. 266–273 and 287–288.
- Pinned library comparisons: TauCeti `Analysis/LaplaceTransform/Meromorphic.lean:191`, `NumberTheory/LFunctions/DedekindZeta/Riesz/ExplicitFormula.lean:244`, `NumberTheory/NumberField/CanonicalEmbedding/TraceDual.lean:255`, `NumberTheory/LFunctions/Zeros/RiemannHypotheses/HalfPlane.lean:32,54`; these supply the general inputs, not this roadmap's charge/kernel/shadow statements.
- Supplier audit: the citation table below resolves every numbered external prerequisite; the prime-count supplier was read at #7620 head 8f1df4a, the others on main. Dependency and section checks both passed.
- Lean: direct elaboration succeeded with exactly eight `sorry` warnings; all 41 `#check @name` probes and two downstream-use examples elaborated. No binder loss was found. Neither `rfl` nor `simp` closed any of the eight sorried theorems.
- Automatic checks: the worker reports every check passed, including targeted build, dependency, section and supplier-gap checks; no failed check was set aside.
- Filed text: none found.

Headline coverage: the measure completion, its ERH bridge, indicator explicit formula, short-band diagonal identity, two-sided and one-sided zero criteria, and both shadow theorems are stated in Lean. Caps, fading, shadow extraction, calibration and destruction are named in the module docstring with the missing scene/world/setup/interface carriers. No substitute proposition stands in for those carriers.

Downstream use: shadow implies ERH and nonnegative height, 4 clauses: field → Mathlib NumberField; shadow and its quantifiers → §5.3/Lean Shadow; zeros → §5.4/Lean Shadow.zerosOnLine and §3.5 bridge; height → §5.6/Lean Shadow.height_nonneg. The two Lean use examples compose these interfaces without an additional hypothesis.

Downstream use: explicit formula for indicator weights, 4 clauses: number field and degree → Mathlib; weighted zeros → §§3.2, 3.5–3.6/Lean Spectrum; cutoff 0<x≤1 → Lean explicit_formula binders; gamma and prime terms → §3.7/Lean arch and ramps. All appear in the acceptance theorem.

Downstream use: destruction, 5 clauses: setup → §1.9; WAPI and pressure/harvest/rebate hypotheses → §§2.1, 2.5–2.7; caps → §2.13; coarse-to-calibration → §§5.2, 5.5–5.7; rational prime count → §§5.4, 3.8 and RankAndOrderOfVanishing §4.1(b). Its carriers are not at the pins; the docstring records that limitation.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | RankAndOrderOfVanishing §4.1 | #7620, 8f1df4a | yes | uniform C on y≥1 |
| 2.11 | RankAndOrderOfVanishing §4.1 | #7620, 8f1df4a | yes | definition of P(σ) |
| 3.4 | LFunctions §1.2 | main, line 295 | yes | independent place parameters; Euclidean dual |
| 3.4 | LFunctions §3.5 | main, line 675 | yes | continuation and residue normalization |
| 3.4 | ZerosOfLFunctions §0.2 | main, line 145 | yes | analytic pole clearing |
| 3.5 | ZerosOfLFunctions §0.2 | main, line 145 | yes | order comparison, nonzero at cleared poles |
| 3.5 | RiemannHypothesisStatementsAndConsequences §§9.3, 9.5 | main, lines 594, 806 | yes | Records bullet, ERH |
| 3.6 | ZerosOfLFunctions §§5.6a, 6.5 | main, lines 1178, 1627 | yes | summable ordinates, exclusion of edges |
| 3.7 | ZerosOfLFunctions §1.4 | main, line 338 | yes | gamma logarithmic derivatives |
| 3.7 Check | ZerosOfLFunctions §5.6 | main | yes | rational reciprocal-zero sum |
| 3.8 | RankAndOrderOfVanishing §4.1 | #7620, 8f1df4a | yes | clause (b), RH implies P(1/2) |
| Scope, 3.7 comparison | RiemannHypothesisStatementsAndConsequences §8.4a | main, line 177 | yes | Riesz explicit formula, also pinned |
| Scope, 3.7 comparison | ClassicalArithmeticCompletion §5.0 | main | yes | admissible class-character weights |
| Scope, 4.4 comparison | PositivityOfDirichletSeriesWithKernels §§6.3, 6.4 | main, lines 149, 175 | yes | Landau, including one-sided sign |
| Scope | GeneralizedRiemannHypothesisFromWindowBounds §§5.1, 5.2 | main, lines 821, 846 | yes | Dirichlet GRH and RH targets |
| Scope | AnalyticNumberTheoryPartI §2.42 | main | yes | abelian-field ERH reduction |

Dependency output:

```text
depcheck: 65 roadmaps, 232 edges, 0 problem(s)
```

Section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankAndOrderOfVanishing (#7620 at 8f1df4a)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: read ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, RiemannHypothesisStatementsAndConsequences, GeneralizedRiemannHypothesisFromWindowBounds, ZerosOfLFunctions and LFunctions from the closest-roadmap lists, plus ClassicalArithmeticCompletion and PositivityOfDirichletSeriesWithKernels. Owners: LFunctions owns theta inversion/completed zeta; ZerosOfLFunctions owns zero location and summability; RiemannHypothesisStatementsAndConsequences owns ERH and Riesz formulas; RankAndOrderOfVanishing owns P(σ); ClassicalArithmeticCompletion owns admissible-weight formulas; PositivityOfDirichletSeriesWithKernels owns Landau. The present charge, band kernels and shadows are different objects. ZerosOfEllipticLFunctions treats tent sums and elliptic completions, not these band kernels. Repository object searches revealed no second owner of the latter objects.

Source independence: 20 selected passages compared with 2 source works (the 15 sampled sections and §§3.3, 3.4, 4.1, 4.3, 5.6); no copied prose found. OAI26lib has the largest share: 44 of 57 source citation occurrences within numbered sections, counting a citation group once. Its file organization and OAI26RHE's contents were compared: the manuscript puts calibration before its zeta/prime-count sections, whereas this roadmap places the needed analytic statements before shadows; its setup/interface split is also independent. Dependencies §§3.4→3.7→4.2→4.3 and §§4.4→5.4→5.6 force the analytic order. Lean structural reuse is referred below.

Research link: OAI26RHE §3.6.11 and §§3.7–3.8 use the band-pairing calibration and Dedekind-zero estimates toward the manuscript's elliptic and symmetric-power claims. OAI26lib's DES/Response.lean supplies the conditional destruction route. These are unrefereed OpenAI (2026) sources; the roadmap does not claim their missing interface instances.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by…”) covers the published-mathematics, personal-mathematics and fit tests for openai/math's RankCircuits development. Field: analytic number theory. Sources are OpenAI's 2026 preprint and repository, not refereed venues; neither credits CBirkbeck as author. The lowest layer uses finite-dimensional Gaussian measures and native number-field carriers, and the analytic layers use pinned Tau Ceti results.

## Not verifiable

- The external OpenAI Lean development was read as source, not rebuilt against its own toolchain; this review makes no independent certification of that development's proof closure.
- Automated semantic library matching timed out; object searches and the pinned declarations listed above supplied the duplication audit instead.

## Source issues

- **Misprint** in OAI26RHE at §3.6.11, printed p. 267: the source says multiplying its completed Dedekind function by s−1 makes it entire and reflection invariant; it should be multiplied by s(s−1), clearing both poles; affects nothing. The roadmap uses the correct factor in §3.4, as does the manuscript's §3.7, p. 286.

## For the human reviewers

- `TauCetiRoadmap/PressureLawsAndTaggedPackets/Suggested.lean:307` and `:314` adapt OAI26lib's Analytic/DES/Shadow.lean definitions of down and Shadow. Confirm that openai/math's licence permits this adaptation; the source files inspected have no licence header.
