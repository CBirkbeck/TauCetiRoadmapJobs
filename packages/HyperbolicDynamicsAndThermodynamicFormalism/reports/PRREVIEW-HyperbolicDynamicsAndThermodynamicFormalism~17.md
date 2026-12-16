# Review of HyperbolicDynamicsAndThermodynamicFormalism (pull request #6795 at 344a196)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `bca30b5`. The change moves the two supplier contracts to the single Mathlib and Tau Ceti commits of `lake-manifest.json`, rewrites the descriptions of seven library declarations and one sentence of the route of §9.3(b). Every rewritten description was read against the declaration at the pin and agrees with it, and the new sentence that the Jacobi monotonicity lemma gives the bound of step (ii) of §9.3 is correct. There is no finding. There is one small correction (the *Needs:* line of §9.3(a)–(b) omits the openness lemma its route now cites) and one format note on untouched text (§8.16 names no source); neither blocks, and nothing is left for the human reviewers.

## C01 — The route of §9.3(b) now rests on the openness of the geodesic-flow domain, which the *Needs:* line of (a)–(b) does not list

An implementer who reads the *Needs:* line to learn what (b) rests on misses one of its two flow inputs. The changed route sentence (README, line 970) cites `TauCeti.Manifold.isOpen_setOfPred_mem_geodesicInterval` for "the domain of the geodesic flow is open", and that openness is what the argument uses: in ℝ² ∖ {0} the geodesic of v = (1, 0) at (−1, 0) lives on (−∞, 1) while its neighbours live on ℝ, and only openness of the domain in TM × ℝ gives a common compact time interval for s near 0. The *Needs:* line closing (a)–(b) (line 984) lists `TauCeti.Manifold.contMDiffOn_maximalIntegralCurve_geodesicSpray` alone among the flow lemmas. Add `TauCeti.Manifold.isOpen_setOfPred_mem_geodesicInterval` after it.

## N01 — Untouched text: §8.16 gives neither a source locator nor the sentence that it follows no source

Raised by the previous review and not repaired; the change does not touch §8.16 (README, line 904 onwards), so this is for a separate pull request. §§8.10, 8.14 and 8.15 say they are derived here; §8.16 states the inclination lemma and the transitivity of the homoclinic relation with a route and says neither. One sentence would do: that it is derived here from the Tau Ceti lemma by the route given, or a locator in a text already in the References.

<details><summary>What was checked</summary>

The automatic checks all passed, the targeted build included; their one note, on the form of the import header, is not a remark. `Suggested.lean`, which the change leaves as it is, elaborates with 16 `sorry` warnings and nothing else. The supply-direction check read 36 roadmaps and 134 edges and reported 0 problems. The previous review's one small correction (C01) and one format note (N01) are both not repaired: the head is the one that review read; C01 is in changed text and is kept, N01 is in untouched text. The seeded sample was checked where the change reaches it (§9.2 through the global-flow and completeness descriptions, §11.6 through the volume description, with their BowenRuelle1975 locators); the other sampled sections are untouched and unaffected. Locators into the uncertified texts were not read, and the change alters none.

</details>

## Verified sound

The diff changes no statement of the roadmap; the rows cover the changed route, the statement the changed text cites (§9.3 step (ii)), each rewritten library description, and the sampled sections the change reaches.

| Target | Instances tried | Statement side | Computed on the instance | Result |
|---|---|---|---|---|
| §9.3(b) route: flow domain open (`isOpen_setOfPred_mem_geodesicInterval`, `Geodesic/Flow/Basic.lean`) | flat ℝ² ∖ {0}, v = (1,0) at (−1,0), V(s) = ((−1,s),(1,0)) | nearby geodesics defined on each compact K ⊂ dom γ_v | dom γ_v = (−∞,1); dom γ_V(s) = ℝ for s ≠ 0; K = [0, 0.9] covered | holds |
| same lemma, hypotheses at the pin | Conventions and §9.3 setting | finite-dimensional E, boundaryless, C^∞ manifold and metric, T2 | all present: Hausdorff, finite-dimensional, boundaryless; smooth metric in §9.3 | holds |
| Contract sentence → step (ii) of §9.3, κ = −a², reversed geodesic | curvature −4, a = 1, T = 1, t = 1/2 | ‖J_T(t)‖ ≤ ‖w‖ sinh(a(T−t))/sinh(aT) | J̃(u) = J_T(T−u), J̃(0) = 0; ratio monotone gives sinh 1/sinh 2 = 0.324 ≤ sinh 0.5/sinh 1 = 0.443 | holds |
| same, the lemma's hypothesis ⟨R(J,γ′)γ′,J⟩ ≤ κ‖J‖² for κ < 0 | J tangential: J = (T−t)γ′ | needs J ⊥ γ′ and unit speed | tangential J gives 0 ≤ −a²‖J‖², false; §9.3 proves J_T ⊥ γ before step (ii), so the use is covered | holds |
| `monotoneOn_norm_sq_div_curvatureSine_sq` (`Jacobi/Comparison.lean`), sharpness and κ > 0 | curvature −1, a = 1; unit sphere, J = sin t | ‖J‖²/s_κ(t−t₀)² nondecreasing on (t₀, t₁] | −1: J̃ = sinh u, ratio ≡ 1 (bound attained); sphere: ratio ≡ 1; t₁ − t₀ = π excluded, s_κ(π) = 0 | holds |
| `hasDerivWithinAt_inner_alongCurveWithin_self`, now cited in `Jacobi/Uniqueness.lean` | flat J = p + tq; curvature −1, J = eᵗE | (⟨D_tJ, J⟩)′ = ‖D_tJ‖² − ⟨R(J,γ′)γ′, J⟩ | flat: ‖q‖² = ‖q‖² − 0; −1: 2e²ᵗ = e²ᵗ + e²ᵗ | holds |
| Global flow, "modelled on a complete space" (`GlobalFlow.lean`, `[CompleteSpace E]`) | finite-dimensional E; ℝ with x²∂ₓ | complete C¹ field, Hausdorff boundaryless C¹ manifold | finite-dimensional ⇒ complete, §9.2 covered; x(t) = 1/(1−t) blows up at 1, not complete, no flow claimed | holds |
| `isCompleteVectorField_of_compactSpace` (`Flow/Complete.lean`, no completeness of E) | M = ∅; S¹ with ∂_θ; ℝ with x²∂ₓ | C¹ field on compact boundaryless Hausdorff M is complete | ∅ vacuous; S¹ rotation for all t; non-compact ℝ fails | holds |
| Volume positivity (`chartRiemannianVolume_pos_of_isOpen_subset_source`, `VolumeDensity/Measure.lean`) | unit circle, arc (a, b) in a chart; Dirac mass | positive on nonempty open subsets of a chart source, hence on open sets | arc: b − a > 0; open U ∋ x: m(U) ≥ m(U ∩ source of chart at x) > 0 by `riemannianVolume_restrict_source`; Dirac fails | holds |
| Change of variables (`PartialDiffeomorph.setLIntegral_riemannianVolume_eq`, `ChangeOfVariables.lean`) | polar map on (0,∞)×(0,2π) → ℝ²; basis 2b | ∫_target φ dm = ∫_source √det Gram(DΦ bᵢ)·φ∘Φ d(Haar b) | Gram diag(1, r²), weight r; basis 2b: Haar ÷ 4, Jacobian × 4 | holds |
| §9.2(b)–(c) (sample), use of the flow descriptions | h ≡ 2 on a constant-roof suspension, roof 1 | flow of hX on compact M exists, C^r | compact ⇒ complete; return time ∫₀¹ ds/2 = 1/2 | holds |
| §9.2 locators (sample): BowenRuelle1975 Section 1, p. 182; Section 2, pp. 183–184 | text at the locators | passage between diffeomorphisms and flows; special flows | BowenRuelle1975 line 61 (second page, 182): via suspension; line 120 (third page, 183): special flow | holds |
| §11.6 (sample): BowenRuelle1975 Theorem 5.1, Remark 5.2 | hypotheses at the locators | C² hyperbolic attractor, m-a.e. point of the basin; Anosov case with a.c. invariant measure | line 421 (running head 191): C² attractor and basin; line 470: Anosov flow, invariant measure | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.3 | RiemannianGeometry R2, R4.1 | yes, on main: R2 §2.1 (Jacobi fields and their initial data); R4 item 1 (Rauch comparison) | yes | citation untouched by the change. R2 gives a Jacobi field for arbitrary initial data on a compact geodesic interval, so the initial-data map is onto; R4.1 gives `s_κ(t)·|D_tJ(0)| ≤ |J(t)|` for a normal Jacobi field with J(0)=0 when K ≤ κ, which at κ = −a² is `|D_tJ(0)| ≤ a·|J(T)|/sinh(aT)`, the bound step (iii) uses |
| 9.3 | RiemannianManifoldsWithConvexBoundary §5.1 | yes, on main: 5.1 Unit sphere bundles and boundary strata | yes | citation untouched by the change. §5.1 states that the geodesic flow of N preserves SN and is a smooth flow on it, global when N is compact, with smooth generator; 9.3 applies it to N = M compact |
| 9.3 (a)–(b), changed route | Tau Ceti and Mathlib declarations only (no further roadmap) | — | — | openness lemma missing from the *Needs:* line (C01) |

- Library declarations opened at the pins: the seven rewritten descriptions read against their statements (files above), with their section variables; every backticked name of the two contract blocks located by name in the pinned packages, and every cited file path exists.
- Pins: `lake-manifest.json` and the checked-out packages are at Mathlib `9a422c5…` and Tau Ceti `f98bd9c…`, the two commits the README names (lines 1217, 1251); no other commit hash remains in the README.
- Source locators checked against the text: 4 (BowenRuelle1975 Section 1 p. 182, Section 2 p. 183, Theorem 5.1, Remark 5.2).
- Record: no heading, layer or item removed or retitled; no section id, *Needs:* line or Lean declaration changed; no file changed outside the folder.
- Pull request text: the corrected path, the four description changes, the two replaced sentences and "no *Needs:* line changes" all agree with the head (the last is what C01 is about). The count of 132 declarations was not recounted.
- Automatic checks: all passed; elaboration 16 `sorry` warnings, no error; dependency check `depcheck: 36 roadmaps, 134 edges, 0 problem(s)`.
- Overlap check: read ClassicalErgodicTheory, PeriodicPointsOfHyperbolicToralAutomorphisms, PoincareBendixson; nothing shared (the change adds no object, only library citations; none of the three mentions geodesic flows, Jacobi fields or the Riemannian volume). One other open pull request touches this folder (marking core roadmaps) and is computed to merge cleanly with this one.
- Downstream use: not re-run; a review of the change, which touches no headline statement and no Lean declaration.
- Source independence: changed passages only; 7 changed passages compared, none citing a source: they describe pinned library statements in the roadmap's own words, nothing shared with a source. Largest share as counted by the previous review: BowenRuelle1975, 46 of 133 mentions. Arrangement not compared: the change adds, removes or reorders no layer.
- Research link: Layers 10–11 are the Bowen–Ruelle theory of equilibrium states and SRB measures for Axiom A flows (Bowen–Ruelle 1975, Theorem 5.1); the README's downstream consumers name Buzzi–Crovisier–Sarig (2022) and Tsujii–Zhang (2023). Rests on the README's sources and on BowenRuelle1975 as read.

## Not verifiable

- KatokHasselblatt1995, Bowen1975, FH2019, Walters1982, Newhouse1989, BowenWalters1972 and HirschPalisPughShub1970 are recorded as uncertified and were not read; the change alters no locator into them.
- The content of the other open pull request on this folder was not read; only the computed fact that it merges cleanly was used.

## Source issues

- none

## For the human reviewers

- none
