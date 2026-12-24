<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44507#issuecomment-8021429379 -->
Review (claude) of 87300b4

Verdict: accepted

**Source independence:** 19 passages compared with 2 sources, none shared; largest share OAI26lib, 15 of 28 source mentions (OAI26RHE 13); contents compared with OAI26RHE: independent; with the file layout of OAI26lib: the four layers match its four files, in an order the needs lines force and the filed text prescribes.

**Research link:** the layers restate, at the prime 2, the power lemma and the encoding of initial digits of OpenAI (2026), *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, Lemma 3.118 and §3.6.8, in the form of its Lean library; they feed the seed gate of that programme's gate step. Rests on the README and on OAI26RHE pp. 246–260.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines and every central notion are declarations of the OpenAI collection (openai/math, Gate/Tie, Crown, Prefix, Lane, read as text), which meets the tests of published and of personal mathematics and of importance and fit; neither source is refereed. Field: number theory and algebra, mathematics.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. Every statement of the twelve sampled sections was compared with the library declaration it restates and with the manuscript at its printed locator, every route and Check was recomputed, the 47 supplier citations were resolved at the heads of the three supplier roadmaps, and `Suggested.lean` elaborates with no message. There is one small correction (a cross-reference of the filed text that the README leaves out) and two format notes, none blocking.

## C01 — The filed pointer to the germ stage is not carried

The filed text (board issue 40973, the paragraph "The analytic input") says that no ultrafilter enters and adds, in parentheses, where the ultrafilter of the programme does live: the germ stage on which the gate step evaluates its watches, in Part V §5. The Conventions bullet "What does not occur" (line 51) carries the first half and drops the pointer, so a reader who wonders how "for all large N" meets the watches of the gate step is not told where to look. PressureLawsAndTaggedPacketsPartV has that section at its head as "2.5 The germ stage". The smallest change is one clause at the end of that bullet, outside any needs line: "the germ stage on which the gate step evaluates its watches is PressureLawsAndTaggedPacketsPartV §2.5".

## N01 — The Summary's recovery theorem does not say of which order the outputs are pure

In the Summary (line 10) "pure outputs u_i over inputs p_i of level 0 (i < L)" leaves the order of purity to be guessed from the index range; 3.9(c) has Pure(L, p_i, u_i). "Outputs u_i pure of order L" would say it, as the module docstring of `Suggested.lean` already does.

## N02 — Row and Prefix are defined for every L ∈ ℕ, and at L = 0 their track clauses mention log 0

2.6(a) and 3.8(a) (lines 199–204 and 263–267) allow L = 0, where "z + log L" and "log r_o − log L" have no meaning in prose; the library reads log 0 as 0. No stated result is affected: 2.6(b) has L = 1, 2.6(d) has L ≥ 1, 2.7, 3.10, 4.11 and 4.12 have L a power of 2, and 3.8(b), 3.8(c), 3.9(c) and 3.9(d) are over an empty family at L = 0 (y is the empty sum 0, and s_o 0 lies in every port). A clause in the Conventions bullet on logarithms ("log 0 is read as 0; it occurs only in Row and Prefix at L = 0") would close it.

## Verified sound

**Principles.** No route-specific shortcut (3.10(b), 4.11(e) and 4.12(c) state the general forms beside the filed ones); nothing re-planned (stages, games, selector, widths, fuel, Scale, Cube are cited, not restated); supply runs one way; no passage copied; no algorithm; `Suggested.lean` has no declaration, no `sorry`, no `set_option`.

**Sampled sources (12 of 12 sections).** The library files were read in full as text at commit 25d68c0 and each named declaration compared with the README's statement, hypothesis by hypothesis:

- 1.1: Gate/Tie.lean, Knife.tie, Knife.Near, Near.pos, Knife.Tied, symmetric, tie_form, tie_rate, near (t = 1/2, rates a, b, a + b = r_p, tie ≠ 0), tie_port (x, y positive, V any port), tie_on (P, Q, V All) (OAI26lib lines 23–79). Same.
- 1.2: Tied.localize (V All, ports P, Q All per pair), on, ideal, congr, scale (any knife, no positivity) (OAI26lib lines 83–124). Same.
- 1.3: split_diag (private), Knife.diagonal: P, Q All, P·P ⊆ Q, V, W arbitrary ports, twice and strict as hypotheses, x positive on P, Tied(x, x, z), z on V (OAI26lib lines 136–206). Same.
- 1.4: Game.tie: Fuel z C, 32 ≤ g, exp(−g) ≤ η, any knife, Get g of width a + b + 2Cg (OAI26lib lines 218–234). Same.
- 2.5, 2.6, 2.7: Gate/Crown.lean, Stage.Layers (all, anti, product, twice, strict), Layers.Level with lower, add, sub, sum, Crown.Pure (quiet, level, next), Pure.refl, Pure.tie, Crown.Row, Row.single (0 ≤ η), log_near (η ≤ 1/8), Row.double (1 ≤ L, all u_m positive, i, j ≤ L with i + j = m), Crown.make (cost 4L·exp(−g), width L·w + (L − 1)(2Cg), L = 2^k). Same.
- 3.8, 3.9, 3.10: Gate/Prefix.lean, Crown.Prefix (track, specialize), Prefix.of_rows (m ≤ L, 4ηL ≤ exp(−4g)), Prefix.quiet, Stage.Layers.Decode (quiet, step as an iff on B_0), transfer, raise, power, unpower, recover, Prefix.decode, Crown.budget = 16C + W + 1, Crown.code (wide mode, Get (g + 1)). Same; the library has 3.10 in the wide mode only, as the README says.
- 4.11, 4.12: Gate/Lane.lean, liftO, Width.integer, Crown.Fuel, Crown.fuel, Fuel.B = 1000·budget, budget_ok, big, integral (with Scale; uses only hs.lower and hs.dyadic), tint_factor, seedPrecision = 32 − log ε, seed_big, seed_small, seed (cost 0.9·(L·ε), Cube(L·w + L·(D·log(2L/ε)))); Analytic/Hartley.lean, norm_le_har and abs_har_le. Same.
- OAI26RHE at printed pages: 3.6.4 with Definitions 3.116, 3.117 and Lemma 3.118 on p. 246 (OAI26RHE lines 12571–12594: prime P, 0 < ε < 1/10, budget 0 < δ ≤ 1, width P·w + C·log(2/(εδ)), level(S) = P·level(x)); Example 3.119 and "Selecting frequencies above the mean" on p. 247 (lines 12597–12612; a = 1/P, P − 1 reserved axes, operations K_k on k marked inputs); "Exact divisibility" on p. 249 (line 12732); 3.6.8 "Multiplying the order at a prime P" on p. 259 (line 13231) and "Encoding the initial digits" on pp. 259–260 (lines 13246–13273: multipliers of exponents 0, …, P − 1 of a uniformizer, level min(P·l_i + i), 0 < β < 1/10, cost at most Lβ, width L·w + C·L·log(2/β)). Printed page numbers equal the page positions. All as the README and the manifest give them.

No locator was flagged by the author as unverified.

**Adversarial pass.** Values computed by me.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions, knives | (1/2, 0.1), (0.6, 0.1) at r = 1 | lo + hi = 0.4 + 0.6 = 1; 0.5 + 0.7 = 1.2 | t = 1/2 is what gives lo + hi = r | none |
| Conventions, Bound over ℚ(i) | 1 + i; (1 + i)/2 | abs = 1.4142 ≤ e; norm of (1 + i)/2 is 1/2, not an integer | true | none |
| 1.1(c) near legs | t = 1/2, η = 0.1, r = 1, a = 0.3; t = 0.6, a = 0.4; t = 0.4, a = 0.6 | b = 0.7 > hi = 0.6, tie = s_p(xy) − s_p(yx) = 0; b = 0.6 ∈ [0.5, 0.7]; b = 0.4 ∈ [0.3, 0.5] | the two cases close only at t = 1/2: (1 − t + η) ≥ t + η iff t ≤ 1/2, (1 − t − η) ≤ t − η iff t ≥ 1/2 | none |
| 1.1(b) Near.pos | r = 0, a = 0; r = −1 | Near(0, 0) holds with a = 0; lo(−1) = −0.4 > hi(−1) = −0.6 | r > 0 needed | none |
| 1.1 Check, the unit | x = y = 1 | 1 has rate 0 (Part VI §1.3(a)), 0 < lo(r_p); s_p(1) = 0 (§1.3(d)); tie = 0 − 0 − 0 | true | none |
| 1.2(d) scalars | a = b = 2 | Tied(2x, 2y, 4z); a linear law would give 2·s_p z = 4·s_p z | bilinear; wrong model excluded in characteristic ≠ 2 | none |
| 1.3 diagonal lemma (headline), Step 1 | tie(u + v, u + v) | tie(u, u) + tie(v, v) + 2·tie(u, v) by bilinearity and symmetry; Lt(c)·Lt(c) ⊆ Lt(2c), 2c ≠ 0 | route closes; "twice" is what removes 2·tie(u, v) | none |
| 1.3 Checks | ℤ, ϖ = 2, k = 1: x = 4, 2; ϖ = 4, k = 0: x = 2 | 16 ∈ 8ℤ and 4 ∈ 4ℤ; 4 ∉ 8ℤ; 4 ∈ 4ℤ but 2 ∉ 4ℤ | strict holds at 2, fails for the powers of 4 | none |
| 1.4 width | C = 1, g = 32; C = 1, g = 2 | C(g + 1) + 2 = 35 ≤ 64; 5 > 4; 2e^(−(g+1)) = 0.7358·e^(−g) ≤ e^(−g) | true for g ≥ 32 | none |
| 2.5 layers | B_n = A; B_n = {0}; ℤ₃ at n = 0, u = 1 | all four laws hold in the first two; 2 ∉ 3ℤ₃ | "twice" pins the prime 2; Pure excludes the output 0 through "next" | none |
| 2.5(c) | indices in 1.3 | P = B_(Ln), Q = B_(2Ln), V = B_(2Ln+1), W = B_(Ln+1): twice at 2Ln, strict at Ln (2·Ln + 1) | matches the laws of 2.5(a) | none |
| 2.6(c) log bound | η = 1/8, r = 1, a = 3/8, 5/8; knife (1/2, 0.45), a = 0.05 | 0.2877 and 0.2231 ≤ 0.5; 2.3026 > 1.8 | η ≤ 1/8 needed | none |
| 2.6(d) radii | L = 1, 2 | 4η + (ε − 8ηL) ≤ ε − 4ηL iff 4η ≤ 4ηL; radii ε − 4η, ε − 8η, ε − 16η | true for L ≥ 1, η > 0 | none |
| 2.7 power lemma at 2 (headline) | L = 1, 2, 4, 8 | costs 4, 8, 16, 32 (×e^(−g)); doubling 4L + 2L + 1 = 7, 13, 25 ≤ 8, 16, 32; width 2(Lw + (L − 1)2Cg) + 2Cg = 2Lw + (2L − 1)2Cg; ties 2L − 2 + k = 3, 8; indices at L = 2: (0, 0), (1, 0), (1, 1) | true | none |
| 3.8(b) | L = 4, m = 2, tint (1, 1, ϖ, ϖ), c = (1, ϖ, 1, ϖ); L = 1, g = 32, η = e^(−256); L = 0 | c_i·tint_i² = 1, ϖ, ϖ², ϖ³; 4e^(−256) ≤ e^(−128); empty sum 0 lies in every port | true | N02 |
| 3.9(a) Decode | ℤ₂: ϖ = 2; ϖ = 4, n = 1, u = 1; ϖ = 1, n = 0, u = 1 | iff holds; 4 ∈ 4ℤ₂ but 1 ∉ 2ℤ₂; 1 ∈ ℤ₂ but 1 ∉ 2ℤ₂ | the step clause pins the order of ϖ | none |
| 3.9(c) recovery (headline) | exponents in the step n → n + 1; ℤ₂, L = 2: (1, −1), (4, 4), (4, 1) | L(n + 1) ≥ Ln + 1 + i for i < L; L(n + 1) + j ≥ Ln + 1 + i for j < i; Ln + j ≥ Ln + 1 + i for j > i; u_0 + 2u_1 = −1, 12, 6 of order 0, 2, 1 | true; without multipliers 1 − 1 = 0 recovers nothing | none |
| 3.10 cost, width, radius | g = 32, C = 1, W = 0, L = 1, 2, 4 | t = 256, 261.5, 267.1; log cost −254.6, −258.8, −262.9 ≤ −33; slack 544, 588.5, 667.7 ≥ log L; 4ηL = 4L^(−7)e^(−8g) ≤ e^(−4g) | true; 7g ≥ 1 + log 4 and 4g ≥ log 4 | none |
| 3.10(b), every mode | each law of the route | 2.7 is stated for any mode; Part VI §3.11(a) gives products, scaling by Bound(z, b, c) and sums in any mode; C ≥ 1 from Fuel(z, C) | follows by the same route | none |
| 4.11(a) | ℚ(√2), (√2 − 1)^n | bounded by 1 at one embedding, (1 + √2)^n at the other, pairwise distinct | the bound at every σ is needed | none |
| 4.11(b), (d) | ϖ = 1 + i; L = 4, m = 2; m = 0 | √2 ≤ e^W for W = 1 and W = 0.3466; β ≥ 17, B ≥ 17000; n = (0, 1, 0, 1); at m = 0, t^0 = 1 and n = i | true | none |
| 4.11(e) against (c) | (m, L) = (1, 4) | m ≤ L = 2² but L > 2m, so Scale fails | (e) strictly more general; the library's proof uses only m ≤ L and L = 2^k | none |
| 4.12(a) | ε = 1, e^(−1), e^10 | g_ε = 32, 33, 22; e^(−128) = 2.6·10^(−56) ≤ 0.01 | ε ≤ 1 needed | none |
| 4.12 seed transaction (headline) | L = 1, ε = 1; L = 4, ε = 10^(−3); z = 1 + i | 34 ≤ 69.3; 42.3 ≤ 898.7; β(g + log L) + 2 ≤ 100β·log(2L/ε) − 2β + 2 ≤ D·log(2L/ε); (har², har̄²) = (4, 0), sum/2 = 2 = abs(z)²; 2e^X ≤ e^(X+2)/2 as 4 ≤ e²; cost e^(−33)ε = 4.7·10^(−15)ε | true; Cube(w) gives abs(σ(z)) ≤ e^w/2 ≤ e^w | none |

**Library declarations opened at the pin** (elaborated with `#check` against the pinned Mathlib): `NumberField.Embeddings.finite_of_norm_le` (`Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean`; K a number field, A a normed algebraically closed field over ℚ, the set of integral x with ‖φ x‖ ≤ B for all φ : K →+* A is finite; it includes no bound on the degree, the field is fixed), `Real.log_le_sub_one_of_pos` (`Mathlib/Analysis/SpecialFunctions/Log/Basic.lean`), `Real.add_one_le_exp` (`Mathlib/Analysis/Complex/Exponential.lean`), `AddValuation.map_add_of_distinct_val` (`Mathlib/RingTheory/Valuation/Basic.lean`; value min), `NumberField.RingOfIntegers` (defined for every field), `Filter.atTop`, `Filter.Eventually`. All exist with the statements the README gives. The pinned Tau Ceti has no stage, port, knife, selector or game.

**Duplication audit.** Searched the open roadmaps and main, by object, for Tied, Row, Decode on layers, the diagonal lemma of a tie, the seed transaction and prefix fuel: the only texts that mention them are parts of this family, and each cites this roadmap (PressureLawsAndTaggedPacketsPartIX recalls prefix fuel with the citation of 4.11(b); PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI say in their scope sections that ties, the power lemma at 2, prefixes and the seed transaction belong here). The prefix codes of EntropyAndSourceCoding §2.1 and TypeTwoComputability §0.2, and PDE §7.3 and DispersiveHarmonicAnalysis §2.2, exist under those ids on main and are other objects, as the README says. No open pull request changes this roadmap, drops an id it cites, or adds the same id to a supplier; the package adds nothing to any supplier.

Overlap check: read PressureLawsAndTaggedPacketsPartIX, PressureLawsAndTaggedPacketsPartVI, PressureLawsAndTaggedPacketsPartV (and PressureLawsAndTaggedPackets); nothing shared: each names this roadmap as owner of the tie, rows, the prefix relation, prefix fuel and the seed transaction.

**Supplier order.** Dependency check: `depcheck: 109 roadmaps, 500 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `0 finding(s)` (no CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED), the three suppliers read at the heads of the open pull requests that add them. PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI are earlier in the merge order; PressureLawsAndTaggedPacketsPartVIII, IX, X and XII are named as consumers or boundaries only, never on a needs line. The plan declares no gap and the README has none.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: stages, ports, Ge, Le, rate, points, "lies on" | |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes: P·Q ⊆ V, ports closed under sums | |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes: 1 has rate 0, s_p(1) = 0, Ge, Le ports | |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes: All ports Hardy; multiplication, blade after a form, differences, flips are forms; (d) doubles | the expansion is its clause (d) on doubles |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes: selector a form with values of rate r_p; s_p(xy) above hi, 0 below lo | |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes: ⊤ is All; ideal ports | |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes: Ge(0) a port, closed under differences | |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes: the form property for Hardy ports | |
| 1.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes: a port containing every slice contains the element | |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes: split, cuts keep ports and commute with slices, Lt·Lt, Gt·Gt for c, d ≠ 0, location of a rate, slab criterion | |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes: the selector is a form | |
| 1.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: watches are K-algebra maps; Get(a), Get(b) with c + 1 ≤ a, b give Get(c) | |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes: Cuts_d | |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes: monotone, products add, difference of two of width a has width a + 1 | |
| 1.4 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes: (c) for g ≥ 32, e^(−g) ≤ η, width a + b + Cg | |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes: hues are All ideal ports | |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes: ⊤, ⊥ All ideals | |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes: closure laws of "lies on" | |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes: Ge is scalar | |
| 2.6 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes: Like laws; T(j, a)·T(k, b) ⊆ T(j + k, a + b); On gives every window; windows shrink | |
| 2.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: Win of an always-true predicate, composition with a + b ≤ c, finite families, positive watch values | |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes: knives | |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes: Fuel | |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes: ideal ports are scalar | |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes: tracks scalar; Like compatible with scalars and finite sums | |
| 3.9 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | |
| 3.9 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes: Like an equivalence | |
| 3.10 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: finite families, weakening in the cost | |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes: (b) modes, admissible, active | for a number field; any field is Part VI §3.11 |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes: Bound scaling, sum of n signals when n ≤ e^(b−a), in every mode | |
| 3.10 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | yes | yes: Scale(m, L, a) | |
| 4.11 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes: (b) wide mode; (c) tint = 1 for j < m, ϖ for j ≥ m | |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.11 | yes | yes: Width, Bound | |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes: C ≥ 1 | |
| 4.12 | PressureLawsAndTaggedPackets §1.10 | yes | yes: a cube at w bounds abs(σ(y)) by e^w/2 | 4.12 uses the weaker e^w |
| 4.12 | PressureLawsAndTaggedPackets §2.9 | yes | yes: Scale, Cube, SeedGate | |
| 4.12 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes: weakening in the cost | |

Outside the needs lines: PressureLawsAndTaggedPacketsPartV §4.9 (the outline's step on the seed gate) and §2.3(e), RankAndOrderOfVanishing §4.1 (the statement P(σ)), and the Conventions of PressureLawsAndTaggedPackets (Arch K, the Hartley coordinate) exist and say what the README reports.

**Completeness.** Every section has its hypotheses, a needs line, a locator and a status; each layer has Examples and Dependencies, which agree with the needs lines. All 33 Checks were recomputed and are true; each tells the stated object from a named wrong variant (t ≠ 1/2, a wide knife, ϖ = 4 or 1, a sum without multipliers, a bound at one embedding, ε > 1). The organisation is by dependency. No process words, pull-request numbers, LaTeX delimiters or machine paths in the README, the Lean file or the manifest. `metadata.toml` has `topic = "math.NT"` and `core = true`, which fits a number-theory roadmap.

**Lean form.** `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartVII/Suggested.lean` exits 0 with no message (there is no declaration, hence no `sorry` warning either). The one import exists at the pin. There is no declaration to probe with one tactic or to compare with `#check`, and no backticked name in the README is presented as this roadmap's own; the seven backticked names are Mathlib's and exist.

**Headline theorems.** The diagonal lemma (1.3), the power lemma at 2 (2.7), recovery (3.9(c)) and the seed transaction (4.12(b), (c)). Each is named in the module docstring as not statable, with the missing carriers; I checked the reason: all four are about a stage (a scene with a tripods datum, an action, admissible sums, slices and high cuts), which neither pinned library has and which PressureLawsAndTaggedPacketsPartV §2.3 owns in an open pull request, whose module cannot be imported. Stating them would need that structure copied here. Nothing is padding.

Downstream use: the seed transaction (4.12(b)), as the lane task of SeedGate (PressureLawsAndTaggedPackets §2.9), 9 clauses: live game → PressureLawsAndTaggedPacketsPartV §2.4(b); number field, O_K → Mathlib; prefix fuel and B → 4.11(b); Scale → PressureLawsAndTaggedPackets §2.9; 0 < ε ≤ 1, D ≥ B → stated; Cube of inputs and fillers → PressureLawsAndTaggedPackets §§1.10, 2.9; Win(0.9·Lε) → PressureLawsAndTaggedPacketsPartV §2.4(a); Cube(Lw + LD·log(2L/ε)) of the output, the exponent SeedGate asks → 4.12; Prefix at g_ε with multipliers 1 → 3.8(a), 4.12(a).
Downstream use: the integral prefix code (4.11(c)) with the multipliers tint (4.11(d)), as PressureLawsAndTaggedPacketsPartIX uses it for the front of its lane, 7 clauses: prefix fuel → 4.11(b); Scale and g ≥ 32 → as that roadmap supplies them; bounds e^w at every σ on readings and fillers → 4.11(c); ϖ^n·t_i^m = ϖ^i with n ≤ L → 4.11(d); Get(g + 1) → PressureLawsAndTaggedPacketsPartV §2.4; output bound exp(Lw + β·L·(g + log L)) → 4.11(c) (that roadmap's 16C_f + W + 1 is β); Prefix with its track and specialize clauses → 3.8(a). The interface fits as written there.
Downstream use: recovery and decoding (3.9(c), (d)), 5 clauses: layers → 2.5(a); Decode → 3.9(a); Pure(L, p_i, u_i) → 2.5(b); Level(0, p_i) and Level(Ln, ·) → 2.5(a); Prefix and likeness modulo a hue → 3.8(a), PressureLawsAndTaggedPacketsPartVI §1.6.

**Copyright, licences and scope.** Wording: the 12 sampled statements and 7 further passages (the Summary, the locator paragraphs of 1.1, 1.3, 2.5 and 3.9, items 1 and 7 of the comparison, the module docstring) were set beside the library files and the manuscript. The library's docstrings are a few words each and none is reproduced. The longest run shared with the manuscript is six words, in the report of Lemma 3.118 ("the output frequency divided by P", OAI26RHE line 12591), inside a statement of the lemma's content with its mathematical terms; nothing is copied. Arrangement: against the manuscript, whose 3.6.4 and 3.6.8 treat the power lemma for every prime, the selection above the mean, tag orders and the encoding tree, the layers are the roadmap's own (ties and the diagonal lemma, layers and rows, the prefix relation and decoding, integral signals). Against the library, Layers 1–4 hold what the files Tie, Crown, Prefix and Lane hold; that order is the one the needs lines force (2.5 needs 1.2 and 1.3; 3.8 needs 2.5 and 2.6; 3.10 needs 2.7 and 3.8; 4.11 needs 3.10; 4.12 needs 4.11), and the filed text prescribes these four layers. Reuse: no table, figure or data; no Lean declaration.

Source independence: 19 passages compared with 2 sources, none shared; largest share OAI26lib, 15 of 28 source mentions (OAI26RHE 13); contents compared with OAI26RHE: independent; with the file layout of OAI26lib: the four layers match its four files, in an order the needs lines force and the filed text prescribes.

Research link: the layers restate, at the prime 2, the power lemma and the encoding of initial digits of OpenAI (2026), *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, Lemma 3.118 and §3.6.8, in the form of its Lean library; they feed the seed gate of that programme's gate step. Rests on the README and on OAI26RHE pp. 246–260.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines and every central notion are declarations of the OpenAI collection (openai/math, Gate/Tie, Crown, Prefix, Lane, read as text), which meets the tests of published and of personal mathematics and of importance and fit; neither source is refereed. Field: number theory and algebra, mathematics.

Filed text: 13 sections compared, with the preamble paragraphs (scope, the analytic input, statuses, owned elsewhere, (R1)–(R5), notation); departures: none. §§1–12 are carried clause for clause with their statuses (definitions and T1) and their hypotheses; §13 is the comparison section; the citations follow the filed parts to the ids they have now (Part I §8 → PressureLawsAndTaggedPackets §§1.10 and 2.9; Part V §§3, 4, 8 → its 2.3, 2.4, 4.8; Part VI §§2, 3, 5, 6, 7, 11, 12 → its 1.2, 1.3, 1.5, 1.6, 2.7, 3.11, 3.12; RankAndOrderOfVanishing §5 → its 4.1). Beyond the filed text the package states 3.10(b), 4.11(e) and 4.12(c), each beside the filed statement and said to imply it; each is true by the route given (table above). The one omission, a parenthetical cross-reference, is C01.

## Not verifiable

- PressureLawsAndTaggedPacketsPartX has only a filed text on the board, no README: what the Downstream consumers and the Boundaries say it takes and builds (layers on radios, the seed gate, the constants of the gate step) could be compared with its filed text only in passing, not with a roadmap text. These are consumer notes, not supply.
- PressureLawsAndTaggedPacketsPartVIII was read at its design on the board only; its predicate Near with four arguments is there, the triform sections were not compared.
- The library was read as text and not built; "proved in the collection's Lean development" was checked as "the named declaration has a closed proof term in the file", which holds for every declaration named. The proofs use the collection's own tactics, whose soundness I did not examine.
- The repository's licence file was not opened; the manifest's version note gives Apache-2.0.

## Source issues

- none

## For the human reviewers

- Licence: `sources.toml` records both sources at the openai/math repository with class `author-page` and, in the version notes, Apache-2.0; the README restates the library's definitions in prose under the library's names (Near, Tied, Pure, Row, Prefix, Decode). No Lean declaration is reused.
- Arrangement: Layers 1–4 hold the content of the library files Tie, Crown, Prefix and Lane respectively; the order is forced by the needs lines and the layering is the filed text's (board issue 40973). Reported as a fact, not raised as a finding.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87300b4075b2e54289225cee1890db47d4af037d", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartVII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
