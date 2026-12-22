Verdict: part-ii
Name: PressureLawsAndTaggedPacketsPartIX
Base: PressureLawsAndTaggedPackets
Owner: none

# Pressure laws and tagged packets, Part IX: corrections of a sign against a folio, allocations of tokens with a width potential, the token lemma, finite vocabularies from products of games, and the lane of the perturbation gate

This target was filed as board issue #40990. The filed text is in packages/PressureLawsAndTaggedPacketsPartIX/filed.md, and the design reads all of it. This brief records the verdict and binds the design to the corrections G1–G9 below. The sections that matter most are G2 (three supplier pointers of the filing are re-pointed to their owners), G3 (the direction of supply, which the library's import graph confirms) and G4 (why no general-prime target is added).

## Scope

Part IX belongs to the twelve-part roadmap whose Part I is PressureLawsAndTaggedPackets. The parts and their state on 2026-12-22:
- Part I: roadmap pull request #7656 (head 4300cfd), position 61 of the merge order.
- Part II: design #42128 (submitted). Parts III and IV: designs #42514 and #42520 (available).
- Part V: target #40909, triaged (verdict part-ii; brief merged with board pull request #42522).
- Part VI: target #40971, triaged (verdict part-ii; brief submitted).
- Parts VII and VIII: targets #40973 and #40984 (claimed, not yet triaged).
- Parts X–XII: targets #40992, #40995, #40999 (available). Part X consumes this part.

The filing gives the subjects of all twelve parts; the README names the other parts by title.

Part IX restates material from the formal library OAI26lib, folder `lean/OAI/NumberTheory/RankCircuits/Sharp/Gate`: the files `Correction`, `Shares`, `Sharing`, `Reserve`, `Tokens`, `Vocabulary` and `Perturb`. It has four layers (names in G7):

1. **Corrections of a sign against a folio** (filed §§1–3).
   - Realised triforms in a live game: a triform of three signals, the difference of two triforms with a width saving, and the reading of a cut word of length 6 (§1).
   - Allowances, the correction of one patch, and the correction against a folio (§2).
   - The predicate Correct and the correction theorem: for a sign v and two families of children with allowances, signals y within the allowed widths of v whose comparison clauses (cross, base, track) hold at every watch (§3).
2. **Allocations, nets of centres and the width potential** (filed §§4–6).
   - Allocations of a token count to a share, precisions, radii and centres, with their laws (§4). Plain real arithmetic.
   - Finite nets of centres, the predicate Through, and the sharing theorem, a strong induction over token counts paid by a telescoping sum of costs (§5).
   - The width potential shape(k) = k − √k/2, the reserve, speed, bonus, cost, need and allowance, and the payment theorem (§6). Plain real arithmetic.
3. **The token lemma and finite vocabularies** (filed §§7–9).
   - Slots and the token predicate Sound, with its leaf, zero, joining and allowance clauses (§7).
   - The token lemma in its signed form and for bits (§8).
   - Products of games (a product of live games is live), requests, the predicate Vocabulary, the vocabulary theorem and the response table (§9).
4. **The lane of the perturbation gate** (filed §§10–11).
   - Supplies, upshots, fronts, inputs of a design, boosts, frontWidth, sized outputs and targetWidth (§10, definitions).
   - The front, the boost, the assembly and the lane transaction (§11), over a number field.

**Imported by name and section, never restated.**
- *PressureLawsAndTaggedPackets* (Part I, #7656 at 4300cfd), at its README ids (G2(a)): Conventions (`Arch K`, `n_K`, bands); 2.9 (Scale, Cube); 2.10 (designs, with messages M, sensors I, bands b_i, w_i, prec_i, centres, goals, pad and target v).
- *PressureLawsAndTaggedPacketsPartV* (target triaged; ids as filed, which its brief keeps): §3 (stages, ports, points p with rate r_p and slice e_p, hues); §4(a)–(c) (watches, games, scopes, Win, Get, integer signals, live games, the budget rules); §8(b) (modes wide and focus(σ), admissible values, active embeddings); §8(c) (Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts and their validity).
- *PressureLawsAndTaggedPacketsPartVI* (target triaged; filed ids, which its brief keeps): §3(d) (e_p(1) = 0); §6, §6(a), §6(b) (Like_h, tracks, On, Window and their laws); §11, §11(a) (widths, their laws, the condition on constants, integer signals have width); §12, §12(c) (Fuel, the binary selector in a live game); §13, §13(b) (cut words, act, Reads, reading a word).
- *PressureLawsAndTaggedPacketsPartVII* (filed target #40973): §5(b) (Pure); §8(a) (the prefix relation); §10 (the budget β(C, W)); §11(b) (prefix fuel at ϖ and its constant B); §11(c) (the integral transaction); §11(d) (the factor lemma for tint).
- *PressureLawsAndTaggedPacketsPartVIII* (filed target #40984): Notation (triples); §1(a) (interior vectors, the corner knife, the triform); §1(b) (the difference formula); §1(d) (the identity on signs); §1(f) (the triform at a watch); §3(a) (resolutions ρ ≥ 32); §5(a), §5(c) (tiles, their cut words of length 6, tile signals integer of size 10²⁵ρ, soundness of a tile and its reads); §6(a) (out pairs and output words of length 2); §7(a) (shares, children, Spare, patches, value, Replaces, Funded); §8(a)–(c) (pages, folios, Sound, Eval, signs; the laws of Eval; the reference folio of a sign).
- *Mathlib* (checked at the pin): `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `Real.sqrt`, `Real.exp`, `Real.log`, `Nat.floor`, `Finset`, `Filter.atTop`, `NumberField.RingOfIntegers`, `Module.finrank`.

**Boundaries.**
- *Definitions of the gate's setting belong to Parts I and V.* Stages, games, modes, tokError, addresses, response tables, Feed, layouts and validity are cited (G2).
- *The stage calculus, widths, fuel, the selector and cut words belong to Part VI*; ties, rows, the prefix relation, prefix fuel and the integral transaction to Part VII; the triform, tiles, patches and folios to Part VIII. Part IX cites them and states none of them.
- *The tests at stations and the proof of the gate step belong to Part X.* Part X takes from here the reserve (§6(a), (c)), the response table (§9(e)), vocabularies (§9(c)), the lane upshot and supplies (§10(a)–(b)), the target width (§10(e)) and the lane transaction (§11(d)). The term that supplies a valid layout (`Sharp/Payload/Complete.lean`) is Part X's (its §10(f)); §11 takes a valid layout as a hypothesis.
- *The perturbation plans on raw Gaussian sources belong to Part XII.* Part XII's filing also calls its plans a Lean counterpart of 3.6.14–3.6.16 of the manuscript; the two parts restate different library files (`Sharp/Gate/Perturb.lean` here) and different statements (G9).
- *The manuscript's token lemma for a general prime is not stated in this part* (G4). Its Lemma 3.121 (versions Exact and High, cases Single and Global) and Lemma 3.122 (operations of two and three slots with lists of ratios) appear only in the comparison paragraphs, as in Part VI.
- *No analysis.* No zero of a zeta function, count of primes, germ along an ultrafilter or Witt vector is used. The finiteness of integers of bounded house enters only through Part VII §11(c), cited in §11.

**Why `part-ii`.** The target is one part of the family that Part I opened, and it continues the family in the same direction: Part V states the premises and the gate step, Parts VI–VIII the calculus at the prime 2, and this part the last block of that calculus, which Part X uses to prove the gate step. Part I is the Base, by the board's convention for the later parts of a family (the briefs of Parts II–VI use it too).

**No merge, not a duplicate.** I compared the target by object with every open target and design on the board, with the roadmaps on main and at the open heads, and with Mathlib and Tau Ceti; the report gives the details. In short:
- *Siblings split the gate calculus with this part.* Parts VII and VIII name this part as the consumer of their prefix code, prefix fuel, triform, patches and folios. Part X cites this part's §§6, 9, 10 and 11 and states none of their statements. No other part states corrections, allocations, the width potential, the token lemma, vocabularies or the lane transaction.
- *Part XII is a different object* (G9): its plans live in another folder of the library and state the encoding and specialisation at the level of packets, not the lane of a gate.
- *No other owner.* No roadmap on main or at an open head mentions a token lemma, a triform, a response table, a product of games, a perturbation gate, a width potential or allocations of tokens. Other families' "tokens" (SimultaneousFeasibilityOfPrices Part I) and "Tokens.lean" (HyperfiniteLengthCategories Part V, another folder of the library) are other objects. Mathlib and Tau Ceti have nothing on games, stages or tokens.

## Corrections and generality (binding on the design)

### G1. Section ids are the filed numbers

Part X cites this part by filed number and clause letter: §§6(a), 6(c), 9(c), 9(e), 10(a)–(b), 10(e), 11(d). Parts VII and VIII cite §§1–3, 3(b), 8, 10–11 and 11(a). As in the briefs of Parts V (G3) and VI (G6), the minor id is the filed number:

| Layer | Filed §§ | README ids |
| --- | --- | --- |
| Layer 1 | §§1–3 | 1.1, 1.2, 1.3 |
| Layer 2 | §§4–6 | 2.4, 2.5, 2.6 |
| Layer 3 | §§7–9 | 3.7, 3.8, 3.9 |
| Layer 4 | §§10–11 | 4.10, 4.11 |

The worker's target reader accepts any `### k.n` heading. If a check refuses ids that are not contiguous, use 1.1–1.3, 2.1–2.3, 3.1–3.3 and 4.1–4.2. Either way the Conventions carry a table from every filed § to its README id, and every section keeps its clause letters (a), (b), ….

### G2. Supplier pointers: three re-pointed, the rest checked

**(a) Part I by its README ids.** The filing cites "Part I, Notation and conventions" and "Part I §8". Part I's README at #7656 (head 4300cfd) numbers them:

| Filed citation | Part I README id |
| --- | --- |
| Notation and conventions: Arch K, n_K, bands | Conventions |
| §8: Scale(m, L, a), Cube(w) | 2.9 |
| §8(b): designs (M, I, b_i, w_i, prec_i, centres, goals, pad, target v) | 2.10 |

Part I's Conventions define `Arch K` for number fields. This part reads the same definition (ring maps K → ℂ) for any field K; the README says so once, as Part VI's brief does. Part I's design calls its target `v`; the filing writes `v_d`.

**(b) Bound is Part VI §11(a), not Part VII (R5).** The filing's Notation calls the condition on constants "Bound(z, a, c) of Part VII (R5)". Part VII's (R1)–(R5) only recall Part VI; Part VI's brief (its R2) asks that they become citations. The owner is Part VI §11(a), and every citation of Bound or of "z-bounded" here points there.

**(c) tint is Part V §8(c), not Part V §9.** §11's paragraph "Manuscript and differences" says that tint is ϖ only on the lanes j ≥ m "(Part V §9)". The definition of tint is Part V §8(c), and the factor lemma is Part VII §11(d). §9 of Part V is the gate step.

**(d) tokError is cited, not defined again.** §6(a) lists tokError beside its own definitions; it is Part V §8(c)'s. The design writes it as a citation. allowance(A, t, thin) is owned here (§6(a)); it matches the two bounds of Feed in Part V §8(c), e^(−At²) and e^(100t).

**(e) Notions recalled in the filed Notation are citations.** The filing's Notation paraphrases Width (Part VI §11), Like_h, tracks, On and Window (Part VI §6). The README gives each a one-line reminder with its section and does not define it.

**(f) Checked and correct.** Every other supplier id of the filing exists with the content the filing gives it, in the filings of Parts V–VIII and in the briefs of Parts V and VI: Part V §§3, 4(a)–(c), 8(b)–(c); Part VI §§3(d), 6, 6(a)–(b), 11, 11(a), 12, 12(c), 13, 13(b); Part VII §§5(b), 8(a), 10, 11(b)–(d); Part VIII Notation and §§1(a), 1(b), 1(d), 1(f), 3(a), 5(a), 5(c), 6(a), 7(a), 8(a)–(c). The report lists where each is stated.

### G3. Single direction of supply

**Suppliers.** Every Needs line of this part names only:
- this part's earlier sections;
- Part I (Conventions, 2.9, 2.10);
- Part V §§3, 4(a)–(c), 8(b)–(c);
- Part VI §§3(d), 6, 11, 11(a), 12, 12(c), 13, 13(b);
- Part VII §§5(b), 8(a), 10, 11(b)–(d);
- Part VIII, at the ids of G2(f);
- Mathlib.

No Needs line names Part X, XI or XII. Part X appears only in the Consumers remarks and in §11's comparison (the term of Layouts); neither is a supply edge.

**The library agrees.** Read at commit 25d68c0, the imports form a chain from the suppliers' files:
- `Patch` (Part VIII) → `Correction` and `Shares`;
- `Shares` → `Sharing`; `Shares` + `Sharp/Layout` (Part V) → `Reserve`;
- `Correction` + `Reserve` + `Sharing` → `Tokens` → `Vocabulary`;
- `Lane` (Part VII) + `Vocabulary` → `Perturb`.

None of these imports a file of `Sharp/Test` (Part X) or of Parts XI–XII.

### G4. Generality: the filed statements are the general ones; no general-prime target

**Fields.** As filed: §§1–2, 4–7, 9(a)–(c) and 10 hold over any field K; §§3, 8 and 9(d)–(e) ask characteristic 0 (for the reference folio and for (−2)⁻¹); §11 asks a number field (for prefix fuel, Part VII §11(b)–(c)). §5(c) holds for every game, live or not. These are the library's hypotheses, and no route uses more. The design keeps them.

**The prime 2 and the focus mode are structural, not a shortcut.** The correction divides by −2, which is admissible only in a focus mode (values in O_K[1/2], Part V §8(b)), and the reference folio reproduces a sign v from the identity tri(v, v, v) = −2·e_p(v) (Part VIII §1(d)). In the wide mode (values in O_K) no correction of this form exists. The layers of the gate are at 2 as well (Part III §10, through Part V §8(a)). So the token lemma at every embedding σ in focus(σ) is the general statement this calculus supports.

**The manuscript's general-prime lemma is not added as a target.** OAI26RHE Lemma 3.121 (p. 250) states a token lemma for every prime, in a Single case (p = 2, one embedding) and a Global case (all embeddings), each in two versions. It is stated in the manuscript's own framework (positive micros, ideals of an ultrapower of a spectral ring), which no part of this family defines, and its proof (operations of two and three slots indexed by lists of ratios, Lemma 3.122 on p. 251; a polynomial at each node and a Taylor step, p. 254) is not the library's route. Part VI's brief made the same decision for its calculus (its Boundaries). The comparison paragraphs of §§3, 8, 9 and 11 say what the manuscript states, in the design's own words.

**Two notes the design records in the Classification lines.**
- §5(c) is proved through the stronger statement Win(e^(−t)(1 − 1/n), Through(P, n)) for every n ≥ 1; the README may state it as the route's invariant.
- §9(d) is not constructive: the finite set F depends on A, the address, m and L, and is obtained by contradiction from one product of all would-be counterexamples. Nothing computes it.

### G5. Notation the README must disambiguate

The filing gives several letters two or three meanings. The design fixes one meaning each and says so once in the Conventions:
- *p*: the parameter of a resolution in §§2–3 and, as in Parts V–VIII, a point (i, r_p) in §7's routes. Write the resolution as ρ, as Part VIII §3(a) does; points stay p (or o where both appear).
- *t*: the precision of the token lemma; the third signal of §1(a) (x, y, t); the value of the flag special in §11(c)–(d). Rename the third signal (for example x_0, x_1, x_2) and write the flag as special, as Part V §8(c) does.
- *a*: widths, centres, and a patch in §2(c). Name the patch otherwise (for example π).
- *s*: shares, the width saving of §1(b), and elements of Ω in §§10–11. Keep s for shares.
- *j*: the coordinate of a triple, an element of Ω in §9(b)–(c), a token in §§10–11 and a lane in §11(a). Index tokens and lanes by different letters.
- *h*: a hue, and the flag value in "for both h" of §10(e).
- *Sound*: the token predicate of §7(a), beside the soundness of a tile (Part VIII §5(a)) and of a folio (Part VIII §8(a)). The filing already says so; the README keeps the three apart by their arguments.
- The library names that Part X cites are kept as names: Allows, Correct, Allocation, Center, Through, Sound, Request, Vocabulary, Supply, Upshot, Front, Input, Boost. They are Lean names of this roadmap only where `Suggested.lean` defines them.

### G6. Statuses and routes

Every route of §§1–9 and 11 is T1 as filed. I checked every inequality the filing writes out (the report gives each): the widths of §1 (S + 3 ≤ a + b + c + 2Cg as C(g − 2) ≥ 3; 4C + 2 ≤ 2Cg; 42 ≤ 4g); the budgets and widths of §2 (3 ≤ e^(9·10¹³ρ − 1); the final width ≤ cost − 10¹²ρ); §3's chain (ρ + 1 ≤ 2ρ − 1); the allocation of §4(b) (two coordinates ≥ 1/50, the remainder in {1, 2, 3}, the four allocation clauses); the four claims of §4(d); the net of §5(a) (4·10⁹ ≤ e^(15t)); the telescoping step of §5(c); the potential gap of §6(b) (1.003·√0.99 < 1); §6(c)–(f). They hold. The design keeps the filed routes and statuses.

### G7. Layers named by their mathematics

- Layer 1: corrections of a sign against a folio.
- Layer 2: allocations, nets of centres and the width potential.
- Layer 3: the token lemma and finite vocabularies.
- Layer 4: the lane of the perturbation gate.

No layer is named after a chapter or paragraph of a source.

### G8. Locators

- *The manuscript* (OAI26RHE) is cited by printed numbers only, never by lines of `build/main.tex` as the filing's Known sources does. Printed pages equal page positions. I checked each in the PDF text:
  - 3.6.5, Definition 3.120 and Lemma 3.121 on p. 250;
  - Lemma 3.122 on p. 251;
  - the proof of the token lemma on p. 254;
  - 3.6.8 on p. 257;
  - Lemma 3.138 on p. 276;
  - 3.6.14 and Definition 3.139 on p. 278; Definition 3.140 on p. 279;
  - 3.6.15 on p. 280; 3.6.16 on p. 282.
- *The library* (OAI26lib) is cited by path and declaration name, as the library writes them. Line numbers go in reports only.
- *The comparison claims* of §§3, 8, 9 and 11 agree with the PDF text: Lemma 3.121's cases and versions, its at most Ce^g slots with parameters bounded above and away from 0, B = 0 in Single, one finite alphabet for finite input alphabets; Lemma 3.122's identity on a common bit; 3.6.14's prefix, bridge datum with Global tokens, Single tokens at each binary position, masks divided by an integer, the ranges Far and Top, and the recomputation for the specialisation. The design keeps them as prose in its own words.

### G9. Part XII: coordination, not overlap

Part XII's filing says that the encoding of 3.6.14–3.6.16 has its Lean counterpart in its plans, trials, slim specialisation, finance and advance. That is a statement about another folder of the library. Here §11 is the Lean form of the lane on which the perturbation gate of Part X runs: one front from the prefix code and one boost per token. Both comparisons are correct, and each describes the manuscript's encoding from its own part of the library. The design's comparison paragraph names Part XII by title for the specialisation and the energy accounting (3.6.15–3.6.16), which are not in this part.

## Final targets

**Statuses.** As filed: T1 means the route is complete from Mathlib, the cited sections and earlier sections, with every inequality written out. Every section of this part is T1 or a definition. Nothing was built: the library is consulted as text.

**Library paths.** Paths are under `lean/OAI/NumberTheory/RankCircuits/Sharp/Gate` of OAI26lib at commit 25d68c0.

**What each entry fixes.** Each target restates every clause of its filed section in the design's own words, with the corrections G2 and G5. The summaries below fix the objects and the headline claims; they do not repeat every clause.

### Layer 1: corrections of a sign against a folio

Fix a field K, a live game G over K (Part V §4), a mode z with Fuel(z, C) (Part VI §12; so C ≥ 1), and the triform tri of Part VIII §1(a) at the corner knife.

- **T1 (§1) Realised triforms.** For g ≥ 32:
  - (a) signals of widths a, b, c give Get(g, some d of width a + b + c + 2Cg realises the triform of their images at every watch, for all large n, at every point);
  - (b) triples X, Y with X_j, Y_j of width a_j and X_j − Y_j of width a_j − s give Get(g, some d of width Σa_j − s + 4Cg realises tri(X) − tri(Y));
  - (c) a signal of width a and a cut word of length 6 give Get(g, some y of width a + 10Cg, zero when the input is zero, read by the word at every watch).
  - Status T1. Library: `Correction.lean` (`Game.triform`, `Game.triform_diff`, `Game.read6`).
- **T2 (§2) Allowances and the correction of one patch.**
  - (a) Definition: Allows(z, C, ρ, cost, v, x), for children x (Part VIII §7(a)): Spare at ρ, and for every share nonnegative α_0, α_1, α_2, β with x(s)_j − v of width α_j − β and Σα − β + 10²⁹Cρ ≤ cost.
  - (b) Reads add: a word reading y from v and d from x − v reads y + d from x.
  - (c) The correction of one patch: Get(10¹³ρ, some d of width cost − 10¹²ρ realises, where the patch's tile is sound for v, value(Z) − value(X_tile) for some Z with Replaces).
  - (d) (−2)⁻¹·d keeps the width of d in focus(σ).
  - (e) The correction against a folio of the resolution: Get(2ρ, some y with y − v of width cost in focus(σ) has Eval at every watch where the folio is sound for v).
  - Status: (a) a definition; (b)–(e) T1. Library: `Correction.lean` (`Allows`, `Watch.Reads.fix`, `Game.correct_one`, `Width.half`, `Game.correct_folio`).
- **T3 (§3) The correction theorem.**
  - (a) Definition: Correct(prec, w, v, x, y) for two families of children and two signals, with the clauses cross, base and track (Funded, Part VIII §7(a)).
  - (b) **Theorem.** Let K have characteristic 0, G be live, Fuel(focus σ, C), ρ ≥ 32 a resolution, v a sign and Allows(focus σ, C, ρ, cost_a, v, x_a) for both a. Then Get(ρ, some y_false, y_true with y_a − v of width cost_a in focus(σ) have Correct(ρ, w, v, x, y) at every watch).
  - Status: (a) a definition; (b) T1. Library: `Correction.lean` (`Correct`, `Game.correct`).

### Layer 2: allocations, nets of centres and the width potential

- **T4 (§4) Allocations, precisions and centres.** Shares are the interior vectors of Part VIII §§1(a), 7(a).
  - (a) Definitions: an allocation of k ∈ ℕ to a share s (n ∈ ℕ³ with total k and, for each j, n_j ≤ 0.99k, abs(n_j − s_j k) ≤ 4, n_j ≤ 50 s_j k); precision(t, k) = 100(t + log k); radius(t, k) = e^(−5t)/k; Center(k, a) iff abs(a − log k) ≤ 2 + 10⁵/k.
  - (b) For k ≥ 2 every share has an allocation of k.
  - (c) Center(k, log L) for 1 ≤ k ≤ L ≤ 2k; radius(t, k) > 0 for k > 0; precision(t, k) ≥ 32 for t ≥ 32 and k > 0.
  - (d) The laws of an allocation: n_j < k; n_j > 0 gives k > 0 and s_j > 0; s_j ≤ e^(−precision(t, k)) gives n_j = 0 (t ≥ 32); centres pass to children; the window bound abs(log q − (z + a + log s_j)) ≤ radius(t, n_j).
  - Status: (a) definitions; (b)–(d) T1. Library: `Shares.lean`, namespace `Token` (`Allocation`, `allocate`, `precision`, `radius`, `Center`, `Center.root`, `radius_pos`, `precision_big`, `Allocation.lt`, `positive`, `share_pos`, `zero`, `center`, `window`).
- **T5 (§5) Nets of centres and the sharing theorem.**
  - (a) For t ≥ 32 and k ≥ 1, a finite set of centres of k with at most e^(20(t + log k)) members, within 0.001·radius(t, k) of every centre of k.
  - (b) Definition: Through(P, n, U).
  - (c) **Theorem (sharing).** For any game, t ≥ 32 and P passing to smaller scopes: if every k ≥ 1, centre a of k and scope U with Through(P, k, U) give Get(precision(t, k), "V ⊆ U implies P(V, k, b) for every b with abs(a − b) ≤ 0.001·radius(t, k)"), then Get(t, Through(P, n)) for every n ≥ 1.
  - Status: (a), (c) T1; (b) a definition. Library: `Sharing.lean`, namespace `Token` (`centers`, `Through`, `share`).
- **T6 (§6) The width potential and the payment theorem.**
  - (a) Definitions: shape, reserve(C) = max(e^(10⁶), 10⁴⁰C), speed, bonus, cost, need, allowance; tokError cited from Part V §8(c) (G2(d)).
  - (b) shape(k) ≥ 0, and the three shapes of an allocation of k > 0 sum to at most shape(k) − √k/1000.
  - (c) reserve(C) ≥ 1000; for 32 ≤ A ≤ t, speed ≥ 0, bonus ≥ 0 and cost ≤ tokError; for 1000 ≤ A ≤ t, allowance + 1 ≤ cost(·, 1).
  - (d) The bounds on need, for C ≥ 1 and reserve(C) ≤ A ≤ t.
  - (e) **Theorem (payment).** For C ≥ 1, reserve(C) ≤ A ≤ t, k ≥ 1 and an allocation n of k, there are α_0, α_1, α_2, β ≥ 0 with cost(n_j) ≤ α_j − β whenever n_j > 0 and Σα − β + 10²⁹C·precision(t, k) ≤ cost(k).
  - (f) Center(1, a) and reserve(C) ≤ A give 1/A ≤ e^a ≤ A.
  - Status: (a) definitions; (b)–(f) T1. Library: `Reserve.lean`, namespace `Token` (`shape`, `shape_nonneg`, `Allocation.gap`, `reserve`, `reserve_big`, `reserve1000`, `speed`, `bonus`, `cost`, `speed_nonneg`, `bonus_nonneg`, `cost_le`, `one`, `needed`, `fat`, `large_k`, `covered`, `pay`, `Center.leaf`); `Tokens.lean` (`Token.allowance`).

### Layer 3: the token lemma and finite vocabularies

- **T7 (§7) Slots and the token predicate.** The slots of A are the reals u with 1/A ≤ u ≤ A.
  - (a) Definition: Sound(t, w, v, x, k, a, y), with the clauses cross, base and track (windows of radius radius(t, k) in log frequency).
  - (b) Leaves (count 1, a slot near the centre) and zero (count 0, the constant v).
  - (c) Joining: allocations at every share, sound children and Correct at precision(t, k) give Sound at count k near the centre.
  - (d) Children of widths cost(n(s)_j) give Allows at precision(t, k) and cost(k).
  - Status: (a) a definition; (b)–(d) T1. Library: `Tokens.lean` (`Token.Slot`, `Sound`, `Sound.leaf`, `Sound.zero`, `Sound.join`, `allow`).
- **T8 (§8) The token lemma.**
  - (a) **Theorem (signed form).** Let K have characteristic 0, G be live, Fuel(focus σ, C), reserve(C) ≤ A ≤ t, two flags, v a sign, and slot inputs x_i(u) with x_i(u) − v of width cost(A, t, thin_i, 1) in focus(σ). For n ≥ 1 and Center(n, b): Get(t, some y_false, y_true with y_i − v of width cost(A, t, thin_i, n) in focus(σ) have Sound(t, w, v, x, n, b, y) at every watch).
  - (b) **Theorem (token lemma).** The same with v a bit, slot inputs within allowance(A, t, thin_i) of v, 1 ≤ m ≤ L ≤ 2m, and outputs within tokError(m, A, t, thin_i) of v with Sound at count m and centre log L.
  - Status T1. Library: `Tokens.lean` (`Game.grow_sign`, `Token.signed`, `back`, `sign`, `forward_back`, `signed_like`, `back_like`, `scale`, `cost_forward`, `cost_back`, `Game.grow`).
- **T9 (§9) Products of games and finite vocabularies.**
  - (a) Definitions: push of a watch along a map; the product of a family of games on the disjoint union of their types. It is a game, and it is live if every factor is (T1).
  - (b) Definition: requests for an address; a request gives the widths allowance(A, t_A, i or thin_A).
  - (c) Definition: Vocabulary(A, m, L, address, F) for a finite F ⊆ K.
  - (d) **Theorem (vocabulary).** Let K have characteristic 0, Fuel(focus σ_A, C), reserve(C) ≤ A ≤ t_A and 1 ≤ m ≤ L ≤ 2m. Some finite F ⊆ K has Vocabulary(A, m, L, address, F).
  - (e) **Theorem (response table).** Let K have characteristic 0, Fuel(focus σ, C) for every σ ∈ Arch K, reserve(C) ≤ A and 1 ≤ m ≤ L ≤ 2m. Some response table R has Vocabulary(A, m, L, address, R(address)) for every address with t_A ≥ A.
  - Status: (a) definitions with T1 claims; (b), (c) definitions; (d), (e) T1. Library: `Vocabulary.lean` (`Watch.push`, `Game.product`, its `Live` instance, `Token.Request`, `Request.width`, `Vocabulary`, `vocabulary`, `responses`).

### Layer 4: the lane of the perturbation gate

Fix a design d over K (Part I 2.10) and a layout l of d with L lanes (Part V §8(c)).

- **T10 (§10) Supplies, upshots and the pieces of a lane.** Definitions over any field: Supply, Upshot (track, specialize, decode), Front, inputs of d on a type, Boost (track, specialize, bit), frontWidth(B, g) = L·z_l + B·L·(g + log L), sized token outputs, targetWidth(special).
  - Status: definitions. Library: `Perturb.lean` (`Lane.Supply`, `Upshot`, `Front`, `Input`, `Input.message`, `Input.sensor`, `Input.bit`, `Boost`, `frontWidth`, `Sized`, `targetWidth`).
- **T11 (§11) The lane transaction.** Let K be a number field, G live, an input of d on the game's type, Scale(m, L, a) (Part I 2.9), and l valid for (ϖ, soft, m, a, b, g, A, B, C, R) (Part V §8(c)).
  - (a) Front: from a prefix fuel f at ϖ (Part VII §11(b)) and g ≥ 32, Get(g + 1, some p with values bounded by e^(frontWidth(B_f, g)) has Front at every watch).
  - (b) Boost: from A ≥ 1 and a vocabulary at the token's address, Get(t_j, some sized y has Boost at every watch).
  - (c) Assembly: the output clause of validity gives O_K-valued z with Cube(targetWidth) and the Upshot at every watch where the front and the boosts hold.
  - (d) **Theorem (lane of the perturbation gate).** With f a prefix fuel at ϖ, B = B_f, 32 ≤ A ≤ g and a vocabulary at every address with t_A ≥ A: Win(0.9·n_K·L·e^(−g), some z_false, z_true : Ω → O_K with Cube(targetWidth(special)) of every value have the Upshot at every watch).
  - Status: (a)–(c) T1; (d) T1, proved in the collection's Lean development. Library: `Perturb.lean` (`Lane.front`, `boost`, `assemble`, `combine`, `perturb`).

**Headlines for `Suggested.lean`.** In order of priority (R3):
1. §6(e), the payment theorem, with §6(b); plain real arithmetic on explicit definitions.
2. §4(b) and §4(d), allocations exist and their window bound; plain real arithmetic.
3. §5(a), nets of centres.
4. §5(c), the sharing theorem, over a locally restated game with Win and Get (Part V §4(a), (c)).
5. §9(a), the product of live games is live, and §9(d), the vocabulary theorem.
6. §8(b), the token lemma.
7. §11(d), the lane transaction (README only if its definitions cannot be restated at reasonable size).

## Suppliers

This part comes after all of these in the merge order.

- **PressureLawsAndTaggedPackets** (Part I; roadmap pull request #7656, head 4300cfd; merge order position 61). Conventions, 2.9, 2.10.
- **PressureLawsAndTaggedPacketsPartV** (target #40909, triaged; no design yet; not in the merge order). §§3, 4(a)–(c), 8(b)–(c).
- **PressureLawsAndTaggedPacketsPartVI** (target #40971, triaged; no design yet; not in the merge order). §§3(d), 6, 6(a)–(b), 11, 11(a), 12, 12(c), 13, 13(b).
- **PressureLawsAndTaggedPacketsPartVII** (target #40973, claimed; not in the merge order). §§5(b), 8(a), 10, 11(b)–(d).
- **PressureLawsAndTaggedPacketsPartVIII** (target #40984, claimed; not in the merge order). Notation, §§1(a), 1(b), 1(d), 1(f), 3(a), 5(a), 5(c), 6(a), 7(a), 8(a)–(c).
- Through these, this part also waits for their own suppliers: Parts III and IV (designs #42514 and #42520) and ArithmeticTensorProductFormulaPartX (design #42130; the tripods datum), through Part V.
- **Mathlib**: the names listed under Scope.
- **Compared only, not suppliers:** PressureLawsAndTaggedPacketsPartXII (#40999), in §11's comparison (G9).

## Consumers

**This family.** All citations are by filed number.
- **PressureLawsAndTaggedPacketsPartX** (#40992). It uses:
  - §§6(a), 6(c) (the reserve A = max(e^(10⁶), 10⁴⁰C₀) ≥ 32) and §9(e) (the response table) in the proof of the gate step (its §11);
  - §9(c) (vocabularies), §10(e) (the target width) and §11(d) (the lane transaction) in the perturbation gate on desks (its §8(b));
  - §10(a)–(b) (supplies and the lane upshot) in its chords at stations (its §5(f)–(h)).
- **PressureLawsAndTaggedPacketsPartVII** (#40973) and **PressureLawsAndTaggedPacketsPartVIII** (#40984) name this part only as the consumer of their sections; they cite no section of it as a supplier.
- Parts XI and XII name this part only in their list of the twelve subjects.

**The library's own consumers.** In `Sharp/Test`: `Transmission` (the reserve and the response table), `Perturbation` (the lane transaction), `Homing` (the clauses of the upshot).

**Other families.** None found: no open target or design outside this family uses tokens, vocabularies, corrections against a folio or the lane of a gate.

## Sources

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, OpenAI Math Release preprint, December 19, 2026 edition.
  - Where: repository openai/math at commit 25d68c0, file `paper.pdf`.
  - Licence: Apache-2.0; licence class author-page; certified in this package's `sources.toml`, under the same key as Parts I–VI.
  - Machine-written and not refereed. Printed pages equal page positions.
  - Locators: as in G8.
- **OAI26lib.** The formal library in the same repository at 25d68c0, `lean/OAI/NumberTheory/RankCircuits`.
  - Licence: Apache-2.0; author-page; certified, keyed by `Sharp/Gate/Tokens.lean`.
  - Read through the sources service at the same commit:
    - `Sharp/Gate/`: `Correction` (read from its repository page; the raw file was refused as "not a document"), `Shares`, `Sharing`, `Reserve`, `Tokens`, `Vocabulary`, `Perturb`;
    - for the statements taken: `Sharp/Gate/`: `Patch`, `Crown`, `Prefix`, `Lane`, `Game`, `Width`; `Sharp/Layout.lean`, `Sharp/Zoom.lean`;
    - for the consumers: `Sharp/Test/`: `Transmission`, `Perturbation`, `Homing`; and `Sharp/Payload/Complete.lean`.
- **Nothing else is needed.** No book or paper is cited. The general facts are Mathlib's or the cited sections'. No references request was filed.

## Risks

- **R1. Sequencing.** All four roadmap suppliers after Part I (Parts V–VIII) are targets without designs, and none is in the merge order: Parts V and VI are triaged, Parts VII and VIII are claimed. Part V itself waits for Parts III and IV and for ArithmeticTensorProductFormulaPartX. The section gate refuses citations of roadmaps that are neither on main nor in the merge order, so the design waits until Parts V–VIII are designed and ordered.
- **R2. Coordination with sibling triages.**
  - Parts VII and VIII are not yet triaged. This part cites them at their filed ids (G2(f)). If their triages renumber, re-point the Needs lines; their filings name this part as consumer at exactly those sections.
  - Part VIII's resolution is a real ρ (its §3(a)); this part follows (G5). If Part VIII's design bundles the resolution as a structure with a field, the README cites that field.
  - Part VII's (R1)–(R5) should become citations of Part VI (Part VI's brief, R2); G2(b) already points Bound at Part VI §11(a).
  - Part X's triage should keep this part's filed ids, which its filing cites.
  This brief records the decisions; it cannot edit those filings.
- **R3. Size of the acceptance test.** A roadmap's `Suggested.lean` imports no other roadmap's file, so it must restate locally whatever its headlines need. Layer 2 needs nothing but reals and ℕ³ (and, for §4, the interior vectors of Part VIII §1(a), one line). §5(c) and §9 need games with Win and Get (Part V §4); §8 needs stages, ports, hues, tracks, widths, fuel, triforms and folios; §11 needs designs and layouts. If not everything elaborates, follow the priority list under Final targets. Further constraints: no `.choose` or `.some` in a definition, no `letI` in a signature, no `set_option`, no sorry'd data.
- **R4. Universes in §9.** Vocabulary quantifies over every live game over K, and the proof of §9(d) forms one product indexed by the finite subsets of K. The library keeps every game's types in `Type` (K : Type), so the product is again a game of the same kind. A design that makes games universe-polymorphic must quantify over games in one universe that contains the product (for example the universe of K), or the route breaks.
- **R5. Unrefereed sources.** Everything rests on a machine-written, unrefereed manuscript and library. Nothing was built. I checked every route of the filing by hand and found no error; the corrections are about pointers (G2) and notation (G5).
- **R6. Notation clashes** (G5). The letters p, t, a, s, j and h each carry two or more meanings in the filing. A README that keeps them would mislead reviewers and the section gate's readers.
