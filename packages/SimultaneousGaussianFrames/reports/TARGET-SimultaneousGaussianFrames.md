# Triage report: TARGET-SimultaneousGaussianFrames

**Verdict: `design`, name SimultaneousGaussianFrames.** This is a new roadmap, Part I of a
three-part family. Parts II and III are filed separately and cite this part by its section numbers.

## What was read

- The whole filed text (`packages/SimultaneousGaussianFrames/filed.md`, §§1–8 with routes, sources and
  the licence note).
- The siblings' full issue bodies, read-only with `gh issue view`:
  - #45868, SimultaneousGaussianFramesPartII (claimed);
  - #45869, SimultaneousGaussianFramesPartIII (available).

  Part II takes from Part I the items (P1)–(P8), which list §§1.1–1.6, 2.1–2.11, 3.5–3.13, 4.2–4.6,
  4.11, 5.1–5.14 and 6.1–6.13 by number (detailed in target.md, Consumers). Part III cites §§1.1–1.10,
  2, 5.1–5.12, 6.1–6.18, 7.1–7.17 and 8(a)–(b). Both use the filed numbering, so target.md asks the
  design to keep the filed ids.

## Consolidation (step 0)

**Board issues.** I searched the board's issues (`gh issue list --search`, all states) for:
- "SimultaneousGaussianFrames", "Gaussian frames", "frame theorem", "Theorem 7.37";
- "cone(s) with a pairing", "FrameBridge", "RADCOM/C05", "C11/Cal", "Cal/Planes", "limit laws".

Results:
- The only items about this theory are the three parts #45867–#45869.
- "cone with a pairing" also matched #42327, RestrictionToSynchronizedIntervals Part I, which is closed
  and now PR #9486. I read its README at the head. Its Layer 0 "pair-law cones" over a linearly ordered
  field with square roots (HyperfiniteLengthCategoriesPartVI §0.17) carry an order, a trace and shifts,
  with best points of cone losses and tariffs. That is a different structure. It shares the theme of
  minimisers in cones, not the objects, so it gives no merge.
- "limit laws" matched SlopeLawsAndMaximisers (I–III), QuantitativeEquipartition and others. None names
  frames, Gaussian plans or the frame theorem: `grep -i "frame|C05|Gaussian"` on their target.md files
  and on issues #46191, #46258, #46259, #46787 and #47029 returns nothing relevant.

**Other open targets and designs** were compared by object:
- GaussianFamiliesOfFlags I/III (flags of rank lattices);
- QuadraticDistanceLattices (a lattice with a squared distance, segments and a trace);
- GeometryOfPositiveForms I/II (positive definite forms; Moreau envelopes of prices);
- AnalyticRankFromPrimeSums (clipped covariances of Gaussian pairs, at primes);
- HeightBoundedTensorPrices (Gaussian width of cold prices);
- CalibrationOfShiftedHeight (approximation of points of an arena of flags).

None has cones with a pairing, arenas of quadratic tests, Gaussian plans or the calibration statement.
So there is no merge.

## Is it planned already (step 1)

**Roadmaps.** `roadmaps grep` over main and the 562 open roadmap pull requests:
- "Theorem 7.37|FrameBridge|RADCOM/C05|frame theorem|SimultaneousGaussianFrames": only unrelated
  "frame theorems" (CrystallineRepresentationsAndKisinModules, VertexOperatorAlgebrasAndTensorCategories,
  SelmerBoundsForAnticyclotomicTwists, HodgeTateAndCanonicalSubgroups).
- "quadruple inequality": only CATZeroSpaces.
- "inner product at (base|0|vertex)": only LengthSpacesAndPointedLimitsDictionary 3.2.
- "solar map", "optimi[sz]er with … charge", "E‖Q(z, z′)‖": nothing.
- "k-symmetric", "Euclidean factor", "comparison point", "Gaussian plan", "polynomial growth …
  Gaussian", "refinement … grading": unrelated hits only (PeckOrders…, MeanCurvatureFlowDictionary,
  PeriodsAndSpecialValues, TypeCotype, PELModuli, HeegaardFloer, …).
- Lean names `(structure|class|def) (Arena|Room|Plan|Shape)`: only `Plan` in
  NoPatchRuleByDiagonalizationPartVIII and `Shape` in SimultaneousFeasibilityOfPrices, both
  unrelated and namespaced.

**Libraries.** In the pinned Mathlib and Tau Ceti there is no metric Euclidean cone (`EuclideanCone`
appears nowhere; LengthSpacesAndPointedLimitsDictionary 3.1 plans it), no abstract cone with a pairing,
and no vector-valued Gaussian quadratic-map formula (`QuadraticMap` together with `stdGaussian`:
nothing).

**The name.** `roadmaps show SimultaneousGaussianFrames`: no roadmap. The name is absent from
ORDER.txt, from open-pull-requests.md and from every package folder, and the content checkout has no
folder with it.

So it is not a duplicate.

## New roadmap or Part II (step 2)

It continues no existing roadmap. It builds on CATZeroSpaces, LengthSpacesAndPointedLimitsDictionary
and the Gaussian roadmaps only through remarks and the two formulas of 5.1. Verdict: `design`.

## Generality (step 3)

The filed statements are already abstract: cones with laws, data with laws, an arbitrary ultrafilter,
and dense sets. One restriction is route-specific. Arenas have exactly two families of tests
(Bool-indexed in the Lean), while the manuscript's Definition 7.35 and Theorem 7.37 have any fixed
number of blocks; filed §8(b) records the difference. target.md adds the ι-indexed statement as a
final target beside the filed one.

I checked where Part I's routes use "two":
- 5.13 uses "the index other than i". The same route gives ‖G(T_i)‖² + Σ_(j≠i) e(T_i, T_j) ≤
  slope·‖G(T_i)‖ by (V13), 3.5 and 3.6, since Σ_j d_h(G T_i, T_j) = d_h(G T_i, K).
- 6.6 then needs finitely many e(T_i, T_j) → 0, which 6.5 gives.
- The four axes of §7 become ι × {1, 2}, and (†) is a finite-sum principle.

Things I considered and did not make targets:
- Three charges in the optimizer. There is no sum of points in a cone, so a finite list of charges
  would be extra machinery that no route or consumer needs.
- Uniform convergence on compact sets of parameters, as in the manuscript. It follows for (O4) and
  (O5), which are biquadratic in (s, t), but not evidently for (O6) and (O7).

## Suppliers checked (step 5)

**On main:**
- **CATZeroSpaces** (README read):
  - 1.3 `IsCATZeroSpace.dist_sq_add_dist_sq_le` (Reshetnyak), now also in Tau Ceti as
    `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le`, at TauCeti/Topology/MetricSpace/CATZero.lean;
  - 3.2 `IsMinOn.add_mul_dist_sq_le`;
  - 6.1 `isCATZeroSpace_withLp_prod`, not in Tau Ceti (grep `withLp_prod` finds only a measurability
    lemma).
- **FirstOrderOptimization** 3.2: the proximal map, Lipschitz 1, `moreauYosidaResolvent_eq_prox`.
- **GaussianLinearModels** 2.2: `integral_inner_apply_add`, ∫⟪μ+ε, A(μ+ε)⟫ = tr(AS) + ⟪μ, Aμ⟫.
- **QuadraticFormsAndMultivariateTests** 2.4: `covariance_inner_multivariateGaussian`, covariance
  2tr(ACBC) + 4⟪μ, ACBμ⟫.

These supply the two formulas of 5.1. The second formula also needs E⟨z, Az′⟩² = tr(A²) for
independent z, z′, which 5.1's route computes itself. No roadmap states the vector-valued form (grep
in QFMT, StandardDistributions and GaussianLinearModels for independent copies, bilinear forms and
`QuadraticMap`), so it is stated here, and the filing asks for no addition.

**Open pull requests:**
- **LengthSpacesAndPointedLimitsDictionary** (#6314; ORDER line 522). I read 3.1–3.3 at the head:
  - 3.2 holds the recognition from dilations with the inner product at the base point
    (`exists_crossSection_iff`), which is filed Remark (i) and the cited source of 2.1 (last claim)
    and 2.2;
  - 3.3 defines k-symmetric spaces as ℝ^k × C(Z) with the ℓ² metric, which is filed §1.1.

  2.1 and 2.2 follow directly from (R1)–(R3) and (R6): d(a, b)² = ⟨a,a⟩ − 2⟨a,b⟩ + ⟨b,b⟩; ‖σ_t a‖² =
  t⟨a, σ_t a⟩ = t²‖a‖²; σ_0 a = 0 by the pairing test. So the supplier is needed only for the remarks.
- **NonstandardExtensionsAndTransfer** (#8484; ORDER line 529). The filed "§2(e)" is 1.2(e) at the
  head: germs of ℝ along U are Mathlib's `Filter.Germ`. Part III's "§10(c)" is 5.10(c) there.
- **RankAndOrderOfVanishing** (#7620): the programme's end goal. Its README names no frame statement
  (grep "frame|C05|Gaussian|limit law": nothing).

**Unfiled.** ArithmeticSystemsOnShiftedLattices: `roadmaps show` says it is nowhere, and it is in no
open pull request, not in ORDER, in no package and in no issue title. Earlier triages
(SwitchActivationAndDetection, PreparationAtComplexPlacesPartII, AbelianCategoriesWithLength) record
the same and allow only prose. Here it is cited only in the remarks to §§1.1 and 1.6, and target.md
names an existing owner for each comparison.

**Pinned declarations,** checked in the sources:
- Mathlib:
  - `QuadraticMap.associated` (LinearAlgebra/QuadraticForm/Basic.lean);
  - `ProbabilityTheory.stdGaussian` and `ProbabilityTheory.map_pi_eq_stdGaussian`
    (Probability/Distributions/Gaussian/Multivariate.lean);
  - `ProbabilityTheory.IsGaussian.memLp_id` (…/Gaussian/Fernique.lean);
  - `Filter.Germ` (Order/Filter/Germ/Basic.lean);
  - `Nat.cofinite_eq_atTop`.
- Tau Ceti:
  - `TauCeti.GeodesicallyConvex.existsUnique_mem_moreauYosidaResolvent`
    (Analysis/GradientFlow/MoreauYosida/Convex.lean; complete CAT(0), lower semicontinuous,
    m-geodesically convex energy);
  - `TauCeti.integral_inner_toEuclideanLin_sub_integral_eq_trace_mul_covMatrix`
    (Probability/Moments/Covariance.lean);
  - `TauCeti.Probability.integral_mul_mul_mul_multivariateGaussian`
    (Probability/Distributions/Gaussian/MixedMoments.lean, Isserlis).

`roadmaps resolve` on target.md: no cross-roadmap citation or Lean name found nowhere. The tool does
not check names outside TauCetiRoadmap on this host, so I checked those above by hand.

## Consumers (step 5)

- Parts II and III; citations listed in target.md.
- Two applications that are not filed: the roadmap on limit laws for degree functions on ranked
  lattices (FrameBridge/Extraction takes the claim as a hypothesis; Law/Assemble applies it), and a
  C11/Cal application with m = 2. Board searches for "FrameBridge", "C11/Cal" and "Cal/Planes" find
  only this family.

## Mathematics checked

I checked these against the laws:
- **Remark (v) of §1.1, (R5) from (R1)–(R4) and (R6).** The two instances of (R4) give
  |sη − rβ| ≤ δ·d(σ_s y, σ_r b) for s, r ≥ 0, and the algebra δ²D = (δ²+β)² + Λ_b and
  δ²(η+θ) = η(δ²+β) + Λ is correct.
- **Remark (iii).** π(τ_v a) = π a + v; a ↦ (π a, τ_(−πa) a) splits the pairing; π⁻¹(0) is σ-stable.
- **Remark (iv).** The CN limit gives ⟨a,y⟩ + ⟨b,y⟩ ≤ ⟨σ_2 m, y⟩.
- **§3.4.** Δ_c(P′) + Δ_(c′)(P) equals twice a four-term pairing, which (R4) bounds.
- **§5.1.** Variance 2tr(A²) against E⟨z, Az′⟩² = tr(A²).
- **§5.12.** E c(z) = 0; (z₁, z′₂) is standard Gaussian, so the bound averages to 2Ω.
- **§5.13, §6.6, §6.8, §6.9 (5.9).**

I did not recheck 4.9–4.11, 7.11–7.17 and 6.12 in detail. The Lean development proves them by closed
terms; target.md lists this as a risk.

The filed §1.10 agrees with the Lean `Claim`, clause for clause, including the quantifier order (α and
M before m and S), m ≥ 2, dense S_n, membership W_n ∈ S_n and the same ultrafilter.

## Sources

**OAI26RHE.** The manuscript PDF at commit 25d68c0, fetched by the sources service (author-page,
certified; same sha256 as the key OAI26RHE in other packages). Witnesses:
- Lemma 7.8: line 36450, with (7.2) at line 36462 (running head "716" at line 36437);
- Lemma 7.32: line 37599, with (7.17) at line 37601, (7.18) at 37608 and (7.19) at 37621 (head "739"
  at 37583);
- §7.3: line 37952 (head "745" at 37915);
- Definition 7.35: line 37970; Definition 7.36: line 37990; (7.26)–(7.28) at lines 37995, 38001 and
  38013 (head "746" at 37966);
- Theorem 7.37: line 38022, with (7.29) at 38027 (head "747" at 38019);
- "Refining at an optimum": line 38053; "Simultaneous refinement for finitely many flags": line 38078
  (head "748" at 38069);
- (7.30): line 38125; "The Gaussian upper bound is attained": line 38128; (7.31): line 38147 (head
  "749" at 38115);
- "Computation of the covariance": line 38481 (head "756" at 38475);
- "Arbitrary parameters": line 38544 (head "757" at 38525).

Printed page numbers equal the page positions.

**OAI26lib.** The package key is certified through Frames/Defs.lean. The other 18 files (Frames/Room,
Optimize, RefineCharge, Refine, Plan, Stats, Calibration, Axes, Trace, Resize, Theorem, Line, LineCore;
Gauss/Defs, Quadratic; FrameBridge/Input, Extraction; Law/Assemble; C11/Cal/Planes/Sequence) were
fetched into a scratch manifest, so the package keeps a single OAI26lib key. All fetched without
refusal. Extraction line = file line + 4. Witnesses:
- OAI26lib (Defs.lean):
  - `Room`: lines 27–50 (file 23–46, as filed);
  - `Arena`: lines 70–98 (file 66–94);
  - `Move`: lines 121–128;
  - `Valid`: lines 131–174 (file 127–170), all 23 laws in the filed order;
  - `Input`: lines 193–200; `Output`: lines 202–223;
  - `Claim`: lines 226–234 (file 222–230).
- Frames/Calibration.lean `cal`: line 131 (file 127, as filed).
- Frames/Refine.lean `simul_charge`: line 95 (file 91).
- Frames/Theorem.lean `frames`: line 15 (file 11). Its proof runs strong → central → ready → select.
- Frames/Resize.lean `resize_residual`: line 172 (file 168).
- Frames/Trace.lean `ready`: line 157 (file 153).
- C11/Cal/Planes/Sequence.lean `pairs`: lines 88–106, applying the extraction with m = 2 and dense
  sets.

`sources check` on the manifest: 0 problems. Nothing is missing, so no needs-references.toml was
written.

## Untrusted text

No fetched page, issue or file contained instructions to me. The filing's licence note and README
summary were treated as data.
