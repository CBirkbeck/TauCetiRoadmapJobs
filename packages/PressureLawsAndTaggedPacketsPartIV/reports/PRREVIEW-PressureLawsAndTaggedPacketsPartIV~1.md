# Review of PressureLawsAndTaggedPacketsPartIV (pull request #8422 at 3406cbf)
**Verdict:** accepted

**Summary.** Accepted: no statement, Check or supplier citation was found false or unsupported. Every numerical witness recomputes, the five `Suggested.lean` theorems say what 3.5(b), 3.5(e), 5.10(b), 5.10(g) and 5.10(h) say, and the two supplier additions (LowRankRandomizedAndTensorApproximation §3.6, SieveMethodsAndPrimePatterns §0.12) are true, general and elaborate. There are two small corrections, both non-blocking: one clause of 3.4(a) is already in Mathlib, and one line would reconcile Part I's names for the family's parts. There is also one format note. The human reviewers have one licence fact to read.

## C01 — Part I gives the instances proved here to a "planned PressureLawsAndTaggedPacketsPartII", and this roadmap says nothing to reconcile the two numberings

At its open head, PressureLawsAndTaggedPackets says in two places (Downstream consumers, and Scope and ownership) that a planned PressureLawsAndTaggedPacketsPartII would prove the pressure laws, harvest, rebates and Gaussian coupons. Those are 2.12, 3.6, 3.7 and 4.9 here. The open PressureLawsAndTaggedPacketsPartII is about costs. It and PressureLawsAndTaggedPacketsPartIII each have a Boundaries bullet explaining that Part I groups the parts under other names; this roadmap's Scope and ownership does not. A reader coming from Part I can therefore look for these instances in the wrong roadmap. One Boundaries bullet would fix this, for example: "PressureLawsAndTaggedPackets assigns these instances to a planned 'PressureLawsAndTaggedPacketsPartII'; in the family's numbering in twelve parts they are 2.12, 3.6, 3.7 and 4.9 here." The lasting repair is in Part I's own text.

## C02 — The second clause of 3.4(a) is already in Mathlib at the pin

The clause says that for x < y, every large t has a prime with t + x < log p < t + y. That is Mathlib's `Nat.eventually_exists_prime_mem_Ioc` (in `Mathlib/NumberTheory/LSeries/WeakPNT.lean`: for each ε > 0, every large X has a prime in (X, (1 + ε)X]). Take X = e^(t+x) and any ε with 1 + ε < e^(y−x). The route derives the clause again from the window limit. The clause is filed, so keep the statement and carry it as a citation: name the lemma in the route of 3.4(a), and under From Mathlib for 3.4 and 3.5(b).

## N01 — In the Dependencies of Layer 5 (line 552), "its clause (e) is the one that needs those sections" has no clear antecedent

(c) needs ArithmeticTensorProductFormulaPartII §1.4, (g) needs StandardDistributions §§10.4 and 11.1, and (e) needs ArithmeticTensorProductFormula §1.1 and LowRankRandomizedAndTensorApproximation §§3.1 and 3.6. Naming the sections in that sentence would make it unambiguous.

## Verified sound

| statement | instances tried | values computed (README side / other side) | result |
| --- | --- | --- | --- |
| 1.1 (b), (e) Checks | one desk with e > 0, starts s′ < s; indicator of 0 on ℤ/3 | Q(v, s, reveals(s′)) = 0 by (a), against (s′ − s)e < 0; f(1) = f(2) = 0 but f(0) = 1, f(−1) = 0, so the indicator is not additive | true |
| 1.1 (d) third clause | u = exact(d, f), x = d, starts ≥ 0 | exact(0, f) ≤ reveals(s) gives Q(t + exact(d, f)) ≤ Q(t) + d·ent(f), which is PartXI §0.15(b) | consistent |
| 2.2 (o), Checks | additive B; zero credit; atTop | only tight credit is m = B; zero fails for ε < B(x); exactly one of A₀, A₁ is in slow, and {now ∈ A} is in tick(atTop) but not in atTop | true; library `Credit.tight` matches |
| 2.3 Checks | N = ∅, N = {H} | weight(∅) = 1 gives e = log#α; chamber {q₁ > 0, q₁ < 0} = ∅, weight 0 | matches Part I §2.4 |
| 2.12 (a) | library `exists_laws` | [WAPI], K Galois, Arenas C give ∃ P, Laws P; same hypotheses as README | true |
| 3.4 (a), (b) | t = log 10, x = 0, y = log 2; y ≤ x | primes 11, 13, 17, 19, Σ log p = 10.740497, ratio 1.074050 against limit 1; empty window gives 0 = max(0, y − x) | true |
| 3.5 (a)–(e), Checks | t = 20, δ = 0.1; p_n = n; δ > p_a | window (20952.22, 23155.79] holds 227 primes, least 20959; t = k + 1/2 is 1/2 from every n; one interval covers | true; recurrence route identity checked |
| 3.5 Lean | I empty; G empty | ∀ᶠ t, False fails, so both hypotheses are vacuous; statements match library `Sweep.cover`, `Sweep.prime` with J = Fin n | true |
| 3.6 (a), toll | toll(3, ·) at 0, −1, 2 | 1.098612, 1.098612, 0.122068; for j < 0 the bound is p^(−m); variant gives p^(−pm) | true |
| 3.7 Checks | p = 2, N = 10 | err = 0.071773; uniform cells log 1.1 = 0.095310 down to log(2/1.9) = 0.051293 | true; library `rebates` under PrismAPI, flow laws, Probing |
| 4.8 (c), (d) | ℚ(i), basis (1, i); #I = 2, 1 | det ((1,1),(1,−1)) = −2, square 4 = |disc| = |−4|; 2π ≤ 17.079468, lower exp(2gv − 1) = 2π; 2 ≤ 4.132731 | true; library `hart_det` for any family |
| 4.9 route, Checks | s = 1, g = 0; s = e^(±2g)u | free(1) = gauge₀(1) = −1/2; free − gauge = (e^(±2g)/2)(u log u − u + 1) ≤ e^(−g)(1 + s²)/2; 1 − γ = 0.422784 | true |
| 4.12 (a), (b) | clause chain | Laws 2.12, Harvest 3.6(c), Rebates 3.7(b) with 2.3(a), (b), Gaussian 4.9(b), Destruction Part I §5.8 under WAPI | true; library `analyticStep` |
| 5.10 c_d, (b), (g) | d = 0…11; d = 1, K = [−1, 1] | Γ((d+2)/2)/π^(d/2): 1, 0.5, 0.318310, minimum 0.189977 at d = 5; mass 0.707107 on both sides; t density ν = 2, S = I/2 equals c(1 + ‖x‖²)^(−(d+2)/2) | true |
| 5.10 (h), `angular_cutOut` | A = {0}; A = {p_∗}; A = {p₁}, d = 1 | 1 = √(2π)·(1/√(2π)); 0 = 0; 1/2 = 1/2 | true |
| `angular_eq_multivariateT` | ι empty | angular = volume = unit mass; t law = image of probability measures on a point; c₀ = 1 = Γ(1) | true |
| `lintegral_angular` | g = 1; p_∗ = 0 | √(2π)·E[max(g₁, 0)] = 1; junk slope multiplied by 0 in ENNReal | true |
| 5.11 Checks | ι empty; [−1, 1] on two labels | mass 1, weight({−e₁}) = 1, e = log#α; e = 0.490129 | true |
| LowRank §3.6 (addition) | ℝ, N = {0}; N = {e}, U = {0} | constant 0.398942 against formula 0.797885; limit w(S ∪ {0})/2 | true; elaborates |
| Sieve §0.12 (addition) | ℤ, T = [0, 1), B = [0, N]; T = [0, 2) | N − 1 ≤ N, N ≤ N + 3; 4·2 ≤ 7 fails without uniqueness | true; elaborates |

- Source locators checked: OAI26RHE, 15 printed numbers against running heads (Theorem 3.24 p. 122; 3.4.18 p. 200; 3.4.24 p. 209; 3.4.30 p. 222; 3.4.31 p. 223; 3.4.34 p. 228; §3.5 p. 231; 3.9.2.1 and Definition 3.141 p. 288; 3.9.2.4 and Definition 3.144 p. 290; Definition 3.145 p. 291; 3.9.2.5 p. 293; 3.9.2.6 p. 295; 3.9.2.7 p. 297; 3.9.2.8 p. 300), all as cited; content claims of 3.4.24 (Chebotarev, O(M^(−1/2)) mask), 3.4.30–3.4.31 (Schreier, tilt) and §3.5 (real and complex case, bands (p_j, 2p_j), bits) confirmed. OAI26lib at 25d68c0: 27 files opened, all declarations named in the sampled sections found.
- Library declarations opened at the pins: Mathlib `Chebyshev.tendsto_theta_div_atTop`, `Nat.eventually_exists_prime_mem_Ioc`, `zorn_le_nonempty₀`, `Ultrafilter.of`, `orderOf_dvd_card`, `lebesgue_number_lemma_of_metric`, `AddSubgroup.relIndex` and `AddSubgroup.relIndex_mul_relIndex` (additive forms in `GroupTheory/Index.lean`), `ZSpan.fundamentalDomain`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain`, `ZSpan.volume_fundamentalDomain`, `ZSpan.isAddFundamentalDomain`, `ZLattice.covolume_eq_measure_fundamentalDomain`, `NumberField.mixedEmbedding.covolume_integerLattice`, `InnerProductSpace.volume_ball`, `Real.Gamma_nat_eq_factorial`, `Real.eulerMascheroniConstant`, `Convex.addHaar_frontier`, `integral_rpow_mul_exp_neg_mul_rpow`, `ProbabilityTheory.stdGaussian_map`, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`, `MeasureTheory.measure_biUnion_finset(_le)`; Tau Ceti `TauCeti.simultaneous_dirichlet` (any finite ι), `TauCeti.Probability.multivariateTMeasure` (S the Gaussian covariance), `hasLaw_multivariateT_of_gaussian_chiSquared`, `multivariateTMeasure_eq_withDensity`.
- Cross-roadmap citations resolved: 33 rows below, against PressureLawsAndTaggedPackets (4300cfd), its Parts II (b8bf580), III (bc161b8), XI (820666f), XII (496b84b), ArithmeticTensorProductFormula (f8019b2), its Part II (9ef0e35), MetricUltraproductsOfNormedRings (bab5dad), and on main StandardDistributions, DiophantineApproximationAndTranscendence, ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups, LowRankRandomizedAndTensorApproximation, SieveMethodsAndPrimePatterns, ConvexAnalysisAndDuality, ExplicitPrimeCounting, AnalyticNumberTheoryPartI and GeometryOfNumbersAndQuadraticArithmetic.
- Automatic checks: dependency check `depcheck: 107 roadmaps, 490 edges, 0 problem(s)`; section check `0 finding(s) against 5006ff29e224`; `Suggested.lean` elaborates with five `sorry` warnings only; the two supplier `Suggested.lean` files elaborate with `sorry` warnings only.
- The 12 elaborated signatures were compared with the README statements: no binder lost, generality equal. The one-tactic probe was decided by reading, and no declaration closes by one tactic or restates a definition.
- Filed text: 11 sections compared; departures: none (3.4 states the filed clause without the PNT hypothesis, which Mathlib proves; 1.1(c) and the box bounds of 4.8(c) are carried as citations of PartXI §0.15 and PartXII §0.4(b); filed additions are carried as Sieve §0.12 and LowRank §3.6).
- `metadata.toml`: `topic = "math.NT"`, `core = true`, which is right for a number-theory roadmap.

Downstream use: 4.12(b) (every scene with modular prices and Galois K carries a setup with Laws, Harvest, Rebates, Gaussian and Destruction; from the Summary and the description's "Why Tau Ceti wants it"), 9 clauses: scene with modular prices → PressureLawsAndTaggedPacketsPartII §1.13; K Galois → Mathlib `IsGalois`; costs with Arenas → PressureLawsAndTaggedPacketsPartIII §1.3(c); kit with an estate → 2.2(a), (c); Laws → 2.3, 2.12; Harvest → 3.6(c); Rebates → 3.7(b) with 2.3(a), (b); Gaussian → 4.9(b) with PressureLawsAndTaggedPacketsPartIII §3.6(b); Destruction → PressureLawsAndTaggedPackets §5.8 with PressureLawsAndTaggedPacketsPartIII §4.9(d). Not statable at the pins: carriers in PressureLawsAndTaggedPackets, an open roadmap; the docstring says so.

Downstream use: 2.12(a) (the pressure laws), 6 clauses: K Galois → Mathlib; scene → PressureLawsAndTaggedPackets §1.1; costs → PressureLawsAndTaggedPacketsPartII §1.3; Arenas for C → PressureLawsAndTaggedPacketsPartIII §1.2; WAPI → PressureLawsAndTaggedPackets §2.1, PressureLawsAndTaggedPacketsPartIII §4.9(d); Laws → PressureLawsAndTaggedPackets §2.5 through 2.3(a)–(d).

Downstream use: 5.11(a) (fresh sector desks, for ActivationOfProjectedProducts, SimultaneousArithmeticRealization, InterpolationAtRetainedPlaces), 6 clauses: chart and frame → PressureLawsAndTaggedPackets §1.1 with 5.10(f); sector, normals, mass → 5.10; kit with an estate → 2.2; the station (promoted crown reel) → 2.3(c), 2.2; ht, e, certified rays → PressureLawsAndTaggedPackets §1.9; proj on positive and horizontally bounded cells → PressureLawsAndTaggedPackets §§1.1, 1.5.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 | yes | yes | ≤ and Can; Q, ent, reveals; flow laws, nonnegativity |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §0.15 | yes | yes | (a) shift, (b) growth, (c) entropy, (d) triangular |
| 2.2 | PressureLawsAndTaggedPackets §§1.1, 1.3–1.9, 2.1 | yes | yes | scenes, words, worlds, tests, flows, setups, ports, WAPI |
| 2.2 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2, 1.3 | yes | yes | sites, Mix_t; configurations; cost laws |
| 2.2 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2, 4.9 | yes | yes | 1.1(c) compactness; arenas and tests; 4.9(d) |
| 2.3 | PressureLawsAndTaggedPackets §§1.8, 2.1–2.5 | yes | yes | flow laws; the four classes, weight and chamber |
| 2.3 | PressureLawsAndTaggedPacketsPartII §§1.2, 1.3 | yes | yes | rate; diag, cert |
| 2.3 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 | yes | yes | realizable profiles; arenas |
| 2.3 | MetricUltraproductsOfNormedRings §4.3 | yes | yes | compactness of profiles |
| 2.3 | ArithmeticTensorProductFormula §1.1 | yes | yes | w = √(2π)·∫ max |
| 2.12 | PressureLawsAndTaggedPackets §§2.1, 2.5 | yes | yes | WAPI; Laws |
| 2.12 | PressureLawsAndTaggedPacketsPartIII §§1.2, 4.9 | yes | yes | Arenas for C; 4.9(d) |
| 3.5 | DiophantineApproximationAndTranscendence §0.4 | yes | yes | simultaneous Dirichlet |
| 3.6 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.2, 2.3, 2.5, 2.6 | yes | yes | Tag; rule (ix); quiet; image desk; sensor law; Harvest |
| 3.6 | PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8, 4.9 | yes | yes | Frobenius; overlaps at unramified p; PrismAPI; 4.9(a), (c) |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 | yes | yes | Frobenius, inertia |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 1.10, 2.2, 2.7 | yes | yes | PowerTag, AddBound, Rebates |
| 3.7 | PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8, 4.9 | yes | yes | prisms; products of powers |
| 4.8 | PressureLawsAndTaggedPackets §§1.10, 2.8, 2.12 | yes | yes | gv, span; r_F in §2.12 |
| 4.8 | PressureLawsAndTaggedPacketsPartXII §0.4 | yes | yes | 0.4(b) box bounds, same hypotheses |
| 4.8 | SieveMethodsAndPrimePatterns §0.12 | yes (this pull request) | yes | normed group, invariant measure, x_g = e(g) |
| 4.9 | PressureLawsAndTaggedPackets §§1.10, 1.11, 2.5, 2.8, 2.12 | yes | yes | marker law; Gaussian; r_K |
| 4.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | 3.6(b) for every number field |
| 4.12 | PressureLawsAndTaggedPackets §§2.11, 5.8 | yes | yes | Destruction; §5.8 under WAPI |
| 4.12 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | modular prices of a scene |
| 4.12 | PressureLawsAndTaggedPacketsPartIII §§1.3, 4.9 | yes | yes | 1.3(c); 4.9(d) |
| 5.10 | PressureLawsAndTaggedPackets §§1.1, 1.2, 2.4 | yes | yes | q₁, M_F; Λ; weight |
| 5.10 | ArithmeticTensorProductFormula §1.1 | yes | yes | width |
| 5.10 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (g) density at n = d + 1 |
| 5.10 | StandardDistributions §§10.4, 11.1 | yes | yes | chi(2) density; t law |
| 5.10 | LowRankRandomizedAndTensorApproximation §§3.1, 3.6 | yes (3.6 this pull request) | yes | width; cone increment on inner product spaces |
| 5.11 | PressureLawsAndTaggedPackets §§1.1, 1.5, 2.1, 2.4 | yes | yes | cells; proj; WAPI; chamber clause |
| 5.11 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | 4.9(d) |

Overlap check: read PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartXII, PressureLawsAndTaggedPacketsPartII and ArithmeticTensorPrices. Objects they share with this roadmap:
- The flow calculus: PartXI owns §0.15, cited here; 1.1 owns the rest for every flow. PartXII §0.2(e) states part of it only for setups with Grading, and is earlier in the merge order.
- The instances of the interfaces: this roadmap owns them; Part I's own text assigns them elsewhere (C01).
- ArithmeticTensorPrices shares nothing.

Source independence: 12 passages compared with 2 sources (OAI26RHE at Theorem 3.24, 3.4.24, 3.4.30–3.4.31, §3.5, Definition 3.141; OAI26lib at Laws, Credit, Sweep, Sector, Angular, Tiling, Step), none shared beyond what the mathematics forces (longest run 4 words, OAI26RHE line 14721); largest share OAI26lib, about 174 of 184 locators; contents compared with OAI26lib's folders (Flow, DeskTheory, Analytic, Rectangle/Probe, Apex/Wind) and with OAI26RHE 3.4.18–3.4.34, §3.5, §3.9: independent (DeskTheory splits over Layers 2 and 3; the needs lines of 3.6, 4.12 and 5.11 force the order).

Research link: the headline targets are the instances, for setups built from arenas of costs, of the interface classes that OpenAI (2026), OAI26RHE §§3.4, 3.5 and 3.9, and its Lean library use toward the packet estimate (Theorem 3.24) and the Riemann hypothesis for elliptic curves over ℚ; rests on the README's Summary and on OAI26RHE pp. 122, 200–231, 288–300, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published, personal mathematics and importance: openai/math at 25d68c0 (unrefereed) carries every headline; I opened `exists_laws`, `harvest`, `rebates`, `gaussian_of_place`, `analyticStep`, `sectorChamber`, `weight_eq_mass`. Field: number theory. Source author OpenAI; no match with the pull request's author.

## Not verifiable

- Library files named only inside the routes of 2.2, 2.3, 3.6, 3.7 and 4.9 (for example DT/Translator.lean, DT/Grading.lean, RP/Mesh.lean, AN/Alphabet.lean) were not opened; those intermediate locators are unchecked, and the statements they support were checked against the theorem-level files above.

## Source issues

- none

## For the human reviewers

- Licence: `exists_colour_period_cover` restates `cover` of openai/math lean/OAI/NumberTheory/RankCircuits/DeskTheory/Sweep.lean, and `IsPeriodSource` restates its `Source` structure. `Mom`, `dir` and `angular` share names with EllipticRank/Apex/Wind/Sector.lean and Angular.lean. The repository's licence is Apache-2.0.
