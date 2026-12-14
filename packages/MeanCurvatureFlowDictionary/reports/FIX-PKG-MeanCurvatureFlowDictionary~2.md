# FIX-PKG-MeanCurvatureFlowDictionary~2

This round repairs the package against REV-PKG-MeanCurvatureFlowDictionary. The review has one
finding (F01, called R01 in its own tables), four small corrections (C01–C04) and one format note
(N01). There is one review, so plain ids are used. All six items were verified against the sources
and the pins and all are applied; none is disputed and none is marked not actionable. The review's
"Questions for the author" and "For the human reviewers" are not findings, and nothing was changed
for them (see the notes for the maintainer).

## F01 (P2) — applied

3.1 property 1 now also asks σ_(V_t) = 0 (Varifolds §4.4, `Euclidean.generalizedBoundaryMeasure`),
so that δV_t(X) = −∫⟨H_t, X⟩ dμ_t. In the paragraph after it, "Three other forms" became "Two"
(the no-singular-part form dropped), and a sentence gives the sources' locators. A new last Check
covers the static disc and the static half-line.

Evidence that the finding is right (read in the sources):
- White (flat chains), proof of Lemma 4.3 (White2009 lines 495–496): for almost all t the singular
  part of the first variation of a Brakke flow is 0.
- Lahiri's mean curvature vector (his Notation, Lahiri2017 lines 180–187) represents the whole first
  variation. His Brakke variation `T` (Definition 2.5, lines 271–281) is −∞ unless that vector exists.
- The proof of CCMS2020 Theorem G.2 (lines 3511–3518 and 3643–3645) verifies absolute continuity
  as part of the Brakke property.
- CHHW §2 (lines 712–716) reads the right side as −∞ when H is not given by the first variation
  formula.

Varifolds §4.4 on main states the decomposition `δV(X) = −∫⟨H_V, X⟩ d‖V‖ + ∫⟨η_V, X⟩ dσ_V` with
σ_V singular to ‖V‖. Tau Ceti has `Euclidean.generalizedBoundaryMeasure`, defined as the singular
part of ‖δV‖ with respect to the weight (`TauCeti/Geometry/MeasureTheory/Varifold/FirstVariation/MeanCurvature.lean`,
line 100). The same file has `Euclidean.firstVariation_eq_neg_integral_add_integral`.

The review's instance, recomputed. Take the static closed unit disc D ⊂ ℝ²×{0} ⊂ ℝ³. Then
δV(X) = ∫_∂D ⟨X, x⟩ dH¹, so H = 0, σ = H¹⌞∂D and η = x (the outward co-normal). Brakke's
inequality holds with equality, so the disc satisfied the old 3.1. D × [0, ∞) is not a weak set
flow: with R = 2, the sphere of radius √(4 − 4t) misses D at t = 0 and meets ∂D at t = 3/4 =
(R² − 1)/4. For the half-line in ℝ², δV(X) = −X¹(0), so σ = δ₀ and η = −e₁ (the sign of
Varifolds' §4.4 half-hyperplane Check).

Repair of the pattern (every place that describes the Brakke flow's first variation):
- 3.1, second API bullet. A clause now says why smooth proper flows satisfy σ = 0: each slice is
  closed in U and has no boundary.
- The *Needs:* line of 3.1, the Dependencies of Layer 3, the Scope ("Cited, not redefined"), the
  Tau Ceti and Varifolds supplier contracts, and the `Suggested.lean` module docstring (the
  not-statable headline) now name the boundary measure.
- The other Checks that claim a Brakke flow were recomputed, and each has σ = 0:
  - 3.1: the plane, the vanishing plane, the multiplicity-two plane and the shrinking sphere;
  - 3.2: the flow from P ∪ Q;
  - 3.4: the planes;
  - 4.4: the triple junction. Its three co-normals sum to 0, so δV = 0;
  - 6.5: the shrinking sphere.

## C01 (small correction) — applied

2.2 now ends with "(Colding–Minicozzi §0, the spheres of radius √(−2nt) about the origin, before
(0.3))". In `sources.toml`, CCMS2020's entry "Target 2.2 (the round shrinker, §2.7)" moved to
ColdingMinicozzi2012 as "Target 2.2 (… §0 before (0.3))", with the locator extended. Verified at
ColdingMinicozzi2012 lines 67–69 and 93–97, and CCMS2020 §2.7 (lines 529–541) names no sphere.

## C02 (small correction) — applied

The second API bullet of 4.2 now reads "off the support with t ∈ I and t > inf I, the times at which
the density is defined".

The check: on I = [0, ∞), X = (x, 0) has no t − r² ∈ I, so its density is undefined. When
t > inf I, t − r² ∈ I for small r, and the proof stands. Pattern: 4.3 already uses interior times.

## C03 (small correction) — applied

The last Check of 3.5 now reads "of a shrinker Σ ∈ 𝒮_n (2.1)".

The open half-plane has H⃗ = 0 and x^⊥ = 0, and is now excluded. For Σ ∈ 𝒮_n, λ(Σ) < ∞ bounds μ_t(B_R) ≤ (4π)^(n/2)e^(1/4)λRⁿ
uniformly (4.1), so ∫∫|H|² stays finite up to t = 0. 3.6's neck Check still applies, since
C_{n−1} ∈ 𝒮_n (2.3).

## C04 (small correction) — applied

`entropy_sphere_lower_bounds` was deleted from `Suggested.lean`. In 2.3 its bullet stays as prose,
without the name, and 1.4's Check is unchanged. The headline of the module docstring and of summary
item 2 drops the bounds sentence, so that the summary's headlines are the stated ones.
`entropy_affineSubspace` is kept, as the review advises.

## N01 (format note) — applied

In 6.3, "rotated so that its axis passes through 0" became "up to a rotation about 0". No other
"rotated" phrase occurs. 6.3's first Check (Ψ_t the identity, the axis through 0) is consistent
with the new wording.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.1 property 1 with σ_(V_t) = 0 | static disc D ⊂ ℝ³; static half-line in ℝ²; plane; step multiplicity θ = 1, 2 on the two halves of a line | disc: δV(X) = ∫_∂D⟨X,x⟩dH¹, H = 0, σ = H¹⌞∂D ≠ 0, so excluded; half-line: δV(X) = −X¹(0), σ = δ₀, η = −e₁, so excluded; plane: δV = 0, σ = 0, so admitted; step: σ = δ₀ (Varifolds §6.3, a Check), so excluded | as intended | applied |
| disc support not a weak set flow | n = 2, R = 2 | radius √(4 − 4t) is 2 at t = 0 (misses D), 1 at t = 3/4 = (R²−1)/4 (meets ∂D); heat boundary S²(2)×{0} misses D×[0,∞) | holds | new Check |
| 3.1 invariance bullet with σ = 0 | dilation by λ; restriction to open W ⊂ U | σ_(V_(x,λ))(A) = λ^(1−k)σ_V(x+λA) = 0; σ restricts to σ⌞W = 0 | holds | none |
| 3.1 second API bullet (σ = 0) | open disc D° in U = ℝ³; D° in U = open unit ball | first: the map is not proper (slices not closed in U), so excluded; second: slice closed in U, test fields avoid ∂D, σ = 0 | holds | clause added |
| 3.1 Checks recomputed | shrinking sphere, n = 2, r² = 4(T−t) | |H|²μ(ℝ³) = 4·4π·r⁰ = 16π, integrable near T; σ = 0 (closed slice) | holds | none |
| 4.4 triple junction | co-normals at 0, 2π/3, 4π/3 | sum (1,0)+(−½,√3/2)+(−½,−√3/2) = 0, so δV = 0, σ = 0 | still a Brakke flow | none |
| 4.2 bullet, t > inf I | I = [0,∞), X = (x,0); I = (0,∞); I = ℝ | first: t − r² = −r² ∉ I, so excluded; second: inf = 0 < t; third: inf = −∞ | holds | C02 |
| 3.5 Check with Σ ∈ 𝒮_n | plane through 0; C₁ ⊂ ℝ³; open half-plane | plane: D_λ fixes it, (0,0) in the support; C₁: ∫_K|H|²dμ_t ~ (−t)^(1/2−1), integrable; half-plane not in 𝒮_n (not properly embedded) | holds | C03 |
| 2.2 locator | T = 0, a = 0, n = 2 | √(2n(T−t)) = √(−4t) = √(−2nt) | matches CM §0 | C01 |
| 6.3 "up to a rotation about 0" | axis e₁ versus e_N | R ∈ SO(N) with Re_N = e₁ carries the model cylinder to one with axis ℝe₁, through 0 | holds | N01 |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | Varifolds §4.4 | yes (main) | yes | σ_V is the singular part of ‖δV‖ for V of locally bounded first variation, with `δV(X) = −∫⟨H_V,X⟩d‖V‖ + ∫⟨η_V,X⟩dσ_V`; its half-hyperplane Check fixes the sign of η |
| 3.1 | Varifolds §4.3 | yes (main) | yes | unchanged use: locally bounded first variation |

## Checks run

- **Elaboration.** `lake env lean packages/MeanCurvatureFlowDictionary/Suggested.lean`, run from the
  content checkout, finished with no error. It gave eight `declaration uses sorry` warnings, one fewer
  than before (C04), and nothing else. No `TauCeti.*` object file was missing.
- **Signatures.** I put `#check @name` for all 15 remaining declarations into one scratch file and
  elaborated it. Each elaborated type matches its README statement, and none lost a binder. No
  declaration's statement changed this round; only `entropy_sphere_lower_bounds` left.
- **Dependency check** (command of the brief):

      depcheck: 24 roadmaps, 103 edges, 0 problem(s)

  There is no UPWARD, CYCLE or `moved:` line.
- **Citations.** `roadmaps resolve` found no cross-roadmap citation and no Lean name of TauCetiRoadmap
  missing. It does not check names outside TauCetiRoadmap on this host, so the one new library name,
  `Euclidean.generalizedBoundaryMeasure`, was checked by hand at the pin (file and line above).
- **README and Lean agreement.** No backticked name of this roadmap's own remains undeclared: the
  only deleted name, `entropy_sphere_lower_bounds`, has left the README.
- **Gate failures.** None were listed for this round.

## Notes for the maintainer

- `entropy_sphere_lower_bounds` is no longer declared. No other roadmap cites it: `roadmaps grep`
  finds it on neither main nor any open roadmap pull request.
- `plan.json`, `additions.json` (`{"additions": []}`), `metadata.toml` and the layer structure are
  unchanged. No supplier addition was needed, because Varifolds §4.4 and Tau Ceti already state the
  boundary measure.
- The review's two questions for the author led to no edit. The first asks whether a consuming
  roadmap defines the bowl soliton and the ancient ovals. The second concerns the Gaussian area of
  1.5 beside Varifolds §6.3b in an open revision of Varifolds; this was settled at the design stage,
  and 1.5 names Varifolds Layer 6 as its subject's home. Ownership against open pull requests was not
  re-checked this round, because no new object was introduced.
- The new 3.1 Check refers to 5.2, a later layer. It is a Check, not a need, so it adds nothing to
  3.1's *Needs:* line.
