<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44995#issuecomment-8052120225 -->
Red team round 1 pass b (claude) of c225919

Verdict: needs_changes

**Source independence:** 9 passages compared with 2 sources (OAI26RHE at 7 places, OAI26lib at 2 files), none shared; largest share OAI26lib, 11 of 11 Locators lines (OAI26RHE in 7, Neukirch99 in 1); contents compared with OAI26lib: each section restates a group of the library's files, as the filed text fixes section by section, and the order is forced by the needs lines (1.2–1.6 need 1.1, Layer 2 needs Layer 1, 3.10 needs 3.9, 4.11 needs all); against OAI26RHE the order is not the manuscript's (3.6.3, 3.6.5, 3.6.6, 3.6.8, 3.6.14). Neukirch99 is uncertified and was not read.

**Research link:** The gate step is an input of the packet estimates behind the Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (OpenAI, 2026 preprint, 3.6.3–3.6.14) and its formal library; README Summary and OAI26RHE pp. 244–279. No refereed work uses these notions.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for the OpenAI collection, which carries the digit supply, the layout supply and the gate step (two library files read). Field: number theory. The grid constant of 4.11(c′) is the README's own arithmetic.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The status T1 of 2.7(g) is not borne out: the route does not show that the machine game is live

   An implementer who takes "T1: the route written is complete" at its word is stuck at the first clause of a live game. The route of 2.7(g) (README line 294) says that the compact move and the split move, "with the slopes of (e) at the watches of the cabins, are the two clauses of a live game". But the clauses of a live game (PressureLawsAndTaggedPacketsPartV §2.4(b)) are asked of an integer signal χ on the type Ω of the game, while both moves (PressureLawsAndTaggedPacketsPartV §3.7(b), and 2.7(f) here) take a map f on the alphabet β of the desk. At a state (β, y, r) a seen watch is watch(s, g) with g(a) in the room of sym(a), and it reads χ as tune(χ ∘ g); this is a function of f ∘ sym, which is what 2.7(e) needs, only when χ is constant on each room. The step that makes it so is absent from the route: each room is infinite and Pad(e^g) is finite, so infinitely many seats of each room carry one value of the map D that χ is read from, and the cabins are restricted along the identity to those seats. The split clause also needs the two sizes (the signal read from pr₁ is integer of size 8g ≤ 32g, and the difference of size log(e^g + e^(8g)) ≤ 32g), which the route does not state. Both steps stand in the outline of PressureLawsAndTaggedPacketsPartV §3.7(e), step 1, which that roadmap marks T2 and whose proof its Scope hands to this roadmap; so the supplier's outline is at present more complete than the route that is meant to complete it.

   The smallest repair is to add the two steps to the route of 2.7(g): the restriction of the rooms to seats on which D is constant (so that D = f ∘ symbol and the compact move applies to f), the same restriction along pr₂ for the split move with the sizes 8g and log(e^g + e^(8g)) ≤ 32g, and then the sentence that is there. Alternatively the status line of 2.7 could read "T1; (g) T2, the liveness of the machine game in outline": 2.7(g) is no section of the filed text (board issue 40992 files §7 with (a)–(c) only), so its status is the package's to set.

**Summary.** One finding (P2), two small corrections and three format notes. The statements, constants, Checks, Lean signatures, supplier citations and source locators that I recomputed or opened all hold; the one finding is a status that the route written does not bear out.

## C01 — The entry for PressureLawsAndTaggedPacketsPartXII under "Downstream consumers" says more than that roadmap does

The entry (README line 505) says that PressureLawsAndTaggedPacketsPartXII "is to take the gate step with its constant (4.11) ... and to compare its plans with the layouts of 3.10(f)". At its head that roadmap takes Engines(P, C) as a hypothesis (its 4.15 names this roadmap only as where the gate step is proved), cites no section of this roadmap, lists no contract from it, and stands before it in the merge order; its only words on layouts are that two library files "serve the digit layouts" of this roadmap and that the manuscript's encoding corresponds to them. The Summary of this README already says it correctly ("whose packet estimates take that condition as input"). The entry would read true as: "PressureLawsAndTaggedPacketsPartXII takes Engines(P, C) as a hypothesis of its packet estimates; 4.11 proves it for every setup with the pressure laws."

## C02 — The README's headline list and the Lean file's docstring disagree on whether the grid is a headline

The first headline bullet of the Summary (README line 8) ends "the grid of 81 buckets is a chip system", while the module docstring of `Suggested.lean` (lines 48–51) lists the grid among "targets of the README, not headline theorems". A reader matching the headline list against the Lean file finds one clause with no statement and no entry under "Not statable at the pins". The clause is a computed instance (3.9(a′)), so the docstring's reading is the natural one; the Summary bullet would then end at "So DigitSupply holds", with the grid named as the instance that makes the constants explicit (as the third bullet already does with C = 10⁶·e^(2·10⁶)).

## N01 — The letter U stands for the ultrafilter and for a cell in the same sentences

In 1.1(b) and its route, 1.4 and 1.4(b) ("at U-most indices", "U being proper", "the meet of two U-large sets") U is the ultrafilter of the germ stage, which PressureLawsAndTaggedPacketsPartV §2.5 writes 𝒰; in the same clauses e_(F,U) has U a cell. Writing 𝒰 for the ultrafilter would remove the clash.

## N02 — The third Check of 1.4 uses PressureLawsAndTaggedPacketsPartVI §1.3(d), which the needs line of 1.4 does not list

The Check cites it for the slice of 1 at a point being 0. It is reached through 1.1, so no edge is missing; the line could add it marked as used by the Check only.

## N03 — The Check of 2.7 on the split bound repeats the Check "The fresh desk pays for the split" of PressureLawsAndTaggedPacketsPartV §3.7 with the same numbers

Both give log 5961, log 5967, 0.000503, 0.003648 and 8.6935 at g = 1 and t = 0. The Check here could cite that one and keep only what it adds (the bound proved in the route of 2.7(f)).

## Verified sound

Counts: 9 Lean declarations read (the whole file, 130 lines) and compared with their elaborated types; 11 sections of the README read with every clause (all 593 lines); 14 manuscript locators and 2 library files verified against the text; 22 Checks recomputed; 43 supplier citations checked at the suppliers' heads (table below); 7 Mathlib declarations and 1 Tau Ceti declaration opened at the pins.

**Table of statements (the adversarial pass).**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), (a′) rational ideals | M = ℤ, K = ℚ, I = 2ℤ; M = ℤ/2 | rational(2ℤ) = ℚ ∋ ι(1), 1 ∉ 2ℤ; 𝒬_M = 0, 𝔹_M = (ℤ/2)^(n_K), only saturated ideal 𝔹_M | saturation needed, injectivity not; as stated | none |
| 1.1(c) slots | U positive cell (inside {a < q₁ < b}, a > 0, by PressureLawsAndTaggedPackets §1.1); E = ℝ; r_o ∉ E | e_slab ∘ e_U = e_(slab ∩ U) = e_U; slab of a band in the complement of E meets U in ∅, slice 0 | holds | none |
| 1.1(d)(ii) interpolation | α = {a, b}, line spanned by the indicator of a; E_c at x ∈ f⁻¹(c) and outside | 1 not in the line; E_c = 1 − 0 = 1 inside, 1 − 1 = 0 outside | holds; subalgebra needed | none |
| 1.1(d)(iv) splitting | −b < t < a | high(l, t) fixes slices of tune x, kills those of tune y; a hue is All, so closed under high(l, t) | holds | none |
| 1.2(a)–(b) tags | n = 0; band j inside b with E = [a_j, b_j] ⊂ b | tags(v, 0) = 𝔹; E closed, contains q₁ on the slab | holds | none |
| 1.3(a)–(c) depths | d ≤ 0; d = 0 | bound exp(−p^j d) ≥ 1, gauge = 𝕎; depth(0) = port(𝔹) | holds | none |
| 1.3(d) Paid ⟺ Hit | d < 0; V ⊆ U, c ≤ q₁d on V, E = {r : c ≤ rd} | both sides vacuous for d < 0; s_o ∈ depth(r_o d) ⊆ depth(c) on E | both directions hold | none |
| 1.4(b)–(c), Checks | K = ℚ (π = 2, r = 1); ℚ(i) (π = 1 + i, r = 2); y = 1 | 2 = −i(1 + i)², 4·hear x has level 4; 1 ∈ port_0, lies on the hue, 1 ∉ L_1 = preimage of 2Q | law of (b) needs membership, as stated | none |
| 1.5(c) depth transfer | track T(k, r) = depth(r(λD − h) − k·fee), fee = λ(r_o/L)(aμ_c + ε) | m·fee = λ r_o (m/L)(aμ_c + ε) ≤ λ r_o (rate + ε) as m ≤ L, rate = (m/L)aμ_c | holds | none |
| 1.5(d) window lemma | w = r_s L/r_o; L = 1, t = 1, δ = 0 | |log w − log t| ≤ δ; r_s = w·r_o/L ∈ w·b ⊂ k | holds | none |
| 1.5(e) seed window | ε = 1/10, a = 1, b = (0.9, 1.1), c = (0.8, 1.3); ε = 1 | δ = 10⁻⁴e⁻¹²⁸ ≤ 10⁻³; Fit: 1.1 ≤ 1.53, 1.3 ≤ 1.36, 0.5 ≤ 0.8; w·b ⊆ (0.8775, 1.1275); at ε = 1, b_c > 5a/2 > 2a | holds; ε = 1 vacuous, as the Check says | none |
| 1.5(f) chord to Routed | Supplies(soft, a, g, b, t, band_i) in (d) with k = band_i, c = b, ε = e^(−g) | w·a·μ_(band_i) ≤ a·μ_b + e^(−g) is the soft clause of Supplies | holds | none |
| 1.5(g) resolution | levels | g has level 0; t has level Lkr; recovery at n = kr; hue clause of Pure | holds from PressureLawsAndTaggedPacketsPartVII §3.9(b)–(c) | none |
| 1.6(a) gifts | q = 0; two gifts | equality; Q(t + t′ + q + q′) ≤ Q(t + t′ + q′) ≤ Q(t + t′) | holds | none |
| 2.7(c) | home station of z at (2, v), sym = id | prev frozen ⇒ id frozen ⇒ Quiet(id) ⇒ e_z = 0 | holds | none |
| 2.7(f) split bound | g = 1, t = 0; general g ≥ 1 | log 5961 = 8.692994, log 5967 = 8.694000, cost 0.000503 ≤ 0.003648 ≤ 0.367879; e^(31g) ≥ 16g + 4, e^(6g) ≥ 8 | holds | none |
| 2.7(g) console supply | a signal χ on Ω not constant on rooms | χ ∘ g is not a function of f ∘ sym | route incomplete | R01 |
| 3.9(a′) grid; coarser grid | 0.24 + 0.24i and its negative | √2/4 = 0.353553 < e⁻¹ = 0.367879; coarser: distance 0.678823 > e⁻¹ | grid is a chip system, coarser is not | none |
| 3.9(a″) | isodiametric bound at w = 0 | #𝒞·πe⁻²/4 ≥ π, #𝒞 ≥ 4e² = 29.556 | #𝒞 ≥ 30 | none |
| 3.9(d) | n = 1; h = 1/2 with h·e^b | 1/(1 − e^(−1/h)) ≤ 1 + h ⟺ e^(1/h) ≥ 1 + 1/h; e^b > e^b/2 | holds; variant fails | none |
| 3.9(e)–(f′), `digitizes_focus`, `digitizes_wide`, `digitSupply` | H = 1, N = 324; ℚ(i) wide | Σe^(−κ) ≤ N(H + 2)e^(−N(H+2)) ≤ 1; (H + 1)κ − i = D − 1; charge(1, 324) = 1945; charge(1, 26244) = 157465 | holds; Lean = README = PressureLawsAndTaggedPacketsPartV §4.8(b) clause by clause | none |
| 3.10(a), (a′) units | K = ℚ; general | u = 2^(j+1), w = (j + 1)log 2 − h > W; ratio (|σe|/|e|_v)^n e^(h+q) → 0 | holds | none |
| 3.10(b) mixing | σ above v complex | har_σ, har_σ̄ → 1 gives Re → 1, Im → 0 | holds | none |
| 3.10(c) cells | n = 0, 1; W = 0 | step(0, 0, +) = 1/4, step(0, 1, −) = −1/8; |axis| ≤ e^W(1/2 − 2^(−n−1)); 0 < x < 1/2 | holds | none |
| 3.10(d) parcels | K = ℚ, k = 0, 1 | 1 and 2 classes; bound 2·r_ℚ with r_ℚ ≥ 1 (PressureLawsAndTaggedPackets §2.12) | holds | none |
| 3.10(f) | A = g = 1; the library's proof | 14400 + 960 = 15360 ≤ 250000 = 10⁶/4; C = 1000000·A·A and H from an existence lemma with the seven bounds of the README (OAI26lib Payload/Complete.lean, layouts, high_exists) | as stated, for every admissible H | none |
| 4.11(a) | the library's proof | OAI26lib Test/Transmission.lean, transmission: hypotheses PrismAPI, Local, DigitSupply, Layouts, ConsoleSupply; conclusion for every number field F | as stated | none |
| 4.11(c), (c′) | grid, #𝒞 = 81; #𝒞 ≤ e^(10⁶)/10^53 | (10⁶ + 1)(10⁶ + 2) = 1000003000002; ×324 = 324000972000648; C₀ = 324000973000649 < 10^15; e^(10⁶) ≈ 10^434294; 10⁴⁰C₀ < 10^47 + 0.400002·e^(10⁶) | A = e^(10⁶), C = 10⁶e^(2·10⁶) | none |

**Lean against README.** `charge` (real body), `IsChipSystem` (real body, the condition of 3.9(a)), `Mode`, `Mode.Admissible`, `Mode.active`, `Digitizes` (real bodies; they agree clause by clause with PressureLawsAndTaggedPacketsPartV §4.8(b): admissible coefficients, costs ≥ 0, representation on admissible bounded elements of S, Σe^(−κ) ≤ 1, weighted sum ≤ e^(D+w) at active embeddings), `digitizes_focus`, `digitizes_wide`, `digitSupply`. The elaborated types carry every binder (`Fintype 𝒞`, `NumberField K`, `0 < H`); none lost a section variable, the file having none. No `set_option`, no sorry'd data, no `lemma`, no `True` placeholder. No declaration follows in one tactic from the library. No sibling `Suggested.lean` and no roadmap on main declares `Digitizes`, `IsChipSystem`, `Mode` or `charge`. The three headlines named as not statable lack worlds, radios, setups and layouts, none of which the pinned Tau Ceti has (searched for signal models and ghost sequences at the pin).

**Supplier citations** (each cited section opened at the supplier's current head; PressureLawsAndTaggedPackets and its parts are open pull requests earlier in the merge order, Isoperimetry is on main).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.1, 1.3, 1.4 and 1.5 | yes | yes | positive cells, slab_F(b), W(A), signal, forward |
| 1.1 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.5 and 3.6 | yes | yes | 2.3(e)–(f), 2.5(c), 3.6(a)(ii)–(vii) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §§1.3, 1.4 and 1.5 | yes | yes | 1.3(d) slabs, 1.4(d) separation of slopes, 1.5(e) |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §1.2 | yes | yes | (d)(ii), (d)(iii), the latter T2 there, as said |
| 1.2 | PressureLawsAndTaggedPackets §§1.4, 1.5, 1.9, 2.1 and 2.2 | yes | yes | branch(v, 0), Tag, PowerTag, the tag rule, Probing |
| 1.2 | PressureLawsAndTaggedPacketsPartIII §§2.4, 3.7 and 4.9 | yes | yes | 2.4(e), 4.9(a)–(b) |
| 1.2 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | stations, home stations |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks |
| 1.3 | PressureLawsAndTaggedPackets §§1.4 and 1.5 | yes | yes | Deep_k, Hit |
| 1.3 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (b), (c), (e) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks |
| 1.4 | PressureLawsAndTaggedPackets §1.5 | yes | yes | Quiet |
| 1.4 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | both definitions (at 2, every prime), silence, decoding, padding |
| 1.4 | PressureLawsAndTaggedPacketsPartV §§2.5 and 3.6 | yes | yes | |
| 1.4 | PressureLawsAndTaggedPacketsPartVII §§2.5 and 3.9 | yes | yes | layers (All ports, twice, strict), Decode in membership form |
| 1.5 | PressureLawsAndTaggedPackets §§1.9, 2.9 and 2.10 | yes | yes | Scale, Fit (a/2 ≤ a_b, b_b ≤ 2a, b_b ≤ 1.7a_b), rate, designs |
| 1.5 | PressureLawsAndTaggedPacketsPartIII §4.10 | yes | yes | padding with 2a_b < b_b |
| 1.5 | PressureLawsAndTaggedPacketsPartV §§3.6 and 4.8 | yes | yes | Supplies, layouts, Valid |
| 1.5 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | |
| 1.5 | PressureLawsAndTaggedPacketsPartVII §§2.5, 3.8, 3.9 and 4.12 | yes | yes | Pure, Prefix, 3.9(b)–(d), g_ε |
| 1.5 | PressureLawsAndTaggedPacketsPartIX §4.10 | yes | yes | (a) Supply, (b) Upshot |
| 1.6 | PressureLawsAndTaggedPackets §§1.6, 1.7, 1.8, 1.9, 2.2 and 2.9 | yes | yes | Sound with its digit clause at the band (a, pa), Free |
| 1.6 | PressureLawsAndTaggedPacketsPartV §3.6 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §§1.5, 1.7, 1.9, 2.2, 2.3, 2.4 and 2.9 | yes | yes | Carries, Vanish, Grading (merge), Angular, Upgrade |
| 2.7 | PressureLawsAndTaggedPacketsPartV §§2.3, 2.4, 3.6 and 3.7 | yes | yes | its Scope leaves these proofs to this roadmap |
| 2.7 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) markers |
| 2.8 | PressureLawsAndTaggedPackets §§2.2, 2.3, 2.4, 2.5, 2.9 and 2.10 | yes | yes | SeedGate, Works |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes | yes | |
| 2.8 | PressureLawsAndTaggedPacketsPartV §§2.4, 3.6, 3.7 and 4.8 | yes | yes | one play at 0.9c |
| 2.8 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | Fuel |
| 2.8 | PressureLawsAndTaggedPacketsPartVII §§4.11 and 4.12 | yes | yes | B = 1000(16C + W + 1); Win(0.9·Lε), Cube(Lw + L·D·log(2L/ε)) |
| 2.8 | PressureLawsAndTaggedPacketsPartIX §§3.9, 4.10 and 4.11 | yes | yes | 4.11(d) with 32 ≤ A ≤ g |
| 3.9 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (b) |
| 3.9 | Isoperimetry Layer 2 | yes | yes | the layer's introduction; Tau Ceti declaration opened |
| 3.10 | PressureLawsAndTaggedPackets §§1.10, 2.8, 2.9, 2.10 and 2.12 | yes | yes | Cube, Forecast (in 2.8), Good, r_F ≥ 1 (in 2.12) |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §4.8 | yes | yes | (c) box counts |
| 3.10 | PressureLawsAndTaggedPacketsPartV §4.8 | yes | yes | (c) Layouts |
| 4.11 | PressureLawsAndTaggedPackets §§2.5 and 2.10 | yes | yes | Laws = Probing ∧ Grading ∧ Angular ∧ Sensors; Engines |
| 4.11 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.10 | yes | yes | |
| 4.11 | PressureLawsAndTaggedPacketsPartV §§3.7, 4.8 and 4.9 | yes | yes | Transmission, GateStepAll |
| 4.11 | PressureLawsAndTaggedPacketsPartVI §3.12 | yes | yes | (a) fuel supply |
| 4.11 | PressureLawsAndTaggedPacketsPartVII §4.11 | yes | yes | (b) existence of prefix fuel |
| 4.11 | PressureLawsAndTaggedPacketsPartIX §§2.6 and 3.9 | yes | yes | reserve ≥ 1000; (e) |

The compared-only citations (GlobalFields §§3.3 and 3.5, GeometryOfNumbersAndQuadraticArithmetic §4.4, IrreducibilityCriteriaAndPrimeDivisors §2.1, RankAndOrderOfVanishing §4.1) exist under those ids and hold what the Comparison says of them.

**Pinned declarations.** `IsCompact.finite_cover_balls`, `NumberField.Embeddings.card`, `Real.add_one_le_exp`, `NumberField.Units.dirichletUnitTheorem.exists_unit`, `NumberField.Embeddings.pow_eq_one_of_norm_le_one`, `Ideal.absNorm_span_natCast`, `IsLocalization.mem_map_algebraMap_iff` (Mathlib) and `MeasureTheory.Measure.addHaar_le_addHaar_closedBall_diam_div_two` (Tau Ceti, for a bounded set of a real inner product space, no measurability) exist at the pins with the statements the contracts give.

**Sources.** OAI26RHE: 3.6.3 (p. 244), Lemma 3.122 and "Reduction to bits" (p. 251), 3.6.6 (p. 255), 3.6.8 (p. 257), "Combining tags on a packet" (p. 258), "Multiplying the order at a prime P" (p. 259), "Encoding the initial digits" (pp. 259–260), "A uniform construction at order m" and "Specializing the masks" (p. 260), 3.6.14 and Definition 3.139 (p. 278), Definition 3.140 and "Encoding the archimedean coordinates" (p. 279): each found at its printed page (OAI26RHE lines 12469, 12806, 12826, 13042, 13123, 13206, 13231, 13246, 13281, 13292, 14181, 14213, 14235, 14249). OAI26lib: Test/Transmission.lean (ConsoleSupply, transmission) and Payload/Complete.lean (high_exists, layouts) read; they bear out 4.11(a) and the constants of 3.10(f).

**Dependency check.** Output: `depcheck: 124 roadmaps, 570 edges, 0 problem(s)`. No UPWARD or CYCLE line.

**Section check.** Output: `sections: 0 finding(s) against 0f8c07ea0dbb (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the citations of the roadmaps not on main read at the heads of the open pull requests that add them.

**Policy.** The pull request changes only the package's folder (README.md, Suggested.lean, additions.json with no addition, metadata.toml, sources.toml, one report). No gap, no "must provide", no pull-request number, no machine path, no source line number in the README or the docstrings.

**Ownership against open work.** The 11 siblings of the family were read at their heads. PressureLawsAndTaggedPacketsPartV states the claims that 1.1(d)(i), (ii), (v) and 2.7(d)–(g) prove, and its Scope hands those proofs, with DigitSupply, Layouts and Transmission, to this roadmap; the README says so. No second owner found.

Filed text: 11 sections compared, with the scope, analytic-input, status and notation paragraphs (board issue 40992); departures: none. In §10(f) the filed "H chosen by the library" is stated as "every real H with these bounds"; the library's proof takes H from an existence lemma with exactly these bounds and uses nothing else of it, so this is the filed statement made precise. The filed remark on import closures (§11) is about the library's files, not a statement, and is not carried.

Source independence: 9 passages compared with 2 sources (OAI26RHE at 7 places, OAI26lib at 2 files), none shared; largest share OAI26lib, 11 of 11 Locators lines (OAI26RHE in 7, Neukirch99 in 1); contents compared with OAI26lib: each section restates a group of the library's files, as the filed text fixes section by section, and the order is forced by the needs lines (1.2–1.6 need 1.1, Layer 2 needs Layer 1, 3.10 needs 3.9, 4.11 needs all); against OAI26RHE the order is not the manuscript's (3.6.3, 3.6.5, 3.6.6, 3.6.8, 3.6.14). Neukirch99 is uncertified and was not read.

Research link: The gate step is an input of the packet estimates behind the Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (OpenAI, 2026 preprint, 3.6.3–3.6.14) and its formal library; README Summary and OAI26RHE pp. 244–279. No refereed work uses these notions.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for the OpenAI collection, which carries the digit supply, the layout supply and the gate step (two library files read). Field: number theory. The grid constant of 4.11(c′) is the README's own arithmetic.

## Not verifiable

- Neukirch99, Chapter I, (7.3): paywalled and recorded as uncertified; the route of 3.10(a) rests on the Mathlib declarations, which I opened.
- The library files other than Test/Transmission.lean and Payload/Complete.lean (some 50 files named in the Locators lines) were not opened in this pass; the declaration names in the Locators lines are taken from the package.
- The T2 outline of 3.10(f), steps 1–10, was checked for its arithmetic (step 7) and its use of 3.9(c), 3.10(a)–(e) and PressureLawsAndTaggedPacketsPartIV §4.8(c), not step by step against the seventeen library files.
- No Lean was elaborated in this pass; the types compared are the elaborated types supplied with the file as it stands.

## Source issues

- none

## For the human reviewers

- **Licence.** `Suggested.lean` uses the names `Digitizes`, `charge` and `digitSupply` of openai/math (lean/OAI/NumberTheory/RankCircuits/Sharp/Zoom.lean and Payload/Supply.lean, Apache-2.0); the statements are transcribed from PressureLawsAndTaggedPacketsPartV §4.8(b), and I did not open those two library files.
- **Licence.** The README restates a formal library section by section and keeps ten of its predicate names (README line 22); both sources are machine-written and unrefereed (sources.toml).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c225919b0d80ec232d375da985a1b314e0dc5b5d", "job": "RT-PressureLawsAndTaggedPacketsPartX~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
