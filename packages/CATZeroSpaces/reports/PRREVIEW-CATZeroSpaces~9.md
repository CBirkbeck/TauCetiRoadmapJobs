# Review of CATZeroSpaces (pull request #9380 at 0371f12)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 74 changed lines since `2db788d`. The five clauses of §1.4, their derivation and Checks, the two added Lean statements, their dependencies, overlap and preservation of existing material were checked; no blocking finding remains. Accepted with four small corrections and three format notes, none blocking; no new question requires a human decision.

## C01 — Two pull requests allocate §1.4 to different additions

The second to merge must renumber its addition and its citations. Pull request #8409 adds “1.4 The averaged quadrilateral inequality” in `TauCetiRoadmap/CATZeroSpaces/README.md`, line 204, for translations of finite abelian groups; this head uses the same id for commuting permutations. The description places #8409 first. After rebasing on it, use the next free id here and update every corresponding citation in ExtractionOfGaussianFlagsPartIII, including its supplier contract in `TauCetiRoadmap/ExtractionOfGaussianFlagsPartIII/README.md`, line 558. Clause (iv) can identify the earlier translation result as its real-valued special case. The two additions have the same owner, CATZeroSpaces.

## C02 — The changed fingerprint unit `CATZeroSpaces.0` remains unclassified

The title “# Roadmap: CAT(0) spaces” in `TauCetiRoadmap/CATZeroSpaces/README.md`, line 1, is read as unit `0`; adding §1.4 and its named signatures changes that unit's fingerprint from `1f54d1009557` to `e3123b950744`. There is no classification under `goals/fingerprint-changes/`. Record this with `tauceti-roadmap fingerprints --pr 9380 --kinds FILE`; the appropriate kind is `strengthened`, since the unit gains required statements.

## C03 — Untouched text: README §4.1, lines 511–512, overlooks an existing Chebyshev-centre existence result

“Tau Ceti has no existence or uniqueness theorem for Chebyshev centres” overlooks `TauCeti.exists_isFrechetBarycenter` at exponent `∞`, together with `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter`, in `TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`, lines 287 and 170. They give existence for probability measures on proper metric spaces when the radius is finite somewhere and the distance functions are a.e.-strongly measurable. State that qualified existence result instead of claiming none exists. This untouched passage is for a separate pull request.

## C04 — Untouched text: README supplier contracts, line 814, give an extra file for the Cauchy convergence theorem

`cauchySeq_tendsto_of_complete` is declared in `Mathlib/Topology/UniformSpace/Cauchy.lean`, line 430, not in the additionally listed `Mathlib/Topology/MetricSpace/Cauchy.lean`. Drop the latter pointer in a separate pull request.

## N01 — The new declarations are outside the roadmap namespace

`TauCetiRoadmap/CATZeroSpaces/Suggested.lean`, lines 254 and 267, follows `end TauCetiRoadmap.CATZeroSpaces` at line 248. Qualify both new declaration names with `TauCetiRoadmap.CATZeroSpaces`; their elaborated names currently lie at the root.

## N02 — Layer 1's dependency summary does not include the added section's inputs

In `TauCetiRoadmap/CATZeroSpaces/README.md`, line 265, append that §1.4 uses §1.3 and Mathlib's `Equiv.sum_comp` and `Finset.expect`; the Mathlib supplier list could also name these two inputs. The section's own *Needs:* line already supplies them correctly.

## N03 — Untouched text: README Checks and references retain drafting history

Phrases such as “checked on 300 rational configurations” (§1.2, lines 144–145), “checked exactly on the grid of sixteenths” (§3.2, line 393), and “not consulted” (References, lines 899 and 901) could be removed in a separate pull request, leaving the mathematical checks and citations.

## Previous review

The previous review at this same head had no findings. Its seven nonblocking remarks remain: C01, “1.4 The averaged quadrilateral inequality”, still collides with this addition; C02, the unit arising from “# Roadmap: CAT(0) spaces”, still has no classification; C03, “no existence or uniqueness theorem”, and C04, the two `Cauchy.lean` pointers, are not repaired. N01, the declarations after `end TauCetiRoadmap.CATZeroSpaces`, N02, the dependency summary “Tau Ceti only”, and N03, the “checked”/“not consulted” phrases, are not repaired. They are retained above, with the finite-radius hypothesis made explicit in C03. The Scope line below is carried unchanged because there has been no change of section, target or source since that review.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.4, definition of E | Three real points 0,1,2; cyclic permutation; D = squared distance | Sum = 6; mean = 6/3 = 2 | Normalisation agrees with `Finset.expect` | none |
| §1.4(i), inverse invariance | Same cycle and its inverse | E(σ) = 2 = E(σ⁻¹) | Symmetry and bijective reindexing give equality | none |
| §1.4(i), symmetry control | S = ℤ/3; D(i,j)=2+1 if j=i+1, otherwise 2 | Quadrilateral LHS ≤ 6 < 8 ≤ RHS; E(σ)=3, E(σ⁻¹)=2 | Symmetry cannot be discarded | none |
| §1.4(ii), singleton | S singleton, D=1 | 2 ≤ 4; diagonal quadrilateral also 2 ≤ 4 | Nonzero diagonal is allowed | none |
| §1.4(ii), non-involutive permutations | S = {0,1,2} ⊂ ℝ; g=h=(012) | E(gh)+E(gh⁻¹)=2+0 ≤ 2·2+2·2=8 | No involution hypothesis needed here | none |
| §1.4(ii), route | Square, two coordinate flips; sum four-point inequalities | Diagonals: 8+8; sides: 4+4+4+4; divide by 4: 4=4 | Reindexing and inverse convention agree | none |
| §1.4(ii) and Check 1 | g=(01), h=(12), squared distance on {0,1,2} | E(g)=E(h)=2/3; E(gh)=2; 4 > 8/3 | Failure without commutation, as stated | none |
| §1.4(iii) and Check 2 | Unit square; commuting coordinate flips | E(g)=E(h)=1; E(gh)=2=1+1 | Equality in both conclusions | none |
| §1.4(iii), one/repeated factor | Two-point space; D≡1; list [h] or [h,h] | [h]: 1=1; [h,h]: E(1)=1 ≤ 1+1=2 | Repeated involutions are permitted | none |
| §1.4(iii), Check 3, empty product | Nonempty S; D≡1, then D≡0 | D≡1: quadrilateral 2≤4 but empty conclusion 1>0; D≡0: 0=0 | Empty-list condition excludes the counterexample | none |
| §1.4(iv), translations | ℤ/3 labelled 0,1,2 in ℝ; a=b=1; then unit square on (ℤ/2)² | ℤ/3: 2+0≤8; square: 2=1+1 | Sign b−a follows from inverse invariance | none |
| §1.4(v), pseudometric pullback | φ=(0,0,2); g=h=(012) | E(gh)+E(gh⁻¹)=8/3 ≤ 32/3 | Injectivity and separation are unnecessary | none |
| §1.4(v), negative control | Circle length 4; g=(01)(23), h=(03)(12) | Pointwise diagonals 4+4>1+1+1+1; averaged inequality 8>4 | Quadrilateral hypothesis excludes this space | none |
| `averaged_quadrilateral_of_commute` | ℚ-valued unit-square distances; two flips; elaborated type | Formal LHS 4 = RHS 4; all field, finiteness, symmetry and commutation binders retained | README clause (ii); not closed by `simp` | N01 only |
| `averaged_quadrilateral_prod_le_sum` | Three-dimensional unit cube; three flips; elaborated type | Formal LHS 3 = RHS 1+1+1; empty zero-diagonal case 0=0 | README clause (iii); one-tactic probes do not close it | N01 only |
| Untouched §4.1 statement addressed by C03 | μ=(δ₀+δ₂)/2 on proper space ℝ | Chebyshev radius at 1 is 1; at 0 is 2; infimum 1 attained | Pinned existence theorem applies at p=∞ | C03, separate PR |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | CATZeroSpaces §1.3, internal prerequisite | yes, README lines 158–202 | yes: squared-distance quadrilateral inequality in CAT(0) pseudometric spaces | Needed only for clause (v); no changed section cites another roadmap |

- Source checks: 0 newly added external locators; all five clauses derive from the displayed quadrilateral hypothesis, symmetry, reindexing and induction; clause (v) uses the existing §1.3. No additional supplier or hidden prerequisite is needed.
- Seven pinned declarations opened: `Equiv.sum_comp` (generated from `Equiv.prod_comp`, `Mathlib/Algebra/BigOperators/Group/Finset/Defs.lean:743`), `Finset.expect` (`Mathlib/Algebra/BigOperators/Expect.lean:60`), `TauCeti.IsCATZeroSpace` and `TauCeti.IsGeodesicSegment.dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean:70,101`), the two Fréchet declarations of C03, and the Cauchy declaration of C04. The expectation, rearrangement and representation near-matches do not state either new theorem.
- Preservation: all 853 original README lines and all 248 original Lean lines remain in order; six layer ids and subjects remain; exactly one section and two declarations are added. No list or contents lines are added, and `core = true` is present. No change lies outside the two folders named for this pull request.
- Citations and description: 0 new cross-roadmap prerequisites; the consumer's finite contract at ExtractionOfGaussianFlagsPartIII §1.3 and its supplier entry match §1.4. The description identifies this as a supplier addition; #8408 and #8409 already have a stated preceding merge order.
- Automatic checks: every supplied check passed, including the targeted build and supplier-gap check. Rerun output: `depcheck: 169 roadmaps, 965 edges, 0 problem(s)`; `sections: 0 finding(s) against 2db788d5db68 (CYCLE, UNRESOLVED and HELD block)`. No failed check was set aside.
- Elaboration: `lake env lean` on the original file succeeds with 22 `sorry` warnings and no other diagnostics. A scratch copy with `#check @` for both added declarations retains every hypothesis and confirms their root names. Neither added theorem closes under the one-tactic probes.
- Exact adversarial computation: 572 commuting pairs on line/star squared distances with offsets 0 and 1, for cardinalities 1–4, and 158 lists of coordinate flips, including repetitions and empty lists, for cubes of dimensions 0–3; no failure under the stated hypotheses.
- Filed text: none found.

Overlap check: read ContinuousRankLatticesAndFiltrationsPartII, CATZeroSpacesPartII, MetricPoincareInequalities, LatticeSystemsWithRealScalingAndPlaces, InjectiveMetricSpacesAndTightSpans, OperatorMonotoneFunctionsAndMatrixMeans, OptimalTransport and CoarseGeometryOfGroupsDictionary. The first's §5.1 is the cube specialization of §1.4(iii); CATZeroSpaces owns the general averaged quadrilateral result, and that open roadmap can consume it. The translation specialization added by #8409 has the same owner (C01). The positive-definite metric belongs to OperatorMonotoneFunctionsAndMatrixMeans; the native CAT(0) and proper-space barycentre foundation belongs to OptimalTransport/Tau Ceti; the visual boundary belongs to CoarseGeometryOfGroupsDictionary. No other scope read owns the newly added general result. Board-package matches are the additions underlying these same pull requests.

Downstream use: ExtractionOfGaussianFlagsPartIII §1.3(c)–(d), finite analogue, five clauses: finite nonempty index and ordered field → §1.4 hypotheses; symmetric quadrilateral kernel → §1.4 hypotheses; inverse invariance → §1.4(i); commuting involution bound → §1.4(ii)–(iii); iteration and empty product → §1.4(iii). The consumer explicitly proves its residue-average version directly; it does not claim that `Finset.expect` already represents that average.

Source independence: changed passages only; 8 changed blocks (statement, route, three Checks, needs paragraph, two docstrings) compared with existing §1.3 and the two cited Mathlib API files. No borrowed prose, table or figure identified. There are 0 new external source locators, hence no largest external-source share in the change; the source-text certification of untouched passages is not repeated. No layer is added, removed or reordered, so the contents comparison is outside this change.

Research link: The README links §1.3 to Sato's quadrilateral characterization (2009); §1.4 supplies its averaged form. ContinuousRankLatticesAndFiltrationsPartII §5.1 identifies the cube specialization as Enflo type 2. ExtractionOfGaussianFlagsPartIII §1.3 uses the involution estimate for flag energies. This connection is recorded from the READMEs.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published mathematics for the added 1.4: openai/math carries (i) and the involution case (iii) as `cost_inv` and `cost_enflo` (`Current/Action.lean` at 25d68c0, read); (ii) is their common general form, proved by the same averaging of 1.3's quadrilateral inequality (Sato, Arch. Math. 93, 2009). Field: mathematics. No cited author is CBirkbeck.

## Not verifiable

- The other fourteen seeded targets lie in unchanged, unaffected text; their external source locators were not reopened. The added §1.4 has a complete internal derivation and no external source locator.
- The previous Scope line is retained as required; its external formalization and publication-venue checks were not repeated at this unchanged head.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- none
