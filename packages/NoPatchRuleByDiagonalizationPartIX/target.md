Verdict: part-ii
Name: NoPatchRuleByDiagonalizationPartIX
Base: NoPatchRuleByDiagonalization
Owner: none

# No patch rule by diagonalization, Part IX: phase A and the mesoscopic separator

Filed as board issue #40917. It is the ninth entry of the ten-part family that restates the part of the collection's Lean development that proves the failure of the patch rule.

| Part | Roadmap | State |
| --- | --- | --- |
| I | NoPatchRuleByDiagonalization | design accepted (board #41683); roadmap pull request #7807 (head bc4377d); merge order line 526 |
| II | NoPatchRuleByDiagonalizationPartII | design accepted (board #42202); package under review (board pull request #42355, head 70a6c48); merge order line 549 |
| III | NoPatchRuleByDiagonalizationPartIII | design submitted (job #42049, board pull request #42363, head c1f131f) |
| IV | NoPatchRuleByDiagonalizationPartIV | design submitted, round 3 repaired (job #41907, board pull request #42199, head 80f3dbc) |
| V, VI | NoPatchRuleByDiagonalizationPartV, PartVI | designs submitted (board pull requests #42238, head fba3cc2, and #42233) |
| VII | NoPatchRuleByDiagonalizationPartVII | design submitted (job #41938, board pull request #42239, head be706bc) |
| VIII | NoPatchRuleByDiagonalizationPartVIII | design submitted (job #42050, board pull request #42364, head 407c559) |
| IX | this roadmap | target #40917 |
| X | NoPatchRuleByDiagonalizationPartX | target #40922, available, no triage file |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed, and starts where Part I stops.
- Part I (at #7807) names three statements and gives Part IX as the part that writes their routes:
  - (GA), graded arithmetic, in 4.1 (PlanarPricesInPositiveCharacteristic 2.2(f));
  - (MS), mesoscopic separators, in 4.1, "given (GA)" (PlanarPricesInPositiveCharacteristic 2.2(g));
  - (I3_φ), in 4.3: given (SR) and (MS), CP_φ implies PA_φ.
- Part I 3.5 defines looms and says that "the regularity of looms and their passage to soups" are planned for Part IX. Its Downstream consumers list Part IX for (GA), (MS), (I3_φ) and the regularity of looms.
- This target writes exactly these routes, in both readings at once, on Part I's vocabulary (1.1–1.4, Layer 2, 3.1, 3.3–3.5, 4.1–4.3), which it does not restate.
- The base is Part I, the board's convention for the later parts of this family (Parts II–VIII have the same base).

**No merge.** Compared by object (structures, statements, the suppliers their files name) with every open target and design on the board.
- *Part I.* The base. It defines looms, budgets in the words of the library, PA_φ and (I3_φ), and states no route of them.
- *Part III (#42363).* The real contact, and a supplier. Part III owns the radius-one tests: parent labels and the parent test (1.2), rows and the sum check (2.1–2.2), Hit (5.1), masked environments (6.1), the round system and round test (7.1–7.2), and the certified separator at general constants (7.3). Part III's design says that Part IX writes "the costs of these tests in the bit language and the separator at the mesoscopic scale". This target writes those costs (filed §2) and the instance at constants that grow with the scale (filed §3). It defines no test of its own.
- *Part IV (#42199).* A supplier. It owns the calculus of the bit language with its costs. Its scope lists graded arithmetic (PP 2.2(f)) as Part IX's, "built on" its Layer 3. Its Layer 8 also uses the word "grade", for a monomial in the scale quantities; that is another object (C5).
- *Parts II, V, VII, VIII.* Suppliers of one piece each, and none plans an object of this target:
  - Part II: cable assemblies and (SR) (5.1, 4.3);
  - Part V: the budgets of the presentations of pins, headers, cables and arguments (0.1);
  - Part VII: configurations of kits and the facts on multisets (1.1, 1.3, 0.1);
  - Part VIII: environment sockets over any alphabet (0.1). Part VIII's triage (its G1) made that lemma general so that this target cites it.
- *Part X (#40922).* A consumer. Its filing cites this target's §§1(c), 3(c), 4(a), 4(b) and 11. Its phase B uses socket charges and does not restate them.
- *Part VI.* No shared object.
- *LocalCertificationOfGraphProperties (board #42361).* Its triage leaves "amounts and mesoscopic separators" to the NoPatch parts (its scope line on PP 2.2(a), (b), (d)–(g)). No shared object.
- *ArithmeticTensorProductFormula Parts IV–X, BooleanCircuitsAndBitArithmetic, EdgeSeparatorsOfMinorSparseGraphs.*
  - ATPF Part VII's triage names "NoPatchRuleByDiagonalization Parts IV, V and IX (processors on a cube, kits, looms)" as different definitions.
  - BooleanCircuitsAndBitArithmetic reaches this target only through Part IV.
  - EdgeSeparatorsOfMinorSparseGraphs reaches it only through Part III's separator.

**Not planned elsewhere.** The report gives the searches.
- `roadmaps grep` on main and at every open roadmap head finds "mesoscopic" only in PP 2.2(g) and Part I 4.1. It finds looms and weaving only in Part I 3.5. It finds no socket charge, pulse of a socket, regular loom, soup of a cut, bus or graded arithmetic.
- The implication CP ⇒ PA occurs only in ArithmeticTensorPricesPartII (AP2) §8.1(d) and PlanarPricesInPositiveCharacteristic (PP) 2.4 (d_m), both with a locator only. PP 2.2 gives outline steps 6–7 for (f) and (g) and names the library's terms.
- The pinned Mathlib and Tau Ceti have no derivations, presentations, soups, looms or port maps (Part I, Exact supplier contracts).

## Numbering used in this brief

**This target.** §§1–11 and their clauses are the filed numbering (`packages/NoPatchRuleByDiagonalizationPartIX/filed.md`). Part X's filing cites §§1(c), 3(c), 4(a), 4(b) and 11 by these numbers. If the design renumbers into Layer.section ids, as its siblings did, its README keeps a table from the filed ids to its own covering at least those five.

**Part I** (roadmap pull request #7807, head bc4377d). The filing cites Part I by its filed numbering. At #7807:

| Filed citation | Part I at #7807 |
| --- | --- |
| §1 readings, ω_φ, expansions | 1.1 |
| §1 ε-nearness, err(n), the rules (i)–(iv); "§1(c)(ii)" in §8(c) | 1.2, 1.2(b)(i)–(iv); err(n) in Conventions |
| §2 scales | 1.3 |
| §3 derivability, presentations, easy maps, fast presentations, emissions | 1.4 |
| §4(a), (d) port maps, darts, environments, connected and induced maps, partitions into connected blocks, k-sparse maps, cross(κ) | Layer 2 opening text and 2.3; environments and k-sparseness are PP 2.2, imported in Part I's Conventions |
| §4(c) panels | 2.1 |
| §5 soups, validity, group sparsity, smallness and fastness of types A and B, hosts, wirings, pin counts, F_φ, fast hosts | 3.1 for the values and pin counts; the rest AP2 §8.1, imported in Part I's Conventions and named in 4.2 |
| §7(a) sockets, balance, realisation, "the Lemma of §7(a)" | 3.3, 3.3(a) |
| §7 kits, configurations, cost gates, acceptance, κ_φ, bundle values ("§7(c)") | 3.3, 3.4 |
| §7(e)–(f) slabs, compressions, CP_φ | 3.4 |
| §8 looms, woven labellings, weavable and valid multisets, loom values | 3.5 |
| §10(a) cuts, separator schemes | 2.3; 4.1 (= PP 2.2(e)) |
| §10(b)–(c) budgets, grades, (GA), (MS) | 4.1 (= PP 2.2(f), (g)); amounts are PP 2.2 |
| §11 PA_φ, (I3_φ) | 4.2, 4.3 |

**The sibling parts.** Ids at the heads listed above. The designs are under review, so the design of this part re-reads each at its head when writing.

| Filed citation | Where it is |
| --- | --- |
| Part II §5(c), (SR) | Part I 4.1 (= PP 2.2(b)), route at Part II 4.3 |
| Part II §6(a)–(c), cable assemblies, constancy, connectedness, limitation | Part II 5.1(a)–(c) |
| Part III §1(b), parent labels and the parent test | Part III 1.2 |
| Part III §3(a), the sum check; the sum scheme for (M, 4) | Part III 2.1; 2.2 |
| Part III §7(a), Hit | Part III 5.1 (Hit_C at C = 1024) |
| Part III §8, masked environments | Part III 6.1 |
| Part III §9, headers, loads, statistics, counts, weights, the check; §9(c) the round test | Part III 7.1; 7.2 |
| Part III §10, separator labels, test, key, the scheme for (M, Q, b, a, K) | Part III 7.3 |
| Part IV §§1–3, rules and costs; §2(b); §3(c)–(d); §3(e) the number ν_c of a code | Part IV Layers 1–3; 2.2; 3.3–3.4; 3.5 |
| Part IV §4, §4(b); §6(d) the slab theorem; §8(a), §8(b) | Part IV Layer 4, 4.2; 6.4; 8.1, 8.2 with its Remark |
| Part V §9, presentations of pins, headers, cables and invocations | Part V 0.1 ("arguments" there) |
| Part VII §1, §1(c); (M1)–(M5) | Part VII 1.1, 1.3; 0.1, which now lists (M1)–(M6) |
| Part VIII §2(b)(i), environment sockets | Part VIII 0.1, over any alphabet |

Part IV's design numbers its sections so that §N(x) is N.m, x being the m-th letter. Part V's design puts its §9 in Layer 0.

## Generality decisions (binding on the design)

- **G1. Cubic budgets.** The route of §§1–3(a) never uses the exponent 32.
  - The library's rules use the growth of the fuel only through f(n)² (`Budget.jump`), f(n)³ (`Budget.repeat_cost`, `Budget.repeats`) and f(n)⁴ (`Graded.cost`).
  - The last can be replaced by the cube. Its two factors are at most 32f(n), and (32f)² = 1024f² ≤ f³ because f ≥ 4096 (report).
  - Call a width w with a fuel f satisfying f(n) ≥ 4096 and f(n)³ ≤ f(n + 1) for every n a *cubic budget*. Every budget of Part I 4.1 is one, since f(n)³ ≤ f(n)³² ≤ f(n + 1).
  - State as final targets: Lemma §1(a) for cubic budgets, with j ≤ 3 in place of j ≤ 32; the rules §1(b); (GA) for every cubic budget; and §2(b)(i)–(xi) and §3(a) for every cubic budget.
  - The filed forms, for the budgets of Part I 4.1, stay final targets: they are the class (GA) of Part I 4.1 and the instances Part X cites.
  - The mesoscopic budget of §3(b) is unchanged.
- **G2. Socket charges over any set of keys.** §4(a) and (c) do not use the finiteness of Y; filed §4(c) says so.
  - State §4(c) for every set Y, the charges being finitely supported vectors (Mathlib `Finsupp`) and the load the size of the support.
  - (b) keeps Y finite, since it presents Y × Y.
  - The filed (c), with Y finite, is the instance.
- **G3. The sharp count of values.** The route of §5(b) proves more than it states: κ takes at most cross(κ)/2 + 1 values. Distinct edges of the connected graph on the values are witnessed by disjoint pairs {d, flip d} of crossing darts, so that graph has at most cross(κ)/2 edges.
  - State the sharp bound as a final target beside the filed cross(κ) + 1, which the library proves (`Map.card_range_le_cross_add_one`) and §5(d)(iii) uses.
  - Take the identity cross(κ) = 2·(number of edges between blocks) from Part III 4.1(b), rather than proving it again.
- **G4. The soup of any separator scheme.** §5(d)(i)–(ii) use only that 𝒮 is a separator scheme (exactly one passing labelling for distinct names); they use no mesoscopic constant.
  - State §5(c)–(d) for every separator scheme 𝒮 for (M, a, K) and every injective ν : R → [M], with keys [M] and the loom's cap N·B(peak + 10^20).
  - (i) and (ii) as filed.
  - (iii) in the general form: if ℒ is regular, every multiset valid in S(𝒮, ν) has at most K rows with any one key, and its group sparsity is at most (c + 1)(1 + #Δ) + 2N + 2c for its cut size c, where a·c ≤ N·B(peak + 10^20) + K·N·L.
  - The filed (iii), smallness of type A at (M°, a°, K°) with #Δ ≤ B(1), is the instance by L1 and L2, and stays a final target.
  - Fastness (§10) needs the presentations of (MS) and stays at the mesoscopic constants.
- **G5. (I3_φ) with (MS) discharged.** This part closes (GA) (§1) and (MS) given (GA) (§3).
  - State also: given (SR), in every reading φ, CP_φ implies PA_φ. It is the composition of §§1(c), 3(c) and 11.
  - The filed form, given (SR) and (MS), is (I3_φ) of Part I 4.3 and stays a final target.
  - No class-free form is stated here: the discharge of (SR) (Part II 4.3) and the final assembly are Part X §10, as filed. Part VIII's triage took the same position for (I2_φ).

## Corrections the design must make

- **C1. Locators of the earlier parts.** Cite Part I by the ids of #7807, and Parts II–V, VII and VIII by their designs, through the tables above. Re-check them at the heads when writing.
  - Where a supplier is still only a board design, follow the board's citation form for such suppliers.
  - Cite PP 2.2 directly for environments, tests, amounts, cuts and separator schemes, where Part I itself imports them.
- **C2. PlanarPricesInPositiveCharacteristic numbering.** The filing writes "PlanarPricesInPositiveCharacteristic §1(b)(d_m)". At #7654 the input (d_m) is in 2.4, the classes (GA) and (MS) in 2.2(f) and (g), and there is no §1(b) with that content. Cite PP 2.4 (d_m) and PP 2.2(f)–(g). The relation of (I3_φ) with AP2 §8.1(d) and PP 2.4 (d_m) is Part I 4.3(a)–(b); cite it and do not prove it again.
- **C3. Ownership against Part III.** Write no second definition of parent labels, rows, sum checks, Hit, masked environments, headers, statistics, counts, weights, checks, round labels, round tests or separator labels and tests.
  - This part owns their presentations by bits (§2(a)), the grades at which the tests are queries (§2(b)), and the instance of Part III 7.3 at Q° = B(10^902), b° = 10^905·T, t° = 4096·b° (§3(c)).
  - The hypotheses 2a ≤ Q, 4Q ≤ 2^b and 1025^(4096b)·(4Q + 1) ≤ K are Part III 7.3's; M2–M4 discharge them.
- **C4. The environment-socket step.** The step "a map realises environment sockets iff every row is the environment, on that map, of the colouring by own colours" (§5(d)(ii), and the Check of §4) is Part VIII 0.1. Cite it and do not prove it again. The filing itself calls it "the same step" as Part VIII's.
- **C5. Two meanings of "grade".** Part IV's Layer 8 calls a monomial (n, b, t, e) in the scale quantities a "grade". Here a grade is an index n of a budget's fuel. Both occur in the same budget routes, through Part IV 8.1.
  - Name this part's notion so that it cannot be read as Part IV's: for example "level n of the budget" or "budget grade n".
  - Say once, in Conventions, that Part IV's grades are another notion.
  - Likewise for "loom": Part IV's design notes that the library calls its grid realisations "looms". Here "loom" is always Part I 3.5's.
- **C6. Statuses and budgets.**
  - T1 and T2 become the family's route details. Part V's design writes "Route detail: in full" for complete routes and "an outline" for the cost clauses that compose Part IV's rules.
  - State the 46 budget inequalities as exact statements in a budgets section, as Part V's Layer 0 does: the 17 of §§3, 5 and 8 (M1–M8, L1–L2, A1–A6, A6 being two) and the 29 of §§9–10. Prove each by the order of monomials at a scale (Part IV 8.1(b)) or by a direct exponent comparison. All of them can then have complete routes.
  - The derivation steps of the cost clauses of §§9–10 stay outlines. Say which inequalities are written in the library (M1–M8, A1, A2, and the four at PhaseALoomHost `fast`/`link` and PhaseASpeed `tiny_fast`/`fastA`) and which are reconstructions of implicit goals.
- **C7. Checks are the filer's.** Keep the "Check (computed)" items of §§4–5 and the Checks of §§1, 2, 3, 11 as Checks; no statement rests on them.
- **C8. Lean locators.** Cite the library by file and declaration at commit 25d68c0, not by line. The triage checked every line anchor of the filed Source lines at that commit; all agree (report). The library's classes (GA) and (MS) are `Graded.Numeric` and `HasMeso`, and (SR) is `SparseGenus`.
- **C9. Degenerate cases kept visible.**
  - §6(a) needs n ≥ 1 for the cable terminals and §7(a)(iv) for constancy; every scale has n = B(peak) ≥ 1.
  - §8(a) needs at least one terminal (`arity_pos`).
  - §5(b) allows V empty: κ then takes no value.
  - §4(b) needs k ≥ 1, as Part IV 4.2's single entries do.

## Scope

This roadmap owns:

- budgets in the library's words (Part I 4.1) with the lemma on their growth and the rules of grades for queries, accessible maps, recognition and amounts; the class (GA) and its route; the general form for cubic budgets (filed §1; G1);
- the presentations of parent labels, sum rows, headers, round labels, round inputs, separator labels and inputs; the environment presentation with its length and cost; informed environments; the grades of the separator tests (filed §2);
- the cheap separator lemma, the mesoscopic budget, the class (MS) given (GA) with the budgets M1–M8 (filed §3);
- pulses and socket charges, balance as linear inequalities, emission of socket charges, the sparsity of socket charges across groups (filed §4; G2);
- neat labellings, regular looms, the count of values of a connected partition, the soup of a cut with its validity, the bijection of valid multisets and its smallness of type A, with L1–L2 (filed §5; G3, G4);
- headers, queries and calls on the cube; buses, their looms, deals, boundedness and correctness; the value of the loom of a bus (filed §6);
- weaving: extraction and runs, and the correctness of every bus given (SR) (filed §7);
- the host as one slab, the regrouping of a host's value by calls, and the 1/4-nearness of the host to the loom of a compression, with A1–A6 (filed §8);
- small buses and fast looms, with the cost of the loom of a small bus (filed §9);
- fast soups from fast regular looms given (MS) (filed §10);
- (I3_φ): given (SR) and (MS), CP_φ implies PA_φ, in every reading, with the form given (SR) alone (filed §11; G5).

Boundaries:

- *Stated elsewhere and cited.*
  - Part I: 1.1–1.4, Layer 2, 3.1, 3.3–3.5, 4.1 (the names of (SR), (GA), (MS), budgets in the library's words), 4.2 (PA_φ) and 4.3 ((I3_φ), with (a)–(b)).
  - Part II: 4.3 (as the comparison for (SR)) and 5.1.
  - Part III: 1.2, 2.1–2.2, 4.1(b), 5.1, 6.1, 7.1–7.3.
  - Part IV: Layers 1–4, 6.4, 8.1–8.2.
  - Part V: 0.1. Part VII: 0.1, 1.1, 1.3. Part VIII: 0.1.
  - PP 2.2: environments, tests, amounts, cuts, separator schemes and the classes (b), (f), (g).
  - AP2 §8.1: soups, hosts and their smallness and fastness.
- *Not in this part* (as filed): the supply of the classes and the inputs to the final statement (Part X §10); phase B and its use of socket charges (Part X); the routes of (SR) (Part II) and of the separator at general constants (Part III).
- *Not used:* any explicit value of T₀. It is the threshold of CP_φ at (10^1300, peak + 10^10, 100), as filed §11's Check says.

## Final targets

Notation as filed: a scale with T, B(i) = 2^(iT), L, N, n, D, peak, gap; processors P, neighbours ν(p, j), the origin o; a reading φ (Part I 1.1). The mesoscopic constants are M° = 2^(B(10^20)), a° = B(2·gap), K° = B(10^950), w° = B(1000), k° = B(10^100), and k_L = B(10^20). Every locator is OAI26lib at commit 25d68c0, folder D = lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal.

1. **Grades and (GA)** (filed §1; G1). Fix a budget (w, f) and input bits on Σ.
   - (a) the lemma on the growth of f, as filed, and for cubic budgets with j ≤ 3;
   - (b) the rules of grades, as filed;
   - (c) (GA) holds: the class of Part I 4.1, which is PP 2.2(f). General form: Numeric holds for every cubic budget.

   Lean: D/SeparatorGraded.lean (Graded.Budget, Source, Recognize, Access, Query, Amount, Budget.pow', jump, mono, add_two, add_three, square, repeat_cost, repeats, the rules of Recognize, Query, Access and Amount, Numeric); D/SeparatorNumeric.lean (Graded.cost, Graded.Numeric.assemblyStep). Route detail: in full.
2. **The separator tests in the bit language** (filed §2). Given (GA).
   - (a) the presentations, as filed; the environment presentation, of length len c + 4(len c + 2), fast at 5k + 24 when c is fast at k; informed environments.
   - (b)(i)–(xi), as filed: separator labels recognised at grade 8; the parent test a query at 23; the sum check at 28; masking at 14; loads at 14; counts at 19; weights at 24; Hit at 18; the check at 24; the round test at 31; the separator test at 34. These hold under room and t ≤ f(0) where filed, and for cubic budgets (G1).

   Lean: D/SeparatorFast.lean (Separator.Fast.Info, label, sumRow, header, round, roundInput, alphabet, input, recognize, add4, parentTest, sumTest, mask, load, counts, weight, hit, check, roundTest, test); D/MesoSpec.lean (Codec.env, Codec.len_env, Codec.Fast.env, Codec.easy_env_iff). Route detail: in full.
3. **The mesoscopic scheme and (MS)** (filed §3).
   - (a) the cheap separator lemma, for every budget (and every cubic budget) with 4M + 1 ≤ 2^(f(0)), 1024·Q ≤ 2^(f(0)), t + 1 ≤ f(0) and k ≥ f(34);
   - (b) the mesoscopic budget f(n) = B(10^24·32^n) at width w°;
   - (c) given (GA), (MS) holds at every scale, with Q° = B(10^902), b° = 10^905·T and t° = 4096·b°: the class of Part I 4.1, which is PP 2.2(g);
   - the budgets M1–M8 as exact statements (C6).

   Lean: D/SeparatorMeso.lean (Separator.Fast.cheap, budget, fuel_low, Q, depth, meso, HasMeso.assemblyStep); D/MesoSpec.lean (Scale.mesoNames, mesoShrink, mesoSize, mesoBudget, mesoWidth, MesoScheme, HasMeso); D/SeparatorConstruction.lean (scheme). Route detail: in full.
4. **Socket charges** (filed §4; G2). For records X with sockets s(r, j) ∈ Y × Y, pulses e_κ − e_κ̄ and socket charges χ_s(r) = Σ_j pulse(s(r, j)):
   - (a) Σ_(r∈m) χ_s(r) ≤ 0 at every socket iff m is balanced;
   - (b) if each s(·, j) is easy with width w and cost k ≥ 1 into the product presentation of Y × Y, χ_s is emitted with cost 8k;
   - (c) the bound Σ_z load(Σ_(key = z) χ_s) ≤ 2·#(darts whose ends have different keys), for a port map realising the records. As filed for Y finite; for every Y with finitely supported charges (G2).

   Lean: D/SocketCharge.lean (pulse, socketCharge, pulse_swap, sum_pulse, sum_socketCharge, socketCharge_le_iff, emits_pulse, emits_socketCharge, load_pulse, socketCharge_sparse). Route detail: in full.
5. **Regular looms and the soup of a cut** (filed §5; G3, G4).
   - (a) neat labellings, regular looms, passing the checks;
   - (b) a connected map on a finite set: κ takes at most cross(κ) + 1 values (filed) and at most cross(κ)/2 + 1 values (G3);
   - (c) the soup S(𝒮, ν), as filed, for a separator scheme for (M°, a°, K°), and for any separator scheme for (M, a, K) (G4);
   - (d)(i) validity in the soup iff the bases pass the checks and the rows are balanced;
   - (d)(ii) for ℒ regular, the bijection onto the valid multisets of ℒ keeping exponents and weights, so S(𝒮, ν)_φ = ℒ_φ in every reading;
   - (d)(iii) for ℒ regular and #Δ ≤ B(1), smallness of type A; its general form as in G4;
   - the budgets L1–L2 (C6).

   Lean: D/PhaseALoom.lean (Loom.Neat, Loom.Regular, CutParams, CutParams.good, Row, base, key, sock, Receipt, ticket, money, CutParams.soup, money_le_iff, soup_valid_iff, of_match, flatten_valid, lift_neat, bijective_flatten, soup_val, sum_key_load_le, money_sparse, sparsity_le, sparse_result, smallA); D/SeparatorSpec.lean (Map.cross, Map.card_range_le_cross_add_one); Mathlib `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one`. Route detail: in full.
6. **Buses and deals** (filed §6). Fix a reading φ.
   - (a) headers of length ℓ_h ≤ 3L + 2, the arity A = ℓ_h + L·n, injective queries, calls, and distinct calls giving distinct families of queries;
   - (b)–(c) buses and the loom of a bus;
   - (d) deals, bounded and correct buses;
   - (e)(i)–(iv), as filed. In particular, for a bounded and correct bus the loom is regular and its value at x is Σ over the calls (i, c) of BV_Γ(𝒦, …, 𝒦; (query at p)_p, −i).

   Lean: D/PhaseABus.lean (Scale.headerLen, arity, headerBit, early, cable, ask, terminal_cases, ask_inj, Call, header, invoke, query, origin, query_inj, shift, Bus, Record, marked, bonus, offset, Preamble, Slot, Fits, Internal, Bridge, Linked, loom, Deal, records, cost, Accepted, exponent, Bounded, records_inj, sum_bonus, sum_exp, accepted_iff, checks_iff, Correct, regular, valid_iff, loom_val); D/HostCodec.lean (Scale.header_len). Route detail: in full.
7. **Weaving** (filed §7). Given (SR), every bus is correct: (a) extraction, (b) runs, as filed.

   Lean: D/PhaseAWeave.lean (linked, Linked.slot, Snapshot and its inner_flip, inner_match, rooted, roots, panel, head_eq, line, pair, call, head_call, valid, deal, deal_records; extract; Run, exists_run, f, tab_f, inj, panel, map, preamble, link_forward, link_back, woven, unique, neat; correct); D/DiskCable.lean (neighbor_const, joinCables, joinCables_preconn, joinCables_limited). Route detail: in full.
8. **The host as a slab** (filed §8).
   - (a) for every fast host F, some slab with A terminals, within size B(10^1300) and width B(100), has value S(q(u)) = F(u);
   - (b) the regrouping of F_φ(x) over calls, in every reading;
   - (c) given (SR), for a compression of (S) at (peak + 10^10, 100), the bus is bounded (without (SR)) and F_φ(x) is 1/4-near the value of its loom at every x;
   - the budgets A1–A6 (C6).

   Lean: D/PhaseA.lean (PhaseA.p, z, arity_pos, arity_bound, total, calls, Comp, bus, small, bounded, Works, sum_host, near, ask_easy, ask_sum, host_slab); D/HostCodec.lean (Scale.fast_invocCodec). Route detail: in full.
9. **Fast looms from small buses** (filed §9).
   - (a) small buses, and the bus of a compression at t = 100 is small;
   - (b) fast looms;
   - (c) the loom of a small bus is fast, with exponents and charges at most 2^(B(10^9)) in absolute value.

   The bounds have complete routes; the costs are outlines closed by the eighteen budget inequalities written as statements (C6).

   Lean: D/PhaseALoomHost.lean (Bus.Small, Bus.recordCodec, Small.tile_len, narrow, preamble, link, test, pin_bound, step_bound, offset_bound, charge_tile, exp_bound, charge_bound, fast); D/PhaseASpeed.lean (Scale.loomBudget, Loom.Fast).
10. **Fast soups from fast regular looms** (filed §10). Given (MS): a regular fast loom has a soup, small and fast of type A, with the same value at every x, in every reading. Value and smallness have complete routes (target 5). Fastness at width B(1000) and cost B(10^200) is an outline closed by eleven budget inequalities (C6).

    Lean: D/PhaseASpeed.lean (row_fast, ticket_easy, tiny_fast, fastA, Loom.exists_soup).
11. **Compression implies phase A** (filed §11; G5).
    - Filed form: given (SR) and (MS), in every reading φ, CP_φ implies PA_φ. This is (I3_φ) of Part I 4.3.
    - General form (G5): given (SR) alone, by targets 1(c) and 3(c).
    - Comparison (C2): AP2 §8.1(d) and PP 2.4 (d_m), through Part I 4.3(a)–(b).

    Lean: D/PhaseA.lean (PhaseA.final, CompressionImpliesPhaseA.stepFlavor, CompressionImpliesPhaseA.assemblyStep); D/Final.lean (PhaseA, CompressionImpliesPhaseA). The library applies it in lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices/NoPatch.lean (no_patch). Route detail: in full, given the cost clauses of targets 9–10.

`Suggested.lean` should state at least:
- targets 1(c) in the cubic form (G1), 4(a), 5(b) (both bounds), 3(c) and 11 (filed form and G5);
- it may add 5(d)(ii), 6(e)(iv) and 7 if the carriers stay small;
- with simple definitions only, restated because a roadmap file cannot import another:
  - derivability, presentations, easy maps and emissions;
  - budgets, accessible maps, queries, amounts and the class (GA);
  - port maps, environments, cuts, sparseness and separator schemes;
  - soups, hosts, fast hosts, phase A, kits, cost gates, slabs, compressions and CP_φ;
  - looms;
  - the classes (SR) and (MS) as propositions;
- no sorry'd data and no `set_option`. The library sets `exponentiation.threshold`; the roadmap file keeps the constants symbolic instead.

## Suppliers

- **The base (roadmap pull request #7807, merge order line 526):** NoPatchRuleByDiagonalization:
  - 1.1–1.4, readings, nearness and its calculus, scales, the bit language;
  - Layer 2 and 2.1, 2.3, port maps, panels, cuts;
  - 3.1, values and pin counts;
  - 3.3–3.5, sockets and balance, kits, configurations, gates, bundle values, slabs, compressions, CP_φ, looms;
  - 4.1 (the names (SR), (GA), (MS) and budgets), 4.2 (PA_φ), 4.3 ((I3_φ), with (a)–(b) for C2).
- **NoPatchRuleByDiagonalizationPartII (package under review, merge order line 549):** 5.1(a)–(c), constancy on the cube, connectedness and limitation of cable assemblies; 4.3 as the route of (SR) (comparison only, G5).
- **NoPatchRuleByDiagonalizationPartIII (design #42363):** 1.2, 2.1–2.2, 4.1(b), 5.1, 6.1, 7.1–7.3 (C3).
- **NoPatchRuleByDiagonalizationPartIV (design #42199):**
  - Layers 1–3 (rules, presentations, arithmetic with costs; 2.2, 3.3–3.5);
  - Layer 4 (emissions; 4.2 single entries and dense emissions);
  - 6.4 (the slab theorem);
  - 8.1–8.2 (the order of monomials and the library's procedure for budget inequalities).
- **NoPatchRuleByDiagonalizationPartV (design #42238):** 0.1, the budgets of the presentations of pins, headers, cables and arguments.
- **NoPatchRuleByDiagonalizationPartVII (design #42239):** 0.1 ((M1)–(M5), (M3) in particular), 1.1 and 1.3, configurations of kits.
- **NoPatchRuleByDiagonalizationPartVIII (design #42364):** 0.1, environment sockets over any alphabet (C4).

  This roadmap goes after all of these.
- **Earlier in the merge order (open roadmap pull requests):**
  - ArithmeticTensorPricesPartII (#6991, line 521) §8.1: soups, hosts, their smallness and fastness of types A and B, through Part I; (d) for comparison (C2).
  - PlanarPricesInPositiveCharacteristic (#7654, line 524): 2.2, environments, tests, amounts, cuts, separator schemes and the classes (b), (f), (g); 2.4 (d_m) for comparison (C2).
- **Mathlib (confirmed at the pin):**
  - `SimpleGraph.Connected.card_vert_le_card_edgeSet_add_one` (Mathlib/Combinatorics/SimpleGraph/Acyclic.lean), for §5(b);
  - `Finsupp`, for G2;
  - `Multiset`, `finsum`, `Nat.clog`, `Fintype.card_fun` and `Function.Injective`.
- **Tau Ceti:** nothing used directly. The hypercube enters through Part II 5.1.

## Consumers

| Part | Cites |
| --- | --- |
| X (#40922), phase B and the final statements | §§1(c) and 3(c), the classes (GA) and (MS), in its §10; §4(a), the lemma on socket charges, in its §6; §4(b) at k = 1 in a cost clause; §11, (I3_φ), in its §10 |
| I (#7807) | names (GA), (MS) and (I3_φ) in 4.1 and 4.3, and the regularity of looms in 3.5, as planned for this part |

Through Part X's assembly, this part enters the failure of the patch rule in every reading (Part I 5.2). That failure reaches the end goals of Part I's Summary through PP 2.5 and AP2 §8.1. PP 2.2(f)–(g), PP 2.4 (d_m) and AP2 §8.1(d) state the statements proved here with outlines or locators only (Part I 4.3(b)).

## Sources

- **OAI26lib.** OpenAI, the Lean 4 library of the authors' repository openai/math, commit 25d68c0 (the merge of the December 19, 2026 update the filing names).
  - Folders: lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal and lean/OAI/AlgebraicGeometry/FunctionFieldBSD/SpectralPrices.
  - Licence class `author-page`, certified, Apache-2.0. Machine-written and unrefereed; consulted as text, not built.
  - The same key, commit and licence are recorded for Part I, Parts II–VIII and PP. Recorded in `packages/NoPatchRuleByDiagonalizationPartIX/sources.toml`.
  - Files read for the triage, all through the sources service at that commit:
    - restated: SeparatorGraded, SeparatorNumeric, SeparatorFast, SeparatorMeso, MesoSpec, SocketCharge, PhaseALoom, PhaseABus, PhaseAWeave, PhaseA, PhaseALoomHost and PhaseASpeed, in full;
    - for the cited lines: DSLArithmetic, SeparatorSpec, HostCodec, DiskCable, GrammarSocket, SeparatorConstruction and Final;
    - the final statement: FunctionFieldBSD/SpectralPrices/NoPatch.lean.

    Every line anchor of the filed Source lines agrees there (report).
- **No book or paper is cited**, as filed.
- Every text is legally readable. No `needs-references.toml` request is made.

## Risks

1. **Suppliers are unfinished.**
   - Part I is a roadmap pull request, and Part II's package is under review.
   - The designs of Parts III, IV, V, VII and VIII are submitted and under review, so their ids may move.
   - The design of this part must read each at its head (C1) and follow the board's citation form for a supplier that is only a board design.
2. **Merge order.** This roadmap must come after AP2 (line 521), PP (524), Part I (526), Part II (549), and Parts III, IV, V, VII and VIII, none of which is ordered yet. It comes before Part X. It does not depend on Part VI.
3. **Outlines in the headline.** PA_φ asks for soups fast of type A. The fastness clauses of §§9–10 compose Part IV's rules and are outlines in the library's order, as filed (T2). So (I3_φ) has a complete route only "given the cost clauses".
   - C6 removes the arithmetic half of this risk: the 29 inequalities that close them become exact statements with complete routes.
   - Twenty-five of them are reconstructions of goals the library leaves implicit, so a reviewer may ask for each form; the design should give the cost formula each one closes.
4. **Ownership drift.**
   - With Part III (C3): the filing restates the definitions of the tests in its own words inside §2's routes.
   - With Part VIII (C4): environment sockets.
   - With Part IV (C5): the word "grade".
5. **`Suggested.lean` size.** Target 11 needs the vocabulary of Part I 1.4–4.3 and the classes (SR) and (MS) as propositions, all restated as simple definitions. Elaboration cost and fidelity to Part I's and PP's wording are the formalisation risks. None of the carriers needs sorry'd data, and the large constants stay symbolic.
6. **Source quality.** The library is machine-written, unrefereed and not pinned; only the commit fixes it.
   - Every route outside the cost clauses is written in full in the filing.
   - The triage re-derived the budgets M1–M8, L1–L2 and A1–A6, the ledger of §2(b)(ii), and the routes of §4(c) and §5(b) by hand, and found them correct (report).
