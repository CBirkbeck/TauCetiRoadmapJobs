# Triage report: TARGET-PositivePrimitiveCategoriesOfDiagrams (board issue #46074)

Verdict: **design**, roadmap `PositivePrimitiveCategoriesOfDiagrams` (the suggested name, kept). The brief is
`packages/PositivePrimitiveCategoriesOfDiagrams/target.md`.

## What was read

- The whole filed text, `packages/PositivePrimitiveCategoriesOfDiagrams/filed.md` (§§1–6, the field on why it matters,
  sources and licence). It was read as data. It contains no instruction addressed to an agent and nothing suspicious.
- The triage briefs and filed texts of every supplier it cites: AbelianCategoriesWithLength and its Parts II, III and IV;
  TensorAbelianEnvelopes and its Parts II, III, IV and VI. I also read TensorAbelianEnvelopesPartV and PartVII, to rule
  out overlap.
- The open board list in the brief. Consolidation candidates were read by object, not by name.

## Consolidation (step 0): no merge

I compared the target with every open target and design by its objects: quiver diagrams in additive categories with
cuts, formal terms, rank data, positive primitive formulas, universal diagrams, functors of two variables, whiskering
edges and the grid condition.
- `grep` over all board `filed.md`, `target.md` and `design/README.md` for "positive primitive", "rank data", "universal
  diagram" and "C06/PP" hits nine packages besides this one.
  - In AbelianCategoriesWithLengthPartII, CoherentArithmeticCategories, ExtractionOfGaussianFlags I/II,
    GlobalAndLocalRegisters II/IV and VerticalFluxReductionPartII, "positive primitive" names PP maps, M3/M2
    definitions of pp cuts or noise, or comparator rules.
  - In ContinuousRankLatticesAndFiltrations and DimensionModulesAndDefinableSubspaces it names pp-definable submodules
    and labelled formulas over a ring.
  - None plans diagrams of a quiver, rank data or a universal abelian ranked category.
- TensorAbelianEnvelopesPartIV (target #45604; design job #47209) is a supplier, not an overlap. Its brief's G1, item
  4.11, is exactly the filed (3.6) here; that brief's "Consumers" section asks this target to cite 4.11 instead of
  stating (3.6). The brief here makes that binding (C3).
- TensorAbelianEnvelopesPartV ("freely built objects", free replacement) is the replacement of an abelian tensor category
  by one with freely built objects. It forms no diagram and no rank data.
- CoherentArithmeticCategoriesPartV's brief already records that it shares a supplier with this target, not an object.
- FunctorsOnRankUltraproducts I–V, TensorCompatibleDegreeExtensions I/II and RecordingOnMatchedPairs I/II have other
  objects: rank ultraproducts, carpets, matched pairs.

## Planned already? (step 1): no

Searched with `roadmaps grep` (READMEs of main and of every open PR head):
- `positive.primitive|pp.formula|pp-formula|pp.definable`:
  - ContinuousRankLatticesAndFiltrations (#6941, pp-definable subgroups, its §10(b));
  - DimensionModulesAndDefinableSubspaces (#7645, labelled formulas §8.1, values §8.2; its README states that the pinned
    Tau Ceti has no positive primitive formula);
  - ExtractionOfGaussianFlags I/II and VerticalFluxReductionPartII (manuscript comparisons);
  - unrelated arithmetic uses ("positive primitive vector") in ErdosProgressionPowers, NeronModelsAndSemistableAbelianVarietiesPartII,
    Polylogarithms and ZigzagPreprojective.
  - None states rank data of a quiver diagram or a universal category for it.
- `free abelian category|Freyd…|diagram category|Barbieri|Nori…|universal abelian|rank data`:
  - UniversalAbelianTensorFactorizations (#6766): Freyd's free abelian hull of an additive category D, the Serre-kernel
    quotient A(F) for an additive F : D → C into an abelian C, and the universal property and monoidal structure. This is
    M3's 5.10.3.1 route, which the filing does not take. The universal problems differ in datum (a functor against rank
    data) and in class of targets (factorisations of F against all abelian ranked categories with proportional ranks).
    Comparison only.
  - MotivesAndAlgebraicCycles (#6633) §§5.1, 5.2, 5.6: Nori's diagram category over a field with a fibre functor
    (read: §5.1 "Finite endomorphism algebras and their dual coalgebras", §5.2 "The universal abelian category", §5.6
    tensor structure). Comparison only, as filed.
  - The other hits (Temperley–Lieb diagram categories, universal abelian schemes, "rank data" of cycle tori) are
    unrelated.
- `PositivePrimitiveCategor|positive primitive categor`: no match on main or in any open PR. On the board, only this
  package and the supplier briefs that list it as a consumer.
- Pinned libraries (searched in source; the brief allows no Lean command, so nothing was elaborated):
  - Mathlib has `Quiver` (Combinatorics/Quiver/Basic.lean), `Prefunctor` (Combinatorics/Quiver/Prefunctor.lean),
    `CategoryTheory.Paths` (CategoryTheory/PathCategory/Basic.lean), `CategoryTheory.Free`
    (Algebra/Category/ModuleCat/Adjunctions.lean), `CategoryTheory.Mat_` (CategoryTheory/Preadditive/Mat.lean),
    `CategoryTheory.ObjectProperty.IsSerreClass` (Abelian/SerreClass/Basic.lean) and `isoModSerre`
    (Abelian/SerreClass/MorphismProperty.lean).
  - It also has the nine laws named in filed (5.2): `id_whiskerLeft`, `whiskerRight_id`, `tensor_whiskerLeft`,
    `whisker_assoc`, `whiskerRight_tensor`, `whisker_exchange` (Monoidal/Category.lean); `SymmetricCategory.symmetry`,
    `BraidedCategory.braiding_naturality_left` and `BraidedCategory.hexagon_reverse` (Monoidal/Braided/Basic.lean).
  - Tau Ceti has `TauCeti.QuiverRep` (RepresentationTheory/Quiver/Representation/Basic.lean, abbrev in namespace
    TauCeti) and `TauCeti.subquotientHull` (CategoryTheory/Abelian/SubquotientHull.lean).
  - It also has `Prefunctor.DiagramCoalgebra`, `Prefunctor.diagramLift` and `Prefunctor.exists_subquotientHull_diagramLift`
    (RepresentationTheory/Quiver/DiagramCoalgebra.lean, namespace Prefunctor), and
    `CategoryTheory.Functor.reconstructionEquivalence` (CategoryTheory/Tannaka/Reconstruction/Equivalence.lean).
  - Every filed library name exists with the filed meaning.
  - Neither library has additive categories with cuts, real lengths on cuts, terms over a quiver with values in such a
    category, rank data, or a universal abelian category for rank data.

## Part II or design (step 2)

The filing "continues" AbelianCategoriesWithLength and TensorAbelianEnvelopes in the sense that it builds on both. It
does not extend either family in its own direction: their parts own categories with cuts, lengths, seeds, simulations,
tensor products and the abelian envelope, while this roadmap applies them to quiver diagrams. The filing says that it is
one roadmap with one part. So the verdict is **design**, not part-ii.

## Supplier contracts (step 5)

Every supplier citation of the filing was read in the supplier's filed text. All match. The briefs of these suppliers
each list this target as a consumer with the same sections:
- **AbelianCategoriesWithLength** (#45546):
  - §1(a), (c) (the classes [subobjects], [abelian]) and (d) (the lattice of cuts);
  - §§2, 3(a), (b) (pair, copair, ⊞, boxes), §3(c) (graphs) and §3(g) (Mathlib's `Abelian`);
  - §4(a) (charges), (b) (their rules), (d) (lengths, rk, ranked), (e) (the inequalities used in (1.6)), and (f) (in a
    ranked category len f = 0 iff f = 0, as used in (2.6)).
- **AbelianCategoriesWithLengthPartII** (#45547):
  - §1(a) (maps), (b) (PP maps), (d) (PP maps keep images and kernels), (f) (links and transport, for (1.5)), (g) (strict
    additivity and embeddings) and (h) (transformations);
  - §4(c) (lengths along maps), §5(b) (embeddings are faithful) and §5(d) (exactness criteria).
- **AbelianCategoriesWithLengthPartIII** (#45548):
  - §1(a)–(c) (preadditive data, seeds with (S1)–(S4), weak pullbacks) and §3(b) (displays);
  - §3(e) (a simulation exists for a seed with weak pullbacks and an object Z with ⊤ = ⊥; this is why the filing needs a
    vertex of rank zero);
  - §3(f) (the total PP map out of a simulation, by the extension theorem of Part II §2(c)).
  - Its §4(d), (e) (a ranked length on a simulation from a strictly monotone value) gives a second route to the ranked C
    of (3.4). The filing uses the pulled-back length of TensorAbelianEnvelopesPartVI 1.12 instead. Either is a design
    choice.
- **AbelianCategoriesWithLengthPartIV** (#45549): §4(e), comparison only.
- **TensorAbelianEnvelopesPartIV** (#45604):
  - (1.1) spanning; (1.3) extension along j;
  - (1.6) with (E1) (envelope: embedding, spans, strictly additive, injective on objects), (E2) (tensor envelope), (E3)
    (extension of maps; it needs j injective on objects), (E6) (uniqueness of transformations), (E8) (charges), (E9)
    (lengths), (E10) (rank) and (E12);
  - (4.6), (4.8) for the filed (3.6), now its 4.11.
- **TensorAbelianEnvelopesPartIII** (#45603):
  - (2.1): an arrow spans from s to t, and an arrow lies under it;
  - (2.5): the criterion for an induced arrow;
  - (4.4): the rules for total maps.
- **TensorAbelianEnvelopesPartVI** (#45606):
  - (1.12): the charge F*q pulled back along a PP map, a length for which F preserves lengths;
  - (2.11): the argument for strict additivity of the map out of a simulation.
- **TensorAbelianEnvelopes** (#45601) and **TensorAbelianEnvelopesPartII** (#45602): (1.1)–(1.8), §4, (4.10); 1.1, 3.3,
  3.6, 4.1–4.6, as listed in their briefs' consumer sections.
- The filing asks no supplier for an addition.
- None of the suppliers is on main, in an open PR or in the merge order (`ORDER.txt` has no AbelianCategoriesWithLength or
  TensorAbelianEnvelopes line; the job's open-pull-requests list has neither). Their design jobs are blocked on the board.
  Hence the bare form (brief C4) and R1/R2.

## Consumers

- No board target, roadmap on main or open PR cites this target.
- The filing's consumer is the roadmap on marked restriction families, taken from the source collection's C06/Transfer.
  It is not filed: `grep` for "RADCOM/C06", "C06/Transfer" and "restriction famil" over the board finds only this
  package. The one other hit, HorizontalLengthAndPrimeStencils, is unrelated ("vertical restriction").
- `roadmaps grep 'marked restriction'` hits only NeronModelsAndSemistableAbelianVarieties, where the phrase names a
  restriction of endomorphisms; that is unrelated.
- End goal named by the filing: RankAndOrderOfVanishing (open PR; its README cites BSD/RADCOM files but no C06 file).

## Check of the filed mathematics

- (1.6), (2.5), (2.6): the routes are complete from AbelianCategoriesWithLength §4(a), (b), (e), (f) (rank–nullity,
  modularity).
  - The Check of (1.6) is right: id + id over 𝔽₂ has rank 0.
  - The Check of (2.6) is right: rank of subgroups on free abelian groups is a length that is not strict, (id + id)(⊤)
    has value ℚ in e and 2ℤ in d, and the rank data agree.
- (3.4): the chain is AbelianCategoriesWithLengthPartIII §3(e) → §3(f) → TensorAbelianEnvelopesPartVI 1.12. I checked it
  against the filed texts of those items. The vertex of rank zero enters only as the object Z with ⊤ = ⊥ that §3(e) asks
  for.
- (3.7)(e), (3.8): (E1), (E3), (E9), (E10) as stated in TensorAbelianEnvelopesPartIV's filed (1.6). (E3)'s hypothesis
  "injective on objects" is supplied by (E1).
- (3.9): the route by (U4)–(U6) is complete.
- §§4–5: the outline follows the Lean's order. TensorAbelianEnvelopesPartII 4.5 is the class argument of 5.9(d), as
  filed.
- **Generality (step 3).** Three general statements were added as final targets.
  - **G1.** (A) for every quiver with at least one vertex, without the vertex of rank zero. Route: adjoin an isolated
    vertex with value a zero object, apply (A), and restrict.
    - The restriction keeps (U1)–(U6). The ranks of tests of the enlarged quiver, in a diagram that is zero at the new
      vertex, are ranks of tests of Q or 0, by a translation of terms that deletes the new summands. A subquotient of
      b⁺(X) is one of b(X°), and the zero object is a subquotient of any b(y).
    - Counterexample to dropping "at least one vertex": for Q empty there are no formal sums (they are nonempty), so the
      zero object of any B violates (U3).
  - **G2.** (B) with R ranked, not abelian. The filing itself records that the four composing lemmas do not use R
    abelian. The source's Lean has `[R.Ab]` in the class `TensorTheory` (OAI26lib line 100 of the TensorDefs extraction)
    but not in `Raw.result` (Abel extraction lines 216–226).
  - **G3.** (B) without the vertex of rank zero, by adjoining an absorbing monoid element 0 with one loop ε, all new
    whiskering edges ε, and value a zero object.
    - Coherence at the new vertex is trivial.
    - (G) for the enlarged datum follows from (G) for e: G_0 = 0, η_ε = 1, and each G_y is relabelled at the single zero
      object b⁺(0), which differs from every b⁺(x) for x in Q when no vertex has rank zero.
    - Restriction keeps universality (as in G1) and strictness (Q is a submonoid).
    - Recorded with a risk (R4), since the literal equalities of (G1)–(G3) need care.
- Other clauses are at the generality the sources support: Q is any quiver, k is any real, R need not be abelian in (A),
  and D need only be ranked in 3.4.

## Sources

All fetched through the sources service and recorded in `sources.toml` (`sources check`: 0 problems). Nothing is
missing, so no `needs-references.toml` was written.
- **OAI26lib** (openai/math at 25d68c0, C06/PP; author-page, Apache-2.0). TensorDefs.lean, Abel.lean, Defs.lean and
  Raw.lean were fetched. The filed line ranges agree, with extraction line = file line + 4:
  - `Braid` at extraction 33–36 (filed 29–32); `Braid.Coherent` 44–63; `Braid.Strict` 66–71; `Braid.Grid` 81–91;
  - `TensorTheory` 95–109 (filed 96–105 for (5.5));
  - Abel.lean `Raw.abel` 208–214 and `free` 230–234 (filed 204–210, 226–230 for (3.8)).
- **OAI26RHE** (M3, the same file and key as in the sibling packages; printed page = page position, running heads read):
  - Definition 8.15 at OAI26RHE line 42307 (p. 832), 8.16 at line 42317 and 8.17 at line 42344 (p. 833);
  - Proposition 8.18 at line 42355 (p. 833), titled "Transfer of an elliptic action"; "Minimizing ranks" at line 42445
    and "Constructing the tensor product" at line 42455 (p. 835);
  - 5.10.3.1 at line 27535, Definition 5.73 at line 27557 and 5.10.3.2 at line 27573 (p. 540);
  - Definition 5.64 at line 27312 (p. 535); Definition 2.59 at line 2634 (p. 52); Definition 5.5 at line 25000 (p. 489);
    Definition 7.13 at line 36747 (p. 722);
  - the need for a tensor category for Theorem 7.2 at lines 42303–42306.
  - The filed "Proposition 8.18 ('Constructing the tensor product')" names a paragraph of the proof, not the proposition.
    The brief says so.
- **BVP18** (arXiv 1604.00153v2, open repository):
  - the main theorem is unnumbered in the introduction (BVP18 line 96);
  - §1.2 Freyd's free abelian category at line 217, §1.3 at line 254, §2.1 at line 390.
  - M3 cites "Theorem 1.1, p. 209" of the published version. The manifest cites by section, which agrees in both
    versions, and has a version note.
- **BVHP20** (arXiv 1803.00809v2, open repository):
  - Proposition 1.4 at BVHP20 line 171, 1.8 at line 252, 1.10 at line 284, 1.13 at line 396;
  - Definition 2.1 (tensor quivers with relations) at line 500; Theorem 2.9 at line 626, Theorem 2.10 at line 664.
- **Gab62** (Numdam, open repository): Chapter III begins at Gab62 line 1635 (p. 364); its §1 "Catégories quotient"
  is p. 365 by the table of contents (line 47).
- Freyd 1966 (Springer proceedings) is not recorded. Nothing needs its text, BVP18 §1.2 recalls the construction, and an
  uncertified entry with an unread locator would add nothing.
- Every work was read only from the authors' repository, arXiv and Numdam.

## Why the verdict

The objects are new, no open target or design plans them, and no roadmap or library owns them. The suppliers are board
targets whose briefs already list this one as a consumer with matching sections. The single part, as filed, is a new
roadmap named PositivePrimitiveCategoriesOfDiagrams (no roadmap, PR or package uses the name). The binding points for the
design are:
- citing TensorAbelianEnvelopesPartIV 4.11 for (3.6);
- the bare citation form while the suppliers are board-only;
- the general statements G1–G3;
- splitting (B) from its proof in Layer 5;
- the acceptance test importing the suppliers' `Suggested.lean`.
