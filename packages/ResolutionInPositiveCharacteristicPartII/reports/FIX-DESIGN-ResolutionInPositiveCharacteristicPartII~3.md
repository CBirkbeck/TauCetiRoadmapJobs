# Repair report: FIX-DESIGN-ResolutionInPositiveCharacteristicPartII~3

The review REV-DESIGN-ResolutionInPositiveCharacteristicPartII~2 (of 463b1c9) raised one finding, F01 (the summary calls it R01), five small corrections C01–C05 and three format notes N01–N03. F01 is applied. Every small correction and format note is applied; none is disputed. Files changed: `packages/ResolutionInPositiveCharacteristicPartII/design/README.md`, `packages/ResolutionInPositiveCharacteristicPartII/design/plan.json` and `packages/ResolutionInPositiveCharacteristicPartII/sources.toml`.

## F01 (P2) — applied

Old → new, third headline bullet of the Summary: "For J finite, the elements of the pieces of an ℕ^J-grading of A ⊆ K are exactly the elements of A homogeneous for some weight of A" → "For J finite and A ⊆ K with fraction field K, every ℕ^J-grading (P_d) of A has a weight W of A such that the elements of the P_d are exactly the elements of A homogeneous for W."

Evidence.
- The trivial weight of 2.1's third Check makes every element homogeneous. Under the old wording the right-hand set was therefore all of A, which refutes it at A = k[s, t] with f = s + t.
- 2.2(b) has the quantifiers the right way round: one W, then membership in some P_d iff homogeneous for W. The filed §1(b) says the same.
- 2.2(a)/(b) and the route (extending the Hahn embedding from A to Frac A = K) need A to have fraction field K, so the new wording states it.
- The new sentence holds on the review's instance: with χ(a, b) = a + b·√2, lead(s + t) = t ≠ s + t (2.2's first Check).

Pattern. I checked every other place that restates 2.2:
- 2.2(a) and 2.2(b): correct.
- 9.2 step 1 ("2.2(b) gives a weight W whose homogeneous elements of A are the elements of the P_d"): correct.
- The worked example: correct.
- Plan target 2.2 and the plan summary: correct.
- The other two Summary headlines (9.2, 8.3): they carry the hypotheses of their sections. "Essentially of finite type" in 8.3 comes from ResolutionInPositiveCharacteristicPartV §1.2 for a marked algebra, and char K = p from k ⊆ K.

No other change was needed.

## Small corrections and format notes

- **C01** (applied differently). I confirmed at the head of ValuationsOfOrderedFields' pull request that `**5.7 Overrings and convex subgroups.**` stands in LocalFieldsRamificationPartII Layer 5; on main the layer ends at **5.6**. The planned section *graded rings of valuations* is no longer cited as §5.7 anywhere.
  - Where it is now cited by layer and title: the Conventions bullet, the contract heading text, the planned DefectOfValuedFields §§2.7 and 8.5 (statements, route and their needs lines), the plan's supplier `what` and gap `detail`, and `sources.toml` (`cited_for` of Tei03). The `*Needs:*` lines of the body already used the layer form.
  - Why this form: the package can give the unit whatever id is free when it is written, and no citation here can be read as the other roadmap's §5.7. The overlap tool's lead "only an open revision defines LocalFieldsRamificationPartII §5.7" no longer applies.
- **C02** (applied). Both the Conventions bullet and the DerivedDeRhamCohomology contract now say that §0.28 comes after DerivedDeRhamCohomology §0.27, which ResolutionInPositiveCharacteristicPartV adds at the end of that layer. The plan's gap `detail` already said "after that section". The pull request's description is not this lane's to edit (see the maintainer notes).
- **C03** (applied). LogVolumesOfLabelledMatrices → LogVolumesOfLabelledMatricesAndTheirModels.
- **C04** (applied).
  - 7.2: "Prove further: the depth of a centred x equals −x(f) for some mark f", with its one-line route → a sentence marking it as a remark obtained by unfolding the definition (M finite and nonempty, so the maximum is attained). The sentence names its user, 8.2 step 5, where some mark has value 0 at depth 0. The route line is removed.
  - Plan target 7.2: kind `theorem` → `definition`, name `MarkedAlgebra.CenteredValuation`. Its API entry `CenteredValuation.exists_mark_eq_depth` stays, marked as a remark.
- **C05** (applied).
  - I checked ResolutionInPositiveCharacteristicPartV §1.4 at the head of its pull request (7146d9a). It has (a) log valuation trivial on k, (b) tilt_x ≤ W on A, (c) the gap, and (d) the bound from generators.
  - 7.3 now recalls them as (a), (b), (c) and says that (d) is 7.4.
  - The new statement has no letter. It is headed *Leading parts between the tilt and the weight*, and its route cites "ResolutionInPositiveCharacteristicPartV §1.4(c)" for the gap.
  - Pattern: 7.2 recalled ResolutionInPositiveCharacteristicPartV §1.3 as (o), (i), (ii), while that section letters them (a), (b), (c). 7.2 now uses (a), (b), (c), and plan targets 7.2 and 7.3 follow.
  - Other citations are lettered correctly: 7.4 and the contract (§1.4(d)), and 8.4 (§2.4(b), the statement on common-maximum formulas). Sections 1.5, 3.1, 8.1 and 9.1 cite no letters.
- **N01** (applied). `TauCeti.IsPBasis.basis` → `TauCeti.IsPBasis.fintypeBasis` in three places: 3.1's text, its `*Needs:*` line, and the Tau Ceti contract (which now reads "for a finite p-basis, the basis of p-monomials indexed by the exponents with entries below p"). The plan prerequisite of 3.1 follows.
  - At the Tau Ceti pin (TauCeti/FieldTheory/Frobenius/PBasis.lean), `IsPBasis.basis` (line 362) is indexed by `ι →₀ Fin p`. `IsPBasis.fintypeBasis` (line 373) is its reindexing by `ι → Fin p` for `[Fintype ι]`, which is the one ResolutionInPositiveCharacteristicPartV §2.1 names.
  - `basis` is not named elsewhere in this README.
- **N02** (applied). "the planned roadmap DivisorClassesOnSurfacesOverFiniteFields" → "the roadmap DivisorClassesOnSurfacesOverFiniteFields".
- **N03** (applied). In the planned *graded rings of valuations* (c), the citation now follows "is the rational rank of Γ_v", as "(Tei03, Proposition 3.5, for the valuation ring of v)". The second equality is then said to follow by additivity of transcendence degree over k ⊆ κ_v.
  - What I checked: Tei03 line 929 states Proposition 3.5. For a local domain R dominated by ν, the transcendence degree of gr_ν R over k_R is r(ν) + t_(k_R)(ν).
  - For R the valuation ring itself, k_R = κ_v and t = 0. So it gives trdeg_(κ_v) = rr(Γ_v) for the valuation ring, and gr_v K is its localisation at the nonzero homogeneous symbols.

## Checks

Dependency check (`gate --candidate … --only ResolutionInPositiveCharacteristicPartII`), after the last edit:

```
candidate: ResolutionInPositiveCharacteristicPartII is not in the merge order yet; checked as if placed after ResolutionInPositiveCharacteristic (the intake inserts it when its design is accepted)
note: supplier ResolutionInPositiveCharacteristicPartV of ResolutionInPositiveCharacteristicPartII is not in the merge order; it must be inserted before ResolutionInPositiveCharacteristicPartII
depcheck: 138 roadmaps, 682 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check (`gate --sections … --name ResolutionInPositiveCharacteristicPartII`):

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ResolutionInPositiveCharacteristicPartV (#7897 at 7146d9a); ResolutionInPositiveCharacteristic (#7690 at 02752b8)
sections: 0 finding(s) against f35d762b5549 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Both checks were run again after the last edit, with the same output as above: `depcheck: 138 roadmaps, 682 edges, 0 problem(s)` and `sections: 0 finding(s)`.

Other checks:
- `validate_plan` returns []. `design_summary` is unchanged: "9 layers, 36 targets, 70 tests, 5 gaps (5 for suppliers)".
- `roadmaps resolve` (main 3dadbbc, 519 open heads) gives three leads: SaturationAndQuantifierElimination §3.5, DerivedDeRhamCohomology §0.28 and DefectOfValuedFields §8.5. All three are sections this design plans. Lean names found nowhere: none. The tool did not check library names; I checked `TauCeti.IsPBasis.fintypeBasis` at the pin by hand (above).
- The design stage has no `Suggested.lean`, so nothing was elaborated.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary, headline 2.2 (new) | k[s, t] bidegree, χ(a, b) = a + b·√2; J = ∅; A = k[t] ⊂ k(s, t) | W(s + t) = √2, lead = t ≠ s + t, s + t in no P_d (both sides exclude it); s ∈ P_(1,0), lead s = s (both include it); J = ∅: P_0 = A, trivial weight, both sides all of A; A = k[t]: φ extends to k(t) only, no weight on k(s, t) from the route | holds; needs the fraction-field hypothesis, now stated | sentence replaced |
| 7.2 remark (depth attained) | cusp, M = {t², t³}, x(t) = −δ; M = {1}; M = ∅ | max(−2δ, −3δ) = −2δ at t², depth 2δ; depth = −x(1) = 0; M = ∅ excluded by "nonempty" (the maximum would not exist) | holds, by unfolding | target → remark |
| 7.3, leading parts between tilt and weight (relabelled) | k[t], degree weight, x = −ε·ord_t; f = 1 + t and f = t + t², g = tilt_x and g = W; f = 0 | tilt_x(1 + t) = 1 − ε = tilt_x(t); W(1 + t) = 1 = W(t); W(t + t² − t²) = 1 < tilt_x(t + t²) = 2 − 2ε, so g(t) ≤ 1 < g(t + t²) for g between, and g(t²) = g(t + t²); lead 0 = 0 | holds | label and citation only |
| route of 7.3, Part V §1.4(c) | the pair (t, t + t²) | W(t) = 1 < 2 = W(t + t²) gives 1 < tilt_x(t + t²) = 2 − 2ε | the cited clause gives the step | "(b)" → "§1.4(c)" |
| 3.1, coordinates in `fintypeBasis` | x = (t) on k(t), p = 2, f = t³ | fintypeBasis(1) = t, f = (t)²·t, coordinate t², p-th root t = C_1(t³); 3.1's Check formula at i = 3, e = 1 gives t^1 | agrees | name only |
| planned *graded rings of valuations* (c), Tei03 placement | t-adic on k(t); trivial valuation on k(t); lexicographic rank two on k(s, t) | rr = 1, κ = k, gr = k[τ, τ⁻¹], 1 = 1 + 0; rr = 0, κ = k(t), gr = k(t), 1 = 0 + 1; rr = 2, κ = k, 2 = 2 + 0 | both equalities hold; Proposition 3.5 gives the first, for the valuation ring | citation moved |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §1(b) weight of a multigrading | 2.2(b) unchanged; Summary restates it | same (the Summary now states it with the filed quantifiers and hypothesis, F01) |
| §2(b) centred valuations, depth; Statements (i), (ii) | 7.2 | cited: ResolutionInPositiveCharacteristicPartV §1.3, now with that section's letters (a)–(c); the remark on the attained depth is beyond the filed text (C04) |
| §2(c) tilt; Statements (iii), (iv) | 7.3, 7.4 | cited: ResolutionInPositiveCharacteristicPartV §1.4(a)–(d), now under those letters (C05) |
| §3(a)–(b) p-bases, Cartier coefficients, Cartier frames | 3.1 | cited: ResolutionInPositiveCharacteristicPartV §2.1; the Tau Ceti basis is named `TauCeti.IsPBasis.fintypeBasis` (N01) |
| addition A-LFR | the planned section *graded rings of valuations* at the end of LocalFieldsRamificationPartII Layer 5 | same statements; cited by layer and title instead of §5.7 (C01); the Tei03 locator placed at the first equality of (c) (N03) |
| addition A-DDR | DerivedDeRhamCohomology §0.28 (planned) | same; the README says it follows §0.27 (C02) |
| addition A-DVF | DefectOfValuedFields §§2.7 and 8.5 (planned) | same statements; their citations of the A-LFR section by layer and title (C01) |

No filed statement was changed by this repair. The rows of the earlier repair marked `corrected` (F03, F04 of the first round) are untouched.

## Beyond the filed text

- 7.2: the remark that the depth is attained at a mark. It was already present; it is now stated as a remark, not as a target.
- 7.3: the title *Leading parts between the tilt and the weight* for the statement that was labelled (c).

No source was added. `sources.toml` changes only in Tei03's `cited_for`.

## Doubts about the filed text

None new. The doubts of the earlier repair stand, on the direction toward ResolutionInPositiveCharacteristicPartV and on the filed Part V numbering.

## For the maintainer

- *Two adders in LocalFieldsRamificationPartII Layer 5.* ValuationsOfOrderedFields (an open roadmap pull request) adds §5.7 there. This design now cites its own planned section by layer and title. The package gives the unit the next free id of that layer and makes the citations follow it.
- *DerivedDeRhamCohomology §0.28* exists only after ResolutionInPositiveCharacteristicPartV's pull request has added §0.27. The description of this roadmap's pull request should name that pull request as a dependency of the addition (review C02). This lane does not write pull-request text.
- *The review's question for the author.* ResolutionInPositiveCharacteristicPartV's Scope says that ResolutionInPositiveCharacteristicPartIII and ResolutionInPositiveCharacteristicPartIV own the statement of simultaneous refinement. This design states SR_k (6.2) and claims it, as the filed §4 does. The review reads Part V's sentence as the one that is off. This package does not change that; it is for Part V's author or a human.
- *Names other roadmaps cite.* No section id of this roadmap changed. The plan's proposed name for target 7.2 is now `MarkedAlgebra.CenteredValuation` (kind definition), and the API name `CenteredValuation.exists_mark_eq_depth` is kept.
- Ownership against open pull requests: `roadmaps show` was used for ResolutionInPositiveCharacteristicPartV (at #7897) and for LocalFieldsRamificationPartII at the head of ValuationsOfOrderedFields' pull request. No new object is claimed by this repair.
