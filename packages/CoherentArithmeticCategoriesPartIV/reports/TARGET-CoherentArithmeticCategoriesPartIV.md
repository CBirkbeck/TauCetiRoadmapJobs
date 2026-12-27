# Triage report: TARGET-CoherentArithmeticCategoriesPartIV (board issue #45715)

**Verdict: `part-ii`.** Name CoherentArithmeticCategoriesPartIV. Base CoherentArithmeticCategories (Part I, board
target #45712, claimed, no triage file yet). No references request: both sources are legal and fetched.

## What was read

- The whole filed text (`packages/CoherentArithmeticCategoriesPartIV/filed.md`): Scope, statuses, "Owned
  elsewhere", Notation, and §§1–5 with every Route, Compare, Needs and Source paragraph; Why; Known sources;
  licence.
- The sibling issues of the family, as data: Part I #45712, Part II #45713, Part III #45714, Part V #45716.
- Every other open board issue whose body names CoherentArithmeticCategories (a search of the board repository's
  open issues): PlacesAndFreshTilts #45870 and #45871, RecordingOnMatchedPairs #46392 and #46393.
- Searches of the open issues for the objects ("pinch projector", "homogeneous cuts", "lawful chart", "stable
  stack", "tight arrow", "frames shell"). They found only the family's own issues, plus two unrelated hits for
  "stable stack" (#38464, #46660, which use the words in other senses).
- The neighbours' issues: TensorCompatibleDegreeExtensions #46285 and #46373, OppositeLengthCategories #45683,
  PositivePrimitiveCategoriesOfDiagrams #46074, TensorAbelianEnvelopesPartVIII #46113.
- The triage briefs (`target.md`) and filed texts of every cited supplier:
  - AbelianCategoriesWithLength and AbelianCategoriesWithLengthPartII;
  - SlopeLawsAndMaximisersPartII;
  - TensorAbelianEnvelopes and its Parts III, V and VII.
- The README of ContinuousRankLatticesAndFiltrationsPartIII at its open pull request #7443 (`roadmaps show`), §§2.1
  and 2.2.
- The committed triage of CoherentArithmeticCategoriesPartII (board commit 4872cf894), for the family's
  conventions.

## Searches (duplication and ownership)

- **Main and the open roadmap pull requests** (`roadmaps grep`, README only):
  - "echelon": only reduced row echelon forms of matrices, which are other objects. The hits are
    ClassicalArithmeticCompletion §3.19, HeightsRationalPointsAndObstructionsPartII, NilpotentLieHeightsAndFiltrations
    §1.5 and DeligneSkeinRecognitionAndDeformations, plus "échelonnage" root systems in ReductiveGroupsPartII.
  - "pinch": topology and group theory only.
  - "homogeneous (cut|subobject|submodule)": graded modules only (AffineMorseLefschetz, CrossedModuleHomotopyStateSums).
  - "commuting (idempotent|projector|projection)s": KloostermanMomentsAndPotentialAutomorphy (Hecke idempotents),
    TypeCotype §6.1 (Walsh projections), AmenableTracesOnCStarAlgebras and AutomorphicGaloisRepresentationsPartII.
    None is a retraction of a lattice of subobjects.
  - "pole degree": PrincipalPartsOfVectorValuedModularForms and RelativeFarguesFontainePartII (pole orders of
    functions), which are other objects.
  - "lawful chart|degree chart": one unrelated hit (FunctionFieldArithmeticPartII, "high-degree chart").
  - "CoherentArithmeticCategories" (fixed string, README and Lean): no match on main or in any open pull request.
- **The nearest roadmaps, read where they stand** (comparisons only, as filed):
  - SlopesOfHermitianVectorBundles (main, inside RiemannHypothesisForDirichletLFunctions):
    - §1.4(ii), (iii): degree bounds along a linear map, with rank times height in the part of the pole;
    - §1.7: the degree of a tensor product, of the form of 4.5(f);
    - §2.6: orthogonal idempotents, the classical neighbour of 4.5(a).
  - SchubertGeometry §1.3 (main): type-A ranks and pivots, the neighbour of the module form of the echelon.
  - ContinuousRankLatticesAndFiltrationsPartIII §2.2(h) (PR #7443): exactly the rd clause of filed §1(d).
- **The board.** No open target or design plans charts, the graph-degree calculus, slices of charts, stable
  stacks, or the echelon. Details:
  - CoherentArithmeticCategoriesPartV (#45716) and RecordingOnMatchedPairs I/II (#46392, #46393) are consumers.
  - TensorAbelianEnvelopesPartVII (#47239) is the supplier of stacks. Its brief names this part as a consumer of
    its 2.1.
  - TensorCompatibleDegreeExtensions (#46285): carpets attach abstract rank lattices (with seeds,
    AbelianCategoriesWithLength Part III) to the objects of a small strict symmetric monoidal additive category,
    with one degree per object. Its (2.9) calls an arrow integral when its graph is regular with degree at least
    the total degree of the source. Its (3.9) gives regularity through the graph. The theme is the same, but the
    structure is different: no frames, no shell, no additive category with cuts, no poles, slices, stacks or
    echelon. Its goal is the extension theorem, M3 Theorem 5.39, not the envelope, M3 Proposition 5.32. Not a merge;
    a comparison (brief C10).
  - TensorAbelianEnvelopesPartVIII (#46113), §4, "Known facts on finite biproducts": its (b) states
    pr_i(box U) = U_i ∩ M(X_i) and "W ≤ box U iff pr_i W ≤ U_i" for W ≤ M(T). Filed §1(a) states the same two
    facts. Its (e) states that the tensor product of two biproducts is a biproduct over ι × κ, which filed §5(f)
    uses. A shared clause, not a shared theory (brief C9, C11).
  - SlopeLawsAndMaximisersPartII (#47117): degrees on one lattice. Its C7 already names this part as the user of
    the pair form of degrees.
  - OppositeLengthCategories, PositivePrimitiveCategoriesOfDiagrams, PlacesAndFreshTilts: other objects.
- **Pinned Mathlib and Tau Ceti** (grep of declarations and module docstrings):
  - Mathlib `Submodule.IsHomogeneous` (RingTheory/GradedAlgebra/Homogeneous/Submodule.lean:52, as filed): the
    definition and its membership criterion. A comparison.
  - Mathlib `Module.End.invtSubmodule` (Algebra/Module/Submodule/Invariant.lean): the sublattice of submodules
    invariant under an endomorphism. It is the module form of the invariant cuts of G1. No retraction onto it exists
    in Mathlib.
  - Mathlib `IsIdempotentElem`, with `IsIdempotentElem.mul_of_commute` and `LinearMap.isProj_iff_isIdempotentElem`:
    projectors, with no pinch.
  - Mathlib `Matrix.IsReducedRowEchelon` (LinearAlgebra/Matrix/Echelon/Basic.lean:85),
    `CategoryTheory.Abelian.hasFiniteBiproducts` (CategoryTheory/Abelian/Basic.lean:274) and
    `CategoryTheory.Idempotents.isIdempotentComplete_of_abelian` (CategoryTheory/Idempotents/Basic.lean:115). The
    filed locators are exact.
  - Mathlib biproducts: `CategoryTheory.Limits.Bicone`, `CategoryTheory.Limits.isBilimitOfTotal`,
    `CategoryTheory.Limits.biproduct.total`, `CategoryTheory.Limits.biprod.braiding`,
    `CategoryTheory.Limits.biprod.associator`, `CategoryTheory.Limits.limitBiconeOfUnique`,
    `CategoryTheory.Limits.BinaryBicone.toBiconeIsBilimit`, `CategoryTheory.Limits.biproductBiproductIso`,
    `CategoryTheory.leftDistributor`, `CategoryTheory.rightDistributor`. They give the setting and the comparisons
    of C5 and C11.
  - Tau Ceti `Module.Basis.flagPivots` (TauCeti/LinearAlgebra/Basis/Flag.lean:139) and `Module.Basis.flagEchelon`
    (Flag.lean:367): as filed. `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean).
  - No declaration in either library is a family of degrees on subobjects indexed by frames, a pole of an arrow by
    the degree of its graph, or a pinch or echelon of subobjects. "pinch" and "echelon" in Tau Ceti occur only in
    algebraic geometry (Ferrand pinching), knot theory and Schubert cells.
- `roadmaps overlaps CoherentArithmeticCategoriesPartIV`: "no roadmap … on main or in an open roadmap pull
  request". The name is free. On the board it is only this job's package.
- None of the names used is on the worker's never-cite list (checked against dropped-names.txt).
- No Lean was run: this brief names no Lean command. The library names were checked by reading the pinned sources.

## Why `part-ii`, and not merge or duplicate

- **Not a duplicate.** No owner exists (above).
- **Not a merge.**
  - Part V is the consumer and is filed separately; Parts I–III plan other statements.
  - TensorCompatibleDegreeExtensions shares a theme but not the structure.
  - TensorAbelianEnvelopesPartVIII shares three clauses about finite biproducts. That is handled by citation order
    (C9, C11), not by merging.
- **Part II.** The filing is "Part IV of the roadmap CoherentArithmeticCategories". The board convention for later
  parts of a filed family is `part-ii` on the family's Part I. The brief records that, as filed, nothing is taken
  from Parts I–III. Part V uses this part to build a strict coherent arithmetic category of Part I, so the
  direction is the family's.

## Consumers (ids each issue cites; data)

- CoherentArithmeticCategoriesPartV #45716:
  - Part IV §1(c), (d), in its Scope;
  - §2, §2(e)(L4), §2(f), §2(j), §2(k);
  - §3(a), (b), (c), (d), (e), (f), (g);
  - §5(f), including its last clause;
  - §§2, 3, 5 and §§2–5.

  Its four "Part IV §1(1.x)" tokens belong to TensorAbelianEnvelopes Part IV, not to this part.
- RecordingOnMatchedPairs #46392 and RecordingOnMatchedPairsPartII #46393: "CoherentArithmeticCategories Part IV §1
  (projectors)" and "§1, Definitions". The projector along a complement is built in their own conventions, citing
  Cat/Projector.lean, not this part.
- CoherentArithmeticCategories #45712: its (1.8) points in prose to "Part IV §2(g)" (closed charts).

These fix the id scheme of brief C1: the minor id is the filed § number and the letters are kept. So §1 → 1.1,
§2 → 2.2, §3 → 2.3, §4 → 3.4, §5 → 4.5, and the new items are 1.6 and 4.7.

## Supplier contracts (each cited statement read where it stands)

- **AbelianCategoriesWithLength** (filed.md and brief):
  - §1(a): categories with cuts and chosen biproducts. §1(c): [subobjects], [quotients], [abelian]. §1(d): the
    lattice of all cuts.
  - §2(a)–(h): images and preimages. §2(c) gives f(U + U′) = f(U) + f(U′), also for finite sums.
  - §3(a): matrices. §3(b): boxes U ⊞ V = in₁(U) + in₂(V). §3(c): the graph criterion, Γ_f = im(id, f).
    §3(d): factorisation.
  - §4(a): charges, additive, with rank–nullity along every arrow, and rel ("gap" here). §4(d): lengths and rk; rd
    with its bounds from ContinuousRankLatticesAndFiltrationsPartIII.

  Its brief: "the minor id of each statement is the filed § letter".
- **AbelianCategoriesWithLengthPartII** (brief C3): the closing clause of filed §3 moves to its 1.1(i), with a
  pointer left in 3.3. Its consumers list names this part ("IV (#45715): the §3 closing clause").
- **SlopeLawsAndMaximisersPartII** (filed and brief):
  - filed §1(a): a degree D : L → ℝ ∪ {−∞};
  - §1(b): a degree law (R(D) closed under ⊓ and ⊔, ⊥ regular with D(⊥) = 0, supermodular), and normalised closed
    degrees;
  - §5(a): the slope law.

  Its C1 maps filed §1 → 1.1 and §5 → 3.5. Its C7 fixes the `WithBot ℝ` encoding and names this part. The degree
  law matches (L4) word for word.
- **TensorAbelianEnvelopes** (filed): (1.1) Tensor, (1.5) Biexact, (1.6) Rectangle, (1.11) crosses U ◇ V,
  (1.13) δ and δ′, (2.1) distributivity, (2.2) first rules, (3.12) ker(f ⊗ g) = ker f·M(Y) + M(X)·ker g. All are as
  the filing cites them.
- **TensorAbelianEnvelopesPartIII** (filed and brief). Its ids are frozen as k.n:
  - (1.1): the subquotient presentation, "called a slice in the other parts";
  - (1.2): pull and push. (1.4): standard presentations. (1.5): lo s ≤ pull_s V ≤ hi s, and pull_s(M(Q_s)) = hi s.
    (1.6): push∘pull. (1.10): validity of the standard ones;
  - (2.1)–(2.3): spanning arrows, the same subquotient, flattening. (2.7)–(2.12): images, kernels, one host, the
    equivalence, partial and chosen flattenings. (2.17): sums;
  - (3.4)–(3.6), (3.8): changing one object, tensor products of presentations and their ends;
  - (4.5): exchange and associativity of sums. (4.6): the shear.

  Its consumers list for this part omits 1.5, which filed §4(a) uses (noted in the brief).
- **TensorAbelianEnvelopesPartV** (brief): its 1.3 is the test for zero objects. The brief places it before this
  part.
- **TensorAbelianEnvelopesPartVII** (filed (2.1)–(2.5) and brief):
  - (2.1) defines biproducts over a finite set (total, inc_i, pr_i with the three relations), lifts, descents,
    diagonal and matrix arrows, boxes and comparisons;
  - (2.2) defines the canonical iterated binary sum.

  It does not define the one-term, two-term, disjoint-union, termwise, sigma or tensor stacks used by filed §5(d),
  (f). Hence brief C11. Its brief lists this part under (2.1).
- **ContinuousRankLatticesAndFiltrationsPartIII** (README at #7443):
  - §2.1 relative ranks;
  - §2.2(h): for a monotone f between lattices with isotone valuations and val′(f(a ⊔ b)) − val′(f(a ⊓ b)) ≤ rd(a, b),
    rd′(f a, f b) ≤ rd(a, b).

  For the echelon on [0, M(T)], val(echelon(a ⊔ b)) − val(echelon(a ⊓ b)) = rd(a, b) because the echelon keeps len.
  So the filed reading of the rd clause is right.

## Check of the filed mathematics (spot checks, all agree)

- **§1(b).** For a projector p, im p ∩ ker p = 0, and q(p(U)) + q(U ∩ ker p) = q(U) by rank–nullity. So
  q(pinch U) = q(U).
- **Transport.** If f∘p = q′∘f, then f(U ∩ ker p) ≤ ker q′ ∩ V and f(pU) = q′(fU) ≤ q′V.
- **§1(c).** After the pinch along e_i the cut is e_i-stable (p(pinch U) = p(U)). Later pinches along e_j keep
  e_i-stability by the transport clause with f = e_i, which needs only e_i∘e_j = e_j∘e_i. Invariance under every e_i
  with U ≤ M(T) gives homogeneity by §1(a). This is the observation behind G1. Orthogonality and Σ e_i = id are used
  only in §1(a).
- **§1(d), rel clause.** len(echelon U) = len U; echelon(U ∩ V) ≤ echelon U ∩ echelon V by monotonicity, and
  len(echelon(U ∩ V)) = len(U ∩ V) as U ∩ V ≤ M(T). So rel does not increase, with only U below M(T).
- **Order dependence.** In K ⊕ K the diagonal goes to K ⊕ 0 or to 0 ⊕ K according to the order (brief C8). This
  agrees with the filed module description at n = 2: F₀ = T and F₁ = X₂, giving e₁(Δ) + e₂(Δ ∩ X₂) = K ⊕ 0.
- **§3(a).** With I = M(η A) ⊞ 0: I ∩ X = in₁⁻¹(X) ⊞ 0 and I + X = M(η A) ⊞ pr₂(X) (X ≤ M by (L2)). Then (L4)–(L6)
  give the separation inequality.
- **§3(c).** The three inequalities of the route add up, and the cancellations (deg W, d(A), d(B), deg(W ∩ H)) give
  the fundamental inequality exactly as filed.
- **§3(f).** The zero arrow is tight (graph M(η A) ⊞ 0, ker M, im 0). For the converse of the shear,
  sh_f(M(η A) ⊞ 0) = Γ_f, so a match makes Γ_f regular with degree d(A).
- **§5(a).** (X + Y) ∩ ker p = Y by modularity, since X ∩ ker p ≤ im p ∩ ker p = 0, and p(X + Y) = X. The
  fundamental inequality with pole 0 and (L4) give additivity. The pinch formula then gives
  deg(pinch X) ≥ deg X, which is §5(b) one step at a time and G2.
- **§5(f).**
  - The cell formula from (B2) and (B3).
  - pole(f ⊗ id) = pole(f)·rk η(B), from (B2) with len Γ_f = rk η(A).
  - The defect formula: ker(f ⊗ g) = ker f·M + M·ker g is the cell at X₀ = ker f, Y₀ = ker g; im(f ⊗ g) = im f·im g
    by (B2); and len g = rk − len ker g. The result is (deg ker f + deg im f − d(A))·len g +
    len f·(deg ker g + deg im g − d(B)), as filed.
- No error was found. The statuses as filed are consistent with the routes. T2 items list the Lean's steps.

## Sources

- **OAI26RHE** (M3), fetched through the sources service (licence class author-page, the authors' repository at
  commit 25d68c0, sha256 295c550c…). The locators were checked in the extraction:
  - Definition 5.6 at OAI26RHE line 25013 (page marker 489 at line 24976). The paragraph on tensoring by a bundle
    follows the page-490 marker (line 25025, running head "490").
  - Definition 5.7 at line 25034 (p. 490).
  - Definition 5.30 at line 25521 (running head "499" at line 25482); it continues on p. 500.
  - Definition 5.31 at line 25534 and Proposition 5.32 at line 25540 (running head "500" at line 25529).
  - The proof of 5.32, lines 25554–25581, crosses to p. 501 (running head at line 25577). It contains the splitting
    of a cut against the first axis, the nonnegative pole degree, the triple-sum composition
    d(graph gf) ≥ d(graph f) + d(graph g) − d(B), additivity on direct sums, the shear for the identity, and prefix
    inclusions and suffix projections made integral by a shear.

  Every filed comparison is accurate. Printed pages equal the page positions.
- **OAI26lib**, keyed by Cat/Stack/Echelon.lean (sha256 bd0ec08d…). The extraction has a 4-line header, so
  filed line + 4 = extraction line.
  - The filed ranges were checked:
    - Echelon.lean 23 (pinch_mono, OAI26lib line 27), 130 (gap_echelon), 143 (echelon_preserves);
    - C09/Chart/Defs.lean 12 (Shell), 40 (Chart), 66 (Corr), 99 (Law), 121 (Full), 127 (Closed), 139 (Boxed),
      155 (Monoidal);
    - C09/Chart/Stack.lean 29 (finset_sup), 130 (le_echelon), 143 (deg_box), 402 (amp).
  - The other twelve files were fetched through the service for reading, without manifest entries, at the same
    commit. All 13 files have no `sorry`, `axiom` or `admit`.
  - The source library's echelon uses `Finset.univ.toList` through `Fintype.ofFinite`, the "one fixed order"
    (EchelonDefs.lean).
- No book or paper is cited. No text is missing; `needs-references.toml` is not written.

## Decisions recorded in the brief

- C1 ids. C2 citation table, with the bare form for the seven board-only suppliers and the signed form for
  ContinuousRankLatticesAndFiltrationsPartIII.
- C3 forward prose pointers.
- C4 terminology (rel and rd for gap and d₁; slice; stack; chart; frame).
- C5 encodings (AbelianCategoriesWithLength's C1 setting; stacks as Mathlib bicones summing to the identity;
  `WithBot ℝ` degrees; strict equalities kept; the echelon along an explicit enumeration).
- C6 acceptance test.
- G1 (1.6): commuting projectors, which also gives every enumeration.
- G2 (4.7): commuting integral projectors.
- C9 and C11: the TensorAbelianEnvelopesPartVIII overlap and the stack constructions. These are flagged here for
  that part's triage: its §4(b) box clauses and §4(e) tensor stacks are also used, or stated, by this part.

## Suspicious passages

None. No text read in issues, briefs or sources asked for any action outside this job.
