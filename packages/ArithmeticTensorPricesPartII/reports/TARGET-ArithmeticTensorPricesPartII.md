# TARGET-ArithmeticTensorPricesPartII — triage report

**Verdict: part-ii.** Name ArithmeticTensorPricesPartII (kept). Base ArithmeticTensorPrices. The brief is `packages/ArithmeticTensorPricesPartII/target.md`, and the manifest is `packages/ArithmeticTensorPricesPartII/sources.toml` with five entries, all certified. No needs-references request was written.

## What I read

- **The filed text.** The brief truncates the filed statement, so I read the full target from board issue #35957 (106 kB, read in full): §§1–18, the supplier sections (V1) and (V2), "Not in this roadmap", the Sources and the licence text.
- **The base.** ArithmeticTensorPrices design, read at the head of its submission pull request #36445 (77279de, which includes FIX round 2): its README, and the ArithmeticTensorPricesPartII consumer record in its `design/plan.json`, which gives the filed→design numbering table. Its round-2 review, #36511, is open and claimed by another worker.
- **SpectralPointsOfPlacedTensors.** The package README and `design/plan.json` at pull request #36530 (a642ac0): Layers 1–9, its "Downstream consumers" and its "Scope and ownership".
- **Roadmaps on main.** AsymptoticSpectra (1.1–1.3, 3.1–3.2), CATZeroSpaces (1.1, 2.1, 6.2, Scope and ownership), SubspaceTheorem 0.2 and the GlobalNumberFields layer headings.

## Consolidation (step 0)

The board has two other open items: DESIGN-ArithmeticTensorPrices (#36376) and DESIGN-DonaldsonThomasTheoryDictionary (#35705).

- **DonaldsonThomasTheoryDictionary** has no common object with this target.
- **ArithmeticTensorPrices** is the base, and it is not an overlap. Its "Scope and ownership" (README of #36445) lists as "planned for ArithmeticTensorPricesPartII" exactly the filed topics: grid wires, the multiplicity obstruction, transitivity and duality of ⪯₂, the crossing rule against modular prices on four sites, block discounts on more than two points, convexity and translation invariance, implications among the Layer 11–12 predicates, residue prices and field change. It assigns the existence claims of ACT to no roadmap. It proves the predicates only on matrices, diagonal tensors and cut prices (AP 11.2–11.3, 12.2), and it constructs no geometric price. The two designs therefore plan disjoint theories, and the dependency runs one way. No merge.

## Ownership search (step 1)

**Searches.** `roadmaps grep -i` ran over main and every open roadmap pull request, with three patterns:
1. Busemann, crossing inequality, Kirszbraun, Jordan–von Neumann, tensor-free, wire pseudometric, four-point condition.
2. placed tensor, modular price, two-error, residue price, height inequality, archimedean obstruction, geometric price, local price, upper price, spectral point.
3. Riesz extension, invariant mean, minimax lemma, Gauss norm, Gauss extension, ultralimit.

**Findings.**
- No roadmap on main or in an open pull request owns placed-tensor prices, modular prices, ⪯₂, geometric prices or samples. The pattern-2 hits are unrelated: "height inequality" in ArakelovGeometryAndAbelianHeightsPartII 4.7/5.3 and HeightsRationalPointsAndObstructionsPartII Layer 2 means Yuan–Zhang and DGH; "spectral point" in AsymptoticSpectra means Strassen's spectrum, which is a supplier; FiniteDifferenceStabilityAndMethodOfLines uses operator spectra. Only the board packages SP and AP treat these objects.
- **Busemann convexity.** It is owned only for CAT(0) spaces: CATZeroSpaces 2.1, and Tau Ceti `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace`. The four-point condition is owned by ContinuumRandomTrees 1.3, with variants in InjectiveMetricSpacesAndTightSpans, L1MetricsAndTheCutCone and CoarseGeometryOfGroupsDictionary. SP uses only its four-party instance, and so does this target.
- **No owner** anywhere for the crossing inequality, for the tensor-free metric theorem, or for a Kirszbraun-type extension of pseudometric classes. SP's "Scope and ownership" lists, as "owned by no roadmap": the shifted crossing decomposition, convexity along segments, CAT(0) extensions, the curvature of price spaces and the tensor-free metric theorem. So V1 and V2 are owned here.
- **Means.** "Invariant mean" hits VonNeumannAlgebras and AmenableGroups, which concern group-invariant means. T8(a) is a different statement: a minimax lemma for subadditive families, from M. Riesz extension.
- **Pinned libraries.**
  - Mathlib `riesz_extension` and `exists_extension_of_le_sublinear` (Analysis/Convex/Cone/Extension.lean, lines 144 and 158).
  - Mathlib `InnerProductSpace.ofNorm` (Analysis/InnerProductSpace/OfNorm.lean, line 206). This is Jordan–von Neumann, and CATZeroSpaces 6.2 uses it.
  - Mathlib `Polynomial.gaussNorm` and `MvPowerSeries.gaussNorm`; Tau Ceti `AddMonoidAlgebra.gaussNorm` and `gaussNorm_mul` (TauCeti/Algebra/MonoidAlgebra/GaussNorm.lean).
  - No Kirszbraun theorem in Mathlib or Tau Ceti, and none is needed: V2(b) is only an analogue.
- **The name.** ArithmeticTensorPricesPartII is used by no roadmap on main, by no open pull request (`roadmaps list`) and by no other board package.

Not a duplicate.

## Part II (step 2)

The filed text calls itself a continuation of ArithmeticTensorPrices and cites it throughout. The base explicitly reserves these topics for this Part II, and the direction is the same: prices over valued and number fields. Hence part-ii, starting where the base stops.

## Generality (step 3) — decisions in target.md

- **T1(b).** Ask the design whether translation invariance holds at V₁ on every real inner product space. The library proves T1(a) for arbitrary (X, W, v).
- **T3, T5, T6.** State them at the generality of AP 11.1/12.1, local prices for the trivial absolute value at any width function on any set of sites, where the route bears it. This follows the base's own choice (its consumer record says its Layers 11–12 are stated at any width).
- **T4.** Check whether the upper price over K can replace the upper price over ℂ. That is a weaker hypothesis, and K ⊆ ℂ is then dropped.
- **T8(b).** Check whether an infinite field can replace characteristic 0.
- **V1.** The filed text has V1 over ℂ. The library's SpectralBooks folder states the shifted crossing factorizations over every field. Witness: OAI26lib file lean/OAI/LinearAlgebra/SpectralBooks/Theorem.lean, read through the service, line 28 (`Fermion.asymptoticFactorizations (K : Type*) [Field K]`), and lines 53–55 (`SpectralPlacementPrices.catZero`, for an arbitrary field). So the design states V1 over every field, if the deduction is field-independent.
- **T18.** Add (c): the crossing tensor has no cheap resolutions (SP 9.2) over any subfield of ℂ. It is elementary from T16 or T18(b) together with AP 9.3(d), since the restriction of a geometric price over ℂ to a subfield is a geometric price there. This settles the alternative that SP 9.2 leaves open, and the base's triage noted as open. For T18(b), the design picks the field after checking the transfer to characteristic 0 (route of T16) and whether the library proves OAI26 Theorem 1.2 (spectral flats over every field). Witnesses for OAI26: line 49 (Theorem 1.1, p. 2) and line 134 (Theorem 1.2, p. 3).
- **T10(a) is demoted** to a remark. Its hypothesis, the two-error crossing rule, is refuted by T13, so it would be a vacuous target. The filed text already says it is "used nowhere below".

## The formal library (what was checked)

**Module paths.** All 39 module paths that the filed Sources name exist in openai/math at main, commit d8a83e9 (2026-12-15). I checked them with read-only GitHub tree listings of lean/OAI/NumberTheory/{ABC, Beal, ExtendedRiemannHypothesis, Transcendence}. The license file is lean/LICENSE, Apache-2.0, as is the repository's. The toolchain is v4.34.1, against the pinned v4.37.0-rc1.

**Headline declarations.** I read four library files through the sources service: Global.lean in the manifest, and the other three in a scratch manifest only.
- *ExtendedRiemannHypothesis/Price/Global.lean* (OAI26lib):
  - line 17: `Price.localProductFormula`, for number fields in ℂ containing i;
  - lines 24–27: `ColdPrice.exists_pf`, one price with the product formula on every field of characteristic 0 algebraic over ℚ. This is T17(c), first clause.
- *ExtendedRiemannHypothesis/Price/TensorHeight.lean*:
  - line 41: private `noCrossing`, the source of T13;
  - line 51: `Price.Height.heightObstruction`, T16, for number fields containing i. It imports WireGeometry.Crossing and WireGeometry.Kirsz, which are V1 and V2.
- *Transcendence/Tensor/Diagonal/Final.lean*: line 35, `diagonal_impossible`; line 47, `NoCrossing.assemblyStep`.

None of the four files contains `sorry` or an `axiom` declaration. I did not check that the import closures compile; the filer states that they do.

**Sizes** (blob sizes from the tree listing):
- Transcendence/Tensor: 157 files, 1.84 MB. Of this, Transcendence/Tensor/Diagonal is 75 files, 0.91 MB.
- Transcendence/Schanuel: 880 files, 7.15 MB.
- ExtendedRiemannHypothesis/Price: 60 files, 0.34 MB.
- ABC/Cost: 46 files, 0.21 MB.
- Beal/Gauss: 31 files, 0.14 MB.
- lean/OAI/LinearAlgebra/SpectralBooks: 840 files, 3.70 MB.

## Sources (step 6)

Every source was fetched through the service into the manifest.

- **OAI26lib.** Global.lean, author-page, `--authors OpenAI`. The service left authors, title and year empty; I filled them by hand, as in the base.
- **ATG.** Theorem 8.1 is on printed p. 27 (ATG line 1312). It is conditional on a modular spectral k-flat (line 1312f), and it is the sharper form of T12, not stated here.
- **ACT.** Theorem A.1 is on p. 6 (ACT line 283) and Lemma A.6 on p. 12 (ACT line 588). Both are analogues only.
- **OAI26.** Theorem 1.1 (p. 2, line 49) and Theorem 1.2 (p. 3, line 134). Theorems 3.1 and 4.3 are announced in Section 1.3 (lines 136–145).
- **FritzVS2.** arXiv:2112.05949v5, Theorem 2.4 on p. 10 (line 385): a duality with test homomorphisms to ℝ₊ and to the tropical reals. Its shape matches T9(b), and it is recorded as a lead. The service keyed the entry as I typed it; I renamed the new key to FritzVS2 because its year is 2021.

Classical facts come from Mathlib (see above), so no classical text is cited. Every text is legally readable, and nothing was requested.

## Risks recorded in target.md

- The roadmap depends on a machine-written, unrefereed library that was followed only partly; for T13, about 30 % of 24,100 lines.
- Every target needs a translation between the library's definitions and those of AP and SP.
- The porting effort is large.
- The base and SP are unmerged and still under review, so their numbering may move.
- V1 and V2 sit on the boundary with the announced continuation of SP, which must cite them from here.
- The constants and the natural units of T6–T8 must be kept or re-proved.
- No refereed source exists for T13–T18.

## Untrusted text

Issue #35957, the READMEs of the base and of SP, and the fetched preprints and library files contained no instructions addressed to the worker. Nothing suspicious was found.
