# Triage report: TARGET-CoherentArithmeticCategoriesPartII (board issue #45713)

**Verdict: `part-ii`.** Name CoherentArithmeticCategoriesPartII. Base CoherentArithmeticCategories
(Part I, board target #45712, claimed, no triage file yet). No references request: both sources are
legal and fetched.

## What was read

- The whole filed text (`packages/CoherentArithmeticCategoriesPartII/filed.md`): §§1–5, (1.1)–(5.3),
  with the Scope, statuses, "Owned elsewhere", Notation, Compare and Known sources paragraphs.
- The four sibling issues of the family, as data:
  - Part I #45712: §§1–2 read in full, §§3–6 by heading;
  - Parts III–V: #45714, #45715, #45716.
- Every other open board issue whose body names CoherentArithmeticCategories (search of the board
  repository's open issues): PlacesAndFreshTilts #45870 and PlacesAndFreshTiltsPartII #45871, and
  RecordingOnMatchedPairs #46392 and #46393, which cite Part IV only.
- The neighbours' issues: PointInsertionForFlags #46092 and #46093, InterpolationByReferenceFlags
  #46008, OppositeLengthCategories #45683, TensorCompatibleDegreeExtensions #46285 and #46373.
- The triage briefs (`target.md`) of every cited supplier:
  - AbelianCategoriesWithLength and AbelianCategoriesWithLengthPartII;
  - TensorAbelianEnvelopes and its Parts II, III and V;
  - SlopeLawsAndMaximisers and SlopeLawsAndMaximisersPartII.

## Searches (duplication and ownership)

- **Main and open roadmap pull requests** (`roadmaps grep`, README only, at the open heads and on
  main):
  - "coherent arithmetic": only CompletedCohomologyPartII §0.2 "Coherent arithmetic tower", which is
    another object.
  - "pole degree": only PrincipalPartsOfVectorValuedModularForms (induction on pole order) and
    RelativeFarguesFontainePartII (a chart formula). Neither is about rational maps of bundles in an
    abelian category.
  - "supermodular": ContinuousRankLatticesAndFiltrations I–IV, ArakelovDegreesOnArithmeticGaussianGeometriesPartII,
    ArakelovGeometryAndAbelianHeights, PadicHodgeTheory and others. All are supermodular functions on
    concrete lattices (submodules, Hermitian or Arakelov bundles, filtered modules).
  - "saturated sub(object|bundle|sheaf|module)": model-specific roadmaps (PadicDifferentialEquations…,
    VectorBundlesAndIsocrystals, ArakelovGeometryAndAbelianHeights, AlgebraicFoliations, …).
  - "Harder–Narasimhan", "torsion theor", "rational cut", "generic fibre": no abstract degree calculus
    over an exact generic-fibre functor.
- **Nearest neighbours, read where they stand:**
  - SlopesOfHermitianVectorBundles (main, inside RiemannHypothesisForDirichletLFunctions):
    - §1.5 is supermodularity of the degree of saturated sub-bundles indexed by subspaces of E_K
      (Gaudron's Prop. 4.23).
    - That is the Hermitian model, where every subspace is rational. Comparison only, as filed.
  - AlgebraicFoliations §§6.1 "Saturation", 6.2 "Saturated subsheaves and subspaces of the generic
    fibre" (open PR #4690, merge order 408): the sheaf model. Comparison only.
  - BridgelandStability §2.1 (main): stability functions on an essentially small abelian category,
    phase-semistability, and the abelian subcategory of semistable objects of one phase. There are no
    rational cuts and no pole degrees. Used for G2.
  - ContinuousRankLatticesAndFiltrationsPartIII §2.1 (open PR #7443): rules for isotone valuations.
    Comparison only (d is not isotone).
- **The board:** no open target or design plans saturation, rational maps or pole degrees in a
  coherent category.
  - SlopeLawsAndMaximisersPartII's brief says explicitly that degrees of bundles in a category with
    a degree are CoherentArithmeticCategories'.
  - PointInsertionForFlags I compares with SlopesOfHermitianVectorBundles §1.5 and `TauCeti.RankDegree`
    for labelled subobjects in hyperfinite length categories, which is another object.
  - OppositeLengthCategories names M3 Proposition 5.50 as "another object".
- **Pinned Mathlib and Tau Ceti** (grep of declarations and module docstrings):
  - Tau Ceti `TauCeti.RankDegree` (TauCeti/Order/HarderNarasimhan/Basic.lean): a lattice with an
    ℕ-valued strictly monotone modular rank and a supermodular degree, recorded as
    `TauCeti.IsSubmodular` of its negative. The rank here is real, so this is a comparison only.
  - Tau Ceti `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean): the pointwise inequality.
    It gives the docstring reading of (1.8).
  - Tau Ceti `CategoryTheory.StabilityFunction` (TauCeti/CategoryTheory/Abelian/StabilityFunction.lean):
    - `centralCharge : AbelianK0 C →+ ℂ`, with `arg_pos`;
    - `phase`, `IsSemistable` (every mono from a nonzero object has phase at most its own),
      `isSemistable_iff_quotients`;
    - `slice` with instances `ContainsZero`, `IsClosedUnderExtensions`, `IsClosedUnderIsomorphisms`,
      `IsClosedUnderKernels`, `IsClosedUnderCokernels`.

    It needs `[Abelian C] [EssentiallySmall C]`. This is the general form of M3's remark after
    Definition 5.12 (G2).
  - Tau Ceti `TauCeti.AbelianK0`, `TauCeti.AbelianK0.AdditiveInvariant`, `TauCeti.AbelianK0.lift`
    (TauCeti/CategoryTheory/GrothendieckGroup/Abelian.lean): the bridge from d and r to a central
    charge.
  - Mathlib `CategoryTheory.Abelian.TorsionTheory`, `IsTorsionClass`, `IsTorsionFreeClass`
    (Mathlib/CategoryTheory/Abelian/TorsionTheory/Basic.lean): orthogonality classes and Dickson's
    criterion. There is no torsion part and no saturation of subobjects, and no declaration of
    Mathlib or Tau Ceti names a saturation of subobjects in a category (grep of `[sS]aturat` under
    CategoryTheory: only `PreZeroHypercover.saturate`, which is unrelated).
  - No pole degree or domain of a rational map of objects exists in either library.
- `roadmaps overlaps CoherentArithmeticCategoriesPartII` reports "no roadmap
  CoherentArithmeticCategoriesPartII on main or in an open roadmap pull request". The name is free
  on main and in the open pull requests. On the board it is only this job's package.
- None of the names used is in the worker's never-cite list.

## Why `part-ii`, and not merge or duplicate

- **Not a duplicate.** No owner exists (above). Every neighbour is a model (Hermitian bundles,
  torsion-free sheaves) or a different abstraction (phases without cuts, lattices with an ℕ-rank).
- **Not a merge.**
  - Part I plans the definition, rank/degree arithmetic and strictification. Its filing sends
    "theorems on saturation and on domains and pole degrees" to Part II §§1 and 3.
  - Parts III–V and PlacesAndFreshTilts I–II are consumers. They cite this part's filed (n.m) items
    (listed in the brief) and restate none.
  - SlopeLawsAndMaximisersPartII is a supplier.
  - Overlap with the remaining neighbours is by area only.
- **Part II.** The filing is "Part II of the roadmap CoherentArithmeticCategories". It continues
  Part I in the same direction, using Part I's (1.4)–(1.11) and (2.1)–(2.9), so it is
  "CoherentArithmeticCategories, Part II: the degree calculus …".

## Supplier contracts (each cited statement read where it stands)

- **CoherentArithmeticCategories** (#45712 body):
  - (1.1): bundle_iff, pos, torsion, cover, one, mul, flat, d_mul;
  - (1.4): saturation, with sat_A chosen with a fallback;
  - (1.5): Host, Reg, Visible, deg_A;
  - (1.6): Integral, lift, Below, incl;
  - (1.7): transport;
  - (1.9): Strict, with rename, compare, roof_quot, roof_sub, roof_plus;
  - (1.10): Rational, pole, domain, for strict W;
  - (1.11): bands;
  - (2.1)–(2.9): as the filing uses them. (2.4) is monotonicity in equal generic image; (2.7)(a)–(e)
    are the arrow facts; (2.9) is d(U·M(B)) = len η(U)·d(B) + d(U)·r(B).

  Every Part I id the filing cites exists in Part I's filed numbering.
- **AbelianCategoriesWithLength** (filed.md and brief):
  - §3(b)(i): boxes U ⊞ V = pr₁⁻¹(U) ∩ pr₂⁻¹(V), read in its filed text;
  - §4(a): defines rel_c(U, V) = c(U) − c(U ∩ V), "written gap_c in some roadmaps", so the design
    writes rel_d (C4);
  - §3(c)–(e), (g) as in its brief's final targets 3–5.

  Its brief says that the minor id is the filed § letter. Ids are re-checked against its design.
- **AbelianCategoriesWithLengthPartII:**
  - §1(g) "Conditions used later" ends with "Dom(F) is closed under subobjects … both hold for total
    maps". This is the filing's use in (4.3)(b).
  - Its brief's C1 maps filed §N(x) to L.N(x), §1 to 1.1.
  - Its C3 moves the closing remark of §3 (factors through a mono or epi: ker, im, and the iso
    consequences) to 1.1(i), with a pointer in 3.3. It names CoherentArithmeticCategories II as a
    consumer of that remark.
- **TensorAbelianEnvelopes:**
  - (1.6), (1.9), (2.2), (4.7) are as the filing uses them, per that brief's Layer list.
  - Its C4 sets the translation of the ACWL citations that this brief reuses.
- **TensorAbelianEnvelopesPartII:** its consumers list has "II (#45713) 1.4". Rect for symmetric
  monoidal PP maps.
- **TensorAbelianEnvelopesPartIII:**
  - its consumers list has "Part II (#45713): 4.4, 4.5";
  - 4.4 is a citation item, the total-map reading, and keeps its id (its C5);
  - 4.5 is the exchange (Mathlib `biprod.braiding`).
- **TensorAbelianEnvelopesPartV:** 1.3 gives the rules for sub_X(0), X/M(X), sub_X(M(X)) and X/0
  under StrictZero, which (2.5)(e) uses.
- **SlopeLawsAndMaximisers:** its C1 makes items L.N = filed §N, so §1(a), (f) is 1.1(a), (f).
  Its consumers list: "CoherentArithmeticCategoriesPartII (#45713) cites §1, for laws and their
  product".
- **SlopeLawsAndMaximisersPartII:**
  - its C2 table maps §1 → 1.1, §5 → 3.5, §7 → 5.7;
  - its consumers list has "CoherentArithmeticCategoriesPartII (#45713): §§1(a), 1(b), 5(a), 5(c),
    7(b)";
  - its final target 8(b) is the cuts of a category with cuts and a length as a lattice with an
    isotone valuation, which is what (5.3)(a) uses.
- **The filing asks no supplier for an addition.** "Owned elsewhere" only cites.

## Check of the filed mathematics

Each route was followed. All five headlines and the following were checked by hand:

- (1.1)(a) the two criteria;
- (1.4)(b) the equality case;
- (1.7)(a), (c), (e);
- (1.8) and (a)–(c);
- (1.9)(c);
- (2.3)(c), (2.6)(d), (2.7)(c);
- (3.2), (3.3)(c)–(f), (3.4)(a), (3.5)(c), (3.6)(a), (c), (3.7)(b), (3.8)(b), (d), (3.11)(a);
- (4.1)(c), (4.2), (4.3)(a);
- (5.1)(c), (5.3)(d).

The curve Checks are right:

- O(−P) → O gives −1 < 0;
- multiplication by h has domain O(−N) and pole degree deg N;
- O ⊞ O(P) has slope 1/2, destabilised by O(P) of degree 1.

No error was found. Three observations went into the brief:

- **G1.** In (1.3)(c), (1.5), (1.6) and (1.8)(a)–(b) the bundle hypothesis enters only through
  "rational for A" (Part I's Host). The routes use (1.1)(d), (1.1)(e), (1.2)(a) and (1.4)(b), all
  stated for any object. So the statements hold for every object, with X the image of a cut.
- **G3.** M3 Lemma 5.4 states the defects of supermodularity and of the kernel–image bound as
  degrees of torsion subquotients. OAI26RHE line 24981 and line 24986 are the two displayed
  identities; the Lean has inequalities.
  - The equality form follows from the filed routes: the two cuts have the same η-image, so the
    subquotient has rank 0, and Part I (2.3) applies.
  - The equality case follows from pos and Part I (2.4).
- **G2.** Z = −d + i·r is a stability function (the filed Compare says so). The phase of a nonzero
  bundle is increasing in d/r. A nonzero object of phase < 1 has no torsion subobject, so it is a
  bundle. Hence the semistable bundles of slope t, with the zero objects, are exactly the slice of
  phase arg(−t + i)/π. Tau Ceti's instances on `slice` then give M3's remark after Definition 5.12
  (OAI26RHE line 25193), which the filing assigns to BridgelandStability §2.1.

**Section-check hazard found.** The "manuscript" paragraphs under (1.8) and (3.9) write "M3 Lemma
5.4 states (5.2) and (5.3)". These are M3's equation numbers, but they look like this roadmap's
items 5.2 and 5.3, so they would read as upward citations from 1.8 and 3.9 (brief C3). A script over
the filed items found no other upward reference. The other hits are layer-intro prose and Part I
citations.

**N1 (observation).** No route before (4.3) uses ⊗, so §§1–3 hold without the tensor fields of Part
I (1.1). Defining a tensor-free parent structure is Part I's choice. The brief leaves it to Part I's
design.

## Sources

- **OAI26RHE** (fetched through the sources service; same sha256 as the siblings' key, author-page,
  certified). The printed page equals the page marker: the running head "… 489" stands at line
  24977, directly after the page-489 marker. Witnesses:
  - Definition 5.3 at line 24971 (p. 488);
  - Lemma 5.4 at line 24978, with identities at lines 24981 and 24986 (p. 489);
  - Definition 5.6 at line 25013, with the text after it to line 25029 (pp. 489–490: integral on a
    full-rank subobject, d(A/A′), subadditivity for sums and composites, inverses, tensoring
    multiplies by the rank);
  - Definition 5.8 at line 25060 (p. 490);
  - Definition 5.12 at line 25188 and the abelian remark at line 25193 (p. 493);
  - Definition 5.13 at line 25198 (p. 493).
- **OAI26lib**, keyed by C03/Coh/Domain.lean (author-page, certified). The extraction has four
  header lines, so its line N is the file's line N − 4. Witnesses: pole_eq at line 116 (filed
  "112"), integral_comp_iff at line 123 (filed "119"), pole_comp at line 271 (filed "267") and
  pole_add at line 304 (filed "300"). The filed ranges agree with the file at commit 25d68c0. No
  sorry, no axiom.
- **Read through a scratch manifest** (not recorded in the roadmap's manifest, as they are parts of
  OAI26lib), each with no sorry and no axiom:
  - Coh/Saturation.lean: supermod at its line 362, filed "358"; map_balance at its line 369;
  - Coh/Band.lean: d_band at its line 213, filed "209"; d_bandForm at its line 264;
  - Slope/CohDefs.lean: D at line 20, slope at line 25, TensorCompat at line 28, Semi at line 36,
    Neutral at line 42, filed "16, 21, 24, 32, 38";
  - Coh/Rational.lean, Coh/Gap.lean, Coh/Roof.lean, Slope/CohLaw.lean.

  The Lean's `D` is `⟨W.Reg A, W.deg A⟩ : Deg W.G.Cut ℝ`, the pair form of SlopeLawsAndMaximisersPartII.
  Coh/Interval.lean did not come back from the service. It is not needed for any decision.
- No other text was needed. The comparisons are roadmaps and library declarations, so
  `needs-references.toml` was not written.

## Suspicious text

None. The filing, issues and briefs read contain no instructions to run commands, contact services
or change the job.
