<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43905#issuecomment-7996898470 -->
Red team round 2 pass a (claude) of ea7f4c5

Verdict: accepted

**Source independence:** 17 passages compared with 2 sources (14 with OAI26lib: the eight docstrings of `Suggested.lean` and the routes of 4.12 against Sharp/LP.lean, 3.8 against Sharp/Protocols/Swap.lean and Flow/Deck.lean; 3 with OAI26RHE at printed pp. 261 and 264), none shared beyond terms of two or three words ("order scale", "extra charge", "relative bandwidth"); largest share OAI26lib, 15 of 18 locator blocks; contents compared with OAI26lib's files: the library has no table of contents, each section groups one to ten of its files as the filed text lays them out, and the order of the sections is forced by the needs lines (1.1 → 1.2 → 1.3 → 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 5.14): independent. Sharp/LP/Seed.lean could not be read.

**Research link:** the calculus is the working layer under the coarse input (OAI26RHE Lemma 3.130, OpenAI 2026) that PressureLawsAndTaggedPacketsPartXII is to prove, serving the collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26RHE 3.6.9–3.6.10.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines are carried by openai/math (LP/Solution.lean, Protocols/Swap.lean, Shift.lean, Seed.lean, opened at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance; the field is mathematics (number theory); no cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** No finding. Every finding, correction and note of round 1 is repaired at this head, or was disputed with a reason that I checked and that holds; no repair introduced an error. The full pass was run again: every statement, route and Check that can be computed was recomputed (tables below), the supplier was read again at the head of its open pull request, and six files of the formal library were opened. Two small corrections and one format note, none blocking.

Source independence: 17 passages compared with 2 sources (14 with OAI26lib: the eight docstrings of `Suggested.lean` and the routes of 4.12 against Sharp/LP.lean, 3.8 against Sharp/Protocols/Swap.lean and Flow/Deck.lean; 3 with OAI26RHE at printed pp. 261 and 264), none shared beyond terms of two or three words ("order scale", "extra charge", "relative bandwidth"); largest share OAI26lib, 15 of 18 locator blocks; contents compared with OAI26lib's files: the library has no table of contents, each section groups one to ten of its files as the filed text lays them out, and the order of the sections is forced by the needs lines (1.1 → 1.2 → 1.3 → 2.5 → 2.6 → 3.8 → 3.9 → 3.10 → 4.11 → 5.14): independent. Sharp/LP/Seed.lean could not be read.

Research link: the calculus is the working layer under the coarse input (OAI26RHE Lemma 3.130, OpenAI 2026) that PressureLawsAndTaggedPacketsPartXII is to prove, serving the collection's formal assemblies for zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Ш; README Summary and OAI26RHE 3.6.9–3.6.10.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): all four headlines are carried by openai/math (LP/Solution.lean, Protocols/Swap.lean, Shift.lean, Seed.lean, opened at commit 25d68c0), which meets the tests of published mathematics, personal mathematics and importance; the field is mathematics (number theory); no cited author matches the pull request's author.

## Round 1, finding by finding

| round 1 remark | state at this head | witness |
| --- | --- | --- |
| pass a F01 = pass b C01: the Lean docstring states the seed law without the pressure laws | repaired | `Suggested.lean`, third "not statable" item: "under the pressure laws, the world and tag rules, Gaussian coupons, Harvest and Destruction, for `K` Galois and a seed gate with constant `D ≥ 1`"; equals README 5.14(e) under Layer 5's "Assume Laws" and the instances of the library's `Kite.seed` (OAI26lib, Sharp/Protocols/Seed.lean, line 68 of its extraction) |
| pass a C01: which part of the family proves WAPI and the four classes | disputed, and the reason holds | the filed text of PressureLawsAndTaggedPacketsPartIII on the board says it proves "the class WAPI that Part I §4 states" and has the clause "WAPI holds"; the paragraph is the family's plan. The other numbering is in the supplier's own "Downstream consumers", which this package cannot change |
| pass a C02: "the statement P" has no parameter | repaired | "The analytic input": "the statement P(1/2) of RankAndOrderOfVanishing §4.1"; that section defines P(σ) for real σ |
| pass a C03: decks used and not defined | repaired | 3.8(a) now defines a deck ("a context with starts and a map on its symbol set, taken up to reindexing the desks and to adjoining desks the map does not read") and says no statement uses decks; this is the library's `Var` with the two clauses `reindex` and `drop` of `Var.Rel` (OAI26lib, Flow/Deck.lean) |
| pass a C04 = pass b C04: needs lines without §2.5 and §2.12 | repaired | the lines of 3.9 (§§2.5 and 2.9), 3.10, 5.13 and 5.14 (each with §§2.5 and 2.12) and the Dependencies paragraphs of Layers 3 and 5 |
| pass a N01 = pass b C03: ranges of M and C in the one-pair Check | repaired | 4.12, last Check: "holds for M > 0, C ≥ 0 and every c ≥ 0"; recomputed below |
| pass a N02 = pass b N03: the junk-value line on B_A | repaired | Conventions: "B_A(s) of 4.12(a) … form a nonempty set bounded below by 0" |
| pass b C02: "uses the radix register instead" | repaired | "Compared only": "4.11 keeps the register and replaces the quotients by rounded digits"; agrees with OAI26RHE 3.6.9 (OAI26RHE lines 13330–13356) |
| pass b C05: "(c′) holds only for large w" | repaired | 5.13, third Check: "which is why the bound −ε of (c′) holds only for large w" |
| pass b N01: "restating the formal library" | repaired | Summary, second paragraph: "The eleventh of the twelve parts of the PressureLawsAndTaggedPackets family" |
| pass b N02: the range of the Check of 2.6 | repaired | "On an alphabet α with at least two points, Refundable(id, 0, ρ) fails for every ρ > 0"; recomputed below |

## C01 — The route of 1.1(b) does not say why constant maps carry every power tag

Clause 1.1(b) says that the maps with PowerTag(κ, b, m, x, ·) "contain the constants", and the section has status T1, a route complete from the cited sections. The route of (b) (line 108) gives the closure properties as "(a) at every place, frame and band inside b"; (a) has sums, differences, multiples and changes of field, and no constant. The fact is true and is one line from a section the needs line already lists: by the unit law of PressureLawsAndTaggedPackets §1.3, e_(G,U)(1) = 0 on a cell that does not contain 0, so every ghost component of the projection of a constant map to a positive cell is 0, a constant map vanishes, and the first sentence of (b) applies. The zero batch of 5.13(c) rests on this ("tagged as a constant (1.1(b))").

Add to the route of (b): "A constant map vanishes, by the unit law of PressureLawsAndTaggedPackets §1.3 on positive cells."

## C02 — The needs line of 5.14 does not list 1.2, which its statement and its route use

Clause 5.14(c) is stated "for every merge zf of the desks of z and f" (merges are 1.2(b)), and its route takes "the bid's clauses from 1.2(c), 2.6 and the upgrade's loss" (line 533); the needs line (line 537) and the Dependencies paragraph of Layer 5 list 1.1, 1.3, 1.4, 2.6, 3.8, 3.9, 3.10, 4.11, 4.12 and 5.13. The edge exists through 1.3, so no order changes, and the filed text (§14, board issue 40995) has "Needs: §§1–13". Add 1.2 to both places.

## N01 — Two Checks name a section that their needs line does not list: the third Check of 0.15 takes Grading's fresh desk (PressureLawsAndTaggedPackets §2.3), and the second Check of 5.13 the high clause of AtWidth (4.12). Either list them or say "(used by the Check only)".

## Running table: declarations of `Suggested.lean`

One namespace, `TauCetiRoadmap.PressureLawsAndTaggedPacketsPartXI`; no `variable`, `include` or instance context anywhere in the file, so no declaration can lose a binder. The elaborated types of all ten were read and compared with README 4.12 and with the library's Sharp/LP.lean.

| declaration | README | values compared | result |
| --- | --- | --- | --- |
| `Pair` | 4.12(a) | two real fields `x`, `d` | same |
| `Region` | 4.12(a) | `ℝ → ℝ → Set Pair` | same |
| `Exchange k φ h l h' l' t` | 4.12(a) | five conjuncts; at h = l = h′ = l′ = (0, 0), t = 0 it reads 0 ≤ φ and 0 ≤ k | same |
| `AtWidth H J X Θ` | 4.12(a) | `∃ D` outside `∀ u ∈ [0, 1]`; low on `[0, 2]`; exchange on `Set.Ioc u 2` with k = Θ·log(8/(v − u)) (argument ≥ 4 > 0) and φ = v − u | same |
| `Seed` | 4.12(a) | `∀ᶠ w`, then `∃ J` | same |
| `Reach` | 4.12(a) | `∃ᶠ w` | same |
| `Hard` | 4.12(a) | `∀ g ≥ C`, then `∀ᶠ w`; `M⁻¹` is used with M ≥ 1 or M ≥ e^(t/10) only | same |
| `Soft` | 4.12(a) | `∀ g ≥ C`, `∀ W`, `∀ᶠ w`; seven inequalities | same |
| `programme_coarse` | 4.12(b) coarse | D after C and before t; M, R, X, Θ after t; on R = {(0, 0)}: hypotheses and conclusion hold; equals `Solution.coarse` | same |
| `programme_sharp` | 4.12(b) sharp | D depends on C only; `log (3 / p)` with p > 0, `g ^ 6 / M` with M ≥ 1; equals `Solution.sharp` | same |

Headline theorems (Summary): the swap balance 3.8(c), the descent of widths 4.11(b), the scalarised programme 4.12(b), the seed law 5.14(e). The third is stated in both clauses. The other three are named in the module docstring with what each lacks; their carriers (desks, batches, tags, the tiling radius, wings, seed gates) are in neither pinned library, and no roadmap on main or open states them (search for the radix register, refundable mail, `AtWidth` and `programme_coarse`: no match). Padding: none; the eight definitions are exactly those the two theorems mention. No `example`, `#check`, `set_option`, `lemma` or `sorry` in a definition.

## Adversarial pass: values computed

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.15(a) | route with the supplier's reveal law | Q(v, s + x, t shifted by x) ≤ Q(v, (M + x), 0) + Σ(M − s_i)e_i = Σ(M − s_i)e_i, independent of x | holds | none |
| 0.15(b) | one desk, e > 0: (s, d) = (0, 2) and (−1, 0) | 2e ≤ 2e; at s = −1: left Q(v, −1, reveals(0)) = e, right 0 | holds for s ≥ 0, fails at s = −1 as the Check says | none |
| 0.15(d) | fresh desk on A twice, f = g = u = id; convexity step | 2 log #A on both sides; without u: 2 log #A ≤ log #A false; κ ≤ (1 − λ)φ(0) + λκ gives κ ≤ φ(0) | holds | none |
| 1.1(b) constants | a constant map on a slab | e_(G,p^jU)(c·1) = 0 by the unit law | holds; route silent (C01) | C01 |
| 1.1(b) order 1 | PowerTag(κ, b, 1) against Tag_x(b, κ∘f) | both say e_(G,U)(val(ι_v∘κ∘f)) = 0 | same | none |
| 1.1(c) | b = (1, 2): (1, 1.5), (1.45, 2), j = (1.4, 1.6); (1, 1.4), (1.5, 2), j = (1.35, 1.55) | cut at z ∈ (1.45, 1.5) gives (1.4, z) inside l, (z, 1.6) inside r; second pair: j inside neither | holds | none |
| 1.1(d) | b = (1, 2), t = 1.45, y = 10; y < 0 | interval ((2/3)b, (a + b)/2) = (1.333, 1.5); 0.4055 + 0.3216 = 0.7271; 1.5, 1.379; ℓ_c ≥ (b − a)/(4a) = 0.25; 5.230 ≤ 5.5; for y < 0, μ_l + μ_r ≥ μ_b gives the bound | holds | none |
| 1.2(c) | Dom(y, π; x, id) with the trivial spectator | H_y(f∘π) ≤ H_x(f) | holds | none |
| 1.2(d)(ii) | ℤ-subring generated by (1, 1), (0, 2); three points, M = {f(1) = f(2)} | members (a, a + 2b): (0, 1) absent; (1, 1, 0) ∈ M, (1, 0, 0) ∉ M | holds; needs a field | none |
| 1.3(d), (e) | 3 lanes, e^desk = 6, ht = 3; reveal batch with lanes B × N | e = 2, h = 1; e_y = #B·H/(#B·#N); r + ε ≥ (mμ_b/n_K)H | holds | none |
| 1.4(b) | ℚ, w = log 100; lower count | 101 points, log 1.01 = 0.00995 ≤ 4r/100 with 1 ≤ r_ℚ ≤ 3/2; log(1 − u) ≥ −2u at u = 2r/e^w ≤ 1/2; covolume 2^(r₂)·2^(−r₂)·abs(d)^(1/2) | holds | none |
| 2.5 Check | t = 0 in both bounds | cold(exact(d, f)) ≤ d·H and ≥ d·H | equality | none |
| 2.6 Check (repaired) | fresh desk on two points, injective π, ρ > 0; one-point α | e_k = 0, income = log 2, ht_k + ρ log 2 ≤ 0 impossible; on one point k = y, income 0 | true exactly for #α ≥ 2 | none |
| 2.6(a) assembly | J empty | A has one point, income 0, ht_x ≤ liquid_x(ticket) by ticket monotonicity | holds | none |
| 2.7(c) | b = (1, 2), #t = 1, ε = 1 | δ = 1/2, c = (1, 3.297), ℓ_c = 1.193; loss #N(log 2 + 1/2) ≤ #N(log 2 + 1) | holds | none |
| 3.8(a) Ruzsa | route | (Y + X, X + Z) ↦ (Y + X, Z − Y) bijective; right side combine(x, X, y, Y) + combine(y, −Y, z, Z) | holds | none |
| 3.8(a) decks (repaired) | sum of mk(x, 0, X) and mk(y, 0, Y) | deck of the product context with map X(a) + Y(b) = join(X, Y), entropy combine | consistent with the definition | none |
| 3.8(c) | three telescoping bounds; Y constant | r + ρ·income + Σr(S_i) + ht_tape ≤ ht_x + liquid_y(ticket), ht_tape ≥ 0; e_x + income + Σe(S_i) = e_x + e_y; equals the library's `total` and `expense` | holds | none |
| 3.9 | I empty, E = Δ = 0; both alternatives of the free clause | losses in [0, 0]; (D − q)Δ ≤ D·mailLoss + Σ(D − p_i)loss_i | holds | none |
| 3.10(a) | b = (1, 3/2), a = 1, m = 3, L = 4 | Fit: 0.5 ≤ 1, 1.5 ≤ 2, 1.5 ≤ 1.7; p = 1/3, q = 1/4, a·m·μ_(L·b) = 3/12; 0.4055 ≤ 0.6667 ≤ 1.622; cost = a·excess/L by expansion | holds | none |
| 3.10(c) clip | route | fuel(v′) + (V′ − v′)/L = fuel(V′); eu·#N·n_K = 1/L | holds | none |
| 3.10(d) stain | kernel of the reveal of join | (join, X′(b)) determines (a, b) for X injective, so H_k(X′∘pr₂) = e_k = e_x + e_x′ − combine | holds | none |
| 4.11(a) | ℚ, n = 10, k = 2, f = (3, 7), e^w = 14 | roll (0, 3, 37); mirrors 0.37, 3.7; digits 0, −1; 14/18 = 0.778 ≥ 0.7; fixed point of E ↦ (E + e^w/2)/n | holds | none |
| 4.11(b) | w = 10, v = 5, r = 2; entropy loss | 152.52, n = 154, log n = 5.037 ≤ 5.067; 147.96 ≤ 148.41; loss n_K(log n + (w + 1)/k) with (w + 1)/k < e^(v−w) | holds | none |
| 4.12(c) exchange inequality | coefficients | t: zs − s + (1 − z)s = 0; constants (3 − z)s + zs on the right, (3 − z)s on the left; k: (3 − z)sk ≤ 3sk; w(2s) − w(s) = 3Θs·log(8/(zs)) + 3Θs(4 − 2 log 2) | holds | none |
| 4.12(c) width lemma | z = 1/2, X = Θ = 1; general z ≤ 1/2 | u_j < z²(1 + z) ≤ 1; slack(s₀) ≤ q·s₀(D + 1) < qz; margin − (1 + z)(X + 2zΘ) − z = zX(98 − 100z) + zΘ(68 − 72z) − z ≥ zX(98 − 100z) + zΘ(65 − 70z); Y = 101, Y/z² = 404, 24 + 15 = 39 | holds | none |
| 4.12(b) coarse | general C, large t | 101Ct, 404Ct; steps add (406C⁶ + 2C)t, at most 1.47Ct ≤ 5Ct, 3C + 11Ct ≤ 14Ct; total (122C + 406C⁶)t; at C = 1: 528 | holds | none |
| 4.12(b) sharp | arithmetic of the outline | 2e^(−(y+1)) + e^(−4y) ≤ 2e^(−y); −e^(−y) ≤ −2e^(−(y+1)); 6p ≤ 16p·log(3/p); 10CGp = 20CA·p·log(3/p) | sound as an outline | none |
| 4.12 Checks | A = {(0, 3), (2, −1)}; z = s = 1/2, Θ = 1; R = {(0, 0)} with (C, M, c) = (1, 1, 0), (−1, 1, 0) | min(4s, 2); 20.318 − 11.199 = 9.119 ≥ 5.449; 6.119 ≤ 15; cost clause e^(−1) + 1 ≥ 0 and −(e^(−1) + 1) < 0 | correct in the stated ranges | none |
| 5.13(a) | Gaussian with one band, one message, zero centres | e per lane ≥ vol − 5n_K e^(−g) − ℓ_b; h ≤ feeG + 100e^(−g)/a_b; feeG − μ(vol − ℓ)/n = target; 200 + 10 = 210; g + 1 − (1 + log 2π)/2 + 5e^(−g) ≤ g + 2 | holds | none |
| 5.13(b) | every band; refBand over ℚ and ℚ(i) | the edge bound is log z ≤ z − 1 at z = b/a for every band; 0.3183 ≤ 0.3498; 0.0509 ≤ 1.4648; 0.0988 ≤ 1.5803 | holds | none |
| 5.13(c), (c′) | T = 0, T < 0; the zero batch | deficit ≥ −Te^(−w)/L from the cube clause of Caps; cost 0, deficit fuel(w) ≤ w/L; agrees with the library's `Wing.floor`, `Wing.zero` | holds | none |
| 5.14(a) | b = (1, 3/2), τ = 1/30000; fit of wing(u) | 9.63·10⁻⁵ ≤ 5.33·10⁻⁴; 1.5002a ≤ 1.7·0.9998a; fold: 8τ(w + 1) ≤ 16τ(w + 1), 3τ ≤ 4τ | holds | none |
| 5.14(c) | the bid's clauses at the stated data; income | eu·e^desk_f = e_low(f); hu·ht_z = cost_low(z) + p_s·e_low(z); eu·H_y(Y) ≥ e_low(z) − 1 − ε − 2 ≥ e_low(z) − 4; hypotheses and conclusions match SeedGate(D) of the supplier clause by clause | holds | none |
| 5.14(d) | the four clauses of Exchange | cost: 9εΔ + 12ε ≤ 12ε(1 + Δ) ≤ φ(1 + Δ); d_h′ ≤ d_h − Δ + delay + 5; d_h′ ≤ d_l + delay + R_K + 10; d_l′ ≤ d_l + Δ + ε | holds with λ ≥ delay + R_K + 20 | none |
| 5.14(e) | budget and seed pair | D(a + b) + R + 20 ≤ (2D + R + 20)ab for a, b ≥ 1 (library's `budget`); 4.0064·p·log(3/p) + 210(p/3)^10 ≤ 10p·log(3/p); 10·log 9 = 21.97 ≥ 10; 7.324; 23·11.408 = 262.4 ≥ 26.4 | holds | none |

## Supplier citations

PressureLawsAndTaggedPackets was read at the head of its open pull request; it is earlier in the merge order.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.15 | PressureLawsAndTaggedPackets §1.6 | yes | yes | tests, exact reads, the order ≤, determination |
| 0.15 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators |
| 0.15 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reveal law, convexity, product law, monotonicity, ent ≤ rangeLog, nonnegativity |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells, positive cells; slabs are positive cells |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes | cut law, unit law, products law, the point model |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | branch(v, j), signal, ghost_j commutes with the lifted projections |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | worlds, forward worlds, Tag_w, Carries, Quiet |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks, liquid, H, e, ht, Vanish, Tag_x, PowerTag (bands inside b, lower orders) |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule: K Galois, horizontally bounded cells (slabs are) |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells, positive cells; slabs are positive cells |
| 1.2 | PressureLawsAndTaggedPackets §1.3 | yes | yes | cut law, unit law, products law, the point model |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes | yes | branch(v, j), signal, ghost_j commutes with the lifted projections |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes | yes | worlds, forward worlds, Tag_w, Carries, Quiet |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reveal law, convexity, product law, monotonicity, ent ≤ rangeLog, nonnegativity |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks, liquid, H, e, ht, Vanish, Tag_x, PowerTag (bands inside b, lower orders) |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes | yes | desks' worlds are forward; Quiet(id) gives e = 0 |
| 1.2 | PressureLawsAndTaggedPackets §2.3 | yes | yes | flow laws, fresh desk, ticket monotonicity, merge, image, kernel and block clauses |
| 1.2 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.2 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes | yes | setups, desks, liquid, H, e, ht, Vanish, Tag_x, PowerTag (bands inside b, lower orders) |
| 1.3 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, Tagged, Cube, excess |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule: K Galois, horizontally bounded cells (slabs are) |
| 1.3 | PressureLawsAndTaggedPackets §2.3 | yes | yes | flow laws, fresh desk, ticket monotonicity, merge, image, kernel and block clauses |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes | yes | the clause for a Galois field mapped into the field of the setup |
| 1.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reveal law, convexity, product law, monotonicity, ent ≤ rangeLog, nonnegativity |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, Tagged, Cube, excess |
| 1.4 | PressureLawsAndTaggedPackets §2.3 | yes | yes | flow laws, fresh desk, ticket monotonicity, merge, image, kernel and block clauses |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 1.4 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 1.4 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1 with a fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes | yes | tests, exact reads, the order ≤, determination |
| 2.5 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reveal law, convexity, product law, monotonicity, ent ≤ rangeLog, nonnegativity |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes | yes | flow laws, fresh desk, ticket monotonicity, merge, image, kernel and block clauses |
| 2.5 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes | yes | flow laws, fresh desk, ticket monotonicity, merge, image, kernel and block clauses |
| 2.6 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 2.6 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule: K Galois, horizontally bounded cells (slabs are) |
| 2.7 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.8 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Q_c, ent_c, reveals(s), Dom with spectators |
| 3.8 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reveal law, convexity, product law, monotonicity, ent ≤ rangeLog, nonnegativity |
| 3.8 | PressureLawsAndTaggedPackets §2.3 | yes | yes | flow laws, fresh desk, ticket monotonicity, merge, image, kernel and block clauses |
| 3.8 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.8 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 3.9 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, Tagged, Cube, excess |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule: K Galois, horizontally bounded cells (slabs are) |
| 3.10 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 3.10 | PressureLawsAndTaggedPackets §2.6 | yes | yes | the clause for a Galois field mapped into the field of the setup |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 3.10 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1 with a fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 4.11 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, Tagged, Cube, excess |
| 4.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule: K Galois, horizontally bounded cells (slabs are) |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 4.11 | PressureLawsAndTaggedPackets §2.6 | yes | yes | the clause for a Galois field mapped into the field of the setup |
| 4.11 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1 with a fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 5.13 | PressureLawsAndTaggedPackets §1.11 | yes | yes | edge, target_K; the three numerical values agree |
| 5.13 | PressureLawsAndTaggedPackets §2.3 | yes | yes | flow laws, fresh desk, ticket monotonicity, merge, image, kernel and block clauses |
| 5.13 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.13 | PressureLawsAndTaggedPackets §2.6 | yes | yes | the clause for a Galois field mapped into the field of the setup |
| 5.13 | PressureLawsAndTaggedPackets §2.7 | yes | yes | Rebates, as a hypothesis |
| 5.13 | PressureLawsAndTaggedPackets §2.8 | yes | yes | Gaussian, vol_K, feeG_b, span, alphabets, the ticket bound |
| 5.13 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Caps (cube clause, bands of ratio ≤ 2), first clause of Destruction |
| 5.13 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1 with a fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 5.13 | PressureLawsAndTaggedPackets §2.13 | yes | yes | Caps(κ, m, T) for every m from Laws and Rebates, K Galois |
| 5.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule: K Galois, horizontally bounded cells (slabs are) |
| 5.14 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause with loss ≤ ℓ_b; Laws = Probing ∧ Grading ∧ Angular ∧ Sensors |
| 5.14 | PressureLawsAndTaggedPackets §2.6 | yes | yes | the clause for a Galois field mapped into the field of the setup |
| 5.14 | PressureLawsAndTaggedPackets §2.7 | yes | yes | Rebates, as a hypothesis |
| 5.14 | PressureLawsAndTaggedPackets §2.8 | yes | yes | Gaussian, vol_K, feeG_b, span, alphabets, the ticket bound |
| 5.14 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate(D) |
| 5.14 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Caps (cube clause, bands of ratio ≤ 2), first clause of Destruction |
| 5.14 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1 with a fundamental domain of volume abs(d_F)^(1/2) in the sup-ball |
| 5.14 | PressureLawsAndTaggedPackets §2.13 | yes | yes | Caps(κ, m, T) for every m from Laws and Rebates, K Galois |

Outside the needs lines: PressureLawsAndTaggedPackets §§1.2, 2.10 and 5.8 exist and say what the Conventions and the Scope paragraph take from them (§5.8: Destruction from WAPI, Laws, Harvest and Rebates); RankAndOrderOfVanishing §4.1 defines P(σ). The family's other parts are named as consumers or as the planned owners of instances, and each has a filed text on the board.

Dependency check:

    depcheck: 96 roadmaps, 413 edges, 0 problem(s)

Section check:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)
    sections: 0 finding(s) against a34e7f608f2d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

## Verified sound

- Declarations read: 10 of 10 in `Suggested.lean` (134 lines, every line), each against README 4.12(a)–(b), its elaborated type and the library's Sharp/LP.lean (`Pair` to `Soft`, `Solution`).
- Targets read: 15 sections (0.15, 1.1–1.4, 2.5–2.7, 3.8–3.10, 4.11, 4.12, 5.13, 5.14) with every clause, route and Check, and the Summary, Conventions, consumers, scope and contracts (623 lines, every line).
- Checks tested: 30 of 30 recomputed; none false, none vacuous, none a restatement.
- Locators verified: OAI26RHE, 3 of 3 (Definition 3.127 on printed p. 261, OAI26RHE line 13360; Lemma 3.130 on printed p. 264, OAI26RHE line 13464; the descent of 3.6.9 on p. 261; printed numbers read from the running heads). OAI26lib at commit 25d68c0: Sharp/Protocols/Seed.lean (all), Sharp/Protocols/Swap.lean (all: `Rig`, `Rig.test`, `Rig.Standby`, `Swap`, `make`, `standby`, `stopped`, `mail_cap`, `total`, `expense`, `paid`, `warm`), Sharp/Protocols/Floor.lean (all), Flow/Deck.lean (`Var`, `Var.Rel`, `Deck`, `Deck.mk`), Sharp/LP.lean (all), Sharp/Protocols/Shift.lean (`H_determine`, `descend` and their instance context).
- Pinned names: `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` is in TauCeti/Topology/LocallyConstant/SeparatesPoints.lean with the statement the README gives; of the Mathlib names of the contracts, `Real.one_sub_inv_le_log_of_pos`, `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `Real.volume_pi_closedBall`, `MeasureTheory.measure_biUnion_finset_le`, `Ideal.pow_right_mono` and `Chebyshev.tendsto_theta_div_atTop` were found at the pin.
- Sibling citations checked: 78 rows above, all found and stating what is used; 4 further sections named outside needs lines.
- Ownership: no roadmap on main or open pull request states the programme, the radix register, refundable mail, swaps or kites; ParetoEfficiencyAndScalarization (open) is compared only. The package changes only its own folder; it makes no supplier addition and holds no gap.
- Policy: no `lemma`, `set_option`, pull-request number, process narrative, machine path or line-number locator in the README or the Lean file; every section has a locator and a needs line.
- Filed text: 14 sections compared, with the scope, analytic-input, status, ownership and notation paragraphs (board issue 40995); departures: none. Every clause, constant and status is as filed (T1 and T2; §12(b) "proved in the collection's Lean development", borne out by the library's `Solution`). The edge bound of §13(b), filed for bands of ratio at most 2, is stated for every band with the filed case beside it, and is true (it is log z ≤ z − 1). The filed remark that the route of Part V §6(a) takes the separation lemma is the consumer line for PressureLawsAndTaggedPacketsPartX, where the board placed that statement. The statement P is corrected to P(1/2), as round 1 found.

## Not verifiable

- OAI26lib Sharp/LP/Seed.lean (the width lemma of 4.12(c)): the sources service returns an unrecognised file. The statement and its route were verified by computation (table above), and the route differs from the sketch in Sharp/LP.lean (z = 1/n and a telescoping slack, against η = 2^(−n) and an average).
- The outlined routes of 1.2(d)(iii) and 4.11(b) and of 5.14(c)–(d) were checked for their arithmetic and for the hypotheses of every cited step, not line by line against the library (Cashbox, Seeder, SeedRig, SeedExchange and Vanish were not read through); the library was read as text and not built.
- What PressureLawsAndTaggedPacketsPartX and PressureLawsAndTaggedPacketsPartXII will use: both are filed texts on the board without a README.

## Source issues

- none

## For the human reviewers

- Licence: the ten declarations of `Suggested.lean` agree in names, binder names and statements with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean (`Exchange` and `AtWidth` are structures there); the manifest records Apache-2.0 for that repository.
- Not tested: Sharp/LP/Seed.lean of OAI26lib, the source with the largest share of locators, could not be read; the wording and the route of the width lemma were not compared with it.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ea7f4c5b8440c08d5ea88e74ab734ba19df5509f", "job": "RT-PressureLawsAndTaggedPacketsPartXI~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
