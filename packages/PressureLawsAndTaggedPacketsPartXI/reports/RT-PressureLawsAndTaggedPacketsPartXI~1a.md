<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43905#issuecomment-7994476975 -->
Red team round 1 pass a (claude) of e483e5b

Verdict: needs_changes

**Source independence:** 13 passages compared with 2 sources (3 of OAI26RHE at 3.6.9–3.6.10; 10 docstrings and comments of OAI26lib in LP.lean, Flow/Motion.lean and Sharp/Protocols/Seed.lean), none shared beyond technical terms of two or three words; largest share OAI26lib, 15 of 18 locator blocks; contents compared with OAI26lib's files: the library has no table of contents, the 14 filed sections group one to ten of its files each, and their order is forced by the `*Needs:*` lines (1.1 → 1.2 → 1.3 → 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 5.14): independent. Sharp/LP/Seed.lean could not be read.

**Research link:** the calculus is the working layer under the coarse input (OAI26RHE Lemma 3.130, OpenAI 2026) that PressureLawsAndTaggedPacketsPartXII is to prove, serving the collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26RHE 3.6.9–3.6.10.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines are carried by openai/math (LP/Solution.lean, Protocols/Swap.lean, Shift.lean, Seed.lean, opened at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance; the field is mathematics (number theory); no cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The module docstring of `Suggested.lean` states the seed law without the pressure laws, which the README, the Summary and the formal library all require

   A reader of the Lean file takes the docstring's list as the full hypothesis list of the headline that is declared not statable, because it enumerates the hypotheses one by one: "under the world and tag rules, Gaussian coupons, Harvest and Destruction, for `K` Galois and a seed gate with constant `D ≥ 1`" (third bullet of "Not statable at the pins", `Suggested.lean` lines 33–37). The README states 5.14(e) under the standing assumption of Layer 5, "Assume Laws" (README line 480), and its Summary lists "the pressure laws" for the seed law (line 11); the library's theorem carries the instance `[Laws P]` beside `[Gaussian P] [Harvest P] [Destruction P]` (OAI26lib, Sharp/Protocols/Seed.lean, `Kite.seed`; OAI26lib line 68). The laws are used: the zero batch of the high clause is Grading's fresh desk (5.13(c)), the bound e_t(x) ≤ (w + 1)/L is 1.4(c) under Laws, and the descent inside the seed exchange is 4.11(b) under Laws. The other two bullets of the docstring (swap balance, descent) do name the pressure laws, so the omission is in this bullet only. Smallest repair: in that bullet write "under the pressure laws, the world and tag rules, Gaussian coupons, Harvest and Destruction, …"; with it the docstring's list equals README 5.14(e) with the Layer 5 assumption and the instance list of `Kite.seed`.

**Summary.** One finding (P2), in the module docstring of `Suggested.lean`; four small corrections and two format notes, none blocking. Every statement, route and Check of the README that I recomputed is correct (tables below); the two Lean theorems agree with the README and with the formal library's `Solution`; all supplier citations resolve at the head of PressureLawsAndTaggedPackets and state what is used; both mechanical checks are clean.

## C01 — The paragraph on where the instances of the classes are proved names other owners than the supplier does

In "Scope and ownership" (README line 583) the instances are given to "WAPI of PressureLawsAndTaggedPacketsPartIII; the pressure laws, Harvest, Rebates and Gaussian of PressureLawsAndTaggedPacketsPartIV", and the Summary (line 3) has PressureLawsAndTaggedPacketsPartXII prove the coarse input. PressureLawsAndTaggedPackets, at its open head, says under "Downstream consumers" and "Scope and ownership" that the planned PressureLawsAndTaggedPacketsPartII would prove the world rules, the tag rule, the pressure laws, harvest, rebates and Gaussian coupons, and the planned PressureLawsAndTaggedPacketsPartIII the coarse input (2.11); it also says that the formal library gives no instance of WAPI. A reader who follows both texts finds two owners for each instance. None of these parts has a README yet, so neither text can be checked against them; the filed text of this roadmap gives the parts' subjects ("III, signal algebras, worlds and Witt prisms; IV, desks, laws, harvest, rebates, Gaussian stocks, sectors") and does not say that Part III proves WAPI.

The smallest change here: say that the instances are outside this roadmap and planned in the other parts of the family, name the parts as subjects ("worlds and Witt prisms in Part III", as filed) without asserting that an instance of WAPI is proved there, and leave the numbering conflict with the supplier's paragraph to the supplier's own revision.

## C02 — "The statement P of RankAndOrderOfVanishing §4.1" is a family P(σ); the statement meant is P(1/2)

In "The analytic input" (README line 585) "the effective count of primes, the statement P of RankAndOrderOfVanishing §4.1" has no parameter. RankAndOrderOfVanishing §4.1 defines P(σ) for real σ, and the clause of Destruction that the paragraph refers to gives `P(1/2)` (PressureLawsAndTaggedPackets §2.11). Write "the statement P(1/2) of RankAndOrderOfVanishing §4.1".

## C03 — 3.8(a) and the Scope paragraph speak of "decks of a flow", which neither this roadmap nor its supplier defines

The sentence "In the language of decks of a flow, the flow's counterpart of laws of random variables, combine is the entropy of the independent sum of the decks of (x, X) and (y, Y)" (README line 327) uses a notion that PressureLawsAndTaggedPackets does not have (the word does not occur in its README) and that this roadmap does not define; the Scope paragraph then says "no deck is used" (line 576). The sentence asks an implementer for nothing and cannot be checked. Either drop "in the language of decks of a flow … of the decks of" and keep "combine is the flow entropy of the independent sum" (which the definition just given already says), or add one clause saying what a deck is (a desk with a start and a map, in the formal library's Flow/Deck.lean) and that it is not used here.

## C04 — The `*Needs:*` lines of 3.10, 5.13 and 5.14 do not list PressureLawsAndTaggedPackets §2.5, although their statements assume Laws

Layers 3 and 5 open with "Assume Laws" and the clauses of 3.10 (cost ≥ 0 of flying batches, the clip), 5.13(a), (c″) and 5.14(a)–(e) are stated under it; Laws is PressureLawsAndTaggedPackets §2.5, which the lines of 1.2, 1.3, 1.4, 2.5–2.7, 3.8 and 4.11 list and these three do not (README lines 386, 501, 537). The edge to the same roadmap exists through the other sections, so nothing in the order changes; add §2.5 to the three lines (and to the Dependencies paragraphs of Layers 3 and 5) so that each line covers its own statement.

## N01 — In the Check "A region with one pair" (4.12), "Hard(R, M, C, c) holds for every c ≥ 0" needs M > 0 and C ≥ 0

With h′ = (0, 0) the cost clause reads 0 ≤ Cg⁴(e^(−g) + 1/M) + c(g), which fails for c = 0 and −e^g < M < 0. Say "for M > 0, C ≥ 0 and every c ≥ 0" (the theorem's M ≥ e^(t/10) and C ≥ 1 satisfy it).

## N02 — The Junk-values line on B_A says "attained or bounded below by 0"

For an okay set the infimum need not be attained; "bounded below by 0, so the infimum is that of a nonempty set bounded below" says what 4.12(c) uses.

## Running table: declarations of `Suggested.lean`

All ten are in `namespace TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI`, with no `variable` or `include` in scope (the file has none), so no binder can be lost.

| declaration | README | compared with | result |
| --- | --- | --- | --- |
| `Pair` | 4.12(a) | two real fields x, d | same |
| `Region` | 4.12(a) | ℝ → ℝ → Set Pair | same |
| `Exchange k φ h l h' l' t` | 4.12(a) | five clauses; cost clause φ·(1 + t), k in the three deficit clauses | same; at h = l = h′ = l′ = (0,0), t = 0: 0 ≤ φ and 0 ≤ k |
| `AtWidth H J X Θ` | 4.12(a) | D existential outside u (as README "for some D, every u"); exchange called with k = Θ log(8/(v − u)), φ = v − u | same |
| `Seed` | 4.12(a) | eventually in w, J existential per w | same |
| `Reach` | 4.12(a) | frequently in w | same |
| `Hard` | 4.12(a) | g ≥ C, then eventually in w; `M⁻¹` for 1/M (M = 0 gives 0, harmless: M ≥ 1 in both theorems) | same |
| `Soft` | 4.12(a) | g ≥ C, every W, eventually in w; seven clauses | same |
| `programme_coarse` | 4.12(b) coarse | D after C and before t; M, R, X, Θ after t | same as README and as the library's `Solution.coarse` |
| `programme_sharp` | 4.12(b) sharp | D depends on C only; conclusion has no Θ (as filed and as `Solution.sharp`) | same |

Headline theorems of the README (Summary): swap balance 3.8(c), descent of widths 4.11(b), scalarised programme 4.12(b), seed law 5.14(e). The third is stated (both clauses); the other three are named in the module docstring as not statable, each with the missing carriers (contexts, flows, setups, desks, batches, the classes of Layer 2 of PressureLawsAndTaggedPackets: none is in Mathlib or Tau Ceti at the pins, checked by search for `PowerTag`, `Refundable`, `AtWidth` in the pinned libraries and the open roadmaps). No declaration is padding: the six definitions are exactly those the two theorems mention, and no `example`, `#check`, `set_option` or sorry'd data occurs.

## Adversarial pass: values computed

| statement | instances tried | values | result |
| --- | --- | --- | --- |
| 0.15(a) shift invariance | route: convexity + bound | bound Σ(M − s_i)e_i independent of x; a test with probe reads is still below reveals, because a read whose map is determined at its depth is recoverable whatever its band (OAI26lib Flow/Test.lean, `Can.determined`) | sound |
| 0.15(b) growth | one desk, e > 0: d = 2, s = 0; d = 0, s = −1 | 2e ≤ 2e (equality); at s = −1: left e, right 0, fails | sound; both Checks correct |
| 0.15(c) | pair of injective maps on a product | ent = e + e′ | sound |
| 0.15(d) triangular | fresh desk on A twice, f = g = u = id | 2 log#A ≤ 2 log#A; without u: 2 log#A ≤ log#A false | sound; Check correct |
| 1.1(c) overlap | b = (1,2); l, r = (1,1.5),(1.45,2); (1,1.4),(1.5,2) with j = (1.35,1.55) | j inside b, inside neither | sound |
| 1.1(d) split | b = (1,2), r = (1.45,2) and (1.499,2), y = 10 | 0.4055 + 0.3216 = 0.7271; 0.6938; ratios 1.5, 1.379; 5.145 ≥ 0.693; 5.230 ≤ 5.5; y < 0 case: (μ_l + μ_r)y ≤ μ_b y | sound |
| 1.2(d)(ii) interpolation | ℤ-subring generated by (1,1),(0,2); three points with M = {f(1) = f(2)} | (0,1) ∉ subring; (1,1,0) ∈ M, (1,0,0) ∉ M; induction step with empty s and with f(a) = f(a′) | sound |
| 1.3(e) per lane | 3 lanes, e^desk = 6, ht = 3 | e = 2, h = 1, 3·excess = 3 − 6mμ/n | sound |
| 1.4(b) chest | ℚ, w = log 100; covolume of the Hartley lattice | 101 points; log 1.01 = 0.00995 ≤ 0.04; 2^(r₂)·2^(−r₂)√abs(d) = √abs(d); r_ℚ ∈ [1, 3/2] from the supplier's definition | sound |
| 2.5 cold cost | t = 0 in both bounds | cold(exact(d, f)) = d·H(f) | sound |
| 2.6 refunds | fresh desk on two points, ρ > 0 | ρ log 2 ≤ 0 impossible | sound (uses Probing, which Laws contains) |
| 2.6(a) assembly | J empty; d_j(σ) = 0 | receipt k = x, income 0 | sound |
| 2.7(c) | b = (1,2), #t = 1, ε = 1 | δ = 1/2, c = (1, 3.297), ℓ_c = 1.193 | sound; equals the library's `land` |
| 3.8(a) Ruzsa | route recomputed | (Y + X, X + Z) ↦ (Y + X, Z − Y) bijective | sound |
| 3.8(c) balance, expense | Y constant; chain of three kernels | e_x + income + Σe(S_i) = e_x + e_y; heights telescope with ht ≥ 0 | sound |
| 3.9 bid | both alternatives of the free clause; I empty, E = Δ = 0 | (D − q)Δ ≤ D·mailLoss + Σ(D − p_i)loss_i; θ·mailLoss ≤ B·mailLoss | sound |
| 3.10(a) wing | b = (1,3/2), a = 1, m = 3, L = 4 | p = 1/3, q = 1/4, μ(4,6) = 1/12, 0.4055 ≤ 0.6667 ≤ 1.622; cost = a·excess/L by expansion; fuel bounds | sound |
| 3.10(b) flight | substitution u = eu, ν = hu, Δ = gain | terms in q_t·e_t(x) and hu·ht_x cancel as stated | sound |
| 4.11(a) register | n = 10, k = 2, f = (3,7) | roll (0,3,37), mirrors 0.37, 3.7, digits 0, −1, 14/18 = 0.778 ≥ 0.7; geometric sum gives e^w/(2(n − 1)) | sound |
| 4.11(b) radix | w = 10, v = 5, r = 2 | 152.52, n = 154, log n = 5.037 ≤ 5.067, 147.96 ≤ 148.41; loss n_K(log n + (w + 1)/k) | sound |
| 4.12(c) exchange inequality | coefficients of t, of constants | −zst + zst = 0; (3 − z)s on both sides; z = s = 1/2, Θ = 1: 9.119 ≥ 5.449 | sound |
| 4.12(c) width lemma | z = 1/2, X = Θ = 1; general z | Y = 101, Y/z² = 404; margin excess z X(98 − 100z) + zΘ(67 − 72z) ≥ stated bound; u_j ≤ z²(1 + z) ≤ 1 | sound |
| 4.12(b) coarse | C = 1 | 101 + 408 + 5 + 14 = 528 = 122 + 406; each step recomputed for general C | sound; equals the library's `factor` |
| 4.12(b) sharp | final arithmetic | 6p ≤ 16p log(3/p); 10CGp = 20CA·p log(3/p) | sound as an outline |
| 4.12 one-pair region | R = {(0,0)} | AtWidth and Reach hold | sound (N01) |
| 5.13(a) | constants | feeG − μ(vol − ℓ)/n = target; 200 + 10 = 210; g + 1 − (1 + log 2π)/2 + 5e^(−g) ≤ g + 2 | sound |
| 5.13(b) | refBand over ℚ and ℚ(i) | 0.3183 ≤ 0.3498; 0.0509 ≤ 1.4648; 0.0988 ≤ 1.5803 | sound |
| 5.13(c′) | T = 0; T < 0 | deficit ≥ −Te^(−w)/L from the cube clause of Caps; high band has ratio ≤ 1.7 ≤ 2 | sound |
| 5.14(a), (b) | kite on (1,3/2), τ = 1/30000 | 9.63·10⁻⁵ ≤ 5.33·10⁻⁴; 2.41·10⁻⁵ ≤ 1.33·10⁻⁴; fit 1.5002a ≤ 1.7·0.9998a; q_s + ε − q_t ≤ 9ε | sound |
| 5.14(c) bid | clauses of 3.9 at the stated data | eu·e^desk_f = e_low(f); hu·ht_z = p_s·e_low(z) + cost_low(z) | sound |
| 5.14(e) | budget and seed pair | delay + R + 20 ≤ (2D + R + 20)·log(3L/τ)·log(8/(v − u)); 4.0064 p log(3/p) + 210(p/3)^10 ≤ 10 p log(3/p); 7.324; 262.4 ≥ 26.4 | sound; equals the library's `budget`, `affordable` |

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.15 | PressureLawsAndTaggedPackets §1.6 | yes | yes | tests, ≤, exact reads, pull-backs, shifts |
| 0.15 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Q_c, ent_c, reveals |
| 0.15 | PressureLawsAndTaggedPackets §1.8 | yes | yes | all eight laws used are listed there |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells, slabs, positive cells |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes | cut law |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | branch(v, 0), signal, ghost_0 commutes with lifted projections |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Tag_w, Carries |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes | yes | PowerTag, Tag_x, Vanish; bands inside b |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule, K Galois |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes | yes | positive cells are horizontally bounded |
| 1.2 | PressureLawsAndTaggedPackets §1.3 | yes | yes | cut and products laws |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes | yes | ghost_j ∘ e^W_(F,U) = e_(F,p^j U) ∘ ghost_j |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes | yes | forward worlds, Quiet |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes | yes | Dom with spectators |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes | yes | flow laws |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes | desks, liquid, Carries |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes | yes | desks' worlds forward; Quiet(id) gives e = 0 |
| 1.2 | PressureLawsAndTaggedPackets §2.3 | yes | yes | merge, image, kernel and block clauses, ticket monotonicity |
| 1.2 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws contains Probing and Grading |
| 1.2 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade carries Carries and Dom |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, Tagged, Cube, excess |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §2.3 | yes | yes | image desk, blocks |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes | yes | first clause, for a Galois field mapped into the setup's field; weight of the entries' field |
| 1.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | ent ≤ rangeLog |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | |
| 1.4 | PressureLawsAndTaggedPackets §2.3 | yes | yes | fresh desk, e = log#α, ht = 0 |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 1.4 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Cube of an element |
| 1.4 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1, domain of volume abs(d_F)^(1/2) in the sup-ball, within 1 of the least radius |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPackets §1.7 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes | yes | kernel budget with depths d_σ |
| 2.5 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade's liquid and vanishing clauses |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause, loss ≤ ℓ_b, for every band (as the library's `dock`) |
| 3.8 | PressureLawsAndTaggedPackets §1.7 | yes | yes | |
| 3.8 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reindexing invariance |
| 3.8 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 3.8 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 3.8 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 3.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes | yes | |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 3.10 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale, Fit, rate |
| 4.11 | PressureLawsAndTaggedPackets §1.10 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPackets §2.12 | yes | yes | fundamental domain gives the rounding map |
| 5.13 | PressureLawsAndTaggedPackets §1.11 | yes | yes | edge, target_K; numerical values agree |
| 5.13 | PressureLawsAndTaggedPackets §2.3 | yes | yes | |
| 5.13 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 5.13 | PressureLawsAndTaggedPackets §2.7 | yes | yes | Rebates, as a hypothesis of (c″) |
| 5.13 | PressureLawsAndTaggedPackets §2.8 | yes | yes | vol_K, feeG_b, span, alphabets, the ticket bound |
| 5.13 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Caps (cube clause, b ≤ 2a), first clause of Destruction |
| 5.13 | PressureLawsAndTaggedPackets §2.13 | yes | yes | Laws and Rebates, K Galois, every m |
| 5.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.6 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.7 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.8 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.9 | yes | yes | SeedGate(D): depths 10 − aμ_c and 10, free depth 10 − rate − ε, cube Lw + LD log(2L/ε) agree with 5.14(c) |
| 5.14 | PressureLawsAndTaggedPackets §2.11 | yes | yes | |
| 5.14 | PressureLawsAndTaggedPackets §2.13 | yes | yes | |

PressureLawsAndTaggedPackets was read at the head of its open pull request (4300cfd); it is earlier in the merge order. The citations outside `*Needs:*` lines also resolve: its §§1.2, 2.10 and 5.8, and RankAndOrderOfVanishing §4.1 (C02).

Dependency check:

    depcheck: 94 roadmaps, 399 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 0 finding(s) against 6f447927bf28 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 10 of 10 in `Suggested.lean` (134 lines, every line), each compared with README 4.12(a)–(b) and with the library's LP.lean.
- Targets read: all 15 sections (0.15, 1.1–1.4, 2.5–2.7, 3.8–3.10, 4.11, 4.12, 5.13, 5.14) with every clause, route and Check; the Conventions, consumers, scope and contracts (623 lines, every line).
- Checks tested: 30 of 30 recomputed (values in the table above); none false, vacuous or a restatement.
- Locators verified: OAI26RHE, 3 of 3 (Definition 3.127 on printed p. 261, Lemma 3.130 on printed p. 264, the two descents of 3.6.9 on p. 261; the printed page numbers equal the running heads). OAI26lib: 342 declaration names in 15 locator blocks, each found as a declaration in the file named, at commit 25d68c0; statements opened and compared for LP.lean (all), LP/Solution.lean, LP/Coarse.lean (`factor`), Flow/Motion.lean (`Q_shift`, `Q_growth`, `Q_add_le`), Flow/Test.lean (`Can`), Sharp/Protocols/Dock.lean (all), Seed.lean (all), PowerTag.lean and Floor.lean (signatures).
- Pinned names: of the 23 Mathlib names of the contracts, the 13 lemmas and constants were opened at the pin (`Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `MeasureTheory.measure_biUnion_finset`, `MeasureTheory.measure_biUnion_finset_le`, `MeasureTheory.measure_mono`, `Real.volume_pi_closedBall`, `Nat.le_ceil`, `Real.add_one_le_exp`, `Ideal.pow_right_mono`, `Chebyshev.tendsto_theta_div_atTop`, `Real.eulerMascheroniConstant`, `csInf_le`, `le_csInf`), each with the statement the README gives; the other ten are basic notions (`Filter.atTop`, `ConvexOn`, `Subalgebra`, `IsGalois` and the like); Tau Ceti `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` is in TauCeti/Topology/LocallyConstant/SeparatesPoints.lean with the statement the README gives, and 1.2(d)(ii) is not a restatement of it (it asks less of the subalgebra).
- Sibling citations checked: 71 rows above, all found and stating what is used.
- Ownership: no roadmap on main or open pull request states the programme, the radix register, refundable mail, swaps or kites (search by object); no `Suggested.lean` declares one of the ten fully qualified names. The package changes only its own folder; `additions.json` is empty and the README holds no gap.
- Policy: no `lemma`, `set_option`, pull-request number, process narrative, machine path or line-number locator in the README or the Lean file; every section has a locator and a `*Needs:*` line.
- Filed text: 14 sections and the scope, analytic-input, status and conventions paragraphs compared (board issue 40995); departures: none. The statements of the filed text's Part IV §§1, 8(c) and Part V §2 are stated here (0.15, the route of 1.4(b), the Ruzsa clause of 3.8(a)) with a sentence saying where they belong, because those parts are not roadmaps that can be cited; statuses T1, T2 and "proved in the collection's Lean development" are as filed; (c′), (c″), (e′), (e″), 1.2(d)(ii) and 3.8(b′) are additions and are true (table above).

Source independence: 13 passages compared with 2 sources (3 of OAI26RHE at 3.6.9–3.6.10; 10 docstrings and comments of OAI26lib in LP.lean, Flow/Motion.lean and Sharp/Protocols/Seed.lean), none shared beyond technical terms of two or three words; largest share OAI26lib, 15 of 18 locator blocks; contents compared with OAI26lib's files: the library has no table of contents, the 14 filed sections group one to ten of its files each, and their order is forced by the `*Needs:*` lines (1.1 → 1.2 → 1.3 → 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 5.14): independent. Sharp/LP/Seed.lean could not be read.

Research link: the calculus is the working layer under the coarse input (OAI26RHE Lemma 3.130, OpenAI 2026) that PressureLawsAndTaggedPacketsPartXII is to prove, serving the collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26RHE 3.6.9–3.6.10.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines are carried by openai/math (LP/Solution.lean, Protocols/Swap.lean, Shift.lean, Seed.lean, opened at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance; the field is mathematics (number theory); no cited author matches the pull request's author.

## Not verifiable

- OAI26lib Sharp/LP/Seed.lean (the width lemma of 4.12(c)): the sources service returns no text for it and the cache has none; the README cites it by path only. The statement and route of the width lemma were checked by computation instead (table above), and the names `Seed.integrate` and `Seed.precise` that Coarse.lean and Iterate.lean take from it are consistent with the README's use.
- The T2 outlines of 1.2(d)(iii), 4.11(b), the sharp clause of 4.12(b) and 5.14(c)–(d) were checked for their arithmetic and for the hypotheses of each cited step, not as complete proofs; the library was read as text and not built.
- What PressureLawsAndTaggedPacketsPartX and PressureLawsAndTaggedPacketsPartXII will use (Downstream consumers): neither has a README yet.

## Questions for the author

- C01: does the family plan intend Part III to prove an instance of WAPI? The supplier says the formal library has none; no text I could open settles it.

## Source issues

- none

## For the human reviewers

- Licence: the ten declarations of `Suggested.lean` agree in names, binder names and statements with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean (`Pair` … `Soft`, `Solution`); the manifest records Apache-2.0 for that repository.
- Not tested: Sharp/LP/Seed.lean of OAI26lib, the source with the largest share of locators, could not be read; wording and locators of the width lemma were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e483e5bc0b6d57fe865fa60957f23583a97e317c", "job": "RT-PressureLawsAndTaggedPacketsPartXI~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
