Verdict: part-ii
Name: TensorAbelianEnvelopesPartIII
Base: TensorAbelianEnvelopes
Owner: none

# Tensor abelian envelopes, Part III: subquotient presentations and their intervals, induced arrows, flattening, lengths, sums and tensor products of presentations, tensoring as a map, the local length of a charge, and the flat quotient lemma

Filed as board issue #45603. It is Part III of an eight-part roadmap:
- Part I, TensorAbelianEnvelopes (#45601), and Part II, TensorAbelianEnvelopesPartII (#45602), are claimed
  targets with no brief, design or pull request yet;
- Parts IV–VIII (#45604, #45605, #45606, #45607, #46113) are open targets.

The design reads the whole filed text in `packages/TensorAbelianEnvelopesPartIII/filed.md`, which is the
specification. This brief records the verdict and binds the design to the conventions C1–C10, the general
statements G1–G2 and the risks below. The report (`reports/TARGET-TensorAbelianEnvelopesPartIII.md`) records the
searches and the check of the filed mathematics.

## Scope

**Why `part-ii`.** The part continues TensorAbelianEnvelopes in its own direction. Part I has strict symmetric
tensor products on additive categories with cuts, rectangle structures, flat objects, right exactness and
symmetric monoidal maps; Part II has composites, lifting along faithful functors and the extension theorem. This
part starts there and adds:
- subquotients presented by one mono and one epi, before the category is known to have kernels or cokernels;
- arrows, flattening, charges, lengths, sums, images under maps and tensor products of such presentations;
- tensoring by an object as a map, and the structural arrows of binary sums;
- maps that scale a length, the local length attached to a charge of any sign, and central factors;
- the flat quotient lemma and the closure properties of flat objects that follow from it.

It is not a new roadmap: every hypothesis is a structure of Part I or of AbelianCategoriesWithLength, and the
board convention for the later parts of a filed family (AbelianCategoriesWithLength Parts II–IV) is `part-ii` on
the family's Part I, even while that Part I is a claimed target.

**No duplicate.** Searched on main, in the 546 open roadmap pull requests, on the board and in the pinned Mathlib
and Tau Ceti (report, "Searches"). Nothing states presentations by a mono and an epi in an additive category with
cuts, their intervals, their tensor products, the local length of a charge, or the flat quotient lemma for a right
exact tensor product on a category with chosen subobjects. The nearest objects are comparisons, never owners:
- Tau Ceti `TauCeti.SubquotientPresentation` (TauCeti/CategoryTheory/Abelian/SubquotientPresentation.lean), the
  object of SpectralSequencesAndConvergence §1.1 on main. It lives in a Mathlib abelian category and is a pair
  B ≤ Z of subobjects with an isomorphism from the cokernel. It is the abelian case of Layer 1 (target 2) and is
  cited, not re-developed.
- For modules, Mathlib `LinearMap.lTensor_injective_of_exact_of_flat` and `LinearMap.ker_inf_smul_top_eq_smul_of_flat`,
  Tau Ceti `Function.Exact.flat_of_injective_of_surjective`, `Function.Exact.flat_left_of_injective_of_surjective`,
  `Module.Flat.of_exact_of_lTensor_quotient_injective` and `CategoryTheory.ShortComplex.ShortExact.modCat_flat_iff`,
  and NoncommutativeFlatness §2.6 (main) for modules over a preadditive category.
- Mathlib `CategoryTheory.ObjectProperty.Monoidal.flat` and `CategoryTheory.Abelian.HasFunctorialFlatResolution`
  (Mathlib/CategoryTheory/Abelian/Flat/Basic.lean) are definitions only; Mathlib proves no flat quotient lemma for
  monoidal categories. G1 states it there.

**No merge.** No open target or design plans these objects. The neighbours on the board cite this part by item and
none restates it:
- TensorAbelianEnvelopes Parts IV, VI and VIII build on Layers 1–3 and 5. Part VIII's finite direct sums of
  subquotients and kernel and cokernel lengths on intervals extend 2.7, 2.13, 2.15 and 2.17 to finite index sets.
- AbelianCategoriesWithLengthPartII (design #46900) owns local lengths. Its brief says explicitly that this part
  owns only the construction loc(q) of 5.5 and that its own G4 is the argument of 5.2.
- CoherentArithmeticCategories Parts II–V, PlacesAndFreshTilts, PositivePrimitiveCategoriesOfDiagrams and
  FunctorsOnRankUltraproductsPartIV cite items of this part (Consumers).
- TensorAbelianEnvelopes Part I §3(3.14) (crosses over a flat quotient) is a different statement about inverse
  images of U ◇ ker g; 5.9 here is the exchange identity. Neither restates the other.

**What this part owns.** Five layers, one per filed section, each named by its mathematics (C2):
- **Layer 1, presentations and their intervals (filed §1).** Presentations, validity, pull and push, the two ends,
  representation of elements, the standard presentations; the interval theorem 1.7 and its calculus; the abelian
  comparison (target 2).
- **Layer 2, arrows between presentations, flattening, lengths and sums (filed §2).** Spanning arrows and arrows
  lying under them, the induced arrow act and its image, kernel and exactness, same subquotients, flattening and its
  existence over a category with subobjects, charges and lengths of presentations, binary sums and graphs.
- **Layer 3, presentations under maps and tensor products of presentations (filed §3).** Images of presentations
  under maps exact in the middle and under PP maps, comparison arrows of sums, changing one object, the monoid of
  presentations under ⊗, validity, arrows, the two ends of a product, pull and push of products, a flat factor,
  distributivity, and the Remark on flattenings of products.
- **Layer 4, tensoring as a map and the structural arrows of sums (filed §4).** L_X and R_X as total maps, flat
  cylinders and the PP structure, the total-map reading of the cited statements (4.4, a citation item, C5), the
  exchange and associativity arrows of sums and the shear.
- **Layer 5, measured maps, strict charges, central factors and flat quotients (filed §5).** Maps measured by a
  charge and a constant, the strict part of a charge and the local length loc(q), central factors, the descent of a
  mono, the exchange identity, the flat quotient lemma and the closure properties of flat objects.

Filed "Use" states nothing. It names the consumers (Parts IV and VI, the collection's coherent categories and
reduction at a place) and belongs in the README's paragraph on consumers, never on a *Needs:* line.

**Boundaries.** Owned elsewhere and imported by name and item, never restated:
- AbelianCategoriesWithLength (Part I): additive categories with cuts, [subobjects], [quotients], [abelian], images
  and preimages, boxes, graphs, factorisation, the abelian case §3(g), charges, lengths, rd.
- AbelianCategoriesWithLengthPartII: maps, PP maps, exactness conditions, links, strict forms, local lengths with
  their strictness and completeness, preservation of charges along maps, transport along links (§5(e)).
- TensorAbelianEnvelopes (Part I): tensor products, rectangle structures, Flat, RightExact, Biexact, FlatRects,
  PureRects, EnoughFlat, kernels of tensor products of epis, symmetric monoidal maps and their links.
- TensorAbelianEnvelopesPartII: the rule for products of subobjects under a symmetric monoidal map (§1(1.4)).
- ContinuousRankLatticesAndFiltrationsPartIII: rel (here gap) and its triangle inequality.
- Not in this part: the abelian envelope (Part IV), strictification and free replacement (Part V), transport of
  lengths and distances on arrows (Part VI), linear structures (Part VII), finite sums and copowers (Part VIII).
- Nothing arithmetic enters. No hypothesis names a field, a degree, a bundle or a place.

### Conventions (binding on the design)

- **C1 (part-ii; ids frozen).** The roadmap is "TensorAbelianEnvelopes, Part III: subquotient presentations, the
  local length of a charge, and the flat quotient lemma".
  - The filed items are already numbered k.n inside §k. Item k.n of the design is filed (k.n), in Layer k, with its
    clauses and letters unchanged (3.6(a)–(c), 3.8(a), (b)). Ten board targets cite these numbers item by item,
    and four more name 5.10 (Consumers).
  - New items never renumber filed ones. Recommended: the abelian comparison is 1.11, G2 is 5.14, G1 is 5.15.
  - The Remark of §3 stays a remark under 3.11 (no consumer cites it by number).
- **C2 (layers from the mathematics).** Layers 1–5 as above.
  - Layer 2 needs Layer 1, and Layer 3 needs Layers 1–2.
  - Layers 4 and 5 use no earlier item of this part: §4 needs only the suppliers, and §5 needs only the suppliers
    (5.2 uses PP maps of AbelianCategoriesWithLengthPartII, not Layer 4).
  - No item cites a later one. Part IV and Part VI appear only in the consumers paragraph.
  - No layer or heading is named after the manuscript M3 or its sections.
- **C3 (citing suppliers that are board targets).** AbelianCategoriesWithLength, AbelianCategoriesWithLengthPartII
  (designs #46901, #46900, both available), TensorAbelianEnvelopes and TensorAbelianEnvelopesPartII (claimed targets)
  have no roadmap on main or in a pull request.
  - Cite them at their filed numbering. Every citation of this filing was checked against their filed texts and
    matches (Suppliers). Re-check each one when their designs land.
  - On *Needs:* lines and in Dependencies paragraphs write folder names (AbelianCategoriesWithLengthPartII §4(a),
    TensorAbelianEnvelopes 3.11), in the bare form that the section check accepts for board-only suppliers. Never
    write a roadmap name followed by a comma and a locator word ("…, Part II", "…, Theorem").
  - In prose, "Part I" and "Part II" alone mean TensorAbelianEnvelopes and TensorAbelianEnvelopesPartII, as filed.
- **C4 (the setting is the suppliers').** The category with cuts and its formal setting are those of
  AbelianCategoriesWithLength (its brief's C1, a Mathlib preadditive category with binary biproducts and a faithful
  functor to abelian groups being the recommended form). The tensor product is the strict one of
  TensorAbelianEnvelopes (1.1). This part fixes nothing of its own. Encodings stay out of statements:
  - statements are for cuts of the objects named; the Lean's reading of f(U) for a cut not below M(X) is a Lean note;
  - act_(s,t)(f) is stated only for spanning f (2.5), as existence and uniqueness; the library's zero default is an
    encoding;
  - validity is a condition on data, as filed; sums and products are formed on data.
- **C5 (citation items; no restatement).**
  - **4.4** is a citation item. It records that for a total map the conditions on domains are void, and points to
    AbelianCategoriesWithLengthPartII §1(a), (f), (g), §5(e), TensorAbelianEnvelopes §4(4.5)–(4.11) and
    TensorAbelianEnvelopesPartII §1(1.4). It restates none of them. Its id stays, because three consumers cite it.
  - **5.3** recalls AbelianCategoriesWithLengthPartII §4(a) by citation.
  - **5.2.** The first sentence and the equalities for q(M(F(X))), im, gap and d are AbelianCategoriesWithLengthPartII
    §4(c) for the charge len·c of 5.1. The reflection clause is that brief's G4, applied to the pair of charges
    (len·|c|, ±q), the sign that of c. The design writes them as corollaries with these citations. It owns 5.1.
  - **5.5** uses the definitions of AbelianCategoriesWithLengthPartII §4(a). It owns the construction loc(q).
  - **4.5, 4.6.** τ, α and sh_f are Mathlib's `CategoryTheory.Limits.biprod.braiding`,
    `CategoryTheory.Limits.biprod.associator` and `CategoryTheory.Biprod.unipotentUpper` (checked:
    `unipotentUpper r` is (x, y) ↦ (x, r(x) + y)). The rules for boxes and graphs under them are this part's. If
    AbelianCategoriesWithLength's design does not make C a Mathlib category, the identification becomes a
    comparison (R3).
- **C6 (notation and homonyms; the README says each once).**
  - d₁ is rd of AbelianCategoriesWithLength §4(d). gap_q(U, V) = q(U) − q(U ∩ V) equals q(U + V) − q(V) by
    modularity, which is rel of ContinuousRankLatticesAndFiltrationsPartIII §2.1 when q is a length. For a charge
    of any sign only the formula is used.
  - The filing writes (f, g) both for the arrow into a biproduct and for an arrow g lying under f. The design gives
    the second its own notation.
  - "Strict" has five senses: the strict tensor product (TensorAbelianEnvelopes (1.1)), strictness of a charge on a
    cut (5.3), a strict local length (AbelianCategoriesWithLengthPartII §4(a)), the strict forms of maps (its
    §1(g)), and StrictMul and StrictTag (TensorAbelianEnvelopes §4).
  - "Subquotient presentation" here is not Tau Ceti's `TauCeti.SubquotientPresentation` (target 2 relates them).
    Later parts say "slice" for the same object.
  - "Flat" is TensorAbelianEnvelopes (1.3), exact pairs kept on the right. For abelian symmetric C it agrees with
    Mathlib's `ObjectProperty.Monoidal.flat` (G1).
  - "Central" is TensorAbelianEnvelopes (1.2), apart from every object.
  - "Length" is a monotone real charge, not Mathlib's or Tau Ceti's `CategoryTheory.length`.
  - "Local length" is locality on cuts, not M3's local places.
  - Lean names of the roadmap avoid the library's names (`Sheet`, `Slice`, `Valid`, `Span`, `Over`, `Same`,
    `Flatten`, `act`, `Measured`, `FlatCylinder`, `loc`).
- **C7 (the Checks are kept).** The filed Checks are part of the specification, in the design's own words. All
  were re-verified (report):
  - the quotient of ℤ² by ℤ(1, 1) for the restrictions in 1.5;
  - B/A → D/A → D/B in 2.8;
  - the pairs of vector spaces with q = dim V − dim W in 5.4;
  - three illustrations with abelian groups and their ordinary tensor product: 2ℤ/4ℤ ⊂ ℤ/4 against ℤ/2 in 3.8,
    multiplication by 2 against ℤ/2 in 4.2, and 0 → ℤ → ℤ → ℤ/2 → 0 in 5.10.

  That tensor product is not strict, so the three illustrations are not instances of the definitions. The design
  marks them so, as filed, or restates them in `ModuleCat ℤ`, where they are instances of G1.
- **C8 (M3 is compared only).** The manuscript M3 (key OAI26RHE) is cited by printed number and page, never as a
  route: Definition 5.2 (p. 488), Definition 5.31 (p. 500), and the proof of Proposition 5.32 (pp. 500–501: shears
  of two copies; the tensor product of two intervals with upper end T₁ ⊗ T₂ and lower end B₁ ⊗ T₂ + T₁ ⊗ B₂). The
  routes are the filed ones.
- **C9 (Source lines become declaration names).** The README cites the library by file and declaration, never by
  line. Verified examples:
  - Slice/Lattice.lean: `pull_push'`, `push_pull`, `pull_le_pull_iff`, `push_le_iff`, `push_eq_bot_iff`,
    `mem_pull_iff`.
  - Slice/Tensor.lean: `Valid.mul_flat`, `hi_mul`, `lo_mul`, `push_mul_of_valid`, `pull_mul_of_valid`,
    `Flatten.mul_whole`.
  - LocLen/Charge.lean: `of_strictMonoOn`, `sup`, `map`, `comap_of_ker`, `loc`, `loc_completeOn`,
    `strict_of_shortExact`.
  - Tensor/EnoughFlat.lean: `Arr.Epi.mono_mul_tgt_iff`, `Arr.Epi.exchange_ker`, `ShortExact.mul_id_of_cover`,
    `ShortExact.mul_id_of_flat_tgt`, `ShortExact.id_mul_of_flat_tgt`, `Ob.Flat.of_tensor_mono`,
    `ShortExact.flat_left`, `ShortExact.flat_middle`, `Exact.mono_of_pair`, `ShortExact.flat_right_iff`.
- **C10 (the acceptance test).**
  - `Suggested.lean` states, with `sorry`:
    - the flat quotient lemma (target 13);
    - the interval theorem (target 1);
    - existence and uniqueness of the induced arrow (target 3);
    - the lower end of a product (3.8(b));
    - the local length of a charge (target 11, in Prop form);
    - G1, against pinned Mathlib alone.
  - It uses only the minimal definitions of a category with cuts, a strict tensor product, Flat, RightExact,
    EnoughFlat and a presentation. These must agree with the Suggested.lean files of AbelianCategoriesWithLength
    and TensorAbelianEnvelopes once those exist.
  - No sorry'd data. The order isomorphism of 1.7 is stated as pull being an order embedding onto the interval.
    loc(q) is stated as "the strict cuts and q satisfy the axioms of a local length".

## Final targets

C is a small additive category with cuts (AbelianCategoriesWithLength §1(a)), not assumed abelian. A class
([subobjects], [quotients], [abelian], RightExact, …) is assumed only where named. Locators are filed items.
Every filed theorem is T1: the route written is complete from Mathlib, the cited suppliers and earlier items. The
library proves each by a closed term (C9). Filed 1.1–1.4, 2.1–2.4, 3.1, 3.5, 4.2 and 5.1 are definitions (5.3
recalls one).

1. **The interval of a subquotient (1.7; with 1.5, 1.6, 1.8–1.10).** Let s = (H ← N → Q, i, p) be valid: i is
   mono and p is epi. Put pull(V) = i(p⁻¹(V)), push(U) = p(i⁻¹(U)), lo = i(ker p) and hi = im i.
   - V ↦ pull(V) is an isomorphism of ordered sets, hence of lattices, from the cuts of Q onto
     {U : lo ≤ U ≤ hi}, with inverse push.
   - pull(push(U)) = (U ∩ hi) + lo for every cut U of H.
   - push(U + U′) = push U + push U′ when U′ ≤ hi, and push(U ∩ U′) = push U ∩ push U′ when lo ≤ U′. The
     quotient of ℤ² by ℤ(1, 1) shows that both restrictions are needed.
   - The element form 1.9 holds, and the standard presentations of 1.4 are valid with the ends of 1.10.
2. **The abelian case of Layer 1 (written here; id 1.11).** Let C be [abelian], with the Mathlib abelian structure
   of AbelianCategoriesWithLength §3(g).
   - A valid s gives `TauCeti.SubquotientPresentation H Q` with B = lo s, Z = hi s and projection p, by
     `TauCeti.SubquotientPresentation.ofEpi`, since i⁻¹(lo s) = ker p.
   - Every such presentation arises so (`ofEpi_π`). Two valid presentations give the same one exactly when they
     are the same subquotient (2.2), by `ext` and 1.9.
   - pull, the isomorphism of 1.7, act (2.5) and flattening (2.10), (2.12) correspond to `preimage`, `orderIso`,
     `mapInduced` (by `mapInduced_unique`) and `trans` (by `trans_B`, `trans_Z`, `π_trans`).
   - For modules, 1.7 is Mathlib `Submodule.comapMkQRelIso` composed with `Submodule.MapSubtype.orderIso`
     (comparison only).
3. **Induced arrows (2.5–2.9).** For valid s, t and f : H_s → H_t:
   - f maps lo s into lo t and hi s into hi t exactly when some g : Q_s → Q_t lies under f; then g is unique, and it
     is characterised by "x ~_s y implies f(x) ~_t g(y)".
   - The formulas 2.7 hold for g(V), g⁻¹(W), im g and ker g, with the criteria for mono, epi, zero and iso.
   - For one host (2.8), A ≤ B ≤ D gives the short exact pair B/A → D/A → D/B. Over [abelian] C, every valid s is
     isomorphic to H_s[lo s, hi s].
   - "Same subquotient" is an equivalence relation that preserves all of this (2.9).
4. **Flattening (2.10–2.12).**
   - If u flattens s, t, then pull_u = pull_s ∘ pull_t and push_u = push_t ∘ push_s.
   - Flattenings are unique up to same subquotient, functorial in pairs, and associative.
   - 2.11 gives the criterion for partial flattenings.
   - Over [subobjects], a flattening s;t exists whenever Q_s = H_t. For lo s ≤ lo u ≤ hi u ≤ hi s on one host,
     u flattens s and some t.
5. **Charges and lengths of presentations (2.13–2.16).** For a charge q, not assumed monotone, and valid s:
   - q(pull_s V) = q(V) + q(lo s);
   - q(push_s U) = gap_q(U, lo s) for U ≤ hi s;
   - with a length: rk Q_s = len(hi s) − len(lo s), and pull_s keeps d₁;
   - pull_s and push_s are 1-Lipschitz for d₁, for every s;
   - len g = gap(f(hi s), lo t) for g under f;
   - |rk Q_s − rk Q_t| ≤ d₁(hi s, hi t) + d₁(lo s, lo t).
6. **Sums (2.17, 2.18).** s ⊞ t is valid with pull, push, lo, hi computed summandwise. Spanning arrows, same
   subquotients and flattenings are stable under ⊞. For g under f, push_(s⊞t)(Γ_f) = Γ_g.
7. **Presentations under maps (3.1–3.4).** Let F be a map (AbelianCategoriesWithLengthPartII §1(a)).
   - If F is exact in the middle, F carries valid presentations, pairs and same subquotients to the same.
   - If F is PP, F commutes with pull, push and the ends, and carries flattenings to flattenings.
   - The comparison arrows of sums form a pair, and strict maps carry the standard presentations to the standard
     ones.
   - Changing one object by a mono, an epi or an iso behaves as in 3.4.
8. **Tensor products of presentations (3.5–3.11).** The presentations form a monoid under ⊗, with unit ⟨1⟩.
   - Validity (3.6): s ⊗ t is valid if (a) C is RightExact and H_s, N_t are flat; (b) one factor is ⟨X⟩ with X
     flat; or (c) C is Biexact.
   - Pairs, the symmetry, same subquotients and partial flattenings are stable under ⊗ when the products are valid
     (3.7).
   - **The two ends (3.8).** With a rectangle structure, hi(s ⊗ t) = hi s · hi t. With [subobjects] and RightExact,
     for valid s, t, lo(s ⊗ t) = lo s · hi t + hi s · lo t, even when s ⊗ t is not valid.
   - Pull and push of products (3.9), a flat factor (3.10) and distributivity (3.11) hold.
   - The Remark: with Biexact, u ⊗ u′ is a partial flattening of s ⊗ s′, t ⊗ t′, and a full one exactly when
     lo(s ⊗ s′) ≤ hi(u ⊗ u′).
9. **Tensoring as a map; structural arrows of sums (4.1–4.6).**
   - L_X = X ⊗ − and R_X = − ⊗ X are total maps, exact in the middle when X is flat.
   - X has flat cylinders (4.2) when C has FlatRects, or C has [subobjects] and X is flat. Then L_X and R_X are PP,
     with actions U ↦ M(X)·U and U ↦ U·M(X). The ℤ/2 illustration shows that the third identity of 4.2 fails for
     a non-flat X.
   - 4.4 is the citation item of C5.
   - τ and α carry boxes to boxes, and τ carries Γ_f to Γ_(f⁻¹) for an iso f.
   - The shear sh_f has inverse sh_(−f), carries M(X) ⊞ 0 onto Γ_f, and is natural in squares.
10. **Measured maps (5.1, 5.2).** U ↦ len(U)·c is a charge.
    - A PP map measured by (q, c) carries rk, len f, gap and d₁ to q, im, gap_q and d_q, multiplied by c.
    - With len strictly monotone and c ≠ 0, it reflects cuts. With (len, 1), it preserves lengths.
    - The design's form follows C5.
11. **The local length of a charge (5.4–5.6).** Let q be a charge, not assumed monotone. Say q is strict on U when
    it is strictly increasing on the cuts below U.
    - The cuts on which q is strict contain 0 and are closed under smaller cuts, joins and images.
    - q is strict on f⁻¹(W) when it is strict on W and on ker f. The vector-space Check shows that the condition on
      ker f is needed.
    - With them, q is a strict local length loc(q) (AbelianCategoriesWithLengthPartII §4(a)), whose values, gaps and
      distances are those of q. loc(q) is complete on U exactly when q is.
    - For a short exact A → B → D, q is strict on M(B) exactly when it is strict on M(A) and on M(D).
12. **Central factors (5.7).** If the source and the target of f are central, then f ⊗ g = g ⊗ f.
    - For Z central, c_(Z⊗X,Y) = 1_Z ⊗ c_(X,Y) = c_(X,Z⊗Y).
    - With a rectangle structure, U·V = V·U for U ≤ M(Z).
13. **The flat quotient lemma (5.10, a headline of the roadmap; with 5.8 and 5.9).** Let C have [subobjects] and a
    RightExact tensor product, and use its unique rectangle structure (TensorAbelianEnvelopes (2.5)). Let
    f : A → B, g : B → D be short exact with D flat.
    - If p : P → Y is epi and P is flat, then (f ⊗ 1_Y, g ⊗ 1_Y) is short exact.
    - With EnoughFlat this holds for every Y, and (1_Y ⊗ f, 1_Y ⊗ g) is short exact as well.
    - For the step from P to Y it is enough that f ⊗ 1_P is mono.
    - Supporting items:
      - (5.8) descent: if f ⊗ 1_P is mono and p is epi, then f ⊗ 1_Y is mono exactly when
        im f·M(P) ∩ M(B)·ker p = im f·ker p; likewise in mirror form.
      - (5.9) exchange: for g epi with D flat, ker g·M(Y) ∩ M(B)·V = ker g·V.
    - The illustration 0 → ℤ → ℤ → ℤ/2 → 0, Y = ℤ/2, shows that D flat is needed.
14. **Closure properties of flat objects (5.11–5.13).**
    - If B is flat and f ⊗ 1_Y is mono for every Y, then A is flat.
    - With EnoughFlat, in a short exact A → B → D with D flat, A is flat exactly when B is. So flat objects are
      closed under extensions and under kernels of epis between flat objects.
    - With [quotients] and B flat: if f ⊗ 1_Y is mono for every Y, then D is flat; with EnoughFlat the converse
      holds too.
    - 5.12 isolates a step that uses no tensor product: if (f, g) is exact, v∘f is mono and k∘v = w∘g with w mono,
      then v is mono.

### General statements beside the filed ones (principle 3)

- **G1, the flat quotient lemma in Mathlib's monoidal abelian categories (id 5.15; written here; T1).**
  - *Setting.* A is a Mathlib abelian category with `MonoidalCategory`, `SymmetricCategory` and
    `MonoidalPreadditive`, such that `tensorLeft X` preserves finite colimits for every X. Flat means
    `ObjectProperty.Monoidal.flat`.
  - *Statement.* Let S be a `ShortComplex A` with `S.ShortExact` and S.X₃ flat.
    - (a) If some epi P ⟶ Y has flat source, then `(S.map (tensorRight Y)).ShortExact` and
      `(S.map (tensorLeft Y)).ShortExact`.
    - (b) If every object is the target of an epi from a flat object (for instance under
      `Abelian.HasFunctorialFlatResolution A`), then (a) holds for every Y, and S.X₁ is flat exactly when S.X₂ is.
    - (c) If S.X₂ is flat and S.f ▷ Y is mono for every Y, then S.X₁ and S.X₃ are flat. Under the hypothesis of (b),
      S.X₃ is flat exactly when S.f ▷ Y is mono for every Y.
  - *Why.* The filed lemma lives in categories with cuts and a strict tensor product. Mathlib's monoidal abelian
    categories are neither, and Mathlib has the notion of a flat object (and of functorial flat resolutions) but no
    theorem about it. G1 is the same mathematics at the library's generality: no cuts and no strictness. The
    module comparisons of the filed Compare line then sit in one setting (`ModuleCat R`). That `Module.Flat R M` is
    `ObjectProperty.Monoidal.flat` in `ModuleCat R` is not claimed here.
  - *Route.*
    - Right exactness gives exactness in the middle and the epi on the right.
    - For the mono, take K′ = ker(P ⟶ Y) and apply the snake lemma (Mathlib
      `CategoryTheory.ShortComplex.SnakeInput`) to the rows K′ ⊗ S (exact, epi on the right) and P ⊗ S (short
      exact, P flat), with the vertical arrows K′ ⊗ X → P ⊗ X. Their cokernels are Y ⊗ S, by right exactness, and
      the kernel on the right, ker(K′ ⊗ X₃ → P ⊗ X₃), is 0 because X₃ is flat. So Y ⊗ X₁ → Y ⊗ X₂ is mono. The
      other side follows by the symmetry.
    - For (b) and (c) use the filed routes of 5.11–5.13 with subobjects of A. A right exact additive functor that
      keeps monos is exact by `CategoryTheory.Functor.preservesFiniteLimits_tfae`.
  - *Relation to the filed lemma.* The filed 5.10 needs only [subobjects], not [abelian], so it stays a target with
    its own route. Over [abelian] C with its strict tensor product, it is also the case of G1 given by
    AbelianCategoriesWithLength §3(g) and the comparison of TensorAbelianEnvelopes (1.1) with `MonoidalCategory`.
- **G2, the strict part of a modular function on a modular lattice (id 5.14; T1).**
  - *Statement.* Let L be a modular lattice with ⊥, and q : L → ℝ modular: q(a ⊔ b) + q(a ⊓ b) = q(a) + q(b),
    with no monotonicity. Call q strict on u when it is strictly monotone on the elements below u. Then:
    - q is strict on ⊥, and if it is strict on u it is strict on every v ≤ u;
    - if u ≤ v, q is strict on u, and q is strictly increasing on [u, v], then q is strict on v;
    - if q is strict on u and on v, it is strict on u ⊔ v;
    - so these u form an order ideal (Mathlib `Order.Ideal`).
  - *Why.* The filed routes of the first four clauses of 5.4 use only lattice modularity and the modularity of q
    (the cuts of C form a modular lattice, AbelianCategoriesWithLength §1(d)). Those clauses are the cut-lattice
    case of G2. The image and preimage clauses of 5.4 stay statements about C.
  - *Route.* The filed one, word for word, with x ↦ x ⊓ u for the join clause.

## Suppliers

Each cited supplier statement was read where it stands (report, "Supplier contracts").

- **TensorAbelianEnvelopes (Part I; board target #45601, claimed; base).** Its filed text (issue body, read as data)
  has every item this filing cites, at the same number and with the stated content:
  - §1: (1.1) the strict tensor product, with its comparison to Mathlib's `MonoidalCategory`, `SymmetricCategory`
    and `MonoidalPreadditive`; (1.2) apart and central; (1.3) Flat; (1.4) RightExact; (1.5) Biexact; (1.6) rectangle
    structures; (1.7) FlatRects; (1.8) PureRects; (1.13) δ, δ′; (1.14) interchange and the second hexagon; (1.15)
    additivity; (1.17) arrows between apart objects commute.
  - §2: (2.1) naturality of δ; (2.2) the first rules, among them im(f ⊗ g) = im f·im g; (2.5) existence and
    uniqueness of the rectangle structure over [subobjects] with RightExact; (2.6); (2.7).
  - §3: (3.1) transfer of exactness; (3.2) flat objects keep monos, epis and exact pairs; (3.3); (3.5) EnoughFlat;
    (3.6) the mono test for flatness; (3.8); (3.11) kernels of tensor products of epis.
  - §4: (4.5)–(4.11), symmetric monoidal maps, links, StrictMul and tags.
- **TensorAbelianEnvelopesPartII (board target #45602, claimed).** §1(1.4): Rect for symmetric monoidal PP maps.
- **AbelianCategoriesWithLength (design #46901; brief `packages/AbelianCategoriesWithLength/target.md`).** §1(a)–(d);
  §2(a)–(h) (the rules of images); §3(a) matrices, §3(b) boxes, §3(c) graphs, §3(d) factorisation, §3(g) the abelian
  case; §4(a)–(e) (charges, lengths, rd, Lipschitz bounds). All checked against its filed text.
- **AbelianCategoriesWithLengthPartII (design #46900; brief `packages/AbelianCategoriesWithLengthPartII/target.md`).**
  §1(a)–(d), (f), (g); §4(a) (local lengths, strict and complete); §4(c) with its G4 (preservation and reflection
  from charges); §5(e) (subobjects, quotients and subquotients along links). All checked against its filed text.
- **ContinuousRankLatticesAndFiltrationsPartIII (open PR #7443; merge order 7).** Conventions (isotone valuations,
  rel); §2.1(b), (c), (d): rel ≥ 0 and rel(a, b) = val(a ⊔ b) − val(b), val(a) − val(b) = rel(a, b) − rel(b, a),
  and the triangle inequality. Verified at the pull request's head.
- **Comparisons only.** SpectralSequencesAndConvergence §1.1 (main), with Tau Ceti `TauCeti.SubquotientPresentation`
  and its `ofEpi`, `ofEpi_π`, `ext`, `preimage`, `orderIso`, `mapInduced`, `mapInduced_unique`, `trans`, `trans_B`,
  `trans_Z` and `π_trans`. NoncommutativeFlatness §2.6 (main).
- **Mathlib (pinned; all verified).**
  - Biproducts: `CategoryTheory.Limits.biprod.braiding`, `CategoryTheory.Limits.biprod.associator`,
    `CategoryTheory.Biprod.unipotentUpper`.
  - For G1: `CategoryTheory.ObjectProperty.Monoidal.flat`, `CategoryTheory.Abelian.HasFunctorialFlatResolution`,
    `CategoryTheory.MonoidalPreadditive` (with `tensorLeft_additive`, `tensorRight_additive`),
    `CategoryTheory.SymmetricCategory`, `CategoryTheory.ShortComplex.ShortExact`,
    `CategoryTheory.ShortComplex.SnakeInput`, `CategoryTheory.Functor.preservesFiniteLimits_tfae`.
  - For G2: `IsModularLattice`, `StrictMonoOn`, `Order.Ideal`.
  - Comparisons: `Submodule.comapMkQRelIso`, `Submodule.MapSubtype.orderIso`,
    `LinearMap.lTensor_injective_of_exact_of_flat`, `LinearMap.ker_inf_smul_top_eq_smul_of_flat`.
- **Tau Ceti (pinned; all verified).**
  - Comparisons: `Function.Exact.flat_of_injective_of_surjective`,
    `Function.Exact.flat_left_of_injective_of_surjective` and `Module.Flat.of_exact_of_lTensor_quotient_injective`
    (TauCeti/RingTheory/Flat/Extensions.lean); `CategoryTheory.ShortComplex.ShortExact.modCat_flat_iff`
    (TauCeti/CategoryTheory/Preadditive/ModCat/Flat/ShortExact.lean). The filing calls the third "the library's";
    it is Tau Ceti's, not Mathlib's.
  - For target 2: `TauCeti.SubquotientPresentation`.
- **Additions.** The filing asks no supplier for an addition, and none is needed. G1, G2 and the abelian comparison
  are stated here.

## Consumers

Board targets that cite this part by item (each issue read as data; filed numbers, C1):
- **TensorAbelianEnvelopes:**
  - Part IV (#45604): 1.1, 1.2, 1.7; 2.1, 2.5, 2.7, 2.10, 2.12, 2.13, 2.17; 3.2, 3.6(a), 3.7, 3.8. It presents
    the envelope's objects as valid presentations and extends charges by 1.7 and 2.13.
  - Part VI (#45606): 1.1, 2.1, 4.5, 5.3–5.5.
  - Part VIII (#46113): 1.1, 1.2, 1.7; 2.1, 2.2, 2.4–2.7, 2.13, 2.15.
  - Parts I, II, V and VII name 5.10 only as a headline of the family.
- **CoherentArithmeticCategories:**
  - Part II (#45713): 4.4, 4.5;
  - Part III (#45714): 4.1, 4.2, 5.7, 5.9, 5.10 (the collection's bundles are flat; the library's
    C03/Coh/Tensor.lean `shortExact_mul`, `exchange`);
  - Part IV (#45715): §§1–3, with 1.1, 1.2, 1.4, 1.6, 1.10, 2.1–2.3, 2.7–2.12, 2.17, 3.4–3.6, 3.8, 4.5, 4.6;
  - Part V (#45716): 1.1, 1.5, 1.10, 2.1, 2.7, 2.10, 2.12–2.14, 2.17, 3.6, 3.8, 3.9, 4.5, 4.6.
- **PlacesAndFreshTilts (#45870):** 4.3, 5.7, 5.10 (reduction at a place; the library's C03/Loc/Red.lean
  `shortExact_redArr`).
- **PositivePrimitiveCategoriesOfDiagrams (#46074):** 2.1, 2.5.
- **FunctorsOnRankUltraproductsPartIV (#47031):** §§1–3, with 2.5, 2.6, 2.8–2.13, 2.17, 3.2, 3.4, 3.6, 4.4.
- **End goal named by the filing:** RankAndOrderOfVanishing, through the roadmaps on arithmetic categories with a
  degree.

## Sources

Every text below was read through the sources service; none is missing, and no references request was made.
`packages/TensorAbelianEnvelopesPartIII/sources.toml` records both keys (0 problems on `sources check`).

- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3).
  - Where: the authors' repository openai/math at commit 25d68c0, Apache-2.0, licence class author-page,
    certified. The same file and key as in AbelianCategoriesWithLength and its parts.
  - Not refereed; compared only (C8). Printed pages equal page positions.
  - Locators: Definition 5.2 (p. 488); Definition 5.31 (p. 500); Proposition 5.32 with its proof (pp. 500–501).
- **OAI26lib.** OpenAI, the formal library in the same repository at the same commit, folder
  lean/OAI/NumberTheory/BSD/RADCOM (author-page, certified). It is read as text, cited by file and declaration name
  (C9), and machine-written.
  - The key file is Cat/Tensor/EnoughFlat.lean. The other 22 files of the filed Source lines and of the "Use"
    paragraph were read: Cat/Slice (11 files), Cat/Tensor/{Functors, Central}, Cat/Maps/{TotalSub, TotalTensor},
    Cat/Structural/{Plus, Shear}, Cat/Action/{Measured, ByLeft}, Cat/LocLen/Charge, C03/Coh/Tensor and C03/Loc/Red.
  - Every filed line range lands on the declarations it names, and no file has a `sorry` or an axiom.
- No book or paper is needed. The filed "written here" items (the Remark of §3, the abelian case of §1, the
  citations of §4, the Checks) and G1, G2 each have a complete route from Mathlib, Tau Ceti, the cited suppliers
  and earlier items (report, "Check of the filed mathematics").

## Risks

- **R1 (the bases are not designed).** TensorAbelianEnvelopes and TensorAbelianEnvelopesPartII are claimed targets.
  AbelianCategoriesWithLength and AbelianCategoriesWithLengthPartII have briefs but no design.
  - Their designs may renumber. This brief's citations are to their filed numbers, and the design re-checks them
    (C3).
  - Part III must be placed after all four, and after ContinuousRankLatticesAndFiltrationsPartIII (position 7), in
    the merge order. None of the four is in the merge order yet.
- **R2 (Suggested.lean has no pinned base).** Neither library has categories with cuts or strict tensor products on
  them. The acceptance test restates minimal definitions (C10) that must match those of the two bases' acceptance
  tests. G1 is the one headline stated against pinned Mathlib alone.
- **R3 (the Mathlib structure is the base's).**
  - Target 2 needs AbelianCategoriesWithLength §3(g) to provide a Mathlib `Abelian` instance on [abelian] C by a
    definition, since `TauCeti.SubquotientPresentation` takes `[Abelian C]`.
  - 4.5 and 4.6 need C to be a Mathlib category with `HasBinaryBiproducts`.
  - If that design chooses the library's one-group form or a Prop-only §3(g), these become stated comparisons with
    that dependency named.
- **R4 (restating suppliers).** 4.4, 5.2, 5.3 and 5.5 lie on top of AbelianCategoriesWithLengthPartII §§1, 4, 5 and
  TensorAbelianEnvelopes §4. Writing them in full would plan those items twice. C5 fixes what this part owns.
- **R5 (encodings).** The library's total arrows, its zero default for act, values of f on cuts outside M(X) and
  the separation of data from validity are encodings (C4).
- **R6 (homonyms).** "Strict" (five senses), "subquotient presentation" against Tau Ceti's, "flat" against
  Mathlib's, "length", "local", and the overloaded pair notation (C6).
- **R7 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each has
  its own route, and they are cited as locators and for comparison. Both are legally readable on the authors'
  repository (Apache-2.0).
