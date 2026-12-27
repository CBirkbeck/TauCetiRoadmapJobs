Verdict: part-ii
Name: ApproximateCommutationInRankedRingsPartIII
Base: ApproximateCommutationInRankedRings
Owner: none

# Approximate commutation in ranked rings, Part III: renamed copies of a solution, tests built from them, and the quality bound

## Scope

This is Part III of a three-part family filed on the board:
- **Part I**, ApproximateCommutationInRankedRings (board issue #46124; triaged `design`, brief at
  `packages/ApproximateCommutationInRankedRings/target.md`; design #47901, blocked). It holds pseudo-rank functions
  with supports and renaming, principal right ideals and their dimension, fresh indices, MDS codes as a hypothesis,
  the relation "commutes with its renamed copy" (6.4) and the repair theorem 6.6, joint readouts, graphs with the
  two-set edge property, and rounding data with decoding (§10).
- **Part II**, ApproximateCommutationInRankedRingsPartII (#46269; triaged `part-ii` with Base Part I, brief at
  `packages/ApproximateCommutationInRankedRingsPartII/target.md`; no design yet). It holds inputs, localised
  idempotents and low-cost placements (§4), squares and their readout (§5), plans, and solutions with the solution
  theorem 8.7.
- **Part III**, this entry (board issue #46344).

The filed text (`packages/ApproximateCommutationInRankedRingsPartIII/filed.md`) is the specification, and the design
reads all of it. The report (`reports/TARGET-ApproximateCommutationInRankedRingsPartIII.md`) records the searches, the
check of every filed locator against the source library, and the routes re-derived.

**Why `part-ii`.** The part continues the family in its own direction and starts where Part II stops.
- Part II ends with a solution S of (W, η) (its 8.2) and the theorem that solutions exist (its 8.7). Its scope line
  says that tests built from renamed copies of a solution, and the bound on the outcomes they read, come after it.
  Its brief (Consumers; C1) lists this entry as the consumer of exactly the items cited here.
- Every section here starts from a solution and applies Parts I and II. It restates nothing of them.
  - §1 renames the solution's data with Part I §§1.1, 2.3, 2.4(h), 3.1(c), 3.2 and 6.4, and Part II §§4.1–4.3, 8.1
    and 8.2.
  - §3 uses Part I §§1.1(b), 3.2.
  - §4 builds a square of Part II §5.1 and reads it with Part II §5.2 and Part I §§10.3, 10.4.
- So the roadmap is "ApproximateCommutationInRankedRings, Part III: renamed copies of a solution, tests and the
  quality bound". By the family's convention its Base is Part I, as for Part II.

**Not a duplicate.** Nothing on main, at an open roadmap pull request, in a board package or in either pinned library
states any of the following (report, "Searches"):
- systems of renamings of a solution and the bounds 1.5 for renamed copies;
- tests (integer combinations of copies and an integral of rounded values) with the commutator bound 3.3;
- caps, scores and the quality bound 4.5;
- the counting step 4.3 for separated families of principal right ideals.

The nearest objects are other objects:
- **Fitting decompositions** (Mathlib `LinearMap.eventually_isCompl_ker_pow_range_pow`; PadicFamilies,
  CrystallineLocalGlobalCompatibilityCM, SmoothRepresentationsOfLocalGroups): modules that are Artinian and
  Noetherian. Filed §5 names them for a comparison, and no item rests on them.
- **Positional notation** (Mathlib `finFunctionFinEquiv`; Tau Ceti `Finsupp.injOn_weight_pow`; RankTestsAndBlockApproximation,
  open pull request #7661, cites `finFunctionFinEquiv` for digit strings). Filed 2.1 cites the library and owns no new
  fact about digits.
- **Almost commuting operators** (AmenableTracesOnCStarAlgebras, FactorRigidity, CStarClassification): another setting.

**No merge.** I compared the target, by object and by the source files each restates, with every open target and design
on the board, reading all 258 issue bodies as data (report, "Board"). None plans this theory:
- **ApproximateCommutationInRankedRings** (#47901) and **ApproximateCommutationInRankedRingsPartII** (#46269) are the
  suppliers. They restate the collection's files Ring … Tune and Input … Solve. This part restates Stock, Test and
  Quality, which neither restates.
- **ProjectionValuedMeasuresOnRankedRings Parts I–II** (#47861, #47868) supply Part I. Their briefs list this entry as
  a consumer of 1.1(a) through Part I only.
- **StabilityOfCocyclesOnExchangeableArrays** (#47852) restates the folder C08/Split. It shares no object.
- Every other hit of the words "Stock", "ranked ring" or "pseudo-rank" in a board issue is another file or another
  object (EllipticRank/FQ/Forge/Stock, MW/Rotor/Stock, RC/Rich/Stock).

**What this part owns.** It owns filed §§1–4, the general targets G1–G4 below, and §5 as prose. Worked backwards from
the two headlines, the dependencies force this order:
- 4.5 needs 4.4, Part II §5.2(f), the count of tuples (2.2) and Part I §10.1(4), 10.6(b);
- 4.4 needs 4.1–4.3, 2.3, 1.5(a) and Part I §10.4;
- 4.1 needs 1.3(a), (b);
- 3.3 needs 3.2 and 2.3(b);
- 3.2 needs 1.3(a), 1.5(b) and 2.3(c);
- 1.5 needs 1.2–1.4;
- §2 needs only Part I §§2, 10.1, 10.5 and the libraries.

So §2 and §1 are independent, and §§3–4 need both. Layers, each named by its mathematics:
- **Layer 1, disjoint renamings of a solution and the bounds for renamed copies (§1).** Systems of renamings 1.1; the
  renamed localised idempotents and their intersection U_Π 1.2; indices, placements and glued permutations 1.3; the
  passage from a partial intersection to U_Π 1.4; copies, models and the bounds 1.5; G1 as 1.6.
- **Layer 2, positional codes of five-cell tuples and their values (§2).** Positional notation 2.1; tuples, codes,
  values and encodings 2.2; ranks of sums and of commutators with an encoding 2.3.
- **Layer 3, tests and the commutator bound (§3).** Layouts and tests 3.1; entrywise bounds 3.2; the headline 3.3.
- **Layer 4, caps, scores and the quality bound (§4).** The square of a layout 4.1; tuples of outcomes, caps, model
  tests and scores 4.2; the counting step 4.3; 4.4; the headline 4.5; the remark 4.6; G4 as 4.7; G3 as 4.8.
- **The application and the manuscript (filed §5).** Prose only. No statement and no status.

**Boundaries.** Imported or compared, never restated:
- everything Parts I and II state, at the items cited (Suppliers);
- pseudo-rank functions and finite projection-valued measures, which enter through Part I §1.1 and Part I's Notation
  (ProjectionValuedMeasuresOnRankedRings, through Part I);
- permutations extending injections, positional notation in base n, counts of maps, finite sums over options and
  fibres, central natural numbers (Mathlib); uniqueness of digits (Tau Ceti);
- the Fitting decomposition of an endomorphism of an Artinian and Noetherian module (Mathlib), for a comparison.

**Not in this part.** As filed:
- No ring carrying Part I §1.1 and no solution is constructed. Solutions exist by Part II §8.7 under its hypotheses.
- The application belongs to a later roadmap: the representation of copies, tests and caps on objects of a category
  with a length, and the statement the collection calls `comm` (its files Comm, Template, Scene, Decision, Achieve,
  with Lab, Codes, Contest). §5 says in prose how that roadmap uses 1.1(a), 3.3 and 4.5.
- MDS codes (Part I §1.5) are asked nowhere here.

## Constraints for the design

- **C1, the ids keep the filed numbers.**
  - Every item keeps its filed id with its letters: 1.1 with 1.1(a), 1.2 with 1.2(a), 1.3(a)–(d), 1.4, 1.5(a), (b);
    2.1, 2.2, 2.3(a)–(c); 3.1, 3.2, 3.3; 4.1, 4.2, 4.3, 4.4(a)–(d), 4.5 and the remark 4.6.
  - The layers group the sections. They do not renumber them.
  - New material takes the next free number: G1 is item 1.6, G4 is item 4.7 and G3 is item 4.8. G2 adds no item (C7).
  - Filed §5 becomes the section on the application and on M1. It holds no statement and has no status.
- **C2, citing two bases that are still on the board.**
  - Part I is a blocked board design with a brief and no README. Part II has a brief and no design yet. Neither is in
    the merge order. Their briefs (each its C1) keep every filed id with letters and numbered conditions. So the
    filing's "Part I §k.m" and "Part II §k.m" read as those items unchanged.
  - The filing writes "ApproximateCommutationInRankedRings §k.m" and "ApproximateCommutationInRankedRingsPartII §k.m"
    at the first use in a section, and "Part I §k.m", "Part II §k.m" after that. The README's *Needs:* lines and
    Dependencies paragraphs must name the roadmap every time. While a base has no README on main or in an open pull
    request, use the family's bare form there, the name repeated before every id
    (`ApproximateCommutationInRankedRingsPartII 8.2(14)`). Prose may keep "Part II §8.2(14)" once the Conventions
    define the abbreviation.
  - Re-read both READMEs at design time and follow the ids they actually have.
  - Part II's brief lists this part's citations of Part II exactly (its C1). Part I's brief (its C1) lists this part's
    citations of Part I but omits 2.1(a), (b), which the Needs line of §4 uses. 4.5's Check also cites Part II's new
    item 1.4(a) (an input forces L ≠ ∅), and 4.8 cites Part I's new clause 2.2(e). Both are general targets of those
    briefs.
- **C3, the formal carriers are the bases'.**
  - Use Part I's carriers for the structure of 1.1, L(R), dim, rk_U, N(f), separated families, rounding data,
    parameter sets, graphs and rules. Use Part II's for inputs, prescribed values, localised idempotents and their
    product, low-cost placements, squares, readout ideals, digit_q and solutions. Define none of them a second time.
  - A system of renamings (1.1) and a layout (3.1) are structures with data and Prop fields, never sorry'd data.
  - **No choice in definitions.** The collection fixes A_Π, the weights wt and the glued permutations π_(v,w) by
    choice (`Stock.all`, `Grid.wt`, `Stock.pair`). Here:
    - A_Π is the product of the p_θ over T (Mathlib `Finset.noncommProd`, with the commutation of 1.2(a)), or any
      localised idempotent with support Z_Π and ideal U_Π, taken as an argument with these two equalities. The filed
      Check says only these two are used.
    - wt : Pos → ℕ is an argument of §§3–4 (C7).
    - π_(v,w) enters as a quantified permutation with the two agreements of 1.3(d). D_(v,w) is stated through its
      independence of that choice (1.5), never through `.choose`.
  - Lean names do not reuse the collection's words, which the filing gives once each in square brackets (tiles,
    stock, pin, model, key, connector, cap). They also avoid its declaration names (`Stock`, `Tile`, `Wing`,
    `Vertex`, `Key`, `Layout`, `Grid.Tuple`, `Grid.code`, `Grid.value`, `Grid.encode`, `Stock.test`, `Stock.cap`,
    `Stock.score`, `Stock.quality`). This follows Parts I and II (their C3).
- **C4, universes.** Follow Part II's C4. K, L and I are stated for one universe parameter wherever the bases' carriers
  allow, not for `Type` alone, and R lies in any universe. The index type ι of 4.3 (in `Type` in the collection) and
  the types V, C of G2 lie in any universe.
- **C5, hypotheses where they are named.**
  - Bi-invariance (Part I §10.3) is a Prop hypothesis of 4.4(a), (d), 4.5 and 4.7 only. Codes (Part I §1.5) are asked
    nowhere. I is not asked finite, and no finiteness instance on I is asked.
  - 3.2 and 3.3 keep the filed hypothesis η ≥ 0. A Check says that 1.6(b) discharges it for every solution.
  - 4.5 keeps "L nonempty" as filed. A Check says that Part II 1.4(a) discharges it.
  - Statements are theorems about given data, never total operations with junk values.
- **C6, statuses and "written here".**
  - Keep the filed T1 marks and the filed arguments: the Checks, the remark 4.6 and the comparisons with M1.
    Definitions carry no status.
  - G1–G4 are T1 with the routes below, marked "written here". G1 and G4 give items to remarks that the filing lists as
    written here: the formula for dim U_Π, that a solution has η ≥ 0, and the remark 4.6.
  - The collection's Lean is cited by folder, file and declaration name: `Solution.stock` (1.1(a)), `Stock.assembled`
    (1.2(a)), `Colors.merge` (1.3(c)), `Stock.amplify` (1.4), `Stock.error` and `Stock.star` (1.5), `weights` and
    `Grid.code` (2.2), `Grid.cm_left` (2.3(b)), `Stock.digit_low` (3.2), `Stock.test_low` (3.3), `Stock.test_error`
    (4.4(c)), `Stock.quality` (4.5).
  - The filed line ranges were checked and are accurate at commit 25d68c0 (report). They are working references and
    stay out of the README.
- **C7, generality written into the items.**
  - **G2 is a presentation.** State 1.1–1.6, 3.1–3.3 and 4.1–4.7 over finite types V of vertices and C of reserved
    slots. Under each item, record the filed statement as the instance V = Fin 3, C = {0, 1}, with its filed id.
  - 2.1 is stated for any finite set X of positions with a bijection e : X → Fin m, for every m. Its route is Mathlib's
    `finFunctionFinEquiv` with `finFunctionFinEquiv_apply`, transported along e (`Equiv.arrowCongr`), and
    `Fintype.card_fun` for the count. Tau Ceti's `Finsupp.injOn_weight_pow` may be cited for injectivity, as filed.
    The filed five-position form is the case m = 5.
  - 1.3(c) is stated for an arbitrary type in place of ℕ. Its route, through `Equiv.Perm.exists_extending_pair` on
    the finite set s₁ ∪ s₂, never uses ℕ.
  - §§3–4 take the weights wt : Pos → ℕ as an argument with no hypothesis, as the filed Check of §2 says. Injectivity
    of the code is used only by the application (§5).
- **C8, the section on the application and on M1 (filed §5).**
  - No statement and no status. One paragraph says how the later roadmap uses this part:
    - it takes the tuples with their code and values (2.2);
    - it applies Part II §8.7 at tolerance η/25 to the input of Part II §9, and takes a system of renamings by 1.1(a);
    - it uses 3.3 for the layouts (0, 2, 0), (1, 2, 1) and their reversals (2, 0, 0), (2, 1, 1), so that 25·(η/25) = η;
    - it applies 4.5 at (0, 2, 0) through the counterpart of 4.6.
    Cite the collection's declarations `comm`, `Template.exists_template`, `Template.low`, `Template.low_rev`,
    `Template.value_score` and `Template.reads`.
  - Part II's brief keeps the line of its §9 that forms the application's input (its C7). The citation "Part II §9"
    lands there, and no statement is needed in Part II for it.
  - Comparison with M1 (OAI26BSD), by printed page, one line per point, no passage copied:
    - §12.6, pp. 769–771;
    - Definition 12.11 (vertices and tests of ordered pairs), p. 769;
    - the path of four links, the commutation of tests with disjoint additional objects, the combination of four
      operators, the limit form of the Fitting decomposition and (12.9), all on p. 770;
    - the grouping into at most N⁵ groups with the loss 4N⁵, pp. 770–771.
    Mathlib's Fitting lemmas `LinearMap.eventually_isCompl_ker_pow_range_pow` and
    `LinearMap.isCompl_iSup_ker_pow_iInf_range_pow` (Artinian and Noetherian modules) are compared, and no item rests
    on them.
  - Drop the filed citation "RankAndOrderOfVanishing §§1(b), 9, 10(b)". RankAndOrderOfVanishing (open pull request
    #7620) has no such ids: its items run 1.1–6.3. If the Why names the end goal, cite it by name, or as its 6.3(b)
    (the rank equality given its joint statements 5.3, 5.4).
- **C9, Suggested.lean (the acceptance test).**
  - The headlines 3.3, 4.5 and the items 1.5, 4.3, G1–G4 are stated over the bases' carriers, which exist only in Parts
    I and II, not in the pinned Mathlib or Tau Ceti. They are not statable at the pins without defining those notions a
    second time, which C3 forbids. The family precedent (Part II's C9) applies: state what is statable at the pins, and
    give the headlines' Lean shapes in the README.
  - Statable from Mathlib alone, each with `sorry`:
    - 1.3(c), for a type β: if s₁, s₂ ⊆ β are finite and disjoint, φ, ψ : `Equiv.Perm β` and φ(s₁) ∩ ψ(s₂) = ∅, then
      some π : `Equiv.Perm β` has `Set.EqOn π φ s₁` and `Set.EqOn π ψ s₂`;
    - 2.3(b) and the count of 3.3, for any function φ : R → ℝ on a ring with φ 0 = 0, φ(a + b) ≤ φ a + φ b,
      φ(−a) = φ a and φ(n·a) ≤ φ a for n ∈ ℕ:
      - for a finite type X, wt : X → ℕ and f : X → R, h ∈ R, φ([Σ_γ wt(γ)·f(γ), h]) ≤ Σ_γ φ([f(γ), h]);
      - for f, f′ : X → R and c ∈ ℝ with φ([f(γ), f′(γ′)]) ≤ c for all γ, γ′, the commutator of the two encodings
        has φ at most (card X)²·c.
      The routes use nothing else.
    - 2.1 in the general form of C7, stated as the existence of an equivalence (X → Fin n) ≃ Fin (n^m) with the
      formula.
  - If the bases' carriers are in the pinned Tau Ceti when the design is written, state 1.5, 3.3, 4.5 and G1–G4
    instead.
  - Import only the Mathlib modules used, with no `set_option` and no sorry'd data.
- **C10, non-vacuity Checks** (prose, status "argument"). The hypotheses of the headlines can be met:
  - Solutions exist by Part II §8.7, whose hypotheses Part II's C10 meets (the input with one outcome over Part I's ring
    with codes, K the trivial group or any compact group with a bi-invariant metric). Every solution has a system of
    renamings (1.1(a)), and layouts exist (twelve for V = Fin 3, C = {0, 1}). So 1.5, 3.3 and 4.5 apply.
  - 4.5 says something only for ε < 1. Such rounding data exist for every compact K (Part I §10.2).
  - The filed Check of 4.5 for n = 1 stays: the cap is 1, and 4.5 follows from 4.4(c) and Part I §2.4(d).

## Final targets

**Setting** (as filed). The data are:
- K, a group with a metric, and g, a rounding datum for K (Part I §10.1) with ε, δ, ρ, n and net points z_1, …, z_n,
  so that ρ + 80n⁵ρ ≤ ε;
- L, a finite type, and t, a parameter set for g and L (Part I §10.6) with d and ξ;
- R, a ring with a pseudo-rank function with supports (Part I §1.1), not assumed positive;
- E, an input for (t, R) (Part II §1.2), with measures p_(x,y) on L and value map k : L → K;
- I, a linearly ordered type, not asked finite, and G, a graph of closed degree at most d on I (Part I §8.1);
- W, prescribed values for (E, G) (Part II §2.1), and a real η;
- S = (A, s, good, j, q, y, side, r, D, σ), a solution of (W, η) (Part II §8.2).

A system of renamings Π for S is a family of permutations π_θ of ℕ indexed by T. Here T has ten elements: κ_v for
v ∈ Fin 3, and χ_w for w ∈ Ξ = Fin 3 ⊔ {0, 1}². The sets π_θ(Z_A) (θ = κ_v) and π_θ(side) (θ = χ_w) must be pairwise
disjoint. Then:
- U_Π is the intersection of the ten ideals of the renamed localised idempotents ρ_(π_κv)A and ρ_(π_χw)(side∖{y}, r);
- y_w = π_(χ_w)(y) and s_v = π_(κ_v)∘s;
- D_(v,w) = ρ_π D for any permutation π equal to π_(κ_v) on Z_A and to π_(χ_w) on side;
- M_(v,w) = p_(κ_v)·digit_q(s_v(j), y_w).

**The step to both headlines** (1.5; collection `Stock.error`, `Stock.star`). For every system of renamings Π:
- (a) rk_(U_Π)(D_(v,w) − M_(v,w)) ≤ 20ρ·dim U_Π for all v ∈ Fin 3 and w ∈ Ξ;
- (b) rk_(U_Π)([D_(v,w), D_(v,w′)]) ≤ η·dim U_Π for all v and all w ≠ w′.

**Headlines, as filed.**

- **(H1) The commutator of two tests** (3.3; collection `Stock.test_low`). A layout is Λ = (v, u, c) with v ≠ u in
  Fin 3 and c ∈ {0, 1}. Its test is
  test_Λ = wt⟨x⟩·D_(v,v) + wt⟨y⟩·D_(v,(c,0)) + wt⟨r⟩·D_(u,u) + wt⟨s⟩·D_(u,(c,1)) + wt(∗)·C_c,
  where C_c = digit_q(y_(c,0), y_(c,1)) and wt : Pos → ℕ are the weights of 2.2. Let η ≥ 0, and let Λ, Λ′ be layouts
  with c ≠ c′. Then rk_(U_Π)([test_Λ, test_Λ′]) ≤ 25η·dim U_Π.
- **(H2) The quality bound** (4.5; collection `Stock.quality`). Let the metric be bi-invariant (Part I §10.3) and L
  nonempty. For a tuple ϑ : Pos → {1, …, n}:
  - value(ϑ) = z_(ϑ⟨x⟩)⁻¹·(z_(ϑ⟨y⟩)·z_(ϑ∗)·z_(ϑ⟨s⟩)⁻¹)·z_(ϑ⟨r⟩) and code(ϑ) = Σ_γ wt(γ)·(ϑ_γ − 1);
  - the cap is cap_Λ(ϑ) = Σ p_(y_v, y_u)(λ), over the λ with dist(k(λ), value(ϑ)) ≤ ε;
  - the score is sc_Λ(ϑ) = rk_(U_Π)(cap_Λ(ϑ)) − rk_(U_Π)((test_Λ − code(ϑ))·cap_Λ(ϑ)).

  Then (1 − ε)·dim U_Π ≤ Σ_ϑ sc_Λ(ϑ), the sum over the n⁵ tuples.

**Main intermediate items, as filed** (each T1, with its collection declaration):
- 1.1(a): every solution has a system of renamings (`Solution.stock`).
- 1.4: a bound rk_(U_Θ)(f) ≤ ζ·dim U_Θ for f supported in the renamed sets of Θ ⊆ T passes to U_Π (`Stock.amplify`).
- 1.3(c): gluing two permutations on disjoint finite sets with disjoint images (`Colors.merge`).
- 2.3(b): rk_U([enc(f), h]) ≤ Σ_γ rk_U([f(γ), h]) (`Grid.cm_left`).
- 3.2: the entrywise bound for two layouts with c ≠ c′ (`Stock.digit_low`).
- 4.3, the counting step (`read_group`, private in the collection). Let (V_i) be a separated family in L(R) inside U,
  F finite and p fixing each V_i with V_i ⊆ N(f − c₀). Then Σ_(i∈F) dim V_i ≤ rk_U(p) − rk_U((h − c₀)p) + rk_U(h − f).
- 4.4(a)–(d): caps fix heavy readout ideals, the model test acts by the code, rk_(U_Π)(test_Λ − mtest_Λ) ≤ 80ρ·dim U_Π,
  and the fibrewise bound (`Stock.cap_joint`, `Stock.model_joint`, `Stock.test_error`).

**General targets beside the filed ones** (each filed target stays as filed):

- **G1, the dimension of U_Π and the sign of η** (new item 1.6; written here).
  - *Statement.*
    - (a) For Θ ⊆ T, dim U_Θ = Π_(θ∈Θ) rk p_θ. So dim U_Π = (rk p_A)³·(rk r)⁷ > 0.
    - (b) Suppose d commutes with its copy under σ up to η over (core, side, A, r, y) (Part I §6.4). Then
      V = AR ∩ rR ∩ (ρ_σ r)R has dim V = rk A·(rk r)² > 0, and η ≥ 0.
    - In particular every solution of (W, η) has η ≥ 0, by Part II §8.2(14). So the hypothesis η ≥ 0 of 3.2 and 3.3
      holds for every S.
  - *Route.* (a) is the filed Check of §1: Part II §4.1 by induction on Θ, with rk p_(κ_v) = rk p_A and
    rk p_(χ_w) = rk r (Part I §1.1(c)). (b) is the filed Check of §3. A, r and ρ_σ r are idempotents supported in the
    pairwise disjoint sets core, side∖{y} and σ(side∖{y}), so they commute. Part I §2.3(d), applied twice, gives
    V = (A·r·ρ_σ r)R, and independence (Part I §1.1(b)) gives the rank of the product. The last clause of 6.4 then
    bounds a rank, which is ≥ 0, by η·dim V with dim V > 0.
  - *Why.* The filing lists both facts as "written here" and uses the second to discharge a hypothesis of its headline
    3.3. As statements they make 3.3 hold for every solution with no sign condition. The collection's application
    supplies the sign from its tolerance instead (`Template.low` takes 0 ≤ r for η = 25r). (a) is the size of the ideal
    on which every bound of this part is measured.
- **G2, renamings, tests and the quality bound for any finite sets of vertices and slots** (presentation of §§1, 3, 4;
  written here).
  - *Statement.* Let V and C be finite types. Put Ξ(V, C) = V ⊔ C × {0, 1} and T(V, C) = {κ_v : v ∈ V} ⊔ {χ_w : w ∈
    Ξ(V, C)}. Define systems of renamings, U_Π, y_w, s_v, D_(v,w) and M_(v,w) as in §1. A layout is (v, u, c) with
    v ≠ u in V and c ∈ C, with w_Λ, src_Λ, C_c, test_Λ, the square, caps and scores as in §§3–4. Then 1.1(a), 1.2(a),
    1.3, 1.4, 1.5, 1.6, 3.2, 3.3, 4.1–4.5 and 4.7 hold verbatim, with dim U_Π = (rk p_A)^#V·(rk r)^(#V + 2·#C) in 1.6(a).
    In particular any family of layouts with pairwise distinct slots has pairwise commutator bounds 25η·dim U_Π.
  - *Route.* The filed routes use V and C only in three places:
    - T is finite, which Part I §3.1(c) asks of its index type;
    - w_Λ is injective (v ≠ u, and (c, 0) ≠ (c, 1));
    - the case split of 3.2: when c ≠ c′, a second index common to the two layouts lies in V, where it equals the
      first index.
    The filed items are the instance V = Fin 3, C = {0, 1}.
  - *Why.* M1 builds a test for every ordered pair of distinct vertices, with an object reserved for that pair (§12.6,
    Definition 12.11, p. 769). It then takes the joint law of the tests on all ordered pairs of a finite set (§12.7,
    p. 771). Three vertices and two slots are the configuration of the collection's application only (two tests with a
    common vertex). The general statement costs no new argument.
- **G3, the counting step over every von Neumann regular ring with a pseudo-rank function** (new item 4.8; written
  here).
  - *Statement.* Let S be a von Neumann regular ring (`TauCeti.IsVonNeumannRegularRing`) with a pseudo-rank function,
    not necessarily normalised or positive, and with no supports. L(S), dim and rk_U are as in
    ApproximateCommutationInRankedRings 2.2(e). Then (a) 2.3(a)–(c) and (b) 4.3 hold verbatim for S.
  - *Route.* The filed route of 2.3 uses Part I §2.4(a), (b) and rk_U(0) = 0. 4.3 uses Part I §§2.1(c), 2.4(a)–(e)
    and 2.5(a). Part I's 2.2(e) carries every one of these to (S, rk): its list is 2.1(a)–(c) without supports, 2.2,
    2.3(d), 2.4(a)–(f), 2.5 and 2.6. The filed 4.3 already says it needs only Part I §1.1(a) and regularity.
  - *Why.* The counting step is a fact about the dimension theory of a regular ring, not about supports. Check:
    S = M_m(F) with the normalised matrix rank, where L(S) is the right ideals fS and dim fS = rank f / m.
  - If Part I's README does not keep 2.2(e), drop G3, and the filed remark of 4.3 stays a remark.
- **G4, the quality bound in dimensions** (new item 4.7; written here).
  - *Statement.* For every tuple ϑ, cap_Λ(ϑ)·U_Π ⊆ U_Π and sc_Λ(ϑ) = dim(cap_Λ(ϑ)·U_Π ∩ N(test_Λ − code(ϑ))) ≥ 0.
    Under the hypotheses of 4.5, Σ_ϑ dim(cap_Λ(ϑ)·U_Π ∩ N(test_Λ − code(ϑ))) ≥ (1 − ε)·dim U_Π.
  - *Route.* The argument of the remark 4.6 gives the first sentence. cap_Λ(ϑ) is supported in {y_v, y_u} (Part II
    §1.3(b)), which is disjoint from Z_Π (1.3(a)). Part I §2.3(c) gives the inclusion and the dimension of
    cap_Λ(ϑ)·U_Π; Part I §2.4(b), (d) give the score as a dimension. Then 4.5.
  - *Why.* This is the form that the collection's application reads (`Template.value_score`: the length of a kernel
    inside an image), and the form of M1 (§12.6, pp. 770–771). The filing has it only as a remark with no status.

## Suppliers

- **ApproximateCommutationInRankedRingsPartII** (board brief, triaged `part-ii`; no design yet; not yet in the merge
  order).
  - Citations, at Part II's filed ids: 1.2, 1.2(c), 1.3(b); 2.1; 4.1, 4.2, 4.3(b), (c); 5.1, 5.2(a), (e), (f); 8.1;
    8.2 with (5), (6), (8), (14), (15); 8.7; the line of §9 (prose, C8); 7.3 in the Scope only. Also its new item
    1.4(a), for the Check of 4.5.
  - I read each in Part II's filed text. Each says what this filing uses (report, "Part II items"). For example, the
    eight measures of 4.1 at (j, j) are those of Part II §5.1 for the placements s_v, s_u and the pins y_(w_Λ a).
  - It must merge before this roadmap.
- **ApproximateCommutationInRankedRings** (board design #47901, blocked; not yet in the merge order).
  - Citations, at Part I's filed ids:
    - 1.1, 1.1(a)–(c); 1.2(d) for a Check;
    - 2.1(a)–(c), 2.2, 2.3(a), (c), (d), 2.4(a)–(e), (h), 2.5, 2.5(a);
    - 3.1(b) for a Check, 3.1(c), 3.2;
    - 6.4;
    - 8.1, 8.4(a);
    - 10.1 with (4), 10.3, 10.4, 10.5, 10.6, 10.6(b), 10.7.
    1.5 and 6.6 are named only. 2.2(e), its general target G1, serves G3.
  - I read each item in Part I's filed text. Two examples (report, "Part I items"):
    - Part I 3.1(c) asks a finite index type, which gives 1.1(a) for the ten-element T (and for finite V, C in G2);
    - Part I 10.4's six elements, taken as k⟨x⟩, k⟨r⟩, k⟨y⟩, k⟨s⟩, k⟨u⟩, k⟨v⟩, give exactly value(tup(l)).
  - It must merge before this roadmap and before Part II.
- **ProjectionValuedMeasuresOnRankedRings** (board design #47861, blocked), only through Part I. Its brief lists this
  entry as a consumer of 1.1(a) through Part I §1. No route here uses it directly.
- **Mathlib** (pinned; checked in source):
  - `Equiv.Perm.exists_extending_pair` (`Logic/Equiv/Fintype.lean`), for 1.3(c);
  - `finFunctionFinEquiv`, `finFunctionFinEquiv_apply` (`Algebra/BigOperators/Fin.lean`), `Fintype.card_fun`
    (`Data/Fintype/BigOperators.lean`) and `Equiv.arrowCongr`, for 2.1;
  - `Finset.le_sum_of_subadditive`, `Finset.sum_le_sum` (`Algebra/Order/BigOperators/Group/Finset.lean`) and
    `Nat.cast_commute` (`Data/Nat/Cast/Commute.lean`), for 2.3;
  - `Fintype.sum_option` (`Data/Fintype/BigOperators.lean`), for 4.4(c);
  - `Finset.sum_fiberwise` (`Algebra/BigOperators/Group/Finset/Basic.lean`), for 4.5;
  - `Finset.noncommProd` (`Data/Finset/NoncommProd.lean`), for p_Θ (C3);
  - for comparison only, `LinearMap.eventually_isCompl_ker_pow_range_pow` and
    `LinearMap.isCompl_iSup_ker_pow_iInf_range_pow` (`RingTheory/Artinian/Module.lean`, under `IsArtinian` and
    `IsNoetherian`).
- **Tau Ceti** (pinned; checked in source): `Finsupp.injOn_weight_pow` (`TauCeti/Data/Finsupp/Weight.lean`). The
  base-B weight is injective on the vectors in `Fin m →₀ ℕ` with all entries below B, for every m and B. Through Part
  I: `TauCeti.IsVonNeumannRegularRing` (also for G3).
- **No addition is requested.** The filing asks no supplier for a statement. Each object it calls "owned elsewhere" is
  stated where it says, and I read it there (report).

## Consumers

- **Later, not yet filed:**
  - the roadmap that restates the collection's files Lab, Codes, Contest, Comm, Template, Scene, Decision and Achieve.
    It represents copies, tests and caps on objects of a category with a length. It cites 1.1(a), 1.3(d), 1.5, 2.2,
    3.3, 4.5 and G4 (4.7). Part II's brief names the same later roadmap for its §9.
  - the roadmap on splitting cocycles of projection-valued measures in ultrapowers of categories with a length (filed
    Why), through that application. StabilityOfCocyclesOnExchangeableArrays (#47852) is another of its suppliers.
- **The end goal named in the filed Why.** RankAndOrderOfVanishing (open pull request #7620, merge order line 61) states
  its rank equality (its 6.3(b)) given its joint statements 5.3 and 5.4. It cites nothing here, so there is no direct
  edge and no cycle.

## Sources

Both are recorded in `packages/ApproximateCommutationInRankedRingsPartIII/sources.toml`, certified. No text was missing
and no request was filed.
- **OAI26lib**: the authors' repository openai/math at commit 25d68c0, folder
  `lean/OAI/NumberTheory/BSD/RADCOM/C08/Approx`. Apache-2.0 (author-page class), machine-written, not refereed.
  - The three restated files are Stock, Test and Quality, keyed by `Stock.lean`.
  - Also read at the same commit, for §5 and the Source lines of §4: Comm, Template, Scene, Decision, Achieve, Solve
    (Part II), Shadow and Web.
  - Stock, Test and Quality have no sorry, admit or axiom. They import Mathlib and, in a chain, Solve, Stock and Test,
    as filed.
  - Consulted as text, not built. Cited by file and declaration name (C6).
  - Same key as in Parts I and II, ProjectionValuedMeasuresOnRankedRings and RankAndOrderOfVanishing.
- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint,
  December 19, 2026 edition, same repository (author-page class, Apache-2.0, not refereed).
  - §12.6, pp. 769–771, with Definition 12.11 (p. 769) and (12.9) (p. 770); §12.7 begins on p. 771 (G2's Why).
    Printed page numbers were read from the running heads and equal the page positions.
  - Comparison only (C8). Same key as in Parts I and II.
- **The pinned Mathlib and Tau Ceti.**
- **Not needed.** AC19 (Ara–Claramunt) enters only through Part I.

## Risks

- **R1, two board-only bases (the main risk).**
  - Part I is a blocked design with no README. Its carriers for the structure of 1.1, for L(R) and for rounding data
    are undecided, and they rest in turn on ProjectionValuedMeasuresOnRankedRings, also a blocked design.
  - Part II has a brief and no design. Its carriers for localised idempotents, squares and solutions follow Part I's
    (its C3).
  - This roadmap cannot be placed before either in the merge order. Its design should wait for both READMEs and use the
    ids and carriers they have (C2, C3). Both briefs fix the filed ids (their C1), so the citations here survive their
    revisions.
- **R2, the acceptance test.** The headlines rest on the bases' carriers, which are not at the pins. So Suggested.lean
  states 1.3(c), the abstract forms of 2.3(b) and of the count of 3.3, and 2.1, unless those carriers are in the pinned
  Tau Ceti by design time (C9).
- **R3, choices in the collection.** The collection fixes A_Π, wt and π_(v,w) by choice. Copying that would fail the
  statement-hygiene gate and hide which properties are used. C3 says how to take each one as an argument or as a
  product.
- **R4, G2's notation.** Stating §§1, 3, 4 over (V, C) adds two type parameters and sum types. The routes are
  unchanged, and the filed instance stays under each id (C7). If the design finds the parametrised form too heavy in
  Lean, it must still state the general items and derive the filed ones. It may not drop G2.
- **R5, stale or prose citations in the filing.**
  - "RankAndOrderOfVanishing §§1(b), 9, 10(b)" names ids that #7620 does not have (C8).
  - "Part II §9" is a prose line, by Part II's C7, and this part needs no statement there. This settles Part II's Risk
    R4.
- **R6, unrefereed sources.** The collection and M1 are machine-written. The declarations cited have closed proofs (no
  sorry, admit or axiom in the files read). I re-derived every route of §§1–4 and the Checks from the filed text, and
  they hold (report, "Routes"). The design must still re-check the support bookkeeping of 1.4, 1.5(b) and 3.2 when it
  writes it out.
- **R7, size.** About twenty items in four sections, plus G1, G3 and G4 as items and G2 as a presentation. One part
  suffices.
