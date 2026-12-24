<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44519#issuecomment-8033047951 -->
Review (claude) of 1063d8b

Verdict: needs_changes

**Source independence:** 16 passages compared with 2 sources (the ten items of 3.17 with OAI26TSF; six definitions and statements with the docstrings of OAI26lib), one clause sharing 17 consecutive words (C02), none other above seven; largest share OAI26lib, on the locator line of 18 of 19 sections; contents compared with OAI26TSF (the library is a tree of files with no table of contents): independent, the roadmap treats Theorem 8.40, then Section 8.3.5, then Section 9.5, and its layers are split by the mathematics.

**Research link:** The headlines are steps toward the realization theorem (OpenAI 2026, OAI26TSF Theorem 9.27), which the README's Summary names as a step of the collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README and OAI26TSF pp. 196, 260.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test, failed because both sources are the unrefereed OpenAI collection (preprint and Lean library, commit 25d68c0, read); the library declares all four headlines. Field: number theory. Authors: OpenAI, none matching the roadmap's author. Fit: serves Part V's realization theorem.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) Four suppliers are not in the merge order, and their citations are written so that no check reads the edge to them

   A roadmap consumes only roadmaps earlier than it in the merge order, and the order is built from the needs lines. ActivationOfProjectedProducts, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealization and SimultaneousArithmeticRealizationPartII are not in the merge order, not on the content repository's main branch and not open roadmap pull requests: each exists only as a design submitted on the board and not yet accepted. The README cites them on its needs lines 99 times (35, 32, 28 and 4 citations), every time without a section sign ("ActivationOfProjectedProducts 4.11"; the Conventions, under "The suppliers' numbering", announce the form). The dependency check therefore reads none of these edges: it reports "checked as if placed after PressureLawsAndTaggedPacketsPartIV" and 0 problems, and the section check lists only the four PressureLawsAndTaggedPackets roadmaps as read. I rewrote the 99 citations with the sign on a scratch copy: the section check then gives 99 lines "UNRESOLVED: … no roadmap has that name", and the dependency check still places the roadmap after PressureLawsAndTaggedPacketsPartIV. So nothing orders this roadmap after four roadmaps on which every section of Layers 1 to 3 rests, and a later change to one of their section numbers would break a citation here without any check reporting it.

   The citations themselves are sound: I opened the four submitted designs and found every cited section, with the clause used (the table under "Verified sound"). The smallest change is to the form: write the sections of the four roadmaps with the roadmap's full name and a sign on the needs lines and in the Dependencies paragraphs (`ActivationOfProjectedProducts §§1.2 and 2.4`, `SimultaneousArithmeticRealization §3.12`), as the same lines already do for PressureLawsAndTaggedPackets and its parts, and drop the sentence of the Conventions that announces the unsigned form. That form resolves once the four designs are accepted and stand in the merge order before this roadmap; until then no form passes both checks, which is a matter of the order of acceptance and is put to the human reviewers below.

2. **F02** (P2) The passage of tags to subcells, planned as an addition that belongs to PressureLawsAndTaggedPacketsPartIII, is clause 2.5(e) and not a section of its own

   The plan declares two statements that belong to other roadmaps and are stated here because their owners are still pull requests. The calculus of reels stands in sections of its own (0.18, 0.19). The second, "tags pass to subcells", is clause (e) of 2.5, with the sentence that it belongs with the branch kernels of PressureLawsAndTaggedPacketsPartIII Layer 4 (line 299); the plan's entry names as its section the whole of "Layer 2: integer letters with Witt tags". A statement planned for another roadmap has to stand in a section of its own, so that the package can record it under one id and its owner can later take it over by a move. As it stands the move would split a section, and the needs line of 2.5 carries PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9 for all five clauses, although the Conventions say that 2.5(a)–(d) hold over every number field and use no prism: an implementer of haze and walls is scheduled behind the branch kernels for nothing.

   The smallest change: give the statement a section at the end of Layer 2 with the next free minor id (2.20, say "Tags on subcells"), holding the statement and route now under 2.5(e), the sentence on where it belongs, and its own needs line (PressureLawsAndTaggedPackets §§1.3, 1.4 and 1.5; PressureLawsAndTaggedPacketsPartIII §§3.7 and 4.9). Clause 2.5(e) keeps its letter, as the family cites it, and reads "this is 2.20"; 2.7(e), 2.8(d) and 2.5's own Dependencies cite 2.20; the needs line of 2.5 loses the two PartIII sections; and the plan's entry names the new section. No statement changes.

**Summary.** The design needs changes, on two points of supply and none of mathematics. Four of its nine supplier roadmaps are not in the merge order, and their 99 section citations on the needs lines are written in a form that no dependency check reads (R01); and one of the two statements it plans for another roadmap is a clause inside a section instead of a section of its own (R02). Every sampled statement agrees with the formal library at its locator, the inequalities among the dial's scales were recomputed, and every cited supplier section was opened. There are six small corrections and two format notes, none blocking.

## C01 — In 0.18 the reel y is placed on (Ω′, β), but a play and a scripted reel need y on the space of x

The standing sentence of 0.18 (line 68) takes "x a reel on (Ω, α) and y a reel on (Ω′, β)" for all the definitions that follow. A play equates the configuration of a shot of y with that of a shot of x plus a pull-back along port_x, and "scripted" asks port_y = f ∘ port_x: both compare objects on the space of y with objects on the space of x, so they only make sense for Ω′ = Ω. The filed text has "x on (Ω, α) and y on (Ω, β)" for plays and scripts and (Ω′, β) only for extensions, and so does the library (OAI26lib DT/Extension.lean line 95 fixes `y : Reel C Ω β` for the section on scripts; line 24 has `Reel C Ω' β` for extensions). Say that y is on (Ω, β) in the bullets on plays, open scripts and scripted reels and in (b) and (c), and on (Ω′, β) in the bullet on extensions and in (a).

## C02 — Item 1 of 3.17 gives the manuscript's clause nearly in the manuscript's words

Item 1 of 3.17 (line 647) describes clause (2) of Theorem 8.40 with a run of 17 consecutive words that the manuscript also has (OAI26TSF lines 9756–9757), from "steps and places" to "the input heights". The statement is short and its content is fixed, but the comparison would lose nothing as a formula in the roadmap's notation: `Σ over steps and places v of n_v·saving ≤ Σ of the heights of the inputs`. The other nine items share at most seven consecutive words with the manuscript.

## C03 — The planned Lean statements are mostly not headline theorems

The Conventions (line 59) plan seven statements for the Lean file. Only the credit floor 1.2(f) is one of the four headline theorems of the Summary. The clock identities of 1.1(a), the shims of 2.8(e), the fee of 2.6(d), the short representatives of 2.10(a) and the slacks of 3.13(b) are identities and inequalities on real numbers or on maps ℕ → ℝ, with the dial's inequalities as hypotheses: statements on free variables whose conclusion is algebra on their hypotheses, which the package review treats as padding. The package would do better to state the credit floor, and to say in the module docstring that the other three headlines are not statable because reels, traces, studios and theaters are carriers of other roadmaps; the cone lemma behind 2.6(a) could stay if the author wants a second statement, since it is a real consequence of Farkas' lemma.

## C04 — The Check of 2.12 speaks of the types of a stock, and 2.12(a) of images of a station, neither of which the README defines

Type_x(K, f) is defined for a station x (Conventions, "Studios and the angular calculus"; ActivationOfProjectedProductsPartII 1.2). The first Check of 2.12 (line 522) passes "every type of the stock to its promotion", but a stock need not be ready, so it has no types: say "for a station x and its promotion". In 2.12(a) (line 500) types pass to "flights, residuals, images and upgrades of a station (0.19)", and 0.19 defines no image; in the library it is the flight along the map onto the range at the configuration 0 (ANG/Inherit.lean, imageSt). Say so in one clause.

## C05 — "Upgrade" has a second meaning in a supplier, which the list of words with other meanings omits

0.19 defines the upgrade of a reel x at a configuration T. PressureLawsAndTaggedPackets §2.9 defines Upgrade(x, y, prev, c) for desks, a different notion, and the paragraph "Words with other meanings" already separates Fit and Good from the predicates of that section and the next. Add the upgrade to it.

## C06 — The flight case of the cold-price bound is already a clause of a supplier

The route of 2.12(a) derives "flights have lower cold prices" from 0.18(c) and 0.19(b). SimultaneousArithmeticRealizationPartII 2.4(c) states that case (the cold price of U on the flight of x along f is at most that of U ∘ f on x), with the library's file as its source. The two do not conflict, since 0.18(c) is the general statement for scripted stocks; but Scope and ownership should say in one sentence that the flight case is stated there and follows from 0.18(c) with 0.19(b), so that a reader does not take them for two owners.

## N01 — Three sentences describe the state of the repository

"… stated here because that roadmap is not on the content repository's main branch" (Layer 0, line 64; 2.5, line 299; Scope, lines 679 and 681), and "a later revision of PressureLawsAndTaggedPacketsPartIV that adds it …", will be out of date when the owners merge. The sentence that says where each statement belongs is enough.

## N02 — The letters c and d change roles between 1.3 and 1.4

In 1.3 a mounting has charts c ⊆ d and the statement holds eventually along d; in 1.4(b) the eventual chart is called c, and the route's "f using c" refers to the smaller chart of 1.3. One clause in the route of 1.4(b) ("with the chart d of 1.3 written c") would spare the reader the check; the library's cold descent is from the larger chart (LX/Issue.lean, Mount.colors).

## Verified sound

**Gates.** Dependency check on the design as it stands:

    candidate: SimultaneousArithmeticRealizationPartIII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIV (the intake inserts it when its design is accepted)
    depcheck: 116 roadmaps, 521 edges, 0 problem(s)

Section check on the design as it stands:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
    sections: 0 finding(s) against 04518f14cd8d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD or CYCLE line; neither check reads the four family suppliers (R01). This lane does not elaborate Lean, and a design has no Lean file.

**Locators, sampled sections (15 of 15) and the rest.** Every declaration named on a locator line of the README exists in the named file of OAI26lib at commit 25d68c0 (over 60 files, every name searched; those a first search missed are declared inside a namespace). For the fifteen sampled sections I read the declarations' signatures and compared hypotheses and conclusions:

- 0.18: DT/Extension.lean, Extension (surjective f; H and budget in every ready context), Extension.trans, Extension.cap (ready x, y), Extension.H (rolls), OpenScript.price, OpenScript.le_duet (z placed at depth, augment, fee subtracted), Scripted.budget (rolls, z ready), Scripted.cold (stocks, good T), Scripted.extension. Agrees, apart from C01.
- 0.19: Stock.attach, Stock.rebase (the library asks d(r·κ) = r·d(κ) for all r and uses it for r ≥ 0 only), Stock.flight, flight_scripted, Stock.flight_ext, Stock.residual_price, Stock.promote, promote_e, promote_ext, promote_bound (d ≥ 0), upgrade_e, loss_nonneg, Ready.upgrade_cap, inlet_left (Ω′ nonempty), inlet_pi, Estate.forward (under WAPI). Agrees.
- 1.1: LX/Graft.lean and LX/Multi.lean; Booked has exactly the twelve clauses of the README (depth homogeneous for all real r, cue for r ≥ 0); price and duet as stated. Agrees.
- 1.2: LX/Blank.lean, Credit.floor (its proof reads only μ ≤ B and tightness, as the README says of (f)), Roll.budget_void, Ready.ht_void, Stock.blank, Echo (five fields), Iso.echo, price_screen; LX/Mirror.lean, echo, ht (sound chart within s), rate_eq. Agrees.
- 1.3: LX/Print.lean, block (cue at manifestAt(origin), charge offset·Z, depth back, out f ∘ emb_c), Mount (eight fields), Good.mount, Mount.book; LX/Issue.lean, basis_cold (equality for the emission), bound, rate, price, height; LX/Pairing.lean, joint, coin. tap(f) is exact(0, f) (default depth 0), as the README writes it. Agrees.
- 1.4: LX/Coin.lean, Coin (six fields), Chart.Colors; LX/Cash.lean, Good.mint, mint_range, H_wrap, H_le, Q_le, H_roster, H_ctx, H_seat; LX/Cast.lean (WAPI and an estate); LX/Tint.lean; LX/Refine.lean, value_pair, Coin.post. Agrees.
- 2.6: MK/Wall.lean, hue_walls (the inclusion in the stated direction), rims, castwalls; MK/Broad.lean, tilt_ok (fee ≤ 1/u), broaden. Agrees.
- 2.8: ANG/Shade.lean, Grazes; ANG/Grazes.lean; ANG/Paint/Trim.lean, Shim, separate, trim_signal; ANG/Paint/Pmix.lean, pmix, shim_inside, Inky, pmix_inky; ANG/Paint/Fresh.lean, Inky.discard, Inky.wash. Agrees.
- 2.9: ANG/Shade.lean, Shade (eight fields); ANG/Shaded.lean, mono, zero, neg, add (each at a foot), Clear.shade (PrismAPI, Galois), finsum. Agrees.
- 2.10: ANG/Spill/Cut.lean, fits.mod_eq, fits.rangeLog, spill_mod, spill_fee; ANG/Raw/Short.lean, Tilt, spillage, short; ANG/Spill/Recede.lean, recede, recede_key; ANG/Spill/Peel.lean, peel_path (0 < n ≤ 2#ι); ANG/Spill/Dress.lean, dress. Agrees.
- 2.11: ANG/Spill/Dyed.lean, dyed (every hypothesis of (a), for a studio on any nonempty ι); ANG/Dye.lean, Dye; ANG/DyeTheorem.lean, numbers, dye. Agrees.
- 2.12: ANG/Inherit.lean, Hue.lower, colored_block; ANG/Paint/Coin.lean, pay_tint; ANG/Paint/Mint.lean, mint_shaded′; ANG/Paint/Seat.lean, Clear.seat, Flake.seat; ANG/Paint/Fuel.lean, fuel_flake. Agrees.
- 3.13: GT/Start.lean, Starts, Initial; GT/Room.lean, room, tagTrim, room_end (b ≤ 1), tagTrim_skip, room_skip, unpack. Agrees.
- 3.14: MK/Pallet.lean, Pallet, InStock, base_ge, recover_inj, lanes, width; MK/Source.lean, CheapSource, axes, source (WAPI, a house). Agrees.
- 3.16: MK/Pool.lean, unit, total, Pool, cost_total, rate_total, starts (WAPI, traffic), pool; MK/Initial.lean, initial (WAPI, PrismAPI, a house). Agrees.

The manuscript locators of 3.17 and the References were read in OAI26TSF: Section 8.3.4 on p. 191, Section 8.3.5 on p. 192 with "Using the same representatives for all moduli" on p. 193, Theorem 8.40 on p. 196 with "Realization" on pp. 196–197, Theorem 9.27 on p. 260, Section 9.5 on p. 262 with its passages on pp. 263, 267 and 268. All ten items of 3.17 describe what stands there. The author flagged no locator as unverified.

**Pinned libraries.** `geometric_hahn_banach_compact_closed` and `geometric_hahn_banach_closed_point` (Mathlib, Analysis/LocallyConvex/Separation.lean); `IsClosed.add_left_of_isCompact` (the additive form of `IsClosed.mul_left_of_isCompact`, Topology/Algebra/Group/Pointwise.lean); `ZMod.valMinAbs`, `ZMod.valMinAbs_spec` (Data/ZMod/ValMinAbs.lean); `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean); `Real.log_le_sub_one_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean); `Matrix.exists_nonneg_mulVec_eq_iff` (Tau Ceti, Geometry/Convex/Cone/Farkas.lean, over a linearly ordered field). All exist at the pins with the statements the README gives. No tight credit, script of reels, haze or shade exists in Mathlib or Tau Ceti.

**Adversarial table** (sampled sections, headlines, and the section R02 touches).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.18 plays and the bound (b) | zero script (0, 0, 0) on x = y; y on Ω′ ≠ Ω | play κ → κ: configuration + pull(0), charge + 0; bound price ≤ price − 0. For Ω′ ≠ Ω the play equation has a configuration on Ω′ on one side and on Ω on the other | sound for Ω′ = Ω | C01 |
| 0.19(c) promotion | d = 0; residual along the identity | d = 0: price(x, rec(0, id) + T) − 0 = price(x, T), the "in particular" (library: Stock.send_zero); residual: H(id) = 0, promotion: slope e(x) | consistent | none |
| 0.19(a) rebasing | hypothesis for r ≥ 0 against the library's all r | additivity gives d(−κ) = −d(κ), so the two hypotheses are the same | consistent | none |
| 1.1(a) for every horizon | n = 0, 1; P = {κ(1) ≥ κ(0)²}; h = atTop | graft_0(σ, κ) = κ; P(graft_1(σ, κ)) is κ(0) ≥ σ(0)², eventually true in κ for each σ; along atTop P fails (c(1) = a(1), c(0) large) while the iterated form holds, so atTop violates (a). Induction step redone with tick(h) = h applied to P and to σ ↦ (eventually in κ, P(graft_(n+1)(σ, κ))) | true for every horizon | none |
| 1.2(f) credit floor (headline) | ℕ, B = 0, μ = −1, r = 0; the trivial monoid; additive B | hypothesis 0 ≤ 0 holds, conclusion 0 ≤ −1 fails, tightness fails (0 < n(−1 + ε) − 1 is false for ε < 1). Trivial monoid: tightness with μ ≤ B gives n(μ(0) + ε) > 0 for every ε, so μ(0) ≥ 0, and r ≤ 0 ≤ μ(0). Induction step: (n + 1)r + μ(z) ≤ r + B(nx + z) ≤ B((n + 1)x + z) | true; tightness needed | none |
| 1.3(b) | sign of the depth; T = exact(1, id) | library depth = −D·origin with origin = −2w: 2D·w ≥ 0; tariff(d₀, exact(1, id)) = H(id)·D/Z = rate ≤ H_τ(X, f) | consistent with (ii) | none |
| 1.4(b), (d) (headline) | constant f; (g, k) = (id, constant) | H = 0, rate 0, height 0 by 1.2(b); rate ≤ rate + 0 | consistent | N02 |
| 2.5(c) walls give haze | the route, step by step | C − D closed and 0 ∉ C − D; p = t·dir(s) ∉ C − D for small t; on a piece with all r(mom q) < b, r(mom q + p) < b + r(p) < 0, so mom q + p ∈ cone(K): the piece is empty; b > 0, so the cuts are cuts | route complete | R02 concerns (e) only |
| 2.6(d) broadening | u = 1; u = 0.1; 𝒩 = ∅ in (a) | (1 − 1/√2)/2 = 0.146447 = 1/(2·1.414214·2.414214) ≤ 1/(4u) = 0.25; u = 0.1: 0.450248 ≤ 2.5; ∅ cuts out all of Mom, in no cone | consistent | none |
| 2.6(a) Farkas | K = [−1, 1], q = −e_∗ | q = ½(e₁ − e_∗) + ½(−e₁ − e_∗), λ ≥ 0; the alternative y gives p = −y with r(p) ≤ 0 and q(p) > 0 | consistent | none |
| 2.8(b), (e) | δ = 1; δ = 0.9; δ = ½; the offsets | δ = 1: 0 < a_i < 0; δ = 0.9: e^1.8 = 6.049647, (1 − δ)e^(2δ) = 0.604965 < 1; δ = ½: e/2 = 1.359141 ≥ 1; u + v = v′, f ≤ M < u, f(q) < u′ − M = v | (e) needs δ ≤ ½ | none |
| 2.9(a) | zero shade; sum over I = ∅ | side 0, fee 0, H_τ(X, 0) = 0; the empty sum is the ideal 0 with side 0 and fee 0 | consistent | none |
| 2.10(a) | m = 4, η = 2; m = 1, η = 1; m = 2, w = 1 | six integers, log 6 = 1.791759 ≤ 1.886294; x − ȳ ∈ {−1, 0, 1}, log 3 = 1.098612 ≤ 2; 1 ≡ −1 mod 2 with 1 ≠ −1 | 2w < m needed | none |
| 2.11(c) dye theorem (headline) | the chain of constants | 2#Axis = 2(d + 6) ≤ 3d for d ≥ 12; 2#Axis·300300 ≤ 900900·d ≤ 10⁶·d; (4/ε + 8)·ε^100100 ≤ ε^100098, times (1/ε)² gives ε^100096 ≤ ε^100000; N/2 ≤ 1/(2ε), so e^(1/ε + N/2) ≤ e^(2/ε) | holds from the dial's inequalities (SimultaneousArithmeticRealization 2.7) | none |
| 2.12(c) | #I = 1, fee 0 | rate(d) ≥ H_τ(X, f) | consistent | C04 |
| 3.13(b), (c) | N = 10⁶; b = N^10; k = 2, z = −2 | room(1, 2N − 1) ≤ 3N^10/4; room(N^10, 0) > N^10; 1 + e^(−(N⁸ − N⁶)) ≤ 1 + ε^16 ≤ e^(ε^16); the residue of −2 in ℤ/4 is 2 | hypotheses needed as stated | none |
| 3.14(b), (c) | the fee of the source | exponent of s: −1 + 20 − 2 − 1 = 16; 2s^16 ≤ s^10 ≤ s^10·base, base ≥ n/G ≥ 1 | consistent | none |
| 3.15(b), (d) (feeds the headline) | the factor; the rate for both signs of A.e − 1/(4N) | g + (1 − g)s^10 + 6b₀ ≤ 8s^10 ≤ s⁹, times s^(−3) is s⁶ ≤ s⁵; xCap − val = (1 − (1 − g)(1 − s^10))·xCap; if A.e ≥ 1/(4N) use raw ≤ (1 + s^10)·base·#r·λ, else raw ≥ base·#r·λ; both give the bound from A.e·s^10 + s^10 + 2s⁵ ≤ 1/(4N) | consistent | none |
| 3.16(a), (c) initial stock (headline) | one colour, one slot, one lane | Σ unit = (n/ρ)·#r·2N·ω(c) = n·#r·2N·W = E(r); pile height ht(desk)/Z(w) ≤ A.h and rate e(desk)/E(w) ≥ A.e − 1/(4N) | consistent | none |

**Supplier citations.** Every section cited on a needs line exists where cited, read at the head of each supplier (the five signed suppliers through their pull requests or main, the four family suppliers through their submitted designs). The clauses the routes use were opened, among them:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.18, 0.19, 1.1 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | horizons with tick(h) = h, light maps, reels, rolls, stocks, credits with tightness, estates under WAPI, inlets, residuals, flights, traffic |
| 0.19, 2.6, 2.10, 2.12 | PressureLawsAndTaggedPacketsPartIV §2.3 | yes | yes | (a): flow laws, an estate gives traffic |
| 2.5, 2.6, 2.8 | PressureLawsAndTaggedPacketsPartIV §§5.10, 5.11 | yes | yes | 5.10(a): cone cut out by the faces, rectangles with full widths w; 5.11(a): walls and the chamber clause |
| 2.5, 2.8, 2.11, 3.16 | PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8, 4.9 | yes | yes | 4.9(a) for a prism at (v, J), 3.8 and 4.9(d) unconditional |
| 2.5, 2.6 | PressureLawsAndTaggedPackets §§1.1, 1.3, 2.4 | yes | yes | cuts with c ≠ 0 if 0 ∈ U; the unit law; flankFee and the wall clause |
| 2.6 | ConvexAnalysisAndDuality §1.4 | yes | yes | Farkas' lemma, realised by the pinned Tau Ceti |
| 1.2–1.4, 2.9, 2.10, 3.15 | ActivationOfProjectedProducts 1.2, 2.4, 3.7, 3.8, 4.9, 4.11, 5.12, 5.13 | yes | yes | 1.2(a), (b), (i), (ii); 2.4(h); 3.7(a), (b); 3.8(d); 4.9(d); 4.11(c), (d); 5.12(c); 5.13(c) |
| 2.6, 2.9, 2.10, 2.12, 3.15 | ActivationOfProjectedProductsPartII 1.1–1.3, 2.6, 2.9, 3.10–3.12, 4.15, 4.16 | yes | yes | 1.1(b); 1.2(c); 1.3(c); 2.6(a)–(c); 3.10(b); 3.11(a), (b); 3.12(d); 4.15(a)–(c); 4.16(c), (e) |
| 2.7, 2.11, 3.13–3.16 | SimultaneousArithmeticRealization 2.7–2.10, 3.12, 3.13, 3.15, 5.18, 5.19 | yes | yes | the dial's inequalities; In, Short, TrueOn, Fit, Supply; lift; houses under WAPI; the source box, λ, m_Z, Good; 5.19(c) |
| 3.13, 3.15, 3.16 | SimultaneousArithmeticRealizationPartII 2.3, 2.5, 3.7 | yes | yes | 3.7(c) with val carrying D/Z and the term 6b·xCap |

The plan's prerequisites agree with the README's needs lines target by target (19 targets).

**Planned additions.** `calculus-of-reels`: its supplier is this roadmap, the statement stands in sections 0.18 and 0.19, which say that it belongs with PressureLawsAndTaggedPacketsPartIV Layer 2; that roadmap is a pull request and its §2.2 defines reels, residuals, flights and traffic but no script, extension, promotion or upgrade (searched). `tags-on-subcells`: R02; PressureLawsAndTaggedPacketsPartIII §4.9 has no such clause (read).

**Duplication.** A search of the roadmaps on main and at the open heads for scripted reels, the credit floor, haze, the dye property, the cash-out script and multi-scale attachments found no other statement of them.

Overlap check: read PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartIII, PressureLawsAndTaggedPacketsPartV, PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPacketsPartXII (the list of open roadmaps closest in vocabulary; the other two lists are empty); residuals, flights and traffic: PressureLawsAndTaggedPacketsPartIV §2.2, recalled here as such; nothing else shared. Among the suppliers, SimultaneousArithmeticRealizationPartII 2.4(c) states the flight case of 0.18(c) (C06).

Downstream use: 1.4(b), realization of a live signal (used by SimultaneousArithmeticRealizationPartIV), 9 clauses: trace and foot → ActivationOfProjectedProducts 3.6, 3.7; live → 3.8; eventually along charts → 1.2; station → PressureLawsAndTaggedPacketsPartIV §2.2; rate and H_τ → ActivationOfProjectedProducts 1.2(a), 4.11; tariff and p_τ → Conventions, 3.7; spectators → 5.13 with 4.9; savings and root heights → 3.6, 1.2(a); cold descent → 1.4(a).

Downstream use: 2.11(c), the dye theorem (used by SimultaneousArithmeticRealizationPartV), 10 clauses: dial and Axis(d) → SimultaneousArithmeticRealization 2.7, 1.1; studio → ActivationOfProjectedProductsPartII 2.6(a); WAPI → PressureLawsAndTaggedPackets §2.1; PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.7; estate → PressureLawsAndTaggedPacketsPartIV §2.2; clear letters, flakes, stroke → 2.7(b); grazing → 2.8; rectangle → PressureLawsAndTaggedPacketsPartIV §5.10(a); shaded → 2.9; N, ε → SimultaneousArithmeticRealization 2.7.

Downstream use: 3.16(c), the initial supply (used by SimultaneousArithmeticRealizationPartV), 7 clauses: theater → SimultaneousArithmeticRealization 2.9; house → 3.15(d); item → 3.12(b); shard and Pair(r) → 2.8; pile → SimultaneousArithmeticRealizationPartII 2.5(a); lift → SimultaneousArithmeticRealization 3.13(a); costume → 2.7(c).

No Lean file exists at the design stage; the three statements above are not statable at the pins, since their carriers belong to other roadmaps.

**Completeness.** Every section has its hypotheses, a locator line, a status and a needs line; every layer ends with Examples and Dependencies, and the Dependencies say which clause needs what. The Checks of every section and the four witnesses of the Conventions were evaluated and are true (the design counts 33), and each separates the definition from a named wrong variant; the Check "A root symbol" of 1.4 rests on a Check of ActivationOfProjectedProducts 4.11 that I did not recompute. The layers are the roadmap's own: Layer 0 is forced below Layer 1 (1.1 needs 0.18 and 0.19), Layer 2 needs 1.4 through 2.7 and 2.12, Layer 3 needs 2.6 to 2.12.

Source independence: 16 passages compared with 2 sources (the ten items of 3.17 with OAI26TSF; six definitions and statements with the docstrings of OAI26lib), one clause sharing 17 consecutive words (C02), none other above seven; largest share OAI26lib, on the locator line of 18 of 19 sections; contents compared with OAI26TSF (the library is a tree of files with no table of contents): independent, the roadmap treats Theorem 8.40, then Section 8.3.5, then Section 9.5, and its layers are split by the mathematics.

Research link: The headlines are steps toward the realization theorem (OpenAI 2026, OAI26TSF Theorem 9.27), which the README's Summary names as a step of the collection's formal proofs on zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README and OAI26TSF pp. 196, 260.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics test, failed because both sources are the unrefereed OpenAI collection (preprint and Lean library, commit 25d68c0, read); the library declares all four headlines. Field: number theory. Authors: OpenAI, none matching the roadmap's author. Fit: serves Part V's realization theorem.

Filed text: 24 sections compared (17 numbered sections and 7 unnumbered paragraphs of board issue 41549); departures: none.

On the filed text: the filed "Part II §4(b)" (inlets, traffic) follows its text to PressureLawsAndTaggedPacketsPartIV §§2.2 and 2.3(a), where the definitions of inlets and traffic stand, and the design's report says so; statuses are carried as filed; the additions (Layer 0 made precise, 1.1(a) for every horizon, 1.2(f), 2.11(a) for any nonempty ι, 2.11(d), 3.16(c)) were checked above and are true.

## Not verifiable

- Nothing was built: the library was read as text, so "proved in the collection's Lean development" was checked as "a declaration with a closed proof term stands in the file", not by elaboration.
- The four family suppliers were read as submitted designs, which may still change before they are accepted.
- Ownership against open pull requests was checked by search over the open heads and by reading the five closest roadmaps, not by reading all open roadmaps.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Order of acceptance: ActivationOfProjectedProducts, its Part II, SimultaneousArithmeticRealization and its Part II are submitted designs, absent from the merge order. This design cites them 99 times on needs lines; it can pass the section check only after they are placed.
- Ownership: PressureLawsAndTaggedPacketsPartIV §§2.3(c) and 5.11 speak of a reel "promoted to a ready reel", while promotion is defined only in this roadmap's 0.19. A maintainer may prefer the calculus of reels in that roadmap.
- Licence: both sources are the openai/math repository, recorded as Apache-2.0 and machine-written; the README restates the library's definitions closely by necessity. No sentence of a source is reproduced beyond the clause of C02.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1063d8b08dd5a736a0bac69302d9d038f1377728", "job": "REV-DESIGN-SimultaneousArithmeticRealizationPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
