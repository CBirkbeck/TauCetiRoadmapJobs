# Review of PressureLawsAndTaggedPacketsPartXI (pull request #8338 at 820666f)
**Verdict:** accepted

**Summary.** Accepted: this review has no finding, no small correction and no format note. The folder is unchanged since the previous review; every statement was recomputed (the constants of the programme theorem, the descent, the chest count, the bid and flight balances, the band-cost bounds and the seed law all come out as stated), the headline statements agree with the library declarations they cite, the 78 supplier citations resolve, and `Suggested.lean` elaborates with only its two `sorry` warnings. The description now lists the four headline theorems and the supplier with its sections, which repairs the previous small correction. The one earlier finding, the second statement of this calculus in PressureLawsAndTaggedPacketsPartXII, is deferred to that roadmap and is left for the maintainers there.

## Earlier findings

- R01 — not repaired: deferred (D01)
- C01 — repaired: the description now reads "Its headline theorems are:" followed by the four bullets (swap balance 3.8(c), descent 4.11(b), programme 4.12(b), seed law 5.14(e)–(e″)), and "The one supplier is PressureLawsAndTaggedPackets … Its needs lines cite its §§1.1, 1.3–1.11, 2.1–2.3, 2.5–2.9 and 2.11–2.13", which is the union of the README's needs lines.

## Deferred findings

- D01 — stands

## Verified sound

| statement | instances tried | values, README side | values, other side | result | change |
| --- | --- | --- | --- | --- | --- |
| 0.15(a)–(b), Checks | one desk of entropy e; starts 0, −1; depths 2, 0 | reveal law (0 ≤ 2): Q(v, 0, exact(2, id)) = 2e = 2·ent(id) | start −1: reveal law gives Q(v, −1, exact(0, id)) = e against bound 0 | holds for s_i ≥ 0, fails below, as the Check says | none |
| 0.15(d) triangular law | f = g = u = id on a group A, fresh desk twice | left 2 log #A | (y + y′, y′) injective: 2 log #A; without u at most log #A | holds; library `ent_triangular` has the same statement | none |
| 1.1(c)–(d) overlap, split | b = (1, 2); r = (1.45, 2), (1.499, 2); y = 10, y < 0 | ℓ_l + ℓ_r = 0.4055 + 0.3216 = 0.7270; (μ_l + μ_r)·10 = 5.230 | μ_b·11 = 5.5; t-interval nonempty iff b_b < 3a_b; ℓ_b ≤ 4ℓ_c ≤ 16ℓ_c; y < 0 trivial | holds; library `split_band` same | none |
| 1.2(d)(ii) interpolation | ℤ against ℚ on two points; M = {g(1) = g(2)} on three | (0, 1) ∉ {(a, a + 2b)}; (1, 1, 0) ∈ M, (1, 0, 0) ∉ M | library `mem_of_sep`: field, finite α, same separation hypothesis | holds; field needed | none |
| 1.3(e) per lane | 3 lanes, desk e = 6, ht = 3 | e = 2, h = 1, excess = 1 − 2mμ/n | supplier's excess = h − (mμ_b/n_K)e; 3·excess = 3 − 6mμ/n | holds | none |
| 1.4(b) chest | ℚ, e^w = 100; u = 2r/e^w ≤ 1/2 | 101 elements, log 1.01 = 0.00995 ≤ 0.04 | n·log(1 + u) ≤ nu; n·log(1 − u) ≥ −2nu; covolume 2^(−r₂)·2^(r₂)·abs(d)^(1/2); wrong side gives 0.698 > 0.08 | holds; library `chest_exp` same bound | none |
| 2.5 cold cost | d = 1/2 | cold(exact(d, f)) = d·H from (a) and 1.2(a) | depth-blind value H breaks (a): H ≤ H/2 false for H > 0 | Check separates | none |
| 2.6 Refundable | fresh desk on two points, ρ = 0, ρ > 0 | ρ = 0: ht_k ≤ ht_y from the kernel | ρ > 0: ht_k + ρ log 2 ≤ 0 with ht_k ≥ 0 (heights ≥ 0, supplier §1.8) impossible | as the Check; library `Receipt`, `assemble` same clauses | none |
| 2.7(c) docks | b = (1, 2), #t = 1, ε = 1 | δ = 1/2, c = (1, 3.2974), ℓ_c = 1.1931 | #t·#N(log 2 + δ) ≤ #N(#t log 2 + ε) since #tδ ≤ ε | holds; library `land` same | none |
| 3.8(a) Ruzsa | classical form with Y ↦ −Y, Z ↦ −Z | H(Y) + H(X + Z) ≤ H(X + Y) + H(Z − Y) | library `ruzsa`: y.H Y + combine x X z Z ≤ combine x X y Y + combine y (−Y) z Z | agree | none |
| 3.8(c) swap balance (headline) | constant Y, X injective | combine = e_x, so income + Σ e(S_i) = e_y | library `total`, `expense`: the same two statements | agree | none |
| 3.9 bids | both alternatives of the free clause; I empty, E = Δ = 0 | Σ losses ≤ Δ + E; Σ p_i loss_i ≤ D(Δ + E) − (D − q)Δ = qΔ + DE | credit_i = (ν r(S_i) − r_i − p_i v_i) + (p_i + B)loss_i; θ·mailLoss ≤ B·mailLoss | holds; library `Bid`, `credit`, `payout` same | none |
| 3.10(a) wing | b = (1, 3/2), a = 1, m = 3, L = 4 | Fit, Scale hold; p = 1/3, q = 1/4; a·m·μ_(L·b) = 3/12 | cost_t = a·excess_x(L·b, m)/L termwise; mℓ_b/(n_K L) ≤ 1 from m ≤ L, ℓ_b ≤ log 1.7 | holds | none |
| 3.10(b)–(c) flight, clip | payout with u = eu, ν = hu, Δ = gain | cost(z) ≤ hu·r + ε − q_t(e_t(x) + gain) | fuel(v′) + (V′ − v′)/L = fuel(V′); eu·#N·n_K(…) = (…)/L | holds; library `step`, `Wing.clip` same | none |
| 4.11(a) register | ℚ, n = 10, k = 2, f = (3, 7), e^w = 14 | roll (0, 3, 37); digits 0, −1; errors 0.37, 0.7 ≤ 0.778 | (E + e^w/2)/n = E at E = e^w/(2(n − 1)) | holds | none |
| 4.11(b) descent (headline) | w = 10, v = 5, r = 2; v = w | n = 154, log n = 5.037 ≤ 5.067; 143.96 + 4 = 147.96 ≤ 148.41 | −log(1 − u) ≤ 2u at u = 2r/e^v ≤ 1/2; (w + 1)/k < e^(v−w) | holds; library `descend` same statement | none |
| 4.12(c) exchange inequality | weights 1, s, s, (1 − z)s; z = s = 1/2, Θ = 1 | t-terms zs − s + (1 − z)s = 0; constants (3 − z)s both sides | w(2s) − w(s) = 3Θs(log(8/(zs)) + 4 − 2 log 2); 9.119 ≥ 5.449 | holds | none |
| 4.12(c) width lemma | X = Θ = 1, z = 1/2; general z ≤ 1/2 | Y = 101, Y/z² = 404; stated excess 24 + 15 = 39 | exact excess zX(98 − 100z) + zΘ(68 − 72z) − z ≥ stated; slack at s_0 < qz; J-terms q(1 + z) | holds | none |
| 4.12(b) coarse (headline) | C = 1; hard steps at g = C, t^(1/4), 10t | 101C + (406C⁶ + 2C) + 5C + 14C | 122C + 406C⁶; 528 at C = 1; library `factor` = 122·C + 406·C⁶ | agree | none |
| 4.12(b) sharp (headline) | p ≤ 1, A ≥ 10 | e^(−G) ≤ (p/3)^20 ≤ p; 4p + 2e^(−G) ≤ 6p ≤ 16p log(3/p) | 10CGp = 20CA·p log(3/p); D = 16 + 20CA | arithmetic of the outline holds | none |
| 4.12(a)–(b) Lean statements | `Suggested.lean` against library `Pair` … `Soft`, `Solution`, `Coarse.main` | same clauses, quantifier order, D depending on C alone | one-tactic probe (`simp` with all definitions, `exact ⟨1, …⟩`, `rfl`, `infer_instance`) closes neither theorem | agree; not padding | none |
| 4.12 Checks | A = {(0, 3), (2, −1)}; region {(0, 0)} | B_A(s) = min(4s, 2); with x + sd: −1 at s = 3 | exchange at t = 0 needs 0 ≤ v − u and Θ log(8/(v − u)) ≥ 0, true for v − u ≤ 2 | Checks true | none |
| 5.13(a) low wing | identity from supplier's vol_K, feeG_b | feeG − μ(vol − ℓ)/n = target; 100a/a_b ≤ 200, 5p ≤ 10 | deficit ≤ g + 1 − (1 + log 2π)/2 + 5e^(−g) ≤ g + 2 | holds; library `single`, `low_cost`, `low_deficit` same | none |
| 5.13(b) edge, target | refBand over ℚ, ℚ(i) | edge 0.3183 ≤ 0.3498; reduces to b⁻¹ log(b/a) ≤ μ | 0.0509 ≤ 1.4648; 0.0988 ≤ 1.5803; p′ log(3/p′) ≤ 1.0986 on (0, 1] | holds | none |
| 5.13(c)–(c″) floor | Caps cube clause on L·b (ratio ≤ 1.7) | deficit ≥ fuel − (w + Te^(−w) − R/2 − mℓ/n)/L | = −Te^(−w)/L; zero batch: cost 0, deficit fuel(w) ≤ w/L | holds; library `floor`, `bounds`, `zero` same | none |
| 5.14(a)–(b) kite, gap | base (1, 3/2), m = L = 1, τ = p/10000 | p(wing 2) − p = 9.63e−5 ≤ 5.33e−4; 2.41e−5 ≤ 1.33e−4 | a(1/x − 1/y) = da²/(xy) ≤ 4d for x ≥ a/2; fold: log(1 + τ) + log(1 + 2τ) ≤ 3τ | holds | none |
| 5.14(c) seeder's bid | clauses of 3.9 at the stated values; SeedGate of supplier §2.9 | eu·e^desk_f = e_low(f); upgrade loss ε/n_K ≤ ε | hu·ht_y ≤ a·ht_z/(#N·L) = p_s·e_low(z) + cost_low(z); Free clause equals the gate's | bid's clauses hold | none |
| 5.14(e) seed law (headline) | kite over ℚ, D = 1; g = 10 log(3/p) | starting 7.324 ∈ [0, 30]; lag 23·log 90000 = 262.4 ≥ 26.4 | 4.0064·p log(3/p) + 210(p/3)^10 ≤ 10p log(3/p); library `Kite.seed`, `budget`, `lag` | agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.15 | PressureLawsAndTaggedPackets §1.6 | yes (open head 4300cfd) | yes | reads, tests, the order ≤, S ≤ S + T, pull-backs |
| 0.15 | PressureLawsAndTaggedPackets §1.7 | yes (open head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators, rebates |
| 0.15 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: monotonicity, product, reveal law for s ≤ s′, convexity, Q ≤ d·ent, ent ≤ rangeLog, heights ≥ 0 |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (open head 4300cfd) | yes | cells, positive cells, slabs, cuts |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes (open head 4300cfd) | yes | cut, unit and product laws of a signal model |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes (open head 4300cfd) | yes | ghost components, lifted projections, branch(v, j), signal(f) |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes (open head 4300cfd) | yes | worlds, forward, Tag_w in branch(v, 0)^n, Carries |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes (open head 4300cfd) | yes | setups, desks, liquid, ht, H, e, Tag_x, PowerTag (bands inside b, lower orders), Vanish |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (open head 4300cfd) | yes | cells, positive cells, slabs, cuts |
| 1.2 | PressureLawsAndTaggedPackets §1.3 | yes (open head 4300cfd) | yes | cut, unit and product laws of a signal model |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes (open head 4300cfd) | yes | ghost components, lifted projections, branch(v, j), signal(f) |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes (open head 4300cfd) | yes | worlds, forward, Tag_w in branch(v, 0)^n, Carries |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes (open head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators, rebates |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: monotonicity, product, reveal law for s ≤ s′, convexity, Q ≤ d·ent, ent ≤ rangeLog, heights ≥ 0 |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes (open head 4300cfd) | yes | setups, desks, liquid, ht, H, e, Tag_x, PowerTag (bands inside b, lower orders), Vanish |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes (open head 4300cfd) | yes | Probing: desk worlds Sound hence forward; quiet identity gives e = 0 |
| 1.2 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk, ticket monotonicity, merge, image, kernel with budget, blocks |
| 1.2 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 1.2 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes (open head 4300cfd) | yes | setups, desks, liquid, ht, H, e, Tag_x, PowerTag (bands inside b, lower orders), Vanish |
| 1.3 | PressureLawsAndTaggedPackets §1.10 | yes (open head 4300cfd) | yes | batches, per-lane e and h, Tagged, Cube with e^w/2, excess = h − (mμ_b/n_K)e |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule |
| 1.3 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk, ticket monotonicity, merge, image, kernel with budget, blocks |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 1.4 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: monotonicity, product, reveal law for s ≤ s′, convexity, Q ≤ d·ent, ent ≤ rangeLog, heights ≥ 0 |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes (open head 4300cfd) | yes | batches, per-lane e and h, Tagged, Cube with e^w/2, excess = h − (mμ_b/n_K)e |
| 1.4 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk, ticket monotonicity, merge, image, kernel with budget, blocks |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 1.4 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 1.4 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes (open head 4300cfd) | yes | reads, tests, the order ≤, S ≤ S + T, pull-backs |
| 2.5 | PressureLawsAndTaggedPackets §1.7 | yes (open head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators, rebates |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: monotonicity, product, reveal law for s ≤ s′, convexity, Q ≤ d·ent, ent ≤ rangeLog, heights ≥ 0 |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk, ticket monotonicity, merge, image, kernel with budget, blocks |
| 2.5 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk, ticket monotonicity, merge, image, kernel with budget, blocks |
| 2.6 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 2.6 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule |
| 2.7 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 3.8 | PressureLawsAndTaggedPackets §1.7 | yes (open head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators, rebates |
| 3.8 | PressureLawsAndTaggedPackets §1.8 | yes (open head 4300cfd) | yes | flow laws: monotonicity, product, reveal law for s ≤ s′, convexity, Q ≤ d·ent, ent ≤ rangeLog, heights ≥ 0 |
| 3.8 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk, ticket monotonicity, merge, image, kernel with budget, blocks |
| 3.8 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 3.8 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 3.9 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 3.9 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes (open head 4300cfd) | yes | batches, per-lane e and h, Tagged, Cube with e^w/2, excess = h − (mμ_b/n_K)e |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule |
| 3.10 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 3.10 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 4.11 | PressureLawsAndTaggedPackets §1.10 | yes (open head 4300cfd) | yes | batches, per-lane e and h, Tagged, Cube with e^w/2, excess = h − (mμ_b/n_K)e |
| 4.11 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 4.11 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 4.11 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 5.13 | PressureLawsAndTaggedPackets §1.11 | yes (open head 4300cfd) | yes | edge(b), target_K(b), values at refBand |
| 5.13 | PressureLawsAndTaggedPackets §2.3 | yes (open head 4300cfd) | yes | Grading: fresh desk, ticket monotonicity, merge, image, kernel with budget, blocks |
| 5.13 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 5.13 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 5.13 | PressureLawsAndTaggedPackets §2.7 | yes (open head 4300cfd) | yes | Rebates (hypothesis of 2.13) |
| 5.13 | PressureLawsAndTaggedPackets §2.8 | yes (open head 4300cfd) | yes | Gaussian, vol_K, feeG_b, span, alphabets with abs(har) ≤ e^(w+g) |
| 5.13 | PressureLawsAndTaggedPackets §2.11 | yes (open head 4300cfd) | yes | Caps (cube clause, b ≤ 2a), Destruction (T ≥ 0 with Caps) |
| 5.13 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 5.13 | PressureLawsAndTaggedPackets §2.13 | yes (open head 4300cfd) | yes | Caps(κ, m, T) from Laws and Rebates, K Galois |
| 5.14 | PressureLawsAndTaggedPackets §2.1 | yes (open head 4300cfd) | yes | world rules and the tag rule |
| 5.14 | PressureLawsAndTaggedPackets §2.5 | yes (open head 4300cfd) | yes | Sensors (sensor clause, loss ≤ ℓ_b), Laws |
| 5.14 | PressureLawsAndTaggedPackets §2.6 | yes (open head 4300cfd) | yes | Harvest: μ(e)·H ≤ ht, also for L Galois through κ |
| 5.14 | PressureLawsAndTaggedPackets §2.7 | yes (open head 4300cfd) | yes | Rebates (hypothesis of 2.13) |
| 5.14 | PressureLawsAndTaggedPackets §2.8 | yes (open head 4300cfd) | yes | Gaussian, vol_K, feeG_b, span, alphabets with abs(har) ≤ e^(w+g) |
| 5.14 | PressureLawsAndTaggedPackets §2.9 | yes (open head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 5.14 | PressureLawsAndTaggedPackets §2.11 | yes (open head 4300cfd) | yes | Caps (cube clause, b ≤ 2a), Destruction (T ≥ 0 with Caps) |
| 5.14 | PressureLawsAndTaggedPackets §2.12 | yes (open head 4300cfd) | yes | r_F ≥ 1, fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 5.14 | PressureLawsAndTaggedPackets §2.13 | yes (open head 4300cfd) | yes | Caps(κ, m, T) from Laws and Rebates, K Galois |

- Source locators: 346 declaration names in the fifteen sections' library locators were searched in the named files of OAI26lib at 25d68c0, all found; statements opened for about 45 of them (the table's "library" cells). OAI26RHE Definition 3.127 on printed p. 261 (OAI26RHE line 13360) and Lemma 3.130 on printed p. 264 (line 13464). No locator is flagged as unverified.
- Library declarations at the pins: the 19 Mathlib names of the supplier contracts elaborate by `#check`; `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` is in TauCeti/Topology/LocallyConstant/SeparatesPoints.lean.
- Cross-roadmap citations: 78 supplier citations resolved at the PressureLawsAndTaggedPackets head 4300cfd (table above), its §5.8 and RankAndOrderOfVanishing §4.1 (P(σ), P(1/2)) read.
- Dependency check: `depcheck: 98 roadmaps, 419 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the supplier read at its open head.
- Every automatic check passed; nothing changes outside the folder; the roadmap is new, so no fingerprint changes; `metadata.toml` has `topic = "math.NT"` and `core = true`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 117 and 129); the file has no section variables, and `#check @programme_coarse`, `#check @programme_sharp` show every binder of the README's statement.
- Filed text: 14 sections and the scope, analytic-input, status, ownership, notation and why-it-matters paragraphs compared (board issue 40995); departures: none. P is carried as P(1/2), corrected after a finding of an earlier round; Part I ids follow that text to §§1.1–1.11 and 2.1–2.13; the filed citations of Part IV §§1, 8(c) and Part V §§1–2, later in the merge order, are stated here (0.15, the route of 1.4(b), 3.8(a)); line locators became declaration names.
- The pull request's text: title and description read against the head; no sentence contradicts it, and the summary block opens with the three end goals the README names.

Downstream use: the coarse clause of the programme theorem (4.12(b), for PressureLawsAndTaggedPacketsPartXII's coarse step, from the filed text), 9 clauses: C ≥ 1 → ℝ; D ≥ 1 → ℝ; large t → `Filter.atTop`; M ≥ e^(t/10) → `Real.exp`; region → `Region` (4.12(a)); bounds on X, Θ → ℝ; seed law → `Seed`, `AtWidth`, `Exchange` (4.12(a)); hard step → `Hard` (4.12(a)); conclusion → `Reach` (4.12(a)). In `Suggested.lean` as `programme_coarse`.

Downstream use: the seed law (5.14(e), same consumer), 13 clauses: setup P over F → PressureLawsAndTaggedPackets §1.9; WAPI → its §2.1; Laws → its §2.5; Gaussian → its §2.8; Harvest → its §2.6; Destruction → its §2.11 (caps form 5.14(e′); rebates form through its §2.13); K Galois → Mathlib `IsGalois`; κ → ring map; SeedGate(D), D ≥ 1 → its §2.9; kite → 5.14(a) with wing 3.10(a), Scale and Fit its §2.9; region → 5.14(a) with lot 3.10(a), Sealed and Cubic (Conventions, 1.3, 1.4); starting(K), lag(K, D) → 5.14(e); Seed → 4.12(a). Not statable at the pins: no carrier of the supplier is in the libraries, as the module docstring says.

Downstream use: the separation lemma (1.2(d)(iii), for PressureLawsAndTaggedPacketsPartX), 5 clauses: forward world on a finite α → PressureLawsAndTaggedPackets §1.5; frame and positive cell → its §1.1; projections → its §§1.4–1.5; integer-valued g → ℤ; vanishing on a world → 1.2(d).

Overlap check: read PressureLawsAndTaggedPacketsPartXII (shares every object of Layers 1–5 and the programme theorem; owner by both filed texts is this roadmap, D01), PressureLawsAndTaggedPackets (the supplier: cited, nothing restated), PressureLawsAndTaggedPacketsPartIX (triforms, tokens, vocabularies: nothing shared), ArithmeticTensorProductFormulaPartVIII and ArithmeticTensorProductFormulaPartIX (radix reduction of permutation calls and sorted tables, not the register of 4.11: nothing shared).

Source independence: 11 passages compared with 2 sources (six docstrings of `Suggested.lean` and the routes of 4.12 against LP.lean and its proof notes, the bid of 3.9 against Bid.lean, 5.14(e) against Seed.lean, the "Compared only" paragraph and the classification of 4.12 against OAI26RHE 3.6.9), none shared beyond formulas and the terms "order scale", "extra charge", "relative bandwidth" and "standard lowest digits"; largest share OAI26lib, the locator line of each of the 15 sections against 4 mentions of OAI26RHE; contents compared with OAI26lib, a set of files with no order of its own, and with OAI26RHE 3.6.9–3.6.10: the layers follow the needs lines, independent.

Research link: the programme theorem (4.12) and the seed law (5.14) are the working layer under the coarse input, the library form of OAI26RHE Lemma 3.130 (p. 264) in OpenAI's 2026 preprint on zeros of completed L-functions of symmetric powers of elliptic curves; rests on the README Summary and PressureLawsAndTaggedPackets §2.11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: all four headlines are carried by openai/math (LP.lean and LP/Coarse.lean, Protocols/Swap.lean, Shift.lean, Seed.lean, read at 25d68c0); OAI26RHE is an unrefereed 2026 preprint. Field: number theory, passes. No cited author matches the pull request's author.

## Not verifiable

- RC/Sharp/LP/Seed.lean (the library's width lemma) could not be read through the sources service at 25d68c0; the width lemma of 4.12(c) was checked from the README's own complete route instead.
- The T2 outlines (1.2(d)(iii), 4.11(b), the sharp clause of 4.12(b), 5.14(c)–(e)) were checked against the statements of the library's declarations and for the arithmetic of their constants, not replayed step by step.
- The consumer line for PressureLawsAndTaggedPacketsPartX (1.2(d)(ii)–(iii) for the frozen maps of the trivial hue): that part is not an open pull request, and its text was not read.
- ParetoEfficiencyAndScalarization, named for comparison only in 4.12, was located as an open pull request and not read.

## Source issues

- none

## For the human reviewers

- PressureLawsAndTaggedPacketsPartXII (same author, open) still states Layers 1–5 again as its Layer 0 and the programme theorem in its Lean file, and the merge order lists it above this roadmap; both filed texts give the material to this roadmap (D01).
- `Suggested.lean`'s `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft` and both theorem statements agree with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean at 25d68c0 (Apache-2.0); two structures became definitions and binders K, L became Θ, J.
- The family's plan gives 0.15, the count of 1.4(b) and the Ruzsa inequality of 3.8(a) to PressureLawsAndTaggedPacketsPartIV and PressureLawsAndTaggedPacketsPartV, board packages later in the merge order; this roadmap states the three itself.
