# Review of PressureLawsAndTaggedPacketsPartIV (pull request #8422 at 3406cbf)
**Verdict:** accepted

**Summary.** Accepted: a second full reading of the unchanged head found no statement, Check, route or supplier citation that is false or unsupported; the flow calculus, the recurrence over periods, the tiling and Hartley identities and the sector formulas were re-derived, every numerical witness recomputed, and the five `Suggested.lean` theorems say what 3.5(b), 3.5(e), 5.10(b), 5.10(g) and 5.10(h) say. The earlier review had no finding to repair; its three remarks still apply and are repeated as C01–C03, and two further small corrections concern the pull request's description (C04, C05). Five small corrections and no format note, none blocking; the human reviewers have one licence fact to read.

## C01 — Part I gives the instances proved here to a "planned PressureLawsAndTaggedPacketsPartII", and this roadmap has no line that reconciles the two numberings

At its open head PressureLawsAndTaggedPackets says, under Downstream consumers and again under Scope and ownership, that a planned PressureLawsAndTaggedPacketsPartII would prove the pressure laws, harvest, rebates and Gaussian coupons. Those are 2.12, 3.6, 3.7 and 4.9 here, and the open PressureLawsAndTaggedPacketsPartII is about costs. That roadmap carries a Boundaries bullet saying that Part I groups the parts under other names; this roadmap's Scope and ownership does not, so a reader arriving from Part I looks for these instances in the wrong roadmap. One Boundaries bullet would do, for example: "PressureLawsAndTaggedPackets assigns these instances to a planned 'PressureLawsAndTaggedPacketsPartII'; in the family's numbering in twelve parts they are 2.12, 3.6, 3.7 and 4.9 here." The lasting repair is in Part I's own text.

## C02 — The second clause of 3.4(a) is a Mathlib lemma at the pin after a change of variable

The clause says that for x < y every large t has a prime with t + x < log p < t + y. Mathlib's `Nat.eventually_exists_prime_mem_Ioc` (`Mathlib/NumberTheory/LSeries/WeakPNT.lean`) gives, for every ε > 0 and all large X, a prime in (X, (1 + ε)·X]; with X = e^(t+x) and 1 + ε < e^(y−x) that is the clause. The route of 3.4(a) derives it again from the window limit, and 3.5(b) uses it. The clause is filed, so the statement stays; name the lemma in the route of 3.4(a) and under From Mathlib for 3.4 and 3.5(b).

## C03 — In the Dependencies of Layer 5 (line 552), "its clause (e) is the one that needs those sections" reads as if (e) needed every section just listed

The sentence follows the whole list of suppliers of 5.10. Clause (e) needs ArithmeticTensorProductFormula §1.1 and LowRankRandomizedAndTensorApproximation §§3.1 and 3.6 only; (c) needs ArithmeticTensorProductFormulaPartII §1.4, (f) PressureLawsAndTaggedPackets §§1.1 and 2.4, and (g) StandardDistributions §§10.4 and 11.1. Since work is scheduled clause by clause from these paragraphs, name the sections: "its clause (e) is the one that needs ArithmeticTensorProductFormula §1.1 and LowRankRandomizedAndTensorApproximation §§3.1 and 3.6".

## C04 — The description's Validation paragraph says that the diff touches no path outside the roadmap folder, and the pull request changes four files there

The supplier additions change `TauCetiRoadmap/LowRankRandomizedAndTensorApproximation/README.md` and `Suggested.lean` (§3.6 and `tendsto_gaussianWidth_union_smul_sub`) and `TauCetiRoadmap/SieveMethodsAndPrimePatterns/README.md` and `Suggested.lean` (§0.12 and the two `SieveLattice` theorems). The paragraph "Supplier additions" also says "new sections at the end of a layer … nothing else in those folders changes", which leaves out the three Lean statements. Text that would be right: in the Validation paragraph, in place of the sentence that counts zero paths, "outside the roadmap folder the diff changes only the README.md and Suggested.lean of the two supplier folders named above"; in the Supplier additions paragraph, "LowRankRandomizedAndTensorApproximation §3.6 and SieveMethodsAndPrimePatterns §0.12, each a new section at the end of its layer with its Lean statements at the end of that folder's Suggested.lean; nothing else in those folders changes".

## C05 — The summary block's "Why Tau Ceti wants it" states the three end results without the qualification the README gives them

The block says the setups "serve … three results: zeros of completed elliptic L-functions over ℚ lie on Re s = 1 …, rank equals order of vanishing at s = 1 …, and Tate–Shafarevich groups … are finite". The README's Summary, and the description's own next paragraph, say that these are results "that the source collection's formal assemblies reach from named inputs". A reader of the block alone takes three open conjectures as established. A new block that carries the clause would be right, for example "three results that the source collection's formal assemblies reach from named inputs: …".

## Verified sound

Earlier review (same head): accepted with no finding, so nothing was owed a repair; its C01 and C02 are C01 and C02 above, its N01 is C03.

| statement | instances tried | values computed (README side / other side) | result |
| --- | --- | --- | --- |
| 1.1 (a), (b), Check on starts | one desk, e > 0, s′ < s | reveals(s′) ≤ reveals(s) gives Q = 0 by (a); formula of (b) would give (s′ − s)e < 0; ready law at t = 0 gives Σ(s′_i − s_i)e_i | true |
| 1.1 (d), three clauses | a ≥ 1, E above starts and depths; u′ = u shifted by −x | φ(ax) ≤ Σ(E − s_i)e_i + ax·ent(f); φ(x) ≤ (1 − 1/a)φ(0) + C/a + x·ent(f); third clause = second at u′ with (a) | true; contains PartXI §0.15(b) |
| 1.1 Check, additive reads | ℤ/3, indicator f of 0, points (1,1), (1,2) | (f(x), f(y)) = (0, 0) at both; f(x − y) = 1 and 0 | true |
| 2.2 (o) horizons, credits | chain infimum; m′ from a non-tight m | tick(inf) ≤ inf, proper; m′ ≤ B, superadditive, m′(x) ≥ m(x) + ε | true |
| 2.2 Checks | A₀, A₁; additive B; cost + number of queries | one of A₀, A₁ in slow, {now ∈ A} ∈ tick(atTop) ∖ atTop; only tight credit m = B; seven laws hold, exact, shallow, diff rise by 1 | true |
| 2.3 Checks; 2.12 (a) | N = ∅, N = {H}; library `exists_laws` | weight(∅) = 1, chamber {q₁ > 0, q₁ < 0} empty; [WAPI], K Galois, Arenas C ⊢ ∃ P, Laws P | true; matches PressureLawsAndTaggedPackets §2.4 |
| 3.4 (a), (b) | t = log 10, x = 0, y = log 2; y ≤ x | 11·13·17·19 = 46189, log = 10.740497, ratio 1.074050 against 1; empty window 0 = max(0, y − x) | true |
| 3.5 (a) route | I empty; one period | y ≤ Q⁰ = 1 so t = N; p_i·\|α_i y − x_i\| ≤ p_i/Q < ε; t = p/2 + kp at distance p/2 | true |
| 3.5 (c), (d), (e) routes | three-term split; t ∈ [0, R] for (x_i − d)_i; balls of radius δ/4 | each term within ε/3 (n·δ/L ≤ δ, \|nδ − t\| < δ); t′ ≤ (L + 1)p_b; \|x′ + z p_a − (f_j + δ/2)\| < δ/2 | true |
| 3.5 Check, `isPeriodSource_mul_log` | t = 20, δ = 0.1, D = 2; p_n = n | window (20952.22, 23155.79] holds 227 primes, least 20959; k + 1/2 at distance 1/2 from every n | true |
| `exists_colour_period_cover` | I empty; A empty; against library `cover` | hypothesis ∀ᶠ t, False fails; a source needs some a; `Fin n` for the library's finite J | true, same statement |
| 3.6 (a), toll | toll(3, 0), toll(3, −1), toll(3, 2); j < 0 | 1.098612, 1.098612, 0.122068; e_(max(j,0))·μ = p^(−max(j,0))·log p; bound p^(−m), variant p^(−pm) | true; overlaps as PartIII §3.7 |
| 3.6 (b), (c); 3.7 | library `harvest`, `bloom`, `rebates` | [PrismAPI], PNT.Basic, Laws P ⊢ Harvest P; Rebates G from flow laws and Probing; 2^(1/10) − 1 = 0.071773, log 1.1 = 0.095310, log(2/1.9) = 0.051293 | true |
| 4.8 (a), (b), Sieve §0.12 | ℤ, T = [0, 1), B = [0, N]; T = [0, 2) | N − 1 ≤ N and N ≤ N + 3; 4·2 ≤ 7 fails without uniqueness; radius 1 + 1 = 2 | true |
| 4.8 (c) | ℚ(i), basis (1, i); pairing identity | det((1,1),(1,−1)) = −2, 4 = \|−4\|; har_σ(x)har_σ̄(y) = Re(σxσy) + antisymmetric term; 2^(−r₂)·2^(r₂) | true; library `hart_det` |
| 4.8 (d) | #I = 2, 1; block of span(g) coordinates | 2π ≤ 17.079468, lower exp(2gv − 1) = 2π; 2 ≤ 4.132731; m ≤ e^(2g) so clip holds on each block ball, loss log(m/2) + 1 ≤ 4m·e^(−g) | true |
| 4.9 | s = 1, g = 0; library `gaussian_of_place` | free(1) = gauge₀(1) = −1/2; Γ′(2) = 0.422784; constant 2·(rad K + p) | true |
| 4.12 (a), (b) | clause chain | Laws 2.3, 2.12; Harvest 3.6(c); Rebates 3.7(b) with 2.3(a), (b); Gaussian 4.9(b); Destruction Part I §5.8 under WAPI | true; library `analyticStep` |
| 5.10 c_d, (b), (g) | d = 0, 1, 2, 5; total mass; ν = 2, S = I/2 | (1/2)(4π)^((d+2)/2)Γ/(2π)^(d+1) = Γ((d+2)/2)π^(−d/2): 1, 1/2, 0.318310, minimum 0.189977 at d = 5; (2π)^(d/2)·2^(−d/2) = π^(d/2); p_∗ density t·e^(−t²/2) | true |
| 5.10 (d), (f), Check | d = 1, K = [−1, 1] | (1/2)[x/√(1+x²)] = 0.707107; √(2π)·(1/2π)·√2·√(π/2) = 0.707107; without √(2π), 0.282095 | true |
| `lintegral_angular`, `angular_cutOut` | g = 1; p_∗ ≤ 0; A = {0}; A = {p_∗} | √(2π)·E[max(g₁, 0)] = 1; 0·g(junk) = 0 in ENNReal; 1 = 1; 0 = 0; closed and open chambers differ in γ-null hyperplanes | true |
| `angular_eq_multivariateT` | ι empty; library definition | point mass, Γ(1)/π⁰ = 1; `multivariateTMeasure` is the law of m + √(ν/V)·Z, Z of covariance S | true |
| 5.10 (e), LowRank §3.6 | ℝ, N = {0}; N = {e}, U = {0} | constant 0.398942 against formula 0.797885; t/√(2π) and w(S ∪ {0})/2; difference in [0, h_U′ − h_U] | true |
| 5.11 | ι empty; [−1, 1] on two labels; library `sectorChamber`, `sectorWall` | mass 1, weight({−e₁}) = 1; (1/√2)·log 2 = 0.490129 | true |

- Source locators checked: OAI26RHE, 15 printed numbers read against the running heads (Theorem 3.24 p. 122; 3.4.18 p. 200; 3.4.24 p. 209; 3.4.30 p. 222; 3.4.31 p. 223; 3.4.34 p. 228; §3.5 p. 231; 3.9.2.1 and Definition 3.141 p. 288; 3.9.2.4 and Definition 3.144 p. 290; Definition 3.145 p. 291; 3.9.2.5 p. 293; 3.9.2.6 p. 295; 3.9.2.7 p. 297; 3.9.2.8 p. 300), all as cited; the comparisons with 3.4.24 (Chebotarev, O(M^(−1/2))), 3.4.31 (Schreier), §3.5 and Definition 3.145 (nonnegative combinations of the defining inequalities) confirmed. OAI26lib at 25d68c0: Laws, Sweep, Bloom, Step, Rebate, Gaussian, Estate, Box, Tiling, Fresh opened; every declaration named for the sampled statements found with the hypotheses the README gives.
- Library declarations opened at the pins: Mathlib `Chebyshev.tendsto_theta_div_atTop` and `Nat.eventually_exists_prime_mem_Ioc` (`NumberTheory/LSeries/WeakPNT.lean`), `zorn_le_nonempty₀`, `lebesgue_number_lemma_of_metric`, `AddSubgroup.relIndex_mul_relIndex`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain`, `ZSpan.volume_fundamentalDomain`, `NumberField.mixedEmbedding.covolume_integerLattice`, `InnerProductSpace.volume_ball`, `Real.Gamma_nat_eq_factorial`, `Real.eulerMascheroniConstant`, `Convex.addHaar_frontier`, `integral_rpow_mul_exp_neg_mul_rpow`, `ProbabilityTheory.stdGaussian_map`; Tau Ceti `TauCeti.simultaneous_dirichlet`, `TauCeti.Probability.multivariateTMeasure`, `hasLaw_multivariateT_of_gaussian_chiSquared`, `multivariateTMeasure_eq_withDensity`. No pinned declaration states a target of `Suggested.lean`.
- Cross-roadmap citations resolved: the 33 rows below, at the open heads of PressureLawsAndTaggedPackets (4300cfd), its Parts II (b8bf580), III (bc161b8), XI (820666f), XII (496b84b), ArithmeticTensorProductFormula (f8019b2), its Part II (9ef0e35), MetricUltraproductsOfNormedRings (bab5dad), and on main.
- Automatic checks: dependency check `depcheck: 107 roadmaps, 490 edges, 0 problem(s)`; section check `sections: 0 finding(s) against 5006ff29e224`; `Suggested.lean` elaborates with five `sorry` warnings and nothing else; no supplier gap.
- Signatures: the 12 elaborated types compared with the README, no binder lost, generality equal. One-tactic probe on a copy of the file (`simp`, `rfl`, `simp` with the definitions unfolded): none of the five theorems closes.
- Filed text: 11 sections compared; departures: none (3.4 drops the filed hypothesis of the prime number theorem, which Mathlib proves; 1.1(c) and the cited clauses of (f) are carried as citations of PartXI §0.15, 4.8(a) of SieveMethodsAndPrimePatterns §0.12, the box bounds of 4.8(c) of PartXII §0.4(b); the filed §2(b) is 2.12(a); the two filed additions are LowRank §3.6 and Sieve §0.12; the filed MetricUltraproductsOfNormedRings §5 is its §4.3 at the head).
- `metadata.toml`: `topic = "math.NT"`, `core = true`, right for number theory.
- Headlines: pressure laws (2.12), harvest and rebates (3.6, 3.7), Gaussian coupons (4.9), every interface (4.12), sectors (5.10, 5.11). The sector statements statable at the pins are stated; the others lack the carriers of the open family roadmaps, and the docstring names each.

Downstream use: 4.12(b) (every scene with modular prices and Galois K carries a setup with Laws, Harvest, Rebates, Gaussian and Destruction; from the Summary), 9 clauses: scene with modular prices → PressureLawsAndTaggedPacketsPartII §1.13; K Galois → Mathlib `IsGalois`; costs with Arenas → PressureLawsAndTaggedPacketsPartIII §1.3(c); kit with an estate → 2.2(c); Laws → 2.3, 2.12; Harvest → 3.6(c); Rebates → 3.7(b) with 2.3(a), (b); Gaussian → 4.9(b) with PressureLawsAndTaggedPacketsPartIII §3.6(b); Destruction → PressureLawsAndTaggedPackets §5.8 with PressureLawsAndTaggedPacketsPartIII §4.9(d). Not statable at the pins: the carriers are in open roadmaps; the docstring says so.

Downstream use: 2.12(a) (the pressure laws), 6 clauses: K Galois → Mathlib; scene → PressureLawsAndTaggedPackets §1.1; costs → PressureLawsAndTaggedPacketsPartII §1.3; Arenas for C → PressureLawsAndTaggedPacketsPartIII §1.2; WAPI → PressureLawsAndTaggedPackets §2.1 and PressureLawsAndTaggedPacketsPartIII §4.9(d); Laws → PressureLawsAndTaggedPackets §2.5 through 2.3(a)–(d).

Downstream use: 5.11(a) (fresh sector desks, for the consumers named under Downstream consumers), 6 clauses: chart and frame → PressureLawsAndTaggedPackets §1.1; sector, normals, mass → 5.10; kit with an estate → 2.2; the station → 2.3(c), 2.2; ht, e, certified rays → PressureLawsAndTaggedPackets §1.9; proj on positive and horizontally bounded cells → PressureLawsAndTaggedPackets §§1.1, 1.5.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 | yes | yes | ≤ and Can; Q, ent, reveals; the eight laws, nonnegativity |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §0.15 | yes | yes | (a) shift, (b) growth, (c) entropy, (d) triangular |
| 2.2 | PressureLawsAndTaggedPackets §§1.1, 1.3–1.9, 2.1 | yes | yes | scenes, words, worlds, probes, flows, setups, ports, WAPI |
| 2.2 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2, 1.3 | yes | yes | sites and Mix_t; configurations; cost laws |
| 2.2 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2, 4.9 | yes | yes | 1.1(c) compactness; arenas; 4.9(d) |
| 2.3 | PressureLawsAndTaggedPackets §§1.8, 2.1–2.5 | yes | yes | flow laws; the four classes, weight, chamber |
| 2.3 | PressureLawsAndTaggedPacketsPartII §§1.2, 1.3 | yes | yes | rate; diag, cert |
| 2.3 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 | yes | yes | realizable profiles; arenas |
| 2.3 | MetricUltraproductsOfNormedRings §4.3 | yes | yes | compactness of profiles |
| 2.3 | ArithmeticTensorProductFormula §1.1 | yes | yes | w = √(2π)·∫ max |
| 2.12 | PressureLawsAndTaggedPackets §§2.1, 2.5 | yes | yes | WAPI; Laws as the conjunction |
| 2.12 | PressureLawsAndTaggedPacketsPartIII §§1.2, 4.9 | yes | yes | Arenas for C; 4.9(d) |
| 3.5 | DiophantineApproximationAndTranscendence §0.4 | yes | yes | simultaneous Dirichlet, 0 < y ≤ Qⁿ |
| 3.6 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.2, 2.3, 2.5, 2.6 | yes | yes | Tag; rule (ix); quiet; image desk; sensor law with 100; Harvest |
| 3.6 | PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8, 4.9 | yes | yes | Frobenius; mesh and overlaps; PrismAPI holds; 4.9(a), (c) |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 | yes | yes | decomposition, inertia, Frobenius |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 1.10, 2.2, 2.7 | yes | yes | PowerTag, AddBound, overlap, Rebates |
| 3.7 | PressureLawsAndTaggedPacketsPartIII §§3.6, 3.7, 3.8, 4.9 | yes | yes | prisms; products of powers of branch elements |
| 4.8 | PressureLawsAndTaggedPackets §§1.10, 2.8, 2.12 | yes | yes | Cube; gv, span; r_F ≥ 1 within 1 of the least radius |
| 4.8 | PressureLawsAndTaggedPacketsPartXII §0.4 | yes | yes | 0.4(b), the same two box bounds |
| 4.8 | SieveMethodsAndPrimePatterns §0.12 | yes (this pull request) | yes | arbitrary family x_g, translation-invariant measure |
| 4.9 | PressureLawsAndTaggedPackets §§1.10, 1.11, 2.5, 2.8, 2.12 | yes | yes | marker clause; Gaussian with "some B ≥ 0"; r_K |
| 4.9 | PressureLawsAndTaggedPacketsPartIII §3.6 | yes | yes | 3.6(b), every number field |
| 4.12 | PressureLawsAndTaggedPackets §§2.11, 5.8 | yes | yes | Destruction; §5.8 under WAPI from Laws, Harvest, Rebates |
| 4.12 | PressureLawsAndTaggedPacketsPartII §1.13 | yes | yes | modular prices of a scene |
| 4.12 | PressureLawsAndTaggedPacketsPartIII §§1.3, 4.9 | yes | yes | 1.3(c); 4.9(d) |
| 5.10 | PressureLawsAndTaggedPackets §§1.1, 1.2, 2.4 | yes | yes | q₁, M_F; Λ; weight and chamber |
| 5.10 | ArithmeticTensorProductFormula §1.1 | yes | yes | width |
| 5.10 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (g): density Γ((n+1)/2)π^(−(n−1)/2)‖x‖^(−(n+1)) |
| 5.10 | StandardDistributions §§10.4, 11.1 | yes | yes | chi law; t law, representation and density |
| 5.10 | LowRankRandomizedAndTensorApproximation §§3.1, 3.6 | yes (3.6 this pull request) | yes | width; cone increment on every inner product space |
| 5.11 | PressureLawsAndTaggedPackets §§1.1, 1.5, 2.1, 2.4 | yes | yes | cells; proj; WAPI; chamber clause |
| 5.11 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | 4.9(d) |

Overlap check: read PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartXII, PressureLawsAndTaggedPacketsPartII and ArithmeticTensorPrices. The flow calculus: PartXI owns §0.15, cited here, and 1.1 owns the rest for every flow; PartXII §0.2(e) states part of it under Grading only, which the Scope paragraph records. The instances of the interfaces: this roadmap, as PartXI and PartIII say; Part I's text names another part (C01). The box bounds: PartXII §0.4(b), cited. ArithmeticTensorPrices shares nothing.

Source independence: 13 passages compared with 2 sources (OAI26RHE at Theorem 3.24, 3.4.24, Definition 3.141, §3.5 and Definition 3.145; OAI26lib at Laws, Sweep, Bloom, Step, Estate, Tiling, Box, Fresh), none shared beyond what the mathematics forces; largest share OAI26lib, about 173 of 181 locators; contents compared with OAI26lib's folders (Flow, DeskTheory, Analytic, Rectangle/Probe, Apex/Wind): independent (DeskTheory is split over Layers 2 and 3 and Analytic over Layers 3 and 4; the needs lines of 3.6, 4.9, 4.12 and 5.11 force the order).

Research link: the headline targets are the instances of the interface classes that OpenAI (2026), OAI26RHE §§3.4, 3.5 and 3.9 with its Lean library, use toward the packet estimate (Theorem 3.24) and the Riemann hypothesis for elliptic curves over ℚ; rests on the README's Summary and on OAI26RHE pp. 122, 209, 231 and 288–291, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance: openai/math at 25d68c0, unrefereed, carries every headline (`exists_laws`, `harvest`, `rebates`, `gaussian_of_place`, `analyticStep`, `sectorChamber`, `weight_eq_mass` opened). Field: number theory. Source author OpenAI; no match with the pull request's author.

## Not verifiable

- Library files named only inside the routes of 2.2, 2.3, 3.6, 3.7 and 4.9 (for example DT/Translator.lean, DT/Grading.lean, RP/Mesh.lean, AN/Alphabet.lean, AN/Certificate.lean) were not opened line by line; those intermediate locators are unchecked, and the statements they support were checked against the theorem-level files listed above.

## Source issues

- none

## For the human reviewers

- Licence: `exists_colour_period_cover` restates `cover` and `IsPeriodSource` the structure `Source` of openai/math, lean/OAI/NumberTheory/RankCircuits/DeskTheory/Sweep.lean; `Mom`, `dir` and `angular` share names with EllipticRank/Apex/Wind/Sector.lean and Angular.lean. The repository's LICENSE is Apache-2.0.
