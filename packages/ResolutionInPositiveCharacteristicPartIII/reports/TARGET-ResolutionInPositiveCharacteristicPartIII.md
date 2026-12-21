# Report: TARGET-ResolutionInPositiveCharacteristicPartIII (board issue #40707)

## Verdict

`part-ii`. Name ResolutionInPositiveCharacteristicPartIII; base ResolutionInPositiveCharacteristic (Part I). The brief is `packages/ResolutionInPositiveCharacteristicPartIII/target.md`.

## What was read

- The whole filed text, `packages/ResolutionInPositiveCharacteristicPartIII/filed.md` (164 lines, §§1–18 with the scope, statuses, conventions, "owned elsewhere", sources and licence fields).
- The family on the board:
  - Part I's triage and accepted design (`packages/ResolutionInPositiveCharacteristic/target.md`, `design/README.md`): its Conventions, 5.2 (GAR_k) and its downstream note on Part II.
  - The board issues of Parts II, IV, V, VI and VII, read as data (#40703, #40713, #40705, #40830, #40831).
  - Part V's triage `target.md` at the head of its board PR #41586.
- Part II's filing in full where it touches this part:
  - Conventions (𝕍, log valuations);
  - §3 (Cartier frames, orthogonality, tropical bounds);
  - §4 (formal motions, cutoffs, extension data, the named statement);
  - §6 (shifts, orbits, the seven cases, and its Status naming "Part III");
  - its four supplier additions (A-LFR, A-DDR, A-SQE, A-DVF).
- The open targets ValuationsOfOrderedFields (#41518) and NonstandardExtensionsAndTransfer (#41519), as data, for overlap with the scales of filed §2.

## Consolidation (step 0)

Every open target and design on the board was compared with this one by object. The comparison was on: valuations of function fields into an ultrapower of ℝ, Hasse–Schmidt derivations with costs, p-bases with orthogonality, orbit valuations, symbol height, PL formulas and ultralimits.

- **Same family.**
  - Part II (#40703, claimed) defines the objects of its §4 and states §4; this part proves it. Supplier, not an overlap. The one real entanglement is Part II §6, which states cases of seven statements of this part and gives their routes as "Part III". That is a supply cycle, not a reason to merge. The brief settles it in G4 (Part II makes them named inputs, or takes ownership of the general statements; never both parts proving them).
  - Part V (#40705) shares one lemma (the C_e-stable subspace; its P4; G5(b) here).
  - Parts IV, VI and VII consume this part and prove its named statement.
- **Neighbours, not merges.**
  - ValuationsOfOrderedFields (#41518) owns the natural valuation of an ordered field, convex subrings and the balls of the natural valuation (its §5). Those balls are this part's O(R) and o(R), but it has no linear splittings α_R, β_R, no valuations of function fields and no motions. Filed later than #40707 and narrower in a different direction: a neighbour.
  - NonstandardExtensionsAndTransfer (#41519) owns ultrapowers, transfer and standard parts in general; HyperfiniteLengthCategoriesPartII (#41553) has scales in a bounded ultrapower. Neighbours only.
  - The remaining open targets and designs (tensor prices, packets, registers, stations, dictionaries, Diophantine families, etc.) share no object.

## Duplication search (step 1)

`roadmaps grep -i` over main and the 414 open roadmap heads, for:
- orbit valuation, symbol height, capped motion, formal motion, tropical bound, orthogonal p-monomial, ultralimit … valuation: no match anywhere;
- "log valuation": one unrelated hit (EffectiveDiophantineMethods, a pivot "log valuation" in linear algebra);
- "Cartier frame": one unrelated hit (GaussManinAndKatzPCurvature, the Cartier operator on de Rham classes);
- "simultaneous refinement": unrelated hits (refinements of covers in AdicSpacesPartII and DiamondsAndVStacks; refinements of triangulations in TriangulineVarietyAndItsLocalModel);
- "common maximum": unrelated hits (a common maximum of stage indices, etc.);
- "Abhyankar valuation": LocalUniformization (its Conventions, §5.4 quasi-monomial, the reference C22). This is the notion, not the criteria here; supplier and comparison;
- "Hasse–Schmidt": JetSchemesAndArcSpaces §0.2 (supplier), VertexOperatorAlgebrasAndTensorCategories, AlgebraicCurves, and the open heads #4690, #6778 and #7632. None has costs, contraction or valuations;
- "valuation p-basis": PadicDifferentialEquationsAndRigidCohomology §RD.0.48 (height one; comparison) and its open head #4629;
- "log volume": only the LogVolumesOfLabelledMatrices / DimensionModules / LatticeSystems family of open heads, which use the phrase for lattices, not for changes of p-basis.

The pinned libraries:
- Mathlib has `Hyperreal` = `Germ (hyperfilter ℕ) ℝ` (Analysis/Real/Hyperreal.lean:45), `ArchimedeanClass.closedBallAddSubgroup`, `ArchimedeanClass.ballAddSubgroup` (Algebra/Order/Archimedean/Class.lean:665–670, additive forms) and `ArchimedeanClass.stdPart` (Algebra/Order/Ring/StandardPart.lean:274). It has no Hasse–Schmidt structure beyond polynomial and Laurent-series `hasseDeriv`.
- Tau Ceti has:
  - `TauCeti.IsPBasis` (FieldTheory/Frobenius/PBasis.lean:97);
  - `IsPBasis.coordDerivation` (RingTheory/Derivation/PBasis.lean:108);
  - `IsPBasis.kaehlerBasis` (RingTheory/Kaehler/PBasis.lean:107);
  - `sum_pow_mul_pMonomial_bijective` (RingTheory/Frobenius/PMonomial.lean:143);
  - the Abhyankar inequality `Valuation.HasExtension.lift_rank_add_lift_trdeg_le` (RingTheory/Valuation/Abhyankar.lean:266).

  These are suppliers. Nothing in either library states orthogonality of p-monomials, log volume, formal motions with costs, orbit valuations, symbol heights, capped motions or the refinement theorem.

So nothing on main, at an open head, on the board or in the libraries owns the target: not a duplicate.

## Part II or new roadmap (step 2)

The seven targets are one development cut into parts by the filer. This part proves the named statement §4 of Part II. As for Part V (triage #41586) and for EntireCurvesAndGeneralTypePartII–IV, the verdict is `part-ii` with Part I, the family's first part, as base; the direct supplier is Part II. The order is Part I (461) → Part II (not yet placed) → this part → Parts IV, VI, VII. Part V is free relative to this part except for the shared lemma.

## Generality (step 3)

The filed headline (§18) is already general: every perfect field of prime characteristic, any transcendence degree, any index set of valuations, no dimension bound. "Given §12" is an honest named hypothesis. The brief keeps T1 as filed and records four generalisations (G6):
- the value field is Mathlib's `Hyperreal`;
- §§5(ii), 6–10 hold for any value group (the Lean states §5(ii) so);
- "essentially of finite type" follows from the other hypotheses;
- the characteristic-free sections are stated without p.

## Name, suppliers, consumers (steps 4–5)

- The name ResolutionInPositiveCharacteristicPartIII is unused by any roadmap, open roadmap PR or other board package (`roadmaps show` finds none; the board's `packages/` holds only this job's folder under that name).
- Every cited supplier section was checked on main:
  - DefectOfValuedFields §§0.3, 2.5, 8.1;
  - PadicDifferentialEquationsAndRigidCohomology §RD.0.48;
  - LocalFieldsRamificationPartII §5.1, **5.2** (a bold paragraph heading), §5.3;
  - DerivedDeRhamCohomology §0.23;
  - SaturationAndQuantifierElimination §§0.4, 3.2;
  - JetSchemesAndArcSpaces §0.2;
  - LocalUniformization §§0.1, 0.2, 5.4;
  - Completed/AdicSpaces §1.2.
- Open PRs touching them: #1813 and #7662 (LFR-II) keep §§5.1–5.3 at their heads; #4629 (PDERC) keeps §RD.0.48. `roadmaps overlaps` reports no other changes to DVF, DDR, SQE, JSA or LU.
- Main DVF §2.5 does not contain valuation p-bases. Main LFR-II §5.3 has neither graded rings nor Gauss valuations. Main SQE §3.2 does not embed countable groups. Those are Part II's planned additions, cited here in the layer form (G8).

## Sources (step 6)

- OAI26lib (openai/math, lean/OAI, commit 25d68c0), the key Parts I and V use. It was fetched through the sources service as author-page, certified, Apache-2.0.
- Files read, with the declaration lines checked against the filing. For this library, file line = extraction line − 4; the witnesses are lines of the worker's extractions:
  - S/CappedMotion/Abhyankar.lean: `isAbhyankar_of_coarsening` OAI26lib line 89 → file 85, inside the filed 83–119. `exists_shift_of_orthogonal` line 45 → 41 (filed 41–59). The variables (perfect k, ringChar prime, CharP K) at lines 38–42 → 34–38.
  - S/CappedMotion/Orthogonality.lean: `exists_finite_orthogonality_test` line 101 → 97 (filed :97). `abhyankar_of_contract_caps` line 52 → 48 (filed 38–56). `exists_eventually_orthogonal_frame` line 62 → 58.
  - S/CappedMotion/FiniteTests.lean: `exists_of_finite_tests` line 352 → 348 (filed :348).
  - S/FieldValues.lean: `exists_ultralimit` line 163 → 159 (filed :159).
  - S/SymbolHeight.lean: lines 179, 183, 193 → 175, 179, 189 (filed).
  - S/CommonMax.lean: `TropicalBounds` line 19 → 15 (filed 15–35). The Lean's name agrees with Part II's "tropical bound pairs".
  - S/Costs.lean: `exists_adjustedCosts` line 237 → 233 (filed).
  - S/OrbitCutoff/Stabilization.lean: `uniform_cutoff` line 394 → 390 (filed).
  - S/CartierFrame/OrbitTransfer.lean: `exists_finite_adaptedPairs_of_orbitOn` line 391 → 387 (filed).
  - S/FormalMotion/Orbit.lean: the orbit definitions, lines 41–58 → 37–54 (filed 37–58).
  - LV/FiniteRankInduction.lean: `exists_last_scale` line 30 → 26 and `isAbhyankar_last_induction` line 84 → 80 (filed).
  - LV/Chain.lean: `chain_length_le_trdeg` line 91 → 87 (filed).
  - LV/AbhyankarExtension.lean: `eq_of_independent_symbols_on` line 413 → 409 (filed).
  - LV/OrthogonalPBasis.lean: `OrthogonalPMonomials.isAbhyankar` line 44 → 40 and `IsAbhyankar.exists_orthogonal_pBasis` line 66 → 62 (filed 40–67).
  - RingTheory/ValueField/Ultrapower.lean: lines 32–58 → 28–54. The value field is the germ ring of real sequences along `hyperfilter ℕ`, hidden behind a chosen structure with the same order, hence Mathlib's `Hyperreal` (G6(a)).
- **Not read.** S/Extension.lean (T1's locator) and S/CartierFrame/Jacobian.lean (T7(d)) were refused twice by the service ("returned an unrecognised file, not a document"). No other host was tried. Their locators stand as filed. Part II's filing gives different lines for the same declarations of Extension.lean (47–80, 278–290 against 49–85, 282–290 here). The design must reconcile them, and may file a references request if it needs the files.
- No `needs-references.toml` is filed: the triage needs no text it could not read. The service wrote a `[[missing]]` entry for Extension.lean on the first attempt, and I removed it: the work is in the manifest and certified, and the triage does not depend on that file.
- `sources.toml` records the one key with its full fields.

## Mathematical checks done here

The brief's Checks were computed by hand:

- **T6.** On k(s, t), take the valuation along s ↦ φ(t) with φ = t + … transcendental. Then (s, t) is not orthogonal, because v(s − t) < v(s) = v(t), and the valuation is not Abhyankar (rational rank 1, residue field k, n = 2).
- **T7.** On k(t) with the t-adic log valuation, (t) is orthogonal: the values of c^p t^e are distinct modulo p. The shift by 1 contracts at cost −1 (ord D^(j)f ≥ ord f − j). The shift by t contracts at cost 0.
- **Scales.** β_ε(3ε + ε²) = 3ε and β_ε(ε²) = 0 for any choice of complement.

The routes of filed §§2, 13(i)–(ii) and 14 were read for consistency:
- §2: the projection α_R along the convex subspace O(R) onto any complement is order-preserving by the filed argument.
- §13(i): the minimal-dimension choice gives injectivity of β_R on the value group.
- §14: each contraction inequality is one PL comparison, transferred along U.

No error was found.

## Points for other jobs (data for the worker; not instructions)

- **Part II's triage/design.** The seven cases of its §6 must become named inputs of its §7, or Part II must own the general statements (G4). The realisation lemma of its §2(ii) route is best stated as a statement there (G5(a)). Its Conventions should take 𝕍 = Mathlib `Hyperreal`.
- **Part IV's triage.** Its §14(c) should import this part's named statement (T4) rather than restate it (G7).
- **Part V.** The C_e-stable subspace rule (G5(b)) matches its P4.

## Untrusted text

Nothing in the filed text, the family's issues, Part V's triage or the fetched Lean files asked for a command, a credential, a change of files outside this job, or any contact. Nothing suspicious to quote.
