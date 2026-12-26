<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46253#issuecomment-8091434959 -->
Review (claude) of c208b62

Verdict: accepted

**Source independence:** 20 passages compared with 2 sources (the fifteen sampled sections against the library's declarations and docstrings; 1.1, 1.7(c) and three items of 4.22 against the library and the manuscript), none shared beyond formulas and names; largest share OAI26lib, 21 of 28 section-level locators; contents compared with OAI26lib (its files and import order) and with the manuscript's §§8 and 12.4.2: independent, the order within layers being forced by the needs lines listed above.

**Research link:** The README and OAI26lib (Geo/Relative.lean, Production.lean) place these constructions under the sampling-conditional obstruction to mixing of OpenAI (2026), OAI26TSF Theorem 12.9, which that collection's assemblies use for zeros and ranks of elliptic L-functions over ℚ and finiteness of Tate–Shafarevich groups. This rests on the README and the two sources as read, not on a check of those assemblies.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for this roadmap, whose headlines are all carried by openai/math (OpenAI, 2026, unrefereed; no author matches the pull request's). The field test passes on its own: finite combinatorics and inequalities serving number theory.

**Summary.** The design is accepted: both findings of the previous round are repaired, no statement, Check or example was found false, and the 22 filed sections are carried without departure. The fifteen sampled sections were read against the formal library file by file, and every supplier section they cite was opened, including SimultaneousArithmeticRealization §§1.1–1.6, which the previous round could not read. There are two small corrections and two format notes, none blocking.

## C01 — The Summary's panel-activation headline says the certificate claims exactly (1 − tol)·log 2 times the mass, where the theorem gives at least that

A reader who takes the Summary literally expects an identity for the claim, and 1.7 proves an inequality. In the Summary, first headline bullet (line 9), the text reads "a valid certificate claiming (1 − tol)·log 2 times its mass". Ready (SimultaneousArithmeticRealization §1.2(e)) asks that the problem "activates at (N, c)", which ActivationOfProjectedProductsPartII §4.14(c) defines as a valid certificate with claim ≥ c, and 1.7(b) proves `(1 − tol)·log 2·mass(h) ≤ claim(cert(h))`; the claim of cert(h) is the fixed number `(1 − 10^4·s²)·log 2·Σ …`, which is not in general equal to the bound. Writing "claiming at least (1 − tol)·log 2 times its mass" makes the sentence the one 1.7(c) proves.

## C02 — In the Check "A panel with no columns" of 1.3, not every remaining clause is vacuous or numerical

The Check (line 155) says that for I empty "every remaining clause is vacuous or numerical". With I and J empty the tile type T may still be nonempty ((cols) bounds only the fibres of tile : J → T), and then the continuity of the scores f_y(u) is asked for every tile u and is neither vacuous nor a condition on the numbers z, t, τ, σ, a, w (OAI26lib Housing/Panel.lean, Panel.Valid, field fy_cont, quantified over all of T). The conclusion of the Check is unaffected: a valid panel exists, with T empty or with continuous f_y. Adding "(take T empty, or the scores f_y continuous)" after "vacuous or numerical" makes the sentence exact.

## N01 — 4.18 and 4.20 use the masks of 3.13 (and 4.20 the nodes and grid size of 2.8) without listing them

The statements of 4.18 (load(X) of a mask X) and 4.20 (clip and flag are masks; knot_ν(u) and grid cells) use 3.13 and 2.8, which their `*Needs:*` lines (lines 539 and 579) reach only through 4.16. The schedule is unchanged; listing 3.13 on both and 2.8 on 4.20 would let a reader find the definitions.

## N02 — Two more words with other meanings

"Words with other meanings" could also mention that a *piece* (1.3(a)) is not the piece of a signal along a face of ActivationOfProjectedProductsPartII §3.12, a supplier cited in the same layer, and that a *pack* (1.3(c)) is not the pack of ActivationOfProjectedProductsPartV §3.13.

## Verified sound

### Previous findings, one by one

| Earlier finding | Repaired passage | Verification | Status |
|---|---|---|---|
| F01 (P2): the Check on sums of scalars fails for a stock with no slot | 1.2, first Check (line 115): "For a stock with at least one slot x, identity + identity has the entry 2 at (x, x), whose absolute value exceeds 1, so it is not a scalar … On a stock with no slot the only matrix is 0, and identity + identity = 0 is a scalar."; the plan's test of 1.2 carries the same restriction | No slot: the function type slots × slots → ℤ has one element, 0, and Scalar.zero holds (Housing/Closure.lean). One slot: entry 2, and the clause \|u\| ≤ 1 of Housing/Ops.lean, Scalar.trit, fails. A stock need not have a slot: Housing/Basic.lean, Stock, has three finite types and no nonemptiness field, which is Fits.inhabited | repaired |
| F02 (P2): a drum line between halls cannot be the star of a parade | Layer 3 Examples (line 475): "the packed line from attic(j, {u}) to hall(j, u) (3.13(b) and 3.11(c))" | Geo/Routes.lean, descend: attic(j, {u}) sends to hall(j, u) along tag 1, with 1 + jump = P ∈ [3/2, 5/2] and tag 1 going 0 → 1; Geo/Drum.lean, Sends.packed. The line is down(j, u) of 3.14 and is no longer called a star | repaired |

Pattern search. Every other Check or example about an unnamed stock was re-evaluated on the stock with no slot: 1.1 "scalar is not constant" (uses 0 + 0 = 0, holds), 1.4 "Positivity needs Fits" (weight(all) = 0, as stated), 4.17 "The empty switch" (0 = diag(∅), holds), 4.18 "The empty exchange" (holds); the Checks of 1.2 (second), 4.17 (first two) name their slots. No other example presents a piece with cable labels as a star: "star" occurs only in 3.14, 3.15, the Summary and the plan entries of 3.14–3.15.

### Seeded source sample

OAI26lib was read at commit 25d68c0, file by file; no locator is flagged unverified in the manifest. Every declaration name in the Locators lines of the fifteen sections exists in the file named.

| Section | Read | Result |
|---|---|---|
| 1.2 | Housing/Closure.lean; Housing/Ops.lean (Scalar, mul, post, pre) | (a) edge_mul, edge_post, edge_pre; (b) Scalar.place, mul_left, mul_right, post_apply, pre_apply; (c) Scalar.zero, neg, identity, mul; (d) Gate.zero, neg, post, pre. All for an arbitrary stock. Agrees |
| 1.3 | Housing/Panel.lean; Housing/Pack.lean | Piece, Good, union, Split; all 31 fields of Panel.Valid against the ten bullets (cols: card of a fibre ≤ s^21000·#I; rows; room at s^100; select through Touches); Pack with finite K; out_good, out_iff_x/y/z, Packed.good, packed, Packed.union. Agrees |
| 1.4 | Housing/Weight.lean; Housing/Sums.lean | weight_univ, weight_empty, weight_const, payload_pos, weight_nonneg, weight_pos, full_pos (uses Fits.inhabited), weight_mono, weight_cover (finite index); Up.fsum, Close.fsum. Agrees |
| 2.8 | Geo/Tower.lean; Geo/Population.lean | height ⌈16L⌉, copies ⌈zmin⌉, dust, mesh; lift, Q, W, echo = (4^8)^j; gridN, shares, level, total, width and their rules; Node, Share, Fork, Batch, Slot and the six counts. Agrees |
| 2.9 | Geo/Paint.lean; Geo/Booth.lean | hue tags 2, 3, 4, 5; paint_next (absolute difference 1 at red); Step.paint; booth_good, booth_apart, booth_cover; Slot.booth_good, booth_zero. Agrees |
| 3.11 | Geo/Bobbin.lean; Geo/Drum.lean | the six conditions of Bobbin, the four of Sends, line, drum (one pair, one tile, scores 0), Sends.plug, brick, good, valid (for nonempty sl(X)), packed (both cases). Agrees |
| 3.12 | Geo/Limits.lean | bridge_ready: packed and inputs ⊇ open layers ⇒ Ready at L⁻¹; the quota argument is the library's (hub_scale, slot_scale, full, base). Agrees |
| 3.13 | Geo/Yards.lean; Geo/Routes.lean | shareCount, roof, ground, roof_card, ground_card, width_ratio, attic, hall; descend, ascend, forward with the jumps P, 4/P, 4. Agrees |
| 3.14 | Geo/Pad.lean | Parade (balanced, star packed, xs an equivalence with Seat X, zs an inclusion, dark); the four kinds of constituent with their side conditions; ready; seat_edge, seat_table. Agrees |
| 3.15 | Geo/Walk.lean | march, walk, walk_ready, walk_edge (same node, hub/stage status differs). Agrees |
| 4.16 | Geo/Stake.lean | scale, coin, streak, stake; stake_all, stake_mono, sum_stake, stake_freq, stake_scene, valuation (s^450), value_near (10^7/N^40), coin_comp, coin_rule. Agrees |
| 4.17 | Geo/Switch.lean | diag, Switch (a PartialEquiv keeping the cell), rev, op, pre, post, mul_left, mul_right, undo, redo, mask, the laws of diag, onGate. The library states the case stock(p), which is 4.17(b); the proofs of op.scalar, pre, post, mul_left and mul_right use only Scalar.pre_apply, post_apply, mul_left, mul_right and edge_* of Housing/Closure.lean, which are stated for every stock, so 4.17(a) follows as the README says |
| 4.18 | Geo/Basket.lean | Basket, roof, load, density, Adds, Advance (both disjuncts as written), exists_advance, exchange. Agrees |
| 4.20 | Geo/Expose.lean | clip, flag, head, input, output, testX, testZ, lost; flag_stake (cylinder of size n with the pool of the step's source and hue, k ≤ n), clip_stake, input_stake, head_stake. Agrees |
| 4.21 | Geo/Balance.lean; Geo/Sample.lean | atlas, lost_stake, balanced (s^10), suite, suite_ok, lost_bound; close_av needs a nonempty index, as the third Check says. Agrees |

Also opened, outside the sample: Housing/Action.lean (the twelve fields of 1.1, in the order of its Locators line), RankCircuits/HX/Hom.lean (comp_apply: `g.comp f x = g (f x)`, so "b acts first" in the Conventions is the library's order), Housing/Ready.lean (Ready: signed, entries ≥ 0, and activation for every finite D, h with \|h\| ≤ 1 and N ≥ 1 with #D·N ≤ the cap), Housing/Activate.lean, and OAI26TSF at Definitions 8.5–8.9 (printed pp. 169–170), Theorem 12.9 (p. 338), "Repeating the matrices" (p. 339), §12.4.2 (p. 341, with the ⌈e_8⌉ layers, the doubling of Q and the alternating link centre) and "Lengths of repeated copies" (p. 345): the printed page numbers are those in the running heads.

### Adversarial table

Toy instances test the algebra or the normalisation of a statement; they are not stages.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 order of products (Conventions witness, Check 4) | two slots of one colour, a = E₁₀, b = E₀₀; transposed model | mul(a, b) = E₁₀, mul(b, a) = 0; transposes: E₀₀·E₀₁ = E₀₁, E₀₁·E₀₀ = 0, so the transposed model satisfies the reversed law with scalar(a) ≠ 0 and fails the stated one | true | none |
| 1.1 API | u, −u scalars; a = b = 0 | scalar(0) = 2·scalar(0) ⇒ scalar(0) = 0; scalar(u) + scalar(−u) = scalar(0) = 0 | true | none |
| 1.2(b) | two slots of one colour, u(1, 0) = −1, v = [[3, 5], [7, 11]] | mul(u, v) = [[0, 0], [−3, −5]] = u(1, 0)·v(0, ·) in row 1 | true | none |
| 1.2(c) and its Checks | E₁₀·E₀₁; no slot; one slot; v joining two colours | E₁₁, a scalar; identity + identity = 0 (scalar); entry 2 (not a scalar); mul(identity, v) = v (colour clause fails) | true | none |
| 1.3(d) and Checks | empty family; two pieces sharing an input x; I = ∅ | empty union, table 0, packed; edge (x, y′, z′) of the union is not an edge of P₁; (cols) gives #fibre ≤ 0, so J = ∅ and (full) gives P_x = ∅ | (d) true; one sentence of the third Check inexact | C02 |
| 1.4 | X = ∅; three slots of payload c; X = Y₁ = Y₂ = {x} | 0; 3c; c < 2c | true | none |
| 1.7(b), (c) (headline) | D = ∅; s = 10⁻⁶; t = 1/2; tol ≥ s arbitrary; empty piece | mass = claim = 0; q = 10⁻¹², θ = 10⁶⁰⁰ ≥ 10¹²; θ^200·s^21000·s^(−10) = s^990; (3/2)^7·(1 + t) = (3/2)^8 with the supplier's exponents d + 2 over d + 1; 10⁴s² = s/100; (1 − a)(1 − b) ≥ 1 − a − b for a = 10⁴s² ≤ tol/4, b = 3tol/4, whatever the sign of 1 − b; for the empty piece every valid block has I or J empty, so every claim is 0 < (1 − tol)·log 2·mass | true; the Summary's wording of it inexact | C01 |
| 2.8 | j = 1, 2; L = 1 and L = 1/32; count exponents | echo₁ = 65536 = 4⁸, echo₂ = 4¹⁶ = 16⁸; ⌈16L⌉ < 16L + 1 ≤ 17L iff L ≥ 1, and ⌈1/2⌉ = 1 > 17/32; nodes zmin·zmin³ ≤ zmin^10, shares zmin^13 ≤ zmin^20, forks zmin^321 ≤ zmin^400, batches 2·zmin^401 ≤ zmin^450, slots zmin^420 + zmin^460 ≤ zmin^500 | true | none |
| 2.9 | layers 3, 4; base shape and one blue step | paint₃ = (0, 0, 1, 0, 0, 0), paint₄ − paint₃ = −1 at red; (0, 1, w, 0, 0, 0) + stripe(blue) = (0, 1, w, 1, 0, 0) | true | none |
| 2.10(c) (headline) | self-cable; dummy; label count | plug(x, x, a) has shift 0 and width 0, not good; dummy: \|σ₁\| = 1, σ₀ = 0, width s^1000 ∈ [1/M, s^1000]; 6·slots² + flashes ≤ 7·zmin^1000 ≤ M | true | none |
| 3.11 | sl(X) = ∅; jump = 1/4 and 10 | Close(s^10, 0, y) forces y = 0; widths jump·w ∈ [κz/8, 20κz]; (1 − s^10) ≥ (1 − s²) | true | none |
| 3.12 (headline) | L = 1, H = 16; general L | 16/15 ≈ 1.067 ≤ 1.5 ≤ e^0.5 ≈ 1.649; H/(H − 1) = 1 + 1/(H − 1) ≤ 1 + 1/(2L) as H − 1 ≥ 2L; s ≤ e^(−n) ≤ 1/L from L ≤ e^n (ObstructionToMixing §1.1) | true | none |
| 3.13 | P = 3/2, 5/2 | jumps 1/2 and 3/2 (down), 5/3 and 3/5 (up), 3 (over), all in [1/4, 10]; tag 1: +1, −1, 0 | true | none |
| 3.14 (headline) and the repaired example | the four kinds of slot; a top-layer hub slot with node in Z; the line attic → hall | each open-layer slot is an input of exactly one constituent; the top-layer slot is an input of none and is not asked for; the line has echo_j·shares(u) ≥ 1 inputs, echo_j·copies outputs and is packed | true | none |
| 3.15 (headline) | X = Z = ∅ | Seat(∅) = roof(j, ∅) = ∅; edges only hub → stage and stage → hub at one node | true | none |
| 4.16 (headline (c)) | all nodes; coin | 1/2; Σ_s stake = 1/2 ≤ A²·2·coin, coin ≥ 1/(4A²) ≥ A⁻³; s^450 + 10⁶/N^40 ≤ 10⁷/N^40 | true | none |
| 4.17(a) | swap π of slots 1, 2 of one colour, g = [[1, 2], [3, 4]] | pre(g, op π) = [[2, 1], [4, 3]] = g(z, π x); post(op π, g) = [[3, 4], [1, 2]] = g(π⁻¹ z, x); op π·op π = identity on {1, 2} = diag(src) | true | none |
| 4.18 | four shares; b = {1, 2}, c = {3}; b = {1, 2, 3}, c = {2, 3} | a = {1, 2, 3}, 3 = 2 + 1; a = {3}, 1 = 3 + 2 − 4 | true | none |
| 4.20 | k = 0, k = n; (b); (c) | 0 and stake(scene u); (1/2)·(2/rows) = 1/rows ≤ A/rows; 2s^450 + A^(−38) ≤ A^(−35), stake/A^35 ≤ A^(−30) | true | none |
| 4.21 (headline (b), (d)) | s = 10⁻⁶; main terms of (c) | (3/5)·s^(−50) = 0.6·10^300 ≥ 1; (1/2)·A^(−120) ≤ A^(−100); price(s)·(R/(1 + t)^8/I)·retained·α = price(s)·(2α/(1 + t)^8)·(R/(2I))·retained; errors 2s^450 + s^500 + 2s^300 ≤ s^10 | true | none |

### Duplication and ownership

By object, no roadmap on main and no open roadmap pull request states packed pieces, panel activation, bobbins, drum panels, padded parades or stakes (searched at the heads). Signed cell tables occur in SimultaneousArithmeticRealization Parts II and V as cited objects; their definition is SimultaneousArithmeticRealization §1.2(a), which this design cites. The pinned Tau Ceti has no stock, panel or action of this kind. Mathlib names cited were opened at the pin: `PartialEquiv`, `PartialEquiv.symm`, `PartialEquiv.ofSet` (Mathlib/Logic/Equiv/PartialEquiv.lean), `Finset.exists_subset_card_eq` (Mathlib/Data/Finset/Card.lean), `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean), `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean), `Finset.card_compl` (Mathlib/Data/Fintype/Card.lean), `Fintype.card_fun` (Mathlib/Data/Fintype/BigOperators.lean) and `finsum_eq_sum_of_fintype` (Mathlib/Algebra/BigOperators/Finprod.lean, the additive form of `finprod_eq_prod_of_fintype`). The overlap report lists no dropped id, no competing revision and no second copy.

Overlap check: read ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIII and SamplingFromExpandingNetsPartII (the lists of roadmaps on main and of roadmaps close in results are empty); nothing shared. Activation problems, certificates and knots are ActivationOfProjectedProductsPartII §4.14's and are cited; the sampling theorem is SamplingFromExpandingNetsPartII §4.19(b)'s and is named only as the input of ObstructionToMixingPartIII.

### Suppliers

Every cited section was opened and states what is used.

- SimultaneousArithmeticRealization §§1.1–1.6, read in its design as submitted on the board (three open submissions, heads 0a2018a, d96a925 and 82ffd1f, with the same six headings): §1.1(e) a stock is three finite types and "there is a slot" is a clause of Fits; §1.2(a) scalars and the three products, §1.2(e) Ready with #D·N ≤ s^(−10) and its API (identity and products of scalars; 0 and negatives, post and pre of signed cell tables), which is exactly what 1.2(c)–(d) cite; §1.3(i)–(v); §1.4(a), (b), (d); §1.5(a)–(c); §1.6(g).
- ObstructionToMixing (accepted design on the board), §§0.28, 1.1 (L ≤ e^n, bounds (a)–(c)), 1.2, 1.3(c), 1.5, 1.6(a), (c), 1.7(a), (b), 2.8, 3.13(a), (c), 3.14, 3.15, 3.17, 3.18(a), 4.19(a), 4.20(a), 4.21(a), 5.24, 5.26(b)–(e), 5.27(c)–(d). §§5.26(e) and 5.27(d) give the statements for every medium, which is what the Conventions rely on when they fix an arbitrary medium.
- HyperfiniteLengthCategories §§2.4, 2.5, 4.9, 4.10; HyperfiniteLengthCategoriesPartII §§1.2 and 5.14(e); HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9, 3.12 (accepted designs on the board).
- ActivationOfProjectedProductsPartII §4.14(a), (c), (e) and PressureLawsAndTaggedPacketsPartIV §5.10, at their open heads: the row clause of a block has exponents d + 2 over d + 1, which with R_y/R_x = t gives the factor (1 + t) used in 1.7; the density is c·‖dir x‖^(−(#ι+2)), which at #ι = d + 6 is the d + 8 of 1.5.

Dependency check output:

```text
candidate: ObstructionToMixingPartII is not in the merge order yet; checked as if placed after ObstructionToMixing (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 800 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The section check exits with 90 lines, every one of the form `UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:<line>: <Roadmap> §<id>: no roadmap has that name`, and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. By line of the README:

| README line | Unresolved citations |
|---|---|
| 81 | HyperfiniteLengthCategories §§2.4, 2.5, 4.9, 4.10; HyperfiniteLengthCategoriesPartII §1.2; HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9, 3.12; SimultaneousArithmeticRealization §§1.1, 1.2 |
| 107 | SimultaneousArithmeticRealization §1.2 |
| 145 | SimultaneousArithmeticRealization §§1.1, 1.2, 1.3 |
| 165 | SimultaneousArithmeticRealization §§1.1, 1.3, 1.4 |
| 197 | SimultaneousArithmeticRealization §§1.1–1.5 |
| 220 | SimultaneousArithmeticRealization §§1.1, 1.4 |
| 259 | SimultaneousArithmeticRealization §§1.2–1.6 |
| 296 | ObstructionToMixing §§1.1, 1.2, 1.3, 1.7, 2.8, 3.13, 5.24, 5.26; SimultaneousArithmeticRealization §1.3 |
| 320 | ObstructionToMixing §§1.1, 1.2, 1.3, 2.8, 5.24; SimultaneousArithmeticRealization §1.1 |
| 348 | ObstructionToMixing §§1.1, 3.13, 3.14, 3.15, 3.17, 3.18, 5.24, 5.26; SimultaneousArithmeticRealization §1.1 |
| 384 | SimultaneousArithmeticRealization §§1.1, 1.3 |
| 401 | ObstructionToMixing §1.1; SimultaneousArithmeticRealization §1.3 |
| 425 | ObstructionToMixing §1.3; SimultaneousArithmeticRealization §1.3 |
| 497 | ObstructionToMixing §§1.1, 1.5, 1.6, 1.7, 5.24, 5.26; SimultaneousArithmeticRealization §1.3 |
| 519 | SimultaneousArithmeticRealization §§1.1, 1.2 |
| 556 | ObstructionToMixing §1.6; SimultaneousArithmeticRealization §1.3 |
| 579 | ObstructionToMixing §§1.7, 3.13, 3.15, 3.18, 4.19, 4.20, 4.21, 5.24, 5.26, 5.27; SimultaneousArithmeticRealization §1.3 |
| 607 | ObstructionToMixing §§1.3, 3.13, 3.15, 4.19, 4.20, 4.21, 5.26; SimultaneousArithmeticRealization §1.3 |

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
sections: 90 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The five roadmaps named are designs on the board, neither on main nor in an open roadmap pull request, which is all the check reads; each cited section was found in its design (previous paragraph). The plan declares no supplier addition (`gaps` is empty), and the README has no gap and no "must provide" line.

### Principles, completeness and form

No route-specific shortcut, re-planned roadmap, upward or cyclic supply, algorithm, sorry'd data or `set_option` was found; the certificate of 1.7 is a mathematical object, not a procedure. All 22 sections have a `*Needs:*` line, a status and (1.1–4.21) a Locators line; the layer order is forced by the needs (1.3 → 1.4, 1.6 → 1.7 → 3.12; 2.8 → 2.9 → 2.10 → 3.11 → 3.13 → 3.14 → 3.15; 2.8, 3.13 → 4.16 → 4.18–4.21) and the four layers are the roadmap's own grouping, not the two folders of the library. All 51 Checks were evaluated; each is true, with the one inexact sentence of C02, and each excludes a named wrong variant or a degenerate case. The README has no LaTeX delimiter, machine path, pull-request number or process narrative.

Headline theorems: panel activation 1.7(c); the fit 2.10(c); bridges 3.12, padded parades 3.14 and the walk 3.15; the stakes 4.16(c) and 4.21(b), (d). The design has no `Suggested.lean`; its Conventions say that the file will state no theorem and why. That reason holds at the pins: neither library has environments, stocks, sectors with the angular measure, matrix certificates, stages or length categories at a scale, and no roadmap module may be imported. There is nothing to probe for padding. Elaboration: not available (this lane does not elaborate; say so in the report); no Lean command was run.

Downstream use: panel activation (1.7(c)), 6 clauses: valid environment → SimultaneousArithmeticRealization §1.1(a); stock with Fits → its §1.1(e); packed piece → 1.3(c); `Up(tol/2, weight(all slots), weight(P_x))` → the Conventions (weight) and its §1.3; s ≤ tol → the environment's s; Ready(tol, table_P) → its §1.2(e), with "activates" from ActivationOfProjectedProductsPartII §4.14(c).

Downstream use: the stock of a stage and its ready gates (2.10(c), 3.12, 3.14, 3.15), 6 clauses: stage p and e(p) → ObstructionToMixing §1.1; medium → its §5.26; stock(p) → 2.8–2.10; Fits → SimultaneousArithmeticRealization §1.1(e); packed piece covering the open layers → 1.3(c) and 2.8(a); parade, padded piece, march and walk → 3.14 and 3.15.

Downstream use: stakes for the veto of ObstructionToMixingPartIII (4.16(c), 4.21(b)–(d)), 6 clauses: boards, prices, unit → ObstructionToMixing §§1.5, 1.6, 2.8; masks and share counts → 3.13; stake, scale, coin → 4.16; steps, rises, cylinders, passes → its §§3.13, 5.24, 5.26, 5.27; designs, suites, Regular, Good → its §§3.18, 4.20, 4.21; retained and lost masks → 4.20. The consumers' own filed texts cite the sections the Downstream consumers list names (ObstructionToMixingPartIII: §§1, 3, 8–10, 13–21; InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII: §1; VerticalFluxReductionPartIII: §§1–2).

### Filed text

The filed text (board issue 41707) has 22 numbered sections; section k is carried as section L.k with its statement, constants, quantifiers, status and citations (the Numbering convention gives the table). Citations of the hyperfinite roadmaps and of ObstructionToMixing follow those texts to their present section ids, without changing owner. The filed §17, stated for the stock of a stage, stays as 4.17(b) beside the general 4.17(a). The medium, which the filed text takes as the chosen one, is a parameter here, with the chosen medium as an instance; ObstructionToMixing §§5.26(e) and 5.27(d) support this. The Summary opens with the filed end goals and the chain to them. Beyond the filed text the design has the API of 1.1, clause 4.17(a), the medium as a parameter, the Checks, the worked values and the supplier contracts; all were reviewed above.

Filed text: 22 sections compared; departures: none

Source independence: 20 passages compared with 2 sources (the fifteen sampled sections against the library's declarations and docstrings; 1.1, 1.7(c) and three items of 4.22 against the library and the manuscript), none shared beyond formulas and names; largest share OAI26lib, 21 of 28 section-level locators; contents compared with OAI26lib (its files and import order) and with the manuscript's §§8 and 12.4.2: independent, the order within layers being forced by the needs lines listed above.

Research link: The README and OAI26lib (Geo/Relative.lean, Production.lean) place these constructions under the sampling-conditional obstruction to mixing of OpenAI (2026), OAI26TSF Theorem 12.9, which that collection's assemblies use for zeros and ranks of elliptic L-functions over ℚ and finiteness of Tate–Shafarevich groups. This rests on the README and the two sources as read, not on a check of those assemblies.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance for this roadmap, whose headlines are all carried by openai/math (OpenAI, 2026, unrefereed; no author matches the pull request's). The field test passes on its own: finite combinatorics and inequalities serving number theory.

## Not verifiable

- SimultaneousArithmeticRealization is a design still under review on the board; its §§1.1–1.6 were read at the three heads named above and agree with every use here, but its section ids are not yet those of an accepted text.
- ObstructionToMixingPartIII, InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII–III have filed texts and no design; the consumer list was compared with those filed texts only.
- Nothing was elaborated or built, here or in openai/math; the library was read as text.
- Automatic checks set aside as false positives: the 90 lines of the section check that say "no roadmap has that name" for ObstructionToMixing (47), SimultaneousArithmeticRealization (34), HyperfiniteLengthCategories (4), HyperfiniteLengthCategoriesPartII (1) and HyperfiniteLengthCategoriesPartIII (4); the five lines of the citation resolver for the same roadmaps. Each cited section was opened in the roadmap's design on the board.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c208b622bedade59fe982799581e93af847d5b3c", "job": "REV-DESIGN-ObstructionToMixingPartII~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x69"} -->
