# Triage report: TARGET-TensorAbelianEnvelopesPartVIII (board issue #46113)

**Verdict: `part-ii`, base TensorAbelianEnvelopes, name TensorAbelianEnvelopesPartVIII.** The brief is
`packages/TensorAbelianEnvelopesPartVIII/target.md`. No references request was made: both texts the filing cites
are on the authors' repository and were read through the sources service.

## Why this verdict

- **Not a merge.** No open target or design plans biproduct diagrams with matrices of arrows in a category with
  cuts, routes between lists, tensor products over finite sets of indices (weaves), direct sums of subquotient
  presentations, copowers by modules in a category with cuts, or kernel and cokernel lengths of arrows between
  intervals of cuts. Four board items consume these objects and cite this part item by item (below). They plan other
  objects: rank ultraproducts (FunctorsOnRankUltraproductsPartII), matched pairs and projectors
  (RecordingOnMatchedPairs I, II), echelons and projectors (CoherentArithmeticCategoriesPartIV).
- **Not a duplicate.** The pinned libraries own setting-free forms: Mathlib's biproducts and matrices of arrows, and
  Tau Ceti's reordering of ordered tensor products along lists. EnrichedCategories §4.1.1 owns tensors in enriched
  categories, and PivotalSpherical §6.5 asks for a finite copower API in fusion categories. None of them states these
  objects for an additive category with cuts and a strict symmetric tensor product. None states products over
  finite sets of indices with images, preimages and lengths, or the interval calculus of §6. The brief makes the
  library facts citations (C5, C6, R4).
- **Part II, not a new roadmap.** Every hypothesis is a structure of TensorAbelianEnvelopes (the strict tensor
  product, apartness, rectangle classes, ProductLength), of its Parts III, V and VII (presentations; ordered
  products, interchange, weaves and routes; linear structures and finite biproducts), or of
  AbelianCategoriesWithLength. §§2, 3 prove the laws of the notions that Part V (4.6) defines and leaves without laws
  (Part V brief, its C11). The family's convention is `part-ii` on Part I (Parts II–VII).

## Searches

**Board.**
- `packages/*/filed.md` and `packages/*/target.md` for "TensorAbelianEnvelopesPartVIII", "TensorAbelianEnvelopes
  Part VIII" and for the objects: copower, kernel length, cokernel length, good weave, biproduct diagram,
  listTensorPermIso.
  - Hits on the objects are prose of the family's other parts, and unrelated uses of "copower" (legal copowers
    [a_i]_i of RestrictionToSynchronizedIntervalsPartVIII) and "cokernel length" (InterpolationAtRetainedPlaces, of
    another manuscript definition).
  - The citing briefs are CoherentArithmeticCategoriesPartIV (C9, C11, R5), TensorAbelianEnvelopes,
    TensorAbelianEnvelopesPartV and PartVII.
- The 76 open target issues without a package folder: issue bodies read as data. Only #46329, #46392 and #46393
  cite this part. No other body mentions copowers, coherence for reordering, tensor products over finite sets,
  biproduct diagrams or direct sums of presentations. #46074 and #46266 mention kernels and cokernels of other
  objects (Serre classes, rank ultraproducts).
- Board git history: no design README exists for AbelianCategoriesWithLength or for any TensorAbelianEnvelopes part
  (`git log --all -- packages/<Name>/design/README.md` is empty for each). None of them is in the merge order.
- Merge order: no TensorAbelianEnvelopes or AbelianCategoriesWithLength entry. StableHomotopyKTheory is at line 26.

**Roadmaps on main and in the open pull requests** (`roadmaps grep`, README only, `-i`).
- "unbiased (monoidal|tensor)", "tensor product over (a )?finite (set|index)", "listTensorPermIso": no match.
- "finite copower" and "copower": PivotalSpherical §6.5 on main (fusion categories, a copower API with a
  basis-independent comparison), TensorEndomorphismLocalizations (open #6764, which takes the copower from
  PivotalSpherical §6.5), DistinguishedObjectsAndQuasiHopfIntegrals (fusion). These are comparisons, in another
  setting.
- "kernel length", "cokernel length": Dieudonné modules (PELModuli M2.13, AbelianSchemesAndArithmeticModuliPartII
  F1.1), Euler systems, DeformationAndDerivedPatchingAlgebra (dimension zero), InterpolationAtRetainedPlaces
  (another manuscript's gap). None is the interval calculus of §6.
- "coherence theorem for symmetric", "symmetric monoidal coherence": StableHomotopyKTheory §4.23 (the permutative
  strictification) and uses of the words in other settings. None states routes or positional coherence.
- `roadmaps show TensorAbelianEnvelopesPartVIII`: no such roadmap. `roadmaps grep --fixed TensorAbelianEnvelopes`:
  no roadmap on main or in a pull request names the family. The name is free.

**Pinned libraries.**
- Mathlib: `copower` occurs only for set-indexed coproducts (Generator/Basic, Adjoint functor theorems) and in a TODO
  of Monoidal/Action/Basic. No tensor product over a `Finset` in a monoidal category. Biproduct and matrix names
  were checked (below).
- Tau Ceti: no tensor over finite sets. `TauCeti.listTensor`, `TauCeti.listTensorMap` (Monoidal/ListTensor.lean,
  namespace TauCeti), `TauCeti.listTensorPermIso` and its rules (Monoidal/Braided/ListTensor.lean, public, namespace
  TauCeti), and `TauCeti.CategoryOfOperators` (CategoryOfOperators/SymmetricMonoidal.lean). The docstring of
  Braided/ListTensor.lean says that a `List.Perm` does not record which occurrences of a repeated label are
  exchanged, and that the positional form of coherence is not formalized there. G2 states that form in this
  setting.

**Names checked by elaboration.** A scratch file with one `#check @Name` per name, run with `lake env lean` from the
content checkout: the 24 Mathlib names of the brief elaborate with no error.
- `CategoryTheory.Limits.BinaryBicone`, `isBinaryBilimitOfTotal`, `IsBilimit.binary_total`;
  `CategoryTheory.Biprod.ofComponents`, `ofComponents_comp`, `ofComponents_eq`; `CategoryTheory.leftDistributor`,
  `rightDistributor`.
- `CategoryTheory.Limits.biproduct.hom_ext`, `hom_ext'`, `lift_π`, `ι_desc`, `matrix`, `matrix_π`;
  `CategoryTheory.kernelCokernelCompSequence_exact`.
- `Module.Basis.tensorProduct`, `Module.Free.chooseBasis`, `Module.Basis.coord`, `Module.finrank_eq_card_basis`;
  `List.Perm`, `Finset.prod`, `CategoryTheory.CommSq`, `CategoryTheory.Limits.Fork`, `Set.Icc`.

The Tau Ceti modules have no `.olean` on this host, so the Tau Ceti names were confirmed in the pinned source instead:
each `listTensorPermIso_*` rule and `eq_listTensorPermIso_hom` is declared exactly once, public, in namespace
TauCeti. The filed Compare's reading of `Biprod.ofComponents` was checked against its signature: f₁₂ goes from the
first summand of the source to the second of the target, so [a] is `ofComponents a₀₀ a₁₀ a₀₁ a₁₁`.

## Consumers (issue bodies read as data)

- **FunctorsOnRankUltraproductsPartII (#46329):** "TensorAbelianEnvelopes Part VIII §4, known facts (a)–(c): rules
  for arrows, boxes and ranks of finite biproducts", "§4(b) among the known facts", "§4, known fact (c)", "§4, known
  fact (a)", on its Needs lines and routes. These map to 4.0(a)–(c).
- **RecordingOnMatchedPairs (#46392):** "§1 (biproduct diagrams, matrices of arrows, doubling)",
  "§1(1.1)–(1.5)", "(1.8) Use … §1(1.2)–(1.5)". It also writes "len box_d(U, U′) = len U + len U′ (§4(b)(v)
  there; for diagrams by TensorAbelianEnvelopes Part VIII §1(1.2))". As filed, (1.2) does not state this; G1 adds it
  as the last clause of 1.2.
- **RecordingOnMatchedPairsPartII (#46393):** "§1(1.2)", "§1(1.3)" (entries of matrix arrows; diagonal arrows of
  isomorphisms), "§1(1.4)" (tensoring a matrix arrow).
- **CoherentArithmeticCategoriesPartIV (design #47295; brief C9, C11, R5):** "§4(b)" (pr_j(box U) = U_j and the
  criterion U ≤ box) and "§4(e)" (tensor product of finite biproducts), to be cited if this part is earlier in the
  order. These map to 4.0(b), 4.0(e).

## Supplier contracts (read in the suppliers' filed texts)

- **AbelianCategoriesWithLength** (filed text in `packages/AbelianCategoriesWithLength/filed.md`):
  - §1(a) gives the chosen zero object and biproduct; §1(d) the lattice of all cuts with modularity.
  - §2(a)–(f) give the adjunction, composition, the modular identities f(U ∩ f⁻¹V) = f(U) ∩ V and
    f⁻¹(V + fU) = f⁻¹V + U, and mono, epi and inverses.
  - §3(a) gives matrices and the two short exact pairs; §3(b)(i)–(v) boxes, coordinates, criteria, and f ⊞ g on
    boxes, images and kernels ((iv) is the rule (1.3) cites for diagonal arrows).
  - §4(a) gives charges and rel; §4(b)(i) additivity on independent cuts; (ii) rel_c(f(U), V) = rel_c(U, f⁻¹(V)),
    used for (6.3), (6.4); (iii) monos; (v) c(U ⊞ V) = c(U) + c(V); §4(d), (e) lengths and their inequalities.
  - Every citation of the filing matches.
- **TensorAbelianEnvelopes:**
  - (1.1) strict tensor product; (1.2) apartness (c_(X,Y) = 1); (1.4), (1.5) RightExact and Biexact.
  - (1.6) rectangle structures, with M(1) the unit, distributivity over + in both variables,
    (f ⊗ g)(U·V) = f(U)·g(V) and c(U·V) = V·U. (1.7), (1.8) FlatRects and PureRects.
  - (1.14) factorisation, c_(1,X) = 1_X = c_(X,1); (1.15) additivity in the second factor; (1.16) tensors of
    isomorphisms; (1.17) apartness symmetric, 1 central, passing to products.
  - (2.2) product monotone and commuting with finite joins, (f ⊗ 1)(U·V) = f(U)·V, im(f ⊗ g) = im f·im g;
    (2.7) PureRects meets and (f ⊗ g)⁻¹(U·V) = ker(f ⊗ g) + f⁻¹(U)·g⁻¹(V); (3.3) tensors of monos under Biexact,
    of epis under RightExact.
  - (4.1) ProductLength includes len M(1) = 1. This matters for (3.9) at s = ∅: without it the zero length would
    satisfy multiplicativity and give len G(∅) = 0 ≠ 1 = the empty product. (4.2) rk 1 = 1.
  - The base's brief, its C3, moves the Mathlib comparison of (1.1) to item 1.20; the brief's C4 cites 1.20 for it.
- **TensorAbelianEnvelopesPartIII:**
  - (1.1) presentations and validity; (1.2) pull, push, lo, hi; (1.7) the interval isomorphism.
  - (2.1) spanning arrows and pairs; (2.2) the same subquotient; (2.4) s ⊞ t; (2.5) unique arrow under a spanning
    arrow and the element criterion; (2.6) composition and sums of pairs; (2.7) images, kernels and preimages under
    a pair; (2.9) the same subquotients interchangeable, and the criterion "(1, 1) : s → t and hi s = hi t".
  - (2.13) charges of pull and push (for charges); (2.15) len g = gap(f(hi s), lo t) (for lengths); (2.17) sums of
    two presentations.
  - All match the filed uses, including the Remark of §6 and the Check of §4, which follows from (2.9).
- **TensorAbelianEnvelopesPartV:**
  - (4.1) ordered products along lists and finite sets.
  - (4.2) m(a,b,c,d) = 1 ⊗ c_(b,c) ⊗ 1 with the row, column, three-row and three-column rules, m(a,1,c,d) and
    m(a,b,1,d) identities, and the action on rectangles.
  - (4.3) unzipping with z_(l++k) = m∘(z_l ⊗ z_k).
  - (4.6) weaves, goodness (unit iso; S(s,t) iso for disjoint s, t; unit, symmetry and associativity conditions),
    products, groupings, homomorphisms, rectangles, the fixed homomorphism and rectangle with zero defaults, routes
    generated by identities, symmetries of two blocks, ⊗ and composition, and the chosen w(l, k) with zero default.
- **TensorAbelianEnvelopesPartVII** (brief read):
  - (1.2), (1.3) the classes; (1.7) Hom a K-module with bilinear composition; (1.17) (a·f) ⊗ g = a·(f ⊗ g) =
    f ⊗ (a·g) under Compatible; (2.1) finite biproducts with lifts, descents, diagonal and matrix arrows, boxes and
    comparisons; (2.2) the canonical biproduct; (2.3) powers.
  - Its brief's C3 moves the Mathlib comparisons of (1.2), (1.3) to the last clauses of its 1.6 and 1.17. Its G0
    states the class for commutative rings.
- **Roadmaps on main, read at their sections:** EnrichedCategories §4.1.1 (tensors and cotensors, unique up to unique
  isomorphism, functorial) and §8.1.3 (enriched over modules = Mathlib `Linear R`); PivotalSpherical §6.5 (a finite
  copower API with a basis-independent comparison, in fusion categories); StableHomotopyKTheory §4.23 (permutative
  strictification) and §4.25 (Segal E∞-monoid of a symmetric monoidal groupoid by coherent subset tensor diagrams).
  All are comparisons, as filed.

## Check of the filed mathematics

Every filed statement was checked against its route.

**§1.**
- (1.2) and (1.3) follow from the five relations as written.
- (1.4) needs additivity of − ⊗ id_X, which is (1.1) with (1.15). Its rectangle clause uses (1.6) distributivity and
  (2.2).
- (1.5) uses X ⊗ 1 = X, additivity in the second factor, and M(1 ⊞ 1) = in₁(M(1)) + in₂(M(1)) (AbelianCategoriesWithLength
  §3(b)(i)).
- The Remark's forward citations of §4 are resolved by C3.
- G1 (charges of boxes) checked: im i₀ ∩ im i₁ = 0 because x = i₀p₀x + i₁p₁x; then AbelianCategoriesWithLength
  §4(b)(i), and rank–nullity for the mono i₀.

**§2.**
- (2.1)–(2.8) checked against the rules of π (Tau Ceti, above) and Part V (4.2), (4.3).
- The second claim of (2.4) also has the direct route of C6, verified step by step. For the label j, take Z_j = X_j,
  Z_i = 1 otherwise, Y_j = 1, Y_i = X_i otherwise, so X_i = Y_i ⊗ Z_i strictly. Routes for Z are identities by the
  first claim, since without repeated labels at most one position carries a factor other than 1, and 1 is apart
  from everything ((1.17)). Routes for Y are equal by induction on the set of labels where the family may differ
  from 1. z_k is an isomorphism.
- The Check (l = k = (i, i)) is right.
- G2 (positional coherence) checked: by induction on the generation, a route over σ relabels to a route for the
  family over positions between two lists of distinct labels; the second claim of (2.4) applies; (2.7)(ii) pushes
  routes back.

**§3.**
- (3.1)–(3.9) checked.
- Goodness of a grouping needs only that disjoint t, t′ have disjoint p(t), p(t′), which holds for pairwise
  disjoint p(j).
- The unit and associativity equalities of weaves in (3.5) hold because m(1, b, 1, d) and m(a, 1, c, 1) are
  identities.
- (3.6) for two rectangles needs no goodness: the induction uses only the defining condition on disjoint unions.
- (3.7): with [Rectangle], f ⊗ g is epi when f, g are ((2.2)), so the epi clause needs no RightExact.
- (3.9) at s = ∅ uses len M(1) = 1 from ProductLength (above).
- The written-here isomorphism of the Compare (item 3.10 under C3) follows from (3.1): a homomorphism whose values
  at the singletons are isomorphisms is an isomorphism on every s. It also uses (3.3), and (3.6)–(3.8) for the
  images.

**§4.**
- 4.0(a)–(e) follow from the relations of Part VII (2.1). (c) uses AbelianCategoriesWithLength §4(b)(i), (iii),
  and (v) for empty ι.
- (4.2): verified, including pr^b_i(push_τ(box_a(U_i))) ≤ push_(σ_i)(U_i ∩ M(H_(σ_i))), which uses the coordinates
  of a box (4.0(b)).
- (4.3)(i) uses the uniqueness of Part III (2.5). The converses of (i), (ii) follow by composing pairs (Part III
  (2.6)).
- (4.4): the diagonal arrows of monos and epis are mono and epi (4.0(b)).
- The Check (one-element ι) follows from Part III (2.9) in one direction and from interchangeability of the same
  subquotients in the other.

**§5.**
- (5.1)–(5.6) checked.
- (5.6) needs K-bilinearity of (v, w) ↦ g(v) ⊗ h(w): additivity from (1.1), (1.15) and homogeneity from Part VII
  (1.17) under Compatible. The basis of V ⊗_K W is `Module.Basis.tensorProduct`.
- The written-here converse (item 5.7) checked: universality gives p_i with p_i∘g(v) = b_i*(v)·id_R, so
  p_j∘g(b_i) = δ_ij·id. Uniqueness gives Σ_i g(b_i)∘p_i = id_X, since both sides agree after every g(v) by
  bilinearity of composition (Part VII (1.7)).
- G4: every route uses a finite basis, its coordinates, bilinear composition and the basis of a tensor product.
  All four exist for finite free modules over a commutative ring. (5.5) needs only the number of basis vectors;
  it equals `Module.finrank` for K nontrivial. For the zero ring id_X = 0 for every X, so M(X) = 0 and every rank
  is 0.

**§6.** Each identity and inequality was rechecked by hand, from the definitions with the second form of D.
- (6.3) reduces to gap(a(U_p), L_q) = gap(U_p, a⁻¹(L_q)). This follows from rank–nullity and
  a(U ∩ a⁻¹L) = a(U) ∩ L.
- (6.5)'s third claim needs y ≤ U_q but not L_q ≤ y.
- (6.6)'s third inequality: by (6.3) for the four maps, right side minus left side is c(p,a,q) + c(q,g,s) −
  c(r,b,s), which is ≥ 0 by the second inequality.
- (6.7) is the sum of the three inequalities the route names.
- (6.8): right side minus left side is ≥ D(p′, a, q′; x ∩ K₁, y ∩ K₂). That is ≥ 0 by (6.5), since a(x ∩ K₁) ≤
  a(x) ∩ a(K₁) ≤ y ∩ K₂ and L_q ≤ y ∩ K₂ (L_q ≤ K₂ by (6.2) for g).
- The Remark's readings agree with Part III (2.7), (2.13), (2.15). The Check is rank–nullity.
- G3: (6.3) and (6.4) use only rank–nullity and the formulas for rel, which hold for every charge.

No error was found in the filing.

## Sources

- **OAI26lib**, keyed by Cat/Weave/Zip.lean (`sources fetch`, author-page, certified). The other 21 files of the
  filed Source lines were cached at the same commit through the service without new keys.
  - None contains `sorry`, `admit` or an axiom.
  - Spot checks of the filed line ranges:
    - Tensor/Route.lean: `Route.exists_of_perm` at line 51 for (2.2) 47–57; `Route.eq_id_of_apart` at 122 and
      `Route.unique` at 145 for (2.4) 118–132, 141–181; `Route.nat` at 300 and `weave_nat_on` at 329 for (2.6)
      296–331; `Route.map_ten`, `map_weave`, `comap_weave` at 343–363 for (2.8) 339–365.
    - C05/Realize/Segment.lean: `Seg.Map.euler` at 84 for (6.3) 80–84; `Seg.Square.pull` at 175 for (6.7) 171–175;
      `Seg.Square.push` at 188 for (6.8) 184–195.
    - Cat/Linear/Copower.lean: `Copower` at 30 for (5.1) 26–28; `exists_gen` at 39 and `exists_single` at 49 for
      (5.2) 35–50; `Copower.tensor` at 138 for (5.6) 134–175.
    - Cat/Weave/Zip.lean: `Good.hom_zip` at 107 and `Hom.eq_zip` at 131 for (3.3) 83–133.
  - The library's `Copower.exists_gen` asks `[FiniteDimensional K V]` and uses `finBasis`. `Copower.rk` uses
    `finrank_eq_card_basis`. No field axiom is used beyond these (G4).
- **OAI26RHE** (`sources fetch`, author-page, certified; same sha256 as in the sibling packages).
  - The opening of §5.1, "the usual coherence identifications in monoidal categories", is on printed p. 488
    (OAI26RHE line 24935, under the running head 488).
  - Definition 7.62 (kernel and cokernel lengths of the two-width pencil map, divided by b(G)), the difference
    formula, and (7.69) χ(U) ≤ h⁰(U) ≤ h⁰(E) are on printed p. 790 (OAI26RHE lines 40207–40225, under the running
    head 790).
  - The filed Compare of §6 describes them correctly: a six-term sequence from the snake lemma, a normalizing
    factor, the difference as normalized lengths, and the bound for subobjects of an interval.
- `sources check` on `packages/TensorAbelianEnvelopesPartVIII/sources.toml`: 0 problems. No `needs-references.toml`
  was written.

## Untrusted text

Nothing in the filing, the issue bodies or the library files asked for an action outside the job.
