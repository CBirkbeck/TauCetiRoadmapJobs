<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44581#issuecomment-8030460973 -->
Red team round 2 pass a (claude) of 735b4f7

Verdict: needs_changes

**Source independence:** 15 passages compared with 2 sources (6 of OAI26TSF: Theorem 9.9, Definitions 8.3 and 9.23, Theorem 8.40, and three places of Section 9.3; 9 docstrings of OAI26lib in Scale, Palette, Contract, Bank, Wallet, Book, Game/Play, LEX/Stitch and Quote/Smooth against 0.5, 0.6, 0.7, 0.12, 0.11, 0.14, 0.17, 0.21 and 3.9), none shared beyond three consecutive words and formulas; largest share OAI26lib, 36 of 56 locators; contents compared with OAI26lib's folders (Lock, Quote, Route, Execute): independent, since Lock is divided between Layers 1 and 2, 1.2 draws on three files of two folders, Layer 0 gathers Gems, LEX, the base files of Inv and three folders more, and the Needs lines force 1 → 2 → 3 → 5 and 4 → 5.

**Research link:** The inventory theorem (5.17(e)) is the closed Lean form, in the formal library of OpenAI (2026), of Theorem 9.9 "Simultaneous feasibility" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, which that collection applies once (Gate/Curtain.lean); README Summary and OAI26TSF Sections 9.2–9.3, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for openai/math, which carries all four headlines (Inv/Theorem.lean, Lock.lean, Route/Schedule.lean, Execute/Close.lean; unrefereed, verified in its repository). Field: mathematics (inequalities for real tables on finite combinatorial data). No source author matches the pull request's author.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The route of 3.8(a) says that the witnesses' errors `1/T^300 + vol/G^60` lie below 1/M, which fails for every fork whose bundle shape has volume at least 1

   An implementer who follows the sentence for the first two clauses of Cut, whose tolerance is 1/M with no volume term (0.7(d)), has to prove `1/T^300 + vol/G^60 ≤ 1/M` and cannot: M ≥ G^64 gives `1/M ≤ 1/G^64 < 1/G^60`, so the inequality already fails at vol = 1, and a known fork may have vol up to M, where `vol/G^60 = M/G^60 ≥ G^4`. The sentence is in the route of 3.8, line 634: "Cut comes from the witnesses of the known forks at x (§2.5), whose errors `1/T^300 + vol/G^60` lie below 1/M and below the slack." What is true, and what the library does (OAI26lib, Quote/Aligned.lean, the proof of Cut for an aligned table: its first two goals use the rate clauses of the two witnesses and the errors of the stamps only, its last two use the kernel and image clauses and the volume): the rate clause of a witness (2.5) carries no volume term, so the two rate clauses of Cut hold with error at most `1/T^300 ≤ 1/M`; the absorption clauses of a witness carry `vol/G^60 + 1/T^400`, so the two absorption clauses of Cut hold with error at most `1/T^300 + vol/G^60 ≤ 1/M + vol/G = slack(vol)`. The statement 3.8(a) is unaffected. Smallest repair, tested at vol = M: "Cut comes from the witnesses of the known forks at x (§2.5): its two rate clauses hold with error at most `1/T^300 ≤ 1/M`, the witnesses' rate clauses carrying no volume term, and its two absorption clauses with error at most `1/T^300 + vol/G^60`, below slack(vol) = `1/M + vol/G`." The filed route of §8 (board issue 41541) has the same parenthesis; the row for it then reads `corrected: S01`.

**Summary.** One finding (P2), one small correction and one format note. The finding is a single sentence of the route of 3.8(a) that asserts an inequality which fails for every fork of volume at least 1; the statement 3.8(a) itself is true and the repair is one sentence. Every remark of round 1 is settled at this head and no repair introduced an error. All 36 sections, the supplier unit and the four Lean declarations were read whole and recomputed (tables below); the filed text is carried without departure; both gates are clean.

Source independence: 15 passages compared with 2 sources (6 of OAI26TSF: Theorem 9.9, Definitions 8.3 and 9.23, Theorem 8.40, and three places of Section 9.3; 9 docstrings of OAI26lib in Scale, Palette, Contract, Bank, Wallet, Book, Game/Play, LEX/Stitch and Quote/Smooth against 0.5, 0.6, 0.7, 0.12, 0.11, 0.14, 0.17, 0.21 and 3.9), none shared beyond three consecutive words and formulas; largest share OAI26lib, 36 of 56 locators; contents compared with OAI26lib's folders (Lock, Quote, Route, Execute): independent, since Lock is divided between Layers 1 and 2, 1.2 draws on three files of two folders, Layer 0 gathers Gems, LEX, the base files of Inv and three folders more, and the Needs lines force 1 → 2 → 3 → 5 and 4 → 5.
Research link: The inventory theorem (5.17(e)) is the closed Lean form, in the formal library of OpenAI (2026), of Theorem 9.9 "Simultaneous feasibility" of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, which that collection applies once (Gate/Curtain.lean); README Summary and OAI26TSF Sections 9.2–9.3, both read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for openai/math, which carries all four headlines (Inv/Theorem.lean, Lock.lean, Route/Schedule.lean, Execute/Close.lean; unrefereed, verified in its repository). Field: mathematics (inequalities for real tables on finite combinatorial data). No source author matches the pull request's author.

## Round 1, remark by remark

Round 1 had no finding. Its small corrections and format notes at this head:

- **Pass a C01 (the depth of a fork is used but not defined): repaired.** 0.2(b), line 63, now reads "The *depth of a fork* is `depth(f) = 1 + max_j depth(a_j)`, the depth of both its children, one more than the largest depth of its arguments." It agrees with the library (OAI26lib, Gems/Token.lean, the fork's depth is the supremum over the arguments plus one, and the depth of a child equals it by definition) and with every use: 0.7(a), precision(depth f) and precision(depth f − 1) in 2.6, "a fork has depth at least 1" in the route of 2.7(a). The sentence added to the Check of 0.2 is true: precision(2)/precision(1) = M^4.
- **Pass a C02 and pass b C03 (four headlines in the Summary, six in the docstring): repaired.** The module docstring, lines 13–18, now says "The four headline theorems of the README's Summary, and the two further results of Layer 0 on which they rest", and lists 0.14(d) and 0.17(d) under "The two further results of Layer 0". The Summary's guide (line 16) now names the smoothing lemma, in words that agree with 3.9(c)(i) and (ii).
- **Pass a N01 and pass b C02 (the Needs line of 0.17 cites the unit by its layer): partly repaired, and settled.** Line 348 now reads "ConvexAnalysisAndDuality Layer 1 (its section on alternatives for convex sets)"; the remark about who adds the section is gone, the layer form stays. The reason given holds: ConvexAnalysisAndDuality on main ends its Layer 1 at 1.4 (I opened it), so a signed `§1.5` on a Needs line resolves to nothing until the unit is applied. Route, Dependencies, Scope and contracts cite §1.5.
- **Pass a N02 and pass b N02 (the Locator of 5.16 describes a file instead of naming it): not repaired, settled as disputed.** Line 863 is unchanged; the Conventions (line 29) give the source's word for the waypoints. Not raised again.
- **Pass a N03 (docstring wording): repaired.** Lines 15–16: "whose objects neither Mathlib nor Tau Ceti has at the pins".
- **Pass a N04 (two Checks blocks in the supplier's Layer 1): no edit asked.** Still so; the unit's block now has five Checks.
- **Pass b C01 (the unit stated one of the two planned statements): repaired.** The unit now has the strict form for a compact convex set, with its route and two Checks. I recomputed it (table below): the statement, its route and the five Checks are true.
- **Pass b N01 (0.3 uses retiming of PressureLawsAndTaggedPackets §1.6 without citing it): repaired.** The Needs lines of 0.3, 0.4 and 0.7 cite §1.6, and the Dependencies paragraph of Layer 0 and the contract's "Used in" list follow.

## C01 — The Conventions list four added clauses and call them general forms, but six clauses are added and only three are general forms

A reader of another part of the family who meets "§2(i)" or "§5(d)" cannot tell from the Numbering paragraph (line 20) whether the clause is one the family's numbering has. It says "a clause added for a general form takes the next free letter: 1.2(i), 1.3(b), 3.9(c) and 4.11(f)". Set beside the filed text of board issue 41541: §2 has clauses (a)–(h) and §5 has (a)–(c), so 1.2(i), 2.5(d) and 2.5(e) are added here as well; and 1.2(i) (the order properties of forward balls) is no general form. Would read: "clauses added here take the next free letters: 1.2(i), 1.3(b), 2.5(d)–(e), 3.9(c) and 4.11(f)".

## N01 — 0.10 uses Clamp, defined in 0.7(a), in its clauses (b) and (f), and its Needs line (line 241) lists §§0.21, 0.3, 0.4 and 0.9 only; 0.7 is reached through 0.9 and 0.8. Listing §0.7 there creates no cycle (0.7 needs 0.1–0.6).

## Declarations of `Suggested.lean`

| declaration | kind | context (own binders; the file has no `variable`) | README | values compared |
| --- | --- | --- | --- | --- |
| `spinBackground` | def, real body | `{ι} [Fintype ι] {N : ℕ} (ρ) (m : ℕ) (β : ι → Fin N)` | 3.9(c), back(m, β) | `∑ i, (β i : ℕ) • {i} + m • ρ`; size `Σ β(i) + m·#ρ ≤ #ι·(N − 1) + m·#ρ` |
| `smoothedMarginal` | def, real body | `{ι} [Fintype ι] [DecidableEq ι] (c) (ρ) (N k : ℕ) (s)` | 3.9(c), marg(s) | uniform average over `Fin k × (ι → Fin N)`; an empty index type (k = 0, or N = 0 with ι nonempty) gives the junk value 0, excluded by `hN`, `hk` in both theorems |
| `abs_smoothedMarginal_sub_sum_le` | theorem, `sorry` | `hN : 0 < N`, `hk : 0 < k`, `hc`, `hs : #ι·(N − 1) + (k − 1)·#ρ + #s ≤ Z + 1` | 3.9(c)(i) | same hypotheses and bound; at #s = 0 and 1 both sides are 0; K < 0 makes `hc` false at s = 0; the natural subtractions are exact under `hN`, `hk` |
| `abs_nsmul_sum_smoothedMarginal_sub_le` | theorem, `sorry` | as above, with `h0 : c 0 = 0`, `hρ : #ι·(N − 1) + k·#ρ ≤ Z` | 3.9(c)(ii) | same hypotheses and bound; `D + #ρ = #ι·(N − 1) + k·#ρ`, so (i) applies at s = ρ |

The elaborated types of the four declarations (from the elaboration of the file as it stands) carry every binder; the file has no section variable to lose. Two imports, both modules of the pinned Mathlib (the second is the module the pin has for the real numbers; the source library imports the same one). No `set_option`, no sorry'd data, `theorem` only, a docstring on each declaration. Neither theorem follows from one library lemma: the proof is the four steps of the route of 3.9(c). Nothing in Mathlib or Tau Ceti at the pins states them.

Headline theorems (Summary): the inventory theorem 5.17(e), seals 2.7(e), seal against threat 5.17(d), doubling schedules 4.12(f). None is statable at the pins: each is about palettes, tables on queries and wallet banks, which rest on the tests of PressureLawsAndTaggedPackets §1.6 through 0.1–0.12. The module docstring names each with what it lacks, and the two further results of Layer 0 likewise. The smoothing lemma is a target of the README (3.9(c)) and is not offered as a stand-in for a headline.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1 | PressureLawsAndTaggedPackets §1.6 | yes, at its open head 4300cfd, "1.6 Reads, tests and recoverability" | yes | ports with abelian groups of values, reads with a real depth and an exact map or a probe label, tests as finite multisets |
| 0.21 | PressureLawsAndTaggedPackets §1.6 | yes | yes | Can(T, r), determination at a depth, S ≤ T, pull-back, shift |
| 0.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, clause (o), at its open head 80c867c | yes | transitivity, 0 ≤ T, sums, shifts, exact(d, f) ≤ T iff T determines f at depth d |
| 0.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | the order on tests and retiming, in Invariant and in cold scaling |
| 0.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes | pull-backs along projections, exact reads |
| 0.7 | PressureLawsAndTaggedPackets §1.6 | yes | yes | depths of reads (Clamp), ports of a mode (joints) |
| 0.9 | PressureLawsAndTaggedPackets §1.6 | yes | yes | ≤ and pull-backs in the relation Same |
| 0.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | transitivity of ≤ |
| 0.10 | PressureLawsAndTaggedPackets §1.6 | yes | yes | determination at lower depths, shifting |
| 0.10 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | the calculus of ≤ in (b) and (c) |
| 0.17 | ConvexAnalysisAndDuality Layer 1, the section on alternatives for convex sets (§1.5, the unit this package adds) | Layer 1 is on main with last unit 1.4 and no mention of 1.5; the unit is `additions/alternatives-for-convex-sets.md` | yes | its first statement, with ι the nonempty set of trades and s the convex set of excess vectors, the empty set included |

Both PressureLaws roadmaps are earlier in the merge order; ConvexAnalysisAndDuality and DiscreteTimeFinance (§1.4, compared and not used: the first fundamental theorem through Stiemke's lemma, as the Comparison says) are on main. The roadmaps named without being suppliers exist: ZerosOfEllipticLFunctions and RankAndOrderOfVanishing as open roadmaps, TateShafarevichFiniteness on main, and SimultaneousFeasibilityOfPrices with its Parts III and IV, SimultaneousArithmeticRealizationPartV and ActivationOfProjectedProducts with its Part IV as packages on the board.

## The supplier addition (ConvexAnalysisAndDuality §1.5)

It belongs to Layer 1 (convex sets and cones), whose last unit is 1.4; the id 1.5 is free there. Both statements are general (any finite nonempty index type, any convex set, any compact convex set) and neither is stated in the supplier, in Mathlib or in Tau Ceti: `TauCeti.exists_forall_dual_pos_iff` is Gordan's theorem for a finite family of vectors, of which the first statement, for the range of a linear map, gives one direction, as the unit says. The unit has the supplier's form (bullets, *Proof route.*, *Needs:*), no source line, no record line, and no Lean declaration; the supplier's Lean file says that bullets without a bold name are stated in prose only. `geometric_hahn_banach_open` and `geometric_hahn_banach_compact_closed` are in Mathlib/Analysis/LocallyConvex/Separation.lean at the pin with the hypotheses the routes use. The record in `additions.json` names the layer as the supplier writes it.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, witness scale | J = l = 2^30 | l^32 = 2^960, L^32 = 2^30720, G^64 = 2^1966080, 1966080 ≤ 2^30 | a scale | none |
| 0.5 Checks | J = 10^6; M = J = 2 | 65536·log₂(10^6) ≈ 1306200 > 10^6; T = 4, F = 16, R = 256, R^2 = 2^16 = M^(J^4) | true | none |
| 0.5–0.7, 0.11, 0.12, 0.14, 0.17(c), 0.3, 0.21 definitions | each clause against Scale, Palette, Contract, Wallet, Bank, Book, Game/Basket, Game/Play, Gems/Laws, LEX/Stitch | scale inequalities; eight palette clauses; four clauses of Cut; payouts and payoffs of the three trades; twelve laws of Sound; produce with n + 2 copies and vol ≤ M; execute with vol ≤ H/4; cabinet ≤ T^3, joints ≤ M, trades nonempty ≤ M^2; play T ≤ count ≤ 2T; slow jobs are resets and splits without earn | agree | none |
| 0.6, 0.7, 0.11, 0.12 Checks | roll {0, 1, 2}; s = ∅; reset(nil, nil); shelf 1 with two uses; additive cold | 2/3 against 1; zero table blanket iff \|rate(a)\| ≤ 1/M; honest iff −2L·diff(nil, nil) ≤ 1/M; needs = 2 > 1; (n − 2) + 2 − n = 0 | true | none |
| 0.21 Check | Ω = {0, 1}, X = ex(a, id), Y = ex(b, id) | a nonconstant map is determined by X only at depths ≤ a and by Y only at depths ≤ b; generator depth ≤ a + b | ex(a + b + 1, id) not stitched | none |
| 0.14(c), (d) | depth d + 1 with n ≤ M arguments; M tickets | n·(M^2)^d + 2 ≤ (M^2)^(d+1); T·M^(2J) = T^3; M·M^5 = M^6 ≤ T; M + 1 ≤ M^2 | true | none |
| 0.17(a), (d) | bounds; weights (1/3, 2/3), (1/2, 1/2) with T = 3; count M^32 | rebate ≤ l·2M^21 ≤ M^24; h ≤ G^3·M ≤ M^2; excess ≥ −M^24 − M^3 − 1/M − M^2/G; multiplicities (1, 2), (2, 2); (T/M)(1 − 1/G^2) ≥ M^(J−1)/2 ≥ M^32; M^32 trades give < M^31 | true | none |
| 0.20(b), (d) | rebate exchange; coefficients at G = 11, 12 | B·(2diff − wr x − wr y + we x + we y) ≤ B·delta, times Σ wt ≤ l; (G² − 2G), (G² − 2G + 10), (G² − 2G − 10), (G² − 12G): 0 at 12, −11 at 11 | true | none |
| 1.1(c) and Check | shelf 5, two copies, shelf′ 3 | 5 ≤ 3 + 2; s = 5, t = 5 − d > 3 for d < 2 | no gap of size < 2 | none |
| 1.2(b), (e), (h) | N ≥ 0, N < 0; infimum | N/(1 + disc) ≤ spent in both cases; pot(z) < pot(y) ≤ pot(x) puts z in the ball; coupons H/2 + H/2 | true | none |
| 1.3(a) from (b), and Check | D = d/4, δ = d/F^3, N = F^2; N = 0; S = ℕ, f = −n | Nδ = d/F ≤ d/4, Nε = F > 2T^20; N = 0 forces C < 0; N ≤ D, C ≥ D/2, ε > 2C/N ≥ 1 | true | none |
| 1.4(c) | m = n − 2, n − 1 | cold(A^(n−2)) + 2cold(A) ≤ cold(A^n) + 2/F | true | none |
| 2.5, 2.6 | depth J; fines; radii | T^4/F ≤ 1/T^500 for J ≥ 504; M·M^5·M^5 = M^11; G(2/F + Mπ + dust) ≤ G(M + 3)π; (2u + 2)M ≤ uM^2; 2u + uM^2 ≤ uT; (n + 1)uT ≤ r/2 with r = d/F^3 ≥ uF^2 | true | none |
| 2.7(c), (d), (f) | d_n = F^5·(F^5)^(J−n) | d_0 = F^(5+5J) ≤ R^20; pot + d_(n+1) ≤ pot + d_n; F^5/F^3 = F^2 ≥ T^300; R^20 + F^5/4 ≤ R^30; T^200 + T^180 ≤ T^300; T^150/F ≤ 1/T^400 | true | none |
| 3.8(a), Cut | vol = 1, vol = M | rate clauses: error ≤ 1/T^300, no volume; absorption clauses: 1/T^300 + vol/G^60 ≤ 1/M + vol/G; 1/T^300 + 1/G^60 > 1/M | statement true, one route sentence false | S01 |
| 3.9(c)(i), (ii) | shift, step, linearise, telescope; #s = 0, 1; ι empty | bag at β(j) = 0 has size ≤ D − (N − 1), far end ≤ D + 1; step at size n needs D + n ≤ Z; Σ_(n<#s) 2nK/N = K#s(#s − 1)/N; k·marg(ρ) = 𝔼_β[c(noise + kρ) − c(noise)]; each correction ≤ #ι(N − 1)K | true as typed | none |
| 3.9(a), (b) and Check | K = M^24, N = T^7, Z = T^60; c = K·min(#s, 1) | D ≤ T^34; 4M^24/T^5 ≤ 2/T^3; 4kM^24/T^5 + 2M^27T^7 ≤ k/T^2; marg({i}) = marg({i, i}) = K/(Nk) | true | none |
| 3.10(c), (d) | joint of ≤ M blocks; cold mode | M ≤ 2T, 2/T^3 ≤ 1/M; 2T·T^30 ≤ T^150, 1/T^400 ≤ k/T^2 | true | none |
| 4.11(d), (f) and Check | a = l·demand, b = out; resets s→t (2m), t→u (m) | Σ_a h − Σ_b h = Σ_(a∸b) credit = l·burden; deficit = 2ml{s}, burden = 2m·credit(s); (c + a) + a ⇒ (c + b) + a = (c + a) + b ⇒ c + 2b | true | none |
| 4.12(a)–(f) | q = 1; n → n + 1; witness scale | l·gain = seed_fast; counters (q, q, 1), (lq, lq, l), (u, u, nl); u = l(2^n − 1) ∈ [G^8, G^9]; n = 245760, runs < 2^48 ≤ l^2; tank ≤ T^17 | true | none |
| 5.13(b), 5.14(a), (c), (d) | fork; reset; sale | risk − 2proj_z ≤ 4vol/G^60 + 6/T^400; 20 + 2 + 1 = 23; 2L/T^400; bulk/(2G^2) − 2/T^200 ≥ 1/T; 2lk/T^2 ≤ k/T | true | none |
| 5.15(b), (d), 5.16(a), (e) | n = l^2; n′ = n, n + 1; stock; counters (u, u, runs) | l^4(l + 1) ≤ l^32; weight(n) − weight(n + 1) = l^2; delta ≤ wr + wr′ + 12(we + we′); allowance = pot(x_0) + mass·proceeds + tank(1/G^4 − 1/(2G^2)) + (u + runs)tank/G^40 | true | none |
| 5.17(a)–(e) | pad coupon; final inequality; E(m) = ∅ | pad ask = full/2, face ≥ −2L·we; tank/G^3 ≤ 3 + 2tank/G^64 fails for tank ≥ T^12; convexHull(∅) = ∅ | true | none |
| Unit §1.5, both statements and five Checks | s = ∅; s = {(−1, 0)}; {(−2, 1), (1, −2)}; ι = ∅; segment (1, −1)–(−1, 2); {x₁ > 0} ∪ {x₁ = 0, x₂ > 0} | a = (u + 1)/g_i < 0 gives f = u + 1; t·f(y) > v for all t > 0 forces f ≥ 0 on the orthant; −p₁ ≤ 0; p₂ ≥ 2p₁ ≥ 4p₂; 2p₁ − 1 and 2 − 3p₁ positive iff 1/2 < p₁ < 2/3, (3/5, 2/5) gives 1/5 twice; a < 1 and a = 1 | true | none |

## Gate outputs

- Direction of supply: `depcheck: 113 roadmaps, 508 edges, 0 problem(s)`. No UPWARD, CYCLE or moved line.
- Needs of the sections: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)` and `sections: 0 finding(s) against 1d131f0e4cf3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- The pull request changes only the package folder: README.md, Suggested.lean, additions.json, the unit under additions/, metadata.toml, sources.toml and two reports.

## Verified sound

- Declarations read: 4 of 4. Targets read: 36 sections (19 of Layer 0, 17 of Layers 1–5) and the supplier unit; every line of the README, of `Suggested.lean` and of the unit.
- Locators verified: 12 of 12 into OAI26TSF, each at its printed page, the printed numbers read from the running heads of pp. 168, 196, 237, 238, 242 and 260 (Definition 8.3, p. 168; Theorem 8.40, p. 196; Section 9.2 from p. 237; Theorem 9.9, p. 238; the bound for several demands, p. 241; Section 9.3 from p. 242; Definitions 9.17, 9.18, 9.23, 9.25, 9.26 on pp. 242, 243, 248, 249, 257; the conclusion of the proof, pp. 259–260). Items 2, 3, 4, 5, 8 and 9 of the comparison were read against Section 9.3. Into OAI26lib: 13 files opened at commit 25d68c0 (Scale, Palette, Contract, Wallet, Bank, Book, Game/Basket, Game/Play, Gems/Laws, Gems/Token, LEX/Stitch, Quote/Smooth, Quote/Aligned, and the witness of Lock/Ready), every definition of 0.3, 0.5, 0.6, 0.7, 0.11, 0.12, 0.14, 0.17(c) and 0.21 compared clause by clause.
- Checks tested: 54 read (49 in the README, 5 in the unit), 40 recomputed (table above); none false, vacuous or a restatement.
- Sibling citations checked: 11 Needs citations of 3 roadmaps (table above), and DiscreteTimeFinance §1.4.
- Library declarations of the contracts found at the pins: `pow_le_pow_right₀`, `Finset.expect_product`, `Finset.abs_expect_le`, `Finset.expect_sub_distrib`, `Finset.sum_range_sub`, `Finset.sum_le_card_nsmul`, `Finset.abs_sum_le_sum_abs`, `Finset.card_biUnion_le`, `Convex.sum_mem`, `Nat.ceil_lt_add_one`, `exists_lt_of_csInf_lt`, `csInf_le`, `Multiset.count_sub`, `Multiset.card_nsmul`, `Multiset.induction`, `le_tsub_add`, `tsub_le_self`, both Hahn–Banach forms of the unit, and Tau Ceti's `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` (lower semicontinuous, bounded below, complete metric space, as 1.3 says).
- Ownership: the overlap report lists no other pull request that changes this roadmap, no dropped id and no second adder of §1.5; a search of main and the open heads for the separation from an orthant found no section that states it (ParetoEfficiencyAndScalarization uses it inside a proof).
- Policy: no pull-request number, machine path, `lemma` declaration or `set_option`; every section has a Locator and a Needs line.
- Filed text: 26 sections compared (Scope, the statuses, "Owned elsewhere", Notation, §§1–17, the comparison after §17, §18, "Why it matters", Known sources, Suggested name) of board issue 41541; departures: none. Statuses as filed (T1 throughout, T2 for 3.8). The citations of Part I §N are carried as §0.N of this roadmap, each section naming its home, the base part being neither on main nor in a pull request; Part I §16 follows its text to ConvexAnalysisAndDuality §1.5; the checkpoints of the filed §16 are the waypoints of 5.16, the source's word being given in the Conventions. The filed route of §8 has the sentence of S01.

## Beyond the filed text

Layer 0; the general forms 1.3(b), 3.9(c), 4.11(f); the clauses 1.2(i), 2.5(d), 2.5(e); the Checks other than those of §§9 and 17; the supplier unit with its strict form; the four Lean declarations.

## Questions for the author

- none

## Not verifiable

- The files of OAI26lib named in Locator lines that I did not open (85 of 99); their sections were checked on the mathematics.
- 3.8 has status T2: beyond Cut (S01) its numerical side conditions are the library's and were not recomputed.
- The library was read as text, not built; that each named declaration has a closed proof term is the filed status.

## Source issues

- none

## For the human reviewers

- Ownership: Layer 0 (19 sections) states the vocabulary that the filed text assigns to the base part SimultaneousFeasibilityOfPrices, a board package without a README; when it advances, these objects and the §1.5 addition would have two texts.
- Licence: the README restates in prose definitions of about 99 files of openai/math (commit 25d68c0, Apache-2.0, machine-written, unrefereed). The two Lean theorems have the left-hand sides of `Window.additive` and `Window.batch` (Inv/Quote/Smooth.lean), with other names, binders and generality.
- Scope: the Summary's end goals (zeros of elliptic L-functions on Re s = 1, rank equal to order of vanishing, finite Tate–Shafarevich groups) rest on the same unrefereed collection; decision 1 was applied to the roadmap's own headlines only.
- Metadata: `metadata.toml` sets `topic = "math.NT"` and `core = true`, while the Scope section says no statement involves a number field, a height or an L-function.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "735b4f793ad8a087a59c1ddcf4fde6a36f54292e", "job": "RT-SimultaneousFeasibilityOfPricesPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
