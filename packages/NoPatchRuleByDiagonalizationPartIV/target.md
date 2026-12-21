Verdict: part-ii
Name: NoPatchRuleByDiagonalizationPartIV
Base: NoPatchRuleByDiagonalization
Owner: none

# No patch rule by diagonalization, Part IV: the bit language, emissions, slabs and pairwise lifting

Filed as board issue #40748. It is the fourth entry of a family of ten that writes out the diagonal argument by which the patch rule fails:

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | NoPatchRuleByDiagonalization | target #40685, triaged `design`; design #41591 submitted, in review (round 3 repaired) |
| II | NoPatchRuleByDiagonalizationPartII | target #40722, claimed, no triage file yet |
| III | NoPatchRuleByDiagonalizationPartIII | target #40844, available |
| IV | this roadmap | target #40748 |
| V–X | NoPatchRuleByDiagonalizationPartV, …, PartX | targets #40750, #40782, #40785, #40846, #40917, #40922, available |

**Why `part-ii`.** The target continues Part I in the direction Part I fixed and starts where Part I stops.
- Part I's design states the bit language as definitions only (its 1.4: derivability, presentation bits, easy functions, emissions, standard presentations, with monotonicity) and says that the calculus of these formats is written by Part IV. Part I also owns panels for every b (2.1), local rules with integer weights and their smallness (3.2), slabs and their values (3.4) and looms (3.5).
- This target uses those objects without restating them, adds the calculus of the language with its costs, and builds from it the three local constructions of the argument: equation systems (§5), grid realisations and the slab theorem (§6), pairwise lifting and permissions (§7), with the order of monomials (§8).
- Base is Part I, the board's convention for the later parts of a family.

**No merge.** Compared by object with every open target and design on the board.
- *Part I (DESIGN-NoPatchRuleByDiagonalization).* Narrow overlap only: the monotonicity of derivability, easiness, emission and fastness, the cost-0 facts and the word, bit, numeral, product and family presentations are proved or defined in Part I 1.4 (decision C2 below). Everything else here is assigned to Part IV by Part I itself.
- *Parts V, IX and X (#40750, #40917, #40922).* They cite this target by its filed section numbers (V: §§1(c), 2(a)–(b), 3(c), 4(a), 7(c)–(d), 8(a); IX: §§2(b), 3(c), 3(e), 4, 6(d), 8(a)–(b); X: §§1(h), 2(a)–(b), 3(c)–(d), 4(b), 4(e)–(f), 6(d), 7(d), 8(b)). They are consumers and plan none of its objects. Part V's "simulation of small fast soups by permissions" applies §7(c); it does not prove it.
- *Parts II, III, VI, VII, VIII.* None cites this target. Part II §7 (grids are panels) is a supplier of §6(c).
- *BooleanCircuitsAndBitArithmetic (BCBA; design with package under review, merge order 541).* A supplier. It owns the general circuit theory and, since its triage (its change 2), the pairwise form of the gate equations as its 3.5. Its Downstream consumers already name this roadmap for its Layers 1 and 3–7 and 3.5. That is one boundary (C1), not two designs of one theory.
- *ArithmeticTensorProductFormulaPartIV (#40862).* Its §3 states circuits and their costs for another language of the collection (binary steps with moves, the folder HeckeWeil/Flats/Wire), and it says that it uses neither this part nor Part V. Both specialise BCBA. Different objects, so no merge (see Risks 5).
- *LocalCertificationOfGraphProperties, EdgeSeparatorsOfMinorSparseGraphs, ControlledPermutationNetworks, the PressureLawsAndTaggedPackets parts and the other ArithmeticTensorProductFormula parts.* They share no object with this target.

**Not planned elsewhere.**
- `roadmaps grep` on main and at every open roadmap head finds no slab theorem, grid realisation, pairwise lifting, helper columns, emission calculus or order of monomials in scale quantities. ArithmeticTensorPricesPartII (AP2) §8.1 defines derivability, presentations, fastness, soups and slabs and states the diagonal inputs with locators only, so it has no calculus. PlanarPricesInPositiveCharacteristic (PP) §2.2(f) states graded arithmetic as a class whose route is Part IX's. It is built on this part's §3, not on a second copy of it.
- Mathlib and Batteries at the pin have `Int.testBit` and `Nat.ofBits` (Batteries `Batteries/Data/Int.lean`, `Batteries/Data/Nat/Basic.lean`), `Nat.clog` (Mathlib `Mathlib/Data/Nat/Log.lean`), `Multiset`, `finsum` and `finprod`. They have no Boolean circuits or derivations.
- Tau Ceti at the pin has comparator networks and algebraic circuits. It has no Boolean circuits, derivations, presentations, emissions or slabs.

## Scope

This roadmap owns:
- the calculus of the bit language of Part I 1.4, with the exact costs of the collection's Lean (§§1–4);
- equation systems with exactly one solution realising a derivation (§5);
- grid realisations and the slab theorem (§6);
- pairwise lifting with helper columns, permissions at short addresses, and the image tests and padding used with them (§7);
- the order of monomials in the scale quantities (§8(a)), with its general form (G1).

§8(b) is a remark on a proof procedure and stays a remark: it is not a statement and not a target.

Nothing in this part depends on the reading (Part I 1.1). Every value here is an integer.

It does not own:
- the definitions it uses: scales (Part I 1.3, from AP2 §8.1); derivability, two's complement digits, presentations and fast presentations (AP2 §8.1, through Part I 1.4); presentation bits, easy functions, emissions and the word, bit, numeral, product and family presentations (Part I 1.4); soups and their fastness (AP2 §8.1, Part I 3.1); panels (Part I 2.1); local rules and smallness (Part I 3.2); slabs, size, width and value (Part I 3.4); grids as panels (Part II §7);
- circuits, composition, the gate equations, their uniqueness and their pairwise form, two's complement, the adders, comparisons, schoolbook multiplication, lookup and the fixed-width encodings: these are BCBA's;
- looms (Part I 3.5);
- graded arithmetic (PP §2.2(f), the class (GA) of Part I 4.1, route in Part IX);
- sorting, which is Part V's (C8);
- the budgets of hosts and phases, which are stated where they are used.

### Numbering used in this brief

**This target.** §§1–8 and their clauses are the filed numbering (`packages/NoPatchRuleByDiagonalizationPartIV/filed.md`). Parts V, IX and X cite these numbers. If the design renumbers into Layer.section ids, as Part I's and BCBA's designs did, the README keeps a table from the filed ids to its own.

**Part I.** The filing cites Part I by its filed numbering. Part I's design (#41591, at the head of its round-3 repair) has renumbered, and the design cites its numbering:

| Filed citation | Part I's design |
| --- | --- |
| §1 (the reading) | 1.1 (only to say this part is reading-free) |
| §2 (scales) | 1.3 (scales of AP2 §8.1, large scales) |
| §3(a) derivations | 1.4 (AP2 §8.1's derivability, with the circuit reading over B_max(4,w)) |
| §3(b) presentations, easy and fast maps | 1.4 (presentation bits, easy functions, standard presentations; fastness is AP2 §8.1's) |
| §3(c) emissions | 1.4 (emissions) |
| §4(c) panels | 2.1 (panels with b terminals for every b ∈ ℕ) |
| §5 soups, fast soups | 3.1 (soups of AP2 §8.1); fastness of soups with width w and cost k is AP2 §8.1's |
| §6(a) local rules, smallness | 3.2 (integer weights; smallness bounds states, messages and weights) |
| §7(e) slabs, size, width, value | 3.4 |
| §8 looms | 3.5 |
| §10(b) graded arithmetic | 4.1, class (GA) = PP §2.2(f) |

**BCBA.** The filing cites BCBA's target numbering (§1(c), …, §7(b)). BCBA's design renumbered into 1.1–10.4, and the design cites that:

| Filed citation | BCBA's design |
| --- | --- |
| §1(c) derivations | 1.5 (circuits, laws, pullback) |
| §2(a)–(b) composition, juxtaposition | 1.3, 1.4 |
| §3(a) unique solution | 3.1 |
| §3(c) clauses | 3.3 |
| §3(d) cell-by-cell checking | 3.4 |
| "addition to §3" (pairwise form) | 3.5, owned there (C1) |
| §4(b) two's complement on n + 2 bits | 4.2 |
| §5(a) addition (2n gates over B_r, r ≥ 3) | 5.1 |
| §5(c), (d), (e) comparison, equality, two's complement | 5.3, 5.4, 5.5 |
| §6(a) schoolbook multiplication; low bits | 6.1; 6.3 |
| §7(a) lookup | 7.1 |
| §7(b)(i)–(ii); (iii)–(iv) | 7.2; 7.3 |

### Corrections to the filed text (binding for the design)

**C1. The pairwise form is BCBA 3.5's.**
- BCBA owns it as 3.5, with its route and its Checks; its triage took it from this filing.
- The paragraph "Addition to BCBA §3 (pairwise form of the gate equations)" in the Needs of §7 is dropped.
- §7(b) is proved from BCBA 3.5 by the reduction the filed Comparison describes:
  - the circuit of the derivation of R, extended to all words by §1(f);
  - a gate on the constant 0 for each step without arguments and for each absent step, so the circuit has k gates and n + s ≥ 1 is K ≠ ∅;
  - the input bits repeated q times;
  - the table of (b), over the codes of Ξ, lies inside the table of that circuit.
- The filed direct induction is not planned a second time. Its exhaustive small cases stay as Checks.

**C2. What Part I 1.4 proves is cited.**
- These clauses of the filing are proved in Part I 1.4 and are cited from there:
  - in §1(a): weakening in width, cost and A, and "constants and bits of A cost 0";
  - in §2(b): the word set fast at #I;
  - in §4(a): emission monotone in k, w and A;
  - in §4(b): "0 at cost 0".
- §1(a)'s clause on E′ (bits of E, of A′ or constant) is the part that is new.

**C3. What BCBA 1.5 states is cited.**
- BCBA 1.5 states these laws of derivations over any basis:
  - monotonicity;
  - transitivity from S ∪ T;
  - union;
  - pullback along Σ′ → Σ.
- Through the bridge of Part I 1.4 (derivability with width w and cost k is BCBA 1.5 over B_max(4,w)), they give §1(b) (transitivity and union) and the first sentence of §1(e).
- The design cites them and writes only:
  - the language's forms (cost k + l, the finite union at #I·k by iteration);
  - the rules BCBA has no counterpart for: one gate (c), ∀/∃ (d), composition with easy maps (e), promises (f), case analysis (g), presented values and lookup (h).
- §1(f) follows from the circuit form of BCBA 1.5 (the same circuit on the lifts). The design may use that instead of a separate induction.

**C4. The option and sum codes are not BCBA's.**
- §2(a) uses the Lean's codes:
  - an option has flag 1 on Y and sends ⊥ to the zero word;
  - a sum is the restricted product of the two options, on 2 + len c + len d bits.
- BCBA 7.3 codes Y ∪ {⊥} with flag 0 on Y and ⊥ ↦ (1, 0, …, 0), and the disjoint union by a tag bit on 1 + max(w, w′) bits.
- So the filed sentence "the numerals, products, options and sums are the fixed-width encodings of BCBA §7(b)(i), (iii), (iv)" is wrong for options and sums. It becomes a comparison: BCBA 7.3 records that its three test bounds also hold for the Lean's codes.
- The filed remark that BCBA's options and sums need payloads of at least one bit must be re-read against BCBA 7.3, which states no such restriction in its design. Keep the remark only if it is still true there.
- The numerals and the signed code on n + 2 bits are BCBA 7.2 and 4.2, as filed.

**C5. Supplier locators.** Cite Part I and BCBA by the tables above, not by the filed numbers.

**C6. Lean locators.**
- The filed file-and-line locators were checked at openai/math commit 25d68c0, which is the merge of the December 19, 2026 update that the filing names. They agree in substance:
  - `Codec.Fast.slab` (DSLGrid), `JointPairs`, `lift`, `realize` and `easy_request` (DSLLift);
  - `WirePlan`, `Makes.realize`, `RealizationLoom` and `Codec.Fast.loom` (DSLRealize);
  - `G`, `dom` and `lt_of_dom` (BoundCore);
  - `Emits.eval`, `Emits.test_zero` and `Emits.neg` (SoupCalculus);
  - `fast_fin`, `fast_signed` and `Low.mul` (DSLArithmetic).
- Some ranges are loose. In BoundCore, `dom` runs past the filed range 13–29 and the values `v` and `v_eq` sit just after 37–43.
- Cite modules by file and declaration at that commit, as Part I does. Line numbers move.

**C7. "Grid realisation", not "loom".** The Lean calls the grid realisation `RealizationLoom` and the theorem `Codec.Fast.loom`. These are not Part I 3.5's looms. The README uses "grid realisation" throughout and names the Lean identifiers only in locators, as the filing already notes.

**C8. Sorting is Part V's.**
- Part I's design (1.4) lists "sorting" among the calculus that Part IV writes. The filing has no sorting, and sorting on the cube is Part V's subject (BCBA Layers 8–9).
- This part takes none. The pointer is a correction for Part I's design and is recorded under Risks.

### Generality (binding)

**G1. The order of monomials in a tower.**
- The lemma of §8(a) holds for any natural numbers h, T, B and N with h < T, T^h ≤ B and B^h ≤ N, with v(g) = e·T^t·B^b·N^n.
- The scale is the instance h = 10^5000, B = B(1), N = N. Here h ≤ f < T, T^h ≤ T^f < B(1), and B(1)^h = B(h) ≤ B(f) < N; the Lean has the last as `Scale.B_far_lt_N`.
- The general form is a final target beside the filed one (F12). The filed one stays as filed.

**G2. Every width, every presented set.**
- §§1–4 hold for every width w (with r = max(4, w)) and every set Σ.
- §5(c), §6 and §7 hold for every presentation:
  - §6 needs it fast;
  - §7(b) does not: the Lean's `lift` asks only that R costs k from the code bits;
  - §7(c) asks k ≥ 1.
- The design keeps these hypotheses and adds none (no fixed width, no finiteness beyond what a presentation implies).

**G3. Weights of the slab theorem.**
- |γ| ≤ 1 is forced: the rules of a slab within a width have weights in {−1, 0, 1} (Part I 3.2).
- A γ with |γ| ≤ 2^j is reached by enumerating over α × {0, …, 2^j − 1} with weights in {−1, 0, 1}. That needs no new target, only a Check or a remark.

**G4. Costs as upper bounds.**
- Every cost is an upper bound and keeps the value the filing states, because consumers cite the values.
- A sharper bound may be added beside a filed one, never in its place.

## Final targets

Notation as in the filing: A ⊢ₖ E is derivability with width w and cost k (Part I 1.4); r = max(4, w); c presents Y with length len c; "x costs k" means A ⊢ₖ x. Lean locators are files of OAI26lib below lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal (D) at commit 25d68c0.

1. **(F1) The derivation rules** (filed §1(c), (d), (g), (h); D/DSLLogic.lean).
   - (i) A Boolean function of at most r bits at hand costs one step more.
   - (ii) ∀ and ∃ over a finite I cost #I·(k + 1).
   - (iii) Case analysis on P of cost k costs k + l + m + 1.
   - (iv) A cover by #I predicates of cost k costs #I·(k + l + 2).
   - (v) For g, g′ easy into Y: g = g′ costs len c·(k + l + 2), and every h∘g costs len c·k + 1 when len c ≤ r.
   - (vi) Lookup σ ↦ a_(i(σ))(σ) costs #I·(len c·(k + 2) + l + 2).

   Each holds for bits, predicates, integer functions and easy maps as filed.
2. **(F2) Composition and promises** (filed §1(e), (f); D/DSLLogic.lean).
   - (i) If b on Y costs k from the code bits of c and g is easy at cost l, then b∘g costs len c·l + k.
   - (ii) If every bit of A is a′∘f for a′ ∈ A′ and A ⊢ₖ E, then some E′ with A′ ⊢ₖ E′ lifts E along f. In particular, a bit on Y of cost k from the code bits extends to all words at cost k.
3. **(F3) Presentations** (filed §2(b)–(d); D/DSL.lean, D/DSLLogic.lean).
   - (i) The constructions of §2(a) have the stated fastness: product k + l + 1, family #I·(k + 1), option 3k + 1, sum 3(k + l) + 5, injective image or subset k + l + 1, short presentation len c + 1.
   - (ii) The image test: "u = c(y) for some y with R(y)" costs k + l + 1 from the coordinate bits.
4. **(F4) Arithmetic on digits** (filed §3(a)–(c); D/DSLArithmetic.lean).
   - (i) On n digits: x + y + c costs k + l + m + 2n; −x − 1 costs k + n; x − y costs k + l + 3n; x·y costs k + l + 3n².
   - (ii) Under |result| ≤ 2^n, the bounded sums, differences and products cost as filed: e.g. xy costs (n + 2)(k + l + 3(n + 2)).
   - (iii) Under |x|, |y| ≤ 2^n, comparisons cost as filed: x < y costs (n + 3)(k + l + 3).
   - (iv) The natural-valued forms, with the truncated difference.
5. **(F5) Recognition and orders** (filed §3(d)–(e); D/DSLArithmetic.lean `fast_fin`, `fast_signed`).
   - (i) {0, …, m − 1} by binary digits is fast at 3(⌈log₂ m⌉ + 3).
   - (ii) {|z| ≤ 2^n} on n + 2 digits is fast at 7n + 37.
   - (iii) Easiness into these sets is the cost of the value.
   - (iv) The code order ≺_c costs (len c + 3)(k + l + 3).
6. **(F6) Emissions** (filed §4(a)–(f); D/SoupFast.lean, D/SoupCalculus.lean).
   - (i) Pullback and composition.
   - (ii) Formation and transport.
   - (iii) Case analysis.
   - (iv) Negation at (k + 2)(k + 3).
   - (v) Load at most k and entries at most k·2^k ≤ 2^(2k).
   - (vi) Reading q(σ)(g(σ)) at E(len c, k, l) = k·((2k + 2)·(len c·(l + k + 2) + k + 3)) and the zero test, both independent of #C.
   - (vii) The load and charge bounds of a fast soup over a multiset μ (#μ·k, #μ·k·2^k, |e(μ)| ≤ #μ·2^k).
7. **(F7) Derivations as equation systems** (filed §5(b)–(c); D/DSLRealize.lean `WirePlan`, `Makes.realize`, `realize`).
   - (i) If y on {0, 1}^I costs k from the coordinates, some system with k unknowns, each equation an r-ary Boolean function of constants, inputs and unknowns, has exactly one solution at every input and value y.
   - (ii) If c is fast at cost k and y costs l with k + l ≤ m, some system with m unknowns has an output ∗ equal to the code test and the value y(a) at c(a).
8. **(F8) Grid realisation** (filed §6(b)–(c); D/DSLRealize.lean `RealizationLoom`, `Codec.Fast.loom`; D/DSLGrid.lean `slab`, `value`, `small`).
   - (i) Under the filed hypotheses, (λ, γ) has a grid realisation with 3 + len c + m rows, m + 1 columns and at most 2^(r+5) words.
   - (ii) Installed on the grid G(n, m) (a panel by Part II §7), it is a slab whose value at x is Σ_(a : λ(a) = x) γ(a), within size (n + 1)(m + 1) and width w′ + 1 when #W ≤ 2^(w′).
9. **(F9) The slab theorem** (filed §6(d); headline; D/DSLGrid.lean `Codec.Fast.slab`).

   Let c present α and be fast with width w and cost k. Let every bit of λ : α → {0, 1}^b cost k from the code bits. Let γ : α → ℤ cost k from them with |γ| ≤ 1. Then some slab with b terminals (Part I 3.4), within size (b + k + 6)^4 and width w + 10, has value Σ_(a : λ(a) = x) γ(a) at every x ∈ {0, 1}^b.
10. **(F10) Pairwise lifting** (filed §7(b); headline; D/DSLLift.lean `JointPairs`, `lift`).

    Let c present Ξ with index set I and let R cost k from the code bits. Let q ≥ r and let K = I ⊔ {0, …, k − 1} be nonempty. Then there is H : Ξ → ({0, 1}^q)^k such that, for all x and y, V(x, y) agrees pairwise with R in the table t ↦ V(t, H(t)) if and only if R(x) and H(x) = y.

    Route: from BCBA 3.5 (C1).
11. **(F11) Permissions at short addresses** (filed §7(c)–(d); headline; D/DSLLift.lean `realize`, `easy_request`, `Fast.test_image`, `Fast.digits_extend`, `patch`).
    - (i) Under (F10) with k ≥ 1 and n ≥ ⌈log₂((len c + k)²)⌉ + 2q, there are P : {0, 1}^n → {0, 1} and H such that P(Q_i(x, y)) = 1 for every i if and only if R(x) and H(x) = y.
    - (ii) Each Q_i of easy x(·), y(·) is easy at the same cost.
    - (iii) The image tests of §7(d), at the filed costs.
    - (iv) Padding is injective and keeps easiness.
12. **(F12) The order of monomials** (filed §8(a); D/BoundCore.lean `G`, `dom`, `lt_of_dom`; D/Scale.lean).
    - (i) General form (G1): for h < T, T^h ≤ B and B^h ≤ N, and grades with e′ ≥ 1, each of the five filed cases gives e·T^t·B^b·N^n < e′·T^(t′)·B^(b′)·N^(n′).
    - (ii) The filed form: at every scale (Part I 1.3), with h = 10^5000 and B = B(1).

`Suggested.lean` states F9, F10, F11(i), F12(i)–(ii), and a representative of F1–F7: one rule of each section, at the designer's choice. It restates as simple definitions only what these need:
- derivability (an inductive predicate);
- presentations and fastness;
- easy maps;
- for F9, port maps with the area identity, panels, local rules and slabs.

It has no sorry'd data, imports only the Mathlib and Batteries modules it uses, and keeps the constants (10^5000 and the like) unevaluated.

## Suppliers

- **Part I, NoPatchRuleByDiagonalization (design #41591, submitted; not yet in the merge order, to follow PlanarPricesInPositiveCharacteristic at 520):**
  - 1.3 (scales);
  - 1.4 (bit language, with its monotonicity);
  - 2.1 (panels);
  - 3.1 (soups);
  - 3.2 (local rules, smallness);
  - 3.4 (slabs).
- **Part II, NoPatchRuleByDiagonalizationPartII (target #40722, claimed):** §7, grids are panels, for §6(c). It must precede this part.
- **BooleanCircuitsAndBitArithmetic (design, package under review; merge order 541):**
  - 1.3–1.5 (composition, juxtaposition, derivations);
  - 3.1 (unique solution), 3.5 (pairwise form);
  - 4.2 (two's complement);
  - 5.1 (addition over B_r), 6.1 and 6.3 (schoolbook multiplication, low bits);
  - 7.1 (lookup);
  - comparisons only: 3.3, 3.4, 5.3–5.5, 7.2–7.3.
- **ArithmeticTensorPricesPartII §8.1 (#6991, merge order 517), through Part I:** derivability, presentations and fastness, soups and their fastness, slabs.
- **Mathlib and Batteries at the pin:** `Int.testBit`, `Nat.ofBits` (Batteries); `Nat.clog`, `Multiset`, `finsum`, `finprod` (Mathlib).
- **Tau Ceti:** nothing used.

This part goes after BCBA (541), Part I and Part II in the merge order.

## Consumers

- **NoPatchRuleByDiagonalizationPartV:** §§1(c), 2(a)–(b), 3(c), 4(a), 7(c)–(d), 8(a). It uses the permissions of §7(c) to let one fixed host permit the legal packets of a small fast soup.
- **NoPatchRuleByDiagonalizationPartIX:** §§2(b), 3(c), 3(e), 4, 6(d), 8. The route of (GA) (PP §2.2(f)) and of the mesoscopic separator (PP §2.2(g)) run in this language. The slab theorem gives the slab of a fast host.
- **NoPatchRuleByDiagonalizationPartX:** §§1(h), 2(a)–(b), 3(c)–(d), 4(b), 4(e)–(f), 6(d), 7(d), 8(b). The slabs of phase B come from §6(d) and the bounds of fast soups from §4(f).
- **Through these parts:**
  - the failure of the patch rule (Part I 5.2);
  - the inputs of AP2 §8.1 and PP §2.4;
  - downstream, the end goals Part I names (DivisorClassesOnSurfacesOverFiniteFields, ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness).

## Sources

- `OAI26lib`, recorded in `packages/NoPatchRuleByDiagonalizationPartIV/sources.toml`. It is the same work and key as Part I's manifest. Its contents:
  - the collection's Lean development, openai/math at commit 25d68c0 (the December 19, 2026 update), folder lean/OAI/NumberTheory/Transcendence/Tensor/Diagonal;
  - the files DSL, DSLLogic, DSLArithmetic, SoupFast, SoupCalculus, DSLRealize, DSLGrid, DSLLift, BoundCore, Bound and Scale.

  It was fetched through the sources service from the publisher's own repository (Apache-2.0, licence class author-page) and certified. It is machine-written and unrefereed, read as text, and cited only as locators of forms, by file and declaration.
- Roadmaps cited:
  - NoPatchRuleByDiagonalization 1.1, 1.3, 1.4, 2.1, 3.1, 3.2, 3.4, 3.5, 4.1;
  - NoPatchRuleByDiagonalizationPartII §7;
  - BooleanCircuitsAndBitArithmetic, as in the table above;
  - ArithmeticTensorPricesPartII §8.1;
  - PlanarPricesInPositiveCharacteristic §2.2(f)–(g) (only to place graded arithmetic outside this part).
- No book or paper is cited. The Checks are computations written here.
- No text is missing; no `needs-references.toml` is written.

## Risks

1. **Base and suppliers are still moving.**
   - Part I's design is in review (round 3).
   - BCBA's package review asked for changes, and BCBA has renumbered once already.
   - Part II has no design yet, and §6(c) needs its §7.
   - Run `roadmaps overlaps` and re-read Part I 1.4, 2.1, 3.2, 3.4 and BCBA 1.5, 3.5, 5.1, 6.1, 7.1–7.3 before submitting. The tables of this brief must follow any renumbering.
2. **Restating instead of citing.** The filing writes in full rules that Part I 1.4 (C2) and BCBA 1.5 and 3.5 (C1, C3) already own. A review will flag every such restatement. The design keeps only the language's costs and the three constructions.
3. **`Suggested.lean` size.** The slab theorem needs port maps, the area identity, panels, local rules, partition functions and slabs. All must be restated as simple definitions with real bodies, against the pins, with no sorry'd data. Elaboration cost and fidelity to Part I's and AP2's wording are the main formalisation risks. The Lean of the source keeps its grade values opaque so that huge powers are never evaluated; `Suggested.lean` must avoid evaluating them as well.
4. **Source quality.**
   - The Lean development is machine-written and unrefereed, and nothing was built.
   - DSLRealize.lean could be read only from its GitHub page: the raw file was refused by the sources service as not a document. Its declarations were found there, but its file line numbers could not be checked.
   - The costs are the Lean's, and some are loose. The design must not tighten a filed value in place (G4).
5. **A parallel calculus.**
   - ArithmeticTensorProductFormulaPartIV writes the costs of another derivation language (binary steps with moves) from BCBA as well.
   - The two are different objects, and neither cites the other.
   - Every fact that holds for derivations over any basis belongs to BCBA 1.5 and must not be proved in either part. A reviewer comparing them may ask for a common BCBA clause; that is a request to BCBA, not a merge.
6. **Pointer in Part I.** Part I's design 1.4 says Part IV writes "sorting" (C8). Until Part I corrects it, a reader will look for sorting here. The design should note in its Scope that sorting on the cube is Part V's.
