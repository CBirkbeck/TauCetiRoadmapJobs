# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #6795 at 344a196)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `bca30b5`. The change moves the supplier contracts to the single Mathlib and Tau Ceti pins of `lake-manifest.json`. It rewrites the descriptions of seven library declarations and one sentence of the route of §9.3(b). All 132 cited declarations are in the files the README names at the pins, every rewritten description matches the statement at the pin, and the new remark that the Jacobi comparison lemma gives the bound of step (ii) of §9.3 is correct. There is no finding. One small correction concerns the change: the *Needs:* line of §9.3(a)–(b) does not list the openness lemma its route now cites. One format note is carried over from the previous review on untouched text (§8.16 names no source). Neither blocks, and nothing is left for the human reviewers.

## C01 — The route of §9.3(b) now cites the openness of the geodesic-flow domain, but the *Needs:* line of (a)–(b) does not list it

An implementer who reads the *Needs:* line to see what (b) rests on will miss one of its two flow inputs. The changed route sentence (line 970) cites `TauCeti.Manifold.isOpen_setOfPred_mem_geodesicInterval` for "the domain of the geodesic flow is open". That openness is what makes nearby geodesics exist on a compact subinterval: in ℝ² ∖ {0} the geodesic of v = (1, 0) at (−1, 0) is defined on (−∞, 1), and its neighbours on all of ℝ. The *Needs:* line that closes (a)–(b) (line 984) still lists only `TauCeti.Manifold.contMDiffOn_maximalIntegralCurve_geodesicSpray` among the flow lemmas. Add `TauCeti.Manifold.isOpen_setOfPred_mem_geodesicInterval` to that line, after the smoothness lemma.

## N01 — Untouched text: §8.16 gives neither a source locator nor the sentence that it follows no source

This is carried over from the previous review, and this change does not touch §8.16 (README, line 904 onwards). §§8.10, 8.14 and 8.15 each say that they are derived here. §8.16 states the inclination lemma and the transitivity of the homoclinic relation with a route but says neither. One sentence would do, for a separate pull request: that it is derived here from the Tau Ceti lemma by the route given, or a locator for the inclination lemma in a text already in the References.

<details><summary>What was checked</summary>

The automatic checks all passed, including the targeted build. The only note concerns the form of the `import Mathlib` header and is not a finding. Elaborating `Suggested.lean`, which this change leaves unchanged, gives 16 `sorry` warnings and no error. The check of the direction of supply, that no roadmap cites a supplier later than itself in the merge order and no two roadmaps cite each other, read 36 roadmaps and 134 edges and found no problem. The previous review's one remark, a format note on §8.16, is not repaired. It lies in untouched text and is N01 above. The seeded sample was checked where the change reaches it: §9.2 (through the global-flow and completeness descriptions) and §11.6 (through the volume description), with their BowenRuelle1975 locators. The other sampled sections are untouched and not affected. Locators into the uncertified texts (KatokHasselblatt1995 and others) were not read, and the change alters none of them.

</details>

## Verified sound

The diff changes no statement of the roadmap. The rows cover the changed route, the statement the changed text cites (§9.3 step (ii)), each rewritten library description, and the sampled sections the change reaches.

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §9.3(b) route: domain of the geodesic flow open (`isOpen_setOfPred_mem_geodesicInterval`, Geodesic/Flow/Basic.lean) | flat ℝ² ∖ {0}, v = (1,0) at (−1,0), V(s) = ((−1,s),(1,0)) | nearby geodesics defined on each compact K ⊂ dom γ_v | dom γ_v = (−∞,1), dom γ_V(s) = ℝ for s ≠ 0; K = [0, 0.9] covered for small s | holds |
| same lemma, hypotheses at the pin | the Conventions and §9.3 setting | finite-dim E, boundaryless, C^∞, smooth metric, T2 | Conventions: Hausdorff, finite-dimensional, boundaryless; §9.3: smooth metric. All covered | holds |
| Comparison bullet → §9.3 step (ii), κ = −a² on the reversed geodesic | curvature −4, a = 1, T = 1, t = 1/2 | ‖J_T(t)‖ ≤ ‖w‖ sinh(a(T−t))/sinh(aT) | J̃(u) = J_T(1−u), J̃(0) = 0; monotone ratio gives 0.3240 ≤ sinh 0.5/sinh 1 = 0.4434 | holds |
| `monotoneOn_norm_sq_div_curvatureSine_sq` (Jacobi/Comparison.lean), sharp and κ > 0 | curvature −1, a = 1; sphere κ = 1, J = sin t on (0, 3] | ‖J‖²/s_κ(t−t₀)² nondecreasing on (t₀, t₁] | −1: J_T = sinh(T−t)/sinh T attains the bound; sphere: ratio ≡ 1; at t₁ − t₀ = π, s_κ vanishes | holds |
| `hasDerivWithinAt_inner_alongCurveWithin_self`, now located in Jacobi/Uniqueness.lean | flat J = p + tq; curvature −1, J = eᵗE | (⟨D_tJ, J⟩)′ = ‖D_tJ‖² − ⟨R(J,γ′)γ′, J⟩ | flat: ‖q‖² = ‖q‖² − 0; −1: 2e²ᵗ = e²ᵗ + e²ᵗ | holds |
| Global flow, model "complete space" (`[CompleteSpace E]`, GlobalFlow.lean) | the Conventions' finite-dimensional E; ℝ with v = x²∂ₓ | complete C¹ field on a Hausdorff boundaryless manifold, complete model | finite-dimensional ⇒ complete, so §9.2 is covered; x(t) = 1/(1−t) blows up, so no global flow is claimed there | holds |
| `isCompleteVectorField_of_compactSpace` (Flow/Complete.lean, `omit [CompleteSpace E]`) | M = ∅; S¹ with ∂_θ; ℝ with x²∂ₓ | every C¹ field on a compact boundaryless Hausdorff M is complete | ∅: vacuous; S¹: rotation for all t; non-compact ℝ: blow-up at t = 1 | holds |
| Volume positivity (`chartRiemannianVolume_pos_of_isOpen_subset_source`, Measure.lean) | round unit circle, angle chart, arc (a, b); a Dirac mass | positive on nonempty open subsets of a chart source, hence on open sets | arc volume b − a > 0; m(U) ≥ m(U ∩ source) > 0 by `riemannianVolume_restrict_source`; Dirac fails | holds |
| Change of variables (`PartialDiffeomorph.setLIntegral_riemannianVolume_eq`, ChangeOfVariables.lean) | polar Φ on (0,∞)×(0,2π) → flat ℝ², standard b; b′ = 2b | ∫_target φ dm = ∫_source √det Gram(DΦ bᵢ) · φ∘Φ d(Haar b) | Gram diag(1, r²), weight r: the polar formula; b′: Haar ÷ 4, Jacobian × 4 | holds |
| §9.2(b)–(c) (sample), use of the global-flow descriptions | h ≡ 2 on the constant-roof suspension; R ≡ 1, c = 1/2 | flow of hX on a compact M exists and is C^r | compact ⇒ complete; finite-dimensional ⇒ complete model; return time ∫₀¹ ds/h = 1 | holds |
| §9.2 locators (sample): BowenRuelle1975 Section 1, p. 182; Section 2, pp. 183–184 | text at the locators | passage between diffeomorphisms and flows; special flows | lines 54–61 (p. 182): via suspension; lines 119–125: special flow, continuing on p. 184 | holds |
| §11.6 (sample): BowenRuelle1975 Theorem 5.1, Remark 5.2 | hypotheses at the locators | C² attractor, m-a.e. point of the basin generic for μ⁺; an a.c. invariant measure equals μ⁺ | line 421 (p. 191): C² hyperbolic attractor, basin; line 470 (p. 192): Anosov case, a.c. measure | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.3(a)–(b), changed route | no roadmap; Tau Ceti and Mathlib only | — | — | the openness lemma is missing from the *Needs:* line (C01) |
| §9.3 step (iii), beside the changed comparison bullet | RiemannianGeometry R4.1 (on main) | yes, R4 item 1 | yes: K ≤ κ gives ‖J(t)‖ ≥ s_κ(t)‖D_tJ(0)‖, any sign of κ | unchanged by this pull request |
| §9.3(c), the Anosov property in negative curvature | RiemannianManifoldsWithConvexBoundary §5.1 (on main) | yes, third item of §5.1 | yes: on Hausdorff second-countable boundaryless N the geodesic flow preserves SN, is smooth, global for compact N, with smooth generator; used for N = M | unchanged by this pull request; Euclidean model of that roadmap bridged in the supplier contract |

- Library declarations opened at the pins: all 132 cited names were located in the files the README gives (one, `AddSubmonoid.nonneg`, is generated by `to_additive` from `Submonoid.oneLE`). All seven rewritten descriptions were read against their statements, and nine unchanged descriptions moved from the older pins were spot-checked: `nonempty_contMDiffRiemannianMetric`, `brouwerFixedPoint_closedBall`, `Flow.minimalPeriod_pos_iff`, `charpolyRev_catMap`, `coverEntropyEntourage_finite_of_isCompact_invariant`, `ContMDiff.contMDiff_tangentMap`, `jacobiInitialData_injective`, `exists_isFixedPt_perturbation`, `AddAction.IsTopologicallyTransitive`. No mismatch.
- Pins: `lake-manifest.json` and the checked-out packages are at Mathlib `9a422c5…` and Tau Ceti `f98bd9c…`, the commits the README now names.
- Source locators checked against the text: 4 (BowenRuelle1975 Section 1 p. 182, Section 2 pp. 183–184, Theorem 5.1 p. 191, Remark 5.2 p. 192).
- Record: no heading, layer or item removed or retitled. No `*Needs:*` line or section id changed. No Lean declaration changed. No file changed outside the folder.
- Pull request text: the 132 declarations, the corrected path of the derivative identity, the four description changes and the two replaced "the library lacks" sentences are all at this head as described. The statement that no `*Needs:*` line changes is true, and that omission is C01.
- Other open pull request on this folder: one (marking core roadmaps), which the overlap computation reports as merging cleanly with this one.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, PoincareBendixson, HolderMapsBetweenManifolds, HartmanGrobmanTheorem; nothing shared (the change adds no object, only library citations).
- Downstream use: not re-run. This is an incremental review, and the change touches no headline statement and no Lean declaration.
- Source independence: changed passages only; 7 changed passages compared, none citing a source. They paraphrase pinned library statements in the roadmap's own words, with nothing shared with a source. Largest share as counted earlier: BowenRuelle1975, 46 of 133 mentions. Arrangement not compared again, since the change adds, removes or reorders no layer.
- Research link: Layers 10–11 are the Bowen–Ruelle theory of equilibrium and SRB measures for Axiom A flows (BowenRuelle1975, Theorem 5.1). §8.11's homoclinic relation, proved transitive in §8.16, organises measures of maximal entropy in Buzzi–Crovisier–Sarig (2022). §§2.1 and 10.3 feed Tsujii–Zhang (2023). Rests on the README's Downstream consumers and BowenRuelle1975.

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read. The change alters no locator into them.
- The content of the other open pull request on this folder was not read. Only the computed fact that it merges cleanly with this one was used.

## Source issues

- none

## For the human reviewers

- none
