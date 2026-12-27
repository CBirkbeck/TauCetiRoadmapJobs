Verdict: design
Name: ProjectionValuedMeasuresOnRankedRings
Base: none
Owner: none

# Projection-valued measures on ranked rings, Part I: measures with values in the idempotents of a ring with a rank function, their calculus, extension, joint measures, prescribed values and change of the ring

## Scope

This is a new roadmap, Part I of a two-part family:
- **Part II**, ProjectionValuedMeasuresOnRankedRingsPartII (board target #46053, available, no file yet), covers:
  - the distance on the arrows of a category with a length;
  - End(X) as a ranked ring;
  - event cuts, invariance and intertwining.

  By the board's convention for families it is triaged `part-ii` on this one. Its statement field cites "Part I §"
  87 times and restates none of it (Consumers).

The filed text (`packages/ProjectionValuedMeasuresOnRankedRings/filed.md`) is the specification, and the design reads
all of it. The report (`reports/TARGET-ProjectionValuedMeasuresOnRankedRings.md`) records the searches, the check of
the locators against the source library, and the check of the routes and Checks.

**Why `design`.** Nothing on main, at an open roadmap pull request, in a board package or in either pinned library
states any of the following (report, "Searches"):
- a pseudo-rank function on an arbitrary ring, given with its pseudometric ((R1)–(R3)), or a ranked ring;
- a measure on a measurable space with values in the idempotents of such a ring, whose law is the rank of the
  projectors;
- the extension, existence and change-of-ring theorems for such measures.

The nearest objects are other objects:
- **Hilbert-space projection-valued measures.** `TauCeti.ProjValMeasure` (OperatorTheory/SelfAdjointSpectralTheory
  §B.2, SA-B14) carries orthogonal projections on a Hilbert space, diagonal measures ⟪ξ, P(B)ξ⟫ and strong countable
  additivity. Here there is no space and additivity is read off the rank. On a space of finite dimension the two notions
  meet (filed §2, Check (4)), and nothing in the library compares them.
- **Joint measures and spectral families on a Hilbert space.** OperatorTheory/UnboundedOperators §2.5 (UO-B04) has the
  joint measure of finitely many strongly commuting self-adjoint operators, and §1.5 (UO-A05) has spectral families.
  Both are Hilbert-space statements.
- **Vector measures.** Mathlib's `MeasureTheory.VectorMeasure` has no ring structure. The measures here are exactly the
  multiplicative vector measures with value 1 on the whole space (filed §3(g), written here).
- **Mathlib on idempotents.** `CompleteOrthogonalIdempotents` and the Boolean algebra on the idempotents of a
  commutative ring (`Mathlib/Algebra/Order/Ring/Idempotent.lean`) carry no rank.
- **The coordinate algebra E(M).** ContinuousRankLatticesAndFiltrations §13.2 (open PR #6941, merge order line 6) gives
  E(M) of a finite-mass system a subadditive, submultiplicative, positive rank ρ with a complete metric. That is one
  ring, and it states no (R3) and no measure.
- **Sylvester rank functions.** RealisationOfMatrixRankFunctionals §6.4 and DimensionModulesAndDefinableSubspaces have
  Sylvester matrix rank functions: functions on all matrices over a commutative ring, not pseudo-rank functions on a
  ring.
- **Other "rank functions".** The remaining hits are matroids, graded posets, locally constant ranks of projective
  modules and similar objects.

**Not `part-ii`.** No existing roadmap is continued in the same direction. OperatorTheory/SelfAdjointSpectralTheory §B.2
is the Hilbert-space theory. This roadmap does not start where §B.2 stops: it replaces the space by a ring with a rank
function, and it cites §B.2 only for one Check.

**No merge.** I compared the target, by mathematical object, with every open target and design on the board, reading
issue bodies as data (report, "Board"). None plans this theory:
- **ProjectionValuedMeasuresOnRankedRingsPartII** (#46053), the next part of this family. It applies Part I to End(X)
  for an object X of a category with a length. Its "Roadmaps cited" line takes Part I §§1(a), (f) and Check (1), 2,
  3(c), (f), (g), 5(c), (d), 7(a), (b), (f), and for its §2(a) Part I §§4–6.
- **ApproximateCommutationInRankedRings I–III** (#46124, #46269, #46344), consumers. Each lists "pseudo-rank functions,
  ranked rings and projection-valued measures (ProjectionValuedMeasuresOnRankedRings Part I §§1, 2(a))" as owned
  elsewhere and not restated. They use §1(a), (b), (f)(1), (f)(4), §2(a) and §2 Check (5). Their own objects are
  supports, renaming, codes and readouts, which this part does not have.
- **RecordingOnMatchedPairsPartII** (#46393), a consumer of §1(a).
- **StabilityOfCocyclesOnExchangeableArrays** (#45984), a sibling input to a roadmap not yet filed (splitting cocycles of
  projection-valued measures in ultrapowers of categories with a length). It treats exchangeable arrays of unitaries of
  a normed star algebra, and no object is shared.
- **AbelianCategoriesWithLength, TensorAbelianEnvelopes, TensorAbelianEnvelopesPartVI** (designs and targets) supply
  Part II only. Part I uses no category.

**What this part owns.** Four layers, each named by its mathematics, worked back from the headlines. The order is
forced:
- filed §2 needs §1 ((e) rests on §1(e));
- §3 needs §§1–2;
- §4 needs §§1–3;
- §5 needs §§1–4 (§4(e) and §3(d), (f));
- §6 needs §§2, 3 and 5;
- §7 needs §§1–4 (§3(b), §4(f)), so it stands last as the separate headline (E).

The layers:
- **Layer 1, ranked rings (filed §1 → item 1.1).** Pseudo-rank and rank functions with their pseudometric. First
  consequences without positivity (1.1(b)–(e)). The criterion 1.1(f)(1) and the kernel inequality 1.1(f)(4).
  1.1(f)(3), the normed group of a positive ranked ring. The Checks: matrices, discrete domains, and the incomplete
  ring J.
- **Layer 2, projection-valued measures and their calculus (filed §§2, 3 → items 2.2, 2.3).**
  - 2.2: the definition (L1)–(L4); determination; the Boolean calculus; null sets; the distance d(L(s), L(t)) =
    law_L(s Δ t); images, constant measures, commuting measures, marginals and the normalised law.
  - 2.3: continuity along monotone families; the closed-relation induction from a generating family that need not be
    closed under intersections (2.3(c)); uniqueness; products and marginals; the vector-measure description (2.3(g)).
  - G1 (2.2(k), 2.3(h)), below, adds the pseudo-rank form.
- **Layer 3, existence of measures (filed §§4–6 → items 3.4, 3.5, 3.6).**
  - 3.4: Boolean homomorphisms on a generating set algebra; a measure from continuity at ∅; extension with a given law
    and by continuity (complete rings); all measurable sets without completeness.
  - 3.5: commuting idempotents as the coordinates of a Boolean cube {0,1}^I for any index type I, and joint measures of
    commuting families on standard Borel spaces.
  - 3.6: lifting along a map whose preimages give the σ-algebra; prescribed values on a generating family; tails on ℝ.
  - G2 (3.6(d)), below, adds tails on any second-countable linear order.
- **Layer 4, change of the ring (filed §7 → item 4.7).** Transport along a relation with (P1)–(P5), which is a partial
  continuous homomorphism (4.7(c)), and composition with a ring homomorphism.
- **Comparison with the manuscript (filed §8).** Applications in the source collection and its manuscript M3, one line
  each. No theorem and no status.

**Boundaries.** The following are imported or compared, never restated:
- Hilbert-space projection-valued measures (OperatorTheory/SelfAdjointSpectralTheory §B.2, `TauCeti.ProjValMeasure`),
  used only in 2.2 Check (4);
- joint measures of strongly commuting self-adjoint operators (OperatorTheory/UnboundedOperators §2.5) and spectral
  families (§1.5, `TauCeti.SpectralFamily`), for comparison;
- everything about categories with a length, End(X) and event cuts, which is Part II.

The applications of filed §8 (weak limits of measures, the frequency measure on ℝ, joint measures of slopes, and
restriction to invariant subobjects) belong to later roadmaps and to Part II. Here they are prose.

### Constraints for the design

- **C1, the ids keep the filed section numbers.**
  - Filed §n becomes item L.n of its layer: 1.1, 2.2, 2.3, 3.4, 3.5, 3.6 and 4.7. Clause letters, sub-numbers (1.1(f)(4))
    and Check numbers (2.2 Check (5)) stay unchanged.
  - Consumers cite "Part I §n(x)", which then reads as item L.n(x). Part II's "§§4–6" is 3.4–3.6.
  - New clauses take the next free letter: G1 is 2.2(k) and 2.3(h), G2 is 3.6(d).
  - No filed clause is renumbered.
- **C2, positivity is written where used.**
  - Layer 1 is stated for pseudo-rank functions, as filed.
  - The filed convention "outside §1 every ranked ring is positive" is kept for the headlines.
  - G1 states the pseudo-rank form of Layer 2 that ApproximateCommutationInRankedRings needs: its rings are not
    positive, and its 1.3(c) says that the filed §2(a) then gives only the four formulas.
  - The design may instead write 2.2(a) itself over a ring with a pseudometric and add "positive" where a statement
    needs it. Since a metric is a pseudometric, no filed statement changes. Either way, no headline is weakened.
- **C3, citing the source library.**
  - Cite the collection's Lean by folder, file and declaration name (`RankedRing`, `Label`, `OnGen.exists_of_law`,
    `exists_bit`, `coord_pi`, `exists_of_pi`, `spec_ofTail_of_law`, `exists_related`). Its file `Label/Defs.lean`
    keys `OAI26lib`.
  - The filed line ranges were checked and are accurate at commit 25d68c0 (report). They are the filer's working
    references and should not appear in the README.
  - Where the collection's Lean states existence only (filed §§4(d), (e), 6(a), (b), 7(a), (f)(v)), the README says so.
    Uniqueness is then the roadmap's 2.3(d), or for 3.6(a) and 4.7 the step written in the filed route.
- **C4, "written here".**
  - Keep the filed status marks. The parts written here are:
    - 1.1(b)–(e) for r that is not positive, and 1.1(f);
    - 2.3(g);
    - the standard terms in 2.2(a) and 3.4(a);
    - 4.7(c);
    - the uniqueness clauses of 3.6(a) and 4.7(f)(v);
    - the vector-measure route of 3.4(d);
    - the Checks.
  - G1 and G2 are additions of this roadmap and say so.
- **C5, Suggested.lean.**
  - The headlines are (A)–(E), with G2 if it is statable.
  - "Exactly one" is stated as `∃!` (or as existence plus an `ext` lemma), never by a total operation with an
    unspecified value. The collection's `pair`, `pi`, `ofTail` and `f∘L` are total operations by choice, and the
    roadmap states the theorems, not the junk values.
  - Only the definitions of a ranked ring and of a measure over it are needed. There is no sorry'd data, and no new
    global metric instance on an existing type (Risk R1).
  - Lean names must not reuse the collection's names in its namespace. The manuscript's word "label" is not the
    roadmap's word.
- **C6, comparison section.** Filed §8 becomes the roadmap's comparison with M3 (OAI26RHE): Definition 8.27 (p. 841),
  Definition 8.28 (pp. 841–842) and the paragraphs after each, up to the paragraph headed "Restriction" (p. 842). It is
  cited by printed number and page, one line per point, with no passage copied.

## Final targets

R is a ring (associative, with 1, not assumed commutative, possibly zero). A **ranked ring** is a ring with a
pseudo-rank function r: there is a pseudometric d on R such that, for all x, y:
- (R1) r(x − y) = d(x, y);
- (R2) r(xy) ≤ r(x) and r(xy) ≤ r(y);
- (R3) r(x + y) = r(x) + r(y) whenever x, y are idempotent with xy = yx = 0.

It is **positive** if r(x) = 0 only for x = 0. It is **complete** if d is complete (1.1(a)).

A **measure on α over R**, for a measurable space α and a ring R with a metric, is a family of elements L(s) ∈ R, one
for each subset s ⊆ α (L(s) = 0 for s not measurable), together with a measure law_L on α, such that for measurable
s, t:
- (L1) L(α) = 1;
- (L2) L(sᶜ) = 1 − L(s);
- (L3) L(s ∩ t) = L(s)L(t);
- (L4) law_L(s) = r(L(s)), where r(x) = d(x, 0).

These two definitions are what the targets need. The headlines are filed (A)–(E):

- **(A) Boolean cube** (3.5(b); filed §5(b); collection `Label/Joint.lean`, `exists_bit` with `ext_bit`). Let R be a
  complete positive ranked ring, I any type, and (p_i)_(i∈I) idempotents of R with p_i p_j = p_j p_i for i ≠ j. Then
  there is exactly one measure B on {0,1}^I over R, for the product σ-algebra, with B({x : x_i = 1}) = p_i for every i.
- **(B) Joint measures** (3.5(c); filed §5(c); `coord_pi` with `ext_pi`). Let R be a complete positive ranked ring,
  (X_i)_(i∈I) standard Borel spaces for any type I, and M_i a measure on X_i over R with M_i(s)M_j(t) = M_j(t)M_i(s)
  for i ≠ j and all s, t. Then there is exactly one measure J on ∏X_i over R whose image under each coordinate
  projection is M_i. The two-factor form, with J(s × t) = L(s)M(t), is 3.5(d).
- **(C) Extension from a set algebra** (3.4(d), (e); filed §4(d), (e); `OnGen.exists_of_law`, `OnGen.exists_of_cont`).
  Let R be a complete positive ranked ring, A a set algebra generating the σ-algebra of α, and e : A → R with
  e(α) = 1, e(sᶜ) = 1 − e(s) and e(s ∩ t) = e(s)e(t).
  - (d) If μ is a measure on α with μ(s) = r(e(s)) for s ∈ A, there is exactly one measure L on α over R with L = e on
    A, and its law is μ.
  - (e) If e(s_n) → 0 for every decreasing sequence in A with empty intersection, there is exactly one such L. This
    condition is necessary, by 2.3(b).
- **(D) Prescribed values and tails** (3.6(b), (c); filed §6(b), (c); `exists_of_pi`, `spec_ofTail_of_law`,
  `ofTail_eq`). Let R be a complete positive ranked ring.
  - (b) Let (g_i)_(i∈I) be subsets generating the σ-algebra of α and (p_i) pairwise commuting idempotents. Suppose that
    for all i, j some k has g_k = g_i ∩ g_j and p_k = p_i p_j. Let μ be a measure with μ(α) = r(1) and μ(g_i) = r(p_i).
    Then there is exactly one measure L on α over R with L(g_i) = p_i, and its law is μ.
  - (c) Let p : ℝ → R satisfy p(s)p(t) = p(max(s, t)), and let μ be a finite measure on ℝ with μ(ℝ) = r(1) and
    μ((t, ∞)) = r(p(t)) for all t. Then there is exactly one measure L on ℝ over R with L((t, ∞)) = p(t), and its law
    is μ. Uniqueness holds over every positive ranked ring.
- **(E) Change of the ring** (4.7(a); filed §7(a); `exists_related`). Let R, S be positive ranked rings, not assumed
  complete, L a measure on α over R, and p ⊆ R × S with:
  - (P1) (1, 1) ∈ p;
  - (P2) closure under differences;
  - (P3) closure under products;
  - (P4) if (x_n, y_n) ∈ p and x_n → 0, then y_n → 0;
  - (P5) every L(s) is related to some y.

  Then there is exactly one measure M on α over S with (L(s), M(s)) ∈ p for all s. Such a p is the graph of a
  continuous homomorphism from a subring of R (4.7(c)).

General targets beside the filed ones (each filed target stays as filed):

- **G1, the pseudo-rank form of Layer 2** (new clauses 2.2(k) and 2.3(h); written here).
  - Let R be a ring with a pseudometric d and r(x) = d(x, 0), in particular a ranked ring that is not positive. Then
    (L1)–(L4) define a measure over R.
  - Every statement of 2.2, of 2.3(a)–(c), of the forward direction of 2.3(g), and of 3.4(b), (c), (f) whose route
    does not use "r(x) = 0 only for x = 0" holds verbatim. That includes:
    - 2.2(b), (c), (e), (g)–(j);
    - the closed-relation induction 2.3(c);
    - continuity 2.3(b);
    - 2.2 Check (5): over every ranked ring, the measures on a finite set are the complete families of orthogonal
      idempotents (e_i), with L(s) = Σ_(i∈s) e_i and law the masses r(e_i).
  - Where the route does use positivity (2.2(d), the clause of 2.2(f) on maps equal almost everywhere, 2.3(d)–(f)),
    "equal projectors" becomes "projectors at distance 0". For example, two measures that agree on a generating family
    satisfy d(L(s), M(s)) = 0 for every s. This is 2.3(c) applied to the closed relation {(a, b) : d(a, b) = 0}, which
    has (I1)–(I3) by 1.1(c).
  - The library needs this form: ApproximateCommutationInRankedRings 1.3(c) builds finite measures over a pseudo-rank
    function that is not positive, and only the four formulas are available to it under the filed §2(a).
- **G2, tails on a linear order** (new clause 3.6(d); written here).
  - Let T be a linearly ordered space with the order topology, second countable, with its Borel σ-algebra. Let R be a
    complete positive ranked ring. Let p : T → R satisfy p(s)p(t) = p(max(s, t)), and let μ be a finite measure on T
    with μ(T) = r(1) and μ((t, ∞)) = r(p(t)) for all t.
  - Then there is exactly one measure L on T over R with L((t, ∞)) = p(t) for all t, and its law is μ. Uniqueness holds
    over every positive ranked ring.
  - Route: Mathlib's `borel_eq_generateFrom_Ioi` holds under exactly these hypotheses on T (the instance variables of
    `Mathlib/MeasureTheory/Constructions/BorelSpace/Order.lean`). Then 3.6(b) and 2.3(d) apply.
  - Checks: T = ℝ is 3.6(c). T = ℤ, with the discrete order topology, gives the measures on ℤ from decreasing families
    of idempotents.

## Suppliers

- **Mathlib (the main supplier).** All declarations below were checked in the pinned source (report, "Library names");
  triage runs no Lean, so the design should elaborate them.
  - **1.1:** `NormedAddCommGroup` (1.1(f)(3)).
  - **2.2:**
    - `MeasureTheory.Measure.map` and almost-everywhere equality;
    - `Filter.EventuallyEq.of_forall_separating_preimage` (2.2(f));
    - `CompleteOrthogonalIdempotents` (2.2 Check (5)).
  - **2.3:**
    - `MeasureTheory.tendsto_measure_iUnion_atTop` (2.3(b));
    - for 2.3(g): `MeasureTheory.VectorMeasure` with `map`, `mapRange`, `restrict`, `dirac`, `variation`,
      `variation_le_of_forall_eNorm_le`, `eNorm_measure_le_variation`, `tendsto_vectorMeasure_iUnion_atTop_nat`,
      `tendsto_vectorMeasure_iInter_atTop_nat` and `ext_of_generateFrom`.
  - **3.4:**
    - `MeasureTheory.IsSetAlgebra`, `MeasureTheory.IsSetRing.addContent_of_union`,
      `MeasureTheory.addContent_iUnion_eq_sum_of_tendsto_zero`,
      `MeasureTheory.isSigmaSubadditive_of_addContent_iUnion_eq_tsum` and `MeasureTheory.AddContent.measure_eq` (3.4(c));
    - `MeasureTheory.MeasuredSets`, `MeasureTheory.exists_measure_symmDiff_lt_of_generateFrom_isSetRing`,
      `MeasureTheory.VectorMeasure.exists_extension_of_isSetRing_of_le_measure_of_dense` and
      `Dense.uniformContinuous_extend` (3.4(d), by either route);
    - `BoundedLatticeHom` and the Boolean algebra on `{a : R // IsIdempotentElem a}` for commutative R in
      `Mathlib/Algebra/Order/Ring/Idempotent.lean` (3.4(a)).
  - **3.5:** `IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed`, `MeasurableSpace.mapNatBool`,
    `Measurable.measurableEmbedding` and `MeasurableEmbedding.exists_measurable_extend`.
  - **3.6:** `MeasureTheory.ext_of_generate_finite` and `borel_eq_generateFrom_Ioi` (also for G2).
  - Mathlib has no pseudo-rank function on a ring, no ranked ring and no idempotent-valued measure. This roadmap owns
    them.
- **OperatorTheory/SelfAdjointSpectralTheory §B.2** (on main): SA-B14 (projection-valued measure, `TauCeti.ProjValMeasure`),
  SA-B18 (finite additivity) and SA-B21 (diagonal measures). Used only for 2.2 Check (4).
- **OperatorTheory/UnboundedOperators §§1.5 (UO-A05), 2.5 (UO-B04)** (on main): comparison only, in the Conventions or
  the comparison section.
- **Tau Ceti:** `TauCeti.ProjValMeasure` and `TauCeti.SpectralFamily`, comparison only.
- **No addition is requested from any roadmap.** The filing asks no supplier for a statement. No supplier is a board
  package or an open pull request, so nothing constrains the placement in the merge order beyond Mathlib.
- **ContinuousRankLatticesAndFiltrations §13.2** (open PR #6941, merge order line 6) is an optional comparison only: its
  E(M) would be a complete positive ranked ring once (R3) is shown. It must not become a Needs.

## Consumers

The ids below are under C1.
- **ProjectionValuedMeasuresOnRankedRingsPartII** (#46053; part-ii on this): 1.1(a), (f), Check (1); 2.2; 2.3(c), (f),
  (g); 3.5(c), (d); 4.7(a), (b), (f); and 3.4–3.6 for its §2(a). It also uses 4.7(a) with the relations "x i = i y" and
  "q x = y q" (4.7 Check (1)) for restriction to a subobject and passage to a quotient.
- **ApproximateCommutationInRankedRings** (#46124): 1.1(a), (b), (f)(1), (f)(4); 2.2(a); 2.2 Check (5). G1 serves its
  1.3(c).
- **ApproximateCommutationInRankedRingsPartII** (#46269): 1.1(a), (f)(4); 2.2(a); 2.2 Check (5). Its finite measures on
  index pairs are over a pseudo-rank function that is not positive (G1).
- **ApproximateCommutationInRankedRingsPartIII** (#46344): 1.1(a), through ApproximateCommutationInRankedRings §1.
- **RecordingOnMatchedPairsPartII** (#46393): 1.1(a), with Part II §2(a).
- **Later, not yet filed.** The applications that filed §8 names:
  - the limit of measures along an ultrafilter, from the algebra of continuity sets (3.4(d));
  - the frequency measure on ℝ (3.6(c));
  - the joint measure of a family of slopes (3.5(c));
  - the roadmap on splitting cocycles of projection-valued measures in ultrapowers of categories with a length, named
    in StabilityOfCocyclesOnExchangeableArrays (#45984), through Part II;
  - the end goal named in the filed Why, RankAndOrderOfVanishing (merge order line 61).

## Sources

All of these are recorded in `packages/ProjectionValuedMeasuresOnRankedRings/sources.toml`, certified. No text was
missing, and no request was filed.
- **OAI26lib**: the formal library of the authors' repository openai/math at commit 25d68c0, folder
  `lean/OAI/NumberTheory/BSD/RADCOM/C06/Label`, files Defs, Basic, Induction, Extension, Joint, Tail and Post.
  - Apache-2.0 (author-page class), machine-written, not refereed.
  - Keyed by `Label/Defs.lean`. The other six files were read at the same commit through the sources service. None of
    the seven files has sorry, admit or axiom.
  - Consulted as text for definitions and routes. Cited by file and declaration name (C3).
  - The application files named in filed §8 (Sheet, Restrict, Lim; C07/E/Frequency.lean; C06/Frame/Joint.lean;
    WeakLimit/Defs.lean) are named in prose only. They were not read, and no statement rests on them.
- **OAI26RHE** (M3): OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, preprint,
  December 19, 2026 edition, same repository (author-page class, Apache-2.0, not refereed).
  - Definition 8.27 (p. 841) and Definition 8.28 (pp. 841–842), with the paragraphs after each, up to "Restriction"
    (p. 842). Printed pages were read from the running heads.
  - Comparison only (C6). The same key and file appear in the QuaternionicHermitianMatrices and
    AbelianCategoriesWithLength manifests.
- **AC19**: P. Ara and J. Claramunt, *Sylvester matrix rank functions on crossed products*, arXiv:1902.06476v1 (open
  repository).
  - Definition 2.1 (p. 3) is the source of the words "pseudo-rank function" and "rank function": values in [0, 1],
    normalised, on a regular ring. The pseudometric is recorded after the definition, on p. 4.
  - Words only. Cite v1, the version read.
- **Not needed.** K. R. Goodearl, *Von Neumann Regular Rings* (cited inside AC19) is not consulted and not needed: no
  statement here rests on the theory of regular rings.
- **The pinned Mathlib and Tau Ceti.**

## Risks

- **R1, the carrier of the rank (the main design risk).**
  - The collection's `RankedRing` is a Prop class over `[MetricSpace R]`, so the rank is the distance to 0 of the
    ambient metric instance. The rings that matter mostly have no such instance, or have another one:
    - End(X) of Part II;
    - matrix rings, where Mathlib's matrix norms are local instances;
    - operator rings such as `H →L[ℂ] H` (2.2 Check (4)), which carry the operator norm;
    - the non-positive rings of ApproximateCommutationInRankedRings.
  - The design must choose a carrier that composes: the rank function as data, with the pseudometric derived (1.1(f)(1)
    shows that r determines d), or a type synonym. Suggested.lean must not install a global metric on an existing type.
  - The choice decides whether G1 is one definition or two (C2).
- **R2, total operations.** The collection defines joint measures, tails and f∘L by choice, with unspecified values
  where no measure exists. A Suggested.lean that copies them would state values of junk. State `∃!` (C5).
- **R3, the limits of G1.**
  - Without positivity, uniqueness holds only up to rank distance 0.
  - 3.6(a) needs positivity to be well defined. Its route uses 2.2(d), L(t) = L(t′) when t Δ t′ is null.
  - 4.7(a) gives the related values only up to rank 0.
  - R/ker r need not carry a pseudo-rank function, because idempotents need not lift (they do for regular rings, by
    AC19 p. 4 and Goodearl).
  - So G1 is restricted to the statements listed. The existence headlines stay for positive rings, as filed.
- **R4, recent Mathlib.** The vector-measure route of 3.4(d) and 2.3(g) rests on `VectorMeasure.variation` and
  `exists_extension_of_isSetRing_of_le_measure_of_dense`, present at the pin. The collection's own route (density in
  `MeasuredSets` and `Dense.uniformContinuous_extend`) is a fallback.
- **R5, unrefereed sources.**
  - The collection and M3 are machine-written. I re-derived every route of §§1–7 from Mathlib and checked the Checks
    (report, "Routes and Checks"). They hold, including 4.7 Check (3), where the nested half-open intervals have mass 1
    and so meet in exactly one point.
  - Nothing rests on M3 beyond the comparison.
- **R6, placement and ids.** This part has no board-only supplier and can be placed early. Part II and
  ApproximateCommutationInRankedRings cite filed clause letters, so C1 must hold through every revision.
