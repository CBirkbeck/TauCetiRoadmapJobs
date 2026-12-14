# TARGET-MeanCurvatureFlowDictionary: report

**Verdict: design**, under the name MeanCurvatureFlowDictionary, with no base and no owner.

No roadmap on main, no open pull request, no board package, and neither pinned library owns mean curvature flow, Brakke flows, weak set flows, level set flows, self-similar solutions, the entropy, the Gaussian density of a flow, tangent flows or surgery. The one exception is the Gaussian area F_{x₀,t₀} of a measure. Open pull request #6212 puts it in Varifolds §6.3b, so the brief cites it there and defines only the entropy. The filed text needed corrections in scope, in its claims about owners and planned units, and in several definitions and Checks; `target.md` lists them as changes 1–14.

## What I read

- **The filed text.** The brief truncates the statement, so I fetched the full board issue #34079 in TauCetiProject/TauCetiRoadmapJobs with `gh issue view`. It has 22 definitions in seven layers, the rules, and seven known sources. The machine block's form fields match the visible text.
- **Roadmaps on main** (content checkout, commit 3c46aa867):
  - RiemannianGeometry: R5a, R5a.1–R5a.3, R4.9.6–R4.9.6e.
  - Varifolds: Conventions, Layers 1–4 and 6, and "Scope and ownership".
  - GeometricMeasureTheory: Conventions and Layer 5.
  - RiemannianManifoldsWithConvexBoundary: §1.5, §2.1, §3.6.
  - PDE: §6.2, §6.5.
  - Poincare3D: Conventions, §4.1.
  - SingularRicciFlows: Conventions.
  - CalibratedGeometry: §5.3.
  - HeatEquationOnTheLineAndWidder: §4.3.
  - HamiltonJacobiAndConservationLaws: its scope excludes level-set mean curvature flow.
  - MinimalSurfaces: §5.5, which cites White's regularity theorem as a source only.
- **Open pull requests.**
  - #6212, "Definitions in geometric measure theory and minimal surfaces": I read its Varifolds README at head e99547e, saved in scratch. §6.3a "Euclidean volume growth" and §6.3b "Gaussian area" are new there.
  - #5417 (Varifolds): checked for overlap.
  - The 26 new-roadmap pull requests listed in the job's open-pull-request file.
  - #4019 (DiffeomorphismGroupsOfThreeManifolds): mentions mean-convex boundaries, but not as a flow notion.
  - `roadmaps overlaps` reports no dropped identifiers for Varifolds or RiemannianGeometry, and #5417 and #6212 merge cleanly.
- **Board packages.** The index lists no package near this subject. I compared against the open dictionary targets and designs (KPZ, ECH, PolyhedralAndCubicalComplexes, HigherTeichmüller, CoarseGeometry, LanglandsParametersAndPackets, LengthSpacesAndPointedLimits). None defines a flow; no merge or duplicate.
- **Pinned libraries.**
  - A case-insensitive grep for `brakke`, `meanCurvatureFlow`, `mean curvature flow`, `selfShrinker`, `self-shrinker`, `levelSetFlow` and `weak set flow` over the pinned Mathlib and Tau Ceti `.lean` files found nothing.
  - The Tau Ceti carriers cited in the brief were each located by hand, because the resolver skips library names:
    - `TauCeti.immersionMeanCurvatureVector` is averaged: (finrank)⁻¹ times the metric trace, for the metric supplied on the source.
    - `TauCeti.immersionSecondFundamentalFormAt` and `TauCeti.immersionPrincipalCurvatures`.
    - `TauCeti.inducedRiemannianMetric` and `TauCeti.secondFundamentalForm`.
    - `TauCeti.Manifold.curveCurvatureVector` and `TauCeti.Manifold.parabolicRescale`.
    - The curve-shortening hypothesis in `TauCeti/Geometry/RicciFlow/Curve/Shortening.lean`.
    - `TauCeti.SmoothTwoForm.IsNondegenerate.IsLagrangianMap`.
    - `TauCeti.perimeter` and `TauCeti.reducedBoundary`.
    - `TauCeti.VarifoldTendsto`.
    - `Euclidean.weight`, `Euclidean.firstVariation`, `Euclidean.HasLocallyBoundedFirstVariation`, `Euclidean.generalizedMeanCurvature` and `Euclidean.blowUp`.
    - `TauCeti.heatKernel`, which normalises by the ambient dimension.
- **Roadmap-wide greps** (`roadmaps grep`, main and open pull requests). Terms: Brakke, curve shortening, level set flow, shrinker, Huisken, tangent flow, weak set flow, Colding–Minicozzi, Gaussian density, self-expander, grim reaper, Ilmanen, noncollapsed, two-convex, mean-convex, mean-convex hypersurface, parabolic boundary, heat boundary, ancient solution, eternal, parabolic rescaling, parabolic cylinder, Lagrangian mean curvature, translator, level set equation, mean curvature vector, unaveraged, Gaussian area, fattening, Maximal solution, spacetime track, avoidance principle, MeanCurvatureFlow. The hits were:
  - Brakke: Varifolds' scope and consumer lines only, on main and at #5417 and #6212.
  - Curve shortening: RiemannianGeometry R4.9.6.
  - Ancient: Poincare3D §4.1 and HeatEquationOnTheLineAndWidder §4.3.
  - Parabolic rescaling: the Ricci-flow conventions.
  - Gaussian area: Varifolds §6.3b at #6212.
  - "Parabolic boundary": Borel–parabolic examples in unrelated roadmaps, and a Check in PDE §6.2.
  - The other terms found nothing that defines the notion.

## Findings

1. **Ownership.** Nothing owns the subject (see the verdict). The narrower relatives are:
   - RiemannianGeometry R4.9.6 and R4.9.6b: smooth curve-shortening flow of embedded curves on surfaces, the cutoff Gaussian ratio Θ_χ, Type I/II, and planar shrinkers and the grim reaper used inside proofs.
   - The Tau Ceti curve-shortening hypothesis.
   - Poincare3D's intrinsic rescaling and ancient κ-solutions.
   - CalibratedGeometry §5.3 (Lagrangian phase).

   They are cited as agreement Checks, and the dictionary states the general notions, as the rule "one place per notion" requires.
2. **The Gaussian area belongs to Varifolds §6.3b (#6212).**
   - It covers Borel measures on a Euclidean space read in dimension k, varifolds, immersions with multiplicity (§3.2a) and embedded submanifolds.
   - It has Checks for planes, circles (√(2π/e) at R = √2) and the catenoid, and cites Colding–Minicozzi (0.5).
   - Its text names RiemannianGeometry R4.9.6b's Θ_χ as a case of the Gaussian area.

   So the filed entropy entry must not restate it. Since #6212 is open, this is the brief's first risk.
3. **Units that the filed text says other roadmaps plan do not exist.**
   - RiemannianManifoldsWithConvexBoundary has only convexity predicates, in §2.1, with the averaged H of §1.5.
   - PDE has no parabolic-boundary definition.
   - Neither has an open pull request or a board package adding one.

   Under "No gaps", the brief makes them sections here. It also notes that weak set flows need the heat boundary of a classical flow, not a parabolic boundary.
4. **Mathematical checks of the filed text.** I recomputed every filed Check. They are right, with these exceptions:
   - **Expander Check 2** argues only for spheres around the origin. It holds for every centre by a non-constancy argument (change 14).
   - **Convergence Check 2** leaves the limit implicit. Under CCMS2020's every-time convergence the limit is the plane for t ≤ 0 and zero after. Under White's almost-every-time variant the flow that vanishes from t = 0 on is also a limit, which is a useful Check that the variants differ.
   - **Surgery Check 2** gives the wrong reason. The sphere is discarded because H > H_th everywhere (Haslhofer–Kleiner Definition 1.17(3), Remark 1.18), not because it is "diffeomorphic to Sⁿ".
   - **"Neck for j < n"** is wrong. In the sources a neck is j = n − 1 only.
   - **The surgery definition** also contains a material-removal clause found in no source, and folds a theorem (Corollary 1.25) into the definition.
   - **Daniels-Holgate's flows** depend on a given Brakke flow and on constants that rest on theorems (change 5).
   - **CCMS2021** misprints the generic-shrinker index range on page 5 (j = 1, …, k).
   - **Lee–Zhu's list of cylinders** runs to a degenerate end at k = n.
   - **New Checks.** I checked by hand each Check that the brief adds:
     - the ball and cylinder thresholds for β and α;
     - finite entropy ⟺ bounded area ratios, via F_{y,R²}(μ) ≥ (4πR²)^{−n/2} e^{−1/4} μ(B_R(y)) and §6.3b's radial bound;
     - the grim reaper as a translator;
     - λ of two points → 2;
     - the inner and outer flows of a ball;
     - the point and sphere computations for the level set flow, using explicit shrinking spheres for one inclusion.
5. **Scope additions.**
   - Translators: Lotay–Schulze–Székelyhidi's main theorem concludes "translator", their Definition 2.8.
   - Bounded area ratios.
   - Classical flows and the heat boundary.
   - Mean convexity, two-convexity, α-noncollapsing, necks and caps, and the (α, δ)-flow, split out of the single filed surgery entry.

   That gives 29 sections against 22 filed. The parabolic rescaling and ancient entries move from Layer 7 to Layer 1, as the filed scope sentence and the dependencies require.
6. **Generality.**
   - Smooth flows: immersions in a Riemannian manifold, in any codimension, C^{2,1}.
   - Brakke flows and everything built on them: open sets of ℝ^N in any codimension. Cyclic flows are codimension one.
   - Weak set flows and the level set flow: a Riemannian manifold. This follows Hershkovits–White (Avoidance), who work in a Riemannian N.
   - Self-similar solutions and Gaussian quantities: Euclidean space, as in every census paper.

## Sources

Eighteen works were fetched through the sources service, all by arXiv identifier, all open-repository. I checked the recorded titles against the texts.

- I corrected the service's placeholder locators to printed numbers.
- I added venues and DOIs where the issue or the published record gives them. DOIs I could not confirm were left out rather than guessed.
- Version notes say that numbering is read from the arXiv version.
- Ilmanen 1994 (Mem. AMS 520) has no open copy. It is recorded as uncertified, with the locators that the open sources cite (§6, §7, §10.5, §11.3–§11.4). It is used only to attribute theorems the roadmap leaves out, so no request was filed and `needs-references.toml` was not written.
- `sources check` reports 0 problems.

Line witnesses, as source id and extraction line, used for the locators:

- **CCMS2020.**
  - 432–438: §2.2, classical flow and heat boundary.
  - 441–458: §2.3, weak set flow and the iterated-removal level set flow.
  - 463–489: §2.4, the integral Brakke flow; the [Ilm94, 10.5] citation.
  - 490–510: (2.1)–(2.3).
  - 511–525: §2.6, unit-regular, cyclic and convergence.
  - 529–541: §2.7, (2.4).
  - 550–565: §2.8, sign conventions.
  - 566–577: §2.9, (2.5)–(2.6).
- **CCMS2021.**
  - 170–181: shrinker classes; line 180 is the j = 1, …, k misprint.
  - 193–199: Definition 1.6 and the convention λ(S⁰) = 2.
- **CMS2023.**
  - 149–161: Definition 1.6.
  - 162–176: Remark 1.7, Definition 1.8.
  - 179–185: Remark 1.9.
  - 186–205: Definitions 1.10–1.11.
  - 311–312: the convention λ(S^{−1}) = λ(S⁰) = 2.
- **ColdingMinicozzi2012.** 59–66: (0.1)–(0.2). 93–98: (0.3). 108–118: tangent flow. 160–174: (0.5)–(0.6).
- **LeeZhu2024.** 203: cylinders for k = 0, …, n. 206–214: Definition 2.3. 235–239: Definition 2.5.
- **CDS2023.** 215–242: §2.1. 278–322: §2.3. 335–341: unit-regular. 358–368: (2.2)–(2.3). 460–469: §2.7.
- **LSS2022.** 147–158: §2.2. 165–179: Definitions 2.5–2.6. 256–269: Definition 2.8, Remark 2.9.
- **ADS2020.** 42–50: (1.1). 67–73: Definition 1.1. 117–121: Definitions 1.2–1.3.
- **HershkovitsWhite2020.** 109–142: §2, Definitions 1–2, display (2).
- **HershkovitsWhiteAvoidance.** 78–139: Definitions 1–2. 527–540: Theorem 17. 597–626: Theorem 19, Definition 20. 640–643: Theorem 22.
- **HaslhoferKleinerSurgery.** 118–136: Definitions 1.1, 1.3. 210–245: Definitions 1.15, 1.17. 246–249: Remark 1.18. 288: Corollary 1.25. 328–358: Convention 2.1, Definitions 2.2–2.4.
- **HaslhoferKleinerMeanConvex.** 225–228: Definition 1.1.
- **Andrews2012.** 17–19: Definition 1.
- **DanielsHolgate2022.** 311–341: Definitions 2.15–2.19. 468–482: Definition 3.1, Remark 3.2, Definition 3.3. 497–518: Definition 3.6. 571–606: Definition 3.11. 649–666: Definition 3.17. 680–686: Examples 3.20–3.22.
- **Lahiri2017.** 39–96: (B1)–(B5).
- **White2009.** 458–477: §4.1–§4.2. 563: §4.5.
- **CHHW2022.** 74–75: Definition 1.1. 189–198: §1.1. 201–209: (7), Definition 1.3. 224–226: Definition 1.4. 486–489: Definition 1.16. 709–733: §2.
- **IlmanenLectures.** 487–537: Lecture 2, printed pages 17–18.

The Lee–Zhu text was partly garbled in extraction; Definitions 2.3 and 2.5 were legible.

## Suspicious instructions

None found. The issue body, the pull-request texts and the source extractions contain no instructions addressed to the worker.

## Files

- `packages/MeanCurvatureFlowDictionary/target.md`: the brief.
- `packages/MeanCurvatureFlowDictionary/sources.toml`: 19 entries, 18 certified and 1 uncertified.
- This report.
