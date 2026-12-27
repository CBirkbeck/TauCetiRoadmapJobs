Verdict: part-ii
Name: ApproximateCommutationInRankedRingsPartII
Base: ApproximateCommutationInRankedRings
Owner: none

# Approximate commutation in ranked rings, Part II: projection-valued measures on index pairs with triangle tests, conditioning along a graph, the square readout, plans and the solution theorem

## Scope

This is Part II of a three-part family filed on the board:
- **Part I**, ApproximateCommutationInRankedRings (board issue #46124; triaged `design`, brief at
  `packages/ApproximateCommutationInRankedRings/target.md`; design #47901, blocked). It holds pseudo-rank functions
  with supports and renaming, principal right ideals and their dimension, MDS codes as a hypothesis, the repair
  theorem 6.6, joint readouts (§7), graphs with the two-set edge property (§8), prediction (§9), rounding data,
  parameter sets and rules (§10).
- **Part II**, this entry (board issue #46269).
- **Part III**, ApproximateCommutationInRankedRingsPartIII (#46344, available, no brief yet): renamed copies of a
  solution, the tests built from them and the bound on the outcomes they read. It cites this part item by item.

The filed text (`packages/ApproximateCommutationInRankedRingsPartII/filed.md`) is the specification, and the design
reads all of it. The report (`reports/TARGET-ApproximateCommutationInRankedRingsPartII.md`) records the searches, the
check of every filed locator against the source library, and the routes re-derived.

**Why `part-ii`.** The part continues Part I in Part I's own direction and starts where Part I stops.
- Part I builds the tools and stops before any system of measures. Its own scope line says that the input,
  conditioning, the square readout, plans and the solution theorem are Part II's, and its brief (Consumers, C1) lists
  this entry as a consumer citing its items by filed id.
- Every section here applies Part I and restates none of it. §1 uses Part I §§1.1, 1.2, 10.1, 10.6; §§2–3 use Part I
  §§2, 3, 8, 10.5, 10.6; §5 uses Part I §§7.1–7.3, 10.3(b); §6 uses Part I §§7.5, 9.1, 10.7, 10.8; §8 feeds a seed to
  the repair theorem, Part I §6.6.
- So the new roadmap is "ApproximateCommutationInRankedRings, Part II: inputs with triangle tests, conditioning, the
  square readout, plans and the solution theorem". Its Base is Part I.

**Not a duplicate.** Nothing on main, at an open roadmap pull request, in a board package or in either pinned library
states any of the following (report, "Searches"):
- finite projection-valued measures on ordered pairs of indices in a ring with supports, multiplicative along
  triangles up to small rank;
- prescribed values on a graph with a cost of a vertex, peaks of a weighted dimension over sets of edges, localised
  idempotents with low-cost placements;
- the joint readout of eight measures on a square, plans with a rate on a rational grid, or a solution theorem.

The nearest objects are other objects:
- **Projection-valued measures on Hilbert spaces** (OperatorTheory/SelfAdjointSpectralTheory,
  OperatorTheory/UnboundedOperators): spectral measures, another setting.
- **Almost commuting elements in operator algebras** (AmenableTracesOnCStarAlgebras, FactorRigidity): finite-rank
  projections and L² closeness, another setting.
- **Group-valued cochains and their holonomy** (CoboundaryExpansion, Conventions): filed 1.1 compares its triangle test
  with the holonomy there. Comparison only.

**No merge.** I compared the target, by mathematical object and by the source files each restates, with every open
target and design on the board (report, "Board"). None plans this theory:
- **ApproximateCommutationInRankedRingsPartIII** (#46344) is a consumer. It restates the collection's files Stock, Test
  and Quality; this part restates Input, Rows, Condition, Nice, Square, Shadow, Plan, Rig and Solve. Its objects
  (renamed copies of a solution, tests, the reading bound) start from a solution of 8.2.
- **ApproximateCommutationInRankedRings** (#47901, design) is the base. Its objects are the tools.
- **ProjectionValuedMeasuresOnRankedRings Parts I–II** (#47861, #47868, designs) supply Part I. Their measures are over
  a ranked ring with no supports, no renaming and no index pairs.
- **StabilityOfCocyclesOnExchangeableArrays** (#47852) restates the collection's folder C08/Split and M1 §12.7:
  exchangeable arrays of a group with a metric. No shared object.
- **RecordingOnMatchedPairs I–II** (#46392, #46393) restate the folders MRP and Cat: correction in additive categories
  with cuts and a length. Another setting, as Part I's brief also records.

**What this part owns.** The filing's §§1–8, the general targets G1–G3 below, and §9 as prose. Worked backwards from the
solution theorem 8.7, the dependencies force this order:
- 8.7 needs 7.3 and 8.6;
- 8.6 needs §§1–7 and Part I §§5–6;
- 7.3 needs §§2–4;
- §6 needs §§1, 5 and Part I §§7.5, 9.1, 10.7, 10.8;
- §5 needs §§1, 2, 4 and Part I §§7.1–7.3, 10.3;
- §3 and §4 each need §§1–2 and are independent of each other;
- §2 needs §1 and Part I §§2, 3, 8, 10.5, 10.6;
- §1 needs Part I §§1, 10.1, 10.6.

Layers, each named by its mathematics:
- **Layer 1, finite projection-valued measures on ordered index pairs with triangle tests (§1).** Triangle tests 1.1;
  inputs 1.2; consequences 1.3 (reversed triples, commutators of non-opposite pairs, the four-term test); G1 as 1.4.
- **Layer 2, prescribed values, rows and the cost of a vertex (§2).** 2.1–2.4.
- **Layer 3, conditioning along the edges of a graph (§3).** Peaks 3.1; their properties 3.2, including that a peak
  uses every edge, 3.2(f); the conditioning theorem 3.3; G2 as 3.4.
- **Layer 4, localised idempotents and low-cost placements (§4).** 4.1–4.3.
- **Layer 5, the joint readout of a square, its probability weights and prediction (§§5–6).** Squares 5.1; the
  readout 5.2, with agreement on heavy outcomes 5.2(e) and their total 5.2(f); probability weights 6.1; the prediction
  theorem 6.2.
- **Layer 6, plans (§7).** The nineteen conditions 7.1; three steps 7.2; the plan theorem 7.3.
- **Layer 7, the solution theorem (§8).** Weighted sums and rounded values 8.1; solutions 8.2; the second idempotent
  8.3; model and inserted elements 8.4; their bounds 8.5; 8.6; the solution theorem 8.7; G3 as 8.8.
- **Applications and comparison with the manuscript (filed §9).** Prose only. No statement and no status.

**Boundaries.** Imported or compared, never restated:
- everything Part I states, at the items cited (Suppliers);
- pseudo-rank functions, ranked rings and finite projection-valued measures, which enter through Part I §1.1 and Part
  I's Notation (ProjectionValuedMeasuresOnRankedRings, through Part I);
- group-valued cochains and the holonomy of a triangle (CoboundaryExpansion, Conventions), for a comparison;
- complete orthogonal idempotents, products of commuting idempotents, corner rings, finite means and permutations
  (Mathlib); Markov's inequality for finite sums (Tau Ceti).

**Not in this part.** As filed:
- Part III's tests, renamed copies and reading bound. Nothing of them is stated here.
- No ring carrying Part I §1.1 or Part I §1.5 is constructed, and no rounding datum is built: §§1–8 take the
  rounding datum as given and ask no compactness of K.
- The application, which forms an input from a complete family of orthogonal idempotents in a category with a length
  and applies 8.7 at tolerance η/25 (the collection's files Contest and Comm), belongs to the later roadmap that also
  restates the files Lab and Codes.

## Constraints for the design

- **C1, the ids keep the filed numbers.**
  - Every item keeps its filed id k.m with its letters and numbered conditions: 1.1, 1.2(a)–(d), 1.3(a)–(d), 2.1,
    2.2, 2.3(a)–(e), 2.4, 3.1, 3.2(a)–(h), 3.3, 4.1, 4.2, 4.3(a)–(d), 5.1, 5.2(a)–(f), 6.1, 6.2, 7.1 with P1–P19,
    7.2(a)–(c), 7.3, 8.1, 8.2 with (1)–(15), 8.3, 8.4, 8.5(a)–(f), 8.6 and 8.7.
  - Part III's filing cites, in exactly this form: 1.2, 1.2(c), 1.3(b), 2.1, 4.1, 4.2, 4.3(b), (c), 5.1, 5.2, 5.2(a),
    (e), (f), 7.3, 8.1, 8.2, 8.2(5), (6), (8), (14), (15), 8.7, and "§9" for the application's input.
  - The layers group the sections. They do not renumber them.
  - New material takes the next free number and never renames a filed id. 1.3 ends at (d), but a new item is cleaner
    for a new notion: G1 is item 1.4. 3.3 and 8.7 have no letters and are cited bare, so G2 is item 3.4 and G3 is
    item 8.8.
- **C2, citing the base while it is board-only.**
  - Part I is a board design (#47901, blocked), with a brief and no README, and it is not in the merge order. Its brief
    (its C1) keeps every filed id with letters and numbered conditions, and adds 2.2(e) (its G1) and 10.9 (its G2).
    So the filing's citations "Part I §k.m" read as Part I's items k.m unchanged.
  - The filing writes "ApproximateCommutationInRankedRings §k.m" at the first use in a section and "Part I §k.m" after
    that. The README's *Needs:* lines and Dependencies paragraphs must name the roadmap, never "Part I" alone. While
    Part I has no README on main or in an open pull request, use the family's bare form there
    (`ApproximateCommutationInRankedRings 2.4(g)`, the name repeated before every id); prose may keep "Part I §2.4(g)"
    once the Conventions define the abbreviation.
  - Re-read Part I's README at design time and follow the ids it actually has.
  - Part I's brief lists the items this part cites (its C1). Add 2.2(d), which 8.5(e) also uses, and 1.2(a), which G1
    uses.
  - Part I conditions (1)–(13) of 10.6 are used by number: (1) in 7.3; (3) in 8.5(f); (4) in 8.5(d); (5) in 5.2(f);
    (6) in 2.3(d); (7), (8), (9), (11), (12) in §3; (10), (12) in 5.2; (13) in 1.3(d). Condition (2) enters through
    Part I §10.8. These numbers must match Part I's README exactly.
- **C3, the formal carriers are Part I's.**
  - Use Part I's carriers for the structure of 1.1, L(R), dim, rk_U, exc_U, the readout ideal J_x(p, U) of Part I
    §7.1, graphs of closed degree, probability weights, rounding data, parameter sets and rules. Define none of them a
    second time.
  - A finite projection-valued measure p_(x,y) on L is Mathlib's `CompleteOrthogonalIdempotents (p x y)`, as Part I's
    Notation fixes.
  - The input (1.2), prescribed values (2.1), localised idempotents (4.1), squares (5.1), plans (7.1), the auxiliary
    data of 8.3 and solutions (8.2) are structures with data and Prop fields, never sorry'd data.
  - Lean names do not reuse the collection's words, which the filing gives once each in square brackets (triangle,
    input, arena, fork, chain, join, peak, corner, zone, nice, square, plan, rig, digit, solution), or its declaration
    names (`Triangle`, `Input`, `Arena`, `Away`, `Peak`, `Corner`, `Nice`, `Square`, `Pick`, `Labelling`, `Plan`,
    `Rig`, `Solution`). This follows Part I's C3.
- **C4, universes.** Follow Part I's C4. Universally quantified types (K, L and the vertex types I) are stated for one
  universe parameter wherever Part I's carriers allow, not for `Type` alone; R lies in any universe. The type J that
  7.3, 8.7 and G3 produce is existential, so giving it in `Type` (the proof takes `Fin N₀`) restricts nothing.
- **C5, hypotheses where they are named.**
  - The structure of Part I §1.1 is a structure argument. Codes (Part I §1.5) are a Prop hypothesis of 8.6 and 8.7
    only. Bi-invariance (Part I §10.3) is a Prop hypothesis of 5.2(e), 6.2, 8.5(f), 8.6 and 8.7 only. 7.3 asks
    neither.
  - Statements are existence theorems, never total operations with junk values.
  - "L nonempty" is a consequence of an input (G1, 1.4(a)). Keep it in the filed statements as filed, and say so in a
    Check; G3 drops it.
- **C6, statuses and "written here".**
  - Keep the filed T1 marks and the filed arguments: the Checks, the comparison of 1.1 with the holonomy of a triangle,
    and the comparisons with M1.
  - G1, G2 and G3 are T1 with the routes given below, marked "written here". G2 and G3 give their own items to two
    remarks the filing lists as written here: one choice of witnesses in 3.3 serves all pairs, and J in 8.7 can be
    taken finite.
  - The collection's Lean is cited by folder, file and declaration name, for example `Input.pair` (1.3(c)),
    `Input.square` (1.3(d)), `Peak.complete` (3.2(f)), `Input.feasible` (3.3), `Square.heavy_sync` and
    `Square.heavy_bound` (5.2(e), (f)), `Square.shadow` (6.1), `Square.predict` (6.2), `Input.plan` (7.3),
    `Plan.solve` (8.6) and `Input.solve` (8.7).
  - The filed line ranges were checked and are accurate at commit 25d68c0 (report). They are working references and
    stay out of the README.
- **C7, the section on applications (filed §9).**
  - It holds no statement and has no status. One line says how the application forms an input (a complete family of
    orthogonal idempotents with a value map placed on ordered pairs, with the three commutator bounds and the
    failed-product bound) and applies 8.7 at tolerance η/25, citing the collection's files Contest and Comm by
    declaration (`Contest.tests`, `Contest.input`, `comm`).
  - Part III's filing cites "Part II §9" for that input. Keep the line in this section, so that the citation lands.
    The statement Part III needs there belongs to the later application roadmap (Risks).
- **C8, comparison with M1** (OAI26BSD, by printed page; one line per point, no passage copied):
  - Definition 12.8 (finite measurement), p. 761, for the Check of 1.3;
  - §12.3 (prescribing measurements on a graph), pp. 762–765, with (12.4) and (12.5) on p. 763, for the Checks of
    §§2–3 and 7;
  - its paragraph on simultaneous outcomes on finitely many vertices, p. 764, for the Check of 5.2;
  - §12.4 (comparison of measurements at two vertices), pp. 765–766, with (12.6) on p. 765, for the Check of §6;
  - §12.5 (commuting operators from polynomial evaluation), pp. 766–769, with its paragraph on predicting a link from
    three other links and (12.8) on p. 768, for the Check of §8.
- **C9, Suggested.lean (the acceptance test).**
  - The headlines 7.3, 8.7, the intermediate theorems 3.3, 6.2, 8.6 and G1–G3 are all stated over Part I's carriers.
    Those exist only in Part I's own roadmap, not in the pinned Mathlib or Tau Ceti. They are not statable at the pins
    without defining Part I's notions a second time, which C3 forbids. The family precedent applies: state what is
    statable at the pins, and give the headlines' Lean shapes in the README.
  - Statable from Mathlib alone, each with `sorry`:
    - 1.3(a), for any function `rk : R → ℝ` on a ring with `rk (f - g) ≤ rk f + rk g`, `rk (f * g) ≤ rk f` and
      `rk (f * g) ≤ rk g`: `rk (c * b * a) ≤ rk (a * b * c) + rk (a * b - b * a) + rk (a * c - c * a) +
      rk (b * c - c * b)`. The route uses nothing else.
    - 7.2(a), the rate on a rational grid. It is pure real arithmetic over a type Y with μ, f : Y → ℝ.
  - If Part I's carriers are in the pinned Tau Ceti when the design is written, state 7.3, 8.7 and G1–G3 instead.
  - Import only the Mathlib modules used, with no `set_option` and no sorry'd data.
- **C10, non-vacuity Checks** (prose, status "argument"). The hypotheses of the headlines can be met:
  - **An input over every ring with 1.1, for every parameter set.** Take L = {∗}, k constant and p_(x,y)(∗) = 1. Then
    1.2(a)–(c) hold since 1 is supported everywhere and fixed by renaming. All commutators vanish. The product test is
    empty, because dist(k(∗)k(∗), k(∗)) > δ fails when k(∗) = 1. Hence 7.3 applies to every ring with 1.1.
  - **8.7.** Take this input over Part I's non-vacuity ring with codes (Part I brief, C10: the restricted tensor
    product over ℕ of copies of ⋃_n M_(n!)(F), F infinite). Take K the trivial group, or any compact group with a
    bi-invariant metric, a rounding datum by Part I §10.2 and a parameter set by Part I §10.6(a).
  - The construction of such a ring stays in Part I's Check and the later roadmap (Part I brief, C10).

## Final targets

**Setting.** K is a group with a metric, g a rounding datum for K (Part I §10.1) with ε, δ, ρ, n and net points z_c,
L a finite type, t a parameter set for g and L (Part I §10.6) with τ, d, ξ, z, e, a, β, α and conditions (1)–(13), and
R a ring with a pseudo-rank function with supports and renaming (Part I §1.1), not assumed positive. m = |L|, S = L ⊔ H
are the choices and penalties of Part I §10.5, and an input E for (t, R) is 1.2: elements p_(x,y)(λ) (x, y ∈ ℕ, λ ∈ L)
and a value map k : L → K. Each p_(x,y) is supported in {x, y}, renamed by ρ_σ to p_(σx,σy), and a family of complete
orthogonal idempotents. For pairwise distinct x, y, z the triple (p_(x,y), p_(y,z), p_(x,z)) passes the triangle test
1.1 at tolerance δ and rank α.

**Headlines, as filed.**

- **(H1) The plan theorem** (7.3; collection `Input.plan`). Let L be nonempty, E an input for (t, R) and η > 0. Then
  there are a finite nonempty linearly ordered type J, a graph G of closed degree at most d on J (Part I §8.1),
  prescribed values W for (E, G) (2.1) and a plan for (W, η). A plan is the data and conditions P1–P19 of 7.1: the
  two-set edge property at τ; a localised idempotent A, a placement s low-cost for (W, good, A), with
  𝔼_i [i not good] ≤ ξ; a pair (x, x′) away from Z_A; and a rate θ = b/N with κ²N ≥ 1, nearly minimal in the sense of
  P14–P15, with P16–P19. Neither bi-invariance nor codes are asked.
- **(H2) The solution theorem** (8.7; collection `Input.solve`). Let K carry a bi-invariant metric (Part I §10.3), L be
  finite and nonempty, R have codes (Part I §1.5), E be an input for (t, R) and η > 0. Then there are a linearly ordered
  type J, a graph G of closed degree at most d on J, prescribed values W for (E, G), and a solution of (W, η) (8.2,
  conditions (1)–(15)). A solution consists of the following:
  - a localised idempotent A, a placement s low-cost for (W, good, A), and a good vertex j;
  - q : K → {1, …, n} with dist(x, z_(q(x))) ≤ ε/10 for all x;
  - an index y, a set side, elements r, D ∈ R and a permutation σ of ℕ, such that:
    - D commutes with its copy ρ_σ D up to η over (Z_A, side, p_A, r, y) in the sense of Part I §6.4 (8.2(14));
    - rk_V(D − p_A·digit_q(s(j), y)) ≤ 20ρ·dim V on V = U_A ∩ rR, where digit_q(s(j), y) = Σ_λ ν(q(k(λ)))·p_(s(j),y)(λ)
      is the integral of the rounded values (8.1, 8.2(15)).

**Main intermediate theorems, as filed** (each T1, with its collection declaration):
- 1.3(c), (d): the commutator bound for non-opposite pairs and the four-term test (`Input.pair`, `Input.square`).
- 3.3, the conditioning theorem (`Input.feasible`): for finite nonempty linearly ordered I, an injective placement s
  and a pair (x, y) away from s(I), there are W and U ∈ L(R) supported off {x, y} with dim U > 0 and
  |S|·mean(s, x, y; U) ≤ (1 + zξ/2)·dim U. Its core is 3.2(f), that a peak uses every edge (`Peak.complete`).
- 5.2(e), (f): agreement via label(i, j) on heavy outcomes, and their total (1 − ξ)·dim U_A (`Square.heavy_sync`,
  `Square.heavy_bound`).
- 6.1, 6.2: probability weights dominating the readouts, and the prediction theorem, a rule Γ with good vertex j_Γ and
  mean error at most 2ρ (`Square.shadow`, `Square.predict`).
- 8.6: under bi-invariance and codes, every plan has a solution (`Plan.solve`).

**General targets beside the filed ones** (each filed target stays as filed):

- **G1, inputs at a tolerance and a rank** (new item 1.4; written here).
  - *Definition.* For reals δ, α, any type L and k : L → K, an input at (δ, α) is a system as in 1.2 whose triangle
    tests 1.2(d) are at tolerance δ and rank α. An input for (t, R) is an input at the δ of g and the α of t.
  - *Statement.* Let E be an input at (δ, α).
    - (a) L is nonempty.
    - (b) 1.3(b) holds.
    - (c) If α ≥ 0, then 1.3(c) holds with α.
    - (d) If L is finite and α ≥ 0, the four-term test holds with 4|L|·α in place of β: under the hypotheses of 1.3(d),
      rk(p_(x,y)(λ)·p_(y,z)(μ)·p_(w,z)(μ′)·p_(x,w)(λ′)) ≤ 4|L|·α.
  - *Route.* (a) is the filed Check of §1: for empty L, 1.2(c) gives 1 = 0, but R is nonzero (Part I §1.2(a)). (b)–(d)
    are the filed route of 1.3. It uses α > 0 only for rk 0 ≤ α and α ≤ 4α, which hold for α ≥ 0, and condition (13)
    only at its last step, 4mα ≤ β. Filed 1.3(c), (d) follow.
  - *Why the library needs it.* The filed 1.2 itself says it uses only δ and α of g and t. With G1 the notion of an
    input and its calculus do not depend on a rounding datum or a parameter set, which enter only from §2 on. 1.4(a)
    also discharges every "L nonempty" that the filed statements carry beside an input.
  - *Check.* The input with L = {∗} of C10 is an input at every (δ, α) with δ ≥ 0 and α ≥ 0. For δ < 0 its product
    test asks rk 1 ≤ α, so it is an input exactly when α ≥ 1.
- **G2, conditioning with one choice for all pairs** (new item 3.4; written here).
  - *Statement.* Let I be finite, nonempty and linearly ordered, G a graph of closed degree at most d on I and s an
    injective placement. Then there are prescribed values W for (E, G) and U ∈ L(R), supported in s(I), with
    dim U > 0 and cost_i(s, x, y; U) ≤ (1 + zξ/2)·dim U for every i ∈ I and every pair (x, y) away from s(I). Hence
    |S|·mean(s, x, y; U) ≤ (1 + zξ/2)·dim U for every such pair.
  - *Route.* Take one peak (3.1, which exists since L ≠ ∅ by 1.4(a)), its W and U. Then 3.2(a) gives the support and
    dim U > 0, 3.2(h) the cost bound for every pair away from s(I), and 2.3(e) the mean. Filed 3.3 is the case of
    one pair, since s(I) ⊆ ℕ∖{x, y}.
  - *Why.* The filed Check of 3.3 records that a single peak serves all pairs. The quantifiers "there are W, U for all
    pairs" are the statement, and filed 3.3 is the weaker form with the pair fixed first.
- **G3, the solution theorem with the plan's data** (new item 8.8; written here).
  - *Statement.* Let K carry a bi-invariant metric, L be any finite type, R have codes, E be an input for (t, R) and
    η > 0. Then there are a finite nonempty linearly ordered type J, a graph G of closed degree at most d on J with the
    two-set edge property at τ, prescribed values W for (E, G), and a solution (A, s, good, j, …) of (W, η) with
    𝔼_i [i not good] ≤ ξ and 1 ≤ |J|·ξ.
  - *Route.* L is nonempty by 1.4(a). 7.3 gives J, G, W and a plan, with P1, P9 and P16. 8.6 then gives a solution that
    keeps the plan's A, s and good (the filed route of 8.6).
  - *Why.* Filed 8.7 asserts this in words ("J can be taken finite and nonempty … and G with the two-set edge
    property at τ"), and its proof gives it. The collection's `Input.solve` keeps only a linear order on J. G3 gives
    that sentence a statement and a status.

## Suppliers

- **ApproximateCommutationInRankedRings** (the base; board design #47901, blocked; brief triaged `design`; not yet in
  the merge order).
  - Citations, at Part I's filed ids:
    - §1: 1.1, 1.1(b), 1.2(a)–(d), 1.5;
    - §2: 2.1(a), (d), 2.2(d), 2.3(a)–(e), 2.4(a)–(e), (g), (h), 2.5(a), (b), 2.6(a)–(c);
    - §3: 3.1(a)–(c), 3.2;
    - §§5–6: 5.1–5.3 (5.3 for the Check of 7.3), 6.4–6.6;
    - §7: 7.1–7.3, 7.5 and the Check of §7;
    - §§8–9: 8.1, 8.2(c), 8.3, 8.4(a), (b), 9.1; 9.3 for a contrast only;
    - §10: 10.1, 10.3, 10.3(b), 10.5, 10.6 with its conditions (C2), 10.7 and 10.8; 10.2 and 10.6(a) in the
      application line of §9.
  - I read each item in Part I's filed text, and each says what this filing uses (report, "Part I items").
  - It must merge before this roadmap. Its carrier decisions (its C3, C4; its Risk R1) fix C3 and C4 here.
- **ProjectionValuedMeasuresOnRankedRings** (board design #47861, blocked), only through Part I.
  - Pseudo-rank functions, ranked rings and finite projection-valued measures enter through Part I §1.1 and Part I's
    Notation.
  - Under its brief's C1 the filing's "Part I §§1(a), 1(f)(4), 2(a) and §2 Check (5)" read 1.1(a), 1.1(f)(4), 2.2(a) and
    2.2 Check (5). Its brief lists this entry as a consumer of exactly these. Its G1 (2.2(k)) is the pseudo-rank form
    for rings that are not positive.
  - No route here uses it directly. 1.2(c) and 8.1 use its words.
- **CoboundaryExpansion** (on main): Conventions, "Cochains, defect and gauge" and "Norms". Comparison in 1.1, and the
  remark in 2.1 that W need not be a cochain.
  - I checked the comparison where it stands. The holonomy on u < v < w is α u v · α v w · α w u, with α v u = (α u v)⁻¹.
    For α(x, y) = k(λ), α(y, z) = k(μ) and α(x, z) = k(ω), it is k(λ)k(μ)k(ω)⁻¹.
  - Under a bi-invariant metric, ℓ(g) = dist(1, g) is the conjugation-invariant norm of "Norms". So dist(k(λ)k(μ), k(ω))
    = ℓ(k(λ)k(μ)k(ω)⁻¹), the norm of that holonomy.
- **Mathlib** (pinned; checked in source):
  - `OrthogonalIdempotents` and `CompleteOrthogonalIdempotents` (`RingTheory/Idempotents.lean`);
  - `IsIdempotentElem.mul_of_commute`, for 4.1 (`Algebra/Group/Idempotent.lean`; a semigroup lemma);
  - `IsIdempotentElem.Corner` (`RingTheory/Idempotents.lean`), the corner ring of 4.1, comparison only;
  - `MeasureTheory.mul_meas_ge_le_integral_of_nonneg` (`MeasureTheory/Integral/Bochner/Basic.lean`), Markov's
    inequality in measure form, for 7.2(c);
  - `Equiv.Perm`, `Finset.expect` and `Fin`.
- **Tau Ceti** (pinned; checked in source):
  - `Finset.sum_filter_one_le_le_sum_mul` (`TauCeti/Algebra/Order/BigOperators/Ring/Finset.lean`), Markov's inequality
    for finite sums with nonnegative weights. It is the form 7.2(c) uses.
  - Through Part I: `TauCeti.IsVonNeumannRegularRing` and `GroupNorm.isConjInvariant_ofLeftInvariantMetric`.
- **No addition is requested.** The filing asks no supplier for a statement. Each object it calls "owned elsewhere" is
  stated where the filing says, and I read it there (report).

## Consumers

- **ApproximateCommutationInRankedRingsPartIII** (#46344, available, no brief): the items listed in C1, chiefly the
  input 1.2, localised idempotents and low-cost placements (4.1–4.3), squares and their readout (5.1, 5.2), the plan
  theorem 7.3 and solutions 8.2 with 8.7. It also cites the application line of §9 (C7).
- **Later, not yet filed:**
  - the roadmap that restates the collection's files Lab, Codes, Contest and Comm. It constructs a ring with Part I
    §§1.1 and 1.5, forms the input of §9, and applies 8.7 at tolerance η/25;
  - the roadmap on splitting cocycles of projection-valued measures in ultrapowers of categories with a length (filed
    Why). StabilityOfCocyclesOnExchangeableArrays (#47852) also supplies it.
- **The end goal named in the filed Why.** RankAndOrderOfVanishing (open pull request #7620, merge order line 61) states
  its result "given named inputs" and cites nothing here. So there is no direct edge, and no cycle.

## Sources

Both recorded in `packages/ApproximateCommutationInRankedRingsPartII/sources.toml`, certified. No text was missing and
no request was filed.
- **OAI26lib**: the authors' repository openai/math at commit 25d68c0, folder
  `lean/OAI/NumberTheory/BSD/RADCOM/C08/Approx`. Apache-2.0 (author-page class), machine-written, not refereed.
  - The nine restated files: Input, Rows, Condition, Nice, Square, Shadow, Plan, Rig and Solve. Keyed by `Input.lean`.
  - Also read at the same commit: Contest and Comm (the application, §9), and the Part I files CutFacts, Graph and
    Predict that the filing names.
  - None has sorry, admit or axiom. The nine import Mathlib, one another and the Part I files Tune, Mix, Web, Correct,
    Readout and Repair only, as filed.
  - Consulted as text, not built. Cited by file and declaration name (C6).
  - Same key as in ApproximateCommutationInRankedRings, ProjectionValuedMeasuresOnRankedRings and
    RankAndOrderOfVanishing.
- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint,
  December 19, 2026 edition, same repository (author-page class, Apache-2.0, not refereed).
  - Definition 12.8 (p. 761); §§12.3–12.5 (pp. 762–769), with (12.4) and (12.5) on p. 763, (12.6) on p. 765 and (12.8)
    on p. 768. Printed page numbers were read from the running heads and equal the page positions.
  - Comparison only (C8). Same key as in Part I.
- **The pinned Mathlib and Tau Ceti.**
- **Not needed.** AC19 (Ara–Claramunt), which Part I cites for the words "pseudo-rank function", enters only through
  Part I.

## Risks

- **R1, a board-only base (the main risk).**
  - Part I is a blocked design with no README. Its carriers for the structure of 1.1, for L(R) and for parameter sets
    are undecided, and they rest in turn on ProjectionValuedMeasuresOnRankedRings, also a blocked design (its Risk R1).
  - This roadmap cannot be placed before Part I in the merge order. Its design should wait for Part I's README and use
    the ids and carriers it has (C2, C3).
  - Part I's brief fixes the filed ids (its C1), so the citations here survive its revisions. A change to any
    numbered condition of Part I §10.6 would break the routes of §§1–3, 5 and 8 (C2).
- **R2, the acceptance test.** The headlines rest on Part I's carriers, which are not at the pins. So Suggested.lean
  states 1.3(a) and 7.2(a) only, unless Part I's carriers are in the pinned Tau Ceti by design time (C9).
- **R3, bookkeeping.**
  - The parameter conditions (Part I §10.6 (1)–(13), P1–P19 of 7.1) and the support bookkeeping of 3.2(c), (e), 6.1
    and 8.6 are long.
  - I re-derived every route of §§1–8 from the filed text, and they hold (report, "Routes"). The design must still
    re-check each side condition when it writes them out.
  - One step has no Part I item: dim U − dim V ≤ Σ rk_U in 3.2(e) (collection `mass_inf_kers` in CutFacts). The
    filed route derives it from Part I §§2.4(a), (d), and the design should keep it as a route step.
- **R4, Part III's citation of §9.** Part III's filing cites "Part II §9" for the application's input. §9 has no
  statement here (C7). If Part III needs a statement there, it belongs to the later application roadmap. Part III's
  triage should check this.
- **R5, conditional headlines.** 8.6 and 8.7 assume codes and bi-invariance, and every headline assumes Part I's 1.1.
  No ring with 1.1 and 1.5 is built here. Non-vacuity rests on C10 and on Part I's own Check.
- **R6, unrefereed sources.** The collection and M1 are machine-written. The theorem declarations cited have closed
  proofs in the collection (no sorry, admit or axiom in the files read), and the routes were re-derived (R3).
- **R7, size.** About forty-five items in eight sections, plus three general items. One part suffices.
