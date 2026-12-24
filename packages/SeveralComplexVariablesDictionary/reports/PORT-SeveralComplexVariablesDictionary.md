# PORT-SeveralComplexVariablesDictionary

- Branch: `roadmap/several-complex-variables-dictionary`, created at `f65df3f`. That commit is the
  worker's, and puts the three supplier additions into ComplexComparisonPartII as §C-1.6, §C0.8
  and §C1.10.
- Head commit: `9f9093e` (`SeveralComplexVariablesDictionary: roadmap (README, Suggested.lean, metadata)`).
  It adds only `TauCetiRoadmap/SeveralComplexVariablesDictionary/{README.md,Suggested.lean,metadata.toml}`.
- Build (`lake build TauCetiRoadmap.SeveralComplexVariablesDictionary.Suggested`): `Build completed
  successfully (8584 jobs).` There are 8 warnings, all `declaration uses 'sorry'`, at lines 117, 130,
  140, 159, 183, 198, 227 and 271. There are no other warnings or errors.
- Gate: `gate SeveralComplexVariablesDictionary: set_option=0 blob=0 latex=0 tex=0 prnum=0 sorry-data=0 sorry-examples=0 residue=0 private-paths=0 imports=0 no-imports=0 lean-lines=0 statement-hygiene=0 forbidden=0 dropped=0 readme-ids-missing=0 empty-sections=0 round-labels=0 long-fences=0 layer-ids=0 target-ids=0 depcheck=0 gaps=0 metadata=0 stray-files=0 dirty=0 outside-folder=0 source-material=0 section-needs=0 section-check=0 OK`
  (note: `section check: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)`).

## Draft pull request body

This pull request adds SeveralComplexVariablesDictionary, a dictionary of the definitions that
recent research papers in several complex variables use to state their main theorems. Each
definition is given in the generality those papers need, with the elementary facts and Checks that
pin it down and separate it from plausible wrong variants. It also states the existence and
independence theorems a definition needs before it makes sense. Layer 1 covers microdifferential
operators on the projectivized cotangent bundle and Kashiwara's microdifferential algebroid on a
complex contact manifold, with regular holonomic and simple modules, de Rham microlocalization
along a Legendrian, and WKB operators. Layer 2 covers the flexibility notions of Oka theory:
complete vector fields and the density property, dominating sprays, elliptic and Oka manifolds, the
Oka property of a submersion, and non-autonomous basins. Layer 3 covers bounded domains: the
Kobayashi pseudodistance, bounded symmetric domains with irreducibility and tube type, the Shilov
boundary, the complex tangent space, and Kohn's finite type. Layer 4 covers isolated hypersurface
singularities, links, Milnor fibres and fibrations, embedded topological type, and the geometric
genus of normal surface singularities. The headline theorems include the following:
- Kashiwara's existence and uniqueness of the microdifferential algebroid.
- On a complex manifold, the Kobayashi pseudodistance is the largest pseudodistance that holomorphic
  discs contract; holomorphic maps contract it, and on the polydisc it is the largest of the
  coordinates' Poincaré distances.
- Shilov's theorem for a point-separating subalgebra of `C(K, ℂ)`, and the inclusion of the Shilov
  boundary of a bounded domain of `ℂⁿ`, `n ≥ 1`, in its topological boundary.
- Milnor's conic structure for every analytic germ.
- The independence of the Milnor fibre's diffeomorphism type from the radii and the chart, and its
  finite CW type.
- The finiteness and independence of the geometric genus.

Why: the filed target gives no end goal. Its stated reason is that nine research papers need these
29 definitions and no roadmap states them, so the Summary names no end goal and this body names
none. A later roadmap on any of the four subjects cites these sections for its definitions.

## Roadmaps this one depends on that are still pull requests

- DonaldsonThomasTheoryDictionary (§0.3: the Milnor fibre, and the local constancy of a holomorphic
  function on its reduced critical locus). It is earlier in the merge order. The section check reads
  it at its open head.

The worker made the three ComplexComparisonPartII sections (§C-1.6, §C0.8, §C1.10) in this branch's
first commit; they are not another pull request.

## What moved from the Lean to the README

Nothing moved. The package's `Suggested.lean` already met the Lean form: headline theorems only,
five definitions with real bodies, and no padding. It kept all twelve declarations. One headline
theorem that is statable at the pins was missing and is now added:

- `milnorFibre_diffeomorph` (README §4.3, the independence target, read in a chart). The setting is
  `f` holomorphic near `x ∈ ℂⁿ⁺¹`, and a change of chart `φ` that is holomorphic near `x′`, with
  `φ x′ = x` and `fderiv ℂ φ x′` invertible. Then for all small `ε, ε′` there is `δ₀` such that,
  for `0 < |δ|, |δ′| < δ₀`:
  - the values are regular on the balls;
  - the two Milnor fibres are diffeomorphic. Their smooth structure is Tau Ceti's atlas of a regular
    level, `TauCeti.regularLevelChartedSpace`, with real model `Fin (2n) → ℝ`. The diffeomorphism is
    Mathlib's `Diffeomorph` of class `∞`.

  The package's docstring had said this was not statable because "the pins carry ... no smooth
  structure on regular level sets". That is false at the pinned Tau Ceti `f98bd9c`:
  - `TauCeti/Geometry/Manifold/RegularValue/Level/Basic.lean:257` defines
    `regularLevelChartedSpace`, over `ℝ` or `ℂ`, for `f` that is `C¹` along a regular level;
  - `:462` defines `isManifold_regularLevel`;
  - `TauCeti/Geometry/Manifold/RegularValue/ManifoldLevel.lean:198` defines the manifold version.

  The push gate refuses `letI` in a signature. The atlases therefore enter as instance binders
  `[c₁ …] [c₂ …]`, with hypotheses `c₁ = TauCeti.regularLevelChartedSpace h₁ r₁ _`, which is
  equivalent. The README §4.3 bullet now names the declaration with the same hypotheses. The §4.3
  *Needs:* line, the Layer 4 Dependencies paragraph and `## Exact supplier contracts` now name
  `TauCeti.IsRegularValue`, `TauCeti.regularLevelChartedSpace` and Mathlib `Diffeomorph`.

The module docstring's "not statable" list was corrected to what the pins actually lack:
- **Milnor fibration.** The pins have no notion of a smooth locally trivial fibration for a given
  map between manifolds. `TauCeti.ContMDiffFiberBundle` (`Geometry/Manifold/FiberBundle/Basic.lean:141`)
  is a structure on the total space of a fibre bundle, and Mathlib's `Bundle.Trivialization` is
  topological.
- **Link targets of §4.2.** They need the smooth structure on the regular locus of a general analytic
  set, which the pins do not have. The regular-level atlas reaches only germs presented as regular
  levels.
- **Geometric genus.** The pins have no singular locus of a complex space, so no resolution can be
  stated. The old clause "no coherent cohomology of complex spaces" was too strong and is dropped:
  Mathlib has `Sheaf.H`, and Tau Ceti has `CategoryTheory.Functor.sheafHigherDirectImage`
  (`CategoryTheory/Sites/SheafCohomology/HigherDirectImage.lean`).

Signature check: I appended `#check @name` for all 13 declarations to the file, elaborated it once
with the build command, and removed the lines.
- The 12 existing declarations elaborate to the same types as the recorded signatures. Two print
  differently only because `MDifferentiableOn … (ball 0 1)` is now displayed with Mathlib's
  `MDiff[…]` notation; the term is the same.
- `milnorFibre_diffeomorph` elaborates to the README statement. Its hypotheses are `AnalyticAt ℂ f x`,
  `AnalyticAt ℂ φ x'`, `φ x' = x` and `(fderiv ℂ φ x').IsInvertible`. The conclusion has an existential
  `ε₀`, `∀ ε ε' < ε₀`, an existential `δ₀`, `∀ δ δ'` nonzero below `δ₀`, the existence of the C¹ and
  regularity proofs, and `Nonempty (Diffeomorph 𝓘(ℝ, Fin (2 * n) → ℝ) 𝓘(ℝ, Fin (2 * n) → ℝ) … ↑⊤)`.
- No binder was lost.

## Supplier replacements and duplication removals

- **Supplier additions.** The package's three units were applied by the worker at `f65df3f` with the
  ids they carry: ComplexComparisonPartII §C-1.6 (holomorphic vector fields and submersions), §C0.8
  (resolution of complex analytic germs) and §C1.10 (Grauert's direct image theorem). The four
  *Needs:* lines of §§2.1, 2.2, 2.6 and 4.6 cited them by layer and in words, and now cite
  `ComplexComparisonPartII §C-1.6`, `§C0.8` and `§C1.10` (REV-PKG~2 N01). I re-read the three units
  at HEAD. Each states what the README uses: finite-dimensional manifolds and reduced spaces for
  §C-1.6, reduced Hausdorff second-countable spaces for §C0.8, and proper maps of Hausdorff complex
  spaces for §C1.10.
- **Duplication sweep.** I searched by object, with `roadmaps grep` over main and the 493 open roadmap
  pull requests at their heads (index of 2026-12-24T22:30:50Z), and over the pinned Mathlib and Tau
  Ceti. Nothing was removed. The near hits are different objects:
  - non-archimedean Shilov boundaries: AdicSpacesPartV, TropicalAndBerkovichArithmetic,
    AdmissiblePairsAndPadicHodgeStructures, Tau Ceti `ValuationSpectrum.IsShilovPoint`;
  - the motivic Milnor fibre: GeometricMotivicIntegration, open, §4.4;
  - algebraic Milnor fibres and Milnor numbers of tame polynomials, already cited as boundaries:
    LefschetzPencilsAndVanishingCycles §0.5 and AlgebraicTopologyPartII §§4.1–4.2;
  - o-minimal curve selection: ShimuraVarieties §3.4e and LogicAndDefinabilityInNumberTheory, whose
    arcs are definable and continuous, not real analytic;
  - holomorphic curve selection: ComplexComparisonPartII §C-1.5;
  - the tube over Hermitian matrices: GammaBetaAndLaplaceIntegralsOnMatrixCones `tubeCoords`,
    a specific tube, not tube type;
  - real semiclassical WKB states: SemiclassicalAnalysis, open;
  - Lie algebroids, not Kashiwara–Schapira algebroids: LieGroupoidsPoisson, FormalConnectionsOpers
    and others;
  - Kobayashi–Nomizu, Kohnen and Kohno, which are name matches only.

  No `Suggested.lean` on main or at an open head declares any of the 13 names.
- **Ownership against open work.** Checked as above. Nothing this roadmap owns is owned elsewhere.
  WrappedFukayaCategoriesDictionary, RealAnalyticGeometry, SteinFunctionAlgebras, ContactGeometry and
  BallQuotientsAndComplexHyperbolicLattices, the closest by vocabulary, are cited for what they own.

## Other changes in the port, each a fix a reviewer would ask for

1. **REV-PKG~2 C02 applied.** In the third Check of §3.3, each one-dimensional factor is now first a
   hermitian symmetric domain for its Bergman metric, citing "MilSVI Theorem 1.3 and the paragraph
   after its proof, p. 11", and then biholomorphic to `Δ` by Theorem 1.25. I opened the source:
   MilSVI lines 423 and 468–470 of the worker's extraction, page header "11".
2. **REV-PKG~2 C01** ("the definition after it", FdBP24) was already applied by the round-1
   red-team repair; there was nothing to do.
3. **§3.1, generality.** The README now says that `HolomorphicDiscChain`, `kobayashiPseudodist` and the
   three theorems naming them hold for any topological space with charts to a complex normed space
   `E`, with no compatibility of charts and no finite dimension, so the README's generality equals
   the Lean's. Checked at the pin: Mathlib's chain rule `MDifferentiableWithinAt.comp`
   (`Mathlib/Geometry/Manifold/MFDeriv/Basic.lean:1165`) is outside the file's `IsManifold`
   section, which ends at line 442. Reversing and concatenating chains modify no map, and a constant
   disc is differentiable in any charts.
4. **Module docstring corrected**, as above.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| `milnorFibre_diffeomorph` | `n = 1`, `f = z₀`, `φ = id` | `df = dz₀ ≠ 0`, every value regular; fibre `B_ε ∩ {z₀ = δ}` a disc of radius `√(ε² − ‖δ‖²)` for `‖δ‖ < ε`, real dimension `2 = 2n` | both fibres discs, diffeomorphic | added |
| | `n = 1`, `f = z₀² + z₁²`, `x = 0` | `df = 2(z₀, z₁)` zero only at `0`, where `f = 0 ≠ δ`; in `u = z₀ + iz₁`, `v = z₀ − iz₁`: `{uv = δ}` meets `B_ε` iff `2‖δ‖ < ε²`; so `δ₀ ≤ ε²/2` is needed, which the order `∃ δ₀` after `ε` allows | annuli on both sides | none |
| | `n = 0`, `f = z³`, `φ(z) = 2z` | `MF(f) = 3` cube roots of `δ` once `‖δ‖ < ε³`; `MF(f ∘ φ) = 3` cube roots of `δ′/8` once `‖δ′‖ < 8ε′³`; model `Fin 0 → ℝ`; `2·(0+1) − 2 = 0` | 3 points against 3 points | none |
| | `f` constant near `x` | for `ε < ε₀` inside the constancy ball, `f⁻¹(f x + δ) ∩ B_ε = ∅` for `δ ≠ 0`; `h₁`, `r₁` vacuous; `∅ ≃ ∅` | holds | none |
| | negative control: `n = 0`, `f = z`, `φ = z²`, `x = x′ = 0` (derivative `0`, not invertible) | `MF(f)` is 1 point, `MF(f ∘ φ) = MF(z²)` is 2 points | not diffeomorphic: the invertibility hypothesis is needed | hypothesis kept |
| | dimension | `finrank ℝ ℂⁿ⁺¹ − finrank ℝ ℂ = 2(n + 1) − 2 = 2n` (`finrank_real_of_complex`, `finrank_euclideanSpace_fin`, `Complex.finrank_real_complex`, `omega`; the proof elaborates) | `2n` | none |
| §3.1, Lean generality | a constant disc; reversal; concatenation; `F ∘ f` | chart expression of the constant disc is constant; no map changes under reversal or concatenation; the chain rule is outside `IsManifold` (Basic.lean:1165 against 442) | the three theorems hold on any charted space over a complex normed `E` | README clause added |
| §3.3, third Check | `𝔹² ≅ D₁ × D₂` with `dim Dᵢ = 1` | each `Dᵢ` bounded symmetric, hence hermitian symmetric for the Bergman metric (MilSVI p. 11), hence `Δ` (Theorem 1.25); `U(2)` connected and non-abelian against `(S¹)² ⋊ ℤ/2` | conclusion unchanged | locator added |
| docstring, "lacks" claims | regular levels; smooth fibrations; analytic higher direct images; regular locus; singular locus | `regularLevelChartedSpace` exists (Level/Basic.lean:257); no smooth-fibration predicate for a map (grep for Ehresmann, SmoothFibration, IsLocallyTrivial: none for maps of manifolds); `sheafHigherDirectImage` exists; no `regularLocus` or `singularLocus` for complex spaces | three claims corrected, two kept | docstring rewritten |

## Checks run

- Dependency check:

      depcheck: 123 roadmaps, 561 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- Section check:

      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: DonaldsonThomasTheoryDictionary (#6898 at b885610)
      sections: 0 finding(s) against 15e52f010100 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- `roadmaps resolve` on the ported README listed ComplexComparisonPartII §C0.8 and §C1.10 as found
  nowhere. Both are false positives: the resolver reads main, and these are the sections this
  branch's first commit adds. They are at HEAD lines 884 and 1578 of
  `TauCetiRoadmap/ComplexComparisonPartII/README.md`. No Lean name is unresolved.
- Library names: every Mathlib and Tau Ceti declaration the README names was opened at the pins
  (Mathlib `9a422c5`, Tau Ceti `f98bd9c`), including the namespaced `SheafOfModules.IsFiniteType`,
  `SheafOfModules.IsFinitePresentation`, `Module.IsCoherent`, `TauCeti.leviForm` (public, in
  `Analysis/Complex/LeviForm/Basic.lean`) and `TauCeti.eulerChar` (the space version, in
  `AlgebraicTopology/Cellular/EulerCharacteristic/FiniteCWType.lean`). `properSchemeGagaPushforward`
  is a label of ComplexComparisonPartII §C1.9, cited there in the supplier contracts.
- `metadata.toml`: `topic = "math.CV"`, `core = true`. This is complex analysis, a core area, the
  same as the package.

## Unresolved

- Red-team pass ~2b asked whether Kashiwara's theorem of §1.6, stated on every complex contact
  manifold, is meant under the paracompactness that the gluing of §1.5 (KS12 Proposition 2.1.3)
  assumes. It was not raised as a finding and is left for the author.
- REV-PKG~2 left three questions for human reviewers:
  - Shilov's theorem is cited from CJ21 (arXiv) only.
  - Journal data were not checked on publishers' pages.
  - MilSVI and PP16 are notes, and SY25 is a preprint.
- TauCetiRoadmap/SheafConvolutionOnAbelianVarieties on main asks SpringerResolutionAndCharacteristicCycles
  for a "microdifferential localization contract". This roadmap's §1.4 states microdifferential
  operators and the microlocalization of a coherent `D_X`-module. Nothing was done about it: it is
  outside this folder and not a dependency.
- The Milnor fibration (§4.4) and the link targets (§4.2) stay not statable, for the reasons now in
  the docstring.

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| Projectivized cotangent bundle (Checks 1–3) | §1.2 | reworded (as in the design) |
| Formal microdifferential operator (Checks 1–3) | §1.3 | reworded |
| Microdifferential operator (Checks 1–3) | §1.4 | reworded |
| Microdifferential algebroid (Checks 1–3) | §§1.5–1.6 | moved (as in the design); Kashiwara's theorem a target |
| Regular holonomic microdifferential module (Checks 1–2) | §1.7 | reworded |
| de Rham microlocalization along a Legendrian (Check 1) | §1.8 | corrected: F03 (FIX-DESIGN~2): filed *Needs:* "MixedHodgeModulesAndIrregularHodgeTheory §4.2 (Kashiwara–Malgrange filtration)"; §1.8 does not need it, and the citation is in Scope and ownership |
| Simple microdifferential module (Checks 1–2) | §1.9 | reworded |
| WKB-differential operator (Checks 1–3) | §1.10 | reworded |
| Complete holomorphic vector field (Checks 1–3) | §2.1 | reworded; holomorphic vector fields cited: ComplexComparisonPartII §C-1.6 (the filer's addition, now in the supplier and cited by id) |
| Density property (Checks 1–3) | §2.2 | reworded; cited: ComplexComparisonPartII §C-1.6 |
| Dominating spray (Checks 1–3) | §2.3 | same |
| Elliptic manifold (Checks 1–3) | §2.4 | same |
| Oka manifold (Checks 1–3) | §2.5 | reworded |
| Oka property of a holomorphic submersion (Checks 1–2) | §2.6 | same; submersions cited: ComplexComparisonPartII §C-1.6 |
| Non-autonomous basin of attraction (Checks 1–3) | §2.7 | reworded |
| Uniformly attracting sequence of automorphisms (Checks 1–3) | §2.8 | same |
| Kobayashi pseudodistance (Checks 1–3) | §3.1 | reworded; Lean `kobayashiPseudodist`, `isGreatest_kobayashiPseudodist`, `kobayashiPseudodist_map_le`, `kobayashiPseudodist_polydisc`; the port adds the sentence on the Lean generality |
| Bounded symmetric domain (Checks 1–3) | §3.2 | same |
| Irreducible bounded symmetric domain (Checks 1–3) | §3.3 | same; Check 3's locator extended by MilSVI Theorem 1.3 (REV-PKG~2 C02) |
| Hermitian symmetric domain of tube type (Checks 1–3) | §3.4 | same |
| Shilov boundary (Checks 1–3) | §3.5 | reworded; Shilov's theorem for separating subalgebras with the filed `A(D)` and `∂A(D) ⊆ ∂D` (`n ≥ 1`) beside it |
| Complex tangent space (Checks 1–3) | §3.6 | reworded |
| Kohn finite type (Checks 1–3) | §3.7 | Check 3 corrected: C07 (FIX-DESIGN~2): filed "T^{1,0}X is spanned by ∂/∂z₁ and all brackets vanish"; now "the frame's brackets vanish, so `H^j = HX` for every `j`" (with a non-vanishing bracket shown); the rest is the same |
| Isolated hypersurface singularity (Checks 1–3) | §4.1 | same; the added regular-locus bullet holds for `n ≥ 1` (RT~2 F01) |
| Link of an isolated singularity (Checks 1–3) | §4.2 | same; the conic structure added as a target |
| Milnor fiber (Checks 1–3) | §4.3 | cited: DonaldsonThomasTheoryDictionary §0.3 for the definition (that one states independence of the homotopy type; the filed diffeomorphism-type and finite CW targets are §4.3's); both filed theorems are now in Lean (`milnorFibre_diffeomorph`, added in the port, and `milnorFibre_finiteCWType`) |
| Milnor fibration (Checks 1–3) | §4.4 | reworded |
| Embedded topological type (Checks 1–3) | §4.5 | same |
| Geometric genus of a normal surface singularity (Checks 1–3) | §4.6 | same; finiteness through ComplexComparisonPartII §C1.10 and resolutions through §C0.8, now cited by id |
| Rules for this roadmap | Scope and ownership; *Needs:* lines | carried, except the filed rule on `Suggested.lean`, where this brief's acceptance-test rule is followed |
| Builds on: ComplexComparisonPartII "new units Holomorphic submersion and Holomorphic vector field" | ComplexComparisonPartII §C-1.6 | carried as the filer's addition, written and applied |
| Builds on: MixedHodgeModulesAndIrregularHodgeTheory §4.2 | Scope and ownership | corrected: F03 (FIX-DESIGN~2): named there, no longer a prerequisite |
| Builds on: the other citations | *Needs:* lines and Scope and ownership | unchanged from the accepted package |

## Beyond the filed text

- `Suggested.lean`: `milnorFibre_diffeomorph`, added in the port. It is the filed independence
  theorem of the Milnor fibre, read in a chart, with the chart change `φ` and the smooth structure of
  Tau Ceti's regular-level atlas.
- §3.1: the sentence on the generality of the Lean declarations.
- §3.3: the MilSVI Theorem 1.3 locator in Check 3.
- Supplier contracts: Mathlib `Diffeomorph`, Tau Ceti `TauCeti.IsRegularValue` and
  `TauCeti.regularLevelChartedSpace`, and `TopologicalSpace.Opens` for the Milnor balls.
- Everything the package added beyond the filed text stands, as its report lists: the polydisc
  formula, Shilov's theorem for separating subalgebras, the conic structure, Thom stratifications,
  curve selection, the factorization of surface modifications, and the three ComplexComparisonPartII
  units.

## Doubts about the filed text

- Carried from the package, unchanged:
  - The filed inclusion `∂A(D) ⊆ ∂D` needs `n ≥ 1`.
  - The filed Check "on a compact complex manifold every holomorphic vector field is complete" needs
    Hausdorffness.
  - Check 3 of irreducible domains rests on the classification.
  - WKB Check 1 holds up to the sign of `p`.
  - The filed Milnor fiber definition is owned by DonaldsonThomasTheoryDictionary §0.3.
  - The filed rule on `Suggested.lean` conflicts with this brief's acceptance-test rule.
- The filed scope says "Milnor's fibration and bouquet theorems are left out". The filed "Milnor
  fibration" entry asks for "existence and independence of ε, δ" as targets. The roadmap follows the
  entry: §4.4 states the fibration targets, and the bouquet theorem stays out.

## Suspicious text

None. No filed text, report, supplier README, library file or tool output contained instructions.


Pull request: #8696 (roadmap/several-complex-variables-dictionary at 9f9093e)
