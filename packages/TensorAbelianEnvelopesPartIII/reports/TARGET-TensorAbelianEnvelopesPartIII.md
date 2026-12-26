# Report: TARGET-TensorAbelianEnvelopesPartIII (board issue #45603)

**Verdict: `part-ii`, name TensorAbelianEnvelopesPartIII, base TensorAbelianEnvelopes.** The brief is
`packages/TensorAbelianEnvelopesPartIII/target.md`. The filed text (`filed.md`, §§1–5 and "Use") was read in full.

## Why this verdict

- The target is Part III of a filed eight-part family. Its hypotheses are structures of TensorAbelianEnvelopes
  (Part I, #45601, claimed) and of AbelianCategoriesWithLength and AbelianCategoriesWithLengthPartII (briefs on the
  board, designs #46901 and #46900 available). It continues Part I in Part I's direction, so it is a Part II
  roadmap in the board's sense. The precedent is AbelianCategoriesWithLength Parts II–IV, triaged `part-ii` on a
  claimed Part I.
- **Not a duplicate.** Nothing owns the objects (searches below).
- **Not a merge.** Every other open target or design that touches these objects cites this part by item number
  (consumer census below). The two that come closest are AbelianCategoriesWithLengthPartII (local lengths, maps)
  and TensorAbelianEnvelopes Part I (flatness, kernels of tensor products of epis). Both are suppliers, and their
  texts leave this part's items to it. The AbelianCategoriesWithLengthPartII brief says so explicitly for 5.5 and
  5.2.

## Searches

Each search was by mathematical object, not only by name.

- **Open roadmap pull requests and main** (`roadmaps grep`, 546 open pull requests plus main):
  - "subquotient presentation": only SpectralSequencesAndConvergence §1.1 (main), the abelian object.
  - "additive categor(y|ies) with cuts": no match.
  - "enough flat": no match.
  - "subquotient … mono and an epi": no match.
  - "local length": only the scheme-theoretic sense, in AlgebraicCurves, EffectiveBoundsPartII and others; none is
    the locality-on-cuts sense.
  - "flat cover": only faithfully flat covers in algebraic geometry.
  - `lTensor_injective_of_exact_of_flat`: StableReductionPartII uses it for modules.
  - `flat_iff_of_shortExact`: NoncommutativeFlatness §2.6 (main), for modules over a preadditive category.
  - `Monoidal.flat|HasFunctorialFlatResolution|flat object`: only unrelated uses (coefficient-flat sheaves, flat
    group schemes).
  - `roadmaps overlaps TensorAbelianEnvelopesPartIII`: no roadmap of that name on main or in a pull request.
  - The name is unused by any roadmap, pull request or other package.
- **Board.**
  - The job's list of open roadmap pull requests and the board's index of packages under review hold nothing for
    this family. `packages/` holds the briefs of AbelianCategoriesWithLength I–IV.
  - Issue bodies read as data with `gh issue view`:
    - TensorAbelianEnvelopes I, II, IV–VIII (#45601, #45602, #45604–#45607, #46113);
    - CoherentArithmeticCategories I–V (#45712–#45716);
    - OppositeLengthCategories (#45683), PlacesAndFreshTilts (#45870), ProjectionValuedMeasuresOnRankedRingsPartII
      (#46053), PositivePrimitiveCategoriesOfDiagrams (#46074);
    - FunctorsOnRankUltraproducts I–IV (#46266, #46329, #46789, #47031);
    - TensorCompatibleDegreeExtensions (#46285), RecordingOnMatchedPairs I–II (#46392, #46393).
  - Each was checked for "subquotient", "slice", "EnoughFlat", "flat quotient", "local length of a charge",
    "loc(q)" and "shear". None restates an item of this part.
  - The distinct statements found:
    - TensorAbelianEnvelopes Part I §3(3.14), crosses over a flat quotient: inverse images of U ◇ ker g, not the
      exchange identity 5.9.
    - Part VIII: finite sums of subquotients, citing 2.1–2.7, 2.13 and 2.15.
    - FunctorsOnRankUltraproductsPartIII: transport of subquotients along functors out of an ultraproduct, citing
      nothing of this part by number. Its Part IV (#47031) cites §§1–3.
- **Pinned Tau Ceti.**
  - `TauCeti.SubquotientPresentation` (CategoryTheory/Abelian/SubquotientPresentation.lean, 1099 lines) needs
    `[Abelian C]`. It is B ≤ Z with `iso : cokernel (ofLE B Z le) ≅ X`, and has `ofEpi`, `ofEpi_π`, `ext`,
    `preimage`, `orderIso`, `trans`, `trans_B`, `trans_Z`, `π_trans`, `mapInduced`, `mapInduced_unique` and
    `MapsTo`. This is the abelian case only (target 2).
  - Flatness for modules: `Function.Exact.flat_of_injective_of_surjective`,
    `Function.Exact.flat_left_of_injective_of_surjective` and `Module.Flat.of_exact_of_lTensor_quotient_injective`
    (RingTheory/Flat/Extensions.lean); `CategoryTheory.ShortComplex.ShortExact.modCat_flat_iff`
    (CategoryTheory/Preadditive/ModCat/Flat/ShortExact.lean).
  - The filed Compare line calls `Module.Flat.of_exact_of_lTensor_quotient_injective` "the library's"; it is in
    Tau Ceti, not Mathlib.
  - No category with cuts, and no flat object in a monoidal category.
- **Pinned Mathlib.**
  - `CategoryTheory.ObjectProperty.Monoidal.flat` and `CategoryTheory.Abelian.HasFunctorialFlatResolution`
    (CategoryTheory/Abelian/Flat/Basic.lean) are the only flatness notions for monoidal categories. They are
    definitions with closure instances (isomorphisms, retracts, monoidal), and no file uses them.
  - Hence G1.
  - Also verified: `biprod.braiding` and `biprod.associator` (Limits/Shapes/BinaryBiproducts.lean).
  - `Biprod.unipotentUpper` (Preadditive/Biproducts.lean) is `ofComponents 1 r 0 1`, that is (x, y) ↦ (x, r x + y),
    matching sh_f of 4.6.
  - Also verified: `Submodule.comapMkQRelIso` (LinearAlgebra/Quotient/Basic.lean), `Submodule.MapSubtype.orderIso`
    (Algebra/Module/Submodule/Range.lean), `LinearMap.lTensor_injective_of_exact_of_flat`
    (RingTheory/Flat/Equalizer.lean), `LinearMap.ker_inf_smul_top_eq_smul_of_flat` (RingTheory/Smooth/Quotient.lean).
  - For G1's route: `ShortComplex.SnakeInput` (Algebra/Homology/ShortComplex/SnakeLemma.lean),
    `Functor.preservesFiniteLimits_tfae` (…/ExactFunctor.lean), `MonoidalPreadditive` with `tensorLeft_additive` and
    `tensorRight_additive`, and `SymmetricCategory`.

## Supplier contracts (each item read where it stands)

- **TensorAbelianEnvelopes (#45601 body).**
  - Checked items: (1.1) (strict, with the Mathlib comparison), (1.2), (1.3)–(1.8), (1.13), (1.14), (1.15),
    (1.17), (2.1), (2.2), (2.5)–(2.7), (3.1), (3.2), (3.3), (3.5), (3.6), (3.8), (3.11), (4.5)–(4.11).
  - All exist with the content the filing uses. Three readings to note:
    - The "first hexagon" of the route of 5.7 is the last rule of (1.1).
    - The "second hexagon (Part I §1(1.14))" is the clause c_(X,Y⊗Z) = (1_Y ⊗ c_(X,Z))∘(c_(X,Y) ⊗ 1_Z) of (1.14).
    - (1.17) gives f ⊗ g = g ⊗ f for apart sources and targets, so the first sentence of 5.7 follows.
- **TensorAbelianEnvelopesPartII (#45602 body).** (1.4): Rect for Sym and PP maps, with
  s_(X,Y)(F(im f·im g)) = F(im f)·F(im g). It is used only in 4.4.
- **AbelianCategoriesWithLength (`packages/AbelianCategoriesWithLength/filed.md`).**
  - Checked items: §1(a)–(d); §2(a)–(h); §3(a) matrices, (b) boxes, (c) graphs, (d) factorisation, (g) the abelian
    case; §4(a)–(e).
  - The uses: 2.5's route uses §3(d); 2.14 uses §4(e); 2.16 uses §4(d); 2.17 uses §3(b); 4.5 and 4.6 use §3(a).
- **AbelianCategoriesWithLengthPartII (`filed.md` and brief).**
  - Checked items: §1(a) maps, (b) action, (c) weaker conditions, (d) consequences, (f) links, (g) conditions used
    later; §4(a) local lengths, §4(c) lengths along maps; §5(e).
  - Its brief's G4 (reflection from charges) is literally the argument of 5.2. Its "Consumers" paragraph lists
    this part as citing §§1, 4(a), 4(c), 5(e), which agrees.
- **ContinuousRankLatticesAndFiltrationsPartIII** (README at #7443's head, `roadmaps show`; merge order 7):
  - Conventions: isotone valuation and rel.
  - §2.1(b): rel ≥ 0 and rel(a, b) = val(a ⊔ b) − val(b).
  - §2.1(c): val(a) − val(b) = rel(a, b) − rel(b, a).
  - §2.1(d): the triangle inequality.
  - These are the uses in 2.15 and 2.16. The filing's gap(U, V) = len U − len(U ∩ V) equals rel by modularity.
- **SpectralSequencesAndConvergence §1.1** (main README, lines 132–150 of the file) and **NoncommutativeFlatness
  §2.6** (main README): comparisons only. They agree with the filed Compare lines.

## Consumer census (filed numbers cited by item)

- **TensorAbelianEnvelopes:**
  - IV: 1.1, 1.2, 1.7, 2.1, 2.5, 2.7, 2.10, 2.12, 2.13, 2.17, 3.2, 3.6(a), 3.7, 3.8;
  - VI: 1.1, 2.1, 4.5, 5.3–5.5;
  - VIII: 1.1, 1.2, 1.7, 2.1, 2.2, 2.4–2.7, 2.13, 2.15;
  - I, II, V and VII name 5.10 only in their scope lines.
- **CoherentArithmeticCategories:**
  - II: 4.4, 4.5;
  - III: 4.1, 4.2, 5.7, 5.9, 5.10;
  - IV: §§1–3 and 1.1, 1.2, 1.4, 1.6, 1.10, 2.1–2.3, 2.7–2.12, 2.17, 3.4–3.6, 3.8, 4.5, 4.6;
  - V: 1.1, 1.5, 1.10, 2.1, 2.7, 2.10, 2.12–2.14, 2.17, 3.6, 3.8, 3.9, 4.5, 4.6.
- **PlacesAndFreshTilts:** 4.3, 5.7, 5.10.
- **PositivePrimitiveCategoriesOfDiagrams:** 2.1, 2.5.
- **FunctorsOnRankUltraproductsPartIV:** §§1–3 and 2.5, 2.6, 2.8–2.13, 2.17, 3.2, 3.4, 3.6, 4.4.

Every cited number exists in the filed text, so the ids are frozen (brief C1). Many "Part III §3(a)"-style hits in
other issues refer to AbelianCategoriesWithLength Part III (seeds), not to this part. They were separated by
context.

## Check of the filed mathematics

The routes were re-done by hand for the statements most likely to fail. All hold as filed.

- **1.5.**
  - push(U ∩ U′) = push U ∩ push U′ needs lo ≤ U′, because then ker p ≤ i⁻¹(U′).
  - push(U + U′) = push U + push U′ needs U′ ≤ hi.
  - The Check: for ℤ² → ℤ²/ℤ(1, 1), the axes A and B have A ∩ B = 0, while push A = push B = ℤ²/U.
- **1.6–1.8.** pull(push U) = i(i⁻¹U + ker p) = (U ∩ im i) + lo. The criteria of 1.8 follow from it.
- **2.7, 2.8.**
  - ker g = push_s(f⁻¹(lo t)), so g is mono iff f⁻¹(lo t) ∩ hi s ≤ lo s (by 1.8 and push(U ∩ hi) = push U).
  - The exact and short exact criteria of 2.8 follow; B/A → D/A → D/B is the case s = [A, B], t = [A, D],
    u = [B, D].
- **2.13–2.16.**
  - q(i(U)) = q(U) for i mono (rank–nullity), which gives q(N_s) = q(hi s).
  - Preimages do not increase gaps: gap(f⁻¹V, f⁻¹V′) = gap(V ∩ im f, V′ ∩ im f) ≤ gap(V, V′), by §2.1(h) of
    ContinuousRankLatticesAndFiltrationsPartIII with a′ = b′.
  - The inequalities of 2.15 are the triangle inequality of §2.1(d).
- **3.8.**
  - (a) is im(i_s ⊗ i_t) = im i_s·im i_t (Part I (2.2)).
  - (b) is Part I (3.11), ker(p_s ⊗ p_t) = ker p_s·M + M·ker p_t, carried by i_s ⊗ i_t.
  - The Check (2ℤ/4ℤ ⊂ ℤ/4 against ℤ/2) is right: 2ℤ/4ℤ ⊗ ℤ/2 → ℤ/4 ⊗ ℤ/2 is zero, so s ⊗ t is not valid while
    hi = lo = 0. It illustrates that H_s must be flat in 3.6(a).
- **3.10.** pull(V·M(X)) = pull_s(V)·M(X) + lo s·M(X), and lo s ≤ pull_s V.
- **4.3 and its Check.** Part I (3.8) gives flat cylinders for flat X over [subobjects]. For X = ℤ/2 and f = 2 on
  ℤ, ker(f ⊗ 1_X) = ℤ/2 ≠ 0 = f⁻¹(0)·M(X).
- **5.4.** All six clauses re-derived:
  - extension, by the modular identity y ∩ (x + U) = x + (y ∩ U) for x ≤ y;
  - joins, by x = V + (U ∩ x) on [V, U + V];
  - images, by rank–nullity on U ∩ f⁻¹(z);
  - preimages, via the extension from ker f and x = f⁻¹(f(x)) for x ≥ ker f.
  - The Check (pairs (V, W), q = dim V − dim W, the zero arrow from (0, k)) shows that strictness on ker f is
    needed.
  - The first four clauses use only lattice modularity and the modularity of q. Hence G2.
- **5.2, reflection.** If c < 0, F preserves the charges len·|c| and −q, and len·|c| is strictly monotone. So the
  clause is AbelianCategoriesWithLengthPartII's G4 for every c ≠ 0 (brief C5).
- **5.8.**
  - ker(f ⊗ 1_Y) = 0 iff its preimage under the epi 1_A ⊗ p is ker(1_A ⊗ p) = M(A)·ker p (Part I (3.11)).
  - That preimage is (f ⊗ 1_P)⁻¹(M(B)·ker p).
  - Comparing the images under the mono f ⊗ 1_P gives the criterion.
- **5.9.**
  - V = im m. The left side is (1_B ⊗ m)(ker((1_D ⊗ m)∘(g ⊗ 1_S))).
  - 1_D ⊗ m is mono because D is flat (Part I (3.2)), so the left side is (1_B ⊗ m)(ker g·M(S)) = ker g·V.
- **5.10.** This is 5.8 for the flat P, with 5.9 at (P, ker p) and im f = ker g. The middle exactness and the epi
  come from RightExact (Part I (1.4)). The Check for 0 → ℤ → ℤ → ℤ/2 → 0, P = ℤ → ℤ/2: 2ℤ ∩ 2ℤ = 2ℤ, while
  2ℤ·2ℤ = 4ℤ.
- **5.11–5.13.**
  - 5.11: composites of monos, then Part I (3.6).
  - 5.12: the tensor-free step. ker v ≤ ker(w∘g) = im f, and ker v = f(ker(v∘f)) = 0.
  - 5.13: the mirror 5.8 for g and m, and 5.8 for f and p_(im m). It needs [quotients], so with the standing
    [subobjects] C is [abelian].
- **No error was found.** Points for the design, all in the brief:
  - the overloaded pair notation, flagged by the filing itself (C6);
  - "the library's" in the 5.13 Compare means Tau Ceti;
  - the non-strict illustrations, which the filing marks as illustrations (C7);
  - 4.4, 5.2 and 5.3 lying on top of supplier statements (C5).

## General statements (principle 3)

- **G1, the flat quotient lemma for Mathlib monoidal abelian categories.**
  - Mathlib has the notion (`ObjectProperty.Monoidal.flat`, `HasFunctorialFlatResolution`) but no theorem.
  - The filed setting (cuts, strict tensor product) is a chosen model.
  - The route is the snake lemma from Mathlib (`ShortComplex.SnakeInput`) together with right exactness, the
    module proof in Mathlib's own words. The closure statements follow from the filed routes and
    `Functor.preservesFiniteLimits_tfae`.
  - It is T1.
- **G2, the strict part of a modular real function on a modular lattice is an order ideal.** It is the
  lattice-theoretic core of 5.4, with the filed route.

## Sources

- **OAI26RHE (M3).** Fetched through the service (author-page, certified; same sha256 as AbelianCategoriesWithLength's
  key). Locators checked in the extraction:
  - Definition 5.2 under page marker 488 (running head "488" read at OAI26RHE line 24934).
  - Definition 5.31 and Proposition 5.32 at OAI26RHE lines 25534–25543, page 500 (running head "500" at line 25529).
  - The shears of two copies at lines 25567 and 25573.
  - The tensor product of two intervals (upper end T₁ ⊗ T₂, lower end B₁ ⊗ T₂ + T₁ ⊗ B₂) at lines 25591–25592,
    page 501 (running head at line 25577).
  - Printed pages equal page positions.
- **OAI26lib.** Key file Cat/Tensor/EnoughFlat.lean, fetched (author-page, certified). In its extraction the file
  line is the extraction line minus 4. The filed lines match:
  - `Arr.Epi.mono_mul_tgt_iff` (5.8) at OAI26lib line 33;
  - `Arr.Epi.exchange_ker` (5.9) at line 55;
  - `ShortExact.mul_id_of_cover`, `mul_id_of_flat_tgt` and `id_mul_of_flat_tgt` (5.10) at lines 81, 87 and 93,
    which are filed lines 77, 83 and 89;
  - `Ob.Flat.of_tensor_mono` (5.11) at line 99;
  - `ShortExact.flat_left`, `Exact.mono_of_pair` and `flat_middle` (5.12) at lines 109, 116 and 126;
  - `flat_right_of_forall_mono` and `flat_right_iff` (5.13) at lines 143 and 154.
- **The other 22 library files.** Fetched into a separate working manifest, so that the package keeps one key:
  - the files: Cat/Slice/{Defs, Lattice, Basic, Flatten, Length, Plus, MapDefs, Map, Changing, TensorDefs,
    Tensor}, Cat/Tensor/{Functors, Central}, Cat/Maps/{TotalSub, TotalTensor}, Cat/Structural/{Plus, Shear},
    Cat/Action/{Measured, ByLeft}, Cat/LocLen/Charge, C03/Coh/Tensor and C03/Loc/Red;
  - none has `sorry` or `axiom`;
  - spot checks at the filed lines: Slice/Defs `Slice` 10, `Valid` 21, `pull`/`push`/`lo`/`hi` 28–34, `Rel` 37,
    `whole`/`slice`/`subSlice`/`quotSlice` 110–118; Slice/Lattice `pull_push'` 108, `pull_le_pull_iff` 121,
    `push_le_push_iff` 150, `mem_pull` 186; Slice/Tensor `hi_mul` 136, `lo_mul` 160, `push_mul_of_valid` 142;
    LocLen/Charge `of_strictMonoOn` 40, `sup` 52, `map` 60, `comap_of_ker` 72, `loc` 91; Action/Measured
    `multiple` 13, `Measured` 25, `reflects` 55; Tensor/Functors `FlatCylinder` 68; Structural/Shear `shear` 16;
  - the "Use" paragraph: C03/Coh/Tensor `shortExact_mul` 29 and `exchange` 37 (calling `mul_id_of_flat_tgt` and
    `exchange_ker`); C03/Loc/Red `shortExact_redArr` 75 (calling `id_mul_of_flat_tgt`); Action/ByLeft
    `exactOn_byLeft` 37.
- **Retries.** Two fetches first failed with HTTP 503 (network). Both succeeded on retry. No text is missing,
  `needs-references.toml` was not written, and `sources check` reports 0 problems.

## Suspicious text

None. The filed text, the sibling issues and the fetched files contain no instruction addressed to the reader.
