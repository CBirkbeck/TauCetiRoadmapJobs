Verdict: part-ii
Name: ArithmeticTensorProductFormulaPartIV
Base: ArithmeticTensorProductFormula
Owner: none

# Arithmetic tensor product formula, Part IV: scales, two errors, circuits with permutation calls, certificates of an upper price, the four classes of the induction, exact deployment and wire templates

Filed as board issue #40862. It is the fourth entry of a family of ten, which restates the formal library behind the tensor chapter of the machine-written manuscripts of the collection (Sources). Parts IV–IX restate the library's proof that every Euclidean space ℝ^k carries a dual-test price over ℚ whose wire pseudometric is the Euclidean distance. This part is the layer of definitions and tools that Parts V–IX cite. The whole filed text is in `packages/ArithmeticTensorProductFormulaPartIV/filed.md`; read it whole.

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | ArithmeticTensorProductFormula | design accepted (packages/ArithmeticTensorProductFormula/design/README.md), package in review; merge order 520 |
| II | ArithmeticTensorProductFormulaPartII | design accepted, package in review; merge order 524 |
| III | ArithmeticTensorProductFormulaPartIII | triaged `part-ii`; design submitted (board issue #41590, board pull request #41682); not yet in the merge order |
| IV | this roadmap | target #40862 |
| V–X | ArithmeticTensorProductFormulaPartV, …, PartX | targets #40863, #40867, #40869, #40870, #40875, #40876, available, no triage file yet |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed.
- Part I's accepted design, under "Scope and ownership", gives Parts III–X "the four classes of the induction and their instances; the press and the speed theorem; the diagonal step and the induction". Its "Downstream consumers" says that this part uses its 2.2, 2.3 and 3.1.
- This target plans nothing that Part I plans. It uses Part I's layouts, exact prices and views, and adds the objects of the induction on the dimension.
- Base is Part I, as for the other parts of the family (the board's convention: the base of a later part is the family's first part).

**No merge.** Compared by object with every open target and design on the board.
- *Parts V–IX (#40863, #40867, #40869, #40870, #40875).* Each filed text lists this part's objects under "Owned elsewhere and not restated". For example, Part VIII's list reads: scales and Large_k; closeness, coefficients and balance certificates; Gates, encodings, ℤ(m), permutation calls, the idle call, sign sums and Tagged; stable sorting; Paid; workers, partitions, fast functions and Speed; the speed class; stamps. Those parts prove the classes that §8 here only states. Part VIII's Layer 1 builds queries on the calls of §3(b). Part VII uses the stamp class of §10 in its layers. Neither defines these objects again. Part X (#40876) cites nothing from this part.
- *Part III (design submitted).* It owns flats and (F_d) (its 2.1). §8 here cites them. The two are disjoint.
- *NoPatchRuleByDiagonalizationPartIV (#41907) and PartV (#41937), both designs.* Their triages already compare themselves with this target and find no merge. They restate another development of the collection: a bit language over B_max(4,w), and the directed bitonic network on the cube. This part has derivations over B₂ with moves (§3) and the mirror form of the network (§4). All four specialise BooleanCircuitsAndBitArithmetic (BCBA).
- *ActivationOfProjectedProducts and its parts (#41530–#41539).* Their "calls" and "certificates" are named statements of another development (studios, banks, the radar). They are not permutation calls, and not certificates of an upper price.
- *ControlledPermutationNetworks (#41520).* It treats permutations of bit strings built from controlled reversible gates. It has no validity predicate of a call and no sign sums.
- *PressureLawsAndTaggedPackets and its parts.* Their tags, desks and packets belong to another development. They have no scales, balance certificates or wire templates.
- *LocalCertificationOfGraphProperties (#42042).* It certifies graph properties by labels checked at each vertex. §5 here is a derivation calculus for bounds on prices, a different object.
- No other open target or design names dual-test prices with wire templates, or certificates with two error counters.

**Not planned elsewhere.** Details are in the report.
- `roadmaps grep` on main and at every open roadmap head finds none of these: "balance certificate", "permutation call", "tagged function", "wire template", "return rail", "pessimistic estimator". "bitonic" occurs on main only in the out-of-scope line of ComparisonSortingAndSelection.
- Partial owners, which this part cites and does not plan again:
  - ArithmeticTensorPrices §3.1 (P-closeness);
  - ArithmeticTensorPrices 6.1–6.2 (tables with two exponents, and trimming; a comparison the filing missed, C3);
  - BCBA 8.3–8.4, 9.1–9.3, 10.1 and 10.4 (the bitonic networks, stable sorting, batched lookup, lookups checked by a permutation);
  - ArithmeticTensorPricesPartII §8.4 (dual-test prices).
- The pinned Mathlib has `Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`, `Nat.clog`, `SignType` and `Filter.atTop`. The pinned Tau Ceti has `TauCeti.ComparatorNetwork`. Neither library has any of this part's objects.

## Numbering used in this brief

- **This target.** §§1–10 and their clauses are the filed numbering. Parts V–IX cite it clause by clause, for example §2(a)(v), §2(b)(i), §4(ii), §7(c) and §10(e)–(f). README sections are numbered k.n inside Layer k, so the design will renumber. The README then keeps a table from the filed ids to its own.
- **Part I.** The filing cites Part I by filed numbers. Part I's accepted design renumbered them:

| Filed citation | Part I's accepted design |
| --- | --- |
| §2(b) layouts, products, atoms | 2.2 |
| §2(c) prices at a tariff, exact prices on E | 2.3 |
| §3(a) views: joins, products, push-forward, pull-back, atoms | 3.1 |

- **Part III.** "Part III §2" (flats, (F_E), (F_d)) is 2.1 of the submitted design (board pull request #41682). The design re-checks this when it starts.
- **BooleanCircuitsAndBitArithmetic.** The filing cites BCBA's filed numbers. BCBA's design report gives the official translation, and the citations this filing makes become:

| Filed citation | BCBA (accepted design) |
| --- | --- |
| §1(b) truth tables | 2.1 |
| §1(c) derivations, the bridge to Gates | 1.5 (it names HeckeWeil/Flats/Wire/Deck.lean, Gates and moves) |
| §2 composition, pairing | 1.3, 1.4 (subfunctions 1.2) |
| §4(c) offset code | 4.3 |
| §4(d) signed digits | 4.4 |
| §5 addition, comparison; §5(c) | 5.1–5.4; 5.3 |
| §6 multiplication, division | 6.1–6.2 |
| §7 lookup, validity; §7(b)(iv) options | 7.1–7.3; 7.3 (its note on the Lean's Option code, flag 1 on elements and the zero word at none, which obeys the same bound) |
| §8(c) sorting networks with counts | 8.5 (through 8.2 and 8.4) |
| "the addition to ComparisonSortingAndSelection in the Needs of BCBA §8, its new §4.6" | 8.3 (the merge, with the cyclic-rotation clause) and 8.4 (the mirror form); there is no such addition (C2) |
| §9(c) stable sorting | 9.2 (with 9.1, 9.3) |
| §10(a) batched lookup | 10.1 |
| §10(d) lookups checked by a permutation | 10.4 |
| §§1–2, 4–10 | Layers 1, 2 and 4–10 |

## Generality decisions (binding on the design)

**G1. Closeness is stated once, for complex numbers.** The calculus of P-closeness is the filed addition to ArithmeticTensorPrices §3.1. It covers sums over a finite set, shifts by 2^i, products with Gaussian integers, transitivity and far terms, for complex numbers and Gaussian integers (C6). §2(a) is its rational case, with the definitions of coefficients and divisibility and the immediate clauses (i) and (vii). The filed form of §2(a) stays a final target.

**G2. Sorting and lookup are BCBA's.** The general statements are BCBA 8.3–8.4, 9.1–9.3, 10.1 and 10.4: networks on every linear order, stable sorting, batched lookup and lookups checked by a permutation, with exact counts. §4 states what the family consumes and proves no property of networks itself:
- N_h, the mirror form of BCBA 8.4 written as layers given by a mask and a bit, with its count of at most h² layers;
- sorting records compared through a key into a linear order;
- the Lean's bounds C_sort, the forward fill and batched lookup, as corollaries of BCBA's counts. This is what the filed routes already do.

**G3. Cost rules from BCBA where they follow.** §3(c) lists the Lean's cost rules with status T2.
- The design checks each rule against the BCBA count on the same codes, through the bridge of BCBA 1.5: composition 1.3, pairing 1.4, the single gate, addition, subtraction and comparison 5.1–5.3, multiplication and division 6.1–6.2, the offset code 4.3, validity 7.2–7.3.
- A rule that follows gets T1 with that route.
- T2 stays only for the rules whose codes or bounds are the Lean's own. These are naturals and integers on infinitely many pins with their span bounds, the bound for maps between finite encoded types (linear in |α|, not a truth table), the product of signs, and the integer of a member of ℤ(m). Their steps stay as filed.
- The Lean's constants are the ones cited by Parts V–IX. Where BCBA gives a smaller count, the Lean's bound is stated as its corollary and is not replaced.

**G4. The classes keep their hypotheses.** §8 states (F) for k ≥ 1 and (S), (D), (B) for k ≥ 2, as the Lean's classes do (checked, Sources). Hypotheses that a proof does not use are recorded in the part that proves the class, as filed. §5(ii) is stated for exact prices over ℚ as filed. Whether it holds over every field of characteristic 0 is for Part V §8(b), which owns its route.

**G5. The additions are general statements.** The addition to RegretMinimizationAndEquilibria is stated as filed:
- (a) for every finite nonempty J, payoffs in [0, R] and 0 < ε ≤ 1;
- (b) for every finite nonempty family of subsets of {1, …, n} and 0 < ε < 1.

This part applies (b) at ε = 1/h, with weights rounded up and capped (§9, step 4). Part VI applies (a) at ε = 1.

## Corrections the design must make

**C1. Citations of Part I, Part III and BCBA.** Use the tables above. A citation of a filed number of Part I or of BCBA fails the section check.

**C2. No addition to ComparisonSortingAndSelection.**
- BCBA's triage kept the bitonic merge and sort in BCBA's own 8.3 and 8.4, because ComparisonSortingAndSelection is on main and places bitonic sorters outside its scope. No "§4.6" exists there.
- BCBA 8.3 states the clause on cyclic rotations that the filing would add, with the same route (monotone maps, then inputs of 0s and 1s whose 1s fill a cyclic interval).
- BCBA 8.4 states the mirror form. It names HeckeWeil/Flats/Sort/Pass.lean as the Lean's form, with at most h² layers.
- §4(i)'s route therefore cites BCBA 8.3–8.4 and ComparisonSortingAndSelection §§4.1–4.2. The clause and its route leave the Needs.

**C3. §2(b) beside ArithmeticTensorPrices 6.1–6.2.**
- The filed "Known or new" says that no section of the tree states a certificate of this kind.
- ArithmeticTensorPrices 6.1 states tables with two exponents, which is the same two-error bookkeeping in another packaging. Row exponents bound the row sums, column exponents give divisibility, and tables are closed under products. 6.2, trimming, plays the role of the cut.
- The differences:
  - a table bounds each row on its own, while a certificate sums the rows with weights 2^(L·l) (the meaning (vii));
  - trimming needs |R| ≤ 2^b, and the cut does not;
  - tables carry tensors over ℂ, certificates carry rationals with natural counters.
- The design adds a Remark that says which form implies which, through (vii), and keeps its own T1 routes.

**C4. §9, step 2 is BCBA 10.4.**
- The bullet "Without the tag" of BCBA 10.4 is the equivalence that step 2 uses. BCBA 10.4 already names HeckeWeil/Flats/Deploy/LoadTag.lean as a form of its statement.
- The design cites 10.4 for the equivalence. It owns only two things: the reading of the sorting permutation as a valid call (dst = σ⁻¹, tgt = src∘σ), and the gate count of the test.
- Likewise §4(iv) is BCBA 10.1 with the Lean's bound, and §4(iii), the forward fill, is the fill step of 10.1's route, stated with its own count.

**C5. §4(ii)'s count.** The route compares with the bitonic count S(h) = h(h + 1)·2^h/4 of BCBA 8.4 (or the odd–even count of ComparisonSortingAndSelection §4.5 through BCBA 9.3), and the comparison of numerals with BCBA 5.3. The design writes the inequality chain against BCBA 9.2 as it stands. BCBA's design sharpened several filed counts, and the chain must use the accepted ones.

**C6. The additions.**
- *To ArithmeticTensorPrices §3.1: the calculus of P-closeness, (1)–(5).* ArithmeticTensorPrices is on main, and its §3.1 now proves only symmetry, monotonicity and the sum of two. The design holds the addition under the board's rule for additions to roadmaps on main, with the full statement and route written once. No open pull request changes that section (checked).
- *To RegretMinimizationAndEquilibria after §2.2: (a) multiplicative weights against best responses, (b) balanced splits by a potential.*
  - The roadmap is on main. Its §1.2 states Hedge with the additive bound log n/η + ηΔ²T/8, and the multiplicative (1 + ε) form of (a) is not there.
  - CombinatorialDiscrepancy states the random-colouring bound (its 1.2) and puts "algorithms that find colourings" outside its scope. So the deterministic sequential colouring of (b) is not placed there, as the filing says.
  - This part holds both (a) and (b): (b) is used in §9, and (a) is cited by Part VI's filing as "in the Needs of Part IV §9".
  - The design checks that the bound of (a) is not already a consequence of RegretMinimizationAndEquilibria 1.2 with a tuned η. If it is, (a) becomes a corollary there and is not a new statement.
- *To ComparisonSortingAndSelection: the cyclic-rotation clause.* Dropped (C2).

**C7. The law class behind §10.**
- The Lean's stamp term (HeckeWeil/Flats/Stamp.lean, instance at lines 34–49) installs the collection's class of laws of dual-test prices by `Laws.hwAssembled` (HeckeWeil/T/Exact/Laws.lean, lines 26–46).
- That term is assembled from the diagonal argument of NoPatchRuleByDiagonalization, the robust price and transference (checked). The class has the planar statement, ArithmeticTensorPricesPartII §8.4(d), among its fields.
- The filing says that the route calls only the comparison (§8.4(b), at Stamp/Buy.lean:163) and the pseudometric laws (§8.4(a), at Stamp/Minimum.lean:107).
- The design confirms this by reading every use of the class in the Stamp files. §10 is then T2 given ArithmeticTensorPricesPartII §8.4(a)–(b), and its status does not depend on §8.4(d) or on the inputs of ArithmeticTensorPricesPartII §8.1.
- If another field is used, the README says so, and §10's status depends on those inputs.

**C8. Manuscript citations.** The README cites the manuscript ATG by printed number and page, never by line of build/main.tex:

| Cited for | ATG (printed page) |
| --- | --- |
| §2: two errors at a rate | Definition 5.1 (p. 12) |
| §10: wire templates; products of templates | Lemma 5.10, Corollary 5.11 (p. 17) |
| §7: lower bound for opposite terminals | Sections 6–8 (pp. 18–33) |
| §1: parameters | Section 9.1 (p. 35) |
| §7: acceleration | Theorem 9.1 (p. 35) |
| §9: verifying a bounded computation by sorting | Section 9 (p. 36) |
| §2: high and low errors at a level; substitution | Section 9.2 and Lemma 9.2 (p. 37) |
| §6: compression | Lemma 10.1 (p. 39) |
| §9: bounded tasks | Section 10.6 (p. 47) |
| §3: tagged permutations | Section 11 (p. 50) |

The tagged permutation of ATG Section 11 is the one of its reference [32, Definition 8.1], *Euclidean geometry in the asymptotic spectrum of tensors*, and the comparison in §3 says so.

**C9. Names.**
- Layers and section headings are named by their mathematics. Examples: "wire templates against dual-test prices" for §10 (stamps), "exact deployment of tasks by one tagged function" for §9, "the compression property at a scale" for §6.
- The predicate names Feedback, Speed, Trip and Deploy, and the names "stamp class" and "deployment class", are kept: every later part cites them by these names. Each heading says what the object is.
- Library identifiers appear only as locators, as the filing already does.

**C10. Status words.**
- §9 is a closed term in the collection's Lean development: `Scale.deploy` and the instance `deployAPI`, HeckeWeil/Flats/Deploy/Result.lean, lines 74–83, with no class hypothesis (checked).
- §10 is closed up to the law class of C7.
- The four classes of §8 are statements here. Their instances are located:
  - (F): HeckeWeil/Flats/Press/Result.lean, lines 11–14, which takes a class of strategies, the stamp class and the deployment class;
  - (S): Speed/Assemble.lean, line 45, from a class of boxes;
  - (D): Diag/Close.lean, line 158;
  - (B): Barrier.lean, line 58;
  - the classes themselves: Goal.lean, lines 12–20, and Press/FeedbackAPI.lean, lines 13–14;
  - the conclusion of the induction: Proof.lean, line 21.
- All were checked at commit 25d68c0. The README states the status of each with these words.

## Scope

This roadmap owns:
- **Scales and largeness (§1).** The tower of a scale of dimension k with its explicit inequalities. The predicate Large_k (four nested "eventually" in M, R0, R, dS). Conjunction, monotonicity and existence for k ≥ 1.
- **Two errors (§2).**
  - (a) Closeness of rationals, integer coefficients of n bits and divisibility; the rational case of the addition to ArithmeticTensorPrices §3.1 (G1).
  - (b) Balance certificates Bal_(L,H,m)(f; lo, hi): the cut, products, one-term families, sums, the high clause from divisibility, and the meaning (vii). Includes the comparison with ArithmeticTensorPrices 6.1–6.2 (C3).
- **Circuits on encoded types (§3).**
  - Encodings and Gates, by derivations over B₂ (BCBA 1.5).
  - Sign sums Checks(f, g, k).
  - Permutation calls (dst, src, tgt), their validity and the idle call.
  - Tagged functions.
  - The Lean's cost rules (G3).
  - The comparison with the manuscript's tagged permutations.
- **Sorting and batched lookup (§4).** The mirror network N_h as layers. Sorting through a key. The Lean's bounds for stable sorting, the inverse permutation, the forward fill and batched lookup. All as corollaries of BCBA (G2, C2, C5).
- **Certificates of an upper price (§5).** Paid(V, f, a) generated by the eight rules on views of Part I 3.1 over ℝ^k. The derived rules (i). The soundness statement (ii), whose route is Part V §8(b).
- **The objects at a scale (§§6–7).**
  - Pages, exteriors, scratches, sockets, settings, workers and taggable workers.
  - Commands and plans.
  - Prepared networks and unlanings.
  - The predicate Feedback.
  - Partitions, fast functions, the socket view, the rail view and the return rail.
  - The predicates Speed and Trip.
- **The four classes of the induction (§8),** stated, with their locators.
- **Exact deployment (§9).**
  - Processors, dictionaries, jobs, rosters and tasks.
  - Deploy(c) at every scale, and the deployment class.
  - The addition to RegretMinimizationAndEquilibria after §2.2 (C6).
- **Wire templates (§10).**
  - Markets, requests, quotes, keys, loads, forms and their tickets.
  - Soundness of a form, Offers.
  - The stamp class.

Not owned here:
- Layouts, exact prices and views: Part I 2.2, 2.3, 3.1.
- Flats, (F_E) and (F_d): Part III 2.1.
- Dual-test prices, their laws, separation, compactness and the plane: ArithmeticTensorPricesPartII §8.4.
- P-closeness: ArithmeticTensorPrices §3.1, with the addition this part holds.
- Transference in sup norm: ArithmeticTensorPrices §1.3(a).
- Circuits, derivations, codes, arithmetic circuits, validity tests, the bitonic networks, stable sorting, batched lookup and lookups checked by a permutation: BCBA Layers 1–10.
- Comparator networks and the zero–one principle: ComparisonSortingAndSelection §§4.1–4.2.
- Hedge and no-regret self-play: RegretMinimizationAndEquilibria §§1.2, 2.2.
- The routes of §5(ii) and of the four classes: Parts V–IX, at the sections the filing names.
- The induction itself: Part IX §2.

Nothing here asserts a flat or one of the four classes.

## Final targets

Notation as filed:
- c is a scale (§1(a)) of dimension k.
- Large_k is §1(b).
- ≈_z is §2(a).
- Taggable, plans and p(w, x) are §6.
- Tasks are §9(c).

Library locators are paths under lean/OAI/NumberTheory of OAI26lib at commit 25d68c0, with declaration names. Statuses are those of the filing, adjusted by G3 and C7.

**F1 (§9) Exact deployment.** At every scale c some taggable worker w has the following property:
- the worker satisfies Tagged(w, 2^h, h·s^104, s, P·s^128, P·s^128), with h = p^10000 the value of the scale;
- for every task t there is a plan p with t(x) = p(w, x) exactly, for every exterior x.

Hence Large_k(Deploy) for every k: the deployment class.
- Locators: HeckeWeil/Flats/TaskSpec.lean; Deploy/Result.lean (`Scale.deploy`, instance `deployAPI`, lines 74–83).
- Status: T2, with the Lean's five steps as filed. Step 2 cites BCBA 10.4 (C4). Step 4 is T1 through the addition (b) to RegretMinimizationAndEquilibria.

**F2 (§10) The stamp class.** For every market M there is N > 0 such that, for every finite set D of demand wires and all L, H > 0, there is B > 0 with Offers(M, D, N, L, H, B):
- for every request r on D and all w ≥ N·mass(r) and b ≥ B·mass(r), some form with bounds w and b is sound for (M, r, N, L, H, B);
- soundness means the eight clauses of §10(e): total, balance, locality, widths, mark, price, test and gate.

N is chosen before D, L and H, and B after them.
- Locators: HeckeWeil/Flats/StampSpec.lean; Stamp.lean (instance `API`, lines 34–49).
- Status: T2, given ArithmeticTensorPricesPartII §8.4(a)–(b), ArithmeticTensorPrices §1.3(a) and BCBA 4.4 (C7).
- Remark: it is compared with ATG Lemma 5.10 and Corollary 5.11, as filed.

**F3 (§2(b)) Balance certificates.**
- (i) *Cut.* If Bal_(L,H,m)(f; lo, hi), z + m ≤ L·(b + 1) and z + L·m ≤ H·(b + 1), then Σ_i f(i) ≈_z Σ_(lo(i) ≤ b, hi(i) ≤ b) f(i).
- (iii) *Products.* Masses add and counters add, for pairs and for finite families.
- (v) *Sums.* Over a finite J, at mass n whenever ⌈log₂|J|⌉ + m ≤ n.
- (vii) *Meaning.* Bal holds if and only if Σ_l 2^(L·l)·|F_l| ≤ 2^m and F_(l,u) ∈ 2^(H·u − L·m)·ℤ for all l, u.
- With (ii), (iv) and (vi).
- Locator: HeckeWeil/Flats/Balance.lean (Balance, cut, pair, pi, sigma, sum, unit, scalar, high_of_ent).
- Status: T1.

**F4 (§2(a)) Closeness of rationals.** Clauses (i)–(vii) as filed, (ii)–(vi) as the rational case of the addition to ArithmeticTensorPrices §3.1 (G1).
- Locator: HeckeWeil/Flats/Near.lean (Near, Coeff and the rules after them).
- Status: T1.

**F5 (§1) Scales and largeness.**
- (i) Large_k is closed under conjunction, and monotone along implications at every scale of dimension k.
- (ii) If k ≥ 1 and Large_k(Q), some scale of dimension k has Q.
- Locator: HeckeWeil/Flats/Scale.lean (Scale, Large, Large.mono, Large.and, Large.exists_scale).
- Status: T1.

**F6 (§4) Sorting and batched lookup.**
- (i) N_h has at most h² layers. Its output is a permutation of its input for every relation. It sorts the keys for every map into a linear order.
- (ii) Stable sorting, the sorting permutation and its inverse, with the bound C_sort.
- (iii) The forward fill, at 65536·(1 + width α)·n gates.
- (iv) Batched lookup, at 2^80·C_sort(|ι| + |K|, width ι + width α) gates.
- Locators: HeckeWeil/Flats/Sort/Pass.lean (network, length_network, sorted), Sort/Reorder.lean (the three cost theorems), Sort/Batch.lean (fill, batch, Gates.batch_wire).
- Status: (i) T1 given BCBA 8.3–8.4 and ComparisonSortingAndSelection §§4.1–4.2 (C2); (ii)–(iv) T1 given BCBA 8.5, 9.2–9.3 and 10.1 (C5).

**F7 (§5(i)) Rules derived for Paid.**
- Constants are paid at 0.
- Scalar multiples keep the cost.
- A finer view keeps the cost.
- Finite products add the costs.
- Locator: HeckeWeil/Flats/Paid.lean (const, congr, mul_left, weaker, prod).
- Status: T1.
- §5(ii), soundness against exact prices over ℚ on ℝ^k (Part I 2.3), is stated here in full. It is proved in Part V §8(b).

**A1 (addition to ArithmeticTensorPrices §3.1) The calculus of P-closeness.** Clauses (1)–(5) of the filed Needs of §2(a), for complex numbers and Gaussian integers.
- Status: T1 (route as filed).

**A2 (addition to RegretMinimizationAndEquilibria after §2.2) Multiplicative weights and balanced splits.**
- (a) Multiplicative weights against best responses: the bound with (1 + ε), and its corollary, N rows of mean at most (1 + 2ε)·v.
- (b) The sequential colouring minimising the potential Φ_j: Φ_n ≤ 2|𝒮|, and #{i ∈ S : c_i = b} ≤ (1/2 + ε)·|S| + ln(2|𝒮|)/(2ε).
- Status: T1 (routes as filed). See C6 on (a).

Definitions and stated objects that the final targets need, with the filed statuses:
- §3(a)–(b): encodings, Gates, Checks, calls, validity, the idle call, Tagged;
- §3(c): cost rules, T1 or T2 by G3;
- §6: the objects at a scale and Feedback;
- §7: fast functions, the views, the return rail, Speed and Trip;
- §8: the four classes, statements located as in C10;
- §9(a)–(c): processors, dictionaries, jobs, rosters, tasks;
- §10(a)–(f): markets, requests, quotes, keys, forms, soundness and Offers.

## Suppliers

All suppliers are on main or earlier in the merge order, except Part III, which must be placed before this roadmap. Recommended merge-order position: after BooleanCircuitsAndBitArithmetic (544) and ArithmeticTensorProductFormulaPartIII, and before ArithmeticTensorProductFormulaPartV–IX.

- **ArithmeticTensorProductFormula** (Part I; accepted design, package in review; merge order 520): 2.2 (layouts, products, atoms), 2.3 (exact prices on E), 3.1 (views and their operations).
- **ArithmeticTensorProductFormulaPartIII** (design submitted, board #41590): 2.1 (flats, (F_E), (F_d)).
- **ArithmeticTensorPricesPartII** (#6991; merge order 519): §8.4(a)–(b), the laws and separation, used by §10's route. §8.4(c)–(d) are named in C7 only.
- **ArithmeticTensorPrices** (main): §1.3(a) (transference in sup norm, §10 step 4); §3.1 (P-closeness, with addition A1); §§6.1–6.2 (comparison for §2(b), C3).
- **BooleanCircuitsAndBitArithmetic** (accepted design, package in review; merge order 544): 1.2–1.5, 2.1, 4.3, 4.4, 5.1–5.4, 6.1–6.2, 7.1–7.3, 8.2–8.5, 9.1–9.3, 10.1, 10.4 (table above). Its "Downstream consumers" already names this roadmap for Layers 1, 2 and 4–10, the merge on cyclic rotations (8.3) and the mirror form (8.4).
- **ComparisonSortingAndSelection** (main): §§4.1–4.2; §4.5 through BCBA 9.3.
- **RegretMinimizationAndEquilibria** (main): §§1.2, 2.2, with addition A2 after §2.2.
- **CombinatorialDiscrepancy** (main): Scope and ownership, and 1.2, as the comparison that places A2(b) (C6).
- **Mathlib:** `Tuple.sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`, `Filter.atTop`, `Filter.Eventually`, `Nat.clog`, `SignType`, `ZMod`, `EuclideanSpace`, `Finset.sum`, `Function.Bijective`.
- **Tau Ceti:** `TauCeti.ComparatorNetwork` and its lemmas, through BCBA 8.2–8.4.
- **Comparison only:** NoPatchRuleByDiagonalizationPartIV and PartV (§3, §4, as filed).

## Consumers

From the filed texts of the later parts (board issues, read as data):
- **ArithmeticTensorProductFormulaPartV** (#40863): §§1, 2(a), 5 (and the route of 5(ii) there), 7(b), 7(d), 8(B).
- **ArithmeticTensorProductFormulaPartVI** (#40867): §§1, 6(e), 8(F), 9 (and A2(a) at ε = 1, its §10(iii)), 10(a), 10(f).
- **ArithmeticTensorProductFormulaPartVII** (#40869): §§1–4 (among them 2(a)(i)–(iii), (v), (vi), 2(b)(i)–(v), 3(a), 3(c), 4(iv)), 6(a), 6(d), 6(e), 8(F), 9(a)–(d), 10.
- **ArithmeticTensorProductFormulaPartVIII** (#40870): §§1–7 (among them 2(a)(v)–(vii), 2(b)(i), 3, 4(ii), 5, 6(a)–(b), 7(a), 7(c)), 8(S), 9, 10(e)–(f).
- **ArithmeticTensorProductFormulaPartIX** (#40875): §§1(i)–(ii), 2(a), 5(ii), 6(e), 7(c)–(d), 8, 9, 10; its §2(a) makes §8 the induction step.
- **ArithmeticTensorProductFormulaPartX** (#40876): none.
- **Possible later consumers:**
  - roadmaps on certified computation under two errors (balance certificates, §2(b));
  - roadmaps on guess-and-check representations of functions by sign sums with permutation oracles (§3(b));
  - roadmaps on online combinatorics, which may cite A2(b).

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, folder lean/OAI/NumberTheory, commit 25d68c0.
  - Licence class `author-page`, certified, Apache-2.0. Machine-written and unrefereed. Consulted as text and not built.
  - Recorded in packages/ArithmeticTensorProductFormulaPartIV/sources.toml, under the same key as in Parts I–III.
  - The filed file:line locators were checked at this commit for: Goal, Proof, Barrier, Diag/Close, Speed/Assemble, Press/Result, Press/FeedbackAPI, Stamp, Deploy/Result, Scale, Euc/Frame, Near, Balance and CheckSpec, and HeckeWeil/T/Exact/Laws.lean (report).
- **ATG.** OpenAI, *Arithmetic tensor geometry*, OpenAI Math Release preprint, December 11, 2026 edition (title page dated December 9, 2026), same repository and commit.
  - Licence class `author-page`, certified. Same work as the key ATG of ArithmeticTensorPricesPartII.
  - Compared only. Locators as in C8, with printed pages read from the running heads.
- **Through BCBA, not cited here:** Batcher (1968) and Savage's book are cited by BCBA for the networks and counts this part uses.
- **Optional, for A2:** a standard text on multiplicative weights, such as Arora, Hazan and Kale, *The multiplicative weights update method: a meta-algorithm and applications* (Theory of Computing, 2012). The sources service did not classify the hosts tried (report). No statement needs it, since the routes of A2 are written in full, so no request is made.
- **build/main.tex.** The filing cites the manuscript by line of build/main.tex. The README cites printed numbers and pages only.
- Every text the design needs is legally readable. No `needs-references.toml` request is made.

## Risks

1. **Unrefereed, machine-written sources; T2 sections not built.**
   - §3(c) (in part, G3), §9 and §10 are T2. Their proofs were read only as far as each Source line says.
   - Nothing was built, so the absence of `sorry` and of extra axioms beneath the declarations was not checked.
   - The README says so in its Scope and in each T2 status.
2. **The law class behind §10 (C7).** If the Stamp files use a field of the class other than the comparison and the wire laws, §10's status rests on ArithmeticTensorPricesPartII §8.4(d) and the inputs of its §8.1.
3. **Suppliers still in motion.**
   - Part III's design is submitted, not accepted, and its 2.1 may move.
   - ArithmeticTensorPricesPartII (#6991) is an open pull request.
   - BCBA and Part I are packages under review. BCBA's numbering already changed once from its filing (C1).
   - Run `roadmaps overlaps` on these before submitting, and re-check the tables.
4. **The additions to roadmaps on main (C6).**
   - Two additions go to ArithmeticTensorPrices and RegretMinimizationAndEquilibria under the board's rules.
   - A reviewer may place A2(b) differently: it is a deterministic colouring, beside CombinatorialDiscrepancy 1.2.
   - A2(a) may turn out to be a corollary of RegretMinimizationAndEquilibria 1.2.
5. **Size and Suggested.lean.**
   - Ten sections with large definitions (§§6, 7, 9, 10) make a long README.
   - Light headline candidates:
     - F5 (a structure of naturals and `Filter.atTop`);
     - F4 and F3 (finite sums over ℚ);
     - F6(i) (layers on `Fin (2^h)` or `TauCeti.ComparatorNetwork`);
     - A2(b).
   - F1 needs encodings, Gates (BCBA 1.5 written inline, since roadmap Lean files cannot be imported), Tagged and plans: moderate.
   - F2 needs dual-test prices with asymptotic spans and dual tests (ArithmeticTensorPricesPartII §8.4, which that roadmap itself does not state in Lean): heavy.
   - No data may be defined by `sorry`, and no `set_option` may be used. The Lean's opaque wrapper around large exponents is not reproduced.
6. **Constants are part of the contract.** The parameter tower of §1 and the constants of §§3(c), 4, 9 and 10 are what Parts V–IX cite. A design that changes one changes their citations. Stronger BCBA counts enter only as routes (G3).
7. **A part of definitions.**
   - §§6–8 contain no theorem. Their predicates and classes are proved about in Parts V–IX.
   - (F) and (S) have the hypothesis "not (F_(k+1))", which the finished family refutes: the classes are used inside a proof by contradiction at each step of the induction.
   - The README says this once, so that the classes are not read as vacuous.
8. **Later parts' citations.** Parts V–IX have no triage yet. The section numbers this filing cites in them (Part V §§8(b), 10; Part VI §§1, 10(iii); Part VII §11(i); Part VIII §14(c); Part IX §§1, 2(a)) are filed numbers, and the design re-checks them when it starts.
