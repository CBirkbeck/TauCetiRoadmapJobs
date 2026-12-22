# Report: TARGET-RestrictionSpacesOfStations

**Verdict:** `design`. Name RestrictionSpacesOfStations, no base.

Written:

- `packages/RestrictionSpacesOfStations/target.md`: the brief, with corrections C1–C9, general
  targets G1–G2 and additions A1–A3.
- `packages/RestrictionSpacesOfStations/sources.toml`: three sources, all certified;
  `sources check` reports 0 problems.

There is no needs-references file: every cited text was read legally.

## What I read

- **The filing.** The whole filed text, `packages/RestrictionSpacesOfStations/filed.md`: §§1–19,
  Why, Known sources, Licence. The issue (#41560) has only the claim comment, so there are no
  correction rows.
- **Issue bodies, read-only with `gh issue view` (data).** 62 open targets:
  - the siblings RestrictionSpacesOfStations II–VI (#41561–#41565);
  - every family target without a board file that could hold or cite these objects:
    - GlobalAndLocalRegisters I–V;
    - InterpolationAtRetainedPlaces I–V;
    - VerticalFluxReduction I–III;
    - RestrictionToSynchronizedIntervals I–VIII;
    - InternalWeakCurves I–II;
    - ObstructionToMixing I–III;
    - ExtractionOfGaussianFlags I–VI;
    - SamplingFromExpandingNets I–II;
    - SimultaneousNearMinimizers;
    - EllipticCurveEnvironments I–III;
    - HyperfiniteLengthCategories V–VI;
    - SmallSectionsOnAmbientAbelianVarieties I–III;
    - ArcsAndDiscsOnAmbientAbelianVarieties I–III;
    - AmbientAbelianVarieties I–IV;
    - EllipticCurveTorsorPoints I–V;
    - LocalDifferentsThroughEmbeddings I–II.
- **Board files.** The `filed.md` and `target.md` of every board package. In particular I read the
  briefs of:
  - HyperfiniteLengthCategories I–III;
  - PressureLawsAndTaggedPackets I, III, IV, V;
  - SimultaneousArithmeticRealizationPartII;
  - ActivationOfProjectedProducts I and IV.
- **PressureLawsAndTaggedPackets' README** at the head of #7656 (`roadmaps show`): Conventions,
  1.7, 1.8, 1.10.
- **Roadmaps on main:**
  - LinearFormsInLogarithms 3.1–3.4;
  - ClassicalArithmeticCompletion 3.4, 3.41;
  - EffectiveDiophantineMethods 0.11;
  - ArithmeticStatisticsPartIV 3.3;
  - HallAlgebraOfFiniteAbelianPGroups (Conventions, 2.2);
  - EulerSystemsAndKolyvaginSystems 4.6;
  - TopologicalDataAnalysis 1.1–1.3 (headings);
  - the section headings of UnboundedOperators 1.5, SlopesOfHermitianVectorBundles 1.4–1.5,
    GraphConnectivityAndFlows 4.1 and EntropyAndSourceCoding 1.1.
- **Sources, through the sources service:**
  - OAI26TSF and OAI26BSD;
  - 25 files of OAI26lib at commit 25d68c0 (the keyed `Square/Station.lean` and 24 more; see
    "Library locators").

## Searches

### Consolidation (step 0): open targets and designs

**By library file.** For each of the 30 files the filing restates, I grepped all 62 issue bodies and
every board `filed.md` for its path.

- Only #41560 restates any of them.
- Three files are named elsewhere, each as "located" by a consumer:
  - `Square/Roof.lean` by InternalWeakCurves I–II;
  - `Square/Station.lean` by InternalWeakCurves II;
  - `HX/Roll.lean` by GlobalAndLocalRegisters II and RestrictionToSynchronizedIntervals I.
- InternalWeakCurves restates `RC/Square/WC/*`, `Modify/*`, `Yard/*` and `Curve`. Those are other
  objects (bundles with marks, portals, yards), and it cites RSS §§7(a), 8, 9, 17–19.
- GlobalAndLocalRegisters II restates the 52 files of `ER/Engine`. Its §16 constructs a rolling
  action "in the sense of RestrictionSpacesOfStations (Part I) §8(a)", so it is a consumer.

**By object**, in the same texts and in every board `filed.md`/`target.md`:

- **gap_m and Quote_m:** only here, and IRP I, which cites §15(a).
- **charge_r:** only here; GLR V has an unrelated `charge` of a guard.
- **commonPrice, rowPrice, "clears":** here and in IRP II and RSS II–III, which cite §2.
- **rowHt and trim(d:** only here or citing here.
- **"guarded":** other objects.
  - HLC V: a guarded hyperreal.
  - VFR II: guarded sectors.
  - RSI I: guarded spaces of clubs.
  - APP IV: homonym note.
- **"free bar", "rolling action", "radial view", "lucid", "byMap", "red_p", "sized on", "eye(g)":**
  every other occurrence cites this part.
- **"station field":** RSI II §8 defines the station field *of an environment* as the internal
  station field of RSS-I §5(a), with a staff that is a kit of RSS-I §§4–5. It is a consumer, and it
  is the only target that uses Calibrates (§8(e), as a hypothesis).
- **"gauge":** PL-X's gauge(d) is another object (PL-X's own triage says so). Every other occurrence
  is this family's or unrelated (dictionaries, EllipticCurveTorsorPoints V, EllipticCurveEnvironments).
- **Kits:** PL-IV's kits (APP I report: "PL-IV owns kits, reels, stations, labs") are kits of a
  flow. This part's kits are integral bases with bounded Hartley matrices. These are homonyms (C6).

**Comparison with the designs whose objects border these.**

- **PL-V §§1–2 (decks).** This part cites decks there and does not define them.
- **SAR-II §§1–2 (budgets, ≤, packets, good flows).** It cites them. SAR-II's own locators are
  `FL/Pack.lean` and `FL/Raw.lean`, which this filing only locates.
- **SAR-IV/V (receipts, scores, quotes).** SAR-V's "quotes" (§21) are quotes of a trip at a menu,
  another object.
- **PL-IV.** Its flow calculus (§1) is consequences of the flow laws for every flow. It has no
  charge, gap, kernel or regularised height.
- **HLC III.** It owns length categories, weights (§17), leakage and the HX files except
  Roll/Bar/Compact/Finite/Hyper/Simp. Its own triage names "bars in RestrictionSpacesOfStations
  Part I" as outside it.

There is no real overlap, so no merge.

### Duplication (step 1): main, open pull requests, libraries

**`roadmaps grep`** on main and all open heads. I filtered out the mega pull requests #2772,
#4629, #3027, #5447, #6060, #6418, #1813, #2450 and #7134, whose hits are unrelated.

- "RestrictionSpacesOfStations" (`--fixed`): no match. The only similar folder name, on main and
  the board, is FourierRestrictionSpacesAndKdV, which is Bourgain spaces and unrelated. So the name
  is free. It is also absent from `Completed/` and from `merge-order/ORDER.txt`.
- "restriction space", "free bar", "rolling action", "radial view", "clearing price", "row height":
  only unrelated uses (GaussianModelsFromPlanarPricesPartII's row height of a tableau, operator
  theory, automorphic forms).
- "persistence module", "barcode", "interval module": only TopologicalDataAnalysis 1.1–1.3, a
  comparison for free bars (vector spaces, pointwise finite dimension). It is not an owner.
- "Seysen", "simultaneously reduced", "reduced basis and its dual": nothing beyond
  CFSGBasicProperties' Höhn–Seysen, which is unrelated (C7).
- "self-injective", "quasi-Frobenius": PseudoFrobeniusNumbersAndKunzsTheorem 4.2,
  GorensteinHomologicalAlgebra and ArtinAlgebras. None states R/π^B self-injective with the
  splitting of (iv).

**Pinned Mathlib.** It has no matrix size over a number field (only `Matrix.linfty_opNorm*` over a
normed field) and no kit. It has the chosen-integral-basis comparison (`NumberField.basisMatrix`
and its lemmas, see A2). Its `house` is the non-logarithmic house.

**Pinned Tau Ceti.**

- `TauCeti/NumberTheory/Height/House.lean` has `house` (via roots of the minimal polynomial).
- `TauCeti/NumberTheory/Height/Matrix.lean` has `Matrix.mulHeight` and `Matrix.logHeight`, the
  projective entry height over all places, a different object.
- Neither library has any rolling action, free bar or radial view, and there is no
  torsion-length API.

### Suppliers' additions (step 5)

**A1, N(A) and its laws.**

- LinearFormsInLogarithms 3.2 states sizes of algebraic numbers under products, sums and powers,
  with no matrices. 3.3 is common denominators.
- Mathlib has the per-σ facts (`Matrix.linfty_opNorm_def`, `linfty_opNNNorm_mul`,
  `linfty_opNorm_mulVec`; checked at `Analysis/Matrix/Normed.lean`) but no maximum over embeddings.
- Tau Ceti's `Matrix.mulHeight` is another object.

Recorded as an addition, with the per-σ facts cited.

**A2, coordinates against conjugates; the regular representation.**

- Mathlib, for its chosen integral basis:
  - `NumberField.basisMatrix`, `det_of_basisMatrix_non_zero` and the `Invertible` instance;
  - `canonicalEmbedding_eq_basisMatrix_mulVec` and `inverse_basisMatrix_mulVec_eq_repr`
    (`NumberTheory/NumberField/EquivReindex.lean`);
  - `house.basis_repr_norm_le_const_mul_house` (`NumberField/House.lean`).
- For every ℚ-basis: `Algebra.discr_not_zero_of_basis` and
  `Algebra.discr_eq_det_embeddingsMatrixReindex_pow_two` give det Ω ≠ 0;
  `Algebra.leftMulMatrix(_injective)` gives R.
- EffectiveDiophantineMethods 0.11, step (3), bounds coordinates in a power basis through the
  Vandermonde inverse.

These are special cases or single clauses, so the whole statement is recorded as the addition and
those are cited.

**A3, torsion lengths and type (B^m).**

- CAC 3.41 is the invariant-factor form and 3.4 the dimension count. Both are cited.
- ArithmeticStatisticsPartIV 3.3 states, for finite abelian p-groups:
  - the type λ;
  - |p^(i−1)G/p^iG| = p^(λ′_i);
  - the p-rank.

  That is the ℤ case of the first sentence of A3, cited.
- HallAlgebraOfFiniteAbelianPGroups uses these in routes only.
- EulerSystemsAndKolyvaginSystems 4.6 has other module lemmas over a DVR.
- Clauses (i)–(iv) are stated nowhere, so they are recorded as the addition.
- Mathlib names for the route: `Module.length`, `Module.Baer.injective`,
  `Module.free_of_flat_of_isLocalRing`.

**Mathlib names cited by the filing, all checked at the pin:**

- `NumberField.house`, `house_mul_le`, `Matrix.linfty_opNorm_def`, `linfty_opNNNorm_mul`;
- `Algebra.leftMulMatrix`, `leftMulMatrix_injective`,
  `NumberField.house.basis_repr_norm_le_const_mul_house`;
- `IsLocalization.exist_integer_multiples_of_finite`, `round`, `abs_sub_round`,
  `NumberField.Embeddings.card`;
- `IsIdempotentElem.one_sub` (`Algebra/Ring/Idempotent.lean`), `CompleteOrthogonalIdempotents`,
  `Submodule.gc_map_comap` (`Algebra/Module/Submodule/Map.lean`).

### Supplier ids

- **PL (#7656 head).** Conventions has Arch K, `R_K = log abs(d_K)/n_K`, bands and har_σ. 1.7 has
  flows, contexts, Q, ent, Dom, requests and rebates (the rebate formula matches §14(b)'s use). 1.8
  has the flow laws, including `Q(v, 0, exact read at depth d) ≤ d·ent`. The filing's "PL §2(b)",
  "§2(c)", "§3" are filed ids, so C3 gives the table that PL-V G4 and PL-IV G2 also use.
- **SAR-II.** Its G1 recommends §§1–2 → 1.1–1.2, and its G7 adds §1(f). Its consumer table omits
  this part. This part cites §1(a)–(e) and §2(d).
- **PL-V.** Its G3 recommends §§1–2 → 1.1–1.2. §2(f) defines δ(x) = ent(x + x) − ent(x), which is
  what §14(b)'s kernel bound uses.
- **HLC II.** Its report lists this part's citations as 1, 2, 2(c), 2(d), 6, 9(c), 12, 12(a), 12(b);
  all exist.

## Consumers' cited ids

I collected them from the issue bodies in all the citation forms ("RSS §", "RSS I §", "RSS-I §",
"RestrictionSpacesOfStations (Part I) §", "RestrictionSpacesOfStations §"); target.md lists them.
Every cited id exists in the filed text. The highest letters cited are §8(e), §9(d), §10(e),
§11(c), §12(c), §13(c), §16(b), §17(b), §18(c) and §19(c).

## Checks of the filed mathematics

**§1.** The five laws hold, from log⁺(uv) ≤ log⁺u + log⁺v and log⁺(u + v) ≤ max(log⁺u, log⁺v) +
log 2 ≤ max(…) + 1. rowHt(0) = 0 because an empty supremum is 0 in ℝ (the library's
`logMax`/`⨆`). House and rowHt agree with OAI26lib `RowHt.lean` (`logMax`, `house`, `rowHt`).

**§2.**

- (ab)(AB) = (aA)(bB).
- (ab)(A + B) = b(aA) + a(bB), with rowHt ≤ max(s + r, r + s) + 1 and house(ab) ≤ r + s.
- commonPrice of sums and products: clear each family at price + ε/2 and multiply.
- For α empty, every r qualifies, the set is unbounded below and sInf = 0, consistent with "α
  finite and nonempty" in (c).
- The library's `Clear` structure has exactly the five fields of (a).

**§3.**

- **Weights.** Subadditivity and submultiplicativity by cases; the identity is 0-guarded when
  ‖1‖ = 1.
- **The rounding guards.**
  - dA − trim has entries 0 where A_ij = 0 and ≤ 1/2 in absolute value elsewhere, so each weight
    is ≤ 1 ≤ weight(A_ij).
  - The sum identity: (dA − tA) + (dB − tB) − (d(A+B) − t(A+B)) = t(A+B) − tA − tB, with guard
    max(u, v) + 2.
  - The product identity: d(d·AB − t(AB)) − [(dA − tA)·tB + dA·(dB − tB)] = tA·tB − d·t(AB),
    with the bracket guarded by log d + u + v + 2 and the whole by log d + u + v + 3.
  - For d = 0 the first and fourth matrices are 0.

**§4.**

- |σy|² = (har_σ(y)² + har_σ̄(y)²)/2. Hence |σy| ≤ max(|har_σ y|, |har_σ̄ y|), and
  |har_σ y| ≤ √2|σy| ≤ 2|σy|, which gives the four bounds with [K:ℚ]e^cost.
- `Kit` in OAI26lib has fields b, inv, inv_mul, cost, nonneg, forward, back, matching (a). See
  OAI26lib (`Square/Kit.lean`) lines 29–36 of the extraction; the extraction adds a 4-line header,
  so these are file lines 25–32.
- `Calibrates` is ∃ d, ∀ Galois K, ∃ kit of cost ≤ scaleCost^d (extraction lines 39–41).
- `scaleCost = 2 + log[K:ℚ] + rdLog K`, with `rdLog K = log|disc K|/[K:ℚ]` (`Analytic/Hartley.lean`,
  file line 124). This matches the filed R_K.

**§6.**

- (b): ℓ ≤ log 2 < 1. ν = t(b − a)/(ab), and 1 − a/b ≤ log(b/a) ≤ b/a − 1 gives
  μ/b ≤ ν ≤ μ/a.
- self: hlog(2/ℓ) ≥ log 2 ≥ 1/2 gives the lower bound; hlog(2/ℓ) ≤ 2/ℓ and ν ≤ tℓ/a give
  self ≤ 2t²/a.
- (c): every inequality checked from 1 − l/r ≤ log(r/l) ≤ r/l − 1, and μ_s ≤ (t/l)(r − l) ≤
  (t/a)(r − l).
- These agree with M2 Definition 16.3: μ = tλ, ν = t(1/a − 1/b), the cap in [.54, .58], nt
  integral, H = Ctν log(2/λ) (OAI26TSF lines 21862–21893).

**§9.**

- (a): Bm − (B − t⁺)⁺m = min(t⁺, B)m.
- U ⊓ Ker_t = ρ_(B−t)(U), checked in the three cases t ≤ 0, 0 ≤ t ≤ B and t ≥ B.
- (b): the ratio inequality is concavity at a = 0 with depth(0) = 0.
- (c): Nakayama, including the cases B ≤ s and B ≤ 0.

**§11(a).** The leak formula: pU ⊓ U = U ⊓ range p = U ⊓ ker(1 − p), then rank–nullity for 1 − p
on U.

**§14.**

- (c): monotonicity needs y ≤ z (so ent(x + my) ≤ ent(x + mz)) and ent z ≤ ent y.
- The Ruzsa form reduces to ent(z + my) + ent x ≤ ent(x + my) + ent(z + flip x), which is PL-V
  §2(e)'s second corollary with w = my.
- (d): the second inequality's chain is checked as filed. Its data-processing step is C8's check.

**§15(b).** b(x) ≤ S·ent x via y = 0, where gap_m(x, 0) = ent x. Concavity holds because b^S is an
infimum of functions affine in S.

**§17.** The library's `QBar` and `QGauge` (`ER/QBar/Base.lean`, extraction lines 18–55) have
exactly the filed fields: depth_nonneg, free_red, red_off, red_carries; δ, lip, ht a weight,
ht_change, and ht_grade with the residue sum over labels.

**§19(b).** The shear argument holds for any weight. G1 records the general statement.

**Comparisons with the manuscripts.**

- M2 §7.5.5 (OAI26TSF lines 7951–7990, p. 160): an action T_t by exact length-preserving
  equivalences with transitions T_t → id for t ≥ 0; separation with rebate
  d(X) + ∫δ ≤ d(X ∩ A) + d(fX); the remark on shears and intersections. This matches §§8, 17, 19.
- M2 Definition 10.13 and what follows (OAI26TSF lines 13912–13935, p. 279): the two height
  requirements, h(x) − h(y) ≤ e₁₆(2e(x − y) − e(x) − e(y)) and the (1 − e₁₅⁻¹) form. This matches
  §§14, 15, 17.
- M1 Definition 3.29 (OAI26BSD lines 2451–2479, pp. 50–51): internally finite Galois K; log D,
  R_K and the positive parts of the logarithms of the largest entries of B and B⁻¹ moderate; the
  prime list with 2 and all ramified primes; the cost b_n(M). This matches §§1, 4, 7.
- M1 Definition 3.30 (OAI26BSD line 2480, p. 51). This matches §6.

## Library locators

I fetched 25 files at commit 25d68c0 through the sources service. The manifest records only the
keyed `Square/Station.lean`; the other 24 sit in the cache only.

- **Restated (21):** Square/{RowHt, RowPrice, Kit, Fields, Stamp, Roof, Station},
  Glaze/{Guard, Trim}, HX/{Roll, Bar, BarDepth, BarExact}, Lens/{Radial, Sized},
  Flow/{Rebate, Height, Marginal} and ER: QBar/{Base, Rebate}, HX/Lucid.
- **Located (4):** Place/Calibrate, Place/Frame, Place, Analytic/Hartley.

Each filed line range encloses the declarations of its file. Examples:

- RowHt 13–144 against declarations at 13–138;
- Roll 16–228 against 24–224;
- Rebate 13–246 against 15–238;
- QBar/Base 13–54 against 14–53.

Note that an extraction line is the file line plus 4.

- `Place/Calibrate.lean`: `kit` at file line 12 and `calibrates` at 24, as filed.
- `Place/Frame.lean` (extraction lines 188–197): `AdFrame.reduced` rests on `Frames.basis` and on
  the primal and dual lower bounds. The basis factor is ≤ exp(20(1 + log n)²) and flatCost is
  10(1 + log n)² + R_K, which is C7's description.

## Why the verdict

- No roadmap, pull request, board package or library states these objects (step 1).
- No open target or design restates them; the 21 other targets that name them cite this part by its
  filed ids (step 0).
- The target is Part I of its own family, so it is a design, not a Part II (step 2).

The filing is at the generality the sources support, with two general statements added:

- G1: the plain grading inequality for every weight (the filing itself observes this);
- G2: resolutions of the identity in any ring (the filing's Classification of §11).

The binding corrections:

- the supplier and source citation forms (C2, C3);
- the additions and their fallback (C5);
- two name collisions (`house` against Mathlib's house; `trim` used twice) (C6);
- the unowned proof of Calibrates (C7), recorded as a risk and not planned here.

## Suspicious text

None. The filed text and the issue bodies I read contain no instruction addressed to the worker.
