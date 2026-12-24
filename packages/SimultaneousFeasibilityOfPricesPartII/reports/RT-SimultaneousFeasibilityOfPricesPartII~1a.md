<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44581#issuecomment-8028310825 -->
Red team round 1 pass a (claude) of 32ca443

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (6 of OAI26TSF at the locators above and in Section 9.3; the docstrings and definitions of 8 library files against 0.6, 0.7, 0.12, 1.2, 2.7, 3.9, 5.15, 5.16), none shared beyond formulas and identifiers; largest share OAI26lib, 36 of 49 locators; contents compared with OAI26lib's folders (Lock, Quote, Route, Execute): independent, since Lock is divided between Layers 1 and 2, 1.2 draws on Lock, ClaimBatch and Execute/File, Layer 0 draws on three files of Quote, and the Needs lines force 1 → 2 → 3 → 5 and 4 → 5.

**Research link:** The inventory theorem is the closed form, in the OpenAI formal library, of Theorem 9.9 (Simultaneous feasibility) of OpenAI, Finiteness of Tate–Shafarevich groups of abelian varieties over number fields (2026 preprint), whose application the library makes once (Gate/Curtain.lean); README Summary and OAI26TSF §9.2, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: all four headlines are in openai/math (Inv/Theorem.lean, Lock.lean, Route/Schedule.lean, Execute/Close.lean, opened). Field: mathematics (inequalities for real tables on finite combinatorial data). No author of a source matches the pull request's author.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two small corrections and four format notes, none blocking. Every statement of Layers 1–5, the general forms 1.3(b), 3.9(c) and 4.11(f), the supplier addition and the Checks were recomputed (table below); Layer 0 was compared with the source library's definitions in 35 files opened at commit 25d68c0; the filed text is carried without departure. No finding (P1 or P2) survived verification.

## C01 — The depth of a fork is used in 0.7(a) and 2.6 but only the depth of a token is defined

In 0.2(b) (line 63) depth is defined for tokens, and "a fork fits when its children do" defines Fits for forks; 0.7(a) (line 168) then says "a fork is good likewise", and 2.6 (lines 563 and 570) uses `precision(depth f)` and `precision(depth f − 1)` for a fork f. A reader has to guess that depth(f) is the depth of the children of f and not, say, the largest depth of its arguments, which differs by one and would shift every precision in 2.6 by a factor M^4. The source library defines it as one more than the largest depth of the arguments, equal to the depth of both children (OAI26lib, EllipticRank/Gems/Token.lean, `Catalog.Fork.depth` and `Catalog.Fork.depth_child`). Add to 0.2(b): "depth(f) = 1 + max_j depth(a_j), the depth of both children of f".

## C02 — The module docstring of `Suggested.lean` lists six headline theorems where the README's Summary lists four

The Summary (lines 7–12) names four headline theorems: the inventory theorem, seals, seal against threat and doubling schedules. The docstring of `Suggested.lean` (lines 13–36) says "each of the six headline theorems below" and adds the reduction to books (0.14(d)) and the threat of an unsolved book (0.17(d)). A reader comparing the two cannot tell which list is the roadmap's. Either name the two Layer 0 results among the headline theorems of the Summary, or call them in the docstring "two further results of Layer 0" rather than headline theorems. Both are true statements either way; nothing else changes.

## N01 — The Needs line of 0.17 cites the supplier addition by its layer, the Dependencies paragraph and the contracts by §1.5

Line 348 reads "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets, …)", while line 422, the Scope and the supplier contracts read "ConvexAnalysisAndDuality §1.5". Once the unit stands in the supplier, the Needs line would read `ConvexAnalysisAndDuality §1.5` like the others.

## N02 — The Locator of 5.16 describes one file and one lemma instead of naming them

Line 863 says "the file of Execute named after the source's checkpoints" and "the one-step lemma of the run". Every other Locator names its file and declarations. The file is Execute/Checkpoint.lean (structure `Seal.Checkpoint`, with `Seal.capital`, `Seal.allowance`, `Seal.haze` in it, opened) and Run.lean holds `Seal.run`; naming them, where the text may carry the word, would let a reader search for them.

## N03 — The docstring of `Suggested.lean` speaks of "a roadmap whose module this file does not import"

Line 15: a roadmap has no module a `Suggested.lean` could import; what is meant is that tests (PressureLawsAndTaggedPackets §1.6) are not in Mathlib or Tau Ceti at the pins. "whose objects neither library has at the pins" would say it.

## N04 — In the supplier, the Checks of Layer 1 form one block after 1.4, and the new unit brings a second block

ConvexAnalysisAndDuality's Layer 1 has a single `**Checks.**` block, after 1.4, covering 1.1–1.4; the unit 1.5 carries its own three Checks after its Needs line. This reads well as it is; it is noted only so that the port expects two blocks in that layer.

## Declarations of `Suggested.lean`

| declaration | kind | context (own binders; no `variable` block in the file) | README | compared |
| --- | --- | --- | --- | --- |
| `spinBackground` | def, real body | `{ι} [Fintype ι] {N : ℕ} (ρ) (m : ℕ) (β : ι → Fin N)` | 3.9(c), back(m, β) | body is `(∑ i, β i • {i}) + m • ρ` (the sum binds tighter than `+`); equals README |
| `smoothedMarginal` | def, real body | `{ι} [Fintype ι] [DecidableEq ι] (c) (ρ) (N k : ℕ) (s)` | 3.9(c), marg(s) | uniform average over `Fin k × (ι → Fin N)`; equals README; for k = 0 or N = 0 with ι nonempty the average is over an empty type and is 0 (junk value, excluded by `hN`, `hk` in both theorems) |
| `abs_smoothedMarginal_sub_sum_le` | theorem, `sorry` | `hN : 0 < N`, `hk : 0 < k`, `hc` (increments ≤ K on bags of at most Z), `hs : #ι·(N−1) + (k−1)·#ρ + #s ≤ Z + 1` | 3.9(c)(i) | same hypotheses and bound; natural subtractions N − 1, k − 1 are exact under `hN`, `hk`; the real `#s − 1` gives bound 0 at #s = 0 and #s = 1, where the left side is 0 |
| `abs_nsmul_sum_smoothedMarginal_sub_le` | theorem, `sorry` | as above with `h0 : c 0 = 0`, `hρ : #ι·(N−1) + k·#ρ ≤ Z` | 3.9(c)(ii) | same hypotheses and bound |

Elaborated types read from the worker's elaboration of the file as it stands: no binder lost (the file has no section variables). No `set_option`, no sorry'd data, `theorem` only, imports are two Mathlib modules, both present at the pin. Neither theorem follows from one library lemma (the proof is the four-step route of 3.9(c), recomputed below), so neither is padding.

Headline theorems (README Summary): the inventory theorem 5.17(e), seals 2.7(e), seal against threat 5.17(d), doubling schedules 4.12(f). None is statable at the pins without the chain 0.1–0.12 (tests of PressureLawsAndTaggedPackets §1.6 are in neither library; a palette alone bundles a grid, a catalog, a clock, a scale, a roll and coupons); the docstring names each with the carriers it lacks. The stated smoothing lemma is a README target (3.9(c)) and is not presented as a stand-in for a headline.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head | yes | ports, reads with real depths, exact maps and probe labels, tests as finite multisets, `ex`; used for `reveals` |
| 0.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can(T, r), S ≤ T, pull-back, shift, determination |
| 0.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, clause (o), at its open head | yes | transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d |
| 0.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | ≤ and pull-backs in the relation Same |
| 0.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | transitivity of ≤ for the equivalence relation |
| 0.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | retiming, shifting, determination at lower depths |
| 0.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | order calculus in (b), (c) |
| 0.17 | ConvexAnalysisAndDuality Layer 1, the section this package adds (§1.5) | the layer is on main with last unit 1.4; no heading, label or bare-sign citation of 1.5 in that README | yes | the unit states exactly the separation 0.17(d)(i) uses, for a finite nonempty index type and a convex set, the empty set included |

Both PressureLaws roadmaps are earlier in the merge order (lines 62 and 538, this roadmap at 587); ConvexAnalysisAndDuality is on main. DiscreteTimeFinance §1.4 (compared, not used) is on main and states the first fundamental theorem through Stiemke's lemma, as the Comparison says.

## The supplier addition (ConvexAnalysisAndDuality §1.5)

Reviewed as part of the package. It belongs to Layer 1 (convex sets and cones), after 1.4, the layer's last unit; the id 1.5 is free and not mentioned in that README. It is general (any finite nonempty index type, any convex set), not shaped by this consumer. It is not stated already: Tau Ceti's `TauCeti.exists_forall_dual_pos_iff` (TauCeti/Geometry/Convex/Cone/Alternative.lean) and the other theorems of that file are alternatives for finitely many vectors or for subspaces, not for a convex set; Mathlib has `geometric_hahn_banach_open` (Mathlib/Analysis/LocallyConvex/Separation.lean), from which the route derives it. The open roadmap ParetoEfficiencyAndScalarization proves the same separation inline inside its 2.3 (weak efficiency and nonnegative weights) and does not state it as a result of its own; no second owner. The route was checked step by step (0 = f 0 ≤ u; g_i ≥ 0 by the point ((u + 1)/g_i)·e_i of the closed orthant; Σ g_i > 0 by the point (−1, …, −1) and nonemptiness of s). It carries no record line and no source line; its statement follows from its Needs. It has no Lean declaration: the supplier's `Suggested.lean` says that README bullets without a bold name are stated in prose only, and the unit is such a bullet.

## Adversarial pass

| statement | instances tried | values computed | result |
| --- | --- | --- | --- |
| Conventions, witness scale | J = l = 2^30, L = 2^960, G = 2^30720, M = 2^1966080 | l^32 = 2^960; L^32 = 2^30720; G^64 = 2^1966080; 1966080 ≤ 2^30 = 1073741824 | a scale |
| 0.5 Check, J = 10^6 | M ≥ J^65536 | 65536·log₂(10^6) ≈ 1306166 > 10^6 | no scale; true |
| 0.5 Check, H = R^J | M = 2, J = 2 | T = 4, F = 16, R = 256, R^2 = 65536 = 2^16 | true |
| 0.6 Check | roll {0, 1, 2}, β(0) = 1 | 2·𝔼 f(β) = 2/3 against f(0) + f(1) = 1 | not fair; true |
| 0.6, 0.7, 0.5, 0.12, 0.11, 0.14, 0.3, 0.21, 0.2, 0.1 definitions | compared clause by clause with Palette.lean, Contract.lean, Scale.lean, Bank.lean, Wallet.lean, Book.lean, Gems/Laws.lean, LEX/Stitch.lean, Gems/Token.lean, Gems/Shape.lean | twelve laws counted (spent, ink, invariant, core, noop, rate, cap, diag, wire_nil, wire_pi, cash, honors); produce asks n + 2 copies, execute vol ≤ H/4; payoffs and payouts of the three trades; Cut's four clauses | agree |
| 0.7 Checks | s = ∅; reset(nil, nil) | zero table: rate_p = 0, blanket iff \|rate(a)\| ≤ 1/M; idle trade honest iff −2L·diff_p(nil, nil) ≤ 1/M | true |
| 0.21 Check | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | a nonconstant map is determined by X only at depth ≤ a and by Y only at depth ≤ b, so generators with nonconstant maps have depth ≤ a + b | ex(a + b + 1, id) not stitched; true |
| 0.9 Check | one slot, alphabet {0, 1} | the only reindexing is the identity; ex(1, sym) does not determine sym at depth 2 | not Same; true |
| 0.10 Check | f(u) = u₁, h = id, a > 0 | a generator depending on u₂ needs depth ≤ 0 on the left and ≤ −a on the right, sum ≤ −a < 0 | no stitch; true |
| 0.11 Checks | shelf(k) = 1, l = l′ = single(k); native k with shelf 0 | needs(l ⊔ l′, k) = 2 > 1; Has quantifies over non-native ports only | true |
| 0.12 Checks | additive cold; kernel rate | (n − 2) + 2 − n = 0; s.rate + proj = wr(x) | true |
| 0.14(c), (d) | depth d + 1, n ≤ M arguments; M tickets | n·(M^2)^d + 2 ≤ (M^2)^(d+1); T·(M^2)^J = T^3; M·M^5 = M^6 ≤ T; M + 1 ≤ M^2 | true |
| 0.15(b) | counts | M^2 + M·M ≤ M^3 | true |
| 0.17(a) | bounds | reset payoff ≤ L·(2M^20 + 2M^21); rebate ≤ l·2M^21; excess ≥ −M^24 − M^3 − 1/M − M^2/G ≥ −M^30 | true |
| 0.17(d)(ii), (iii) | weights (1/3, 2/3), (1/2, 1/2), T = 3; count = M^32 | multiplicities (1, 2) and (2, 2); T ≤ Σ m_t ≤ T + M^2; (T/M)(1 − 1/G^2) ≥ M^(J−1)/2 ≥ M^32; count M^32 gives < M^31 | true |
| 0.17(d)(i) with the addition | empty set of quoted pairs; a point with all excesses negative | empty s: every p works (the unit covers it); a negative point solves the book | hypotheses of §1.5 met |
| 0.18 Check, 0.19 Check | a = −1, one slot; y = one(s, α) | −r − ε ≤ fare ≤ −r + ε; r − ε ≤ diff ≤ r + G(ε + fee) | true |
| 0.20(b) | delta ≥ 0 and second bound | delta ≥ 9(we x + we y); delta − (diff − wr y + we y) = diff − wr x + 10 we x + 9 we y ≥ 9 we x + 9 we y | true |
| 0.20(d) | coefficients | (G² − 2G) we a + (G² − 2G + 10) we b + (G² − 2G − 10)(we k + we i) + (G² − 12G) fee; G = 12 gives 0, G = 11 gives −11 | true, Check true |
| 1.1(c) Check | shelf 5, l = 2 copies, shelf′ = 3 | 5 ≤ 3 + 2; s = 5, t = 5 − d > 3 for d < 2 | no gap of size < 2; true |
| 1.2(b), (e), (g), (h) | N ≥ 0 and N < 0; start wallet with void bill | N/(1 + disc) ≤ spent in both cases; pot = −claim ≤ 0 and ≥ 0; infimum argument closes with pot(y) < inf + 1 ≤ pot(z) + 1 | true |
| 1.3(b) | N = 0; S = ℕ, f(n) = −n, δ = 1 | N = 0 forces C < 0, impossible with \|f(x)\| ≤ C; in the Check N ≤ D, C ≥ ⌊D⌋ ≥ D/2, ε > 2C/N ≥ 1 | true; (a) is the case D = d/4, δ = d/F^3, N = F^2: Nδ = d/F, Nε = F > 2T^20 |
| 1.4(c) | m = n − 2, n − 1 | cold(A^(n−2)) + 2 cold(A) ≤ cold(A^n) + 2/F | true |
| 2.5(a)–(c) | depth J | precision(J) = T^4/F ≤ 1/T^500 (J ≥ 504); value ≤ M·M^5·M^5 = M^11; T^10·M^12 ≤ T^20 | true |
| 2.6(a), (b) | fines; radii | G(2/F + Mπ + dust) ≤ G(M + 3)π ≤ M^4 π; 2T^5·u·F^3 ≤ u·F^5 ≤ d; (n + 1)uT ≤ r/2 | true |
| 2.7(c), (d), (f) and Check | d_n = F^5·(F^5)^(J−n) | d_0 = F^(5+5J) ≤ R^20; d_J = F^5 ≥ T^300; F^5/F^3 = F^2; R^30 + T^200 ≤ R^100; T^150/F ≤ 1/T^400 | true |
| 3.9(c)(i) | shift, step, linearise recomputed; #s = 0, 1; ι empty; K < 0 | shift: bag at β(j) = 0 has size ≤ D − (N − 1), telescoped end ≤ D + 1; step at size n needs D + n ≤ Z; sum Σ_(n<#s) 2nK/N = K#s(#s − 1)/N; K < 0 makes `hc` false at s = 0 | true as typed |
| 3.9(c)(ii) | telescope recomputed | k·marg(ρ) = 𝔼_β[c(noise + kρ) − c(noise)]; both corrections ≤ #ι(N − 1)K under #ι(N − 1) + k#ρ ≤ Z; (i) at s = ρ since D + #ρ = #ι(N − 1) + k#ρ | true as typed |
| 3.9(a), (b) from (c) | K = M^24, N = T^7, Z = T^60 | D ≤ T^34; 4M^24/T^5 ≤ 2/T^3; 4kM^24/T^5 + 2M^27T^7 ≤ k/T^2 with k ≥ T^12 | true |
| 3.9 Check | ι = ρ = {i}, c = K·min(#s, 1) | background empty with probability 1/(Nk); marg({i}) = marg({i, i}) = K/(Nk); raw defect −K against bound 2K/N | true |
| 3.10(c), (d) | joint of ≤ M blocks; hot place | 2/T^3 ≤ 1/M; 2T·T^30 ≤ T^150 | true |
| 4.11(d) | a = l·demand, b = out | Σ_a h − Σ_b h = Σ_(a∸b) credit, h vanishing on b ∸ a; l·debts(h) = Σ_a h − Σ_b h | true |
| 4.11 Check | resets s→t (2m times), t→u (m times) | demand = 2m{s} + m{t}; out = l(2m{t} + m{u}); deficit = 2ml{s}; burden = 2m·credit(s) | true |
| 4.11(f) | n = 0, 2 | reflexivity; (c + a) + a ⇒ (c + b) + a = (c + a) + b ⇒ c + 2b | true |
| 4.12(a)–(e) | q = 1; n = 0 → 1 | l·gain = seed_fast; counters (q, q, 1), (lq, lq, l), (u, u, nl); u = l(2^n − 1) | true |
| 4.12(f) and Check | witness scale | least n with G^8 ≤ 2^n: n = 245760 ≤ J; u = 2^30(2^245760 − 1) ∈ [G^8, G^9]; runs = 245760·2^30 < 2^48 ≤ l^2; mass ≤ G^9·l·T^12 ≤ T^15; credit of seeds ≤ G^3·tank/G^8 | true |
| 5.13(a), (b) | fork; carry | risk − 2proj_z ≤ 4vol/G^60 + 6/T^400; delta(port, port) ≤ 2vol/G^60 + 2/T^400 + 20/T^500; T^50/T^300 ≤ 1/T^200 | true |
| 5.14(a), (c), (d) | constants | 2 + 20 + 1 = 23 for a reset; 2 for a sale; fast ≥ target + bulk/(2G^2) − 2/T^200; 2lk/T^2 ≤ k/T | true |
| 5.15(b), (d) | n = l^2; n′ = n, n + 1 | l^4(l + 1) ≤ l^32 ≤ L; weight(n) − weight(n + 1) = l^2 matches rebate exchange; weight ≤ L ≤ G^2 turns tank/G^44 into tank/G^42 | true |
| 5.16(c), (e) | slow and fast step; counters (u, u, runs) | allowance changes by stride·L·resets + tank/G^40 and by −m·stride·target + tank/G^40; allowance(u, u, runs) = pot(x_0) + mass·proceeds + tank(1/G^4 − 1/(2G^2)) + (u + runs)tank/G^40 | true |
| 5.17(a)–(d) | numerators; final inequality | difference of numerators ≤ L(2diff − wr a − wr t + we a + we t) ≤ L·delta; tank/G^3 ≤ 3 + 2tank/G^64 fails once tank > 6G^3, and tank ≥ T^12 | true |
| 5.17(e) Check | E(m) = ∅ | convexHull(∅) = ∅, so {menu(m)} has no table | true |
| Addition §1.5 Checks | s = {(−1, 0)}; {(−2, 1), (1, −2)}; ι empty | p = (0, 1) gives 0, every p gives −p₁ ≤ 0; p₂ ≥ 2p₁ ≥ 4p₂ forces p = 0; empty ι: no probability vector | true |

No row led to a change.

## Gate outputs

- Direction of supply: `depcheck: 110 roadmaps, 501 edges, 0 problem(s)`. No UPWARD or CYCLE line.
- Needs of the sections: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)` and `sections: 0 finding(s) against 4e55f5ec8392 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- The pull request changes only the package folder (README.md, Suggested.lean, additions.json, the one unit under additions/, metadata.toml, sources.toml and the package's report).

## Verified sound

- Declarations read: 4 of 4. Targets read: 36 sections (19 of Layer 0, 17 of Layers 1–5) and the one supplier unit; every line of the README and of `Suggested.lean` was read.
- Locators verified: 12 of 12 into OAI26TSF (Definition 8.3 on p. 168, Theorem 8.40 on p. 196, Section 9.2 from p. 237, Theorem 9.9 on p. 238, the score bound for several demands on p. 241, Section 9.3 from p. 242, Definitions 9.17, 9.18, 9.23, 9.25, 9.26 on pp. 242, 243, 248, 249, 257, the conclusion of the proof on pp. 259–260; printed page numbers read from the running heads of pp. 237, 238, 241, 242). Into OAI26lib: 35 files opened at commit 25d68c0 (Theorem, Bank, Contract, Scale, Spacing, Palette, Wallet, Book, Bundle, Atom, Gems/Shape, Gems/Token, Gems/Catalog, Gems/Laws, LEX/Stitch, Game/Play, Game/Draft, Price/Risk, Lock/State, Lock/Geometry, Lock/Score, Lock/Ready, Lock/Mint, Lock/Seal, Quote/Smooth, Route/Route, Route/Deficit, Route/Schedule, Execute/Hold, Execute/Checkpoint, Execute/Target, Execute/Close, Execute/Run, Gate/Curtain, Gate/Audience), about 235 declaration names of the Locator lines found in them, none missing.
- Checks tested: 52 read (49 in the README, 3 in the unit), 45 recomputed (table above); none false, vacuous or a restatement.
- Sibling citations checked: 8 Needs citations of 3 roadmaps (table above), plus DiscreteTimeFinance §1.4, on main.
- Library declarations of the supplier contracts found at the pins: `geometric_hahn_banach_open`, `Finset.expect` with `Finset.abs_expect_le`, `Finset.expect_product`, `Finset.expect_sub_distrib`, `Convex.sum_mem`, `Nat.ceil_lt_add_one`, `exists_lt_of_csInf_lt`, `Multiset.count_sub`, `Multiset.card_nsmul`, `le_tsub_add`, `tsub_le_self`, `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`, and Tau Ceti's `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist`.
- Ownership by object: searches of main and of the open roadmap heads for the source files of Layer 0, stitched tests, LocalCore, wallet banks and token catalogs found no other owner; the separation of §1.5 has no other owner (above).
- Policy: no pull-request number, process narrative or machine path in the README, the Lean file or the unit; no `lemma`, no `set_option`; every section has a Locator and a Needs line.
- Filed text: 26 sections compared (the Scope paragraph, the statuses, "Owned elsewhere", Notation, §§1–17, the comparison paragraph after §17, §18, "Why it matters", Known sources, Suggested name) of board issue 41541; departures: none. Statuses are as filed (T1 throughout, T2 for 3.8, every statement proved in the collection's development). The filed citations of Part I §N are carried as §0.N of this roadmap, each section naming its home, since the base part is not a roadmap of the repository; "Part I §16" follows its text to ConvexAnalysisAndDuality §1.5; the object the filed §16 names is called a waypoint, with the source's word given in the Conventions.

Source independence: 14 passages compared with 2 sources (6 of OAI26TSF at the locators above and in Section 9.3; the docstrings and definitions of 8 library files against 0.6, 0.7, 0.12, 1.2, 2.7, 3.9, 5.15, 5.16), none shared beyond formulas and identifiers; largest share OAI26lib, 36 of 49 locators; contents compared with OAI26lib's folders (Lock, Quote, Route, Execute): independent, since Lock is divided between Layers 1 and 2, 1.2 draws on Lock, ClaimBatch and Execute/File, Layer 0 draws on three files of Quote, and the Needs lines force 1 → 2 → 3 → 5 and 4 → 5.
Research link: The inventory theorem is the closed form, in the OpenAI formal library, of Theorem 9.9 (Simultaneous feasibility) of OpenAI, Finiteness of Tate–Shafarevich groups of abelian varieties over number fields (2026 preprint), whose application the library makes once (Gate/Curtain.lean); README Summary and OAI26TSF §9.2, both read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: all four headlines are in openai/math (Inv/Theorem.lean, Lock.lean, Route/Schedule.lean, Execute/Close.lean, opened). Field: mathematics (inequalities for real tables on finite combinatorial data). No author of a source matches the pull request's author.

## Not verifiable

- The remaining files of OAI26lib named in Locator lines (about 66 of 99, among them the files of Inv/API, most of Inv/Price, Quote/Aligned, Masking, Mapped, Pre, Window, Heat and most of Execute) were not opened in this pass; their sections were checked on the mathematics only.
- 3.8 has status T2: its numerical side conditions are the library's and were not recomputed beyond the constants its route displays.
- The library was read as text, not built; that every named declaration has a closed proof term is the filed status and was confirmed only for `Palette.inventory` and the declarations seen in the opened files.
- Whether the unit elaborates once placed in the supplier does not arise (it has no declaration).

## Source issues

- none

## For the human reviewers

- Ownership: Layer 0 (19 sections) states the vocabulary the filed text assigns to the base part SimultaneousFeasibilityOfPrices, which is a board package with no README; when the base part advances, the same objects and the same §1.5 addition would have two texts.
- Licence: the README restates in prose the definitions of about 99 files of openai/math (commit 25d68c0, Apache-2.0, machine-written, unrefereed); `Suggested.lean` shares no declaration name or statement with that library.
- Metadata: `metadata.toml` sets `topic = "math.NT"` and `core = true`, while the Scope section says no statement involves a number field, a height or an L-function.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "32ca4430caa85bafbe2a893e6ff459cb796afb42", "job": "RT-SimultaneousFeasibilityOfPricesPartII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
