# Triage of TARGET-RelayPathsAndTimeProjections (board issue #50380)

**Verdict: `design`**, name RelayPathsAndTimeProjections (as filed), no base, no owner. The target
is written to `packages/RelayPathsAndTimeProjections/target.md`. The manifest is
`packages/RelayPathsAndTimeProjections/sources.toml`: two keys, `sources check` 0 problems. No text is
missing, so there is no `needs-references.toml`.

## Why this verdict

- **Not a merge.** No open target or design on the board plans relay packets, Boolean actions of
  difference constraints, relay paths on rooms, path matrices with goodness data, the paired-layout
  recipes or gap filtrations. The closest-sounding entries are different objects ("Board" below).
- **Not a duplicate.** Nothing owns these objects: no roadmap on main, no open roadmap pull request, no
  board package, and nothing in the pinned Mathlib or Tau Ceti ("Searches").
- **Not a Part II.** The target extends no existing roadmap. PairedComplexesAndTheCapacityDeterminant
  is only a supplier of lanes, tags, blocks and the assembled operator, used in two sections. The
  family calls each of its roadmaps a "part", and this entry is Part I of its own name. Its Part II is
  not filed.

## Searches

All searches are by mathematical object, with `roadmaps grep` over the open pull requests' heads and
main, plus board files and the Jobs repository's issues:

- `Fourier.?Motzkin` (case-insensitive). Hits:
  - ConvexAnalysisAndDuality §1.5 at the head of open PR #8982 (which carries
    ActivationOfProjectedProductsPartII): elimination along a finite-dimensional factor for polyhedra
    defined by weak linear inequalities;
  - ActivationOfProjectedProductsPartII, which cites it;
  - TensorProductCombinatorics §1.3 (rational polyhedron adapters), IntegerHullsAndChvatalGomoryCuts
    (out of scope), ScatteringDiagrams and LatticePointEnumeration (mentions).

  None treats Boolean combinations of difference bounds with strict inequalities, or closure of the
  difference-constraint class itself.
- `difference (constraint|bound)s?|Presburger|divisible ordered abelian`. The hits are unrelated
  "difference bounds" (PDE, heights) and SaturationAndQuantifierElimination §3.3 `IsPresburgerGroup`.
  No difference-constraint algebra appears.
- `Peirce|semiadditive|enriched in commutative monoids|linearization over a (commutative )?semiring|Levi.s lemma`.
  The hits are the Jordan-algebra Peirce decompositions (EuclideanJordanAlgebras, QuantumFoundations,
  TangentialBordism), the ring-level entry modules of IntegralHeckeAndGaloisDeterminants, and
  ∞-semiadditivity (ChromaticHomotopyTheory, PresentableNCategories, StefanichRings). There is no
  matrix category over commutative-monoid-enriched categories, no semiring linearization, no
  categorical Peirce decomposition and no Levi's lemma for paths.
- `relay packet|anchored removal|leaf insertion|root projector|Relay/`. The only "Relay" files are those
  of ActivationOfProjectedProductsPartV (open PR #8490): EllipticRank/Apex/Relay, with pings, crowds,
  guards and beacons, a different folder and different objects. The "root projectors" of
  LocallyAnalyticDistributions and ModularSymbolsPadicLFunctions are spectral projectors, not chambers.
- Consumer names `FaceCompletionAndRecurrence|LongRecurrenceAndLayerProjection|StarWindowsAndRibbonCosts|RelayPathsAndTimeProjections`
  hit no roadmap. On the board only the filed texts of this target and of
  PairedComplexesAndTheCapacityDeterminant mention them. A Jobs-repository issue search for
  RelayPathsAndTimeProjections finds only #50380, so Part II is not filed.
- Board files: `P4/Relay`, `RelayPaths` and `relay packet` appear in no other package. The other
  packages citing `P4/` files use different ones:
  - BandsAndRealizationOfWideSystems: P4/Wide;
  - IndAndProObjects: P4/Basin, Filament, Rect;
  - SurfaceEnergyAndPathLifts: P4/Interp/Taylor.
- The open-pull-request list, the board-packages index and `merge-order/ORDER.txt`. EnrichedCategories
  and SaturationAndQuantifierElimination are on main.
  QuiverRepresentationsPartII is in ORDER (line 316). PairedComplexesAndTheCapacityDeterminant,
  PlacedFormatsAndFrequencyMeasures and GrowthBoundsAndRankEstimatesForDepthMatrices are board designs,
  not on main or in ORDER.

## Board

- **GrowthBoundsAndRankEstimatesForDepthMatricesPartII** (#50377, claimed; full issue text read). Its
  matters are:
  - chains of arrows and summable matrices between depth sequences, under Hom-group topologies;
  - weight systems with twelve laws;
  - labels (a, b, K): "delay intervals" that bound exponential propagation through the penalty
    −(x − s_l(y))₊/K;
  - gradings of paths by radius and slack.

  Its sources are BSD/D and BSD/Chain. It has no faces, no times on vertices, no Boolean actions and
  no packets, so the words "delay" and "path" are shared but the objects are not. No merge.
- **PlacedFormatsAndFrequencyMeasuresPartII** (#50379, claimed; full issue text read). Its §8 is the
  general statement on finitely additive idempotent-valued measures on a Boolean algebra valued in a
  ring with 1: (a) the calculus and homomorphism form, (b) modules, (c) extension from a generating
  semilattice. It is a supplier for Boolean actions and no overlap.
- **PairedComplexesAndTheCapacityDeterminant** (#50412, submitted). Design read at board commit
  657ffbee1, with its report's "Filed text" table. It is a supplier; the id mapping is below.
- **ProjectionValuedMeasuresOnRankedRings** (board design, blocked). It treats countably additive
  measures on measurable spaces valued in idempotents of ranked rings (2.2, 3.4). It is a different
  object, noted as comparison.
- **OptimizationAlongIncreasingPaths** ("delay of a shoot"; files ER/Low) and
  **GrowthBoundsAndRankEstimatesForDepthMatrices** (BSD/Bound): different files and objects.

## Suppliers checked

- **SaturationAndQuantifierElimination §3.2** (main): `Theory.doag` eliminates quantifiers, is complete
  and model complete. That is quantifier elimination for DOAG in its language. It does not say that
  projections of difference-constraint sets are difference-constraint sets. So the filed general
  statement (Fourier–Motzkin for difference constraints over a nontrivial densely ordered abelian group)
  is stated here, as the filing intends (target, G3). I checked the filed route's claim that density
  suffices without divisibility:
  - eliminating y from bounds y ≥ x_i − a, y ≤ x_j + b (weak or strict) never divides;
  - two strict bounds L < y < U need density;
  - one-sided systems need only no largest or least element, which nontriviality gives.
- **EnrichedCategories** (main): Layer 7.1 is V-graphs, free V-categories and monoids in S×S-indexed
  families, and 8.1.3 is modules over a commutative ring. The filing's "near §7.1" is loose: that
  section is about free V-categories, not matrices over commutative-monoid-enriched categories. None of
  the three general results of filed §9 is there, so they are stated here, as filed.
- **PairedComplexesAndTheCapacityDeterminant**. The filed sections map to design ids as follows:

  | Filed PCCD section | Design id | Used here in |
  |---|---|---|
  | Notation and conventions | Conventions (Lanes and tags; Block data; Biproduct data and matrices; Biproduct choices) | 4.11(e), 5.13 |
  | §1(a)–(c) | 1.1–1.5 (only 1.1 is needed) | 5.13(b) |
  | §2(a)–(c) | 2.1 | 5.13(a), (c), (d), (e) |
  | §3(a) | 2.4 | 5.13 (d_n) |
  | §5(a) | 3.1(a), 3.2 (lanewise limits) | nothing found |

  The §5(a) entry is listed in "Doubts".
- **PlacedFormatsAndFrequencyMeasuresPartII §8**. A Boolean action is exactly its measure with values in
  the ring u·End(X)·u, whose identity is u. The filing's equivalence (c(∅) = 0, meet = product,
  complement = u − c, u = c(⊤)) is §8's "Given the first two conditions…" clause with §8(a).

## Library names

The brief names no Lean command, so each name was checked in the pinned sources by grep.

**Mathlib**, all found:

- `Preadditive.compHom` and `Preadditive.sum_comp`; `Preadditive.comp_sum` and `Preadditive.rightComp`,
  generated by `to_dual`;
- `Quiver.Path.length` and `Quiver.Path.comp`; `CategoryTheory.Paths` and `Paths.lift`; `Paths.liftNatTrans`
  (PathCategory/MorphismProperty.lean);
- `Idempotents.Karoubi`; `Mat_` (requires `Preadditive`) and `Mat_.Hom.comp`;
- `CategoryTheory.Free` (requires `CommRing`; Tau Ceti's CategoryTheory/Linear/Free.lean as well);
- `isBinaryBilimitOfTotal`; `Multiset.card_product` and `Multiset.card_map`;
- `Prod.Lex.instLinearOrder` and `Prod.Lex.toLex_le_toLex`;
- `Set.exists_min_image`; `Finset.min'_insert` (by `to_dual` of `max'_insert`);
- `Metric.diam_le_of_forall_dist_le_of_nonempty`; `MonoidHom.eqLocus` (with `to_additive`);
- `Function.Semiconj.mapsTo_fixedPoints`; `IsZero.iff_id_eq_zero`; `Nat.le_floor`; `Finset.card_range`;
- `RelCat`; `SetRel.mem_comp` (Mathlib/Basic/Rel.lean, line 161);
- the `BooleanAlgebra {a : R // IsIdempotentElem a}` instance (Algebra/Order/Ring/Idempotent.lean,
  line 130); `BooleanSubalgebra.closure`.

Also found, and useful to the design: `Quiver.Path.comp_inj'`, `Quiver.Path.exists_eq_comp_of_le_length`
and `Quiver.Path.vertices_comp_get_length_eq`, from which Levi's lemma for paths follows (target, G2).
Mathlib does not state Levi's lemma for paths.

**Tau Ceti**, all found:

- `Set.PairwiseDisjoint.map_finset_sup` (Order/Disjoint.lean: any bounded distributive lattice into an
  additive commutative monoid);
- `Functor.ofCubeEdges` and `NatTrans.ofCubeEdges` (Functor/OfCubeEdges.lean);
- `NatTrans.ofCovBy` and `Functor.ext_of_covBy` (Category/Preorder.lean);
- `CompleteOrthogonalIdempotents.isInternal_cornerSubmodule` (Idempotents/Corner/Peirce.lean: semiring
  A, finite complete family);
- `TauCeti.fixedSubgroup_inf_fixedSubgroup_le_fixedSubgroup_comp` (GroupTheory/FixedSubgroup.lean: for
  `[Group G]` and `F F' : G →* G` only, with no `to_additive` in the file; "Doubts").

**Enriched in commutative monoids.** Mathlib has only
`CategoryTheory.addCommMonoidHomOfHasBinaryBiproducts` (Preadditive/OfBiproducts.lean): a local
instance, with no class of such categories. Tau Ceti's CategoryTheory/Linear/Mat.lean is linear
structure on `Mat_` of a preadditive category. So G4 is not in either library.

## Sources

- **OAI26lib** was fetched by the service at commit a2bbc6f, keyed by BSD/P4/Relay/Defs.lean. Twelve
  more files were read through a scratch manifest, not recorded as keys:
  - Basic, Attach, Path, Support, Recipe, Fan/Evaluations, Fan/Good, Layout, Bounds and Gauge (under
    BSD/P4/Relay);
  - BSD/P4/Word and BSD/P4/Sector.

  None of the thirteen files contains `sorry`, `admit` or `axiom`; word-match counts are 0 for each.
  Extraction lines are file lines + 4. Spot checks of filed locators:
  - Defs.lean:229–248, the structure `Packet` with fields `void`, `unit_ins`, `unit_rm`, `cut_ins`,
    `cut_rm`, `root_rm_zero`, `retract`, `ins_ins`, `rm_rm`, `leaf_rm`, is OAI26lib lines 233–252.
    `leaf_rm` is `leaf e' ≫ rm f' = rm e ≫ leaf f`, which is (P10) as filed.
  - Defs.lean `Window`, `Horizon`, `FitsRange` and `Map` match §2(c)–(d).
  - `Scale` (lo, hi, horizon with 0 < lo ≤ hi ≤ horizon) matches the range.
  - Support.lean:84–126 (`exists_fits_cut`, `exists_fits`) is OAI26lib lines 88–130. The projection
    step is `hB'.project` on U = {u | ∃ v ∈ B′, v = u on I_c ∩ I_d}, as the filed route says.
  - Layout.lean:72–86, the structure `Bounds` with exactly the seven goodness claims of (7), is
    OAI26lib lines 76–90.
  - Bounds.lean:285–292, `bounds_impl : Bounds s` with no hypothesis on s, is lines 289–296.
  - Gauge.lean:265–273 (`vanishing`: hypothesis (⌊H/lo⌋₊ + 1)(m + 1) ≤ l) and :274–277 (`vanish`, with
    `FitsRange`) are lines 269–281.
- **OAI26SAC3** (paper.pdf at 0364b3e, the same blob and key as in the sibling packages) was fetched and
  is certified. Printed pages, read from the running heads:
  - "Periods, heights and regulators 309" at OAI26SAC3 line 15104;
  - "310 Periods, heights and regulators" at line 15150.

  Section 45 begins at line 15107 (p. 309). Definition 45.1 is at line 15121, Definition 45.2 at
  15139 and Lemma 45.3 at 15146, all on p. 309. Definition 45.4 is at line 15165 and Theorem 45.5 at
  15171, on p. 310. Theorem 45.5 (lines 15171–15182) has the delay range [10, 6H] for Δ, 3H for the
  retraction, 2H for the section, and polynomial lengths and logarithms with O_H(n) switches, as
  filed §16 compares. The filed "l.14496–14560" are lines of a different extraction, so the roadmap
  should cite printed pages.

## Checks of the filed mathematics

Each item was worked by hand; none failed.

- §1(b): (t_i, i) ≤lex (t_j, j) means t_i ≤ t_j when i ≤ j, and t_i < t_j when j < i. The strict
  set is the complement of {t_j − t_i ≤ 0}, so it lies in D(I).
- §1(d): the last claim holds because the root r of I + j is also the root of I, and the criterion is
  t_i − t_r ≤ H. Sp({i}, H) = ∅ for H < 0; no statement needs otherwise.
- §3(b), (d), and the step values of §7:
  - ρ_(I,r)·leaf = ins·c_J(Ch(I, r) ∖ Ch(J, j)) = ins·ρ_(J,r) by (P4) and (1);
  - leaf·ρ_(J,r) = ins·ρ_(J,r), since Ch(J, r) ⊆ Ch(J, j)ᶜ;
  - the drop value is ρ_(J,r)·rm·ρ_(I,r) = ρ_(J,r)·rm.
- §4, degenerate case: W = ∅ forces A = 0, and (A6) then kills ρ_(I,r). This needs some j ∉ I, which
  ℕ always has.
- §10 (G3): entry counts are Σ_j |F_(i,j)|·|G_(j,k)| ≤ |J|·2^(l+l′) < 2^(l+l′+N) when J ⊆ [N]. When
  J ⊄ [N], every F_(i,j) is empty by (ii).
- §12 (L): the delay along switch · q · drop is t_i − u_r ≥ v_n − v′_r = v′_n − v′_r ≥ a. This uses
  v_n ≤ t_i (n is root after the switch), n kept along q (K), and the drop guard.
- §14(c):
  - the witness j ≠ i (low: k ≤ j and i < k; far: H < t_i − t_x ≤ t_i − t_r ≤ b ≤ H);
  - when i ∈ A, g + 1 and A′ = {r} work, since g(m + 1) + m < (g + 1)(m + 1) + 1 and
    t_j − t_r ≥ (g + 1)a;
  - j ∈ I.
- §14(d): g ≤ ⌊H′/a⌋₊ from g·a ≤ t_j − t_x ≤ H′. If H′ < 0 and I ≠ ∅, then Sp(I, H′) = ∅.
- §14(f): a gap of level 0 for the far kind needs D > H > 0, so 0·a ≤ D.
- Fourier–Motzkin (G3): density and nontriviality suffice, with no divisibility ("Suppliers checked").

## Generality

G6 in the target: Layers 1–2, headlines (1)–(5), for faces that are finite subsets of any linearly
ordered vertex type. The routes use only the lexicographic order on ℝ ×ₗ V, `Finset.min'_insert`,
`Set.exists_min_image` and Tau Ceti's cube functor on `Finset ι` for any ι. The filed ℕ forms stay.
Layers 3–6 need initial segments of ℕ.

Times stay real, for two reasons: the recipes use the Archimedean floor, and G3 already carries the
elimination at the generality of densely ordered abelian groups.

## Doubts about the filed text

1. **`TauCeti.fixedSubgroup_inf_fixedSubgroup_le_fixedSubgroup_comp` is multiplicative only** (`Group G`,
   `G →* G`). §15 applies it to additive endomorphisms of an abelian group. Cite Mathlib
   `Function.inter_subset_fixedPoints_comp` (Dynamics/FixedPoints/Defs.lean) or go through
   `Multiplicative`.
2. **1.3(h)**: Tau Ceti's `CategoryTheory.NatTrans.ofCubeEdges` is the direct declaration for maps of
   cubes on `Finset ι`, with no decidable equality. `NatTrans.ofCovBy` is its general form.
3. **PairedComplexesAndTheCapacityDeterminant filed §5(a)** (lanewise limits, design 3.1(a)/3.2) is
   listed among the cited sections, but no section of this filing uses limits. The design should drop
   it or name the use.
4. **Values of c off D(I).** The collection lets c take arbitrary values on sets outside D(I), for
   linear closure in §15. Every band lies in D(I) (§14(a)), so the design can define Boolean actions
   on D(I) only.
5. **Manuscript locators.** The filed "l." numbers are lines of a text extraction. The roadmap must cite
   printed pages 309–310 and the numbered items.
6. **"EnrichedCategories (near §7.1)"**: §7.1 there is free V-categories. It is a nearest-roadmap
   pointer only, and no addition is requested. The target records EnrichedCategories as nearest, not
   as owner.

## Suspicious text

None. The filed text, the issue texts read (#50377, #50379), the roadmaps and the fetched files contain
no instruction to run commands, change files or contact services.
