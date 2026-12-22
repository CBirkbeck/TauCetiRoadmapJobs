Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartXI
Base: PressureLawsAndTaggedPackets
Owner: none

# Pressure laws and tagged packets, Part XI: tags, desks and batches, the ledger, swaps and wings, the descent of widths, the scalarised two-objective programme, and the seed

This target was filed as board issue #40995. The filed text is in packages/PressureLawsAndTaggedPacketsPartXI/filed.md, and the design reads all of it. This brief records the verdict and binds the design to the corrections G1–G10 below. The sections that matter most are G1 (Part XII cites some thirty clauses of this part by filed number), G4 (one owner for the separation lemma, shared with Part X's brief) and G5 (the floor and the seed law need only caps, not Destruction).

## Scope

Part XI belongs to the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets. The parts and their state on 2026-12-22:
- Part I: roadmap pull request #7656 (head 4300cfd), position 61 of the merge order.
- Part II: design #42128 (submitted).
- Parts III and IV: designs #42514 and #42520 (available).
- Parts V and VI: targets #40909 and #40971, triaged (briefs merged with board pull requests #42522 and #42556); no design yet.
- Part VII: target #40973, triaged (brief not yet merged).
- Parts VIII–X: targets #40984, #40990 and #40992 (claimed for triage).
- Part XII: target #40999 (available). It is this part's only consumer in the family besides Part X (G4).

The filing gives the subjects of all twelve parts. The README names the other parts by title.

Part XI restates material from the formal library OAI26lib, under `lean/OAI/NumberTheory/RankCircuits`: 32 files of the folder `Sharp/Protocols` (the rest of that folder is Part XII's), the scalarised programme `Sharp/LP.lean` with `Sharp/LP/`, and three neighbours (`DeskTheory/Core.lean`, `DeskTheory/Vanish.lean`, `Analytic/Box.lean`). It is the working layer beneath the coarse step, which Part XII proves and which is the library's form of OAI26RHE Lemma 3.130 (the class Coarse of Part I 2.11). It has five layers (names in G10):

1. **Tags, desks, batches and chests** (filed §§1–4).
   - §1: the calculus of tags and power tags; overlapping bands and the split of a band of ratio at most 2.
   - §2: reveals, merged desks, the relation Holds, and vanishing, with the separation lemma for forward worlds (G4).
   - §3: batches from images and reveals, Out and Copy, Mark and Sealed, the harvest bound on excess.
   - §4: entropy caps by alphabets, the chest of `𝒪_K` at width w and its log-count, Cubic, full batches.
2. **The ledger** (filed §§5–7): cold costs, postage and stamps, shots and tapes (§5); receipts, refundable mail, the decode clause, upgrades with sensors, the cold cap (§6); docks (§7).
3. **Swaps, bids and wings** (filed §§8–10): independent sums (combine) and rigs, swaps with their exact entropy balance (§8); bids and their payout (§9); wings, flights, slim rigs, the clip and stains (§10).
4. **The descent of widths and the scalarised two-objective programme** (filed §§11–12): the radix register and descent (§11); exchanges, seeds, Reach, Hard, Soft, the programme theorem with its coarse and sharp clauses, the scalarisation and the width lemma (§12).
5. **Order-one Gaussian batches, the floor and the seed** (filed §§13–14): Gaussian batches at order one, band-cost bounds, the floor (§13); narrow wings, kites, the fold, the gap, the seeder, the seed exchange and the seed law (§14).

**Imported by name and section, never restated.**
- *PressureLawsAndTaggedPackets* (Part I, #7656 at 4300cfd), at the README ids of G2: 1.3–1.11, 2.1–2.3, 2.5, 2.6, 2.8, 2.9, 2.11, 2.12, and 2.13 for the general forms of G5; 5.8 is named only in the paragraph on the analytic input.
- *PressureLawsAndTaggedPacketsPartIV* (design #42520), at the ids its brief fixes (its G1): 1.1(a), (d), (e), (f), the consequences of the flow laws; 4.8(c), lattice points of `𝒪_K` in boxes in Hartley coordinates.
- *PressureLawsAndTaggedPacketsPartV* (target #40909, triaged), at the ids its brief fixes (its G3): 1.1, decks and their independent sum; 1.2(b)–(e), rank and entropy of decks, data processing and the Ruzsa inequality.
- *Mathlib* (checked at the pin): `Filter.atTop`, `Filter.Eventually`, `Filter.Frequently`, `sInf` on ℝ with `csInf_le` and `le_csInf`, `Real.exp`, `Real.log`, `Real.add_one_le_exp`, `Real.log_le_sub_one_of_pos`, `Real.one_sub_inv_le_log_of_pos`, `Ideal.pow_right_mono`, `NumberField.RingOfIntegers`, `NumberField.discr`, `IsGalois`, `Real.eulerMascheroniConstant`; and, named only in the paragraph on the analytic input, `Chebyshev.tendsto_theta_div_atTop` (the filed "Part I §15(b)").

**Boundaries.**
- *Part I's classes are hypotheses here, not restated.* WAPI and the tag rule (2.1), Probing, Grading, Sensors and Laws (2.2–2.5), Harvest (2.6), Gaussian (2.8), Upgrade, Free, Scale, Fit, rate and SeedGate (2.9), Caps, Coarse, Calibrated and Destruction (2.11). Their instances are other parts' (WAPI: Part III; the pressure laws, Harvest, Rebates and Gaussian: Part IV; SeedGate inside Gates: Part X; Destruction: Part I 5.8). The README says this once, in prose, with no Needs edge.
- *Decks and the Ruzsa inequality are Part V's*; this part uses them for combine (§8(a)).
- *The coarse step, the cut, masks, payloads and packets are Part XII's.* Part XII takes this part's tags, batches, chests, ledger, swaps, bids, flights, stains, narrow wings, kites with their seed law and fold, the descent (§11(b)), the band-cost bounds (§13(b)), the floor (§13(c)) and both clauses of §12(b). This part takes nothing from Part XII.
- *The gate calculus is Parts V–X's.* This part never uses a stage, a selector, a game or a test at a station.
- *No analysis of zeros.* No section uses a zero of a zeta function or a count of primes. Calibrated and the statement P of RankAndOrderOfVanishing §4.1 (#7620) are neither hypotheses nor conclusions here; they are named only in the paragraph on the analytic input, which keeps the filed account (Part XII obtains them; their instance rests on Part I 5.8, whose step on zeros Part I records and does not follow). G5 makes explicit that the floor and the seed law need only caps, which Part I 2.13 derives from Laws and Rebates without that step.

**Why `part-ii`.** The target is one part of the family that Part I opened, and it continues Part I in the same direction: Part I states the coarse input as a hypothesis of Destruction (2.11), Part XII proves it, and this part supplies the calculus on desks and batches and the scalarised programme on which that proof runs. Part I is the Base, by the board's convention for the later parts of a family (the briefs of Parts II–VII use it).

**No merge, not a duplicate.** I compared the target by object with every open target and design on the board, with the roadmaps on main and at open heads, and with Mathlib and Tau Ceti; the report gives the details. In short:
- *Part XII* consumes this part and owns different statements (perturbation plans, the hard and soft steps on a kite, the coarse step, the cut, packets). Its filing cites this part by section and declaration and restates none of it.
- *Parts V–X* own decks, stages, the selector, ties, triforms, tokens and the tests at stations. The only statement two filings share is the separation lemma for forward worlds, filed here (§2(d)) and needed by Part X's claim M3 (moved there by Part V's brief); G4 assigns it one owner.
- *Homonyms in other families are different objects* from other folders of the library: tapes of engines (PressureLawsAndTaggedPacketsPartII §5), receipts and the stains of SimultaneousArithmeticRealization (Part IV, from `EllipticRank/Gate`, `EllipticRank/LEX` and `DeskTheory/Flight.lean`), wings(A, s) of SimultaneousArithmeticRealization Part II, rigs of SamplingFromExpandingNets Part I (`EllipticRank/SAM`), tapes and rigs of ActivationOfProjectedProducts Part IV (`EllipticRank/Apex`), docks of RestrictionToSynchronizedIntervals Part II.
- *The scalarised programme (§12) has no other owner.* ParetoEfficiencyAndScalarization (#4756) proves the classical weighted-sum and Chebyshev scalarisation theorems for Pareto efficiency; §12's lower envelope is a weighted-sum infimum of two objectives, but none of #4756's statements is used here. It is a comparison in §12's Classification, not a supplier.
- No roadmap on main or at an open head mentions `Sharp/Protocols`, `Sharp/LP`, swaps of desks, bids, wings, kites or a radix register in this sense; Mathlib and Tau Ceti have nothing on desks or flows.

## Corrections and generality (binding on the design)

### G1. Section ids are the filed numbers

Part XII cites this part by filed number and clause letter: §§1(b), 1(c), 1(d), 2(a), 2(b), 2(c), 3(a)–(d), 4(a), 4(c), 4(d), 6(a), 6(b), 7(a), 7(c), 8(b), 8(c), 9, 10(a)–(d), 11(b), 12(a)–(c), 13(a)–(c), 14(a), 14(e) and the Notation (the report lists where). Part V's brief cites §2(d). As in the briefs of Parts IV–VII, the minor id is the filed number:

| Layer | Filed §§ | README ids |
| --- | --- | --- |
| Layer 1 | §§1–4 | 1.1–1.4 |
| Layer 2 | §§5–7 | 2.5–2.7 |
| Layer 3 | §§8–10 | 3.8–3.10 |
| Layer 4 | §§11–12 | 4.11, 4.12 |
| Layer 5 | §§13–14 | 5.13, 5.14 |

If a check refuses ids that are not contiguous, use 1.1–1.4, 2.1–2.3, 3.1–3.3, 4.1–4.2 and 5.1–5.2. Either way:
- the Conventions carry a table from every filed § to its README id;
- every section keeps its clause letters; the general forms of G5 are sub-clauses appended to the filed clause, not new sections;
- the filed Notation paragraph becomes the README's Conventions, keeping the library names that Part XII cites (Mark, Sealed, Holds, Out, Copy, Cubic, Overlap, Tape, Receipt, Refundable, Rig, Swap, Bid, Slim, Wing, Kite, Gap, Seeder, Exchange, AtWidth, Seed, Reach, Hard, Soft, and the quantities cold, postage, stamp, join, combine, chest, roll, digit, gain, fuel, deficit, lot, drift, delay, starting, lag).

### G2. Citations of the suppliers by their README ids

The filing cites Part I by the numbering of Part I's filed issue. Part I's README at 4300cfd numbers them:

| Filed citation | Part I README id |
| --- | --- |
| §1(b): the cut law and the product rule of a signal model | 1.3 |
| §1(c): ghost components, the ideal branch(v, 0) | 1.4 |
| §1(d): worlds, Tag, Carries, forward | 1.5 |
| §2: tests, exact reads; contexts, Q, ent; the flow laws with `ent ≤ rangeLog` (the filed §2(c)) | 1.6, 1.7, 1.8 |
| §3, §3(a): setups, desks, H_x, e_x, ht_x, tickets, liquid, Dom, Vanish, Tag_x(b, f), PowerTag | 1.9 |
| §3(b): batches, Tagged, Cube, excess | 1.10 |
| §3: edge and target_K (ℓ_b, μ_b and L·b are in Part I's Conventions) | 1.11 |
| §4: the world rules, the tag rule, WAPI | 2.1 |
| §5(a): Probing with its quiet law | 2.2 |
| §5(b): Grading (fresh desks, merges, images, kernels, blocks) | 2.3 |
| §5(d): Sensors (its sensor clause); Laws | 2.5 |
| §6(a): Harvest | 2.6 |
| §7: Gaussian, vol_K, feeG_b, span | 2.8 |
| §8, §8(a): Upgrade, Free, Scale, Fit, rate, Cube of an element, SeedGate | 2.9 |
| §9(a)–(d): Caps, Coarse, Calibrated, Destruction | 2.11 |
| §10: the tiling radius r_K (Part I writes r_F) | 2.12 |
| §15(b): the qualitative prime number theorem | Mathlib `Chebyshev.tendsto_theta_div_atTop` (Part I's Scope says so) |
| §16(d): Destruction from WAPI, Laws, Harvest and Rebates | 5.8 |
| (not filed) caps from Laws and Rebates | 2.13 (G5) |

Part IV: the filed §1(a), (d), (e), (f) are 1.1(a), (d), (e), (f); §8(c) is 4.8(c). Part V: §1(c) is 1.1 (the independent sum of decks); §2(b)–(e) is 1.2(b)–(e).

### G3. Single direction of supply; the order of sections

**Suppliers.** Every Needs line names only this part's earlier sections, Part I, Part IV 1.1 and 4.8, Part V 1.1 and 1.2, and Mathlib. No Needs line names Parts II, III or VI–XII. The filed mentions of Part XII (the Scope, the analytic input, §§12(b), 13 and 14) become Scope and Consumers prose.

**The library's imports are not the order.** Read at commit 25d68c0, some files import files of later sections: `Overlap.lean` (§1) imports `Wings.lean` (§10); `Chest.lean` (§4) imports `Mixing.lean` (§8) and `Sharp/Encoder.lean`; `Ticketed.lean` (§6(b)) imports `Swap.lean` (§8); `Shift.lean` (§§6(b), 11(b)) imports `Cashbox.lean` (§11(a)); `Wings.lean` (§10) imports `Sharp/LP.lean` (§12). I read the routes: none of these is a mathematical dependency. The README keeps the filed order, and the design checks that each route uses only earlier sections. Two places need a change of wording:
- *§6(b), equip.* The statement is its two clauses (the refund passes to the upgraded mail; the clearing clause). The sentence "these make (y, Y, mail∘p, ticket∘p, ρ, (s_i∘p)_i) a rig in the sense of §8(b)" moves to §8(b), as a lemma there that cites §6(b).
- *Pairs.* §10 defines lot(w) as a set of pairs (cost, deficit) ∈ ℝ²; §12 defines pairs, regions and the programme. Pairs are points of ℝ² with coordinates x and d; the Conventions define them once, and §§10, 12 and 14 use them. The region of a kite (§14(a)) uses §12(a).

**The Classification remark of §2(d) is stale.** The filing says that "the route of Part V §6(a) takes the same lemma". Part V's brief (its G1, claim M3) moved that claim to Part X. The remark becomes a Consumers remark (G4).

### G4. The separation lemma for forward worlds has one owner: this part

The separation clause of §2(d) (a map on a finite α vanishes on a forward world as soon as integer-valued maps with vanishing positive-cell projections separate its distinct values) is stated here, as filed, T2. Its statement uses only Part I 1.4–1.5 and its route only Part I 1.3–1.5 (library: `DeskTheory/Vanish.lean`, `mem_of_sep`, `ups`, `statics`, `vanish_of_sep`).

Part V's brief left its home to Part X's triage, because Part X's claim M3 (for the trivial hue, frozen iff the world vanishes) needs it. This brief keeps it here:
- the lemma is filed here and nowhere else;
- this part takes nothing from Parts VI–X, so Part X citing §2(d) creates no cycle; it places Part XI before Part X in the merge order;
- moving it to Part X would make Part X, and through it Parts VI–IX, suppliers of this part, for one lemma.

If Part X's brief has already placed it in Part X, a maintainer picks one owner and the other part cites it; the statement must not be planned twice (R2).

### G5. The floor and the seed law need only caps: the general statements

The filed §13(c) (the floor) and §14(e) (the seed law) take Destruction (Part I 2.11) as a hypothesis. Their routes use only its first clause, caps. I read the library: `Wing.floor` (`Floor.lean`) uses `Destruction.caps` at the wing's order m, and `Kite.seed` (`Seed.lean`) uses the floor at the kite's order m and at order 1 (the low wings). The design states, beside the filed forms:
- **(a) The floor from caps, §13(c)(i′).** For κ : K → F, m ∈ ℕ, T ≥ 0 with Caps(κ, m, T), and ε > 0: for large w, every wing with that m and every batch flying at w have deficit ≥ −ε. No Galois hypothesis is needed: the route applies the cube clause of Caps to the batch, with ℓ_high = ℓ_b, and gives deficit ≥ −Te^(−w)/L. The lot bounds (cost ≥ 0, deficit ≥ −1) keep Harvest and K Galois, which the cost bound of §10(a) needs.
- **(b) The seed law from caps, §14(e)′.** The filed hypotheses with Destruction replaced by: Caps(κ, m, T) and Caps(κ, 1, T′) for some T, T′, m the kite's order.
- **(c) The composite, §§13(c)(i″), 14(e)″.** For K Galois and P with Laws and Rebates, Part I 2.13 gives Caps(κ, m, T) for every m. So the floor and the seed law hold with Rebates in place of Destruction. These forms rest on no statement about zeros.
- **The filed forms stay final targets as filed.** Each follows in one line from the general form and the first clause of Destruction (Part I 2.11). Part XII cites them by their filed ids.

### G6. Definitions without choice

The library fixes several objects by choice: the merged desk `pair` and the product desk `pi` (`Desk.lean`, by `Grading.merge … .choose`), the reveal `reveal` (`Desk.lean`), the rounding `approx` (`Analytic/Box.lean`, `exists_har_close … .choose`) and, in routes, a full chest batch. The README makes no choice in a definition:
- *Reveals.* A reveal of f on x is defined as a predicate on (k, r): a kernel of Part I 2.3 with a block for every ε > 0. Existence is a lemma under Grading. Every statement quantifies over reveals.
- *Merges.* "z is a merge of x and y" is a predicate: z is a desk on α × β given by the merge clause of Part I 2.3 for the two-desk context. §2(b)'s facts hold for every merge, and existence is a lemma. The same for products of finite families.
- *combine.* §8(a) defines combine(x, X, y, Y) without a merge: as the entropy ent_c(join(X, Y)) on the two-desk context c (Part I 1.7), which is the deck entropy of mk(x, 0, X) + mk(y, 0, Y) (Part V 1.1–1.2). The identity combine = H_z(join(X, Y)) for every merge z is a lemma (H_z = ent_c by the merge clause).
- *Rounding.* §11(a) takes a rounding map approx : ℝ^(Arch K) → 𝒪_K with |har_σ(approx(c)) − c_σ| ≤ r_K as a parameter; its existence is a lemma from Part IV 4.8(c) (or Part I 2.12). roll, mirror and digit are defined for a given approx, and decoding holds for every one.
- *Chests and lots* are sets defined by predicates (chest(K, w) = {y : Cube(w)}, finite by a lemma; lot(w) by existence of a batch flying at w). No `.choose`, `.some` or `Classical.choice` appears in a definition of `Suggested.lean`.

### G7. Corrections of wording

- *§1(a).* The library's `Tag.mul_const` and `Tag.map` both assume α finite; the projected signal is a finite sum over α. The README attaches "α finite" to both clauses (multiplication by a constant, and the change of field along j); closure under sums and differences holds for every α.
- *§1(b).* Part I 1.9 already states that PowerTag passes to every band strictly inside b and to every lower order. The README cites that and states only what is new: passage to every c ⊆ b in the non-strict sense of the Conventions (every band strictly inside c is strictly inside b).
- *§2(c).* The filing states "under Laws" for Holds from Carries and Dom. The library's `Holds.of_dom` sits under `[Laws P]` but uses only `Dom.le_ent` (`DeskTheory/Core.lean`), which needs the flow laws of Part I 1.8, and Grading contains them (Part I 2.3). The README states this clause, and its consequences for kernels, upgrades and the two projections of a merge, under Grading, the hypothesis of §2; the filed form under Laws follows.
- *§§6(b), 10, 12.* As in G3.
- *The analytic input.* The filed "Part I §15(b), proved there without hypothesis" is Mathlib's `Chebyshev.tendsto_theta_div_atTop`, which Part I's Scope names; "Part I §16(d)" is Part I 5.8.

### G8. Notation the README must disambiguate

The filing reuses several letters and words:
- *p* is the price aμ_b of a wing (§10), the map in Holds(x, y, p), a batch in §10(d), the relative bandwidth of Soft (§12) and the prime of a world (Part I). Recommended: p_t for the price of a wing t (as Part XII writes), π or prev for maps, another letter for the stained batch; p stays the relative bandwidth in §12.
- *e and h* are entropies and heights of desks, per lane, of shots and wing-scaled (§10(a)), and h is also a pair of §12 and a depth in Free. Recommended: e_t(x), h_t(x) for the wing-scaled quantities (as Part XII writes), and a distinct letter for pairs.
- *Λ* is the lag parameter of AtWidth and Seed (§12) and Part I's measure Λ (1.2). Rename the lag parameter (the library writes K; Θ is free).
- *r* is the price of a reveal, the tiling radius r_K, the kite's parameter and the refunds r_i of a bid; *L* is the power of 2 of a wing, the multiplier of a bid and a field in §1(a); *w* is a world (§1(a)), a width and a bid parameter (§9); *D* is SeedGate's constant, a bid parameter and the constant of §12(b).
- *Words with other meanings.* The README says once that Mark(κ, b, m, x, X) is not the marker Mark(l, a) of Part V 2.3; that a tape is not a tape of an engine (PressureLawsAndTaggedPacketsPartII §5); that Hard and Soft are not the hard and soft modes of designs (Part I 2.10); that pair(x, y) (a merged desk) is not a pair of §12; that digit (§11(a)) is not Digits of Part V 4.8; that Exchange (§12(a)) differs from the exchange of §14(d), and Gap (§14(b)) from the gap of the width lemma.

### G9. Locators

- *The manuscript* (OAI26RHE) is cited by printed numbers only, never by lines of `build/main.tex` as the filing's Known sources does. I checked in the PDF text: 3.6.9 "Comparing packets at different widths and orders" and Definition 3.127 "Infimum at a prescribed width" on p. 261; 3.6.10 "High orders with exponentially small entropy deficit" and Lemma 3.130 "Packets at high frequencies" on p. 264. Printed pages equal page positions.
- *The library* (OAI26lib) is cited by path and declaration name. The filed Source lines give file lines; I checked them for every file except `Sharp/LP/Seed.lean` (R4), and they match the declarations listed under Final targets. The README gives declaration names; line numbers go in reports only.
- *The comparison claims.* §12's Classification (Definition 3.127 takes the infimum B_D(w, s) of aX + s(w − e/d) over tagged packets at width w; no dual programme, no Farkas lemma) is accurate. For §11(b), the design may add that the manuscript's descent of widths (the paragraph on removing a lowest digit, 3.6.9, p. 261) divides by an integer with a revealed remainder, where the library uses the radix register of §11(a); Part XII §10 carries the full comparison. The design keeps them as Classification prose, in its own words, and adds the comparison with ParetoEfficiencyAndScalarization.

### G10. Layers named by their mathematics

- Layer 1: tags, desks, batches and chests.
- Layer 2: the ledger: cold costs, tapes, receipts and docks.
- Layer 3: swaps, bids and wings.
- Layer 4: the descent of widths and the scalarised two-objective programme.
- Layer 5: order-one Gaussian batches, the floor and the seed.

No layer is named after a chapter of a source. "High frequencies" in the filed title is the manuscript's name for Lemma 3.130; the README's title names this part's mathematics instead.

## Final targets

**Statuses.** As filed: T1, the route is complete from Mathlib, the cited sections and earlier sections; T2, the statement is exact and the route is an outline of the library's steps. T2 sections: the separation of §2(d), §11(b), the sharp clause of §12(b), §14(c)–(e). Every other section is T1 or a definition. Nothing was built. I checked by hand the arithmetic of §§1(d), 4(b), 10(a), 11(a), 12(b) (coarse clause), 12(c) (exchange inequality and width lemma), 13(b) and 14(a)–(b); the report gives the details.

**Library paths.** Under `lean/OAI/NumberTheory/RankCircuits` at commit 25d68c0; `PR` is `Sharp/Protocols`.

**What each entry fixes.** Each target restates every clause of its filed section in the design's own words. The summaries fix the objects, the headline claims and the corrections; they do not repeat every clause. Throughout, κ : K → F is a ring map, F the field of the setup P.

### Layer 1: tags, desks, batches and chests

- **T1 (§1) The calculus of tags.**
  - (a) Tags of a world are closed under sums and differences; for α finite, under constant multiples and change of field along j : K → L with v′∘j = v (G7).
  - (b) Vanishing gives PowerTag; closure laws; transfer along Vanish(g − f); passage to c ⊆ b (G7); change of field; PowerTag of order 1 is the simple tag of κ∘f (Part I 1.9); under WAPI and K Galois, transport along Carries.
  - (c) Overlap(b; l, r); tags on l and r give tags on b, for maps and for batches.
  - (d) A band of ratio at most 2 splits into overlapping l, r with ratios at most 3/2, ℓ_b ≤ 16ℓ_c, ℓ_l + ℓ_r ≤ ℓ_b + ε and (μ_l + μ_r)y ≤ μ_b(y + 1).
  - Status T1. Library: `PR/World.lean` (`Tag.add`, `Tag.sub`, `Tag.mul_const`, `Tag.map`); `PR/PowerTag.lean` (`Vanish.powerTag`, `carry`, `narrow`, `const`, `add`, `sub`, `of_vanish_sub`, `mul_const`, `sum`, `map`, `one_iff`); `PR/Overlap.lean` (`Overlap`, `Overlap.tag`, `Overlap.batch`, `HalfBand`, `split_band`).
- **T2 (§2) Reveals, merges, Holds and vanishing.** Under Grading.
  - (a) Reveals (G6) and the facts used below, including liquid_k(t) + r ≤ liquid_x(t) and the cold subgradient.
  - (b) Merges and finite products of desks (G6): carries, entropies, H of pulled-back maps, the liquid and height bounds.
  - (c) Holds(x, y, p): reflexive, composes, carries maps and vanishing; from Carries and Dom, from a reveal's kernel, from an upgrade, and for both projections of a merge.
  - (d) Vanishing of functions of vanishing maps; the separation lemma for forward worlds (T2, G4); under Probing, pairs and families of vanishing maps vanish; under Probing and Grading, Vanish_x(f) gives H_x(f) = 0, so Vanish_x(id) gives e_x = 0.
  - Status T1; the separation T2. Library: `PR/Desk.lean`, `PR/Holds.lean`, `DeskTheory/Core.lean` (the kernel lemmas `liquid`, `liquid'`, `ht'`), `DeskTheory/Vanish.lean` (`mem_of_sep`, `ups`, `statics`, `vanish_of_sep`, `Vanish.prod`, `vanish_pi`, `H_zero_of_vanish`, `Vanish.H_zero`).
- **T3 (§3) Batches from images and reveals; sealed batches.** Under Grading; I, J finite nonempty.
  - (a) Out and Copy; tags and cubes pass to the output batch.
  - (b) Spread over #J copies.
  - (c) Image batches, and batches from a reveal with height r/#I + ε per lane.
  - (d) Under Harvest and K Galois, Tagged batches have excess ≥ 0. Mark and its laws; Sealed batches from images and from reveals; (mμ_b/n_K)·H_x(X) ≤ r for a reveal under Harvest.
  - (e) Lane identities; Copy does not increase excess.
  - Status T1. Library: `PR/Batches.lean` (`On`, `Out`, `Copy`, `Out.tagged`, `Out.cube`, `spread`, `copy_spread`, `Tagged.harvest`, `Desk.image_batch`, `Reveal.out`); `PR/Sealed.lean` (`Mark`, `Sealed`, `holds`, `joined`, `image`, `batch`, `harvest`, `lane_e`, `lane_h`, `lane_excess`, `copy_excess`).
- **T4 (§4) Chests.**
  - (a) Under Laws, H_x(f) ≤ log #A, and ≤ #N·log #s for values in s^N.
  - (b) chest(K, w) = {y ∈ 𝒪_K : Cube(w)}; if 4r_K ≤ e^w it is nonempty and |log #chest(K, w) − n_K(w − R_K/2)| ≤ n_K·4r_K/e^w (from Part IV 4.8(c)).
  - (c) The cube cap H_x(X) ≤ #N·n_K(w − R_K/2 + 4r_K/e^w); the laws of Cubic.
  - (d) Full batches on s^N with ht = 0; on the chest they are Cubic(w).
  - Status T1. Library: `PR/Chest.lean` (`H_cap`, `H_support`, `Cubic`, `chest`, `chest_exp`, `cap`, `full`, `full_cube`); `Analytic/Box.lean` (`box_exp`, `ball_exp`).

### Layer 2: the ledger (under Laws)

- **T5 (§5) Cold costs, stamps and tapes.**
  - (a) cold_x(t) = Q_x(none, 0, t): zero at 0, monotone, the subgradient bound, finite sums, merges and the second projection; the stamped budget of a reveal.
  - (b) Shots and tapes of (x, s, f), with their entropy, height, liquid and cold clauses. **Theorem:** every (x, s, f) has a tape (induction on s).
  - Status T1. Library: `PR/Tariff.lean` (`cold`, `cold_add`, `cold_sum`, `cold_merge`, `cold_snd`, `postage`, `stamp`, `stamp_budget`); `PR/Tape.lean` (`Shot`, `Tape`, `make`).
- **T6 (§6) Receipts, refundable mail and tickets.**
  - (a) Receipts, with income ≤ H_x(mail); Refundable(mail, ticket, ρ); its pull-back; Refundable(mail, 0, 0); assembly from jointly injective posts with paid depths.
  - (b) The decode clause (H_x(X) = e_x when every clearing desk has e = 0, and when Vanish_x(R) with (X, R) injective); equip, as two clauses (G3); the cold cap.
  - Status T1. Library: `PR/Parcel.lean` (`Receipt`, `Receipt.cap`, `prior`, `Refundable`, `comp`, `zero`, `assemble`); `PR/Ticketed.lean` (`full_signal`, `upgrade_holds`, `equip`, `cold_cap`); `PR/Shift.lean` (`H_determine`).
- **T7 (§7) Docks.**
  - (a) H_x((f_i)_i) ≤ Σ_i H_x(f_i).
  - (b) Under WAPI and K Galois, order-one tags on finitely many bands at entropy loss Σ ℓ_(b_i) (the sensor clause of Part I 2.5).
  - (c) The marked form on the doubled bands c_i, at loss #N(#t·log 2 + ε).
  - Status T1. Library: `PR/Dock.lean` (`joint_cap`, `dock`, `land`).

### Layer 3: swaps, bids and wings (under Laws; A an abelian group)

- **T8 (§8) Independent sums, rigs and swaps.**
  - (a) combine (G6): symmetric, at least each entropy; the Ruzsa inequality H_y(Y) + combine(x, X, z, Z) ≤ combine(x, X, y, Y) + combine(y, −Y, z, Z) (Part V 1.2(e) with φ = id); domination and vanishing monotonicity.
  - (b) Rigs, test(D, d), standbys; an upgraded refundable mail with sensors is a rig (moved from §6(b), G3).
  - (c) **Theorem: swaps.** Swaps exist; each shot's desk is a standby. Balance: combine(x, X, y, Y) + income + Σ_i e(S_i) = e_x + e_y, with the tape's desk of entropy 0. Expense: r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket). Paid, and the free form under Free (Part I 2.9).
  - Status T1. Library: `PR/Mixing.lean` (`join`, `combine`, `deck`, `comm`, `left`, `right`, `ruzsa`, `dom_left`, `dom_right`, `via_add`, `via_right`); `PR/Swap.lean` (`Rig`, `Rig.test`, `Rig.Standby`, `Swap`, `make`, `standby`, `stopped`, `mail_cap`, `total`, `expense`, `paid`, `warm`).
- **T9 (§9) Bids.** Bids of a rig at (u, w, q, D, L, E, C), credits, settlement. **Theorem:** for a swap with u·combine = u·e_x + Δ, the losses are ≥ 0 with sum ≤ Δ + E; Σ_i p_i·loss_i ≤ qΔ + DE; the payout w·r + Σ credits ≤ w·ht_x + C + qΔ + DE + L(Δ + E). Status T1. Library: `PR/Bid.lean` (`Bid`, `credit`, `Settled`, `total`, `recovered`, `recovery`, `payout`, `payout_settled`).
- **T10 (§10) Wings, flights, slim rigs and stains.**
  - (a) Wings t = (b, m, L, a) with Scale and Fit (Part I 2.9); high band, p_t, q_t; the inequalities 0 < q ≤ p ≤ 2, ℓ_b ≤ 2p ≤ 4ℓ_b, b_b ≤ 2a_b; low wings; e_t, h_t, cost, fuel, deficit, flying, lot; Copy; fuel bounds; cost ≥ 0 under Harvest; eu and hu.
  - (b) Batches flying from a reveal; gain(x, g) ≥ 0; **the flight**: a swap with a settled-type bid moves a flying batch to width w′ with entropy increased by the gain and the cost bound as filed.
  - (c) Slim rigs; the gap inequality; **the clip**.
  - (d) **The stain** of a batch by another.
  - Status T1. Library: `PR/Wings.lean` (`Wing`, `high`, `p`, `q`, `price`, `rate`, `low`); `PR/Flying.lean` (`eu`, `hu`, `fuel`, `e`, `h`, `cost`, `deficit`, `lot`, `Fly`, `copy`, `fuel_bounds`, `Fly.nonneg`, `cash_out`); `PR/Flight.lean` (`gain`, `gain_nonneg`, `gain_lower`, `step`, `Slim`, `income`, `gap`, `Wing.clip`); `PR/Staining.lean` (`stain`).

### Layer 4: the descent of widths and the scalarised two-objective programme

- **T11 (§11) The radix register and the descent of widths.**
  - (a) For n ≥ 2, k ≥ 1 and f : {0, …, k − 1} → 𝒪_K: roll, mirror and, for a rounding map approx (G6), digits. The register and the digits determine f. Under Cube(w) of every f(i): the closeness bound e^w/(2(n − 1)), Cube(w + k log n) of the register, and Cube(v) of the digits when e^w/(n − 1) + 2r_K ≤ e^v; Mark of the rolls, and of the digits when the register vanishes. T1.
  - (b) **Descent.** Under Laws, WAPI, Harvest and K Galois, a Sealed(κ, b, m, w) batch and v ≤ w with 4r_K ≤ e^v give a Sealed(κ, b, m, v) batch with no larger excess and e_x ≤ e_y + n_K(w − v + 4r_K/e^v + 3e^(v−w)); the wing form for flying batches. T2.
  - Library: `PR/Cashbox.lean` (`roll`, `mirror`, `digit`, `decode`, `close`, `last`, `smaller`, `tag_roll`, `tag_digit`); `Analytic/Box.lean` (`exists_har_close`, `approx_close`); `PR/Shift.lean` (`descend`); `PR/Flying.lean` (`Fly.descend`).
- **T12 (§12) The scalarised two-objective programme.** Pure real analysis: Needs Mathlib only.
  - (a) Definitions: Exchange(k, g; h, l, h′, l′, t), AtWidth, Seed, Reach, Hard, Soft, with the lag parameter renamed (G8).
  - (b) **Theorem.** (coarse) For every C ≥ 1 some D ≥ 1 (the library's is 122C + 406C⁶) such that for large t, all M ≥ e^(t/10), every region and X, Λ ∈ [0, Ct] × [1, Ct], Seed and Hard(R, M, C, g ↦ C(t + g)) give Reach(R, Dt, e^(−10t)). T1. (sharp) For every C ≥ 1 some D ≥ 1 such that Seed, Hard(R, M, C, 0) and Soft(R, p, C) give Reach(R, X + D(p log(3/p) + g⁶/M), e^(−g)) for every g ≥ 1. T2.
  - (c) The scalarisation B_A(s); the exchange inequality for margins; the width lemma; Reach from Seed; d ≥ −1 where Reach meets Seed. T1.
  - Library: `Sharp/LP.lean` (`Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft`, `Solution`); `Sharp/LP/Exchange.lean` (`value`, `B`, `Okay`, `w`, `margin`, `exchange`); `Sharp/LP/Seed.lean` (the width lemma; R4); `Sharp/LP/Reach.lean`; `Sharp/LP/Coarse.lean` (`factor`, `main`); `Sharp/LP/Iterate.lean` (`down`, `clip`, `up`); the closed term `solution` in `Sharp/LP/Solution.lean`.

### Layer 5: order-one Gaussian batches, the floor and the seed (under Laws, except §13(b) and the floor)

- **T13 (§13) Order-one Gaussian batches; the floor.**
  - (a) Under Gaussian (Part I 2.8), g ≥ 10, for large v: Sealed(κ, b, 1, v + g + 1) batches with the filed entropy and height bounds, and the low-wing cost and deficit bounds.
  - (b) Band-cost bounds: the edge bound, ℓ_b ≤ 1, the target bound, a_b·target_K(b) ≤ R_K/2 + 10, and the wing form a·target_K(b) ≤ p(R_K/2 + 4 log(3/p₀)).
  - (c) The floor, as filed (Destruction, K Galois), and its general forms (G5(a), (c)); the lot bounds under Harvest; the zero batch in every lot; 4r_K/e^w ≤ ε for large w.
  - Status T1. Library: `PR/Single.lean` (`single`, `low_cost`, `low_deficit`, `seed`, `low`); `PR/BandCost.lean` (`edge`, `ell_one`, `target`, `coarse_target`, `Wing.target`); `PR/Floor.lean` (`debit`, `broad`, `floor`, `bounds`, `zero`).
- **T14 (§14) Kites and the seed exchange.**
  - (a) Narrow wings and their existence with a prescribed high band; kites (0 < r ≤ p/10000), drift, wing(u), the monotonicity and price bounds, the region of a kite, the entropy bound e_t(x) ≤ (w + 1)/L, and **the fold** onto the base. T1.
  - (b) Gap(t, s, ε), q_s + ε − q_t ≤ 9ε, delay; kites give Gap(wing u, wing v, r(v − u)). T1.
  - (c) **The seeder**, its rig and bid, the income bound, and the recovery of a low pair from a swap. T2.
  - (d) **The seed exchange.** Exchange(λ, φ; h, l, h′, l′, Δ) between the lot of t at Lv and the low lot of s at v. T2.
  - (e) **The seed law**: starting(K) ∈ [0, R_K + 30], lag(K, D) ≥ 1, and Seed(region, starting(K), lag(K, D)), as filed and in the general forms of G5(b), (c). T2.
  - Library: `PR/Wings.lean` (`Kite`, `drift`, `band`, `wing`, `start`, `inside`, `high`, `gap`, `increase`, `bounds`); `PR/Sink.lean` (`Narrow`, `make`); `PR/Flying.lean` (`Kite.region`); `PR/Fold.lean` (`entropy_bound`, `fold`); `PR/Seeder.lean` (`Gap`, `delay`, `rate`, `Seeder`, `Gap.seed`); `PR/SeedRig.lean` (`rig`, `bid`, `income`, `recover`); `PR/SeedExchange.lean` (`exchange`); `PR/Seed.lean` (`lag`, `seed`); `PR/CoarseShape.lean` (`Kite.starting_bound`).

**Headlines for `Suggested.lean`.** In order of priority (R3):
1. §12(b), the programme theorem (coarse and sharp), and §12(c), the exchange inequality and the width lemma. They need only Mathlib and a handful of local definitions on ℝ².
2. §1(d), the split of a band; §13(b), the band-cost bounds (with edge and target_K defined locally from `NumberField.discr` and `Real.eulerMascheroniConstant`); §14(a)–(b), the geometry of kites and the gap.
3. §11(a), the radix register over `𝓞 K` with Hartley coordinates, for a given rounding map.
4. §4(b), the chest count, with the tiling radius as a hypothesis.
5. If a local restatement of setups and desks elaborates: §8(c) (the swap balance), §13(c)(i′) (the floor from caps) and §14(e)′ (the seed law from caps).

## Suppliers

This part comes after all of these in the merge order.

- **PressureLawsAndTaggedPackets** (Part I; roadmap pull request #7656, head 4300cfd; merge order position 61). The ids of G2.
- **PressureLawsAndTaggedPacketsPartIV** (design #42520, available; not in the merge order). 1.1(a), (d), (e), (f) and 4.8(c). Through it, the addition to SieveMethodsAndPrimePatterns after 0.11a (counting by a tiling), which this part does not cite directly.
- **PressureLawsAndTaggedPacketsPartV** (target #40909, triaged; no design yet; not in the merge order). 1.1 and 1.2(b)–(e). Through it, the addition to EntropyAndSourceCoding Layer 1, which this part does not cite directly.
- **Mathlib**: the names listed under Scope.
- **Named, not suppliers:** RankAndOrderOfVanishing §4.1 (#7620) and Part I 5.8, in the paragraph on the analytic input; Parts III, IV and X as the homes of instances of Part I's classes (Boundaries); ParetoEfficiencyAndScalarization (#4756), in §12's Classification.

## Consumers

- **PressureLawsAndTaggedPacketsPartXII** (#40999). It cites §§1(b)–(d), 2(a)–(c), 3(a)–(d), 4(a), 4(c), 4(d), 6(a), 6(b), 7(a), 7(c), 8(b), 8(c), 9, 10(a)–(d), 11(b), 12(a)–(c), 13(a)–(c), 14(a), 14(e) and the Notation, for its plans, steps, the coarse step (its §10), the cut (its §11) and the packets. Its library files: `PR/Plan.lean`, `Padded.lean`, `Address.lean`, `Raw.lean`, `Tally.lean`, `Trial.lean`, `Slim.lean`, `Finance.lean`, `Margin.lean`, `Advance.lean`, `Tune.lean`, `Update.lean`, `Load.lean`, `Coarse.lean`, `Cut.lean`, and the parts of `Sink.lean` and `CoarseShape.lean` that are not restated here.
- **PressureLawsAndTaggedPacketsPartX** (#40992): the separation lemma of §2(d), for its claim M3 (G4).
- **Other families.** None found: no open target or design outside this family uses desks with reveals and merges, swaps, bids, wings, kites or the scalarised programme in this sense.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition. Repository openai/math at commit 25d68c0, file `paper.pdf`. Apache-2.0; licence class author-page; certified in this package's `sources.toml` under the same key as Parts I–VII. Machine-written and not refereed. Locators: 3.6.9 and Definition 3.127 (p. 261); 3.6.10 and Lemma 3.130 (p. 264) (G9).
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory/RankCircuits`. Apache-2.0; author-page; certified, keyed by `Sharp/Protocols/Seed.lean`. Read through the sources service at the same commit: the 32 files of `Sharp/Protocols` named under Final targets, `Sharp/LP.lean`, `Sharp/LP/{Exchange, Reach, Coarse, Iterate, Solution}.lean`, `DeskTheory/Core.lean`, `DeskTheory/Vanish.lean`, `Analytic/Box.lean`. The service refuses `Sharp/LP/Seed.lean` ("unrecognised file"); R4.
- **Nothing else is needed.** No book or paper is cited; the known results on the route (lattice points in boxes, the Ruzsa inequality for entropy) enter through Parts IV and V. No references request was filed.

## Risks

- **R1. Sequencing.** Part I is an open roadmap pull request; Parts IV and V, the other two suppliers, are an available design and a triaged target, and neither is in the merge order. The section gate refuses citations of roadmaps that are neither on main nor in the merge order, so the design waits until Parts IV and V are designed and ordered (Part V itself waits for Parts III and IV and for ArithmeticTensorProductFormulaPartX).
- **R2. Coordination with sibling briefs.**
  - G4: Part X's brief must cite §2(d) here for M3, or, if it has already placed the separation lemma in Part X, a maintainer picks one owner. Either way the statement is planned once.
  - G1: Part XII's brief must keep citing this part by filed number; with the recommended ids every filed citation resolves.
  - G5: Part XII's coarse step uses the floor at its m; it may cite the general form (caps) or the filed one (Destruction). Its filing already says that only the caps clause enters.

  This brief records the decisions; it cannot edit those filings.
- **R3. Size of the acceptance test.** A roadmap's `Suggested.lean` imports no other roadmap's file. The desk-level statements need, restated locally as structures with Prop fields, the flow and setup data of Part I (contexts, Q, ent, desks, tickets, worlds with Tag and Carries), the classes they assume, and Part V's decks for combine. That is large. Layer 4's programme (§12) and the real-variable statements of §§1(d), 10(a), 13(b) and 14(a)–(b) need only Mathlib and make a sound acceptance test on their own; follow the priority list. No `set_option`, no sorry'd data, no choice in definitions (G6).
- **R4. Unrefereed and partly unreadable sources.** Everything rests on a machine-written, unrefereed manuscript and library. Nothing was built. The service refuses `Sharp/LP/Seed.lean`, so the filed locators of the width lemma and of Seed's consequences there are unchecked; I checked the width lemma's route by hand instead (the report gives the arithmetic), and the design cites that file by path only. I checked the other routes named under Statuses and found no error.
- **R5. Notation clashes** (G8). The filing gives p, e, h, r, L, w, D, Λ and the words Mark, tape, Hard, Soft, pair, digit, Exchange and Gap more than one meaning; a README that keeps them would mislead reviewers.
- **R6. The general forms are new statements.** G5's forms are not in the library. Their routes are the filed ones with the hypothesis narrowed: `Wing.floor` and `Kite.seed` use only `Destruction.caps`, at m and at 1. The design must check that no other step of §§13(c), 14(e) uses Destruction's second clause; I found none.
- **R7. A stale passage in Part I.** Part I's README (Downstream consumers, Scope) still speaks of two planned later parts that prove all instances. A reviewer comparing it with this part's Boundaries may see a mismatch; it is Part I's to repair.
