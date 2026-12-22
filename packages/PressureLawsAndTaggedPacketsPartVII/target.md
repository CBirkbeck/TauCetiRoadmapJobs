Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartVII
Base: PressureLawsAndTaggedPackets
Owner: none

# Pressure laws and tagged packets, Part VII: ties at one half, rows and the power lemma at 2, the prefix code, and the seed transaction on a lane

This target was filed as board issue #40973. The filed text is in packages/PressureLawsAndTaggedPacketsPartVII/filed.md, and the design reads all of it. This brief records the verdict and binds the design to the corrections below. The sections that matter most are G1 (the recalled statements of Part VI are citations, not statements of this part), G3 (the ids that consumers cite) and G7 (generality).

## Scope

Part VII belongs to the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets. Part I is roadmap pull request #7656 (head 4300cfd), at position 61 of the merge order. The other parts:
- Part II: board design #42128 (submitted);
- Parts III and IV: board designs #42514 and #42520 (available);
- Part V: target #40909, triaged part-ii (packages/PressureLawsAndTaggedPacketsPartV/target.md); no design yet;
- Part VI: target #40971, claimed, not yet triaged;
- Parts VIII–XII: filed targets #40984, #40990, #40992, #40995 and #40999.

Part VII restates, from the formal library OAI26lib (`lean/OAI/NumberTheory/RankCircuits/Sharp/Gate`, files `Tie.lean`, `Crown.lean`, `Prefix.lean`, `Lane.lean`), the piece of the gate calculus at the prime 2 that sits between the binary selector (Part VI) and the gates (Parts IX and X). It has four layers (names in G6).

1. **Ties at one half** (Layer 1, filed §§1–4).
   - §1: the tie `tie_(N,p)(x, y) = e_p(xy) − select_(N,p)(x, y) − select_(N,p)(y, x)` for any knife, `Near(r, a)`, `Tied(x, y, z)`; symmetry, form and rate; at `t = 1/2` the tie vanishes on every pair of slices that are not both near half the output rate, and its values are controlled by the near pairs.
   - §2: what a tie carries (ports, ideals, differences, scalars).
   - §3: the diagonal lemma: a tie of a signal with itself that lies one layer higher reads one more layer of the signal.
   - §4: ties in a live game, from two selector moves.
2. **Layers, pure outputs, rows and the power lemma at 2** (Layer 2, filed §§5–7).
   - §5: layers on a stage (ports `B_n` with the laws `anti`, product, `twice`, `strict`), Level, Pure, and purity under a diagonal tie.
   - §6: rows of near-diagonal products of an input and a filler, for every track; the logarithmic bound for a near leg; doubling of rows.
   - §7: the power lemma at 2: rows of length `L = 2^k` in a live game, at cost `4L·e^(−g)` and width `Lw + (L − 1)·2Cg`.
3. **Prefix relations, decoding and the prefix code** (Layer 3, filed §§8–10).
   - §8: the prefix relation (track and specialize clauses), its realisation from rows, and quietness.
   - §9: decoding structures and the recovery of the levels of the inputs from the level of one output.
   - §10: the prefix code in a live game (and in every mode, G7(a)).
4. **Integral signals, prefix fuel and the seed transaction** (Layer 4, filed §§11–12).
   - §11: `O_K`-valued signals, prefix fuel with its constant `B = 1000·β(C, W)`, the integral prefix code, and the multipliers `tint`.
   - §12: the seed precision and the seed transaction on a lane, for integral signals in Hartley cubes.

The filed §13 (comparison with the manuscript) becomes a prose section outside the layers (G6).

**Imported by name and section, never restated.**
- *PressureLawsAndTaggedPackets* (Part I), by README id at head 4300cfd of #7656:
  - 2.9: `Scale(m, L, a)` and `Cube(w)` of `y ∈ 𝒪_K`;
  - Conventions: `Arch K`, the Hartley coordinate `har_σ`, "for all large" as `atTop`, and the prime-count statement P (named only in the paragraph on the analytic input, G4);
  - 1.10: the remark that the Hartley coordinates at `σ` and `σ̄` bound `abs(σ(y))` (the bound that §12's route writes out).
- *PressureLawsAndTaggedPacketsPartV*, by the README ids its design fixes (its triage G3: §3 → 2.3, §4 → 2.4, §8 → 4.8, or the contiguous fallback 2.1, 2.2, 4.1):
  - §3: stages, admissible sums, slices, horizontal cuts, ports, `Ge`, `Le`, rates, points `p = (i, r_p)` with `e_p = s_i`, positive elements, "lies on", hues;
  - §4: watches (watch values are positive), games, signals, scopes, Win, Get, live games and the budget rules of §4(c);
  - §8(b): modes wide and `focus(σ)`, admissible elements, active embeddings, digitizing;
  - §8(c): `tint(ϖ, m, j)`.
- *PressureLawsAndTaggedPacketsPartVI*, by the README ids its design fixes (filed §§2(b), 3(a), 3(c)–(d), 5(a)–(b), 5(d), 6(a)–(b), 7(b)–(c), 11(a), 12(c), with the definitions at the heads of §§2, 3, 5, 6, 7, 11 and 12). G1 says how.
- *Mathlib*: `Filter.atTop`, `NumberField.RingOfIntegers`, `NumberField.Embeddings.finite_of_norm_le` (pinned Mathlib, `NumberTheory/NumberField/InfinitePlace/Embeddings.lean`), `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`. I checked each at the pinned Mathlib.

**Boundaries.**
- *The calculus on one stage, the selector, widths and fuel belong to Part VI.* That is: horizontal cuts, slabs and the rate laws; Hardy ports, forms and their expansion over slices; hues and tracks; knives, `lo`, `hi`, the selector and `Cuts`; widths, `Fuel(z, C)` and the selector move. This part cites them (G1).
- *The prime 2 only.* The tie is the Lean's two-factor near-diagonal product at `t = 1/2`; this part uses no ternary form (the triform belongs to PressureLawsAndTaggedPacketsPartVIII) and no other prime. The power lemma at an odd prime is not this part's (G7(c)).
- *Tests, radios and gates belong to later parts.* PressureLawsAndTaggedPacketsPartIX (the prefix of the perturbation gate) and PressureLawsAndTaggedPacketsPartX (layers and decoding structures on radios, the seed gate, the proof of the gate step) consume this part. This part names them by roadmap name only (G5).
- *Layer structures are another object.* The layer structures at 2 of PressureLawsAndTaggedPacketsPartIII (library `Sharp/Layers.lean`) are not the layers on a stage of §5 (library `Stage.Layers` in `Sharp/Gate/Crown.lean`). Part X builds the latter from the former; nothing here uses Part III (G8).
- *No zero of a zeta function, no prime count, no prism, no world, no ultrafilter.* "For all large N" is Mathlib's `atTop` on ℕ.

**Why `part-ii`.** The target is one part of the family that Part I opened, and it continues Part I in the same direction: Part I states the seed gate and the engines (2.9–2.10), and this part supplies the power lemma, the prefix code and the seed transaction from which the later parts build the gates. Part I is the Base, by the board's convention for the later parts of a family (the triages of Parts II, III and V use it too).

**No merge, not a duplicate.** I compared the target by object with every open target and design on the board, with the roadmaps on main and at the open heads, and with Mathlib and Tau Ceti; the report gives the details. In short:
- *Part VI (#40971)* owns the selector, which the tie is built from; its filing names this part only as a consumer (ties of §1 use its §5(d) and §7(c); §4 uses its §12(c)). Supplier and consumer, no shared statement.
- *Parts VIII–X* cite this part (G3) and own other objects (triforms, tokens, tests). Part VIII names the tie only to say it is the Lean's two-slot form.
- *No other owner exists* of the tie, the near-diagonal product of signals on a stage, the power lemma (OAI26RHE Lemma 3.118), rows, the prefix relation, decoding at a uniformizer-like element, or the seed transaction: `roadmaps grep` finds no "Lemma 3.118", "Example 3.119", "prefix fuel", "seed transaction", `Crown.lean`, `Prefix.lean` or `Sharp/Gate` anywhere on main or at an open head.
- *Comparisons only.* PDE 7.3 (Bony's paraproducts and the resonant term) and DispersiveHarmonicAnalysis 2.2 (bilinear Fourier multipliers) are analytic objects with norms; Tau Ceti's `Analysis/Distribution/TemperedDistribution/Paraproduct.lean` is the same analytic object. EntropyAndSourceCoding 2.1 and TypeTwoComputability 0.2 own prefix codes of words and of stream segments, other notions.

## Corrections and generality (binding on the design)

### G1. The statements recalled from Part VI are citations

The filing restates, as (R1)–(R5), the Part VI statements that its routes use. A roadmap imports what another roadmap plans by name and section; it does not plan it again. So:
- (R1)–(R5) are not sections, clauses or final targets of this part, and no `Suggested.lean` theorem restates them.
- The README keeps one paragraph in its Conventions, "What is taken from Part VI", that lists by Part VI's README ids, in a sentence each, what the routes use: horizontal cuts and slabs with their port and rate laws (filed Part VI §§2(b), 3(a), 3(c)–(d)); Hardy ports, forms and their expansion over slices (§5(a)–(b), (d)); hues, likeness and tracks (§6(a)–(b)); knives, `lo`, `hi`, the selector and `Cuts` (§7(b)–(c)); widths (§11(a)); `Fuel` and the selector move (§12(c)).
- Every Needs line cites those ids, never "(R1)" to "(R5)".
- I checked each recalled statement against the filed text of Part VI (#40971) and against the library: they agree. In particular, "a port containing every `s_i x` contains `x`" is Part VI §2(b); the expansion over slices is §5(d) (doubles) with §5(b); the selector's two exact values are §7(c); the selector move is §12(c).
- If Part VI's design moves one of these statements (as Part V's triage G2 already moved Part VI's §1(a) and §1(d) into Part V §3(f)), the design cites the new owner.

### G2. The name Bound

The filing introduces `Bound(z, b, c)` (c admissible in the mode z, with `abs(σc) ≤ e^b` at every active σ) as a name for the condition on constants of Part VI §11(a). In the library this is `Zoom.Bound`, defined in `Sharp/Zoom.lean` beside the admissible values and active embeddings that Part V §8(b) restates. Parts IX and X cite it as "Bound of Part VII (R5)", and Part IX's filing also calls it "z-bounded". One owner:
1. If Part V's design states `Bound` with the other definitions of `Sharp/Zoom.lean` (§8(b)), this part cites it there.
2. Otherwise, if Part VI's design names the condition in §11, this part cites it there.
3. Otherwise this part defines `Bound(z, b, c)` once, in its Conventions, and says that it is the condition on constants of Part VI §11(a).

The report records this as a note for the designs of Parts V and VI and for the triages of Parts IX and X.

### G3. Section ids are the filed numbers

Parts VIII–XII cite this part by filed number and clause letter:
- PressureLawsAndTaggedPacketsPartIX (#40990): §5(b), §8(a), §10, §11(b), §11(c), §11(d), and "(R5)" for Bound;
- PressureLawsAndTaggedPacketsPartX (#40992): §5(a), §5(b), §8(a), §9(b), §9(c), §9(d), §11(b), §12, §12(b), and "(R5)" for Bound;
- PressureLawsAndTaggedPacketsPartXII (#40999): §12(b);
- PressureLawsAndTaggedPacketsPartVIII (#40984): §1(a) and §7, for comparison;
- PressureLawsAndTaggedPacketsPartVI (#40971): §§1(a), 1(c), 1(d), 4, 6(a), 8(a), in consumer remarks.

Recommended scheme, as in Part V's triage: the minor id is the filed number.

| Layer | Filed §§ | README ids |
| --- | --- | --- |
| Layer 1 | §§1–4 | 1.1–1.4 |
| Layer 2 | §§5–7 | 2.5–2.7 |
| Layer 3 | §§8–10 | 3.8–3.10 |
| Layer 4 | §§11–12 | 4.11–4.12 |

If a check refuses ids that are not contiguous, use 1.1–1.4, 2.1–2.3, 3.1–3.3 and 4.1–4.2. Either way the Conventions carry a table from every filed § to its README id, keep every clause label (a), (b), …, and say that "(R5)" in the later filings means the name Bound (G2). New clauses (G7) are appended after the filed ones.

### G4. Citations of suppliers by their README ids

- Part I: "Part I §8" is 2.9 (Scale, Cube of `y ∈ 𝒪_K`); "Part I Notation" is the Conventions (`Arch K`, `har_σ`); the Hartley bound is in 1.10.
- Part V and Part VI: by the ids their designs fix (Scope; G1).
- The statement P: the filing's "RankAndOrderOfVanishing §5" is stale (the statement is RankAndOrderOfVanishing 4.1, at head 8f1df4a of #7620, a roadmap not in the merge order). The paragraph on the analytic input names it through Part I's Conventions ("the prime-count statement P of Part I's Conventions") and cites RankAndOrderOfVanishing nowhere.
- Roadmaps on main, compared only: PDE 7.3, DispersiveHarmonicAnalysis 2.2, EntropyAndSourceCoding 2.1, TypeTwoComputability 0.2. These ids are the READMEs' own and resolve on main.

### G5. Later parts are named, not cited by section

Parts VIII–XII are later in the merge order and have no README yet. The filing's Classification paragraphs point to them by section ("Part X §5(g) applies (b) and (c) on radios", "Part IX §11(a)", "Part VIII §1(a)", "Part X §8(a)" and the like). In the README:
- a later part is named by its roadmap name and what it takes ("PressureLawsAndTaggedPacketsPartX applies the recovery on radios"), with the library file of the consumer where useful (`Sharp/Test/Homing.lean`), and with no section id;
- no Needs or Dependencies line names a later part;
- the scope sentence on the triform names PressureLawsAndTaggedPacketsPartVIII by name only.

### G6. Layers named by their mathematics; the comparison outside the layers

- Layer 1: ties at one half.
- Layer 2: layers, pure outputs, rows and the power lemma at 2.
- Layer 3: prefix relations, decoding and the prefix code.
- Layer 4: integral signals, prefix fuel and the seed transaction.

The filed name of Layer 4 ("the seed transaction and the manuscript") names a source; it is not kept. The filed §13 ("What the manuscript states") is a comparison, not a statement, and nothing cites it: it becomes a prose section after the layers ("The manuscript's power lemma and encoding of digits"), keeping its seven numbered differences, with locators by printed number (G9). No layer and no section follows the manuscript's order or names a chapter of it.

### G7. Generality

**(a) The prefix code in every mode.** The library states §10 in the wide mode only, and says so ("writing in wide mode for simplicity", `Prefix.lean`, `code`). Its route works in every mode: §7 holds for every mode z with `Fuel(z, C)` (`Crown.make` is stated for every mode), and the width laws for a constant times a signal and for sums of signals (Part VI §11(a)) hold in every mode. The design states, beside the filed §10, its form **§10(b)** for every mode z with `Fuel(z, C)`, coefficients with `Bound(z, LW, c)` and inputs of width w in z; the filed wide-mode statement is its case `z = wide` and stays a final target as filed. Status T1 (the filed route with z in place of wide).

**(b) The integral statements without the unused clauses of Scale.** The routes of §11(c) and §12(b) use from `Scale(m, L, a)` only that `m ≤ L` and that L is a power of 2 (the library uses `Scale.lower` and `Scale.dyadic`, and `L ≥ 1`, which follows). The design states §11(c) and §12(b) under the hypothesis "`m ≤ L` and `L = 2^k` for some k" as their main form, and the filed forms with Scale as corollaries (Scale gives `m ≤ L ≤ 2m` and that L is a power of 2). Both are final targets. Consumers that have Scale use the corollaries.

**(c) The power lemma at an odd prime is not this part's.** OAI26RHE Lemma 3.118 is stated for every prime P. Its construction for P > 2 is a different calculus: operations `K_k` on k marked inputs that select the terms in which each mark carries more than the share `1/P` of the output frequency, built by slope tests with cone conditions on `P − 1` reserved axes and recombined by inclusion–exclusion (OAI26RHE, the paragraph "Selecting frequencies above the mean" after Example 3.119, pp. 247–249). The source's Lean has none of it; no part of the family states a P-ary selection operation (Part VI's selector is binary; Part VIII's triform is a ternary form at the corner knife, not a selection above the mean); and the gate step consumes only `P = 2` (its layers and Local are at 2). Making it a final target here would plan a new selection calculus in a part whose subject is the doubling at 2. The README's comparison section states the general lemma by locator as "a statement only the manuscript makes", and the Risks say why it is not planned. What does generalise is stated generally already: the tie and Tied for every knife (§§1(a), 2(d), 4); the diagonal lemma for abstract ports (§3); layers, Level and Pure on every stage (§5); rows for every track (§6); decoding at every ϖ (§9); and (a), (b) above.

**(d) Nothing else is weakened.** Rows of length other than a power of 2 are not available in this calculus (doubling needs ties at one half, and the third clause of Pure needs a tie of a signal with itself); the filing's `L = 2^k` stays.

### G8. Words with other meanings

The README says once that these names are this part's and differ from the same words elsewhere:
- *layers on a stage* (§5) are not the layer structures at 2 of PressureLawsAndTaggedPacketsPartIII;
- *Near(r, a)* is not the predicate `Near(l, ε, a, x)` of PressureLawsAndTaggedPacketsPartVIII;
- *the prefix relation* and *the prefix code* (§§8, 10) are not the prefix codes of EntropyAndSourceCoding 2.1 or TypeTwoComputability 0.2, nor the prefix codes `p_j` of a layout (Part V §8(c));
- *prefix fuel* (§11(b)) is a pair `(C, W)` that contains, and is not, `Fuel(wide, C)` of Part VI;
- *lane* is a lane of a layout or a batch (Part I 1.10; Part V §8(c)).

### G9. Locators

- *The manuscript.* OAI26RHE is cited by printed numbers only, never by lines of `build/main.tex` (the filing's Source lines use such lines). Checked in the PDF text, where printed pages equal page positions: 3.6.4 with Definitions 3.116–3.117 and Lemma 3.118, p. 246; Example 3.119 and "Selecting frequencies above the mean", p. 247 (continuing to p. 249); 3.6.8, p. 257; its paragraphs "Multiplying the order at a prime P" and "Encoding the initial digits", p. 259.
- *The library.* Cited by path and declaration name, as the library writes them (`Knife.tie`, `Knife.diagonal`, `Crown.Row.double`, `Crown.make`, `Crown.Prefix.of_rows`, `Stage.Layers.Decode.recover`, `Crown.code`, `Crown.Fuel.integral`, `Crown.Fuel.seed`, …). Line numbers go in reports only. Library names are plain type; the names the filing keeps for later parts (Near, Tied, Layers, Level, Pure, Row, Prefix, Decode, Bound) become this roadmap's names where it defines them.
- *Mathlib.* The filing's remark that `finite_of_norm_le` was read at another Mathlib revision is moot: the pinned Mathlib has it at `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean`.

### G10. Definitions without choice

No definition here makes a choice. Prefix fuel is data (a pair with its proofs) with an existence lemma (§11(b), library `Crown.fuel`, a `Nonempty`); the seed transaction takes a prefix fuel as a hypothesis. The rows of §7 and the outputs of §§10–12 are existential conclusions under Win or Get.

## Final targets

Notation and statuses as filed: T1 (the route is complete from Mathlib, the cited sections and earlier sections, every numerical inequality written out); definitions. Library paths are under `lean/OAI/NumberTheory/RankCircuits/Sharp/Gate` of OAI26lib at commit 25d68c0. Each target restates every clause of its filed section in the design's own words; the list fixes objects, hypotheses and corrections. I checked every route of §§1–12 step by step, with each numerical inequality (the report lists them).

### Layer 1: ties at one half (R a stage over a field K)

- **T1 (§1) The tie.** (a) Definitions for any knife `d = (t, η)`: `tie_(N,p)`, `Near(r, a)` (`lo(r) ≤ a ≤ hi(r)`), `Tied(x, y, z)` (for all large N, `e_p z = tie_(N,p)(x, y)` at every point). (b) Symmetry, form, every value of rate `r_p`; `Near(r, a)` and `r > 0` give `a > 0`. (c) At `t = 1/2`: x of rate a, y of rate b, `a + b = r_p` and a nonzero tie give `Near(r_p, a)`. (d) At `t = 1/2`, x, y positive, V a port: if V contains the tie of `e_u x`, `e_v y` for all points u, v with `r_u + r_v = r_p` both near, V contains the tie of x, y; and the form of this for All ports P, Q, V with `P·Q ⊆ V`. Status: definitions; T1. Library `Tie.lean`: `Knife.tie`, `Near`, `Near.pos`, `Tied`, `symmetric`, `tie_form`, `tie_rate`, `near`, `tie_port`, `tie_on`.
- **T2 (§2) What a tie carries.** (a)–(d) as filed: localisation at a point by near pairs, transport along All ports and ideals, differences of two ties in an All ideal, scaling `Tied(ax, by, (ab)z)` for any knife. T1. Library: `Knife.Tied.localize`, `on`, `ideal`, `congr`, `scale`.
- **T3 (§3) The diagonal lemma.** At `t = 1/2`, for All ports P, Q with `P·P ⊆ Q` and ports V, W with "`Q ∋ u` gives `V ∋ u + u`" and "`P ∋ u`, `V ∋ u²` give `W ∋ u`": if x is positive and lies on P, `Tied(x, x, z)` and z lies on V, then x lies on W. T1 (route as filed: the split of a diagonal tie at a horizontal cut, then slabs, then slices of `y²`). Library: `Knife.diagonal` (with the private `split_diag`).
- **T4 (§4) Ties in a live game.** For a live game over K, a mode z with `Fuel(z, C)`, `g ≥ 32`, any knife with `e^(−g) ≤ η`, `Width(z, a, x)`, `Width(z, b, y)`: `Get(g, some q of width a + b + 2Cg has Tied_d(v(x), v(y), v(q)) at every watch v)`. T1 from Part VI's selector move and Part V's rule for two tasks under Get. Library: `Game.tie`.

### Layer 2: layers, pure outputs, rows and the power lemma at 2

- **T5 (§5) Layers on a stage and pure outputs.** (a) Definitions: layers B (All ports `B_n`, antitone, `B_a·B_b ⊆ B_(a+b)`, twice, strict), `Level_B(n, x)`, with lowering and closure under sums, differences and finite sums. (b) `Pure(L, p, y)` (hue clause and two level clauses); `Pure(1, p, p)`. (c) At `t = 1/2`: `Pure(L, p, x)`, x positive and `Tied(x, x, y)` give `Pure(2L, p, y)`. Status: definitions; T1. Library `Crown.lean`: `Stage.Layers`, `Layers.Level` (`lower`, `add`, `sub`, `sum`), `Crown.Pure`, `Pure.refl`, `Pure.tie`.
- **T6 (§6) Rows.** (a) Definition `Row(L, η, x, p, out)` (pure clause, specialize clause for every hue, track clause for every track with windows of radius `ε − 4ηL` about `z + log L`). (b) `Row(1, η, x, p, out)` from `out_0 = p`, `out_1 = x`, `η ≥ 0`. (c) At `t = 1/2`, `η ≤ 1/8`, `r > 0`, `Near(r, a)`: `abs(log a + log 2 − log r) ≤ 4η`. (d) Doubling: a row u of length `L ≥ 1` with positive outputs and diagonal-indexed ties `Tied(u_i, u_j, v_m)` (`i + j = m`, `i, j ≤ L`) give `Row(2L, η, x, p, v)`. Status: definition; T1. Library: `Crown.Row`, `Row.single`, `log_near`, `Row.double`.
- **T7 (§7) The power lemma at 2.** For a live game, `Fuel(z, C)`, `Width(z, w, x)`, `Width(z, w, p)`, `g ≥ 32` and `L = 2^k`: `Win(4L·e^(−g), signals y_0, y_1, … with Width(z, Lw + (L − 1)·2Cg, y_m) for m ≤ L and Row(L, e^(−g), v(x), v(p), (v(y_m))_m) at every watch v)`. T1 by induction on k, `2L + 1` ties per doubling. Library: `Crown.make`.

### Layer 3: prefix relations, decoding and the prefix code

- **T8 (§8) The prefix relation.** (a) Definition `Prefix(m, g, ϖ, tint, x, p, y)` (track clause at windows of radius `e^(−4g)`; specialize clause with pure `u_i` and `y ≡ Σ_i ϖ^i u_i`). (b) Realisation from rows: `m ≤ L`, `4ηL ≤ e^(−4g)`, `c_i·tint_i^m = ϖ^i` and rows give `Prefix(…, Σ_i c_i·u_i(m))`. (c) Quietness on a hue. Status: definition; T1. Library `Prefix.lean`: `Crown.Prefix`, `Prefix.of_rows`, `Prefix.quiet`.
- **T9 (§9) Decoding.** (a) Definition `Decode(B, h, ϖ)`. (b) Transfer along h, raising by `ϖ^k`, and unpowering. (c) Recovery: pure `u_i` over `p_i` of level 0 and `Level(Ln, Σ_i ϖ^i u_i)` give `Level(n, p_i)` for every `i < L`. (d) Decoding of a prefix relation. Status: definition; T1. Library: `Stage.Layers.Decode`, `transfer`, `raise`, `power`, `unpower`, `recover`, `Crown.Prefix.decode`.
- **T10 (§10) The prefix code.** (a) As filed: `β(C, W) = 16C + W + 1`; in a live game, `Fuel(wide, C)`, `g ≥ 32`, `m ≤ L = 2^k`, `W ≥ 0`, coefficients `c` with `c·tint_i^m = ϖ^i` and `Bound(wide, LW, c)`, inputs and fillers of width w: `Get(g + 1, some y of width Lw + β(C, W)·L·(g + log L) has the prefix relation at every watch)`. (b) The same in every mode z with `Fuel(z, C)` and `Bound(z, LW, c)` (G7(a)). T1. Library: `Crown.budget`, `Crown.code`.

### Layer 4: integral signals, prefix fuel and the seed transaction (K a number field)

- **T11 (§11) Integral signals and prefix fuel.** (a) An `𝒪_K`-valued signal bounded by `e^a` at every `σ ∈ Arch K` has width a in the wide mode. (b) Prefix fuel `(C, W)` at `ϖ ∈ 𝒪_K`, its constant `B = 1000·β(C, W)`; `β ≥ 1`, `B ≥ 1`; existence from any `Fuel(wide, C)`. (c) The integral prefix code: (c₁) for `m ≤ L = 2^k` (G7(b)); (c₂) as filed, with `Scale(m, L, a)`. (d) The multipliers `tint(ϖ, m, i)` satisfy the hypothesis of (c). Status: definitions; T1. Library `Lane.lean`: `liftO`, `Width.integer`, `Crown.Fuel`, `Crown.fuel`, `Fuel.B`, `budget_ok`, `big`, `Fuel.integral`, `tint_factor`.
- **T12 (§12) The seed transaction.** (a) `g_ε = 32 − log ε`; `32 ≤ g_ε` and `e^(−4g_ε) ≤ ε/100` for `0 < ε ≤ 1`. (b) For prefix fuel with constant B, `D ≥ B`, `0 < ε ≤ 1` and inputs and fillers with `Cube(w)` of every value: `Win(0.9·Lε, some y : Ω → 𝒪_K with Cube(Lw + L·D·log(2L/ε)) of every value has Prefix(m, g_ε, ϖ, (1)_(i<L), …) at every watch)`: (b₁) for `m ≤ L = 2^k` (G7(b)); (b₂) as filed, with `Scale(m, L, a)`. Status: definition; T1. Library: `Fuel.seedPrecision`, `seed_big`, `seed_small`, `Fuel.seed`; the two bounds between `har_σ` and `abs(σ)` are written out in the route (Part I 1.10; library `Analytic/Hartley.lean`, `norm_le_har`, `abs_har_le`).

**Not a target.** The comparison with the manuscript (filed §13; G6), and the power lemma at an odd prime (G7(c)), which the comparison states by locator.

## Suppliers

This part comes after all of these in the merge order.

- **PressureLawsAndTaggedPackets** (Part I; #7656, head 4300cfd; merge order position 61): 2.9, Conventions, 1.10 (G4).
- **PressureLawsAndTaggedPacketsPartV** (target #40909, triaged part-ii; no design; not in the merge order): §§3, 4, 8(b), 8(c), by its README ids.
- **PressureLawsAndTaggedPacketsPartVI** (target #40971, claimed; not triaged; not in the merge order): §§2–3, 5–7, 11–12 and their definitions, by its README ids (G1), and possibly Bound (G2).
- **Mathlib**: the names under Scope.
- **Indirect only** (through Parts V and VI, never cited here): Parts III and IV of the family, and ArithmeticTensorProductFormulaPartX §12(b) (the tripods datum under Part V's stages).
- **Compared only, not suppliers** (on main): PDE 7.3, DispersiveHarmonicAnalysis 2.2, EntropyAndSourceCoding 2.1, TypeTwoComputability 0.2.

## Consumers

- **PressureLawsAndTaggedPacketsPartIX** (#40990): Pure (§5(b)), the prefix relation (§8(a)), the prefix code (§10), prefix fuel, the integral prefix code and `tint` (§11(b)–(d)), and Bound (G2), for the prefix of the perturbation gate. Library consumer: `Sharp/Gate/Perturb.lean`.
- **PressureLawsAndTaggedPacketsPartX** (#40992): layers and Pure (§5(a)–(b)) and decoding (§9(b)–(d)) on radios, the prefix relation (§8(a)), prefix fuel (§11(b)) for the constants of the gate step and of the perturbation gates, and the seed transaction (§12, §12(b)) for the seed gate; Bound (G2). Library consumers: `Sharp/Test/Decoder.lean`, `Homing.lean`, `Seeding.lean`, `SeedGate.lean`, `Perturbation.lean`, `Transmission.lean`.
- **PressureLawsAndTaggedPacketsPartXII** (#40999): the seed transaction (§12(b)).
- **PressureLawsAndTaggedPacketsPartVIII** (#40984): §1(a) and §7, for comparison only.
- **PressureLawsAndTaggedPacketsPartVI** (#40971) names §§1, 4, 6(a) and 8(a) in consumer remarks; it is a supplier of this part, not a consumer.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf` of the preprint's folder.
  - Licence: Apache-2.0; licence class author-page; certified in `sources.toml`; the same key as in Parts I, II and V.
  - Machine-written and not refereed. Printed pages equal page positions.
  - Locators, checked in the PDF text: 3.6.4, Definitions 3.116–3.117 and Lemma 3.118, p. 246; Example 3.119 and "Selecting frequencies above the mean", pp. 247–249; 3.6.8, p. 257; "Multiplying the order at a prime P" and "Encoding the initial digits", p. 259.
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory/RankCircuits`.
  - Licence: Apache-2.0; author-page; certified, keyed by `Sharp/Gate/Tie.lean`; the same key as in Parts I, II and V.
  - Read through the sources service at the same commit: `Sharp/Gate/Tie.lean`, `Crown.lean`, `Prefix.lean`, `Lane.lean` (in full); `Sharp/Gate/Selector.lean`, `Knife.lean`, `Form.lean`, `Rates.lean`, `Track.lean`, `Width.lean`, `Game.lean`, `Perturb.lean`; `Sharp/Zoom.lean`, `Sharp/Layout.lean`.
- **Nothing else is needed.** No book or paper is cited; the comparison roadmaps are cited by section. No references request was filed.

## Risks

- **R1. Sequencing.** Both supplier parts are only on the board: Part V (triaged, no design) and Part VI (claimed, not triaged); Part V itself waits for Parts III and IV and for ArithmeticTensorProductFormulaPartX. The section gate refuses citations of roadmaps that exist only as board packages, so the design waits until Parts V and VI are designed and ordered, and then cites their README ids.
- **R2. Part VI's ids and ownership.** Part VI's triage may renumber or move what (R1)–(R5) recall (Part V's triage already moved Part VI's §1(a), (d)). G1 binds the design to cite the final owner of each statement. The report passes G1 and G2 to Part VI's triage.
- **R3. Bound.** If neither Part V nor Part VI names the condition, this part defines it (G2). Parts IX and X must then cite it here, as their filings already do; Part IX's own name "z-bounded" would be a second name for one definition.
- **R4. Size of the acceptance test.** A roadmap file imports no other roadmap's file, so `Suggested.lean` would have to restate stages, ports, slices, selectors, games and widths to state most targets. Priority if not everything elaborates:
  1. the self-contained real inequalities: §6(c) and §12(a);
  2. §11(a), (b), (d) over a number field (Mathlib's `finite_of_norm_le`, `add_one_le_exp`; `tint` restated as a one-line definition);
  3. §9(b)–(c), decoding and recovery, over a minimal local structure (a commutative K-algebra with K-linear point projections and a family of additive subgroups for the layers), if it can be stated without sorry'd data;
  4. §§1, 3, 6(d), 7, 10, 12(b) in the README only, unless a compact local model of a stage with its selector can be written without `set_option` or sorry'd data.
- **R5. The prime 2 only (G7(c)).** A reviewer may read `P = 2` as a special case. The answer is G7(c): the general-P lemma needs a selection calculus that neither the source's Lean nor any part of the family has, and the gate step uses only 2. A later roadmap could plan it; no target asks for it.
- **R6. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and library. Nothing was built; every route was checked by hand here.
- **R7. Homonyms (G8).** Layers, Near, prefix code, fuel and lane also name other objects in the family and in the tree; the README says so once.
