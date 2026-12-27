Verdict: design
Name: ApproximateCommutationInRankedRings
Base: none
Owner: none

# Approximate commutation in ranked rings, Part I: pseudo-rank functions with supports, the dimension of principal right ideals, MDS codes, amplification and the repair theorem, joint readouts, graphs with the two-set edge property, prediction and rounding

## Scope

This is a new roadmap. It is Part I of a three-part family filed on the board:
- **Part I** (this entry, board issue #46124).
- **Part II**, ApproximateCommutationInRankedRingsPartII (#46269, available, no file yet): the input (projection-valued
  measures on index pairs, multiplicative along triangles up to small rank), conditioning, the square readout, plans,
  the plan theorem and the solution theorem.
- **Part III**, ApproximateCommutationInRankedRingsPartIII (#46344, available, no file yet): renamed copies of a
  solution, the tests built from them and the bound on the outcomes they read.

Parts II and III cite this part item by item, as "Part I §k.m" with letters (Consumers). They restate none of it.

The filed text (`packages/ApproximateCommutationInRankedRings/filed.md`) is the specification, and the design reads
all of it. The report (`reports/TARGET-ApproximateCommutationInRankedRings.md`) records:
- the searches;
- the check of the filed locators against the source library;
- the routes and Checks re-derived.

**Why `design`.** Nothing on main, at an open roadmap pull request, in a board package or in either pinned library
states any of the following (report, "Searches"):
- a pseudo-rank function with supports and renaming on a ring;
- the lattice of principal right ideals of a von Neumann regular ring with the dimension that a pseudo-rank function
  induces, and the rank of an element on such an ideal;
- MDS codes inside a ring, amplification, correction by an inner inverse, or the repair theorem;
- joint readouts of almost commuting idempotent families;
- the two-set edge property of graphs, with bounded-degree existence on every finite vertex set;
- prediction along the edges of such a graph;
- rounding data in metric spaces, or the rule theorem.

The nearest objects are other objects:
- **Pseudo-rank functions and ranked rings.** ProjectionValuedMeasuresOnRankedRings Part I owns them, with finite
  projection-valued measures over them (board design #47861, Suppliers). This part adds supports, renaming and the
  ideal theory. Part I there has no lattice of ideals, no support and no code.
- **Regularity.** NoncommutativeFlatness §3.3 and Tau Ceti `TauCeti.IsVonNeumannRegularRing` give regularity and
  idempotent generators of one-sided ideals. Neither has a rank.
- **Isotone valuations.** ContinuousRankLatticesAndFiltrationsPartIII (open pull request #7443) has isotone valuations
  on abstract lattices. Here they are instantiated on the principal right ideals.
- **Codes.** BoundsOnCodes §§4.1–4.2 and Tau Ceti `TauCeti.IsMDS` cover MDS codes over a field. Filed 1.4 is a
  ring-internal analogue, and BoundsOnCodes is used only for comparison.
- **Expanders.** ExpanderGraphs (§§1.2, 3.2), ExpanderGraphsPartII (Layer 3, vertex expansion of random regular graphs),
  ExpanderConstructions (§4.1, zig-zag on d^(4(n+1)) vertices with a hypothesised base graph) and SpectralGraphBounds
  §4.1 (the mixing lemma) were checked. None defines the two-set edge property or gives a bounded-degree graph on every
  vertex count with it.
- **Bi-invariant metrics.** CoboundaryExpansion §1.1 and Tau Ceti `GroupNorm.isConjInvariant_ofLeftInvariantMetric`
  have the conjugation-invariant norm of a bi-invariant metric. Filed 10.3 cites it, and the rest of §10 is new.
- **Correction in categories.** RecordingOnMatchedPairs Parts I–II (#46392, #46393) correct arrows by inner inverses in
  additive categories with cuts and a length (their (4.6), tensor categories, gain). That setting is another one, with
  no supports and no ring, and its statements are not these.

**Not `part-ii`.** No existing roadmap is continued in its own direction.
- ProjectionValuedMeasuresOnRankedRings is a supplier. This part does not take up its measures where they stop. It adds
  a different structure (supports, renaming) and a different theory (ideals, codes, commutators).
- The family's own later parts are triaged on this one (they will be `part-ii` with Base ApproximateCommutationInRankedRings).

**No merge.** I compared the target, by mathematical object, with every open target and design on the board, reading
issue bodies as data (report, "Board"). None plans this theory:
- **ApproximateCommutationInRankedRings Parts II and III** (#46269, #46344) are consumers. Their objects are measures on
  index pairs, readouts of squares, plans, solutions and tests. Each says that Part I is "not restated".
- **ProjectionValuedMeasuresOnRankedRings Parts I and II** (#47861, #47868, designs) are suppliers. Their briefs list
  this entry as a consumer of Part I 1.1(a), (b), (f)(1), (f)(4), 2.2(a) and 2.2 Check (5), whose own objects (supports,
  renaming, codes, readouts) Part I there "does not have".
- **StabilityOfCocyclesOnExchangeableArrays** (#47852) is a sibling input to the unfiled roadmap on splitting cocycles.
  It covers exchangeable arrays of a group with a metric, and its brief names this family as a co-supplier "with no
  overlap".
- **RecordingOnMatchedPairs I–II** have another setting (above).
- **QuantitativeEquipartition** (#47070) covers laws and entropy on finite sets. It shares only Mathlib's finite
  probability with §9.

**What this part owns.** The filing's §§1–10 and the deduction in 1.5. The order the dependencies force:
- §2 needs §1;
- §3 needs §§1–2;
- §4 needs §§1–2;
- §5 needs §§1–4;
- §6 needs §§1–5;
- §7 needs §§1–2;
- §8 needs Mathlib and the ExpanderGraphs addition;
- §9 needs §8;
- §10 needs §§8–9.

So the ring side (§§1–7) and the combinatorial side (§§8–10) are independent until Part II joins them. Layers, each
named by its mathematics:
- **Layer 1, rings with a pseudo-rank function, supports and renaming (§1).**
  - Definition 1.1.
  - First consequences 1.2, including the kernel inequality on every von Neumann regular ring, 1.2(g).
  - Uniform measures at one index 1.3.
  - MDS codes in the ring 1.4.
  - The hypothesis "R has codes" 1.5.
- **Layer 2, principal right ideals and their dimension (§2).**
  - The lattice L(R) 2.1.
  - Dimension, with rank–nullity and the modular identity, 2.2.
  - Supports and renaming of ideals 2.3.
  - The rank on an ideal 2.4.
  - Separated families 2.5.
  - Excess as a relative rank 2.6.
- **Layer 3, fresh indices, block sums and domination by patches (§3).**
- **Layer 4, codes, amplification and the repair theorem (§§4–6).**
  - The recursion 4.1 and the kernel bound 4.3.
  - Amplification data and seeds 5.1–5.2, with the amplification theorem 5.3.
  - Corrections 6.1–6.3.
  - Commuting with a renamed copy 6.4.
  - Collision density 6.5.
  - The repair theorem 6.6.
- **Layer 5, joint readouts of almost commuting idempotent families (§7).**
- **Layer 6, graphs with the two-set edge property and prediction along their edges (§§8–9).**
- **Layer 7, rounding in metric spaces, bi-invariant metrics, parameter sets and rules (§10).**
- **Applications in the collection and comparison with the manuscript (filed §11).** One line each. No theorem and no
  status.

**Boundaries.** The following are imported or compared, never restated:
- pseudo-rank functions, ranked rings and finite projection-valued measures (ProjectionValuedMeasuresOnRankedRings
  Part I);
- von Neumann regular rings (NoncommutativeFlatness §3.3, Tau Ceti);
- isotone valuations and relative ranks (ContinuousRankLatticesAndFiltrationsPartIII);
- MDS and generalized Reed–Solomon codes over a field (BoundsOnCodes §§4.1–4.2, Tau Ceti);
- the mixing lemma (SpectralGraphBounds §4.1) and expander families (ExpanderGraphs §§1.2, 3.2);
- conjugation-invariant norms (CoboundaryExpansion §1.1, Tau Ceti).

**Not in this part.** As filed:
- No ring carrying 1.1 or 1.5 is constructed here. The collection does that in its files Lab and Codes, which belong to
  a later roadmap.
- Everything of Parts II and III.

## Constraints for the design

- **C1, the ids keep the filed numbers.**
  - Every item keeps its filed id k.m with its letters and numbered conditions: 1.1(a)–(c), 1.2(a)–(g), …, 10.8. Parts
    II and III cite them in exactly this form.
    - Part II cites 1.1, 1.1(b), 1.2(b)–(d), 1.5, 2.1(a), (d), 2.3(a)–(e), 2.4(a)–(e), (g), (h), 2.5(a), (b),
      2.6(a)–(c), 3.1(a)–(c), 3.2, 5.1–5.3, 6.4–6.6, 7.1–7.3, 7.5, 8.1, 8.2(c), 8.3, 8.4(a), (b), 9.1, 9.3, 10.1, 10.2,
      10.3(b), 10.5, 10.6(a), 10.7 and 10.8.
    - Part III cites 1.1(a)–(c), 1.2(d), 1.5, 2.1(c), 2.2, 2.3(a), (c), (d), 2.4(a)–(e), (h), 2.5(a), 3.1(b), (c),
      3.2, 6.4, 6.6, 8.1, 8.4(a), 10.1, 10.3, 10.4, 10.5, 10.6(b) and 10.7.
  - The layers above group the sections. They do not renumber them.
  - New material takes the next free letter or number and never renames a filed id: G1 is 2.2(e) (2.2 has (a)–(d)),
    and G2 is the new item 10.9 (10.2 has no letters, and Part II cites it bare).
  - Filed §11 becomes the section on applications and on M1. It holds no statement and has no status.
- **C2, citing a supplier that is still on the board.**
  - ProjectionValuedMeasuresOnRankedRings Part I is a board design (#47861), not on main and not in the merge order. Its
    brief (its C1) turns filed "Part I §n(x)" into item L.n(x). So this filing's citations read:
    - "Part I §1(a)" as 1.1(a);
    - "§1(b)" as 1.1(b);
    - "§1(f)(1), (4)" as 1.1(f)(1), (4);
    - "§2(a)" as 2.2(a);
    - "§2, Check (5)" as 2.2 Check (5).
  - Its general target G1 (new clauses 2.2(k), 2.3(h)) is the pseudo-rank form of finite measures that filed 1.3(c)
    needs, since the rings here are not positive.
  - While it is board-only, the *Needs:* lines name ProjectionValuedMeasuresOnRankedRings without section ids, and the
    exact ids go in the Dependencies section. Re-read its README at design time and follow the ids it actually has.
- **C3, the formal carrier.**
  - The structure of 1.1 is data: the rank, the support relation and the renaming automorphisms. Its rank must be the
    carrier that ProjectionValuedMeasuresOnRankedRings chooses for a pseudo-rank function (that brief's Risk R1),
    extended by normalisation, the kernel inequality, supports and renaming. It must not be a second, parallel
    definition of a pseudo-rank function.
  - State it as a structure or a class with data, never as sorry'd data.
  - Lean names must not reuse the collection's words, which the filing gives once each in square brackets (lab,
    colours, cells, cuts, mass, web, hits), or its declaration names (`Lab`, `Cut`, `Cells`, `Code`, `HasCodes`,
    `Web`, `Grid`, `Tune`, `Rule`).
  - L(R) should be the principal right ideals inside Mathlib's lattice of right ideals: `Submodule Rᵐᵒᵖ R`, or the left
    ideals of `Rᵐᵒᵖ`. Then 2.1(c)'s ⊓ and ⊔ are Mathlib's, and 2.5(a) is `Finset.SupIndep` in that lattice.
  - The pinned `Ideal.exists_isIdempotentElem_span_singleton_eq_of_fg` (left ideals) with the instance
    `TauCeti.IsVonNeumannRegularRing.mulOpposite` gives 2.1(a) and the principality in 2.1(c) without supports, as the
    filing says.
- **C4, universes.** Several collection statements quantify over all types in `Type`:
  - `HasCodes` (1.5(i));
  - the fresh-index lemma (3.1);
  - `Frame`, `Rule` and `Tune` (5.1, 10.6, 10.7);
  - the rounding clause 10.1(5);
  - the shadow 7.5.

  State them for one universe parameter, not for `Type` alone. For 1.5, state the hypothesis by clause (ii) on `Fin t`.
  Then derive clause (i) for finite nonempty types in every universe, along a bijection with `Fin |I|`. The filing
  already gives that route ("Clause (i) follows from (ii)"). This keeps the hypothesis a Prop about `Fin t` and makes
  (i) a theorem.
- **C5, the ExpanderGraphs addition.**
  - The definition and the existence theorem of filed §8's "Addition" are requested of ExpanderGraphs (on main)
    (Suppliers).
  - Place them as a new item 1.4 of ExpanderGraphs Layer 1, after the existing 1.1–1.3. The filing says "after its
    §1.2", but 1.3 must not be renumbered.
  - Filed 8.2(b) here then cites it. Until the addition is applied, the *Needs:* line reads "ExpanderGraphs Layer 1",
    and the exact id goes in the Dependencies section.
  - Remarks (i)–(ii) of the addition, the comparison with SpectralGraphBounds §4.1 and the degree lower bound, go with
    it.
- **C6, a citation to drop.**
  - Filed 2.2(c) also compares dim with "the valued lattices of ArithmeticSystemsOnShiftedLattices §2(a)". That roadmap
    exists nowhere: not on main, not in an open pull request, not in a board package, not in the merge order. Other
    briefs record the same (AbelianCategoriesWithLength, SimultaneousGaussianFrames).
  - Drop that comparison, and do not name the roadmap anywhere in the README. The citation of
    ContinuousRankLatticesAndFiltrationsPartIII (Conventions (V1), (V2); §§2.1(b), 2.3(b)) carries the point alone.
- **C7, statuses and "written here".**
  - Keep the filed T1 marks and the filed list of arguments: the comparisons, the deduction in 1.5, 1.2(g) with its
    route, and the remarks of §8.
  - Mark G1 and G2 "written here".
  - The collection's Lean is cited by folder, file and declaration name: `Lab`, `Cells`, `Code`, `HasCodes`,
    `Kernel.bound`, `Seed.amplify`, `Sound.correct`, `comm`, `Seed.star`, `joint_bound`, `shadow`, `Web.exists_hits`,
    `Law.predict`, `threshold_exists`, `Grid.exists_grid`, `Grid.decode`, `Tune.exists_tune`, `Tune.rule`.
  - The filed line ranges were checked and are accurate at commit 25d68c0 (report). They are working references and
    stay out of the README.
- **C8, comparison with M1.**
  - OAI26BSD, by printed page:
    - Definition 12.8 (p. 761);
    - §12.3 (pp. 762–765), whose bounded-degree property from eight random permutations is on p. 762;
    - §12.4 (pp. 765–766), with (12.6) on p. 765;
    - §12.5 (pp. 766–769), with (12.7) on p. 768.
  - One line per point, no passage copied.
  - M1's reference for expansion (Hoory–Linial–Wigderson) is not needed: no route uses it. Leave it out.
- **C9, Suggested.lean (the acceptance test).** State the headlines of the Final targets with `sorry`. That means:
  - 1.2(g);
  - G1's rank–nullity and modular identity;
  - 4.3, 5.3 and 6.6;
  - 7.2 and 7.5;
  - 8.2(b), through the addition's statement, or its own form if the addition is not yet applied;
  - 9.3;
  - 10.2 and G2 (10.9);
  - 10.8.

  Constraints:
  - Give only the definitions these need: the structure of 1.1, uniform measures and codes, L(R), dim and rk_U,
    datum, seed, the relation of 6.4, collision density, graphs of closed degree with the property, probability
    weights, Thr, rounding datum, parameter set and rule.
  - Import the Mathlib modules used and Tau Ceti `TauCeti.RingTheory.VonNeumannRegular`, not all of Mathlib.
  - No `set_option`, and no sorry'd data.
  - Statements are existence theorems, never total operations with junk values.
  - Hypotheses that are data (1.1) are structure arguments, and 1.5 is a Prop hypothesis.
- **C10, non-vacuity Checks (prose, status "argument").** The hypotheses of the headlines can be met:
  - **1.1 alone, by any field.** Take rk = [x ≠ 0], every element supported in every set, and every ρ_σ = id.
    Independence is rk(fg) = rk f·rk g in a domain. The kernel inequality holds because gfx = 0 forces a zero factor.
  - **1.1 with 1.5, by the restricted tensor product over ℕ of copies of ⋃_n M_(n!)(F).** Here F is an infinite field,
    the rank is the normalised matrix rank, supports are tensor positions, and renaming permutes the factors.
    - Uniform measures at position i are diagonal idempotents of rank 1/|I|.
    - An MDS code at position i is the cells E_jj in some M_t(F) with e the projector onto a b-dimensional subspace
      meeting every coordinate subspace of dimension t − b trivially. Such subspaces exist when |F| ≥ t, by BoundsOnCodes
      §4.2.
  - Write this as a Check only. The construction belongs to the later roadmap that restates the collection's Lab and
    Codes files.

## Final targets

**Setting.** R is a ring, associative with 1 and not commutative in general. A pseudo-rank function with supports
(1.1) consists of three pieces of data.
- **(a) The rank.** A pseudo-rank function rk in the sense of ProjectionValuedMeasuresOnRankedRings 1.1(a), with
  (R1)–(R3), normalised (rk 1 = 1) and with the kernel inequality: if gfx = 0 then rk(gf) + rk(fx) ≤ rk f. It is not
  asked to be positive.
- **(b) The supports.** A relation "f is supported in s ⊆ ℕ" with the closure, finiteness, regularity and
  independence clauses of filed 1.1(b).
- **(c) The renaming.** Automorphisms ρ_σ, one for each permutation σ of ℕ, with the clauses of filed 1.1(c).

"R has codes" is 1.5. The headlines:

- **(H1) Kernel inequality on regular rings** (1.2(g); written here). Let S be a von Neumann regular ring
  (`TauCeti.IsVonNeumannRegularRing`) and ν : S → ℝ with:
  - ν(xy) ≤ ν(x) and ν(xy) ≤ ν(y) for all x, y;
  - ν(u + v) = ν(u) + ν(v) for idempotents u, v with uv = vu = 0.

  Then ν(gf) + ν(fx) ≤ ν(f) whenever gfx = 0. Regularity cannot be dropped: on k[t]/(t²), with f = 1 and g = x = t
  (filed Check).
- **(H2) Dimension theory of principal right ideals** (2.2(b), (c), in the form of G1 below). dim(fR) = rk f is well
  defined on L(R). Moreover:
  - dim U[f] + dim fU = dim U (rank and nullity);
  - dim(U ∩ V) + dim(U + V) = dim U + dim V (modular identity).

  So dim is an isotone valuation on L(R) in the sense of ContinuousRankLatticesAndFiltrationsPartIII, Conventions (V1),
  (V2).
- **(H3) Kernel bound** (4.3, with the recursion 4.1; collection `Kernel.bound`, `Kernel.propagate`). For an MDS code
  (c_i, e) of length t ≥ 1 and dimension b ≤ t at h, under the support and rate hypotheses of filed 4.3 and κ > 0 with
  κ²t ≥ 1: dim(W ∩ eR ∩ N(u)) ≤ κ·dim W.
- **(H4) Amplification** (5.3; `Seed.amplify`). Assume R has codes, I is nonempty, (u, v) is a seed of a datum F on s,
  and n ≥ 1, k ≤ n with κ²n ≥ 1 and k/n = θ. Then there are a finite nonempty t ⊆ ℕ disjoint from core ∪ wing,
  elements a, b and an idempotent e with the six conclusions of filed 5.3.
- **(H5) The repair theorem** (6.6, the headline of the part; `Seed.star`). Let F be a datum of 5.1 with R having
  codes, I nonempty, and (u, v) a seed of F on s. Let 1 ≤ k ≤ n with κ²n ≥ 1 and k/n = θ, rk A > 0, rk B > 0, y ∈ wing
  and B supported in wing∖{y}. Let η, μ be reals with c(F) + 6κ ≤ ηθ² and ζ + 3κ ≤ μθ.

  Then there are side ⊆ ℕ, r, d ∈ R and a permutation σ such that:
  - d commutes with its copy under σ up to η over (core, side, A, r, y), as in 6.4;
  - rk_(AR∩rR)(d − m) ≤ μ·dim(AR ∩ rR).
- **(H6) Joint readouts** (7.2 and 7.5; `joint_bound`, `shadow`).
  - (7.2) For complete orthogonal idempotent families (p_i(l)), U ∈ L(R) and z ≥ 0 with all excesses exc_U(p_i(k)) and
    all commutator ranks rk_U([p_i(k), p_j(l)]) at most z: dim U ≤ Σ_x dim J_x(p, U) + |L|^|I|·|I|²·z.
  - (7.5) The shadow weights, as filed.
- **(H7) Bounded-degree graphs with the two-set edge property on every vertex set** (8.2(b); through the ExpanderGraphs
  addition; `Web.exists_hits`). For every τ > 0 there is d ∈ ℕ such that every finite nonempty type carries a graph of
  closed degree at most d with the two-set edge property at τ.
- **(H8) Prediction** (9.3; `Law.predict`). As filed: under Thr(τ, ξ, ρ, d, |C|) and the safe-set hypothesis on the
  edges between good vertices, there are a good j and a guess with mean error at most ρ.
- **(H9) Rounding and rules** (10.2 and 10.8; `Grid.exists_grid`, `Tune.rule`).
  - (10.2) Every compact nonempty metric space K has a rounding datum for every ε > 0.
  - (10.8) For a group K with a bi-invariant metric, a rounding datum, a parameter set and a graph with the two-set edge
    property, the agreement hypothesis on edges between good vertices gives a rule D with j_D good and mean error at most
    2ρ.

General targets beside the filed ones (each filed target stays as filed):

- **G1, the ideal theory over every von Neumann regular ring with a pseudo-rank function** (new clause 2.2(e); written
  here).
  - Let S be von Neumann regular and rk a pseudo-rank function on S (ProjectionValuedMeasuresOnRankedRings 1.1(a)), not
    necessarily normalised or positive and with no supports. The kernel inequality then holds by (H1).
  - Every statement that the filed §2 Check lists as using "only 1.1(a) and regularity" holds verbatim for (S, rk), with
    dim S = rk 1 in place of dim R = 1 in 2.2(a). Those statements are 2.1(a)–(c) without supports, 2.2, 2.3(d),
    2.4(a)–(f), 2.5 and 2.6.
  - The supported and renamed forms (2.1(d), 2.3(a)–(c), (e), 2.4(g), (h)) are the specialisations to 1.1.
  - Why the library needs it: this is the dimension theory of a pseudo-rank function on a regular ring as such. The
    filing's Check already isolates it, and the route is unchanged. Without G1 it would exist only for rings carrying
    supports and renaming. Check: S = M_n(k) with the matrix rank, where dim fS = rank f.
- **G2, rounding data on totally bounded spaces** (new item 10.9; written here).
  - If K is a nonempty totally bounded metric space, there is a rounding datum for K with every ε > 0.
  - The filed route uses compactness only through a finite ε/20-net with points in K. Mathlib's
    `Metric.finite_approx_of_totallyBounded` gives that net. The rest of the route is finite.
  - The filed 10.2 (compact, collection `Grid.exists_grid` with `[CompactSpace K]`) is the special case. Check: K = the
    rationals in [0, 1], which are totally bounded and not compact.

## Suppliers

All on main or earlier in the merge order, except the board-only design named first.

- **ProjectionValuedMeasuresOnRankedRings** (board design #47861, blocked, triaged `design`; not yet in the merge order).
  - Citations: 1.1(a) (pseudo-rank function, ranked ring), 1.1(b), 1.1(f)(1) (the criterion for (R1)), 1.1(f)(4) (the
    kernel inequality, which gives (R3)) and 2.2(a) (finite measures).
  - 2.2 Check (5), with its G1 pseudo-rank form (2.2(k)), is what filed 1.3(c) needs.
  - It must merge before this roadmap. Its carrier decision (its R1) fixes C3 here.
- **NoncommutativeFlatness §3.3** (on main): von Neumann regularity and condition (5), principal one-sided ideals
  generated by idempotents (planned `TauCeti.isVonNeumannRegularRing_tfae`).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443, merge order line 7):
  - Conventions (V1), (V2) for the isotone valuation in 2.2(c);
  - §2.1(b), rel(a, b) = val(a ⊔ b) − val(b), for 2.6;
  - §2.3(b), finite subadditivity, for 2.2(d).

  I read each where it stands, and each says what the filing uses.
- **BoundsOnCodes §§4.1–4.2** (on main): MDS codes and generalized Reed–Solomon codes. Comparison in 1.4 and in the
  non-vacuity Check (C10).
- **SpectralGraphBounds §4.1** (on main): the expander mixing lemma, for Remark (i) of the addition.
- **ExpanderGraphs** (on main):
  - §1.2 (expander families) for the placement;
  - §3.2 (bipartite Ramanujan families) for the Check that bipartite families lack the property at τ < 1/16;
  - **an addition, requested** (C5).
    - Definition: a simple graph G on a finite type V has the two-set edge property at τ ∈ ℝ if any two disjoint
      A, B ⊆ V with |A|·|B| > τ·|V|² have an edge between them.
    - Theorem: for every τ > 0 there is k ∈ ℕ such that every finite type V carries a simple graph of maximal degree at
      most k with the property at τ.
    - The route is the filing's (a greedy hitting set in V × V, then deleting the overloaded vertices), from Mathlib
      only. Remarks (i), (ii) as filed.
    - Searched and absent: ExpanderGraphs (all layers), ExpanderGraphsPartII, ExpanderConstructions,
      RamanujanGraphs, QuasirandomGraphs, RandomGraphs, SpectralGraphBounds and SpectralSparsification on main and at
      open heads, every board package, and the pinned Tau Ceti (`Combinatorics/SimpleGraph/Isoperimetric/` has
      `IsExpanderFamily` only) and Mathlib.
    - No statement of any generality defines the property or gives bounded degree on every vertex count. The
      spectral route (mixing lemma at τ = (β/d)²) needs regular graphs of every order with spectral bounds, which no
      roadmap supplies on every vertex count. So the whole statement is the addition.
- **CoboundaryExpansion** (on main): Conventions (norms) and §1.1. A bi-invariant metric is a conjugation-invariant group
  norm, for 10.3. Comparison only; no route uses group norms.
- **Tau Ceti** (pinned; every name checked in source):
  - `TauCeti.IsVonNeumannRegularRing`, its instance `TauCeti.IsVonNeumannRegularRing.mulOpposite` and
    `Ideal.exists_isIdempotentElem_span_singleton_eq_of_fg` (`RingTheory/VonNeumannRegular.lean`);
  - `TauCeti.IsMDS`, `TauCeti.isMDS_iff_forall_hammingNorm` and `TauCeti.isMDS_iff_forall_isInformationSet`
    (`InformationTheory/Coding/MDS.lean`);
  - `TauCeti.grsCode`, `TauCeti.finrank_grsCode` and `TauCeti.isMDS_grsCode` (`InformationTheory/Coding/ReedSolomon.lean`);
  - `GroupNorm.ofLeftInvariantMetric`, `GroupNorm.ofLeftInvariantMetric_dist` and
    `GroupNorm.isConjInvariant_ofLeftInvariantMetric`, whose two hypotheses are left and right invariance of the
    distance (`Analysis/Normed/Group/ConjInvariant.lean`).
- **Mathlib** (pinned; checked in source):
  - `OrthogonalIdempotents` and `CompleteOrthogonalIdempotents` (`RingTheory/Idempotents.lean`);
  - `Finset.SupIndep`;
  - `Finset.expect`, `Finset.expect_product` and `Fintype.card_mul_expect`;
  - `Finset.sum_le_card_nsmul`;
  - `Equiv.Perm.exists_extending_pair`, for injections of a finite type, which is why 3.1 needs I finite;
  - `PMF` and `PMF.ofFintype`;
  - `Metric.finite_approx_of_totallyBounded` (also for G2);
  - `dist_inv_inv`, under `IsIsometricSMul G G` and `IsIsometricSMul Gᵐᵒᵖ G`, Mathlib's form of the two invariances
    of 10.3.
- **No other addition** is requested. Mathlib has no von Neumann regular ring and no rank function on rings, and the
  roadmap uses Tau Ceti's class.

## Consumers

- **ApproximateCommutationInRankedRingsPartII** (#46269): the items listed in C1, chiefly 1.1, 1.5, 5.1–5.3, 6.4–6.6
  (the repair theorem is applied in its solution theorem), 7.2, 7.5, 8.1–8.4, 9.3 and 10.1–10.8.
- **ApproximateCommutationInRankedRingsPartIII** (#46344): the items listed in C1, chiefly §2, 3.1, 3.2, 6.4, 6.6, 8.1,
  8.4(a), 10.3, 10.4 and 10.6.
- **Later, not yet filed:**
  - the roadmap that restates the collection's Lab, Codes and Comm files, which constructs a ring with 1.1 and 1.5 and
    applies 10.2 and 10.6(a) with Part II's solution theorem;
  - the roadmap on splitting cocycles of projection-valued measures in ultrapowers of categories with a length, which
    StabilityOfCocyclesOnExchangeableArrays (#47852) also supplies.
- **The end goal named in the filed Why**, RankAndOrderOfVanishing (open pull request #7620, merge order line 61),
  consumes this only through those later roadmaps. It cites nothing here, so there is no direct edge.

## Sources

All recorded in `packages/ApproximateCommutationInRankedRings/sources.toml`, certified. No text was missing and no
request was filed.
- **OAI26lib**: the authors' repository openai/math at commit 25d68c0, folder
  `lean/OAI/NumberTheory/BSD/RADCOM/C08/Approx`.
  - Fourteen files: Ring, Cut, CutFacts, Mix, Kernel, Amplify, Correct, Repair, Readout, Graph, Web, Predict, Grid and
    Tune.
  - Apache-2.0 (author-page class), machine-written, not refereed.
  - Keyed by `Ring.lean`. The other thirteen were read at the same commit through the sources service.
  - None has sorry, admit or axiom. They import Mathlib and one another only.
  - Consulted as text, not built. Cited by file and declaration name (C7).
  - The files Lab, Codes, Comm, Solve, Square and Quality named in filed §11 were not read. They are prose only, and no
    statement rests on them.
- **OAI26BSD** (M1): OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, preprint,
  December 19, 2026 edition, same repository (author-page class, Apache-2.0, not refereed).
  - Definition 12.8 (p. 761) and §§12.3–12.5 (pp. 762–769). Printed pages were read from the running heads and equal
    the page positions.
  - Comparison only (C8). Same key as in AnalyticRankFromPrimeSums and RankAndOrderOfVanishing.
- **AC19**: P. Ara and J. Claramunt, *Sylvester matrix rank functions on crossed products*, arXiv:1902.06476v1 (open
  repository).
  - Definition 2.1 (p. 3), the words "pseudo-rank function on a regular ring". Words only.
  - Same key and entry as in ProjectionValuedMeasuresOnRankedRings.
- **Not needed.**
  - Goodearl, *Von Neumann Regular Rings* (cited inside AC19, Chapter 16): no route here uses it. G1's classical
    counterpart may be named in a comparison only, as an uncertified chapter citation, if the design wants one.
  - Hoory–Linial–Wigderson (M1's reference for expansion): see C8.
- **The pinned Mathlib and Tau Ceti.**

## Risks

- **R1, a board-only supplier with an open carrier (the main risk).**
  - ProjectionValuedMeasuresOnRankedRings Part I is a blocked design. Its README does not exist yet, and its carrier
    for a pseudo-rank function (its R1) is undecided.
  - 1.1(a) here must extend that carrier (C3). This roadmap cannot be placed before it in the merge order.
  - If its design keeps only positive ranked rings and drops its G1, then filed 1.3(c) loses its citation, and this
    design must state the four formulas (L1)–(L4) for finite families itself. It must not define measures a second
    time.
- **R2, the ExpanderGraphs addition.**
  - The addition is a revision of a merged roadmap. Until it is applied, 8.2(b) cites a pending item (C5).
  - If the owners of ExpanderGraphs decline it, the design states the definition and the theorem as its own item in §8
    (written here), with the same route. Nothing else changes.
- **R3, the lattice L(R) in Lean.**
  - Mathlib's `Ideal` is left ideals. Principal right ideals must live in a lattice whose ⊓ and ⊔ are Mathlib's (C3).
    Otherwise 2.5(a) (`Finset.SupIndep`) and 2.2(c) (isotone valuation) would be about a private order.
  - The collection's `Cut` is its own structure. Copying it would cut the roadmap off from Mathlib's submodule lattice.
- **R4, universes** (C4). The collection fixes `Type` in `HasCodes`, `Frame`, `Rule`, `Tune`, `Grid` and the shadow.
  A Suggested.lean that copies this is universe-monomorphic, and consumers in other universes could not use it.
- **R5, conditional headlines.**
  - (H4) and (H5) assume 1.5, and every headline of Layers 1–5 assumes 1.1. No ring with 1.1 and 1.5 is built here.
  - Non-vacuity rests on C10's Check, and on the later roadmap for a formal construction.
- **R6, unrefereed sources.**
  - The collection and M1 are machine-written. I re-derived these routes from the filed text, and they hold (report,
    "Routes and Checks"):
    - 1.2(g), both steps;
    - 2.2(b), (c);
    - 4.1;
    - the §8 addition and Remark (ii);
    - 9.2;
    - 10.2, where the radius intervals of width 24δ at spacing 25δ are disjoint;
    - 10.4;
    - the Checks of §§1, 3 and 8.
  - 5.3 and 6.6 rest on long support bookkeeping. The filing writes it out, and the collection proves both without
    sorry (`Seed.amplify`, `Seed.star`). The design must re-check that bookkeeping step by step.
- **R7, size.** About sixty items in ten sections. The design is long but layered, and Parts II and III already carry
  the rest of the family. No split is needed.
