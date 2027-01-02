Verdict: design
Name: RelayPathsAndTimeProjections
Base: none
Owner: none

# Relay paths and time projections, Part I: relay packets, relay paths and their delays, matrices of signed paths, the recipes of the paired layout, and the filtration by time gaps

## Scope

This is a new roadmap: Part I of the family RelayPathsAndTimeProjections. Its Part II
(RelayPathsAndTimeProjectionsPartII: projections onto negative sets of Rademacher functions, digit
projections, rounding of time) is not filed yet. This part uses nothing of it. The filed text
(`packages/RelayPathsAndTimeProjections/filed.md`) is the specification. The report
(`reports/TARGET-RelayPathsAndTimeProjections.md`) records the searches and the checks of the filed
mathematics.

**Why `design`.** None of the following is stated by a roadmap on main, an open roadmap pull request, a
board package, or the pinned Mathlib or Tau Ceti (report, "Searches"):

- Boolean algebras D(I) of difference constraints t_i − t_j ≤ a on the times of a finite face I;
  chambers, diameter bounds and regions;
- Boolean actions of D(I) on objects of a preadditive category, by idempotents of a commutative subring
  of a corner ring;
- relay packets (faces ↦ objects with insertion and removal of a vertex, laws (P1)–(P10)) and their
  construction from anchored removals;
- relay paths on rooms, the times that fit a path, budgets and delays, and the persistence of offsets;
- matrices of signed path multisets, goodness data (N, l; lo, hi), and the recipes of the paired layout
  with their bounds;
- gauges, bands of time gaps, and the depth filtration of arrows into a packet.

**Not a merge, not a Part II, not a duplicate.** No open target or design plans these objects (report,
"Board").

- GrowthBoundsAndRankEstimatesForDepthMatricesPartII (#50377) also speaks of "delay intervals" and
  "path counts". Its objects are different: summable matrices of arrows between depth sequences,
  weight systems, and labels (a, b, K) that bound exponential propagation. There are no faces, times,
  packets or path quivers on rooms, and its sources are other files of the collection (BSD/D, BSD/Chain).
- PairedComplexesAndTheCapacityDeterminant (#50412) and PlacedFormatsAndFrequencyMeasuresPartII (#50379)
  are suppliers only (below).
- The "relay" files of ActivationOfProjectedProductsPartV (open PR #8490) are a different folder of the
  collection (EllipticRank/Apex/Relay): pings, crowds and beacons, not packets.

This part continues no roadmap. Each roadmap of this family is called a "part", and the filing calls
this entry Part I of its own name.

**What this part owns.** It has six layers, as filed. Recommended ids: the minor id is the filed §
number, so that consumers citing "§n" find it:

- Layer 1, packets: 1.1–1.4;
- Layer 2, paths and delays: 2.5–2.8;
- Layer 3, matrices of paths: 3.9–3.10;
- Layer 4, the recipes and their bounds: 4.11–4.12;
- Layer 5, the paired layout: 5.13;
- Layer 6, the filtration by time gaps: 6.14–6.15.

The filed §16 (comparison with the manuscript, no statement) becomes a `## Comparison with the
manuscript` section after the supplier contracts. The headlines are the filed (1)–(9), stated under
Final targets. The objects are those listed under "Why `design`", with this detail:

- the Boolean actions and the root order on vertices, and the chambers Ch(I, r), diameter bounds
  Sp(I, H), rooms and regions for a range s = (a, b, H), 0 < a ≤ b ≤ H (1.1);
- relay operations and packets, windows, horizons, fitting a range, maps of packets, and their
  description as representations of a packet-independent quiver (1.2); the first consequences of the
  laws, including the cube functor of the insertions (1.3);
- attachment data and the packet they generate (1.4);
- the quiver of steps on rooms, guards and fitting times as the relational semantics of paths (2.5);
  budgets and delays (2.6); values of paths in the idempotent completion (2.7); persistence of
  offsets (2.8);
- signed path multisets and path matrices with their values (3.9); goodness (3.10);
- prefix products, residual, latch, error, approximants, the paired blocks and the perturbation blocks
  Δ[a], Δ[b], Δ[c], Δ[p] (4.11) with their bounds (4.12);
- lanes, projection and section, and the block laws as a list of conditions with their first
  consequences and naturality (5.13);
- gauges and bands (6.14); concentrated arrows and depth (6.15).

It also owns these general statements, each stated at its natural generality:

- separation by a finite decomposition, in a preadditive category (1.3(a));
- Levi's lemma for paths in any quiver (2.6);
- Fourier–Motzkin elimination for Boolean combinations of difference constraints over a nontrivial
  densely ordered abelian group (2.8);
- the linearization of a category over a commutative semiring, the matrix category of a category
  enriched in commutative monoids, and the two-sided Peirce decomposition of arrows there (3.9);
- the calculus of commuting idempotent endomorphisms of an abelian group (6.15).

**Boundaries.**

- The blocks, the differential identities, intertwiners, the basic blocks, lanes and tags, biproduct
  choices and the assembled operator are PairedComplexesAndTheCapacityDeterminant's, cited by its
  design ids (Suppliers).
- Finitely additive idempotent-valued measures on a Boolean algebra are
  PlacedFormatsAndFrequencyMeasuresPartII §8's.
- The block laws of 5.13(c) are a list of conditions here. Their proof for packets that fit s is
  FaceCompletionAndRecurrenceOnRootWindowsPartIV's (a consumer). This keeps the supply one-directional.
- The manuscript's deformation retraction onto the paired complex (S3 Theorem 45.5) and its separate
  O_H(n) bound on switches are not claimed by this part (filed §16).
- Part II's matters (Rademacher projections, digit projections, rounding of time and its exponential)
  are outside.
- Computational procedures are outside: Fourier–Motzkin is a closure statement, not an algorithm.

**Recommendations to the design.**

- Define a Boolean action on D(I) only, as a Boolean algebra homomorphism into the idempotents of a
  commutative subring of the corner u·End(X)·u. For this use Mathlib's `BooleanSubalgebra.closure` for
  D(I) and the Boolean algebra on `{a : R // IsIdempotentElem a}`. The collection lets c take arbitrary
  values off D(I) only for linear closure in 6.15, and every band Bd(l, I) lies in D(I) by 6.14(a), so
  nothing is lost.
- For maps of cubes in 1.3(h), cite Tau Ceti `CategoryTheory.NatTrans.ofCubeEdges`: it is
  `NatTrans.ofCovBy` specialised to `Finset ι`, without decidable equality.

## Final targets

Conventions as filed:

- C is a preadditive category, and composition is diagrammatic.
- A face is a finite subset of ℕ; times are functions ℕ → ℝ.
- D(I) is the Boolean algebra of sets of times generated by {t : t_i − t_j ≤ a}, for i, j ∈ I and
  a ∈ ℝ.
- A range is s = (a, b, H) with 0 < a ≤ b ≤ H.
- u_I = c_I(⊤), ρ_(I,r) = c_I(Ch(I, r)), and
  - leaf(I, j) = ins(I, j)·c_(I+j)(Ch(I+j, j)ᶜ),
  - sw(I, j) = ins(I, j)·ρ_(I+j, j).

Locators: filed §n, with OAI26lib files under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD/P4/Relay
at commit a2bbc6f.

1. **(1), chambers under insertion (1.1; filed §1(c); Relay/Defs.lean).** Let I be a face, j ∉ I and
   i ∈ I. Then Ch(I + j, i) = Ch(I, i) ∖ Ch(I + j, j). Here Ch(I, r) is the set of times at which
   r ∈ I is least for the lexicographic order on (t_k, k). Moreover, every Ch(I, r) lies in D(I), and
   for I ≠ ∅ the chambers Ch(I, r), r ∈ I, partition all times. T1.
2. **(2), retraction and splitting of insertion (1.3(e); filed §3(e); Relay/Basic.lean).** Let R be a
   relay packet and (I, j) an edge. Then ins(I, j)·rm(I, j) = u_I and
   ins(I, j) = leaf(I, j) + sw(I, j). T1.
3. **(3), packets from anchored removals (1.4; filed §4; Relay/Attach.lean).** Let lo, hi be reals with
   0 < lo, and take attachment data with window [lo, hi] satisfying (A1)–(A9) of filed §4. Put
   rm(I, j) = Σ_(r∈I) A(I, j, r)·ρ_(I,r). Then:
   - (X, c, ins, rm) is a relay packet with window [lo, hi];
   - ρ_(I+j, r)·rm(I, j) = ρ_(I+j, r)·A(I, j, r) for r ∈ I;
   - a family commuting with the actions, insertions and anchored removals of two such data (same lo,
     hi) is a map of their packets.

   T1.
4. **(4), budgets bound delays (2.6; filed §6(b); Relay/Path.lean).** Fix a range s. "h is a budget of
   p" is the least relation closed under (B1)–(B4) of filed §6(a). If h is a budget of a relay path
   p : x → y and (t, u) fits p, then t_(r_x) − u_(r_y) ≤ h, where r_x, r_y are the roots of the
   rooms x, y. T1.
5. **(5), persistence of offsets (2.8; filed §8(b); Relay/Support.lean).** Let R be a relay packet that
   fits s, p : x → y a relay path, A ∈ D(I_x) and B ∈ D(I_y). If c_(I_x)(A)·⟦p⟧·c_(I_y)(B) ≠ 0, some
   pair (t, u) with t ∈ A and u ∈ B fits p. In particular, if ⟦p⟧ ≠ 0, some pair fits p and (4)
   bounds its delay. T1, given the general statement G3 below.
6. **(6), goodness of composites (3.10 (G3); filed §10; Relay/Fan/Good.lean).** If F, from I to J, is
   good with (N, l; lo, hi) and G, from J to K, is good with (N, l′; lo′, hi′), then F·G is good with
   (N, l + l′ + N; lo + lo′, hi + hi′). T1.
7. **(7), bounds for the recipes (4.12; filed §12; Relay/Layout.lean, structure Bounds; Relay/Bounds.lean,
   bounds_impl).** Let s = (a, b, H) be any range and n ∈ ℤ, and put
   c(N) = 10000·(⌊H/a⌋ + 1)·(N + 1)⁴. Then:
   - Res_n is good with (n⁺, c(n⁺); 0, 0);
   - Λ_n is good with (n⁺, c(n⁺); 0, H);
   - qᵒ_n and qⁿ_n are good with (n⁺, c(n⁺); 0, 3H);
   - iᵒ_n is good with (n⁺, c(n⁺); 0, 2H);
   - W°_n is good with ((n+1)⁺, c((n+1)⁺); a, 2H);
   - each Δ[t]_n, t ∈ {a, b, c, p}, is good with ((n+2)⁺, c((n+2)⁺); a, 6H).

   T1.
8. **(8), depth kills the diameter bound (6.15(d); filed §15(d); Relay/Gauge.lean, vanishing).** Let G
   be a gauge (range s, size bound m, prefix length k, kind low or far) and R a packet. Let x : T → X_I
   satisfy x·c_I(Bd(l, I)) = x (depth ≥ l), with |I| ≤ m. If H′ is real and
   l ≥ (⌊H′/a⌋₊ + 1)(m + 1), where the natural floor is 0 for negative arguments, then
   x·c_I(Sp(I, H′)) = 0. T1.
9. **(9), vanishing at depth (6.15(d); filed §15(d); Relay/Gauge.lean, vanish).** If moreover R fits s,
   |I| ≤ m and l ≥ (⌊H/a⌋ + 1)(m + 1), then x = 0. T1.

**General statements owned here** (final targets beside the headlines).

- **G1, separation (1.3(a)).** In a preadditive category, let u = Σ_(i∈S) e_i be a finite sum of
  endomorphisms of X. If f, g : W → X satisfy f·u = f, g·u = g and f·e_i = g·e_i for all i, then
  f = g. The dual holds for arrows out of X.
- **G2, Levi's lemma for paths (2.6).** In the path category of any quiver, if a·b = c·d then there is
  a path v with a = c·v and d = v·b, or with c = a·v and b = v·d. Mathlib has it only for lists
  (`List.append_eq_append_iff`). A short route:
  - split the longer first factor at the length of the shorter (`Quiver.Path.exists_eq_comp_of_le_length`);
  - identify the intermediate vertex (`Quiver.Path.vertices_comp_get_length_eq`);
  - cancel (`Quiver.Path.comp_inj'`).
- **G3, Fourier–Motzkin for difference constraints (2.8).** Let Γ be a nontrivial densely ordered
  abelian group, V a set, I ⊆ V finite and I′ ⊆ I. Let S ⊆ Γ^V lie in the Boolean algebra generated by
  the sets {x : x_i − x_j ≤ a}, i, j ∈ I, a ∈ Γ. Then the set of points that agree on I′ with some
  member of S lies in the corresponding Boolean algebra for I′. (5) uses the instance Γ = ℝ.
- **G4, linear algebra of paths (3.9).** Three statements:
  - (i) for a commutative semiring S, the S-linearization of a category: finitely supported S-valued
    functions on hom-sets, with composition extended bilinearly;
  - (ii) for a category enriched in commutative monoids, the category of finite families of objects,
    with matrices as arrows, entrywise addition and matrix multiplication;
  - (iii) in a category enriched in commutative monoids, the two-sided Peirce decomposition. For
    u = Σ e_i and v = Σ f_k finite sums of pairwise orthogonal idempotents, g ↦ (e_i·g·f_k) is an
    isomorphism from the arrows fixed by u on the left and v on the right onto the product of the
    corners, inverse to summation, taking composition to matrix multiplication.
- **G5, commuting projections (6.15).** Let e, f be commuting idempotent additive endomorphisms of an
  abelian group M. Then:
  - im e = Fix e, and Fix(e∘f) = Fix e ∩ Fix f;
  - e∘f = e gives Fix e ⊆ Fix f, and e∘f = 0 gives f = 0 on Fix e;
  - a map h with h∘e = e′∘h sends Fix e into Fix e′.

**Generality beyond the filing.**

- **G6, vertices in any linearly ordered type (Layers 1–2).** Headlines (1)–(5) hold verbatim for
  faces that are finite subsets of an arbitrary linearly ordered type V, with ties broken by the order
  of V and times V → ℝ. The routes use only:
  - `Prod.Lex.instLinearOrder` on ℝ ×ₗ V, `Finset.min'_insert` and `Set.exists_min_image`;
  - Tau Ceti's cube functor on `Finset ι`, which is stated for any ι.

  The filed forms are the instance V = ℕ and stay final targets. Layers 3–6 keep ℕ, because they use
  the initial segments [N], [n] and the prefix [k] of ℕ. One point for the design: the degenerate case
  at the end of filed §4 needs a vertex outside I, which every face of an infinite V has.
- **Not generalised.** Times stay real-valued. The recipes use the Archimedean floor d = ⌊H/a⌋ + 1,
  and the consumers work over ℝ. G3 already carries the Fourier–Motzkin step at its natural generality.

## Suppliers

**Mathlib** (each name found in the pinned source; report, "Library names"):

- `CategoryTheory.Preadditive`, `Preadditive.compHom`, `Preadditive.sum_comp`, `Preadditive.comp_sum`
  and `Preadditive.rightComp`; the last two are generated by `to_dual`;
- `Quiver.Path`, `Quiver.Path.length`, `Quiver.Path.comp`, `Quiver.Path.comp_inj'`,
  `Quiver.Path.exists_eq_comp_of_le_length` and `Quiver.Path.vertices_comp_get_length_eq`;
- `CategoryTheory.Paths`, `Paths.lift`, `Paths.liftNatTrans` and `NatTrans.naturality`;
- `CategoryTheory.RelCat` and `SetRel.mem_comp`;
- `CategoryTheory.Idempotents.Karoubi`;
- `CategoryTheory.Free` and `Free.lift`, for commutative rings only, so G4(i) is needed;
- `MonoidAlgebra`;
- `CategoryTheory.Mat_` and `Mat_.Hom.comp`, for preadditive categories only, so G4(ii) is needed;
- the Boolean algebra on the idempotents of a commutative ring (Algebra/Order/Ring/Idempotent.lean) and
  `BooleanSubalgebra.closure`;
- `CategoryTheory.Limits.isBinaryBilimitOfTotal`;
- `Multiset.card_product` and `Multiset.card_map`;
- `Prod.Lex.instLinearOrder` and `Prod.Lex.toLex_le_toLex`;
- `Set.exists_min_image` and `Finset.min'_insert` (the latter generated by `to_dual`);
- `Metric.diam_le_of_forall_dist_le_of_nonempty`;
- `AddMonoidHom.eqLocus` (the additive form of `MonoidHom.eqLocus`);
- `Function.Semiconj.mapsTo_fixedPoints` and `Function.inter_subset_fixedPoints_comp`;
- `CategoryTheory.Limits.IsZero.iff_id_eq_zero`;
- `Nat.floor` and `Nat.le_floor`;
- `Finset.range` and `Finset.card_range`;
- Lean core `List.append_eq_append_iff`.

**Tau Ceti:**

- `Set.PairwiseDisjoint.map_finset_sup`, for finite disjoint additivity of Boolean actions;
- `CategoryTheory.Functor.ofCubeEdges` with `Functor.ofCubeEdges_map_of_covBy`,
  `CategoryTheory.NatTrans.ofCubeEdges` (the filed `NatTrans.ofCovBy` is its general form) and
  `CategoryTheory.Functor.ext_of_covBy`, for 1.3(h);
- `CompleteOrthogonalIdempotents.isInternal_cornerSubmodule`: the ring case of G4(iii), comparison only;
- `TauCeti.fixedSubgroup_inf_fixedSubgroup_le_fixedSubgroup_comp`, which the filing cites for G5. It is
  stated for endomorphisms `G →* G` of a multiplicative group and has no additive form. For G5 cite
  Mathlib `Function.inter_subset_fixedPoints_comp`, or pass through `Multiplicative` (report, "Doubts").

**Roadmaps.** No filed text asks any supplier for an addition; every general statement is stated here.

- **PairedComplexesAndTheCapacityDeterminant** (board design #50412, submitted; not on main or in the
  merge order). Cite it by its design ids, which renumber its filed sections:
  - "Notation and conventions" → its Conventions (Lanes and tags; Block data, with the four
    differential identities (D1)–(D4) and the basic blocks β_R; Biproduct data and matrices; Biproduct
    choices);
  - filed §1(a)–(c) → 1.1–1.5 (this part needs 1.1, binary biproduct data and 2×2 matrices);
  - filed §2(a)–(c) → 2.1 (block data, intertwiners; every lanewise family intertwines β with β);
  - filed §3(a) → 2.4 (the assembled operator d_j).

  The filing also lists that roadmap's filed §5(a), which is 3.1(a) and 3.2 there (limits computed
  lane by lane). No section of this part uses it, so the design should drop it or name the use. Used
  in 4.11(e) (tags) and 5.13.
- **PlacedFormatsAndFrequencyMeasuresPartII §8** (board target #50379, claimed, not yet triaged; filed
  numbering). It states finitely additive idempotent-valued measures on a Boolean algebra with values
  in a ring with 1. A Boolean action of D(I) on X is such a measure with values in the corner ring
  u·End(X)·u, whose identity is u. §8(a) there gives the homomorphism form used here. Used in 1.1–1.3,
  2.7, 2.8 and 6.15.
  - The id may change when that target is designed; re-check it then.
  - If that part lands after this one in the merge order, what this part uses (meet = product,
    complement = u − c, finite disjoint additivity) follows from Mathlib's Boolean algebra on
    idempotents and Tau Ceti `Set.PairwiseDisjoint.map_finset_sup` alone.
  - ProjectionValuedMeasuresOnRankedRings 2.2 and 3.4(a) (board design) treat countably additive
    measures on measurable spaces in ranked rings. That is a different object: comparison only.
- **SaturationAndQuantifierElimination §3.2** (on main): quantifier elimination for divisible ordered
  abelian groups. It is the nearest roadmap to G3 only. G3 is the sharper statement that projections
  of difference-constraint sets are again difference-constraint sets, with density and no divisibility.
  ConvexAnalysisAndDuality §1.5 (at the head of open PR #8982) is Fourier–Motzkin elimination for
  polyhedra (weak inequalities in real vector spaces): related, with no strict inequalities and no
  Boolean combinations. No addition is requested.
- **EnrichedCategories** (on main): the nearest roadmap to G4 only. Its Layer 7.1 treats V-graphs and
  free V-categories, and 8.1.3 modules over a commutative ring. It has no categories enriched in
  commutative monoids with matrices, no semiring linearization and no Peirce decomposition. No
  addition is requested.

**Merge order.** This part must follow PairedComplexesAndTheCapacityDeterminant, and, if it cites it
as a supplier, PlacedFormatsAndFrequencyMeasuresPartII. Its consumers follow it.

## Consumers

Named by the filing. None is on main, in an open roadmap pull request or on the board yet:

- FaceCompletionAndRecurrenceOnRootWindowsPartIV: by the filing, it proves the block laws 5.13(c) for
  every packet that fits s from this part's constructions (the collection's proof is
  BSD/P4/Relay/Packet/BlockProof.lean, which is outside this part);
- FaceCompletionAndRecurrenceOnRootWindowsPartII, PartIII, PartV and PartVI;
- LongRecurrenceAndLayerProjectionPartIII and PartVI;
- StarWindowsAndRibbonCostsPartII;
- possibly RelayPathsAndTimeProjectionsPartII;
- the end goal, LeadingTermsOfLFunctionsOfAbelianVarieties.

The filing counts 12 consumer parts in the family. Outside it, G2–G5 serve any roadmap that needs path
categories, semiring-linear categories or commuting projections.

## Sources

- **OAI26lib**: the collection's formal library, openai/math at commit a2bbc6f, Apache-2.0, fetched
  through the sources service as author-page text and recorded in `sources.toml`. Keyed by
  BSD/P4/Relay/Defs.lean. The following files were read at the same commit, and none has a sorry, an
  admit or an axiom; their filed locators are line spans of these files:
  - Basic, Attach, Path, Support, Recipe, Fan/Evaluations, Fan/Good, Layout, Bounds and Gauge (under
    BSD/P4/Relay);
  - BSD/P4/Word and BSD/P4/Sector.
- **OAI26SAC3**: the manuscript S3, *Synthetic arithmetic cohomology III. Periods, heights and
  regulators* (OpenAI, December 25, 2026 edition, openai/math, Apache-2.0), author-page, certified. It
  is cited only in the comparison section, by printed page:
  - §45 opens on p. 309;
  - §45.1, Definition 45.1, Definition 45.2 and Lemma 45.3 are on p. 309, and the proof of Lemma 45.3
    continues on p. 310;
  - §45.2, Definition 45.4 and Theorem 45.5 are on p. 310.

  The filed "l." numbers are lines of another text extraction. The roadmap should cite printed
  numbers and pages only.
- The pinned Mathlib and Tau Ceti, by declaration.
- The general statements G1–G5 are elementary and their routes are written in the filing. A design that
  wants a textbook citation may add one; none is required.

Nothing is missing, so no `needs-references.toml` request was written.

## Risks

- **Suppliers not yet merged.**
  - PairedComplexesAndTheCapacityDeterminant is a submitted design, and its ids may move in its fix
    rounds.
  - PlacedFormatsAndFrequencyMeasuresPartII is only a claimed target. Its §8 may be renumbered, or it
    may land later than this part.

  Both affect only citations. The fallback for §8 is given under Suppliers.
- **New categorical foundations.** G4 needs categories enriched in commutative monoids (hom-monoids with
  biadditive composition). Mathlib's `Preadditive` and `Mat_` require groups, and `CategoryTheory.Free`
  requires a commutative ring. All three statements are elementary, but their Lean form (a class, or
  `EnrichedCategory AddCommMonCat`) is new and must be chosen with care. The ℕ[C₂]-coefficients are
  what keep every occurrence of a path for the term counts of 3.10; replacing them by ℤ would lose
  (G1)–(G3).
- **Fourier–Motzkin with strict inequalities.** G3 must handle strict and weak bounds, one-sided
  systems and constant tests. The filed route is the standard disjunctive-normal-form pairing. It is
  elementary but long in Lean.
- **Length.** There are 15 dense sections with exact constants, as in (7): cost 10000·d·(N+1)⁴ and the
  chain (E1)–(E5) of intermediate bounds. The constants were checked against Relay/Layout.lean and
  Relay/Bounds.lean (report). A design that re-derives them must keep every side inequality.
- **What is not claimed.** The block laws of 5.13(c) are only conditions here. The deformation
  retraction of S3 Theorem 45.5 is not a statement of this part. Consumers must take both from
  FaceCompletionAndRecurrenceOnRootWindowsPartIV.
- **Sources.** Both are legal (Apache-2.0, the authors' own repository), machine-written and not
  refereed. No statement rests on the manuscript.
