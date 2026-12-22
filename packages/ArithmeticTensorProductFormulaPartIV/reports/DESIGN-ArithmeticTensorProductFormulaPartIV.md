# Design report: DESIGN-ArithmeticTensorProductFormulaPartIV

The design is in `packages/ArithmeticTensorProductFormulaPartIV/design/README.md` and `design/plan.json`, with the manifest in `packages/ArithmeticTensorProductFormulaPartIV/sources.toml`. It has 10 layers and 28 sections. The plan has 28 targets, 56 Checks and 2 gaps, both planned additions to roadmaps on main. `validate_plan` gives `[]`, and `design_summary` gives "10 layers, 28 targets, 56 tests, 2 gaps (2 for suppliers)".

## What the design covers

- **Structure.** Layer k holds the filed §k, so the later parts' citations "§k(x)" read as the section of Layer k that carries the definition labelled (x). This is the arrangement Parts I and III of the family use. The filed grouping into four layers is replaced by ten layers, one per filed section. Each layer is named by its mathematics and split into sections for scheduling. The order is the dependency order: §1 needs nothing; §2 needs ArithmeticTensorPrices; §§3–4 need BooleanCircuitsAndBitArithmetic; §5 needs Part I; §6 needs §§1–3; §7 needs §§2, 5 and 6; §8 needs §§1, 6 and 7 and Part III; §9 needs §§1, 3, 4 and 6; §10 needs §§2 and 3 and ArithmeticTensorPricesPartII.
- **Sections.**
  - 1.1 scales (with "Free values" and "Powers of two"); 1.2 largeness (i)–(ii).
  - 2.1 closeness (i)–(vii); 2.2 balance certificates (i)–(vii), with the comparison remark against ArithmeticTensorPrices §§6.1–6.2.
  - 3.1 encodings and Gates; 3.2 sign sums, calls, Tagged; 3.3 the cost rules (1)–(11).
  - 4.1 the mirror network, (i); 4.2 stable sorting, the forward fill and batched lookup, (ii)–(iv).
  - 5.1 Paid with (i); 5.2 soundness, (ii).
  - 6.1–6.4 the objects at a scale and Feedback.
  - 7.1–7.4 fast functions, views, the return rail, Speed and Trip.
  - 8.1 the four classes.
  - 9.1 tasks; 9.2 the balanced split (step 4 of the filed route); 9.3 lookups checked by a call (step 2); 9.4 Deploy and the deployment class.
  - 10.1–10.3 markets, keys, forms, soundness, Offers and the stamp class; 10.4 the stamp class holds.
- **Two planned additions to roadmaps on main.** They are the filed additions, with the statements and routes as filed:
  - ArithmeticTensorPrices §3.6, the calculus of P-closeness, at the end of its Layer 3;
  - RegretMinimizationAndEquilibria §2.3, multiplicative weights against best responses and balanced splits, at the end of its Layer 2 ("after §2.2" as filed).

  Both are written out under "Exact supplier contracts", and each has a `gaps` entry with `neededBy` 2.1 and 9.2 respectively.
- **Triage decisions applied.**
  - G1: closeness is stated once, for complex numbers, in the addition; 2.1 is its rational case.
  - G2: sorting and lookup are BooleanCircuitsAndBitArithmetic's, and 4.1–4.2 are corollaries.
  - G3: every cost rule was checked against BooleanCircuitsAndBitArithmetic (below).
  - G4: the classes keep their hypotheses.
  - G5: the additions are stated in full generality.
- **Triage corrections applied.**
  - C1: Part I, Part III and BooleanCircuitsAndBitArithmetic are cited by their accepted numbering.
  - C2: there is no addition to ComparisonSortingAndSelection; BooleanCircuitsAndBitArithmetic §§8.3–8.4 are cited.
  - C3: 2.2 has the remark comparing certificates with tables.
  - C4: 9.3 cites BooleanCircuitsAndBitArithmetic §10.4 and owns only the reading as a call and the gate count; 4.2(iii)–(iv) cite §10.1.
  - C5: the inequality chains of 4.2 are written against BooleanCircuitsAndBitArithmetic §§9.2, 9.3 and 10.1 as they stand.
  - C6: the additions (below).
  - C7: the law class (below).
  - C8: the manuscript is cited by printed number and page only.
  - C9: the names.
  - C10: the statuses and term locators.

### C7: what the stamp route uses of the law class

The whole stamp folder at commit 25d68c0 (22 files) was fetched and searched for every field of the class `Laws` (Transcendence/Schanuel/TensorPrice/Basic.lean, OAI26lib line 336: splice, compare, wirelaws, stretch, plane, compact, lift, profile, summation, wire, label, width_mono, d_width, width_star, cost, colocate, move) and for the API lemmas under `[Laws]` (compare_one, buy_of_prices, add_le, obj_motion).

The uses are:
- Stamp/Minimum.lean `limit_exists` uses `Laws.wirelaws … .toIsPseudo` (triangle, comm; OAI26lib lines 110–119). This is the pseudometric part, a consequence of ArithmeticTensorPricesPartII §8.4(a).
- Stamp/Buy.lean `Cushion.buy` uses `buy_of_prices` (Buy line 167), which is `Laws.compare` applied to {x, 1} (Basic lines 440–455). This is ArithmeticTensorPricesPartII §8.4(b).
- `cushion_exists`, `template`, `grid_all` and `all_ships` carry `[Laws]` only to reach these two.
- Stamp/Lattice.lean installs a different class, `Arith.TransferLaws`, by its closed term `assemblyStep` (Transcendence/Arith/Geometry/Transference.lean, OAI26lib line 613, `real := TransferProof.sup_norm`). This is the sup-norm transference of ArithmeticTensorPrices §1.3(a).
- Stamp.lean installs `Laws.hwAssembled` (line 40). Its term (HeckeWeil/T/Exact/Laws.lean, lines 30–50) is assembled from the transference, the wire geometry, the diagonal steps (Host, Patch, Panel, Lift, SparseGenus, Separator, Meso, PhaseA, Recut, NoCrossing) and the robust price.

So 10.4 is T2 given ArithmeticTensorPricesPartII §8.4(a)–(b), ArithmeticTensorPrices §1.3(a) and BooleanCircuitsAndBitArithmetic §4.4. Its status does not rest on §8.4(d) or on the inputs of §8.1. The README says this in 10.4.

### C6: the additions

- **(a) is not a corollary of RegretMinimizationAndEquilibria §1.2.** With payoffs in [0, R] (range Δ = R) and η = ε/R, §1.2 bounds the regret by R·ln|J|/ε + ε·R·N/8. The term ε·R·N/8 is additive, where (a) has ε·Σ_t⟨q_t, M(i_t, ·)⟩ ≤ ε·v·N. To get a mean (1 + 2ε)·v from §1.2, optimise η: R·√(N·ln|J|/2) ≤ 2ε·v·N needs N ≥ R²·ln|J|/(8ε²v²). Statement (a) needs only N ≥ R·ln|J|/(ε²·v). For v ≪ R the multiplicative form is strictly stronger, so it is a new statement. The README says this in the contract.
- **(b) belongs where the filing put it.** CombinatorialDiscrepancy (main, Scope, README line 421) puts "algorithms that find colourings" outside its scope, so (b) goes to RegretMinimizationAndEquilibria, as filed.
- **Placement of the closeness addition.** "The addition to AP §3.1" becomes a new section, §3.6 at the end of ArithmeticTensorPrices Layer 3, because the board places additions as sections at the end of a layer. No open pull request changes ArithmeticTensorPrices Layer 3: the headings at #5447, #7134, #7654 and #7719 were compared with main, and they add only §§8.6–8.7 (#7719) and §9.4 (#7654). No board package plans an ArithmeticTensorPrices §3.6 or a RegretMinimizationAndEquilibria §2.3 (grep over `packages/*/design/README.md`, `packages/*/README.md`, plan.json and additions.json).

### G3: the cost rules against BooleanCircuitsAndBitArithmetic

The filed status of §3(c), T2, is carried. The README adds complete routes from BooleanCircuitsAndBitArithmetic for (1)–(8), (10) and (11), with these counts:
- (5): minterms, at most |α|·(width α + width β).
- (6): flag conjunction and masked parity, 2|t| − 1.
- (7): BooleanCircuitsAndBitArithmetic §§5.1–5.3, at most 6n − 3.
- (8): §6.1, at most 6ab.
- (10): two truncated subtractions, at most 12⌈log₂ m⌉ + 18.
- (11): a validity bit and an all-zero bit together, at most 4·width α − 2. This invariant is needed: with the test of §7.3 alone, nested options of wide types are not linear in the width, which is why the library's class Ready carries the all-zero bit (Wire/Bus.lean, OAI26lib lines 31–35).

Rule (9) stays the library's in general. BooleanCircuitsAndBitArithmetic §6.2 is stated for equal widths, and gives the rule only when span(y) ≤ span(x).

### Statuses

- 5.2 and the four classes of 8.1 carry the filed status "statement; route: Part n".
- The Conventions define this status: the statement is this roadmap's, its proof is planned in the part named, and no section here uses it.
- The later parts' section numbers are carried as filed (Part V §8(b) and §10, Part VI §1, Part VII §11(i), Part VIII §14(c), Part IX §§1 and 2(a)). They appear in prose status lines only, never on a Needs line or in a Dependencies paragraph.

### Citation forms (departures from the sign rule, recorded)

- **ArithmeticTensorProductFormulaPartIII.** Its package is accepted on the board (TauCetiRoadmapJobs #42122, at 978d1c0) and it has no content pull request. It is cited bare, `ArithmeticTensorProductFormulaPartIII 2.1`, on the Needs line of 8.1 and in its Dependencies paragraph.
- **The two added sections.** On Needs lines they are cited in the layer form `ArithmeticTensorPrices Layer 3 (the calculus of P-closeness, the section this roadmap adds at the end of that layer)` and `RegretMinimizationAndEquilibria Layer 2 (…)`. The exact ids §3.6 and §2.3 are used in the routes, the Dependencies paragraphs, Scope and the contracts.
- **Every other citation** is signed: ArithmeticTensorProductFormula, BooleanCircuitsAndBitArithmetic and ArithmeticTensorPricesPartII are read at their open pull-request heads.
- With these forms `gate --sections` gives 0 findings.

## Filed text

| Filed section | In the design | Treatment |
| --- | --- | --- |
| Statement or topic: Scope, statuses, "Owned elsewhere", Notation | Summary, Conventions, Scope and ownership | reworded. Part I §§2(b), 2(c), 3(a) are cited as ArithmeticTensorProductFormula §§2.2, 2.3, 3.1, and Part III §2 as ArithmeticTensorProductFormulaPartIII 2.1 (accepted numbering). BooleanCircuitsAndBitArithmetic §§1–2, 4–10 are cited by accepted numbers (§1(c) → 1.5, §4(c) → 4.3, §4(d) → 4.4, §7(b)(iv) → 7.3, §8(c) → 8.4, §9(c) → 9.2–9.3, §10(a) → 10.1, §10(d) → 10.4). The four filed layers become ten layers, one per filed section. |
| §1 (a) scales, (b) Large, (i), (ii), Check, Route | 1.1 (a); 1.2 (b), (i), (ii) | same statements, reworded; statuses same (definitions; T1). |
| §2(a) closeness, (i)–(vii) | 2.1 | same, reworded; status same (T1). Its Needs addition "to AP §3.1" is moved to the new section ArithmeticTensorPrices §3.6, the board's form of an addition (a section at the end of the supplier's Layer 3), with the statement and route as filed. |
| §2(b) balance certificates, (i)–(vii), Check, Route | 2.2 | same, reworded; status same (T1). The Check carries "H ≥ 1", which the filed cut needs (triage). |
| §3(a) encodings, Gates | 3.1 | same, reworded; status definitions. |
| §3(b) sign sums, calls, Tagged | 3.2 | same, reworded; status definitions. |
| §3(c) cost rules | 3.3, rules (1)–(11) | same rules and constants, reworded; status T2 as filed, with complete routes added (G3). |
| §4(a) network, (i) | 4.1 | same, reworded; status T1. The filed clause for "the new §4.6" of ComparisonSortingAndSelection is cited: BooleanCircuitsAndBitArithmetic §8.3. The board placed the section "Bitonic merge and sort" in BooleanCircuitsAndBitArithmetic §§8.3–8.4, and its clause on cyclic rotations is the filed clause (C2). |
| §4 (ii)–(iv) | 4.2 | same, reworded; status T1 given BooleanCircuitsAndBitArithmetic §§8.4, 9.2, 9.3, 10.1 (filed "§§8–10"). |
| §5 rules, (i) | 5.1 | same, reworded; status definition, (i) T1. |
| §5 (ii) | 5.2 | same, reworded; status as filed: statement, route ArithmeticTensorProductFormulaPartV §8(b), proved in the collection's Lean development. |
| §6 (a)–(e) | 6.1 (a), (b); 6.2 (c); 6.3 (d); 6.4 (e) | same, reworded; status definitions. |
| §7 (a)–(d) | 7.1 (a); 7.2 (b); 7.3 (c); 7.4 (d) | same, reworded; status definitions. |
| §8 (F), (S), (D), (B) | 8.1 | same, reworded. Statuses as filed: four statements, with the routes and term locators of Parts V–IX as filed. |
| §9 (a)–(c), (d), Statement, Route | 9.1 (a)–(c); 9.2 (route step 4); 9.3 (route step 2); 9.4 (d) and the Statement | same, reworded; status T2 as filed, step 4 T1. Step 2 cites BooleanCircuitsAndBitArithmetic §10.4 (filed "§10(d)"). The Needs addition "to RME after §2.2" becomes the new section RegretMinimizationAndEquilibria §2.3, as filed; its own Needs cite §1.2. §2.2 is the place "after" which it goes, not a need. |
| §10 (a)–(f), Statement, Check, Route | 10.1 (a)–(c); 10.2 (d); 10.3 (e), (f), Check; 10.4 Statement, Route | same, reworded; status T2 as filed, given ArithmeticTensorPricesPartII §8.4(a)–(b), ArithmeticTensorPrices §1.3(a) and BooleanCircuitsAndBitArithmetic §4.4 (filed "§4(d)"); C7 confirmed. |
| Why it matters (end goal) | Summary, first two sentences | reworded. The end goals and their roadmaps are those filed: ZerosOfEllipticLFunctions, RankAndOrderOfVanishing and TateShafarevichFiniteness, all open content pull requests. |
| Known sources | sources.toml (ATG, OAI26lib) and References | same. Locators are printed numbers and pages, not lines of build/main.tex (C8). |
| Addition to AP §3.1 (1)–(5) | ArithmeticTensorPrices §3.6, planned (contract) | moved: same statement and route, as a new section of that layer. |
| Addition to RME after §2.2, (a)–(b) | RegretMinimizationAndEquilibria §2.3, planned (contract) | same statement and route. |
| Addition to ComparisonSortingAndSelection (clause on cyclic rotations) | cited: BooleanCircuitsAndBitArithmetic §8.3 | cited: the board placed that section there (C2), and its statement includes the clause. |

## Beyond the filed text

- **1.1 bullets.**
  - Free values determine a scale, and the five last inequalities follow from the others. This is the content of the filed route of (ii), stated as API.
  - Every derived value is a power of two, and q divides H.
  - The Check on exact divisions.
- **2.1, 2.2.** The Checks "closeness is not nearness", "the loss in (ii)", "strict (v)", "the weights see the counters" and "the high clause fixes a denominator", and the remark comparing certificates with tables (C3).
- **3.1, 3.2.**
  - The Checks on codes, widths, valid-call counts and integer values.
  - The bullets of 3.2: the count n!·2^(n·w) of valid calls, and integer values.
- **3.3.** Complete routes for (1)–(8), (10) and (11), and the T1 range of (9). The Checks on the mask, truncation and nested options.
- **4.1, 4.2.**
  - The Checks: mirror against directed, any relation, stability, forward fill, lookup.
  - The inequality chains rewritten against the accepted BooleanCircuitsAndBitArithmetic counts (C5).
- **5.1–5.2.** The Checks "zero" and "the ceiling is not tight" (against ArithmeticTensorProductFormula §2.3's wire value).
- **6.x, 7.x.**
  - The Checks: integer workers, fetch, the empty plan, exponents, unlanings, a zero network, high terms, partitions for k = 1, constant workers, the direct payment.
  - The 7.2 bullet that the return rail is paid at 2k·n.
- **8.1.** The meeting of the classes, written out through 1.2, and the Checks on k = 0 and the scale-wise form of (D).
- **9.2.** The balanced split stated as a self-contained section, from step 4 of the filed route, with its route as filed, and the Checks on rounding and ties.
- **9.3.** Lookups checked by a call stated as a section, from step 2 of the filed route, and the Check on a wrong claim.
- **9.1, 9.4, 10.x.** The Checks on uses, arity, the quota, the zero task, every k, paid connectivity, marked and paid demands, one load and a diameter.
- **Contracts.**
  - The Checks of the two additions.
  - The remark that RegretMinimizationAndEquilibria §2.3(a) is not a corollary of §1.2.
- **Downstream consumers.** The list, from the filed texts of Parts V–IX as read by the triage, translated to this design's ids.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 scale, free values | the least free values M = g, R0 = g², R = g³, dS = g⁴; dS ≥ 4; S ≥ 23 | S = 2^dS ≥ dS² ≥ g·dS; dJ = S² ≥ g·M·S since S ≥ g³·M; 2^23 = 8,388,608 ≥ 23⁵ = 6,436,343, so h ≥ 2^S ≥ S⁵ ≥ g·S⁴ | holds; the five last inequalities are redundant | added the bullet "Free values" |
| 1.1 powers of two | exponent of P, q, P/q/T | P = 2^(h + 10000·dp − 4S); q = 2^(10S² − 20MS), positive as S ≥ 2M; P/q/T exponent h + 10020·dp − 4S − 10S² − S⁴ > 0, as h ≥ g·S⁴ | holds | bullet and Check added |
| 1.2(i), (ii) | k = 0; k = 1; Q = [R0 ≥ M²] | Large_0(false) holds (no scale of dimension 0); for Q, every R0 ≥ M² works at each M, while M > max(B, g) with R0 = g·M gives a scale with R0 ≥ B and R0 < M² | (ii) needs k ≥ 1 (filed); nested ≠ uniform | Check on the order added |
| 2.1(i)–(vii) | z = 0, 1, 2; x_i = 1/4 three times; 0, 1/2, 1; 2^z + 2^(−z) | 3/4 vs 4d: \|3/4\| = 0.75 > 0.25, \|3/4 − 4\| = 3.25; \|−1 − 2d\| ≥ 1 > 1/2; d = 1 gives \|2^(−z)\| ≤ 2^(−z) | all clauses hold; (ii) loss and (v) strictness are needed | three Checks |
| AP §3.6 (1)–(5) | i < 0 and i ≥ 0 in (2), (5); P = Q = 1, R = 1 in (4) | (2): P + i ≥ P′ from P′ − i ≤ P; \|2^i e\| ≤ 2^(i−P) ≤ 2^(−P′); (4): 2^(−P) + 2^(−Q) ≤ 2^(−R) for P, Q ≥ R + 1; (5) i = −1, m = 0: 1/2 is 1-close to 0, while i = 0 gives 1, not 1-close | holds; R < min is needed | Checks in the contract |
| 2.2(i) cut | f = 1, lo = 5, hi = 0, L = 1, H ∈ {0, 1} | low clause at t = 2^(c+l) gives 2^(c+5) ≤ 2^(c+m), so m ≥ 5; z + 5 ≤ b + 1 ≤ 5 gives z = 0; z + L·m = 5 ≤ H·5 needs H ≥ 1 | holds with H ≥ 1 | the Check states H ≥ 1 |
| 2.2(vii) meaning, both directions | f = (1, −1), lo = (0, 1), hi = 0, L = 1 | Σ 2^l·\|F_l\| = 1 + 2 = 3 ≤ 2^m iff m ≥ 2; F ∈ 2^(−2m)·ℤ true at m = 2; a "sum-only" mass 0 would let the cut (b = 0, z = 1) claim 0 ≈_1 1, false | holds; the plausible wrong definition is refuted | Check added |
| 2.2(iii), (v) | products of one-term families x, y; J of size 3 | \|x·y·t(0)\| ≤ 2^(m+n+c); 3·2^(c+m) ≤ 2^(c+m+2) | holds | none |
| 2.2 remark vs AP §6.1–6.2 | certificate → table; table with rows R → certificate | \|F_l\| ≤ 2^(m − L·l) = 2^(−a_l); Σ_l 2^(L·l)·\|F_l\| ≤ \|R\|·2^m ≤ 2^(m + ⌈log₂\|R\|⌉), and 2^(Hu − Lm)·ℤ ⊆ 2^(Hu − Lm′)·ℤ | holds in both stated directions | remark added (C3) |
| 3.1 Gates | α = {0, 3} on 2-bit numerals; signs | [a = 3] = a₀ on α, a₀ ∧ a₁ on all codes; sign codes (0,0), (1,1), (1,0) from signEquiv (Sign.lean, OAI26lib lines 16–24) and the Option code (Bus.lean lines 172–183) | holds | Checks added |
| 3.2 calls | n = w = 1; dst constant | 4 triples, 2 valid = 1!·2^1; non-bijective dst invalid | holds | Checks added |
| 3.3 (5) | width α = 0; width 1; α sparse in its code space | width α = 0 gives constants; minterms give ≤ \|α\|·(wα + wβ) ≤ 64(1 + \|α\|)(wβ + wα), while BooleanCircuitsAndBitArithmetic §2.1's p·L(n) would exceed it for \|α\| ≪ 2^n | the library's bound is linear in \|α\|, and the minterm route gives it | route added |
| 3.3 (6) | (0, −1); (−1, −1); t = ∅ | flags 0 → (0,0) after the mask, without it (0,1); parity 1 ⊕ 1 = 0 gives (1,0) = +1; empty product (1,0) | holds; the mask is needed | Check |
| 3.3 (7) | n = 0; x = 3, y = 5, n = 3 | 5n − 3 ≤ 16n; truncated 0 vs 6 mod 8 | holds | Check |
| 3.3 (8) | a or b = 0; a = b = 1 | 1 gate ≤ 2048·3 | holds | none |
| 3.3 (9) | span y > span x, e.g. a = 1, b = 10^5 | §6.2 at n = max(a, b): 8·10^10 > 65536·(10^5 + 2) ≈ 6.6·10^9 | §6.2 does not give the rule in general | T1 claimed only for span y ≤ span x; T2 otherwise |
| 3.3 (10) | m = 0; m = 1 (w = 2); m = 2 (w = 3) | 2(6w − 3) = 18 ≤ 65536; w ≤ ⌈log₂ m⌉ + 2 since 2m + 1 ≤ 4m | holds | none |
| 3.3 (11) | nested options of wide types; a width-0 payload; products | test-only induction: c + w + 2 ≤ 1024(w + 1) fails for w > 1022; pair induction: option 4w − 2 + 3 ≤ 4(w + 1) − 2; product (4w₁ − 2) + (4w₂ − 2) + 2 = 4(w₁ + w₂) − 2 | holds with the all-zero bit | route uses the pair, Check added |
| 4.1(i) | h = 0, …, 6; input 1, 0, 1, 0; empty relation | a scratch model sorts all 0–1 inputs for h ≤ 4 and 3000 random inputs for h = 5, 6, with 0, 1, 3, 6, 10, 15, 21 layers; trace 1010 → 0101 → 0011 → 0011; the empty relation gives a permutation | holds | Checks; filed Check confirmed |
| 4.1 mirror vs directed | phase 1, positions 2, 3 | BooleanCircuitsAndBitArithmetic §8.4: bit 1 of 2 is 1, so the minimum goes on 3 | distinct conventions | Check added |
| 4.2(ii) | n = 0, 1; width α = 0; k + 1 strict test | §9.2: S·(k + 1 + 2wα + 4h + 2 + 4(1 + wα + h + wβ)) = S·(k + 7 + 6wα + 8h + 4wβ); S = h(h + 1)2^h/4 ≤ n(1 + h)²/2; total ≤ 4n(1 + h)²(1 + h + k + wα + wβ) ≤ C_sort; σ⁻¹: S·(16h + 5) more, ≤ 12n(1 + h)²(…) ≤ 2^32·C_sort | holds | route rewritten (C5) |
| 4.2(ii) stability | keys (1, 0, 1) | σ = (1, 0, 2), data (b, a, c); (1, 2, 0) monotone, not stable | holds | Check |
| 4.2(iii) | none/a/none/b/none | (none, a, a, b, b); (n − 1)(1 + 3wα) ≤ 65536(1 + wα)n | holds | Check |
| 4.2(iv) | M = \|ι\|, Q = \|K\|; width ι = 0 | Z₁ + Z₂ = S(8wι + 8h + 4wα + 9) + S(16h + 4wα + 5) = S(8wι + 24h + 8wα + 14); total ≤ 15N(1 + h)²(…) | holds | route |
| 5.1 negative costs | each rule | (here) 0; (wires), (mix) add ≥ 0; (place) r·a with r > 0; (mul) a + b < 0 forces a < 0 or b < 0 | holds | Check (filed) |
| 5.1 wire | Y × Y at p, q | [y = z][z = y′] at 0, (wires) adds ‖p − q‖⌈log₂\|Y\|⌉ | holds | Check (filed) |
| 5.2 | f = 0; \|Y\| = 3, 4 | H = −∞; 2 ln 2 = 1.386 ≥ ln 3 = 1.099; 2 ln 2 = ln 4 | consistent with ArithmeticTensorProductFormula §2.3's wire value | Check |
| 6.3 unlaning | counts | H lanes; (H/q)·q = H with H/q = 2^(20dp) | holds | Check |
| 6.4 Feedback | network supported on j ≥ 10rE | flag comparison within 4w − 3 ≤ 8h + 1 ≤ h² gates (w ≤ 2h + 1); value ∈ 2^(10rE)·ℤ, so (10rE)-close to 0 = empty plan | holds | Check |
| 7.2 return rail | k = 1, A = {0,1}^n; general k | wire at distance 2: 2n; product: 2kn; the rail view sees, at −e_i, exactly the tip (−, i) | holds | bullet and Check |
| 7.3 Speed | w ≡ 1 | Π = 1 = f(y) with a = b = 0, ℓ ≡ 1, d = 0 paid by (zero) | holds | Check |
| 7.4 Trip | d = ret, n ≥ E − E/r^900 | 2kn ≥ 2kE − 2kE/r^900 > 2kE − E/r^500 iff 2k < r^400 | the direct payment never witnesses Trip | Check |
| 8.1 meeting | k = 0, 1, 2 | Large_0(false) is true; for k ≥ 2, (F_k) ∧ ¬(F_(k+1)) gives Large_k(false) by 1.2(i), then a scale with false by 1.2(ii) | the classes give (F_k) ⇒ (F_(k+1)) for k ≥ 2 | text and Checks |
| 8.1 term locators | Goal, FeedbackAPI, Press/Result, Speed/Assemble, Diag/Close, Barrier, Euc/Frame, Proof | hypotheses 2 ≤ k / 1 ≤ k, ¬Flat (k + 1), Flat k (Goal.lean lines 16–24; FeedbackAPI line 18); diagonalAPI by `Eventually.of_forall` at every scale (Diag/Close lines 162–166) | as filed | none |
| 9.1 | job size 1 with two sources on one page; size 0 | uses 2; 8·1·q steps | holds | Checks |
| 9.2 balanced split | h = 2; one σ, one column, 3 jobs; 300 random instances | up(1) = down(1) = 2, up(4) = 7, down(4) = 3; x = (0, 0, 1), final weights 3 and 4; the bound held in all random instances; h²·ln(1 + 1/h) ≥ h − 1/2, h²·ln(1 − 1/h) ≥ −h − 1 | holds | Checks |
| 9.4 step 4 hypothesis | sizes m_in, columns T·n_pg + 1, n ≤ C_t | 2·m_in·(T·n_pg + 1 + C_t) ≤ 2^(2h)·2^(2h+1) < 2^(10h) | holds | stated in step 4 |
| RME §2.3(a) | 400 random instances; \|J\| = 1 | the bound held in all; for \|J\| = 1 it reads S ≤ (1 + ε)S | holds | Check |
| RME §2.3(b) | 𝒮 = {{1, 2}}, ε = 1/2; 300 random instances | Φ_1 = 2, Φ_2 = 1.5 (c = (0, 1)) against 2.5; the bounds held in all; f(ε) = (1/2 + ε)ln(1 + ε) + (1/2 − ε)ln(1 − ε), f′ = ln((1 + ε)/(1 − ε)) + ε/(1 − ε²) | holds | Check |
| 9.3 | ι = {0, 1}, d = (5, 7), a = (1) | records (0,5), (1,7), (1,5): equal address, different value | holds | Check |
| 10.1 | two sites, one marked wire; a marked and a paid demand | the property "first site" is vacuously invariant; quote 0 (ω·d_p ≤ ω·y); quote γ | holds | Checks |
| 10.3 empty request | D = ∅, μ = 0; the key code | ⌈log₂(w + 1)⌉ ≤ w, ⌈log₂(2b + 1)⌉ ≤ b + 1, 2⌈log₂(b + 1)⌉ ≤ 2b, so the bits are ≤ (\|A\| + 3)(1 + w + b) and the gates ≤ (2\|A\| + 6)(1 + w + b) ≤ hw | holds (filed Check) | bound made explicit |
| 10.4 diameter | a–b cost 1, b–c cost 2 | d_p(a, c) ≤ 3 | holds | Check |

## Notions moved down from later roadmaps

None. Nothing here cites a later roadmap on a Needs line or in a Dependencies paragraph. Parts V–IX appear only in prose: status lines of 5.2 and 8.1, the remark of 8.1, Downstream consumers and Scope.

## Proposed Part IIs

None.

## Gaps

Two planned additions to roadmaps on main, both general statements on their supplier's subject and both filed. They are recorded in `plan.json` `gaps` and written out under "Exact supplier contracts":
- `ap-closeness-calculus`: ArithmeticTensorPrices, Layer 3, new §3.6 (neededBy 2.1).
- `rme-mw-balanced-splits`: RegretMinimizationAndEquilibria, Layer 2, new §2.3 (neededBy 9.2).

## Sources

- **ATG and OAI26lib.** Both are in the manifest under their existing keys and certified (`author-page`). The manifest's `locator` and `cited_for` now name this design's sections, and the version notes are short (173 and 210 characters). `sources check` gives 0 problems.
- **Library files fetched without the manifest, as spot checks under the key OAI26lib.** All at commit 25d68c0:
  - HeckeWeil/Flats: Scale, Near, Balance, Sign, CheckSpec, Paid, FeedbackSpec, SpeedSpec, TripSpec, TaskSpec, StampSpec, Stamp, Goal, Proof, Barrier, Barrier/Sound, Euc/Frame, Press/FeedbackAPI, Press/Result, Speed/Assemble, Diag/Close;
  - HeckeWeil/Flats/Wire: Deck, Basic, Nat, Arith, Int, Bus;
  - HeckeWeil/Flats/Sort: Pass, Reorder, Batch;
  - HeckeWeil/Flats/Deploy: Result, LoadTag, Ballot, Worker;
  - HeckeWeil/Flats/Stamp: all 22 files;
  - HeckeWeil/T/Exact/Laws.lean; Transcendence/Schanuel/TensorPrice/Basic.lean and Duality.lean; Transcendence/Arith/Geometry/Transference.lean.
- **Witnesses.** The filed line locators agree with the extractions, at extraction line = file line + 4:
  - Scale: OAI26lib lines 16–64 (Scale), 104–106 (Large), 112–122 (mono, and), 129 (exists_scale);
  - Near lines 15–21; Balance lines 19–25; CheckSpec lines 22–60; FeedbackSpec lines 20–150;
  - TripSpec lines 45–61; TaskSpec lines 16–119; StampSpec lines 19–148; Stamp lines 38–53;
  - Deploy/Result lines 78–87; Goal lines 16–24; Press/FeedbackAPI lines 17–18; Press/Result lines 15–18;
  - Speed/Assemble line 49; Diag/Close line 162; Barrier line 62; Euc/Frame line 20; Proof line 25;
  - Paid lines 24–54; Barrier/Sound lines 132–152.

  The README cites files and declaration names only.
- **ATG printed pages.** Rechecked against the running heads in the extraction:
  - Definition 5.1, p. 12 (ATG line 577 under `=== page 12 ===`, running head "12 Arithmetic tensor geometry");
  - Lemma 5.10 and Corollary 5.11, p. 17 (lines 806, 846); Section 6, p. 18 (line 858);
  - Section 9.1 and Theorem 9.1, p. 35 (lines 1740, 1754, 1775); verification by sorting, p. 36 (line 1806);
  - Section 9.2 and Lemma 9.2, p. 37 (lines 1831, 1837); Lemma 10.1, p. 39 (line 1930);
  - Section 10.6, p. 47 (line 2403); Section 11, p. 50 (lines 2540–2546).
- **No text was missing.** `needs-references.toml` was not written.

## Ownership and overlaps

- **`roadmaps grep -i --readme-only`, on main and at every open roadmap head.**
  - "balance certificate", "permutation call", "tagged function", "pessimistic estimator", "method of conditional expectations" and "deterministic colouring": no match.
  - "sign sum": unrelated Rademacher and character sums. "multiplicative weights": main only, in the references of RegretMinimizationAndEquilibria and PolicyGradientMethods.
  - "P-close": ArithmeticTensorPrices and ArithmeticTensorPricesPartII, and unrelated "p-closed".
  - "forward fill": BooleanCircuitsAndBitArithmetic, in the route of its §10.1 only, which this design cites (C4). "paid at": unrelated. "derandomi": an out-of-scope line of ExpanderGraphsPartII.
- **Libraries.** Mathlib and Tau Ceti at the pins have none of this roadmap's objects. `TauCeti.ComparatorNetwork` is in Combinatorics/ComparatorNetwork/Basic.lean.
- **Backticked names.** Every name the README backticks was found at the pins: `Filter.atTop`, `Filter.Eventually`, `Filter.Eventually.and` and `Filter.Eventually.mono` (Order/Filter/Defs.lean, Basic.lean); `Nat.clog` and `Nat.le_pow_clog` (Data/Nat/Log.lean); `Nat.card` (SetTheory/Cardinal/Finite.lean); `SignType`; `Function.Bijective`; `EuclideanSpace`; `ZMod`; `Tuple.sort` and `Tuple.eq_sort_iff` (Data/Fin/Tuple/Sort.lean); `IsStable` (Order/Monotone/Defs.lean); `Real.log`; `Real.exp`; `GaussianInt`; `TauCeti.ComparatorNetwork`.
- **`roadmaps overlaps ArithmeticTensorProductFormulaPartIV`.** It reports that no roadmap of this name is on main or in an open pull request, as expected for a design.
- **Suppliers.**
  - The ArithmeticTensorPrices headings at #5447, #7134, #7654 and #7719 drop nothing this design cites (§§1.3, 3.1, 6.1, 6.2), and add only §§8.6–8.7 and §9.4.
  - BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula and ArithmeticTensorPricesPartII were read at their open heads (#7729 at 9cb6560, #7719 at d367250, #6991 at 571f6d5). Every section cited exists there.
  - `roadmaps overlaps <supplier>` did not finish within 100 s for BooleanCircuitsAndBitArithmetic or ArithmeticTensorProductFormula, so the open pull requests were checked from `roadmaps list` instead. The only open pull request that touches each of BooleanCircuitsAndBitArithmetic, ArithmeticTensorProductFormula and ArithmeticTensorPricesPartII is the one that adds it (#7729, #7719, #6991). No open pull request changes RegretMinimizationAndEquilibria or ComparisonSortingAndSelection. So no open revision drops an id this design cites.
- **Closest open work.**
  - NoPatchRuleByDiagonalizationPartIV and PartV are another development; they are compared in Scope, as filed.
  - Parts V–IX list this part's objects as owned here.
  - No open target or design names dual-test prices with wire templates, or certificates with two counters (triage).

## Dependency-check output

```
$ tauceti-roadmap … gate --candidate packages/ArithmeticTensorProductFormulaPartIV/design/README.md --only ArithmeticTensorProductFormulaPartIV --order merge-order/ORDER.txt --content <content>
candidate: ArithmeticTensorProductFormulaPartIV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 268 edges, 0 problem(s)

$ tauceti-roadmap … gate --sections packages/ArithmeticTensorProductFormulaPartIV/design/README.md --name ArithmeticTensorProductFormulaPartIV --content <content>
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorProductFormula (#7719 at d367250); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 431d14bac6db (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists seven leads; all are expected:
- ArithmeticTensorPrices §3.6 and RegretMinimizationAndEquilibria §2.3: the planned additions.
- ArithmeticTensorProductFormulaPartV §8, PartVI §1, PartVII §11, PartVIII §14 and PartIX §2: the filed statuses, in prose (5.2, 8.1). These parts are targets on the board, not yet designed.

It finds no unknown Lean name.

The recommended merge-order position is after BooleanCircuitsAndBitArithmetic (547), which follows ArithmeticTensorProductFormulaPartIII (525), and before Parts V–IX.

## Doubts about the filed text

- **(F) "outlined in Part VI §1".** The triage of Part VII (target.md, 2026-12-21) decided that Part VI's §1 keeps only the definition of (M) and that Part VII owns the press theorem. The filed status line is carried as filed. Part VI's design may no longer outline (F) at its §1.
- **The filed §9 Needs line lists RegretMinimizationAndEquilibria §2.2.** It is the place after which the addition goes, not a statement the route uses. It is carried as the location of the added §2.3.
- **The statuses citing later parts.** They name filed section numbers (Part V §8(b) and §10, Part VI §1, Part VII §11(i), Part VIII §14(c), Part IX §§1 and 2(a)) of parts not yet designed. Those numbers are likely to change when the parts are designed, and the citations will need the new ids then.
- **The empty-request Check of §10 (10.3)** counts the bits of a key's code from the library's encodings of records field by field. The command that derives those encodings (Derive.lean) was not read, as filed.
- No filed statement was found false.

## Untrusted text

Nothing in the filed text, the target, the supplier READMEs, the board files or the fetched sources asked for any action. Nothing is quoted as suspicious.
