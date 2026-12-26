# Report: TARGET-AbelianCategoriesWithLengthPartII (board issue #45547)

**Verdict: part-ii.** Name AbelianCategoriesWithLengthPartII, base AbelianCategoriesWithLength (Part I, claimed board
target #45546). There is no references request. The brief is `packages/AbelianCategoriesWithLengthPartII/target.md`.

## Why part-ii

- The filed text is Part II of a four-part roadmap that the filer laid out. Part I (#45546) has single additive
  categories with cuts, their calculus and charges and lengths. Part II has the maps between them and what is built
  from maps. It cites Part I throughout, and Part I's filed text names Parts II–IV as resting on it.
- Part I is neither on main nor in an open pull request. Its target is claimed, which is the same situation as other
  part-ii triages of this week whose base was a claimed target (SwitchActivationAndDetection Part IV on #45539).
- The name is free: there is no roadmap folder on main, no open pull request and no other board package called
  AbelianCategoriesWithLengthPartII (`roadmaps list`, `roadmaps grep`, `board-packages-index.txt`,
  `board/packages`).

## Consolidation: open targets and designs compared (step 0)

They were compared by object: additive categories with cuts, maps with an action on cuts, wide additive
subcategories, local lengths, charges from short exact sequences. Board issue texts were read with read-only
`gh issue view` into scratch. No overlap was found that would make two designs plan the same theory.

- **AbelianCategoriesWithLength Part I (#45546).** The base. Its §4(c)(ii), (iii) and §4(b)(iv) are exactly what
  Part II's §4(b)(i) cites for uniqueness, monotonicity and the converse. Part I's Owned elsewhere and §4 cite "Part II
  §4(b)(i), for the comparison in §4". So the comparison belongs here (G3).
- **Parts III (#45548) and IV (#45549).** They are consumers. III cites §§1(a), 2(a), 2(c) and the covers of §2; IV
  cites §4(b)(i) eight times.
- **TensorAbelianEnvelopes Part II (#45602).** Its §4, the "extension of a symmetric action on a wide additive class
  of arrows", is a tensor-product theorem built on this part's §2. Its Owned elsewhere line says
  "AbelianCategoriesWithLength Part II: maps, exactness conditions on them, links, wide additive subcategories and the
  extension of their actions", and its routes apply §2(c), (d), (e). It is a consumer, not an overlap.
- **TensorAbelianEnvelopes Part III (#45603).** Its (5.5), "the local length of a charge", builds a local length from
  a charge on the cuts where the charge is strict. It cites this part's §4(a) for the definitions of local lengths and
  of strict and complete charges, and owns only that construction. It is a consumer.
- **TensorAbelianEnvelopes I, IV, V (#45601, #45604, #45605).** Each lists this part under Owned elsewhere: maps,
  action on cuts, links, strict forms, transformations; copies; transfer of subobjects and quotients; the charge of an
  additive function. They are consumers.
- **CoherentArithmeticCategories I, II, IV (#45712, #45713, #45715).** I lists this part under Owned elsewhere and
  cites §§1, 3(b), (d), 4(a), (b), 5(a), (e). Its "strictification of functors" is a tensor/strict-structure
  statement of its own that uses §3. It is a consumer.
- **PositivePrimitiveCategoriesOfDiagrams (#46074), FunctorsOnRankUltraproducts I–II (#46266, #46329) and
  PlacesAndFreshTilts I (#45870).** They are consumers, with the sections listed in the brief.
- **OppositeLengthCategories (#45683).** It cites Part III only.
- **HyperfiniteLengthCategories I–VI (board designs).** These are nonstandard length categories, a different
  structure. They are not related.
- **The other ~200 open targets and designs on the list.** They are arithmetic or analytic. None names additive
  categories with cuts.

## Is it planned already? (step 1)

Searched by object, at main and at all open roadmap pull requests (`roadmaps grep`, case-insensitive):
- "additive categor(y|ies) with cuts", "wide additive" and "AbelianCategoriesWithLength": no match anywhere.
- "local length": no match.
- "graph criterion": only GeometricTopology-type topology results and #6810's umbrella. These are unrelated.
- "positive primitive": DimensionModulesAndDefinableSubspaces I and II (#7645, #7646), CRLF #6941, umbrella PRs, and
  #9315–#9320.
  - DimensionModulesAndDefinableSubspaces works with submodule calculi on powers W^ι, with matrix arrows over a ring.
  - Its §7.3 "exact maps" keep val-differences and relative preimages for one fixed matrix on both sides. They are not
    functors between additive categories with cuts.
  - It has no wide additive subcategory, no extension theorem and no charges from short exact sequences.
  - It is a neighbour (reported here), not an owner.
- "exact in the middle": generic homological uses only.

Libraries (pinned Mathlib and Tau Ceti, by grep):
- Neither has additive categories with cuts, maps with an action on subgroups, wide additive subcategories with sums,
  or local lengths. The Tau Ceti hits for "graph criterion" are in topology and Nash geometry, which are unrelated.
- The nearest library results, all verified, are listed below. Each is a comparison or a supplier for G3, not an
  owner.
  - **Mathlib.**
    - `CategoryTheory.Functor.exact_tfae` (Algebra/Homology/ShortComplex/ExactFunctor.lean:215): for additive functors
      between abelian categories, preserving short exact sequences ⇔ preserving exact sequences ⇔ preserving homology
      ⇔ preserving finite limits and colimits. This is the abelian analogue of filed §1(d) and §5(d)(ii), without
      domains or an action on cuts.
    - `CategoryTheory.Functor.preservesMonomorphisms_of_map_exact` (Abelian/Exact.lean:244).
    - `CategoryTheory.Functor.reflects_exact_of_faithful` (Abelian/Exact.lean:210) and
      `CategoryTheory.ShortComplex.exact_map_iff_of_faithful` (ShortComplex/Exact.lean:235). These are analogues of
      §5(a).
    - `CategoryTheory.WideSubcategory` (Widesubcategory.lean:101): a `MorphismProperty` that is
      `IsMultiplicative`, with identities and composition only.
    - `CategoryTheory.ShortComplex.exact_iff_image_eq_kernel` (Abelian/Exact.lean:91), used in G3's bridge.
  - **Tau Ceti.**
    - `TauCeti.AbelianK0.AdditiveInvariant` (CategoryTheory/GrothendieckGroup/Abelian.lean:218): a function on objects
      additive on `ShortComplex.ShortExact`, in a section with `[Abelian C] [EssentiallySmall C]`.
    - `TauCeti.AbelianK0.lift` (same file, line 257).
    - `CategoryTheory.ObjectProperty.IsAdditiveOn` (CategoryTheory/ObjectProperty/AdditiveFunction.lean:48), which asks
      all three terms in P.
    - `CategoryTheory.length_eq_add_of_shortExact` (CategoryTheory/Abelian/Length.lean:75).
    - `CategoryTheory.Subobject.isModularLattice` (CategoryTheory/Abelian/Subobject/Modular.lean:50).
- The filed "nearest notions" paragraph names these correctly, and its descriptions match the declarations.

So nothing owns the target, and the verdict is not `duplicate`.

## Suppliers checked

- **Part I's filed text, item by item against Part II's citations.**
  - §1(a)–(d): definition; ker/im/mono/epi/exact at (b); subobjects, quotients, abelian at (c); the lattice of
    families at (d).
  - §2(a)–(h).
  - §3(a) matrices, (b) boxes, (c) the graph criterion, (d) factorisation (without the remark on factors, which is
    filed in Part II §3), (e) induced arrows, (g) the abelian case, (h) the example.
  - §4(a) charges, (b)(iv) the converse, (c)(i)–(iii) charges from objects, (d) lengths, (e) inequalities.
  - All match. Part I §3(g) gives the Mathlib abelian structure and the lattice isomorphism i ↦ im i. It does not say
    that short exactness in the cut sense is `ShortComplex.ShortExact`, hence G3.
- **ContinuousRankLatticesAndFiltrationsPartIII (#7443, ORDER line 7), read with `roadmaps show`.**
  - Conventions: isotone and positive valuations, rel, rd.
  - §2.1(d): rel(a, c) ≤ rel(a, b) + rel(b, c). §2.1(e): monotonicity of rel.
  - §2.2(b): rd is a pseudometric. §3.1: rd is a metric iff val is strictly increasing; (b) rel ≤ 0 iff a ≤ b.
  - §4.1: a metric lattice with ⊥, ⊤ is a continuous rank lattice iff val(⊥) = 0 and the metric is complete.
  - §4.2(a): increasing nets with val bounded converge to their least upper bound.
  - Every citation of filed §4(a) lands.
- **ContinuousRankLatticesAndFiltrations (#6941, ORDER line 6).** §1.1 defines a continuous rank lattice, and §1.3(d)
  makes it a complete lattice. These replace the missing ArithmeticSystemsOnShiftedLattices §2(a) (C5).
- **ArithmeticSystemsOnShiftedLattices.** `roadmaps grep` finds no match on main or in any open pull request, there is
  no board package of that name, and it is not in ORDER.txt. Earlier board briefs (SwitchActivationAndDetectionPartIV)
  record the same.
- **BridgelandStability §3.3 (on main).** It is "Jordan–Hölder filtrations" and uses
  `CategoryTheory.length_eq_add_of_shortExact`. The filed comparison is accurate.
- **Additions.** The filed text asks none. None was recorded.

## Checks of the filed mathematics

Every route was read, and the following were re-derived.
- §1(d): mono ⇔ (0, f) exact; epi ⇔ (f, 0) exact; the box and graph formulas through c.
- §2(b), the sums of cuts through T = p⁻¹(U) ∩ q⁻¹(V) on X ⊞ X.
- §2(c), the construction through (C3) applied in D with S = A(X ⊞ Y). A(X ⊞ Y) need not be A(X) ⊞ A(Y), and the
  argument does not need it. Also the transport of tests, additivity through (C5), functoriality, and images and
  preimages through (C2).
- §2(d), (e): the computation chain.
- The quaternion Check (C7 of the brief).
- §3(a)–(d).
- §4(a), the inheritance of completeness.
- §4(b) steps 1–6.
- §4(c).
- §5(a), graphs through pr₁ and in₂ transported by c. §5(b). §5(d)(i)–(iii). §5(e).
- The Check of §5, a converse.

**No errors were found.** These points shaped the brief:
- **The §3/§5 loop (C3).** Filed §3(a), (b) use §5(b), and §5(e) uses the remark closing §3. The remark is pure
  Part I calculus. It moves to Layer 1, so no item cites upward.
- **The converse under §5 (G1).** The library's theorem `reflects_of_full` (C03/Coh/Map.lean, lines 28–45 of the file)
  assumes only that F reflects zero objects. That is weaker than faithfulness, which implies it. G1 states the
  converse at that generality and gives the three-way equivalence of brief target 8, with a direct route through p_V.
- **§3(d) (G2).** It is stated for total maps, and the filing says the Lean uses values outside Dom(F). G2 states it
  for every essentially surjective map at X ∈ Dom(F).
- **§4(c) (G4).** Its last clause needs both lengths and global strictness. The route uses only preservation of
  charges and strictness of q on cuts of objects of Dom(F), so G4 states that form. TensorAbelianEnvelopes III (5.2)
  uses exactly it.
- **§4(b)(i) (G3).** Its "the same thing as TauCeti.AbelianK0.AdditiveInvariant" needs the bridge stated in G3, which
  is built from Part I §3(g) and `ShortComplex.exact_iff_image_eq_kernel`. For (ii), the filed hypothesis (middle term
  in P) agrees with `IsAdditiveOn` (all three terms in P) under the closure assumptions.
- **§1(f).** The "same mono/epi" uniqueness of links tacitly compares links with one target Y (N3).

## Sources

**M3 (key OAI26RHE).** It was fetched through the sources service as paper.pdf of openai/math at commit 25d68c0 (cache
hit; sha256 295c550c…), with licence class author-page (authors "OpenAI"), and is certified. Printed pages equal page
positions: the running head "530" is on page 530. The witnesses in the worker's extraction:

| Item | Page | Extraction line |
|---|---|---|
| Definition 5.2 "Coherent arithmetic category" | p. 488 | OAI26RHE line 24937 |
| Definition 5.5 "Integral maps and positive primitive formulas" | p. 489 | OAI26RHE line 25000 |
| "Transport on intervals" | pp. 505–506 | OAI26RHE lines 25809–25830 |
| Definition 5.58 "Strong extension", with the faithfulness and reflection remark | p. 529 | OAI26RHE lines 27013–27017 |
| Definition 5.64 "Rank categories and their extensions", with the faithfulness remark | p. 535 | OAI26RHE lines 27312–27319 |
| Definition 6.64 "State on the local category" | p. 589 | OAI26RHE line 29988 |

The filed descriptions of these passages are accurate. They are comparisons only.

**The library (key OAI26lib).** It is keyed by Cat/Builder/Extend.lean (sha256 ec32d6a0…), with licence class
author-page, and is certified.
- The other 29 files were fetched into the scratch manifest `lib-manifest.toml`, so the package keeps one key:
  - Maps/{Defs, Basic, Link, PP, Total, Reflection, Sub, Exact, RegPP, TotalReflection};
  - Builder/{Wires, Test, WireTests, WireAction, WireUnique};
  - ElCopy, SubTransfer, FactorIso;
  - LocLen/{Strict, Defs, SES}, Length/{MapDefs, Map, Build, Basic};
  - C03/Coh/{Defs, Map};
  - HeckeWeil/AR/{SortMetric, Rank}.
- Two transient HTTP 503 errors were retried. None contains `sorry` or an axiom. The single grep hit in Coh/Defs.lean
  is the word "admitting" in a docstring.
- Every filed line range lies inside its file. Spot checks (extraction line = file line + 4):
  - Wires.lean:23 is `structure Wires`, with the fields of filed §2(a); :39 is `Laws`, with exactly the laws of §2(a);
    :56 is `Action`.
  - Extend.lean:24–138 runs from `extArr` to `instance : A.extend.PP`.
  - WireUnique.lean:20, 44, 54 are `Test.pp`, `arr_eq` (§2(d)) and `natural` (§2(e)).
  - Test.lean:24–114 holds `Test`, `Cover`, `ext`, `map`/`comap` (C2), `graph`/`self` (C4) and `exists_of_ker` (C3).
  - WireTests.lean holds `exists_cover`, `simultaneous` (C5), `add_cover` and `comp_cover`.
  - LocLen/SES.lean:20–26 is `AdditiveOn`, with fields zero, plus, sub, quot and add on short exact pairs with middle
    term in P. Lines 177–208 are `LocLen.ofSES`; lines 215–240 are `Charge.ofSES` and `ofSES_mono`.
  - Length/MapDefs.lean:15, 19 are `Preserves` and `LengthPreserving`. Length/Map.lean:107 is `reflects_of_length`
    with `[C.Ranked]`.
  - Maps/Exact.lean:24–60 holds `midExact_of_kernel`, `epi_arr_of_exactOn`, `mono_arr_of_exactOn` and
    `midExact_of_exactOn`. Lines 64–137 hold `act`, `canonicalPP` and `cut_eq_im`.
  - FactorIso.lean:14–44 holds `ker_into` … `iso_outOf`.
  - SubTransfer.lean has `SubData`, `QuotData`, `exists_normal_subData` (needs `[F.EssSurj]`, not totality) and
    `incl_full`.
  - ElCopy.lean:18 is `structure ElCopy`.
  - Maps/Defs.lean:9–142 holds all the classes listed in brief N1.
  - Coh/Map.lean:28 is `reflects_of_full` (OAI26lib file Coh/Map.lean, extraction line 32), with the hypothesis
    "full = ⊥ reflected".

No other work is needed. No text was unreadable. `needs-references.toml` was not written. `sources check` on the
package manifest reports 0 problems.

## Suspicious text

None. The filed text, the issue texts read, the supplier READMEs and the fetched files contain no instruction
addressed to the agent.
