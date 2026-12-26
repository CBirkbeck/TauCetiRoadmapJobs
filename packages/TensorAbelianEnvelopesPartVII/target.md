Verdict: part-ii
Name: TensorAbelianEnvelopesPartVII
Base: TensorAbelianEnvelopes
Owner: none

# Tensor abelian envelopes, Part VII: linear structures on categories with cuts, their compatibility with the tensor product, semilinear symmetric monoidal maps, and finite powers and sums

Filed as board issue #45607. It is Part VII of an eight-part roadmap:
- Parts I–III (#45601–#45603) have triage briefs on the board (`packages/TensorAbelianEnvelopes*/target.md`);
- Part IV (#45604) is triaged, Parts V and VI (#45605, #45606) are claimed, Part VIII (#46113) is open.

The design reads the whole filed text in `packages/TensorAbelianEnvelopesPartVII/filed.md`, which is the
specification. This brief records the verdict and binds the design to the conventions C1–C11, the general
statements G0–G3 and the risks below. The report (`reports/TARGET-TensorAbelianEnvelopesPartVII.md`) records the
searches and the check of the filed mathematics.

## Scope

**Why `part-ii`.** The part continues TensorAbelianEnvelopes in its own direction. Every hypothesis is a structure
of the base (the strict symmetric tensor product, rectangle structures, symmetric monoidal maps and their links),
of TensorAbelianEnvelopesPartII (composites of symmetric monoidal maps) or of AbelianCategoriesWithLength and its
Part II (categories with cuts, maps with a domain, PP maps, links). It adds actions of a ring on such categories, by
central endomorphisms of the identity that keep cuts, and their interplay with the tensor product and with maps.
It is not a new roadmap: the board convention for the later parts of a filed family is `part-ii` on the family's
Part I (AbelianCategoriesWithLength Parts II–IV; TensorAbelianEnvelopes Parts II–IV).

**No duplicate.** Searched on main, in the 548 open roadmap pull requests, on the board and in the pinned Mathlib
and Tau Ceti (report, "Searches"). Nothing states linear structures on additive categories with cuts, semilinear
maps with a domain, or the unit criterion, push and pull for symmetric monoidal maps. The library owns the
setting-free forms, which the design cites and never re-plans:
- Mathlib: the centre `CategoryTheory.CatCenter`, the passage between linear structures and ring maps to it
  (`CategoryTheory.Linear.toCatCenter`, `CategoryTheory.Linear.ofRingMorphism`), `CategoryTheory.Functor.linear_iff`,
  `CategoryTheory.Functor.ratLinear`, `CategoryTheory.MonoidalLinear` and `CategoryTheory.MonoidalLinear.ofFaithful`,
  `CategoryTheory.Functor.map_sum`, `CategoryTheory.Functor.preservesFiniteBiproductsOfAdditive`.
- Tau Ceti: `CategoryTheory.CatCenter.instCommRing`, `CategoryTheory.CatCenter.instAlgebra`, `TauCeti.scalar_comm`,
  `TauCeti.leftUnitor_inv_scalar_whiskerRight_leftUnitor_hom`, `TauCeti.CirclesCommuteAt.map`,
  `TauCeti.WeakSymmetricTensorStructure.unitEndAction`, `CategoryTheory.smul_tensorHom`, `CategoryTheory.tensorHom_smul`.
- Neither library has a criterion for the linearity of a monoidal functor on the unit, nor a ring map from the
  endomorphisms of the unit to the centre (searched; G1, G2 state them).
- Roadmaps, comparisons only: SheafTheoreticSmithTheory §5.6 (Frobenius twists of k-linear categories, which
  linearise Frobenius-semilinear functors; filed Compare) and TensorTriangularGeometryDictionary §3.1 (the central
  ring End(1) of a tensor triangulated category).

**No merge.** No open target or design plans these objects. The four board targets that touch them cite this part
item by item (Consumers) and build on it:
- FunctorsOnRankUltraproductsPartII (#46329) and FunctorsOnRankUltraproductsPartIII (#46789) transfer linear
  structures to rank ultraproducts and to induced functors.
- TensorAbelianEnvelopesPartVIII (#46113) builds binary sums, tensor products over finite sets and copowers by vector
  spaces on (2.1)–(2.3) and (1.17). Its §4 proves its own facts (a)–(e) on finite biproducts from the relations of
  (2.1); this part states none of them as items (C5).
- CoherentArithmeticCategoriesPartIV (#45715) takes stacks, boxes and diagonal arrows from (2.1).

**What this part owns.** Two layers, one per filed section, each named by its mathematics (C2):
- **Layer 1, linear structures and the tensor product (filed §1).** The centre that keeps cuts and linear structures
  over a ring; homomorphism groups under maps; semilinear and linear maps; pulling a structure back; endomorphisms of
  the unit object and the structures they give; the unit criterion, push and pull for symmetric monoidal maps;
  restriction of scalars; composites and maps with StrictMul; structures over ℚ and the Lean's ℚ-multiple.
- **Layer 2, finite biproducts, powers and finite sums under maps (filed §2).** Finite biproducts with lifts,
  descents, diagonal and matrix arrows, boxes and comparisons, and the canonical biproduct (recalled; this part is
  the family's owner of these definitions); powers X^ι with the action of matrices over the ring and the
  distributivity arrows; the behaviour of finite biproducts, their arrows and boxes under a map, with equalities for
  strictly additive maps.

Filed §3 ("Use") states nothing. It names the consumers and belongs in the README's paragraph on consumers, never on
a *Needs:* line.

**Boundaries.** Owned elsewhere and imported by name and item, never restated:
- AbelianCategoriesWithLength: additive categories with cuts, [subobjects], images and preimages, the rules for
  images of sums and negatives (§3(f)), arrows with a two-sided inverse (§2(f)).
- AbelianCategoriesWithLengthPartII: maps with a domain, total, faithful, full, PP, "reflects cuts", "Dom closed under
  subobjects", strictly additive (§1(a), (b), (g)), links (§1(f)), faithfulness of PP maps that reflect cuts (§5(b)).
- TensorAbelianEnvelopes: the tensor product (1.1) and its Mathlib comparison 1.20, rectangle structures (1.6), the
  rules (1.14), (1.15), (2.2), Sym, StrictMul, links of symmetric monoidal maps (4.5)–(4.9).
- TensorAbelianEnvelopesPartII: the structure of a composite of symmetric monoidal maps (1.3).
- TensorAbelianEnvelopesPartVI: the groups Hom(X, Y) and rings End(X) (2.1).
- Not in this part: binary sums with matrices of arrows, tensor products over finite index sets, copowers, and the
  facts (a)–(e) on finite biproducts (Part VIII).
- Nothing arithmetic enters. No hypothesis names a degree, a bundle or a place.

### Conventions (binding on the design)

- **C1 (part-ii; ids frozen).** The roadmap is "TensorAbelianEnvelopes, Part VII: linear structures compatible with a
  tensor product, semilinear symmetric monoidal maps, and finite powers and sums".
  - Filed (k.n) is item k.n of Layer k, with its clauses unchanged. Four board targets cite these numbers: (1.1)–(1.4),
    (1.6), (1.7), (1.9), (1.10), (1.17), (1.23), (2.1)–(2.3), (2.7)–(2.10), the device after (1.27), the Check of §1
    and the route of (2.10) (Consumers).
  - New items take the next free numbers in Layer 1: **1.28** the statements on ℚ of the filed Check, in G3's form;
    **1.29** the device; **1.30** G1; **1.31** G2. Filed items are never renumbered.
  - The counterexample of the filed Check stays a Check under 1.28. The Check of §2 stays a Check under (2.10).
- **C2 (layers from the mathematics).** Layers 1 and 2 as above.
  - Layer 1 may keep the filed sub-headings as subsections, each named by its mathematics: the centre and the scalars;
    homomorphism groups under a map; linear and semilinear maps; pulling back; endomorphisms of the unit object;
    symmetric monoidal maps; restriction of scalars; composites and StrictMul; scalars over ℚ.
  - Layer 2 uses Layer 1 only in (2.4). Layer 1 uses nothing of Layer 2.
  - No layer or heading is named after M3 or after a file of the source library.
- **C3 (two forward citations, broken by moving comparisons down).** As filed, two definitions cite later items:
  - (1.2) says "by (1.6)" that a linear structure is a Mathlib `CategoryTheory.Linear` structure, while (1.6) uses the
    definition (1.2). That is a cycle 1.2 ↔ 1.6.
  - (1.3) says "by (1.17)" that Compatible is Mathlib's `MonoidalLinear`, while (1.17) assumes Compatible.
  - The design keeps (1.2) and (1.3) as definitions, each with a one-line pointer. The first comparison becomes the
    last clause of 1.6, which (1.7) then cites. The second becomes the last clause of 1.17, which (1.22)(i) then cites.
    Both clauses are written here and stay "written here". No consumer's citation changes. FunctorsOnRankUltraproductsPartII
    already cites "(1.3), (1.17)" for Compatible as linearity in each factor.
  - No other item cites a later one (checked; report).
- **C4 (citing suppliers that are board targets).** AbelianCategoriesWithLength and AbelianCategoriesWithLengthPartII
  (designs #46901, #46900), TensorAbelianEnvelopes, TensorAbelianEnvelopesPartII (briefs on the board) and
  TensorAbelianEnvelopesPartVI (claimed target) have no roadmap on main or in a pull request.
  - Cite them at their filed numbering. Every citation of this filing was checked against their filed texts and
    matches (Suppliers). Re-check each one when their designs land.
  - Translate as the TensorAbelianEnvelopes brief (its C4) does: "AbelianCategoriesWithLength Part I §n(x)" becomes
    AbelianCategoriesWithLength §n(x); "AbelianCategoriesWithLength Part II §n(x)" becomes
    AbelianCategoriesWithLengthPartII §n(x); "Part I §k(k.m)" becomes TensorAbelianEnvelopes k.m; "Part II §1(1.3)"
    becomes TensorAbelianEnvelopesPartII 1.3; "Part VI §2(2.1)" becomes TensorAbelianEnvelopesPartVI 2.1.
  - Where the filing cites "the monoidal structure of Part I §1(1.1)" for a Mathlib comparison (in (1.3), (1.14),
    (1.22)(i) and the Compare paragraph), cite TensorAbelianEnvelopes 1.20: that brief (its C3) moved the comparison of
    (1.1) with `MonoidalCategory`, `SymmetricCategory` and `MonoidalPreadditive` to its item 1.20.
  - On *Needs:* lines and in Dependencies paragraphs use the bare form that the section check accepts for board-only
    suppliers: the folder name before each id, no section sign. Never write a roadmap name followed by a comma and a
    locator word ("…, Part II", "…, Theorem").
  - In prose, "Part I", "Part II" and "Part VI" alone mean TensorAbelianEnvelopes, TensorAbelianEnvelopesPartII and
    TensorAbelianEnvelopesPartVI, as filed.
- **C5 (the Needs lines are completed; no restatement).**
  - Layer 1 adds AbelianCategoriesWithLength §3(f) to the filed Needs: the route of 1.6 uses that −f and f have the
    same images and that (f + g)(U) ≤ f(U) + g(U), which are §3(f) there, not §§1, 2.
  - Layer 2 adds AbelianCategoriesWithLength §1(a) for the chosen binary biproduct X ⊞ Y, used by (2.2) and (2.10).
  - Part VI is used for its (2.1) only, which restates AbelianCategoriesWithLength §1(a). If Part VI's design is late,
    the design may cite AbelianCategoriesWithLength §1(a) instead (R1).
  - The routes of Layer 2 use the relations of (2.1) directly. They state no item that duplicates Part VIII §4(a)–(e),
    which is later in the order and cannot be cited here.
  - (1.7), (1.11), (1.22)(i), (2.7) and (2.8) are the forms, for categories with cuts and maps with a domain, of the
    Mathlib facts named in the filed Compare lines. The design writes them as such, with those citations.
- **C6 (direct routes beside the library citations).** Three filed routes rest only on a library citation through a
  comparison of categories. The design adds the direct route, so that nothing hinges on the comparisons
  (AbelianCategoriesWithLength §3(g), TensorAbelianEnvelopes 1.20):
  - commutativity of Z(C) in 1.6: z_X∘w_X = w_X∘z_X is the naturality of z at the arrow w_X;
  - commutativity of End(1) in 1.14: a∘b = a ⊗ b = b ⊗ a = b∘a, by the first two claims of 1.14 (no Eckmann–Hilton
    argument is needed in the symmetric strict setting; `TauCeti.scalar_comm` stays as the comparison);
  - 1.22(i): F(a_(X⊗Y)) = a_(F(X⊗Y)) = s⁻¹∘(a_(F X) ⊗ id_(F Y))∘s = F(a_X ⊗ id_Y), by linearity, the naturality of the
    scalars, the rule of Sym and Compatible in D; F is faithful. `CategoryTheory.MonoidalLinear.ofFaithful` stays as
    the comparison, as filed.
- **C7 (setting and encodings).** The category with cuts and its formal setting are those of
  AbelianCategoriesWithLength (its brief's C1). The tensor product is the strict one of TensorAbelianEnvelopes (1.1).
  Maps are those of AbelianCategoriesWithLengthPartII §1(a). A linear structure is data (a ring map to Z(C)).
  Encodings stay out of statements:
  - the device's value f for a category with no ℚ-structure is a Lean note; 1.29 is stated for categories that have one;
  - the canonical biproduct (2.2) uses a chosen ordering of ι (a choice, as filed);
  - the Lean's biproduct F(s) for every s, with a default when a part is outside Dom F (filed (2.8)), is a Lean note;
  - statements about maps hold on Dom F; the Lean's values outside Dom F are not part of any statement.
- **C8 (notation and homonyms; the README says each once).**
  - Z(C) is the centre that keeps cuts, a subring of Mathlib's `CategoryTheory.CatCenter`. It is not Mathlib's
    `CategoryTheory.Center` (the Drinfeld centre of a monoidal category), nor the centre of Part I's apartness.
  - "Linear" is this part's class, with cuts kept; Mathlib's `CategoryTheory.Linear` is its comparison (1.6).
    "Compatible" is the case f = id of Mathlib's `MonoidalLinear` (1.17).
  - "Tower" (1.23) is a condition on two structures. Mathlib's `IsScalarTower` is about modules.
  - The matrix arrow of (2.1) is the lift of descents; Mathlib's `CategoryTheory.Limits.biproduct.matrix` is a descent
    of lifts. Both have the same entries, so they are equal.
  - The family's word for a finite biproduct is "stack" (CoherentArithmeticCategoriesPartIV, Part VIII). Mathlib's
    stacks are sheaf-theoretic.
  - "Strict" has three senses here: the strict tensor product, StrictMul (TensorAbelianEnvelopes 4.7) and strictly
    additive (AbelianCategoriesWithLengthPartII §1(g)).
  - Lean names of the roadmap avoid the source library's names (`Center`, `Linear`, `Compatible`, `UnitStable`,
    `Tower`, `Stack`, `cols`, `mtrx`, `send`, `via`, `qsmul`).
- **C9 (the Checks are kept).** The filed Checks are part of the specification, in the design's own words. All were
  re-verified (report):
  - the graded example over ℚ(i) with scalars twisted by conjugation off degree 0. It is a linear structure, is not
    Compatible, and its identity functors in both directions are linear on 1 and not linear. So (1.20) needs both
    categories Compatible;
  - M(1) = 0 forces every object to be zero (TensorAbelianEnvelopes 1.15, last clause);
  - for (2.3)–(2.10): ι empty, ι with one element, and the isomorphism that remains without strict additivity.
- **C10 (M3 and the library are compared only).** M3 (key OAI26RHE) is cited by printed number and page, never as a
  route: Proposition 4.11 (p. 314), Definition 5.2 (p. 488), Definition 5.64 (p. 535), the text after Theorem 5.65
  (p. 536), the proof of Proposition 8.35 (p. 849) and §8.7, its paragraph on limits in a fixed system (p. 857). The
  README cites the library (key OAI26lib) by file and declaration, never by line. Verified examples:
  - Linear/Defs.lean: `Sheet.Center`, `Sheet.Linear`, `Sheet.Compatible`, `Map.Linear`, `Map.SemiLinear`.
  - Linear/Tensor.lean: `UnitStable`, `unitCenter`, `unitCenter_one`, `Ob.sca_eq`, `Arr.smul_eq_unit`,
    `linearOfUnit`, `compatible_linearOfUnit`, `Map.mapUnit`, `Map.arr_sca_unit`, `Map.semiLinear_iff_unit`,
    `Map.linear_iff_unit`, `Map.pushLinear`, `Map.compatible_push`, `Map.linear_push`, `Map.reflect_compatible`,
    `Map.compatible_pull`.
  - Linear/Map.lean: `pullCenter`, `pullLinear`, `linear_pull`; Linear/Tower.lean: `Tower`, `restrictLinear`,
    `Tower.compatible`, `Tower.mapLinear`, `Arr.qsmul`; Linear/TensorComp.lean: `Tower.of_unit`, `mapUnit_comp`,
    `linear_comp_iff_left`, `linear_iff_unit_strict`.
  - Maps/Hom.lean: `hom`, `mapEnd`, `endEquiv`, `conjEnd`; Stack/Cols.lean: `cols`, `mtrx`, `row`, `col`,
    `tensorJoin`; Stack/Map.lean: `send`, `via`, `arr_lift`, `arr_mat`, `arr_compare`, `cut_stack_box`, `via_stack`.
- **C11 (the acceptance test).**
  - `Suggested.lean` states, with `sorry`:
    - the unit criterion (1.20), in its semilinear form;
    - the push (1.21) and the pull (1.22)(ii), in Prop form ("there is a linear structure with these scalars, it is
      Compatible, and F is linear for it");
    - G1, against pinned Mathlib alone;
    - G2(a) and (b), against pinned Mathlib alone, in Prop form.
  - It uses only the minimal definitions of a category with cuts, a strict symmetric tensor product, a map with a
    domain, Sym, Z(C), a linear structure, Compatible and semilinearity. These must agree with the Suggested.lean files
    of AbelianCategoriesWithLength, AbelianCategoriesWithLengthPartII and TensorAbelianEnvelopes once those exist.
  - No sorry'd data and no `set_option`.

## Final targets

C, D, E are small additive categories with cuts (AbelianCategoriesWithLength §1(a)), not assumed abelian; F : C → D
and G : D → E are maps with a domain (AbelianCategoriesWithLengthPartII §1(a)). A tensor product is that of
TensorAbelianEnvelopes (1.1). Locators are filed items. Every filed theorem is T1: the route written is complete from
Mathlib, the cited suppliers and earlier items, and the library proves each by a closed term (C10). Filed (1.1)–(1.5),
(2.1)–(2.5) are definitions. K, L are the filed fields; under G0 they are commutative rings.

1. **The centre and the scalars (1.1)–(1.7; with the Remark after (1.5)).**
   - Z(C) is the set of natural families z = (z_X), z_X : X → X, with z_X(U) ≤ U for every cut U of X (1.1). It is a
     commutative subring of `CategoryTheory.CatCenter` under the operations object by object, and each z ↦ z_X is a
     ring map Z(C) → End(X) (1.6).
   - A linear structure over K (1.2) is a ring map K → Z(C), written a ↦ (a_X); a·f = a_Y∘f = f∘a_X. Compatible (1.3)
     is a_(X⊗Y) = a_X ⊗ id_Y. σ-semilinear and linear maps (1.4), UnitStable (1.5) are as filed.
   - Last clause of 1.6 (C3; written here): a linear structure is exactly a Mathlib `CategoryTheory.Linear K` structure
     on C whose scalars keep cuts, through `Linear.toCatCenter` and `Linear.ofRingMorphism`.
   - (1.7): the rules of Mathlib's `CategoryTheory.Linear` hold; Hom(X, Y) is a K-module, End(X) and Z(C) are
     K-algebras.
   - Remark: over [subobjects], the condition on cuts in (1.1) follows from naturality.
2. **Homomorphism groups under maps (1.8).** f ↦ F(f) and f ↦ f^(l,m) are group homomorphisms compatible with
   composition, injective for F faithful, surjective for F full. End(X) → End(F(X)) and End(X_l) → End(Y_l) are ring
   maps, isomorphisms for F full and faithful. Conjugation by an isomorphism is a ring isomorphism.
3. **Linear and semilinear maps (1.9)–(1.11).**
   - A σ-semilinear F has F(a·f) = σ(a)·F(f) on Dom F and the same along links; G∘F is τσ-semilinear (1.9).
   - Linear means semilinear over the identity; linear maps give K-linear maps on Hom and K-algebra maps on End;
     composites and inclusions of classes P are linear (1.10).
   - Every map between categories linear over ℚ is linear over ℚ (1.11; generalised in 1.28).
4. **Pulling back (1.12), (1.13).** Let F be total, full, PP and reflect cuts (so faithful,
   AbelianCategoriesWithLengthPartII §5(b)). For z in Z(D) there is a unique F*z in Z(C) with F((F*z)_X) = z_(F(X)),
   and F* : Z(D) → Z(C) is a ring map compatible with links. For D linear over K, a ↦ F*(a) is a linear structure on
   C for which F is linear.
5. **Endomorphisms of the unit object (1.14)–(1.18).** Let C have a tensor product, a, b ∈ End(1).
   - a ⊗ f = f ⊗ a, a ⊗ b = a∘b, f∘(a ⊗ id_X) = a ⊗ f = (a ⊗ id_Y)∘f; End(1) is commutative (1.14; direct route, C6).
   - UnitStable holds over [subobjects] and over a rectangle structure (1.15).
   - Under UnitStable, a ↦ (a ⊗ id_X)_X is a ring map End(1) → Z(C) with value a at 1 (1.16).
   - If C is linear over K and Compatible, then a_X = a_1 ⊗ id_X, a_(X⊗Y) = id_X ⊗ a_Y, a·f = a_1 ⊗ f and
     (a·f) ⊗ g = a·(f ⊗ g) = f ⊗ (a·g); UnitStable is not assumed (1.17).
   - Last clause of 1.17 (C3; written here): for the monoidal structure of TensorAbelianEnvelopes 1.20, Compatible is
     equivalent to Mathlib's `MonoidalLinear K` (f = id gives the converse).
   - Under UnitStable, every ring map s : K → End(1) gives the Compatible linear structure a_X = s(a) ⊗ id_X, with
     a_1 = s(a) (1.18).
6. **The unit criterion (1.19), (1.20); headline (i).** Let F have Sym (TensorAbelianEnvelopes 4.6), and put
   F₁(a) = u∘F(a)∘u⁻¹ for a ∈ End(1_C).
   - F₁ is a ring map End(1_C) → End(1_D); F(a ⊗ f) = F₁(a) ⊗ F(f) on Dom F, and the same along links; under
     UnitStable on both sides F carries the central family of a to that of F₁(a); for C linear over K and Compatible,
     F(a_X) = F₁(a_1) ⊗ id_(F(X)) (1.19).
   - **Theorem (1.20).** Let C be linear over K and Compatible, D linear over L and Compatible, σ : K → L a ring map.
     F is σ-semilinear if and only if F₁(a_1) = σ(a)_1 for every a ∈ K; for L = K, F is linear if and only if
     F₁(a_1) = a_1 for every a. UnitStable is not assumed. The Check under 1.28 shows that both compatibility
     hypotheses are needed.
7. **The push (1.21); headline (ii).** Let F have Sym, C be linear over K, and D have UnitStable. Then
   a_Y = F₁(a_1) ⊗ id_Y is a linear structure over K on D, and it is Compatible, whether or not C is. If C is
   Compatible, F is linear for it.
8. **Reflection and pull (1.22); headline (iii).** Let F have Sym.
   - (i) If C and D are linear over K, F is linear, total and faithful, and D is Compatible, then C is Compatible
     (direct route, C6; comparison `CategoryTheory.MonoidalLinear.ofFaithful` through 1.17 and
     TensorAbelianEnvelopes 4.6).
   - (ii) If F is total, full, PP and reflects cuts, and D is linear over K and Compatible, the structure of (1.13) on
     C is Compatible.
9. **Restriction of scalars (1.23), (1.24).** For a ring map K → L, a ↦ a′ (under G0 any ring map; filed: an
   extension of fields):
   - a structure over L restricts to one over K;
   - Tower, (a′)_X = a_X, makes a′·f = a·f, carries Compatible from L to K, and makes maps linear over L linear over K;
   - for C Compatible over both, Tower holds as soon as it holds at the object 1.
10. **Composites and StrictMul (1.25)–(1.27).**
    - F₁(a)∘u = u∘F(a); (G∘F)₁ = G₁∘F₁ for the composite Sym of TensorAbelianEnvelopesPartII 1.3; F₁ = F on End(1)
      under StrictMul.
    - For C, D, E linear over K and Compatible and F linear, G∘F is linear if and only if G is (1.26).
    - Under StrictMul, F is linear if and only if F(a_1) = a_1 for every a (1.27).
11. **Scalars over ℚ (1.28, 1.29; written here, from the filed Check and device).**
    - **1.28.** Linear structures over ℚ are unique when they exist, and they are Compatible. Every map between
      categories linear over ℚ is linear over ℚ. These are (1.11) and the filed Check, in G3's form.
    - Check (filed, kept): the graded example over ℚ(i) shows that over a general field neither uniqueness nor
      compatibility holds, and that (1.20) needs both C and D Compatible.
    - **1.29, the ℚ-multiple.** For C that admits a linear structure over ℚ, q·f is the multiple of f by q for that
      structure, well defined by 1.28. If C is linear over K of characteristic zero, q·f = q′·f with q′ the image of
      q in K, by (1.23) and 1.28. The library's value for a C with no ℚ-structure is a Lean note (C7).
12. **Finite biproducts, powers and matrices (2.1)–(2.5).** Definitions as filed:
    - a biproduct over a finite set ι, with total, inclusions and projections satisfying the three relations; lifts,
      descents, diagonal and matrix arrows, boxes, comparisons (2.1);
    - the canonical biproduct, iterated along a chosen ordering (2.2);
    - the power X^ι and f^ι (2.3); for C linear over K, the arrow X^κ → X^ι of a matrix over K, rows and columns (2.4);
    - for C with a tensor product, the distributivity arrows and, with a rectangle structure, the image of U·V under
      them (2.5).
    - Under the comparison of AbelianCategoriesWithLength's C1, (2.1) is Mathlib's finite biproduct with its structure
      arrows (`CategoryTheory.Limits.Bicone`, `CategoryTheory.Limits.isBilimitOfTotal`).
13. **Finite sums under a map (2.6)–(2.10).**
    - A class P containing 0 and closed under ⊞ and isomorphisms contains the total of every biproduct with parts in
      P; if Dom F is closed under subobjects, T(s) ∈ Dom F if and only if all parts are (2.6).
    - F(Σ f_i) = Σ F(f_i) (2.7).
    - The image F(s) of a biproduct with parts in Dom F is a biproduct, compatible with reindexing (2.8).
    - F carries lifts, descents, diagonal and matrix arrows and comparisons to the same for F(s); a PP map carries
      boxes to boxes (2.9).
    - For strictly additive F, the image of the canonical biproduct of (X_i) is the canonical biproduct of (F(X_i)),
      with equal totals, inclusions and projections (2.10).
    - For total F the conditions on Dom F are void.

### General statements beside the filed ones (principle 3)

- **G0, rings in place of fields (a convention on the statements of Layer 1 and of (2.4); T1).**
  - *Statement.* The class (1.2) and every statement of Layer 1 and (2.4) is stated for commutative rings K, L and a
    ring map σ : K → L. The filed fields are the instance, and the ids stay. (1.23) and (1.24) are stated for any ring
    map K → L, L a K-algebra.
  - *Why.* No filed route divides by a scalar or uses a field axiom. The library's class asks `[Field K]` and uses no
    field axiom; its module docstring sends other rings to the centre. Mathlib's `CategoryTheory.Linear`,
    `Linear.toCatCenter` and `Linear.ofRingMorphism` are for rings. With G0, σ-semilinearity is linearity into D with
    the structure restricted along σ (1.23), so (1.9) is (1.10) after restriction.
  - *Unchanged.* 1.28 and the Check keep ℚ and ℚ(i) as stated. The consumers state their results for fields and are
    served by the instance.
- **G1, the unit criterion for Mathlib's monoidal functors (id 1.30; written here; T1).**
  - *Setting.* R is a commutative ring. C and D are Mathlib categories with `Preadditive`, `Linear R`,
    `MonoidalCategory`, `MonoidalPreadditive` and `MonoidalLinear R`. F : C ⥤ D has `F.Monoidal`. No braiding, no
    cuts, no strictness.
  - *Statement.* F is `Functor.Linear R` if and only if, for every r : R,
    `Functor.LaxMonoidal.ε F ≫ F.map (r • 𝟙 (𝟙_ C)) ≫ Functor.OplaxMonoidal.η F = r • 𝟙 (𝟙_ D)`.
  - *Why.* Neither library has it. The filed (1.20) is its form for strict symmetric tensor products on categories
    with cuts and maps with a domain, with σ = id; the semilinear form follows from G1 by G0. Only `smul_whiskerRight`
    of `MonoidalLinear` is used, on both sides.
  - *Route.* Forward: `Functor.Monoidal.ε_η`. Converse: in C, r • 𝟙 X = (λ_ X).inv ≫ (r • 𝟙 (𝟙_ C)) ▷ X ≫ (λ_ X).hom by
    `MonoidalLinear.smul_whiskerRight` and `MonoidalCategory.id_whiskerRight`. Apply F with
    `Functor.Monoidal.map_leftUnitor`, `map_leftUnitor_inv` and `map_whiskerRight`. The result is
    (λ_ (F X)).inv ≫ (r • 𝟙 (𝟙_ D)) ▷ F X ≫ (λ_ (F X)).hom = r • 𝟙 (F X) in D. Conclude by `Functor.linear_iff`.
- **G2, the scalar action of End(𝟙) and the push in Mathlib's monoidal categories (id 1.31; written here; T1).**
  - *Setting.* C is a Mathlib category with `Preadditive`, `MonoidalCategory` and `MonoidalPreadditive`; R is a
    commutative ring.
  - *Statement.*
    - (a) a ↦ ((λ_ X).inv ≫ a ▷ X ≫ (λ_ X).hom)_X is a ring map End(𝟙_ C) →+* `CatCenter C`, with component a at 𝟙_ C.
    - (b) For a ring map s : R →+* End(𝟙_ C), `Linear.ofRingMorphism` of the composite is an R-linear structure on C
      with r • 𝟙 (𝟙_ C) = s r. If C is braided, it is `MonoidalLinear R`.
    - (c) Push. Let F : C ⥤ D be additive with `F.Monoidal`, C R-linear and D braided. Then (b) with
      s(r) = ε ≫ F.map (r • 𝟙 (𝟙_ C)) ≫ η gives a `MonoidalLinear R` structure on D. If C is `MonoidalLinear R`, F is
      linear for it, by G1.
  - *Why.* Tau Ceti has the multiplicative part of (a) for weak symmetric tensor structures
    (`TauCeti.WeakSymmetricTensorStructure.unitEndAction`, a monoid map) and the agreement of left and right scalar
    actions in a braided category (`TauCeti.leftUnitor_inv_scalar_whiskerRight_leftUnitor_hom`). Neither library has
    the ring map (a), the linear structure (b) or the push (c). The filed (1.16), (1.18) and (1.21) are their forms on
    categories with cuts, where UnitStable is the extra condition that the families a ⊗ id keep cuts, and the
    symmetry of the strict tensor product supplies the braiding.
  - *Route.* (a) Naturality of λ; additivity by `MonoidalPreadditive.add_whiskerRight`; composites by
    `MonoidalCategory.comp_whiskerRight`; the value at 𝟙_ C by `unitors_equal` and `whiskerRight_id`. (b) The
    whiskering on the right is the coherence of λ with the associator, in any monoidal category. The whiskering on the
    left needs the left action to equal the right action at every object, which the cited Tau Ceti lemma gives for a
    braided C. (c) s is a ring map: F is additive and `Functor.Monoidal.η_ε` holds.
- **G3, uniqueness of scalars for rings with only one map to each ring (form of 1.28; T1).**
  - *Statement.* Let R be a commutative ring such that any two ring maps from R to a ring agree; this holds for ℚ,
    every localization of ℤ and every ℤ/n (Mathlib `RingHom.ext_rat`, `IsLocalization.ringHom_ext`,
    `RingHom.ext_zmod`). Then every map between categories linear over R is linear over R, a linear structure over R
    is unique if it exists, and it is Compatible.
  - *Why.* The filed (1.11) and the Check use only this property of ℚ. Mathlib's `Functor.ratLinear` is the ℚ case for
    preadditive categories. 1.28 states G3 with ℚ named; (1.11) stays as filed.
  - *Route.* For X in Dom F, a ↦ F(a_X) and a ↦ a_(F X) are ring maps R → End(F X). Uniqueness is the case of the
    identity of C. Compatible: a ↦ a_(X⊗Y) and a ↦ a_X ⊗ id_Y are ring maps R → End(X ⊗ Y).

## Suppliers

Each cited supplier statement was read where it stands (report, "Supplier contracts").

- **TensorAbelianEnvelopes (base; brief `packages/TensorAbelianEnvelopes/target.md`).** Its filed text has every item
  this filing cites, at the same number and with the stated content:
  - (1.1) the strict tensor product; its Mathlib comparison is item 1.20 of the brief (C4);
  - (1.6) rectangle structures, with M(1) the unit and (f ⊗ g)(U·V) = f(U)·g(V);
  - (1.14) the factorisations f ⊗ g = (f ⊗ 1)∘(1 ⊗ g) and c_(1,X) = 1_X;
  - (1.15) additivity in the second factor, and M(X ⊗ Y) = 0 when M(X) = 0;
  - (2.2) monotonicity of the product and (f ⊗ 1)(U·V) = f(U)·V;
  - (4.5)–(4.7) Sym, with the unit rule (u ⊗ 1)∘s_(1,X) = 1 and StrictMul; (4.9) the monoid of links with unit
    (1, 1, u), and transport respecting ⊗.
- **TensorAbelianEnvelopesPartII (brief on the board).** (1.3): u = u_G∘G(u_F) for the composite. That brief lists this
  part among its consumers for 1.3.
- **TensorAbelianEnvelopesPartVI (#45606, claimed; no brief).** (2.1): Hom(X, Y) is an abelian group, composition is
  bilinear, End(X) is a ring. Part VI cites nothing of this part, so there is no cycle.
- **AbelianCategoriesWithLength (design #46901; brief `packages/AbelianCategoriesWithLength/target.md`).** §1(a), (c);
  §2(f) (left and right inverses; images of composites); §3(f) (images of sums and of −f). All checked against its
  filed text.
- **AbelianCategoriesWithLengthPartII (design #46900; brief `packages/AbelianCategoriesWithLengthPartII/target.md`).**
  §1(a) maps and composites; §1(b) PP; §1(f) links and transport; §1(g) faithful, full, reflects cuts, Dom closed
  under subobjects, strictly additive; §5(b) a PP map that reflects cuts is faithful. All checked against its filed
  text.
- **Mathlib (pinned; all verified).**
  - Centre and linear structures: `CategoryTheory.CatCenter`, `CategoryTheory.CatCenter.app_add`,
    `CategoryTheory.Linear.toCatCenter`, `CategoryTheory.Linear.ofRingMorphism`, `CategoryTheory.Functor.linear_iff`,
    `CategoryTheory.Functor.linear_comp_iff_of_full_of_essSurj`, `CategoryTheory.Functor.ratLinear`,
    `CategoryTheory.Linear.inducedCategory`, `CategoryTheory.Linear.fullSubcategory`,
    `CategoryTheory.Localization.linear`, `CategoryTheory.Localization.functor_linear`,
    `CategoryTheory.Functor.mapAddHom`.
  - Monoidal: `CategoryTheory.MonoidalLinear`, `CategoryTheory.MonoidalLinear.ofFaithful`; for G1 and G2
    `CategoryTheory.Functor.LaxMonoidal.ε`, `CategoryTheory.Functor.OplaxMonoidal.η`,
    `CategoryTheory.Functor.Monoidal.ε_η`, `CategoryTheory.Functor.Monoidal.map_whiskerRight`,
    `CategoryTheory.Functor.Monoidal.map_leftUnitor`, `CategoryTheory.Functor.Monoidal.map_leftUnitor_inv`.
  - Biproducts: `CategoryTheory.Limits.Bicone`, `CategoryTheory.Limits.isBilimitOfTotal`,
    `CategoryTheory.Limits.IsBilimit.total`, `CategoryTheory.Limits.biproduct.matrix`, `CategoryTheory.Functor.map_sum`,
    `CategoryTheory.Functor.preservesFiniteBiproductsOfAdditive`, `CategoryTheory.leftDistributor`,
    `CategoryTheory.rightDistributor`.
  - For G3: `RingHom.ext_rat`, `IsLocalization.ringHom_ext`, `RingHom.ext_zmod`.
- **Tau Ceti (pinned; all verified).** `CategoryTheory.CatCenter.instCommRing` and `CategoryTheory.CatCenter.instAlgebra`
  (TauCeti/CategoryTheory/Center/Linear.lean); `TauCeti.scalar_comm`, `TauCeti.CirclesCommuteAt.map`,
  `TauCeti.leftUnitor_inv_scalar_whiskerRight_leftUnitor_hom` (TauCeti/CategoryTheory/Monoidal/Scalar.lean);
  `TauCeti.WeakSymmetricTensorStructure.unitEndAction` (TauCeti/CategoryTheory/Monoidal/WeakSymmetric.lean);
  `CategoryTheory.smul_tensorHom`, `CategoryTheory.tensorHom_smul` (TauCeti/CategoryTheory/Monoidal/Linear.lean; the
  last claim of (1.17) in Mathlib's setting, a comparison the filing does not name).
- **Comparisons only.** SheafTheoreticSmithTheory §5.6 (main); TensorTriangularGeometryDictionary §3.1 (main).
- **Additions.** The filing asks no supplier for an addition, and none is needed. G1–G3 are stated here.

## Consumers

Board targets that cite this part by item (each issue read as data; filed numbers, C1):
- **TensorAbelianEnvelopesPartVIII (#46113):** (1.2), (1.3), (1.7), (1.17); (2.1)–(2.3). Its classes [Linear K],
  [Compatible K]; copowers by vector spaces use (1.7) and (1.17).
- **FunctorsOnRankUltraproductsPartII (#46329):** (1.1)–(1.4), (1.6), (1.7), (1.9), (1.10), (1.17), (1.23), the
  device (1.29), the Check (1.28); (2.1), (2.2), (2.7)–(2.10) and the route of (2.10).
- **FunctorsOnRankUltraproductsPartIII (#46789):** (1.2), (1.4), (1.9), (1.10).
- **CoherentArithmeticCategoriesPartIV (#45715):** (2.1) (stacks, boxes, diagonal arrows, comparisons).
- Parts I–VI and the other board targets name this part only in their scope lines.
- **Uses named by filed §3:** the realization of arithmetic lattices in a category with a tensor product, matrix
  coordinates over number fields, functors on rank ultraproducts, slope laws of bundles and ultrafilter limits of
  bundles. **End goal named by the filing:** RankAndOrderOfVanishing, through the roadmaps on arithmetic categories with
  a degree.

## Sources

Every text below was read through the sources service; none is missing, and no references request was made.
`packages/TensorAbelianEnvelopesPartVII/sources.toml` records both keys (0 problems on `sources check`).

- **OAI26lib.** OpenAI, the formal library in the authors' repository openai/math at commit 25d68c0, folder
  lean/OAI/NumberTheory/BSD/RADCOM/Cat (Apache-2.0; licence class author-page, certified). Machine-written; read as
  text; cited by file and declaration name (C10).
  - Keyed by Linear/Tensor.lean. The other 14 files of the filed Source lines were read at the same commit:
    Linear/{Defs, Basic, Map, Tower, TensorComp}, Maps/Hom, Stack/{Defs, Canon, Basic, Box, Sum, Cols, Map, MapTotal}.
  - Every filed line range lands on the declarations it names, and no file has a `sorry` or an axiom.
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3), same repository and commit (author-page, certified). Not
  refereed; compared only (C10). Printed pages equal page positions. Locators: Proposition 4.11 (p. 314), Definition
  5.2 (p. 488), Definition 5.64 (p. 535), Theorem 5.65 and the text after it (p. 536), Proposition 8.35 with its proof
  (p. 849), §8.7 (p. 857).
- No book or paper is needed. The filed "written here" items (the Remark after (1.5), the comparisons of (1.2) and
  (1.3), the citations in (1.7), (1.14) and (1.22)(i), the Checks) and G0–G3 each have a complete route from Mathlib,
  Tau Ceti, the cited suppliers and earlier items (report, "Check of the filed mathematics").

## Risks

- **R1 (the bases are not designed; the order).** TensorAbelianEnvelopes and TensorAbelianEnvelopesPartII have briefs
  only; TensorAbelianEnvelopesPartVI is a claimed target; AbelianCategoriesWithLength and
  AbelianCategoriesWithLengthPartII have briefs but no design.
  - Their designs may renumber. This brief's citations are to their filed numbers, and the design re-checks them (C4).
  - Part VII must come after all five in the merge order. None of them is in the merge order yet.
  - Part VI is needed for its (2.1) only (C5). If its design is late, citing AbelianCategoriesWithLength §1(a) removes
    the dependency without changing any statement.
- **R2 (Suggested.lean has no pinned base).** Neither library has categories with cuts, maps with a domain or strict
  tensor products on them. The acceptance test restates minimal definitions (C11) that must match those of the bases'
  acceptance tests. G1 and G2 are the headlines stated against pinned Mathlib alone.
- **R3 (the Mathlib comparisons are the bases').** The last clauses of 1.6 and 1.17, the comparison in (1.22)(i) and
  the Compare paragraph need C read as a Mathlib preadditive category (AbelianCategoriesWithLength's C1) with the
  monoidal structure of TensorAbelianEnvelopes 1.20. If either design chooses another form, these become stated
  comparisons with that dependency named. C6 keeps every theorem of this part independent of them.
- **R4 (restating the library).** (1.7), (1.11), (1.22)(i), (2.7), (2.8) and the definitions (2.1), (2.2) lie on top of
  Mathlib facts. Writing them as new theory would plan them twice. C5 and C10 fix the form: the setting's version, with
  the citation.
- **R5 (encodings).** The device's default, the chosen ordering of (2.2), the Lean's F(s) for every s and its total
  arrows are encodings (C7).
- **R6 (homonyms).** "Centre" against Mathlib's Drinfeld centre, "linear" and "Compatible" against Mathlib's classes,
  "Tower", "stack", the order of lifts and descents in a matrix arrow, and three senses of "strict" (C8).
- **R7 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its
  own route, and they are cited as locators and for comparison. Both are legally readable on the authors'
  repository (Apache-2.0).
