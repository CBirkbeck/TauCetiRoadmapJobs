# Review of OrthogonalTamagawaAndLatticeMass (pull request #5317 at 5c0b808)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `32c9f79`. Accepted. The new §0.4 is Kneser's description of the spinor-norm image of SO(V)(K) for a nondegenerate space of dimension at least three over a number field. It is true as stated, and its route is complete from declarations that exist at the pins with the hypotheses the route uses. Its three Checks recompute correctly, and no roadmap on main, no open pull request and nothing in the pinned libraries states it already. The two sentences added to the Tau Ceti contract and to the downstream consumers are also true. There is one format note and no small correction. For the human reviewers there is one point of information: §0.4 cites no source, so its wording was compared with none.

## N01 — §0.4's *Needs:* line leaves out two library inputs that its text uses

The first is the instance that makes the completion K_v a nonarchimedean local field, `IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion` (`TauCeti/RingTheory/DedekindDomain/AdicValuation/ValuativeRel.lean`). Route (i) needs it to apply `TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank` at a finite place. It requires the residue ring 𝓞_K/v to be finite, which is not an instance, and `QuadraticForm.not_anisotropic_atFinitePlace_of_five_le_finrank` supplies that by hand. The second is `CliffordAlgebra.range_spinorNorm_of_equivalent_binary`, which the third Check uses. Naming both, the second marked as used by the Check only, would save an implementer the search.

## Verified sound

The previous review of this folder (an earlier pull request's head) raised no finding, so there is nothing to carry over.

| # | Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 1 | §0.4 first item, definite real place | ℚ, x²+y²+z²; c = −1, 2, 7 | −1 negative at the definite place, so excluded; 2 = Q(1,1,0)·Q(e₁); 7: Q(3,2,1)·Q(1,1,0) = 14·2 = 28 = 7·2² | holds; first Check agrees | none |
| 2 | §0.4 first item, negative definite | ℚ, −x²−y²−z²; c = −1 | every product Q(x)Q(y) > 0, so −1 excluded; the condition σ_w(c) > 0 is the same for either sign | holds | none |
| 3 | §0.4 first item, anisotropic over ℚ, indefinite at ∞ | ℚ, x²+y²−3z²; c = −1, 2, 3, −3 | x²+y² ≡ 0 (mod 3) forces 3 ∣ x, y, z; pair values (−1)(1), 2·1, (−3)(−1), (−3)(1) | all classes hit; second Check agrees | none |
| 4 | §0.4, dimension bound | ℚ, x²+y², c = 3 | 3 > 0, but a²+b² = 3t² forces t = 0 (−1 is not a square mod 3); ℚ₃(i) unramified, v₃(3) = 1, so θ₃ excludes 3 | first item fails for n = 2, so n ≥ 3 is needed; third Check is true | none |
| 5 | §0.4, no real place | K = ℚ(i), x²+y²+z² | (1, i, 0) is isotropic: 1 − 1 + 0 = 0; condition vacuous, so θ is onto | agrees with the isotropic case | none |
| 6 | §0.4, second item ⇔ first | each kind of place | finite: θ_v onto (n ≥ 3); real definite: θ_w = 1, and a class is trivial ⇔ σ_w(c) > 0; real indefinite: {±1}; complex: every class is a square | the two items are equivalent | none |
| 7 | §0.4 route (iii), local isotropy of Q ⊕ (−c)Q | real w with σ_w(c) > 0; finite v | Q_w(x) − σ_w(c)·σ_w(c)⁻¹·Q_w(x) = 0; dimension 2n ≥ 6 ≥ 5 | isotropic at every place, so Hasse–Minkowski applies | none |
| 8 | §0.4 route (iii), last step | Q(x) = c·Q(y), Q anisotropic | y = 0 ⇒ Q(x) = 0 ⇒ x = 0, contradiction; θ(τ_x τ_y) = [Q(x)Q(y)] = [c·Q(y)²] = [c] | holds | none |
| 9 | First Check at p = 2 | x²+y²+z² = 7t² over ℤ₂ | t even: a sum of three squares ≡ 0 (mod 4) forces all even; t odd: 7 is not a sum of three of {0,1,4} mod 8 | V₂ does not represent 7 | none |
| 10 | Line 28, pin sentence | manifest at this head | Tau Ceti `f98bd9c3…`, Mathlib `9a422c5b…`; all 16 Tau Ceti names of §0.4 found at that pin | true | none |
| 11 | Line 592, downstream sentence | consumer §8.7 on main | it needs `gap:global-spinor-image`, whose contract (dimension ≥ 3, number field, the local–global image) is §0.4's second item; merge order 162 < 321 | true | none |
| 12 | `evenUnimodularMass_eq` | m = 4, 8 | `bernoulliFullMass` 4 = 1/696729600 = 1/\|W(E₈)\|; 8 → 691/277667181515243520000 | unchanged; agree | none |
| 13 | `rank16_classNumber` | the two classes | 1/(2·696729600²) + 1/(2¹⁵·16!) = 2.48859082383874·10⁻¹⁸ = M₁₆ | agree | none |
| 14 | `rank32_classNumber_lower_bound`, `rank40_classNumber_lower_bound` | h ≥ 2M | 2M₃₂ = 80618465.87 > 10⁷; 2M₄₀ = 8.786·10⁵¹ > 10⁵¹ | agree | none |
| 15 | `genusMass_eq_rank_two`, `genusMass_eq` | n = 2; I₃ | 2π^(−3/2)Γ(1/2)Γ(1) = 2/π; for I₃: 2π⁻³·(π/2) = π⁻², and π⁻²·(1/6)·(π²/8) = 1/48 | agree | none |
| 16 | `finite_genusClasses_of_isIndefinite` | x²+y²−z² | rank 3, indefinite, nondegenerate; hypotheses met; statement untouched by the change | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 | Tau Ceti `TauCeti.QuadraticMap.spinorNorm_reflectionPairSpecialOrthogonal`, `CliffordAlgebra.spinorNorm`, `QuadraticMap.reflectionPairSpecialOrthogonal`, `TauCeti.QuadraticMap.specialOrthogonalGroup` | `TauCeti/LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Basic.lean`, `…/QuadraticForm/CartanDieudonne/SpecialOrthogonal.lean`, `…/QuadraticForm/OrthogonalGroup/Basic.lean` | yes: θ(τ_v τ_w) = [Q(v)Q(w)] | needs finite dimension and 2 invertible, both met |
| §0.4 | `CliffordAlgebra.spinorNorm_specialOrthogonalGroupBaseChange` | `…/Spin/SpinorNorm/BaseChange.lean` | yes, for any field extension L/K | covers K_v and ℝ along σ_w |
| §0.4 | `TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank` | `TauCeti/NumberTheory/LocalField/QuadraticForm/SpinorNorm/HigherRank.lean` | yes, over a nonarchimedean local field with 2 invertible | instance for K_v: N01 |
| §0.4 | `CliffordAlgebra.spinorNorm_surjective_of_not_anisotropic` | `…/Spin/SpinorNorm/Isotropic.lean` | yes | |
| §0.4 | `CliffordAlgebra.spinorNorm_eq_one_of_posDef`, `CliffordAlgebra.spinorNorm_eq_one_of_negDef`, `QuadraticForm.anisotropic_iff_posDef_or_negDef` | `…/Spin/Real/SpinorNorm.lean`, `TauCeti/LinearAlgebra/QuadraticForm/Real.lean` | yes | |
| §0.4 | `QuadraticForm.atFinitePlace`, `QuadraticForm.atRealPlace` | `TauCeti/NumberTheory/QuadraticForm/Global/Localization.lean` | yes: both are defined as `Q.baseChange` | route (ii) rests on this |
| §0.4 | `QuadraticForm.atRealPlaceProd`, `QuadraticForm.atRealPlace_smul` | `…/Global/Operations.lean` | yes | |
| §0.4 | `QuadraticForm.not_anisotropic_atFinitePlace_of_five_le_finrank` | `…/Global/AnisotropicPlaces.lean` | yes: finrank ≥ 5, no nondegeneracy needed | |
| §0.4 | `QuadraticForm.not_anisotropic_iff_isLocallyIsotropic` | `…/Global/Isotropy.lean` | yes: local isotropy at finite and real places | |
| line 592 | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 | on main, §8.7 and its contract for `gap:global-spinor-image` | yes: the contract is §0.4's second item | consumer keeps its gap token; direction correct |

- **Sources.** §0.4 cites no source, so there was no locator to check in the changed text. Of the seeded sample, only §0.4 lies in the change; the other fourteen targets are untouched and unaffected.
- **Library declarations opened at the pins: 20.** These are the 16 Tau Ceti names in §0.4's *Needs:* line, `QuadraticForm.IsLocallyIsotropic`, `CliffordAlgebra.range_spinorNorm_of_equivalent_binary`, the K_v local-field instance and `ValuativeRel` instance, and Mathlib `QuadraticForm.baseChange`. Nothing at the pin states the global image: no `spinorNorm` range theorem mentions a number field.
- **Cross-roadmap reads: 5.** These are QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 and its contracts; IntegralLattices §4C, which uses O'Meara 101:8 over ℚ as a cited input, not a target; OrthogonalSpinGroups (in `Completed/`), which has no global image; GeometryOfNumbersAndQuadraticArithmetic 2.4.2–2.4.5, which has local images and spinor genera only; and LevelOneAutomorphicFormsForClassicalGroups §2.4, which has local stabilizer images only. A search of the open pull requests' heads finds the theorem stated nowhere else.
- **Placement.** §0.4 is the next free id after §0.3. It is not mentioned anywhere in the README at the merge base, and it stands at the end of Layer 0, before its Examples, in the `###` form of §0.3. There is no gap token, HTML comment or record line, and the Layer 0 Dependencies need no new roadmap.
- **Dependency check.** It printed `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`.
- **Automatic checks.** The automatic checks all passed on this head. My rerun shows every counter 0 except the one for changes outside the folder (set aside below).
- **Elaboration.** `lake env lean` of `Suggested.lean` prints eight `declaration uses 'sorry'` warnings (lines 67, 81, 99, 123, 133, 139, 144, 150) and nothing else. Running `#check @name` on all nine declarations shows every README hypothesis present. A probe statement of §0.4's first item, written against `CliffordAlgebra.spinorNorm`, `QuadraticForm.atRealPlace` and `InfinitePlace.embedding_of_isReal`, elaborates; it needs only `[Invertible (2 : K)]`, which every number field supplies. `Suggested.lean` and the pins are unchanged since the merge base.
- **Pull-request text.** Read against the head, the table row, the note on requests against a completed roadmap ("derived from the library's Hasse–Minkowski theorem with no outside source"; IntegralLattices 4C cannot cite §0.4) and "README files only (7)" all agree with the head.

Overlap check: read IntegralLattices (main and its four open revisions), LevelOneAutomorphicFormsForClassicalGroups, Rank24LatticeConstructions and RootSystems. The one new object, the global spinor-norm image, has one owner: this roadmap's §0.4. IntegralLattices §4C only cites the ℚ case from O'Meara, and the other three share nothing with §0.4.

Source independence: changed passages only. 6 passages were compared (the §0.4 statement, its route, its three Checks and the two added list sentences) with 0 sources, because §0.4 cites none and O'Meara, where the theorem stands as 101:8, is uncertified. The largest share of the README's source mentions is Cho's, 37 of 63, unchanged. Contents were not compared, since no layer was added, removed or reordered.

Research link: §0.4 is Kneser's global spinor-norm image. IntegralLattices §4C uses it (as O'Meara 101:8) to count proper spinor genera, and QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 uses it for the component comparison of Nelson–Venkatesh (NV21, Lemmas 27.3–27.4). The headlines are the mass formulas of Conway–Sloane (1988) and Belolipetsky–Gan (2003). This rests on the READMEs.

## Not verifiable

- O. T. O'Meara, *Introduction to Quadratic Forms*, 101:8, the classical statement of §0.4's theorem: the text is recorded as uncertified and was not read. §0.4 does not cite it.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the folder under review except a supplier addition keeps unreviewed edits from riding along. When the checks are rerun by hand without the list of folders this pull request owns, that rule counts the four other folders it changes (LieGroups, SchurWeyl, TensorProductCombinatorics, YangMillsConnectionsAndCaloricGauge) as such edits. They belong to this pull request and each has a review of its own, so nothing goes unreviewed.

## Source issues

- none

## For the human reviewers

- **Not tested.** §0.4 (README lines 208–225) cites no source. Its theorem is O'Meara 101:8 (so cited by IntegralLattices §4C), a text this roadmap's manifest records as uncertified, so the wording of §0.4 was compared with no source text.
