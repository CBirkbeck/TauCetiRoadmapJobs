Verdict: design
Name: RankTestsAndBlockApproximation
Base: none
Owner: none

## Scope

This roadmap is about tuples of square matrices that can be approximated, up to a small fraction of the dimension, by direct sums of copies of a few small templates. It proves that such tuples cannot drive rank tests: matrices built from them cell by cell cannot separate zero-sum inputs from charged inputs by their rank. The obstruction is geometric. Under a price system on the Euclidean plane with Euclidean wires, every product of operators built from approximable letters costs little to move along a strip, and the shear of a group costs a lot. The final statement is the detector form that the source development's surface argument uses (R11). It is reached through three intermediate exclusions: recipes near the shear (R6), reading messages by rank (R7) and testers on the book of an affine plane (R9).

The source is the formal library of the OpenAI Math Release (OAI26lib, folder `lean/OAI/AlgebraicGeometry/FunctionFieldBSD/RankTests` and the files named below, at commit 25d68c0), read as text; nothing was built. The manuscript *The Tate conjecture for divisors in positive characteristic* (OAI26TCD, Section 2) proves a different statement, Theorem 2.7. It is used only for the comparison paragraph below. The filing (board issue #40598) is the companion of RankTestsAndBlockApproximationPartII (#40600, the extraction of tuples from codes), which builds on R1.

Abbreviations:
- SP = SpectralPointsOfPlacedTensors;
- AP2 = ArithmeticTensorPricesPartII;
- PC = PlanarPricesInPositiveCharacteristic;
- AS = AsymptoticSpectra;
- QR = QuiverRepresentations (RepresentationTheory/QuiverRepresentations);
- ESCG = ElementarySubgroupsOfChevalleyGroups;
- SRGD = StronglyRegularGraphsAndDesigns;
- DC = DivisorClassesOnSurfacesOverFiniteFields;
- RT2 = RankTestsAndBlockApproximationPartII.

The ids R1–R11 are the filed §§1–11, and parts keep the filed letters. New parts get new letters: R1(e), R10(e). The filed §12 and §9(d) are not targets (G6). Status words, as filed: T1 means the route is complete from Mathlib, Tau Ceti, the cited sections and earlier sections; T2 means the statement is exact and the route is an outline of the library's steps. "Given Euc(k)" replaces the filed "given the planar input" (G2).

The roadmap owns:
- **Layer 1, tuples, tests and normal forms (R1–R3).**
  - Tuples on a set of letters and catalogues of templates. Nearness. Approximability over a catalogue as the least relation closed under five rules. Lightness. Base change (R1).
  - Programs of multilinear gates that read each cell once, their runs, propagation of approximability, parallel products and twists (R2).
  - Depth along lines, stability, packing and the propagation principle (R3).
- **Layer 2, costs of matrices (R4).** Euc(k). The cost of a matrix between two placements under a price system. Closure of cost bounds under Zariski closure. The calculus of costs.
- **Layer 3, exchange (R5–R7).** Strips and excess, and no cheap shear given Euc(k) (R5). Recipes in approximable letters cannot approximate the shear (R6). Rank cannot read messages through approximable letters (R7).
- **Layer 4, testers and detectors (R8–R11).** The book of the affine plane over a finite field (R8). Testers and their exclusion (R9). Slots, vaults and detector tests, with base change (R10). The detector exclusion and the compression of a detector to a tester (R11).

Not restated here, cited by name and section:
- SP §§1.3, 1.4, 3.1, 4.1–4.3, 4.5, 5.1;
- PC §3 (PC3), PC4(a)(i), PC4(c);
- AP2 §§8.4, 9.3(b);
- AS §3.2; QR §§1.1, 4.1; ESCG §0.3; SRGD §5.4 and Layer 5.

Not in this roadmap:
- The extraction of tuples from codes. It is RT2's.
- The manuscript's form of simultaneous approximation (OAI26TCD Definitions 2.1–2.3, Zariski closures in End(M)^D over the algebraic closure of 𝔽_p) and its Theorem 2.7. DC Layer 7 states them, with Theorem 2.7 as the named input J6 (DC §7.3), which no statement asserts. This roadmap neither proves J6 nor uses it.
- The existence of planar price systems. AP2 §9.3(b) owns characteristic 0 and PC owns prime characteristic.
- The manuscript's Corollaries 2.14 (p. 13) and 2.22 (p. 17). The library's rank-test folder has no counterpart. They are owned by no roadmap.
- The surface argument that consumes R11 (DC; the library's `Assembly/TateSurface.lean`).

**Comparison with the manuscript** (the filed §§9(d) and 12, kept as a Scope paragraph with Checks; no target). The design writes this paragraph in its Scope, one line per difference, and cites only the manuscript's printed numbers. The manuscript works:
- over the algebraic closure of 𝔽_p;
- with symbols in ℤ/n, n = ℓ^t, and a subgroup H_t of bounded order;
- with s + 1 columns, s ≍ t² a prime power, and h rows with signs ±1;
- with approximation in the sense of its Definition 2.3 (p. 8);
- with tests of its form (2.1) (Definition 2.5, p. 9) and an asymptotic workspace bound log dim W = o(st) (Theorem 2.7, p. 9).

R9(c) has:
- integers in place of ℤ/n, and no subgroup;
- one level n, with explicit inequalities;
- n² columns and any integer signs;
- #W ≤ n^D;
- lightness in place of Definition 2.3;
- every field, given Euc (G2, G4).

Neither statement is deduced from the other here. The manuscript's exchange obstruction (Definition 2.11 and Lemma 2.12, p. 10) corresponds to R5(d)–R6(b), and its Theorem 2.20 and Lemma 2.21 (p. 15) to Euc(k) and R4(c). Its route for the detector-type statement (Section 7, Subsections 7.2–7.3, p. 37) chooses rows and columns by leading monomials, where R11 uses one-dimensional simple quotients. The relation with DC goes to Consumers (G6).

**Decisions of this triage** (the design follows them):

- **G1. A new roadmap: not a duplicate, a Part II, or a merge.**
  - *Not a duplicate.* No roadmap on main, in an open pull request or on the board states R1–R11. The searches covered approximability over catalogues, rank tests, tuples of matrices, rank fractions, block approximation, read-once tests, prices of matrices, strips, the shear, degenerations of extensions, affine planes as designs, testers and detectors. The nearest hits are about other objects: SchurWeyl Layer 10 (invariants of matrix tuples), StructuredBlockOperators (#260, numerical block approximation), DC Layer 7 (the manuscript's definitions, stated for J6 only), and FriedmanAndBlockedRankTests (statistical rank tests).
  - *Not a Part II.* The closest roadmaps are SP, AP2 and PC, and this roadmap consumes them. Its objects (tuples, catalogues, programs, strips, testers, detectors) continue none of them.
  - *Not a merge.* DC's design places the proofs of its joint statements outside its scope, and R9(c)/R11 are not J6 (comparison paragraph). PC (#40596) is a supplier. RT2 (#40600) is this roadmap's consumer.
  - *Name.* Kept. It is unused on main, at the open heads and on the board, and RT2 already cites it.
- **G2. The planar hypothesis is Euc(k), and "prime characteristic" goes.**
  - Euc(k) says: some price system on ℝ² over k (SP §5.1) has the Euclidean distance as its wire pseudometric.
  - Every filed "given the planar input, let k have prime characteristic" becomes "given Euc(k)". The library assumes prime characteristic only because its class `Prices.Existence` (`SpectralPrices/Spec.lean`) is stated there. Nothing in R5–R11 uses the characteristic.
  - Euc(k) holds over every field:
    - in characteristic 0 by AP2 §9.3(b);
    - in characteristic p by PC4(c), which PC derives from PC3 through PC4(a)(i);
    - each with its supplier's status.
  - The filed hypothesis (a dual-test price on ℝ² with Euclidean wires, AP2 §8.4) implies Euc(k) by PC4(a)(i). So the general statements contain the filed ones, and these become Checks.
- **G3. Costs are taken under price systems, not dual-test prices.**
  - R4 and R5 use only the following laws:
    - price 0 at 0 and nonnegativity;
    - additivity under ⊗ on nonzero tensors;
    - monotonicity under restriction;
    - the sum constant;
    - the wire value H(E_ab(q)) = d(a, b)·log₂ q;
    - the tree (star) bound for shared-bit prices;
    - transport;
    - price 0 for one-site tensors.
  - Every price of SP §4.1 has all of these, with the scale as sum constant (SP §§4.2–4.3).
  - So the cost of a matrix is defined for a price system on any pseudometric space (SP §5.1), and the closure R4(c) is SP §4.5 at the finite set of sites involved.
  - The filed "specialisation" route of §4 (a dual-test price restricted to a finite set of sites is a price with sum constant its width) is PC4(a)(i). It is cited, not planned again.
- **G4. Every field, by base change.**
  - The exclusions R6(b), R7(b) and R9(c) need k infinite, and R11 needs k algebraically closed. In each, the hypotheses on the letters and the conclusion are about matrices over k, and they survive extension of scalars:
    - rank is unchanged (Tau Ceti `Matrix.rank_map`);
    - a ring automorphism of k extends to k(X), acting on coefficients, and to an algebraic closure;
    - approximability passes along base change, by induction over the five rules (R1(e));
    - for detectors, the subspace inclusions, dimensions, idempotents, units and injectivity on subspaces of R10 pass along base change, by flatness (R10(e)).
  - Hence R6(b), R7(b) and R9(c) hold over every field k given Euc(k(X)), and R11 holds over every field given Euc of an algebraic closure. With G2, all four then hold over every field.
  - The design states the library's forms (infinite or algebraically closed k) as the main statements and the every-field forms as corollaries. If a step of the base change fails, the every-field forms are dropped and the Risk is recorded.
- **G5. Any finite abelian group in the exchange layer.**
  - The library assumes g + g = 0 because it uses the identity sh·bk·sh = swap.
  - Over any finite abelian G, put bk⁻(x, y) = (x − y, y). Then sh·bk⁻·sh is (x, y) ↦ (−y, x), which is the swap followed by negation of one register. Also bk⁻ = (1 ⊗ neg)·bk·(1 ⊗ neg).
  - Negation of one register is a bijection of an index set at one site, so it does not change costs (R4(d)).
  - So R5(d), R6(b) and R7(b) hold for every finite abelian group, and exponent 2 is a Check. R9 uses J = {0, 1}^n under addition modulo 2, a special case.
- **G6. DC is a consumer.**
  - This roadmap cites no DC section. The filed citations of "DC §§4, 6, 8, 9, 11" are stale: DC's design numbers the planar input §6, J6 §7.3 and the joints J7–J8 §§8.4–8.5, and makes the deduction Layer 9.
  - The filed remark "the planar input is (P_L) of DC §4(d)" is dropped, because PC4(c) owns the planar forms.
  - The filed §12 and §9(d) become the comparison paragraph above. The relation with DC is recorded under Consumers.
  - This keeps the direction of supply one-way: SP, AP2, PC → this roadmap → RT2, DC.
- **G7. The three filed additions become own sections, each written in the supplier's generality, with one sentence saying which supplier layer it belongs in.** An addition cited on a Needs line deadlocks the package gate.
  - *Ranks of Kronecker products and block sums of finite families.* For a finite family of matrices over a field, the empty family included, the rank of the family's Kronecker product (Tau Ceti `Matrix.kroneckerPi`) is the product of the ranks, and the rank of the block-diagonal matrix is the sum. This belongs beside AS §3.2, which proves the two-matrix cases as own lemmas.
  - *Line degeneration of extensions.* For representations U, V of a quiver over a field and an arrow family c:
    - E_(x·c) ≅ E_c for x ≠ 0;
    - E_0 = U ⊕ V;
    - every short exact sequence 0 → U → E → V → 0 is isomorphic to some E_c with both ends fixed.

    This belongs beside QR §4.1. R3(b) uses only the first two clauses, and only for one vertex.
  - *Lines through a point of the affine plane.* Over a field F, two lines of F² with different slopes through p meet only at p. Hence, for F finite and x a function on F² with values in an abelian group, x(p) is recovered from every line through p, from pairwise disjoint data. The full statement that AG(2, F) is a resolvable 2-(q², q, 1) design belongs in SRGD Layer 5 beside §5.4. It is optional here, because R8 needs only the two-line fact.
- **G8. Names and routes.**
  - Layers and sections are named by their mathematics. The filed "first, second, third and fourth forms" become R6(b) "recipes near the shear", R7(b) "reading messages by rank", R9(c) "testers" and R11 "detectors".
  - The filed T2 outlines (R2(b), R3(b), R3(d), R11(a)) are written out by the design as complete routes, step by step, as R11's seven steps are filed. Where a step cannot be written, it stays T2 with its library locator and a Risk.
  - Library identifiers appear only as locators: the file plus the declaration name, as in `Rectangles/Shear.lean` (`shear_hard`). A line of a source file is never cited.
  - Manuscript citations use its printed numbers and pages, never lines of `build/main.tex`.
- **G9. The acceptance test.** Euc(k) cannot be stated at the pins. AP2's package left §8.4(d) out of its Lean file for this reason, and PC G7 says the same of PC3. `Suggested.lean` should therefore state:
  - the definitions and statements of R1–R3 and R2(b)–(c);
  - the definitions of R7–R10;
  - R7(b), R9(c) and R11(b) as implications from a price-free named Prop, the conclusion of R6(b) quantified over all its data ("recipes in approximable letters stay away from the shear");
  - R6(b) in the README only.

  The design may instead state the forms outright, if it says which supplier statements the sorry stands for. No sorry'd data is allowed. Types live in `Type`, as in the library.

## Final targets

Conventions: k is a field. For a finite X, #X is its number of elements and bits X = log₂ #X (0 for X empty). A matrix on a finite M is an M × M matrix over k. ρ(m) = rank m / #M is the rank fraction (0 for M empty). ⊗ is the Kronecker product and 1_X the identity. The matrix of a map of finite sets sends e_x to e_f(x). τ = 2^(−2000). Λ* is Λ with an extra letter ∗, read as the identity.

1. **R1, tuples and approximation over a catalogue.** Status T1, except (e), which is G4.
   - (a) Definitions:
     - a tuple on a set Λ is a finite-dimensional space V with endomorphisms op(a), a ∈ Λ;
     - maps, isomorphisms and short exact sequences of tuples are those of representations of the one-vertex quiver with one loop per letter (QR §1.1), written out for any Λ;
     - the tuple of letters L : Λ → matrices on M;
     - finite products and copies t^I;
     - a catalogue is a finite family of templates, and its size is the sum of their dimensions.
   - (b) t is δ-near u if some linear isomorphism f : V_t → V_u intertwines the operators on a subspace S with dim V_t ≤ dim S + δ·dim V_t. S need not be invariant.
   - (c) "Approximable over C with error e" is the least relation that:
     - contains the templates at error 0;
     - is closed under finite products at a common error;
     - descends from t^I to t for I finite nonempty;
     - passes along δ-nearness from error e to every e′ ≥ e + δ;
     - passes from the middle term u of a short exact sequence t → u → v to t × v at the same error.
   - (d) Letters L : ℤ × Λ → matrices on M are light at (K, n) if one catalogue of size at most n^K and one ring automorphism σ of k make every tuple a ↦ σ(L(z, a)) approximable with error n^(−30).
   - Facts:
     - isomorphic tuples are 0-near;
     - nearness composes with errors added and passes to products;
     - nearness is symmetric (f⁻¹ and f(S)), which RT2 uses;
     - approximability passes to isomorphic tuples, larger errors and powers.
   - (e) Base change: for a field extension K/k, the base change of a tuple approximable over C with error e is approximable over the base-changed catalogue with error e. Lightness passes from k to k(X) and to an algebraic closure.
   - Checks:
     - the zero tuple is approximable at every error, negative ones included;
     - a tuple of positive dimension is δ-near another only for δ ≥ 0.
   - Locators: OAI26lib `RankTests/Approx.lean` (`Tuple`, `Catalog`, `Near`, `SES`, `App`), `MatrixTuples/Base.lean`, `Theorem.lean` (`Light`).
2. **R2, programs that read each cell once.** Status: (a) definitions; (b) T2, to be written out (G8); (c) T1 from the R7 rank facts and G7.
   - (a) Definitions:
     - for finite cells C and workspace W, a gate is a multilinear form on (k^(Λ*))^C, and a program is a W × W array of gates;
     - run(g; L) is the matrix on W × ∏_i M_i whose entries are the gates evaluated at the entries of the letters at each cell;
     - for Λ finite, run(g; L) = Σ_α D_α ⊗ ⊗_i L_i(α_i).
   - (b) For a family of programs g_ξ (ξ ∈ Ξ) and a catalogue Γ, the family's catalogue has one item per choice of a template at every cell, and its size is #W·(size Γ)^#C. If the letters at all cells are approximable over Γ with error e, the tuple ξ ↦ run(g_ξ; L) is approximable over the family's catalogue with error #C·e.
   - (c) Parallel product: for an injection A × P → C there is G on C with workspace W^A whose rank fraction is the product over A of the rank fractions of g at the cells of each a (M nonempty). Twist: for a ring automorphism σ there is G with ρ(run(G; σ(L))) = ρ(run(g; L)).
   - Locators: `MatrixTuples/Gate.lean` (`run`, `catalog`, `size`, `app`), `MatrixTuples/Lift.lean`, `Decoding/Gang.lean` (`Program`, `frac`, `gang`, `twist`).
3. **R3, line closure and packing.** Status: (a), (c) definitions; (b), (d) T2, to be written out.
   - (a) Depth: t is at depth 0 if a finite product of templates is e-near t. It is at depth m + 1 if, for some endomorphisms d(a), every t + x·d with x ≠ 0 is at depth m. t is stable if some t^I, I finite nonempty, is at some depth.
   - (b) Every tuple approximable over C with error e is stable over C with error e. This uses the first two clauses of G7's line degeneration, for one vertex.
   - (c) Packed at (s, δ): up to an error through at most δ·#A coordinates, the letters are a retract of r copies of one tuple of dimension at most 3s, with r·b ≤ 2#A.
   - (d) Propagation: let 0 < s and size C ≤ s. Every property of letters on A that holds for packed letters, and holds at L whenever it holds at L + x·D for all x ≠ 0, holds at every L whose tuple is at some depth with error δ.
   - Locators: `MatrixTuples/Border.lean` (`Border`, `Stable`, `split`, `App.stable`), `MatrixTuples/Pack.lean` (`Packed`, `Border.propagate`).
4. **R4, costs of matrices under a price system.** Status: (a), (b) definitions; (c), (d) T1 from SP.
   - (a) Euc(k) is as in G2. Checks: the filed dual-test form implies it (PC4(a)(i)), and it holds in characteristic 0 (AP2 §9.3(b)) and p (PC4(c)).
   - (b) For a price system H on a pseudometric space X over k (SP §5.1), placements L, M of finite index sets (SP §1.3) and a matrix A, cost(A; L → M) is the price of the placed tensor of A. leg(s) places a whole index set at s.
   - (c) Closure: if every table of a set 𝒜 costs at most b at a placement, so does every table in the Zariski closure of 𝒜. Curve form: for k infinite and A(t) polynomial in t, cost(A(t)) ≤ b for t ≠ 0 implies cost(A(0)) ≤ b. This is SP §4.5 with SP §3.1(d).
   - (d) Calculus, with δ(g) the shared-bit price of the finite set g of sites:
     - cost(0) = 0;
     - cost(A + B) ≤ max + δ(g);
     - cost(AB; L → M) ≤ cost(A; L → N) + cost(B; N → M);
     - Kronecker products add, with equality for nonzero factors;
     - cost is invariant under bijections respecting the factors at each site;
     - cost(A; leg s → leg s) = 0;
     - cost(1_X; leg s → leg t) = d(s, t)·bits X;
     - transport of rows and columns.
   - Checks: with L = M = leg(s) every matrix costs 0; with #X = 2, cost(1_X; leg s → leg t) = d(s, t).
   - Locators: `Rectangles/Market.lean` (`cost`, `cost_closed`, `cost_add`, `cost_mul`, `cost_kron`, `cost_reindex`), `SpectralPrices/Spec.lean` (`Existence`).
5. **R5, strips and the shear.** Status: (a) definition; (b), (c) T1; (d) T1 given Euc(k).
   - (a) A strip with second register B consists of:
     - a price system on ℝ² over k with Euclidean wires;
     - reals l, r, a, b with r − l = 3, (a − b)² ≤ 1 and (a − b)²·bits B = 1000.

     excess(M) = cost(M; zone(r) → zone(l)) − 3(bits A + bits B), where zone(x) places A at (x, a) and B at (x, b).
   - (b) The filed (i)–(vii):
     - (i) the sum bound with +10;
     - (ii) the factorisation bound through X with a free height c;
     - (iii) excess ≤ 1 when bits A ≤ bits B/1000;
     - (iv) excess ≤ 0 at rank ≤ τ·#A·#B;
     - (v) repair by a low-rank difference, +10;
     - (vi) invariance under 1_X ⊗ ·;
     - (vii) monotonicity under right factors R ⊗ 1_B, and the two-sided bound with 3(bits A′ − bits A).
   - (c) For a finite abelian group G, sh = (x, y) ↦ (x, x + y), bk = (x, y) ↦ (y + x, y) and bk⁻ = (x, y) ↦ (x − y, y). Then sh·bk⁻·sh is (x, y) ↦ (−y, x). In exponent 2, bk⁻ = bk and this is the swap (ESCG §0.3, the case n = 2, t = 1).
   - (d) Given Euc(k), for every finite abelian G with bits G ≥ 1000, some strip with second register G has excess(sh) > 25 (G5).
   - Check: the margin 2√(81 + d₀²)·bits G ≥ 18·bits G + 100 > 75 + 18·bits G, where d₀² = 1000/bits G.
   - Locators: `Rectangles/Strip.lean` (`Strip`, `excess`, `route`, `small`, `low`, `repair`), `Rectangles/Shear.lean` (`triplet`, `shear_hard`).
6. **R6, recipes near the shear.** Status: (a) T1 from R3–R5; (b) T1 given Euc(k).
   - The stage at position i is Σ_j M(i, j) ⊗ T(i, j), and the recipe of a list is the product of its stages.
   - (a) Let k be infinite, the tuple of M approximable over C with error δ, size C ≤ w, 3w ≤ 2^(bits B/1000) and (length)·δ ≤ τ. Then every strip with second register B gives every recipe excess ≤ 15.
   - (b) Given Euc(k), let k be infinite and G finite abelian with bits G ≥ 1000, under the hypotheses of (a) with B = G. Then for every S, T, R and list, rank(1_S ⊗ sh − recipe·(R ⊗ 1_G)) > τ·#S·#G².
   - Corollary (G4): (b) holds for every field, given Euc(k(X)).
   - Locators: `Rectangles/Recipe.lean` (`recipe_app`, `impossible`).
7. **R7, reading messages by rank.** Status: T1 given Euc(k).
   - A family A_j reads j with errors (b, e) if rank A_j ≥ (1 − b)·#S and rank A_j′ ≤ e·#S for j′ ≠ j.
   - Given Euc(k), let k be infinite, J a finite abelian group, G = J^I with bits G ≥ 1000, and #I·(b + #J·e) ≤ τ. Take catalogue bounds as in R6 with B = G, #I·δ ≤ τ, and every M_g approximable. Then the letters M_g(i, ·) cannot read g(i) for all g and i.
   - Rank facts used: subadditivity, Mathlib `Matrix.rank_submatrix` and `Matrix.rank_add_rank_le_card_of_mul_eq_zero`, Tau Ceti `Matrix.exists_eq_mul_fin_rank` and `Matrix.rank_le_iff_exists_mul_mul_eq`, and block sums (G7).
   - Corollary (G4): every field, given Euc(k(X)).
   - Locator: `Decoding/Letters.lean` (`correct`, `Gets.mul`, `message`, `no_letters`).
8. **R8, the book of an affine plane.** Status T1 from G7's two-line fact.
   - Let n > 1 and F be a field of order n². Messages are maps F² → {0, 1}^n, read as integers below 2^n. The book has one cell per non-vertical line of F² and two cells per point.
   - For every point p and digit string j there is an injection of F × F into the cells along which, for every slope m, the record of every message sums to val(x(p)) − val(j). With rows R and integer signs s(r), the same holds row by row, scaled by s(r).
   - Locator: `Decoding/Grid.lean` (`record`, `probe`, `grid`).
9. **R9, testers.** Status: (a) definition; (b) T1; (c) T1 given Euc(k), from R2, R7, R8.
   - (a) A tester with gap α for (s, L): a program on R × (n² columns) whose run has ρ ≥ 1 − n^(−10) when every row sums to 0, and ρ ≤ α when every row r sums to s(r)·d for one integer d with 0 < abs(d) < 2^n.
   - (b) Largeness of n for (α, D, K, r), with cap(D, K, r, n) = (n^D)^(n²)·(n^K)^(3rn⁴). For 0 ≤ α < 1, every large n is large.
   - (c) Given Euc(k), let k be infinite and W, M nonempty, with a tester of gap α ≥ 0, n prime (or a field of order n² given) and large, #W ≤ n^D, and L light at (K, n). Then this is impossible.
   - Corollary (G4): every field, given Euc(k(X)). Mathlib: `GaloisField`, `one_add_mul_le_pow`.
   - Locators: `Decoding/Numbers.lean` (`cap`, `Large`, `often_large`), `Decoding/Tester.lean` (`Tester`, `Tester.refute_field`, `Tester.refute`).
10. **R10, detectors.** Status: (a)–(d) definitions; (e) T1 (G4).
    - Fix q, Pos = {0, …, q} and a commutative k-algebra C.
    - (a) Slots (three subspaces H, V, H⁺ of C^ι) and tags. A detector test has rows, columns, terms, tags and coefficients. output(S) is the span in Row-families of ⊗_(i∈Pos) C^ι, rank(S) is its finrank, and score(S) = rank(S)/(#ι)^(q+1).
    - (b) Vaults and goodness at n.
    - (c) Corrected matrices and the gap δ.
    - (d) Words, letters affine in L, and working detectors at (δ, K, n, sign).
    - (e) Base change of a working detector along K/k.
    - Locators: `FrobeniusGraphDetection/Test.lean` (`Slot`, `Test`, `output`, `score`), `Theorem.lean` (`Vault`, `Vault.Good`, `Vault.Correct`, `Vault.Gap`, `word`, `Reads`, `Works`).
11. **R11, the detector exclusion.** Status: (a), (b) T2 given Euc(k), to be written out (G8). Mathlib: `IsSimpleModule.finrank_eq_one_of_isMulCommutative`, `PiTensorProduct`, `Nat.exists_infinite_primes`.
    - (a) Let k be algebraically closed and C finite-dimensional, with b(D) = 1 + #Col·(2(dim C + 1))^(q+1), α = max(0, 1 − δ/b), n prime and large for (α, 1 + K(q + 1), K, q + 1), b ≤ n and b/δ ≤ n^10. Given Euc(k), there is no working detector. The route compresses one into a tester with gap α and at most n^(1+K(q+1)) workspace elements, against R9(c), in seven steps:
      - observation by simple quotients;
      - the square operator;
      - the kernel bound on zero-sum words;
      - the rank bound on charged words;
      - dimension counts;
      - the program;
      - assembly.
    - (b) Given Euc(k): for every k, C, q, D, δ > 0 and K, n₀ there is n ≥ n₀, depending only on q, δ, K, #Col and dim C, such that no working detector exists at (δ, K, n, sign) for any sign, R, vault, M, Λ, G and L.
    - Corollary (G4): every field, given Euc of an algebraic closure.
    - Locators: `Compression/Observe.lean` (`observe`), `Compression/Algebra.lean`, `Compression/Proof.lean` (`impossible`, `obstruction`), and the class `Theorem` of `Theorem.lean`.

## Suppliers

Merge order: SP and AP2 are open pull requests, at positions 510 and 512 of the board's merge order. PC is a triaged target (#40596) whose design has not been written. It must enter the order after AP2 and before this roadmap. The rest are on main.

- **SpectralPointsOfPlacedTensors** (#6836): placed tensors and ordinary sums (§1.3); the restriction calculus (§1.4); the span and curve lemmas (§3.1(b)–(d)); prices on a finite party set and their laws (§§4.1–4.3); closure (§4.5); price systems (§5.1).
- **ArithmeticTensorPricesPartII** (#6991): dual-test prices and their laws (§8.4(a)), for the Check of R4(a); characteristic 0 of Euc (§9.3(b)).
- **PlanarPricesInPositiveCharacteristic** (#40596): PC4(a)(i), from dual-test prices to price systems; PC4(c), the planar forms in characteristic p, including (S)_p, a Euclidean price system; PC3. PC's triage keeps PC1–PC4 = its filed §§1–4, so the filed "§3" here is PC3.
- **AsymptoticSpectra** §3.2: the ranks of the Kronecker product and the block sum of two matrices. The family version is G7's own section.
- **QuiverRepresentations** §§1.1, 4.1: representations and extension classes. The line degeneration is G7's own section.
- **ElementarySubgroupsOfChevalleyGroups** §0.3: the Weyl element w_ij(t), for R5(c).
- **StronglyRegularGraphsAndDesigns** Layer 5, §5.4: the home of the affine-plane statement (G7).
- **Mathlib:**
  - `Matrix.rank`, `Matrix.kronecker`, `Matrix.rank_submatrix`, `Matrix.rank_add_rank_le_card_of_mul_eq_zero`;
  - `PiTensorProduct`, `Module.finrank`;
  - `IsSimpleModule.finrank_eq_one_of_isMulCommutative`;
  - `GaloisField`, `one_add_mul_le_pow`, `Nat.exists_infinite_primes`;
  - `MvPolynomial.zeroLocus` (through SP §3.1).

  All are checked at the pin.
- **Tau Ceti:** `Matrix.kroneckerPi`, `Matrix.rank_map`, `Matrix.rank_fromBlocks_zero₁₂_zero₂₁`, `Matrix.exists_eq_mul_fin_rank`, `Matrix.rank_le_iff_exists_mul_mul_eq`. All are checked at the pin, in `TauCeti/LinearAlgebra/Matrix/Rank.lean` and `Kronecker/Pi.lean`.

## Consumers

- **RankTestsAndBlockApproximationPartII** (#40600). It uses R1(a)–(c), the Facts of R1 and the conventions on isomorphisms and short exact sequences, cited by the filed numbers. The design keeps R1's numbering, or gives RT2 a filed→design table. Symmetry of nearness is added to R1's Facts for it.
- **DivisorClassesOnSurfacesOverFiniteFields** (#40552, design submitted). The provenance paragraph of its Scope describes the library's route to the surface statement. That route uses the class `Coding.Theorem`, which is R11(b) here, together with the class `Prices.Existence`, which is the filed hypothesis of R4(a). DC may cite R9(c) and R11(b) there, and in Layer 7 as the library's counterpart of J6. This roadmap cites no DC section (G6).
- **PlanarPricesInPositiveCharacteristic.** Its consumer record names this roadmap, through PC3. After G3 the citation is PC4(a)(i) and PC4(c). This is a note for PC's design.

## Sources

- **OAI26TCD.** OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release preprint, December 19, 2026 edition, not peer reviewed.
  - The copy is `paper.pdf` in the repository openai/math at commit 25d68c0 (Apache-2.0, the publisher's own repository): licence class author-page, status certified.
  - Printed numbers and pages, checked in the PDF:
    - Definitions 2.1–2.3 and Example 2.4 (p. 8);
    - Definitions 2.5–2.6 and Theorem 2.7 (p. 9);
    - Definition 2.11 and Lemma 2.12 (p. 10);
    - Corollary 2.14 (p. 13);
    - Theorem 2.20 and Lemma 2.21 (p. 15);
    - Corollary 2.22 (p. 17);
    - Section 7 (p. 35), with Subsections 7.2–7.3 (p. 37).
  - It is used only in the comparison paragraph.
  - The filing writes "Definitions 2.1–2.6". In the PDF, 2.4 is an Example, so the design cites "Definitions 2.1–2.3, Example 2.4, Definitions 2.5–2.6".
- **OAI26lib.** OpenAI, the formal library of the same repository, `lean/OAI`, at commit 25d68c0 (Apache-2.0): licence class author-page, status certified. It is machine-written and unrefereed. It was read as text, and nothing was built.
  - Under `AlgebraicGeometry/FunctionFieldBSD`, the files cited by declaration in the Final targets:
    - `RankTests/` (`Approx`, `Theorem`, `MatrixTuples/*`, `Rectangles/*`, `Decoding/*`, `Compression/*`);
    - `SpectralPrices/Spec.lean`;
    - `FrobeniusGraphDetection/Test.lean`.
  - The consumer files are `Assembly/TateSurface.lean` and `BoundedGerbeExponent/Block.lean` and `UniformBound.lean`.
  - All 30 files named here were read through the sources service at that commit. The filed declarations are where the filing says, and none of the 30 files contains `sorry` or `axiom`. `Extraction/*`, `Codes.lean` and `CodeHom.lean` belong to RT2.
- No book or paper beyond these is needed. G7's own sections and the base change of G4 are standard linear algebra, written in the roadmap. No text is requested.

## Risks

- **The planar hypothesis rests on unplanned inputs.** In characteristic 0, Euc(k) is AP2 §9.3(b), whose route goes back to the inputs of AP2 §8.1. Those are stated with locators only, and their only proofs are the library's. In characteristic p, PC3 and PC4(c) rest on the same inputs, or on PC1(b). R5(d)–R11 are therefore T1 or T2 *given Euc(k)* and cannot be claimed outright. The Status lines must say so (G2, G9).
- **Supplier timing.** PC has no design yet, and SP and AP2 are open pull requests. The design must cite PC by the ids its triage fixed (PC1–PC4), and re-check SP §§4.1–4.5 and 5.1 and AP2 §9.3(b) at their heads when it is written.
- **Length of the outlines.** R11's route covers ten library files, and R2(b), R3(b) and R3(d) are outlines. Writing them out (G8) is most of the design's work. R11(a)'s steps (2)–(3), the square operator and the kernel bound of the cut, are the hardest to state in prose without copying the library's structure. They must be rewritten in the roadmap's own terms.
- **New generality.** G3–G5 are not in the source:
  - price systems in place of dual-test prices;
  - every field by base change;
  - every finite abelian group.

  Each is argued above. If the design finds a gap, it drops that generalisation, keeps the library's form as the statement, and records the reason.
- **Lean statability (G9).** Euc(k) and costs are not statable at the pins. The acceptance test must carry the linear algebra (R1–R3, R7–R11) without sorry'd data. Approximability is an inductive Prop over tuples in `Type`. The detector definitions need `PiTensorProduct` of a family of C^ι, which elaborates in the library at a Mathlib of December 2026; this must be checked at the pins.
- **Additions.** All three become own sections (G7). Citing them as additions on a Needs line deadlocks the package gate.
- **Constants.** τ = 2^(−2000), the margins 10, 15 and 25, the exponents n^(−10), n^(−20) and n^(−30), and cap are exact. Every Check that uses them must be recomputed by the design.
