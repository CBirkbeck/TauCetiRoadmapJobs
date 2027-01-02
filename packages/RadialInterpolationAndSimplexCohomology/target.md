Verdict: design
Name: RadialInterpolationAndSimplexCohomology
Base: none
Owner: none

## Scope

This is Part I of a three-part roadmap. The filing names the other parts as
RadialInterpolationAndSimplexCohomologyPartII (fine gradings of filtered radial systems, transfer
of face cohomology to tile tuples and pro-quotients) and RadialInterpolationAndSimplexCohomologyPartIII
(strip and window interpolation, two-interval tail injectivity under rescaling). Neither part is on
the board, on main or in an open pull request yet. The filed text,
`packages/RadialInterpolationAndSimplexCohomology/filed.md`, is the specification.

Part I is general algebra over an abelian group V, with no arithmetic. A graded radial system has
two kinds of data on V:
- projections P(s), indexed by the regions of ℝ^ι (finite Boolean combinations of half-spaces of
  linear forms);
- rewrites W_e(I), indexed by the edges e = (i, j) of the set of axes ι and by half-open intervals I.

Seven laws (R1)–(R7) tie them together. The headline is two-interval interpolation (7): take a
finite set of at least seven axes and a system that is priced (it carries lengths on bounded
quantifier-free pp-definable subgroups, also on its finite powers) and that admits amplification.
Then for every edge, a class modulo the slot kernel of thickness |I| + |J| has exactly one
representative supported on the union of two disjoint leaf intervals I and J.

**Why `design`.** The objects are new to the collection:
- regions, intervals and edges as the index data of a system;
- graded radial systems and their slot congruences;
- lengths on bounded qf-pp subgroups, slices and their rates;
- squares and separated representatives;
- configurations of twin squares, matches and exchange operators;
- transfer of region tests, periodic pairs and configurations with phases;
- unnormalised character projections and first phases;
- bounded pp implications and the transfer criterion.

I searched by object on main, in the open roadmap pull requests, on the board and in the pinned
Mathlib and Tau Ceti; none of them states any of these (see the report). "Radial system" elsewhere
means the radial PDE systems of hypergeometric functions of matrix argument (open PRs #5654 and
#5742), which is another object.

**Not a Part II.** No existing roadmap is continued. This entry opens its own family.

**Not a merge.** I compared the target by object with every open target and design on the board.
No open target or design plans radial systems, rewrites, slot congruences, exchanges or
two-interval interpolation. The nearest items share an idea or a supplier, never an object:
- **PlacedFormatsAndFrequencyMeasuresPartII** (target #50379, design job #50463) is the *supplier*
  of finitely additive idempotent-valued measures (its 4.8, filed §8). (R1) makes P such a measure.
- **ProjectionValuedMeasuresOnRankedRings** (design #47861, blocked) treats idempotent-valued
  measures in rings with a rank function. Its 3.4 covers Boolean homomorphisms on a set algebra.
  The filing cites PlacedFormatsAndFrequencyMeasuresPartII for the same notion, and that roadmap's
  triage already recorded PVM 3.4 as a neighbour.
- **PositivePrimitiveCategoriesOfDiagrams** (design #47877, blocked) takes positive primitive
  formulas as data on quiver diagrams in additive categories with a length. Here pp implications are
  inclusions of subgroups of V^κ cut out by operators of one system, with no syntax.
- **AbelianCategoriesWithLength** (designs #46901 ff., blocked) has lengths on additive categories
  with cuts. The lengths here are real functions on the bounded qf-pp subgroups of one abelian group,
  with a three-term law.
- **BandsAndRealizationOfWideSystems** (design #50404) has exact interval diagrams over ℝᵒᵈ × ℝᵒᵈ in
  a preadditive category. These are other objects, though they come from the same manuscript family.
- **SwitchesAndEquationsPreservingIntersectionLengths** (design #50445) proves that an additive,
  translation-invariant function on boxes is a multiple of volume. It shares only the Cauchy-type
  lemma that §5(c) cites below.
- **SpectralGatesAndWittVectorTests** (target #50385) has spectral rings, cutoffs and cut pairs over
  seven axes of lines (collection folder BSD/H/Gates). These are other objects, and that target
  cites PlacedFormatsAndFrequencyMeasuresPartII for its bands.
- **ContinuousRankLatticesAndFiltrations** §§9.1–10.1 (main) has submodule systems, whose members
  are the pp-definable subgroups of W^ι, with measured relative size. **DimensionModulesAndDefinableSubspaces**
  (PR #7645) has rank functions on modules and pp formulas. Neither has bounded supports, rewrites or
  the three-term length of filed §4(b). They are neighbours, not owners.

**Boundaries.** This part does not plan:
- the calculus of finitely additive idempotent-valued measures: commuting idempotents, complements,
  sums on disjoint members and supports in a module. This is PlacedFormatsAndFrequencyMeasuresPartII
  4.8(a), (b), cited by (R1) and §2(b);
- filtered radial systems, fine gradings, face cohomology, tile tuples or pro-quotients (Part II);
- strip and window interpolation, lengths on bounded elements, rescaling of fine gradings or tail
  injectivity (Part III);
- the discrete Fourier transform over ℂ. Mathlib's `ZMod.dft` is complex, and §9 needs a principal
  root of unity in an arbitrary commutative ring; see the Final targets.

**Layers.** These are the filed layers, each named by its mathematics. The dependencies force their
order:
1. radial systems (§§1–3);
2. lengths and separated representatives (§§4–6);
3. exchanges (§§7–9);
4. the first phase and interpolation (§§10–13);
5. bounded pp implications (§14). This layer needs §§1–3 and 8 only. It is a separate final target
   that gives a sufficient condition for the amplification hypothesis of (7).

Filed §15 is a comparison with the manuscript and contains no statement. It becomes a closing
section without an id.

**Ids.** Later parts of the family will cite this part by its filed numbers. Keep them as minor ids:
filed §n(x) becomes k.n(x), where k is the filed layer:
- Layer 1: 1.1–1.3;
- Layer 2: 2.4–2.6;
- Layer 3: 3.7–3.9;
- Layer 4: 4.10–4.13;
- Layer 5: 5.14.

Keep every clause letter and the headline labels (1)–(8). New clauses take the next free letter.
Headings are `### k.n`.

## Final targets

Notation as filed:
- ι is a set of axes; ℝ^ι has coordinate forms x_i.
- V is an abelian group. End V is its ring of additive endomorphisms, with composition as product.
- Intervals are nonempty half-open intervals [a, b), of width |I|.
- An edge e = (i, j) is an ordered pair of distinct axes. ē = (j, i), and p_e = x_i + x_j.
- V(s) = {x : P(s)x = x}.
- x ≡ y [e, r] means W_e(I)x = W_e(I)y for every interval I with |I| ≤ r.

A *graded radial system* R on V over ι is given by P : Reg(ι) → End V and rewrites W_e(I) ∈ End V,
subject to (R1)–(R7) of filed §2(a):
- (R1) P(ℝ^ι) = 1, P(sᶜ) = 1 − P(s) and P(s ∩ t) = P(s)P(t).
- (R2) Every x is supported in a bounded region.
- (R3) W_e(I) is idempotent with image V[x_i ∈ I], in the form P[x_i ∈ I]W_e(I) = W_e(I) and
  W_e(I)P[x_i ∈ I] = P[x_i ∈ I].
- (R4) Shrinking.
- (R5) The leaf rule.
- (R6) The triangle rule.
- (R7) W_e(I) commutes with P[f ≥ a] for every form f vanishing on δ_i − δ_j.

Collection locators are files of OAI26lib under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P3/Radial.
They are cited by file and declaration name. The design converts the filed file:line pairs, which I
checked (extraction offset +4), into declaration names.

1. **(1) Rate of a slice** (filed §5(c); 2.5). Let (𝒜, λ) be a length on R (§4(b)), e = (i, j) an
   edge and B a slice for e (§5(b)), over any ι. Then there is ρ_B ≥ 0 with:
   - λ(B(I)) = ρ_B·|I| for every interval I;
   - λ(B(I, J)) = ρ_B·(|I| + |J|) whenever hi(I) ≤ lo(J);
   - ρ_B > 0 if B ≠ {0}.

   (Price.lean: len_lane, len_double, rate_pos.)
2. **(2) Separated representatives** (filed §6(b); 2.6). Let ι be finite and R carry a length. Let
   e = (i, j) be an edge, and K, I, J intervals with hi(I) ≤ lo(J) and |I| + |J| = |K| for which
   Two(e; K; I, J) fails. Then for every edge d apart from e there are δ > 0 and s > 0 such that
   Sq(d; δ, s, h) holds for every h > 0. (Bed/Squares.lean: separated.)
3. **(3) Laws of exchanges on matches** (filed §7(c)(i)–(vii); 3.7). Let t be a configuration of
   twin squares, x a match and d an active edge. Then:
   - U_d x ≡ x [d, r];
   - shift of supports by ±s with error h, and U_d x = W_d(I⟨s⟩)x on pieces of width h;
   - U_d̄ U_d x = x;
   - commutation with P[f ∈ J] for f ∈ δ_e⁰ ∩ δ_d⁰;
   - the composition law U_f U_d = U_g along a triangle;
   - endpoint moves;
   - the iterates U_d^n.

   Clauses (i) and (ii) hold for every ι; the rest are for ι finite. (Exchange.lean.)
4. **(4) Periodicity under amplification** (filed §8(c); 3.8). Let ι be finite, t a configuration
   on e and p ≥ 1 an integer with 16·p·h ≤ r, and let R transfer tests from some T along e at p.
   Then U_d^p x ≡ x [d, p·r] for every match x and every active d.

   With §8(d): if R admits amplification and Sq(e; δ, s, h) holds for all h > 0, a periodic pair
   (t, p) with p ≥ 1 exists. (Exchange.lean: signal.)
5. **(5) A first phase exists** (filed §10(b); 4.10). Take ι finite with at least seven elements
   and any configuration with phases. (Fourier.lean.)
6. **(6) No configuration with phases** (filed §12(c); 4.12). If ι is finite with at least seven
   elements, no graded radial system over ι has a configuration with phases.
   (Interpolation.lean: Tone.absurd.)
7. **(7) Two-interval interpolation** (filed §13(c); 4.13; the headline). Let ι be finite with at
   least seven elements. Let R be a graded radial system on V over ι that is priced (§4(d)) and
   admits amplification (§8(b)). Then for every edge e = (i, j) and all intervals I, J, K with
   hi(I) ≤ lo(J) and |I| + |J| = |K|, every x ∈ V has exactly one y ∈ V([x_i ∈ I] ∪ [x_i ∈ J]) with
   W_e(K)y = W_e(K)x. (Interpolation.lean: interpolates.)

   The auxiliary systems T of "admits amplification" live on groups in one universe, a parameter
   of the property, as in the Lean.
8. **(8) Bounded pp implications and the transfer of tests** (filed §14(d)(i)–(iii); 5.14). Three
   statements:
   - (i) A region test is a pp implication in R².
   - (ii) If R and T satisfy the same bounded pp implications along e at c > 0, f is apart from e
     and s is bounded, then Test_R(σ*s; e, I; σ*u; f, J; σ*v) ⟺ Test_T(s; e, cI; u; f, J; v).
   - (iii) For ι finite, the same bounded pp implications along e at c imply that R transfers tests
     from T along e at c.

   (Bed/Query.lean: SameTheory.amplifies.)

**General targets beside the filed ones.** These are additions of this triage; the filed
statements stay as they are.

- **G1 (vanishing over infinitely many axes; a proposition in 1.2).** If ι is
  infinite, every graded radial system over ι is on the zero group.
  - Proof: a region is a finite Boolean combination of half-spaces of finitely many forms
    f_1, …, f_m. So it is a union of fibres of (f_1, …, f_m) : ℝ^ι → ℝ^m and is stable under
    translation by their common kernel.
  - That kernel has finite codimension in the infinite-dimensional space ℝ^ι, so it contains some
    v ≠ 0, with v_i ≠ 0 for some i. A nonempty region therefore contains a line z + ℝv, on which
    x_i is unbounded.
  - So the only bounded region is ∅. Then (R2) and P(∅) = 0 give V = 0.

  This is why the collection's Lean remarks that ι is finite "in applications". It also means that
  none of the filing's "any ι" statements says more than its finite case.
- **G2 ((6) and (7) for every set of at least seven axes).** Drop "finite" from (6) and (7): let ι
  have at least seven elements, finite or not. For infinite ι, (6) holds because V = 0 has no
  nonzero match, and (7) holds because V = 0 makes y = 0 the unique representative. So G2 follows
  from (6), (7) and G1.
- **G3 (interpolation from bounded pp implications).** This is the form closest to the manuscript's
  Theorem 20.3. Let ι be finite with at least seven elements and R priced. Suppose that for every
  edge e and every b ∈ ℝ there are:
  - an integer p > b, p ≥ 1, acting injectively on V;
  - a graded radial system T over ι such that R and T satisfy the same bounded pp implications
    along e at p (§14(c)).

  Then R interpolates on two intervals. This is (8)(iii) followed by (7). Both halves are proved in
  the collection, but the composite is not stated there.

**Filed general statements** ("written here, for want of an owner"). I checked each against the
libraries:
- **§2(c), projections with the same image.** The roadmap uses only the case of End V. There,
  Mathlib `LinearMap.IsIdempotentElem.comp_eq_right_iff` (for an idempotent q, q ∘ p = p ⟺
  range p ≤ range q) and `LinearMap.IsIdempotentElem.range_eq_ker_one_sub` give it over ℤ. The
  design should cite them.
  - The abelian-category sentence is used by no later section. Keep it only as a general statement
    that names the Mathlib module case, or drop it.
- **§9(b), discrete Fourier inversion for a principal N-th root of unity in a commutative ring A,
  with coefficients in an A-module.** Not in Mathlib: `ZMod.dft` and its inverse are over ℂ-modules
  with the standard character. `IsPrimitiveRoot.geom_sum_eq_zero` needs a domain. Tau Ceti's
  `Analysis/Fourier/ZMod` files are complex. No roadmap names principal roots of unity. It stays a
  general statement here.
- **§9(c)(ii), orthogonality of cyclic character projectors on a general A-module.** Same searches,
  same outcome.
- **§9(c)(iii), saturation of kernels under multiplication by N.** This is a two-line fact; keep it
  inline.

## Suppliers

No section writes an addition to any supplier.

**Roadmaps.**
- **PlacedFormatsAndFrequencyMeasuresPartII 4.8(a), (b)** (filed §8(a), (b)). Target #50379; its
  triage is merged on the board and its design job #50463 is claimed. It is not yet a roadmap PR,
  and it is not in the merge order. Cite from it:
  - the definition at its head (finitely additive idempotent-valued measure on a Boolean algebra);
  - (a): commuting idempotents, e(⊥) = 0, complements, splitting, sums on disjoint members, and the
    Boolean-homomorphism form;
  - (b): supports in a module, with the complement test and monotonicity.

  Cite them in 1.2 (filed §2), for (R1)'s equivalent form and for §2(b). PlacedFormatsAndFrequencyMeasuresPartII in
  turn needs PlacedFormatsAndFrequencyMeasures (Part I, design #50443). This roadmap must come
  after both in the merge order.

**Tau Ceti (pinned).** Each declaration was read where it stands.
- `MonoidHom.ker_pi` with its additive form `AddMonoidHom.ker_pi`
  (TauCeti/Algebra/Group/Subgroup/Ker.lean). The kernel of a homomorphism into a product is the
  intersection of the component kernels. Cited for §3.
- `CategoryTheory.ShortComplex.additive_X₂_eq_homology_add_image_add_image`
  (TauCeti/Algebra/Homology/ShortComplex/Abelian.lean). Cited for the Relation of §4 only.
- **C1, new citation:** `MonotoneOn.apply_eq_mul_of_map_natCast_mul`
  (TauCeti/Basic/NNReal/MonotoneAdditive.lean). If H is monotone on (0, ∞) and H(n·y) = n·H(y) for
  every natural n ≥ 1, then H(y) = y·H(1). In §5(c), ℓ is nondecreasing on (0, ∞) and additive, so
  ℓ(n·u) = n·ℓ(u) and this lemma gives ℓ(u) = u·ℓ(1). It replaces both:
  - the filed continuity route through `AddMonoidHom.continuous_of_isBounded_nhds_zero` and
    `map_real_smul`;
  - the restatement of the Lean's ceiling argument, which is this lemma's proof.

  Also compare `Monotone.apply_eq_mul_of_map_add` (same file), the version on ℝ≥0.

**Mathlib (pinned).** I checked that every name the filing lists exists at the pin, with its
namespace; `OrderIso.image_Ico` and `Filter.isBoundedUnder_ge_sum` are generated by `to_dual`.
- §1: `MeasureTheory.generateSetAlgebra`, `BooleanSubalgebra.closure`, `.closure_le`, `.comap`;
  `Module.Basis.dualBasis`, `Module.Basis.sum_repr`; `Submodule.dualAnnihilator`,
  `Submodule.dualQuotEquivDualAnnihilator`; `LinearMap.pi`, `LinearEquiv.piCongrRight`,
  `LinearEquiv.smulOfUnit`; `Set.Ico`, `Set.nonempty_Ico`, `OrderIso.image_Ico`;
  `Bornology.isVonNBounded_pi_iff`, `Bornology.IsVonNBounded.image`, `NormedSpace.isVonNBounded_iff'`,
  `LinearMap.continuous_of_finiteDimensional`; `Finset.card_union_le`, `Finset.card_sdiff_of_subset`,
  `Finset.exists_subset_card_eq`; `Filter.IsBoundedUnder`, `Filter.isBoundedUnder_le_sum`,
  `Filter.isBoundedUnder_ge_sum`.
- §§2–4: `LinearMap.ker_le_ker_comp`, `Matrix.Module.matrixModule` (a scoped instance),
  `LinearMap.mapMatrixModule`, `AddCon.ker`, `QuotientGroup.eq`, `LinearMap.isCompl_of_proj`,
  `LinearMap.quotKerEquivRange`, `MonoidHom.ker`, `Subgroup.comap`, `LinearMap.ker_comp`.
- **C2, new citation:** `LinearMap.IsIdempotentElem.comp_eq_right_iff` and
  `LinearMap.IsIdempotentElem.range_eq_ker_one_sub` (Mathlib/LinearAlgebra/Projection.lean), for
  §2(b), (c) and §3(b).
- §6: `ClusterPt.limsSup`.
- §9: `Module.End.eigenspace`, `Submodule.mapQ`, `Submodule.comap`, `Representation.norm`,
  `Representation.self_comp_norm`.
- §11: `LinearMap.disjoint_ker_iff_injOn`.
- §13(a): `CyclotomicRing`, `IsCyclotomicExtension.finite`, `IsCyclotomicExtension.zeta_spec`,
  `Module.free_of_finite_type_torsion_free'`, `AddChar.zmodChar_primitive_of_primitive_root`,
  `AddChar.sum_mulShift`, `Algebra.leftMulMatrix`.
- §14: `Subring.closure`, `Subring.closure_le`, `Subring.closure_induction`, `MonoidHom.ker_prod`,
  `LinearMap.ker_prod`, `MonoidHom.fst_comp_prod`.
- The §5 continuity names (`AddMonoidHom.continuous_of_isBounded_nhds_zero`, `map_real_smul`) exist,
  but C1 makes them unnecessary.

**Seven axes.** §1(d) (spare axes) is elementary counting with the Finset names above and needs no
supplier.

## Consumers

These are named by the filing. None is on main, in an open pull request or on the board yet; each
name was searched.
- RadialInterpolationAndSimplexCohomologyPartII and RadialInterpolationAndSimplexCohomologyPartIII.
  The manuscript's Lemma 20.6 supplies the rescaling hypothesis of Theorem 20.3 for the fine
  grading, so Part III is likely to take (7) or G3 from here.
- LiftedTilesAndRadialKernels, LiftedTilesAndRadialKernelsPartIII and LiftedTilesAndRadialKernelsPartV.
- DepthCutoffsAndFaceCohomology and DepthCutoffsAndFaceCohomologyPartII. The board target
  PositiveHermiteInterpolation also names a DepthCutoffsAndFaceCohomologyPartIII.
- LocalComparisonAndStableLengths. The board design DeckDescentForLocalCohomology also names it as a
  consumer, for the manuscript's Section 22.
- The family's end goal, LeadingTermsOfLFunctionsOfAbelianVarieties.

Beyond the family, G1 and the general statements of §9(b), (c)(ii) serve any use of finite Fourier
analysis over rings that are not domains, for example ℤ[ω] with ω a principal root of unity.

## Sources

Both sources are recorded in `packages/RadialInterpolationAndSimplexCohomology/sources.toml` and
certified as author-page (the authors' own repository openai/math, Apache-2.0). No text is missing,
so no references request is filed.

- **OAI26SAC2.** OpenAI, *Synthetic arithmetic cohomology II. Comparison to Galois cohomology*,
  December 25, 2026 edition (S2 of the filing), read at commit a2bbc6f. It is the same file as at
  5fb5af0, where DeckDescentForLocalCohomology read it. Cited for the comparison only (filed §15):
  - Section 20 begins on p. 135.
  - Definition 20.1 (Radial system), p. 135.
  - Lemma 20.2 (Separated representatives), p. 136.
  - Theorem 20.3 (Two-interval interpolation), p. 137.

  Printed page numbers equal the page positions, since the running heads read 136 and 137. No
  statement of the roadmap rests on the manuscript.
- **OAI26lib.** The collection's Lean library, folder
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P3/Radial at commit a2bbc6f; the file hashes are
  identical at 0364b3e.
  - Read: Zone, Bounds, Bed, Bed/Squares, Bed/Query, Price, Exchange, Fourier and Interpolation.
  - None of them contains sorry, admit, axiom or native_decide.
  - Spot checks: filed Source lines = file lines, and extraction line = file line + 4. I checked
    the structure Bed, Price, Priced, Side, CanAmplify, Signal, signal, separated, Query, Echo,
    SameTheory, SameTheory.amplifies, roots, Tone.absurd and interpolates.
  - The filing's definitions agree with these declarations, including the encoding of "f injective
    on S" as a trivial kernel on S and the universe parameter of CanAmplify.
- Mathlib and Tau Ceti are cited by declaration (Suppliers).

## Risks

- **Board-only supplier.** PlacedFormatsAndFrequencyMeasuresPartII has a claimed design but no
  roadmap PR yet.
  - Its ids follow its triage (4.8 = filed §8), but the design job may still move them.
  - Before writing the Needs line of 1.2 (filed §2), check its design or PR for the heading and the
    clause letters (a), (b).
  - Sign the citation with §§, and expect the section check to report it UNRESOLVED until that PR
    exists. That is sequencing, not a defect.
- **Merge order.** The roadmap must follow PlacedFormatsAndFrequencyMeasures and
  PlacedFormatsAndFrequencyMeasuresPartII. Neither is in the merge order yet.
- **Long combinatorial routes.** §§6, 7, 10–12 carry long interval bookkeeping: widths h, 3h, 5h,
  the margins v = w/10, 20(r + s) < p·r and 16·p·h ≤ r. The collection proves every step without
  sorry, so feasibility is not in doubt. The README must still carry these constants exactly; a
  slipped margin makes a route false.
- **Statement size of Suggested.lean.** The headlines need several definitions, which are simple
  but numerous:
  - regions (the Boolean subalgebra generated by half-spaces) and bounded regions;
  - intervals;
  - edges;
  - the structure of a graded radial system with (R1)–(R7);
  - lengths (§4(b)) and pricing (§4(d));
  - region tests, transfer and admitting amplification (§8(a), (b));
  - bounded pp implications (§14).

  They are data-free structures and predicates, so none of them is sorry'd data. Keep the
  acceptance test to (7), G2, G3, (8)(iii), (6), (2) and (1), and leave the exchange machinery to
  the README.
- **Universe of amplification.** "Admits amplification" quantifies over auxiliary systems on groups
  of a chosen universe. The Lean makes it a parameter. The statement must fix it explicitly; an
  implicit universe would make the Suggested.lean headline ambiguous.
- **Machine-written sources.** Both sources are unrefereed. The manuscript's hypotheses differ from
  the Lean's (filed §15): transfer of all pp inclusions versus region tests, and normalised versus
  unnormalised projectors. Every statement must follow the Lean's form. The manuscript is compared,
  never relied on.
- **Vacuous generality.** G1 shows that "for any ι" adds nothing beyond finite ι. The design may
  work over finite ι throughout and state G1 once. It must not, however, claim the infinite case as
  new mathematics beyond G1 and G2.
