Verdict: part-ii
Name: TensorAbelianEnvelopesPartVIII
Base: TensorAbelianEnvelopes
Owner: none

# Tensor abelian envelopes, Part VIII: binary biproducts with matrices of arrows, coherence for reordering tensor factors, tensor products over finite index sets, finite direct sums of presented subquotients, copowers, and kernel and cokernel lengths on intervals of subobjects

Filed as board issue #46113. It is the last part of an eight-part roadmap. Parts I–VII (#45601–#45607) have
triage briefs on the board (`packages/TensorAbelianEnvelopes*/target.md`) and open design jobs (#47178, #47189,
#47197, #47209, #47225, #47224, #47239). None of them has a design README or a content pull request yet, and none
is in the merge order.

The design reads the whole filed text in `packages/TensorAbelianEnvelopesPartVIII/filed.md`, which is the
specification. This brief records the verdict and binds the design to the conventions C1–C11, the general
statements G1–G4 and the risks below. The report (`reports/TARGET-TensorAbelianEnvelopesPartVIII.md`) records the
searches and the check of the filed mathematics.

## Scope

**Why `part-ii`.** The part continues TensorAbelianEnvelopes in its own direction. Every hypothesis is a structure
of the base (the strict symmetric tensor product, apartness, rectangle structures and their classes, product
lengths), of a sibling part, or of AbelianCategoriesWithLength (categories with cuts, boxes, charges, lengths):
- TensorAbelianEnvelopesPartIII: subquotient presentations and their pairs;
- TensorAbelianEnvelopesPartV §4: ordered products, the interchange, unzipping, and the definitions of weaves,
  routes and the arrows w(l, k);
- TensorAbelianEnvelopesPartVII: linear structures, compatibility with the tensor product, finite biproducts.

The part proves the laws of notions those parts define (the filing says so for Part V (4.6)) and adds finite forms
of their binary statements. It is not a new roadmap. The board convention for the later parts of a filed family is
`part-ii` on the family's Part I, as for TensorAbelianEnvelopes Parts II–VII.

**No duplicate.** Searched on main, in the open roadmap pull requests, on the board and in the pinned Mathlib and
Tau Ceti (report, "Searches"). Nothing states these objects for an additive category with cuts and a strict
symmetric tensor product. The library owns setting-free forms, which the design cites and never re-plans:
- Mathlib: binary bicones and the total criterion (`CategoryTheory.Limits.BinaryBicone`,
  `CategoryTheory.Limits.isBinaryBilimitOfTotal`, `CategoryTheory.Limits.IsBilimit.binary_total`), matrices of
  arrows (`CategoryTheory.Biprod.ofComponents`, `CategoryTheory.Limits.biproduct.matrix`), the distributors
  (`CategoryTheory.leftDistributor`, `CategoryTheory.rightDistributor`), and the six-term exact sequence of a
  composite (`CategoryTheory.kernelCokernelCompSequence_exact`).
- Tau Ceti: ordered tensor products along lists (`TauCeti.listTensor`, `TauCeti.listTensorMap`) and the canonical
  reordering with its rules and its uniqueness (`TauCeti.listTensorPermIso`, `TauCeti.eq_listTensorPermIso_hom`),
  for labels in lists that are permutations of each other. Its docstring says that coherence indexed by positions
  (repeated labels) is not formalized. G2 states it in this setting.
- Neither library has tensor products over finite sets of indices with unique products of arrows and of
  subobjects, copowers of an object by a vector space, or kernel and cokernel lengths of arrows between intervals
  (searched; report).
- Roadmaps on main, comparisons only: EnrichedCategories §4.1.1 (tensors V ⊙ X) and §8.1.3 (linear categories as
  enriched ones); PivotalSpherical §6.5 (asks a finite copower API with a basis-independent comparison, for fusion
  categories); StableHomotopyKTheory §4.23 (the coherence theorem in use) and §4.25 (coherent subset tensor
  diagrams).

**No merge.** No open target or design plans these objects. The board items that touch them cite this part item
by item and build on it (Consumers):
- FunctorsOnRankUltraproductsPartII (#46329) uses the facts on finite biproducts;
- RecordingOnMatchedPairs (#46392) and RecordingOnMatchedPairsPartII (#46393) use binary biproduct diagrams,
  matrices of arrows and doubling;
- CoherentArithmeticCategoriesPartIV (design #47295) files two of the same box clauses and the tensor product of
  finite biproducts. Its brief (C9, C11) already says to cite this part when it is earlier in the order. It plans
  projectors and echelons, which are other objects.

**What this part owns.** Six layers, one per filed section, each named by its mathematics (C2):
- **Layer 1, binary biproducts given by their structure arrows (filed §1).** Biproduct diagrams (recalled), their
  box, image and kernel rules, matrices of arrows and diagonal arrows, tensoring a diagram with an object, and
  doubling X ⊗ (1 ⊞ 1).
- **Layer 2, coherence for reordering tensor factors (filed §2).** Routes between lists (Part V (4.6)): each is an
  isomorphism between permutations, routes exist, they split along products of families, they are unique without
  repeated labels, the laws of the arrows w(l, k), naturality, substitution, and images of products of subobjects.
- **Layer 3, tensor products over finite index sets (filed §3).** Homomorphisms of weaves, grouping, the unique
  homomorphism and the unique rectangle with given values at the singletons, functoriality, products of weaves,
  meets, images and preimages, the weave of ordered products, monos, epis and lengths.
- **Layer 4, finite biproducts and finite direct sums of presented subquotients (filed §4).** The facts (a)–(e) on
  finite biproducts; direct sums of presentations along two biproducts, their ends and boxes, their universal
  properties, their existence, and widening.
- **Layer 5, copowers by finite free modules (filed §5).** Copowers given by a basis, their existence, universal
  property, independence of the basis, size, and tensor products.
- **Layer 6, kernel and cokernel lengths on intervals of subobjects (filed §6).** Intervals, maps and squares,
  the identity h = w(p) − w(q) + c, and the inequalities for kernel lengths, cokernel lengths and the defect
  along squares.

Filed §7 ("Use") states nothing. It names uses and belongs in the README's paragraph on consumers, never on a
*Needs:* line.

**Boundaries.** Owned elsewhere and imported by name and item, never restated:
- AbelianCategoriesWithLength: categories with cuts, the chosen zero object and binary biproduct (§1(a)), the
  lattice of all cuts (§1(d)), images and preimages, mono and epi, two-sided inverses (§2), matrices and boxes of
  the chosen biproduct (§3(a), (b)), charges, rank–nullity, relative rank and lengths (§4(a), (b), (d), (e)).
- TensorAbelianEnvelopes: the tensor product (1.1) and its reading as a Mathlib symmetric monoidal preadditive
  category (item 1.20 of its brief), apartness (1.2), the classes RightExact, Biexact, Rectangle and PureRects
  ((1.4)–(1.8)), the rules (1.14)–(1.17), (2.2), (2.7), (3.3), ProductLength (4.1), (4.2).
- TensorAbelianEnvelopesPartIII: presentations, pull, push and the ends (1.1), (1.2), (1.7); spanning arrows and
  pairs (2.1), (2.5), (2.6); the same subquotient (2.2), (2.9); sums of two presentations (2.4), (2.17); lengths
  (2.13), (2.15); arrows under a spanning arrow (2.7).
- TensorAbelianEnvelopesPartV: ordered products (4.1), the interchange and its rules (4.2), unzipping (4.3), and
  the definitions of weaves, goodness, products, groupings, homomorphisms, rectangles, the fixed homomorphism and
  rectangle, routes and the chosen arrows w(l, k) (4.6), with their zero defaults (that brief's C11).
- TensorAbelianEnvelopesPartVII: linear structures (1.2) and their Mathlib comparison (last clause of its 1.6),
  Compatible (1.3) and its Mathlib comparison (last clause of its 1.17), the rules (1.7), (1.17), finite biproducts
  with lifts, descents, diagonal and matrix arrows, boxes and comparisons (2.1), the canonical biproduct (2.2) and
  powers (2.3).
- Not in this part: the abelian envelope (Part IV), local lengths and distances on arrows (Part VI), the linear
  structures themselves (Part VII). Nothing arithmetic enters: no hypothesis names a degree, a bundle or a place.

### Conventions (binding on the design)

- **C1 (part-ii; ids frozen).** The roadmap is "TensorAbelianEnvelopes, Part VIII: binary biproducts with matrices
  of arrows, coherence for reordering tensor factors, tensor products over finite index sets, finite direct sums of
  presented subquotients, copowers, and kernel and cokernel lengths".
  - Filed (k.n) is item k.n of Layer k, with its clauses and roman numerals unchanged ((2.7)(i)–(iii),
    (3.8)(i)–(iii), (4.3)(i)–(vi), (5.3)(i)–(iii)). Four board items cite these numbers (Consumers).
  - The filed facts (a)–(e) before (4.1) become **item 4.0**, with clauses 4.0(a)–(e) as filed. Two consumers cite
    them as "§4(b)", "§4(e)" and "§4, known facts (a)–(c)"; the README says once that these are 4.0(b), 4.0(e) and
    4.0(a)–(c). Ids of the form x.0 occur on main (for instance AlgebraicTopology 5.0).
  - New items take the next free number in their layer: **2.9** (G2), **3.10** (C3), **5.7** (C3), **6.9** (G3).
    New clauses come last in their item and are marked written here: the last clause of **1.2** and clause
    **4.0(f)** (G1). Filed items are never renumbered.
  - The filed Route, Check and Compare paragraphs stay with the items they follow.
- **C2 (layers from the mathematics).** Layers 1–6 as above. The dependencies allow this order and force part of
  it:
  - Layer 1 uses only the suppliers.
  - Layer 2 uses only the suppliers; Layer 3 uses Layer 2 (3.8 uses 2.4–2.6, 2.8).
  - Layer 4 uses only the suppliers and 4.0; Layer 5 uses 4.0 (5.2, 5.3, 5.5, 5.6).
  - Layer 6 uses only AbelianCategoriesWithLength, and TensorAbelianEnvelopesPartIII in its Remark.
  - Layer 1 states the binary case for diagrams with named arrows, which RecordingOnMatchedPairs applies, and
    proves it from the five relations. It never cites 4.0.
  - No layer or heading is named after M3 or after a file of the source library.
- **C3 (three forward pointers and two statements in prose; resolved by moving them).**
  - The Remark of filed §1 says that the rules of (1.2), (1.3) and the first sentence of (1.4) are the case of two
    indices of filed §4(a), (b), (d), (e). That is a forward citation. Its first two sentences (the Lean states §1
    apart; box_d and the diagonal arrow are those of Part VII (2.1)) stay in Layer 1. The rest becomes a remark under
    4.0, citing 1.2–1.4 backwards.
  - The opening of filed §5 states, written here, that a universal K-linear g with V of finite dimension is a
    copower in the sense of (5.1), with a route. It is a statement that cites (5.1) before it is made. It becomes
    **item 5.7** (written here, T1), after (5.6), with the filed route. The opening keeps one sentence of
    motivation and a pointer.
  - The Compare of filed §3 states, written here, that a good weave S with S({i}) = X_i is isomorphic to the weave
    of ordered products (3.8) by the unique homomorphism with identities at the singletons, which carries
    (⨂f)(s) to f_s and, with [Rectangle], (⨂g)(s) to g_s. It becomes **item 3.10** (written here, T1), by (3.1),
    (3.3), (3.6)–(3.8). The Compare keeps the comparisons with Tau Ceti and StableHomotopyKTheory §4.25.
  - The preambles of filed §§2, 3 point forward inside their layer ("by (2.2) and (2.4)", "by (3.3), (3.6)").
    They stay prose, never on a *Needs:* line.
  - No item cites a later one otherwise (checked; report).
- **C4 (citing suppliers that are board items).** AbelianCategoriesWithLength (design #46901), and
  TensorAbelianEnvelopes, TensorAbelianEnvelopesPartIII, PartV and PartVII (designs #47178, #47197, #47225,
  #47239) have no roadmap on main or in a pull request.
  - Cite them at their filed numbering. Every citation of this filing was read against their filed texts and
    matches (Suppliers). Re-check each one when their designs land.
  - Translate as the family's briefs do: "AbelianCategoriesWithLength Part I §n(x)" is AbelianCategoriesWithLength
    §n(x); "Part I §k(k.m)" is TensorAbelianEnvelopes k.m; "Part III §k(k.m)" is TensorAbelianEnvelopesPartIII k.m;
    "Part V §4(4.m)" is TensorAbelianEnvelopesPartV 4.m; "Part VII §k(k.m)" is TensorAbelianEnvelopesPartVII k.m.
    Written literally, "AbelianCategoriesWithLength Part I" would point into a part that is named without "Part I".
  - Where the filing reads C as a Mathlib category through "the comparison of Part I §1(1.1)" (the dictionary of
    §2, the Compare of §5), cite TensorAbelianEnvelopes 1.20: that brief (its C3) moved the comparison of (1.1) with
    `MonoidalCategory`, `SymmetricCategory` and `MonoidalPreadditive` to item 1.20. Where it reads the linear
    structure of Part VII (1.2) and Compatible (1.3) as Mathlib's `Linear` and `MonoidalLinear`, cite the last
    clauses of TensorAbelianEnvelopesPartVII 1.6 and 1.17 (that brief's C3). If those designs keep the comparisons
    inside (1.1), (1.2), (1.3), cite those.
  - On *Needs:* lines and in Dependencies paragraphs use the bare form that the section check accepts for
    board-only suppliers: the folder name before each id, no section sign. Sign them once a supplier has a content
    pull request. Never write a roadmap name followed by a comma and a locator word ("…, Part III").
  - In prose, "Part I", "Part III", "Part V" and "Part VII" alone are the family's parts, as filed.
- **C5 (the Needs lines are completed; no restatement).** The filed Needs lines miss these, which the routes use:
  - Layer 1: AbelianCategoriesWithLength §4(a), (b)(i) for G1; TensorAbelianEnvelopes 1.20 is not needed here.
  - Layer 2: TensorAbelianEnvelopes 1.20 for the dictionary, on the *Needs:* of 2.2, 2.4 and 2.5 (the items whose
    statements name π). AbelianCategoriesWithLength §1(a) stays.
  - Layer 3: TensorAbelianEnvelopes (1.4), (1.5), (1.8) (the classes RightExact, Biexact and PureRects that (3.6),
    (3.7), (3.9) name) and AbelianCategoriesWithLength §2(f) (composites of monos and epis, in (3.9)).
  - Layer 4: AbelianCategoriesWithLength §1(a) (the chosen zero object of the widening (4.5)) and §4(a), (b)(i) for
    4.0(f).
  - Layer 5: TensorAbelianEnvelopesPartVII 1.6 and 1.17 for the comparisons (prose); under G4, nothing more.
  - Layer 6: AbelianCategoriesWithLength §2(d) (f(U ∩ f⁻¹V) = f(U) ∩ V, used in the route of (6.4)).
  - Roadmaps on main (EnrichedCategories, PivotalSpherical, StableHomotopyKTheory) are comparisons, cited in prose,
    never on a *Needs:* line.
  - 1.2, 1.3 and 4.0(a), (b), (e) are the forms, for biproducts given by structure arrows in a category with cuts,
    of the Mathlib facts named in the filed Compare lines. The design writes them as such, with those citations,
    and gives the filed direct routes.
- **C6 (direct routes beside the library citations).** Two filed statements name the library's π, and their
  routes rest on the dictionary through TensorAbelianEnvelopes 1.20. The filing records that the source library
  proves them without the library of the tree. The design gives both routes, so that nothing but the clauses "= π"
  hinges on the comparison:
  - (2.2): a route from l to k exists by induction on the generation of the permutation (empty lists, a common
    head, the exchange of two heads, transitivity), with the symmetry of two blocks for distinct heads and an
    identity for equal ones;
  - (2.4), second claim, "any two routes are equal": by induction on a finite set S of labels outside which
    X_i = 1, writing X_i = Y_i ⊗ Z_i with Z_i = 1 except at one label j of S and Y_j = 1. By (2.3) both routes
    split as a ⊗ b after unzipping. The routes b for Z are identities by the first claim of (2.4), since at most
    one position of l carries a factor other than 1 (no repeated label). The routes a for Y are equal by induction
    on S. Unzipping is an isomorphism (Part V (4.3)). The base S = ∅ is the first claim of (2.4).
- **C7 (setting and encodings).** The category with cuts and its formal setting are those of
  AbelianCategoriesWithLength (its brief's C1); the tensor product is the strict one of TensorAbelianEnvelopes (1.1),
  with equalities of objects. Encodings stay out of statements:
  - the zero defaults of w(l, k), of the fixed homomorphism ⨂f and of the fixed rectangle ⨂g (Part V (4.6) and
    that brief's C11). Statements use w(l, k) only for l without repeated label and k ~ l, or for k not a
    permutation of l (filed §2 preamble);
  - the parenthesis of (3.3) ("the first claim holds for every f", by the Lean's total composition id∘f_i∘id) is a
    Lean note. The statement is for arrows f_i : S({i}) → T({i});
  - "the Lean's composition and addition are total" (filed Notation) is a Lean note; statements write g∘f and f + g
    only where the ends match;
  - the widening (4.5) reads a family over a subset as one over ι with part 0 and zero arrows. That is a
    construction, stated as such, with the chosen zero object.
- **C8 (notation and homonyms; the README says each once).**
  - A "biproduct diagram" (the library's Fork) is not Mathlib's `CategoryTheory.Limits.Fork` (a cone over a parallel
    pair).
  - A "finite biproduct" is the family's stack (Part VII (2.1)); Mathlib's stacks are sheaf-theoretic.
  - A "presentation" is Part III's subquotient presentation (the library's Slice), not a presentation by generators
    and relations, nor a slice category.
  - "Weave" is Part V's family over finite subsets; the source library also names the arrow w(l, k) `weave`. The
    README uses w(l, k) for the arrow.
  - "Route" is Part V's generated arrow between lists, not a path in a graph.
  - "Copower" here is the copower by a module (EnrichedCategories' tensor V ⊙ R), not Mathlib's copower by a set
    (the coproduct of copies used in `Mathlib/CategoryTheory/Generator/Basic.lean`).
  - An "interval" is a pair of cuts L ≤ U ≤ M(X) (6.1), not Mathlib's `Set.Icc` or an interval of real numbers; a
    "square" is a commuting square of maps of intervals (6.1), compared with Mathlib's `CategoryTheory.CommSq`.
  - The letters w, h, c, D of §6 are local to Layer 6. They are not the arrow w(l, k) of Layer 2 or the symmetries
    c_(X,Y). The README renames one set (for example h, c as kh, ck and w as wd) or says so at the head of
    Layer 6.
  - gap(U, V) is the relative rank rel of AbelianCategoriesWithLength §4(a) for the length.
  - "Strict" has the family's senses (TensorAbelianEnvelopes' brief, its C8).
  - Lean names of the roadmap avoid the source library's names (`Fork`, `Route`, `Weave`, `Good`, `Stack`, `Slice`,
    `Copower`, `Seg`, `Square`, `weave`, `miss`, `upto`, `zip`, `widen`).
- **C9 (the Checks are kept).** The filed Checks are part of the specification, in the design's own words. All
  were re-verified (report):
  - §2: with a repeated label uniqueness fails; for l = k = (i, i), id and c_(X_i,X_i) are routes, equal exactly
    when X_i is apart from itself (G2 explains it: they lie over different permutations of positions);
  - §4: for ι with one element and the biproducts of 4.0(d), τ is a direct sum of σ exactly when σ and τ are the
    same subquotient;
  - §5: V = 0 gives ι empty, X a zero object and g = 0; V = K and b = 1 give X = R;
  - §6: for L_p = L_q = 0, U_p = M(X), U_q = M(Y), (6.3) is rank–nullity len a + len(ker a) = rk X.
- **C10 (M3 and the library are compared only).** M3 (key OAI26RHE) is cited by printed number and page, never as a
  route: the opening of its §5.1 (p. 488), Definition 7.62 with the text around it and inequality (7.69) (p. 790).
  The README cites the library (key OAI26lib) by file and declaration, never by line. Verified examples:
  - Tensor/Route.lean (namespace Sheet; the class `Route` itself is Part V's): `Route.iso`, `Route.perm`,
    `Route.exists_of_perm`, `Route.unzip`, `Route.eq_id_of_apart`, `Route.unique`, `weave_comp`, `weave_swap`,
    `weave_append`, `Route.substitute`, `Route.rename`, `Route.nat`, `Route.map_ten`;
  - Weave/Zip.lean (namespace Sheet.Weave): `Good.hom_zip`, `Good.zip_singleton`, `Hom.eq_zip`, `Good.zip_comp`,
    `Good.zip_iso`, `Good.zip_group`;
  - Linear/Copower.lean: `Copower`, `Copower.exists_gen`, `Copower.exists_single`, `Copower.rk`, `Copower.ext`,
    `Copower.desc`, `Copower.desc_iso`, `Copower.tensor`, `Copower.ext₂`, `Copower.ext₃`;
  - C05/Realize/Segment.lean: `Seg.Map.euler`, `Seg.Map.rank`, `Seg.Map.nonneg`, `Seg.Square.h_le`,
    `Seg.Square.c_le`, `Seg.Square.h_diff`, `Seg.Square.pull`, `Seg.Square.push`.
- **C11 (the acceptance test).**
  - `Suggested.lean` states, with `sorry`: uniqueness of routes without repeated labels (2.4, second claim) and the
    positional coherence G2 (2.9); existence and uniqueness of the product of a family of arrows over finite sets
    (3.3); independence of the basis for copowers (5.4) and the copower of a tensor product (5.6, first claim); the
    identity (6.3) and the pulling and pushing inequalities (6.7), (6.8).
  - It uses only the minimal definitions these need: a category with cuts and a length, a strict symmetric tensor
    product, routes, weaves and their homomorphisms, finite biproducts, a linear structure, Compatible, intervals
    and their maps. They must agree with the Suggested.lean files of AbelianCategoriesWithLength,
    TensorAbelianEnvelopes, TensorAbelianEnvelopesPartV and TensorAbelianEnvelopesPartVII once those exist.
  - No sorry'd data and no `set_option`; imports of the Mathlib modules needed (lists and permutations, finite
    sets, bases, tensor products of modules), not all of Mathlib.

## Final targets

C is a small additive category with cuts (AbelianCategoriesWithLength §1(a)), not assumed abelian. ⊗ is the
strict symmetric tensor product of TensorAbelianEnvelopes (1.1); classes are assumed only where named
([Tensor], [Rectangle], [PureRects], [RightExact], [Biexact], [ProductLength], [Linear K], [Compatible K]). Locators
are filed items (C1). Every filed theorem is T1: the route written is complete from Mathlib, the cited suppliers and
earlier items, and the source library proves each by a closed term (C10), except the items marked written here.

1. **Binary biproducts given by their structure arrows (1.1)–(1.5).**
   - A biproduct diagram d is (A, B, T; i₀, i₁, p₀, p₁) with the five relations; box_d(U, V) = p₀⁻¹(U) ∩ p₁⁻¹(V)
     (1.1, recalled from TensorAbelianEnvelopesPartVII 2.1).
   - The rules of AbelianCategoriesWithLength §3(a), (b)(i), (ii) hold for d: box_d(U, V) = i₀(U) + i₁(V), the
     coordinates of a box, im i₀ = ker p₁, im i₁ = ker p₀ with two short exact pairs, and joint cancellation
     (1.2).
   - **Last clause of 1.2 (G1, written here):** for every charge q and any cuts U, V,
     q(box_d(U, V)) = q(U ∩ M(A)) + q(V ∩ M(B)); for a length and U ≤ M(A), V ≤ M(B), len box_d(U, V) = len U +
     len V.
   - Matrices of arrows: entries, uniqueness, additivity, composition by the product of matrices; diagonal arrows
     carry boxes to boxes and preimages of boxes to boxes, have the boxes of the images and kernels, and are mono,
     epi or iso when both entries are (1.3).
   - [Tensor]: d ⊗ X and X ⊗ d are biproduct diagrams; [a] ⊗ f = [a_(jk) ⊗ f] and f ⊗ [a] = [f ⊗ a_(jk)];
     [Rectangle]: box_d(U, V)·W = box_(d⊗X)(U·W, V·W) and the same on the left (1.4).
   - Doubling: X ⊗ (1 ⊞ 1) is a biproduct diagram with both summands X; the diagonal arrow of (f, f) is
     f ⊗ id_(1⊞1); [Rectangle]: box(U, U) = U·M(1 ⊞ 1) (1.5).
2. **Coherence for reordering tensor factors (2.1)–(2.8), and G2 (2.9).** [Tensor]; X, Y families of objects over
   a set I; routes and w(l, k) as in TensorAbelianEnvelopesPartV 4.6.
   - A route from l to k is an isomorphism, k ~ l, its inverse is a route from k to l, and it is a route for any
     family agreeing with X on l (2.1).
   - **Existence (2.2):** if k ~ l there is a route; π(l, k) is one (C6 gives the direct route).
   - Products of families split routes after unzipping (2.3).
   - **Uniqueness (2.4):** if the factors at any two positions of l are apart, every route is the identity; if l
     has no repeated label, every route from l to k is π(l, k), so any two are equal (C6).
   - The arrows w(l, k) for l without repeated label and k ~ l: w(l, k) = π(l, k); identity, composites, inverses,
     equal families, apart factors, unzipping, the symmetry of two blocks and products of blocks (2.5).
   - Naturality (2.6), substitution along lists of lists, maps of labels and products of routes (2.7), and
     w(l, k)(U_l) = U_k under [Rectangle] (2.8).
   - **2.9 (G2), positional coherence:** see the general statements below.
3. **Tensor products over finite index sets (3.1)–(3.9), and 3.10.** [Tensor]; S, T, P, Q weaves on a set I,
   goodness as in TensorAbelianEnvelopesPartV 4.6.
   - Homomorphisms compose; for good S, T, a homomorphism has F(∅) = unit_T∘unit_S⁻¹, is multiplicative on
     disjoint unions, is determined on s by its values at the singletons of s, and its inverse is a homomorphism when
     all values are isomorphisms (3.1).
   - Grouping along p : J → finite subsets of I, its rules, and goodness, homomorphisms and rectangles under grouping
     for pairwise disjoint p(j) (3.2).
   - **Existence and uniqueness (3.3):** for good S, T and arrows f_i : S({i}) → T({i}), ⨂f is the one homomorphism
     with the values f_i at the singletons.
   - Functoriality of ⨂ in the family, identities, composites, inverses and grouping (3.4); the unit weave, strict
     unit and associativity of products of weaves, goodness of S·T, the symmetry homomorphism and products of
     homomorphisms (3.5).
   - Rectangles [Rectangle]: determined by their values at singletons, the unique rectangle ⨂g, monotonicity,
     M(S(s)) as a rectangle, meets under [PureRects], products of rectangles, grouping (3.6).
   - Images and preimages of rectangles under homomorphisms, im (⨂f)(s) = (⨂(im f_i))(s), epis, and the preimage
     formula under [PureRects] (3.7).
   - The weave of ordered products s ↦ X_s with the arrows w is good; unzipping, f_s and U_s are its products
     (3.8).
   - [Biexact]: products of monos are mono; [RightExact]: products of epis are epi; [Rectangle], a length and
     [ProductLength]: len G(s) = Π_(i∈s) len G({i}), rk S(s) = Π rk S({i}), len F(s) = Π len F({i}),
     len (⨂f)(s) = Π len f_i, len (⨂g)(s) = Π len g_i (3.9).
   - **3.10 (written here; from the filed Compare, C3):** for good S with S({i}) = X_i, the unique homomorphism from S
     to the weave of ordered products with identities at the singletons is an isomorphism; it carries (⨂f)(s) to
     f_s and, with [Rectangle], (⨂g)(s) to g_s. So a good weave is determined, up to this unique isomorphism, by its
     values at the singletons.
4. **Finite biproducts and finite direct sums of presented subquotients (4.0)–(4.5).** s, a, b, m biproducts over
   a finite set ι (TensorAbelianEnvelopesPartVII 2.1); presentations as in TensorAbelianEnvelopesPartIII 1.1.
   - **4.0 (the filed facts (a)–(e), C1):** (a) joint cancellation, lifts and descents, matrix arrows as lifts of
     descents; (b) box criteria, coordinates of a box, box(M(X_i)) = M(T(s)), diagonal arrows mono or epi exactly
     when all entries are; (c) rk T(s) = Σ rk X_i; (d) the one-part biproduct; (e) [Tensor] the tensor product of two
     biproducts over ι × κ. **(f) (G1, written here):** for every charge q and any cuts U_i,
     q(box(U_i)) = Σ_i q(U_i ∩ M(X_i)); (c) is the case of a length and U_i = M(X_i). Then the remark moved from
     filed §1 (C3).
   - Direct sums of presentations along (a, b) (4.1); ends and boxes, push and pull of boxes (4.2); universal
     properties (i)–(vi) (4.3), with the converses of (i), (ii) written here; existence from diagonal arrows (4.4);
     widening along a decidable condition (4.5).
5. **Copowers (5.1)–(5.6), and 5.7.** C is [Linear K] (TensorAbelianEnvelopesPartVII 1.2); under G4, K is a
   commutative ring and "of finite dimension" reads "free with a finite basis".
   - A K-linear g : V → Hom(R, X) is a copower if, for some basis (b_i) of V over a finite set ι, X is the total of
     a biproduct with all parts R and inclusions g(b_i) (5.1).
   - Existence for V with a finite basis, and g(b) = id_R for a basis of one vector (5.2).
   - **Universal property (5.3):** joint cancellation, descent of every K-linear t : V → Hom(R, Y), and its form along
     l : V → W, h : W → Hom(S, Y), d : R → S.
   - **Independence of the basis (5.4):** copowers g of R by V and h of S by W, an isomorphism d : R → S and a linear
     isomorphism e : V → W give a unique isomorphism a : X → Y with a∘g(v) = h(e(v))∘d.
   - Size (5.5): with a length, rk X = dim V·rk R (under G4, the rank of V for K nontrivial, and the number of basis
     vectors in general); images of arrows out of X are bounded by D when all a∘g(v) are.
   - **Tensor products (5.6):** [Tensor], [Compatible K]: a copower k of R ⊗ S by V ⊗_K W with
     k(v ⊗ w) = g(v) ⊗ h(w); [Tensor]: joint cancellation for g(v) ⊗ h(w), and for three copowers.
   - **5.7 (written here; from the filed opening of §5, C3):** a K-linear g : V → Hom(R, X) with V of finite dimension
     (G4: free with a finite basis) that is universal, that is, every K-linear t : V → Hom(R, Y) is a∘g for exactly
     one a : X → Y, is a copower in the sense of (5.1). Route as filed, by the dual basis.
6. **Kernel and cokernel lengths on intervals of subobjects (6.1)–(6.8), and G3 (6.9).** A length is given from
   (6.2) on.
   - Intervals p = (L_p, U_p) on X, maps a : p → q, onto maps, ker(p, a, q) = U_p ∩ a⁻¹(L_q), squares; w(p),
     h(p, a, q), c(p, a, q) and the defect D(p, a, q; x, y) (6.1). The Remark (written here) reads them through
     valid presentations as rk Q_σ, len(ker ā) and rk Q_τ − len ā (TensorAbelianEnvelopesPartIII 1.7, 2.1, 2.5, 2.7,
     2.13, 2.15).
   - L_p ≤ ker, h ≥ 0, c ≥ 0, c = 0 for onto maps, a(ker) ≤ L_q (6.2).
   - **Euler identity (6.3):** h(p, a, q) = w(p) − w(q) + c(p, a, q), hence
     D(p, a, q; x, y) = c(p, a, q) + (len U_p − len x) − (len U_q − len y).
   - The splitting (6.4) of len x − len L_p for x ≤ U_p; the three bounds (6.5).
   - Squares (6.6): the transposed square, f(ker) ≤ ker, the induced map of kernel intervals, and the three
     inequalities h(p,a,q) ≤ h(p,f,r) + h(r,b,s), c(r,b,s) ≤ c(p,a,q) + c(q,g,s),
     h(r,b,s) − h(p,a,q) ≤ c(p,f,r) − (h(p,f,r) − h(q,g,s)).
   - **Pulling back (6.7):** for x ≤ U_r and L_s ≤ y,
     D(p, a, q; U_p ∩ f⁻¹(x), U_q ∩ g⁻¹(y)) ≤ D(r, b, s; x, y) + c(p, f, r) + h(q, g, s).
   - **Pushing forward (6.8):** for x ≤ U_p, y ≤ U_q, L_q ≤ y and a(x) ≤ y,
     D(r, b, s; f(x) + L_r, g(y) + L_s) ≤ D(p, a, q; x, y) + c(p, f, r) + c(p′, a, q′), with
     p′ = (L_p, ker(p, f, r)) and q′ = (L_q, ker(q, g, s)).
   - **6.9 (G3):** see below.

### General statements beside the filed ones (principle 3)

- **G1, charges of boxes (last clause of 1.2 and clause 4.0(f); written here; T1).**
  - *Statement.* For every charge q (AbelianCategoriesWithLength §4(a)), every biproduct diagram d and any cuts U,
    V: q(box_d(U, V)) = q(U ∩ M(A)) + q(V ∩ M(B)). For every biproduct s over a finite set ι and any cuts U_i:
    q(box(U_i)) = Σ_i q(U_i ∩ M(X_i)).
  - *Why.* The filing states only the case of a length and U_i = M(X_i) (4.0(c), rk T(s) = Σ rk X_i), while
    AbelianCategoriesWithLength §4(b)(v) states c(U ⊞ V) = c(U) + c(V) for every charge on the chosen biproduct.
    RecordingOnMatchedPairs (#46392) applies len box_d(U, U′) = len U + len U′ to biproduct diagrams and cites "§1(1.2)"
    of this part for it. As filed, (1.2) does not state it.
  - *Route.* box_d(U, V) = i₀(U) + i₁(V) (1.2); i₀(U) ∩ i₁(V) ≤ im i₀ ∩ im i₁ = ker p₁ ∩ ker p₀ = 0, since every x of T
    is i₀p₀x + i₁p₁x; so q of the sum is the sum by AbelianCategoriesWithLength §4(b)(i). Rank–nullity for the mono
    i₀ gives q(i₀(U)) = q(U ∩ M(A)). The finite form is the same, by induction on ι, with box(U_i) = Σ_i inc_i(U_i)
    and pr_i killing every inc_j(U_j), j ≠ i.
- **G2, positional coherence for routes (id 2.9; written here; T1).**
  - *Setting.* [Tensor]; X a family of objects over a set I; l, k lists of the same length n; a permutation σ of
    {0, …, n − 1} with k_(σ(j)) = l_j for every j (position j of l goes to position σ(j) of k).
  - *Definition.* "f is a route for X from l to k over σ" is generated like a route (TensorAbelianEnvelopesPartV
    4.6): the identity over the identity; the symmetry of two blocks l₁, l₂ over the exchange of the two blocks of
    positions; f ⊗ g over the juxtaposition of the two permutations; g∘f over the composite permutation.
  - *Statement.* (i) Every route from l to k is a route over some σ. (ii) For every σ with k_(σ(j)) = l_j there is a
    route over σ. (iii) Two routes from l to k over the same σ are equal. If l has no repeated label, only one σ
    exists, so (iii) contains the second claim of (2.4). The Check of (2.4) is the case l = k = (i, i): id lies over
    the identity and c_(X_i,X_i) over the transposition.
  - *Why.* This is the coherence theorem for symmetric monoidal categories in the strict setting, at full generality:
    structural arrows are determined by the permutation of positions they induce. The filed (2.4) is its case
    without repeated labels, and its Check shows why the labels alone do not suffice. Tau Ceti's reordering is
    indexed by `List.Perm` and its docstring says the positional form is not formalized.
  - *Route.* Let Y be the family over {0, …, n − 1} with Y_j = X_(l_j), so Y along (0, …, n − 1) is X_l. By induction
    on the generation, a route for X from l to k over σ is a route for Y from (0, …, n − 1) to the list with j at
    position σ(j); more generally, for any list m of distinct labels in a set J with a map e : J → I and
    X_(e(m_j)) = X_(l_j), it is a route for the family j′ ↦ X_(e(j′)) from m to m reordered by σ (identities and
    symmetries of blocks directly, products block by block, composites through the intermediate list, which again has
    distinct labels). Both lists have distinct labels, so (iii) follows from the second claim of (2.4) (with its
    direct route, C6). (i) by induction on the generation. (ii) by (2.2) for Y between the two position lists and
    (2.7)(ii) along j ↦ l_j, which keeps the permutation.
- **G3, the Euler identity for charges (id 6.9; written here; T1).**
  - *Statement.* Let κ be a charge (AbelianCategoriesWithLength §4(a)), not necessarily monotone, and define w_κ,
    h_κ, c_κ and D_κ as in (6.1) with κ in place of len. For a : p → q between intervals, (6.3) and (6.4) hold with
    κ in place of len, and a(ker(p, a, q)) ≤ L_q holds without any length.
  - *Why.* The filed routes of (6.3) and (6.4) use only rank–nullity and the two formulas for the relative rank
    (AbelianCategoriesWithLength §4(a), (b)(ii)), which hold for every charge. TensorAbelianEnvelopesPartIII 2.13, the
    reading of the Remark, is stated for charges. The inequalities (6.2), (6.5)–(6.8) use monotonicity and stay
    stated for lengths.
  - *Route.* As filed for (6.3) and (6.4), with κ in place of len.
- **G4, rings in place of fields and finite free modules in place of finite-dimensional spaces (a convention on the
  statements of Layer 5; T1).**
  - *Statement.* Layer 5 is stated for a commutative ring K, with TensorAbelianEnvelopesPartVII's [Linear K] for
    rings (that brief's G0). "V of finite dimension" reads "V free with a finite basis" in (5.2) and 5.7; (5.5) reads
    rk X = (number of vectors of the basis of (5.1))·rk R, which is `Module.finrank` K V·rk R for K nontrivial; (5.6)
    uses `Module.Basis.tensorProduct`. The filed fields are the instance, and the ids stay.
  - *Why.* No filed route of §5 divides by a scalar. They use a finite basis, its dual coordinates, bilinearity of
    composition and the basis of a tensor product, all of which exist over a commutative ring for finite free
    modules (`Module.Free.chooseBasis`, `Module.Basis.coord`, `Module.finrank_eq_card_basis`,
    `Module.Basis.tensorProduct`). The source library's `[Field K]` is used only through `finBasis`.
  - *Unchanged.* The consumers state their uses over fields and are served by the instance. For K the zero ring every
    object is zero (id_X = 0), and every statement holds trivially.

## Suppliers

Each cited supplier statement was read where it stands (report, "Supplier contracts"). None is on main or in a
content pull request (C4).

- **TensorAbelianEnvelopes (base; brief `packages/TensorAbelianEnvelopes/target.md`, design #47178).** Its filed
  text has every item this filing cites, at the same number and with the stated content: (1.1) the strict tensor
  product (its Mathlib comparison is item 1.20 of the brief); (1.2) apartness; (1.4), (1.5) RightExact and Biexact;
  (1.6) rectangle structures with distributivity over + and (f ⊗ g)(U·V) = f(U)·g(V); (1.7), (1.8) FlatRects and
  PureRects; (1.14) factorisation, inverse of c, c_(1,X) = 1; (1.15) additivity; (1.16) tensor of isomorphisms;
  (1.17) apartness is symmetric and passes to products; (2.2) monotone products, (f ⊗ 1)(U·V) = f(U)·V,
  im(f ⊗ g) = im f·im g; (2.7) meets and preimages of products under PureRects; (3.3) Biexact gives tensors of monos;
  (4.1) ProductLength with len M(1) = 1; (4.2) rk 1 = 1 and multiplicativity. The base's brief lists this part as a
  consumer of (1.1), (1.6), (1.14)–(1.17), (2.1), (2.2), (2.7), (4.1), (4.2).
- **TensorAbelianEnvelopesPartIII (brief on the board, design #47197).** (1.1), (1.2), (1.7), (2.1), (2.2),
  (2.4)–(2.7), (2.9), (2.13), (2.15), (2.17), all read in its filed text. That brief lists this part as a consumer.
- **TensorAbelianEnvelopesPartV (brief on the board, design #47225).** (4.1)–(4.3) and the definitions (4.6). That
  brief (its C11) fixes w(l, k), ⨂f and ⨂g as definitions by choice with zero defaults and says that this part proves
  their laws only where the chosen object exists.
- **TensorAbelianEnvelopesPartVII (brief on the board, design #47239).** (1.2), (1.3), (1.7), (1.17) and the last
  clauses of its 1.6 and 1.17 (the Mathlib comparisons, its C3); (2.1)–(2.3). Its G0 states linear structures over
  commutative rings, which G4 uses. That brief lists this part as a consumer and says Part VII states none of the
  facts 4.0(a)–(e).
- **AbelianCategoriesWithLength (brief on the board, design #46901).** §1(a), (d); §2(a)–(f); §3(a), (b)(i)–(v);
  §4(a), (b)(i)–(iii), (v), (d), (e). All read in its filed text.
- **Mathlib (pinned; names checked by elaboration, report).** `CategoryTheory.Limits.BinaryBicone`,
  `CategoryTheory.Limits.isBinaryBilimitOfTotal`, `CategoryTheory.Limits.IsBilimit.binary_total`,
  `CategoryTheory.Biprod.ofComponents`, `CategoryTheory.Biprod.ofComponents_comp`,
  `CategoryTheory.Biprod.ofComponents_eq`, `CategoryTheory.leftDistributor`, `CategoryTheory.rightDistributor`,
  `CategoryTheory.Limits.biproduct.hom_ext`, `CategoryTheory.Limits.biproduct.hom_ext'`,
  `CategoryTheory.Limits.biproduct.lift_π`, `CategoryTheory.Limits.biproduct.ι_desc`,
  `CategoryTheory.Limits.biproduct.matrix`, `CategoryTheory.Limits.biproduct.matrix_π`,
  `CategoryTheory.kernelCokernelCompSequence_exact`, `Module.Basis.tensorProduct`; for G4 `Module.Free.chooseBasis`,
  `Module.Basis.coord`, `Module.finrank_eq_card_basis`; `List.Perm` and `Finset.prod` for the index calculus.
- **Tau Ceti (pinned; checked by elaboration).** `TauCeti.listTensor`, `TauCeti.listTensorMap`
  (TauCeti/CategoryTheory/Monoidal/ListTensor.lean); `TauCeti.listTensorPermIso`, `TauCeti.listTensorPermIso_self`,
  `TauCeti.listTensorPermIso_trans`, `TauCeti.listTensorPermIso_inv`, `TauCeti.listTensorPermIso_cons`,
  `TauCeti.listTensorPermIso_swap`, `TauCeti.listTensorPermIso_append_hom`,
  `TauCeti.listTensorPermIso_perm_append_comm_assoc_hom`, `TauCeti.listTensorPermIso_hom_naturality`,
  `TauCeti.eq_listTensorPermIso_hom` (TauCeti/CategoryTheory/Monoidal/Braided/ListTensor.lean);
  `TauCeti.CategoryOfOperators` (TauCeti/CategoryTheory/CategoryOfOperators/SymmetricMonoidal.lean), a comparison.
- **Roadmaps on main, comparisons only.** EnrichedCategories §4.1.1 and §8.1.3; PivotalSpherical §6.5;
  StableHomotopyKTheory §4.23 and §4.25. Each was read at its section.
- **Additions.** The filing asks no supplier for an addition, and none is needed. G1–G4 are stated here.

## Consumers

Board items that cite this part by item (issue bodies read as data; filed numbers, C1). No roadmap on main or in an
open pull request names this part.
- **FunctorsOnRankUltraproductsPartII (#46329):** the facts on finite biproducts, cited as "§4, known facts
  (a)–(c)", "§4(b)" and "§4, known fact (c)", for arrows, boxes and ranks of the finite sums of rank ultraproducts.
  These are 4.0(a)–(c).
- **RecordingOnMatchedPairs (#46392):** (1.1)–(1.5), biproduct diagrams, matrices of arrows and doubling, for packs
  over 1 ⊞ 1; it also cites "§1(1.2)" for len box_d(U, U′) = len U + len U′, which is the last clause of 1.2 (G1).
- **RecordingOnMatchedPairsPartII (#46393):** (1.2)–(1.4), entries of matrix arrows, monos and epis of the summand
  arrows, diagonal arrows of isomorphisms, tensoring a matrix arrow.
- **CoherentArithmeticCategoriesPartIV (design #47295):** its brief (C9, C11) cites "§4(b)" for two box clauses and
  "§4(e)" for the tensor product of finite biproducts, if this part is earlier in the order when its design runs.
  These are 4.0(b) and 4.0(e).
- **Order.** This part goes after AbelianCategoriesWithLength, TensorAbelianEnvelopes, TensorAbelianEnvelopesPartIII,
  PartV and PartVII, and before the four consumers above. It cites none of Parts II, IV and VI, and none of its
  suppliers cites it, so there is no cycle.
- **Uses named by filed §7:** doubling, direct sums, good weaves with their lengths, grouping and widening, kernel
  and cokernel lengths of arrows between intervals of terms, copowers with their ranks and tensor products, and
  routes that reindex tensor products over a finite set, in the collection's later proofs. **End goal named by the
  filing:** RankAndOrderOfVanishing, through the roadmaps on arithmetic categories with a degree.

## Sources

Every text below was read through the sources service. None is missing, and no references request was made.
`packages/TensorAbelianEnvelopesPartVIII/sources.toml` records both keys (0 problems on `sources check`).

- **OAI26lib.** OpenAI, the formal library in the authors' repository openai/math at commit 25d68c0, folder
  lean/OAI/NumberTheory/BSD/RADCOM (Apache-2.0; licence class author-page, certified). Machine-written; read as text;
  cited by file and declaration name (C10).
  - Keyed by Cat/Weave/Zip.lean. The other 21 files of the filed Source lines were read at the same commit: Cat/{Fork,
    ForkMat, ForkTensor}, Cat/Tensor/{Route, Of}, Cat/Weave/{Assembly, Group, Tensor, Rect, Length},
    Cat/Slice/{StackDefs, Stack}, Cat/Stack/{Widen, Basic, Box, Mat, Plus, Tensor, Length}, Cat/Linear/Copower and
    C05/Realize/Segment.
  - The filed line ranges checked (Route.lean, Zip.lean, Copower.lean, Segment.lean) land on the declarations they
    name, and no file has a `sorry` or an axiom.
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, OpenAI Math
  Release preprint, December 19, 2026 edition (M3), same repository and commit (author-page, certified). Not
  refereed; compared only (C10). Printed pages equal page positions. Locators: the opening of §5.1 (p. 488);
  Definition 7.62 with the text before and after it, and (7.69) (p. 790).
- No book or paper is needed. The filed "written here" items (the Remarks of §§1 and 6, the Checks, the converses
  of (4.3), the opening of §5, the dictionary of §2, the Compare of §3) and G1–G4 each have a complete route from
  Mathlib, Tau Ceti, the cited suppliers and earlier items (report, "Check of the filed mathematics").

## Risks

- **R1 (the bases are not designed; the order).** AbelianCategoriesWithLength, TensorAbelianEnvelopes,
  TensorAbelianEnvelopesPartIII, PartV and PartVII have briefs and open design jobs, but no design README.
  - Their designs may renumber. This brief cites their filed numbers, and the design re-checks them (C4).
  - This part must come after all five in the merge order, and before its four consumers. None of them is in the
    merge order yet.
- **R2 (Suggested.lean has no pinned base).** Neither library has categories with cuts, strict tensor products on
  them, routes or weaves. The acceptance test restates minimal definitions (C11) that must match the bases'
  acceptance tests once those exist.
- **R3 (the comparisons are the bases').** The dictionary of §2 (π, through TensorAbelianEnvelopes 1.20 with identity
  associators and unitors) and the Compare of §5 (through the last clauses of TensorAbelianEnvelopesPartVII 1.6 and
  1.17) depend on how those designs state the comparisons. If the base writes the identities as `eqToHom`, the
  equalities "= π(l, k)" carry that transport. C6 keeps existence and uniqueness of routes independent of it; only
  the clauses naming π depend on 1.20.
- **R4 (restating the library).** 1.2, 1.3 and 4.0(a), (b), (e) lie on top of Mathlib's biproduct facts, and (2.2),
  (2.4), (2.5) on Tau Ceti's reordering. Writing them as new theory would plan them twice. C5, C6 and C10 fix the
  form: the setting's version, with the citation and the filed direct route.
- **R5 (encodings).** The zero defaults of w(l, k), ⨂f and ⨂g, the total composition behind the parenthesis of
  (3.3), and the parts 0 of the widening (C7).
- **R6 (homonyms).** Fork, stack, slice, weave and the arrow `weave`, route, copower by a set against copower by a
  module, interval, square, and the letters w, h, c of Layer 6 against w(l, k) and c_(X,Y) (C8).
- **R7 (section-check pitfalls).** The bare form for the five board-only suppliers on *Needs:* lines and in
  Dependencies paragraphs together (C4); the forward prose pointers of the §§2, 3 preambles (C3); no "*Needs:*"
  marker with signed board-only names in a Conventions bullet; "Name, Part …" forms; the process-word scan, which
  refuses the British spelling of "catalog".
- **R8 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its own
  route, and they are cited as locators and for comparison. Both are legally readable on the authors' repository
  (Apache-2.0).
