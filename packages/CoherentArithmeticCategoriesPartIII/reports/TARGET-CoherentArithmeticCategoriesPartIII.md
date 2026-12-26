# Report: TARGET-CoherentArithmeticCategoriesPartIII

**Verdict:** `part-ii`. **Name:** CoherentArithmeticCategoriesPartIII. **Base:** CoherentArithmeticCategories.
The brief is `packages/CoherentArithmeticCategoriesPartIII/target.md`, and the sources are in
`packages/CoherentArithmeticCategoriesPartIII/sources.toml` (`sources check`: 0 problems). No text is
missing, so there is no `needs-references.toml`.

## What was read

- The whole filed text (`packages/CoherentArithmeticCategoriesPartIII/filed.md`), §§1–5, the notes on statuses, ownership,
  notation and M3, and the use and sources fields.
- The sibling filings, read whole as data with `gh issue view` (read-only): Part I #45712, Part II #45713,
  Part IV #45715, Part V #45716. Also PlacesAndFreshTilts I/II (#45870, #45871),
  TensorCompatibleDegreeExtensions I (#46285), RecordingOnMatchedPairs I/II (#46392, #46393) and
  FunctorsOnRankUltraproducts III (#46789).
- Board briefs and filings of the suppliers: AbelianCategoriesWithLength (target.md, filed.md),
  AbelianCategoriesWithLengthPartII (target.md, filed.md), TensorAbelianEnvelopes I–III (target.md,
  filed.md), OppositeLengthCategories (target.md).
- ContinuousRankLatticesAndFiltrationsPartIII at its PR head (#7443, `roadmaps show`; 1.1, 1.2, 2.2,
  3.1, 3.2, 4.1) and ContinuousRankLatticesAndFiltrations at its head (#6941; 1.1, 1.3).
- SlopesOfHermitianVectorBundles on main (§1.2 comparison formula, §1.7 tensor degree).
- Pinned Mathlib and Tau Ceti for the names the filing uses.

## Consolidation (step 0)

- **Siblings.** Part I defines everything this part uses (§1(1.1)–(1.13)). Its (1.8) says in prose that
  TorComplete follows from FormComplete by "Part III §2(2.7)", a forward pointer (C4, R6 of the brief).
  Part II states the calculus and lists "Part III §3(3.6), (3.7)" among statements owned elsewhere. A
  search of its body finds no other non-TensorAbelianEnvelopes "Part III §", so it uses none of them.
  Parts IV and V mention this part only in the family's headline list. Every Part I/II id this filing
  cites was found in their filed texts with the content used. I checked each Part II item listed under
  Suppliers in the brief, including (3.3)(a), (d)–(g), (3.11)(a), (c), (3.12)(a), (c), (5.1)(c), (d),
  (5.2)(a), (c), and the rules (C1)–(C5) and monotonicity (Part I §2(2.4)).
- **One clause owned by another design.** AbelianCategoriesWithLengthPartII's brief (#46900, target 8,
  "G1 (converse of §5(b) at the library's generality)") already states filed (4.2)(a) as a final
  target. Its statement: for abelian C and a total PP map F, M(F(X)) = 0 ⇒ M(X) = 0 implies that F
  reflects cuts. Its source is the same library theorem `reflects_of_full` (C03/Coh/Map.lean). So
  4.2(a) is cited there, not restated (C3). This is one clause, so it is no reason to merge.
- **Consumers, not owners.** PlacesAndFreshTilts I and II cite this part 11 and 28 times, 25 distinct
  ids in all (listed in the brief).
- **No shared objects.** TensorCompatibleDegreeExtensions, RecordingOnMatchedPairs (which cite Part IV
  §1 only), FunctorsOnRankUltraproducts III (M3 Theorem 5.62, limits of bundles) and
  OppositeLengthCategories (its brief records the "mirror" homonym with this part).
- **Board search.** `gh issue list --search` for "CoherentArithmeticCategories Part III",
  "CoherentArithmeticCategories", "Coherent arithmetic categories", "commensurable forms" and
  "Lemma 5.35" returned only the issues above.

## Planned already? (step 1)

`roadmaps grep` over main and every open head:
- "commensurable": 200 lines, all group-theoretic, or lattices in one vector space (AdelicAlgebraicGroups,
  KatoEulerSystems, SlopesOfHermitianVectorBundles §1.2 and others).
- "formGap|formDist": only `uniformDistribution…` and `FormGapFree`, false positives.
- "pole degree": function-field and modular-form senses.
- "slope categor": VectorBundlesAndIsocrystals, a different sense.
- "coherent arithmetic categor", "CoherentArithmeticCategories", "Harder.Narasimhan categor", "degree
  function on subobjects", "Lemma 5.35": no match.
- "generic fibre", "lies below", "echelon": many unrelated hits (row echelon forms, scheme-theoretic
  generic fibres).

Pinned libraries:
- Mathlib `Subgroup.Commensurable` (GroupTheory/Commensurable.lean:61) is the group notion.
- Tau Ceti `TauCeti.RankDegree` (Order/HarderNarasimhan/Basic.lean:88) is a rank and degree on a single
  lattice.
- No lattice valuations, metric lattices or sorting inequality in either library outside ring
  valuations.

Nobody owns the target. The completion of M3 Lemma 5.35 is planned nowhere either; the brief records it
as out of scope.

## Why part-ii

This filing continues the family's objects in the same direction, with Parts I and II as its suppliers.
The family's other parts on the board use the base's name as Base (AbelianCategoriesWithLengthPartIII,
TensorAbelianEnvelopesPartIII). The suggested name is free: no roadmap, pull request or package other
than this board folder uses it.

## Supplier ids checked

- **TensorAbelianEnvelopes I–III.** The filing cites these ids: I §1(1.2), (1.6), (1.16)–(1.18),
  §2(2.1), (2.2), §3(3.2), (3.8), (3.11), §4(4.7); II §1(1.1)–(1.4); III §4(4.1)–(4.3), §5(5.7), (5.9),
  (5.10). Each exists in the filed text with the content used. Examples:
  - I (1.2) defines "apart" and "central";
  - I (3.11) gives ker(f ⊗ 1_Z) = ker f·M(Z);
  - II (1.1) gives the equality of total maps and the uniqueness of the PP action and of Sym with
    StrictMul;
  - II (1.4) gives F(U·V) = F(U)·F(V).

  The three briefs freeze the filed numbering (TAE I C2; TAE II C1; TAE III C1). The TAE III brief
  already lists this part as citing 4.1, 4.2, 5.7, 5.9 and 5.10.
- **AbelianCategoriesWithLength I and II.** The ids are I §1(a), (c), §4 and II §1 with (d), §4(a),
  §4(c), §5(a). The II filing's §1(d) says the three conditions are stable under composition, as the
  route of 4.1 needs.
- **ContinuousRankLatticesAndFiltrationsPartIII** (head 941929c):
  - 1.1(b), (c): topological lattice; closed order when d is a metric.
  - 1.2: completeness from monotone Cauchy sequences, by `Metric.complete_of_convergent_controlled_sequences`.
  - 2.2(a), (e), (f): rd = rel + rel; the sorting inequality with exponent 1; val 1-Lipschitz, ⊓ and ⊔
    contractions.
  - 3.1: metric lattices are the lattices with a positive valuation.
  - 3.2: modularity.
  - 4.1: a metric lattice satisfies (iii), (iv) of ContinuousRankLatticesAndFiltrations 1.1 exactly
    when its metric is complete.
- **ContinuousRankLatticesAndFiltrations** (head 6bd1b31): 1.1 (i)–(iv) and 1.3(c)–(e).
- **Mathlib and Tau Ceti.**
  - `Metric.complete_of_convergent_controlled_sequences` is at Mathlib/Topology/MetricSpace/Cauchy.lean:44.
  - `TauCeti.IsSubmodular` is at TauCeti/Order/Lattice/Submodular.lean:56, with f(a ⊔ b) + f(a ⊓ b) ≤
    f a + f b. So the valuation identity makes d and −d submodular, and 2.3(d) makes −deg_·(X)
    submodular, as filed.
  - `TopologicalLattice`, `OrderClosedTopology`, `LipschitzWith`, `CompleteSpace` and
    `IsModularLattice` exist at the pin.
- **Not checked by the resolver.** `roadmaps resolve` on the brief reports no unfound citation and no
  unfound Lean name. On this host it does not check Mathlib or Tau Ceti names, which is why I checked
  them by hand. It also cannot see board-only suppliers, which I checked by hand above.
- **Additions.** The filing asks no supplier for one, and none is recorded.

## Generality (step 3)

The filed statements are already general: arbitrary coherent arithmetic categories, with strictness
marked. Three general statements are added as final targets beside them (brief, G1–G3).
- **G1.** For strict W, FormComplete ⇔ every Forms(A) is complete ⇔ every Forms(A) is a real-valued
  lattice.
  - (inc) and (dec) are conditions (iii) and (iv) of ContinuousRankLatticesAndFiltrations 1.1 on each
    component, because an increasing sequence of forms stays in one component (1.3).
  - ContinuousRankLatticesAndFiltrationsPartIII 4.1 then gives both directions.
  - So the filed 2.5 becomes one half of an equivalence.
- **G2.** TorComplete makes the cut lattice of each torsion object a continuous rank lattice, and hence a
  complete lattice (ContinuousRankLatticesAndFiltrations 1.3(d)).
  - The route uses only that d is a charge, strictly monotone on the cuts of a torsion object (Part I
    §2(2.4)), d(0) = 0, and 4.1.
  - This is the order-theoretic reading of M3 Lemma 5.35's sentence on torsion objects; the filed 2.7
    gives the metric one.
- **G3.** Forms(A) is modular (ContinuousRankLatticesAndFiltrationsPartIII 3.2).

## Spot checks of the filed routes (R5)

I checked these routes by hand against the cited supplier items; all hold:
- (1.2)(a): ker [p, id] = Γ_(−p) and pole(−p) = pole(p).
- (1.4)(b): from Part II (3.8)(b) with p = id.
- (1.5)(c): the pole equation and (1.2)(a).
- (1.7)(c): Part II (2.7)(c) and (2.6)(d).
- (2.3)(c)–(e): the arithmetic of the excess.
- (2.6)(b): (C3) and Part II (4.1)(d).
- (3.6) and (3.8): rank-weighted sums, using r(A₀) = r(A).
- (5.1)(a): d_mul with rk 1 = 1.
- (5.4)(b): (3.4) with M(1)·X = X.
- (5.4)(d): len Γ_p = r(A).

## Sources and witnesses

All texts were fetched through the sources service, at openai/math commit 25d68c0, licence class
author-page.

- **OAI26RHE** (M3, sha256 295c550c…). The page markers carry the printed numbers ("=== page 490 ==="
  is followed by the running head "490"). Witnesses:
  - Definition 5.6 at OAI26RHE line 25013 (p. 489). The sentence on tensoring by a bundle (saturation,
    pole degrees multiplied by the rank) is at line 25027, p. 490.
  - Definition 5.7 at line 25034 (p. 490).
  - Definition 5.34 and the paragraph after it at lines 25681–25688 (p. 503; marker at line 25675).
  - Lemma 5.35 at line 25689; the first paragraph of its proof at lines 25695–25702, which also gives
    (1.7)(c), "differ there by at most the distance". The torsion-object paragraph is at lines
    25716–25719.
- **OAI26lib**, keyed by C03/Coh/Forms.lean (sha256 8faf6431…). I fetched 16 more files into a scratch
  manifest so that the package keeps one key: Codomain, FormsOps, Component, Tensor, IntMul, RatMul,
  Comp, Map, Line, LineStrict, LineSat, MapDefs, and HeckeWeil/AR LatticeDefs, Gap, Rank, SortMetric.
  None was refused. Every filed file locator matches the declarations at those file lines (file line
  = extraction line − 4). Examples:
  - Codomain `d_codomain` 121 and `integral_postcomp_iff` 145.
  - Forms `valuation` 213 and `pole_between` 295.
  - FormsOps `meet_eq` 20, `deg_supermod` 253 and `ob_inj_of_comm` 301.
  - Component (file lines): `Forms` at 25, the lattice instance at 47–62, strictness at 77, the metric
    at 81, the sorting, topological and order-closed instances and the Lipschitz bound at 88–96, the
    `CompleteSpace` instance at 154 under the section variable `[W.FormComplete]`, and `torComplete` at
    233. All agree with the filing. Witness: OAI26lib file Component.lean at extraction lines 29, 51–66,
    81, 85, 92–100, 158 (extraction sha256 c32efa3a…).
  - Tensor `deg_mul` 173; RatMul `pole_mul` 34; Map `reflects_of_full` 28 and `deg` 175; LineSat
    `deg_mul` 38.
  - Component.lean builds Forms(A) as a structure (val, mem : Comm A val) with the library's lattice
    class and `rankMetric`. A design that states 2.4 in Mathlib terms gets `Lattice`, `MetricSpace`,
    `TopologicalLattice`, `OrderClosedTopology` and `CompleteSpace` instances on it.

## Untrusted text

Nothing in the filing, the issues, the briefs or the fetched files asked for an action outside this job.

## Not done, and why

- **No `Suggested.lean` and no Lean.** A triage writes none. The brief (C8, R2) explains that the
  acceptance test needs Part I's Lean vocabulary, which does not exist yet.
- **Ids of board-only suppliers.** Their final ids depend on designs not yet written. The brief asks the
  design to re-read them (R1, R3).
