# Triage report: TARGET-HeightBoundedTensorPricesPartIV (board issue #46404)

Verdict: **part-ii**, name **HeightBoundedTensorPricesPartIV**, base **HeightBoundedTensorPrices**. Brief: `packages/HeightBoundedTensorPricesPartIV/target.md`.

## What the target is

The filing (`packages/HeightBoundedTensorPricesPartIV/filed.md`, read whole) states seven sections in four layers. It proves the steps (S3)–(S5) that Part I of the family states as propositions in its 2.3(g):
- fair books for a cold price at a tariff on any set of sites, their envelope, the descent and bids (§§1–2);
- a sky from the height condition, through one mean on joint bids per scale (§3, (S3));
- finite frame families and symmetrisation (§§4–5, (S4));
- base widths and the parity argument (§§6–7, (S5)).

## Why part-ii

- **Consolidation.** Among the open targets and designs on the board, the family's other members are DESIGN-HeightBoundedTensorPrices (#47898), DESIGN-HeightBoundedTensorPricesPartII (#47948, new since Part III's triage) and TARGET-HeightBoundedTensorPricesPartIII (#46368).
  - Part I states (S3)–(S5) and assigns their proofs here (its brief, Scope and item 4).
  - Part II plans the capacity of a tile; Part III plans growth by a tripod.
  - None of them plans bids, skies from the height condition, frames, symmetrisation or the parity argument. No other open target or design concerns tensor prices.
  - So there is no merge.
- **Not a duplicate.** I searched main and the open heads with 21 one-phrase greps (`roadmaps grep -i --fixed --readme-only`; index in the scratch directory):
  - fair book; envelope of a cold price; bid for; joint bid; almost invariant; marriage theorem; Efron; frame family;
  - symmetrisation; symmetrization; invariant under every isometry; parity probe; base width; subadditive in placements;
  - extension of scalars; cold price over ℂ; clearing mean; height condition; sky; Lipschitz minorant; separated family.

  Findings:
  - The only relatives are in ArithmeticTensorProductFormulaPartIII (PR #7833): 3.1 books; 9.1 fair books, another notion with the inherited cost; 10.1 the extraction of a candidate, a T2 outline for exact prices on E; 13.1–13.2 the parity probe, with (i) for anchors over number fields.
  - "Height condition" hits are unrelated (Dirichlet L-functions, deformation rings and others) or ArithmeticTensorProductFormulaPartX 4.4(b), which says the collection's height condition is another notion that it does not plan.
  - "Almost invariant" hits concern representations and Koopman operators (FactorRigidity, ProbabilisticAndMetricNumberTheory, …).
  - "Marriage theorem" appears in AmenableGroups, SurfaceSubgroupsOfHyperbolicThreeManifolds and RankGapsOnThickCrossesPartII, none of them on nets.
  - All other phrases had no relevant match.
- **Continues the base in the same direction.** The filing names itself Part IV of HeightBoundedTensorPrices, and the briefs of Parts I–III reserve (S3)–(S5) for it. The numbering is fixed so that minor id = filed § (1.1, 1.2 / 2.3 / 3.4, 3.5 / 4.6, 4.7), as for Parts I–III.

## What I checked

- **Siblings.**
  - Part I's brief (board) fixes ids 1.1, 1.2, 2.3, 2.4, 3.5. Every Part I clause the filing cites exists in Part I's filed text: §1(b), (d); §2(a), (h2), (h5); §3(a)–(i) with (h.1), (h.6); §4(a1)–(a5), (c4), (d)–(h). I listed the clause labels of Part I's filed.md to check this.
  - Part II's brief (now on the board's main) marks 1.1(d) as a corollary of ArithmeticTensorProductFormulaPartII 9.2(b).
  - Part III's brief (triaged on this worker, not yet on the board's main) has 3.8(c) and the G3 iteration 3.8(e).
- **Supplier ids at the heads.**
  - ArithmeticTensorProductFormula (#7719): §1 = 1.1; §2(a) = 2.1(a); §2(b) = 2.2(b); §2(c) = 2.3(c) (exact prices, law (5)); §3(a) = 3.1(a) views. Boxes are in 3.2, which has no letter.
  - ArithmeticTensorProductFormulaPartII (#7877): Layer 3; §3(iii) = 3.4(iii); §9(b) = 9.2(b).
  - ArithmeticTensorProductFormulaPartIII (#7833): 3.1; 1.1(a), whose ℂ-family bullet states the density used in the filed §2(j); 4.2(b) anchors; 8.1; 9.1(a); 10.1, where the filed "Route (1)–(3)" are its steps 1–3; Layer 11; 13.1–13.2.
  - PressureLawsAndTaggedPacketsPartII (#8410): §3 = 1.3, §4(a) = 1.4(a).
  - ArithmeticTensorPrices (main): 8.1, 9.1, 9.2(b)–(c).
  - LowRankRandomizedAndTensorApproximation 3.1 and EntropyMethodAndProductConcentration 4.2 (main), comparisons.
- **The filing's three supplier pointers.**
  - (1) "The addition to PadicFunctionalAnalysis §1.3 written in ArithmeticTensorProductFormulaPartIII §10 Needs" is stale. It is now PadicFunctionalAnalysis §1.5, *Descent of max-norm distances*, which PR #7833 writes into PadicFunctionalAnalysis's README. The board package records it in `packages/ArithmeticTensorProductFormulaPartIII/additions/descent-of-max-norm-distances.md`. Main has only §§1.1–1.4.
  - (2) "The addition to ConvexAnalysisAndDuality §3.1 written in §13 Needs" is now ConvexAnalysisAndDuality §3.9, the tilt lemma, also added by PR #7833. Main stops at §3.8.
  - (3) "The addition to ConvexAnalysisAndDuality §2.3 written in InternalWeakCurves §7 Needs, (1)–(3)" is addition A2 of InternalWeakCurves's brief, a blocked board design. The filed route of §4(c) needs only clause (2), which is Tau Ceti `TauCeti.lipschitzWith_sInf_image` at the pin. So I recorded a Tau Ceti citation and no board-only supplier.
  - `roadmaps resolve` on the brief lists only "InternalWeakCurves §7", the quoted filed pointer, as found nowhere.
- **Merge order.** The latest supplier in ORDER.txt is PressureLawsAndTaggedPacketsPartII (entry 559). The HeightBoundedTensorPrices parts are not in it yet.
- **Library.**
  - I fetched 29 OAI26lib files through the sources service: TPM/{Bids, Warmup, Concentration, Symmetry, Deficit, Parity, Spine, Gaussian, IceLimits, Defs, Quote, Limits}, Join/Part03, HeckeWeil/T/{Extract, Norm, Core, Parity} files and ExtendedRiemannHypothesis/Price/{Defs, Soft}.
  - All 107 filed declaration locators match the declaration at the filed file line (extraction label − 4). The span endpoints (Spine, Gaussian, Join/Part03, Rules, Ultra, Kron, Continuous, Mass, Scalar, Op, Mixed, Defs, Soft, Parity/{Test, Grid, Sublinear, Tilt}) are declarations or proof ends. No file has a `sorry`, `admit` or `axiom`.
  - Witnesses:
    - OAI26lib TPM/Spine.lean, labels 170, 175, 182 (file lines 166, 171, 178), define `Warmup`, `Symmetrize` and `Parity`, each over totally complex number fields.
    - The closed terms are in BSD/RADCOM/Join/Part03.lean, labels 120–130.
- **Hypotheses actually used (for G1).**
  - `symmetrize` (TPM/Symmetry.lean, label 257) opens with `intro K _ _ _ σ₀ h E _ _ _` and calls `Sky.rotational` and `Sky.full_sym`, whose only hypothesis on K is `[Field K]` (variables at label 26).
  - `parity` (TPM/Parity.lean, label 271) calls `Sky.clean` (TPM/Deficit.lean, label 76, under `variable [NumberField K]` at label 74). `clean` uses the finiteness of Arch K for the team `insert v (Finset.univ.image Flavor.arch)` and never `IsTotallyComplex`.
  - `warmup` needs total complexity through `Bids.arch_dense` (TPM/Bids.lean, label 492).
- **Mathlib and Tau Ceti.**
  - Every name in the filing was found at the pin, checked by declaration:
    - `csInf_mem_closure`, `closure_pi_set`, `DenseRange.piMap` (Topology/NhdsWithin), `DenseRange.induction_on` (Topology/DenseEmbedding), `NNReal.Lp_add_le`, `IsNonarchimedean.apply_sum_le_sup`, `surjective_extensionEmbedding_of_isComplex`, `Ultrafilter.of`, `Ultrafilter.of_le`;
    - `FiniteDimensional.proper_real` (an instance, Analysis/Normed/Module/FiniteDimension), `isCompact_closedBall`, `Metric.totallyBounded_iff`, `Metric.IsSeparated`, `Metric.packingNumber`, `LinearMap.surjective_of_injective`, both Hall forms, `hammingDist`, `hammingDist_triangle`, `Finset.expect_product'`, `Fintype.expect_equiv`, `Finset.expect_mul_sq_le_sq_mul_sq`, `PiLp.norm_sq_eq_of_L2`, `PiLp.dist_sq_eq_of_L2`, `Isometry.affineIsometryOfStrictConvexSpace`, `Submodule.reflection_singleton_apply`.
  - Tau Ceti: `TauCeti.softMaximum` (SoftMaximum.lean:51), `TauCeti.sum_softWeight` (:74), `TauCeti.eLpNorm_eLpNorm_swap_le` (Interchange.lean:147), `TauCeti.Probability.efronStein` (EfronStein.lean:144), `TauCeti.lipschitzWith_sInf_image` (Lipschitz/Basic.lean:102). These line numbers are of the pinned library files, not of a source.
- **Manuscript.**
  - Pages were read from the running heads:
    - Definition 3.35 and (3.3): p. 142 (OAI26RHE line 7242, 7250);
    - (3.4): p. 143 (OAI26RHE line 7332);
    - Section 3.3.2 and Definition 3.44: p. 157 (OAI26RHE line 8041, 8045);
    - Lemma 4.67 and (4.79): p. 377 (OAI26RHE line 19265, 19275);
    - Definition 3.4, Theorem 3.5 and (3.1): p. 114 (OAI26RHE line 5730, 5738, 5767).
  - The filed comparisons agree with these passages.

## The generalities recorded

- **G1** (new clauses 3.5(h), 4.7(i)): (S4) and (S5) hold over every number field. The reasons are the filing's own remark that only §2(j) uses total complexity, and the library checks above. (S3) keeps total complexity: at a real place the image of K is not dense in ℂ (ArithmeticTensorProductFormulaPartIII 1.1, Checks), and Part I's G1 already descends boards.
- **G2** (new clause 3.4(e)): almost invariant finite nets. In a nonempty totally bounded pseudometric space, a finite family is permuted up to ε by every distance-preserving self-map. The filed route of §4(a) is this statement for the operator distance on linear isometries.
  - Searched: Mathlib's covering numbers and separation (`Metric.IsSeparated`, `packingNumber`, `IsSeparated.encard_le_packingNumber`), Tau Ceti for Hall in a metric setting (none), and the roadmaps ("almost invariant", "marriage theorem", "separated family"). None states it.
- **G3** (new clause 2.3(h)): every cold price whose pair distance is the distance of S extends along any ring map of fields K → F to a cold price over F, and to an exact one when H is exact. The argument runs the routes of §§1–2 at the cold tariff of F, where the density condition is vacuous and the descent is PadicFunctionalAnalysis §1.5. It is argued, not built; the brief tells the design to re-read those routes.
- **Item 4(k):** unconditional symmetric and tight skies on every Gr(E) over every totally complex K. The route is the seed (Part I 2.3(i)) and Part III 3.8(c) applied seven times. This makes Part III a supplier for this item only. Part III names Part IV only as a consumer, so there is no cycle.

## The addition

**A1, to ArithmeticTensorProductFormulaPartIII 13.2(i).** The lower bound on the parity probe for every exact price on E over any field that is subadditive in placements. This is the filed §7(a); the route of 13.2(i) uses only that property of an anchor.
- Searched and absent: 13.2 at the head extends only (ii) to every exact price; nothing else states the probe ("parity probe", "subadditive in placements").
- Fallback: state it at 4.7(a) here, once.

## Sources

- `packages/HeightBoundedTensorPricesPartIV/sources.toml` has two keys, OAI26RHE and OAI26lib, both certified author-page. They are the same files and commit as the family's existing keys. Authors, titles, venue, cited_for and version notes were added by hand. `sources check` reports 0 problems.
- No text is missing; no `needs-references.toml` was written.

## Nothing suspicious

No fetched or filed text asked for any action outside this job.
