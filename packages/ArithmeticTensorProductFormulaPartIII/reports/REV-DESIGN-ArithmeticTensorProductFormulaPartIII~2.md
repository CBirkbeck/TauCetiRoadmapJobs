<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41682#issuecomment-7923173344 -->
Review (codex) of d3dd831

Verdict: needs_changes

**Source independence:** 19 passages compared across OAI26lib and OAI26RHE (14 sampled source comparisons and five further passages: §1.1 coefficient fields, §1.3 thermal clauses, §4.1 height, §11.2 climate and the tilt route), plus the §2.1 pull-back comparison with its supplier. No copied prose identified. OAI26lib has 32 of 35 Locators paragraphs, counted afresh; ACT occurs in 5, OAI26RHE in 3 and FritzVS2 in 1, with overlaps. OAI26lib is a module collection, not a chaptered monograph. Its opened imports and modules support the flat → square device → height → anchor and extraction → climate → parity → thermal dependencies; the design interleaves those constructions rather than reproducing a contiguous module order. The earlier round's broader arrangement comparison remains incremental evidence.

**Research link:** OpenAI (2026), OAI26lib Exact/Exists and Parity/Correction, carries the flat-to-anchor and anchor-to-thermal constructions. OAI26RHE Theorem 3.27 states the related Euclidean product formula; this connection rests on the opened declarations and manuscript statement.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: the openai/math development carries anchors, candidates and thermal families. The decision covers its unrefereed status and research-fit questions. The subject is arithmetic tensor geometry, convexity and probability; pinned measure, inner-product-space and product-formula APIs provide lower layers.

1. **F01** (P2) The flag-off example has price zero, not ln 4.

   The Check would teach an implementer to use an inadmissible absolute value for a flag-off tariff. In the first Check of §1.4, `packages/ArithmeticTensorProductFormulaPartIII/design/README.md` line 146, and the corresponding test in `packages/ArithmeticTensorProductFormulaPartIII/design/plan.json` line 215, T = (3,4) at scale 1 is assigned ln 4. Part I explicitly requires a nonarchimedean absolute value when the flag is off (`packages/ArithmeticTensorProductFormula/design/README.md`, §2.1, lines 202–209). For K = ℚ with the 2-adic absolute value, |3|₂ = 1 and |4|₂ = 1/4, so both §1.4 bounds are ln(max(1,1/4)) = 0. In fact every nonarchimedean absolute value gives |3|, |4| ≤ 1 and 1 = |4−3| ≤ max(|3|,|4|), hence that maximum is always 1. The usual real absolute value giving maximum 4 is not an allowed instance here.

   Keep the example and specify the 2-adic tariff, changing its value to 0 in both files. This tests the same coincidence of bounds: lower = upper = 0. Keep the adjacent flag-on example unchanged: over ℝ it correctly gives lower ln 4 and price ln 5. The previous review's computed row for the flag-off case repeated the erroneous value; that row is superseded by this computation.

2. **F02** (P2) The plan assigns norm one to the zero local matrix.

   The repaired test in the plan is still false for an allowed matrix, although the README already has the necessary hypothesis. The test at `packages/ArithmeticTensorProductFormulaPartIII/design/plan.json` line 114 says that A ⊗ 1 has norm “1 for nonempty Z”. Its enclosing target's hypotheses specify H, the coefficient field and t, but do not assume A ≠ 0. Take singleton X, Y and Z and A = [0]. This is local: Part I §2.2, line 235, allows a scalar multiple of a product of local factors, including scalar 0. Its operator norm, by Part I §2.1, line 207, is sup of zero ratios, hence 0, not 1. The cost-at-most-zero conclusion remains true.

   Add “For a nonzero local matrix A” to this test, matching §1.2's Check at README line 85. Then singleton A = [1] has norm 1 and an empty spectator has norm 0, as intended. Alternatively retain arbitrary A and state equality 1 only when A ≠ 0 and Z is nonempty. This is the remaining qualification in the F02 repair, not a defect in the repaired thermal-family theorem.

**Summary.** Changes are needed for two numerical assertions in Checks: the flag-off example uses the ordinary absolute value where a nonarchimedean one is required, and the plan's repaired operator-norm test omits the nonzero-matrix hypothesis. The four previous findings have been repaired in the README; the latter omission remains in the corresponding plan entry. There are two P2 findings, no small corrections and no format notes; both dependency checks pass.

## Previous findings

Each prior finding was checked against its repaired passage; no prior finding was marked not actionable.

| previous finding | repaired passage | result |
|---|---|---|
| F01, reversed supporting-function comparison | README line 1108: “The slope premise passes to φ_y”; it evaluates at z+n·y and takes the finite sum of limits, then concludes “f(u) = g(u) ≤ b”. Plan line 1604 carries the same step. | Repaired. For f = Euclidean norm and u = e₁+e₂, g(e₁)+g(e₂) = √2 ≤ √2. The individual differences still satisfy √2−1 < 1/√2, correctly recorded as a negative control. |
| F02, equality of spectator operator norms | README line 847: “operator norm at most that of ι(A) (equal to it when Z is nonempty, and 0 when Z is empty)”. README line 85 now starts with a nonzero matrix; line 249 gives upper bounds for the eraser. | README repaired; plan partly repaired, R02. A = [1] gives 0 ≤ 1 with empty spectator and 1 = 1 with singleton spectator. |
| F03, sum of place weights | README line 288: “−Σ_(v∈s) n_v ≤ −1 < 0”, with the explicit ℚ, {∞,2} value −2. | Repaired. Infinite weights sum to 1; extra finite-place weights are positive. |
| F04, reverse triangle inequality | README line 866: “it reads 2 ≤ 4”. | Repaired. The norms are 5, 3 and 4, so |5−3| = 2 ≤ 4. |

The repaired patterns were searched elsewhere in the README and plan. In particular, §3.3 now uses an upper bound for the tag eraser, and the tilt application in §13.2 uses the finite-sum conclusion rather than the old termwise comparison. R01 is a separate error in the original numerical examples.

## Verified sound

This is a design review: the deliverables contain 16 layers and 35 numbered targets. No Suggested.lean is supplied for review. The headline groups are §3.2 recognition, §8.1 dominated multiplicative extraction, §15.1 thermal families from a rational flat, and §§15.2–15.3 AP/BAP and the planar consequence. Sections 7.2 and 14.1 are the intermediate existence theorems. The general monoid statement of §8.1 is expressible on native carriers; a package should state it. The tensor headlines require the actual price/layout carriers, not arbitrary predicates standing for them. Padding, import, binder and one-tactic tests on a package file are not applicable here.

The earlier review's computed rows for untouched targets are retained as incremental evidence, except its flag-off row, corrected by R01. The following table records the sampled targets, headlines and repaired or refuted passages. These are computations testing statements, not substitutes for proofs of their full generality.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 costs | singleton A = [1], singleton or empty spectator | norms 1 and 0 respectively; cost bound 0 in either case | repaired README valid | none |
| plan 1.2 Check | singleton A = [0], singleton spectator | actual norm 0; asserted norm 1 | false | R02 |
| 1.4 flag off | ℚ, 2-adic value, T=(3,4), λ=1 | ln max(1,1/4)=0 on both bounds; printed ln 4≈1.386294 | false | R01 |
| 1.4 flag on | ℝ, T=(3,4), λ=1 | ln 4≈1.386294 ≤ ln 5≈1.609438; soft_(1/2)(ln3,ln4)=ln5 | correct | none |
| 2.1 pull-back | distance 3 pulled back by dilation 2 | distance 6 versus required 3; scaling price by 1/2 restores 3 | isometry hypothesis separates models | none |
| 3.1 shared-bit rate | one-site ℓ², λ=1 | ln√2/ln2=1/2 | correct | none |
| 3.2 recognition/folding | two scalar summands 1,1 | ln2≈0.693147 > soft_(1/2)(0,0)≈0.346574; soft_1(0,0)=ln2 | extra folding width necessary | none |
| 3.3 rate | cold wire of length 3, two labels | value 3ln2; rate 3=W({a,b}) | correct | none |
| 3.3 repaired eraser bound | ℝ, two tags, one site; empty layout | norm √2≤√2; empty norm 0≤√2 | upper bound covers empty case | none |
| 4.1 non-example | Q identically −∞, K=ℚ, s={∞,2} | error 0≤exp(−n); weighted sum −2<0 | repaired negative control | none |
| 4.2 subadditivity | binary wire, displacements 1 and −1 | 0≤ln2+ln2 | correct | none |
| 5.2 composition | x∈V nonzero, J=1, menu {(1,x)} | one test, entropy log₂1=0≤εn | correct special case | none |
| 5.3 height | one-site T=1, δ>0 | nonzero Z costs 0>−nδ; Z=0 has error 1; hence each a_v≥0 | correct | none |
| 7.2 rescaling | saving δ=1 bit | saving ln2≈0.693147 nats; rate −1 bit becomes −ln2 | sign and positive saving preserved | none |
| 8.1 extraction | p(g^n)=(2^n+1)/2, n=1,2 | p=1.5,2.5; q=2,4; limiting root 2 | inherited computed control | none |
| 9.1 burst | U=(1), T=(1,1), t=1 | ln√2=0+(1/2)ln2 | equality | none |
| 9.2 rate bound | singleton site, infinite place, t=1 | ρ=1/2≤w+c=0+1/2 | equality | none |
| 11.1 stationary probability | X singleton, S nonnegative constants | δ mass 1; integral c=c≥0 | correct | none |
| 11.1 empty space | X empty, S additive submonoid | 0∈S but existential point count 0 | premise fails; no illicit empty probability | none |
| 11.3 climate feasibility | scalar T=2 over ℚ | infinite contribution ln2; including 2 gives ln2−ln2=0 | finite-set direction correct | none |
| tilt route | Euclidean norm, x₁=e₁,x₂=e₂ | original f-difference √2−1≈0.414214; g-difference 1/√2≈0.707107; sum √2≤b=√2 | corrected sum argument valid | none |
| tilt boundary | no directions; G=ℤ/2 | f(0)=0≤b; on ℤ/2, 2f(x)=f(0)=0 | no hidden non-torsion assumption | none |
| 14.1 inherited cost | A=[1], empty spectator | 0≤1 | repaired inequality | none |
| 14.1 continuity | T=(3,4), T′=(3,0) | |5−3|=2≤4 | corrected Check | none |
| 15.1 completions | ℚ(√2), two real places | weights 1/2+1/2=1; closure of embedded K in ℂ is ℝ, not ℂ | density distinction correct | none |
| 15.2–15.3 | ℚ(i), E=ℝ² | complex-place weight 2/2=1; dimension 2≥1 | claimed application fits | none |
| 16.2 units | scalar 2, λ=1 | 1 bit times ln2=ln2 nats | temperature unchanged | none |

### Sampled source locators

The formal development was read as text, not executed. OAI26lib line numbers below are qualified by module and refer to its extraction. The manifest's existing entries were preserved. Short.lean was fetched through the source service at the recorded commit, using the authors' repository; no reference request remains outstanding.

| target | source evidence and comparison |
|---|---|
| 1.2 | OAI26lib HeckeWeil/T/Defs.lean, Cost lines 169–173 and Compatible lines 201–211: finite spectator quantification, continuity, upper bound and inherited cost match. |
| 2.1 | OAI26lib HeckeWeil/Flats/Spec.lean, API lines 15–16 records flats in every dimension. The actual pull-back implication was checked against its owner, PlanarPricesInPositiveCharacteristic §1.2, API, README line 64: maps and nonnegative multiples preserve dual-test prices with the stated wire metric. The isometric specialisation follows by substituting c=1. |
| 3.1 | OAI26lib Core/Book.lean lines 25–59; Core/Fold.lean lines 26–43; Core/Shared.lean lines 115–122. The finite nonempty crude-family convention is harmless: an empty family has bottom price. |
| 3.2 | OAI26lib Core/Direct.lean split lines 64–72, fold lines 74–87; Core/Fold.lean Split.crude lines 125–135. The source supplies recognition and the padding term. Its site carrier is a normed additive group; arbitrary sites in the design are an extension by the written combinatorial route. |
| 3.3 | OAI26lib Core/Fold.lean Split.rate lines 106–108 and Direct.split lines 139–141 give rate W+c; Split.crude gives the added card(s)c. |
| 4.2 | OAI26lib Exact/Anchor.lean lines 28–39: placement subadditivity, integral nonzero input, finite set containing infinity, positive saving and infinitely many powers all match after rescaling rates. |
| 5.2 | OAI26lib TensorPrice/Composition.lean splice lines 298–311: positive c and ε, positive J, finite menu, spans of V^m and eventual tests of x^(Jn) support the statement. |
| 5.3 | OAI26lib Coffer/Short.lean fence_square lines 227–241 gives the finite-site fence from square devices, metric and Laws; Coffer/Close.lean fence_flat lines 22–35 reduces arbitrary sites to finite nonempty ones. This uses the law inputs expressly identified in the design; it is not an independent proof of those inputs. |
| 7.2 | OAI26lib Exact/Exists.lean anchor_exists lines 60–73: Nontrivial E and the rational flat seed occur in the statement, with number-field assumptions in scope. |
| 9.1 | OAI26lib Extract/Fair.lean lines 29–42 contains all four clauses, including nonempty I, sitewise maps and joint injectivity. Cloud/Contract.lean lines 55–58 defines Candidate by rules, fairness and folding. |
| 9.2 | OAI26lib Cloud/Contract.lean Fair.rate lines 68–77, candidate lines 79–84, shifts lines 86–94 and Candidate.compact lines 123 onward: rate bound, recognition and compactness match. |
| 11.1 | OAI26lib Cloud/Mean.lean Good lines 36–39 and stationary lines 142–145 have the additional positive-functions condition, which the README explicitly identifies. The broader stated route uses the three resolved suppliers below. |
| 11.3 | OAI26lib Cloud/System.lean exists_climate lines 173–183: anchor and density at infinite places appear explicitly. Integration of the finite surplus sum gives the climate condition. |
| 14.1 | OAI26lib Parity/Correction.lean Anchor.thermal lines 116–123: anchor, coefficient family, positive temperature and density at infinity, without total complexity. |
| 16.2 | OAI26RHE Definition 3.25, printed p.124, lines 6303–6327; Theorem 3.27, printed p.125, lines 6342–6364. Integral inputs, primewise laws, local-degree probabilities, joint convexity and binary units agree. The comparison does not claim that §15 constructs one simultaneous H over ℚ̄. |

### Supplier resolution and ownership

The revised passages' cross-roadmap Needs citations resolve as follows. Part I means the board design `packages/ArithmeticTensorProductFormula/design/README.md`, not a pinned Tau Ceti module. The proposed tilt section is written in full in this design; the table does not represent it as an existing section on main.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | ArithmeticTensorProductFormula §2.1 | yes, board | yes | tariff norm and operator norm, lines 195–223 |
| 1.2 | ArithmeticTensorProductFormula §2.2 | yes, board | yes | layouts and local matrices, including zero, line 235 |
| 1.2 | ArithmeticTensorProductFormula §2.3 | yes, board | yes | price law (4), line 263 |
| 3.3 | ArithmeticTensorProductFormula §1.3 | yes, board | yes | width laws |
| 3.3 | ArithmeticTensorProductFormula §2.3 | yes, board | yes | product and direct-sum rules |
| 3.3 | ArithmeticTensorProductFormula §3.1 | yes, board | yes | shared labels/views |
| 3.3 | ArithmeticTensorProductFormula §3.2 | yes, board | yes | expansion of a view |
| 4.1 | ArithmeticTensorProductFormula §2.2 | yes, board | yes | products of layouts |
| 14.1 | ArithmeticTensorProductFormula §2.3 | yes, board | yes | price and topology |
| proposed ConvexAnalysisAndDuality §3.9 | ConvexAnalysisAndDuality §3.1 | yes, main | yes, for the comparison | directional derivative at y in direction z, README line 415; the group-valued route is written independently |
| 2.1 | ArithmeticTensorPricesPartII §8.4 | yes | yes | definition and wire metric, line 776 |
| 2.1 | PlanarPricesInPositiveCharacteristic §1.2 | yes | yes | pull-backs, line 64 |
| 5.2 | ArithmeticTensorPricesPartII §8.4 | yes | yes | objects, liveness, finite words, asymptotic span; composition is added here |
| 11.1 | ArithmeticTensorPricesPartII §4.1 | yes | yes | mean on bounded functions, line 322 |
| 11.1 | ClassicalErgodicTheory §0.6 | yes, main | yes | Radon representation and compactness, line 354; nonemptiness follows by applying feasibility to 0∈S |
| 11.1 | AmenableGroups §9.2 | yes, main | yes | commuting continuous affine maps, line 1294; the probability constraint set is nonempty, compact and convex |
| 3.2 | LargeDeviations §6.1 | yes, main | yes | type count in proof route, line 751 onward, with n+1 samples there |

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPrices; dual-test carriers, spans, wire laws and planar devices belong to ArithmeticTensorPricesPartII §§6.1–6.2, 8.4, 9.0; pull-backs, placement convexity, shared-bit values and minimal homogeneity belong to PlanarPricesInPositiveCharacteristic §§1.2, 5.1–5.3; flexible prices and the older height predicates belong to ArithmeticTensorPrices §§8.3, 11.1. This design owns the stated arbitrary-dimensional anchor/thermal-family extensions and its explicit new composition and separation statements. No second-copy claim is made.

The object search through the roadmap service for dominated homomorphisms, composition of asymptotic spans, invariant probability by separation and the tilt lemma returned no additional owner. This is a search result, not a proof of absence under every possible terminology. The closest-roadmap ownership paragraphs above distinguish the imported constructions from the new ones.

The pin declarations opened include `stdOrthonormalBasis`, Mathlib/Analysis/InnerProductSpace/PiL2.lean:1060 (finite-dimensional orthonormal basis); `MeasureTheory.Measure.support_mem_ae_of_regular`, Mathlib/MeasureTheory/Measure/Support.lean:177; and `MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous`, Mathlib/MeasureTheory/Measure/Regular.lean:994 (Borel spaces and continuity are required). The thermal construction has these hypotheses. In Tau Ceti, NumberTheory/NumberField/Global/Places/Basic.lean:259 defines `TauCeti.GlobalNumberFields.normAbs`, and line 329 proves `finprod_normAbs_eq_one` for x ≠ 0. Analysis/SpecialFunctions/Log/SoftMaximum.lean:51 defines `TauCeti.softMaximum` as log partition divided by β: the README's comparison at β=1/w is restricted to w>0, correctly avoiding its zero-scale junk value.

Dependency output:

```text
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 67 roadmaps, 243 edges, 0 problem(s)
```

Section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: thermal families from a rational flat, 5 clauses: rational flat → §2.1; number field and positive dimension → §7.2; one H chosen before k,t → §15.1; dense coefficient family and t>0 → §§1.1,14.1; six thermal clauses including summability → §§1.3,12.1,14.1.

Downstream use: AP/BAP, 4 clauses: all relevant dimensions → §15.2(b); transfer to E → §2.1; total complexity and the two dense families → §1.1; thermal laws → §15.1. The planar seed is imported separately in §15.3, with its supplier's status.

Downstream use: recognition, 4 clauses: arbitrary tariff and rules → Part I §2.1 and §3.1 here; finite nonempty s → §3.1; crude bound → §3.2; exact split rate and padded Fold width → §§3.2–3.3.

Filed text: 16 sections compared; departures: none identified in the mathematical statements reviewed. The filed §3 and §6 citations to the planned second part are retained as locally owned statements with an explanation, as already recorded by the design; the five filed additions remain explicit. This is not a claim that the unavailable second part has been checked.

### Beyond the filed text

The design adds the compactness bounds of §1.4, dimension-by-dimension and planar consequences in §15.2(c) and §15.3, general-site formulations, explicit supplier routes and numerical Checks. R01 concerns an added Check, not a filed statement. R02 concerns the plan's transcription of a Check. The repaired tilt argument adds preservation of the slope premise and its sharp Euclidean negative control; it leaves the filed group-theoretic statement unchanged.

Source independence: 19 passages compared across OAI26lib and OAI26RHE (14 sampled source comparisons and five further passages: §1.1 coefficient fields, §1.3 thermal clauses, §4.1 height, §11.2 climate and the tilt route), plus the §2.1 pull-back comparison with its supplier. No copied prose identified. OAI26lib has 32 of 35 Locators paragraphs, counted afresh; ACT occurs in 5, OAI26RHE in 3 and FritzVS2 in 1, with overlaps. OAI26lib is a module collection, not a chaptered monograph. Its opened imports and modules support the flat → square device → height → anchor and extraction → climate → parity → thermal dependencies; the design interleaves those constructions rather than reproducing a contiguous module order. The earlier round's broader arrangement comparison remains incremental evidence.

Research link: OpenAI (2026), OAI26lib Exact/Exists and Parity/Correction, carries the flat-to-anchor and anchor-to-thermal constructions. OAI26RHE Theorem 3.27 states the related Euclidean product formula; this connection rests on the opened declarations and manuscript statement.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: the openai/math development carries anchors, candidates and thermal families. The decision covers its unrefereed status and research-fit questions. The subject is arithmetic tensor geometry, convexity and probability; pinned measure, inner-product-space and product-formula APIs provide lower layers.

## Not verifiable

- Elaboration: not available (this lane does not elaborate; no Suggested.lean is under review). No Lean command, binder probe or one-tactic probe was run.
- OAI26lib was consulted as text, not built against its own toolchain or the project's pins. Source statements and selected proof steps were read; the complete transitive proofs of the Coffer, Cube and extraction developments were not independently verified. Their T2 statuses should not be read as a new formal certification by this review.
- The generic-site extension of §3.2 has a written route; the opened source's Rules carrier is a normed additive group. No formal generic-site implementation was available to test.
- A complete new audit of every untouched pin declaration and every open revision's full diff was not performed. The explicit current resolutions and opened declarations above are the fresh evidence; the previous round supplies the remaining incremental evidence. Neither a passing gate nor the absence of a search hit establishes exhaustive ownership.
- Automatic checks set aside as false positives: none. Planned supplier sections are distinguished from existing main sections rather than reported as already supplied.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "d3dd8311b19c1b95f01670e1e02c7d60d79df9df", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartIII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
