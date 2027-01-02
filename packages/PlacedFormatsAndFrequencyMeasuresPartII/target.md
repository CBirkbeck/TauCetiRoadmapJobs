Verdict: part-ii
Name: PlacedFormatsAndFrequencyMeasuresPartII
Base: PlacedFormatsAndFrequencyMeasures
Owner: none

## Scope

This is Part II of the three-part family PlacedFormatsAndFrequencyMeasures:
- Part I is board target #50370. Its design was submitted on board PR #50443, head efffc2f.
- Part III is board target #50383, still without a file.

Part II continues Part I in the same direction. Its reels (filed §§16–17) are families of Part I's
label factors. §15 uses Part I's t-intermediate points. §17 interpolates Part I's scored layouts and
factors. §16 indexes along Part I's temperature ultrafilter. So the verdict is `part-ii` on
PlacedFormatsAndFrequencyMeasures.

**Not a duplicate.** Several objects of §§1–4 and 6 are owned elsewhere and must be cited; they are
listed below. The core of the target is owned nowhere else:
- integral boxes (§5);
- partitions of cells modulo null sets (§7);
- finitely additive idempotent-valued measures on a Boolean algebra (§8);
- cell projection systems (§9);
- the logarithmic norm filtration, band algebras, transport relations, words, contractive
  homomorphisms and Galois-closed tests (§§10–14);
- the ℓ² calculus of intermediate points (§15);
- reels (§§16–17).

I searched the roadmaps on main, the open pull requests, the board and both pinned libraries (see the
report).

**Not a merge.** I compared the target by object with every open target and design on the board (see
the report). Only one shares an object: ProjectionValuedMeasuresOnRankedRings (board design #47861,
blocked, not in the merge order).
- Its §4(a)–(b) treats Boolean homomorphisms from a *set algebra* to a ring, with their calculus. That
  is the set-algebra case of filed §8's definition and §8(a).
- That roadmap's subject is ranked rings and σ-additive measures, which is another theory.
- This is a coordination note (Risks), not a merge.

The other members of the family are consumers: Part III (#50383) and SpectralGatesAndWittVectorTests
(#50385).

### Ids

Keep the filed numbering: section k.n carries filed §n and keeps every clause letter.
- Layer 1, placement: 1.1, 1.2.
- Layer 2, measures, open intervals of the positive half-line, boxes: 2.3, 2.4, 2.5.
- Layer 3, cells: 3.6, 3.7.
- Layer 4, projections: 4.8, 4.9.
- Layer 5, band algebras and tests: 5.10–5.14.
- Layer 6, reels: 6.15–6.17.
- A closing comparison with the manuscripts for §18.

The consumers cite Part II by filed §n with letters, so these ids must not move:
- Part III cites §§2(b), 2(c), 3(a), 3(b), 3(c) and 18.
- SpectralGatesAndWittVectorTests cites §1 (lines, reversal, negative and positive parts), §2 (pairs)
  and §4 (it calls the intervals "bands").

The Conventions must say that "§n(x)" is clause (x) of the section with minor id n. Headings are
`### k.n`. New clauses take the next free letter.

Part I is cited by its filed §n, which is the minor id in its submitted design:
- 1.2(f), 1.3(b), 1.3(e);
- 2.5, 2.6(a) (t-intermediate points, for every real t);
- 3.7–3.11;
- 4.12(b) (the temperature ultrafilter).

I checked all of these at head efffc2f.

### Boundaries: what other roadmaps already own (cite, never re-plan)

The filing names none of the owners in this list except ContinuumRandomTrees,
LowRankRandomizedAndTensorApproximation and StandardDistributions.

**§1(a)–(b), tripods and oriented lines.** ArithmeticTensorProductFormulaPartX §3.1 owns these (PR
#8408, merge order 614). It defines:
- the star on a set ρ and the tripod T as the star on {0, 1, 2};
- ray_δ, and the scaling t·x, which is the origin when tr ≤ 0 (this is the filed δ_t);
- line_(δ,δ′) with its reversal and homogeneity;
- that lines are isometric embeddings and that any two points lie on one line.

CATZeroSpaces §6.4 (added by the same PR) owns the wedge of copies of [0, ∞) indexed by any set: a
complete real tree, CAT(0), with lines through the vertex. 1.1(a)–(b) keep their ids as recalls of
these two sections. SpectralGatesAndWittVectorTests cites them.

**§1(c)–(e), placement spaces.** This roadmap owns X(B, d), E(B, d), pages, placement maps, base maps
and dilations, for any base B and index type d. Comparisons to state:
- For B = ℝ^m and finite d, X(B, d) is the ℓ² product of ℝ^m with the groves on d. Pages with
  distinct legs are the charts of ArithmeticTensorProductFormulaPartX §3.2 with e = id.
- §1(d)(1) for finite d is §3.2(ii) there.
- Finite-support ℓ² products are CATZeroSpaces §6.5.

§1(d)(2), the ℓᵖ product of distance-preserving maps:
- Mathlib has the two-factor case for every p ≥ 1, `Isometry.withLpProdMap`, and the sup case,
  `Isometry.piMap`.
- The finite-family `PiLp` form is in neither library. It stays a general fact stated in place, as
  filed.

**§3, frequency measures.**
- ν_t and Λ are ArithmeticTensorProductFormulaPartII §1.1 (PR #7877, merge order 575): ν_t = M_E(ρ_t)
  and Λ = M_E(ρ_∞).
  - The filed definitions give the same measures, because √(2V) with V exponential of mean 1 is
    Rayleigh, and because √(2π) times the image of Leb × γ under r⁻¹·g equals the image under
    (√(2π)/r)·g.
  - Λ is also PressureLawsAndTaggedPackets §1.2 (PR #7656, merge order 62).
- Dilations, tails and the density of Λ are ArithmeticTensorProductFormulaPartII §1.4, including
  (g): density Γ((n+1)/2)·π^(−(n−1)/2)·‖x‖^(−(n+1)). Half-space masses and hinge integrals are §1.5.
- Gaussian scale mixtures M_E(ρ) are StandardDistributions §11.6. The projections of √(2V)·b·G are
  Laplace laws by StandardDistributions §3.11(b). PR #7877 adds both sections.
- w(s), √(2π) times the Gaussian width, is ArithmeticTensorProductFormula §1.1 (PR #7719, merge order
  569). That section is itself √(2π) times LowRankRandomizedAndTensorApproximation §3.1, the section
  the filing cites.
- What §3 adds:
  - π_V as the law of r·g, identified with SL(0, id) (the addition A1 below);
  - the filed form ν_t = (2/t)·Σ_(n≥1) (image of π_V under x ↦ (t/n)·x) off 0, as a Deduction
    identifying it with ArithmeticTensorProductFormulaPartII §1.1;
  - the encoding convention of §3(e).
- §3(f) is not "without a cited owner". Tau Ceti states it:
  - `MeasureTheory.eq_measure_univ_smul_map_smul_const` (MeasureTheory/Group/Action): for a
    right-invariant probability on a monoid acting transitively, every s-finite invariant measure is
    its total mass times the law of an orbit map;
  - the Haar probability is `TauCeti.haarProb` (RepresentationTheory/CompactGroups §0.1).

  The polar decomposition used in the deduction of §3(c) is StandardDistributions §12.1
  (`TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm`). So no route needs §3(f)
  restated. Cite it, and keep only the invariance of the orbit image if the design writes the
  existence half.

**§4, open intervals of the positive half-line.** These are the bands of PressureLawsAndTaggedPackets
(its Conventions, "Bands": 0 < a < b, ℓ_b = log(b/a), μ_b = 1/a − 1/b, inside, c·b). The collection's
file is HBand.lean, with structure `Band`. PressureLawsAndTaggedPackets §1.2 computes mass(slab) = μ_b
and moment(slab) = ℓ_b. New here:
- sub-intervals (non-strict);
- the grown interval I[x];
- the reading of μ_b and ℓ_b as dx/x² and dx/x measures (`integral_inv`).

Keep the filed name. "Band" is reserved here for band algebras (Risks).

**§6, cells.** This roadmap owns its cells: sets {⟨x_k, ·⟩ < b_k} with every b_k ≠ 0. The design must
state the exact Comparison with the cells of PressureLawsAndTaggedPackets §1.1. That family is the
least family closed under cuts U ∩ {⟨x, ·⟩ < c} with x ≠ 0, and c ≠ 0 only required when 0 ∈ U.
- Every cell here is a cell there: cut in the order of a presentation; x = 0 gives E or ∅.
- The converse fails in dimension ≥ 2. {⟨e, ·⟩ > 1, ⟨f, ·⟩ < 0}, for orthonormal e and f, is a cut
  of {⟨−e, ·⟩ < −1} by (f, 0). Its closure has a facet on a hyperplane through 0, so it is no finite
  intersection of open half-spaces with nonzero intercepts.
- OAI26RHE Definition 3.63 (p. 186) has the family of this roadmap.

The slab slab_F(b) of PressureLawsAndTaggedPackets §1.1 is the cell I_e of §6(e).

**§16(a), countably incomplete ultrafilters.** MetricUltraproductsOfNormedRings owns countably
incomplete filters with a witness n tending to infinity: its Conventions, "Countably incomplete
filters", and its Layer 5 (PR #7675, merge order 523). LengthSpacesAndPointedLimitsDictionary §1.7
gives the ultrafilter form. What §16(a) adds:
- positive integer witnesses ("inverse temperatures");
- the standard instance, Part I's 𝔲 with the identity (Part I §12(b)).

**Comparisons only.** These objects of other roadmaps have the same role or name but are different
objects. State each as a Comparison with a Check, and route nothing through them.
- *Signal models*, *symbols* and *words*: PressureLawsAndTaggedPackets §1.3. These are complete
  ultrametric power-multiplicative ℂ_p-algebras with ‖1‖ ≤ 1 and laws identity/cut/intersection/
  unit/products/tandem, indexed by frames of a scene. Compare:
  - §9 (P1)–(P5) and §11, band algebras over any nontrivially normed field with ‖1‖ = 1, indexed by
    pages of X;
  - §13 words (first-order terms);
  - §14(a), where a contractive homomorphism into a band algebra over ℂ_p is exactly a symbol.
- The depth predicate Deep_k of PressureLawsAndTaggedPackets §1.4 uses the same scale
  ‖·‖ ≤ exp(−level) as §10.
- *Stages*: PressureLawsAndTaggedPacketsPartV and PartVI (merge order 618 and 621), algebras with
  projections onto cells of a scene, against §9.
- *Reels*: PressureLawsAndTaggedPacketsPartIV §2.2 (merge order 580) defines families of shots indexed
  by clocks with a port. This is a different object with the same name.
- *Hartley boxes*: PressureLawsAndTaggedPacketsPartIV §4.8(c) and PressureLawsAndTaggedPacketsPartXII
  §0.4(b). Both say they replace the manuscript's basis box; compare with §5.
- *At fraction t*: ArithmeticTensorProductFormulaPartII Layer 4 writes "at fraction t" for Part I's
  t-intermediate points with t ∈ [0, 1]. The CN inequality (CATZeroSpaces §1.1;
  ArithmeticTensorProductFormulaPartII §§4.5–4.6) is the opposite inequality to §15(b).
- *Boolean homomorphisms on set algebras*: ProjectionValuedMeasuresOnRankedRings §4(a)–(b) (board
  design), against §8. Name it, since it is board-only.

### Out of scope

- Frequency densities, prices of positive parts of affine functionals, convergence, determination off
  zero, taps and masks: Part III.
- Tensor prices, scenes, the star scene and modular prices: ArithmeticTensorProductFormula and
  PressureLawsAndTaggedPackets.

### Generality (final targets beside the filed ones)

The filed statements stay final targets as filed. The routes use no feature of ℝ⁴, of the number 7 or
of rings of integers, so the design also states these general forms.
- **G1.** §§6–7 (cells, cuts, dilation, slabs, partitions modulo null sets, the central cell and
  refinement) for every finite-dimensional real inner product space V, with Lebesgue measure. The
  filed E = E(ℝ⁴, 7) is the instance.
- **G2.** §9 (cell projection systems and 9(b)–(g)) and §§11–14 for pages of X(B, d), where B is a
  finite-dimensional real inner product space and d a finite type. The filed (ℝ⁴, 7) is the instance.
- **G3.** §5 for a free ℤ-module M with a basis (β_i): Box_n, uniqueness of representatives modulo
  nM, and the bound |f(x)_j| ≤ C·n for additive f : M → ℤ^κ when the basis and κ are finite. The ring
  of integers of a number field is the filed instance, with the count n^[K:ℚ].

## Final targets

Statuses follow the filing:
- *T1*: complete from what is stated.
- *definitions*.
- *General statement*: general mathematics stated in full generality.
- *Deduction*: not claimed as proved in the collection's Lean development.

OAI26lib locators are paths under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H at commit 0364b3e,
followed by declaration names. I checked the start and end of every filed Source range against that
commit: each one falls on the declarations it names.

1. **Placement (1.1(d)–(e), filed §1(d)–(e); definitions, T1).**
   - For all types B and d, any two points of X(B, d) = B × T^d lie in the apartment of one page.
   - For finite d and pseudometric B, with the ℓ² product distances:
     - every placement map E(B, d) → X(B, d) preserves distances and is injective;
     - P(0) = 0 when B is an additive group;
     - P(t·x) is the dilation of P(x) by t ≥ 0 when B is a real vector space.
   - For B a normed real vector space:
     - ι and ι_E are isometric embeddings, the second linear;
     - P∘ι_E = ι;
     - P(y + ι_E(x)) = τ_x(P(y));
     - P∘f_E = f_X∘P for linear isometries f.
   - General fact (1.1(d)(2)): for 1 ≤ p ≤ ∞, a coordinatewise product of distance-preserving maps of
     finitely many pseudometric spaces preserves the ℓᵖ product distance. Mathlib
     `Isometry.withLpProdMap` is the two-factor case.
   - Locator: Placement.lean (Pages, Pages.place, two, dist_place, isometry, place_zero, dilate_place,
     ofBase, isometry_map, Space.isometry_ofBase, Pages.place_ofBase, Pages.place_add_ofBase,
     Pages.place_map).
2. **Affine functionals and adjoints (1.2(b)–(c), filed §2(b)–(c); definitions, T1).**
   - Pairs A = (x, a) ∈ V × ℝ act as q ↦ ⟨x, q⟩ + a.
   - For a linear isometry f of finite-dimensional real inner product spaces: f†∘f = id, and
     A(f†q) = (f_*A)(q).
   - ι_E†(q) = q₀ and ℓ_e†(q) = ⟨e, q⟩.
   - Locator: Placement.lean (Pair, eval, mapX); FrequencyDefs.lean (adj, inner_adj, Pair.eval_adj,
     adj_plane, adj_rayIso).
3. **Frequency laws (2.3, filed §3; definitions, T1; Deductions as filed).**
   - Definitions cited: ν_t and Λ from ArithmeticTensorProductFormulaPartII §1.1, w from
     ArithmeticTensorProductFormula §1.1.
   - Deduction: in orthonormal coordinates π_V = SL(0, id), with characteristic function
     1/(1 + ‖u‖²) and unit-scale Laplace projections on unit directions. The filed series defining ν_t
     is ArithmeticTensorProductFormulaPartII's ν_t.
   - Deduction (unused): in positive dimension Λ = √(2π)·E‖G‖·τ^(−2)dτ σ(dθ) in polar coordinates,
     and ∫ (1 − cos⟨u, x⟩) dΛ(x) = π‖u‖. Route: StandardDistributions §12.1 (polar decomposition of
     the Gaussian) or ArithmeticTensorProductFormulaPartII §1.4(g).
   - General target beside it: the addition A1, SL(m, S).
   - Locator: FrequencyDefs.lean (mapOrZero, coordinateGaussian, ray, packet, nu, Lam,
     Lam_eq_restrict, gwidth, gwidth_eq).
4. **Integral boxes (2.5, filed §5; T1).**
   - Let K be a number field, (β_i) a ℤ-basis of 𝒪_K, and n > 0. Every class of 𝒪_K/n𝒪_K has exactly
     one representative in Box_n.
   - Box_n is in bijection with the residue tuples, so #Box_n = n^[K:ℚ], for every n ≥ 0.
   - Congruence modulo n𝒪_K within Box_n is equality, for every field K whose 𝒪_K has a ℤ-basis.
   - For additive f : 𝒪_K → ℤ^κ with κ finite, some C ∈ ℤ has |f(x)_j| ≤ C·n on Box_n.
   - General target beside it: G3.
   - Locator: Cube.lean (InCube, zero, mono, unique, exists_mod, equiv, finite, card, bound).
5. **Cells (3.6, filed §6; definitions, T1).**
   - Cells are closed under ∩ and form a meet-semilattice with ⊤ = E and ⊥ = ∅. They are open, convex
     and measurable, and they satisfy the induction principle.
   - A cell avoiding 0 lies in some cut(x, b) with b < 0.
   - t∗U is a cell for every real t, and U ↦ t∗U is an order automorphism for t ≠ 0.
   - Opposite cuts are disjoint and cover E up to a null set.
   - I_e avoids 0.
   - General target beside it: G1.
   - Comparison with PressureLawsAndTaggedPackets §1.1, with the Check of the Scope.
   - Locator: Cell.lean (IsCell, Cell, induction_on, convex, isOpen, away_cut, dilate, dilateIso,
     dilate_cut, disjoint_cut, ae_cut, slab, dilate_slab, band, Band.zero_notMem_cell).
6. **Partitions modulo null sets (3.7(b)–(d), filed §7; definitions, T1).**
   - A partition of a cell containing 0 has exactly one member containing 0.
   - Partitions are stable under intersection, common refinement and every dilation, 0 included.
   - General statement (the chamber decomposition): for finitely many affine conditions f_k vs c_k on a
     finite-dimensional real vector space, the sign regions are disjoint open convex sets. They cover
     the space off the union of the level sets, which are null unless (f_k, c_k) = (0, 0). Every
     Boolean combination of the half-spaces contains or misses each region.
   - Instance: every finite set of cells is refined by a finite set of cells partitioning E.
   - Locator: Cell.lean (Tiling, Tiles, exists_mem_zero, inter, dilate, pair, tiles, tiles_singleton,
     Cell.exists_tiles_mem, exists_tiles).
7. **Finitely additive idempotent-valued measures (4.8(a)–(c), filed §8; General statement, T1).**
   - Let 𝔅 be a Boolean algebra and R a ring with 1. A map e : 𝔅 → R with e(⊤) = 1 and
     e(a ⊓ b) = e(a)e(b) is finitely additive if and only if e(aᶜ) = 1 − e(a). It is then a Boolean
     algebra homomorphism into the idempotents of a commutative subring (Mathlib's Boolean algebra on
     idempotents, Algebra/Order/Ring/Idempotent), with the calculus and the module criteria of (b).
   - (c): let 𝒮 ⊆ 𝔅 contain ⊤, be closed under ⊓, and have every element a finite disjoint join of
     members of 𝒮. Then every map e₀ on 𝒮 that is multiplicative, sends ⊤ to 1 and is additive on
     finite disjoint joins inside 𝒮 extends uniquely.
   - The collection has no file. Compare Mathlib `MeasureTheory.AddContent.supClosure`, Tau Ceti
     `TauCeti.ProjValMeasure`, and ProjectionValuedMeasuresOnRankedRings §4(a)–(b).
8. **Cell projection systems (4.9(b)–(g), filed §9; definitions, T1).**
   - For a cell projection system on a commutative ring A and a page P, U ↦ π^P_U is the restriction
     to cells of a unique finitely additive idempotent-valued measure on the Boolean algebra of finite
     unions of cells modulo null sets. It takes values in the additive endomorphisms of A.
   - π^P_U(1) = [0 ∈ U].
   - Change of page: projections onto cuts and slabs along base directions do not depend on the page.
   - The product and dilate rules (e)–(f).
   - Induced systems along jointly injective ring homomorphisms with weights (g).
   - General target beside it: G2.
   - Locator: Prism.lean (Prism, proj_idem, proj_bot, proj_disjoint, proj_eq_iff, proj_one,
     proj_cut_eq, proj_cut_base, proj_band, proj_prod_eq, mul_support, proj_dilate_prod,
     proj_dilate_pow, induce, induce_proj).
9. **The logarithmic norm filtration (5.10, filed §10; T1).**
   - In a seminormed ring, 𝔽_a·𝔽_b ⊆ 𝔽_(a+b).
   - If ‖xⁿ‖ = ‖x‖ⁿ for some n > 0, then xⁿ ∈ 𝔽_(nb) gives x ∈ 𝔽_b.
   - In the ultrametric case the levels are additive subgroups.
   - In a normed group, x = y if and only if x − y lies in every level.
   - Locator: Deep.lean (Deep, norm_le, of_forall_lt, add, mul, pow, of_pow, prod, smul, eq,
     algebraMap_iff).
10. **Band algebras and contractive homomorphisms (5.11(b)–(c), 5.14(a), filed §§11, 14(a); T1).**
    - In a band algebra over a nontrivially normed field K, every projection is continuous and
      preserves each level, and idempotents lie in 𝔽_0.
    - For finite L, every K-algebra homomorphism K^L → A satisfies ‖e(f)‖ ≤ max_i ‖f(i)‖
      (`contraction_of_isPowMul`).
    - Locator: BandAlg.lean (BandAlg, deep_proj, continuous_proj, deep_idem, deep_listen);
      Listener.lean (Listener, ofFinite, comp).
11. **Transport relations (5.12, filed §12; definitions, T1).**
    - Without closedness and loss, the axioms make (R_h) an increasing multiplicative ℝ-filtration by
      K-submodules of A × B (`SetLike.GradedMonoid`).
    - It is closed under powers (R_(nh)) and finite products (R_(Σ a_i)).
    - Locator: BandAlg.lean (Shuttle, neg, sub, pow, sum, prod).
12. **Words and test words (5.13(b)–(c), filed §13; definitions, T1).**
    - Lower bounds through terms: for a structure M with φ superadditive on products, min-additive on
      sums and non-decreasing along projections, φ(w[f]) ≥ λ_p(w). This is a substructure argument,
      `FirstOrder.Language.Term.realize_mem`.
    - For finite L, s : L → D and a test word w over D there is one b such that, for every band
      algebra A over K and every K-algebra homomorphism e : K^L → A, the value of w at f ↦ e(f∘s)
      lies in 𝔽_b.
    - Locator: BandAlg.lean (Word, TestWord, eval, bind, eval_bind, lower, lower_eval,
      exists_lower_testWord).
13. **Galois-closed tests and local levels (5.14(b)–(d), filed §14; definitions, T1).**
    - The Galois-closed tests are exactly the conjunctions of atomic tests "l⟨w⟩ ∈ 𝔽_b"
      (`extentClosure` of `gc_upperPolar_lowerPolar`). They are closed under pullback along s^*.
    - Refinement preserves Galois-closed tests and local levels.
    - The calculus of local levels n_q(x) ≤ exp(−b) on a page.
    - Locator: Listener.lean (MicTest, ClosedTest, ClosedTest.and, ClosedTest.eq, ClosedTest.comp,
      Refines, Refines.test, Refines.proj, DeepAt, DeepAt.proj, deepAt_proj_iff, DeepAt.add,
      DeepAt.near, Listener.Refines.deepAt).
14. **Intermediate points under ℓ² distance (6.15(b)–(d), filed §15; T1).**
    - In every pseudometric space, for 0 ≤ t ≤ 1, D_t is at least the sum of two squares, hence
      D_t ≥ 0, with equality exactly at t-intermediate points (Part I §6(a)).
    - In a real inner product space, D_t = ‖(1 − t)x + ty − z‖².
    - In the ℓ² product of metric spaces, intermediate points are coordinatewise. The general ℓᵖ
      form, 1 < p < ∞, is a Deduction, as filed.
    - In X, translations by (1 − t)a + tb carry intermediate points to intermediate points.
    - Locator: Reel.lean (defect, defect_ge, defect_nonneg, defect_eq, eq, dist_sq, of_defect, prod,
      shift).
15. **Reels and attachment (6.16(b)–(d), filed §16; definitions, T1).**
    - Reels over a countably incomplete ultrafilter with a witness form the index-wise product monoid.
    - Pullback, push-forward, shift and reindexing are monoid homomorphisms, with the laws of (c).
    - Attachment att(c, s) = sh_c∘s^* satisfies the composition and record laws of (d).
    - Locator: Reel.lean (Zoom, uZoom, Reel, locs, cash, record, pull, map, reindex, shift, attach,
      and their lemmas cash_add … reindex_attach).
16. **Eventual recoverability and interpolation of reels (6.17(a), (c), (d), filed §17; definitions,
    T1).**
    - Eventual zero-error recoverability passes to coarser targets, factors, pullbacks, push-forwards,
      shifts, attachments and reindexing along ultrafilter-compatible maps.
    - Int_t holds for the interpolated cash, records and push-forwards of (c). It is kept by products,
      label pullbacks and isometric push-forwards, and by shifts and attachments at
      c = (1 − t)a + tb.
    - Locator: Reel.lean (Holds, Holds.of_dvd, Holds.mul, Holds.pull, Holds.map, Holds.shift,
      Holds.attach, Holds.reindex, holds_record, Holds.mul_record, On, Interp, Interp.refl,
      Interp.mul, Interp.product, Interp.pull, Interp.map, Interp.cash, Interp.record,
      Layout.Interp.relocate, Interp.relocate, Interp.isometry, Interp.shift, attach, attach_same).

The closing comparison (filed §18) states no theorem. It must cite the manuscripts by printed numbers,
never by the filed PDF line numbers, which do not match the text of the PDF.
- OAI26RHE: Definition 3.1, p. 113; Definition 3.4, p. 114; Definition 3.57, p. 178; §3.4.9.1 and
  Definition 3.63, p. 186.
- OAI26AHP: the paragraph before Definition 3.6, p. 10; Definitions 3.10 and 3.11, pp. 11–12;
  reference [26], p. 34.

## Suppliers

This roadmap goes after Part I, which is not yet in the merge order. It also goes after the latest
roadmap it cites for a comparison, PressureLawsAndTaggedPacketsPartVI (merge order 621), and
otherwise after ArithmeticTensorProductFormulaPartX (614).

| Roadmap | Where | Sections | Use |
|---|---|---|---|
| PlacedFormatsAndFrequencyMeasures | board design, PR #50443 | 1.2(f), 1.3(b),(e), 2.5, 2.6(a), 3.7–3.11, 4.12(b) | relocation, Freiman homomorphisms, scored layouts, Int_t, t-intermediate points, label factors, records, supports, interpolation, the temperature ultrafilter (§§15–17) |
| ArithmeticTensorProductFormulaPartX | PR #8408 | §§3.1, 3.2 | tripod, rays, lines, scaling; groves and charts (Comparison) |
| CATZeroSpaces | main; §§6.4–6.5 added by PR #8408 | §§1.1, 6.4, 6.5 | the CN inequality (Comparison with §15); wedge of rays; finite-support ℓ² products |
| ContinuumRandomTrees | main | §1.1 | real trees (the filed citation); home of A2 |
| ArithmeticTensorProductFormulaPartII | PR #7877 | §§1.1, 1.4, 1.5; Layer 4 (fractions) | ν_t, Λ, density, half-spaces |
| ArithmeticTensorProductFormula | PR #7719 | §1.1 | the √(2π)-normalised Gaussian width |
| LowRankRandomizedAndTensorApproximation | main | §3.1 | unnormalised Gaussian width, through ArithmeticTensorProductFormula §1.1 |
| StandardDistributions | main; §§3.11, 11.6 added by PR #7877 | §§3.1, 3.11, 11.1, 11.6, 12.1 | Laplace law; variance mixtures; scale mixtures; polar decomposition; home of A1 |
| RepresentationTheory/CompactGroups | main | §0.1 | Haar probability, for §3(f) |
| PressureLawsAndTaggedPackets | PR #7656 | Conventions (Bands), §§1.1–1.4 | bands; Λ; cells, signal models, symbols, words and depth (Comparisons) |
| MetricUltraproductsOfNormedRings | PR #7675 | Conventions, Layer 5 | countably incomplete filters |
| LengthSpacesAndPointedLimitsDictionary | merge order 522 | §1.7 | countable incompleteness of ultrafilters |
| PressureLawsAndTaggedPacketsPartIII | PR #8415 | §3.7 | Witt prisms (name clash only) |
| PressureLawsAndTaggedPacketsPartIV | PR #8422 | §§2.2, 4.8 | reels of shots; Hartley boxes (Comparisons) |
| PressureLawsAndTaggedPacketsPartV, PartVI | PRs #8425, #8419 | stages | Comparison with §9 |
| PressureLawsAndTaggedPacketsPartXII | PR #8367 | §0.4 | Hartley boxes (Comparison) |

Mathlib and Tau Ceti: every declaration the filing cites exists at the pins. Four of them are
generated, not written out:
- `Finset.inf_induction` is generated by `@[to_dual]` from `sup_induction`;
- `IsUltrametricDist.norm_add_le_max` and the additive `closedBall_openSubgroup` by `@[to_additive]`;
- `Isometry.dist_eq` is an alias of `isometry_iff_dist_eq`.

Also used:
- `Isometry.withLpProdMap` (Analysis/Normed/Lp/ProdLp);
- `MeasureTheory.eq_measure_univ_smul_map_smul_const`, `TauCeti.haarProb`,
  `TauCeti.Probability.stdGaussian_map_sphereDirection_prod_norm` (Tau Ceti).

### Additions requested by the filing, after searching

**A1. The symmetric multivariate Laplace law, to StandardDistributions Layer 11 (filed §3, "GENERAL
RESULT").**

Some cases are stated:
- StandardDistributions §3.11(b) (PR #7877) states the projection clause for m = 0 and S = b²·I,
  b ≠ 0: ⟨x, b√(2V)G⟩ is Laplace(0, |b|‖x‖).
- §11.6 gives the laws of Gaussian scale mixtures.
- §11.1 is the multivariate t law, the model the filing follows.

No library or roadmap has SL(m, S). I searched Tau Ceti Probability/Distributions (no multivariate
Laplace; MultivariateT only) and the roadmaps by "multivariate Laplace". So the whole statement is the
addition:
- For finite ι, m ∈ ℝ^ι and positive semidefinite S, SL(m, S) is the image of N(0, S) ⊗ χ²(2) under
  (z, v) ↦ m + √v·z.
- It is a probability measure with characteristic function e^(i⟨m,u⟩)/(1 + ⟨u, Su⟩), mean m and
  covariance 2S.
- Affine images: SL(Mm + c, MSMᵀ).
- One-dimensional projections: Laplace with location ⟨θ, m⟩ and scale ⟨θ, Sθ⟩^(1/2), or the Dirac
  mass at ⟨θ, m⟩ when the scale is 0.
- The instance SL(0, I), by `multivariateGaussian_zero_one`.

Home: a new section of StandardDistributions Layer 11. The filing says beside §11.1; §11.6 now ends the
layer at PR #7877, so take the next free id at packaging. Needs lines name it as "StandardDistributions
Layer 11", with the exact id in Dependencies and contracts.

**A2. The metric wedge, to ContinuumRandomTrees Layer 1 after §1.1 (filed §1, "General result").**

CATZeroSpaces §6.4 (PR #8408) states the case of copies of [0, ∞), with the line clause; this is all
that 1.1 uses. Not stated anywhere I searched (Mathlib `Metric.GlueSpace` has two summands, Tau Ceti
`TauCeti.WedgeSum` is topological, and the roadmaps have no "metric wedge"):
- the wedge of arbitrary pointed metric spaces;
- that a wedge of real trees is a real tree.

It is a general target of the addition, not a prerequisite of any route here.

**Stated in place, as filed:**
- 1.1(d)(2), the finite-family ℓᵖ form. The two-factor case is Mathlib `Isometry.withLpProdMap`.
- 3.7(d), the chamber decomposition. I found no owner by "hyperplane arrangement", "sign regions",
  "chambers" or "sign vectors".
- 4.8. No owner at this generality. ProjectionValuedMeasuresOnRankedRings §4(a)–(b) has the
  set-algebra case with a rank.
- 5.13(b), lower bounds through terms.

**Cited instead of stated:** §3(f) and the polar step of §3(c), as in the Scope.

## Consumers

- **PlacedFormatsAndFrequencyMeasuresPartIII** (board target #50383, available). It cites §§2(b),
  2(c), 3(a)–(c) and 18: affine functionals as pairs, adjoints, and ν_t, Λ, π_V as the laws of its
  packet prices.
- **SpectralGatesAndWittVectorTests** (board target #50385, available). Its "P2" is this roadmap. It
  cites lines and their reversal (§1), pairs (§2) and the intervals it calls bands (§4), "by locator
  and never restated".
- **Named by the filing, found nowhere:** on main, in an open pull request, in the merge order or on
  the board, I checked each of these:
  - PlacedArraysAndPencilProbesPartII;
  - PressureOfPlacedArrays (Parts I, III, V);
  - RowCostsAndPressure;
  - SignalsAndDigitEstimatesAtFinitePlaces (Parts I–V);
  - SimultaneousApproximationModel (Parts I, IV);
  - SpectralGatesAndWittVectorTestsPartII and PartVI;
  - TaggedStocksAndPacketsOverNumberFields (Parts I, II, IV, VI);
  - TensorDimensionTheoremAndFlatEnvelopesPartIV;
  - TensorPricesConvexityAndCapacityPartIII;
  - TwistGeometryAndCountingDataPartIII;
  - ZerosAndHolomorphyOfArtinLFunctionsPartII;
  - PencilSectionsAndGlobalRoomCountsPartVI;
  - the end goal LeadingTermsOfLFunctionsOfAbelianVarieties.

  Name them by roadmap name only.

## Sources

- **OAI26lib.** The collection's formal library in the authors' repository openai/math, folder
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/H, at commit 0364b3e, Apache-2.0 (licence class
  author-page), certified.
  - It is recorded in sources.toml under the family's key, keyed by Placement.lean.
  - FrequencyDefs, HBand, Cube, Cell, Prism, Deep, BandAlg, Listener and Reel were read at the same
    commit through the sources service.
  - Every filed Source range matches the files at that commit, at its start and its end.
  - The library is consulted as text and cited by path and declaration name.
- **OAI26AHP.** *Artin holomorphy and positive interpolation*, December 25, 2026 edition, same
  repository and commit, author-page, certified. Printed pages equal page positions. Locators: the
  paragraph before Definition 3.6 (p. 10), Definitions 3.10–3.11 (pp. 11–12), reference [26]
  (p. 34). Used for the comparison only.
- **OAI26RHE.** *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*,
  December 19, 2026 edition, at commit 25d68c0 (the family's key and sha256), author-page, certified.
  Printed pages equal page positions. Locators: Definitions 3.1 (p. 113), 3.4 (p. 114), 3.57
  (p. 178), §3.4.9.1 and Definition 3.63 (p. 186). Used for the comparison only.
  - The filed "build/main.tex 15046–15053" is the TeX source, which was not fetched; cite Definition
    3.57 instead.
- No book or paper beyond these is needed. The general facts (wedges, ℓᵖ products, chamber
  decompositions, §8, Stewart's identity, the Laplace law) are elementary and proved in full. There is
  no needs-references request.

## Risks

- **Two formalisations of the same ideas.** The collection formalised the frequency geometry twice:
  once in RankCircuits, which PressureLawsAndTaggedPackets and ArithmeticTensorProductFormulaPartII
  restate, and once in BSD/H, which is this roadmap. The design must not plan a third copy.
  - Cite ArithmeticTensorProductFormulaPartX §3.1 for the tripod and its lines.
  - Cite ArithmeticTensorProductFormulaPartII §1.1 for ν_t and Λ, and ArithmeticTensorProductFormula
    §1.1 for w.
  - Cite PressureLawsAndTaggedPackets' Conventions for bands.
  - Cite MetricUltraproductsOfNormedRings for countable incompleteness.
  - Define here only what differs, and write each difference as a Comparison with a Check:
    - the cell families (the Check in the Scope);
    - ‖1‖ ≤ 1 over ℂ_p against ‖1‖ = 1 over any K;
    - frames of a scene against pages of X;
    - reels of shots against reels of factors.
- **Name collisions.** Use the filed terms and state each identification once:
  - *prism*: this roadmap says "cell projection system", and the collection says prism. It clashes
    with the Witt prisms of PressureLawsAndTaggedPacketsPartIII §3.7 and with PrismaticCohomology.
  - *reel*: PressureLawsAndTaggedPacketsPartIV §2.2.
  - *band*: PressureLawsAndTaggedPackets' bands are §4's intervals (the collection's HBand.lean also
    says `Band`), while band algebras are §11's.
  - *shuttle*: AbelianDualityOnToriPartII; say "transport relation".
  - *cell*: PressureLawsAndTaggedPackets §1.1, and the rectangles of SimultaneousArithmeticRealization.
  - *word*, *symbol* (listener): PressureLawsAndTaggedPackets §1.3.
  - *page*: the pages Pg(S) of the board design HeightBoundedTensorPrices.
  - *apartment*: ArithmeticTensorProductFormulaPartX §3.2 and PressureLawsAndTaggedPackets §1.1.
  - *level*: Deep_k of PressureLawsAndTaggedPackets §1.4.
- **Open-PR and board-only suppliers.**
  - ArithmeticTensorProductFormula, PartII and PartX, PressureLawsAndTaggedPackets (Parts I, III–VI,
    XII) and MetricUltraproductsOfNormedRings are open PRs. CATZeroSpaces §§6.4–6.5 and
    StandardDistributions §§3.11, 11.6 exist only at PRs #8408 and #7877. Recheck the ids at the
    heads before packaging.
  - Part I is a board design submission. Cite it unsigned on needs lines while it is board-only,
    following the board's section-check convention.
  - Both additions (A1, A2) go on needs lines by layer.
- **Coordination with ProjectionValuedMeasuresOnRankedRings.** Its §4(a)–(b) (board design #47861,
  blocked) restates the set-algebra case of 4.8(a). Whichever of the two is placed later in the merge
  order should cite the other's section rather than restate it. This is a note for that design's
  author.
- **Encoding.** The collection redefines push-forward with junk value 0 so that §3's measures exist
  for every σ-algebra on V (filed §3(e)), while ArithmeticTensorProductFormulaPartII works on Borel
  sets. The design should define the measures on Borel sets by citation. If Part III needs other
  σ-algebras, it should state the collection's convention as a Lean-level convention with a
  Comparison.
- **Lean effort.**
  - 4.9(b) needs the Boolean algebra of finite unions of cells modulo null sets, built from the
    refinement 3.7(d). That is real work.
  - Words are Mathlib first-order terms (ModelTheory), which are heavy to state against.
  - Label factors and reels live one universe up (Part I's universe convention).
  - Small and large types: filed Notation, with large types in §9(g), in §10 and for finite sums in
    §§12–17.
- **Generality.** G1–G3 add clauses. They must not renumber the filed ones, because Part III and
  SpectralGatesAndWittVectorTests cite filed letters.
- **Sources.** The manuscripts and the library are machine-written and unrefereed. Every route here
  rests on cited sections and library declarations; the manuscripts are compared only. The filed PDF
  line numbers do not match the text of the PDF: cite printed numbers.
