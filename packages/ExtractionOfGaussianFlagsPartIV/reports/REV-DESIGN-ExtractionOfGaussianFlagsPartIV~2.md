<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46403#issuecomment-8093569403 -->
Review (claude) of 365af61

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources (the eight comparisons with OAI26TSF at their paragraphs; six definitions with the docstrings of OAI26lib in Drag, Brake, Pivot, Float, Produce and Fields), none shared beyond the three-word term "midpoint concavity gap"; largest share OAI26lib, 22 of 33 locators; contents compared with OAI26lib (a file tree with no order of its own) and with OAI26TSF §13.2.5, whose four paragraphs treat in turn what Layers 2–5 treat, in an order the needs lines force except between Layers 3 and 4, while Layers 0, 1 and 6 have no counterpart there: independent.

**Research link:** 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the README's Summary says feeds the collection's assemblies on Tate–Shafarevich groups and on elliptic L-functions; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and on OAI26TSF §13.2.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26TSF and OAI26lib (OpenAI Math Release, unrefereed; openai/math at 25d68c0, read), which carry 5.19(b) and 6.20; 0.21, 0.22 and the lattice Fano inequality generalise Shoal, stop and Two.fano by the same proofs. Field: mathematics. Author names: none match.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The design is accepted: the one finding of the first round (2.6(b)) is repaired in the filed form, the eleven smaller remarks are all applied, and nothing I recomputed in the repaired passages, in the fifteen sampled sections or in the headline chain is false. There are two small corrections (a needs line that omits the section defining d₁, and one sentence of a Check in 5.18) and one format note, none blocking. No Lean file exists at the design stage and this lane does not elaborate.

## C01 — The needs line of 1.1 omits the section that defines d₁ and tr

The statement of 1.1 uses d₁ in (a) (the last clause) and in the grading bill of (b), and its route uses tr; both are defined in HyperfiniteLengthCategoriesPartIV §2.7 ("Trace, distances and leakage": tr X = lift(X, dim), d₁(X, Y) = over(X, Y) + over(Y, X)), which I opened in that design. The opening of Layer 1 names §2.7 for them, but the needs line of 1.1 lists HyperfiniteLengthCategoriesPartIV §§1.4, 2.5, 2.6, 3.9 and 3.10 only, and so do the layer's Dependencies, the list "From TauCetiRoadmap.HyperfiniteLengthCategoriesPartIV" in the supplier contracts and the plan's prerequisites of 1.1. A scheduler reading the needs lines would start 1.1 (and through it 3.8, whose dragFee is an average of d₁) without that section. Add HyperfiniteLengthCategoriesPartIV §2.7 in those four places. This is the pattern of the first round's remark on the needs of 4.12 and 4.14; I found no other instance in the sampled sections.

## C02 — One sentence of the first Check of 5.18 gives a formula and then contradicts it at a = ∅

The Check "The reset changes only pairs with the empty mask" says that for b = ∅ the change is D(X(a), X(∅)) − D(X(a), 0), "which for a = ∅ is D(X(∅), X(∅)) − D(0, 0) = 0". At a = ∅ the displayed formula would read D(X(∅), X(∅)) − D(X(∅), 0) = −D(X(∅), 0), which is not 0 in general; the value 0 that the sentence then gives is the right one, because reset(∅) is the zero family on both sides (the library's change_pair treats the case a = b = ∅ separately, by D(x, x) = 0 twice). Say "for b = ∅ and a ≠ ∅ the change is D(X(a), X(∅)) − D(X(a), 0); for a = b = ∅ it is D(X(∅), X(∅)) − D(0, 0) = 0".

## N01 — The plan's proposed name for 0.21 sits in a namespace of another roadmap's Lean file

The plan names 0.21 `IsIsotoneValuation.quotientConvex`. `IsIsotoneValuation` is a declaration of the Lean file of ContinuousRankLatticesAndFiltrationsPartIII, which is in neither pinned library (I searched the pinned Tau Ceti: no match), and a roadmap's module cannot be imported. The package's statement of 0.21 will therefore carry (V1) and (V2) as hypotheses or as its own small definition; a name of its own would avoid suggesting otherwise. The README itself presents no Lean name of this roadmap, so nothing there changes.

## The first round's remarks, one by one

- **Finding on 2.6(b)** — repaired. The passage now reads: "If X reads its masks, σ is pure on S, and E_X(S)(align σ) is T-small against m in case σ is focused on S, then E_X(S)(align σ) is T-small against m: the hypothesis concerns σ alone, not the other permutations focused on S." This is the filed statement (board issue 42166, §6(b)) and the library's gate_of_focus (Reef/Drag.lean: `Pure g S`, and the single implication `Focus g S → Small T m (cost (X S) (align g))`), which I read again. The plan's one-line statement says "the same sigma". The gate steps of 2.7(b) and 5.18(c) name the focused case only, as the library's bundle and Dock.locate do.
- **≼ without subscript** — repaired: "Between numbers, ≼ without a subscript is the comparison ≼_2 of HyperfiniteLengthCategoriesPartII §1.1: x ≼ y when |x| ≤ 2ⁿ·|y| for a standard n"; that section defines x ≼_g y by |x| ≤ s_gⁿ·|y|, and §1.1 is now in the needs of 2.4 and 2.5.
- **"a power of the radius"** — repaired: "divided by a power of that number", the number of columns (OAI26TSF line 18035).
- **Two page locators** — repaired: pp. 361–362 and pp. 362–363 in the comparisons of 2.7 and 3.10, in the References and in the manifest. The maximisation cited in 2.4 stays at p. 361, where it stands (OAI26TSF lines 18024–18035, before the head of p. 362 at line 18037).
- **Scope bullet on the lattice form of Fano's theorem** — repaired: "belongs to ProjectiveConfigurationTheorems: it is the section this roadmap adds at the end of that roadmap's Layer 1, after §1.3".
- **Formal-statements bullet** — repaired: the companion file states 0.21 and 0.22; 5.19(b) and 6.20 are named as not statable.
- **Needs of 4.12 and 4.14** — repaired: HyperfiniteLengthCategoriesPartIV §§1.2 and 1.4 in 4.12, §1.4 in 4.14, and in the Dependencies (the pattern recurs once, C01).
- **Section ids of the first three parts** — repaired differently, and correctly: the Conventions now say the layers are the groupings those roadmaps' scopes set out. I checked the three filed texts: "Layer 1: tools (§§1–2)", "Layer 2: the statements (§§3–9)", "Layer 3: the stackable test (§§10–14)" for ExtractionOfGaussianFlags; §§1–2, 3–8, 9–11, 12–15, 16–26 for Part II; §§1–8, 9–17 for Part III.
- **Format notes** — all four applied: the clause of the comparison of 2.7 is reworded; the Check of 5.19 gives both reasons for |f|ₕ = |l|ₕ + 1; the marks of SamplingFromExpandingNets §2.12 are told apart (that section, at its open head: "a legal antitone U : ℕˢ → Sub V with U(0) = ⊤", with a denominator); 0.21 names `Antisymmetrization`.

## Verified sound

**Principles.** No route-specific shortcut: 0.21, 0.22 and the lattice form of Fano's theorem are general, with the filed cases 4.12(a), 4.13(b) and 4.11(b) kept beside them. No roadmap re-planned, no algorithm, no Lean file (so no sorry'd data and no `set_option`), no machine path, no LaTeX delimiter, no pull-request number in the README, the plan or the manifest.

**Sources: the sample.** For the fifteen sampled sections I read the library's files at commit 25d68c0 and the manuscript at its locators.

- 0.22: Reef/Trio.lean (basis, slice, low = 1/10, mid = 3/10, high = 8/10, stop): hypotheses fan, anti, xor (for `low ≤ s` and `2*s + 1/20 ≤ t`), ind; the bases used are (a, d, b), (b, e, c), (c, f, a) for the major step, (b, c, a), (c, a, b), (a, b, c) for the minor one, then (d, e, g) and (g, d, e), as the route writes them.
- 1.1: Grade/Pay.lean (bend, bend_nonneg, cat_mid, bend_le, bend_trim, d₁_mid_le, bill, sum_fat, excess_center, loss, loss_nonneg, loss_zero_bound, loss_center_bound, loss_edge): as written, with the constants 16·r and 16·(r + ht).
- 2.3: Reef/Ramp.lean (wind = idx^800000000, flex, flex_ge, flex_one, flex_zero, flex_mul, flex_mono, flex_div, flex_bank, flex_Q): the eight clauses as written.
- 2.4: Reef/Contest.lean (toe, radius, share, echo, prize, contest, Winner, winner), Reef/Winner.lean (shock_range, upper, bang, shock, fits, saturated, best', tuning, high, size, damp): as written.
- 2.6: Reef/Grid.lean (Geo, Grid, site, on, row, block, push, move, read, write, balanced, card, empty, rect, move_block, move_local, route_move, route_gate, push_focus) and Reef/Drag.lean (Reads, gate_of_focus, drag, drag_reads, drag_read, drag_ex, drag_d, drag_gap, drag_perm, drag_gate): as written. Reef/Route.lean is under Not verifiable.
- 2.7: Reef/Bundle.lean (furnish: for every n ≤ extent a grid with |on| = n, sites in the deck and `f c = push u p`; bundle): as written.
- 3.8: Reef/Brake.lean (bill, bill_edge, dragFee, drag_bound with c = res(b)·dim V, Near, bill_bound, Ridge with its four fields, brake, Weir, arch with price = v(ledgerD)(1 + val c)(1 + 1/val m)): as written.
- 3.9: Reef/Float.lean (the six fields of Float; Float.surf), Reef/Center.lean (Nest, sewBox, prints, nest_dim, nest_ex, nest_d, nest_pivot, Weir.stack, Weir.float): as written.
- 4.12: Reef/Shoal.lean (Fish, loss, the Preorder, plus_mono, meet_mono, Shoal as an Antisymmetrization, Lattice, BoundedOrder, IsModularLattice, fano, dual, emit, the modular instance on the product with the order dual), Reef/Mark.lean (mark_le, mark_disjoint, mark_bot, strip, mark_near, mark_join, mark_absorb, mark_light), Reef/Overlap.lean (topHit, bottomHit, Quiet, faces, disj, reindex): as written.
- 4.13: Reef/Trio.lean and Reef/Beam.lean (Ports, key, braid, Pier, pair with pair_size = 2 and ne3, pure, castForm, At, beam, xor): as written.
- 4.14: Reef/Span.lean (Silent, traceCut, light, addGap, link, upcost = 3·strip, below, first, second, over with 2s + 2·strip ≤ t, braided), Reef/Chime.lean (note, tone, hush, loud_bound with 9/10, impossible, ring_pivot): as written.
- 5.16: Reef/Pivot.lean (rotor, rotor_bound under Away, rotor_tick under Pick, Ground and i ∉ s, rotor_mass with 10^10 and 1/10^6, pivot with Ridge wave 509999930 and the bins (1, start, 1/10000)): as written.
- 5.17: Reef/Cool.lean (observer_mod, Roll.cool with K small at ledgerD and at G), Reef/Dock.lean (the six fields of Dock; Roll.dock): as written.
- 5.18: Reef/Reset.lean (reset, large, pos, growth_old, error, change_base, change_pair, smooth, growth, tail, gate, perm, active) and Reef/Locate.lean (Dock.locate, with the hypotheses `push w g ∈ f`, `Off s (block w a)` and `card (block w a) = card a`): as written. Located.lean has the eleven fields the route of (c) fills (mass, large, legality, reads, zero, gate, perm, flat, signal, growth, tails).
- 5.19: Reef/Produce.lean (Aug, augment, produces): (b) as written; augment concludes that |f|ₕ is locTier-moderate, and the bound |l|ₕ + 1 of (a) is the step inside its proof. FirstSpec.lean: LocStep is 100 ≤ i ≤ 509999900 with (QS_i, Q_(i+2)); Produces, Fields (ledgerD ≤ G, G ≤ H, Produces, Writes, Carries) and Input.lean's NoPort agree with 5.19, 6.20 and the Summary; Fields.lean's Equipped.fields is the closed term of 6.20.
- OAI26TSF: Theorem 13.5 on p. 350 (line 17455); §13.2 on p. 352 (line 17534); §13.2.5 from p. 361 (line 18018) to p. 365 (§13.2.6 begins at line 18224); the four paragraphs at lines 18019, 18069, 18136 and 18203; Definition 13.11 at line 18026 and Definition 13.13 at line 18214. Each comparison says what its paragraph says ("We first grade by the empty reading" is at line 18128; the offset on equally spaced points at line 18118; θ ∈ (.3, .7) at line 18155; the map x + y − z at line 18200; the thresholds [c/3, 2c/3] at line 18206). No sentence was flagged as unverified by the author.

**Adversarial pass.** Values computed in this round; the first round's rows for the untouched sections carry computed values and were relied on only where I say so below.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.6(b), repaired | σ pure, not focused; σ focused; S = ∅ | first case: X(S, align σ x) = X(S, x), energy 0, and 0/m is tiny; second: hypothesis is the conclusion; S = ∅: energy 0 | holds | none |
| 2.7(b) gate, repaired wording | σ ∈ f pure on S′ | focused case: E_drag(S′)(align σ) = E_zoom(block S′)(align push(u, σ)), push(u, σ) = φ(c) focused on block S′, water-small by 2.5(c) | route complete | none |
| 5.18(c) gate, repaired wording | σ ∈ l focused on a | push(w, σ) ∈ f, focused on block a, hence pure there; 5.18(b) gives locTier-small | route complete | none |
| Conventions, ≼ = ≼_2 | 2.4(c) at {i}, n = 1 | share ≥ 1/8, echo ≥ r·dim V/(4·10⁶), so (r·dim V)² ≤ 8·16·10¹²·prize: c₀ = 1.28·10¹⁴ ≤ 2⁴⁷ | holds with n = 47; fails with ≤ | none |
| 0.22 | the chain with l, μ, h | 2·(3/10) + 1/20 = 13/20 ≤ 16/20; 2·(1/10) + 1/20 = 5/20 ≤ 6/20; e₁ ⊕ e₂₃ = e₂ ⊕ e₁₃ = e₃ ⊕ e₁₂ = e₁₂₃; e₂₃ ⊕ e₁₃ = e₁₂; rows 111, 011, 101 have determinant 1 over 𝔽₂ | holds in every ordered field | none |
| 0.22 not vacuous | Φ = ⊥ for t ≥ 1/4, independent lines of ℚ^256 for t < 1/4 | (xor) only concerns t ≥ 1/4; (ind) holds for independent lines; Φ(e_i, 1/10) ≠ ⊥ | hypotheses have nontrivial models | none |
| 0.22 Check without Fano | Φ(w, t) = 𝔽₂·w | (xor) and (ind) hold, Φ(e₁₂₃, 8/10) has dimension 1 | Check true | none |
| 0.21(i), each term of (h) | general lattice with (V1), (V2) | rel(x, y ⊓ y′) ≤ rel(x, y) + rel(x, y′) from (V1) at x ⊓ y, x ⊓ y′; rel increasing in its first argument; so rel(a ⊓ a′, b ⊓ b′) ≤ rel(a, b) + rel(a′, b′) | the use made of (h) holds | none |
| 0.21 Checks | ℝ × ℝ lex with N = 0 × ℝ; ℤ with 2ℤ | rel(a, 0) = (0, 1) ∈ N, rel(b, a) = (1, −1) ∉ N; rel(c, a) = 2, rel(a, b) = 0, rel(c, b) = 1 | Checks true | none |
| 1.1(a), quadrilateral bound | algebra; three lines in a plane | 0 ≤ 4·d(mid(Z, W), M)² ≤ Σ − d(X, Y)² − d(Z, W)² − 4·bend; 1/2 + 2·(1/2) = 3/2; 6 ≥ 2 | holds | none |
| 2.3 | n = 4 with exponent 2; n < 4; flex(Q_i) | 10⁶ > 16; ⌊n/4⌋ = 0 and flex(0) = 0; wind·Qbits_i ≤ Qbits_(i+1)/4 since Qbits_(i+1)/Qbits_i = 2^(idx^(i+2) − idx^(i+1)) | holds; Check true | none |
| 2.4(c) | n = 0; last clause | |S|ₕ + 1 ≤ c₀·2²⁰⁰/Q_0² < 1, impossible; x/echo ≤ √c₀·(β + 1)/β³⁷ ≤ β⁻³⁵, √c₀ ≈ 1.13·10⁷ | holds | none |
| 2.5(b) | n = 3; n = 4m + 3; tails | (3 + 1/Q_0)·Q_0 = 3Q_0 + 1 ≤ 4 + 3Q_0; (4m + 3 + ε)/(m + ε) ≤ 7; (n + ε)/(nQ + ε) ≤ 2/Q | holds | none |
| 2.7(a) | sizes | extent·|A|ₕ = Slack_700000001·β²·|A|ₕ ≤ β³; (extent + 1)·|f|ₕ ≤ β³ + |f|ₕ ≤ 2β³ ≤ β¹⁰⁰ | holds | none |
| 3.8(a)–(b) | Rect(u, s, ū, s̄) pointwise; the bound at r + 2 | u = s at a point: first alternative; u ≠ s: second; ex(X(u), trim X(s), r + 2) ≤ 2ex(X(u), X(∅), r) + 0 | holds | none |
| 3.8(c) | err = res(h/k), k ≥ v(ledgerD)(1 + val c)(1 + 1/val m) | err·c/m ≤ b·val c/(v(ledgerD)(1 + val c)(val m + 1)) ≤ b/v(ledgerD) | holds | none |
| 3.8 Check | Ridge(water, 509999960); Ridge(water, 509999990) | Q_509999962 is water-moderate; Q_509999992 is not | Check true | none |
| 3.9, 3.10 | n = 0, k = 2; Loud of Y | dim Nest = 2·dim V, excess doubles; ex_Y(1) = 2(D_Y + dim W) − ex_Y(−1) ≥ prints·(ex_X(1) − 2B) | holds | none |
| 4.11 lattice form | ℤ³ and 𝔽₂³; the dual over 𝔽₂ and ℚ; the general proof | span of (0,1,1), (1,0,1), (1,1,0) has determinant 2 and even coordinate sums; planes x₂ = x₃, x₁ = x₃, x₁ = x₂ meet in 𝔽₂(1,1,1) ⊄ X; (x − a) + (x − b) + (x − d) = 2x; y = w + z − a = v + z − b = v + w − d | both inclusions hold with halving, fail without | none |
| 4.12(b) | each of the four bounds atomwise; X = Y = const_(3/8) | x ≥ t, y < s gives x − y > strip; x + y ≥ t ≥ 2s gives x ≥ s or y ≥ s (also for s < 0); x ≥ t, x + y < s gives x ≥ strip, y < −strip; at s = 1/2 the cuts are ⊥ and Lk(⊤, ⊥) = 1 | holds; 2s ≤ t needed | none |
| 4.12(c) | which leakages Quiet bounds | faces needs lk(X_strip, Y_(−strip)) and lk(Y_strip, X_(−strip)); disj needs dim(X_strip ⊓ Y_strip) and lk(⊤, X_(−strip) ⊔ Y_(−strip)): the four terms of the two hits | holds | none |
| 4.14(a) | d(a + c, b + d)² against quadGap in a Hilbert space, a = 0 | both sides equal |b|² + |c|² + |d|² − 2bc − 2cd + 2bd | consistent with the CN form | none |
| 4.14(b) | xor chain; ind; loud | 2s + 9·strip ≤ 2s + 50·strip; 1/10 − 4·strip = 0.096 ≥ 0.001; x − 1 − y > 0 with |y| ≤ strip forces x > 0.999 | holds | none |
| 5.15(a) | plus and minus sides | l ∈ [1/10000, 2/10000] ≤ strip and lk(·, x_(−strip)) increases in its first argument; l ≥ −2/10000 ≥ −strip and lk decreases in its second; (strip − grain)² ≈ 10⁻⁶ ≥ 10⁻⁸; (10⁻⁴ − grain − 10⁻⁶)² ≈ 9.8·10⁻⁹ ≥ 10⁻¹⁰ | holds | none |
| 5.15(b) | the map (y, x) ↦ (splice(s, y, x), splice(s, x, y)) | applied twice it returns (y, x); so the pair average of F(u, u) at the first component is avg_u F(u, u) | holds | none |
| 5.16(c) | Ridge(wave, 509999930) | 509999930 ≤ 509999990; locTier = QS_509999900 ≤ QS_509999930; Q_509999932 is wave-moderate; 1/10000 is wave-moderate and not tiny | hypotheses of 3.8(c) met, with Weir at beach | none |
| 5.17 | η = m/res v(ledgerD); the dock | η/m = 1/v(ledgerD), beach-tiny and pebble-tiny; dim W/n = avg wt/m, D/n = avg tick/m, Γ/n = avg rock/m | the three sizes of a roll pass to the dock | none |
| 5.18(a)–(b) | the change; the signal; i = 509999990 | |D(X(a), X(∅)) − D(X(a), 0)| ≤ 3D/t + (2/t + t)·D(X(∅), 0) with t = v(wave), D(X(∅), 0) ≤ grain²·dim V; not pebble-tiny minus locTier-tiny stays not locPrice-tiny; grain² is wave-tiny and not water-tiny | holds; C02 on one sentence of the Check | C02 |
| 5.19(b), 6.20 | the chain bundle → grounding → Two → pivot → roll → sample → dock → locate | grounding applied with O = V gives a stack of V; s ⊆ duo and block(a) ∩ duo = ∅; |s|ₕ ≤ 2; |Reed|ₕ = 2⁶⁰·β¹⁵⁰²·Slack_700000001 ≤ β¹⁵⁰⁴ ≤ rowCap; G < H gives G ≤ H | every hypothesis of each step supplied | none |

**Duplication audit.** At the pins: `IsModularLattice.sup_inf_le_assoc_of_le` and the instance `IsModularLattice αᵒᵈ` (Mathlib/Order/ModularLattice.lean), `Prod.instLattice` (Mathlib/Order/Lattice.lean, in the namespace Prod), `Equiv.Perm.extendDomain` (Mathlib/Logic/Equiv/Basic.lean), `Antisymmetrization` and `toAntisymmetrization` under `[IsPreorder α r]` (Mathlib/Order/Antisymmetrization.lean), `IsOrderedAddMonoid`, `IsStrictOrderedRing`; `TauCeti.ConvexSubgroup` (a subgroup with an order-connected carrier, multiplicative), `TauCeti.ConvexSubgroup.quotientLinearOrder` and `TauCeti.ConvexSubgroup.quotientIsOrderedMonoid` (TauCeti/Algebra/Order/Group/ConvexSubgroup.lean). Neither library has a modular-lattice instance on products, a quotient of a lattice by a valuation, or a Fano inequality for lattices (the Tau Ceti files named Fano concern the information-theoretic inequality). Among the roadmaps on main and the open ones, "convex subgroup" occurs only for valuations of fields, and "lattice form of Fano", "Fano inequality" and "stop lemma" occur nowhere; no open pull request changes this roadmap or drops an id it cites.

Overlap check: read SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartVI; nothing shared (balanced maps are SamplingFromExpandingNets §1.2(a), cited; its marks, §2.12, are another object and are told apart).

**The planned additions.** `lattice-form-of-fano`: ProjectiveConfigurationTheorems is on main; its "Layer 1: configuration theorems over a division ring" ends with §1.3 "Fano's theorem on diagonal points"; the statement is general (an abelian group and a family of subgroups closed under ∩, + and halving), true (table), stated nowhere, and listed under that supplier as a section the package adds. `valuation-quotient-convex-subgroup`: its owner is still a pull request, so it is 0.21 here, which says it belongs after §3.3 there. No undeclared gap and no "must provide" line.

**Supplier order.** Dependency check:

```
candidate: ExtractionOfGaussianFlagsPartIV is not in the merge order yet; checked as if placed after SamplingFromExpandingNets (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 801 edges, 0 problem(s)
```

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ContinuousRankLatticesAndFiltrationsPartIII (#7443 at 941929c); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 115 finding(s) against 05d8aeaa6179 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 115 lines read "no roadmap has that name", for the eight suppliers that exist on the board only. I resolved them by hand. Every cited id of the five HyperfiniteLengthCategories designs (each accepted) is a heading there: the base §§2.5, 3.6, 3.7, 3.8, 4.9; Part II §§1.1, 1.2, 2.6, 3.8, 4.12, 5.14; Part III §§0.21, 2.7, 2.8, 2.22, 3.9, 3.13, 3.14, 4.15, 4.17; Part IV §§1.2, 1.4, 2.5, 2.6, 2.7, 3.9, 3.10, 3.11; Part VI §§2.5, 2.7, 3.10, 4.11, 4.13, 4.14, 4.15, 4.16. The clauses I opened state what is used: Part II §5.14(b)–(d) (Qbits_i = 2^(idx^(i+1)), Slackbits_i = ⌊Qbits_K/idx^i⌋, the gaps); Part III §0.21 (the laws of §§2.1, 3.1(a)–(b), 3.2 in an ordered group), §2.7 (the leakage D), §3.14(b); Part IV §2.7 (d₁, tr; C01); Part VI §4.13(b)–(e) (mid, the CN inequality, quadGap, excess, Rect and its complement rule, pure), §4.15(a)–(d), §4.16 (err = res(h/k), center(j) = a + min(j, n)h, the posts, (a) and (c)). ContinuousRankLatticesAndFiltrationsPartIII §§2.1(b)–(d), (h), 3.1, 3.2 and 3.3 and SamplingFromExpandingNets §§1.2(a) and 2.12 state what is used, at their open heads. ProjectiveConfigurationTheorems §1.3 is on main. For ExtractionOfGaussianFlags and its Parts II and III, which have filed texts and no design, I read the filed sections: §§4(b), 5(a)–(c), 7 of the first; §§11, 15, 26 of the second; §§10, 16(a), 17 of the third. No upward citation and no cycle.

**Completeness.** Every section has a needs line, a locator and its hypotheses; every layer its Dependencies. The Checks of the sampled sections and of 0.21, 2.2 and 3.10 are true and each separates a wrong variant (C02 is the one sentence to mend). The layers are named by their mathematics; the README does not say it follows a source, and its order is the one the needs lines force, Layers 3 and 4 being independent of each other.

**Headlines and downstream use.** Statements taken from the filed text (board issue 42166, Scope) and the consumers: the first half 6.20 and Produces 5.19(b).

- Downstream use: 6.20 (equipped and without a port ⇒ Fields), 11 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories → HyperfiniteLengthCategoriesPartIII §2.4; recipient → ExtractionOfGaussianFlags §2.5(a); equipped → §2.5(b) there; no port → §2.5(c) there; Fields → §2.7(f) there; ledgerD ≤ G and G ≤ H → equipment; Produces(O) → 5.19(b); Gossip(O) → ExtractionOfGaussianFlagsPartII §4.15(d) with ExtractionOfGaussianFlags §2.4(b); Writes(O) → ExtractionOfGaussianFlagsPartII §3.11; Carries(O, P) → ExtractionOfGaussianFlagsPartII §5.26(c).
- Downstream use: 5.19(b) (ledgerD ≤ G, Gossip, no port ⇒ Produces), 12 clauses: Produces and located cubes → ExtractionOfGaussianFlags §2.7(a)–(b); stacks → §2.4 there; the augmented type, grid, pier and menu → 5.19(a); the board with Surf, Smooth, Loud → 2.7(b), its gate through 2.6(b); grounding → 3.10; Two on the stack → 4.11(a) with §2.5(c) there; the pivot → 4.14(c); the roll → 5.16(c); the sample → 5.17(a); the dock → 5.17(b); locating → 5.18(c); |Reed|ₕ ≤ rowCap → 2.2(d).
- In Lean: no Lean file at the design stage, and this lane does not elaborate, so no trial statement was written. 0.21 and 0.22 are statable at the pins (their classes and the Tau Ceti quotient exist, above); the carriers of 5.19(b) and 6.20 are in neither library, as the README says.

**Copyright and scope.**

Source independence: 14 passages compared with 2 sources (the eight comparisons with OAI26TSF at their paragraphs; six definitions with the docstrings of OAI26lib in Drag, Brake, Pivot, Float, Produce and Fields), none shared beyond the three-word term "midpoint concavity gap"; largest share OAI26lib, 22 of 33 locators; contents compared with OAI26lib (a file tree with no order of its own) and with OAI26TSF §13.2.5, whose four paragraphs treat in turn what Layers 2–5 treat, in an order the needs lines force except between Layers 3 and 4, while Layers 0, 1 and 6 have no counterpart there: independent.

Research link: 5.19(b) and 6.20 are the first half of the extraction theorem for Gaussian flags, OAI26TSF Theorem 13.5 (OpenAI, 2026), which the README's Summary says feeds the collection's assemblies on Tate–Shafarevich groups and on elliptic L-functions; 4.11 is a lattice form of Fano's theorem, 1.1(a) the CN inequality. Rests on the README and on OAI26TSF §13.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics for OAI26TSF and OAI26lib (OpenAI Math Release, unrefereed; openai/math at 25d68c0, read), which carry 5.19(b) and 6.20; 0.21, 0.22 and the lattice Fano inequality generalise Shoal, stop and Two.fano by the same proofs. Field: mathematics. Author names: none match.

Filed text: 26 sections compared (Scope, Statuses, Owned elsewhere, Sizes, §§1–20 and the two additions of §§11 and 12, of board issue 42166); departures: none. §6(b) is now carried as filed; the citations "Part III §17(c)", "Part I §7(f)", "Part II §§11, 15(d), 26(c)" follow those texts to the ids the Conventions explain; the addition of §12 is 0.21 and that of §11 is the section planned for ProjectiveConfigurationTheorems.

## Not verifiable

- Reef/Route.lean and Reef/Ex.lean (locators of 2.6(a) and 2.2(c)): I had no text of these two files. The clauses of 2.6(a) that I could check stand in Reef/Grid.lean, and read(write x) = x follows from its read_site and write_site; 2.2(c) I verified by computation only.
- The section ids of ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII and ExtractionOfGaussianFlagsPartIII: these have filed texts and triages on the board and no design, so the ids are the ones the Conventions derive from the filed layers; the package must resolve them again.
- Elaboration: not available in this lane, and the design has no Lean file.
- The filed status "proved in the collection's Lean development" was checked by reading the files as text (closed terms, no `sorry` in the files read); nothing was built.
- Automatic checks set aside as false positives: the 115 unresolved citations of the section check, which reads only main and open pull requests while the eight suppliers concerned are board designs or filed targets.

## Source issues

- none

## For the human reviewers

- Licence: the sources are the repository openai/math at commit 25d68c0, recorded in the manifest as an author's page; the filed text reports an Apache-2.0 licence file whose copyright placeholder is not filled in, and the Lean files carry no copyright line.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "365af619801c0aa32d3b914f8a7f6be7658e6141", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartIV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x67"} -->
