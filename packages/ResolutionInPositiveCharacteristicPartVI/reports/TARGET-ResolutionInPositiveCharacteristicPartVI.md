# Report: TARGET-ResolutionInPositiveCharacteristicPartVI

**Verdict:** `part-ii`, name ResolutionInPositiveCharacteristicPartVI, base ResolutionInPositiveCharacteristic. Written: `target.md` and `sources.toml` in `packages/ResolutionInPositiveCharacteristicPartVI/`. No references request: `needs-references.toml` was not created.

## What I read

- **The whole filing** (`packages/ResolutionInPositiveCharacteristicPartVI/filed.md`): 16 sections in 3 layers, the Needs lines with five proposed supplier additions, and the Known sources.
- **The family's triage and design files:**
  - Part IV's `target.md`, in full: G4 carriers, G8 renaming of "Cartier frame" and "motion", G11 ids, G12 shared perturbation steps.
  - Part II's `target.md`.
  - Part II's design README, read from the branch `chris-x64/DESIGN-ResolutionInPositiveCharacteristicPartII` in the board checkout. It fixes *p-bases of rings* as DerivedDeRhamCohomology §0.27, clauses (a)–(g), and *valuation p-bases* as DefectOfValuedFields §2.7.
  - MetricUltraproductsOfNormedRings' `target.md` and package README, to map the filed MUNR numbering to design ids.
- **Part VII's filing** (board issue #40831, read-only through `gh issue view`; open target with no file on the board).
  - It takes this part's §§15, 16, 12, 7(ii)–(iii) and 5 as (VI.1)–(VI.5), "given Part VI".
  - It cites "Part VI §7's addition to DVF §4.1" for comparison.
  - Its §1(a)(i)–(ii) is the same perturbation statement as FR/NormedLift.lean, which this part's §4(ii) and §13(ii) take by statement. This is decision G7.
- **Supplier sections on main**, checked against what the filing uses:
  - ProfiniteCohomologyPartII §§1.1–1.3 (Layer 1 ends at §1.6);
  - TropicalAndBerkovichArithmetic §§0.1, 0.7, 0.8, 0.13–0.16, 0.17, 0.17a, 0.25 (Layer 0 ends at §0.32);
  - AdicSpacesPartII §R0.5 and the cross-norm block of §R0.18, *banach-completed-tensor-field-exactness*, which asks for a complete, nontrivially valued K (Layer R0 ends at §R0.22 on main);
  - SchemeAndStackFoundations §0.7 (Layer 0 ends at §0.31);
  - GroupSchemesOverABase §4.7 (π₀ through the largest étale subalgebra, finite type);
  - DefectOfValuedFields §4.1 (Layer 4 has only §4.1);
  - PadicDifferentialEquationsAndRigidCohomology §RD.0.33;
  - AdditivePolynomialsAndWoundUnipotentGroups §§1.1, 1.5, 1.6; RestrictedPowerSeries §§0.1, 1.1; PadicFunctionalAnalysis §1.3;
  - ClassicalArithmeticCompletion §2.10 (Cartier operators on Laurent series, found by the decimation search).

## Searches for overlap and duplication

**Main README files** (direct grep over `TauCetiRoadmap/` and `Completed/`) for: branch distance, additive substitution, decimat, frame ratio, confined, Newton step, superdiagonal, wound reduction, translation ratio, formal additive homomorphism, jet cancellation, perturbation bound, separated branches, product seminorm, projective tensor, separable over K, geometrically connected (with separable or idempotent).

- No hit for the objects of this part.
- "decimat" found ClassicalArithmeticCompletion §2.10, a comparison for dec_t in §9.
- "superdiagonal", "confined", "Newton step" and "perturbation bound" hit only unrelated uses: knot matrices, optimisation, operator perturbation.
- "geometrically connected" found GroupSchemesOverABase §4.7, the finite-type case of A-SSF.

**Open roadmap pull requests** (`roadmaps grep`) for the same thirteen phrases. "branch distance", "additive substitution", "frame ratio", "wound reduction", "translation ratio", "formal additive homomorphism", "jet cancellation" and "separated branches" have no match on main or in any open pull request. The other phrases hit only the unrelated uses above (the mass pull requests #2772, #3027, #5447 and others).

**Open targets and designs on the board**, compared by object. Only the family touches this material:

- Part IV's design (#41817) excludes it explicitly.
- Part VII (#40831) consumes it.

The rest of the board has no normed fields of characteristic p, unitriangular frames over normed rings, ultrametric tensor products, Berkovich spectra or additive polynomials.

**Pinned libraries.**

- Tau Ceti has:
  - `TauCeti.Huber.BanachModule.productSeminorm`, with `productSeminorm_tmul` (the cross norm over a complete, nontrivially normed field) and `productSeminorm_eq_zero_iff`;
  - `TauCeti.UpperUnitriangularGroup.adjacentHom` and `superdiagonalSubgroup`;
  - `TauCeti.sphericallyCompleteSpace_of_finiteDimensional`;
  - `Submodule.exists_infDist_eq_dist_of_sphericallyComplete`;
  - `PowerSeries.HasGaussNorm.subring`;
  - `TauCeti.IsPBasis`.
- Mathlib has:
  - `spectralNorm_unique`;
  - `smoothingSeminorm`;
  - `Choose.choose_modEq_prod_range_choose` (Lucas);
  - `Ideal.exists_pow_inf_eq_pow_smul` (Artin–Rees);
  - `PrimeSpectrum.isOpenMap_comap_algebraMap_tensorProduct_of_field`;
  - `IsSeparable`, `algebraicClosure`;
  - `AlgebraicGeometry.GeometricallyConnected`.
- Neither library has branch distances, additive substitutions, decimation of frames, or the general cross norm without completeness.

**`roadmaps overlaps ResolutionInPositiveCharacteristic`.**

- No other open pull request changes the base, and no cited id is dropped.
- It reports SchemeAndStackFoundations §0.32 added three times (#4629, #7685, #7690).
- The closest roadmaps in vocabulary (NormalizedLinksAndModelFunctions, LocalUniformization, NashBlowups) are neighbours of Part I, not of this part.

## Supplier ids

Checked at main and at the heads of the open pull requests that change each supplier, with `roadmaps show --pr`.

| supplier | where it ends | planned addition |
|---|---|---|
| ProfiniteCohomologyPartII Layer 1 | §1.6; no open pull request | A-PCII at §1.7 |
| TropicalAndBerkovichArithmetic Layer 0 | §0.32; no open pull request | A-TBA at §0.33 |
| AdicSpacesPartII Layer R0 | §R0.22 on main and #2772; #4629 adds §R0.23 | A-ASII at §R0.24 |
| SchemeAndStackFoundations Layer 0 | §0.31 on main; #7690 adds §0.32, #7685 ends at §0.34, #4629 also adds a §0.32 | A-SSF at the first free id, at least §0.35 |
| GroupSchemesOverABase Layer 4 | #7673 adds §4.10 | alternative A-SSF home at §4.11 |
| DefectOfValuedFields Layer 4 | §4.1; no open pull request | A-DVF at §4.2 |

MetricUltraproductsOfNormedRings is now open content pull request #7675 (draft). The section check reads roadmaps that are not on main at the head of the open pull request that adds them, so MUNR citations should resolve there.

## Locators checked (sources service, OAI26lib at 25d68c0)

The extraction's line = file line + 4.

| file | file lines checked | witness |
|---|---|---|
| Arcs/FrameRatioCriterion.lean | 50 (structure), 109 (`FixesReduction`), 333 (`HasReparametrizedReduction`), 393, 405 (`changeRatio`), 461 (`CartierFrame.woundReduction`), 494 (`CartierFrame.dist_lt_one_and_exists_tate_substitution`) | OAI26lib lines 54, 113, 337, 397, 409, 465, 498 |
| Arcs/FrameRatios.lean | 63 (`PerturbationBound`), 281, 561, 585 (`not_strictAnti_of_frame_gap`) | OAI26lib lines 67, 285, 565, 589 |
| Arcs/AlgebraicFrames.lean | 151, 331 (`exists_algebraic_frame`), 364 | OAI26lib lines 155, 335, 368 |
| Arcs/FrameFactorization.lean | 424 (`exists_frame_factorization`) | OAI26lib line 428 |
| Arcs/BranchDistance.lean | 190 (`SeparatedBranches`), 532, 570 | OAI26lib lines 194, 536, 574 |
| Nonarchimedean/Tensor/Idempotent.lean | 33, 137 (`idempotent_descends`) | OAI26lib lines 37, 141 |

- FR/NormedLift.lean: `IsPBasis.ext_of_near` (:51), `exists_contractive_perturbation` (:61), `exists_contractive_perturbation_over` (:81), `IsPBasis.exists_boundedSeries` (:132). NA/BoundedSeries/Perturbation.lean imports it.
- I read the statements of §§5, 7(ii)–(iii), 12, 16 and §2(iv)'s second clause in full. They agree with the filing.
  - §16: the hypotheses τ contractive with constant term the identity, trivial reduction and τ(X_i) Tate; the conclusion with the degree bound in the identity case (OAI26lib lines 498–516).
  - §2(iv), second clause, assumes `CharP K p` (OAI26lib lines 133–143). The filing's opening sentence of (iv) carries that hypothesis.
- LinearAlgebra/Unitriangular/Superdiagonal.lean was refused ("unrecognised file, not a document"), as other files were in earlier family triages. The refusal went to a scratch missing-file list, not to `needs-references.toml`: the OAI26lib key is certified through other files. §1's locators stay as filed and unverified (target.md, T1 and Sources).
- I fetched the Stacks Project, Section 10.48 (tag 05DV), for A-SSF. Lemma 10.48.2 (037S): geometric connectedness can be tested on finite separable extensions (Stacks line 5425). Lemma 10.48.6 (037W): a geometrically connected algebra induces a bijection on idempotents (Stacks line 5457).

## Why `part-ii`, not a merge or a duplicate

- **Same direction as Part IV.** This part continues Part IV: it supplies five statements that Part IV §14's routes need. It stays within the family's interface scheme (named statements, "given" status). All four earlier parts were triaged `part-ii` with base Part I, so the same verdict and base keep the family uniform.
- **Not a merge with Part IV.** Part IV's triage excludes these objects. The two share only the interface: Part VI cites Part IV's objects and defines none of them.
- **Not a merge with Part VII.** Part VII consumes; it defines none of this part's objects. The one shared statement, the perturbation lemma, is given a single owner (G7), not merged.
- **Not a duplicate.** No owner exists (searches above). The general ingredients are cited at their homes or become five general supplier additions (G6), each checked against the closest existing section:
  - PCII §1.3 is the case S = 0;
  - ASII §R0.18 is the complete, nontrivially valued case;
  - TBA §0.16 is the ℓ¹ archimedean category;
  - GSOB §4.7 is the finite-type case of A-SSF;
  - DVF §4.1 is the case M = K̂.

## Corrections to the filed wording passed to the design

- **Citation translations** (G4):
  - Part IV filed ids go to Part IV's design ids, once that design exists;
  - Part II's "addition to DDR §0.23 (d), (f)" is DDR §0.27 (d), (f);
  - MUNR filed §§3(a), 3(b), 4(a), 4(d), 8(a) are MUNR 3.1 (with 1.5), 2.4, 2.5, 3.4, 5.5(a);
  - PFA §1.3's "pinned library" means the Tau Ceti declarations.
- **Renaming** (G5): follow Part IV's renaming of "Cartier frame" and its decision on "motion".
- **§2(iii)'s idempotent clause** is TBA §0.25 in a stronger form, with no p = 0 hypothesis. It is cited, not re-routed (G8).
- **Homes of the additions** (G6): each goes at the end of a layer, not beside the section the filing names. The ids are those of the supplier-ids table above. A-SSF's default home stays SchemeAndStackFoundations; GroupSchemesOverABase is the alternative.
- **§9's dec_t** is ClassicalArithmeticCompletion §2.10's Λ_0 (G8).

## Not done or left open

- Part VII's own triage is not this job. target.md says what it should cite: the five targets, Λ, A-DVF, and P (G7).
- **Characteristic 0.** Whether §2(iv)'s second clause holds in characteristic 0 is not settled by the source. The route needs Frobenius powers of bounded rank, and Newton iteration does not keep the rank bounded. The target keeps the Lean's characteristic p and makes no claim.
- **Unread files.** I did not read the remaining filed files: Decimation, JetCancellation, PolynomialFactors, AdditiveRelations, Newton, Confinement, AdditiveApproximation, AdditiveSubstitution/*, Tensor/{Seminorm, Pushout, Rank}, BerkovichSpectrum/*, Filtration, Extension, FractionField. Their locators stand as filed and are marked "as filed" in target.md.
- **Supplier texts.** I did not fetch the texts the suppliers already record for the additions (KL15, Scholze's Berkovich Motives, KN, Warner89). The design checks their manifest status when it writes the units.

## Suspicious text

None. The filing, the Part VII issue and the fetched files contain no instructions addressed to the worker.
