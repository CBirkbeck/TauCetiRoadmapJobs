Verdict: design
Name: BooleanCircuitsAndBitArithmetic
Base: none
Owner: none

## Scope

This roadmap is the tree's home for Boolean circuits and for the arithmetic of fixed-width binary
words with exact gate counts. Nothing on main, in an open roadmap pull request, on the board, in
Mathlib or in Tau Ceti owns it (see the report). It owns:

- **Circuits** over an arbitrary basis Ω of Boolean functions of positive arity, with several
  outputs and with constants as free sources. It owns their value, size and depth, the least size
  C_Ω(f) and least depth D_Ω(f) (in ℕ ∪ {∞}), and the fan-in bound r used where a count needs it.
  It also owns **derivations**: circuit size relative to a family of signals on an arbitrary set
  Σ. This is the general form of the "derivable with width w and cost k" vocabulary of the
  collection's Lean development, which is the case Ω = B_max(4,w).
- **Composition and change of basis.** Sequential and parallel composition, subfunctions, and
  change of basis, with the induced bounds between B₂ and B_r.
- **Gate equations.** The gate equations of a circuit, their unique solution, the bijection of
  solutions with inputs and the transfer of sums, their clauses (CNF of width r + 1), and their
  pairwise form (see change 2 below). Also cell-by-cell checking of a layered computation.
- **Codes of integers** that Lean core does not have: the signed code of |z| ≤ 2^n on n + 2 bits,
  flipped codes, the offset code, and signed digits with carry-free addition.
- **Exact gate counts and depths** over B₂ (over B_r where stated) for these operations:
  - addition, subtraction, comparison and equality;
  - two's-complement negation, comparison and addition;
  - conversion of signed digits;
  - schoolbook multiplication and restoring division;
  - table lookup;
  - validity tests of fixed-width encodings: finite ranges, signed ranges, products, options,
    disjoint unions, fixed-point numbers and rationals of bounded height.
- **Comparator networks on words** realised as circuits, and the **bitonic merge and sorting
  networks** (see change 1 below).
- **Stable sorting** with the position as last key, for any linear order whose test has a circuit.
- **Lookup, totals and memory traces.** Batched lookup, totals per key, consistency of a memory
  trace checked by one stable sort and an adjacent scan, and the checking of lookups by a
  permutation.
- **Counting.** The counting bound on circuits over B₂ and functions of size above 2^n/(2n) for
  n ≥ 7.

**Layers.** These are derived from what the final targets need, worked backwards.

- Layer 1 (§§1–2): circuits, size, depth, derivations, composition and change of basis.
- Layer 2 (§3): gate equations and local checking.
- Layer 3 (§§4–7): codes of integers and arithmetic, lookup and encodings on words.
- Layer 4 (§§8–10): networks on words, stable sorting, lookup and memory.
- Layer 5 (§11): counting.

Five open targets already cite the filed section numbers §§1–11 and their clause letters (see
Consumers). The design keeps that numbering and adds new material as new clauses in the section
it belongs to.

**Changes to the filed text (binding for the design).**

1. **The bitonic networks are owned here (§8), not written into ComparisonSortingAndSelection.**
   - The filed text puts them into ComparisonSortingAndSelection as a "new §4.6". That roadmap is
     on main and is existing work: it is built on, not edited, and extensions are Part II
     roadmaps. Its section "Scope and ownership" lists bitonic sorters as outside its scope, so
     owning them here creates no second home.
   - They are stated as networks in the sense of ComparisonSortingAndSelection §4.1 on every
     linear order, and proved through its §4.2.
   - They include the clauses that the consumers ask for:
     - the merge sorts every cyclic rotation of a nondecreasing-then-nonincreasing input
       (the open target ArithmeticTensorProductFormulaPartIV, #40862, its §4);
     - the mirror form, in which every comparator puts the minimum on the smaller wire;
     - the description of stage j on 2^h = 2^g·2^(h−g) wires by the coordinates of
       i = 2^g·σ + ρ (NoPatchRuleByDiagonalizationPartV).
2. **The pairwise form of the gate equations is owned here, as §3(e).**
   NoPatchRuleByDiagonalizationPartIV proposes it as an addition to §3. It is a statement about
   every circuit of bounded fan-in, so its home is here, and that part cites it.
3. **Numerals and two's complement are Lean core's `BitVec`; §4 restates none of it.**
   - Words are maps `Fin n → Bool`. §4 states their bridge to `BitVec n`, whose values are
     `BitVec.toNat` and `BitVec.toInt`.
   - Range, injectivity, sign extension and the congruence of `toInt` with `toNat` modulo 2^w are
     cited.
   - Where Lean core has the functional identity behind a circuit (ripple carry `BitVec.adc`, the
     carry form of `ult`, `slt` through `ult`, `mulRec`, `divRec`), the correctness of the circuits
     of §§5–6 is reduced to it. What is new is the circuit and its count.
4. **Headline theorems are upper bounds:** some circuit over Ω computes f with at most N gates and
   depth at most d. That the construction has exactly N gates belongs in Checks, evaluated on
   small instances.
5. **Comparisons, not imports.** BooleanCircuitsAndBitArithmetic does not import these; the design
   states the correspondence in prose or in a Check:
   - the circuits of NEXPNotSubsetPPoly (open pull request #5466);
   - the derivability of ArithmeticTensorPricesPartII §8.1 (open pull request #6991) and of
     NoPatchRuleByDiagonalization Part I §3 (open target #40685);
   - the and-inverter graphs `Std.Sat.AIG` of Lean core and their `toCNF_equisat`;
   - the Tseitin transformation of PropositionalSatisfiability §2.3.

   Importing ArithmeticTensorPricesPartII would put a foundational library behind a tensor-price
   roadmap for the sake of a remark. The bridge "derivability with width w and cost k is §1(c)
   over B_max(4,w)" belongs to the consumer that uses both.
6. **The Lean development is a locator only.** The collection's Lean files locate forms of the
   statements and are never a route; every route is written in the section.

**Owned elsewhere and not restated.**

- ComparisonSortingAndSelection §4.1: networks, `Network.apply`, depth. In Tau Ceti these are
  `TauCeti.ComparatorNetwork`, `ComparatorNetwork.apply`, `ComparatorNetwork.Sorts` and
  `ComparatorNetwork.depth`.
- ComparisonSortingAndSelection §4.2: the zero–one principle, `ComparatorNetwork.sorts_of_sorts_bool`
  and `ComparatorNetwork.apply_comp_of_monotone`.
- ComparisonSortingAndSelection §4.5: the odd–even merge sorting network and its counts.
- PropositionalSatisfiability §1.1: clauses and models. §2.3: the Tseitin transformation of
  formulas.
- DecisionTreeComplexity §1.1: decision trees (`TauCeti.DecisionTree`).
- Lean core: `BitVec` and its lemmas, `Std.Sat`.
- Mathlib: `Tuple.sort` and its lemmas, `Nat.clog`, `Nat.digits`, `Rat.div_int_inj`,
  `Fintype.card_fun`.

**Outside the scope.** These are left for a later part or for other roadmaps:

- parallel prefix and carry-lookahead adders (Savage, Theorems 2.6.1, 2.7.2);
- divide-and-conquer and faster multiplication (Theorem 2.9.3), and reciprocals and division by
  Newton iteration (Theorem 2.10.1);
- symmetric functions, depth lower bounds and formula size;
- sorting networks of logarithmic depth;
- uniform circuit families, P/poly and circuit classes (NEXPNotSubsetPPoly);
- decision-tree complexity (DecisionTreeComplexity) and Fourier analysis of Boolean functions
  (BooleanFunctionAnalysis);
- arithmetic circuits over semirings (AlgebraicCircuitsAndValiantsClasses, where inputs count as
  gates and circuits stand for polynomials).

## Final targets

**Conventions.**

- A word b ∈ {0,1}^n has b_0 least significant, and num(b) = Σ b_i·2^i.
- ⌈log₂ m⌉ is `Nat.clog 2 m`, and [P] is the indicator of P.
- B_r is the basis of all Boolean functions of arity 1 to r.
- A selector (a, u, v) ↦ (a ∧ v) ∨ (¬a ∧ u) is 3 gates of B₂ and adds 2 to the depth.
- Counts are over B₂ unless stated.
- "Written here" means that no source states the statement or the count. The Lean locators are
  files of `OAI26lib`, below lean/OAI/NumberTheory/, with TD = Transcendence/Tensor/Diagonal and
  HF = HeckeWeil/Flats.

**§1. Circuits, size, depth, derivations.**

(def) A basis Ω is a set of functions ω : {0,1}^m → {0,1} with m ≥ 1. A circuit over Ω with n
inputs has:
- gates G_1, …, G_s, where G_k applies some ω_k ∈ Ω to arguments, each an input, a constant or a
  gate G_l with l < k;
- a list of p outputs, each an input, a constant or a gate.

It computes f : {0,1}^n → {0,1}^p. Its size is s. A source has depth 0, and the depth of a gate is
1 plus the largest depth of its arguments. The circuit's depth is the largest depth of an output
(0 if there is none). C_Ω(f) and D_Ω(f) are the least size and the least depth of a circuit
computing f, in ℕ ∪ {∞}.
- Locator: Savage, Definitions 2.2.1–2.2.3, pp. 38–40 (straight-line programs, circuits, size,
  depth); constants are free here.
- Lean forms: TD/DSL.lean `Makes`; HF/Wire/Deck.lean.

(b) Truth tables.
- For n ≥ 1, every f : {0,1}^n → {0,1} has a circuit over B₂ with at most 3·2^(n−1) − 2 gates and
  depth at most 2n − 1.
- For n = 0 no gate is needed.
- Over B_r with r ≥ n ≥ 1, one gate suffices.
- Written here.

(c) Derivations. Let A = {a_1, …, a_n} be signals Σ → {0,1} on an arbitrary set Σ. Then T is
derivable from A over Ω in k steps iff some circuit over Ω with n inputs and at most k gates has,
for each t ∈ T, an output o with t = o ∘ (a_1, …, a_n).
- For Σ = {0,1}^n and the coordinate signals, this says C_Ω((t)_(t∈T)) ≤ k.
- Lean forms: TD/DSL.lean `Makes` (Ω = B_max(4,w)); HF/Wire/Deck.lean (binary steps).

(d) A decision tree on n variables (DecisionTreeComplexity §1.1) with m inner nodes and depth δ
has a circuit over B₂ with at most 3m gates and depth at most 2δ. Written here.

**§2. Composition, subfunctions, change of basis.**

(a) Composition. If f and g have circuits over Ω of sizes s_f, s_g and depths d_f, d_g, then g ∘ f
has one of size s_f + s_g and depth at most d_f + d_g. Savage, Definition 2.4.1 and the
inequalities after it, p. 46.

(b) Juxtaposition. x ↦ (f(x), f′(x)) has a circuit of size s + s′ and depth max(d, d′).

(c) Subfunctions. Fixing inputs to constants, renaming or identifying inputs, and deleting or
permuting outputs do not increase size or depth. Savage, Definition 2.4.2 and Lemma 2.4.1,
pp. 46–47.

(d) Change of basis. Suppose every ω ∈ Ω has a circuit over Ω′ of size at most c and depth at most
e. Then C_Ω′(f) ≤ c·C_Ω(f) and D_Ω′(f) ≤ e·D_Ω(f) whenever C_Ω(f) < ∞. In particular:
- C_(B_r) ≤ C_(B₂) for r ≥ 2;
- C_(B₂) ≤ (3·2^(r−1) − 2)·C_(B_r) and D_(B₂) ≤ (2r − 1)·D_(B_r) for r ≥ 1.

Lean forms: HF/Wire/Deck.lean (weakening).

**§3. Gate equations.** Let C be a circuit over Ω of fan-in at most r, with n inputs, s gates and
p outputs. Its gate equations are v_k = ω_k(arguments read from x and v), for k = 1, …, s.

(a) For each x ∈ {0,1}^n the gate equations have exactly one solution v, the gate values of C on x.

(b) Sums. (x, v) ↦ x is a bijection Sol(C) → {0,1}^n, and out = C(x) on Sol(C).
- For every map w from {0,1}^p to an additive commutative monoid,
  Σ_(Sol(C)) w(out) = Σ_x w(C(x)).
- For Y ⊆ {0,1}^p, the solutions with out ∈ Y are as many as the inputs x with C(x) ∈ Y.

(c) Clauses. The equation of each gate of arity m is the conjunction of 2^m clauses. So the gate
equations form a CNF over the variables x, v:
- it has at most 2^r·s clauses of at most r + 1 literals each (at most 4 clauses of at most 3
  literals per gate of B₂);
- its models, in the sense of PropositionalSatisfiability §1.1, are Sol(C);
- with the unit clause on one output, it is satisfiable iff that output is 1 at some input.

Comparisons:
- PropositionalSatisfiability §2.3, Tseitin for formulas, is the case of the circuit of
  subformulas with merged clauses.
- The proof of Savage, Theorem 3.9.7, p. 133, gives the merged clauses for {∧, ∨, ¬} and
  equisatisfiability, but not the uniqueness (a).
- Lean core `Std.Sat.AIG.toCNF_equisat` gives equisatisfiability for and-inverter graphs.

(d) Cell-by-cell checking. The data:
- finite sets I and Q, d ≥ 1, T ≥ 0, and A_0 : I → Q;
- for t < T and i ∈ I, indices ν_(t,i) ∈ I^d and maps δ_(t,i) : Q^d → Q.

The run A is A(0, ·) = A_0 and
A(t+1, i) = δ_(t,i)(A(t, ν_(t,i)(1)), …, A(t, ν_(t,i)(d))).
- An array B with B(0, ·) = A_0 is the run iff every cell with t < T satisfies its local equation.
- Code Q injectively on q ≥ 1 bits, with non-codes failing, and let T·#I ≥ 1. Then the
  conjunction of all the checks has a circuit over B₂ with at most
  T·#I·(3·2^((d+1)q−1) − 2) + T·#I − 1 gates.
- Written here.

(e) Pairwise form (added; see Scope). Let C have one output, fan-in at most r, and let q ≥ r.
- For x ∈ {0,1}^n, let h_k(x) ∈ {0,1}^q list the values on x of the arguments of G_k, padded with
  zeros.
- Let 𝒯 be the set of rows (x, h_1(x), …, h_s(x)) over the x at which the output is 1. It is a
  table with n + s columns.
- If n + s ≥ 1, then a row (x, y) ∈ {0,1}^n × ({0,1}^q)^s lies in 𝒯 iff, for every two columns
  (equal or distinct), some row of 𝒯 agrees with (x, y) in both.
- Route: each defining condition involves at most two columns, and induction on k.
- Lean form: TD/DSLLift.lean, as NoPatchRuleByDiagonalizationPartIV's filing locates it.

Lean forms for §3: TD/DSLRealize.lean (systems with exactly one solution); HF/Diag/Program.lean
(the form of (b)).

**§4. Codes of integers on words.**

(a) Words and numerals. The bridge `Fin n → Bool` ≃ `BitVec n` sends num to `BitVec.toNat`, and
then `BitVec.equivFin` gives `Fin (2^n)`. The i-th bit of x is `Nat.testBit x i`, and
`Nat.digits 2` lists the bits up to the last 1. Only the bridge is stated.

(b) Two's complement is `BitVec.toInt`. The following are cited from Lean core:
- range: `BitVec.le_toInt`, `BitVec.toInt_lt`;
- injectivity: `BitVec.toInt_inj`;
- repeating the top bit: `BitVec.toInt_signExtend`;
- congruence with toNat: `BitVec.toInt_eq_toNat_cond`.

Owned here:
- every z with |z| ≤ 2^n has a code on n + 2 bits, and n + 1 bits do not suffice for z = 2^n;
- flipping the top bit gives num = toInt + 2^(w−1), so the signed order is the numeral order of
  the flipped codes.

(c) Offset code. For m ≥ 0 and w = ⌈log₂(2m + 1)⌉, the map z ↦ num⁻¹(z + m) is an injective,
order-preserving code of {z : |z| ≤ m} on w bits.

(d) Signed digits.
- (i) Every z with |z| ≤ 2^m is Σ_(j≤m) d_j·2^j with d_j ∈ {0, 1} for j < m and
  d_m = ⌊z/2^m⌋ ∈ {−1, 0, 1}.
- (ii) The strings in {−1, 0, 1}^(m+1) represent exactly the z with |z| ≤ 2^(m+1) − 1, uniquely
  iff m = 0.
- (iii) Carry-free addition. For x, y ∈ {−1, 0, 1}^m let s_i = x_i + y_i, with s_(−1) = s_(−2) = 0.
  Choose the transfer and the interim digit (t_(i+1), u_i) as follows:
  - (±1, 0) if s_i = ±2, and (0, 0) if s_i = 0;
  - if s_i = 1: (1, −1) when s_(i−1) ≥ 1, else (0, 1);
  - if s_i = −1: (−1, 1) when s_(i−1) ≤ −1, else (0, −1).

  Put t_0 = 0, z_i = u_i + t_i for i < m, and z_m = t_m. Then:
  - every z_i lies in {−1, 0, 1};
  - Σ z_i·2^i = Σ x_i·2^i + Σ y_i·2^i;
  - z_i depends only on the digits at positions i, i − 1, i − 2.

  Code each digit by two bits (p, q), meaning p − q. Then addition of m-digit strings has a
  circuit over B₂ with at most 2(m + 1)(3·2^11 − 2) gates and depth at most 23, for every m ≥ 1.
- Written here.

Lean forms: TD/DSL.lean `Codec.signed`; HF/Wire/Int.lean; HF/Stamp/Series.lean.

**§5. Linear-size arithmetic** (over B₂, n ≥ 1; for n = 0 no gate is needed).

(a) Addition.
- x + y on n + 1 bits: 5n − 3 gates, depth 2n − 1.
- x + y + c with a carry bit c: 5n gates, depth 2n + 1.
- Over B_r with r ≥ 3: 2n gates, with or without c.
- Savage, Theorem 2.7.1, p. 60, states size 5n − 3 for the ripple adder over {∧, ∨, ⊕}, with the
  weaker depth bound 3n − 2.

(b) Subtraction with borrow, (x − y mod 2^n, [x < y]): 5n − 3 gates, depth 2n − 1.

(c) Comparison, [x < y] and [x ≤ y]: 4n − 3 gates each, depth 2n − 1.

(d) Equality [x = y]: 2n − 1 gates, depth 1 + ⌈log₂ n⌉.

(e) Two's complement on w ≥ 1 bits.
- Negation modulo 2^w: 2w − 2 gates.
- [toInt x < toInt y]: 4w − 3 gates.
- Addition modulo 2^w, which is correct whenever the sum is in range: 5w − 6 gates for w ≥ 2, and
  1 gate for w = 1.
- Savage, Section 2.8, pp. 61–62: two's-complement codes, and subtraction by complement and
  addition.

(f) Signed digits to two's complement: (p, q) ↦ the code on m + 1 bits of num(p) − num(q), with
5m − 3 gates.

Lean forms: TD/DSLArithmetic.lean; HF/Wire/Nat.lean.

**§6. Quadratic-size arithmetic** (over B₂).

(a) Multiplication. For a, b ≥ 1, the product of an a-bit numeral and a b-bit numeral, on a + b
bits, has ab + (b − 1)(5a − 3) gates. For a = b = n this is 6n² − 8n + 3.

(b) Division. For n ≥ 1, (x, d) ↦ (⌊x/d⌋, x mod d) for d ≥ 1 has 8n² + 3n gates. At d = 0 the
circuit outputs (2^n − 1, x). This differs from Lean core's x/0 = 0, and the statement must say so.

(c) Low bits. The w low bits of the product of two w-bit words are the `BitVec` product. Their
toInt is toInt x·toInt y whenever that lies in range (`BitVec.toInt_mul`). This costs 6w² − 8w + 3
gates.

Written here. Lean forms: TD/DSLArithmetic.lean; HF/Wire/Arith.lean.

**§7. Lookup and fixed-width encodings** (over B₂).

(a) Lookup. (z_0, …, z_(2^n−1), a) ↦ z_(num a), with z_i ∈ {0,1}^w, has 3w(2^n − 1) gates and depth
2n.

(b) An encoding of Y on w bits is an injective e : Y → {0,1}^w, and its validity test is the
indicator of e(Y). The counts:
- (i) {0, …, N − 1} on ⌈log₂ N⌉ bits: at most 4w − 3 gates, and none if N = 2^w.
- (ii) {|z| ≤ m} by the offset code, and {|z| ≤ 2^n} by two's complement on n + 2 bits: 8n + 11
  gates.
- (iii) Y × Y′ and Y^k: the conjunction of the tests.
- (iv) Y ∪ {⊥}: c + w + 2 gates. Y ⊔ Y′: c + c′ + w + w′ + 7 gates.
- (v) Fixed point, 2^(−b)ℤ ∩ [−2^a, 2^a): every code is valid; the order has 4(a + b + 1) − 3
  gates; sums are taken modulo 2^(a+b+1).
- (vi) Rationals p/q in lowest terms with |p| < 2^a and 1 ≤ q < 2^b: the code is injective
  (`Rat.div_int_inj`), and the order has 2(Wb + (b − 1)(5W − 3)) + 4W − 3 gates, where
  W = a + b + 1.

Written here. Lean forms: HF/Wire/Bus.lean; TD/DSL.lean `Codec`, `Fast`.

**§8. Comparator networks on words and the bitonic networks.** Let ≺ be a linear order on a set Y
of w-bit codes, whose strict test has a circuit over B₂ with k gates and depth e ≥ 1.

(a) Compare-exchange. (u, v) ↦ (min, max) has k + 4w gates and depth e + 2. For the numeral order
this is 8w − 3 gates and depth 2w + 1.

(b) Networks. For a network c on N wires (`TauCeti.ComparatorNetwork N`),
y ↦ `ComparatorNetwork.apply c y` on Y^N has:
- at most length(c)·(k + 4w) gates, with equality when no comparator joins a wire to itself;
- depth at most depth(c)·(e + 2).

If c sorts `Bool`, the output is sorted for ≺ (ComparisonSortingAndSelection §4.2).

(c) Counts for N = 2^h, h ≥ 2.
- Odd–even merge sort (ComparisonSortingAndSelection §4.5): ((h² − h + 4)·2^(h−2) − 1)·(k + 4w)
  gates.
- Bitonic sort, (d): (h² + h)·2^(h−2)·(k + 4w) gates.
- Both have depth at most h(h + 1)(e + 2)/2.
- Batcher 1968, pp. 308–310, states the comparator counts and levels (24,063 and 28,160 elements
  and 55 levels at 1024 inputs).

(d) Bitonic networks (owned here; see Scope).
- For h ≥ 1, the bitonic merge network on 2^h wires has stages j = h − 1, …, 0. Stage j consists
  of the comparators (i, i + 2^j) for the i whose bit j is 0.
- The merge has h·2^(h−1) comparators and depth h. It sorts every input over a linear order that
  is a cyclic rotation of a nondecreasing-then-nonincreasing sequence.
- The bitonic sorting network runs the merges on aligned blocks of 2^m wires for m = 1, …, h,
  with each comparator directed by bit m of its index. It sorts every linear order, with
  (h² + h)·2^h/4 comparators and depth h(h + 1)/2.
- In the mirror form, every comparator puts the minimum on the smaller wire. It has the same
  counts.
- On 2^h = 2^g·2^(h−g) wires indexed i = 2^g·σ + ρ, the partner of i at stage j changes ρ if
  j < g, and changes coordinate j − g of σ if j ≥ g.
- Route: by ComparisonSortingAndSelection §4.2, reduce to 0–1 inputs whose 1s occupy a cyclic
  interval, then induct.
- Batcher 1968, pp. 309–310. Savage, Section 6.8 treats the same networks; its printed depth
  formula in Theorem 6.8.3 has a sign misprint, registered in the board's errata register.
- Lean forms: Transcendence/Shared/Batcher.lean; HF/Sort/Pass.lean.

**§9. Stable sorting with the position as last key.** Let N ≥ 1 and h = ⌈log₂ N⌉.

(c) The general statement. Let the keys κ lie in a set Y of w_k-bit codes, with a linear order ≺
whose strict test has k gates, and let the data δ_i ∈ {0,1}^(w_d). Let σ = `Tuple.sort` κ for ≺.
Then (κ, δ) ↦ ((δ_(σ(i)))_(i<N), σ) has a circuit over B₂ with at most
S(h)·(k + 2w_k + 4h + 2 + 4(L + w_d)) gates, where L = 1 + w_k + h and S(h) is the comparator
count of a sorting network on 2^h wires.

(a) The key fact. Pad to 2^h records (flag, key, position, data). Then every network on 2^h wires
that sorts `Bool` puts (0, κ_(σ(i)), σ(i), δ_(σ(i))) at each position i < N. This follows from
`Tuple.eq_sort_iff` and `Tuple.isStable_sort`.

(b) The numeral instance: S(h)·(8L + 4w_d − 3) gates.

Written here. Lean forms: HF/Sort/Reorder.lean.

**§10. Batched lookup, totals per key, memory traces.**

(a) Batched lookup. Let α : {0, …, M − 1} → A be onto, d : A → {0,1}^w, and q_0, …, q_(Q−1) ∈ A.
The map to (d(q_i))_i has a circuit with at most Z_1 + Z_2 + 3w(M + Q) gates:
- the steps are a stable sort by address, a forward fill of w selectors per record, and a sort
  back;
- Z_1 and Z_2 are the bounds of §9 for M + Q records.

Batcher 1968, p. 311 (Figure 9), describes the device.

(b) Totals per key. Let κ be nondecreasing.
- The recurrence S_j = z_j + [j ≥ 1 ∧ κ_(j−1) = κ_j]·S_(j−1) has the unique solution "the sum of
  the z_i with i ≤ j and the same key".
- The checks at the last position of each run are equivalent to the per-key limits.

(c) Memory traces. Let μ_0 : A → V, and let a trace consist of operations (α_t, ρ_t, v_t), t < T,
with ρ_t ∈ {read, write}.
- The trace is consistent iff, along π = `Tuple.sort` α, every read has the value of the previous
  operation at the same address, or μ_0 of its address when there is none.
- For V = {0,1}^w and μ_0 = 0, with the trace in sorted order, this test has
  (T − 1)(2w_a + 3w + 2) + w gates for T ≥ 1.

(d) Checking lookups. Consider M writes followed by Q reads. A permutation π and values v pass the
two adjacent tests iff π = `Tuple.sort` of the addresses and v_i = d(q_i) for every i.

Written here. Lean forms: HF/Sort/Batch.lean; TD/HostCargo.lean; HF/Deploy/LoadTag.lean.

**§11. Counting.**

(a) For n, s ≥ 0, at most 16^s·(n + s + 1)^(2s)·(n + s + 2) functions f : {0,1}^n → {0,1} have
C_(B₂)(f) ≤ s.

(b) For n ≥ 7, some f : {0,1}^n → {0,1} has C_(B₂)(f) > 2^n/(2n).

Comparison: Savage, Theorem 2.12.1, p. 77, gives the asymptotic form over {∧, ∨, ¬}:
(1 − ε)·2^n/n − 2n² for most f.

**Candidates for the headline theorems of `Suggested.lean`** (the design chooses): §1(b), §2(a) and
(d), §3(a), (c) and (e), §5(a) and (c), §6(a) and (b), §8(b) and (d), §9(c), §10(c), §11(b).

## Suppliers

- **Mathlib:**
  - `Tuple.sort`, `Tuple.monotone_sort`, `Tuple.eq_sort_iff`, `Tuple.isStable_sort`;
  - `Nat.clog`, `Nat.testBit`, `Nat.digits`, `Nat.ofDigits_digits`;
  - `BitVec.equivFin` (Mathlib/Data/BitVec.lean);
  - `Rat.div_int_inj`, `Fintype.card_fun`, `Finset.sum`, `Equiv`.
- **Lean core**, toolchain v4.37.0-rc1:
  - `BitVec.toNat`, `BitVec.toInt`, `BitVec.signExtend`;
  - `BitVec.le_toInt`, `BitVec.toInt_lt`, `BitVec.toInt_inj`, `BitVec.toInt_signExtend`,
    `BitVec.toInt_eq_toNat_cond`;
  - `BitVec.carry`, `BitVec.adc`, `BitVec.add_eq_adc`, `BitVec.ult_eq_not_carry`,
    `BitVec.slt_eq_ult`;
  - `BitVec.toInt_add`, `BitVec.toInt_mul`, `BitVec.mulRec`, `BitVec.divRec`,
    `BitVec.udiv_eq_divRec`;
  - `Std.Sat.AIG` and `Std.Sat.AIG.toCNF_equisat`, for comparison only.
- **Tau Ceti:**
  - `TauCeti.ComparatorNetwork`, with `apply`, `Sorts`, `depth`, `sorts_of_sorts_bool` and
    `apply_comp_of_monotone`;
  - `TauCeti.DecisionTree`, with `eval` and `depth`.
- **Roadmaps on main:**
  - ComparisonSortingAndSelection §§4.1, 4.2, 4.5. Section 4.5 is not yet formalised (see Risks).
  - PropositionalSatisfiability §1.1 (clauses and models over `Std.Sat.Literal`) and §2.3
    (comparison only).
  - DecisionTreeComplexity §1.1.
- **Merge order.** Nothing on the board's merge order is a supplier. This roadmap does not import
  ArithmeticTensorPricesPartII, NoPatchRuleByDiagonalization or NEXPNotSubsetPPoly. It may be
  placed after its suppliers on main, and it must precede the consumers below.

## Consumers

These open targets already cite the filed sections:

- **NoPatchRuleByDiagonalizationPartIV** (#40748) cites §§1(c), 2(a)–(b), 3(a), 3(c), 3(d), 4(b),
  5(a), 5(c)–(e), 6(a), 7(a)–(b). Its proposed addition to §3 is §3(e) here, and it should cite
  that rather than write it.
- **NoPatchRuleByDiagonalizationPartV** (#40750) cites §§3(d), 4(b), 8 (the bitonic networks, now
  §8(d)) and 10(a)–(d).
- **NoPatchRuleByDiagonalization**, Part I (#40685), §3 defines derivability with width w and cost
  k. That is §1(c) over B_max(4,w), and presentations are §7(b). Its design should define them by
  import and state the bridge there.
- **ArithmeticTensorProductFormulaPartIV** (#40862) cites §§1–2 and 4–10, including the bitonic
  clauses of §8(d). **ArithmeticTensorProductFormulaPartVIII** (#40870) cites §§1–2.
- **LocalCertificationOfGraphProperties** (#40836) cites §3(a) as an instance of its §10(a),
  triangular systems over a well-founded relation. That general statement stays there.

Likely later consumers:
- ArithmeticTensorPricesPartII §8.1, whose inline derivability and presentations are §1(c) and
  §7(b);
- NEXPNotSubsetPPoly, Layer 1;
- a circuit part of SatisfiabilityComplexity (circuit satisfiability through §3(c)–(d)).

## Sources

All three are recorded in `packages/BooleanCircuitsAndBitArithmetic/sources.toml`; each was
fetched through the sources service and is certified. No text is missing.

- `savage1998`: J. E. Savage, *Models of Computation: Exploring the Power of Computing*,
  Addison-Wesley 1998. The electronic version is on the author's page (cs.brown.edu/people/jsavage/book)
  under CC BY-NC-ND 3.0 US; licence class author-page. Locators:
  - Definitions 2.2.1–2.2.3, pp. 38–40;
  - Definitions 2.4.1–2.4.2, p. 46; Lemma 2.4.1, p. 47;
  - Theorem 2.7.1, p. 60; Section 2.8, pp. 61–62;
  - Theorem 2.12.1, p. 77;
  - Theorem 3.9.7 and its proof, p. 133;
  - Section 6.8.

  The printed page numbers were read from the running heads.
- `batcher1968`: K. E. Batcher, *Sorting networks and their applications*, AFIPS Conference
  Proceedings 32 (1968 Spring Joint Computer Conference), pp. 307–314. This is the author's
  re-typeset copy on his Kent State page, with the original page numbers; licence class
  author-page. Locators: p. 308 (odd–even merging), p. 309 (bitonic sorter), p. 310 (counts),
  p. 311 (Figure 9, switching network with conflict resolution).
- `OAI26lib`: the collection's Lean development, openai/math, folder lean/OAI, Apache-2.0. It is
  machine-written and unrefereed, consulted as text, and cited as locators of forms only; licence
  class author-page.

## Risks

1. **Second definitions of the same object.**
   - NEXPNotSubsetPPoly (open pull request #5466, not on the board's merge order) defines in its
     `Suggested.lean` a `Circuit` with binary gates, constant and input wires, one output and size
     the number of gates. That is a one-output circuit over B₂. If it merges first, §1 must state
     the bridge (same evaluation, same size) instead of competing with it.
   - ArithmeticTensorPricesPartII §8.1 and NoPatchRuleByDiagonalization Part I §3 each define
     derivability inline. Unless the consumers import §1(c), the tree will have three homes for
     one notion.
2. **ComparisonSortingAndSelection §4.5 is not formalised.** Tau Ceti has the networks, their
   depth and the zero–one principle, but not the odd–even merge sort. §§8(c), 9(b) and 10(a) can
   use the bitonic network of §8(d), owned here, or be stated for any sorting network with its
   count as a parameter. The design should do so, so that no headline waits on that section.
3. **Formalisation cost.**
   - Exact counts compose only if the circuit API carries exact size lemmas for composition,
     juxtaposition, substitution and renaming.
   - A basis with heterogeneous arities needs a careful encoding (functions of `Fin m → Bool` for
     varying m).
   - Depth is a second invariant everywhere.

   Change 4 of the Scope keeps the theorems as upper bounds; exact sizes are Checks on small
   instances.
4. **Lean core names can move.** The `BitVec` and `Std.Sat` names cited are those of the pinned
   toolchain v4.37.0-rc1 and may change at a toolchain bump.
5. **Large exhaustive Checks are computations.** The filed text has Checks such as 299,593 traces
   and networks at h = 10. These cannot go into `Suggested.lean`, and a roadmap states no
   algorithms. The design keeps its Checks small, or states them as counts.
6. **Sources.** All three are legally readable and fetched.
   - Savage's chapter files encode digits in a broken font, so page numbers must be read from the
     page images. This was done for every page cited above.
   - Savage, Theorem 6.8.3, has a printed misprint in the bitonic depth, so counts come from
     Batcher.
   - The Lean development is unrefereed and is never used as a proof.
