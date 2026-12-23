<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43905#issuecomment-7994497994 -->
Red team round 1 pass b (claude) of e483e5b

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (OAI26lib in 5 files, OAI26RHE at pp. 261 and 264), none shared beyond two- and three-word terms of art ("order scale", "extra charge", "standard lowest digits"); largest share OAI26lib, 17 of the 22 lines that name a source (every section's locator line); contents compared with OAI26lib's file layout: each section corresponds to a group of library files, as the filed text specifies section by section, and the order of the sections is forced by the needs lines (1.1 → 1.2 → 1.3 → 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 5.14); the routes of 4.12(c) and of the sharp clause use a parametrisation (z = 1/n, G = 2A log(3/p)) different from the sketch in the library's LP.lean (η = 2^(−n), G = 100(C + log(3/p))). The library has no table of contents; its import order beyond the six files opened was not read.

**Research link:** The calculus is the working layer under the library form of Lemma 3.130 of OpenAI (2026), *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, which the collection's formal assemblies use for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26RHE 3.6.9–3.6.10.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is carried by OAI26RHE (OpenAI Math Release preprint, 2026, unrefereed) and OAI26lib (openai/math, unrefereed), read at pp. 261, 264 and in six library files. Field: mathematics (number theory). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Five small corrections and three format notes, none blocking. Every statement that could be computed was computed (tables below); every supplier citation was opened at the head of PressureLawsAndTaggedPackets and states what is used; the two Lean theorems agree with the README and with the library's `Solution`, whose proof term was opened.

Source independence: 9 passages compared with 2 sources (OAI26lib in 5 files, OAI26RHE at pp. 261 and 264), none shared beyond two- and three-word terms of art ("order scale", "extra charge", "standard lowest digits"); largest share OAI26lib, 17 of the 22 lines that name a source (every section's locator line); contents compared with OAI26lib's file layout: each section corresponds to a group of library files, as the filed text specifies section by section, and the order of the sections is forced by the needs lines (1.1 → 1.2 → 1.3 → 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 5.14); the routes of 4.12(c) and of the sharp clause use a parametrisation (z = 1/n, G = 2A log(3/p)) different from the sketch in the library's LP.lean (η = 2^(−n), G = 100(C + log(3/p))). The library has no table of contents; its import order beyond the six files opened was not read.

Research link: The calculus is the working layer under the library form of Lemma 3.130 of OpenAI (2026), *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, which the collection's formal assemblies use for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26RHE 3.6.9–3.6.10.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the tests of published mathematics, personal mathematics and importance and fit: every headline is carried by OAI26RHE (OpenAI Math Release preprint, 2026, unrefereed) and OAI26lib (openai/math, unrefereed), read at pp. 261, 264 and in six library files. Field: mathematics (number theory). No cited author matches the pull request's author.

## Small corrections

## C01 — The Lean docstring's account of the seed law omits the pressure laws among its hypotheses

A reader of `Suggested.lean` who takes the module docstring's third "not statable" item as the statement of 5.14(e) gets a theorem without Laws, while the README states it under Layer 5's standing "Assume Laws" and the Summary lists "the pressure laws" for it. The library's theorem has the instance: OAI26lib, Sharp/Protocols/Seed.lean, `Kite.seed` carries `[Laws P]` beside WAPI, Gaussian, Harvest and Destruction (OAI26lib line 68 of that file's extraction). Add "the pressure laws" to the list of hypotheses in that item of the docstring (lines 33–37 of `Suggested.lean`).

## C02 — "4.11 uses the radix register instead" suggests that the manuscript's comparison of widths has no register

In "Compared only" (the last bullet, line 618) the manuscript's descent is described by its two divisions and 4.11 is said to use the radix register "instead". The manuscript's 3.6.9 (p. 261) also begins by revealing a radix sum of independent copies, S = x₁ + N x₂ + … + N^(j−1) x_j, and only then the quotients (OAI26RHE lines 13330–13335). What differs is the second step: the manuscript reveals quotients by N with a system of representatives, 4.11 reveals the digits roll(i) − approx(mirror_i(roll(k))). Would read correctly as: "4.11 keeps the register and replaces the quotients by rounded digits".

## C03 — The one-pair Check of 4.12 asserts Hard(R, M, C, c) "for every c ≥ 0" without the ranges of C and M it needs

In the last Check of 4.12 (line 468), for R(u, w) = {(0, 0)} the hard step asks 0 ≤ C g⁴(e^(−g) + 1/M) + c(g). At C = −1, M = 1, g = 1, c = 0 the right side is −(e^(−1) + 1) < 0, so the sentence holds only for C ≥ 0 and M > 0, the ranges of the theorem it illustrates (C ≥ 1, M ≥ e^(t/10)). Add "for C ≥ 0 and M > 0".

## C04 — The needs lines of Layers 3 and 5 omit two supplier sections their statements name

5.13(c″) is stated "for P with Laws and Rebates" and 5.14 under the layer's "Assume Laws", but neither needs line lists PressureLawsAndTaggedPackets §2.5 (Laws); 3.9 and 3.10 are in the same position. The statements of 3.10(c), 5.13(c) and 5.14(a), (c), (d) contain r_K (for example "4r_K ≤ e^(V′)"), defined in PressureLawsAndTaggedPackets §2.12, which those lines do not list either. The edge to the supplier exists through other sections, so nothing in the order changes; a reader who checks a statement against its needs line does not find where Laws and r_K come from. Add §2.5 to the lines of 3.9, 3.10, 5.13 and 5.14, and §2.12 to those of 3.10, 5.13 and 5.14 (and to the Dependencies paragraphs).

## C05 — The Check "Caps at T = 0" says that 5.13(c′) "holds only for large w", while (c′) states its bound at every w

In the third Check of 5.13 (line 511): (c′) gives deficit ≥ −T e^(−w)/L at every w; only the form "≥ −ε" needs large w. Would read correctly as "which is why the bound −ε holds only for large w".

## Format notes

## N01 — The Summary's second paragraph describes the roadmap as "restating the formal library"; a roadmap says what it builds, not which text it follows. The rest of the sentence already says what it builds ("a working calculus of desks: …").

## N02 — The Check of 2.6 that Refundable(id, 0, ρ) fails "for every ρ > 0" is about an alphabet with at least two points (its witness is the fresh desk on two points); on a one-point alphabet the receipt k = y, income 0 exists. Say "on an alphabet with two points".

## N03 — The Conventions' "Junk values" places B_A in 4.12(c); it is defined in the last bullet of 4.12(a).

## The pass: Suggested.lean

Ten declarations, one namespace, no `variable` or `include` line, so no declaration can lose a binder; the elaborated types were read for all ten.

| declaration | context | README statement | compared | result |
| --- | --- | --- | --- | --- |
| `Pair` | structure, fields x, d : ℝ | 4.12(a) "a cost x and a deficit d" | fields | same |
| `Region` | abbrev ℝ → ℝ → Set Pair | 4.12(a) | type | same |
| `Exchange` | def, Prop | 4.12(a): t ≥ 0; cost with φ(1 + t); d_h′ ≤ d_l + k; d_h′ ≤ d_h − t + k; d_l′ ≤ d_l + t + k | five conjuncts, order of arguments (k, φ; h, l, h′, l′, t) | same |
| `AtWidth` | def, Prop | 4.12(a): high on [0, 1] with one D for all u; low on [0, 2]; exchange for v ∈ (u, 2] with k = Θ log(8/(v − u)), φ = v − u | `Set.Icc 0 1`, `Set.Icc 0 2`, `Set.Ioc u 2`; ∃ D outside ∀ u; log argument 8/(v − u) > 0 on the range | same |
| `Seed` | def | eventually in w, ∃ J | `∀ᶠ w in atTop, ∃ J` | same |
| `Reach` | def | frequently in w | `∃ᶠ w in atTop` | same |
| `Hard` | def | ∀ g ≥ C, eventually in w, w′ ≥ w, d′ ≤ e^(−g), cost + C g⁴(max(0, d) + e^(−g) + 1/M) + c(g) | quantifier order; `M⁻¹` used only for M ≥ 1 or M ≥ e^(t/10) > 0 | same |
| `Soft` | def | ∀ g ≥ C, ∀ W, eventually in w; seven inequalities | all seven; w′, w″ ≥ W | same |
| `programme_coarse` | theorem, C ≥ 1 | 4.12(b) coarse | D after C and before t; M, R, X, Θ after t; `exp (-10 * t)` | same; R = {(0, 0)} constant satisfies hypotheses and conclusion; R = {(0, 5)} satisfies Seed(R, 0, 5) and fails Hard (5 ≤ e^(−g) false), so no contradiction |
| `programme_sharp` | theorem, C ≥ 1 | 4.12(b) sharp | D depends on C only; `log (3 / p)` with p > 0; `g ^ 6 / M` with M ≥ 1 | same; R = {(0, 0)}: Soft holds with t = 0, conclusion holds |

Headline theorems of the README: swap balance (3.8(c)), descent of widths (4.11(b)), scalarised programme (4.12(b)), seed law (5.14(e)). Statable at the pins: 4.12(b) only, stated in both clauses. The other three are named in the module docstring with the missing carriers (desks, batches, tags, r_K, wings, seed gates: none in Mathlib or Tau Ceti at the pins; they are targets of PressureLawsAndTaggedPackets, an open pull request). Padding: none (eight definitions, each used by a theorem; two theorems). No `set_option`, no `lemma`, no sorry'd data, imports one Mathlib module.

## The pass: README targets

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 0.15(a) | one desk, t = exact reads | bound Σ(M − s_i)e_i independent of x from the reveal law at s + x ≤ M + x | holds |
| 0.15(b) | one desk, s = 0, d = 2; s = −1, d = 0 | Q(v, 0, exact(2, id)) = 2e = 2·ent(id); at s = −1: left e, right 0 | holds for s ≥ 0, fails at s = −1 as the Check says |
| 0.15(c), (d) | fresh desk on A twice, f = g = u = id | left 2 log #A; right ent of the injective (y + y′, y′) = 2 log #A; without u: ≤ log #A | holds; Check correct |
| 1.1(c) | b = (1, 2); (1, 1.5), (1.45, 2); (1, 1.4), (1.5, 2) with j = (1.35, 1.55) | z ∈ (1.45, 1.5); j inside neither band of the second pair | holds |
| 1.1(d) | b = (1, 2), t = 1.45, 1.499, y = 10 | ℓ: 0.4055 + 0.3216 = 0.7271, 0.6938 at 1.499; ratios 1.5, 1.379; 16ℓ_r = 5.145 ≥ 0.6931; 5.230 ≤ 5.5; general: ℓ_c ≥ (b − a)/(4a), ℓ_b ≤ (b − a)/a | holds |
| 1.2(d)(ii) | ℤ × ℤ with (1, 1), (0, 2); ℚ; three points, M = {f(1) = f(2)}; α empty | (0, 1) ∉ subring over ℤ, = ½(0, 2) over ℚ; (1, 1, 0) ∈ M, (1, 0, 0) ∉ M | holds; needs a field |
| 1.3(e) | 3 lanes, e^desk = 6, ht = 3 | e = 2, h = 1, 3·excess = 3 − 6mμ/n | holds |
| 1.4(b) | ℚ, w = log 100 | 101 points; log 1.01 = 0.00995 ≤ 4r/100 with 1 ≤ r_ℚ ≤ 3/2; general: log(1 + u) ≤ u, log(1 − u) ≥ −2u for u ≤ 1/2; Hartley covolume 2^(r₂)·2^(−r₂)|d|^(1/2) | holds |
| 2.5 Check | d ≥ 0 | cold(exact(d, f)) ≤ d·H and ≥ d·H | equality |
| 2.6(a) assembly | J = ∅ | A a point, income 0, ht ≤ liquid(ticket) by ticket monotonicity | holds |
| 2.7(c) | b = (1, 2), one index, ε = 1 | δ = 1/2, c = (1, 3.297), ℓ_c = 1.193; loss #t·#N(log 2 + δ) ≤ #N(#t log 2 + ε) | holds |
| 3.8(a) Ruzsa | route | (Y + X, X + Z) ↦ (Y + X, Z − Y) bijective; terms are combine(x, X, y, Y) and combine(y, −Y, z, Z) | holds from 0.15(c), (d) |
| 3.8(c) | Y constant | combine = H_x(X) = e_x; balance e_x + income + Σ e(S_i) = e_x + e_y | consistent |
| 3.9 | both alternatives of the free clause; I = ∅ | losses sum M + Σv_i − u(e_x + e_y − combine) ≤ Δ + E; Σ p_i loss_i ≤ D(Δ + E) − (D − q)Δ; payout with νρ = uθ, θ ≤ B | holds |
| 3.10(a) | b = (1, 3/2), a = 1, m = 3, L = 4 | Fit: 0.5 ≤ 1, 1.5 ≤ 2, 1.5 ≤ 1.7; p = 1/3, q = 1/4, μ_(L·b) = 1/12, a m μ = 1/4; cost = a·excess/L by expansion; fuel bounds from m ≤ L, ℓ ≤ 1 | holds |
| 3.10(b) flight | u = eu_t, ν = hu_t, Δ = gain | cost(z) + Σ credit ≤ h_t(x) − q_t e_t(x) + C + (q′ − q_t)gain + DE + B(gain + E) + ε | holds |
| 3.10(c) clip | route | fuel(v′) + (V′ − v′)/L = fuel(V′); errors (4r/e^(v′) + 4r/e^(V′))/L | holds |
| 4.11(a) | ℚ, n = 10, k = 2, f = (3, 7), e^w = 14 | roll = (0, 3, 37); mirrors 0.37, 3.7; digits 0, −1; 14/18 = 0.778 ≥ 0.7; fixed point (ε + e^w/2)/n = ε at ε = e^w/(2(n − 1)) | holds |
| 4.11(b) radix | w = 10, v = 5, r = 2 | 152.52, n = 154, log n = 5.037 ≤ 5.067; 147.96 ≤ 148.41; general: log n ≤ w − v + 4r/e^v + 2e^(v−w) | holds |
| 4.12(c) exchange inequality | general | t-terms zs·t − s·t + (1 − z)s·t = 0; constants (3 − z)s both sides; k-terms (3 − z)sk ≤ 3sk | holds |
| 4.12(c) weight step | z = s = 1/2, Θ = 1 | 20.318 − 11.199 = 9.119 ≥ 5.449; general surplus 3Θs(4 − 2 log 2) ≥ zs | holds |
| 4.12(c) width lemma | X = Θ = 1, z = 1/2 | Y = 101, Y/z² = 404; excess = zX(98 − 100z) + zΘ(68 − 72z) − z ≥ zX(98 − 100z) + zΘ(65 − 70z) = 39; u_j ≤ z²(1 + z); slack(s₀) ≤ qz | holds |
| 4.12(b) coarse | C = 1 | 101 + 408 + 5 + 14 = 528 = 122 + 406; steps at g = C, t^(1/4), 10t each within the stated bounds for t ≥ C, y ≥ 10 | holds |
| 4.12 Check B_A | A = {(0, 3), (2, −1)} | min(4s, 2): 0, 1, 2, 2; with x + sd at s = 3: −1 | correct |
| 5.13(a) | route | feeG − μ(vol − ℓ)/n = μ((R − log 2π − γ)/2 + wt ℓ) + edge = target; deficit ≤ g + 1 − (1 + log 2π)/2 + 5e^(−g) | holds |
| 5.13(b) | refBand; every band | edge 0.3183 ≤ 0.3498; the bound reduces to log z ≤ z − 1 for every band; 1.4648, 1.5803; max of p log(3/p) on (0, 1] is 1.0986 | holds |
| 5.13(c′) | T = 0 | deficit ≥ (w − R/2 − mℓ/n − e/n)/L ≥ −T e^(−w)/L | holds at every w (C05) |
| 5.14(a) | b = (1, 3/2), τ = p/10000 | 9.63·10^(−5) ≤ 5.33·10^(−4); 2.41·10^(−5) ≤ 1.33·10^(−4); fit of wing(u): 1.5002a ≤ 1.7·0.9998a | holds |
| 5.14(c) bid | M = e_low(f), v₁ = e_low(z), θ = 0, p₁ = p_s | eu_t·e^desk_f = e_low(f); hu_t·ht_z = cost_low(z) + p_s e_low(z); income bound e_low(z) − 3 − ε | holds |
| 5.14(e) | route | 4(p + 16τ) log(3/p) + 210(p/3)^10 ≤ 10 p log(3/p); g + 2 ≤ 12 log(3/p); delay + R + 20 ≤ lag·log(8/(v − u)) from x + y ≤ 2xy for x, y ≥ 1; 12τ(v − u) ≤ v − u | holds |
| 5.14 Check | ℚ | starting 7.324; lag 23·11.408 = 262.4 ≥ 26.4 | correct |

## Supplier citations

Read at the head of the open pull request that adds PressureLawsAndTaggedPackets.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.15 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8 | yes | yes | order on tests, Q, ent, reveals; all eight flow laws |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.9, 2.1 | yes | yes | slabs are positive cells; cut law; branch(v, 0), ghost₀ commutes; Tag; PowerTag; tag rule for K Galois on horizontally bounded cells |
| 1.2 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4, 1.5, 1.7, 1.8, 1.9, 2.2, 2.3, 2.5, 2.9 | yes | yes | kernel, block, merge and image clauses of Grading as used; quiet law and forwardness in Probing; Upgrade |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 1.10, 2.1, 2.3, 2.5, 2.6 | yes | yes | Harvest's clause for a Galois field mapped into the setup's field |
| 1.4 | PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5, 2.9, 2.12 | yes | yes | r_F with its fundamental domain is in §2.12 ("Packet estimates") |
| 2.5 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 2.3, 2.5 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §§2.3, 2.5, 2.9 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §§2.1, 2.5 | yes | yes | sensor clause with loss ≤ ℓ_b |
| 3.8 | PressureLawsAndTaggedPackets §§1.7, 1.8, 2.3, 2.5, 2.9 | yes | yes | Dom's spectator clause; Free |
| 3.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | |
| 3.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.6, 2.9 | yes | yes | Scale, Fit, rate as used (C04 for §§2.5, 2.12) |
| 4.11 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.12 | yes | yes | |
| 5.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.6, 2.7, 2.8, 2.11, 2.13 | yes | yes | Caps asks band ratio ≤ 2, met by high bands; no Galois hypothesis in Caps; vol_K, feeG, span |
| 5.14 | PressureLawsAndTaggedPackets §§2.1, 2.6, 2.7, 2.8, 2.9, 2.11, 2.13 | yes | yes | SeedGate(D) matched clause by clause with 5.14(c) |

Dependency check: `depcheck: 94 roadmaps, 399 edges, 0 problem(s)`.

Section check: `sections: 0 finding(s)` (citations of PressureLawsAndTaggedPackets read against the head of the open pull request that adds it).

## Verified sound

- Declarations read: 10 of 10, each against its README statement and against the library's LP.lean; `solution : Solution` opened in Sharp/LP/Solution.lean (closed term, D = 16 + 20CA, G = A·2 log(3/p)), and `factor C = 122C + 406C⁶` in Sharp/LP/Coarse.lean.
- Targets read: 15 sections, every clause; 30 rows computed above.
- Locators verified: OAI26RHE 3.6.9 and Definition 3.127 (printed p. 261), 3.6.10 and Lemma 3.130 (printed p. 264); OAI26lib Flow/Motion.lean (all fourteen names of 0.15 present), Sharp/Protocols/Seed.lean (lag, lag_pos, affordable, widening, budget, Kite.seed), Sharp/Protocols/Dock.lean (joint_cap, dock, land), Sharp/Protocols/Floor.lean (debit, broad, eventually_small, Wing.floor, Wing.bounds, Wing.zero), Sharp/Protocols/Swap.lean (stopped, total, expense), Sharp/LP.lean, Sharp/LP/Solution.lean, Sharp/LP/Coarse.lean.
- Checks tested: 30, all true once read with the ranges C03, C05 and N02 supply; none vacuous (each names the wrong variant it excludes).
- Sibling citations checked: 14 needs lines, 71 section citations of PressureLawsAndTaggedPackets, all found and all stating what is used; RankAndOrderOfVanishing §4.1 exists; ParetoEfficiencyAndScalarization and ZerosOfEllipticLFunctions are open pull requests and TateShafarevichFiniteness is on main (named, not consumed).
- Pinned declarations: the 23 Mathlib names of the supplier contracts exist at the pin (`Chebyshev.tendsto_theta_div_atTop` in Mathlib/NumberTheory/LSeries/WeakPNT.lean, `Ideal.pow_right_mono` in Mathlib/RingTheory/Ideal/Operations.lean); Tau Ceti `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` exists in TauCeti/Topology/LocallyConstant/SeparatesPoints.lean with the statement the README gives.
- Ownership: no roadmap on main or open states desks, batches, swaps, wings, kites, AtWidth or the programme theorem; SieveMethodsAndPrimePatterns §0.11a (successive minima, Davenport) does not state the count of 1.4(b), which rests on the tiling radius; the other parts of the family are targets without text, so nothing is stated twice.
- No gap wording, no supplier addition (none needed), no change outside the folder, no machine path, no pull-request number in the README or the Lean file.
- Filed text: 20 sections compared (the five opening paragraphs, §§1–14, "Why it matters"); departures: none. The filed citations of Part IV §§1, 8(c) and Part V §§1–2 (board issue 40995, "Owned elsewhere") name roadmaps that are neither on main, nor open, nor in the merge order; their statements are stated here as 0.15, the route of 1.4(b) and the route of the Ruzsa inequality in 3.8(a), each with a sentence saying where the family places it: the notion moved down, as the rules on suppliers ask. Every filed status is kept (4.12(b) "proved in the collection's Lean development" borne out by Solution.lean). The additions (0.15, 1.2(c′), 1.2(d)(ii), 3.8(b′), 5.13(c′), (c″), 5.14(e′), (e″)) are each derived in the text and were checked above.

## Not verifiable

- OAI26lib Sharp/LP/Seed.lean (the width lemma) could not be fetched (the service returned an unrecognised file); the width lemma was verified by computation instead, and its library locator is by path only.
- The T2 routes of 1.2(d)(iii), 4.11(b), 5.14(c) and 5.14(d) were checked for the consistency of their constants and of each input with its cited section, not line by line against the library files (Cashbox, Shift, Seeder, SeedRig, SeedExchange, Vanish were not opened).
- The sentences on which part of the family proves which instance (Scope and ownership; Downstream consumers) cannot be checked: Parts II–X and XII are targets on the board without a README. The supplier's own consumer note assigns the coarse input to a planned Part III, the filed text of this roadmap to Part XII.

## Source issues

- none

## For the human reviewers

- **Licence.** All ten declarations of `Suggested.lean` agree in name, binder names and statement with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean (`Exchange` and `AtWidth` are structures there); the filed text gives the repository's licence as Apache-2.0.
- **Not tested.** The arrangement was compared with the library's files, not with an order of its own: sections correspond to groups of library files, as the filed text (board issue 40995) lays them out.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e483e5bc0b6d57fe865fa60957f23583a97e317c", "job": "RT-PressureLawsAndTaggedPacketsPartXI~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
