<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45162#issuecomment-8064298777 -->
Red team round 1 pass a (claude) of 66a97f3

Verdict: needs_changes

**Source independence:** 12 passages compared with 2 sources (seven of OAI26TSF behind items 1–4, 6, 8 and 10 of 3.17, five docstrings of OAI26lib beside 0.18, 1.4(a), 2.11(b), 3.13(a) and the Conventions on SKUs), none shared beyond forced formulas; largest share OAI26lib, on the Locators line of 19 of 20 sections; it is a set of Lean files with no table of contents, the sections follow the import order of its folders, which the needs lines force (1.3 needs 1.1 and 1.2, 2.11 needs 2.8 to 2.10, Layer 3 needs 2.11 and 2.12), and against OAI26TSF the order differs (short representatives of Section 8.3.5 precede Theorem 8.40 there and follow the realization here): independent.

**Research link:** The three headlines are steps of the proof of Theorem 9.27 (simultaneous arithmetic realization) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), whose formal assemblies reach the finiteness of Ш, the rank formula and the central-line statement; README Summary and OAI26TSF Theorems 8.40 and 9.27, Section 9.5.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and all central notions are carried by the OpenAI mathematics collection (openai/math, lean/OAI/NumberTheory, commit 25d68c0), unrefereed, which meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (arithmetic of number fields). No cited author or owner matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The sections of SimultaneousArithmeticRealizationPartII that 3.13, 3.15 and 3.16 use are still kept off their needs lines, although that roadmap is now an open pull request and the citations resolve

   A reader, and the tools that build the merge order from the needs lines, see no edge from Layer 3 to SimultaneousArithmeticRealizationPartII: 3.13(a) defines a starter as a pile on Pair(r) "(SimultaneousArithmeticRealizationPartII §2.5(a))", the transfer step of 3.15(c) is the return trip §3.7(c), and 3.16(a) takes lifts and a common shard from §2.3(a) and piles from §2.5(a), yet the needs lines of the three sections (lines 561, 620 and 646) name none of them. The Conventions bullet "Needs lines and Dependencies" (line 44) explains that the four family suppliers are listed only in the Dependencies paragraphs; the reason given at the package stage was that none of them had a readable text. For this one supplier that reason no longer holds: SimultaneousArithmeticRealizationPartII has an open pull request (head dedb123) whose README has `### 2.3 Lifts of shards and copies of decks` with clause (a) on lifts and common shards, `### 2.5 Piles` with clause (a) giving rate e(d_x)/E(r) and height ht(d_x)/Z(r), and `### 3.7 The return trip` with clause (c), H_τ(U; f) ≤ H_(τ+{root w})(U + w@0; output(f, w)) + (xCap − val) + 6b·xCap, which is the inequality 3.15 recalls (at D = Z = 1 its val is the val of 3.15(b)). I tested the repair on a copy of the README: with "SimultaneousArithmeticRealizationPartII §2.5" added to the needs line of 3.13, "§3.7" to that of 3.15 and "§§2.3 and 2.5" to that of 3.16, the section check reads that pull request's head and reports no unresolved line for them (a control citation of a nonexistent §99.9 on the same copy was reported, so the lines were read). The smallest change: add those three citations to the three needs lines, and take SimultaneousArithmeticRealizationPartII out of the list of suppliers that the Conventions bullet of line 44 says are cited in the Dependencies paragraphs only. The repair report of the last round itself says the citations move once the supplier has a pull request; that has now happened for this supplier, and for it alone (C01).

2. **F02** (P2) The additivity of slopes over a product of stations is credited to PressureLawsAndTaggedPacketsPartIV §2.2 (API), which does not state it

   An implementer who opens the cited place finds the height bound and nothing about slopes, so the rate clauses of 1.2(e), 3.15(c) and 3.16(a) rest on a library file alone. The routes read: "slopes add over products" (1.2(e), line 196, no citation), "slopes add over products, DT/Family.lean, H_tuple" (3.15(c), line 617), "its slope is the sum of the slopes (PressureLawsAndTaggedPacketsPartIV §2.2, API; DT/Family.lean, H_tuple, ht_pi)" (3.16(a), line 642), and the status lines of 3.15 and 3.16 make these sections T1 "given the laws of products of reels (PressureLawsAndTaggedPacketsPartIV §2.2, API; …)". At that roadmap's open head (9924448) the API paragraph of §2.2 has, on products, exactly two clauses: "Products of ready reels are ready" and "ht of a product is at most the sum"; I searched the whole README, and those of PressureLawsAndTaggedPackets and SimultaneousArithmeticRealizationPartII, for a slope or entropy law of a product reel and found none under §2.2. The law is nevertheless owned: PressureLawsAndTaggedPacketsPartIV §1.1(f) gives ent(f) = Σ_i e_i for an injective f on a context under the flow laws (its Check "One desk" computes e₁ + e₂ for two desks), §2.3(a) gives the flow laws for the setup of every kit, and by §2.2 the cold cost of a context is the cold price of the product of the reels of its desks and the desk of a ready reel x has entropy e(x); so e(x × y) = ent(id) = e(x) + e(y) for stations x, y of a kit, which is the instance the three routes need. The smallest change: cite PressureLawsAndTaggedPacketsPartIV §1.1(f) with §2.3(a) for the slope law in those three routes and in the two status lines, keep §2.2 (API) for the height bound, and add PressureLawsAndTaggedPacketsPartIV §1.1 to the needs lines and Dependencies entries of 1.2, 3.15 and 3.16 (1.2 and 3.15 also gain §2.3; 1.4 already lists both).

**Summary.** Two findings (both P2, both about supplier citations), three small corrections and two format notes. No stated result was found false: every self-contained inequality and every Check with numbers was recomputed, the 511 library names on the Locators lines are declared in the 65 cited files, and the ten manuscript locators of 3.17 stand on the printed pages given. The filed text is carried without departure.

## C01 — Three family suppliers still have no readable roadmap text, so their sections stay in the Dependencies paragraphs only

ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealization are neither on main nor in an open roadmap pull request, nor in the merge order; on the board each is a filed target without an accepted design. Their sections (about sixty clauses, among them feet and liveness, entropy at a foot, studios and the angular projection, dials, SKUs with In, Short, TrueOn and Fit, houses and far targets) are cited signed at the claims and in the Dependencies paragraphs, which neither the section check nor the dependency check reads. The earlier rounds settled this as not repairable inside the package and I do not raise it again; it stays a correction for the port: when each of the three has a pull request, its citations move onto the needs lines as R01 asks for the fourth. I did not re-read the three board drafts in this round; the definitions this roadmap recalls from them that I could test against the collection's library agree with it (the strict inequalities of In, which 2.8(e) needs, in ANG/SKU.lean; the constants of the dial, d ≥ 10⁶, ε ≤ s^1000000, N ≥ d^10000, n ≥ N^10000, H^10000 ≤ 1/s, in Gate/Dial.lean).

## C02 — The Conventions say that products of reels are "those of PressureLawsAndTaggedPacketsPartIV §2.2", which uses the product without defining it

The bullet "Reels and stations" (line 46) ends "…are those of PressureLawsAndTaggedPacketsPartIV §2.2, products of reels x × y and of finite families among them". That section speaks of "the product of the reels of its desks" and of products of stations forming a monoid, but gives no definition of the product reel, and never mentions a finite family. The definition this roadmap relies on is in fact written in its own route of 0.19(e) ("the shots of a product are sums of pulled-back shots"). A sentence in the Conventions giving it (the product has the product port and, at each clock, the sum of the two shots pulled back along the projections; a finite family likewise) would let the definition of an extension in 0.18 and the statement 0.19(e) be read without the library.

## C03 — The recall of the return trip in 3.15 writes M for the bound that its owner calls Θ

The route of 3.15(c) (line 617) recalls SimultaneousArithmeticRealizationPartII §3.7(c) "under the activation inequality, Ready and #I·k ≤ M". In that section the hypothesis is #I·k ≤ Θ, Θ being the fourth argument of Ready, here ε^(−100) by 3.15(b), which proves exactly #Lane·k ≤ ε^(−100). M is the dial's parameter in this roadmap's Conventions (line 51), with M^(100000·d) ≤ 1/ε, so a reader takes the recalled hypothesis for a different, far smaller bound. Write "#I·k ≤ Θ, Θ the bound of Ready (here ε^(−100))".

## N01 — "Filings" and "filed numbers" are words of the board, not of the roadmap

The Conventions bullet "The suppliers' numbering" (lines 35–43) says "The filings of this family cite … by filed numbers" and heads a table column "Filed numbers". A reader of the roadmap repository has no filing to look at. "The other parts of this family cite … by these numbers" and "Family numbers" say the same, as the Numbering bullet above it already does.

## N02 — A Check names a library declaration as if it were a statement of this section

The Check "Peeling in no step" of 2.10 (line 467) says "peel_path asks n > 0"; the statement meant is 2.10(f). Write "(f) asks n > 0".

## Verified sound

**Counts.** Suggested.lean: 41 lines, 0 declarations read (it states nothing; one module docstring, one namespace, one import that exists at the pin). README: 758 lines read, 20 sections with 19 needs-bearing targets, 3 headline theorems. Locators verified: 511 library names in 65 files of OAI26lib at commit 25d68c0 (every name on a Locators line is declared in the file named), 10 manuscript locators of 3.17 and the Layer 1 opening against OAI26TSF, 8 Mathlib and 1 Tau Ceti declaration at the pins. Checks tested: all 33 Checks and the 4 witnesses of the Conventions were read against the statements of their sections; the 17 Checks and 4 witnesses that carry numbers or a self-contained argument were recomputed (values in the table below), and the other 16, which rest on supplier clauses, were found consistent with the statements they test. Supplier citations checked: 84 on needs lines (table below), plus SimultaneousArithmeticRealizationPartII §§2.3(a), 2.4(c), 2.5(a) and 3.7(c) at its open head.

**Headline theorems and Suggested.lean.** The three headlines are the realization of a live signal (1.4(b)), the dye theorem (2.11(c), (d)) and the initial stock (3.16(b), (c)). None is statable at the pins: the pinned Mathlib and Tau Ceti have no reel, trace, world, studio or theater (grep by object), and the module docstring names each headline with the carriers it lacks and their owners. Nothing stands in their place; there is no padding, no `set_option`, no sorry'd data. With no declaration there was no signature to compare with the README.

**Pinned declarations.** `geometric_hahn_banach_compact_closed` and `geometric_hahn_banach_closed_point` (Mathlib/Analysis/LocallyConvex/Separation.lean, under `[LocallyConvexSpace ℝ E]`), `IsClosed.add_left_of_isCompact` (the additive form of `IsClosed.mul_left_of_isCompact`, Mathlib/Topology/Algebra/Group/Pointwise.lean), `ZMod.valMinAbs` and `ZMod.valMinAbs_spec` (Mathlib/Data/ZMod/ValMinAbs.lean, under `[NeZero n]`), `Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`, and `Matrix.exists_nonneg_mulVec_eq_iff` (TauCeti/Geometry/Convex/Cone/Farkas.lean) exist with the statements the contracts give.

**The adversarial pass.**

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a), eventuality along a horizon | n = 1, P = {κ(1) ≥ κ(0)²}; h = atTop | {σ : σ(0) ∈ A} ∈ h iff A ∈ slow by tick(h) = h, so "h-most σ, h-most κ, P(cons(σ(0), κ))" is P ∈ tick(h) = h; for atTop the iterated form holds (κ(0) ≥ σ(0)² eventually) while P ∉ atTop (raise κ(0) alone) | true for horizons, false for atTop, as the Check says | none |
| 1.1(a), limit clause | g not n-short | for a closed neighbourhood V ⊆ U of a: h-most σ have g(σ) ∈ V° and F(graft(σ, ·)) → g(σ), hence h-most κ with F ∈ U; that inner predicate is n-short in σ | true | none |
| 1.2(f) credit floor | R = ℕ, B = 0, μ = −1, r = 0; B additive | induction n·r + μ(z) ≤ B(n·x + z): step r + B(n·x + z) ≤ B((n + 1)·x + z); control: 0 < n(−1 + ε) − 1 fails for ε < 1, and r = 0 > μ = −1; additive B: n·B(x) < n(μ(x) + ε) forces μ = B | true; tightness needed | none |
| Conventions, flank fee | u = 1; u = 1/2 | (1 − 1/√2)/2 = 0.146447; (1 − 0.447214)/2 = 0.276393 ≤ 1/(4u) = 0.5; in general 2√(u² + 1)(√(u² + 1) + u) ≥ 2·1·2u | 2.6(d) bound 1/(4u) ≤ 1/u true | none |
| 2.5(c) walls give haze | 𝒩 = ∅; cut pieces with ≥ or > | 𝒩 = ∅ would make cone(K) = Mom, impossible for a compact K; on the piece with all r(mom q) ≤ b, r(mom q + p) ≤ b + r(p) < 0, so mom q + p ∈ cone(K), excluded by p ∉ C − D | true | none |
| 2.6(a) Farkas step | 𝒩 the two faces of the cone of [−1, 1], q = −e_∗ | −e_∗ = ½(e₁ − e_∗) + ½(−e₁ − e_∗), λ = (½, ½) ≥ 0; a y with r(y) ≥ 0 for all r and q(y) < 0 gives p = −y in the cut-out set with q(p) > 0 | true; matches `Matrix.exists_nonneg_mulVec_eq_iff` | none |
| 2.8(b) separation | δ = 1; δ < 0 | chain a_i < (1 − δ)a_j ≤ (1 − δ)r_∗ ≤ r_∗ − q_∗ = p_∗ ≤ a_i uses 1 − δ ≥ 0 and grazing; u = M + v′ − u′, v = u′ − M give f < u, f < v (f(p*) + f(q) < u′) and u + v = v′ < f(r) | true | none |
| 2.8(e) shim | δ = 0; δ = 1/2; δ = 0.9 | (1 − δ)e^(2δ): 1; 1.359141; 0.604965. In is strict at both ends in the library (a′·e^trim < a_j, b_j < b′), so at δ = 0 an a_i with a′e^r < a_i < a_j exists | true for 0 ≤ δ ≤ 1/2, false at 0.9 as the Check says | none |
| 2.10(a) | m = 2, w = 1; m = 4, η = 2 | 1 ≡ −1 mod 2; range [−4, 1], log 6 = 1.791759 ≤ 1.886294; count m + 2⌊m/η²⌋ | true | none |
| 2.10(g) route | w_i = 1, η = 2; w = 0 | q = 4: 2 < 4 ≤ 4 ≤ 5 ≤ 8; w = 0 forces x = 0, the constant case | true | none |
| 2.11(c) numbers | ε = 1/2; ε = 10⁻⁶; d = 10⁶ | 4/ε + 8 ≤ ε⁻² fails at ε = 1/2 (16 > 4) and holds for ε ≤ 0.183; the dial gives ε ≤ 1/N ≤ 10⁻⁶; 2#Axis·300300 ≤ 900900·d; 2#Axis·#A·spillage ≤ ε^(−2)·ε^100098 = ε^100096; 1/ε + N/2 ≤ 2/ε | true for every dial | none |
| 2.11 Check, trim r + ε | ε ∈ (0, 1) | d/dε (1 − ε)e^ε = −ε·e^ε < 0, so (1 − ε)e^ε < 1 | Check true | none |
| 2.20 | V ⊆ U cells | e_V(signal f) = e_V(e_U(signal f)) ∈ e_V(b·W) = b·e_V(W); node (0, 1) is a node for J = 0 | true given PressureLawsAndTaggedPacketsPartIII §4.9(a) | none |
| 3.13(b) | i = 2N − 1, b = 1; b = N¹⁰ | room ≤ N¹⁰/4 + 2N⁹ + 1 ≤ 3N¹⁰/4 (N ≥ 8); trim ≤ s⁵/4 + 2N·s⁶ ≤ s⁵; 1 + e^(N⁶ − N⁸) ≤ 1 + ε¹⁶ ≤ e^(ε¹⁶) | true; b ≤ 1 needed | none |
| 3.13(c), Conventions | ℤ/4: 3, 2, −2 | valMinAbs = −1, 2, 2; log(2\|z\|) ≤ log 2 + k·log 2 − n·N^(−100) + N¹⁰ < k·log 2 | true | none |
| 3.14(c) and its Check | u = s^(−20); u = 1 | 2·s⁻¹·s²⁰·s⁻²·s⁻¹ = 2s¹⁶ ≤ s¹⁰; at u = 1, #I = 1, #Ω = 2: 2·1000006·0.693147 = 1386307 > 1 > s¹⁰·base | true | none |
| 3.15(b) | s ≤ 10⁻⁶, ε ≤ s^1000000 | g = 4s²⁰ε⁶k ≤ 4s¹⁸ε⁶ ≤ s¹⁰; 1 − (1 − g)(1 − s¹⁰) = g + (1 − g)s¹⁰; factor ≤ 8s¹⁰ ≤ s⁹; s⁹·s⁻³ = s⁶ ≤ s⁵ | true | none |
| 3.15(d) | A.e − 1/(4N) of either sign | m_J·mass(J) ∈ [λ, λ + 1] ⊆ [λ, (1 + s¹⁰)λ]; needed: A.e·s¹⁰ + s¹⁰ + 2s⁵ ≤ (1 + s¹⁰)/(4N), with A.e ≤ G⁴ ≤ s^(−4/10000) and 1/(4N) ≥ s/4 | true | none |
| 3.16(a) and its Check | one colour, one slot, #𝔇 = 1 | (n/ρ)·#r·2N·ω(c) on both sides; heights A.h·n·Σ unit = A.h·Z(w) | true | none |

**Citations on the needs lines** (each section was opened at the head named; "found" is the heading, "states what is used" the clauses read).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.18 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | clocks, horizons with tick(h) = h, light maps, reels, rolls, stocks, ready reels, credits and tightness, cap, heights, kits, estates, inlets, residuals, flights, traffic; API: limits of bills, cold scaling, moving a ready reel, height of a product, cap monotone. It uses the product of reels without defining it and has no slope law for products (R02, C02) |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, open head b8bf580 | yes | sites, core(d), Mix |
| 0.18 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, open head b8bf580 | yes | configurations, good, record, pull, shift, scale, prod, holding |
| 0.19 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 0.19 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head 9924448 | yes | (a): flow laws of the setup of a kit; an estate gives traffic, under WAPI |
| 0.19 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, open head b8bf580 | yes | sites, core(d), Mix |
| 0.19 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, open head b8bf580 | yes | configurations, good, record, pull, shift, scale, prod, holding |
| 0.19 | PressureLawsAndTaggedPackets §1.5 | yes, open head 4300cfd | yes | worlds, proj, forward worlds, Tag, Carries |
| 0.19 | PressureLawsAndTaggedPackets §2.1 | yes, open head 4300cfd | yes | world rules; tag rule for K Galois on horizontally bounded cells; WAPI |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, open head b8bf580 | yes | sites, core(d), Mix |
| 1.1 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, open head b8bf580 | yes | configurations, good, record, pull, shift, scale, prod, holding |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes, open head 4300cfd | yes | worlds, proj, forward worlds, Tag, Carries |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes, open head 4300cfd | yes | world rules; tag rule for K Galois on horizontally bounded cells; WAPI |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | no, for the slopes of products (R02); yes for the rest | as in the row of 0.18 |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.1 | yes, open head b8bf580 | yes | sites, core(d), Mix |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.2 | yes, open head b8bf580 | yes | configurations, good, record, pull, shift, scale, prod, holding |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, exact reads at a depth, tests |
| 1.4 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, exact reads at a depth, tests |
| 1.4 | PressureLawsAndTaggedPackets §1.9 | yes, open head 4300cfd | yes | setups, desks, H_x, e_x, Carries and Vanish for desks |
| 1.4 | PressureLawsAndTaggedPackets §2.1 | yes, open head 4300cfd | yes | world rules; tag rule for K Galois on horizontally bounded cells; WAPI |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 9924448 | yes | (f): ent of a pair at most the sum, ent of an injective map is the sum of the e |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head 9924448 | yes | (a): flow laws of the setup of a kit; an estate gives traffic, under WAPI |
| 2.5 | PressureLawsAndTaggedPackets §1.1 | yes, open head 4300cfd | yes | frames, slabs, cells, cuts, horizontally bounded and positive sets |
| 2.5 | PressureLawsAndTaggedPackets §1.3 | yes, open head 4300cfd | yes | laws cut, intersection, unit, tandem of the projections |
| 2.5 | PressureLawsAndTaggedPackets §1.4 | yes, open head 4300cfd | yes | W(A), A_inf, ghosts, wval, branch, signal |
| 2.5 | PressureLawsAndTaggedPackets §1.5 | yes, open head 4300cfd | yes | worlds, proj, forward worlds, Tag, Carries |
| 2.5 | PressureLawsAndTaggedPackets §1.9 | yes, open head 4300cfd | yes | setups, desks, H_x, e_x, Carries and Vanish for desks |
| 2.5 | PressureLawsAndTaggedPackets §2.1 | yes, open head 4300cfd | yes | world rules; tag rule for K Galois on horizontally bounded cells; WAPI |
| 2.5 | PressureLawsAndTaggedPackets §2.4 | yes, open head 4300cfd | yes | flankFee(n) = (1 + n₁/‖n‖)/2; the flank clause with e_x − e_y ≤ flankFee·rangeLog f and the wall |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, open head 9924448 | yes | (a): sectors compact with interior, cone closed convex cut out by the faces, interior by strict inequalities; rectangles with widths > 0 |
| 2.5 | PressureLawsAndTaggedPacketsPartIV §5.11 | yes, open head 9924448 | yes | (a): under WAPI and an estate, walls at the normals and the chamber clause on positive cells |
| 2.6 | ConvexAnalysisAndDuality §1.4 | yes, main | yes | Farkas' lemma, `exists_nonneg_mulVec_eq_iff` (on main) |
| 2.6 | PressureLawsAndTaggedPackets §1.9 | yes, open head 4300cfd | yes | setups, desks, H_x, e_x, Carries and Vanish for desks |
| 2.6 | PressureLawsAndTaggedPackets §2.4 | yes, open head 4300cfd | yes | flankFee(n) = (1 + n₁/‖n‖)/2; the flank clause with e_x − e_y ≤ flankFee·rangeLog f and the wall |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head 9924448 | yes | (a): flow laws of the setup of a kit; an estate gives traffic, under WAPI |
| 2.6 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, open head 9924448 | yes | (a): sectors compact with interior, cone closed convex cut out by the faces, interior by strict inequalities; rectangles with widths > 0 |
| 2.7 | PressureLawsAndTaggedPackets §1.1 | yes, open head 4300cfd | yes | frames, slabs, cells, cuts, horizontally bounded and positive sets |
| 2.7 | PressureLawsAndTaggedPackets §1.5 | yes, open head 4300cfd | yes | worlds, proj, forward worlds, Tag, Carries |
| 2.7 | PressureLawsAndTaggedPackets §1.9 | yes, open head 4300cfd | yes | setups, desks, H_x, e_x, Carries and Vanish for desks |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes, open head 4300cfd | yes | world rules; tag rule for K Galois on horizontally bounded cells; WAPI |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, open head 9924448 | yes | (a): sectors compact with interior, cone closed convex cut out by the faces, interior by strict inequalities; rectangles with widths > 0 |
| 2.8 | PressureLawsAndTaggedPackets §1.1 | yes, open head 4300cfd | yes | frames, slabs, cells, cuts, horizontally bounded and positive sets |
| 2.8 | PressureLawsAndTaggedPackets §1.3 | yes, open head 4300cfd | yes | laws cut, intersection, unit, tandem of the projections |
| 2.8 | PressureLawsAndTaggedPackets §1.4 | yes, open head 4300cfd | yes | W(A), A_inf, ghosts, wval, branch, signal |
| 2.8 | PressureLawsAndTaggedPackets §1.5 | yes, open head 4300cfd | yes | worlds, proj, forward worlds, Tag, Carries |
| 2.8 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, open head 9924448 | yes | (a): sectors compact with interior, cone closed convex cut out by the faces, interior by strict inequalities; rectangles with widths > 0 |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head 2c122f3 | yes | prisms at (v, J), nodes (j, σ), the clause fine |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head 2c122f3 | yes | (a) branch kernels generated by the image of β(i)^n, K Galois; (d) WAPI holds |
| 2.9 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, exact reads at a depth, tests |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head 9924448 | yes | (a): flow laws of the setup of a kit; an estate gives traffic, under WAPI |
| 2.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes, open head 9924448 | yes | (a): sectors compact with interior, cone closed convex cut out by the faces, interior by strict inequalities; rectangles with widths > 0 |
| 2.10 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, exact reads at a depth, tests |
| 2.10 | PressureLawsAndTaggedPackets §2.1 | yes, open head 4300cfd | yes | world rules; tag rule for K Galois on horizontally bounded cells; WAPI |
| 2.11 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, exact reads at a depth, tests |
| 2.11 | PressureLawsAndTaggedPackets §2.1 | yes, open head 4300cfd | yes | world rules; tag rule for K Galois on horizontally bounded cells; WAPI |
| 2.11 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head 2c122f3 | yes | prisms at (v, J), nodes (j, σ), the clause fine |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, open head 2c122f3 | yes | PrismAPI holds |
| 2.11 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head 2c122f3 | yes | (a) branch kernels generated by the image of β(i)^n, K Galois; (d) WAPI holds |
| 2.12 | PressureLawsAndTaggedPackets §1.9 | yes, open head 4300cfd | yes | setups, desks, H_x, e_x, Carries and Vanish for desks |
| 2.12 | PressureLawsAndTaggedPackets §2.1 | yes, open head 4300cfd | yes | world rules; tag rule for K Galois on horizontally bounded cells; WAPI |
| 2.12 | PressureLawsAndTaggedPackets §2.3 | yes, open head 4300cfd | yes | Grading: fresh desk, merge, image, kernel, block |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 2.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head 9924448 | yes | (a): flow laws of the setup of a kit; an estate gives traffic, under WAPI |
| 2.20 | PressureLawsAndTaggedPackets §1.1 | yes, open head 4300cfd | yes | frames, slabs, cells, cuts, horizontally bounded and positive sets |
| 2.20 | PressureLawsAndTaggedPackets §1.3 | yes, open head 4300cfd | yes | laws cut, intersection, unit, tandem of the projections |
| 2.20 | PressureLawsAndTaggedPackets §1.4 | yes, open head 4300cfd | yes | W(A), A_inf, ghosts, wval, branch, signal |
| 2.20 | PressureLawsAndTaggedPackets §1.5 | yes, open head 4300cfd | yes | worlds, proj, forward worlds, Tag, Carries |
| 2.20 | PressureLawsAndTaggedPacketsPartIII §3.7 | yes, open head 2c122f3 | yes | prisms at (v, J), nodes (j, σ), the clause fine |
| 2.20 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head 2c122f3 | yes | (a) branch kernels generated by the image of β(i)^n, K Galois; (d) WAPI holds |
| 3.14 | PressureLawsAndTaggedPackets §2.1 | yes, open head 4300cfd | yes | world rules; tag rule for K Galois on horizontally bounded cells; WAPI |
| 3.14 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | yes | as in the row of 0.18 |
| 3.15 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | no, for the slopes of products (R02); yes for the rest | as in the row of 0.18 |
| 3.15 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, exact reads at a depth, tests |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes, open head 9924448 | no, for the slopes of products (R02); yes for the rest | as in the row of 0.18 |
| 3.16 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes, open head 9924448 | yes | (a): flow laws of the setup of a kit; an estate gives traffic, under WAPI |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §3.8 | yes, open head 2c122f3 | yes | PrismAPI holds |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes, open head 2c122f3 | yes | (a) branch kernels generated by the image of β(i)^n, K Galois; (d) WAPI holds |

**Checks run.** Dependency check, output: `depcheck: 131 roadmaps, 620 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check on the README as it stands: `sections: 0 finding(s) against 6b969ca4b3e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the citations of the four PressureLawsAndTaggedPackets roadmaps being read at the heads of their open pull requests (4300cfd, b8bf580, 2c122f3, 9924448). The same check on the test copy of R01 read SimultaneousArithmeticRealizationPartII at dedb123 as well and reported only the control citation.

**Supplier additions.** The plan's two entries are written as sections of this roadmap, 0.18 and 0.19 (a calculus of reels) and 2.20 (tags on subcells), each with the sentence saying where it belongs (PressureLawsAndTaggedPacketsPartIV Layer 2, PressureLawsAndTaggedPacketsPartIII Layer 4). Both homes are roadmaps still in pull requests, so stating them here is what the rule asks. Neither home states them at its head: §2.2 there has residuals, flights and traffic but no script, scripted reel, extension, promotion or upgrade, and §4.9 there has no statement on subcells. The README has no gap token and no "must provide" line.

**Ownership.** Searched main and the open heads by object for scripted reels, the credit floor, grafted clocks and multi-scale attachments, haze and grazing, the dye property and the initial supply: the only other roadmap that states any of it is SimultaneousArithmeticRealizationPartII §2.4(c), the flight case of the cold bound of 0.18(c), which Scope and ownership already cites. SimultaneousArithmeticRealizationPartIV, later in the merge order, cites 1.4, 2.7(c), 2.12, 3.13 and 3.16(b) with the ids this README carries.

**Statuses.** Compared with the library at the cited files: Credit.floor (hypotheses μ ≤ B and tightness only, as 1.2(f) says), Extension, Script, Play, OpenScript, Scripted and Script.augment (0.18), Coin, Chart.Colors and tariff (1.4(a)), Dye and dye (2.11(b), (c), under WAPI, PrismAPI and a Galois field), Starts, Initial, room and tagTrim (3.13). Each agrees with the README's statement.

Filed text: 17 sections compared, with the six opening paragraphs (scope, deep terms, statuses, what is owned elsewhere, notation, reel vocabulary) of board issue 41549; departures: none. The row `corrected: F01` of the last repair (the route of 2.10(g)) was checked against that finding: the filed route's modulus bound fails at w = 0.1, η = 2 (⌈0.4⌉ = 1 > 0.8), the new case split is sound, and the statement of (g) is unchanged. The filed citation of "Part II §4(b)" for inlets and traffic is carried to PressureLawsAndTaggedPacketsPartIV §2.2 and §2.3(a), where SimultaneousArithmeticRealizationPartII itself now places the notion; the Conventions table says so.

Source independence: 12 passages compared with 2 sources (seven of OAI26TSF behind items 1–4, 6, 8 and 10 of 3.17, five docstrings of OAI26lib beside 0.18, 1.4(a), 2.11(b), 3.13(a) and the Conventions on SKUs), none shared beyond forced formulas; largest share OAI26lib, on the Locators line of 19 of 20 sections; it is a set of Lean files with no table of contents, the sections follow the import order of its folders, which the needs lines force (1.3 needs 1.1 and 1.2, 2.11 needs 2.8 to 2.10, Layer 3 needs 2.11 and 2.12), and against OAI26TSF the order differs (short representatives of Section 8.3.5 precede Theorem 8.40 there and follow the realization here): independent.

Research link: The three headlines are steps of the proof of Theorem 9.27 (simultaneous arithmetic realization) of OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields* (2026), whose formal assemblies reach the finiteness of Ш, the rank formula and the central-line statement; README Summary and OAI26TSF Theorems 8.40 and 9.27, Section 9.5.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the headlines and all central notions are carried by the OpenAI mathematics collection (openai/math, lean/OAI/NumberTheory, commit 25d68c0), unrefereed, which meets the tests of published mathematics, personal mathematics and importance and fit. Field: mathematics (arithmetic of number fields). No cited author or owner matches the pull request's author.

## Not verifiable

- The sections of ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII and SimultaneousArithmeticRealization cited in the Dependencies paragraphs and at the claims: these roadmaps have no text on main or in an open roadmap pull request, and I did not re-read their board drafts this round (C01). Statements that rest on them (feet, liveness, entropy at a foot, typed signals, the angular projection, houses, far targets) were checked only for internal consistency and, where possible, against the library.
- The statuses "proved in the collection's Lean development": the library was read as text, not built. I confirmed that each named declaration exists in its file and, for the sixteen listed under Statuses, that its statement is the README's.
- The T2 routes (0.18, 0.19, 1.1(b), (c), 1.2(b)–(e), 1.3, 1.4, 2.6(b), 2.8(c), 2.10(c)–(e), (g), 2.11(a), 2.12) name the library's steps; I checked that the steps exist and that each cited supplier clause is stated, not the detailed proofs.

## Source issues

- none

## For the human reviewers

- Licence: the roadmap restates a machine-written Lean library and manuscript (openai/math at 25d68c0, Apache-2.0 by its LICENSE files, no copyright line in the Lean files); `Suggested.lean` declares nothing, so no declaration is adapted from it.
- Three suppliers (ActivationOfProjectedProducts, its Part II, SimultaneousArithmeticRealization) exist only as board targets or submitted designs; the package cannot put their sections on its needs lines until they have pull requests (C01).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "66a97f32a1b232bf68f84d635e3acf68fe2b1aaa", "job": "RT-SimultaneousArithmeticRealizationPartIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
