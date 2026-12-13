# Review of EllipticCurveModularityPartIIGL2TypeAbelianVarieties (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 12 changed lines since `66d1f26`. The change makes six supplier citations point to sections instead of layers. All six resolve at this head and state what the citing passage uses: EllipticCurveModularity §§R29.1.1 and R29.3.1, SerreModularityByCompatibleSystems §S6.3 (twice) and AutomorphicGaloisRepresentationsPartII §AG2.P.4. No statement, layer or `Suggested.lean` declaration changes, and no citation in untouched text breaks. Accepted, with one small correction (the description says citations naming a single section's title were all updated, but three in this folder were not) and one format note, neither blocking. Nothing is left for the human reviewers.

## C01 — The description says citations that name one section now cite it by id, but three in this README still cite the layer

The description says: “Citations elsewhere that name a single section's title or object now name that section”. Because of that sentence, a reader would expect every such citation in this folder to have been updated. Three were not:

- The supplier-table row for EllipticCurveModularity (line 1508) now cites the vanishing lemma as “§R29.3.1”. The same row still cites “(R29.3, The newform of an elliptic curve)”, which is the title of §R29.3.5. So do line 972 (“EllipticCurveModularity R29.3 (The newform of an elliptic curve)”) and line 979 (“the newform of E₀ of R29.3”).
- Step 1 of §4.3 (line 928) cites the preservation result first as “§AG2.P.4” and, a sentence later, as “likewise preserved by AG2.P”.

The layer citations still resolve, so no statement is affected. Either write §R29.3.5 at lines 972, 979 and 1508 and §AG2.P.4 at line 928, or say in the description that some citations by title still name the layer.

## N01 — The changed scope sentence still says the imports are at the layers “specified below”

Line 1473 ends “imported at the layers specified below”, but `## Scope and ownership` (line 1469) comes after Layers 1–6. It should say “above”.

## Previous findings

The previous review of this folder had no finding. Its five format notes are accounted for here:

- N01 (four pointers point the wrong way): partly carried over. Line 1473 is in text this change rewrites, so it is N01 above. Lines 82 and 1088 (“the contracts above”) and line 1495 (“The `J₀(23)` worked checks below”) are untouched by the change, which does not affect them. They are left for a separate pull request.
- N02 (`TateModule.lambdaTateModule` and `TateModule.residualRep` in code font), N03 (§1.1 line 123, D acting “on `End⁰_ℚ(A)`”), N04 (§6.3 does not say which part of its statement is the roadmap's own deduction) and N05 (§1.3 step 4, line 219, “an integer multiple of”): not repaired. All are in untouched text the change does not affect, and are left for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §1.4 Check `E_{E₀} = ℚ`, now citing EllipticCurveModularity §R29.1.1 | `y² = x³ − x` (CM); 11a1 (non-CM) | §R29.1.1: `End_ℚ = ℤ` in both cases. `[i]` is defined only over ℚ(i). `E_{E₀} = ℚ`, degree 1 = dim. The geometric algebra ℚ(i) would have degree 2 ≠ 1 | Holds; the cited section states it | none |
| §3.4 step 2 (`u(a_p(f)) − v(a_p(A)) = 0`), now citing §R29.3.1 | α = 2 ∈ ℤ; `J₀(23)` at p = 2 | α = 2 lies only in primes above 2, one characteristic, so the hypothesis fails. For `J₀(23)`, both `a₂` are roots of `x²+x−1`, so α = 0. Infinitely many λ give infinitely many ℓ, since there are at most `[E:ℚ]` primes λ over each ℓ | Hypotheses match: α is integral and lies in primes over infinitely many distinct ℓ | none |
| §4.3 step 1, dual family strict, now citing §AG2.P.4 | trivial and cyclotomic rank-one families; 11a1 at 3 | Trivial family: `X−1` is self-dual. Cyclotomic: `X−q_v⁻¹` becomes `X−q_v`, label −1 becomes +1. 11a1, `a₃ = −1`: cohomological polynomial `X²+X/3+1/3`, dual `X²+X+3`, as the §4.3 Check says | §AG2.P.4 proves Strict is preserved under the raw operations, and §5.0d lists dual and coefficient extension | none |
| Scope (line 1473) and table (line 1498): §S6.3 supplies residual modularity at Serre's weight and level | 11a1 (`Δ = −11⁵`) at ℓ = 3 and ℓ = 5 | ℓ = 3: irreducible, `k = 2`, `N(ρ̄) = 11` (3 ∤ 5); §S6.3 gives the unique weight-2 newform of level 11, `a₂ = −2`, `ε̄ = 1`. ℓ = 5: reducible (rational 5-torsion), outside §S6.3, and §3.2 discards it | Matches the hypotheses of §S6.3 | none |
| Headline `ribetTheorem21` (§1.3), unchanged | `B × B` with ℚ(i) acting through `[[0,−1],[1,0]]`; `J₀(23)` | `B × B`: centralizer ℚ(i), dim 2; ι not surjective (dim 4); F = ℚ, n = 2, `M₂(ℚ)`. `J₀(23)`: F = E = ℚ(√5), n = 1, simple | Both directions of the iff hold | none |
| Headline `totallyRealOrCm` (§1.5), unchanged | `J₀(23)`, `J₁(13)` | `x²+x−1` has discriminant 5, so ℚ(√5) is totally real. ℚ(√−3) is CM | Holds | none |
| Headline `ribetTheorem61` (§5.6), unchanged | base change of 11a1 | A = 11a1, E = ℚ, tangent rank 1, `A_ℚ̄ ≅ C¹` | Holds | none |
| Description sentence on citations by title (C01) | lines 928, 972, 979, 1508 | §R29.3.5's title is cited as R29.3 three times. §AG2.P.4 is cited as AG2.P once, a sentence after its id | Contradicted in this folder | C01 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.4 (Check) | EllipticCurveModularity §R29.1.1 | yes, at this head | yes: every ℚ-endomorphism of E/ℚ is `[n]` | used by the Check only |
| §1.4 | SmallRamificationAndAbelianVarietyBaseCases §5.1 | yes (main) | yes: marked `GL₂(K)`-type data | |
| §1.4 | AbelianSchemesAndArithmeticModuli A6 | yes (main) | yes: rational endomorphisms, A6.4, A6.8 | |
| §3.4 (step 2) | EllipticCurveModularity §R29.3.1 | yes, at this head | yes: an integral element in primes over infinitely many rational primes is 0 | |
| §3.4 | EllipticCurveModularity R29.3 | yes | yes: the layer contains §R29.3.1 | |
| §3.4 | ModularCurvesPartII §§16.1–16.7 | yes (main) | yes: §16.1, coefficient field of a newform | |
| §3.4 | ArithmeticGaloisRepresentations §5.3 | yes (main) | yes: recognition on a dense subset | |
| §3.4 | ModularForms Layer 8 | yes (main) | yes: §8.2, Galois conjugates of newforms | |
| §4.3 (step 1) | AutomorphicGaloisRepresentationsPartII §AG2.P.4 | yes (main, not changed here) | yes: Weak and Strict preserved under the raw operations | |
| §4.3 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes (main) | yes: dual and coefficient extension in the raw API | |
| §4.3 | AutomorphicGaloisRepresentations §§3.11, 4.9, 7.3 | yes; no heading changed by this pull request | yes: the dictionary, coefficient-prime local forms, the family over a large E | |
| Scope; supplier table | SerreModularityByCompatibleSystems §S6.3 | yes, at this head | yes: the strong form; slug `S6/strong-form-of-serre-conjecture` kept, so §3.2's citation resolves | |
| Supplier table | EllipticCurveModularity §R29.3.1 | yes, at this head | yes | |

- Source locators checked against the text: 1, Carayol86 §0.6, printed p. 410. This is the only source named in a changed line. It supports “defined over a rationality field … realised there”, and Théorème (A) compares only away from the residue characteristic, as step 1 says.
- Library declarations opened: none new. `Suggested.lean` is unchanged (0 declarations added, removed or restated).
- Cross-roadmap citations resolved: the 6 changed citations and the 11 *Needs:* items of the 3 changed sections. Citations in untouched text of the 5 suppliers this pull request also changes all resolve, because those suppliers lost no heading: EllipticCurves, EllipticCurveModularity, SerreModularityByCompatibleSystems and AutomorphicGaloisRepresentations only gained headings, and AbelianSurfacesModularity is a consumer.
- Merge base against head: no heading removed or retitled, and no layer id changed.
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 161 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder other than the pull request's own folders.
- Elaboration: `lake env lean` gives `declaration uses sorry` three times (lines 77, 92, 101) and nothing else.
- Downstream use: not repeated, because this is a review of the change. The change alters no clause of §3.6 or §6.3, only the ids of three providers: Serre existence for §3.2 → §S6.3; vanishing for §3.4 → §R29.3.1; the strict dual family for §4.3 → §AG2.P.4.
- Overlap check: read EllipticCurveModularity (lines 46 and 1607 hand GL₂-type modularity to this roadmap; this roadmap cites its R29 for dimension one). Searched EllipticCurveModularityTotallyReal, ClassicalSerreModularity and EllipticCurveModularityImaginaryQuadratic for GL₂-type and ℚ-curve objects: none found. The change adds no object, so nothing is shared. The open pull request that also changes this README edits only the *Needs:* line at its line 310, which this change does not touch, and the two merge cleanly.

Source independence: changed passages only. 6 passages compared with 1 source (Carayol86 §0.6 for the §4.3 step; the other five cite only suppliers): none shared, and the step is not a translation of §0.6. The largest share of locators is Ribet92, 54 of 84. No layer was added, removed or reordered, so the contents were not compared.

Research link: the headline targets are Ribet's 1992 theorems on GL₂-type varieties and ℚ-curves, made unconditional by Khare–Wintenberger 2009. Freitas–Le Hung–Siksek 2015 and Caraiani–Newton 2023 use modularity of ℚ-curves over quadratic fields. This rests on the README's statement of purpose and its sources Ribet92, KW-I, FLHS15 and CN23.

## Not verifiable

- None in the changed passages. The three locators earlier reviews could not read (Shimura71, FW84, DS05) are in untouched sections.

## Source issues

- none

## For the human reviewers

- none
