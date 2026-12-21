Verdict: part-ii
Name: ArithmeticTensorProductFormulaPartVIII
Base: ArithmeticTensorProductFormula
Owner: none

# Arithmetic tensor product formula, Part VIII: permutation calls, colour pairing and radix reduction, catalyst boxes, the advance and the speed theorem

Filed as board issue #40870. It is the eighth entry of a family of ten, which restates the formal library OAI26lib behind the tensor chapter of the machine-written manuscripts of the collection (Sources). Parts IV–IX restate the library's induction on the dimension, whose conclusion is (F_k) for every k: some dual-test price over ℚ on ℝ^k has the Euclidean distance as wire pseudometric. This part proves one of the four classes of that induction, the speed class, together with the general tools the proof needs. The whole filed text is in `packages/ArithmeticTensorProductFormulaPartVIII/filed.md`; the design reads it whole.

| Part | Roadmap | State on the board (2026-12-21) |
| --- | --- | --- |
| I | ArithmeticTensorProductFormula | design accepted; merge order 520 |
| II | ArithmeticTensorProductFormulaPartII | design accepted; merge order 524 |
| III | ArithmeticTensorProductFormulaPartIII | design submitted (board pull request #41682) |
| IV | ArithmeticTensorProductFormulaPartIV | triaged `part-ii` (triage submitted on its board branch); no design |
| V | ArithmeticTensorProductFormulaPartV | triaged `part-ii` (`packages/ArithmeticTensorProductFormulaPartV/target.md`); no design |
| VI, VII | ArithmeticTensorProductFormulaPartVI, PartVII | targets #40867, #40869, claimed, no triage file |
| VIII | this roadmap | target #40870 |
| IX, X | ArithmeticTensorProductFormulaPartIX, PartX | targets #40875, #40876, available |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed, and starts where Parts I–V stop.
- Part I's accepted design gives Parts III–X "the press and the speed theorem" (Scope and ownership). Its "Downstream consumers" names this part as a user of 3.1 (views).
- Part IV's filing states the speed class (its §8(S)) with "Route: Part VIII §14(c)". Part IX's filing cites "Part VIII §14" as the route of (S) in its §2.
- This target plans nothing that Parts I–V plan. It uses their objects and does not restate them: Part I's views, Part III's flats, Part IV's scales, errors, circuits, calls, sorting, paid certificates, workers, fast functions, Speed and stamps, and Part V's frames and the orientation class.
- Base is Part I, as for every later part of the family (the board's convention, used for Parts II–V).

**No merge.** Compared by object with every open target and design on the board.
- *Parts IV and V (triaged).* Suppliers. One boundary: Part IV states the speed class, and this part proves it (C4). Part V owns frames, η-validity and the orientation class. This part uses them only through §§9–10.
- *Part VI (#40867).* Its "fabrics" are frames of positions and ports on B × X with widths, and its "mixers" are additive bijections of 𝔽₂-spaces. These are other objects under the same names as §5's fabric and §7(c)'s mixer (C5). It has no permutation call, no colour pairing and no radix reduction.
- *Part VII (#40869).* Its processors have finish maps (Part IV §9) and query trees. They are not the queries and finishes of §1 (C5). Like Part VI, it does not cite this part.
- *Part IX (#40875).* Consumer: it cites §14(c), with the instances of the pairing and radix classes, as the route of (S).
- *ControlledPermutationNetworks (#41520, target).* It treats rearrangeable networks of switches (the Beneš network: every permutation of 2^n points is a product of 2n − 1 fixed switch layers) and permutation gates on bit strings. It puts routing algorithms outside its scope. It has no circuit that computes a permutation from two colourings, no permutation call and no guess-and-check sum. A neighbour for a comparison with §6 (Consumers), not a merge.
- *NoPatchRuleByDiagonalizationPartIV, PartV (designs).* A bit language and the bitonic network on the cube, from another development of the collection. They have no permutation calls (Part IV's triage made the same check).
- *ActivationOfProjectedProducts, SimultaneousFeasibilityOfPrices, PressureLawsAndTaggedPackets and their parts.* Their "banks", "calls", "certificates" and "packets" are named statements of other developments: studios, wallets and desks. They have no permutation calls, scales or boxes.
- No other open target or design names guess-and-check sums over permutation calls, colour pairing, radix reduction of calls, unique-neighbour peeling or catalyst boxes.

**Not planned elsewhere.** Searched by object (report).
- `roadmaps grep` on main and at every open roadmap head finds none of these: "permutation call", "guess-and-check", "columnsort", "catalyst", "return rail", "taggable", "fast function", "Beneš". "unique neighbour" occurs only in graph-theory remarks, in matchings and in the out-of-scope line of ExpanderWalksAndCodes (#3017). That roadmap, like ExpanderCodes (main, its Scope) and ExpanderConstructions (main, its Scope), leaves lossless expanders and unique-neighbour arguments out. No roadmap states a sub-Gaussian bound for sampling without replacement.
- Partial owners, which this part cites and does not plan again:
  - ExpanderGraphsPartII (EG2, main): random bipartite expanders with equal sides (3.1) and bipartite vertex expansion (Layer 2);
  - ChernoffBoundsForBoundedSums (CB, main): Hoeffding's comparison (5.1) and the Poisson bounds without replacement (5.2);
  - BooleanCircuitsAndBitArithmetic (BCBA, merge order 544): circuits, derivations and composition (Layers 1–2), the layers whose consumer list already names this part;
  - Part IV §4: stable sorting.
- Pinned Tau Ceti has `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`: under a uniform permutation, the values of a population read along an embedding are a sample without replacement. That is the filed addition's clause (2) (G4).
- Pinned Mathlib has Hoeffding's lemma, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, with `Equiv.Perm`, `Tuple.sort`, `uniformOn` and `Nat.clog`.
- Tau Ceti's expanders (Combinatorics/Expanders/RotationMap) are spectral and have no unique-neighbour statement. Neither library has permutation calls, guess-and-check sums or anything of Layers 3–4.

## Numbering used in this brief

- **This target.** §§1–14 and their clauses are the filed numbering. Part IV and Part IX cite §14(c) and §14.
  - The design renumbers into Layer.section ids and keeps every filed clause label, with a table from filed ids to its own.
  - The filed four layers are named by their mathematics: calls and guess-and-check; pairing and radix reduction; catalyst boxes; the advance and speed. They fit the board's form, with §k as section L.n of its layer. Then "§14(c)" is 4.4(c).
  - The design orders sections by dependency. The compaction clauses §4(b)–(d) use the pairing class, which is proved only in §6(d). So they either follow §6 or are stated "given §4(a)" and closed after §6. The definition §4(a) stays first.
- **Part I** (accepted design): "§3(a)" (views) is 3.1(a).
- **Part III** (submitted design at board pull request #41682): "§2" (flats, (F_d)) is 2.1.
- **Part IV** (filed numbers; its triage plans k.n ids inside Layer k and has no design yet). Cited for: §1 (scales, Large_k, its conjunction (i)); §2(a)(v)–(vii) and §2(b)(i) (closeness and balance certificates); §3(a)–(c) (encodings, Gates, Checks, calls, validity, the idle call, Tagged, cost rules); §4(ii) (stable sorting); §5 (Paid and its eight rules); the Notation, §6(a)–(b) and §7(a)–(c) (tips and poles, settings, sockets, inputs, workers, Taggable, partitions, fast functions, the socket view, the return rail, Speed); §8(S); §10(e)–(f) (soundness of forms, Offers, the stamp class). The design maps them to Part IV's ids when Part IV's design exists (Risk 3).
- **Part V** (filed numbers; ids of its triage brief):

| Filed citation | Part V triage |
| --- | --- |
| §1(b) the class 𝒞_ℚ | §1(b), definition (G2 of Part V: 𝒞_K for every field) |
| §1(vi) members of 𝒞_K on any set | F7 |
| §2(e) a cube forces a flat | F1 |
| §7(b) frames, η-validity | §7 definitions under F6 |
| §7(iii) the orientation class for 𝒞_ℚ | F6(iii), its 𝒞_ℚ form |

- **BCBA** (accepted design): the filing's "G2 §§1–2" is BCBA 1.3 (composition), 1.4 (juxtaposition), 1.5 (derivations, the bridge to Gates) and 2.1 (truth tables), as in Part IV's triage table. The design writes "BCBA", not "G2" (C8).
- **EG2 (main):** 3.1 and Layer 2 exist as filed. **CB (main):** 5.1 and 5.2 exist as filed. **ArithmeticTensorPricesPartII (AP2, #6991; merge order 519):** §8.4, dual-test prices with p ≥ 0 and the wire pseudometric d_p, and §8.4(d), the plane. Part V's triage checked these ids at that head.

## Generality decisions (binding on the design)

**G1. Classes that the family proves are discharged.** The library states the box theorem, the advance and the speed theorem under four class hypotheses (`PairAPI`, `RadixAPI`, `Stamp.API`, `Euc.FrameAPI`). Each of these is a theorem of the family:
- the pairing class, here §6(d);
- the radix class, here §7(e);
- the stamp class, Part IV §10 (T2 there);
- the orientation class, Part V F6(iii) in its 𝒞_ℚ form.

So the README states §§10(b), 12, 13(c) and 14(a)–(d) without these hypotheses, citing the four theorems. It states §4(b)–(d) as theorems once §6(d) is proved. The library's class forms are recorded in one remark with their locators: `PairAPI` and `RadixAPI` in Speed/RadixSpec.lean, `BoxAPI` in Speed/BoxSpec.lean, `SpeedAPI` in Goal.lean.

**G2. Every dimension k ≥ 1.** The library's lemmas behind the box theorem take k ≥ 1 (Speed/Box/Market.lean `has_base`, `data_large`). The speed theorem at a scale (§14(a)) holds at every scale. So these are final targets:
- §10(b) for every k ≥ 1: if not (F_(k+1)), then Boxed holds at all large scales of dimension k;
- the speed theorem for every k ≥ 1: if not (F_(k+1)), then Speed holds at all large scales of dimension k.

The box class (§8(c)) and the speed class (Part IV §8(S)) are their cases k ≥ 2, as the library states them (`BoxAPI`, `SpeedAPI`), and stay final targets as filed. At k = 1 the hypothesis fails by the plane, AP2 §8.4(d). The README says so in a remark and does not cite Part IX for it.

**G3. The general content is stated first and on its own.** Layers 1, 2 and 4 hold without any hypothesis on flats. Their general statements are final targets in their own right, not lemmas of the speed class:
- colour pairing by circuits (§6(d));
- exact radix reduction of permutation calls (§7(d)–(e));
- unbalanced fans and unique-neighbour peeling (§5);
- rich lists (§6(a));
- permutations with small discrepancy and the mixing permutation (§7(b)–(c));
- hiding and two-phase balance (§§2–3);
- the advance (§12), the start, the close and the iteration (§13), and speed at a scale (§14(a)–(b)).

Layer 3 (§§9, 10(a)–(b)) and §14(c)–(d) have hypotheses equivalent to not (F_(k+1)) (§10(c)). Part IX refutes these hypotheses, so these statements are steps of its argument by contradiction. The README says this once, as the filing does, and asserts not (F_(k+1)) nowhere. Its Checks show non-vacuity only through Layers 1, 2 and §13(a)–(b) (Risk 2).

**G4. Permutation discrepancy for every real t, with the sharper constant.** The filed addition to CB Layer 5 has three clauses, and clause (2) is already in pinned Tau Ceti (`TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, with `prefixLaw_permutedPopulation_of_le`). The addition therefore states only:
- (1) the sub-Gaussian bound without replacement: E exp(t·(Σ_(i∈ι) y_i − |ι|·μ)) ≤ exp(t²·|ι|·(b − a)²/8) for every real t (CB 5.1 with Mathlib's `hasSubgaussianMGF_of_mem_Icc`);
- (3) its permutation form with a union bound, citing Tau Ceti for the passage from a uniform permutation to a sample.

§7(b) is then the case of (3) with indicator functions, and it holds for every real t with t²·|I|/8. The filed form (0 < t ≤ 1, t²·|I|/2) stays a final target as its corollary. The route through CB 5.2, as filed, is kept in a remark (the library's `potential` argues by a minimising permutation and averaged transpositions).

**G5. The two additions to EG2 at full generality, as filed.**
- *Unbalanced random bipartite expanders* (after EG2 3.1): integers n, m, K ≥ 1 and r ≥ 2 with K ≤ n, and a real A with 1 ≤ A < r − 1, such that e^(1+A)·A^(r−A)·n·K^(r−A−1) ≤ m^(r−A)/3. Then, with probability at least 1/2, every set of at most K left vertices has at least A times as many distinct neighbours.
  - The sample space is EG2's: tuples M : [r] → [n] → [m], uniform, the right side enlarged to [m]. Probability is the proportion of tuples, not of distinct graphs. EG2's `allGraphs` counts distinct graphs, and the addition says which reading it uses.
  - EG2 Layer 2's bipartite definition (`isBipartite_n_r_vleft` in its Suggested.lean) forces equal sides. The addition defines left-regular bipartite multigraphs with n left and m right vertices, and vertex expansion for them, as the unbalanced form of that definition.
  - EG2 3.1 (m = n, K = n/(e³r⁴), A = r − 2, probability 2/3) is not a case of the addition: its count is sharper. Both stay. The existence corollary (some tuple works) is what §5(a) uses.
- *Unique neighbours and peeling* (EG2, Layer 2): for every r, every real A > 0 and every K, under expansion A up to size K, |N(S)| + |N(S′)| ≤ r·|S|. When A ≥ 2r/3, peeling empties S in at most ⌊log₂|S|⌋ + 1 rounds, and the chosen edges form a matching that saturates S. §5(b) is the case r = 16, A = 13.

## Corrections the design must make

**C1. Citations.** Use the tables above. Part I "§3(a)" is 3.1(a), Part III "§2" is 2.1, and "G2 §§1–2" is BCBA 1.3–1.5 and 2.1. Parts IV and V are cited by their filed numbers until their designs exist, and then by their ids (Risk 3). A filed number of a roadmap that has renumbered fails the section check.

**C2. Manuscript citations by printed number and page.** The filing cites ATG by line of build/main.tex. The README never does, and cites printed numbers and pages (running heads checked; printed pages equal PDF positions in both manuscripts):

| Cited for | Manuscript locator |
| --- | --- |
| §14: acceleration | ATG Section 9 (p. 34) and Theorem 9.1 (p. 35) |
| §4: sparse compaction | ATG Lemma 10.2 (p. 50); EU Lemma 10.2 (p. 47) |
| §7: lifting a short sorter | ATG Lemma 10.3 (p. 50); EU Lemma 14.2 (p. 71) |
| §7: a sort certified by one call with unique witnesses; stable radix passes | ATG, proof of Lemma 13.1, p. 64 (the paragraph on sorting with a single call, and the paragraph "Keeping the order through a radix pass") |
| §10: probes forcing distance changes; one layer of tagged routing | ATG Theorem 12.1 (p. 55), Lemma 13.1 (p. 57) |
| §12: descent to a smaller stage | ATG Lemma 14.1 (p. 65), with its paragraphs "Distributing the calls" (p. 65) and "Using the original rails" (p. 66) |

What the manuscripts cite from the literature (Leighton's columnsort, through ATG's reference to EU Lemma 14.2) is not cited, as filed.

**C3. Library locators by module path and declaration name.** The README writes no line numbers of OAI26lib, following the convention of Part I's accepted design. Example: Speed/Assemble.lean `speed`, `large`, `speedAPI`, not "Sp/Assemble.lean:26". The filing's abbreviations Fl, Sp, As, Bx and Rx may be kept once they are defined as module paths under lean/OAI/NumberTheory/HeckeWeil/Flats.

**C4. One owner for the speed class.** Part IV's filing states the speed class (§8(S)), and this roadmap proves it (§14(c)).
- Part IV is earlier in the merge order. It may name the route, but must not cite this roadmap on a *Needs:* line, as Part V's triage arranged for soundness and the barrier (its C4).
- This README cites Part IV for definitions, for stable sorting (§4(ii)) and for the stamp class (§10, proved there).
- Part IX cites §14(c), or the G2 form for k ≥ 1.

**C5. Names that collide inside the family.** The filing reuses words that other parts already define for other objects. Headings and statements use distinct names, chosen by their mathematics. The library names stay as locators.

| Filed word here | Already used for | Suggested direction |
| --- | --- | --- |
| layout (§8: M′ and a factor) | Part I 2.2: layouts of finite sets (Part IV §5(ii) and Part V use them) | e.g. "catalyst placement" |
| score (§3(b)) | Part I 3.2: scores for a view | e.g. "tally" |
| box (§8) | Part I 3.2: boxes of constant total score | always "catalyst box" |
| toll (§5, §8) | Part I 3.3: tolls of scored prices | e.g. "selection cost", "tick rate" |
| fabric (§5) | Part VI §2: frames with widths | e.g. "switchboard" |
| mixer (§7(c)) | Part VI §10: linear mixers | e.g. "mixing permutation" |
| finish (§1) | Part IV §9: the finish map of a processor | e.g. "signed query list" |
| stage (§11) | Part VII: the stage of a stock | e.g. "advance stage" |

**C6. Statuses relative to suppliers.** The filed statuses are kept, written "T1 given …" or "T2 given …" with the sections named:
- §5(a), (b): T1 given the additions A1, A2.
- §7(b): T1 given A3, or CB 5.2 as filed (G4).
- §10(b): T2, given Part IV §10 (T2 there; its status rests on the law class, Part IV's triage C7) and Part V F6(iii).
- §14(c), (d): T1 given §10 and §§12–13, with their statuses.
- §12 and §13(c): T2.

The library's instances `pairAPI` and `radixAPI` are closed terms with no class argument (checked). `boxAPI` takes the pairing, stamp and frame classes. `speedAPI` takes the box class, with the pairing and radix classes as section variables. The README locates each, and records that nothing was built and that the absence of `sorry` and of extra axioms beneath them was not checked.

**C7. Constructions, not algorithms.**
- Statements are existence statements: functions with a Gates bound, permutations, matchings, families of calls.
- Routes define their objects mathematically: recursions on sets, fixed enumerations, minimisers. They are never pseudocode, running times or counts of word operations.
- Examples: the peeling of §5(c) is the sequence a_(j+1) = next(a_j) with its least private edges; the greedy scan of §6(b) is the matching defined along the fixed list; one step of §7(d) is the pair of sorted tables with its checks.
- ATG and EU Lemma 10.2 count the word operations of a matching procedure. That count is compared only, as filed, and the README states no running time.

**C8. Abbreviations.** Use the family's abbreviations: BCBA for BooleanCircuitsAndBitArithmetic (not "G2"), EG2, CB and AP2.

**C9. Floors.** Natural-number quotients are floors, as in Part IV's Notation (E/r^80, E/r^100, ⌊volume/hop⌋, ⌊w/P^100⌋). The library computes them so: for example, Speed/Assemble/Advance.lean `savingGap` is the natural-number quotient E / r^80. Part V's triage made the same point (its C8).

## Scope

This roadmap owns:
- **Permutation calls with guess-and-check (Layer 1, §§1–3).** Queries and finishes with their weights and visits, combination and resizing, with gate counts (§1). Views that hide summed variables, with products, pull-backs and equality tests (§2). Two-phase balance (Side, Twin) at a scale, with its rules and its cut; scores, their aggregation and contracts (§3).
- **Colour pairing and radix reduction (Layer 2, §§4–7).**
  - The pairing class, compaction and squeezing (§4).
  - Unbalanced fans and unique-neighbour peeling, with the packing switchboard (§5).
  - Rich lists, the greedy matching, exact matchings by induction, and the instance of the pairing class (§6).
  - Permutations with small discrepancy, the mixing permutation, the reduction of a call of arity t^k·b to (2k + 1)·t^k calls of arity b with a unique witness, and the instance of the radix class (§7).
- **Catalyst boxes (Layer 3, §§8–10).** Foci, catalyst placements, box tallies and boxes, and Boxed(c) (§8). The market of a frame and its two quotes (§9). The box theorem, in its frame form and from not (F_(k+1)), and the exclusion of valid frames by a flat (§10).
- **The advance and the speed theorem (Layer 4, §§11–14).** Levels, representations, stages, savings and the advance (§11). The advance lemma (§12). Start, close and iteration (§13). Speed at a scale, the size condition, the speed class (k ≥ 2, and k ≥ 1 by G2), and its frame form (§14).
- **Three general additions in the design-stage form for roadmaps on main:**
  - A1, unbalanced random bipartite expanders (EG2, after 3.1);
  - A2, unique neighbours and peeling (EG2, Layer 2);
  - A3, the sub-Gaussian bound without replacement and its permutation form with a union bound (CB, Layer 5 after 5.2).

Not owned here:
- Part I's views (3.1).
- Part III's flats and (F_d) (2.1).
- Part IV's scales and largeness, closeness and balance certificates, encodings and Gates, sign sums, calls and Tagged, the cost rules, stable sorting, Paid with its eight rules, the objects at a scale, fast functions, Speed, the statement of the four classes, and the stamp class.
- Part V's classes, 𝒞_ℚ, frames, η-validity and the orientation class.
- AP2's dual-test prices and the plane.
- BCBA's circuits.
- EG2's balanced random expanders and its bipartite expansion; CB's comparison theorem and Poisson bounds; Tau Ceti's permuted populations.
- The induction itself and the refutation of not (F_(k+1)) (Part IX §2).
- The feedback class (Parts VI–VII), the diagonal class (Part IX §1) and the barrier class (Part V §10).

## Final targets

Notation as filed. c is a scale of dimension k (Part IV §1). Large_k is Part IV §1(b). Near_z is Part IV's ≈_z. Gates, Call(n, w), eval and Checks are Part IV §3. D_M = 2^(10000M − 1) and Φ(D) = 2^(10^15·D). Library locators are module paths under lean/OAI/NumberTheory/HeckeWeil/Flats of OAI26lib at commit 25d68c0, with declaration names. Every filed file:line locator named below was checked at that commit (report).

**F1 (§6(d), with §4(a)) Colour pairing by circuits.** For every finite set I and every encoded colour set C with finitely many pins, there is a map π assigning to colourings a, b : I → C a permutation π(a, b) of I with these properties:
- b∘π(a, b) = a whenever a and b have the same colour populations;
- for every encoded payload set α with finitely many pins, (a, b, x) ↦ x∘π(a, b) and (a, b, x) ↦ x∘π(a, b)⁻¹ have circuits of 2^(10^6)·(1 + |C|)^8·(1 + |I|)·(1 + width C + width α + ⌈log₂|I|⌉) gates.

With §6(b)–(c), the switchboards that give, for equal-size subsets a, b of I, a matching of a onto b selected by a circuit of 2^1000·|I|·(1 + ⌈log₂|I|⌉) gates.
- Locators: Speed/RadixSpec.lean `pairCost`, `PairAPI`; Speed/Radix/Pair.lean `pair`, `balanced`, `glue`, `transport`, instance `pairAPI`; Speed/Radix/Greedy.lean `Almost`, `greedy`.
- Status: (b)–(d) T2, as filed.

**F2 (§4(c)–(d)) Compaction and squeezing.** For p ⊆ I, a bijection compact_p : I → [|I|] sends p onto the first |p| positions. Packing and unpacking along it have circuits of 2^1000100·(1 + |I|)·(1 + width α + ⌈log₂|I|⌉) gates. squeeze_k keeps the weight of every finish whose nonzero weight forces at most k enabled slots.
- Locators: Speed/Compact.lean `pop`, `compact`, `compact_lt`, `pack`, `unpack`, `pack_gates`, `unpack_gates`; Speed/Assemble/Finish.lean `squeeze`, `weight_squeeze`, `squeeze_gates`.
- Status: identities T1 given F1, gate counts T2.

**F3 (§7(d)–(e)) Exact radix reduction of permutation calls.**
- (d) Let t ≥ 256 be a power of two, b = t^128, k ≥ 0, n = t^k·b and ⌈log₂ n⌉ ≤ w. There are a guess space U of width at most 2^(2·10^6·(1+k))·n·w, a canonical witness W(x) for every x ∈ Call(n, w), and a map V with a circuit of that many gates. V sends (x, u) to a truth value and (2k + 1)·t^k calls in Call(b, 4w). The value holds and all these calls are valid exactly when u = W(x) and x is valid.
- (e) The radix class, at the library's parameters: for every x, Σ_(u∈U) sign(f(x, u))·Π_i eval(f(x, u)_i) = eval(x), with ⌊2^20·D·n/b⌋ calls of arity b and width 4w, and width and gates at most Φ(D)·n·w.
- Locators: Speed/RadixSpec.lean `radixFee`, `radixSlots`, `RadixAPI`; Speed/Radix/Proof.lean `cost`, `Reduced`, `base`, `step`, `routes`, `realise`, instance `radixAPI`; Speed/Radix/Local.lean `verify`; Speed/Radix/Repair.lean `repair`; Speed/Radix/Step.lean `run_verify` (filed, not read here: the sources service could not read that file, report).
- Status: (d) T2; (e) T1 given (d) for the identity, with the gate count the library's.

**F4 (§5) Unbalanced fans and unique-neighbour peeling.** For finite I put sparse(I) = ⌊|I|/2^256⌋ and children(I) = ⌊|I|/2^100⌋. Let J be a nonempty finite set with |J| = children(I).
- (a) Some map f : I × [16] → J gives every a ⊆ I with |a| ≤ sparse(I) at least 13·|a| distinct images.
- (b) For such f, the vertices of a with no private edge are at most half of a.
- (c) A switchboard from I to J, with selection cost at most 2^100·|I| and a selector circuit of 2^100·|I|·(1 + ⌈log₂|I|⌉) gates, gives each a with |a| ≤ sparse(I) a matching with domain exactly a.
- Locators: Speed/Radix/Expand.lean `sparse`, `children`, `Fan`, `fan_exists`; Speed/Radix/Peel.lean `nextMask`, `matching`, `dom`, `peel`; Speed/Radix/Fabric.lean `Fabric`.
- Status: (a), (b) T1 given A1, A2; (c) T1 for the matching and T2 for the gate counts.

**F5 (§6(a)) Rich lists.** Every finite I has a list of 2^520·|I| pairs in I × I that meets a × b for all a, b ⊆ I larger than sparse(I).
- Locators: Speed/Radix/Expand.lean `richSize`, `Rich`, `rich_exists`.
- Status: T1.

**F6 (§7(b)–(c)) Permutations with small discrepancy; the mixing permutation.**
- (b) Let I be finite and nonempty, x_k, z_k ⊆ I for k ∈ K, and |K| ≤ e^v. Some permutation σ of I has t·(|σ⁻¹(x_k) ∩ z_k| − |x_k|·|z_k|/|I|) ≤ v + t²·|I|/8 for every k and every real t (G4). The filed form, with 0 < t ≤ 1 and t²·|I|/2, is a corollary.
- (c) For t ≥ 256, b = t^128 and finite I, some permutation σ of I × [b] has this property. Let y be row-sorted, with each row a rearrangement of the row of x∘σ, and globally a rearrangement of (i, j) ↦ u(j). Then y differs from u in at most ⌊|I|·b/t^8⌋ positions.
- Locators: Speed/Radix/Potential.lean `gap`, `potential`; Speed/Radix/Mixer.lean `Mixer`, `mixer`.
- Status: (b) T1 given A3; (c) T2.

**F7 (§§1–3) Guess-and-check calculus.**
- §1(a)–(c): weights of finishes, combination and resizing (T1), and §1(d), the gate count of combination (T2).
- §2(a)–(e): views that hide summed variables, with equality tests paid at ‖p − q‖·⌈log₂|Y|⌉ (T1).
- §3(a′)–(d′): the rules of two-phase balance, its cut Near_z(Σ_i f_i, Σ_(i : counters ≤ b) f_i) when z + m ≤ r0^(5·10^8)·(b + 1), and aggregation and contracts (T1; the aggregation gate count T2).
- Locators: Speed/Run.lean `Query`, `called`, `valid`, `Finish`, `weight`, `visits`; Speed/Assemble/Finish.lean `resize`, `combine`, `weight_combine`, `visits_combine_le`, `sum_weight_combine`; Speed/Hide.lean `Hide`, `mono`, `edge`, `via`, `prod`, `pi`, `paidEq`; Speed/Twin.lean `Side`, `Twin`, `L1`, `H1`, `L2`, `H2`, `boost`, `cut`; Speed/Common.lean `Score`, `ticks`; Speed/Assemble/Aggregate.lean; Speed/Assemble/Contract.lean.

**F8 (§12) The advance lemma.** Let c be a scale with Φ(D_M) ≤ r0, π a partition and s a stage with a box for its catalyst placement and focus. Then for every representation r at s.src there are a representation r′ at s.dst and a saving d at (E·s^320, E/r^80) with Near_(src.U)(eval_r(x), eval_r′(x) + d(x)) for every tape x.
- Locators: Speed/Assemble.lean `advance`; Speed/Assemble/Advance.lean `Saving`, `Saving.sum`, `Advance`; Speed/Assemble/Refine.lean `mid`; and the Assemble files named in the filed route (CellProof, Paths, Lengths, GridView, GridProof, Cut, Waste, Deal, Compile).
- Status: T2 (G1 for the classes).

**F9 (§13) Start, close and iteration.**
- (a) Every taggable worker has a representation at the starting level, with eval = Π_ticks w.
- (b) At d = s every representation is a fast form with the same values.
- (c) If the advance holds for every partition and every stage with one catalyst placement, then Speed(c).
- Locators: Speed/Assemble/Start.lean `start`; Speed/Assemble/End.lean `fast`, `exact_eval`; Speed/Assemble/Solve.lean; Speed/Assemble/Iterate.lean `Track`, `nextStage`, `iterate`.
- Status: (a), (b): identities T1, widths and gates T2; (c) T2.

**F10 (§14(a)–(b)) Speed at a scale.**
- (a) If Φ(D_M) ≤ r0 and Boxed(c), then Speed(c). In full: for every partition π and taggable worker w there are a fast form f and d with Near_(r^5·E)(Π_t w(x_t), f(x) + d(x)) and |d(x)| ≤ 2^(E·s^400) for every tape x, and d paid at 2kE − E/r^100 on the socket view for every choice of settings.
- (b) Φ(D_M) ≤ r0 at all large scales of every dimension.
- Locators: Speed/Assemble.lean `speed`, `large`.
- Status: T1 given §§12, 13 and F1, F3 (G1).

**F11 (§10) The box theorem.**
- (a) Frame form: for every k ≥ 1, if for every M some frame of dimension k is margin(M)-valid for 𝒞_ℚ (margin(M) = 1/(4·D_M)), then Boxed holds at all large scales of dimension k.
- (b) For every k ≥ 1 (G2), if not (F_(k+1)), then Boxed holds at all large scales of dimension k. The box class (§8(c), k ≥ 2) is its corollary.
- (c) If (F_(k+1)) holds, no frame of dimension k is η-valid for 𝒞_ℚ with η < 1/2. With Part V F6(iii), the hypotheses of (a) and (b) are therefore equivalent.
- With §9 (the two quotes (i)–(iv) of the market of a margin(M)-valid frame).
- Locators: Speed/Box/Market.lean `margin`, `Base`, `has_base`, `market`, `Data`, `data_large`, `layout`; Speed/Box/Quote.lean `rate₁`, `rate₂`, `quote₁`, `quote₂`, `credit`, `charge_pair`; Speed/Box/Orders.lean; Speed/BoxSpec.lean `Box`, `Boxed`, `BoxAPI`; Speed/Box.lean `boxAPI`.
- Status: (b) T2 given Part IV §10 and Part V F6(iii) (C6); (c) T1, written here (not a library declaration); (a) T1 given (b) and (c); §9 (i)–(iii) T1 and (iv) T1 for the algebra.
- Under G3 these are steps of Part IX's argument by contradiction.

**F12 (§14(c)–(d)) The speed class.** For every k ≥ 1 (G2), if not (F_(k+1)), then Speed holds at all large scales of dimension k. For k ≥ 2 this is the speed class of Part IV §8(S). The frame form (§14(d)) assumes margin(M)-valid frames for every M instead.
- Locators: Speed/Assemble.lean `speedAPI`; Goal.lean `SpeedAPI`.
- Status: T1 given F10, F11 (C6). Under G3 it is a step of Part IX's argument.

**A1 (addition to EG2, after 3.1) Unbalanced random bipartite expanders.** As in G5, with the union-bound route as filed.
- Status: T1.

**A2 (addition to EG2, Layer 2) Unique neighbours and peeling.** As in G5: |N(S)| + |N(S′)| ≤ r·|S|, hence |S′| ≤ ((r − A)/A)·|S|. For A ≥ 2r/3, peeling empties S in ⌊log₂|S|⌋ + 1 rounds with a saturating matching.
- Status: T1.

**A3 (addition to CB, Layer 5 after 5.2) Sampling without replacement, sub-Gaussian and permutation forms.**
- (1) For a population x : κ → [a, b] with mean μ and ι embedding in κ, E exp(t·(Σ_(i∈ι) y_i − |ι|·μ)) ≤ exp(t²·|ι|·(b − a)²/8) for every real t.
- (3) For finitely many pairs (x_k, z_k), with x_k : I → [a, b] of mean μ_k and z_k ⊆ I, and |K| ≤ e^v, some permutation σ of I has t·(Σ_(i∈z_k) x_k(σ(i)) − |z_k|·μ_k) ≤ v + t²·|I|·(b − a)²/8 for every k.
- Clause (2) is cited from Tau Ceti (G4).
- Status: T1.

Supporting statements the final targets need, with the filed statuses:
- §1(d);
- §3(c′) (the aggregation gate count);
- §4(b);
- §6(b)–(c);
- §8 (definitions);
- §9(i)–(iv);
- the statement of §11 (sums of savings, T1);
- the steps of the routes of §§7(d), 10(b), 12 and 13 at the files named.

## Suppliers

All are on main or earlier in the merge order, except Parts III, IV and V, which must be placed before this roadmap. Recommended merge-order position: after ArithmeticTensorProductFormulaPartIV and ArithmeticTensorProductFormulaPartV (hence after BooleanCircuitsAndBitArithmetic, 544, and Part III), and before ArithmeticTensorProductFormulaPartIX.

- **ArithmeticTensorProductFormula** (Part I, accepted design; merge order 520): 3.1(a) (views: products, pull-backs, atoms).
- **ArithmeticTensorProductFormulaPartIII** (design submitted, board pull request #41682): 2.1 (flats, (F_d)).
- **ArithmeticTensorProductFormulaPartIV** (triaged, no design): §1; §2(a)–(b); §3(a)–(c); §4(ii); §5; the Notation, §§6(a)–(b), 7(a)–(c); §8(S) (stated there); §10(e)–(f) and the stamp class (filed numbers; C1, C4).
- **ArithmeticTensorProductFormulaPartV** (triaged, no design): §1(b) (𝒞_ℚ), F7 (§1(vi)), F1 (§2(e)), the frames and η-validity of §7(b), and F6(iii) (§7(iii), the orientation class for 𝒞_ℚ).
- **ArithmeticTensorPricesPartII** (#6991; merge order 519): §8.4 (dual-test prices over ℚ, p ≥ 0, d_p), used in §§9–10; §8.4(d) (the plane) for the remark at k = 1 (G2).
- **BooleanCircuitsAndBitArithmetic** (accepted design, package in review; merge order 544): 1.3, 1.4, 1.5, 2.1. Its "Downstream consumers" already names this roadmap for Layers 1 and 2.
- **ExpanderGraphsPartII** (main): Layer 1 (multidigraphs, neighbourhoods), Layer 2 (bipartite vertex expansion), 3.1 (model and comparison), with the additions A1, A2.
- **ChernoffBoundsForBoundedSums** (main): 5.1, 5.2, with the addition A3.
- **Mathlib:** `Equiv.Perm`, `Finset.card`, `Nat.clog`, `Tuple.sort`, `uniformOn`, `ProbabilityTheory.hasSubgaussianMGF_of_mem_Icc`, `ConvexOn.map_sum_le`, `Real.exp`, `Filter.atTop`, `Filter.Eventually`, `EuclideanSpace`, `SignType`.
- **Tau Ceti:** `TauCeti.Probability.blockLaw_permutedPopulation_of_embedding`, `TauCeti.Probability.prefixLaw_permutedPopulation_of_le`, `sampleWithoutReplacement`.
- **Comparison only:** ControlledPermutationNetworks §5 (rearrangeable networks), if it is on the board's merge order or main when the design is written; ComparisonSortingAndSelection §§4.1–4.2.

## Consumers

From the filed texts of the other parts (board issues, read as data):
- **ArithmeticTensorProductFormulaPartIV** (#40862): §8(S) names §14(c) as the route of the speed class (C4).
- **ArithmeticTensorProductFormulaPartIX** (#40875): its §2 cites §14(c) as the route of (S), with Part IV §10 and Part V §7(iii), and names the instances of the pairing and radix classes; its *Needs* lists "Part VIII §14".
- Parts V, VI, VII and X cite nothing here.
- **Possible later consumers:**
  - roadmaps on permutation routing and circuit size (F1, F3; ControlledPermutationNetworks could compare its §5 with F1);
  - roadmaps on lossless expanders, unique-neighbour codes or sparse compaction (A1, A2; ExpanderWalksAndCodes and ExpanderCodes list these as outside their scope);
  - roadmaps on sampling without replacement and discrepancy (A3, F6(b)).

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, folder lean/OAI/NumberTheory, at commit 25d68c0.
  - Licence class `author-page`, certified, Apache-2.0; machine-written and unrefereed; consulted as text, not built. Same key as in Parts I–V.
  - Modules: HeckeWeil/Flats/Speed and its subfolders Radix, Box and Assemble, and HeckeWeil/Flats/Goal.lean.
  - Recorded in `packages/ArithmeticTensorProductFormulaPartVIII/sources.toml`. The filed locators were checked at this commit in thirty-three files (Goal.lean, SpeedSpec.lean and thirty-one files under Speed). Speed/Radix/Step.lean could not be read through the sources service, so its two filed locators stand as filed (report).
- **ATG.** OpenAI, *Arithmetic tensor geometry*, OpenAI Math Release preprint, December 11, 2026 edition (title page dated December 9, 2026), same repository and commit.
  - Licence class `author-page`, certified. Same key as in ArithmeticTensorPrices, AP2 and Parts IV–V.
  - Compared only. Locators in C2.
- **OAI26 (EU).** OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors*, OpenAI Math Release preprint, November 24, 2026 edition, same repository and commit.
  - Licence class `author-page`, certified. Same key as in AP2 and Part V.
  - Compared only: Lemma 10.2 (p. 47), Lemma 14.2 (p. 71).
- **Optional, not needed.** A textbook account of unique neighbours in lossless expanders, such as Hoory, Linial and Wigderson, *Expander graphs and their applications* (Bull. AMS, 2006). The sources service found no legal copy (the publisher's page refused the request). No statement needs it, since the routes of A1 and A2 are written in full in the filing. No request is made.
- The filing cites no book or paper beyond these, and every text the design needs is legally readable. No `needs-references.toml` request is made.

## Risks

1. **Unrefereed, machine-written sources; much T2; nothing built.**
   - §§6(b)–(d), 7(c)–(d), 10(b), 12 and 13 are outlines of the library's proofs. The filing read many of their files by statement only: the Box files Seal, Pins, Panel, Letters, Post, Sparse, Courier, Rotation, Control and Faces; Mixer, Local, Repair, Step and Greedy in Radix. This triage read the Radix files only for their declarations.
   - Every gate count and every inequality between scale parameters is closed in the library by its own tactics and is taken from the statement.
   - Whether `sorry` or extra axioms lie beneath the declarations was not checked.
2. **Vacuity.**
   - Given Part IX, the hypotheses of §§9, 10(a)–(b) and 14(c)–(d) have no instance (G3).
   - Whether Boxed(c) holds at any scale is not settled by this roadmap. The family produces boxes only from not (F_(k+1)). So §§12, 13(c) and 14(a) are implications whose hypotheses are not known to be satisfiable.
   - The README must not claim otherwise. It must show non-vacuity through Layers 1–2 (F1–F7, A1–A3), whose statements are unconditional theorems with small instances, and through §13(a)–(b).
3. **Suppliers still in motion.**
   - Parts IV and V have triages and no designs. Their filed numbers will be renumbered, and Part V may restate frames and η-validity (its C7 on tips).
   - Part III's design is submitted, not accepted.
   - AP2 (#6991) is an open pull request. BCBA and Part I are packages in review.
   - Run `roadmaps overlaps` on these before submitting, and re-check every table above.
4. **The additions to roadmaps on main (A1–A3).**
   - EG2 and CB are active on main, so the additions take the design-stage form of the board's rule, with full statements and routes written once. No other package plans additions to either roadmap, and no open pull request changes them (checked).
   - A1 needs the unbalanced bipartite definition, since EG2's forces equal sides (G5). A reviewer may ask for A1–A2 as sections of their own.
5. **Size and Suggested.lean.**
   - Fourteen sections, about seventy statements, three additions, huge explicit constants and long T2 outlines.
   - Light headline candidates, against pinned Mathlib and Tau Ceti:
     - A1, A2, F4(a)–(b): finite bipartite multigraphs and `Finset`;
     - F5;
     - F6(b), (c): `Equiv.Perm`;
     - A3: Tau Ceti's sampling laws and `ProbabilityTheory.mgf`.
   - F1 and F3 need calls, encodings and Gates. Roadmap Lean files cannot be imported, so these are written inline as honest definitions (BCBA 1.5's derivations; Part IV §3's calls).
   - F8–F12 need scales, Paid, fast functions and Speed: heavy. The design decides whether they enter the file.
   - No sorry'd data and no `set_option` (the library's Speed/Box.lean sets an instance-size option; it is not reproduced).
6. **Constants are the contract.** Part IX cites the speed class with Part IV's constants (2kE − E/r^100, r^5·E, E·s^400). The constants of §§4–7 (2^(10^6), 2^1000100, Φ(D)) are what §§12–14 use. A design that improves one keeps the library's bound as a corollary (as Part IV's triage G3 does).
7. **Names (C5).** If the family's designs keep the colliding names, citations across parts become ambiguous. The design renames here and says so in its Conventions.
