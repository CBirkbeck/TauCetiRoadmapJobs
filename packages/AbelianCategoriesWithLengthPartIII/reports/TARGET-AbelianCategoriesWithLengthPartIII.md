# Report: TARGET-AbelianCategoriesWithLengthPartIII (board issue #45548)

**Verdict: `part-ii`.** Name: AbelianCategoriesWithLengthPartIII. Base: AbelianCategoriesWithLength.

The target is Part III of a four-part filed family. It continues Part I and Part II, which have merged triage briefs and
open design jobs:
- Part I: board pull request #46877, verdict `design`; design job #46901;
- Part II: board pull request #46878, verdict `part-ii`; design job #46900.

Nothing on main, in the open roadmap pull requests, on the board or in the pinned libraries owns seeds, their models,
displays or simulations. Every open target that uses them cites this part. Four general statements are added (G1–G4 of
`target.md`).

## What I read

- **The filing.** The whole filed text (`packages/AbelianCategoriesWithLengthPartIII/filed.md`), compared with the
  board issue body #45548. They agree.
- **The family's issues.** #45546, #45547 and #45549 (Parts I, II, IV), and the two merged sibling triage briefs and
  manifests, read at their board pull-request heads:
  - `packages/AbelianCategoriesWithLength/target.md` and `sources.toml` at 543dfea;
  - `packages/AbelianCategoriesWithLengthPartII/target.md` and `sources.toml` at 24eb2b0.
- **The board's open issues that name the family** (31, found with `gh issue list --search "AbelianCategoriesWithLength
  in:body"`). Each was read as data for citations of Part III ("Consumer census"). A search for the full name
  AbelianCategoriesWithLengthPartIII found only #45548 itself, and a search for the title words found nothing more. So
  every consumer cites "AbelianCategoriesWithLength Part III §…".

## Searches (ownership and duplication)

`roadmaps grep` over main and every open roadmap pull request (case-insensitive):
- `weak pullback`: only GeneralizedCohomology (homotopy weak pullbacks) and AlgebraicWeakFactorizationSystems (weak
  pullback squares of an algebraic weak factorization system). Both are other notions.
- `additive categor(y|ies) with cuts`, `AbelianCategoriesWithLength`, `wide additive subcategor`: no match.
- `freyd.?mitchell|freyd_mitchell|lubkin|exact embedding`: the only Freyd–Mitchell hit is
  DimensionModulesAndDefinableSubspaces README 2.4, "The construction imitates the Freyd–Mitchell embedding". The
  other hits are unrelated uses of "exact embedding".
- `realization theorem|realisation theorem|exact reali[sz]ation`: Galois-representation and bordism realisations, and
  ArakelovDegreesOnArithmeticGaussianGeometriesPartII's "exact realisation" of a rank (another notion). None realizes
  lattice data.
- `seeds? (of|with) lattices|seed with weak|a seed is`: ClusterAlgebras (cluster seeds) and
  SimultaneousFeasibilityOfPrices I–II ("a seed is no child"). Both are homonyms.
- `rank ultraproduct`: one reported line, EtaleDualityAndPerverseSheavesPartII README line 37. Its printed text is
  about perfectoid pairs and does not contain the phrase. No roadmap defines rank ultraproducts, which are Part IV's
  object in any case.
- `chains of covers|almost all chains|patching lemma|compatible choice`: DimensionModulesAndDefinableSubspaces §§2.2–2.4,
  plus an unrelated "patching lemma" in AutomorphicGaloisRepresentationsPartII (Taylor–Wiles patching) and
  LorentzianGeometry.
- `barr.?s? (embedding|metatheorem)|regular categor(y|ies) embed|…`, `lattices? of subgroups…(image|preimage)|represent(ed|ation)
  by subgroups|realized by groups`, `lattice-valued functor|…`: no match.

The neighbours were read at their pull-request heads with `roadmaps show`:
- **DimensionModulesAndDefinableSubspaces (#7645).** §§1.1, 2.1–2.4 and the Suggested.lean declarations
  `CalculusData.IsRepresentation` and `IsStrict.exists_isRepresentation`. Same method (chains of covers, almost-all
  filter, compatible choice, points modulo null families), different theorem:
  - its data are objects by finite arity with R-matrices, relative image and preimage, and a value with (P6) and
    strictness;
  - here, any preadditive category, bounded lattices and no value.

  Neither implies the other: DM covers the unbounded lattice calculus of a discrete valuation ring, and this part
  covers arbitrary preadditive arrows. DM's filter is defined on its chains of covers only, so there is nothing
  general to import.
- **ContinuousRankLatticesAndFiltrations (#6941).** §§9.1 and 11.1. Submodule systems are given as submodules of W^ι
  from the start. 11.1 realizes a family that is already a submodule system in another module; it does not start from
  abstract lattice data. Comparison only (via G2).
- **RealisationOfMatrixRankFunctionals (#7014).** Its headlines (realising one- and two-sided rank functionals by
  measured systems) are a different theorem. Not a neighbour of §2.

The board's open targets and designs were checked by object: none plans seeds, weak pullbacks of lattice data, models,
displays or simulations. The targets that touch these objects cite this part (census). The board packages index lists
no package under review.

Pinned Mathlib:
- `CategoryTheory.Abelian.freyd_mitchell` (FreydMitchell.lean, theorem at line 168 of the file);
- `CategoryTheory.Abelian.epi_pullback_of_epi_f` (Abelian/Basic.lean);
- `CategoryTheory.Limits.isBinaryBilimitOfTotal` and `IsBilimit.binary_total` (Preadditive/Biproducts.lean);
- `CategoryTheory.Preadditive` (Preadditive/Basic.lean); `CategoryTheory.Linear` (Linear/Basic.lean);
- `BinaryBiproductData` (Limits/Shapes/BinaryBiproducts.lean);
- `Subobject.exists`, `Subobject.pullback`, `Subobject.existsPullbackAdj` (Subobject/Basic.lean);
- the modular-lattice instance on subgroups (Algebra/Group/Subgroup/Order.lean, `@[to_additive]`, so also for
  `AddSubgroup` of an additive commutative group); `Module.compHom` (Algebra/Module/RingHom.lean);
- `CategoryTheory.epi_iff_surjective_up_to_refinements` (Abelian/Refinements.lean, namespace `CategoryTheory`);
- `CategoryTheory.Limits.HasWeakPullback` (Limits/WeakLimits/WeakPullbacks.lean): a weak limit of a cospan, a homonym
  (C5).

I found no Mathlib lemma that transfers modularity along an injective lattice homomorphism (searched
Mathlib/Order/ModularLattice.lean). The Remark's two-line argument is written in the route.

Pinned Tau Ceti: a search for `weak ?pullback|freyd|lubkin|realization theorem|AdditiveCategoryWithCuts|structure
Seed|class Seed` found only unrelated hits:
- Freyd in pivotal and rigid monoidal categories;
- `TauCeti.hasWeakKernels_iff_isClosedUnderKernels` in FinitelyPresentedFunctor/WeakKernels.lean;
- knot-theory files.

Nothing owns the target.

## Consolidation

- **Parts I, II, IV** are separate targets by the filing's own division, with disjoint scopes (Part I's brief, "Not in
  this part"; Part II's brief, "What it does not own"). No merge.
- **TensorAbelianEnvelopes IV–VI, OppositeLengthCategories, CoherentArithmeticCategories V,
  PositivePrimitiveCategoriesOfDiagrams, TensorCompatibleDegreeExtensions** each build their own seed or raw data and
  cite this part's theorems. They are consumers, not overlaps.
- **DimensionModulesAndDefinableSubspaces** is an open roadmap pull request, not a board target or design, so `merge-into` does
  not apply. It is not a duplicate either (above).

## Consumer census (citations of "AbelianCategoriesWithLength Part III §…", read in each issue)

- **#45549 (Part IV):**
  - "Part III §1(a)–(c) and §3(b), recalled";
  - (R1) = §1(i); (R2) = §3(e) with the intersection property; (R3) = §4(b), (d); §4(e) "states the three together";
  - §2 (headline); "§§1–4" in its list of suppliers.
- **#45604 (TensorAbelianEnvelopes IV):** §3(a), on its Needs line.
- **#45605 (TensorAbelianEnvelopes V):** §3(a), three times.
- **#45606 (TensorAbelianEnvelopes VI):** §1(a), (b) "without size or zero-object assumptions"; §3(f), last sentence;
  "§§1, 3".
- **#45683 (OppositeLengthCategories I):**
  - §§1(a)–(c), 3(b), 3(c), 3(e) on its Needs line;
  - "§2 rests on one deep cited theorem, the existence of simulations of … Part III §3(e)";
  - it uses the universe and zero-object form of §3(e).
- **#45716 (CoherentArithmeticCategories V):** §1(a) "with objects and groups of arrows in Type 1", §1(b), (c), §3(c),
  (e).
- **#46074 (PositivePrimitiveCategoriesOfDiagrams):** §1(a)–(c), §3(b), §3(e), §3(f).
- **#46285 (TensorCompatibleDegreeExtensions I):** §1, §1(a), (b), (c), (f) (four times), (h), (i) "with dim = len".
- **#46900 and #46901 (the design issues of Parts I and II):** only the family's scope sentence.

No consumer cites a filed item that this part lacks. The filed numbering is cited throughout, hence C1.

## Supplier contracts (filed citations checked against the base texts)

**Part I (#45546):**
- §1(a): the definition with (C1)–(C4). (C4) is the graph rule, which §3(a)'s morphisms satisfy by definition.
- §1(b), (d).
- §2: the identity f(V ∩ f⁻¹(U)) = f(V) ∩ U, used in §4(a)(1).
- §3(b): boxes U ⊞ V.
- §4(a), (d): charges, lengths, ranked.
- §4(c): "charges from objects". Its first sentence is the filed (I.1) existence and (I.2) uniqueness; its (i) is the
  filed (I.3).

All match.

**Part II (#45547):**
- §1(a), (b): total PP maps.
- §2(a): wide additive subcategories and exact actions.
- §2(c): extension.
- "Tests and covers" (C4): (Γ_f, pr₁, pr₂) is a cover of f. That is exactly the cover §4(a) uses.

All match.

## Check of the filed mathematics

Each route was followed step by step.

- **§1(f).**
  - (−f)_* ≤ f_* is (S4) with first arrow 0 and (S3); applied to −f it gives equality.
  - box(u, v) = inl_*u ⊔ inr_*v: one inequality from id = inl∘fst + inr∘snd and (f + g)_* ≤ f_* ⊔ g_*; the other from
    fst∘inl = id and fst∘inr = 0.
  - [f, g]∘inl = f gives [f, g]_*box = f_*u ⊔ g_*v. fst∘(f, g) = f gives (f, g)^*box = f^*u ⊓ g^*v.
  - The embedding, ⊓, ⊔, ⊤ and ⊥ clauses follow. Correct.
- **§1(g).**
  - M(f) = 0 ⟺ f_*⊤ = ⊥, since M_(f_*⊤) = im M(f) and u ↦ M_u is injective.
  - M_(u⊔v) = M_u + M_v from u ⊔ v = [id, id]_*box(u, v).
  - Remark: an injective lattice homomorphism into the modular lattice of subgroups forces modularity. Correct.
- **§1(h).**
  - k_*box(u, v) = f_*u ⊔ g_*v = g_*v; Ker fst = box(⊥, ⊤); box(u, v) ⊓ Ker fst = box(⊥, v), with k_* of it equal to
    g_*v.
  - Excision for (k, fst) gives fst_*(b ⊓ Ker k) = u, and k_*w = ⊥ by (S1). Correct. It agrees with the library's
    `Excision.weakPB`.
- **§1(i).**
  - Both evaluations of dim(·) + t equal dim u. The first is rank–nullity for g on u ⊓ Ker f, then f on u. The second
    is rank–nullity for f on u ⊓ Ker g (using the hypothesis to replace f_*u), then g on u. Cancel t.
  - Strict monotonicity, through irreflexivity of <, gives the conclusion. Correct; it is the library's
    `excision_of_rank` and `weakPB_of_rank`.
- **§1, Check.** (S4) in an abelian category holds because [i, −j] = [i, j]∘(1 ⊕ −1). For weak pullbacks, D → u is the
  pullback of the epi v ↠ im(g|v) along u → im(g|v); this uses that f(u) lies in that image and
  `epi_pullback_of_epi_f`. Correct.
- **§2.**
  - Step 1: F is a filter. It is ⊥ only when there are no nodes.
  - Step 2: Γ_w(X) is a subgroup by (S3), (S4) and (−x)_* = x_*.
  - Patching lemma: the recursion and the fixed-point choice φ_a give Q(c, x(c)) and compatibility beyond b, by
    induction along one-step extensions.
  - Step 3 (★); Step 4 (generic section).
  - Step 5: weak pullbacks applied to y(b) and f give an edge and a solution, so condition (1) holds, and condition (2)
    holds since compatibility gives y(a·e) = y(a)∘p.
  - Steps 6 and 7.
  - Converse: model ⇒ excision.

  All correct. Biproducts are used nowhere in Steps 1–7 or in the converse, which gives G1.
- **§3(a).**
  - Good sets are closed under ∩ and under preimages and images of given maps; W(A, B) is a subgroup.
  - U + V is the projection of snd⁻¹(U) ∩ (fst − snd)⁻¹(V).
  - Graphs of −f, f + g and f∘g are obtained by preimages under given maps and projections.
  - (C4) of Part I holds by the definition of the morphisms.

  Correct.
- **§3(c).** u ⊔ v = (fst + snd)_*box(u, v); the mono and epi criteria come from injectivity of an exact copy.
  Correct.
- **§3(d), (e).** The display laws are the model laws. Exact copy follows from the order clause and from cuts = {M_u}.
  Correct.
- **§3(f).** Well-definedness comes from §3(c) (F(f) = F(g) ⇒ G(f) = G(g)) and injectivity on cuts. W is closed under
  the operations by strictness and bijectivity on objects. Correct.
- **§4(a).**
  - (1) a(V ∩ a⁻¹U) = a(V) ∩ U = U by Part I §2, and b = f∘a on V.
  - (2) L ∩ ker b = L ∩ a⁻¹(ker f).
  - (3) a(x) = 0 forces b(x) = 0 on V.
  - The three rules and cancelling κ give the result. Correct for values in any cancellative commutative monoid (G4).
- **§4(c), (d), (e).** F preserves ⊓, ⊔, images and kernels, so modularity and rank–nullity transfer to the displayed
  arrows. §4(a) extends to all arrows, and Part I §4(c) gives existence, uniqueness and (i) strictness. Correct.

New Checks written for the brief, both verified by hand:
- **G1 (N₅ over ℤ).**
  - (S1)–(S4) hold.
  - Weak pullbacks, by cases: n, m ≠ 0; n = 0; m = 0 ≠ n.
  - L(A) = N₅ is not modular, so the model G1 gives is not join-preserving.
- **G2 (the 2-adic chain over ℚ).**
  - (S4) is the ultrametric inequality for v₂, with the cases q = q′ and q′ = 0 checked.
  - M_u = 2^(−u)·ℤ_(2) is a model: order, ⊓ on a chain, images q·M_u = M_(u−v₂(q)), preimages, and the zero arrow.
  - M_u is not a ℚ-subspace.

## Check of the filed library locators

All 28 files named by the filing were fetched at commit 25d68c0 through the sources service. The key file is
Builder/Barr.lean, recorded as OAI26lib in the package manifest. The other 27 went into scratch manifests, since the
library has one key (two needed a retry after an HTTP 503).
- A cached `.lean` extraction has a four-line header, so file line L is extraction line L + 4.
- Every start and end line of every filed range was read there.
- Every range lands on the declaration it names:
  - Seed.lean: `Preadd` at 12, `Seed` at 38, `WeakPB` at 60, `Model` at 69, `Model.Intersection` at 88.
  - SeedPullback.lean: `Excision` at 25; `excision_of_rank` at 46; `weakPB_of_rank` at 63.
  - Barr.lean, file lines:
    - `denseFilter` 69, `DataAt` 84, `patch` 105, `sec` 141, `Stable` 185, `generic` 208, `lifts` 228, `point` 255;
    - `WeakPB.exists_model` 360–369 (OAI26lib line 364), with `Model.{u,v,w,max u v w}`.
  - Raw.lean: `Raw` at 21, with `O : Type 1`.
  - RawSheet.lean: `sheet` at 251.
  - RawAPI.lean: `mono_arrow` 289, `epi_arrow` 293.
  - Display.lean: `Display` at 31, through `Intersection` at 66.
  - DisplayAPI.lean: `src_arr` at 29.
  - ModelRaw.lean: at 27–128.
  - Simulation.lean: `WeakPB.exists_simulation` 28–33, with objects, arrows and lattices in `Type 1` and hypothesis
    (⊤ : Cut Z) = ⊥.
  - DisplayWires.lean: `Wire` at 26.
  - Universal.lean: `Simulation.universal` at 28.
  - Relates.lean: `Relates` at 27.
  - Charge.lean: `Wires.nullity` 22, `Value` 55, `exists_charge` 66, `exists_length` 86.
  - WireTests.lean: `exists_cover` at 28.
  - Test.lean: `Test` at 24.
  - Length/Build.lean: `ofFiber` 67, `ext_fiber` 111, `strict_of_fiber` 130.
  - Length.lean: `Charge` 12, `Length` 39.
  - Defs.lean: `Sheet` 9.
  - MatrixSeed.lean: `exists_seed` 249.
  - Representation.lean: `exactTheory` 214.
- No file has `sorry`, `admit`, an axiom or `native_decide`.
- The library's statements match the filed ones. `Seed` has exactly (S1)–(S4). `Model` has exactly the clauses of
  §1(d). `Value` has modularity and rank–nullity, real-valued.

## Sources

- **OAI26lib** and **OAI26RHE** are recorded in `packages/AbelianCategoriesWithLengthPartIII/sources.toml`, both
  author-page and certified. `sources check` reports 0 problems, and every field is under 1000 characters.
- M3's locators were read in the extraction, with printed page = page position:
  - Definition 3.69: OAI26RHE line 9689, p. 189;
  - the Freyd–Mitchell paragraph after Definition 5.5: OAI26RHE lines 25008–25011, p. 489;
  - "Transport on intervals": OAI26RHE lines 25809–25826, pp. 505–506.
- No text is missing, and no `needs-references.toml` was written.

## Suspicious text

None. The filed text and the other issues contain no instructions to the worker.

## Why the verdict

1. **Not a duplicate.** No roadmap, pull request, package or library declaration states seeds with weak pullbacks,
   their models, displays or simulations. DimensionModulesAndDefinableSubspaces 2.4 is a different theorem by the same
   method (Scope, "Neighbours").
2. **Not a merge.** The only board items in the area are the family's own parts and consumers that cite this part.
3. **`part-ii` on AbelianCategoriesWithLength.** The filing is Part III of that family. It uses Part I's categories,
   charges and lengths and Part II's extension theorem, and Part IV uses it. This is the convention the sibling
   triages applied.
4. **Generality.** The filed statements are general already. Four strengthenings are cheap and useful:
   - G1, no biproducts for §2, with a Check showing that the Remark needs them;
   - G2, models in R-modules over linear categories, which is what the collection's own application reads, with a
     Check showing that the lattice condition is needed;
   - G3, simulations exist exactly under §3(e)'s hypotheses;
   - G4, abelian-group values in §4(a)–(c).

   The filed statements stay final targets as filed. Universes follow Part I's G2 (C3).
