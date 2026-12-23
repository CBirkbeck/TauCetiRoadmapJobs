# Review of PressureLawsAndTaggedPacketsPartXI (pull request #8338 at 820666f)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the fifteen sampled sections agrees with the library declaration it cites (openai/math at 25d68c0), every recomputed Check and constant holds, the 78 supplier citations resolve to sections of PressureLawsAndTaggedPackets that state what is used, and `Suggested.lean` elaborates with only the two `sorry` warnings. One small correction, to the pull request's description, and no format notes. Two facts go to the human reviewers: the accepted board package of PressureLawsAndTaggedPacketsPartXII restates this roadmap's layers and sits above it in the merge order, and the definitions of `Suggested.lean` repeat those of the library's `LP.lean` (Apache-2.0).

## C01 — The description announces the headline theorems and the dependencies, then lists neither

A reader of the pull request is told "Its headline theorems are:", and the next paragraph begins "Roadmap folder …", so the four headlines never appear. The "Dependencies" paragraph likewise says what it would list and names no roadmap. The README's Summary has both. The headlines are the swap balance (3.8(c)), the descent of widths (4.11(b)), the scalarised programme (4.12(b), coarse and sharp, both stated in `Suggested.lean`) and the seed law (5.14(e)–(e″)). The only supplier is PressureLawsAndTaggedPackets, an open pull request, through §§1.1, 1.3–1.11, 2.1–2.3, 2.5–2.9 and 2.11–2.13. The repair is to put those four headlines, one bullet each, after "Its headline theorems are:", and to add one sentence naming the supplier and those sections to the Dependencies paragraph.

## Verified sound

| statement | instances tried | values, README side | values, other side | result | change |
| --- | --- | --- | --- | --- | --- |
| 0.15(a) shift invariance | one desk of entropy e, t = exact(1, id), start s ≤ 1, shift x | Q(v, s + x, t shifted) = (1 + x − s − x)e = (1 − s)e | Q(v, s, t) = (1 − s)e by the reveal law; library `Q_shift` | holds | none |
| 0.15(b) growth | one desk, starts 0 and −1, d = 2 and 0 | Q(v, 0, exact(2, id)) = 2e = 2·ent(id) | start −1, d = 0: Q = e against bound 0 | holds for s_i ≥ 0; fails at a negative start, as the Check says | none |
| 0.15(d) triangular law | fresh desk on ℤ/2 twice, f = g = u = id | left side 2 log 2 = 1.386 | right side, injective (y + y′, y′): 1.386; without u at most 0.693 | holds; u needed; library `ent_triangular` | none |
| 1.1(c) overlap | b = (1, 2); (1, 1.5), (1.45, 2) and (1, 1.4), (1.5, 2) | a_r = 1.45 < b_l = 1.5 | band (1.35, 1.55) inside b, inside neither of the second pair | a_r < b_l needed; library `Overlap.tag` | none |
| 1.1(d) split | b = (1, 2), r = (1.45, 2) and (1.499, 2), y = 10 and −10 | ℓ_l + ℓ_r = 0.727049, 0.693814 against ℓ_b = 0.693147 | (μ_l + μ_r)y = 5.230 ≤ 5.5; at y = −10, −5.230 ≤ −4.5 | holds; library `split_band` | none |
| 1.2(d)(ii) interpolation | {1, 2, 3} with M = {g(1) = g(2)}; two points over ℤ and ℚ | (1, 1, 0) ∈ M; (1, 0, 0) ∉ M, hypothesis fails | ℤ-ring {(a, a + 2b)} misses (0, 1); over ℚ, ½(0, 2) | holds; field needed; library `mem_of_sep` same statement | none |
| 1.2(d)(iii) separation | statement against library | forward world, finite α, integer g with zero positive-cell projections | `vanish_of_sep`: same hypotheses and conclusion | agree (T2 route) | none |
| 1.3(e) per lane | 3 lanes, desk e = 6, ht = 3 | e = 2, h = 1, 3·excess = 3 − 6mμ/n | library `lane_excess`: N·excess = ht − (mμ/n)e^desk | agree | none |
| 1.4(b) chest | ℚ at e^w = 100; reading abs(y) ≤ e^w | #101, log 101 − log 100 = 0.00995 ≤ 0.04·r | #201, 0.698 > 0.08 | holds; library `chest_exp` same bound | none |
| 2.5 cold cost | d = ½, H = log 2 | cold(exact(½, f)) = ½ log 2 = 0.347 | depth-blind value 0.693 > 0.347 breaks (a) | Check separates | none |
| 2.6 Refundable | fresh desk on two points, ρ = 1 and ρ = 0 | income log 2, e_k = 0, ht_k + log 2 ≤ 0 impossible | ρ = 0: ht_k ≤ 0 = ht_y attainable | as the Check; library `Receipt`, `assemble` agree | none |
| 2.7(c) docks | b = (1, 2), #t = 1, ε = 1 | δ = ½, c = (1, 3.2974), ℓ_c = 1.1931 | loss #N·1.1931 ≤ bound #N·1.6931 | holds; library `land` | none |
| 3.8(c) swap balance (headline) | constant Y, X injective; library | combine = H_x(X) = e_x, so income + Σ e(S_i) = e_y | `Swap.total`, `Swap.expense`, `paid`, `warm`: same identities | agree | none |
| 3.9 bids | I empty, E = Δ = 0; symbolic payout | losses ≤ Δ + E = 0 so M = u·income | `Bid`, `payout`: ν r + Σ credit ≤ ν ht + C + qΔ + DE + B(Δ + E) | agree (w, L renamed ν, B) | none |
| 3.10(a) wing | b = (1, 3/2), a = 1, m = 3, L = 4 | p = 1/3, q = 1/4, high band (4, 6), μ = 1/12, amμ = 1/4 | inverse rate (L/m)p = 4/9 > p | holds | none |
| 3.10(b)–(c) flight and clip | library statements | flight: cost + Σ credit ≤ cost + C + (q′ − q)gain + DE + B(gain + E) + ε | `step`, `Rig.gap`, `Wing.clip`: same constants | agree | none |
| 4.11(a) register | ℚ, n = 10, k = 2, f = (3, 7), e^w = 14 | roll (0, 3, 37); digits 0, −1; decoding gives 3, 7 | closeness 0.7, 0.37 ≤ 0.778; scaling n^(k−i) gives 370 | holds | none |
| 4.11(b) descent (headline) | w = 10, v = 5, r = 2 | n = 154, log n = 5.0370 ≤ 5.0674 | e^w/153 + 4 = 147.96 ≤ 148.41; `Sealed.descend` per-lane e | holds | none |
| 4.12(c) envelope | A = {(0, 3), (2, −1)} | B = 0, 1, 2, 2 at s = 0, ¼, 1, 3 | objective x + sd at s = 3: −1 < 0 | d + 1 needed | none |
| 4.12(c) width lemma | X = Θ = 1, z = ½; margin recomputed | Y = 101, Y/z² = 404 | margin 0.5(101 − 15) = 43 exceeds 3.5 by 39.5 ≥ stated 39 | holds; library `Integral.width` same Y | none |
| 4.12(b) coarse (headline) | C = 1; hard steps at g = C, t^(1/4), 10t | 101C + (406C⁶ + 2C) + 5C + 14C = 528 at C = 1 | library D = 122C + 406C⁶ = 528 | agree | none |
| 4.12(b) Lean statements | R ≡ {(0, 0)}, X = 0, Θ = 1; R ≡ ∅ | `Seed` proved in Lean for the one-pair region; Hard, Soft hold with t = 0 | R ≡ ∅: Seed fails (high clause) | hypotheses satisfiable, not vacuous; types equal `Solution` | none |
| 5.13(a) low wing | general, Fit gives a ≤ 2a_b, p ≤ 2 | cost ≤ a·target + 100(a/a_b)e^(−g) + 5p e^(−g) ≤ a·target + 210e^(−g) | deficit ≤ g + 1 + 5e^(−g) ≤ g + 2 | holds; library `single`, `Wing.seed` | none |
| 5.13(b) edge and target | refBand (1, 3/2) over ℚ and ℚ(i) | edge 0.318257 ≤ 0.349769 | target 0.0509 ≤ 1.4648 and 0.0988 ≤ 1.5803 | holds | none |
| 5.13(c′) floor from caps | Caps(κ, m, T) with T = 0 and T < 0 | deficit ≥ −Te^(−w)/L | `Wing.floor` uses only the caps clause of Destruction | holds | none |
| 5.14(a) kite | base (1, 3/2), m = L = 1, τ = 1/30000 | p(wing 2) − p = 9.63e−5 ≤ 5.33e−4 | p(wing 1) − p(wing ½) = 2.41e−5 ≤ 1.33e−4 | holds | none |
| 5.14(e) seed law (headline) | kite over ℚ, D = 1; library | starting = 7.3241 ∈ [0, 30]; lag = 23 log 90000 = 262.37 | `Kite.seed`: same hypotheses; Destruction only through `Wing.bounds` | agree; (e′) sound | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.15 | PressureLawsAndTaggedPackets §1.6 | yes (head 4300cfd) | yes | tests, exact reads, order ≤, S ≤ S + T |
| 0.15 | PressureLawsAndTaggedPackets §1.7 | yes (head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators |
| 0.15 | PressureLawsAndTaggedPackets §1.8 | yes (head 4300cfd) | yes | flow laws: reveal, convexity, product, reindexing, ent ≤ rangeLog |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes (head 4300cfd) | yes | cells, positive and scaled cells |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes (head 4300cfd) | yes | cut, product and unit laws of a signal model |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes (head 4300cfd) | yes | ghost components, lifted projections, branch ideals, signal |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes (head 4300cfd) | yes | worlds, forward worlds, Tag_w, Carries |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes (head 4300cfd) | yes | setups, desks, H, e, ht, Carries, PowerTag, Vanish |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes (head 4300cfd) | yes | tag rule: tags pass along Carries for K Galois |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes (head 4300cfd) | yes | cells, positive and scaled cells |
| 1.2 | PressureLawsAndTaggedPackets §1.3 | yes (head 4300cfd) | yes | cut, product and unit laws of a signal model |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes (head 4300cfd) | yes | ghost components, lifted projections, branch ideals, signal |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes (head 4300cfd) | yes | worlds, forward worlds, Tag_w, Carries |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes (head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes (head 4300cfd) | yes | flow laws: reveal, convexity, product, reindexing, ent ≤ rangeLog |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes (head 4300cfd) | yes | setups, desks, H, e, ht, Carries, PowerTag, Vanish |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes (head 4300cfd) | yes | Probing: desk worlds forward; quiet identity gives e = 0 |
| 1.2 | PressureLawsAndTaggedPackets §2.3 | yes (head 4300cfd) | yes | Grading: fresh desks, ticket monotonicity, merge, image, kernel, blocks |
| 1.2 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 1.2 | PressureLawsAndTaggedPackets §2.9 | yes (head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes (head 4300cfd) | yes | setups, desks, H, e, ht, Carries, PowerTag, Vanish |
| 1.3 | PressureLawsAndTaggedPackets §1.10 | yes (head 4300cfd) | yes | batches, Tagged, Cube, per-lane e and h, excess |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes (head 4300cfd) | yes | tag rule: tags pass along Carries for K Galois |
| 1.3 | PressureLawsAndTaggedPackets §2.3 | yes (head 4300cfd) | yes | Grading: fresh desks, ticket monotonicity, merge, image, kernel, blocks |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes (head 4300cfd) | yes | Harvest, its clause for Galois K mapped into F |
| 1.4 | PressureLawsAndTaggedPackets §1.8 | yes (head 4300cfd) | yes | flow laws: reveal, convexity, product, reindexing, ent ≤ rangeLog |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes (head 4300cfd) | yes | batches, Tagged, Cube, per-lane e and h, excess |
| 1.4 | PressureLawsAndTaggedPackets §2.3 | yes (head 4300cfd) | yes | Grading: fresh desks, ticket monotonicity, merge, image, kernel, blocks |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 1.4 | PressureLawsAndTaggedPackets §2.9 | yes (head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate |
| 1.4 | PressureLawsAndTaggedPackets §2.12 | yes (head 4300cfd) | yes | r_F ≥ 1 and its fundamental domain of volume abs(d)^(1/2) |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes (head 4300cfd) | yes | tests, exact reads, order ≤, S ≤ S + T |
| 2.5 | PressureLawsAndTaggedPackets §1.7 | yes (head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes (head 4300cfd) | yes | flow laws: reveal, convexity, product, reindexing, ent ≤ rangeLog |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes (head 4300cfd) | yes | Grading: fresh desks, ticket monotonicity, merge, image, kernel, blocks |
| 2.5 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes (head 4300cfd) | yes | Grading: fresh desks, ticket monotonicity, merge, image, kernel, blocks |
| 2.6 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 2.6 | PressureLawsAndTaggedPackets §2.9 | yes (head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes (head 4300cfd) | yes | tag rule: tags pass along Carries for K Galois |
| 2.7 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 3.8 | PressureLawsAndTaggedPackets §1.7 | yes (head 4300cfd) | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators |
| 3.8 | PressureLawsAndTaggedPackets §1.8 | yes (head 4300cfd) | yes | flow laws: reveal, convexity, product, reindexing, ent ≤ rangeLog |
| 3.8 | PressureLawsAndTaggedPackets §2.3 | yes (head 4300cfd) | yes | Grading: fresh desks, ticket monotonicity, merge, image, kernel, blocks |
| 3.8 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 3.8 | PressureLawsAndTaggedPackets §2.9 | yes (head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate |
| 3.9 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 3.9 | PressureLawsAndTaggedPackets §2.9 | yes (head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes (head 4300cfd) | yes | batches, Tagged, Cube, per-lane e and h, excess |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | yes (head 4300cfd) | yes | tag rule: tags pass along Carries for K Galois |
| 3.10 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 3.10 | PressureLawsAndTaggedPackets §2.6 | yes (head 4300cfd) | yes | Harvest, its clause for Galois K mapped into F |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes (head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes (head 4300cfd) | yes | r_F ≥ 1 and its fundamental domain of volume abs(d)^(1/2) |
| 4.11 | PressureLawsAndTaggedPackets §1.10 | yes (head 4300cfd) | yes | batches, Tagged, Cube, per-lane e and h, excess |
| 4.11 | PressureLawsAndTaggedPackets §2.1 | yes (head 4300cfd) | yes | tag rule: tags pass along Carries for K Galois |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 4.11 | PressureLawsAndTaggedPackets §2.6 | yes (head 4300cfd) | yes | Harvest, its clause for Galois K mapped into F |
| 4.11 | PressureLawsAndTaggedPackets §2.12 | yes (head 4300cfd) | yes | r_F ≥ 1 and its fundamental domain of volume abs(d)^(1/2) |
| 5.13 | PressureLawsAndTaggedPackets §1.11 | yes (head 4300cfd) | yes | edge(b) and target_K(b) |
| 5.13 | PressureLawsAndTaggedPackets §2.3 | yes (head 4300cfd) | yes | Grading: fresh desks, ticket monotonicity, merge, image, kernel, blocks |
| 5.13 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 5.13 | PressureLawsAndTaggedPackets §2.6 | yes (head 4300cfd) | yes | Harvest, its clause for Galois K mapped into F |
| 5.13 | PressureLawsAndTaggedPackets §2.7 | yes (head 4300cfd) | yes | Rebates (hypothesis of 2.13) |
| 5.13 | PressureLawsAndTaggedPackets §2.8 | yes (head 4300cfd) | yes | Gaussian coupons, vol_K, feeG_b, span |
| 5.13 | PressureLawsAndTaggedPackets §2.11 | yes (head 4300cfd) | yes | Caps and Destruction (its caps clause) |
| 5.13 | PressureLawsAndTaggedPackets §2.12 | yes (head 4300cfd) | yes | r_F ≥ 1 and its fundamental domain of volume abs(d)^(1/2) |
| 5.13 | PressureLawsAndTaggedPackets §2.13 | yes (head 4300cfd) | yes | Caps(κ, m, T) from Laws and Rebates, K Galois |
| 5.14 | PressureLawsAndTaggedPackets §2.1 | yes (head 4300cfd) | yes | tag rule: tags pass along Carries for K Galois |
| 5.14 | PressureLawsAndTaggedPackets §2.5 | yes (head 4300cfd) | yes | Laws; sensor clause with loss at most ℓ_b |
| 5.14 | PressureLawsAndTaggedPackets §2.6 | yes (head 4300cfd) | yes | Harvest, its clause for Galois K mapped into F |
| 5.14 | PressureLawsAndTaggedPackets §2.7 | yes (head 4300cfd) | yes | Rebates (hypothesis of 2.13) |
| 5.14 | PressureLawsAndTaggedPackets §2.8 | yes (head 4300cfd) | yes | Gaussian coupons, vol_K, feeG_b, span |
| 5.14 | PressureLawsAndTaggedPackets §2.9 | yes (head 4300cfd) | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate |
| 5.14 | PressureLawsAndTaggedPackets §2.11 | yes (head 4300cfd) | yes | Caps and Destruction (its caps clause) |
| 5.14 | PressureLawsAndTaggedPackets §2.12 | yes (head 4300cfd) | yes | r_F ≥ 1 and its fundamental domain of volume abs(d)^(1/2) |
| 5.14 | PressureLawsAndTaggedPackets §2.13 | yes (head 4300cfd) | yes | Caps(κ, m, T) from Laws and Rebates, K Galois |

- Source locators: the fifteen sampled sections (0.15, 1.1–1.4, 2.5–2.7, 3.8–3.10, 4.11, 4.12, 5.13, 5.14) were checked against 31 cached OAI26lib files at 25d68c0. The declarations read include `Q_shift`, `Q_growth`, `ent_triangular`, the `PowerTag` lemmas, `split_band`, `mem_of_sep`, `vanish_of_sep`, `Vanish.H_zero`, the `Mark` lemmas, `chest_exp`, `full`, `assemble`, `land`, the `Swap` lemmas, `Bid`, `payout`, `step`, `Wing.clip`, `Sealed.descend`, `Fly.descend`, `Integral.width`, `Seed.precise`, `solution`, `single`, `Wing.floor`, `Gap.exchange` and `Kite.seed`. In OAI26RHE, 3.6.9 with Definition 3.127 (printed p. 261) and 3.6.10 with Lemma 3.130 (printed p. 264) were read. No locator was flagged as unverified.
- Library declarations at the pins: 16 Mathlib names elaborated by `#check` (`ConvexOn` … `Chebyshev.tendsto_theta_div_atTop`). Tau Ceti `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` (TauCeti/Topology/LocallyConstant/SeparatesPoints.lean) was read. Neither pin has the finite interpolation of 1.2(d)(ii): `Subalgebra.eq_top_of_separatesPoints` is named only in a docstring.
- Cross-roadmap citations: 78 supplier citations resolved at the PressureLawsAndTaggedPackets head 4300cfd (table above). RankAndOrderOfVanishing §4.1 at 12317da defines P(σ). ZerosOfEllipticLFunctions and ParetoEfficiencyAndScalarization are open pull requests; TateShafarevichFiniteness is on main.
- Dependency check: `depcheck: 97 roadmaps, 417 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 6a08b506946b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with the supplier read at its open head. Every automatic check of the worker passed. Nothing changes outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the two `sorry` warnings (lines 117 and 129). `#check @name` for the eight definitions and two theorems gives types equal to README 4.12(a)–(b), with no section variables. The one-tactic probe (`simp` unfolding every definition) on `programme_sharp` fails, so the theorem is not padding. A Lean proof that the one-pair region satisfies `Seed` (X ≥ 0, Θ ≥ 1) elaborates.
- Filed text: 23 parts compared: §§1–14 and the scope, analytic-input, status, ownership, notation, why-it-matters, known-sources, name and licence fields of board issue 40995. Departures: none. Every clause, constant and status is carried (T1, T2, and "proved in the collection's Lean development" for §12(b), borne out by `solution`). Part I ids follow its text to §§1.1–1.11 and 2.1–2.13. Part IV §§1, 8(c) and Part V §§1–2, later in the merge order, are stated here as 0.15, the route of 1.4(b) and 3.8(a). "The statement P" is carried as P(1/2), as corrected by an earlier review. The additions (Layer 0, 1.2(c′) and (d)(ii), 3.8(b′), 5.13(c′)–(c″), 5.14(e′)–(e″), the edge bound for every band, rounding maps) were checked and are true.
- Wording: a comparison of 8-word runs of the README against the 69 cached OAI26lib files and OAI26RHE found only formula fragments and the manuscript's title. Five further passages were compared by reading: the Summary, the Conventions, the Classification of 4.12, the Compared-only paragraph on 3.6.9, and the `Suggested.lean` docstrings against the `LP.lean` comments. Their own wording, apart from the names "order scale", "extra charge" and "relative bandwidth".
- Fingerprints: none (new roadmap). `metadata.toml`: `topic = "math.NT"`, `core = true`, right for number theory.

Downstream use: `programme_coarse` (4.12(b), the step PressureLawsAndTaggedPacketsPartXII's coarse step takes, per the filed text), 9 clauses: C ≥ 1 → ℝ; D ≥ 1 → ℝ; large t → `Filter.atTop`; M ≥ e^(t/10) → `Real.exp`; region → `Region` (4.12(a)); X, Θ bounds → ℝ; seed law → `Seed`, `AtWidth`, `Exchange` (4.12(a)); hard step → `Hard` (4.12(a)); conclusion → `Reach` (4.12(a)).

Downstream use: the seed law (5.14(e), for PressureLawsAndTaggedPacketsPartXII's coarse step and cut), 13 clauses: setup P over F → PressureLawsAndTaggedPackets §1.9; WAPI → its §2.1; Laws → its §2.5; Gaussian → its §2.8; Harvest → its §2.6; Destruction → its §2.11 (caps form 5.14(e′); rebates form via its §2.13); K Galois → Mathlib `IsGalois`; κ → ring map; SeedGate(D), D ≥ 1 → its §2.9; kite → 5.14(a), wing 3.10(a), Scale and Fit its §2.9; region → 5.14(a) with lot 3.10(a), Sealed and Cubic (Conventions, 1.3, 1.4); starting(K), lag(K, D) → 5.14(e), R_K (Conventions); Seed → 4.12(a).

Downstream use: the separation lemma (1.2(d)(iii), for PressureLawsAndTaggedPacketsPartX), 5 clauses: forward world on a finite α → PressureLawsAndTaggedPackets §1.5; frame, positive cell → its §1.1; projections proj_(G,U) → its §§1.4–1.5; integer g → Mathlib ℤ; vanishing → 1.2(d).

Overlap check: read PressureLawsAndTaggedPackets (the supplier: cited, nothing restated), PressureLawsAndTaggedPacketsPartIX (games, tokens, vocabularies), and ArithmeticTensorProductFormulaPartVII, PartVIII and PartIX. The radix reduction of PartVIII buckets records and is not the radix register of 4.11. Nothing shared. The board package PressureLawsAndTaggedPacketsPartXII states the same calculus as its Layer 0. The owner is this roadmap: both filed texts give that material to Part XI, a package cannot be cited, and this is the first in the repository.

Source independence: 20 passages compared with 2 sources (the 15 sampled locators and 5 further passages), none shared. The largest share is OAI26lib, with 15 of 19 locator lines (64 file locators). Contents were compared with OAI26lib, whose files have no order of their own: the layers follow the Needs lines and the filed §§1–14, and the arrangement is independent. OAI26RHE 3.6 is cited only for comparison.

Research link: the programme theorem (4.12) and the seed law (5.14) are the working layer below the coarse input. The coarse input is the library form of OAI26RHE Lemma 3.130 (p. 264), in OpenAI's 2026 proof that completed L-functions of Sym^m E have their zeros on one line (OAI26RHE abstract). This rests on the README Summary and the supplier's §2.11.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests. All four headlines are carried by openai/math (LP/Solution.lean `solution`, Protocols/Swap.lean, Shift.lean `descend`, Seed.lean `Kite.seed`, read at 25d68c0). OAI26RHE is an unrefereed 2026 preprint. Field: number theory, passes. No cited author matches the pull request's author.

## Not verifiable

- The consumer line for PressureLawsAndTaggedPacketsPartX (1.2(d)(ii)–(iii) for the frozen maps of the trivial hue). That part exists only as a filed text on the board, which names this roadmap once, for the seed gate. The link rests on the board's reading of Part V's brief.
- The T2 outlines (1.2(d)(iii), 4.11(b), the sharp clause of 4.12(b), 5.14(c)–(e)) were checked against the statements of the library's declarations, not replayed step by step.

## Source issues

- none

## For the human reviewers

- PressureLawsAndTaggedPacketsPartXII's accepted board package restates this roadmap's Layers 1–5 as its Layer 0 (§§0.1–0.14) and the programme theorem in its Lean file. The board merge order lists it directly above this roadmap; both filed texts give that material here.
- `Suggested.lean`'s `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft` and both theorem statements agree with `Pair` … `Soft` and the fields of `Solution` in openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean at 25d68c0 (Apache-2.0). Binders are renamed K → Θ and L → J.
- The family's plan gives 0.15, the count of 1.4(b) and the Ruzsa inequality of 3.8(a) to PressureLawsAndTaggedPacketsPartIV and PressureLawsAndTaggedPacketsPartV. The board merge order lists those parts after this roadmap, which states the three here.
