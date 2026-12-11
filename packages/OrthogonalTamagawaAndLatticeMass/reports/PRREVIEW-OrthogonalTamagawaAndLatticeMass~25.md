# Review of OrthogonalTamagawaAndLatticeMass (pull request #5317 at 56ea216)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 23 changed lines since `32c9f79`. Accepted. The new §0.4 (Kneser's description of the spinor-norm image of SO(V)(K) for a nondegenerate quadratic space of dimension at least three over a number field) is true as stated, its route closes from declarations that exist at the pins with the hypotheses the route uses, its three Checks recompute, and nothing on main, in an open pull request or in the pinned libraries already states it; the two sentences added to the Tau Ceti contract and to the downstream consumers are true. There is one format note and no small correction. One point of information is left for the human reviewers: §0.4 cites no source, so its wording was compared with none.

## N01 — §0.4's *Needs:* line leaves out two library inputs that its text uses

Route (i) applies `TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank` at a finite place, which needs the completion K_v to be a nonarchimedean local field: the instance `IsDedekindDomain.HeightOneSpectrum.isNonarchimedeanLocalField_adicCompletion` (`TauCeti/RingTheory/DedekindDomain/AdicValuation/ValuativeRel.lean`), which in turn asks for finiteness of 𝓞_K/v, not an instance by itself. The third Check uses `CliffordAlgebra.range_spinorNorm_of_equivalent_binary`. Naming both in the line (the second marked as used by the Check only) would save an implementer the search.

## Verified sound

The previous review of this folder read an earlier head of this pull request; the folder has not changed since. It raised no finding. Its one format note is N01 above, not taken up, and it does not block.

| # | Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- | --- |
| 1 | §0.4 first item, positive definite real place | ℚ, x²+y²+z²; c = −1, 2, 7 | −1 < 0 at the definite place: excluded; 2 = Q(1,1,0)·Q(e₁); 7: Q(3,2,1)·Q(1,1,0) = 14·2 = 28 = 7·2² | holds; first Check agrees | none |
| 2 | §0.4 first item, negative definite | ℚ, −x²−y²−z²; c = −1 | every Q(x)Q(y) > 0, so −1 excluded; condition σ_w(c) > 0 is sign-independent | holds | none |
| 3 | §0.4 first item, anisotropic over ℚ, indefinite at ∞ | ℚ, x²+y²−3z²; c = −1, 2, 3, −3 | x²+y² ≡ 0 (mod 3) forces 3 ∣ x, y, then 3 ∣ z; Q(1,1,1) = −1; pairs give (−1)·1, 2·1, (−3)(−1), (−3)·1 | all four classes hit; second Check agrees | none |
| 4 | §0.4 dimension bound | ℚ, x²+y², c = 3 | 3 > 0 but a²+b² = 3t² forces t = 0; ℚ₃(i)/ℚ₃ unramified, v₃(3) odd, so 3 is no local norm | first item false for n = 2; third Check true | none |
| 5 | §0.4, no real place | ℚ(i), x²+y²+z² | (1, i, 0): 1 − 1 + 0 = 0, isotropic; condition empty; θ onto | agrees with the isotropic case | none |
| 6 | §0.4 second item ⇔ first | each kind of place | finite: θ_v onto (n ≥ 3); real definite: θ_w = 1 and class trivial ⇔ positive; real indefinite: θ_w onto {±1}; complex: none | equivalent | none |
| 7 | Route (iii), local isotropy of Q ⊕ (−c)Q | real w definite, σ_w(c) > 0; finite v | Q_w(x) − σ_w(c)·σ_w(c)⁻¹·Q_w(x) = 0; dimension 2n ≥ 6 ≥ 5 | isotropic at all finite and real places; Hasse–Minkowski applies | none |
| 8 | Route (iii), last step | Q(x) = c·Q(y), Q anisotropic | y = 0 ⇒ Q(x) = 0 ⇒ x = 0, excluded; θ = [Q(x)Q(y)] = [c·Q(y)²] = [c] | holds | none |
| 9 | First Check at p = 2 | x²+y²+z² = 7t² over ℤ₂ | t even: sum ≡ 0 (mod 4) forces x, y, z even; t odd: 7 is not a sum of three of {0, 1, 4} mod 8 | V₂ does not represent 7 | none |
| 10 | Tau Ceti contract, added pin sentence | lake manifest at this head | Tau Ceti `f98bd9c3…`, Mathlib `9a422c5b…`; every name of §0.4 found at that pin | true | none |
| 11 | Downstream consumers, added sentence | consumer §8.7 on main | its *Needs:* names the global spinor image as a need; merge order position 162 (this roadmap) < 321 (consumer) | true; direction downward | none |
| 12 | `finite_genusClasses_of_isIndefinite` (the §0.3 headline next to §0.4) | x²+y²−z² | rank 3, nondegenerate, indefinite: hypotheses met; statement and file unchanged since the merge base | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 | Tau Ceti `CliffordAlgebra.spinorNorm`, `TauCeti.QuadraticMap.specialOrthogonalGroup`, `QuadraticMap.reflectionPairSpecialOrthogonal`, `TauCeti.QuadraticMap.spinorNorm_reflectionPairSpecialOrthogonal` | `TauCeti/LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Basic.lean`, `TauCeti/LinearAlgebra/QuadraticForm/OrthogonalGroup/Basic.lean`, `TauCeti/LinearAlgebra/QuadraticForm/CartanDieudonne/SpecialOrthogonal.lean` | yes: the value is the class of Q(v)·Q(w) | asks Q(v), Q(w) invertible; the route proves both nonzero |
| §0.4 | `CliffordAlgebra.spinorNorm_specialOrthogonalGroupBaseChange` | `TauCeti/LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/BaseChange.lean` | yes, for any K-algebra field L | covers K_v and ℝ along σ_w |
| §0.4 | `TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank` | `TauCeti/NumberTheory/LocalField/QuadraticForm/SpinorNorm/HigherRank.lean` | yes: nonarchimedean local field, 2 invertible, nondegenerate, finrank ≥ 3 | local-field instance for K_v: N01 |
| §0.4 | `CliffordAlgebra.spinorNorm_surjective_of_not_anisotropic` | `TauCeti/LinearAlgebra/CliffordAlgebra/Spin/SpinorNorm/Isotropic.lean` | yes: any field, 2 invertible, nondegenerate | |
| §0.4 | `CliffordAlgebra.spinorNorm_eq_one_of_posDef`, `CliffordAlgebra.spinorNorm_eq_one_of_negDef`, `QuadraticForm.anisotropic_iff_posDef_or_negDef` | `TauCeti/LinearAlgebra/CliffordAlgebra/Spin/Real/SpinorNorm.lean`, `TauCeti/LinearAlgebra/QuadraticForm/Real.lean` | yes | |
| §0.4 | `QuadraticForm.atFinitePlace`, `QuadraticForm.atRealPlace`, Mathlib `QuadraticForm.baseChange` | `TauCeti/NumberTheory/QuadraticForm/Global/Localization.lean` | yes: both are defined through `Q.baseChange` | route (ii) rests on this |
| §0.4 | `QuadraticForm.atRealPlaceProd`, `QuadraticForm.atRealPlace_smul` | `TauCeti/NumberTheory/QuadraticForm/Global/Operations.lean` | yes: the localization of a·Q is σ_w(a) times that of Q | |
| §0.4 | `QuadraticForm.not_anisotropic_atFinitePlace_of_five_le_finrank` | `TauCeti/NumberTheory/QuadraticForm/Global/AnisotropicPlaces.lean` | yes: finrank ≥ 5 only | |
| §0.4 | `QuadraticForm.not_anisotropic_iff_isLocallyIsotropic` | `TauCeti/NumberTheory/QuadraticForm/Global/Isotropy.lean` | yes: local isotropy means every finite and every real place | complex places impose nothing, as §0.4 says |
| downstream consumers | QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 | on main | yes: §8.7 needs the global spinor-norm image | the consumer still names it as a declared need; the pull request's description says so |

- **Sources.** §0.4 cites no source; no locator in changed text to check. Of the seeded sample only §0.4 lies in the change; the other fourteen targets are untouched and the change does not affect them.
- **Library declarations opened at the pins: 19** (the 16 Tau Ceti names of §0.4's *Needs:* line, `QuadraticForm.IsLocallyIsotropic`, `CliffordAlgebra.range_spinorNorm_of_equivalent_binary`, the K_v local-field instance). No Tau Ceti file that mentions `spinorNorm` also mentions `NumberField`: the global image is not in the library.
- **Cross-roadmap reads.** QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 (main); IntegralLattices §4C (main), which uses the ℚ case as a cited input from O'Meara 101:8 and is not a target owner. A search of main and of the open heads for the global spinor-norm image finds no other statement of it.
- **Placement.** §0.4 follows §0.3 at the end of Layer 0, before its Examples, in §0.3's heading form; the README at the merge base mentions no "0.4"; no gap wording, hidden text or record line in the added lines.
- **Dependency check.** `depcheck: 28 roadmaps, 128 edges, 0 problem(s)`.
- **Automatic checks.** All passed on this head. No change outside the pull request's own folders.
- **Elaboration.** `Suggested.lean` is byte-identical to the merge base; `lake env lean` on it prints eight `declaration uses 'sorry'` warnings (lines 67, 81, 99, 123, 133, 139, 144, 150) and nothing else. No scratch statement of §0.4 was elaborated in this round; its carriers were read at the pin instead.
- **Pull-request text.** The table row for this roadmap ("§0.4 … token kept"), the note that §0.4 is derived from the library's Hasse–Minkowski theorem with no outside source, and "README files only (7)" agree with the head.

Overlap check: read IntegralLattices (main and its open revisions), LevelOneAutomorphicFormsForClassicalGroups, Rank24LatticeConstructions, RootSystems; the one new object, the global spinor-norm image, is owned by this roadmap's §0.4 alone (IntegralLattices §4C only cites the rational case from a book); nothing else shared with the change.

Source independence: changed passages only; 6 passages compared (the §0.4 statement, its route, its three Checks, the two added list sentences) with 0 sources, since §0.4 cites none and O'Meara, where the theorem is 101:8, is uncertified and unread; largest share of the README's locators is Cho's, unchanged; contents not compared, no layer added, removed or reordered.

Research link: §0.4 is Kneser's global spinor-norm theorem (O'Meara 1963, 101:8, as IntegralLattices §4C cites it), used by QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups §8.7 for the component comparison of Nelson–Venkatesh; the headlines are the mass formulas of Conway–Sloane (1988) and Belolipetsky–Gan (2003). Rests on the READMEs.

## Not verifiable

- O. T. O'Meara, *Introduction to Quadratic Forms*, 101:8, the classical statement of §0.4's theorem: recorded as uncertified, not read. §0.4 does not cite it.

## Source issues

- none

## For the human reviewers

- **Not tested.** §0.4 (README lines 208–225) cites no source. Its theorem is O'Meara 101:8 (so cited by IntegralLattices §4C), a text recorded as uncertified, so §0.4's wording was compared with no source text.
