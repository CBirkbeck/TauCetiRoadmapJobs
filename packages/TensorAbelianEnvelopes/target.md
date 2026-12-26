Verdict: design
Name: TensorAbelianEnvelopes
Base: none
Owner: none

# Tensor abelian envelopes, Part I: strict symmetric tensor products on additive categories with cuts, products of subobjects, flatness and exactness in each factor, product lengths and symmetric monoidal maps

## Scope

This is a new roadmap. It is Part I of an eight-part family. Parts II–VIII are their own board targets (#45602–#45607,
#46113, all available). By the board's convention for families, they become Part II–VIII roadmaps
(TensorAbelianEnvelopesPartII, …, TensorAbelianEnvelopesPartVIII) on this base. The filed text
(`packages/TensorAbelianEnvelopes/filed.md`) is the specification. The design reads all of it. The report
(`reports/TARGET-TensorAbelianEnvelopes.md`) records the searches and the check of the filed mathematics.

**Why `design`.** No roadmap on main, no open roadmap pull request, no board package and neither pinned library states
any of these for additive categories with cuts (report, "Searches"):
- a strict symmetric biadditive tensor product;
- a product of subobjects ("rectangle structure");
- flat objects, right exactness or biexactness as conditions on such a category;
- product lengths, or symmetric monoidal maps with links.

This part is not a Part II of AbelianCategoriesWithLength. That roadmap is a four-part family of its own (#45546–#45549),
and its briefs assign tensor products and symmetric monoidal maps to this roadmap. This part consumes AbelianCategoriesWithLength
§§1–4 and AbelianCategoriesWithLengthPartII §1, and restates none of them.

**No merge.** I compared the target with every open target and design on the board by mathematical object. The issue
bodies were read as data. Every neighbour cites this Part I by its filed item numbers and restates none of it:
- the later parts II–VIII (#45602–#45607, #46113);
- CoherentArithmeticCategories I–V (#45712–#45716);
- OppositeLengthCategories (#45683);
- PlacesAndFreshTilts I, II (#45870, #45871);
- ProjectionValuedMeasuresOnRankedRingsPartII (#46053);
- PositivePrimitiveCategoriesOfDiagrams (#46074);
- FunctorsOnRankUltraproducts I–IV (#46266, #46329, #46789, #47031);
- TensorCompatibleDegreeExtensions (#46285);
- RecordingOnMatchedPairs I, II (#46392, #46393).

So they are consumers. TensorCompatibleDegreeExtensions has its own "rectangles" x ⊠ y = (x ⊗ B) ⊓ (A ⊗ y), but in
lattices with an action, and it cites (1.6), (1.8) here as the counterpart. TensorAbelianEnvelopesPartVIII (1.4) states
for any biproduct diagram what (2.1) here states for the chosen biproduct, and cites (2.1).

**Not a merge with the like-named roadmaps in open pull requests.** These are comparisons only (report):
- UniversalAbelianTensorFactorizations (#6766): the free abelian hull of an additive functor, on Mathlib's categories.
- DeligneAbelianEnvelopesAndTensorIdeals (#6828): the abelian envelope of Deligne's Rep(S_d).
- TannakaDualityForStacks (#7182): flat objects of abelian tensor categories, for tame functors.
- BoundedTensorHomotopyCategories (#6828): biexact abelian tensor categories.

All four work in Mathlib's non-strict monoidal categories, and none has cuts. The first two touch the topic of Part IV
(the abelian envelope), not this part. Part IV's triage must compare them.

**What this part owns.** Four layers, one per filed section, each named by its mathematics. The order is forced: §2 needs
§1; the rectangle items of §3 need §2; §4 needs (3.10) and (3.16).
- **Layer 1, strict symmetric tensor products and their classes (filed §1).** The definitions (1.1)–(1.13): tensor
  product, apart and central objects, flat, RightExact, Biexact, rectangle structure, FlatRects, PureRects, StrictZero,
  tags, invertible objects and crosses, colourings, and the distributivity arrows. The calculus (1.14)–(1.19), and the
  comparison of (1.1) with Mathlib (moved to 1.20, C3).
- **Layer 2, products of subobjects (filed §2).** Distributivity (2.1), the first rules (2.2), rectangles from templates
  (2.3), uniqueness (2.4), the existence criterion (2.5), and the rules under FlatRects (2.6) and PureRects (2.7).
- **Layer 3, exactness, flatness and kernels of tensor products (filed §3).** Transfer of exactness, flat objects, the
  implications between the classes, the exact forms of facts (a) and (b), flat and pure rectangles from biexactness,
  crosses, and lengths as a test of exactness. Then the general statements G1 and G3 (3.17–3.19).
- **Layer 4, product lengths and symmetric monoidal maps (filed §4).** ProductLength and its consequences. Splits, Sym,
  Rect, StrictMul, StrictTag, Strict and monoidal transformations, with the comparisons (4.6), (4.8). The strict monoid
  of links, tags along maps, and the criterion (4.12).

Filed §5 states nothing. It belongs in the README's paragraph on consumers.

**Boundaries.** Imported by name and section, never restated:
- AbelianCategoriesWithLength (board target #45546), the first part of that family:
  - additive categories with cuts, [subobjects], [quotients], [abelian], the lattice of cuts (§1);
  - images, preimages, exactness (§2);
  - matrices, boxes and factorisation (§3);
  - charges, lengths, rel and rd, ranked categories (§4).
- AbelianCategoriesWithLengthPartII (board target #45547): maps, PP maps, the action on cuts, links, the strict forms and
  transformations (§1(a), (b), (f)–(h)).
- Mathlib: monoids, lattices, monoidal, braided and symmetric categories, monoidal functors and transformations, exactness
  in abelian categories.
- Not in this part, as filed: composites of symmetric monoidal maps, lifting along a faithful functor and the extension
  theorem (Part II); subquotient presentations and the flat quotient lemma (Part III); the abelian envelope (Part IV);
  strictification and free replacement (Part V); distances on arrows and simulations (Part VI); linear structures
  (Part VII); finite index sets, biproduct diagrams and copowers (Part VIII).

### Constraints for the design

- **C1, the formal setting is AbelianCategoriesWithLength's.** That roadmap's brief (its C1) fixes the setting for every
  consumer: a Mathlib category with a faithful additive functor to abelian groups (recommended), or the source's
  one-group form.
  - (1.1) is stated in whichever form it fixes. "The set of all arrows" is the type of all arrows with total
    composition and addition, as AbelianCategoriesWithLength §1(d) defines them.
  - Every hypothesis on ends is "the ends match" (filed Conventions).
  - Strictness means equalities of objects: (X ⊗ Y) ⊗ Z = X ⊗ (Y ⊗ Z) and 1 ⊗ X = X = X ⊗ 1.
  - "Small" (filed: Type 1) and the monoid I of (4.5) (filed: Type 1) follow the universe form that AbelianCategoriesWithLength
    adopts. Its G2 asks for every universe.
- **C2, the ids are the filed item numbers.** Filed (n.m) becomes item n.m of Layer n. About twenty-five board targets
  cite them by these numbers (report, "Consumers"). The most cited are (1.1) (in 21 targets), (1.6) (21), (2.2) (14),
  (4.6), (4.7), (4.9), (1.14) and (1.8).
  - New items take the next free number in their layer: 1.20, 3.17, 3.18, 3.19.
  - Filed items are never renumbered, and their filed letters stay.
- **C3, one cycle inside Layer 1, broken by moving a comparison down.** The comparison in (1.1) (the rules are those of
  Mathlib's `MonoidalCategory`, `SymmetricCategory` and `MonoidalPreadditive`) uses (1.14) (the second hexagon) and (1.15)
  (additivity in the second factor). Both of those need (1.1). As one item this is a cycle 1.1 → 1.14 → 1.1.
  - The design keeps (1.1) as the definition, with a one-line pointer.
  - It states the comparison as 1.20, after (1.19).
  - The comparisons of (4.6) and (4.8) then cite 1.20. PositivePrimitiveCategoriesOfDiagrams cites "(1.1), where the
    comparison … is written"; the pointer keeps that citation true.
- **C4, citing the suppliers.**
  - Translate the filed "AbelianCategoriesWithLength Part I §n(x)" to "AbelianCategoriesWithLength §n(x)", and
    "AbelianCategoriesWithLength Part II §1(x)" to "AbelianCategoriesWithLengthPartII §1(x)". Written literally, the
    filed second form would point into Part I.
  - Never write a roadmap name followed by a comma and a locator word ("Part", "Theorem", "p.").
  - Both suppliers are board-only, neither on main nor in an open pull request. While that lasts, their citations in
    Needs lines and Dependencies paragraphs take the bare form ("AbelianCategoriesWithLength 2.4; AbelianCategoriesWithLength
    3.2"). Prose keeps §.
  - Cite them at their filed numbering, which the filed text here matches item by item (report). Re-check every citation
    against their designs when those exist. AbelianCategoriesWithLengthPartII's brief recommends filed §1 → its item 1.1.
  - Write AbelianCategoriesWithLength's names rel and rd for the filed gap and d₁ in (4.3), (4.4), and mention the old
    names once.
- **C5, references inside the family.** The filed "Part N" is TensorAbelianEnvelopesPartN. Every reference to Parts II–VIII
  is forward and stays prose, never on a Needs line: Scope, §5, and the filed headline list. The filed §2 Compare refers
  ahead to (3.9) and (4.4); it is prose too.
- **C6, the Checks are kept, in the design's own words.** The filed Checks are part of the specification:
  - M(1) = 0 forces every object to be zero;
  - the bounds by one X and one Y in (1.7), (1.8);
  - ℤ/4 with 2ℤ/4ℤ in (2.5): U·V = 0 although U ⊗ V ≠ 0, and PureRects fails;
  - f = g : ℤ → ℤ/2 in (3.11);
  - multiplication by 2 with ℤ/2 in (3.12) and (3.6);
  - all objects zero, and the rank over ℚ for finitely generated abelian groups, in (4.4).

  The abelian-group examples use the usual, non-strict tensor product of abelian groups. They stay prose checks of each
  hypothesis. They are not Lean statements: stating them in the strict setting needs a strict model, which is Part V's
  free replacement.
- **C7, the acceptance test.** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - (2.5) as existence of a rectangle structure (`Nonempty`) under [subobjects] exactly when tensor products of epis
    are epi, and (2.4) as `Subsingleton`;
  - (2.6) with (3.9): under [subobjects] and a rectangle structure, FlatRects ⟺ Biexact;
  - (3.10);
  - (3.6) and (3.11), the exact forms of facts (b) and (a);
  - (4.4);
  - 1.20 in Prop form: there is a `MonoidalCategory` structure on C with tensor ⊗, associators and unitors `eqToIso`
    of the equalities of objects, and whiskerings f ⊗ 1, 1 ⊗ f, carrying a `SymmetricCategory` with braiding c and
    satisfying `MonoidalPreadditive`;
  - G1 (3.17, 3.18), which needs only pinned Mathlib.

  The definitions of AbelianCategoriesWithLength that these need come from that roadmap's `Suggested.lean`, restated
  with identical bodies or imported, as its design decides. Do not invent a second form. If it is not yet merged, keep
  G1 and state the rest against a minimal restatement, marked as such.
- **C8, names.** The source library's names are `Tensor`, `RightExact`, `Biexact`, `Rectangle`, `FlatRects`,
  `PureRects`, `StrictZero`, `Tag`, `Splits`, `Sym`, `Rect`, `StrictMul`, `StrictTag`, `Strict`, `ProductLength`,
  `Trans.Monoidal` and `StrictData` (OAI26lib).
  - The README may use the filed words as names of the conditions.
  - Lean declarations of the roadmap avoid the source's names and live in the roadmap's namespace.
  - "Strict" has three senses here: strict tensor products, strict lengths (ranked) and the strict forms of maps
    (AbelianCategoriesWithLengthPartII §1(g)). Say which sense each occurrence carries.
  - "Length" is AbelianCategoriesWithLength's real length, not Mathlib's `CategoryTheory.length`.
- **C9, M3 is compared only.** OAI26RHE is cited by printed number and page, never as a route:
  - Definition 5.2 (p. 488), in §§1, 3, 4, 5;
  - Theorem 5.39 and Definition 5.40 (p. 507), and the rectangle R(X, Y) in the proof of Theorem 5.39 (p. 515), in §2.

  The routes are the filed ones.
- **C10, further comparisons the design should add** (verified in pinned Mathlib and Tau Ceti; report):
  - (2.1) with Mathlib's `CategoryTheory.leftDistributor` and `CategoryTheory.rightDistributor` and their coherence
    lemmas `leftDistributor_assoc`, `rightDistributor_assoc` and `leftDistributor_rightDistributor_assoc`;
  - (1.15) with `CategoryTheory.MonoidalPreadditive.tensor_add`, `add_tensor`, `zero_tensor` and `tensor_zero`;
  - (3.3) with Tau Ceti's `TauCeti.epi_tensorHom`, `TauCeti.epi_whiskerLeft`, `TauCeti.mono_whiskerLeft` and
    `TauCeti.tensorLeft_preservesMonomorphisms`;
  - (1.5) with `TauCeti.ExactStructure.IsMonoidal` (a biexact tensor product for an exact structure).

## Final targets

C is an additive category with cuts (AbelianCategoriesWithLength §1(a)), with a tensor product where one is named. The
classes a statement assumes are written in brackets, as filed. Every item is T1: the route written is complete from Mathlib,
the cited sections of the suppliers and earlier items. Locators are the filed item numbers (C2) and the source files of
OAI26lib (C8).

1. **Strict symmetric tensor products and their calculus (filed (1.1)–(1.19); Tensor/Defs, Basic, Wt, Extra, Structural/Defs).**
   - The definitions (1.1)–(1.13) as filed.
   - The calculus:
     - (1.14): interchange, c an isomorphism, the second hexagon, c_(1,X) = 1_X = c_(X,1), Yang–Baxter;
     - (1.15): biadditivity, and M(X ⊗ Y) = 0 when one factor has M = 0;
     - (1.16): tensor products of isomorphisms;
     - (1.17): apartness and central objects;
     - (1.18): under [abelian] and StrictZero, X ⊗ 0 = 0 = 0 ⊗ X as objects, so the objects form a monoid with zero;
     - (1.19): colourings.
2. **Comparison with Mathlib's symmetric monoidal preadditive categories (filed in (1.1); item 1.20, C3).**
   - The data and rules of (1.1) are a `MonoidalCategory` on C with identity associators and unitors (the equalities of
     objects, as `eqToIso`), whiskerings f ⊗ 1, 1 ⊗ f, a `SymmetricCategory` with braiding c, and `MonoidalPreadditive`.
   - Conversely, such a structure with those associators and unitors gives a tensor product (1.1).
   - Under the comparison, (1.14)'s unit identities and last identity are `CategoryTheory.braiding_tensorUnit_left`,
     `CategoryTheory.braiding_tensorUnit_right` and `CategoryTheory.BraidedCategory.yang_baxter`.
3. **Rectangles: existence, uniqueness and templates (filed (2.1)–(2.5), a headline; Tensor/Plus, Rectangle, RectTemplate, Reg).**
   - Distributivity (2.1) with its coherence identities. The first rules (2.2), among them im(f ⊗ g) = im f·im g.
   - Every template extends to a rectangle structure (2.3).
   - Two rectangle structures agreeing on pairs of cuts below single objects are equal, and under [subobjects] any two are
     equal (2.4).
   - (2.5): under [subobjects], a rectangle structure exists exactly when f ⊗ g is epi for all epis f, g. It is then
     U·V = im(i_U ⊗ i_V), and it exists under [subobjects] and RightExact.
4. **Flat and pure rectangles (filed (2.6), (2.7), (3.9), (3.10), a headline; Tensor/Rectangle, Reg).**
   - FlatRects gives the second-variable rules, the kernel formulas ker(f ⊗ 1_Y) = ker f·M(Y) and finite meets, and implies
     Biexact (2.6).
   - Under [subobjects] with a rectangle structure, Biexact implies FlatRects (3.9). So the two are equivalent there.
   - FlatRects with [quotients] implies PureRects (3.10).
   - PureRects gives U·V ∩ U′·V′ = (U ∩ U′)·(V ∩ V′) and (f ⊗ g)⁻¹(U·V) = ker(f ⊗ g) + f⁻¹(U)·g⁻¹(V) (2.7).
5. **Exactness and flat objects (filed (3.1)–(3.5), (3.7); Tensor/Exact, Reg).**
   - Transfer of exactness along squares (3.1).
   - Flat objects preserve exact pairs, monos, epis and short exact pairs on both sides (3.2).
   - Biexact implies RightExact and keeps monos; RightExact makes tensor products of epis epi (3.3).
   - Closure of flatness (3.4) under 1, ⊗, retracts, isomorphisms, symmetry, zero objects, tags and ⊞ (both directions).
   - EnoughFlat (3.5), and the tests (3.7).
6. **Fact (b), exact form (filed (3.6), a headline; Tensor/Exact).** Under [subobjects] and RightExact, X is flat exactly
   when f ⊗ 1_X is mono for every mono f.
7. **Fact (a), exact form (filed (3.8), (3.11), (3.12), a headline; Tensor/Reg, Cross, EpiKernel).**
   - Under [subobjects], RightExact and the (unique) rectangle structure, for epis f : X → X′ and g : Y → Y′:
     ker(f ⊗ g) = ker f·M(Y) + M(X)·ker g = ker f ◇ ker g. Also the formulas for ker(f ⊗ 1_Z) and (f ⊗ 1_Z)⁻¹(U·V).
   - Under [subobjects] and Biexact the same holds for arbitrary f, g (3.12).
   - (3.8): flat Y gives the kernel, inverse-image and meet rules for − ⊗ 1_Y.
8. **Crosses (filed (3.13)–(3.15); Tensor/Cross).**
   - The calculus of U ◇ V (3.13).
   - Crosses over a flat quotient (3.14).
   - Under PureRects alone, (f ⊗ g)⁻¹(U₁ ◇ V₁) = f⁻¹(U₁) ◇ g⁻¹(V₁) and ker(f ⊗ g) = ker f ◇ ker g for arbitrary f, g
     (3.15). The route uses the modular-lattice lemma written in the filing.
9. **Lengths as a test (filed (3.16); Length/Biexact).** For C ranked (AbelianCategoriesWithLength §4(a), (d)):
   - (i) g∘f = 0 and rk Y ≤ len f + len g give exactness;
   - (ii) len(f ⊗ 1_X) = c·len f for all f makes X flat;
   - (iii) len(f ⊗ g) = len f·len g for all f, g makes C Biexact.
10. **Product lengths (filed (4.1)–(4.4), a headline; Length/ProductDefs, Product).**
    - ProductLength (4.1), with its form from lengths of arrows under [subobjects].
    - rk(X ⊗ Y) = rk X·rk Y and len(f ⊗ g) = len f·len g (4.2).
    - rel and rd scale by len W (4.3).
    - (4.4): ProductLength with a strict length implies Biexact and FlatRects without [subobjects], and PureRects with
      [quotients].
11. **Symmetric monoidal maps (filed (4.5)–(4.8); Maps/Sym).**
    - The definitions Splits (4.5), Sym (4.6), Rect, StrictMul, StrictTag and Strict (4.7), and monoidal transformations
      (4.8).
    - The comparisons (written here). On the full monoidal subcategory Dom F (`CategoryTheory.ObjectProperty.fullMonoidalSubcategory`):
      - Sym is a `CategoryTheory.Functor.OplaxMonoidal` structure with η = u and δ = s.
      - `CategoryTheory.Functor.Monoidal.ofOplaxMonoidal` turns it into a monoidal functor with unit u⁻¹ and
        multiplication s⁻¹.
      - The second rule of (4.6) makes that functor `CategoryTheory.Functor.Braided`.
      - (4.8) is `CategoryTheory.NatTrans.IsMonoidal` for these structures.
12. **Links and strict maps (filed (4.9)–(4.12); Maps/Tensor, StrictBuilder).**
    - Links form a monoid that transport respects, with commutation for apart objects (4.9). The criteria in the setting
      with less structure are part of (4.9).
    - Consequences of StrictMul (4.10).
    - Tags along maps (4.11).
    - The criterion (4.12) for a strict symmetric monoidal structure from F(1) = 1, F(f ⊗ g) = F(f) ⊗ F(g) and
      F(c) = c.

General statements (principle 3), each a final target beside the filed ones, which stay as filed:

- **G1, facts (a) and (b) for Mathlib's abelian monoidal categories (items 3.17, 3.18).** The filing states the two facts
  "in ordinary words" for abelian categories with a symmetric right exact tensor product. It proves only their forms
  (3.11) and (3.6), and those need a strict symmetric tensor product. A Mathlib abelian monoidal category is not strict.
  The general statements need no strictness and no symmetry. Let C be a Mathlib `Abelian` category with a
  `MonoidalCategory` and `MonoidalPreadditive` structure, with `tensorLeft Z` and `tensorRight Z` preserving finite
  colimits for every Z.
  - 3.17: for epimorphisms f : X ⟶ X′ and g : Y ⟶ Y′, `kernelSubobject (f ⊗ₘ g)` is the join of
    `imageSubobject (kernel.ι f ▷ Y)` and `imageSubobject (X ◁ kernel.ι g)`.
  - 3.18: for every X, `tensorRight X` preserves finite limits exactly when it preserves monomorphisms. Likewise
    `tensorLeft X`.
  - *Route.* 3.17 is the route of (3.11) written in Mathlib's subobject lattices:
    - f ⊗ g = (X′ ◁ g) ∘ (f ▷ Y);
    - right exactness of `tensorRight Y` gives `kernelSubobject (f ▷ Y)` = `imageSubobject (kernel.ι f ▷ Y)`;
    - `imageSubobject (X′ ◁ kernel.ι g)` is the direct image under f ▷ Y of `imageSubobject (X ◁ kernel.ι g)`, by the
      interchange law and f ▷ K epi;
    - the pullback along f ▷ Y of a direct image adds the kernel.

    3.18 combines (1)⇔(4) of `CategoryTheory.Functor.preservesFiniteColimits_tfae` with (1)⇔(4) of
    `CategoryTheory.Functor.exact_tfae`: right exact and mono-preserving gives short exact to short exact, hence finite
    limits.
  - *Searched.* Neither library has 3.17. Mathlib has it only for modules (`TensorProduct.map_ker`). Tau Ceti's
    `CategoryTheory/Monoidal/Tor` computes Tor₁ as a kernel, which is another statement. 3.18 is not stated as one lemma
    (report).
  - G1 can be stated in `Suggested.lean` against pinned Mathlib alone (C7).
- **G2, tags with any set of labels.** The real numbers in (1.10) serve only as labels: only r ≠ s is used.
  - Define tags over an arbitrary label type Λ. (1.10) is the case Λ = ℝ, which the consumers cite and which stays as filed.
  - (1.12), (1.19), the tag clause of (3.4), StrictTag in (4.7) and (4.11) hold for every Λ, by the filed routes
    unchanged.
- **G3, the classes against Mathlib's exactness (item 3.19, written here).** Let C be [abelian], with the Mathlib abelian
  structure of AbelianCategoriesWithLength §3(g) and the monoidal structure of 1.20. Then:
  - X is flat (1.3) exactly when `tensorRight X` preserves finite limits and finite colimits;
  - C is RightExact (1.4) exactly when every `tensorRight X` preserves finite colimits;
  - C is Biexact (1.5) exactly when every `tensorRight X` preserves finite limits and colimits.

  *Route.* By AbelianCategoriesWithLength §3(g), (f, g) is exact in the cut sense exactly when
  `imageSubobject f = kernelSubobject g`. That is Mathlib's exactness (`CategoryTheory.ShortComplex.exact_iff_image_eq_kernel`).
  Then (1.4) is condition (2) of `CategoryTheory.Functor.preservesFiniteColimits_tfae`, and (1.3) is condition (2) of
  `CategoryTheory.Functor.exact_tfae`. With G3, the filed claim that (3.11) and (3.6) are the "exact forms" of facts (a)
  and (b) becomes a theorem for strict abelian C: they are G1 there. If AbelianCategoriesWithLength §3(g) is designed
  without the exactness clause, the design states the identification of exact pairs here as part of 3.19.

## Suppliers

The filing asks no supplier for an addition. Every cited supplier statement was read where it stands, in the filed text of
the supplier (report, "Supplier contracts").

- **AbelianCategoriesWithLength** (board target #45546, a triage brief, no design yet; not in the merge order). It must
  precede this roadmap. The filed citations match its filed text:
  - §1(a)–(d): the definition, ker, im, mono, epi, exact pairs, the classes [subobjects], [quotients], [abelian], the
    lattice of cuts with (d)(i) modularity and (d)(ii) components;
  - §2(a)–(f): adjunction, composition, the image–preimage identities, the restricted rules, mono and epi with
    cancellation;
  - §3(a), (b) with (b)(iv): matrices (f, g), [f, g], f ⊞ g, boxes, and their images and kernels;
  - §3(d): factorisation;
  - §3(g): the abelian case, for G3;
  - §4(a), (d): charges, rel, lengths, ranked;
  - §4(b)(ii): rel_c(f(U), V) = rel_c(U, f⁻¹(V)), used in (4.4).
- **AbelianCategoriesWithLengthPartII** (board target #45547, a part-ii brief; not in the merge order). It must precede
  this roadmap. §1(a) maps on a domain Dom F; (b) PP maps and the action on cuts; (f) links and transport; (g) strictly
  additive, strict on subobjects and on quotients; (h) transformations. All match its filed §1.
- **Mathlib** (pinned; every name verified):
  - `CategoryTheory.MonoidalCategory`, `CategoryTheory.SymmetricCategory`, `CategoryTheory.MonoidalPreadditive` (with
    `tensor_add`, `add_tensor`, `zero_tensor`, `tensor_zero`);
  - `CategoryTheory.braiding_tensorUnit_left`, `CategoryTheory.braiding_tensorUnit_right`,
    `CategoryTheory.BraidedCategory.yang_baxter`;
  - `CategoryTheory.leftDistributor`, `CategoryTheory.rightDistributor` and their `_assoc` lemmas;
  - `CategoryTheory.Functor.OplaxMonoidal`, `CategoryTheory.Functor.Monoidal`,
    `CategoryTheory.Functor.Monoidal.ofOplaxMonoidal`, `CategoryTheory.Functor.Braided`,
    `CategoryTheory.NatTrans.IsMonoidal`, `CategoryTheory.ObjectProperty.fullMonoidalSubcategory`;
  - `CategoryTheory.Functor.preservesFiniteColimits_tfae`, `CategoryTheory.Functor.exact_tfae`,
    `CategoryTheory.ShortComplex.exact_iff_image_eq_kernel`, `kernelSubobject`, `imageSubobject`, `Subobject.exists`,
    `Subobject.pullback`;
  - for comparison: `TensorProduct.map_ker`, `Module.Flat.iff_rTensor_exact`,
    `Module.Flat.iff_rTensor_preserves_injective_linearMap`.
- **Tau Ceti** (pinned):
  - for G1: `CategoryTheory.Subobject.isModularLattice` (through AbelianCategoriesWithLength §3(g));
  - for comparison: `TauCeti.epi_tensorHom`, `TauCeti.epi_whiskerLeft`, `TauCeti.epi_whiskerRight`,
    `TauCeti.mono_whiskerLeft`, `TauCeti.tensorLeft_preservesMonomorphisms`, `TauCeti.ExactStructure.IsMonoidal`.
- **NoncommutativeFlatness** (on main): §2.2, condition 4. Over an essentially small preadditive category, flatness of a
  module is tested by − ⊗ F preserving monomorphisms. A comparison for (3.6) only, never on a Needs line.

## Consumers

Board targets that cite this part by its filed item numbers (issue bodies read as data; the counts are in the report):
- **The family:** TensorAbelianEnvelopesPartII–PartVIII (#45602–#45607, #46113). Part II cites §§1, 2, 4, chiefly
  (1.1), (1.6), (4.5)–(4.11). Part III cites §§1–4, chiefly (2.2), (3.2), (3.11). Part IV cites §§1–4 with (4.12).
  Part V cites (1.9), (1.10), (1.14), (4.5)–(4.11). Part VI cites §§1, 4. Part VII cites §§1, 2, 4. Part VIII cites
  (1.1), (1.6), (1.14)–(1.17), (2.1), (2.2), (2.7), (4.1), (4.2).
- **CoherentArithmeticCategories I–V** (#45712–#45716): the definition and strictification of coherent categories use
  Biexact, right exactness (3.3), EnoughFlat, rectangle structures, StrictZero, tags, ProductLength, Sym and the strict
  forms (4.7).
- **OppositeLengthCategories** (#45683): the tensor product is kept in the opposite (§§1–4).
- **PlacesAndFreshTilts I, II** (#45870, #45871): §§1–3, with (1.9), (2.3)–(2.6).
- **ProjectionValuedMeasuresOnRankedRingsPartII** (#46053): §1.
- **PositivePrimitiveCategoriesOfDiagrams** (#46074): (1.1)–(1.8), §4, (4.10).
- **FunctorsOnRankUltraproducts I–IV** (#46266, #46329, #46789, #47031): (1.1), (1.5), (1.6), (2.5), (3.16), (4.5)–(4.12).
- **TensorCompatibleDegreeExtensions** (#46285): (1.1), (1.6), (1.8), (4.1), (4.3), as counterparts of its carpets.
- **RecordingOnMatchedPairs I, II** (#46392, #46393): (1.1), (1.6)–(1.8), (2.2), (2.6), (3.9), (3.10), (3.15), (4.1),
  (4.2).
- **End goal named by the filing:** RankAndOrderOfVanishing (open pull request), through CoherentArithmeticCategories
  and the degree roadmaps.

## Sources

Every text below was read through the sources service; none is missing.

- **OAI26lib**: OpenAI, the formal library of the openai/math repository, at commit 25d68c0. Apache-2.0, licence class
  author-page, certified.
  - Restated: lean/OAI/NumberTheory/BSD/RADCOM/Cat: Tensor/{Defs, Basic, Wt, Extra, Plus, Rectangle, RectTemplate, Reg,
    Exact, Cross, EpiKernel}, Structural/Defs, Length/{Biexact, ProductDefs, Product}, Maps/{Sym, Tensor, StrictBuilder}.
  - Machine-written and unrefereed; consulted as text for definitions and routes, never built.
  - The filed Source line ranges were checked against the files at that commit (report). The README cites files and
    declaration names, never line ranges.
  - Same key as in the collection's other packages.
- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19, 2026
  edition (M3). Same repository and commit, author-page, certified. Printed pages equal page positions. Compared only:
  - §5.1 with Definition 5.2 "Coherent arithmetic category" (p. 488);
  - Theorem 5.39 "Extension of the degree" and Definition 5.40 "Cylinders for the right action" (p. 507);
  - the rectangle R(X, Y) = X_cyl ∩ Y_cyl in the proof of Theorem 5.39 (p. 515).
- Roadmaps: AbelianCategoriesWithLength and AbelianCategoriesWithLengthPartII at their filed texts and triage briefs on the
  board; NoncommutativeFlatness on main (§2.2).
- No book or paper is needed. The written-here items are the comparisons 1.20, (4.6), (4.8), G1–G3, the routes and the
  Checks. Each has a complete route from Mathlib, the cited supplier sections and earlier items (report, "Check of the
  filed mathematics").

## Risks

- **R1, the formal setting is fixed elsewhere (C1).** (1.1) needs a monoid on objects and on all arrows, and strictness as
  equalities of objects. Both depend on how AbelianCategoriesWithLength states a category with cuts. That has no design
  yet. A setting chosen there without the type of all arrows, or without a Mathlib category on C, would force (1.1),
  1.20 and G3 to be restated. The design states (1.1) on that roadmap's brief (its C1, recommended form) and records the
  dependency in its Conventions.
- **R2, both suppliers are board-only and outside the merge order.** AbelianCategoriesWithLength and
  AbelianCategoriesWithLengthPartII have triage briefs but no design. Their numbering may change. The section check reads
  neither, so their citations take the bare form while that lasts (C4). The placement before this roadmap is the
  intake's task.
- **R3, the cycle of (1.1) (C3).** Leaving the comparison inside (1.1) gives a section-level cycle with (1.14), (1.15).
  Moving it to 1.20 keeps every consumer's citation of (1.1).
- **R4, Suggested.lean without a pinned base (C7).** Neither library has additive categories with cuts. The acceptance
  test needs AbelianCategoriesWithLength's definitions in that roadmap's form. G1 is the one headline stated against
  pinned Mathlib alone.
- **R5, examples in a non-strict category (C6).** The Checks use the usual tensor product of abelian groups. This is not
  strict, and the category of all abelian groups is not small. Stated as Lean examples, they would need Part V's free
  replacement, which is later in the family. They stay prose.
- **R6, sources.** The library and M3 are machine-written and unrefereed. No statement here rests on them: each has its
  own route, and they are cited for comparison and as locators. All are legally readable (Apache-2.0, on the authors'
  repository). No text is missing.
