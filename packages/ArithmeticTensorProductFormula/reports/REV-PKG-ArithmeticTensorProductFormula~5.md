<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41351#issuecomment-7921512358 -->
Review (codex) of b0a52e3

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Decision 1 covers the unrefereed OpenAI tensor development. The subject is mathematics and uses native Gaussian, sphere and characteristic-function APIs. The two general analytic additions go beyond the Site results opened in OAI26lib; their full-generalization coverage by that decision, or a refereed source for that generality, remains unresolved.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** the 15 seeded groups were compared with OAI26lib and, where used above, OAI26RHE. OAI26lib supplies the largest share of the locators. A fresh complete locator count, five additional prose comparisons and source-contents comparison remain uncompleted; no acceptance claim is made from the partial comparison.

**Research link:** OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, limiting volumes and Bose integrals in their arithmetic tensor programme. This connection rests on the README and source statements, not independent verification of the later arithmetic applications.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The opening description of the partition function excludes the occupations needed at q = 0.

   The third headline gives the wrong meaning to the partition function in its uncapped case. In `packages/ArithmeticTensorProductFormula/README.md`, line 8, it describes Z_q as the partition function “of occupations below q”, while the displayed hinge identity also applies at q = 0. For q = 0, a = 1 and a unit vector u, that description gives an empty sum, Z_0(1) = 0, whereas the required value is 1/(1 − e⁻¹) ≈ 1.581977. The hinge integral is −ln(1 − e⁻¹) ≈ 0.458675, not the logarithm of an empty partition function (or 0 under Lean's total logarithm).

   The body already has the correct convention in §9.1, and `occupationPartition` in `packages/ArithmeticTensorProductFormula/Suggested.lean`, line 528, uses `q = 0 ∨ n < q`. OAI26lib, HeckeWeil/Prism/Therm.lean, `Occ` and `partition`, lines 39–44, uses that same disjunction; KernelAPI.lean, `partition_full` and `bose_hinge`, lines 57–60, confirms the numerical witness. Replace only the opening description by “Z_q is the partition function over all nonnegative occupations when q = 0, and those below q otherwise.” This restores the value 1.581977 and the hinge value 0.458675 without changing any target or Lean declaration.

2. **F02** (P2) The strict positivity in the wire Check requires at least two letters.

   The Check cannot distinguish the proposed prices using a one-letter wire. In the last Check of §2.3, `packages/ArithmeticTensorProductFormula/README.md`, line 302, distinct endpoints are said to force the value “‖a − b‖·ln q > 0”, with no condition on q. Take endpoints at distance 1 and q = 1: the displayed value is 1·ln 1 = 0, and both the entry size and the cut price also give 0. Thus the stated strict inequality is false on an allowed wire. The supplier's wire law, ArithmeticTensorPrices §9.2(b), `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, line 636, gives the equality with W({a,b})·log₂ q and imposes no implicit q ≥ 2 convention.

   Specify “the wire on q ≥ 2 letters” in that Check, or simply choose the binary wire. At distance 1 the repaired witness gives ln 2 ≈ 0.693147 for the Gaussian-width law, against 0 for the entry size and for a cut whose endpoints lie on the same side. The general wire formula stays unchanged.

**Summary.** Possibly out of scope: the two general analytic additions extend the formal source beyond its stated setting; their coverage by the maintainers' decision remains unsettled. Both previous findings are repaired, but two boundary-case assertions in the prose need correction. The main Lean file and both supplier additions elaborate, and the dependency and section checks pass. There are two P2 findings, no small corrections and no format notes.

## Verified sound

The mathematical package files were not edited. The source manifest was not changed. The previous findings were checked individually before the new pass:

- **Previous F01: repaired.** In §3.2, line 437, the comparison now begins “For nonempty X each site outside the support contributes one class”; the next sentence states that for X = ∅ both expansions are zero and have price −∞. The new Check at line 449 explicitly distinguishes one support-indexed tuple from zero all-site tuples. With two words, equality data at a and full data at b, the counts are 2·1 = 2 and 2; with no words and one site they are 0 and 1, but both coefficient functions are zero. With neither words nor sites both tuple carriers have one element, again with coefficient zero. The change preserves the expansion definition.
- **Previous F02: repaired.** The second headline, line 7, now says “one whose archimedean flag is off”; the switch headline also says “flag off”. The new Check in §2.4, line 346, uses the trivial absolute value on 𝔽₂ with the flag on. The support-size price gives P(e₁) = P(e₂) = 0 and P(e₁ + e₂) = ½ ln 2 ≈ 0.346574; division by ln 2 gives ½, whereas the flag-off local-price law at width zero gives 0. The Lean dictionaries retain the respective explicit flag hypotheses.

The repaired patterns were checked in layouts, expansions, the generated-box explanation, tariff definitions and the dictionary statements. The three-corner box explanation still uses an injection into four tuples, not a bijection. The new findings concern other prose, not reversions of either repair.

The following computations cover the sampled sections, the headline groups, the repairs and the findings. Earlier computed witnesses for unchanged material were used as permitted; the displayed boundary substitutions were also checked directly. The density values were recalculated from the displayed formula.

| statement | instances tried | values on the two sides | result | change |
|---|---|---|---|---|
| 1.1 Gaussian width | unit segment; singleton; empty set | √(2π)/√(2π) = 1; singleton and empty widths 0 | normalization agrees | none |
| 1.2 Gaussian formula | unit segment in dimension 3; dimension 0 | 4·¼ = 1; 0 = 0 | correct constants | none |
| 1.2 far point | segment perpendicular to unit hub axis, J = 10 | W = (11 + √101)/2 = 10.524938; W−J = 0.524938 tending to ½ | correct factor | none |
| 2.3 wire Check | distance 1, q = 1 and 2 | q=1: 0 versus asserted >0; q=2: 0.693147 versus entry-size 0 | missing restriction | R02 |
| 2.4 repaired flag example | trivial absolute value on 𝔽₂, width 0 | flag-on sum price ½ ln 2; flag-off sum price 0 | separates the two dictionaries | none |
| 2.5 archimedean dictionary | one-site vector (3,4), λ=1, W=0 | ½ ln(9+16) = ln 5 ≈ 1.609438; incorrectly using width 0 gives ln 4 ≈ 1.386294 | λ/2 correction needed | none |
| 3.2 boxes and scores | three-corner set; square with score x₁x₂ | generated hull has 3 words, tuple product has 4; mixed score difference 1 versus 0 for additive scores | separation is injectivity only | none |
| 3.2 repaired empty case | X empty, one site | tuple counts 0 versus 1; expanded prices −∞ versus −∞ | repaired comparison correct | none |
| 4.3 sums and copies | binary wire at a cut of weight 1 | rank price ln 2 = soft₁(0,0) = 0.693147 | normalization agrees | none |
| 4.4 relocation and convexity | move binary wire across cut; scores (0,2),(2,0) | relocation 0→ln 2, cost ln 2; midpoint score maximum 1 ≤ (2+2)/2 = 2 | correct direction | none |
| 4.6 limit | binary copies, scores (0,1) | a₁=1, a₂=2, a₃=2+ln3≈3.098612 ≥3; limit ln(1+e)≈1.313262 | superadditivity and limiting soft maximum agree | none |
| 5.1 generators | identity matrix; empty rows | rank(I₂)=2; empty row family rank 0 | fullness includes empty rows | none |
| 6.2 comparison rules | g=wire_a, h=wire_0, a≠0, confinement set empty | support {a} is not contained in {0}; comparison false before and after shift 0 | premises retained | none |
| 7.1 determinant and wire | diag(1,3), 3-adic tariff λ=1; two-row wire | total shift ln(1/3)=−ln3≈−1.098612; wire volume 0 | correct sign and normalization | none |
| 9.1 occupations | q=0,a=1; q=3,a=0 | Z₀(1)=1.581977; Z₃(0)=3; literal “below 0” gives 0 | body correct, opening incorrect | R01 |
| 9.5 hinge | unit u,a=1,q=0; u=0 | integral Σ exp(−n)/n=0.458675 = ln Z₀(1); u=0 gives 0 on both sides | correct domain and zero vector | none |
| 9.5 homogeneous integral | q=2, f=norm; f=x₁²/norm | 4 ln2=2.772589; second function gives (4/3)ln2=0.924196 on both radial and Gaussian sides | not limited to PL | none |
| 10.2 route | one word, coefficient 3 at 3-adic tariff, input score 0, output score ln3 | output price ln(1/3)+ln3=0=input price; score allowance ω(3)=ln3 | valuation sign agrees | none |
| 10.3 atom and generated box | scores −1/(n+1), values 1; three-corner set | supremum 0, every individual score negative; hull 3 versus tuple product 4 | attainment not asserted | none |
| 11.5 hinge determination | unit direction in B₀; δ₁ and δ₁+δ₀ at threshold ½ | threshold integral π²/6≈1.644934; both atomic hinge values ½ but masses 1 and 2 | no-atom condition essential | none |
| 12.1 weighted bound | (d,p₁,norm p₂)=(1,0,0),(1000,0,0),(1000,1,1),(1000,0,3) | LHS 0.651011,0.022863,0.739185,9.278506; RHS 189666.054616 | numerical values agree | none |
| 13.1 switch | one row, s=−2; a=b=0 | Gaussian call 2; volume 2; absolute difference 0 | boundary consistent | none |
| invariant-measure addition | δ₂+δ₋₂ on ℝ, f=x⁺ | 2 = 4·½; replacing radial moment by mass gives 1 | correct radial weight | none |
| soft-maximum addition | weights (½,½), values (0,2), widths 100,1000 | bit expressions 1.003466,1.000347 →1 | correct weighting and units | none |

All nine headline declarations in `Suggested.lean` were tested on a copy with `rfl`, `infer_instance` and `simp`. None closed. The file states the Gaussian identity and far-point limit, both dictionaries, the hinge and homogeneous Bose integrals, Bose determination, the weighted density bound and the switch estimate. The two dictionaries retain all three forward/existence/uniqueness clauses. The switch's constant precedes the field, tariff, price and geometric parameters. The definitions have bodies; there is no sorry'd data or `set_option` in this file. No padding correction was established by these probes.

`lake env lean` on the main file exited 0 with exactly nine `sorry` warnings. Both supplier additions were appended to copies of their respective main-branch signature files and elaborated separately; both exited 0 with only `sorry` warnings, alongside the supplier's existing declaration-check output. No missing Tau Ceti object required building. No command remains running.

The existing 59-declaration signature check was confirmed to contain the current file verbatim before its checks. The apparent lost `Field K` arguments of `pad`, `groupAlong` and `toBits` are unnecessary for their bodies: the first two rearrange coordinates, and the third rescales a real-valued price. The explicit hypotheses of the nine headline types agree with the corresponding body statements. R01 concerns the opening's prose definition, not the Lean definition.

Source checks at the seeded targets used the following texts. Paths in the OAI26lib column are under lean/OAI/NumberTheory; extraction lines identify the particular source text, not package locators.

| package target | source opened and comparison |
|---|---|
| 1.1 | OAI26lib HeckeWeil/T/Defs.lean, `width`, lines 25–30; OAI26RHE Definition 3.4, printed p.114, lines 5730–5737: √(2π) normalization agrees. |
| 2.5 | HeckeWeil/T/Defs.lean, `Tariff`, `F`, `op`, `Price`, lines 33–38,80–89,111–127: flag-on norm and six laws; the dictionary itself is the package's comparison. |
| 3.2 | HeckeWeil/T/Generator.lean, `Score`, `Box`, lines 28–32,89–91; ExtendedRiemannHypothesis/Price/View/Expansion.lean, `Space`, `encode`, `expand`, lines 39–70: all-site tuples and fibre sums agree. |
| 4.3 | HeckeWeil/T/ScoreAPI.lean, `score_direct`, `score_sum_le`, `score_ghz`, lines 111–134: nonempty site set, correction and block condition agree. |
| 4.4 | Same file, `score_move`, `score_convex`, `score_joint`, `score_transl`, lines 135–163: the nonarchimedean restriction is retained in the joint and translation clauses. General pair-width extension has an explicit supplier route. |
| 4.6 | OAI26RHE Lemma 3.150, printed pp.302–303, lines 15415–15440: normalized superadditivity and polynomial refinements; the package states its broader box version with a separate Fekete route. |
| 5.1 | HeckeWeil/T/Generator.lean, `Gen`, `Full`, `shift`, `move`, lines 114–149; OAI26RHE Definition 3.151, printed p.304: full row rank retained where the limit is used. |
| 6.2 | HeckeWeil/T/GetsAPI.lean, `GetsRules`, lines 24–130: initial comparisons are present for shifts and products; confinement is explicit. |
| 7.1 | HeckeWeil/T/VolAPI.lean, `vol_limit`, `vol_subsingleton`, `total_left`, shifts and products, lines 32–77; OAI26RHE Lemma 3.152, printed p.304: determinant factor and row conditions agree in those clauses. |
| 9.1 | HeckeWeil/Prism/Therm.lean, `fullBeta`, `beta`, `Occ`, `partition`, lines 20–44; Kernel.lean, `scaled`, `lens`, `scope`, lines 15–41. R01 is the discrepancy in the opening. |
| 9.5 | HeckeWeil/Prism/KernelAPI.lean, `bose_hinge`, `partition_full`, `partition_zero`, `bose_hom`, lines 57–67: hinge domain agrees; the Borel homogeneous extension is justified separately by the invariant-measure addition. |
| 10.2 | HeckeWeil/Prism/FeatureAPI.lean, `MatchFeatures`, `Routes`, lines 24–48: injectivity, the box condition, finite fibres and valuation sign agree. |
| 10.3 | Same file, `SaleRules`, lines 63–92: finite, zero, product, atom, match, route, sum and chord laws. The arbitrary-site extension is explained through Layer 4. |
| 11.5 | HeckeWeil/Prism/Root/Unique.lean, `unique`, lines 186–220: no mass at zero, integrable positive-threshold hinges and finite weighted characteristic functions. The general Hilbert-space addition is broader than this Site theorem. |
| 12.1 | HeckeWeil/Prism/Wire/Radial.lean, `geometry`, `adj_error`, `adj_diff`, `radialC`, `radial`, lines 88–164: exponent 5, p₁≥0, max norm and constant agree. |

Pinned declarations opened include `ProbabilityTheory.stdGaussian` and `stdGaussian_map` in `Mathlib/Probability/Distributions/Gaussian/Multivariate.lean`, lines 64 and 125; `MeasureTheory.Measure.ext_of_charFun` in `Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean`, line 259; and `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul` in `Mathlib/MeasureTheory/Integral/Layercake.lean`, line 494. Characteristic-function uniqueness applies to finite measures on complete second-countable Borel inner-product spaces, including the weighted measures in the new hinge route.

The Tau Ceti declarations opened were `TauCeti.CoordTensor` in `TauCeti/LinearAlgebra/CoordTensor/Basic.lean`, line 99; `TauCeti.intrinsicVolume` in `TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean`, line 109; `TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure` in `TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean`, line 82; and `TauCeti.Probability.integral_stdGaussian_of_posHomog` in `TauCeti/Probability/Distributions/Uniform/Sphere/Norm.lean`, line 82. The last theorem concerns Gaussian integration, not arbitrary invariant measures. The intrinsic-volume definition is by Steiner interpolation, so the supplier's geometric comparison remains necessary. The tensor carrier permits zero dimensions and does not itself impose a field structure.

The following supplier resolutions were checked at main or at the indicated new-roadmap head. Each file is `TauCetiRoadmap/<roadmap>/README.md`; additions are the actual units in this package, not promises of future sections.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | main, line 324 | yes | Gaussian mean, with explicit scaling here |
| 1.2,1.3 | SpectralPointsOfPlacedTensors §8.1 | pull request 6836, line 673 | yes | spherical support formula and intrinsic-volume laws |
| 1.2,1.4,9.5 | StandardDistributions §10.4 | main, line 5776 | yes | chi law and moments |
| 1.2,9.2 | StandardDistributions §12.1 | main, line 8132 | yes | spherical law and Gaussian polar decomposition |
| 2.2,2.4,2.5 | SpectralPointsOfPlacedTensors §§1.1,1.3 | pull request 6836, lines 39,79 | yes | grouping and placed tensors |
| 2.3,2.4,2.5,4.3,7.4 | ArithmeticTensorPrices §§8.1–8.5 | main, lines 525–605 | yes | soft maxima, block families and price definitions |
| 2.4,4.1,4.3,4.4 | ArithmeticTensorPrices §§9.1,9.2 | main, lines 618,631 | yes | entry bound, sums and movement |
| 2.4,4.4 | ArithmeticTensorPricesPartII §§1.1,1.2 | pull request 6991, lines 44,68 | yes | joint convexity and translation with pair-distance hypothesis |
| 2.5 | ArithmeticTensorPrices §8.6 | addition, line 1 | yes | flag-on local-price definition |
| 4.3 | LargeDeviations §6.1 | main, line 750 | yes | multinomial bounds and polynomial count of types |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | main, line 139 | yes | Fekete, including the bounded real case |
| 7.4,7.5 | OnlineConvexOptimization §3.2 | main, line 336 | yes | setting the linear term to zero gives entropy ≤ ln cardinality |
| 7.4 | ArithmeticTensorPrices §8.7 | addition, line 1 | yes | large-width and countable soft maxima |
| 9.1,9.5 | StandardDistributions §1.3 | main, line 504 | yes | geometric occupations at positive parameter |
| 9.2 | MeanWidthAndCauchyFormulas §3.4 | addition, line 1 | yes | norm-weighted spherical pushforward |
| 11.5 | InfinitelyDivisibleLawsAndTriangularArrays §3.8 | addition, line 1 | yes | positive-threshold hinge determination |
| added ArithmeticTensorPrices §8.6 | SpectralPointsOfPlacedTensors §§1.1,1.3 | pull request 6836, lines 39,79 | yes | grouping on arbitrary sites |
| 12.1 contextual comparison | AsymptoticExpansions §§5.2,5.9 | main, lines 731,964 | yes | fixed-amplitude asymptotic expansions, distinguished from the weighted pointwise bound |

The internal examples of the hinge addition resolve to InfinitelyDivisibleLawsAndTriangularArrays §§3.2,3.4,3.7, lines 313,354,411: uniqueness, moments and the exponential Lévy measure. The proposed new sections follow the existing last units §8.5, §3.3 and §3.7 in their respective suppliers. `metadata.toml` has the appropriate `core = true`.

Overlap check: read ArithmeticTensorPricesPartII (pull request 6991), PlanarPricesInPositiveCharacteristic (pull request 7654), ArithmeticTensorPrices (main and pull requests 5447,7134,7654), and PortfolioTheory; local/flexible/geometric prices belong to ArithmeticTensorPrices, placement convexity and translation to ArithmeticTensorPricesPartII, and positive-characteristic planar dual-test constructions to PlanarPricesInPositiveCharacteristic. PortfolioTheory shares no tensor-price construction. The package's new scored-view, Bose and switch targets are distinct from those scopes.

The dependency check returned:

```text
depcheck: 66 roadmaps, 235 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 73c82ecef7e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: tariff dictionaries, 6 clauses: layouts → §2.2 and SpectralPointsOfPlacedTensors §1.3; flag and scale → §2.1; six laws → §2.3; local-price definitions → ArithmeticTensorPrices §§8.3–8.6; unit conversion → §§2.4–2.5; forward/existence/uniqueness → both Lean dictionary theorems.

Downstream use: Bose integral formulas and uniqueness, 6 clauses: density and occupation convention → §9.1; integrability → §9.3; positive-threshold hinges → §9.5(f); homogeneous functions → §9.2 and MeanWidthAndCauchyFormulas §3.4; integrability over thresholds → §11.5 step 2; uniqueness → InfinitelyDivisibleLawsAndTriangularArrays §3.8. The three corresponding Lean theorems use these objects. R01 is confined to the opening's description.

Downstream use: two-wire estimate, 6 clauses: tariff and Gaussian-width price → §§1.1,2.1,2.3; switch → §§5.2,13.1 and `switchData`/`switchScore`/`switchMatrix`; limiting volume → §§5.3,7.1; Bose/root comparison → §§9.5,11.7; weighted approximation → §12.1; universal constant and call integral → §13.1 and `exists_abs_volumePerRow_switch_sub_le`.

Filed text: 13 sections compared at their principal statements; departures: none established. This is not a certification of a fresh clause-by-clause fidelity audit of all 13 sections; that remaining verification is recorded below. R01 and R02 concern added opening/Check wording, not changes requested to the filed statements in board issue 40657. The repaired empty-carrier and flag passages preserve the filed definitions and dictionary hypothesis.

## Not verifiable

- This round establishes the findings and the checks recorded above, but does not certify completion of every audit requested in the brief. A fresh exhaustive clause-by-clause filed comparison, every unsampled passage lacking earlier numerical evidence, every library identifier and the full object-by-object duplication search remain outstanding. This report must not be used as evidence that these uncompleted checks passed.
- The current source sample was read as text; the external formal development and its import closure were not built or audited for admissions or additional axioms.
- The full source-wording and contents-arrangement audit was not completed in this round. The sampled formulas and hypotheses were compared, but no global source-independence certification is made.
- The supplied general analytic additions extend Site statements. Their routes were checked against the sphere-uniqueness and characteristic-function results above; no independently verified refereed source at their entire generality was established here.
- The signature check was inspected and confirmed to use the current file, but was not rerun with all 59 checks. No change to the Lean file was made. The all-theorem one-tactic probe was rerun for the main file; it was not rerun for the supplier additions.

Automatic checks set aside as false positives: no dependency or section-check failures occurred. The flagged missing field arguments of `pad`, `groupAlong` and `toBits` do not affect their definitions. The addition ids denote the supplied units and are not missing supplier promises.

Source independence: the 15 seeded groups were compared with OAI26lib and, where used above, OAI26RHE. OAI26lib supplies the largest share of the locators. A fresh complete locator count, five additional prose comparisons and source-contents comparison remain uncompleted; no acceptance claim is made from the partial comparison.

Research link: OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored tensor prices, limiting volumes and Bose integrals in their arithmetic tensor programme. This connection rests on the README and source statements, not independent verification of the later arithmetic applications.

Scope: POSSIBLY OUT OF SCOPE — Decision 1 covers the unrefereed OpenAI tensor development. The subject is mathematics and uses native Gaussian, sphere and characteristic-function APIs. The two general analytic additions go beyond the Site results opened in OAI26lib; their full-generalization coverage by that decision, or a refereed source for that generality, remains unresolved.

## Beyond the filed text

The repaired passages add negative controls for empty tuple carriers and the independent tariff flag. The package also gives arbitrary-site formulations, the archimedean dictionary, general analytic supplier additions and the stronger constant-4 width bounds alongside the filed constant-10 bounds. This list is not a substitute for the outstanding complete fidelity audit.

## Source issues

- none

## For the human reviewers

- The two analytic additions generalize OAI26lib's Site results to finite-dimensional invariant measures and separable-Hilbert hinge determination. Whether decision 1 covers that additional generality remains unresolved; no new scope restriction is imposed by this report.
- The full wording and arrangement check against OAI26lib, the source cited most, remains unfinished. The verdict records verified defects and must not be read as a completed acceptance audit.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b0a52e360e18653d1c2039f71e52147f52ee32c9", "job": "REV-PKG-ArithmeticTensorProductFormula~5", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-4"} -->
