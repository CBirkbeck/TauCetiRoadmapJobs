# Review of PressureLawsAndTaggedPacketsPartXI (pull request #8338 at 820666f)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason that is not in the mathematics: the calculus of Layers 1–5 now has two owners, because the open roadmap PressureLawsAndTaggedPacketsPartXII (pull request #8367) states all fourteen sections again as its Layer 0, says it owns them, and cites this roadmap in no needs line. The statements themselves hold up: every sampled section agrees with the library declaration it cites, every recomputed Check and constant is right, the 78 supplier citations resolve, and `Suggested.lean` elaborates with only its two `sorry` warnings. There is one small correction, to the pull request's description, and no format note. Which of the two roadmaps keeps the calculus is for the author and the maintainers to settle.

## R01 (P2) — The calculus of Layers 1–5 has two owners: the open roadmap PressureLawsAndTaggedPacketsPartXII states it all again as its Layer 0 and says it owns it

An implementer cannot tell which roadmap's sections are the targets for tags, batches, the ledger, swaps, wings, the descent, the programme and the seed law, the same statements would be formalised twice, and this README's account of who uses it is not what the files show.

Pull request #8367 (PressureLawsAndTaggedPacketsPartXII, head 579253b) has a `## Layer 0: the working calculus of tagged batches` whose sections 0.1–0.14 carry the titles and subjects of 1.1–1.4, 2.5–2.7, 3.8–3.10, 4.11–4.12 and 5.13–5.14 here, one to one and in the same order (its 0.11(a) is the radix register with the same closeness bound `e^w/(2(n − 1))`, its 0.12(a) the same Exchange and AtWidth). Its Scope and ownership (its README, lines 1560–1561) says "This roadmap also owns Layer 0, the working calculus of the high-frequency step of the development, whose subject is that of its eleventh part". Its `Suggested.lean` (lines 53–137) declares `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft` and both clauses of the programme theorem again, as `exists_reach_coarse` and `exists_reach_sharp`. None of its `*Needs:*` lines cites this roadmap: its sections need its own §§0.1–0.13 and PressureLawsAndTaggedPackets only. So three passages here do not describe that roadmap as it stands: "which proves from the calculus built here the coarse input" (Summary, line 3), "PressureLawsAndTaggedPacketsPartXII consumes the calculus in its coarse step and its cut" (Summary, line 13), and the first bullet of Downstream consumers (line 559); and the list under "This roadmap owns" (lines 566–574) is claimed a second time there.

The repair is one owner and a citation from the other. Both filed texts give the material to this roadmap: its own (board issue 40995, Scope) says that Part XII takes the tags, batches, chests, ledger, swaps, bids, flights, stains, wings, the kite region with its seed law, the descent and both clauses of the programme from this part, and the filed text of Part XII cites "Part XI §n" at each use. The repair that keeps both as filed is therefore on the other side: PressureLawsAndTaggedPacketsPartXII replaces its Layer 0 by citations of the form `PressureLawsAndTaggedPacketsPartXI §§…`, drops the eight definitions and the two theorems from its Lean file, and is ordered after this pull request; nothing in this README then changes. If Part XII keeps its Layer 0 instead, this roadmap cannot stand beside it and would keep only what that layer lacks, citing the rest. The choice is the author's; until it is made in one of the two pull requests, the statements above have no single owner.

## C01 — The description announces the headline theorems and the dependencies, then lists neither

A reader of the pull request is told "Its headline theorems are:", and the next paragraph begins "Roadmap folder …", so the four headlines never appear; the "Dependencies" paragraph says what it would list and names no roadmap. The previous review raised this and the description is unchanged. The text that would be right: after "Its headline theorems are:", one bullet each for the swap balance (3.8(c)), the descent of widths (4.11(b)), the scalarised programme (4.12(b), coarse and sharp, both in `Suggested.lean`) and the seed law (5.14(e)–(e″)); and in the Dependencies paragraph, one sentence naming the only supplier, PressureLawsAndTaggedPackets, with the sections used (§§1.1, 1.3–1.11, 2.1–2.3, 2.5–2.9 and 2.11–2.13).

## Verified sound

| statement | instances tried | values, README side | values, other side | result | change |
| --- | --- | --- | --- | --- | --- |
| 0.15(a)–(b) shift, growth | one desk of entropy e; starts 0 and −1; d = 2, 0 | Q(v, 0, exact(2, id)) = 2e = 2·ent(id) | start −1: Q(v, −1, exact(0, id)) = e against bound 0 (reveal law, s = −1 ≤ s′ = 0) | holds for s_i ≥ 0; fails below, as the Check says | none |
| 0.15(d) triangular law | u constant; fresh desk on A twice, f = g = u = id | 2 log #A on the left | injective (y + y′, y′): 2 log #A; without u at most log #A | holds; second coordinate needed; library `ent_triangular` same statement | none |
| 1.1(c)–(d) overlap, split | b = (1, 2); r = (1.45, 2), (1.499, 2); y = 10, −10 | ℓ_l + ℓ_r = 0.4055 + 0.3216 = 0.7270; μ sum 0.5230 | 5.230 ≤ 5.5; at y < 0, (μ_l + μ_r)y ≤ μ_b y; ℓ_b ≤ 4ℓ_c | holds; interval for t nonempty iff b_b < 3a_b | none |
| 1.2(d)(ii) interpolation | 3 points, M = {g(1) = g(2)}; two points over ℤ, ℚ; route's separating member | (1, 1, 0) ∈ M; (1, 0, 0) ∉ M | {(a, a + 2b)} misses (0, 1); built member m has m(a) ≠ m(a′) when f(a) = f(a′) | holds; field needed; route's induction step sound | none |
| 1.3(e) per lane | 3 lanes, desk e = 6, ht = 3 | e = 2, h = 1, excess = 1 − 2mμ/n | 3·excess = 3 − 6mμ/n | holds | none |
| 1.4(b) chest | ℚ, e^w = 100; u = 2r/e^w ≤ 1/2 | #chest = 101, log 1.01 = 0.00995 ≤ 0.04 | upper n·log(1 + u) ≤ nu; lower n·log(1 − u) ≥ −2nu; covolume 2^(−r₂)·2^(r₂)·abs(d)^(1/2) | holds; library `chest_exp` same bound | none |
| 2.5 cold cost | d = 1/2, H = log 2 | cold(exact(1/2, f)) = 0.347 from (a) and 1.2(a) | depth-blind value 0.693 breaks (a) | Check separates | none |
| 2.6 Refundable | fresh desk on two points, ρ = 0 and ρ > 0 | ρ = 0: ht_k ≤ ht_y holds | ρ > 0: ht_k + ρ log 2 ≤ 0 with ht_k ≥ 0 (flow laws: heights ≥ 0) impossible | as the Check | none |
| 2.7(c) docks | b = (1, 2), #t = 1, ε = 1 | δ = 1/2, c = (1, 3.2974), ℓ_c = 1.1931 | loss #t·#N(log 2 + δ) ≤ #N(#t log 2 + ε) as #tδ ≤ ε | holds; library `land` same | none |
| 3.8(a) Ruzsa | route recomputed | H(Y) + ent(X + Z) ≤ ent((Y + X, X + Z)) | (p, q) ↦ (p, q − p) gives (Y + X, Z − Y); ≤ combine(x, y) + combine(y, −Y, z) | holds | none |
| 3.8(c) swap balance (headline) | constant Y; chain of three desks | e_k = e_x + e_y − combine; e_k = e_k′ + income; e_k′ = Σ e(S_i) | library `total`, `expense`: same two statements | agree; expense needs ht of tape desk ≥ 0 | none |
| 3.9 bids | both alternatives of the free clause; I empty | Σ losses ≤ E + Δ; Σ p_i loss_i ≤ D(Δ + E) − (D − q)Δ | payout: θ·mailLoss ≤ B·mailLoss, so ≤ ν ht_x + C + qΔ + DE + B(Δ + E) | holds | none |
| 3.10(a), (c) wing, clip | b = (1, 3/2), a = 1, m = 3, L = 4; clip recomputed | Fit holds; p = 1/3, q = 1/4, a·m·μ_(L·b) = 3/12 | cost = a·excess/L termwise; fuel(v′) + (V′ − v′)/L = fuel(V′) | holds | none |
| 4.11(a) register | ℚ, n = 10, k = 2, f = (3, 7), e^w = 14 | roll (0, 3, 37), digits 0, −1; errors 0.37, 0.7 ≤ 0.778 | fixed point (E + e^w/2)/n = E at E = e^w/(2(n − 1)) | holds | none |
| 4.11(b) descent (headline) | w = 10, v = 5, r = 2; k > (w + 1)e^(w−v) | n = 154, log n = 5.037 ≤ 5.067; 143.96 + 4 ≤ 148.41 | loss per lane n_K(log n + (w + 1)/k) ≤ n_K(w − v + 4r/e^v + 3e^(v−w)) | holds; library `descend` same statement | none |
| 4.12(c) exchange inequality | weights 1, s, s, (1 − z)s | t terms: zs − s + s − zs = 0; k terms (3 − z)sk ≤ 3sk | w(2s) − w(s) = 3Θs(log(8/(zs)) + 4 − 2 log 2) ≥ zs + 3sΘ log(8/(zs)) | holds; (1 − z)(2 − z) + z(1 − z) = 2(1 − z) | none |
| 4.12(c) width lemma | X = Θ = 1, z = 1/2; general z | max u_j < z²(1 + z) ≤ 1; slack at s_0 ≤ qz | margin excess zX(98 − 100z) + zΘ(68 − 72z) − z = 39.5 ≥ stated 39 | holds; Y = 101, Y/z² = 404 | none |
| 4.12(b) coarse (headline) | C = 1; steps g = C, t^(1/4), 10t | 101C + (406C⁶ + 2C) + 5C + 14C | library `factor` = 122C + 406C⁶; 528 at C = 1 | agree; "large t" depends on C only | none |
| 4.12(b) Lean statements | `Solution.coarse`, `Solution.sharp` against the two theorems | same quantifier order, same hypotheses, D depending on C alone | library `solution` closes both fields; `simp` with all definitions unfolded fails on both | agree; not padding | none |
| 5.13(a) low wing | identity recomputed from the supplier's vol_K, feeG_b | feeG − μ(vol − ℓ)/n = target; 100a/a_b ≤ 200, 5p ≤ 10 | deficit ≤ g + 1 − (1 + log 2π)/2 + 5e^(−g) ≤ g + 2 | holds | none |
| 5.13(b) edge, target | refBand over ℚ and ℚ(i) | edge 0.31826 ≤ 0.34977; claim reduces to log z ≤ z − 1 | targets 0.0509 ≤ 1.4648, 0.0988 ≤ 1.5803 | holds | none |
| 5.13(c)–(c′) floor | Caps cube clause on L·b (ratio ≤ 2) | deficit ≥ (w − R/2 − mℓ/n − w − Te^(−w) + R/2 + mℓ/n)/L | = −Te^(−w)/L; zero batch: cost 0, deficit fuel(w) ≤ w/L | holds | none |
| 5.14(a)–(b) kite, gap | base (1, 3/2), m = L = 1, τ = 1/30000 | p(wing 2) − p = 9.63e−5 ≤ 5.33e−4 | a(1/x − 1/y) ≤ 4d at each end; Gap ends meet with equality | holds | none |
| 5.14(c) seeder's bid | clauses of 3.9 at the stated values | eu·e^desk_f = e_low(f); upgrade loss ε/n_K ≤ ε | hu·ht_y ≤ h_low(z) = p_s e_low(z) + cost_low(z) | bid's clauses hold | none |
| 5.14(e) seed law (headline) | kite over ℚ, D = 1; budget inequality | starting 7.324 ∈ [0, 30]; lag 23·log 90000 = 262.37 ≥ 12 log 9 | library `Kite.seed`, `budget`: D(x + y) + R + 20 ≤ (3D + R + 20)xy for x, y ≥ 1 | agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.15 | PressureLawsAndTaggedPackets §1.6 | yes (open head 4300cfd) | yes | tests, exact reads, shifts, order ≤, S ≤ S + T, pull-backs |
| 0.15 | PressureLawsAndTaggedPackets §1.7 | yes (open head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators, rebate |
| 0.15 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: reveal law for s ≤ s′, convexity, product, Q ≤ d·ent, ent ≤ rangeLog, costs ≥ 0 |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (open head 4300cfd) | yes | cells, positive cells, slabs; t·U a cell for t > 0 |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes (open head 4300cfd) | yes | signal models; cut law, product rule, unit law; point model |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes (open head 4300cfd) | yes | ghost components, lifted projections e^W, branch(v, j), signal |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes (open head 4300cfd) | yes | worlds, forward, Tag_w in branch(v, 0)^n, Carries |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes (open head 4300cfd) | yes | setups, desks, liquid, ht = liquid(0), H, e, Tag_x, PowerTag, Vanish |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule for K Galois (WAPI) |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (open head 4300cfd) | yes | cells, positive cells, slabs; t·U a cell for t > 0 |
| 1.2 | PressureLawsAndTaggedPackets §1.3 | yes (open head 4300cfd) | yes | signal models; cut law, product rule, unit law; point model |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes (open head 4300cfd) | yes | ghost components, lifted projections e^W, branch(v, j), signal |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes (open head 4300cfd) | yes | worlds, forward, Tag_w in branch(v, 0)^n, Carries |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes (open head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators, rebate |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: reveal law for s ≤ s′, convexity, product, Q ≤ d·ent, ent ≤ rangeLog, costs ≥ 0 |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes (open head 4300cfd) | yes | setups, desks, liquid, ht = liquid(0), H, e, Tag_x, PowerTag, Vanish |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes (open head 4300cfd) | yes | Probing: desk worlds Sound hence forward; quiet identity gives e = 0 |
| 1.2 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk (e = log#α, ht = 0), ticket monotonicity, merge, image, kernel with budget, blocks |
| 1.2 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.2 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes (open head 4300cfd) | yes | setups, desks, liquid, ht = liquid(0), H, e, Tag_x, PowerTag, Vanish |
| 1.3 | PressureLawsAndTaggedPackets §1.10 | yes (open head 4300cfd) | yes | batches, per-lane e and h, Tagged, Cube with e^w/2, excess |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule for K Galois (WAPI) |
| 1.3 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk (e = log#α, ht = 0), ticket monotonicity, merge, image, kernel with budget, blocks |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 1.4 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: reveal law for s ≤ s′, convexity, product, Q ≤ d·ent, ent ≤ rangeLog, costs ≥ 0 |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes (open head 4300cfd) | yes | batches, per-lane e and h, Tagged, Cube with e^w/2, excess |
| 1.4 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk (e = log#α, ht = 0), ticket monotonicity, merge, image, kernel with budget, blocks |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.4 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 1.4 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes (open head 4300cfd) | yes | tests, exact reads, shifts, order ≤, S ≤ S + T, pull-backs |
| 2.5 | PressureLawsAndTaggedPackets §1.7 | yes (open head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators, rebate |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: reveal law for s ≤ s′, convexity, product, Q ≤ d·ent, ent ≤ rangeLog, costs ≥ 0 |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk (e = log#α, ht = 0), ticket monotonicity, merge, image, kernel with budget, blocks |
| 2.5 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk (e = log#α, ht = 0), ticket monotonicity, merge, image, kernel with budget, blocks |
| 2.6 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 2.6 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule for K Galois (WAPI) |
| 2.7 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.8 | PressureLawsAndTaggedPackets §1.7 | yes (open head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators, rebate |
| 3.8 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: reveal law for s ≤ s′, convexity, product, Q ≤ d·ent, ent ≤ rangeLog, costs ≥ 0 |
| 3.8 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk (e = log#α, ht = 0), ticket monotonicity, merge, image, kernel with budget, blocks |
| 3.8 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.8 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 3.9 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.9 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes (open head 4300cfd) | yes | batches, per-lane e and h, Tagged, Cube with e^w/2, excess |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule for K Galois (WAPI) |
| 3.10 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.10 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 4.11 | PressureLawsAndTaggedPackets §1.10 | yes (open head 4300cfd) | yes | batches, per-lane e and h, Tagged, Cube with e^w/2, excess |
| 4.11 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule for K Galois (WAPI) |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 4.11 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 4.11 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 5.13 | PressureLawsAndTaggedPackets §1.11 | yes (open head 4300cfd) | yes | edge(b), target_K(b); values at refBand |
| 5.13 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk (e = log#α, ht = 0), ticket monotonicity, merge, image, kernel with budget, blocks |
| 5.13 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.13 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 5.13 | PressureLawsAndTaggedPackets §2.7 | yes (open head 4300cfd) | yes | Rebates (hypothesis of 2.13) |
| 5.13 | PressureLawsAndTaggedPackets §2.8 | yes (open head 4300cfd) | yes | Gaussian, vol_K, feeG_b, span, alphabets with abs(har) ≤ e^(w+g) |
| 5.13 | PressureLawsAndTaggedPackets §2.11 | yes (open head 4300cfd) | yes | Caps (cube clause), Destruction (first clause: T ≥ 0 with Caps) |
| 5.13 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 5.13 | PressureLawsAndTaggedPackets §2.13 | yes (open head 4300cfd) | yes | Caps(κ, m, T) from Laws and Rebates, K Galois |
| 5.14 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule for K Galois (WAPI) |
| 5.14 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b) and Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.14 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 5.14 | PressureLawsAndTaggedPackets §2.7 | yes (open head 4300cfd) | yes | Rebates (hypothesis of 2.13) |
| 5.14 | PressureLawsAndTaggedPackets §2.8 | yes (open head 4300cfd) | yes | Gaussian, vol_K, feeG_b, span, alphabets with abs(har) ≤ e^(w+g) |
| 5.14 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 5.14 | PressureLawsAndTaggedPackets §2.11 | yes (open head 4300cfd) | yes | Caps (cube clause), Destruction (first clause: T ≥ 0 with Caps) |
| 5.14 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 5.14 | PressureLawsAndTaggedPackets §2.13 | yes (open head 4300cfd) | yes | Caps(κ, m, T) from Laws and Rebates, K Galois |

- Earlier review: it had no finding; its one small correction (the description's missing lists) is not repaired, the head and the description being unchanged (C01). R01 is new: pull request #8367 was opened after that review read this head.
- Source locators: the fifteen sampled sections were set against the cached OAI26lib files at 25d68c0; statements opened: `Q_shift`, `Q_growth`, `ent_triangular` (Flow/Motion.lean), `chest_exp`, `Cubic.cap`, `full`, `full_cube` (Chest.lean), `Rig`, `Standby`, `total`, `expense`, `paid`, `warm` (Swap.lean), `dock`, `land` (Dock.lean), `descend` (Shift.lean), `Exchange` … `Solution` (LP.lean), `solution` (LP/Solution.lean), `factor`, `main` (LP/Coarse.lean), `lag`, `affordable`, `widening`, `budget`, `seed` (Seed.lean). OAI26RHE: 3.6.9 and Definition 3.127 on printed p. 261 (OAI26RHE lines 13319–13364), 3.6.10 and Lemma 3.130 on printed p. 264 (lines 13458–13464). No locator is flagged as unverified.
- Library declarations at the pins: the 16 Mathlib names of the supplier contracts elaborate by `#check` (`ConvexOn` … `Chebyshev.tendsto_theta_div_atTop`); Tau Ceti's `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` is used in TauCeti/RepresentationTheory/Heisenberg/Schroedinger/Irreducible.lean.
- Cross-roadmap citations: 78 supplier citations resolved at the PressureLawsAndTaggedPackets head 4300cfd (table above; §§1.6–1.11, 2.2, 2.3, 2.5–2.9 and 2.11–2.13 read in full, §§1.1, 1.3–1.5 and 2.1 at the definitions used), its §5.8 and RankAndOrderOfVanishing §4.1 (P(σ)) read.
- Dependency check: `depcheck: 98 roadmaps, 419 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the supplier read at its open head. Every automatic check of the worker passed; nothing changes outside the folder; no fingerprint changes (new roadmap); `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 117 and 129); `#check @programme_coarse` and `#check @programme_sharp` show every binder in the signatures (no section variables in the file); the one-tactic probe (`simp` with all eight definitions) closes neither theorem.
- Filed text: 14 sections and the scope, analytic-input, status, ownership, notation and why-it-matters paragraphs compared (board issue 40995); departures: none. The statement P is carried as P(1/2), as corrected after a finding of an earlier review round (its row reads corrected in that repair and in the port); Part I ids follow that text to §§1.1–1.11 and 2.1–2.13; Part IV §§1, 8(c) and Part V §§1–2, later in the merge order, are stated here (0.15, the route of 1.4(b), 3.8(a)). Additions beyond the filed text (Layer 0, 1.2(c′), 1.2(d)(ii), 3.8(b′), 5.13(c′)–(c″), 5.14(e′)–(e″), rounding maps) were checked and are true.
- Wording: the docstrings of `Suggested.lean` against the comments of LP.lean, the route of 4.12 against LP.lean's proof notes (different parameters and grid), 5.14(e) against Seed.lean, and the "Compared only" paragraph against OAI26RHE 3.6.9 share only formulas and the terms "order scale", "extra charge" and "relative bandwidth".

Downstream use: the coarse clause of the programme theorem (4.12(b), which the filed text gives to PressureLawsAndTaggedPacketsPartXII's coarse step), 9 clauses: C ≥ 1 → ℝ; D ≥ 1 → ℝ; large t → `Filter.atTop`; M ≥ e^(t/10) → `Real.exp`; region → `Region` (4.12(a)); bounds on X, Θ → ℝ; seed law → `Seed`, `AtWidth`, `Exchange` (4.12(a)); hard step → `Hard` (4.12(a)); conclusion → `Reach` (4.12(a)). In `Suggested.lean` as `programme_coarse`.

Downstream use: the seed law (5.14(e), for the same consumer), 13 clauses: setup P over F → PressureLawsAndTaggedPackets §1.9; WAPI → its §2.1; Laws → its §2.5; Gaussian → its §2.8; Harvest → its §2.6; Destruction → its §2.11 (caps form 5.14(e′); rebates form through its §2.13); K Galois → Mathlib `IsGalois`; κ → ring map; SeedGate(D), D ≥ 1 → its §2.9; kite → 5.14(a) with wing 3.10(a), Scale and Fit its §2.9; region → 5.14(a) with lot 3.10(a), Sealed and Cubic (Conventions, 1.3, 1.4); starting(K), lag(K, D) → 5.14(e); Seed → 4.12(a). Not statable at the pins: no carrier of the supplier is in the libraries, as the module docstring says.

Downstream use: the separation lemma (1.2(d)(iii), for PressureLawsAndTaggedPacketsPartX), 5 clauses: forward world on a finite α → PressureLawsAndTaggedPackets §1.5; frame and positive cell → its §1.1; projections → its §§1.4–1.5; integer-valued g → ℤ; vanishing on a world → 1.2(d).

Overlap check: read PressureLawsAndTaggedPacketsPartXII (pull request #8367: shares every object of Layers 1–5 and the programme theorem; owner by both filed texts is this roadmap, R01), PressureLawsAndTaggedPackets (the supplier: cited, nothing restated), PressureLawsAndTaggedPacketsPartIX (games, tokens, vocabularies: nothing shared), ArithmeticTensorProductFormulaPartVIII and ArithmeticTensorProductFormulaPartIX (their radix reduction is of permutation calls and sorted tables, not the register of 4.11: nothing shared).

Source independence: 12 passages compared with 2 sources, none shared beyond formulas and three two-word terms; largest share OAI26lib, the locator line of each of the 15 sections against 4 mentions of OAI26RHE; contents compared with OAI26lib, a set of files with no order of its own, and with OAI26RHE 3.6.9–3.6.10, cited for comparison only: the layers follow the needs lines, independent.

Research link: the programme theorem (4.12) and the seed law (5.14) are the working layer under the coarse input, the library form of OAI26RHE Lemma 3.130 (p. 264) in OpenAI's 2026 preprint on the zeros of completed L-functions of symmetric powers of elliptic curves; rests on the README Summary and PressureLawsAndTaggedPackets §2.11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: all four headlines are carried by openai/math (LP/Solution.lean, Protocols/Swap.lean, Shift.lean, Seed.lean, read at 25d68c0); OAI26RHE is an unrefereed 2026 preprint. Field: number theory, passes. No cited author matches the pull request's author.

## Not verifiable

- The consumer line for PressureLawsAndTaggedPacketsPartX (1.2(d)(ii)–(iii) for the frozen maps of the trivial hue): that part is not an open pull request, so its use of this roadmap could not be read.
- The T2 outlines (1.2(d)(iii), 4.11(b), the sharp clause of 4.12(b), 5.14(c)–(e)) were checked against the statements of the library's declarations and for the arithmetic of their constants, not replayed step by step.
- ParetoEfficiencyAndScalarization, named for comparison only in 4.12, was located as an open pull request and not read.

## Source issues

- none

## For the human reviewers

- Pull request #8367 (PressureLawsAndTaggedPacketsPartXII, same author, opened after this one) restates Layers 1–5 as its Layer 0 and the programme theorem in its Lean file; the board's merge order lists it above this roadmap, while both filed texts give that material to this roadmap (R01).
- `Suggested.lean`'s `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft` and both theorem statements agree with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean at 25d68c0 (Apache-2.0); two structures became definitions and binders K, L became Θ, J.
- The family's plan gives 0.15, the count of 1.4(b) and the Ruzsa inequality of 3.8(a) to PressureLawsAndTaggedPacketsPartIV and PressureLawsAndTaggedPacketsPartV, board packages later in the merge order; this roadmap states the three itself.
