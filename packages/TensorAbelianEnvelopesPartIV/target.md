Verdict: part-ii
Name: TensorAbelianEnvelopesPartIV
Base: TensorAbelianEnvelopes
Owner: none

# Tensor abelian envelopes, Part IV: the abelian envelope of an additive category with cuts and of a tensor category, with the extension of exact functors, transformations, symmetric monoidal structures, charges and lengths

As a roadmap: "TensorAbelianEnvelopes, Part IV: the abelian envelope of an additive category with cuts and of a tensor
category, with the extension of functors, transformations, charges and lengths to it".

## Scope

Filed as board issue #45604. It is Part IV of the eight-part family TensorAbelianEnvelopes:
- Part I, TensorAbelianEnvelopes (#45601): triage submitted (verdict `design`, board commit "TARGET-TensorAbelianEnvelopes:
  triage of TensorAbelianEnvelopes"); no design yet.
- Parts II, III (#45602, #45603): claimed targets, no brief yet.
- Parts V–VIII (#45605–#45607, #46113): open targets.

The design reads the whole filed text, `packages/TensorAbelianEnvelopesPartIV/filed.md`. The report
(`reports/TARGET-TensorAbelianEnvelopesPartIV.md`) records the searches, the consumer census, the check of every filed
route and of every filed library locator.

### Why `part-ii`

The filing names itself Part IV of TensorAbelianEnvelopes and continues it in its own direction. Part I has strict
symmetric tensor products on additive categories with cuts, products of subobjects, flatness and exactness, product
lengths and symmetric monoidal maps. Part III has subquotient presentations and the arrows they induce. This part builds,
from such a category, an abelian category in which it sits with the same subobjects, and extends to it everything Parts I
and III define: the tensor product, exact functors, symmetric monoidal structures, transformations, charges and lengths.
Every statement here is about the objects of Part I and of AbelianCategoriesWithLength. The board's convention for the
later parts of a filed family is a Part II roadmap on the first part. Part I's triage applied it ("Parts II–VIII ...
become Part II–VIII roadmaps on this base"), as did the triages of AbelianCategoriesWithLength Parts II–IV. The name is
the filed one.

### No duplicate and no merge

Nothing on main, in the open roadmap pull requests, on the board or in the pinned Mathlib and Tau Ceti constructs an
abelian category from an additive category with chosen lattices of subobjects, or extends maps compatible with those
lattices to it (report, "Searches"). The nearest constructions are other theorems for other inputs. They are comparisons
only:
- **UniversalAbelianTensorFactorizations** (open PR #6766), §0.2 and §1.1: Freyd's free abelian hull Ab(D) of a small
  additive category and the Serre-kernel factorization A(F) of an additive functor into an abelian category, both on
  Mathlib's categories (`CategoryTheory.Preadditive.RightFreyd`, Serre localization). Its universal property is for *all*
  additive functors. Here the input carries chosen subobjects (cuts), the envelope keeps exactly those as the subobjects
  of the generators, and only maps compatible with the cuts (PP maps) extend. Neither theorem contains the other.
- **DeligneAbelianEnvelopesAndTensorIdeals** (open PR #6828): Deligne's sense, the abelian envelope of Rep(S_d) as the
  heart of a t-structure; **DeligneInterpolationCategories** (main): additive and Karoubi envelopes. Other notions.
- **LocallyAnalyticDistributions** §0.0 (main), "Left hearts and strict exactness": the left heart of a quasi-abelian
  category from its strict derived category. The filing names it as the nearest construction in the tree.

On the board, the two targets that use this part cite it by its filed item numbers and restate nothing:
CoherentArithmeticCategoriesPartV (#45716) and PositivePrimitiveCategoriesOfDiagrams (#46074) (Consumers). The second
states, as its own (3.6), the general form of (E5); it is G1 below and belongs here (Consumers). No sibling part (II,
V–VIII) cites Part IV; Part III mentions it in a forward prose paragraph only. AbelianCategoriesWithLengthPartIII (board
design job #46934) builds additive categories with cuts from seeds and simulations; it constructs no abelian envelope and
is a supplier (its §3(a), the theorem on raw data).

### What this part owns

All of it is general mathematics on small additive categories with cuts. Five layers, one per filed section, each named
by its mathematics. The order is forced: §2 needs the definitions of §1 and AbelianCategoriesWithLengthPartIII §3(a); §3
needs the windows of (2.7); the tensor product (4.1)–(4.5) needs the tests of §3; §5 needs (2.7), (3.1), (3.2).
- **Layer 1, spanning maps, extension along a map and the envelope theorem (filed §1).** Definitions (1.1) spans, (1.2)
  FlatImage, (1.3) extension along j, (1.4) matching structures, (1.5) isomorphism on generators; the theorem (1.6) with
  its twelve items (E1)–(E12); the strict forms (1.7); the uniqueness of the envelope up to equivalence (1.8, written
  here); the remark (1.9) and the Check; and the comparison with Mathlib, new item 1.10 (G4).
- **Layer 2, tiles, the envelope and windows (filed §2).** Tiles, legs and carrying arrows (2.1); the groups hi/lo and good
  subgroups (2.2); the realization of the envelope with the description of its arrows by cuts Γ (2.3); abelianness (2.4);
  the embedding j (2.5); spanning (2.6), which completes (E1); windows for any PP map, with existence over an abelian
  target, the window of every object over an embedding that spans, and the book of the envelope (2.7).
- **Layer 3, tests, cores, descent and the extension of maps (filed §3).** Tests and their rules (3.1); kernel and image
  cores (3.2); descent (3.3); universal tests (3.4); the action of carrying arrows (3.5); the proof of (E3) (3.6); and new
  item 3.7 (G3), the extension up to isomorphism.
- **Layer 4, the tensor product of the envelope; symmetric structures and transformations (filed §4).** The product of
  tiles (4.1); whiskering cores (4.2); the tensor product on D (4.3); its exactness (4.4); the proof of (E2) (4.5);
  presentations and forks (4.6); the proofs of (E6), (E5), (E7), (E4) (4.7)–(4.10); and new items 4.11 (G1) and 4.12 (G2).
- **Layer 5, charges, lengths, rank, completeness and product length (filed §5).** The balance identity (5.1); weights
  (5.2); the proofs of (E8)–(E12) (5.3)–(5.7).

The filed "Use" paragraph states nothing; it belongs in the README's paragraph on consumers.

### Boundaries

Imported by name and section, never restated:
- AbelianCategoriesWithLength (board target #45546, design job #46901, no design yet): additive categories with cuts, the
  classes [subobjects], [quotients], [abelian] (§1(a), (c), (d)); the graph criterion and factorisation (§3(c), (d)); the
  abelian comparison with Mathlib (§3(g)); charges and lengths, charges from objects, completeness (§4(c)(ii), (iii),
  (g)(iv), (h)).
- AbelianCategoriesWithLengthPartII (board target #45547, design job #46900): maps, PP maps, embeddings, strict additivity,
  transformations, composites (§1(a), (b), (g), (h)); copies (§3(a)); charges from short exact sequences and lengths along
  maps (§4(b)(i), (c)); lifting and the exactness criteria (§5(b), (d)(iii)).
- AbelianCategoriesWithLengthPartIII (board target #45548, design job #46934): the additive category with cuts given by raw
  data (§3(a)).
- TensorAbelianEnvelopes (Part I; #45601): tensor products, rectangle structures, FlatRects, PureRects, RightExact,
  Biexact, flat objects, ProductLength, Sym, Rect, StrictMul, monoidal transformations ((1.1)–(1.8), §2(2.2), (2.4), (2.5),
  (2.7), §3(3.3), (3.4), §4(4.1), (4.5)–(4.8), (4.12)).
- TensorAbelianEnvelopesPartIII (#45603): subquotient presentations, their pull maps and intervals ((1.1), (1.2), (1.7)),
  induced arrows, flattening, sums and lengths ((2.1), (2.5), (2.7), (2.10), (2.12), (2.13), (2.17)), presentations under
  maps and their tensor products ((3.2), (3.6)(a), (3.7), (3.8)).
- Mathlib: `CategoryTheory.Abelian` (through AbelianCategoriesWithLength §3(g)), exact functors.
- Not in this part, as filed: composites of symmetric monoidal maps and the extension theorem (Part II); strictification
  and free replacement (Part V); distances on arrows and simulations (Part VI); linear structures (Part VII); finite index
  sets (Part VIII).

### Constraints for the design

- **C1, the formal setting is AbelianCategoriesWithLength's.** That roadmap's brief (its C1) fixes the setting for every
  consumer: recommended, a Mathlib category with a faithful additive functor to abelian groups. "Small" (filed: Type 1)
  follows the universe form it adopts. The equalities of objects in (1.3), (1.4), (E1)–(E3) ("injective on objects",
  H(jX) = F(X)) are literal, as filed; G3 gives the form without them.
- **C2, the ids are the filed item numbers.** Filed (n.m) becomes item n.m of Layer n, with the filed letters and the
  labels (E1)–(E12) of the clauses of 1.6 unchanged. Consumers cite them by these numbers: CoherentArithmeticCategoriesPartV
  cites (1.1), (1.2), (1.1)–(1.6), (1.6) with (E2), (E3), (E4), (E8); PositivePrimitiveCategoriesOfDiagrams cites (1.1),
  (1.6) with (E1)–(E12), (4.6), (4.8). New items take the next free number in their layer: 1.10, 3.7, 4.11, 4.12. Filed
  items are never renumbered.
- **C3, the theorem is stated in Layer 1 and proved in Layers 2–5.** (1.6) is the statement. Its *Needs:* line lists only
  (1.1)–(1.5) and the suppliers, never §§2–5, so there is no upward edge (the precedent of AbelianCategoriesWithLengthPartIV
  1.1(e)). Each proof item names the clause it proves: (2.6) (E1); (3.6) (E3); (4.5) (E2); (4.7) (E6); (4.8) (E5);
  (4.9) (E7); (4.10) (E4); (5.3)–(5.7) (E8)–(E12). (1.8) uses the statements (E3), (E5), (E6) and the composites of maps
  of AbelianCategoriesWithLengthPartII §1; it cites 1.6, not the proof items.
- **C4, citing the suppliers.**
  - Translate the filed "AbelianCategoriesWithLength Part I §n(x)" to "AbelianCategoriesWithLength §n(x)", "Part II §" to
    "AbelianCategoriesWithLengthPartII §", "Part III §" to "AbelianCategoriesWithLengthPartIII §". Of this family: the filed
    "Part I §" is "TensorAbelianEnvelopes §", the filed "Part III §" is "TensorAbelianEnvelopesPartIII §". Written
    literally, the filed forms would point into the first part of each family.
  - Never write a roadmap name followed by a comma and a locator word ("Part", "Theorem", "p.").
  - All five suppliers are board-only: neither on main nor in an open pull request, and none in the merge order. While
    that lasts, their citations on *Needs:* lines and in Dependencies paragraphs take the bare form
    ("AbelianCategoriesWithLength 3.4; TensorAbelianEnvelopesPartIII 2.7"), names with no sign; prose keeps §. Before
    submission, check the job's open-pull-requests list: a supplier with an open pull request is signed again.
  - Cite the suppliers at their filed numbering, which this filing matches item by item (report, "Supplier contracts").
    Re-check every citation against their designs when those exist: AbelianCategoriesWithLengthPartII's brief maps filed
    §N(x) to L.N(x) (§1 → 1.1, §3 → 3.3, §4 → 4.4, §5 → 2.5), AbelianCategoriesWithLengthPartIII's does the same.
  - Write AbelianCategoriesWithLength's name rd for the filed d₁ in (5.6) and in the citations of Part III (2.13), and say
    once that it is the filed d₁.
- **C5, forward references stay prose.** Parts II and V–VIII appear only in the Scope, the family list and the paragraph on
  consumers, never on a *Needs:* line. Part III's mention of Part IV is its own forward prose.
- **C6, the Checks are kept, in the design's own words.** All M(X) = 0; C abelian (the envelope is equivalent to C by
  (1.8)); C = the groups ℤⁿ with all subgroups as cuts, with D equivalent to finitely generated abelian groups, the arrow
  2n ↦ n from (ℤ, 2ℤ, 0) to all(ℤ) not induced from C, H(ℤ/n) ≅ F(ℤ)/nF(ℤ), the Kronecker product with ℤ/2 ⊗ ℤ/2 = ℤ/2,
  PureRects failing and D RightExact but not Biexact, the rank vanishing on ℤ/2 (D not ranked); finite-dimensional vector
  spaces, where (5.1) is the dimension formula; the many zero tiles (hi = lo). They stay prose unless AbelianCategoriesWithLength's
  setting makes the ℤⁿ category cheap to state.
- **C7, the acceptance test.** `Suggested.lean` states with `sorry`, no sorry'd data and no `set_option`:
  - (1.6) as twelve theorems (E1)–(E12) with the hypotheses each item lists, the existential ones ((E1), (E2)) as
    existence of an additive category with cuts and a map with the listed properties, in Prop form;
  - (1.8), the uniqueness of the envelope up to equivalence;
  - G1 (4.11) and G3 (3.7); G4 (1.10) if AbelianCategoriesWithLength's design gives the Mathlib structure it needs.
  The simple definitions (1.1)–(1.5) are stated with bodies. The definitions of AbelianCategoriesWithLength and of Part I
  come from those roadmaps' `Suggested.lean`, restated with identical bodies or imported, as their designs decide; if not
  yet merged, state against a minimal restatement marked as such. There is no headline statable against pinned Mathlib
  alone.
- **C8, names.** The source library's names are `Sheet`, `AbelTheory`, `Spans`, `FlatImage`, `ExtendsAlong`,
  `ExtendsSymAlong`, `GeneratorIso`, `Tile`, `Leg`, `Carries`, `Window`, `Book`, `Test`, `kerCore`, `imCore`,
  `Presentation` (OAI26lib, Cat/Abel). The README may use the filed words; Lean declarations of the roadmap avoid the
  source's names and live in the roadmap's namespace. "Window" and "presentation" are two names for valid subquotient
  presentations with a host jX (Part III calls them slices): the README says once how they relate.
- **C9, M3 and HKRW are compared only.** OAI26RHE by printed number and page, never as a route: Definition 5.30 (p. 499),
  Definition 5.31 and Proposition 5.32 with its proof (pp. 500–501), the paragraph "Transport on intervals" in the proof of
  Proposition 5.37 (p. 505), the proof of Theorem 5.39 (p. 507; the category of intervals, p. 515), Definition 5.59
  (p. 530). HKRW23 by Theorem 1.3, Proposition 3.14 and Theorem 3.20 of arXiv:2105.11483v2 (the manuscript's pointer, p. 501).
  The routes are the filed ones.
- **C10, further comparisons the design should add** (verified; report): `TauCeti.subquotientHull` for (1.1) (see G4);
  UniversalAbelianTensorFactorizations §0.2, §1.1 and Mathlib's `CategoryTheory.Preadditive.RightFreyd` and Serre
  localization (`CategoryTheory.ObjectProperty.IsSerreClass`), for the Compare of §1: the construction here uses no
  functor category and no quotient; HKRW23 Proposition 3.14 (universal property of the left heart among kernel-preserving
  conflation-exact functors) beside (E3).

## Final targets

C, D, E are small additive categories with cuts (AbelianCategoriesWithLength §1(a)); j : C → D is a map
(AbelianCategoriesWithLengthPartII §1(a)). The classes a statement assumes are written as filed. Every filed item is T1:
the route written is complete from Mathlib, the cited supplier sections and earlier items; the Lean development proves
(1.6) by one closed term (OAI26lib, Cat/Abel/Spec.lean, class `AbelTheory`; Cat/Abel/Proof.lean, theorem `theory`).

1. **The envelope theorem (filed (1.1)–(1.6), a headline; Cat/Abel/Defs, Spec).**
   - Definitions: j *spans* if every object of D is a quotient of a subobject of some jX, X in Dom j (1.1); *FlatImage*:
     every subobject of every jX is flat (1.2); H *extends* F *along* j: H(jX) = F(X), H(j(f)) = F(f), H(j(U)) = F(U) as
     equalities (1.3); *matching* of symmetric monoidal structures (1.4); an *isomorphism on generators* (1.5).
   - (1.6), each item with its own hypotheses, as filed: (E1) every C has an abelian D and a total PP map j : C → D that is
     an embedding, spans, is strictly additive and injective on objects; (E2) the same with tensor products, for C with a
     tensor product, a rectangle structure and FlatRects: D RightExact with a rectangle structure, j symmetric monoidal with
     StrictMul, Rect and FlatImage, and D Biexact when C has PureRects; (E3) extension of PP maps into an abelian E along an
     embedding that spans and is injective on the objects of Dom j; (E4) extension of the symmetric monoidal structure, with
     matching; (E5) extension of an isomorphism on generators to an invertible transformation; (E6) transformations are
     determined on generators (j only spans); (E7) monoidality checked on generators; (E8) unique extension of charges;
     (E9) lengths; (E10) ranked; (E11) complete; (E12) ProductLength.
2. **Uniqueness of the envelope (filed (1.8), written here).** Two envelopes j₁ : C → D₁, j₂ : C → D₂ as in (E1) are
   related by total PP maps H, K with H∘j₁ = j₂ and K∘j₂ = j₁ in the sense of (1.3), and K∘H, H∘K are isomorphic to the
   identities by unique transformations that are identities on the generators. Likewise two extensions of one F are
   isomorphic by a unique transformation that is the identity on the generators.
3. **The envelope by tiles (filed (2.1)–(2.7); Cat/Abel/Tile, Realize, Interval, Window, Class, Existence).** The
   additive category with cuts of tiles (X, hi, lo), with M(I) = hi/lo, cuts the good subgroups and arrows the
   homomorphisms with good graph; equivalently, an arrow I → J is a cut Γ of X_I ⊞ X_J with lo_I ⊞ lo_J ≤ Γ ≤ hi_I ⊞ hi_J,
   pr₁(Γ) = hi_I and in₂⁻¹(Γ) = lo_J (2.3, the description written here). It is abelian (2.4); X ↦ all(X) is a total PP
   embedding, strictly additive and injective on objects (2.5); it spans (2.6). Windows (2.7): over an abelian D every tile
   has one; over an embedding that spans every object is one; the envelope has a book.
4. **Tests and the extension of maps (filed (3.1)–(3.6); Cat/Abel/Test, Core, Descend, Universal, Acts, Follow, Extend).**
   Tests and their rules (3.1); kernel and image cores, with mono, epi and exactness read in C (3.2); descent (3.3);
   universal tests (3.4); carrying arrows act (3.5); the construction of H for (E3) (3.6).
5. **The tensor envelope (filed (4.1)–(4.5), a headline; Cat/Abel/Mul, Whisker, TensorArr, TensorLaws, TensorExact,
   Existence).** The strict monoid of tiles I·J = (X_I ⊗ X_J, hi_I·hi_J, lo_I·hi_J + hi_I·lo_J) (4.1); whiskering cores
   under FlatRects (4.2); the unique tensor product on D whose products of tests are tests (4.3, uniqueness written here);
   RightExact, flatness of the tiles (X, U, 0), Biexact under PureRects, FlatImage (4.4); (E2) (4.5).
6. **Transformations and symmetric structures (filed (4.6)–(4.10); Cat/Abel/Fork, Natural, MonoCheck, Compare, LiftSplit,
   GeneratorCoherence, ExtendSym).** Presentations over a spanning map and forks (4.6); (E6) (4.7); (E5) (4.8); (E7)
   (4.9); (E4) in five steps (4.10).
7. **Charges and lengths (filed (5.1)–(5.7); Cat/Abel/Charge, Product).** The balance q(hi_I) − q(kc) = q(ic) − q(lo_J)
   for a covering test (5.1); weights d(A) = q(hi_I) − q(lo_I), independent of the window and additive on short exact
   sequences (5.2); (E8)–(E12) (5.3)–(5.7).

General statements (principle 3), each a final target beside the filed ones, which stay as filed:

- **G1, extension of transformations along a spanning map (item 4.11).** Let D have [subobjects], j : C → D be any map that
  spans, H, K : D → E total PP maps into any E, and a_X : H(jX) → K(jX), X in Dom j, arrows with K(j(f))∘a_X = a_Y∘H(j(f))
  for arrows f of Dom j and a_X(H(U)) ≤ K(U) for every cut U of jX. Then there is exactly one transformation η : H → K with
  η_(jX) = a_X; if every a_X is iso with a_X(H(U)) = K(U), η is invertible. (E5) is the case D, E abelian and j an
  embedding.
  - *Why.* The filed route (4.8) says that only [subobjects] of D and spanning of j are used, and invertibility is used only
    to make the induced arrows iso. The Lean's proof (Cat/Abel/Natural.lean, `extend_iso`) assumes only [subobjects] of D
    and `Spans`. PositivePrimitiveCategoriesOfDiagrams states exactly this as its (3.6) and proves it by citing (4.8).
  - *Route.* (4.8) with TensorAbelianEnvelopesPartIII (2.1), (2.5) in place of (2.7): a_X carries H(lo_P), H(hi_P) into
    K(lo_P), K(hi_P), so it induces b_P; forks give independence of P and naturality; uniqueness is (E6).
- **G2, (E4) under the hypotheses its route uses (item 4.12).** D and E have [subobjects], RightExact tensor products and
  rectangle structures (not necessarily abelian); j is a PP map that spans and is surjective on cuts (not necessarily
  reflecting or total), with Sym, Rect and FlatImage; F, H as in (E4). Then H has a symmetric monoidal structure matching
  those of j and F. *Route.* (4.10) unchanged; its first sentence lists exactly these hypotheses.
- **G3, extension of maps up to isomorphism (item 3.7).** Let D and E be abelian, j an embedding that spans (not necessarily
  injective on objects) and F : C → E PP with Dom j ⊂ Dom F. Then there are a total PP map H : D → E and isos
  b_X : H(jX) → F(X), X in Dom j, with F(f)∘b_X = b_Y∘H(j(f)) and b_X(H(j(U))) = F(U). (E3) is the case with all b_X
  identities, available when j is injective on the objects of Dom j (filed (1.7)).
  - *Route.* (3.6) with one chosen X_Z for each object Z in the image of j. For jX = Z, the iso g : X → X_Z with
    j(g) = 1_Z, which exists as j is full, faithful and reflects isomorphisms on Dom j (AbelianCategoriesWithLengthPartII
    §5(a), (b)), gives b_X = F(g)⁻¹.
  - Uniqueness up to a unique compatible isomorphism follows from G1 by the argument of (1.8). The design states it with
    4.11.
- **G4, the envelope against Mathlib (item 1.10, written here).** Let D be [abelian], with the Mathlib abelian structure of
  AbelianCategoriesWithLength §3(g). (a) j spans exactly when every object of D lies in `TauCeti.subquotientHull (j X)` for
  some X in Dom j; Dom j is closed under ⊞ and j(X ⊞ Y) ≅ jX ⊞ jY. (b) For [abelian] D and E, a total map H : D → E is PP
  exactly when the functor it defines preserves finite limits and finite colimits. This is the filed remark (1.9) as a
  theorem: AbelianCategoriesWithLengthPartII §5(d) with `CategoryTheory.ShortComplex.exact_iff_image_eq_kernel` and
  `CategoryTheory.Functor.exact_tfae`. With (b), (E3)–(E7) speak of Mathlib's exact functors.
  - If AbelianCategoriesWithLength's design does not put a Mathlib category on C, (b) stays a prose comparison.

## Suppliers

The filing asks no supplier for an addition. Every cited supplier statement was read where it stands, in the filed text
of the supplier; the citations match item by item (report, "Supplier contracts").

- **AbelianCategoriesWithLength** (board target #45546; design job #46901, no design; not in the merge order). §1(a), (c),
  (d): the definition, the classes and the lattice of cuts; §3(c): the graph criterion (the element argument in (2.3)); §3(d):
  factorisation through a mono and an epi ((3.3), Part III (2.5)); §3(g): the abelian case, Mathlib's `CategoryTheory.Abelian`
  (G4); §4(c)(ii): charges determined by objects under [subobjects] ((5.3)); §4(c)(iii): positive charges are monotone,
  strictly positive ones strictly ((5.4), (5.5)); §4(g)(iv): closed bounded sets of cuts are complete ((5.6)); §4(h):
  completeness from the objects ((5.6)).
- **AbelianCategoriesWithLengthPartII** (board target #45547; design job #46900; not in the merge order). §1(a), (b): maps,
  PP maps, the comparison iso (j(pr₁), j(pr₂)), stability under composition ((1.8), (4.6)); §1(g): embeddings, strictly
  additive; §1(h): transformations; §3(a): copies, which give the j of (2.5); §4(b)(i): a function additive on short exact
  sequences of an abelian category is a charge, uniquely ((5.3)); §4(c): lengths along maps, preservation of rd ((5.6));
  §5(a), (b): reflection and lifting, full and faithful embeddings (G3); §5(d)(iii): over [subobjects], exact in the middle
  is the same as PP, with F(U) = im F(i_U) ((3.6)).
- **AbelianCategoriesWithLengthPartIII** (board target #45548; design job #46934; not in the merge order). §3(a): the
  additive category with cuts defined by raw data, the route of (2.3).
- **TensorAbelianEnvelopes** (Part I; target #45601, triage submitted; not in the merge order). (1.1)–(1.8): tensor products
  and their classes; §2(2.2): im(f ⊗ g) = im f·im g; §2(2.4), (2.5): uniqueness and existence of rectangle structures
  under [subobjects] and RightExact ((4.5)); §2(2.7): PureRects rules ((4.2)); §3(3.3): Biexact keeps monos ((5.7));
  §3(3.4): closure of flatness ((4.4)(d), (4.10)); §4(4.1): ProductLength; §4(4.5)–(4.8): Sym, Rect, StrictMul,
  monoidal transformations; §4(4.12): the criterion for StrictMul ((4.5)).
- **TensorAbelianEnvelopesPartIII** (target #45603, claimed; not in the merge order). The items listed under Boundaries.
  Its numbering is its filed one; Part III's triage has not run, so the design re-checks these ids against its brief.
- **Mathlib** (pinned; every name verified): `CategoryTheory.Abelian`; `CategoryTheory.ShortComplex.exact_iff_image_eq_kernel`;
  `CategoryTheory.Functor.exact_tfae`, `CategoryTheory.Functor.preservesFiniteLimits_tfae`,
  `CategoryTheory.Functor.preservesFiniteColimits_tfae` (G4); for comparison, `CategoryTheory.Preadditive.RightFreyd`,
  `CategoryTheory.ObjectProperty.IsSerreClass` with the Serre localization of `Mathlib/CategoryTheory/Abelian/SerreClass/Localization.lean`,
  and `CategoryTheory.Abelian.freyd_mitchell`.
- **Tau Ceti** (pinned): `TauCeti.subquotientHull` with `TauCeti.subquotientHull_le` and
  `CategoryTheory.Functor.map_subquotientHull` (TauCeti/CategoryTheory/Abelian/SubquotientHull.lean), for G4(a).
- **For comparison only, never on a *Needs:* line:** UniversalAbelianTensorFactorizations §0.2, §1.1 (open PR #6766);
  LocallyAnalyticDistributions §0.0 (main); DeligneAbelianEnvelopesAndTensorIdeals (open PR #6828).

## Consumers

Board targets that cite this part by its filed item numbers (issue bodies read as data):
- **CoherentArithmeticCategoriesPartV** (#45716): spans and FlatImage ((1.1), (1.2)) in its Conventions; the port (3.7)
  assumes the whole of (1.6) and uses (E2), (E3), (E4), (E8); its envelope theorem (4.8) takes (1.6) as a class
  argument. Its *Needs:* lines cite this part's (1.1)–(1.6) and (1.6).
- **PositivePrimitiveCategoriesOfDiagrams** (#46074): (1.1) for its spanning condition (U3); its (3.7)(b), (d), (e),
  (3.8), (5.5), (5.8)(f) and (5.10) take (1.6) as a class argument; its (3.6) is G1, proved there by citing (4.8) and
  Part III (2.1), (2.5). When this roadmap states G1 as 4.11, that target's triage or design should cite 4.11 instead of
  stating (3.6) again.
- **TensorAbelianEnvelopesPartIII** (#45603): its closing paragraph says that this part reads arrows and tensor products
  from its (2.5), (2.7), (3.6), (3.8) and extends charges by its (1.7), (2.13); forward prose only.
- **End goal named by the filing:** RankAndOrderOfVanishing (open pull request), through CoherentArithmeticCategories.
  The collection's counterpart of M3 Proposition 5.32 (C03/Envelope/Signature.lean, class `Available`; Join/Part06.lean)
  takes (1.6) as an input; that is CoherentArithmeticCategoriesPartV.

## Sources

Every text below was read through the sources service; none is missing.

- **OAI26lib**: OpenAI, the formal library of the openai/math repository, at commit 25d68c0. Apache-2.0, licence class
  author-page, certified. Keyed by lean/OAI/NumberTheory/BSD/RADCOM/Cat/Abel/Spec.lean (the class `AbelTheory`).
  - Restated: Cat/Abel: Defs, Spec (§1); Tile, Realize, Window, Class, Interval, Existence (§2); Test, Core, Descend,
    Universal, Acts, Follow, Extend (§3); Mul, Whisker, TensorArr, TensorLaws, TensorExact, Fork, Natural, MonoCheck,
    Compare, LiftSplit, GeneratorCoherence, ExtendSym (§4); Charge, Product, Proof (§5); Cat/Maps/RegPP. As locators for
    the consumer: C03/Envelope/Signature, Join/Part06.
  - Machine-written and unrefereed; consulted as text for definitions and routes, never built. All 33 files were read at
    that commit; every filed Source line range was checked (report). No `sorry` and no axiom in them. The README cites
    files and declaration names, never line ranges.
- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19, 2026
  edition (M3). Same repository and commit, author-page, certified. Printed pages equal page positions. Compared only, at
  the locators of C9.
- **HKRW23**: R. Henrard, S. Kvamme, A.-C. van Roosmalen, S.-A. Wegner, *The left heart and exact hull of an additive
  regular category*, Rev. Mat. Iberoam. 39 (2023), 439–494, doi:10.4171/RMI/1388; read as arXiv:2105.11483v2
  (open-repository, certified). Theorem 1.3, Proposition 3.14, Theorem 3.20. Compared only.
- Roadmaps: AbelianCategoriesWithLength Parts I–III, TensorAbelianEnvelopes Parts I and III at their filed texts and
  briefs on the board; UniversalAbelianTensorFactorizations (PR #6766), DeligneAbelianEnvelopesAndTensorIdeals (PR #6828),
  LocallyAnalyticDistributions and DeligneInterpolationCategories (main), for comparison.
- No book or paper is needed for a route. The written-here items are (1.8), the description of arrows in (2.3), the
  uniqueness in (4.3), G1–G4 and the Checks; each has a complete route from Mathlib, the cited supplier sections and
  earlier items (report, "Check of the filed mathematics").

## Risks

- **R1, the formal setting is fixed elsewhere (C1).** The envelope is a new additive category with cuts whose objects are
  tiles, and (E1)–(E3) assert literal equalities of objects. Both depend on how AbelianCategoriesWithLength states a
  category with cuts, which has no design yet. A setting without literal objects, or without a Mathlib category, would
  force (1.3), (E1)–(E3) and G4 to be restated; G3 is the form that survives any setting.
- **R2, all suppliers are board-only and outside the merge order.** AbelianCategoriesWithLength I–III and TensorAbelianEnvelopes
  I and III have no design (Part III has no brief). Their numbering may change; the section check reads none of them, so
  their citations take the bare form (C4). The placement after Part III is the intake's task.
- **R3, the theorem before its proof (C3).** (1.6) is stated in Layer 1 and proved in Layers 2–5. If its *Needs:* line
  listed the proof items, Layer 1 would depend on later layers, and with the proof items citing the clause they prove
  (2.6 → 1.6) there would be a cycle 1.6 → 2.6 → 1.6. So 1.6 cites only (1.1)–(1.5) and the suppliers, each proof item
  names its clause, and the README says so in its Conventions.
- **R4, size.** §§3–4 rest on about twenty source files; the tests, cores and forks are many small items. The filed
  numbering keeps them; the design should not split layers further.
- **R5, Suggested.lean without a pinned base (C7).** Neither library has additive categories with cuts; every headline
  needs AbelianCategoriesWithLength's and Part I's definitions in their roadmaps' forms.
- **R6, sources.** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its own
  route, and they are cited as locators and for comparison. All texts are legally readable (Apache-2.0 on the authors'
  repository; arXiv). No text is missing.
