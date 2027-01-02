Verdict: design
Name: PlacedFormatsAndFrequencyMeasures
Base: none
Owner: none

## Scope

Part I of a three-part family (Part II is board target #50379, Part III board target #50383). This
roadmap owns four things.

1. **Cartesian decompositions, weak product variant** (filed Layer 1, §§1–4). A Cartesian
   decomposition is a family of equivalence relations ∼_p (p ∈ P) on a type I of tuples with these
   properties:
   - (F1) separation;
   - (F2) splicing along every subset s ⊆ P;
   - (F3) any two tuples disagree at only finitely many positions.
   With it come:
   - splices and the rectangular-band law;
   - support, alphabets, local functions and homomorphisms;
   - the product description: fixing a base tuple identifies I with a restricted product of its
     alphabets;
   - the constructions: legs, the trivial decomposition, products, finite products, legs(x), and
     relocation f_* as the right adjoint of precomposition;
   - Freiman homomorphisms of order two into any commutative monoid, with the anchored
     decomposition;
   - combinatorial rectangles and rectangular hulls.
2. **Scored layouts and their interpolation** (filed Layer 2, §§5–6). A scored layout is a Cartesian
   decomposition together with a real score that is an additive Freiman 2-homomorphism. The layer
   covers their constructions and the relation Int_t along t-intermediate points of a pseudometric.
3. **Label factors** (filed Layer 3, §§7–11). These are presentations (I, L, a) taken up to
   matchings. The layer covers:
   - the commutative monoid of label factors;
   - label pullback, relocation, scaling and change of coefficients;
   - cash(c);
   - records rec_p(f) and zero-error recoverability, with absorption;
   - supports;
   - interpolation of factors.
4. **Local data** (filed Layer 4, §§12–15):
   - the temperature ultrafilter;
   - constrained means;
   - enlargements ℂ_p⁺ of ℚ_p, with isometric embeddings of the completions of a number field above
     p;
   - the weights of places in the collection's completion models.
   §16 is a comparison with the manuscript and states nothing.

**Ids.** Keep the filed numbering as section ids k.n with n = filed §n:
- Layer 1: 1.1–1.4;
- Layer 2: 2.5–2.6;
- Layer 3: 3.7–3.11;
- Layer 4: 4.12–4.15;
- a closing comparison for §16.

Parts II and III cite Part I by filed §n with clause letters, so this keeps their citations valid:
- Part II cites §§2–3 and 5–12, including §2(f), §3(b), §3(e), §6(a), §8(b)–(c), §9(a)–(e), §10,
  §11(a)–(d) and §12(b).
- Part III cites §§1–3, 5–9 and 12, including §8(c) and §9(b).

Neither cites §§13–15: those serve other parts of the family, not yet filed.

### Boundaries: what other roadmaps already own

The design must cite all of the following and must not re-plan any of it. The filed text names none
of these owners except MetricUltraproductsOfNormedRings.

**ArithmeticTensorProductFormula (open PR #7719, merge order 569).** It owns the finite case and the
vocabulary of several Layer 1–2 objects:
- §2.2(b): *layouts of a finite set*, with separation and gluing, products, atoms and dense layouts.
  These are exactly the Cartesian decompositions on a finite type.
- §3.1(a): *views*, with products, powers, push-forward, pull-back, atoms and copies. The
  push-forward is the relocation f_* of filed §2(f). atom_p(I) is filed leg(p, I). Products are
  filed §2(c).
- §3.2: *scores*, defined as c + Σ_p s_p with s_p seen at p. These are the additive Freiman
  2-homomorphisms of finite support; filed §3(e) proves this equivalence.
- §3.2: *boxes*. A box for a Cartesian decomposition is exactly a combinatorial rectangle: filed
  §4(b) shows that a nonempty combinatorial rectangle equals its hull.

**ArithmeticTensorProductFormulaPartII (open PR #7877, merge order 575).** Its §3.1(a) owns *layouts
of a set, finite or not*: separation plus gluing of every family of classes, which is the **full**
product variant. It also owns transport (= relocation) and *local maps* (= the homomorphisms of
filed §1(c)).
- Filed §1 is the **weak** product variant: (F2) plus (F3), a restricted product.
- The two notions agree exactly when the support is finite.
- They differ otherwise: {0, 1}^ℕ with coordinate n seen at n is an ATPF II layout and not a
  Cartesian decomposition, since (F3) fails. The restricted product of copies of {0, 1} over ℕ
  around 0 is a Cartesian decomposition and not an ATPF II layout, since the all-ones family of
  classes is not glued.
- The design therefore defines its own notion and states these comparisons as Comparisons. It
  reuses ATPF's operations on families of relations, citing them by section, and proves only that
  they preserve (F1)–(F3) and commute with splices.

**PressureLawsAndTaggedPacketsPartII (open PR #8410, merge order 576).**
- §1.4 owns *means*: linear functionals on all real functions, monotone between bounded ones, with
  E(1) = 1. It also owns their images along maps and statement (a), "Tests": a mean that is
  nonnegative on the bounded members of a set of functions containing 0, closed under addition,
  whose members have only nonnegative upper bounds.
  - Filed §13(a) and (b), and the cone form in filed §13's Lean route, are short deductions from
    §1.4(a). For the cone form, apply §1.4(a) to the set of functions dominating a member of the
    cone.
  - So filed §13 keeps its statements as Deductions, cites PLTP II §1.4 for the notion of mean,
    images and (a), and cites ArithmeticTensorPricesPartII §4.1 only through it.
- §1.2 owns the *formal* counterpart of Layer 3:
  - configurations (multisets of records and sensors) forming a commutative monoid;
  - record(p, f) as a site with the relation "equal f-values";
  - "x holds f at p";
  - pull-backs, products, shift and scale;
  - Mix_t.
  PFFM's label factors are the concrete arrays up to matching, a different object. The design
  should state a Comparison: the map from record configurations to label factors sends record(p, f)
  to rec_p(f) and sums to products, and "holds f at p" gives zero-error recoverability at p of the
  image. It should not re-plan configurations.

**ArithmeticTensorPrices (main).**
- Conventions and §2.1 own:
  - the normalised weights n_v = [K_v : ℚ_p]/[K : ℚ], with Σ_(v|p) n_v = 1;
  - the adapter n_v·log|x|_v = log `TauCeti.GlobalNumberFields.normAbs` v x;
  - arch, for tensors.
- Filed §15's w_v is ATP's n_v, so filed §15(a), (b) and (d) are ATP's objects. What is new in §15:
  - the identification with the norms of the completion models of §14(c);
  - the weighted mean arch(f) of an arbitrary real function on the infinite places.

**MetricUltraproductsOfNormedRings (open PR #7675, merge order 523).** Its §5.4 ("Ultrametric
spaces") already proves the equivalence of centre-nested completeness with spherical completeness in
ultrametric spaces. Filed §14(a) restates this as a "General fact"; the design must cite it instead.

**LocalDifferentsThroughEmbeddings Layer 2 (open PR #9539, merge order 655).** It realises
completions of number fields inside Mathlib's ℂ_p. It is a related object and comes later in the
merge order, so it is at most a comparison by name, never a supplier.

### Out of scope

Prices, frequency laws, placement geometry, cells, projections and reels belong to Parts II–III.
Tensor prices, scored prices, views and boxes as price inputs belong to the ArithmeticTensorProductFormula
family.

## Final targets

Statuses and locators are those of the filing. OAI26lib locators are paths under
lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD at commit 0364b3e, followed by declaration names.
P, Q, I, J, Λ may be empty or infinite unless stated otherwise.

1. **Product description (1.1(d), filed §1(d)).**
   - Let F be a Cartesian decomposition over P on I, with alphabets A_p = I/∼_p, and let b ∈ I.
     Then i ↦ (c_p(i))_p is a bijection of I onto Mathlib's `RestrictedProduct` of the A_p, for the
     cofinite filter and the subsets {c_p(b)}.
   - If F is on a finite t ⊆ P and I is nonempty, then i ↦ (c_p(i))_(p∈t) is a bijection onto
     ∏_(p∈t) A_p.
   - Comparisons:
     - On a finite type the Cartesian decompositions are the layouts of ArithmeticTensorProductFormula
       §2.2(b).
     - With finite support they are the ATPF II §3.1 layouts.
     - Both Checks of the Scope must appear.
   - Locator: H/HFormat.lean (inject, surject, On.equiv); H/Layout.lean (surject_all).
   - Status: T1.
2. **Freiman 2-homomorphisms (1.3(e), filed §3(e)).**
   - Let u : I → R be a Freiman 2-homomorphism into a commutative monoid with u(b) = 1, and let i
     agree with b off a finite s. Then u(i) = ∏_(p∈s) u(i ▹_{p} b), and each factor is local at p.
   - Let F be on a finite t and I nonempty. Then the additive Freiman 2-homomorphisms into an abelian
     group are exactly the constants plus sums of functions local at single positions of t.
   - Over a field R, with I and t finite and nonempty, u is a Freiman 2-homomorphism if and only if
     it is a product of functions local at the positions of t. This holds if and only if its
     coordinate tensor satisfies `TauCeti.CoordTensor.HasDecomposition` with one term.
   - General target beside it: the rank-one (Segre) criterion. Over a field, for finite sets
     X_1, …, X_n with n ≥ 1, a function on ∏ X_k has tensor rank at most 1 if and only if every
     flattening has rank at most 1. Equivalently, T(x)·T(y) = T(x ▹_S y)·T(y ▹_S x) for all S, x and
     y. The Tau Ceti tools are `TauCeti.CoordTensor.flattening`, `flatRank`, `tensorRank` and
     `Matrix.rank_le_iff_forall_det_submatrix_eq_zero`. See Suppliers, addition C.
   - Locator: H/HFormat.lean (Sep, Sep.normalized, Sep.factor, ASep.factor).
   - Status: T1.
3. **Rectangular hulls (1.4(b), filed §4(b)).**
   - For S ⊆ I, hull(S) is the least combinatorial rectangle containing S, and it is finite when S
     is finite.
   - A nonempty combinatorial rectangle is exactly a box of ArithmeticTensorProductFormula §3.2.
   - When I is the full product of its alphabets, it is a `Set.pi` box.
   - Locator: H/Layout.lean (hull, subset_hull, rect_hull, Rect.hull_subset, finite_hull).
   - Status: T1.
4. **Interpolation of scored layouts (2.6(b)–(d), filed §6).**
   - Let P be a pseudometric space, t ∈ ℝ, and x, y, z : Q → P with z(q) a t-intermediate point of
     (x(q), y(q)) for every q. If three scored layouts over Q share one decomposition and satisfy
     σ_N = (1 − t)σ_L + tσ_M, then Int_t(x_*L, y_*M, z_*N).
   - Int_t is closed under products and finite products, and holds for legs at intermediate points.
   - Locator: H/Layout.lean (Interp, interp_map, Interp.refl, Interp.leg, Interp.prod, Interp.pi).
   - Status: T1.
5. **The monoid of label factors (3.8(a)–(b), filed §8).**
   - The label factors over (P, K, Λ), for K a commutative monoid with zero, form a commutative
     monoid under [L, a]·[M, b] = [L × M, a·b].
   - Label pullback, relocation, scaling and change of coefficients are well-defined monoid
     homomorphisms. They are functorial, and operations of different kinds commute.
   - cash is a homomorphism from (ℝ, +).
   - Locator: H/Factor.lean (Factor, of_mul, prod_of, pull, map, scale, mapCoeff, pull_pull,
     map_map, scale_scale, cash_add).
   - Status: T1.
6. **Absorption (3.9(d), filed §9(d)).**
   - If g : Λ → I is zero-error recoverable at p from a label factor A, then A·rec_p(g) = A.
   - rec_p(f) divides A if and only if f is zero-error recoverable at p from A.
   - Locator: H/Factor.lean (Holds.mul_record, record_dvd_iff).
   - Status: T1.
7. **Supports (3.10(b), (d), filed §10).**
   - A factor on s has a presentation whose decomposition is on s.
   - If f, g : P → Q agree on s, then they relocate a factor on s to the same factor.
   - Locator: H/Factor.lean (On.exists_of, On.map_eq).
   - Status: T1.
8. **Moving a factor (3.11(d), filed §11(d)).**
   - Let S be a factor over (Q, K, Λ) and f, g, v : Q → P with v(q) a t-intermediate point of
     (f(q), g(q)) for every q. Let z = (1 − t)x + ty for reals x, y. Then
     Int_t(sc_x f_*S, sc_y g_*S, sc_z v_*S).
   - Locator: H/Factor.lean (Interp.map_scale).
   - Status: T1.
9. **Temperature ultrafilter (4.12, filed §12).**
   - General target: let 𝔳 be any ultrafilter on ℕ finer than the filter of tails. Then the image of
     𝔳 under n ↦ n!, an ultrafilter on the positive integers, contains the multiples of every n ≥ 1.
     Along it t → ∞, in ℕ and in ℝ, and it is not principal.
   - As filed: the case 𝔳 = `Ultrafilter.of` of the tails, which fixes 𝔲.
   - Locator: H/Mean.lean (uTemp, uTemp_dvd, uTemp_nat, uTemp_real).
   - Status: T1.
10. **Constrained means (4.13(a)–(b), filed §13).**
    - Let the f_i be bounded real functions on Ω and the c_i reals, over any index set.
    - (a) If every real upper bound of every nonnegative combination of the f_i − c_i is ≥ 0, then
      some mean has m(f_i) ≥ c_i for all i.
    - (b) If the same holds for all real combinations, then some mean has m(f_i) = c_i for all i.
    - Both are Deductions from PressureLawsAndTaggedPacketsPartII §1.4(a).
    - Locator: H/Mean.lean (cone_extend, exists_ge, exists_eq).
    - Status: T1.
11. **Existence of enlargements (4.14(b), filed §14(a)–(b)).**
    - An enlargement of ℚ_p is a complete, nontrivially normed, ultrametric, algebraically closed
      normed ℚ_p-algebra with (E1), (E2) and (E3) of filed §14(a). (E2) is centre-nested
      completeness (MetricUltraproductsOfNormedRings §5.4).
    - For every prime p an enlargement of ℚ_p exists.
    - General targets beside it:
      - (i) Mathlib's ℂ_[p] embeds isometrically, as a ℚ_p-algebra, into every enlargement, onto a
        proper closed subfield. This is the filed Deduction in §14(b), made a statement.
      - (ii) The exact-representatives statement for metric ultraproducts (Suppliers, addition B),
        from which (E3) follows.
    - Locator: H/CPlusModel.lean (CPlusModel); H/CPlus.lean (cplus_exists, CPlus); the collection's
      own route is H/Plus/CPlusImpl.lean.
    - Status: T1 given addition B; T2 for the collection's route.
12. **Isometric embeddings of completions (4.14(c), filed §14(c)).**
    - General target: let C be any complete, algebraically closed, ultrametric, nontrivially normed
      ℚ_p-algebra. This covers ℂ_[p] and every enlargement.
    - Let F_v be a finite extension of ℚ_p with norm extending that of ℚ_p; this covers the
      completion of a number field F at a place v | p (GlobalFields §0.2).
    - Then ℚ_p-algebra homomorphisms F_v → C exist, and every one is isometric (Mathlib
      `IsAlgClosed.lift`, `MulAlgebraNorm.unique`).
    - Its restriction ι_v to F is a field embedding with ‖ι_v(x)‖ = ‖x‖_v.
    - As filed: C = ℂ_p⁺.
    - Locator: H/CPlusModel.lean (norm_eq_of_algHom); H/CPlus.lean (embed, norm_embed);
      FieldBasic.lean.
    - Status: T1.
13. **Place weights (4.15(b), (d), filed §15).**
    - Σ_(v|∞) w_v = 1. This is Mathlib `NumberField.InfinitePlace.sum_mult_eq` divided by [F : ℚ].
    - For x ∈ F, the norm ‖x‖_v of the completion model of §14(c), raised to the power w_v, is
      `TauCeti.GlobalNumberFields.normAbs` v x.
    - Here w_v is ArithmeticTensorPrices' n_v, and the design should use ATP's name.
    - arch(f) = Σ_(v|∞) w_v·f(v) is the weighted mean (`Finset.centerMass`).
    - Locator: H/Norms.lean (wi, wf, sum_wi, arch, arch_eq, arch_mono, arch_const, arch_continuous);
      FieldWeights.lean.
    - Status: T1.

The filed general facts stay general statements, proved in full: the rectangular band in §1(a), the
product of relational structures in §2(c), the contraction in §3(d) and the ultrafilter images in
§12. Mathlib has no rectangular bands; I searched for them.

## Suppliers

### Earlier in the merge order or on main

This roadmap goes after PressureLawsAndTaggedPacketsPartII (merge order 576), which is the latest of
its suppliers.

| Roadmap | Where | Sections | Use |
|---|---|---|---|
| SpectralPointsOfPlacedTensors | main | §§1.1, 1.3 | grouping and placed tensors, for the comparisons of filed §1(e) and §2(e) |
| AsymptoticSpectra | main | §3.2 | flattening ranks; home of addition C |
| BilinearComplexityAndBorderRank | main | — | named by the filing as the nearest roadmap for the rank-one criterion; no section states it |
| ArithmeticTensorProductFormula | PR #7719 | §§2.2(b), 3.1(a), 3.2 | finite layouts, views and their operations, scores, boxes; cited and compared |
| ArithmeticTensorProductFormulaPartII | PR #7877 | §3.1(a) | layouts of any set (full product variant), transport, local maps; compared |
| PressureLawsAndTaggedPacketsPartII | PR #8410 | §1.4 | means, images, Tests (a) |
| PressureLawsAndTaggedPacketsPartII | PR #8410 | §§1.1–1.2 | configurations, records, holding, Mix_t; compared only |
| ArithmeticTensorPricesPartII | PR #6991 | §4.1 | the minimax lemma for means, through PLTP II §1.4 |
| AmenableGroups | main | §2.3 | means and contents (Tau Ceti `PositiveLinearMap.addContentEquiv`) |
| MetricUltraproductsOfNormedRings | PR #7675 | §§1.3, 3.1, 3.6, 5.4, 5.5(a), 6.1, 6.3(a)–(b) | ultrapowers of the algebraic closure of ℚ in `PadicAlgCl p`; (E1), (E2), completeness |
| QuadraticFormInvariantsPartII | main, and PR #8690 | §6.1 on main; §6.6 added by ValuationsOfOrderedFields' PR #8690 | coefficient fields |
| AxKochenErshov | main | §3.2 | in equicharacteristic 0, an algebraically closed valued field is henselian |
| AxKochenErshov | main | Layer 4 (lifting the residue field) | comparison |
| ValuationsOfOrderedFields | PR #8690 | §3.3 | comparison only |
| GlobalFields | main | §0.2 | completions at places |
| ArithmeticTensorPrices | main | Conventions and §2.1 | weights n_v, the normAbs adapter, arch |

Tau Ceti and Mathlib declarations: every name that the filed text cites was checked at the pins and
exists.
- `GaloisConnection.u_iInf` is generated by `@[to_dual]` from `l_iSup`.
- `Matrix.rank_le_iff_forall_det_submatrix_eq_zero` is Tau Ceti's, in LinearAlgebra/Matrix/Rank.

### Additions requested by the filing, after searching

**A. To QuadraticFormInvariantsPartII §6.1 (filed §14, addition (1), coefficient fields).**

Mostly already stated, so it is cited:
- QuadraticFormInvariantsPartII §6.6 ("Maximal subfields of henselian valuation rings",
  `bijective_residue_iff_maximal`, at the head of PR #8690) states: for a henselian valuation ring
  of residue characteristic 0, a subfield is a coefficient field if and only if it is maximal, and
  every subfield of the ring lies in a coefficient field.
- §6.1 gives relative algebraic closedness of coefficient fields.
- AxKochenErshov §3.2 gives henselianity of a valuation ring of an algebraically closed field in
  equicharacteristic 0.

This is all that filed §14's route needs. The route takes O, the finite part of the algebraic
ultrapower of E along 𝔳, a valuation ring of residue characteristic 0 whose fraction field has
characteristic 0, and the constants E ⊆ O.

Not stated anywhere I searched (QFI II, AxKochenErshov, VOF, the roadmaps by grep, Mathlib, Tau
Ceti):
- the clauses for local rings that are not valuation rings;
- the residue-characteristic-p clauses (purely inseparable residue extension; perfectness; henselian
  and integrally closed in a perfect field gives a coefficient field);
- henselianity of a valuation ring of an algebraically closed field in every characteristic. It
  appears only as a remark inside a route of ClassicalAdicEtaleCohomology.

The §14 route uses none of these. The design should cite §§6.1 and 6.6 and AxKochenErshov §3.2, and
drop the rest or write it as a new unit after §6.6, not as a rewrite of §6.1.

**B. To MetricUltraproductsOfNormedRings §3.6 (filed §14, addition (2), exact representatives).**

Not stated: MUNR §3.6 gives the finite part, its ideal and R*_fin/R*_inf ≅ ∏_U K_i, and no section
of the quotient map. The whole first part is the addition:
- Let s : L → R*_fin be a ring homomorphism with q∘s = id, and let the families ρ_i(ξ) represent
  s(ξ).
- Then the ρ_i are additive and multiplicative for U-most i, and ‖ρ_i(ξ)‖ → ‖ξ‖ along U (by §§3.1
  and 3.6).
- The constant families may be kept when s respects constants.

Place it in MUNR Layer 3, as a new unit after §3.7 (or as a clause of §3.6, as filed).

The second part, the existence of s through a coefficient field containing the constants, must
**not** go into MUNR. It cites QFI II §6.6, which arrives with ValuationsOfOrderedFields at merge
order 527, after MUNR at 523. Prove it in 4.14 itself, which comes after both.

**C. Rank-one criterion (filed §3, "general result", nearest roadmap BilinearComplexityAndBorderRank).**

Not stated. I searched:
- Tau Ceti CoordTensor: `HasDecomposition`, `tensorRank`, Flattening/Basic with `flatRank` and
  `flatRank_le_one_of_forall_mem`;
- Mathlib `Matrix.rank_vecMulVec_le`, which gives only one direction, for matrices;
- AsymptoticSpectra §3.2;
- BilinearComplexityAndBorderRank;
- roadmaps grep for "rank-one criterion" and "Segre".

Filed §3(e) does not need it: the field case is proved directly by anchoring. So it is a Comparison.
If the design writes it, its natural home is AsymptoticSpectra Layer 3, the owner of flattening
ranks, as a new unit. BilinearComplexityAndBorderRank is the filed alternative.

## Consumers

- **PlacedFormatsAndFrequencyMeasuresPartII** (board target #50379). Cites §§2–3 and 5–12: relocation,
  Freiman 2-homomorphisms, scored layouts and Int_t, label factors, records, supports, interpolation,
  and the temperature ultrafilter with its inverse temperatures.
- **PlacedFormatsAndFrequencyMeasuresPartIII** (board target #50383). Cites §§1–3, 5–9 and 12,
  including cash and records (§8(c), §9(b)).
- **SpectralGatesAndWittVectorTests** (board target #50385). Uses Part II; its planned Part II is named
  by the filing as a consumer of this part.
- **Parts of the family named by the filing but not yet filed:**
  - DisplacementLawsAndPencilPrices (Parts II and IV);
  - EmitterLatticesAndGaussianSaturation;
  - LocalKernelsAndApproximationBoundsPartIV;
  - ModularTensorPricesAndHeightBounds (and its Part III);
  - PlacedArraysAndPencilProbesPartII;
  - PressureOfPlacedArrays (Parts II–V);
  - RankTestsAndFrameConditionsPartIII;
  - RowCostsAndPressure;
  - SimultaneousApproximationModel (Parts II and IV);
  - TensorApproximationAndSignedCircuits;
  - TensorCompressionAndRepackingPartII;
  - TensorPricesConvexityAndCapacity (Parts I–III);
  - TwistGeometryAndCountingDataPartIII;
  - SignalsAndDigitEstimatesAtFinitePlacesPartV;
  - RegistersAndSimultaneousApproximationDataPartIV.

  None of these is on main, in an open PR, in the merge order or on the board; I checked each. They
  are the users of §§13–15.

## Sources

- **OAI26AHP.** OpenAI, *Artin holomorphy and positive interpolation*, OpenAI Math Release preprint,
  December 25, 2026 edition. It is in the authors' repository openai/math, folder
  preprints/Artin-holomorphy-and-positive-interpolation-December-25-2026, file paper.pdf, at commit
  0364b3e, under Apache-2.0 (licence class author-page). It is recorded in sources.toml.
  - Printed page numbers equal page positions, checked at pp. 11 and 13.
  - Locators: Definitions 3.6 and 3.7 (p. 10), Definition 3.12 (p. 12), and the paragraph on a
    common height after it (pp. 12–13).
  - Use: the comparison of §16 only.
  - The filed "l." numbers do not match the service's text; cite by printed numbers.
  - The paragraph on pp. 12–13 itself allows the ultrafilter to be chosen to contain the multiples
    of each positive integer. §16 should say "the manuscript states" there, not "Deduction".
- **OAI26lib.** The formal library in the same repository, at commit 0364b3e, under Apache-2.0
  (licence class author-page). It is recorded in sources.toml under the family's shared key, keyed by
  BSD/H/HFormat.lean.
  - These files were read at the same commit through the service: H/Layout, H/Factor, H/Mean,
    H/CPlusModel, H/CPlus, H/Norms, H/Plus/CPlusImpl, BSD/FieldBasic and BSD/FieldWeights.
  - I checked that the filed definitions agree with Format (F1)–(F3), Match (M1)–(M4), uTemp and
    CPlusModel (E1)–(E3).
  - It is consulted as text and cited by path and declaration name.
- No external book or paper is needed. The general facts are elementary and proved in full.
- The supplier roadmaps above are read at their PR heads.
- No text is missing. There is no needs-references request.

## Risks

- **Name collisions.** Without care a reader will merge distinct notions:
  - ATPF's "layout" (the family of relations) and this roadmap's "layout" (decomposition plus score).
    Use "scored layout" throughout, as the filed Scope does.
  - "leg" versus ATPF "atom", "relocation" versus "push-forward/transport", "homomorphism" versus
    "local map", "combinatorial rectangle" versus "box". State each identification once.
  - "label" versus SpectralPointsOfPlacedTensors' and ATPF II's labels Δ_S(q).
  - "record" versus PLTP II's records, which are a site and a relation.
  - n_v: the filing's unnormalised degree against ArithmeticTensorPrices' normalised weight.
- **Weak versus full product variant.** The comparison with ATPF II §3.1 must be exact. The notions
  agree for finite support and differ for infinite support; give both Checks.
- **Merge order of additions.** QFI II §6.6 exists only at the head of PR #8690, which could renumber
  it. Addition B must not cite it (see Suppliers B). The filed Needs of §14 should name QFI II by
  layer if §6.6 is not yet on main; this is the section-check convention for suppliers' additions
  that are not yet applied.
- **Open-PR suppliers:** MUNR, ATP II, ATPF I and II, PLTP II and VOF. A renumbering in any of them
  changes the cited ids, so re-check at the heads before packaging.
- **Lean: universes.** Presentations quantify over tuple types, so label factors live one universe up
  (filed Notation). Suggested.lean needs care with the quotient and with `Setoid` families.
- **Lean: Łoś.** Algebraic closedness of the algebraic ultrapower (`Filter.Germ`) of an algebraically
  closed field has no Mathlib instance. Mathlib has Łoś's theorem
  (`FirstOrder.Language.Ultraproduct.sentence_realize`) and the ACF theory in
  ModelTheory/Algebra/Field/IsAlgClosed. Transporting these to `Filter.Germ`, or proving the
  statement directly as the collection does, is real work in §14's route.
- **Source.** The manuscript and the library are machine-written and unrefereed. Nothing rests on
  them: every route is written from earlier sections, cited sections and library declarations, and
  the manuscript is compared only.
- **What to call ℂ_p⁺.** Consumers call it C_p, "the completed algebraic closure". By (E1) its norms
  fill [0, ∞), so it is not Mathlib's ℂ_[p]. Keep the name ℂ_p⁺ and state general target 11(i).
