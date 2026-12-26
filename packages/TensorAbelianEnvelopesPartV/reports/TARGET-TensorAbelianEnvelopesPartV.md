# Report: TARGET-TensorAbelianEnvelopesPartV (board issue #45605)

**Verdict:** `part-ii`. **Name:** TensorAbelianEnvelopesPartV. **Base:** TensorAbelianEnvelopes. The brief is
`packages/TensorAbelianEnvelopesPartV/target.md`.

## Why this verdict

- **Part II of the base.** The filing is Part V of the eight-part TensorAbelianEnvelopes family. The family's convention
  makes Parts II–VIII into Part II roadmaps on the base TensorAbelianEnvelopes, and TensorAbelianEnvelopesPartII's
  triage did the same. Part V continues the base in its own direction: from strict tensor products and symmetric
  monoidal maps (Parts I, II) to strict zero objects, sums, subobjects, quotients and copies, and strict functors with
  respect to them.
- **Not a duplicate.** No roadmap on main or in an open pull request, no board package and neither pinned library owns
  any of these:
  - relabellings of additive categories with cuts;
  - shapes, sections or free shape;
  - strictification of exact symmetric monoidal maps with respect to zero, sums, subobjects, quotients and copies;
  - aliasings, or the free replacement of a category or of a functor.

  See "Searches".
- **No merge.** Every open target or design that touches these objects cites this part by its filed item numbers and
  restates none of it (see "Consolidation" and "Consumer census").

## What I read

- The whole filed text, `packages/TensorAbelianEnvelopesPartV/filed.md`.
- The accepted briefs of the suppliers on the board:
  - `packages/TensorAbelianEnvelopes/target.md`;
  - `packages/AbelianCategoriesWithLength/target.md`;
  - `packages/AbelianCategoriesWithLengthPartII/target.md`;
  - `packages/AbelianCategoriesWithLengthPartIII/target.md`.
- TensorAbelianEnvelopesPartII's brief, from the board branch of its triage job (commit 2836c4c).
- The filed text of TensorAbelianEnvelopes, `packages/TensorAbelianEnvelopes/filed.md`, for the items Part V cites.
- The bodies of 32 open board issues, read as data. 24 are the targets that mention TensorAbelianEnvelopes, other
  than this one and the Part I design job. The other 8 are hits of the concept searches below and the Part II and
  Part III design jobs.
- The 20 source library files of the filed Source lines, and the preprint M3 at p. 488 (Sources).

## Searches

**Roadmaps (`roadmaps grep -i --readme-only`, main and 549 open pull requests at their heads).** The only hits
were unrelated or comparisons:

| Pattern | Result |
|---|---|
| free shape | only "fog-free shape" (ObstructionToMixing), "density-free shapes" (ExplicitPrimeCounting) |
| freely built | no match |
| free replacement | only "squarefree replacement" (ComputationalNumberTheory) |
| isofibration | ∞-categorical isofibrations (CartesianFibrations, InfinityCategoryFoundations); the 1-categorical one is ModelCategoryTheory/AccessibleLimits §3.2.1 (filed comparison) |
| relabel(l)ing | relabelling of permutations, maps or partitions (BelyiMaps, SurfaceTopology, PlanarTopology, EquitableOperatorReduction) |
| permutative | GeneralizedCohomology, EllipticCohomology (Γ-spaces); DiagrammaticCoherence (comparison) |
| strictification | DiagrammaticCoherence §0.4 and GrCategoriesAndCrossedModules (monoidal strictification); AutomorphicBundles (Kummer) |
| StrictZero | no match |
| aliasing | sampling-theory aliasing (AnalyticNumberTheoryPartIII, ChebyshevSeriesAndRationalApproximation, CertifiedModularFunctionComputation) |

**The filed comparisons, read at their sections on main.**
- StableHomotopyKTheory §4.23, "Independence of the group completion from strictification". It builds the permutative
  category on finite words of objects of a symmetric monoidal category; evaluation is a strong symmetric monoidal
  equivalence.
- DiagrammaticCoherence §2.1, "The planar comparison".
- ModelCategoryTheory/AccessibleLimits §3.2.1, which plans a definition Functor.IsIsofibration for Mathlib functors, with an
  equality at the end of the lift.

All three are comparisons. None concerns cuts, zero objects, sums, subobjects or quotients.

**Board issues (`gh issue list --search … in:body`, read only).** The searches were "TensorAbelianEnvelopes", "free
replacement", "free shape", "relabelling", "isofibration" and "strictification". The only issue with "isofibration" is
#45605 itself. The "strictification" hits outside this family are of other objects:
- VerticalFluxReduction: strictification of plates in length categories;
- SimultaneousTranslatedFlags V, VI, InterpolationByReferenceFlags VII and SimultaneousVerticalRestriction II: strictness
  of flags at a slot.

The "relabelling" hits outside the family are relabellings of rows or of registers (SmoothedRampStates I,
GaussianFamiliesOfFlags III).

**Pinned Mathlib and Tau Ceti (grep of the pinned sources).**
- No file in either library mentions "isofibration".
- No permutative category and no strictification of functors with respect to zero, sums or subobjects. Tau Ceti's
  "strictification" hits are TauCeti/CategoryTheory/Shift/Autoequivalence.lean (sequences of shifts) and the semistrict
  monoidal bicategories of Bicategory/SemistrictMonoidal. Neither concerns this part.
- Nearest Mathlib constructions, added as comparisons (C7 of the brief):
  - `CategoryTheory.InducedCategory`, with `inducedFunctor`, `fullyFaithfulInducedFunctor` and the Preadditive
    instance (Mathlib/CategoryTheory/InducedCategory.lean, Preadditive/Basic.lean:111), for 1.2;
  - `CategoryTheory.Functor.essImage.liftFunctor` and `liftFunctorCompIso` (Mathlib/CategoryTheory/EssentialImage.lean,
    namespace CategoryTheory.Functor), for 5.2;
  - `CategoryTheory.Functor.copyObj` and `isoCopyObj` (Mathlib/CategoryTheory/NatIso.lean), for 5.3.
- Every library name the filing cites exists at the pin, in the file named:
  - Mathlib: `List.prod_map_hom` (Group/List/Basic.lean:79), `Commute.list_prod_right` (:138), `Finset.toList`
    (Data/Finset/Dedup.lean:169), and in Data/Finset/NoncommProd.lean `noncommProd` (:248), `noncommProd_toFinset`
    (:272), `noncommProd_insert_of_notMem` (:297), `noncommProd_eq_prod` (:359), `noncommProd_union_of_disjoint`
    (:367);
  - Mathlib, in Monoidal/Braided/Basic.lean, namespace CategoryTheory.MonoidalCategory: `tensorμ` (:601), `tensorδ`
    (:608), `tensorμ_tensorδ` (:616), `tensorδ_tensorμ` (:623), `tensorμ_natural` (:630), `tensor_associativity`
    (:696), `associator_monoidal` (:753);
  - Mathlib: `FreeMonoidalCategory.subsingleton_hom` (Monoidal/Free/Coherence.lean:310, an instance of
    `Quiver.IsThin`);
  - Tau Ceti: `List.prod_map_mul_of_pairwise_commute` (Algebra/BigOperators/Group/List.lean:126),
    `Finset.noncommProd_bij` (:60) and `Finset.noncommProd_fiberwise_of_maps_to` (:73) (Data/Finset/NoncommProd.lean);
  - Tau Ceti: `TauCeti.listTensor` (:58) and `listTensorMap` (:72) (Monoidal/ListTensor.lean);
    `TauCeti.listTensorPermIso` (:294) and `listTensorPermIso_self` (:301) (Monoidal/Braided/ListTensor.lean, inside
    `section Symmetric`, lines 124–612); `TauCeti.tensorPowTensorIso` (Monoidal/Braided/TensorPow.lean:87).
- For G1: `WellOrderingRel` and `WellOrderingRel.isWellOrder` (SetTheory/Cardinal/Order.lean:521, 524, root
  namespace), and `IsWellOrder.linearOrder` (Order/RelClasses.lean:330).
- `roadmaps resolve` on the brief: every backticked Lean name was found. The only citations found nowhere are the five
  board-only suppliers, which is expected.

## Consolidation

I compared every open target and design on the board by mathematical object. The neighbours:

- **TensorAbelianEnvelopes (Part I, design job #47178) and Parts II, III (design jobs #47189, #47197).** Earlier parts.
  Part V cites Part I §§1, 4 and Part II §§1–3. Parts I–III cite Part V only in their headline lists.
- **TensorAbelianEnvelopes Part IV (#45604, claimed).** It is the abelian envelope, and names 3.2, 3.3 in its headline
  list only. Part V cites no item of Part IV.
- **TensorAbelianEnvelopes Parts VI–VIII (#45606, #45607, #46113).** Later parts:
  - VI applies 5.2 ("Part V §5" on its Needs, and §5(5.2) in its route for quasi-inverses);
  - VIII proves the laws of the notions that 4.6 defines, and cites 4.1–4.3 and 4.6;
  - VII cites the headlines only.
- **CoherentArithmeticCategories I (#45712).** Its §3 is a strictification theorem, but of a different object: a
  coherent arithmetic category over a generic category G, with roofs. Its text says this "is not the replacement of a
  monoidal category by a strict one", and that Part V's 5.6 "is not used". It applies 1.1, 1.2 and 5.2–5.4 in its
  §§5, 6. So it is a consumer, not a second owner.
- **CoherentArithmeticCategories II–V (#45713–#45716).** II and IV cite 1.3. Their "Part V §4(4.8)" is
  CoherentArithmeticCategories' own Part V, not this one.
- **FunctorsOnRankUltraproducts II (#46329).** It cites 5.1, 5.2 for lifts of semilinear maps and inverses.
- **PlacesAndFreshTilts I (#45870).** It cites 1.3.
- **OppositeLengthCategories (#45683).** It names 2.1 as a structure the opposite does not carry.
- **RecordingOnMatchedPairs I, II (#46392, #46393).** They cite the interchange 4.2.
- **VerticalFluxReduction (accepted design, merge order 627).** "Strictification" of plates. A different object; it
  cites nothing here.
- **TensorCompatibleDegreeExtensions, PositivePrimitiveCategoriesOfDiagrams, FunctorsOnRankUltraproducts I, III, IV,
  ProjectionValuedMeasuresOnRankedRingsPartII.** They cite other parts of the family, not this one.

None of these plans relabellings, shapes, free shape, aliasings or the strictification of 5.6–5.8. So there is no
`merge-into`.

## Consumer census

Counts of "TensorAbelianEnvelopes Part V §N(N.m)" (or "Part V §…" inside the family) in each issue body, read as data:

| Issue | Cites |
|---|---|
| #45712 CoherentArithmeticCategories I | 1.1 (2), 1.2 (2), 5.2 (1), 5.3 (4), 5.4 (3); prose: "Part V holds the general replacement of a functor applied in §§5, 6"; 5.6 "not used" |
| #45713 CoherentArithmeticCategories II | 1.3 (3) |
| #45715 CoherentArithmeticCategories IV | 1.3 (3) |
| #45870 PlacesAndFreshTilts I | 1.3 (5) |
| #46329 FunctorsOnRankUltraproducts II | 5.1 with 5.2 (3), 5.2 (5), §5 (2) |
| #45683 OppositeLengthCategories | 2.1 (3) |
| #46392 RecordingOnMatchedPairs I | 4.2 (5), §4 (2) |
| #46393 RecordingOnMatchedPairs II | 4.2 (6) |
| #45606 TensorAbelianEnvelopes VI | 5.2 (2), §5 (3) |
| #46113 TensorAbelianEnvelopes VIII | 4.1 (3), 4.2 (4), 4.3 (2), 4.6 (5), §4 (1) |
| #45602, #45603, #45604, #45607 | 3.2, 3.3 in the headline list only |

So the filed numbering is cited at 1.1–1.3, 2.1, 3.2, 3.3, 4.1–4.3, 4.6 and 5.1–5.4, and the brief keeps ids = filed
items (C1).

## Supplier contracts

Each citation in the filing was checked against the supplier's filed text or accepted brief:

| Supplier (filed name) | Items cited | Where used | Found |
|---|---|---|---|
| AbelianCategoriesWithLength ("Part I") | §§1–3: §1(a)–(c), mono/epi and images (§2), graph criterion (§3) | 1.2, 1.3, Conventions | brief targets 1–4 |
| AbelianCategoriesWithLengthPartII ("Part II") | §1(a), (c), (e), (f), (g); §3(a)–(d); §5(b), (c), (d), (e) | 1.2, 2.6(b), 2.7, 5.2, 5.4, 5.5, 5.7(a), 5.9 | brief targets 8–11, §1, §5(c) |
| AbelianCategoriesWithLengthPartIII ("Part III") | §3(a) raw data | 1.2 | brief target 4; it lists Part V as consumer of §3(a) |
| TensorAbelianEnvelopes ("Part I") | §1(1.1), (1.6), (1.9), (1.10), (1.14), (1.15), (1.17); §4(4.5)–(4.11) | throughout | filed items; brief targets 1, 11, 12 |
| TensorAbelianEnvelopes, item 1.20 (its brief's C3) | Mathlib reading of (1.1) | 3.4 Compare, 4.2, 4.6 Compare | brief target 2 |
| TensorAbelianEnvelopesPartII ("Part II") | §1(1.1), (1.3), (1.5)(c)–(e), (1.7); §2(2.1)–(2.3); §3(3.2), (3.4), (3.6), (3.8), (3.8)(b), (3.9), (3.10), (3.10)(d) | 2.6(b), 2.7, 5.2, 5.7, 5.8, 5.9 | its brief lists exactly these for Part V |

Two observations:
- No AbelianCategoriesWithLength filed text mentions TensorAbelianEnvelopes (grep of the four `filed.md`), so supply
  runs one way.
- AbelianCategoriesWithLengthPartII's brief lists, for Part V, §§1, 3(b), 3(d) and 5(b)–(e), but not §3(a). The filed
  route of 1.2 does use §3(a), the copies on other groups (that brief's target 10(a)). It is cited as filed.

## Check of the filed mathematics

- **Headlines against the source library.** Tensor/FreeReplacement.lean (OAI26lib lines 36–72) states IsAliasing with
  four fields: isIso, monoidal, realize, lift. It states FreeReplacement with two fields:
  - exists_free, from C.Ab and C.Tensor only, giving A with Ab, Tensor, Tag, StrictZero, FreeShape and P total, PP, Sym,
    IsEquiv;
  - aliasing, for C, D with Ab, Tensor, Tag, StrictZero and F total, PP, Sym, giving A with P strict, IsEquiv, IsoFib
    and F′ strict, IsoFib.

  These are the filed 3.1–3.3 exactly. P in exists_free is not strict, as filed. The class is proved by
  freeReplacement (Tensor/FreeProvider.lean, OAI26lib line 115).
- **Definitions.** These match the filed definitions word for word in their mathematical content:
  - Shape (Tensor/Shape.lean, lines 12–33): labels in `Type 1`, a monoid, zero, plus, tag by ℝ, sub and quot by cuts;
    the seven fibre rules; eq_zero; commute_tag; sub_inf, quot_inf; sub_full, quot_bot;
  - IsSection and FreeShape (lines 39–50);
  - IsoFib (Tensor/IsoFib.lean, lines 18–20);
  - Relabel (Relabel.lean, lines 22–29);
  - LiftData (Maps/Lift.lean, lines 15–17);
  - strictify and Constraint (Maps/Square.lean, lines 146–155 and 172–173).
- **Routes re-derived.**
  - 4.2: m(a,1,c,d) and m(a,b,1,d) are identities because c_(1,c) = 1 = c_(b,1) (TensorAbelianEnvelopes (1.14)).
    m(a,c,b,d) is the inverse by c∘c = 1. The row rule has matching ends: a⊗b⊗c⊗d → c⊗a⊗d⊗b on both sides.
  - 4.3: the step z_(i,l) has the right ends: (X_i⊗Y_i)⊗(X⊗Y)_l → X_(i,l)⊗Y_(i,l).
  - 4.4: tuples form a monoid. The supports are data; the unit has empty support. X(r)·Y(s) = Y(s)·X(r) for r ≠ s,
    since at each index one factor is 1.
  - The 4.5 Check: 0[0] ≠ 0[1] as tuples, though both lie over 0. So the category of 4.5 has no StrictZero, and 2.9 is
    needed after it.
  - 2.9: the monoid law q(a⊗b) on the objects that are 0 or non-zero is associative by the filed identity (∗). That
    identity uses M(X ⊗ Y) = 0 when M(X) = 0 (TensorAbelianEnvelopes (1.15)).
  - 2.5: the equivalence of words quantifies over all tests inside a proposition, so the quotient stays in the universe
    of the words (N1 of the brief).
  - 5.8: the family of generators is indexed by the links of F. They form a set in the universe of the objects
    (N3 of the brief).
- **Direction and order.** Section-level dependencies are listed in C2 of the brief. There is no cycle:
  - Layer 3 states Theorems A and B, and needs only 1.4, 2.2 and the suppliers' definitions;
  - Layer 5 proves them and cites only the definition 3.1 from Layer 3 (C3);
  - Layer 4 needs Layer 2 and not Layer 3.
- **The comparison in (1.1).** The base's brief moves the Mathlib comparison of (1.1) to 1.20 to break a cycle. Part V's
  4.2 takes tensorμ in that Mathlib structure, so it needs 1.20 (C6 of the brief).
- **Generality (principle 3), item by item.**
  - The real numbers in tags are labels only. The base's brief (its G2) asks for tags over any Λ. Every route here
    needs only r ≠ s, except 4.4, which needs a linear order on Λ. One exists by `IsWellOrder.linearOrder` on
    `WellOrderingRel`, so the brief adds G1, conditional on the base's design.
  - The universe pin `Type 1` is an encoding (N1).
  - Theorem B cannot drop tags or StrictZero on C, D: strict maps are defined by equalities with them.
  - The monoidal-category strictification of associators is owned elsewhere (StableHomotopyKTheory §4.23,
    DiagrammaticCoherence) and is not a generalisation of this part.

## Source line ranges

All 20 files were fetched at commit 25d68c0 through the sources service. In each extraction a file line N is extraction
line N + 4. Every filed range start lands on the declaration it names, and no file contains `sorry` or `axiom`:

| File | Filed ranges (file lines) | Lands on |
|---|---|---|
| Relabel.lean | 18–25, 40–133, 170–207, 212–220, 222–234, 236 | Relabel; pair … sheet; exists_cut … Embeds instance; F_fst, F_snd; isEquiv; strictAdd |
| StrictZero.lean | 14–26, 34–70 | Arr.Mono.src_full_eq_bot … Ob.full_quot_eq_bot; full_eq_bot … quot_bot |
| Tensor/IsoFib.lean | 14–18 | class IsoFib, lift_iso |
| Tensor/Shape.lean | 8–29, 35–46 | Shape; Shape.IsSection, FreeShape |
| Tensor/ShapeFree.lean | 21–34, 38, 48, 70, 134–156, 166, 209–215 | IsHom/Projective; Word; Test; Q; base (I_C); shape; exists_projective |
| Tensor/ShapeClosed.lean | 22–54, 63–71, 131, 172 | Closed; FamilyClosed; exists_sections; Closed.exists_section |
| Tensor/TagLift.lean | 22–29, 36–50, 54–85 (64–81) | TagData; liftTag; exists_tagged_of_labels (the relabelling inside) |
| Tensor/ShapeRelabel.lean | 23–32, 37–93, 97–186, 190 | HasGenerators; r (the category of a shape); back …; exists_free_generators |
| Tensor/TagZero.lean | 18–143, 148 | Keep …; exists_tagged_strictZero |
| Tensor/FreeReplacement.lean | 32–46, 51–55, 57–68 | IsAliasing; exists_free; aliasing |
| Tensor/FreeProvider.lean | 26–50, 55–107, 111–142 | Realizes (isofibrations); isAliasing (lifting); freeReplacement |
| Tensor/Ten.lean | 22–72, 80–119, 133–192 | ten …; map_ten' …; ten_insert … |
| Tensor/Perm.lean | 28–61, 103–216 | ten along lists; Route … |
| Tensor/Unzip.lean | 22–278 | unzipWord … comap_unzipWord |
| Tensor/TagTuple.lean | 19–144, 149 | TagTuple …; exists_tagged |
| Weave/Defs.lean | 11, 17–88 | Ob.interchange; Weave … |
| Weave/Interchange.lean | 19–137 | interchange_on … |
| Maps/Lift.lean | 11–23, 46–101, 106–151, 186–241 | LiftData; lift …; ExactOn … IsEquiv instances; Sym … Rect |
| Maps/Replace.lean | 21–111, 115–174 | Section …; strictAdd … StrictQuot |
| Maps/Square.lean | 51–131, 136–158, 168–185, 190–238, 206–257 | eq_zero_of_src …; exists_strict_section, strictify; Constraint, square; constraint_iff, constraint_closed |

Witnesses: OAI26lib line 36 (Tensor/FreeReplacement.lean, IsAliasing), line 59 (exists_free), line 65 (aliasing);
line 115 (Tensor/FreeProvider.lean, freeReplacement); line 12 (Tensor/Shape.lean, Shape); line 22 (Relabel.lean,
Relabel); line 140 (Maps/Square.lean, exists_strict_section).

M3: OAI26RHE line 24934 carries the running head "488". Lines 24935–24936 open Section 5.1 "Generic subobjects, degree
and saturation" with the sentence on coherence identifications the filing cites.

## Sources

- `packages/TensorAbelianEnvelopesPartV/sources.toml` records OAI26lib (keyed by Tensor/FreeProvider.lean) and OAI26RHE.
  Both are author-page and certified, with the same keys, commit and file hashes as the sibling packages. `sources check`
  gives 0 problems.
- The other 19 library files were read through the service without the manifest, under the same key.
- No text is missing. No `needs-references.toml` was written.

## Suspicious text

None. The filed text and the issue bodies contain no instruction addressed to the worker.
