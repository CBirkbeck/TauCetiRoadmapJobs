Verdict: part-ii
Name: ArithmeticTensorProductFormulaPartIX
Base: ArithmeticTensorProductFormula
Owner: none

# Arithmetic tensor product formula, Part IX: the diagonal step, flats over ℚ in every dimension, the arithmetic statements without hypothesis, reduction, the strip theorem and systems

Filed as board issue #40875. It is the ninth entry of a family of ten, which restates the formal library OAI26lib behind the tensor chapter of the machine-written manuscripts of the openai/math repository (Sources). The whole filed text is in `packages/ArithmeticTensorProductFormulaPartIX/filed.md`; the design reads it whole (the brief truncates it in §4).

| Part | Roadmap | State on the board (2026-12-21) |
| --- | --- | --- |
| I | ArithmeticTensorProductFormula | design accepted; package in review (branch `chris-x23/PKG-ArithmeticTensorProductFormula`); merge order 520 |
| II | ArithmeticTensorProductFormulaPartII | design accepted, package in review; merge order 524 |
| III | ArithmeticTensorProductFormulaPartIII | triaged `part-ii`; design submitted (board issue #41590, board pull request #41682) |
| IV | ArithmeticTensorProductFormulaPartIV | triaged `part-ii` (board pull request #42068, merged) |
| V | ArithmeticTensorProductFormulaPartV | triaged `part-ii` (`packages/ArithmeticTensorProductFormulaPartV/target.md`) |
| VI | ArithmeticTensorProductFormulaPartVI | triaged `part-ii` (board pull request #42073, merged) |
| VII | ArithmeticTensorProductFormulaPartVII | triaged `part-ii` (submitted) |
| VIII | ArithmeticTensorProductFormulaPartVIII | target #40870, claimed, no triage file yet |
| IX | this roadmap | target #40875 |
| X | ArithmeticTensorProductFormulaPartX | target #40876, available |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed, and it starts where Parts III–VIII stop.
- Part I's accepted design, under "Scope and ownership", gives the later parts "the diagonal step and the induction" and "reduction and the strip theorem". Its 5.4(c) says that the strip theorem (every law on Site at a nonarchimedean tariff is good) "belongs to a later part of the family". Its "Downstream consumers" names this part: it uses Layers 1–8, especially 4.4(h), 5.4 and 7.1.
- Part III's submitted design leaves to "a later part" both the unconditional (AP) and (BAP) and flats of dimension at least 3 (its "Scope and ownership", "Not here").
- Part IV's filing (§8) names "Part IX §1" as the route of the diagonal class and "Part IX §2(a)" as the induction step; its triage lists "the induction itself: Part IX §2" as not owned there.
- Base is Part I, as for every later part of the family (the board's convention).

**No merge.** I compared the target by object with every open target and design on the board.
- *Parts III–VIII.* All are suppliers, and none plans an object of this part.
  - Part III states the arithmetic statements *given* a flat (its 15.1–15.3); §3 here discharges that hypothesis with §2(c).
  - Part IV *states* the four classes (its §8); §§1–2 here prove the diagonal class and use all four.
  - Part V proves the barrier (its §10), Part VII the feedback class (its §11(i)), and Part VIII the speed class (its §14(c)). §2 here names those routes and does not restate them.
  - Part VI keeps only the hypothesis (M) and an orientation paragraph (its triage, C1).
- *Part X (#40876).* A consumer: it cites §2(b) and §2(c) (flats in every dimension) for its stars and the Euclidean base.
- *NoPatchRuleByDiagonalization and its Parts II–X.* They restate the inputs of the diagonal argument of ArithmeticTensorPricesPartII §8.1. The library's law class assembles exactly those inputs (HeckeWeil/T/Exact/Laws.lean, hwAssembled). They are another argument (patches, kits, slabs, soups) and supply this part only through the status of ArithmeticTensorPricesPartII §8.4(d) (C3).
- *PressureLawsAndTaggedPackets, GlobalAndLocalRegisters, SimultaneousFeasibilityOfPrices, ActivationOfProjectedProducts and their parts.* Their "coupons", "rebates", "residue fields" and "prices" are objects of other folders of the collection: meshes and prisms; hyperreal residue fields R_G; studios. None states a strip inequality, a backing, a reduction of prices at a tariff, a system or a thermal family.
- *GaussianModelsFromPlanarPrices* (accepted design, merge order 530). It defines E-flats on every real inner product space E: tensor valuations whose pair distance is the Euclidean one, which are ln 2 times the price systems of dual-test prices. It constructs them in the plane only. F5 below gives them on every E over every field of characteristic 0. That is a consumer relation (prose there, since that roadmap is earlier in the merge order), not an overlap.

**Not planned elsewhere.** Searched by object (report).
- `roadmaps grep`, on main and at every open roadmap head, finds no "strip inequality", "backing", "residue functional", "thermal famil[y]" or flat of dimension at least 3. "Residue price" occurs only in ArithmeticTensorPricesPartII §§1.3 and 2.3. Both are at the near end, on ℝ², for local prices; G6 carries them to every E and both ends.
- PlanarPricesInPositiveCharacteristic lists "spectral flats of dimension at least 3 and Euclidean prices on infinite-dimensional Hilbert spaces" as owned by no roadmap. ArithmeticTensorPricesPartII §9.3 records OAI26's claim of spectral flats in every dimension as unrefereed and unused. §2(c) and F5 below are the first plans of these statements in the tree, through dual-test prices.
- Hölder's inequality for soft maxima is in neither ArithmeticTensorPrices §8.1 (main), Part I 7.4, Tau Ceti (`TauCeti.softMaximum` and its lemmas) nor the pinned Mathlib, which has Hölder for finite sums (`Real.inner_le_Lp_mul_Lq`) but no case of equality.

## Numbering of the suppliers (as filed → where the design finds it)

The filing cites every supplier by its filed numbers. The section check reads only section ids, so the design rewrites them (C1).

| Filed citation | Where it is now |
| --- | --- |
| Part I §1, §1(a) (Gaussian width, w({0} ∪ s)) | ArithmeticTensorProductFormula 1.1, 1.3(a) |
| Part I §2 (tariffs, c_C, charge, ‖·‖_C, ‖·‖_op, full and cold tariffs); §2(b) layouts; §2(c) prices, laws (1)–(6), exact prices | 2.1(a); 2.2(b); 2.3(c); the nonarchimedean dictionary 2.4(d) |
| Part I §3 (views, scores, scored prices P(V, s; T)) | 3.1–3.3 |
| Part I §4(b) (atoms, constant scores, P(L·0, T) = charge‖T‖_C); §4(f); §4(g) (moving legs); §4(h) (convexity, joint convexity and translation invariance at nonarchimedean tariffs) | 4.1(b); 4.3(f); 4.4(g); 4.4(h) |
| Part I §5 (generators, full, confined, ⊗; hub prices, v, t); §5(c) (laws, exact laws, tilings, unit_C, good laws, the strip inequality) | 5.1, 5.3(b); 5.4(c) |
| Part I §6; §7(a) (limit, boundedness), §7(b) (isomorphisms, reindexing), §7(c) (shifts, the product rule); §8 | Layer 6; 7.1(a), 7.1(b), 7.1(c); Layer 8 |
| Part III §1 (coefficient fields, three families, density at infinity); §1(c) compatible prices; §1(d) thermal families, (6) the product inequality; (AP), (BAP) | 1.1(a); 1.2(c); 1.3(d), clause 6; 1.3(e) (submitted design at board pull request #41682, head 6f1316b) |
| Part III §2, §2(i); §5 (composition of spans); §7(b); §14; §15; §16 | 2.1, 2.1(i); 5.2; 7.2(b); 14.1; 15.1–15.3; 16.1–16.2 |
| Part IV §§1, 2(a), 3, 5–8 (and §4, see C2) | filed numbering of #40862; its triage keeps §§1–10 and their clauses for the later parts and asks its design for a table (Part IV's brief, "Numbering") |
| Part V §§6(e), 7(iii), 10 | filed numbering (Part V's brief keeps it; its F5, F6 and F10) |
| Part VI §1 | only (M) and an orientation paragraph (Part VI's brief, C1); the press theorem is Part VII §11 |
| Part VII §11(i) | filed numbering (Part VII's brief, F8) |
| Part VIII §14(c) | filed numbering of #40870 (no triage yet) |
| G2 §3(a) (one rule per variable with a unique solution) | BooleanCircuitsAndBitArithmetic 3.1 (package; merge order 544) |
| G2 §3(b) (the gate equations have exactly one solution for each input) | BooleanCircuitsAndBitArithmetic 3.2, whose locator is HeckeWeil/Flats/Diag/Program.lean (Eqn, Sat, program) |
| G2 §8, §10 (bitonic sorting, batched lookup: the scalar forms) | BooleanCircuitsAndBitArithmetic 8.3–8.4, 10.1 |
| PP §1(b) (the inputs of AP2 §8.1 read modulo m) | PlanarPricesInPositiveCharacteristic Layer 2 (2.1, 2.4); the filed "§1(b)" no longer exists (open pull request #7654) |
| PP §3 (the plane in prime characteristic) | PlanarPricesInPositiveCharacteristic 4.3 |
| PP §1 (pull-backs of dual-test prices) | PlanarPricesInPositiveCharacteristic 1.2 (API "Pull-backs and multiples") |
| AP2 §§1.1, 1.2(a), 1.3, 8.1, 8.4(a)–(d), 9.0(a), 9.3 | unchanged (open pull request #6991; merge order 519) |
| AP §§2.2, 3.1, 8.1, 9.1, 9.2(c); LD §6.1; OCO §3.2; BFA §1.1 | unchanged, on main |

## Generality decisions (binding on the design)

**G1. The diagonal step at every scale.** §1 is stated, as filed and as the Lean has it, for every scale c of every dimension: Feedback(c) and Speed(c) imply Trip(c) (HeckeWeil/Flats/Diag/Close.lean, diagonal, takes one scale and no hypothesis on k).
- The diagonal class of Part IV §8(D) (for k ≥ 2, at all large scales of dimension k) is its corollary. Following Part IV's G4, the hypothesis k ≥ 2 is recorded here as unused.

**G2. The induction step dimension by dimension.** The Lean's step (HeckeWeil/Flats/Induction.lean, step) uses each class only at the one dimension k. The design states §2(a) per k ≥ 2, with hypotheses at that k only:
- if (F_(k+1)) fails, Feedback holds at all large scales of dimension k, and so does Speed;
- Feedback(c) and Speed(c) give Trip(c) at those scales;
- given (F_k), Trip fails at all large scales of dimension k.

Then (F_k) implies (F_(k+1)). The filed class form (a) is the corollary for all k ≥ 2, and (b) follows by induction from the base (F_2). The route is the filed one: Part IV §1(i) for the conjunction and §1(ii) for a scale.

**G3. Flats on every real inner product space, over every field of characteristic 0.** The filing already derives (F_E) for finite-dimensional E and the change to every field K′ of characteristic 0. The same tools give every real inner product space E, of any dimension:
- *Finite sets.* A finite F ⊂ E spans a finite-dimensional V. A flat on V (§2(c) with Part III 2.1(i)), pulled back along the orthogonal projection onto V (PlanarPricesInPositiveCharacteristic 1.2; Mathlib `Submodule.starProjection`, `Submodule.starProjection_norm_le`, `Submodule.HasOrthogonalProjection.ofCompleteSpace`), is a dual-test price on E with d_p ≤ ‖· − ·‖, and with equality on V ⊇ F.
- *Compactness.* The dual-test prices on E with d_p ≤ ‖· − ·‖ form a compact set (ArithmeticTensorPricesPartII §8.4(c) with D the distance). For each finite F, the condition "d_p = ‖· − ·‖ on F" is closed in it and nonempty, and these conditions have the finite intersection property (Mathlib `IsCompact.inter_iInter_nonempty`). So some dual-test price over ℚ on E has the Euclidean distance as wire pseudometric.
- *Change of field.* Along ℚ → K′ (ArithmeticTensorPricesPartII §8.4(c)), which keeps the wires.

This is final target F5, beside the filed consequence. The design checks each step, writes the route and states its status (T1 given §2(c)).
- Not claimed: fields of positive characteristic in dimension ≥ 3. PlanarPricesInPositiveCharacteristic 4.3 covers only the plane, and the barrier of Part V §10 is over ℚ. The README records this case as not decided.
- §3 is not extended to infinite-dimensional E: Part III's chain is stated on finite-dimensional E.

**G4. The arithmetic statements per space, every number field, every family dense at infinity.** §3 is stated as filed: for every number field K, every finite-dimensional E with dim E ≥ 1, and every family of coefficient fields dense at infinity (Part III 1.1(a)), in particular the completions of K. It is Part III 15.1(a) with its hypothesis (F_E) supplied by §2(c).
- (AP) and (BAP) are the corollaries for totally complex K (Part III 15.2(b)–(c)).
- The planar case already holds in Part III (15.3), with the status of ArithmeticTensorPricesPartII §8.4(d); the README says so and adds nothing there.
- Families that are not dense at infinity (the ℂ-family of a field with a real place) stay undecided, as in Part III's G3.

**G5. Reductions along every residue datum.** The route of §4 (its step 2) already works with a *limit datum*: ring maps i : R → K and j : R → F onto a field, with charge|i(ρ)|/a → 0 when j(ρ) ≠ 0 and → −∞ when j(ρ) = 0. At the near end this is the datum of ArithmeticTensorPricesPartII §1.3: |i(ρ)| ≤ 1, with j(ρ) = 0 exactly when |i(ρ)| < 1.
- The design states the lower reduction for every such datum at every nonarchimedean tariff, with P↓ an exact price over F and clauses (1)–(4) for tensors over R. This is final target F7(c).
- The filed (i) is the case R = O, i the inclusion and j the residue map. The Lean's hypothesis that the absolute value of C is the norm of K is how it fixes O and κ. The datum form also covers O_K → O_K/𝔭 for a number field (the setting of ArithmeticTensorPricesPartII §2.3(b)).
- (ii), the upper reduction, is already stated for every field and every nonarchimedean tariff.

**G6. The two additions, in the generality of their homes.**
- *Hölder's inequality for soft maxima* (filed in the Needs of §5) is a statement about soft maxima. Its home is ArithmeticTensorPrices §8.1, on main.
  - State it for every finite index set and entries in ℝ ∪ {−∞}, with the cases w = 0 or w′ = 0 (soft₀ = max), with the case of equality, and with the clause the Lean uses: a family c′ with soft_(w′)(c′) = 0 and soft_(w+w′)(c + c′) = soft_w(c) (HeckeWeil/T/Strip/Soft.lean, boost).
  - It keeps AP's unit (bits, 2^(c/w)); its nat form follows by the conversion of Part I's Conventions.
  - At the design stage it is a planned addition (a `gaps` entry and its unit). The new id at the end of ArithmeticTensorPrices Layer 8 is checked against the other plans for that layer: Part I's design once planned 8.6 and 8.7 there, and then kept them as its own 2.5(e) and 7.4(m).
- *The dilation limits of a local price* (filed in the Needs of §4) extend ArithmeticTensorPricesPartII §1.3 in two ways: from ℝ² to every finite-dimensional real inner product space at V₁, and with the far end F⁺ as well.
  - Their home is ArithmeticTensorPricesPartII, which is still an open pull request (#6991). So, as in Part III's design (its C6), they become a section of this roadmap at their first use, with the sentence "This statement belongs beside ArithmeticTensorPricesPartII §1.3".
  - If #6991 is on main when the design is written, the design plans them as an addition there instead.
  - Clause (i) is largely ArithmeticTensorPricesPartII §1.1 (its API: convexity in the placement on every real normed space whose width has pair values ‖a − b‖) with ArithmeticTensorPrices §9.1 and §9.2(c). The design cites those and proves only what is new: the bound on the difference quotient, the near end on E and the far end.

**G7. Volumes, systems and the bundle as filed.**
- §6 holds for every number field K given a thermal family for the extended family, as the Lean states it (HeckeWeil/T/Bridge/PF.lean, Thermal.pf, with no total complexity).
- §7(b) is stated for totally complex K. Total complexity enters only through the density of the extended family at the infinite places (Part III 1.1(a)), as the filing says. The README records other K as not decided.
- §7(c), the bundle, is a conjunction of statements of this part and of Part I. It is stated as a corollary that names each section (C6), and restates none of them.

## Corrections the design must make

**C1. Citations.** Use the table above.
- Part I's filed "§k(x)" are in Part I's own convention (Layer k, clause (x)). Even so, the section check reads ids, so write "ArithmeticTensorProductFormula 4.4(h)", not "Part I §4(h)", on *Needs:* lines.
- Part III's filed numbers become its design ids. PlanarPricesInPositiveCharacteristic's filed §1(b) and §3 no longer exist. BooleanCircuitsAndBitArithmetic's filed §§3, 8, 10 become 3.1, 3.2, 8.3–8.4 and 10.1.
- At the package stage, the board's rule for suppliers that are board packages without a pull request may ask for the bare form "ArithmeticTensorProductFormula 4.4" on *Needs:* lines. That stage decides it with `gate --sections`.

**C2. §1's Needs line omits Part IV §§3–4.**
- The route of §1 uses Part IV's objects in three places:
  - the circuit and checks-and-guesses vocabulary of Part IV §3 (Gates, sign sums, the cost rules), in "a sign-valued circuit ... of cost at most E/H·s³⁶⁰";
  - the local sums of f in their checks-and-guesses form;
  - sorting and batched lookup, for which Part IV §4 is the family's home.
- The filing lists Part IV §3 under "Owned elsewhere", but the *Needs:* line of §1 cites only §§1, 2(a), 5–7. The design adds Part IV §§3 and 4.
- The circuit uses *lane-parallel* sorting and lookup, and BooleanCircuitsAndBitArithmetic 8.3–8.4 and 10.1 have the scalar forms. Part IV's brief (G2) states that sorting and lookup are BooleanCircuitsAndBitArithmetic's. The design decides, from HeckeWeil/Flats/Diag/Dispatch.lean and Trial.lean, between two options and records which:
  - the lane-parallel forms are those statements applied lane by lane (then cite them);
  - they are a statement owned here (then state it once, at its first use).

**C3. The planar chain and its status (§2, Remark (ii)).** The filing says that ArithmeticTensorPricesPartII §8.1 states the inputs of the diagonal argument "with locators only", and that PP §1(b) "gives them status T3". Two facts have changed:
- NoPatchRuleByDiagonalization (design accepted, merge order 523) and its Parts II–X (designs and targets on the board) now plan those inputs in both readings.
- The library's law class term (HeckeWeil/T/Exact/Laws.lean, hwAssembled) assembles exactly the steps that family restates (host diagonal, crossing to patch, panel certificates, open lift, sparse minors, separators, phases A and B), then the block obstruction and the robust price. Part IV's brief (C7) checked the same.

The design states this in prose, as the status chain of ArithmeticTensorPricesPartII §8.4(d), and re-reads PlanarPricesInPositiveCharacteristic 2.4 for the status it gives now. It adds no *Needs:* edge to NoPatchRuleByDiagonalization: §2 uses the plane only through ArithmeticTensorPricesPartII §8.4(d) (HeckeWeil/Flats/Induction.lean, inductionAPI, which calls the planar field of the law class at ℚ; the filing reports it as the only such call in the folder Flats, and the design confirms that by search).

**C4. Earlier parts cite this one in prose only.** Several parts that come before this one in the merge order name it:
- Part IV §8 (the routes of (D) and of the step);
- Part V (its G1 remark that the class hypotheses fail once flats exist);
- Part VI (C1's orientation);
- Part VII §11 (its Remark "What each form gives");
- Part VIII (its remarks on instances).

Each of those citations is prose there; this part's *Needs:* edges point to them, never back. The README's "Downstream consumers" names only Part X, as a real consumer, and lists the others as forward pointers.

**C5. Full tariffs in §5.** §5(c) is stated at every tariff. Its route cites Part I clauses stated at full tariffs (7.1(a), boundedness of totals; 7.1(c), the product rule). The filing argues that the Lean asks no fullness of the tariff (HeckeWeil/T/Volume/Transport.lean; HeckeWeil/T/Volume/Law.lean, the product rule). Part I's Conventions say fullness enters only the lower bound of the atom formula 4.1(b). So the design:
- checks clause by clause that the routes avoid 4.1(b)'s lower bound;
- if so, gives the clauses it needs at every tariff their own statement, with a route and the sentence "Part I states this at full tariffs; its route uses no fullness";
- otherwise restricts (c) to full tariffs and says so.

This is Part III's C8 again.

**C6. The bundle and the law class are not restated.**
- §7(c) lists classes of the library. The README states it as one corollary: the conjunction of §3 (F6), §4(b) (F7), §5(e) (F9(e)), §7(b) (F12) and the rules of Part I named by id (1.3; Layer 4; Layer 6; 7.1–7.5; Layer 8). The library's consumer outside the tree (BSD/RADCOM/Join/Part02.lean, Part03.lean) is a remark.
- The law class (L) of §2 is a bundle of ArithmeticTensorPricesPartII §8.4(a)–(d), 9.0(a) and Part III 5.2. §2 cites those sections and defines no class. (b) uses only ArithmeticTensorPricesPartII §8.4(d) at K = ℚ (G2).

**C7. Statuses relative to the suppliers.**
- §2(c) is T2 given:
  - §1;
  - Part V §10 (T1 there given Part III 7.2(b) and 14.1);
  - Part VII §11(i);
  - Part VIII §14(c);
  - ArithmeticTensorPricesPartII §8.4(d), whose route rests on the inputs of its §8.1 (C3).
- The README writes "T2, given …" with those sections named, and claims nothing beyond them.
- §§3–7 inherit §2(c)'s status where they use it (§3, §7(b)); §§4–5 do not use it.
- The headline is new: no refereed source states a flat of dimension at least 3 in any sense. The README's "Known or new" says so plainly.

**C8. Manuscripts by printed number and page.** The filing cites build/main.tex by line ("AT l.1279", "MS l.9633"). The README cites printed numbers and pages only:
- ATG Definition 5.1 (p. 12), Proposition 5.7 (p. 15), Theorem 5.8 and Corollary 5.9 (p. 16), Corollary 8.5 (p. 33), Section 9 (p. 34), Section 15.4 (pp. 72–73);
- OAI26RHE Definition 3.1 (p. 113), Theorem 3.5 (p. 114), Definition 3.22 (p. 121), Theorem 3.27 and Definition 3.28 (p. 125), Section 3.2.1.2 (p. 126), Section 3.2.2 (p. 141), Definition 3.53 (p. 175), Section 3.10 (p. 301), Definition 3.151 and Lemma 3.152 (p. 304), Section 4.47 (pp. 462–463);
- ACT Theorem A.1 (p. 6).

The filing's search claims about OAI26RHE chapter 3 (no strip, no backing, no far end) are the filer's. The design keeps them as attributed searches or re-runs them; it does not turn them into statements.

**C9. Library locators by file and declaration.** Line numbers are tied to commit 25d68c0 (all checked, report). The README cites the file and the declaration names, unbackticked, for example "HeckeWeil/Flats/Diag/Close.lean (diagonal, diagonalAPI)". The import-closure counts in the filed Scope (587, 597 and 691 files) and its word searches are the filer's description of the library; no statement rests on them, and this triage did not re-count them.

## Scope

This roadmap owns (filed numbering; the design may renumber into Layer.section ids with a table, as Part I's did):
- **Layer 1, flats (§§1–2).**
  - The diagonal step at every scale: the universal test network, loading a plan, planting, and the trip from Speed's remainder (§1).
  - The induction on the dimension, per dimension (G2), with the base in the plane and dimensions 0 and 1 by pull-back.
  - Flats over ℚ in every dimension (§2(c)), the term behind each class named.
  - Flats on every real inner product space over every field of characteristic 0 (G3).
- **Layer 2, the arithmetic statements (§3).** Part III 15.1–15.2 with §2(c): no flat as hypothesis.
- **Layer 3, reduction and the strip (§§4–5).**
  - Lower and upper reductions of prices at a nonarchimedean tariff, with scores, laws and volumes (§4), along every residue datum (G5).
  - The dilation limits of local prices on every E at both ends, as an own section beside ArithmeticTensorPricesPartII §1.3 (G6).
  - Backings (§5(a)–(b)); the strip inequality for one price with a backing (§5(c)); its average over a law (§5(d)); the strip class (§5(e)), that is, the strip theorem that Part I 5.4(c) assigns to a later part.
  - The Check of §5 (the Gram-determinant identity behind the strip inequality).
- **Layer 4, systems (§§6–7).** The volume inequality under a thermal family (§6); systems and their existence for totally complex K (§7(a)–(b)); the bundle as a corollary (§7(c), C6).
- **Layer 5, the manuscripts (§8).** ATG Theorem 5.8 against §§1–2; OAI26RHE Theorem 3.5 against §§3 and 7; ACT Theorem A.1 and OAI26RHE Theorem 3.27 as in Part III 16.1–16.2, now without a flat; OAI26RHE Definitions 3.28, 3.53 and 3.22 against §§4 and 7.
- **One addition to a roadmap on main** (G6): Hölder's inequality for soft maxima, with its case of equality, beside ArithmeticTensorPrices §8.1.

Owned elsewhere and not restated (as filed, with the ids of the table):
- Part I Layers 1–8: tariffs, prices, views, scores, generators, hub prices, volumes, laws, good laws, unit_C, comparison, the volume and fee rules.
- Part III 1.1–1.3 (coefficient fields, compatible prices, thermal families, (AP), (BAP)), 2.1, 5.2, 7.2, 14.1, 15.1–15.3 and 16.1–16.2.
- Part IV §§1–8: scales and Large_k, z-closeness, circuits, sorting, certificates of an upper price, workers, plans, prepared networks, Feedback, fast functions, Speed, rail views, the return rail, Trip, tips and poles, and the four classes as statements.
- The routes of (B), (F) and (S): Part V §10, Part VII §11(i) and Part VIII §14(c).
- ArithmeticTensorPricesPartII §§1.1–1.3, 8.1, 8.4, 9.0, 9.3.
- PlanarPricesInPositiveCharacteristic 1.2, Layer 2 and 4.3.
- BooleanCircuitsAndBitArithmetic 3.1, 3.2, 8.3–8.4 and 10.1.
- ArithmeticTensorPrices §§2.2, 3.1, 8.1, 9.1, 9.2.
- LargeDeviations §6.1 (types), OnlineConvexOptimization §3.2 (Gibbs) and BooleanFunctionAnalysis §1.1 (Walsh characters).

Not here:
- modular comparison, modular prices, the Euclidean base and stars (Part X);
- flats in positive characteristic in dimension ≥ 3 (G3);
- systems over number fields that are not totally complex (G7).

## Final targets

Locators: OAI26lib at commit 25d68c0, paths under lean/OAI/NumberTheory, with declaration names. Every filed line locator named here was checked at that commit (report). Statuses are the filing's, read as C7 says.

- **F1 (§1) The diagonal step.** For every scale c (Part IV §1(a)), Feedback(c) and Speed(c) imply Trip(c) (Part IV §§6(e), 7(c)–(d)). Hence the diagonal class of Part IV §8(D), with k ≥ 2 unused (G1).
  - Locators: HeckeWeil/Flats/Diag/Close.lean (diagonal, diagonalAPI); Diag/Dispatch.lean (echo, test_graph); Diag/Machine.lean and Program.lean (load_plan, program); Diag/Plant.lean; Flats/TripSpec.lean (pole, railView, Trip); Flats/Goal.lean (DiagonalAPI).
  - Status: T2 (Close.lean read in full; the rest of Diag by statement).
- **F2 (§2(a) per dimension, G2) The induction step.** For k ≥ 2: if, at dimension k,
  - Feedback holds at all large scales whenever (F_(k+1)) fails, and so does Speed;
  - F1 holds;
  - Trip fails at all large scales given (F_k);

  then (F_k) implies (F_(k+1)). The filed class form (a) is the corollary.
  - Locators: Flats/Induction.lean (step); Flats/Scale.lean (Large, and, exists_scale).
  - Status: T1 given the four, with Part IV §1(i)–(ii).
- **F3 (§2(b)).** Given the four class statements and ArithmeticTensorPricesPartII §8.4(d) at K = ℚ: (F_k) for every k ≥ 0. For k = 0 and k = 1, pull back the plane's flat along x ↦ 0 and x ↦ (x₁, 0) (Part III 2.1(i)).
  - Locator: Flats/Induction.lean (inductionAPI).
  - Status: T1 given those.
- **F4 (§2(c)) Flats over ℚ in every dimension.** For every integer k ≥ 0 some dual-test price over ℚ on ℝ^k (ArithmeticTensorPricesPartII §8.4) has the Euclidean distance as wire pseudometric. Hence (F_E) for every finite-dimensional E (Part III 2.1(i)). The README names, for each class, the term and the part that proves it (filed §2: Part V §10, Part VII §11(i), Part VIII §14(c), §1 here).
  - Locators: Flats/Spec.lean (API); Flats/Proof.lean (api); Flats/Barrier.lean (the BarrierAPI instance); Flats/Press/Result.lean (the FeedbackAPI instance); Flats/Speed/Assemble.lean (speedAPI); HeckeWeil/T/Exact/Laws.lean (hwAssembled).
  - Status: T2 (C7).
- **F5 (G3) Flats on every real inner product space, over every field of characteristic 0.** For every field K′ of characteristic 0 and every real inner product space E of any dimension, some dual-test price over K′ on E has wire pseudometric ‖a − b‖. The filed consequences (every finite-dimensional E; every K′ on ℝ^k) are its cases and stay final targets as filed.
  - Locator: no declaration of the library; written here.
  - Status: T1 given F4, ArithmeticTensorPricesPartII §8.4(c), PlanarPricesInPositiveCharacteristic 1.2 and Part III 2.1(i).
- **F6 (§3) The arithmetic statements without hypothesis.** For every number field K and every finite-dimensional real inner product space E with dim E ≥ 1, there is an exact price H on E over K such that a thermal family for (H, k, t) (Part III 1.3(d)) exists for every family k of coefficient fields dense at infinity and every t > 0; in particular for the completions of K.
  - Hence (AP) and (BAP) of Part III 1.3(e), for every totally complex K.
  - Locators: HeckeWeil/T/Arithmetic.lean (arithmetic, extended, arithmeticPrices, bigArithmeticPrices); HeckeWeil/T/Prices.lean (anchor, completion_dense, big_dense, the TargetAPI instance).
  - Status: T2 (F4 and Part III 15.1–15.2).
- **F7 (§4) Reductions at a nonarchimedean tariff.** With lower and upper reductions defined as in filed §4(a), clauses (1)–(4) and (1′), (4′):
  - (a) if C is nonarchimedean and its absolute value is the norm of K, a lower reduction of C exists (to exact prices on Site over the residue field κ);
  - (b) for every field K and every nonarchimedean tariff C, an upper reduction exists (to exact prices on Site over K);
  - (c) (G5) the lower reduction along every residue datum (R, i, j) at the near end, with exact prices over F.

  The construction: P↓ is the limit of P(L·a, T)/a as a ↓ 0, and P↑ its limit as a → ∞. The README states it in the route, not in the statement, as filed.
  - Locators: HeckeWeil/T/ReductionAPI.lean (Residue, red, red_eq, Lower, Upper, ReductionAPI); HeckeWeil/T/Reduction.lean (the instance); T/Cool/Slope.lean, Limit.lean, Far.lean (farUpper), Price.lean, Law.lean.
  - Status: T2.
- **F8 (G6, beside ArithmeticTensorPricesPartII §1.3) Dilation limits of a local price on every E.** Let v be a nonarchimedean absolute value on a field A, λ > 0, E a finite-dimensional real inner product space and F a local price for v^λ on E at V₁.
  - (i) a ↦ F(T; a·x) is convex on [0, ∞). Its difference quotient is nondecreasing and bounded by Σ_i ‖x_i‖·log₂ q_i, so it converges at both ends.
  - (ii) ArithmeticTensorPricesPartII §1.3 holds on E, with J positively homogeneous and translation invariant.
  - (iii) F⁺(T; x) = lim_(a→∞) F(T; a·x)/a is a local price for the trivial absolute value of A, positively homogeneous and translation invariant. Moreover F ≤ F⁺ + λ·log₂ max_y v(T_y) on nonzero T, and so F ≤ F⁺ on tensors with entries of absolute value ≤ 1.
  - Locators: Transcendence/Arith/Local/Basic.lean; HeckeWeil/T/Cool/Slope.lean, Far.lean.
  - Status: T1 (route as filed).
- **F9 (§5) Backings and the strip theorem.** As filed:
  - (b)(i) at a nonarchimedean tariff every price has the backing (K, id, P↑);
  - (b)(ii) prices compatible with an exact price H over a number field have the backing (K, ι, H);
  - (c) the strip inequality for one price with a backing, at every tariff (C5);
  - (d) laws whose support prices have backings and whose scored prices are translation invariant are good;
  - (e)(i) the strip theorem: for every field K and nonarchimedean tariff C, every law on Site at C is good (Part I 5.4(c));
  - (e)(ii) the form with the factors exchanged, for good laws at full tariffs.

  With the Check of §5.
  - Locators: HeckeWeil/T/Backing/Defs.lean (choi, Backing, dense_choi); Backing/Make.lean (far_mass, backing_nonarch, Compatible.backing); HeckeWeil/T/Strip.lean (mean_bound, good_of_backing, the StripAPI instance); HeckeWeil/T/VolAPI.lean (StripAPI); HeckeWeil/T/Compare.lean (stripIndex, Good); the folders T/Strip and T/Middle.
  - Status: (b), (c) T2; (d), (e) T1 from them and Part I 4.4(h), 5.4(c), 7.1(a)–(b).
- **F10 (G6, addition to ArithmeticTensorPrices §8.1) Hölder's inequality for soft maxima.** For w, w′ ≥ 0 and families c, c′ in ℝ ∪ {−∞} on one finite index set: soft_(w+w′)(c + c′) ≤ soft_w(c) + soft_(w′)(c′).
  - For w, w′ > 0, equality holds exactly when one of (2^(c_i/w))_i and (2^(c′_i/w′))_i is a nonnegative multiple of the other.
  - In particular, for c not identically −∞ and w′ > 0, the normalised family c′ has soft_(w′)(c′) = 0 and soft_(w+w′)(c + c′) = soft_w(c).
  - Locator: HeckeWeil/T/Strip/Soft.lean (boost).
  - Status: T1 (Hölder with exponents (w + w′)/w and (w + w′)/w′; Mathlib `Real.inner_le_Lp_mul_Lq_of_nonneg` for the inequality, the case of equality written here).
- **F11 (§6) Volumes under a thermal family.** The inequality of filed §6, for every number field K, every exact price H on Site over K, t > 0 and a thermal family for (H, the extended family, t), with the laws L_v chosen as filed (Mathlib `riesz_extension`).
  - Locators: HeckeWeil/T/Bridge/PF.lean (Thermal.pf); Debt.lean, Gate.lean, Rebate.lean, Hub.lean; HeckeWeil/T/Apply/Prob.lean.
  - Status: T2.
- **F12 (§7(b)–(c)) Systems.** For every totally complex number field K a system over K exists (filed §7(a)). The bundle §7(c) is its corollary with F6, F7, F9(e) and Part I's rules (C6).
  - Locators: HeckeWeil/T/System.lean (Admissible, MatchesMeasure, System, SystemAPI); HeckeWeil/T/Proof.lean (make, systems, api); HeckeWeil/T/API.lean (TargetAPI, API).
  - Status: T2.
- **F13 (§8) What the manuscripts state.** The comparisons of filed §8(a)–(d), with the locators of C8. Status: the manuscripts state; the comparisons are T1.

Supporting statements the final targets need, as filed: the steps of §1's route (the universal test network, loading, planting); §2's Remarks (i)–(ii) (C3); §4(a) (definitions); §5(a) (backings); the Check of §5; §7(a) (systems, definition).

## Suppliers

All are on main or earlier in the merge order, except Parts III–VIII, which must be placed before this roadmap. Recommended merge-order position: after ArithmeticTensorProductFormulaPartVIII and BooleanCircuitsAndBitArithmetic, before ArithmeticTensorProductFormulaPartX.
- **ArithmeticTensorProductFormula** (Part I, base; package in review, merge order 520): 1.1, 1.3, 2.1, 2.2(b), 2.3(c), 2.4(d), 3.1–3.3, 4.1(b), 4.3(f), 4.4(g)–(h), 5.1, 5.3(b), 5.4(c), Layer 6, 7.1(a)–(c), Layer 8.
- **ArithmeticTensorProductFormulaPartIII** (design submitted, #41682): 1.1(a), 1.2(c), 1.3(d)–(e), 2.1(i), 5.2 (in the account of (L)), 7.2(b), 14.1 (through Part V §10), 15.1–15.2, 16.1–16.2.
- **ArithmeticTensorProductFormulaPartIV** (triaged): §1(i)–(ii), §2(a)(ii), (iii), (v), §§3, 4 (C2), §5 (the rules (pull), (mix) and the factor statement (i)), §6(e), §7(c)–(d), §8.
- **ArithmeticTensorProductFormulaPartV** (triaged): §10 (the barrier, its F10); §§6(e) and 7(iii) appear only in the account of the routes of (F) and (S).
- **ArithmeticTensorProductFormulaPartVII** (triaged): §11(i), the feedback class (its F8).
- **ArithmeticTensorProductFormulaPartVIII** (#40870, claimed): §14(c), the speed class.
- **ArithmeticTensorProductFormulaPartVI** (triaged): §1 in prose only (the orientation paragraph of its C1).
- **ArithmeticTensorPricesPartII** (#6991, merge order 519): §§1.1 (API), 1.2(a), 1.3 (F8 beside it), 8.4(a)–(d), 9.0(a) and 9.3 (comparison); §8.1 in the account of (L).
- **ArithmeticTensorPrices** (main): §§2.2 (weights of places), 3.1 (P-closeness, through Part IV §2(a)), 8.1 (with the planned addition F10), 9.1, 9.2(c).
- **PlanarPricesInPositiveCharacteristic** (#7654, merge order 522): 1.2 (pull-backs, for F3 and F5), 2.4 (status remark, C3), 4.3 (comparison in G3).
- **BooleanCircuitsAndBitArithmetic** (package, merge order 544): 3.1, 3.2, 8.3–8.4, 10.1.
- **LargeDeviations** §6.1, **OnlineConvexOptimization** §3.2, **BooleanFunctionAnalysis** §1.1 (main).
- **NoPatchRuleByDiagonalization** (merge order 523): prose only (C3).
- **Mathlib**: `EuclideanSpace`, `Filter.atTop`, `Filter.Eventually`, `NormedField.valuation`, `IsLocalRing.ResidueField`, `ConvexOn.monotoneOn_slope_gt`, `MeasureTheory.Measure.Regular`, `MeasureTheory.Measure.support`, `Real.cosh_le_exp_half_sq`, `riesz_extension`, `Real.inner_le_Lp_mul_Lq_of_nonneg`, `Submodule.starProjection`, `Submodule.starProjection_norm_le`, `IsCompact.inter_iInter_nonempty`, `stdOrthonormalBasis` (all present in the pinned Mathlib).
- **Tau Ceti**: `TauCeti.softMaximum` (F10, as ArithmeticTensorPrices §8.1 reads soft maxima), and `TauCeti.GlobalNumberFields.Place` through Part III.

## Consumers

- **ArithmeticTensorProductFormulaPartX** (#40876): §2(c), flats over ℚ on every ℝ^k, for its Euclidean base (its §6(b)) and the theorem of its §12. It also cites the route of §2(b) for the planar statement under the induction.
- **Forward pointers (prose there, C4):** Part IV §8; Part V; Part VI §1; Part VII §11; Part VIII.
- **GaussianModelsFromPlanarPrices** could name F5 in prose for E-flats on every E. It is earlier in the merge order and builds E-flats only in the plane.
- **Outside the tree.** In the collection, the bundle of §7(c) is installed by its BSD development (BSD/RADCOM/Join/Part02.lean, Part03.lean). The end-goal roadmaps the filing names (RankAndOrderOfVanishing #7620, TateShafarevichFiniteness #7619, ZerosOfEllipticLFunctions) cite no part of this family; they take the collection's statements as named inputs. No roadmap of the tree consumes §§4–7 yet.

## Sources

All four are recorded and certified in `packages/ArithmeticTensorProductFormulaPartIX/sources.toml`, under the keys the family already uses. They have licence class `author-page`: the authors' own repository openai/math at commit 25d68c0, Apache-2.0. Nothing is missing, so there is no request.
- **OAI26lib**: the collection's Lean development. The fetched file is HeckeWeil/Flats/Diag/Close.lean; 29 other files were read at the same commit, and every filed line locator checked matches (report).
- **ATG**: OpenAI, *Arithmetic tensor geometry*, December 11, 2026 edition. Definition 5.1 (p. 12), Proposition 5.7 (p. 15), Theorem 5.8 and Corollary 5.9 (p. 16), Corollary 8.5 (p. 33), Section 9 (p. 34), Section 15.4 (pp. 72–73). Cited for §8(a) and the Known-or-new of §2.
- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19, 2026 edition. Locators as in C8; cited for §§3, 4, 7 and 8.
- **ACT**: OpenAI, *Adelic comparison for tensors and Hodge filtrations*, December 11, 2026 edition. Theorem A.1 (p. 6); cited for §8(c).

All three manuscripts are machine-written and not peer reviewed; the repository's README calls them raw research data. Their printed page numbers equal the PDF positions. Nothing in this part rests on them: they are compared, in §8 and in the "Known or new" lines.

## Risks

- **R1. Suppliers without designs.**
  - Parts IV–VII have triage briefs but no designs; Part VIII has neither. Part III's design is submitted, not accepted.
  - §§1–2 cite Parts IV, V, VII and VIII throughout, and the gates refuse a citation of a roadmap in neither the merge order nor an open pull request.
  - So the design of this part should start only after the designs of Parts III–VIII are accepted and in the merge order. It then re-maps every filed citation through their tables (Parts IV and VI will renumber).
- **R2. A new, unrefereed headline.**
  - F4 and F5 (flats over ℚ in every dimension) appear in no refereed source.
  - The chain to them is machine-written, read as text and not built. It rests on the press (Parts VI–VII), the speed theorem (Part VIII), the barrier (Part V) and the planar statement, whose inputs NoPatchRuleByDiagonalization restates.
  - The README states every status relative to those sections (C7), with the sentence "the library was not built", and claims nothing unconditional beyond them.
- **R3. Full tariffs.** If the clauses of Part I that §5(c) needs do use fullness, the statement at every tariff needs its own routes or a restriction (C5).
- **R4. The Lean acceptance test.**
  - The headlines need dual-test prices (ArithmeticTensorPricesPartII §8.4: dual tests, asymptotic spans, the transaction law) and, for §1, the whole vocabulary of Part IV (scales, Feedback, Speed, Trip). Neither is in the pinned Mathlib or Tau Ceti, and a roadmap file imports no other roadmap's file.
  - The design picks headline theorems with light definitions, as Parts I and VII did, and explains in the README why the others are not in the file. Candidates:
    - F10 on `TauCeti.softMaximum` or an explicit soft maximum;
    - the two-ended dilation limit of a convex function with a bounded slope, the core of F7 and F8 (Mathlib `ConvexOn.monotoneOn_slope_gt`);
    - the Gram-determinant Check of §5 for real matrices;
    - the abstract step behind F2: four properties that hold eventually along the four nested filters, the existence of a scale, and the contradiction;
    - F5's compactness passage for an abstract family of pseudometric-valued prices.
  - If it states F4, it follows whatever form Part III's accepted design chose for dual-test prices and flats. It defines no data by sorry.
- **R5. The additions.**
  - F10 extends ArithmeticTensorPrices on main. It is a planned `gaps` addition at the design stage. Reviews have asked design repairs for the addition files, which a design repair cannot write; that question goes to a maintainer.
  - On *Needs:* lines, "ArithmeticTensorPrices Layer 8 (soft maxima; the section this roadmap adds at the end of that layer)" has passed the section gate at both stages, where an exact new id was unresolved.
  - F8 is an own section while ArithmeticTensorPricesPartII is a pull request (G6).
- **R6. Lane-parallel circuits (C2).** If the lane-parallel sorting and lookup of §1 are neither BooleanCircuitsAndBitArithmetic's statements lane by lane nor Part IV §4's, the design states them here, once, at their first use.
- **R7. Length.** The filed text is about 55,000 characters of dense definitions and routes. The README restates them in its own words (the filer's wording is their own and may be kept), quotes no line of the library and no passage of the manuscripts, and cites the library by file and declaration name.
