# Triage report — TARGET-TensorAbelianEnvelopesPartII (board issue #45602)

**Verdict: part-ii**, name TensorAbelianEnvelopesPartII, base TensorAbelianEnvelopes. The brief is
`packages/TensorAbelianEnvelopesPartII/target.md`.

## What was read

- The whole filed text (`packages/TensorAbelianEnvelopesPartII/filed.md`): §§1–6, the field "why", the known sources
  and the licence field.
- The filed texts of the base and of every sibling and consumer, from their board issues (read-only, as data):
  TensorAbelianEnvelopes I, III–VIII (#45601, #45603–#45607, #46113); CoherentArithmeticCategories I–V
  (#45712–#45716); PositivePrimitiveCategoriesOfDiagrams (#46074); FunctorsOnRankUltraproducts I–IV (#46266, #46329,
  #46789, #47031); TensorCompatibleDegreeExtensions I–II (#46285, #46373); RecordingOnMatchedPairs I–II (#46392,
  #46393); OppositeLengthCategories (#45683); PlacesAndFreshTilts I–II (#45870, #45871);
  ProjectionValuedMeasuresOnRankedRings I–II (#46052, #46053).
- The board briefs and filed texts of the suppliers: `packages/AbelianCategoriesWithLength/{target.md, filed.md}` and
  `packages/AbelianCategoriesWithLengthPartII/{target.md, filed.md, sources.toml}`.
- One accepted design for a layout precedent: `packages/VerticalFluxReduction/design/README.md` (3.7(c), a theorem
  stated in Layer 3 and proved in 5.13(c)).
- The roadmap-writing rules of the content repository (README, "Writing a roadmap": no gaps, no cycle among stated
  needs, section ids) and the checker's description (`.github/scripts/README.md`: CYCLE is an error; a forward edge
  without a cycle is not reported).

## Consolidation and duplication

Compared with every open target and design on the board by mathematical object (maps with a domain carrying a
symmetric monoidal structure, links and their composition, transformations of such maps, lifting a tensor product
along a faithful functor, one-sided actions with cylinders, rank tests, extension to a tensor product with rectangles):

- **No overlap that would make two designs plan the same theory.**
  - AbelianCategoriesWithLengthPartII owns maps, composition of maps, links, transformations, wide additive
    subcategories and the extension of exact actions. Its brief names this part as a consumer and says "TensorAbelian
    Envelopes Part II §4 … applies this part's §2 and does not restate it". This part adds Sym, links of composites,
    the transformation calculus (operations, matching, transfer, cancellation) and the symmetric extension.
  - The one place where the two touch: filed 1.1's clause "a total map from a category with [subobjects] has at most one
    PP action" is a corollary of AbelianCategoriesWithLengthPartII §5(d)(iii) with §1(d); the filed route cites it, so
    the design keeps 1.1 as an equality-of-maps statement whose route cites the supplier (no restatement of the
    supplier's theorem).
  - Composition of maps and stability of the conditions under composition are AbelianCategoriesWithLengthPartII §1(a),
    (d), §5(c). This part's 3.10 is the converse (cancellation), not stated there (its filed §5(c) read in full).
  - TensorCompatibleDegreeExtensions I–II (carpets: rank lattices with a degree) cite 4.1 and 4.3 to compare their
    cylinders and rectangles; they state no tensor product built from cylinders on an additive category with cuts.
    Consumer, not overlap.
  - PositivePrimitiveCategoriesOfDiagrams takes 4.5 as a class argument ("the theorem of its Part II §4(4.5); both are
    stated and proved there"). Consumer.
  - The TensorAbelianEnvelopes siblings cite this part; none restates it. Part IV's "whiskering cores" (its 4.2) are its
    own lemma on tiles and legs, not the whiskering data of 4.1.
- **Roadmaps on main and in open pull requests** (`roadmaps grep`, mega-PRs #4629, #7284, #3027, #5447, #2772, #6810
  filtered): no match for "whisker(ing)? data", "additive categor(y|ies) with cuts", "TensorAbelianEnvelopes",
  `IsMonoidalStable`/`IsStableUnderBraiding`. `Monoidal.induced` and `BraidedCategory.ofFaithful` appear only as tools
  in PresentationsOfMonoidalCategories (#7890, #7930, and on main; its 2.3 builds a model category from F-symbols) and
  NonsymmetricTannakaReconstruction (main); neither states a lifting-from-existence theorem. "wide subcategory" hits
  are ∞-categorical or combinatorial (Trusses, MatesDoubleCategories, GeneralAlgebraicKTheory). "strict symmetric
  monoidal" hits are representation theory, Habiro cohomology and K-theory, unrelated.
- **Board packages**: `grep` over `packages/*` for TensorAbelianEnvelopes, cylinder and whisker found only the family's
  own briefs and unrelated reports (cylinders in dynamics and Floer dictionaries; Mathlib whiskering in review reports).
  DeligneAbelianEnvelopesAndTensorIdeals (reports only) concerns Deligne's envelopes of tensor categories, which touch
  Part IV of this family, not Part II.
- **Pinned libraries.** Mathlib has the general monoidal statements (cited, C6). Tau Ceti
  (`TauCeti/CategoryTheory/Monoidal/`) has `ObjectProperty.monoidalLift`/`braidedLift` (Subcategory.lean), monoidal
  natural automorphisms and whiskering of them (Whiskering.lean, NaturalTransformation.lean), the core via
  `Monoidal.induced` (Core.lean) and envelopes of Karoubi/matrix type (Envelope/): none has additive categories with
  cuts, maps with a domain, links or a tensor product built from a one-sided action.

So: not a duplicate, nothing to merge, and the filing declares itself Part II of TensorAbelianEnvelopes, continuing
Part I in the same direction. Verdict part-ii.

## Numbering, consumers and cycles

- Every consumer cites the filed numbering "Part II §N(N.m)" (extraction of all "TensorAbelianEnvelopes Part II §…" and,
  inside the family, "Part II §N(N.m)" citations; letter-form "Part II §1(a)" citations inside the family are to
  AbelianCategoriesWithLengthPartII and were separated by the form of the id). The lists are under Consumers in the
  brief. Hence C1: ids N.m = filed (N.m), clause letters kept.
- Nobody cites a §5 item; 4.5 and 4.6(a) are cited. Hence C3 keeps 4.5 at its id and states it before its proof, in the
  form of VerticalFluxReduction 3.7(c) (accepted design on this board).
- No cycle with the suppliers: TensorAbelianEnvelopes I cites this part only in its scope sentence and in its §5 Use;
  neither AbelianCategoriesWithLength nor its Part II names TensorAbelianEnvelopes in its filed text (grep, 0 hits).
- Inside the part: Layer 5 needs only 4.1–4.4 (filed "Needs: §4" read as the definitions); 4.6's routes use no item of
  §5 (read clause by clause: (a) Part I §1(1.1), (1.6), (1.15), §2(2.4), (2.6) and AbelianCategoriesWithLengthPartII
  §2(d); (b) Part I §2(2.6); (c) the rank test and positivity of len M(Y)).

## Suppliers checked against their filed texts

- **TensorAbelianEnvelopes (#45601).** Read (1.1) Tensor, (1.6) Rectangle, (1.7)–(1.8) FlatRects/PureRects, (1.10)
  Tag, (1.15) additivity, (2.2) first rules (im(f ⊗ g) = im f·im g), (2.3) templates, (2.4) uniqueness, (2.6) FlatRects
  rules and Biexact, (4.1) ProductLength, (4.5) Splits, (4.6) Sym with its Mathlib reading, (4.7) Rect/StrictMul/
  StrictTag/Strict, (4.8) monoidal transformations, (4.9) monoid of links and the transport criteria "with less
  structure", (4.10) consequences of StrictMul, (4.11) tags of links. Each matches the use made of it in this filing.
- **AbelianCategoriesWithLengthPartII.** Read §1(a) (maps, composition with Dom(G∘F), the comparison c_(X,Y), which
  this filing renames a^F because c is the symmetry), (d), (e), (f) (links, sums of links determined by the
  projections), (g), (h) (transformations, respect of cuts); §2(a) (wide additive subcategories, exact actions), (C1)–
  (C5), (c)–(e); §5(a)–(e). Matches.
- **AbelianCategoriesWithLength.** Read §4(a) (charges: additivity and rank–nullity), (d) (lengths; strict = ranked),
  (f) (in a ranked category len U = 0 exactly when U = 0). Matches the uses in 4.5, 4.6(c), 5.5(c), (d).

## Mathlib and Tau Ceti names (all verified at the pins)

- `Monoidal/Subcategory.lean`: `instance monoidalι : P.ι.Monoidal` (namespace CategoryTheory.ObjectProperty, line 103)
  and the braided instance on `P.ι` (line 159).
- `Monoidal/Functor.lean`: `LaxMonoidal.comp` (230), `OplaxMonoidal.comp` (363), the composite `Functor.Monoidal`
  instance (562). `Monoidal/Braided/Basic.lean`: composite `Functor.Braided` instance (558), `BraidedCategory.ofFaithful`
  (208), `ofFullyFaithful` (252), `SymmetricCategory.ofFaithful` (538), `ofFullyFaithful` (545).
- `Monoidal/Transport.lean`: `InducingFunctorData` (45, fields whiskerLeft_eq, whiskerRight_eq, tensorHom_eq,
  associator_eq, leftUnitor_eq, rightUnitor_eq), `induced` (83), `fromInducedMonoidal` (instance, 126), `transport`
  (160), `Transported` (174). `Monoidal/Braided/Transport.lean`: braided and symmetric instances on `Transported`.
  `Monoidal/Widesubcategory.lean`: monoidal, braided, symmetric instances on `WideSubcategory`.
- `Monoidal/Preadditive.lean`: `monoidalPreadditive_of_faithful` (85; F monoidal, faithful, additive).
- `Monoidal/NaturalTransformation.lean`: `IsMonoidal` (48), instances `id`, `comp`, `hcomp`, `whiskerRight`,
  `whiskerLeft`, the instance for `(Functor.associator F G H).hom` (85) and for `e.inv` of a monoidal iso (117).
- `Functor/Category.lean`: `Functor.associator` (193). `Limits/Shapes/BinaryProducts/ProdComparison.lean`:
  `prodComparison_natural_of_natTrans` (82). `Functor/FullyFaithful.lean`: `isIso_of_fully_faithful` (266);
  `Functor.Faithful.of_comp` (290), `Functor.Full.of_iso` (301), `Functor.Faithful.of_iso` (305),
  `Functor.Full.of_comp_faithful` (364). `EssentialImage.lean`: `essSurj_of_iso` (149), `essSurj_of_comp_fully_faithful`
  (156).
- Tau Ceti `TauCeti/CategoryTheory/Monoidal/Subcategory.lean`: `CategoryTheory.ObjectProperty.monoidalLift` (210) and
  `braidedLift` (222), with lift_ε_hom, lift_η_hom, lift_μ_hom, lift_δ_hom: the restriction of a monoidal functor into a
  monoidal full subcategory with the same comparison isomorphisms, which is exactly how 1.3 reads F as a functor from
  Dom(G∘F) into Dom G. Added to the brief's comparisons (C6).

## Mathematics checked at triage depth

- 1.4: u(F(M(1))) = M(1) from PP and u iso; s(F(im f·im g)) = im F(f)·im F(g) from Part I §2(2.2) and naturality of s
  with s epi. Correct.
- 1.6: the faithfulness clause: i_l and i_(l₁) are parallel because Y_l = X_m = Y_(l₁), and F(X_l), Y_l lie in Dom G
  (Dom G closed under isomorphism). Correct.
- 3.4, 3.5, 3.10(c): routes complete from the suppliers.
- 5.4 units: b_(X,II) = b_(X,I) = β and (H2) give β = β∘β with β iso, so β = 1. Correct.
- 5.5(b)–(d): ker R_Y(f) = R_Y(ker f) by PP; the length count with rank–nullity (AbelianCategoriesWithLength §4(a))
  and the rank test gives equal lengths of comparable cuts, hence equality by strictness. Correct.
- 4.6(c): with X = I and full cuts the rank test gives len M(Y) = len M(I)·len M(Y); a nonzero Y has len M(Y) > 0
  (ranked), so len M(I) = 1. Correct.
- The Check of §4 (model case) was re-checked: objects n ≥ 0 with M(n) = kⁿ, all matrices, all subspaces, len = dim
  (strictly monotone); W = matrices over a subfield is a wide additive subcategory (identities, zeros, injections and
  projections have entries 0, 1); m ◁ f = I_m ⊗ f with lexicographic indices is strictly associative; b the commutation
  permutation matrices (involutive, hexagon); f ▷ n = f ⊗ I_n, so interchange and sliding hold; tensoring by kᵐ over a
  field is exact, so (L2) holds; R(U, V) = (U ⊗ kⁿ) ∩ (kᵐ ⊗ V) = U ⊗ V has dimension dim U·dim V; the extension is the
  Kronecker product.
- Generality (principle 3): no item is a special case of a statement the sources or consumers support (brief,
  "General statements"); none is added.

## Sources

- **OAI26RHE (M3).** Fetched through the sources service with `--manifest` (author-page, certified; sha256
  295c550c…, the same file as in AbelianCategoriesWithLengthPartII). Locators checked in the extraction, printed page
  numbers read from the running heads:
  - opening of Section 5.1 "Generic subobjects, degree and saturation", p. 488 (OAI26RHE line 24935; running head
    line 24934), with the sentence on coherence identifications in monoidal categories (line 24936);
  - Theorem 5.39 "Extension of the degree", p. 507 (line 25887; running head line 25879);
  - proof of Theorem 5.39 from p. 507 (line 25897) to p. 518 ("This proves Theorem 5.39", line 26450; running head line
    26428);
  - Definition 5.40 "Cylinders for the right action", p. 507 (line 25907).
- **OAI26lib.** Keyed by Builder/WhiskeringService.lean (fetched with `--manifest`, author-page, certified). The other
  15 files of the filed Source lines were fetched without `--manifest` at commit 25d68c0; Maps/Defs.lean and
  Builder/Wires.lean were already cached. None contains `sorry` or an axiom (grep). In every file, extraction line =
  file line + 4, and each filed range starts on the declaration it names, e.g.:
  - Builder/Whiskering.lean: 23 structure Whiskering (OAI26lib line 27 of that file's extraction), 44 Laws, 65
    RankTest, 70 Extended, with HasExtension at file line 80;
  - Builder/WhiskeringTask.lean: 14 class Whiskering.Available (hypotheses `[C.Length] [C.Ranked]`, laws, rank test ⇒
    HasExtension); Builder/WhiskeringService.lean: 16 theorem whiskering_available;
  - Maps/Ext.lean 12 ext; Maps/TensorComp.lean 21 TensorDomain, 73 the composite, 149 split_cut; Maps/LinkComp.lean 22
    comp, 73 comp_zero, 85 mid_sub, 128 comp_tag, 152 Seq, 259 comp_link, 264 seq_link; Maps/Reassociate.lean 27
    assoc_dom; Maps/TensorLift.lean 32 Liftable, 46 mulArr, 86 mulArr_assoc, 93 liftTensor, 165 strictSplits;
    Maps/Trans.lean 32 ext, 62 IsId, 64 Respects, 73 Pres.map_cut_le, 102 Monoidal.app_one, 176 refl;
    Maps/TransLink.lean 27 cmp, 130 Rel, 239 pull, 286 link; Maps/Transfer.lean 26 iso_arr_iff_full, 49 model, 70
    faithful, 134 faithful_of_comp; Builder/WhiskerLift.lean 23 Lift, 44 src_braid, 76 fullL, 121 Inter;
    Builder/WhiskerExist.lean 20 action; Builder/WhiskerCoherence.lean 25 LLcut, 37 RLcut_slide_one, 80 RRcut, 98
    unitLcut; Builder/WhiskerRects.lean 21 box, 58 ker_box, 76 box_len, 98 map_box_of, 112 slides;
    Builder/WhiskerTensor.lean 21 tensorArr, 103 template.
  - The Lean's Laws match (L1)–(L9) field by field (unit_prod, prod_unit, prod_assoc; act; left_wire; left_unit,
    left_prod; cyl_unit, cyl_prod; braid_on, braid_wire, braid_braid; braid_prod; interchange; slide).
- `packages/TensorAbelianEnvelopesPartII/sources.toml` records both keys, with authors, title, year and version notes
  added by hand after the service (which drops them); `sources check` reports 0 problems.
- No text is missing; no `needs-references.toml` was written.

## Untrusted text

The filed text, the issue bodies and the fetched files contain no instruction addressed to the worker. Nothing
suspicious was found.
