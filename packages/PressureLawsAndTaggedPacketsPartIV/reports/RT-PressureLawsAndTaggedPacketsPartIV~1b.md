<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44102#issuecomment-8009807829 -->
Red team round 1 pass b (claude) of c10d5f7

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (6 of OAI26RHE, 6 of OAI26lib), none shared beyond what the mathematics forces; largest share OAI26lib, 165 of 174 locators (99 distinct files); it has no table of contents, and against its folders (Flow, DeskTheory, Analytic, Rectangle, Wind) Layer 3 draws on three and Layers 2 and 4 on two each: independent; against OAI26RHE §§3.4.18–3.4.34, 3.5, 3.9 the sections are not in one-to-one order.

**Research link:** The setups built here are the instances of the interface classes of PressureLawsAndTaggedPackets that the OpenAI manuscript (2026) and its Lean library use towards packet estimates and the zeros of L-functions of elliptic curves over ℚ; this rests on the README's Summary and on OAI26RHE Theorem 3.24 and §3.4, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose Lean files I opened for every headline (exists_laws, harvest, rebates, gaussian_of_place, weight_eq_mass). Field: number theory. 5.10(g), (h) rest on Tau Ceti's multivariate t law. No author of a source matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The definition of a lab in 2.2 names ten laws and states two, so "kit", "the setup of a kit" and the statements 2.3(a) and 4.12(a) about every kit are not determined by the roadmap

   An implementer who reads 2.2 cannot tell what a kit is: a kit is a lab at none and at every finite place, and a lab is given (in the bullet *Labs and kits* of 2.2, line 119) by "the laws base (cost(h, x, 0) = C_w(x)), prod, pull, mono, free, convex, anchor (independence of the legitimate anchor), exact, shallow and diff (DT/Lab.lean, Lab)". Only base and anchor are stated. The other eight are not the laws of the same names of PressureLawsAndTaggedPacketsPartII 1.3: they are laws on pairs of a configuration and a tape, and exact, shallow and diff have no counterpart there at all. The most plausible wrong model, a "lab" that is any real function satisfying base and anchor, is excluded by nothing in the text, and for it 2.3(a) ("the flow of the setup of every kit satisfies the flow laws") has no reason to hold: the route of 2.3(a) itself says the flow laws come "from the laws of the costs … and of the labs". The Conventions say a T2 statement "is exact"; 2.3(a)–(d), 2.12 and 4.12(a) are exact only for a reader who opens the library. The filed text (board issue 40900, §2) describes a lab informally ("a lab at a flavour prices reels under tests"); stating it precisely is what the roadmap owes, and it stopped half way.

   I opened the structure at OAI26lib lean/OAI/NumberTheory/RankCircuits/DeskTheory/Lab.lean (Lab; Tape.Mix; Legit). The smallest repair is one sentence per law in that bullet, in the roadmap's own words; what the structure asks, for pairs legitimate at the anchor h, is:

   - *prod*: cost(h, prod(x, y), w∘pr₁ + u∘pr₂) = cost(h, x, w) + cost(h, y, u);
   - *pull*: the cost is unchanged when x and w are pulled back along a bijection;
   - *mono*: cost(h, x, w) ≤ cost(h, x + y, w + u) when both pairs are legitimate;
   - *free*: cost(h, x + record(p, f), w) = cost(h, x, w) when x holds f at p;
   - *convex*: for s ∈ [0, 1], Mix_s(x, y, z) on configurations and the mix of tapes that interpolates the depths of equal queries, cost(h, z, r) ≤ (1 − s)·cost(h, x, w) + s·cost(h, y, u);
   - *exact*: adding a query (d, l, f) does not raise the cost when x holds f at core(h) and at core(d);
   - *shallow*: adding (d, l, f) does not raise the cost when w has (e, l, f) with d ≤ e;
   - *diff*: adding (d, l, f − g) does not raise the cost when w has (d, l, f) and (d, l, g).

   Two further definitions of 2.2 are of the same kind and are settled by the same repair: mobility (bullet *Ready reels and stations*, line 118) is defined through "the library's relation Match", which has neither a statement nor a file there (the route of 2.3(a) names DT/Recover.lean for matches), and the hot lab (line 122) through "the library's translator". For each, either state the relation, or say in the definition that it is taken from the library as it stands, with its file and declaration, and add it to the Boundaries bullet that lists what is the library's and not stated here; that bullet today covers "intermediate objects" of routes only, not objects that definitions of this roadmap depend on. I did not open the files of Match and the translator, so I do not prescribe their wording.

**Summary.** One finding (P2), three small corrections and two format notes. The finding is that the definition of a lab, on which kits, the setup of a kit and every "for every kit" statement rest, names ten laws and states two. Every numerical witness, every supplier citation, every pinned declaration and every source locator I opened holds; no statement was found false; the filed text is carried without departure.

## C01 — The Summary presents Parts XI and XII among later parts "planned to build" on this roadmap, while this roadmap takes statements from both

The first paragraph of the Summary (line 3) says the roadmap serves "the later parts of that family, PressureLawsAndTaggedPacketsPartV to PressureLawsAndTaggedPacketsPartXII, which are planned to build packet estimates on these instances", and the suppliers sentence (line 13) names neither. But 1.1(c) and five clauses of 1.1(f) are cited from PressureLawsAndTaggedPacketsPartXI §0.15, and the box bounds of 4.8(c) from PressureLawsAndTaggedPacketsPartXII §0.4(b) (both verified at their open heads, both earlier in the merge order, lines 64 and 63 against 537). A reader of the Summary gets the direction of supply wrong for two of the roadmaps it names, and neither is "planned": both have their text. It would be enough to add to line 13 "PressureLawsAndTaggedPacketsPartXI the shift invariance and entropy calculus of flows, PressureLawsAndTaggedPacketsPartXII the count of integers in a Hartley box", and in line 3 to say that the other parts of the family take these instances as the hypotheses of their packet estimates.

## C02 — core(d) and sites are used throughout 2.2 and in the Conventions with no pointer to where they are defined

The Conventions define send(d, f) = record(core(d), f) and attribute configurations to PressureLawsAndTaggedPacketsPartII 1.2 and costs to its 1.3; 2.2 speaks of "the site 0", "some site core(d)" and "core(h)". Sites, the point 0 and core(r) = (r, 0) are defined in PressureLawsAndTaggedPacketsPartII 1.1 (its heading "Sites, steps and mixes"; I read it in that package's design), which no sentence, needs line or contract of this README names. Add "sites, 0 and core(r) (PressureLawsAndTaggedPacketsPartII 1.1)" to the Conventions bullet on configurations and to the contract "From TauCetiRoadmap.PressureLawsAndTaggedPacketsPartII"; 1.2 of that roadmap already needs its 1.1, so no new edge arises.

## C03 — The Check "The integers" of 4.8 says the least radius of a tiling of ℤ is 1, which holds only because the definition asks ρ ≥ 1

In the Check of 4.8 (line 397), "the least radius of a tiling of ℤ is 1, attained by [0, 1)" reads as a geometric fact, but [−1/2, 1/2) is a tile inside the ball of radius 1/2; the value 1 is the floor ρ ≥ 1 that the definition of a tiling imposes (line 370). As written the sentence tests nothing about r_ℚ. Say so: "the least radius the definition allows is its floor 1, attained by [0, 1); without the floor, [−1/2, 1/2) would give 1/2".

## N01 — A Mathlib name without its namespace in the added unit for LowRankRandomizedAndTensorApproximation

The needs line of `additions/width-increment-cone.md` cites Mathlib `stdGaussian`; the declaration is `ProbabilityTheory.stdGaussian` (the same line writes `ProbabilityTheory.stdGaussian_map` in full).

## N02 — Downstream consumers are described as written, though several have no text yet

"PressureLawsAndTaggedPacketsPartV builds its decks on …", "PressureLawsAndTaggedPacketsPartX builds on …" and "ActivationOfProjectedProducts … are written on the sections named" describe roadmaps whose board packages hold a filed target and no README. Their filed targets do cite the sections named (sampled: Parts V and X, ObstructionToMixingPartII, SimultaneousFeasibilityOfPrices, RestrictionSpacesOfStationsPartIV). Wording such as "is filed to build on" would say what a reader can check.

## Running table: Suggested.lean declarations

No section `variable` is in force in the file (all binders are in the signatures); the elaborated signatures supplied with this review were compared with the README clause for each. I ran no Lean.

| Declaration | README | Instances tried and values | Result |
| --- | --- | --- | --- |
| `IsPeriodSource` | 3.5(b) | p_n = n on ℕ>0, δ = 1/4, t = k + 1/2: distance 1/2 > δ, not a source; D·log p: below | matches README; positivity is a conjunct |
| `isPeriodSource_mul_log` | 3.5(b) | D = 2, t = 20, δ = 0.1: window 20952.2 < p ≤ 23155.8 holds 227 primes, least 20959 (recomputed); p ∈ G prime gives log p ≥ log 2 > 0, so `hG` is needed for positivity (p = 1 would give period 0) | true; README generality |
| `exists_colour_period_cover` | 3.5(e) | I empty: `hcol` is false (atTop is proper), vacuous; δ > p_a: one window suffices; route recomputed at p_a = 1, δ = 0.4, y = 0.1, x′ = 0.2: |x′ − y − e| < δ/4 + δ/4 | true; n does not depend on M, as README |
| `Mom`, `dir`, `slopeOf` | 5.10 | ‖dir x‖² = 1 + ‖x‖²; slopeOf(dir x) = x; p_∗ = 0 gives junk 0, weighted by max(p_∗, 0) = 0 in every use | real bodies |
| `angularConst` | Conventions, 5.10 | (2π)^(−(d+1))·(1/2)·Γ((d+2)/2)·(4π)^((d+2)/2) = Γ((d+2)/2)·π^(−d/2): d = 0..8 gives 1, 0.5, 0.31831, 0.23873, 0.20264, 0.18998, 0.19351, 0.21165, 0.24638 | precedence of `-((card:ℝ)+1)/2` and `-r^2/(4π)` read as intended |
| `angular` | 5.10 | d = 0: unit mass at the point (volume of a 0-dimensional Euclidean space is the Dirac mass, density 1); d = 1: density (1/2)(1 + x²)^(−3/2), total 1 | matches |
| `cutOut` | 5.10 | A = ∅: all slopes; A = {0}: all slopes; A = {p ↦ p_∗}: none | matches |
| `lintegral_angular` | 5.10(b) | d = 0, g = 1: right side √(2π)·∫₀^∞ t·e^(−t²/2)/√(2π) dt = 1; general d: bracket (2π)^(−d/2)∫u^(d+1)e^(−u²/2)du equals c_d | true |
| `angular_eq_multivariateT` | 5.10(g) | t density at ν = 2, S = I/2: Γ((d+2)/2)/((2π)^(d/2)·2^(−d/2))·(1 + ‖x‖²)^(−(d+2)/2) = c_d·‖dir x‖^(−(d+2)); `multivariateTMeasure 0 ((1/2)•1) 2` is nonzero since 2 > 0 and I/2 is positive semidefinite (definition read at the pin) | true |
| `angular_cutOut` | 5.10(h) | A = {0}: both sides 1; A = {p_∗}: both 0; d = 1, K = [−1, 1] (forms ±p₂ − p_∗): left 1/√2 = 0.707107, right √(2π)·√2·√(π/2)/(2π) = 0.707107 | true; not one tactic from `lintegral_angular` (null hyperplanes) |
| additions: `card_mul_measure_le_of_tiling`, `measure_le_card_mul_of_tiling` | Sieve §0.12 | ℤ, T = [0,1), ρ = 1, B = [0,N]: N − 1 ≤ N and N ≤ N + 3; T = [0,2): uniqueness fails and 4·2 ≤ 7 would be false | true; left invariance suffices in a commutative group |
| addition: `tendsto_gaussianWidth_union_smul_sub` | LowRank §3.6 | N = ∅: both sides w(U′) − w(U); N = {0} in ℝ, U = {−1}, U′ = {±1}: difference constant 0.398942, formula 0.797885 (so 0 ∉ N is needed); `gaussianWidth` at the supplier is ∫ ⨆ over the subtype, the max for the nonempty finite sets used | true |

Headline theorems (from the Summary): pressure laws; harvest and rebates; Gaussian coupons; sectors. The first three and 5.11, 5.10(f) are not statable at the pins and are named as such in the module docstring with the missing carriers; the sector headline is stated by `lintegral_angular`, `angular_eq_multivariateT`, `angular_cutOut`. No padding found: none of the five theorems follows from the library in one step.

## Running table: README targets

| Target | Instances tried, values on each side | Result |
| --- | --- | --- |
| Conventions | toll(3,0) = toll(3,−1) = 1.098612, toll(3,2) = 0.122068; W(log 10) = log 210 = 5.347108; c₀ = 1, c₁ = 1/2, c₂ = 0.318310 | all correct |
| 1.1 | (b) with s′ < s: (a) gives 0, formula would give (s′ − s)e < 0; ℤ/3: f(1−1) = 1, f(1−2) = 0 with f(1) = f(2) = 0; (d) third clause from the second with u shifted by −x ≤ exact(d − x, f); (e) convexity uses starts (s, s′ + x), allowed by the convex law of PressureLawsAndTaggedPackets §1.8; every clause compared with the base roadmap's §§1.6–1.8 and with OAI26lib Flow/Motion.lean | sound |
| 2.2 (o) | tick(atTop) ≤ atTop; A₀, A₁ partition [0, ∞), exactly one in slow, set {now ∈ A} in tick(atTop) and not in atTop; credits: additive B forces m = B, zero credit not tight when B(x) > 0; m′ ≥ m, m′(x) ≥ m(x) + ε, m(0) = 0 | sound |
| 2.2 (a), (c); 2.3; 2.12 | weight(∅) = 1, weight({H}) = 0 with H = e₁ (q₁ is the horizontal coordinate, base roadmap §1.1); statements against OAI26lib exists_estate, Estate.traffic, Estate.grading, exists_laws | sound as outlines; see R01 for the definitions |
| 3.4 | 10 < p ≤ 20: log 46189 = 10.740497, ratio 1.074050 against limit 1; y ≤ x: 0 = max(0, y − x) | sound |
| 3.5 | (a): |t − x_i p_i| ≤ p_i/Q < ε; empty I: Tau Ceti's theorem has no nonemptiness hypothesis, y ≤ Q⁰ gives y = 1; (c): three terms ε/3 each, L ≥ 1 when R = 0; (d), (e) recomputed | sound |
| 3.6 | j > 0: overlap e_j, mesh p^(−j) log p; j < 0: overlap e₀, mesh log p, bound p^(−m); step 3 limit: tube upper end plus (b − a)/(2η) = e^t(1 + η² + η/2); step 4 from the sensor clause with wt·Σr_v ≥ r | sound |
| 3.7 | p = 2, N = 10: err = 0.071773; uniform mesh: log 1.1 = 0.095310 to log(2/1.9) = 0.051293 | sound |
| 4.8 | ℚ(i): Hartley matrix ((1,1),(1,−1)), det −2, 4 = |−4|; pairing identity expanded; disc: 2π against 2πe = 17.079468 and exp(2gv − 1) = 2π; #I = 1: 2 ≤ 4.132731; upper bound from Γ(m+1) ≥ (m/e)^m, lower from n! ≤ e·n·(n/e)^n (equality at n = 1) | sound; C03 |
| 4.9 | free(1) = gauge₀(1) = −1/2; Γ′(2) = 1 − γ = 0.422784; B = 2(r_K + p) as in OAI26lib gaussian_of_place | sound |
| 4.12 | each interface traced to 2.3, 2.12, 3.6(c), 3.7(b), 4.9(b) and base roadmap §5.8 (WAPI, Laws, Harvest, Rebates give Destruction) | sound |
| 5.10 | (a) recession direction with p_∗ = 0 contradicts compactness; interior by strict inequalities since faces are nonzero and the cone has interior; (b) c_d ≥ 0.18998 (minimum at d = 5) ≥ 10^(−(d+2)); (c) n = d + 1 in ArithmeticTensorProductFormulaPartII §1.4(g) gives c_d; (d)–(h) recomputed; interval mass 1/√2, without √(2π) it would be 0.282095 | sound |
| 5.11 | ι empty: one normal −H, entropy log#α; K = [−1, 1], two labels: 0.490129 | sound |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes, open head | yes | the four order facts, flows, the eight flow laws, nonnegativity |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §0.15 | yes, open head | yes | (a) shift invariance, (c) entropy calculus, (d) triangular law, for every flow with the flow laws |
| 2.2 | PressureLawsAndTaggedPackets §§1.1, 1.5, 1.8, 1.9 and 2.1 | yes | yes | scenes, worlds, flow laws, setups and their ports, world rules and WAPI |
| 2.2 | PressureLawsAndTaggedPacketsPartII 1.2 and 1.3 | yes, the package's design on the board | yes | configurations with Mix_t; the cost class with pf; core is in its 1.1 (C02) |
| 2.2 | PressureLawsAndTaggedPacketsPartIII 1.1, 1.2 and 4.9 | yes, the package's design on the board | yes | 1.1(c) compactness, arenas and Arenas for C, 4.9(d) WAPI holds |
| 2.3 | PressureLawsAndTaggedPackets §§1.8, 2.2, 2.3, 2.4 and 2.5 | yes | yes | the four classes, weight and chamber |
| 2.3 | PressureLawsAndTaggedPacketsPartII 1.2, 1.3; PressureLawsAndTaggedPacketsPartIII 1.1, 1.2 | yes | yes | diag and cert are laws of 1.3 |
| 2.3 | MetricUltraproductsOfNormedRings §4.3 | yes, open head | yes | compactness of profiles |
| 2.3 | ArithmeticTensorProductFormula §1.1 | yes, open head | yes | w(S) with the factor √(2π), w(∅) = 0 |
| 2.12 | PressureLawsAndTaggedPackets §2.5; PressureLawsAndTaggedPacketsPartIII 1.2, 4.9 | yes | yes | Laws is defined in §2.5 |
| 3.5 | DiophantineApproximationAndTranscendence §0.4 | yes, main | yes | names `TauCeti.simultaneous_dirichlet` |
| 3.6 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.2, 2.3, 2.5 and 2.6 | yes | yes | Tag, rule (ix), quiet clause, image desk, sensor clause, Harvest with the constant 100 |
| 3.6 | PressureLawsAndTaggedPacketsPartIII 3.6, 3.7, 3.8, 4.9 | yes | yes | overlaps e_(j′) at unramified p, PrismAPI holds, 4.9(a), (c) |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 | yes, main (under ShortGRH) | yes | Frobenius elements |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 1.10, 2.2 and 2.7 | yes | yes | Rebates with tag and multi |
| 3.7 | PressureLawsAndTaggedPacketsPartIII 3.6, 3.7, 3.8, 4.9 | yes | yes | |
| 4.8 | PressureLawsAndTaggedPackets §§1.10, 2.8 and 2.12 | yes | yes | span(g) in §2.8; r_F is defined in §2.12 |
| 4.8 | PressureLawsAndTaggedPacketsPartXII §0.4 | yes, open head | yes | (b), the same two hypotheses |
| 4.8 | SieveMethodsAndPrimePatterns Layer 0 (§0.12) | the layer on main; §0.12 is this package's addition, id free (last unit 0.11a) | yes | reviewed below |
| 4.9 | PressureLawsAndTaggedPackets §§1.10, 1.11, 2.5, 2.8 and 2.12 | yes | yes | marker clause, Gaussian, edge |
| 4.9 | PressureLawsAndTaggedPacketsPartIII 3.6 | yes | yes | (b): every number field, p > n |
| 4.12 | PressureLawsAndTaggedPackets §§2.11 and 5.8 | yes | yes | Destruction; §5.8 takes WAPI, Laws, Harvest, Rebates |
| 4.12 | PressureLawsAndTaggedPacketsPartII 1.13; PressureLawsAndTaggedPacketsPartIII 1.3, 4.9 | yes | yes | 1.3(c) |
| 5.10 | PressureLawsAndTaggedPackets §§1.1, 1.2 and 2.4 | yes | yes | Λ as the image under (g, r) ↦ (√(2π)/r)g |
| 5.10 | ArithmeticTensorProductFormula §1.1; ArithmeticTensorProductFormulaPartII §1.4 | yes, open heads | yes | 1.4(g) density |
| 5.10 | StandardDistributions §§10.4 and 11.1 | yes, main | yes | chi law; multivariate t |
| 5.10 | LowRankRandomizedAndTensorApproximation Layer 3 (§§3.1, 3.6) | §3.1 on main; §3.6 is this package's addition, id free (last unit 3.5) | yes | reviewed below |
| 5.11 | PressureLawsAndTaggedPackets §§1.1, 1.5 and 2.4; PressureLawsAndTaggedPacketsPartIII 4.9 | yes | yes | third clause of Angular |

The two layer-level needs items (4.8, 5.10) and the unsigned form of the Part II and Part III ids were settled in the last repair report as not actionable while the cited texts are not on main; the reasons given hold (the ids are still free on main, and Parts II and III are board packages), so I do not raise them again.

The two added units: each belongs to its supplier and layer (the Sieve unit continues the lattice-point counts of 0.11a; the width unit continues 3.1), is stated at the supplier's generality, follows the form of the layer's last unit, cites no source and derives its statement from Mathlib declarations I found at the pin (`ZLattice.covolume_eq_measure_fundamentalDomain`, `ZSpan.isAddFundamentalDomain`, `MeasureTheory.measure_biUnion_finset`, `MeasureTheory.measure_biUnion_finset_le`, `ProbabilityTheory.stdGaussian_map`, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`), carries no record line and no gap. Neither statement was found in Mathlib, Tau Ceti or another roadmap; ArithmeticTensorProductFormula §1.2(c) is the special case of one far point, as both texts say. All five Checks of the units were recomputed (table above).

Dependency check:

    depcheck: 102 roadmaps, 446 edges, 0 problem(s)

Section check:

    sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 12 of `Suggested.lean` and 3 of the additions; README targets read: 13 sections with all clauses, every line of the README.
- Numerical witnesses recomputed: about 30, all correct (toll, W(log 10), c_d for d ≤ 8, the window at t = log 10, the 227 primes and the least prime 20959, err at N = 10, the ℚ(i) determinant, the disc and interval volumes, 1 − γ, 1/√2, 0.282095, 0.490129, the five Checks of the additions).
- Checks tested: 30 in the README and 5 in the additions; none false; one that tests nothing (C03).
- Pinned declarations opened: 32 Mathlib and 4 Tau Ceti names (every name of the README's contracts except the basic carriers `ConvexOn`, `Multiset`, `EuclideanSpace`, `WithLp.toLp`, `Nat.Prime`, `MeasureTheory.Measure.withDensity`, which the elaborated file uses), all present with the stated content (`InnerProductSpace.volume_ball`, `Chebyshev.tendsto_theta_div_atTop`, `integral_rpow_mul_exp_neg_mul_rpow` with p = 2, q = d + 1, b = 1/(4π), `TauCeti.simultaneous_dirichlet` for every finite index type, `TauCeti.Probability.multivariateTMeasure` and its two theorems).
- Sibling citations checked: 28 rows above, all found and all stating what is used.
- Locators verified: OAI26RHE, all 16 printed locators (Theorem 3.24 p. 122; 3.4.18 p. 200; 3.4.24 p. 209; 3.4.30 p. 222; 3.4.31 p. 223; 3.4.34 p. 228; §3.5 p. 231; Definition 3.141 and 3.9.2.1 p. 288; 3.9.2.4 and Definition 3.144 p. 290; Definition 3.145 p. 291; 3.9.2.5 p. 293; 3.9.2.6 p. 295; 3.9.2.7 p. 297; 3.9.2.8 p. 300), and what the README says of each (Chebotarev and the places with Frobenius σ⁻¹ in 3.4.24; the Schreier refinement and the valuation ring R/(p) in 3.4.31; K Galois inside F, real and complex cases, bands (p_j, 2p_j), bits and sampling in §3.5; the cone and mass of Definition 3.141). OAI26lib: 28 files read at commit 25d68c0 through the sources service (Flow/Motion; DeskTheory Clock, Credit, Roll, Ready, Capital, Budget, Lab, Kit, Traffic, Estate, Laws, Sweep, Shadow, Bloom, InverseSum; Analytic PNT, Tiling, Box, RMSVol, Gaussian, Step; Rectangle/Probe/Rebate; Wind Sector, Faces, Angular, Mass, Fresh): the declaration names the README cites for these files (about 140) are all present, and the statements of Sweep (3.5), Motion (1.1), Shadow (3.6(a)), Bloom, Step, Tiling (4.8(a), (b)), Gaussian (4.9(a)), Angular and Fresh agree with the README.
- Ownership: searched main and the open heads by object (angular measure, source of periods, tight credit, the Hartley determinant, slope sector, tiling of volume, chamber weight, fresh sector): no second owner. Parts XI and XII each state part of the flow calculus and the box count and say its subject is this part's; this roadmap, later in the order, cites them, which is the settlement the merge order asks.
- Policy: no `set_option`, no `lemma`, no pull-request number, no machine path in the README, the Lean file or the additions; the change touches only the package folder.
- Filed text: 11 sections compared (and the scope, conventions and the two additions); departures: none. Citations carried as `cited:` (1.1(c), (f) to Part XI §0.15; 4.8(c) to Part XII §0.4(b); the prime number theorem to Mathlib) state the filed statements unchanged; the two filed additions are written as the units of Sieve §0.12 and LowRank §3.6, each at least as general as filed.

## Not verifiable

- The library files not opened (among them DeskTheory Current, Grading, Probing, Crown, Aperture, Sensors, Translator, Watch, Sees, Recover, Palette, Pitch, Offer, Sky, Hush, Soil, Graft; Analytic Alphabet, Certificate, Scan, Factor, Gauge, ExpAvg; the other Rectangle files; Wind Chart, Radial, Polar, Tilt, Width, Rect): their declaration names and the steps of the T2 routes of 2.3, 3.6(b), 3.7 and 4.9 were not checked against the text.
- The counts "78 files", "22 under RP", "47 files", "eleven of them the tactic RC/Cash": not recounted.
- That the collection's development builds: nothing was built, as the README says of itself.
- Parts II and III were read in their designs on the board; their section ids may still move when they are packaged.

## Source issues

- none

Source independence: 12 passages compared with 2 sources (6 of OAI26RHE, 6 of OAI26lib), none shared beyond what the mathematics forces; largest share OAI26lib, 165 of 174 locators (99 distinct files); it has no table of contents, and against its folders (Flow, DeskTheory, Analytic, Rectangle, Wind) Layer 3 draws on three and Layers 2 and 4 on two each: independent; against OAI26RHE §§3.4.18–3.4.34, 3.5, 3.9 the sections are not in one-to-one order.

Research link: The setups built here are the instances of the interface classes of PressureLawsAndTaggedPackets that the OpenAI manuscript (2026) and its Lean library use towards packet estimates and the zeros of L-functions of elliptic curves over ℚ; this rests on the README's Summary and on OAI26RHE Theorem 3.24 and §3.4, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection, whose Lean files I opened for every headline (exists_laws, harvest, rebates, gaussian_of_place, weight_eq_mass). Field: number theory. 5.10(g), (h) rest on Tau Ceti's multivariate t law. No author of a source matches the pull request's author.

## For the human reviewers

- **Licence.** `exists_colour_period_cover` has the statement of `Sweep.cover` in openai/math, lean/OAI/NumberTheory/RankCircuits/DeskTheory/Sweep.lean, with other names; `Mom`, `dir`, `angular` share names with EllipticRank/Apex/Wind. The manifest records Apache-2.0.
- **Licence.** Both sources are unrefereed and machine-written, fetched from the publisher's repository under the class author-page.
- **Not tested.** 28 of roughly 99 cited library files were opened; the rest of OAI26lib was not compared for wording.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c10d5f7af0ff28d649519e357bb8d2e5f5910c20", "job": "RT-PressureLawsAndTaggedPacketsPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
