<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43905#issuecomment-7996912239 -->
Red team round 2 pass b (claude) of ea7f4c5

Verdict: accepted

**Source independence:** 20 passages compared with 2 sources (17 of OAI26lib: the eight docstrings and the proof sketch of Sharp/LP.lean, and the docstrings of Sharp/Protocols/Mixing.lean, Seeder.lean and Seed.lean, against the docstrings of `Suggested.lean` and the routes of 3.8, 4.12 and 5.14; 3 of OAI26RHE at 3.6.9, Definition 3.127 and Lemma 3.130), none shared beyond terms of two or three words ("order scale", "extra charge", "relative bandwidth", "standard lowest digits") and one five-word run that the mathematics fixes ("the ceiling of the ratio of", OAI26RHE line 13355); largest share OAI26lib, 15 of 18 locator blocks; contents compared with OAI26lib's file layout: the library has no table of contents, each section groups one to ten of its files as the filed text lays them out, the order is forced by the needs lines (1.1 → 1.2 → 1.3 → 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 5.14), and the routes of 4.12 use a parametrisation of their own (z = 1/n, G = 2A log(3/p)) where the library's sketch has η = 2^(−n) and G = 100(C + log(3/p)): independent. Sharp/LP/Seed.lean could not be read.

**Research link:** the calculus is the working layer under the library form of Lemma 3.130 of OpenAI (2026), *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, which PressureLawsAndTaggedPacketsPartXII is to prove and the collection's formal assemblies use for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26RHE 3.6.9–3.6.10.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: all four headlines are carried by openai/math (Sharp/LP.lean `Solution`, Protocols/Swap.lean, Shift.lean `descend`, Seed.lean `Kite.seed`, read at commit 25d68c0; unrefereed, as is OAI26RHE, an OpenAI Math Release preprint, 2026). Field: mathematics (number theory). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Round 2. The one finding of round 1 and every small correction and note that was applied are repaired at this head, and no repair introduced an error; the one disputed correction stays settled. The full pass, run again with the library files that round 1 did not open (the deck file, the seeder, the seed exchange, the floor), found no finding: one small correction and two format notes, none blocking.

Source independence: 20 passages compared with 2 sources (17 of OAI26lib: the eight docstrings and the proof sketch of Sharp/LP.lean, and the docstrings of Sharp/Protocols/Mixing.lean, Seeder.lean and Seed.lean, against the docstrings of `Suggested.lean` and the routes of 3.8, 4.12 and 5.14; 3 of OAI26RHE at 3.6.9, Definition 3.127 and Lemma 3.130), none shared beyond terms of two or three words ("order scale", "extra charge", "relative bandwidth", "standard lowest digits") and one five-word run that the mathematics fixes ("the ceiling of the ratio of", OAI26RHE line 13355); largest share OAI26lib, 15 of 18 locator blocks; contents compared with OAI26lib's file layout: the library has no table of contents, each section groups one to ten of its files as the filed text lays them out, the order is forced by the needs lines (1.1 → 1.2 → 1.3 → 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 5.14), and the routes of 4.12 use a parametrisation of their own (z = 1/n, G = 2A log(3/p)) where the library's sketch has η = 2^(−n) and G = 100(C + log(3/p)): independent. Sharp/LP/Seed.lean could not be read.

Research link: the calculus is the working layer under the library form of Lemma 3.130 of OpenAI (2026), *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, which PressureLawsAndTaggedPacketsPartXII is to prove and the collection's formal assemblies use for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26RHE 3.6.9–3.6.10.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance and fit: all four headlines are carried by openai/math (Sharp/LP.lean `Solution`, Protocols/Swap.lean, Shift.lean `descend`, Seed.lean `Kite.seed`, read at commit 25d68c0; unrefereed, as is OAI26RHE, an OpenAI Math Release preprint, 2026). Field: mathematics (number theory). No cited author matches the pull request's author.

## Round 1 findings at this head

| round 1 remark | repaired passage at this head | state |
| --- | --- | --- |
| pass a F01 = pass b C01: the Lean docstring's seed law omitted the pressure laws | `Suggested.lean`, third "not statable" item: "under the pressure laws, the world and tag rules, Gaussian coupons, Harvest and Destruction, for `K` Galois and a seed gate with constant `D ≥ 1`". Equals the instance list of the library's `Kite.seed` (WAPI, IsGalois, Laws, Gaussian, Harvest, Destruction; OAI26lib line 68) | repaired |
| pass a C01: the owners of the classes' instances differ from the supplier's consumer note | unchanged, disputed with a reason: the parts named (PressureLawsAndTaggedPacketsPartIII, PartIV, PartV to PartX, PartXII) are packages on the board, so the sentence names roadmaps that exist; the reason stands | settled, not re-raised |
| pass a C02: "the statement P" has a parameter | Scope, analytic input: "the statement P(1/2) of RankAndOrderOfVanishing §4.1". That section defines P(σ) and its clause (b) concludes P(1/2); PressureLawsAndTaggedPackets §2.11 has `Coarse(κ) ⇒ Calibrated(κ) ∧ P(1/2)` | repaired |
| pass a C03: "decks of a flow" undefined | 3.8(a): "A *deck* of a flow is a context with starts and a map on its symbol set, taken up to reindexing the desks and to adjoining desks the map does not read … no statement here uses decks." Checked against OAI26lib Flow/Deck.lean: `Var` has exactly the three fields, `Var.Rel` the two clauses `reindex` and `drop`, the sum is `add_mk` (product context, starts joined, sum of the maps), and Mixing.lean `combine.deck` is the stated identity at starts 0 | repaired; the new text is true |
| pass a C04 = pass b C04: needs lines of 3.9, 3.10, 5.13, 5.14 lacked §§2.5 and 2.12 | the four needs lines and the Dependencies paragraphs of Layers 3 and 5 now list PressureLawsAndTaggedPackets §2.5, and those of 3.10, 5.13, 5.14 also §2.12; each needs line equals its Dependencies sentence | repaired |
| pass a N01 = pass b C03: the one-pair Check of 4.12 without ranges | "Hard(R, M, C, c) holds for M > 0, C ≥ 0 and every c ≥ 0 (the theorem has C ≥ 1 and M ≥ e^(t/10))"; recomputed: with h′ = (0, 0) the cost clause is 0 ≤ Cg⁴(e^(−g) + 1/M) + c(g), true in these ranges, false at (C, M, c, g) = (−1, 1, 0, 1) | repaired |
| pass a N02 = pass b N03: the Junk-values line on B_A | "B_A(s) of 4.12(a) … the values x_h + s(d_h + 1) for h ∈ A form a nonempty set bounded below by 0" | repaired |
| pass b C02: "uses the radix register instead" | Compared only: "also reveals a radix sum of independent copies first, and then their quotients by the ceiling of the ratio of the sides … 4.11 keeps the register and replaces the quotients by rounded digits"; agrees with OAI26RHE 3.6.9 (p. 261; OAI26RHE lines 13330–13356) | repaired |
| pass b C05: "(c′) holds only for large w" | Check of 5.13: "which is why the bound −ε of (c′) holds only for large w" | repaired |
| pass b N01: "restating the formal library" | Summary: "The eleventh of the twelve parts of the PressureLawsAndTaggedPackets family" | repaired |
| pass b N02: the range of the Check of 2.6 | "On an alphabet α with at least two points, Refundable(id, 0, ρ) fails for every ρ > 0 … an injective π into α"; recomputed: e_y = log 2, e_k = 0, income = log 2, ht_k + ρ log 2 ≤ 0 impossible as heights are nonnegative (PressureLawsAndTaggedPackets §1.8) | repaired |

## C01 — The needs line of 5.14 omits §1.2, whose merges its statement names and whose clause (c) its route cites

A reader who checks 5.14 against its needs line does not find where two of its inputs come from. Clause (c) is stated "for every merge zf of the desks of z and f", and a merge is defined in 1.2(b); the route of (c) takes "the bid's clauses from 1.2(c), 2.6 and the upgrade's loss". The needs line of 5.14 (line 537) reads "§§1.1, 1.3, 1.4, 2.6, 3.8, 3.9, 3.10, 4.11, 4.12 and 5.13", and the Dependencies sentence of Layer 5 (line 554) the same. The filed text (board issue 40995, §14) has "Needs: §§1–13", which contains §2. Nothing in the order changes, since 3.8 already needs 1.2; add 1.2 to the needs line of 5.14 and to its Dependencies sentence. The other fourteen needs lines were compared with the sections their statements and routes cite and list them all.

## N01 — In the route of 1.1(c) (line 109), "by its §1.4" means PressureLawsAndTaggedPackets §1.4, while this roadmap has a 1.4 of its own; "PressureLawsAndTaggedPackets §1.4", as two lines above it, cannot be misread.

## N02 — The module docstring of `Suggested.lean` gives the expense of a swap as "price at most `ht_x + liquid_y(ticket)` after the refund"; 3.8(c) has r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket). The paraphrase is true but leaves out the shots' prices; the inequality itself is as short.

## The pass: Suggested.lean

Ten declarations in `namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI`; the file has no `variable` and no `include`, so no declaration can lose a binder, and the ten elaborated types were read. Each was compared with README 4.12(a)–(b) and with OAI26lib Sharp/LP.lean, opened this round.

| declaration | context | README | compared, with the instances tried | result |
| --- | --- | --- | --- | --- |
| `Pair` | structure, x d : ℝ | 4.12(a) | fields | same |
| `Region` | abbrev ℝ → ℝ → Set Pair | 4.12(a) | type | same |
| `Exchange` | def, Prop | 4.12(a), five clauses | (k, φ; h, l, h′, l′, t); at h = l = h′ = l′ = (0, 0), t = 0 it reads 0 ≤ φ and 0 ≤ k | same |
| `AtWidth` | def, Prop | 4.12(a) | ∃ D outside ∀ u; `Icc 0 1`, `Icc 0 2`, `Ioc u 2`; 8/(v − u) ≥ 4 on the range, so the logarithm is ≥ log 4 > 0 | same |
| `Seed` | def | eventually in w, ∃ J | quantifier order | same |
| `Reach` | def | frequently in w | quantifier order | same |
| `Hard` | def | ∀ g ≥ C, eventually in w | `M⁻¹` (M = 0 gives 0; both theorems have M ≥ 1 or M ≥ e^(t/10)) | same |
| `Soft` | def | ∀ g ≥ C, ∀ W, eventually in w, seven clauses | all seven | same |
| `programme_coarse` | theorem, 1 ≤ C | 4.12(b) coarse | D after C, before t; M, R, X, Θ after t. R ≡ {(0, 0)}: hypotheses and conclusion hold. R ≡ {(0, 1)}: Seed(R, 0, 1) holds (exchange with t = 0, as 1 ≤ 0 + Θ log 4), Hard fails (1 ≤ e^(−g) is false), so no contradiction | same as the library's `Solution.coarse` |
| `programme_sharp` | theorem, 1 ≤ C | 4.12(b) sharp | D depends on C alone; `log (3 / p)` with p > 0, `g ^ 6 / M` with M ≥ 1; R ≡ {(0, 0)}: Soft holds with t = 0, conclusion holds | same as `Solution.sharp` |

Headline theorems of the README (Summary): swap balance 3.8(c), descent of widths 4.11(b), scalarised programme 4.12(b), seed law 5.14(e). Statable at the pins: 4.12(b) alone, stated in both clauses. The other three are named in the module docstring with the carriers they lack (contexts, flows, setups, desks, batches, the classes of Layer 2 of PressureLawsAndTaggedPackets: none in Mathlib or Tau Ceti at the pins). Padding: none; each of the eight definitions occurs in a theorem. No `set_option`, no `lemma`, no sorry'd data, no `example`, one Mathlib import.

## The pass: README targets

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| 0.15(a), (b) | one desk of entropy e: (s, d) = (0, 2) and (−1, 0) | reveal law: Q(v, 0, exact(2, id)) = 2e = 2·ent(id); at s = −1, Q(v, −1, exact(0, id)) = e against 0; in (b) the convex step gives φ(d) ≤ (1 − 1/a)φ(0) + d·ent(f) + Σ(E − s_i)e_i/a | holds; both Checks correct |
| 0.15(d) | fresh desk on A twice, f = g = u = id | 2 log #A on both sides; without u the right side is ≤ log #A; Step 3 uses only "convex and constant on [1, ∞)" | holds |
| 1.1(c) | b = (1, 2) with (1, 1.5), (1.45, 2) and with (1, 1.4), (1.5, 2) | z ∈ (1.45, 1.5); the three cases of a band j inside b recomputed with strict inclusions; (1.35, 1.55) inside neither band of the second pair | holds |
| 1.1(d) | b = (1, 2), t = 1.45 and 1.499, y = 10 | 0.4055 + 0.3216 = 0.7271; 0.6938; ratios 1.5 and 1.379; μ: (0.3333 + 0.1897)·10 = 5.230 ≤ 5.5; ℓ_c ≥ (b − a)/(4a) for both halves | holds |
| 1.1(b), order 1 | PowerTag(κ, b, 1, x, f) against Tag_x(b, κ∘f) | the evaluation at ι_v∘κ of the projected signal of f is Σ_a ghost_0(proj 1_a)·ι_v(κ(f(a))), that of κ∘f at ι_v | equivalent |
| 1.2(c) | vanishing along Carries | Carries speaks of horizontally bounded cells, Vanish of positive ones; a positive set is horizontally bounded with a > 0 (PressureLawsAndTaggedPackets §1.1) | holds |
| 1.2(d)(ii) | ℤ × ℤ with (1, 1), (0, 2); three points with M = {f(1) = f(2)}; α empty; f constant | (0, 1) not in the subring, = ½(0, 2) over ℚ; (1, 1, 0) ∈ M, (1, 0, 0) ∉ M; the member t of the induction has t(a) ≠ t(a′) in both cases | holds; needs a field |
| 1.2 Check, point model | e_(F,U) = id if 0 ∈ U, else 0 | cells left of 0 and positive cells avoid 0, so forward and every map vanishes | correct |
| 1.3(d), (e) | 3 lanes, e^desk = 6, ht = 3; reveal batches as ε → 0 | e = 2, h = 1, 3·excess = 3 − 6mμ/n; (mμ/n)H ≤ r + ε for every ε | holds |
| 1.4(b) | ℚ at w = log 100; the two volume comparisons | 101 points, log 1.01 = 0.00995 ≤ 4r/100; upper: log(1 + u) ≤ u; lower: log(1 − u) ≥ −2u at u = 2r/e^w ≤ 1/2; Hartley covolume 2^(r₂)·2^(−r₂)·abs(d)^(1/2) | holds |
| 2.5 Check | t = 0 in both bounds | cold(exact(d, f)) = d·H(f) | correct |
| 2.6(a) | J empty; d_j(σ) = 0; rate 0 | receipt k = y with income 0 and ht_y ≤ liquid_y(ticket∘π) by ticket monotonicity; the stamped bound of the tape with postage ρ gives the refund | holds |
| 2.7(c) | b = (1, 2), one index, ε = 1; t empty | δ = 1/2, c = (1, 3.297), ℓ_c = 1.193; loss #t·#N(log 2 + δ) ≤ #N(#t log 2 + ε); y = x when t is empty | holds |
| 3.8(a) Ruzsa | f = Y, g = X∘pr₁, u = X∘pr₁ + Z∘pr₂ | (Y + X, X + Z) ↦ (Y + X, Z − Y) is a bijection of A × A; the classical form H(X + Z) + H(Y) ≤ H(X + Y) + H(Z − Y) | holds; agrees with the library's `ruzsa` |
| 3.8(c) | Y constant; the three kernels | e_k = e_x + e_y − combine, e_k′ = e_k − income, e_k′ = Σ e(S_i); expense telescopes with ht ≥ 0; Free absorbs exact(η, Y∘pr₂) | holds |
| 3.9 | both alternatives of the free clause; I empty with E = Δ = 0 | losses sum to M + Σv_i − u(e_x + e_y − combine) ≤ Δ + E; Σp_i·loss_i ≤ D(Δ + E) − (D − q)Δ; payout with νρ = uθ, θ ≤ B | holds |
| 3.10(a) | b = (1, 3/2), a = 1, m = 3, L = 4 | Fit: 0.5 ≤ 1, 1.5 ≤ 2, 1.5 ≤ 1.7; p = 1/3, q = 1/4, μ(4, 6) = 1/12; cost = a·excess/L by expansion; fuel within [w/L − R/2 − 1, w/L] | holds |
| 3.10(b), (c), (d) | u = eu_t, ν = hu_t, Δ = gain; clip through the stain of the full chest batch | cost(z) + Σcredit ≤ h_t(x) − q_t e_t(x) + C + (q′ − q_t)gain + DE + B(gain + E) + ε; fuel(v′) + (V′ − v′)/L = fuel(V′); stain: e_k = e_x + e_x′ − combine and the second coordinate has entropy e_k | holds |
| 4.11(a) | ℚ, n = 10, k = 2, f = (3, 7), e^w = 14 | roll (0, 3, 37); mirrors 0.37, 3.7; digits 0, −1; 14/18 = 0.778 ≥ 0.7; har(roll(i)) − mirror_i = −Σ_(j≥i) n^(i−1−j) har(f(j)) | holds |
| 4.11(b) | w = 10, v = 5, r = 2 | 152.52, n = 154, log 154 = 5.037 ≤ 5.067; 147.96 ≤ 148.41; loss n_K(log n + (w + 1)/k) with (w + 1)/k < e^(v−w); excess: ht_k + r ≤ k·ht_x and (mμ/n)H(register) ≤ r | holds |
| 4.12(c) exchange inequality | general; z = s = 1/2, Θ = 1 | t-terms cancel, constants (3 − z)s on both sides, k-terms (3 − z)sk ≤ 3sk; w(2s) − w(s) = 3Θs(log(8/(zs)) + 4 − 2 log 2); 9.119 ≥ 5.449 | holds |
| 4.12(c) width lemma | X = Θ = 1, z = 1/2; general z | Y = 101, Y/z² = 404; margin excess zX(98 − 100z) + zΘ(68 − 72z) − z ≥ the stated bound; q + 2^N = q(1 + z) terms of J; u_j ≤ z²(1 + z); matched indices j + 2^i < q + 2^N | holds |
| 4.12(b) coarse | C = 1; general C | 101 + 408 + 5 + 14 = 528 = 122 + 406; steps at g = C, t^(1/4), 10t within (406C⁶ + 2C)t, 5Ct, 14Ct for t ≥ C, y ≥ 10 | holds; equals the library's constant |
| 4.12 Checks | A = {(0, 3), (2, −1)}; R ≡ {(0, 0)} | min(4s, 2); with x + sd at s = 3: −1; AtWidth and Hard in the stated ranges | correct |
| 5.13(a) | constants | feeG − μ(vol − ℓ)/n = μ((R − log 2π − γ)/2 + wt·ℓ) + edge = target; 200 + 10 = 210; deficit ≤ g + 1 − (1 + log 2π)/2 + 5e^(−g) ≤ g + 2; cube e^(v+g) ≤ e^(v+g+1)/2 | holds |
| 5.13(b) | every band; refBand over ℚ and ℚ(i) | twice (right − left) of the edge bound is μ − b⁻¹ log(b/a) ≥ 0; 0.3183 ≤ 0.3498; 0.0509 ≤ 1.4648; 0.0988 ≤ 1.5803 | holds |
| 5.13(c), (c′), (c″) | T = 0; the zero batch | deficit ≥ −Te^(−w)/L from the cube clause of Caps at the high band (ratio ≤ 1.7 ≤ 2, ℓ unchanged); the library's `Wing.floor` has IsGalois and Destruction and no Laws, as (c) says | holds |
| 5.14(a), (b) | kite on (1, 3/2), τ = 1/30000 | 9.63·10⁻⁵ ≤ 5.33·10⁻⁴; 2.41·10⁻⁵ ≤ 1.33·10⁻⁴; fit 1.5002a ≤ 1.7·0.9998a = 1.69966a; fold: ℓ grows by at most log(1 + τ) + log(1 + 2τ) ≤ 3τ | holds |
| 5.14(b), (c) against the library | `Gap`, `delay`, `Seeder`, `Gap.seed` in Sharp/Protocols/Seeder.lean | fields a, m, L, pos, small, left, right, price; upgrade loss #N·L·ε, cube Lv + L·delay, free read at 10 − (q_s + ε) with depths 10 and 10 − p_s; the seed gate applied with b the band of t and c that of s | same; the bid's seven clauses recomputed (eu_t·e^desk_f = e_low(f), hu_t·ht_zf ≤ h_low(z) = p_s e_low(z) + cost_low(z)) |
| 5.14(d) against the library | `Gap.exchange` in Sharp/Protocols/SeedExchange.lean | Laws, WAPI, IsGalois, Harvest; D ≥ 1, delay + R_K + 20 ≤ λ, 12ε ≤ φ, 4r_K ≤ e^v; flight to Lv + L·delay + 1, tax L(delay + 1), errors ≤ 4 | same |
| 5.14(e), (e′), (e″) | budget and seed pair | delay + R + 20 ≤ D(x + y) + R + 20 ≤ (3D + R + 20)xy for x, y ≥ 1; 4.0064 p log(3/p) + 210(p/3)^10 ≤ 10 p log(3/p); the library's proof uses Destruction only through the bounds at the kite's order and at order 1; 7.324; 262.4 ≥ 26.4 | holds |

## Supplier citations

PressureLawsAndTaggedPackets was read at the head of the open pull request that adds it (4300cfd, the head round 1 read); it is earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.15 | PressureLawsAndTaggedPackets §1.6 | yes | yes | determination, ≤, pull-backs, shifts |
| 0.15 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Q_c, ent_c, reveals(s) |
| 0.15 | PressureLawsAndTaggedPackets §1.8 | yes | yes | all eight laws used, and nonnegativity of costs |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | slabs are positive cells |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes | cut law |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | branch(v, 0), signal, ghost_0 commutes with lifted projections |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Tag_w, Carries |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes | yes | PowerTag over bands strictly inside b |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule, K Galois, horizontally bounded cells |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes | yes | positive sets are horizontally bounded |
| 1.2 | PressureLawsAndTaggedPackets §1.3 | yes | yes | cut, unit and products laws; the point model |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes | yes | ghost_j ∘ e^W_(F,U) = e_(F,p^j U) ∘ ghost_j |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes | yes | forward worlds, Quiet |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes | yes | Dom with spectators |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes | yes | flow laws |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes | desks, liquid, Vanish |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes | yes | each desk's world is sound, hence forward; Quiet(id) gives e = 0 |
| 1.2 | PressureLawsAndTaggedPackets §2.3 | yes | yes | merge, image, kernel and block clauses, ticket monotonicity |
| 1.2 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws contains Probing and Grading |
| 1.2 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade has Dom and Carries |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, Tagged, Cube, excess |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §2.3 | yes | yes | image desk and blocks |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes | yes | the clause for a Galois field mapped into the setup's field, weight of the entries' field |
| 1.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | ent ≤ rangeLog |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | |
| 1.4 | PressureLawsAndTaggedPackets §2.3 | yes | yes | fresh desk: e = log #α, ht = 0 |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 1.4 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Cube of an element |
| 1.4 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1, domain of volume abs(d_F)^(1/2) in the sup-ball, within 1 of the least radius |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPackets §1.7 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes | yes | kernel budget with depths d_σ and a request |
| 2.5 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade's liquid and vanishing clauses |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause, e_x − e_y ≤ ℓ_b |
| 3.8 | PressureLawsAndTaggedPackets §1.7 | yes | yes | |
| 3.8 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reindexing invariance |
| 3.8 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 3.8 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 3.8 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 3.9 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws, the layer's assumption |
| 3.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes | yes | |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 3.10 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 3.10 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale, Fit, rate as used |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F in (c) |
| 4.11 | PressureLawsAndTaggedPackets §1.10 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPackets §2.12 | yes | yes | the fundamental domain gives the rounding map |
| 5.13 | PressureLawsAndTaggedPackets §1.11 | yes | yes | edge, target_K; the numerical values agree |
| 5.13 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 5.13 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws in (a) and (c″) |
| 5.13 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 5.13 | PressureLawsAndTaggedPackets §2.7 | yes | yes | Rebates, a hypothesis of (c″) |
| 5.13 | PressureLawsAndTaggedPackets §2.8 | yes | yes | vol_K, feeG_b, span, alphabets, the ticket bound |
| 5.13 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Caps (cube clause, b ≤ 2a, no Galois hypothesis); first clause of Destruction |
| 5.13 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F in (c) |
| 5.13 | PressureLawsAndTaggedPackets §2.13 | yes | yes | Laws and Rebates, K Galois, every m |
| 5.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 5.14 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.7 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.8 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.9 | yes | yes | SeedGate(D) matched clause by clause with 5.14(c) |
| 5.14 | PressureLawsAndTaggedPackets §2.11 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F in (a), (c), (d) |
| 5.14 | PressureLawsAndTaggedPackets §2.13 | yes | yes | |

Outside the needs lines: PressureLawsAndTaggedPackets §§1.2, 2.10 and 5.8 exist and say what the Conventions and the Scope paragraph take from them (5.8: Destruction from WAPI, Laws, Harvest and Rebates, through its sections on zeros); RankAndOrderOfVanishing §4.1 defines P(σ); ParetoEfficiencyAndScalarization and ZerosOfEllipticLFunctions are open pull requests, TateShafarevichFiniteness is on main; the other parts of the family named as consumers or as the places of the classes' instances are packages on the board.

Dependency check:

    depcheck: 96 roadmaps, 413 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 0 finding(s) against 5bfe60e25558 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 10 of 10 in `Suggested.lean` (134 lines, every line), against README 4.12(a)–(b) and OAI26lib Sharp/LP.lean (`Pair` … `Soft`, `Solution`).
- Targets read: all 15 sections with every clause, route and Check, and the Conventions, consumers, scope, contracts and references (623 lines, every line); 30 rows computed above.
- Checks tested: 30 of 30; none false, none vacuous (each names the variant it excludes), none a restatement.
- Locators verified: OAI26RHE 4 of 4 (3.6.9 and Definition 3.127 on printed p. 261, 3.6.10 and Lemma 3.130 on printed p. 264; the printed numbers are the running heads). OAI26lib, opened this round at commit 25d68c0: Flow/Deck.lean (`Var`, `Deck`, `Deck.mk`), Sharp/Protocols/Mixing.lean (all eleven names of 3.8), Seeder.lean (`Gap`, `delay`, `Gap.rate`, `Seeder`, `Gap.seed`), SeedExchange.lean (`Wing.discount`, `Gap.fuel`, `Gap.match_lanes`, `Gap.exchange`), Seed.lean (`Kite.lag`, `lag_pos`, `affordable`, `widening`, `budget`, `Kite.seed`), Floor.lean (`debit`, `broad`, `eventually_small`, `Wing.floor`, `Wing.bounds`, `Wing.zero`), Shift.lean (`H_determine`, `descend`), Sharp/LP.lean (all nine names).
- Pinned names: `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`, `Real.add_one_le_exp`, `Ideal.pow_right_mono`, `Nat.le_ceil`, `Real.volume_pi_closedBall`, `MeasureTheory.measure_biUnion_finset`, `MeasureTheory.measure_biUnion_finset_le` and `Chebyshev.tendsto_theta_div_atTop` were opened at the pinned Mathlib with the statements the contracts give; Tau Ceti `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` is in TauCeti/Topology/LocallyConstant/SeparatesPoints.lean with the statement the README gives, and 1.2(d)(ii) asks less of the subalgebra.
- Sibling citations checked: 78 rows above, all found and stating what is used.
- Ownership: no roadmap on main or open pull request states desks, batches, swaps, wings, kites or the programme (the closest open roadmap is the supplier itself); the search for the ten declarations' names in the libraries returned no hit. The package changes only its own folder; no supplier addition, no gap.
- Policy: no `lemma`, `set_option`, pull-request number, process narrative, machine path or line-number locator in the README or the Lean file; every section has a locator and a needs line.
- Filed text: 20 sections compared (the five opening paragraphs, §§1–14, "Why it matters"; board issue 40995); departures: none. The row `corrected` of the round 1 repair (P(1/2) for "the statement P") was checked against its remark and is right. The filed citations of Part IV §§1, 8(c) and Part V §§1–2 name roadmaps that are not in the merge order; their statements are stated here (0.15, the route of 1.4(b), the Ruzsa clause of 3.8(a)) with a sentence saying where the family places them. Every filed status is kept.

## Not verifiable

- OAI26lib Sharp/LP/Seed.lean (the width lemma of 4.12(c)): the sources service again returns no text for it. The width lemma was verified by computation (table above); its locator is by path only, as the manifest says.
- The T2 outlines of 1.2(d)(iii), 4.11(b) and the sharp clause of 4.12(b) were checked for their arithmetic and for the hypotheses of each cited step, not as complete proofs; the library was read as text and not built. Cashbox.lean, Swap.lean and DeskTheory/Vanish.lean were fetched and not read line by line.
- What PressureLawsAndTaggedPacketsPartX and PressureLawsAndTaggedPacketsPartXII use (Downstream consumers): their packages on the board were not opened.

## Source issues

- none

## For the human reviewers

- **Licence.** The ten declarations of `Suggested.lean` agree in name, binder names and statement with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean (`Exchange` and `AtWidth` are structures there); the filed text gives the repository's licence as Apache-2.0.
- **Not tested.** Sharp/LP/Seed.lean of OAI26lib, the source with the largest share of the locators, could not be read; the wording of the width lemma's route was not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ea7f4c5b8440c08d5ea88e74ab734ba19df5509f", "job": "RT-PressureLawsAndTaggedPacketsPartXI~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
