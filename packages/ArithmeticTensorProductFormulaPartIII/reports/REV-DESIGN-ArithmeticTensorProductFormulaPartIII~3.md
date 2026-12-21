<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41682#issuecomment-7924567938 -->
Review (codex) of b0b73bc

Verdict: needs_changes

**Source independence:** 15 sampled comparisons and five further comparisons (coefficient fields, Crude, surplus tests, the conversion route and the scalar manuscript comparison) against OAI26lib, ACT and OAI26RHE showed no copied prose. OAI26lib occurs in 32 of 35 Locators paragraphs, the largest share. Its module imports, rather than a book contents page, exhibit flat → anchor and extraction → climate → parity → thermal dependencies; no contiguous chapter arrangement was identified. A complete new arrangement audit of all source modules was not performed.

**Research link:** OpenAI (2026), OAI26lib Exact/Convert, Cloud/System and HeckeWeil/T/Prices, connects dual-test tensor geometry to stationary arithmetic price laws. OAI26RHE Theorem 3.27 states the related Euclidean product formula. This connection rests on the opened declarations and manuscript statement.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: openai/math carries the tensor prices, anchors and thermal families. The decision covers their unrefereed status and research fit. The subject is arithmetic tensor geometry, convexity and probability; the opened source declarations connect it to number-field places and compact-space measure theory.

1. **F01** (P2) Omitting the homogeneity assumption does not imply that the resulting price is non-exact.

   The last Check of §7.1 tells an implementer that the construction fails exactness whenever homogeneity is not assumed. In `packages/ArithmeticTensorProductFormulaPartIII/design/README.md`, line 512, it says that without homogeneity the route produces a translation-invariant cold price “which is not exact”. Take E = {0}, K = ℚ and the zero dual-test price p. Its wire pseudometric is the distance, both identically zero. The resulting H is 0 on nonzero tensors and −∞ at zero; translation fixes it and every positive dilation fixes the placement, giving H(r_*T) = 0 = r·H(T) for T ≠ 0, and −∞ = r·(−∞) at zero. Thus H is exact under the definition in `packages/ArithmeticTensorProductFormula/design/README.md`, §2.3, lines 267–270. Indeed, the preceding Check at line 511 already identifies this exact price.

   Keep the Check, replacing its final assertion by “without assuming homogeneity, this route establishes a translation-invariant cold price; it does not establish exactness.” The heading can say “The conversion to a cold price does not require homogeneity.” This is also the distinction in OAI26lib, HeckeWeil/T/Exact/Convert.lean: `price` at lines 143–158 takes the wire-distance hypothesis, whereas `exactPrice` at lines 180–190 additionally takes homogeneity. The repaired wording allows the point example to remain exact and makes no unsupported assertion that a nonhomogeneous flat exists. This is an added Check, not a change to the filed theorem.

**Summary.** Both numerical findings from the previous round are repaired in the README and plan. One further P2 finding concerns the assertion that removing a homogeneity assumption produces a non-exact price; the point-space example refutes it. There are no small corrections or format notes. The dependency and section checks pass; the limits of this review are recorded below.

## Previous findings

| previous finding | repaired passage | result |
|---|---|---|
| F01, flag-off value | README §1.4, line 146: “Over ℚ with the 2-adic absolute value and λ = 1, T = (3, 4) has value ln max(1, 1/4) = 0”; the same test is in plan.json. | Repaired. The added (3, 1/4) example has norm 4 and price ln 4. |
| F02, zero matrix in norm-one Check | plan.json, line 114: “for a nonzero local matrix A”; README §1.2 likewise says “A nonzero local matrix A”. | Repaired. A = 0 is excluded from the norm-one claim; the cost bound still covers it. |

The repaired patterns were checked in §§1.2, 1.4, 3.2–3.3 and 14.1 and in the plan's corresponding tests. The tag eraser uses an upper bound, and the spectator comparison in §14.1 retains the empty-spectator exception. Neither previous finding was marked not actionable.

## Verified sound

The design has 16 layers and 35 numbered sections. This is a design review; no Suggested.lean is supplied. The headline statements are recognition (§3.2), dominated homomorphism extraction (§8.1), thermal families from a rational flat (§15.1), and AP/BAP including their planar consequence (§§15.2–15.3). The monoid headline uses native carriers and should be stated at the package stage. The tensor headlines need the actual layout and price carriers. No substitute Lean encoding, sorried data, imports or one-tactic padding was evaluated in this design lane.

The following are explicit computations, not proofs of the general theorems. Untouched computations from the previous round were used only where their values were recorded; the rows below were recomputed from the present definitions.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.2 spectator costs | A=[1], singleton / empty spectator, cold tariff | operator norms 1 / 0, each ≤1; cost bound 0 | repaired Check holds | none |
| plan 1.2 | A=[0], singleton spectator | norm 0, rather than 1; new hypothesis A≠0 fails | excluded correctly | none |
| 1.3 thermal scalar law | K=ℚ(i), x=1+i | weights 1,1; gains t ln√2 and −t ln√2; sum 0 | product equality | none |
| 1.4 repaired flag-off Check | ℚ, 2-adic, T=(3,4) / (3,1/4) | both bounds 0 / ln4≈1.386294 | correct | none |
| 1.4 negative controls | trivial value / usual value at (3,1/4) | 0 / ln3≈1.098612, neither ln4 | added example distinguishes tariffs | none |
| 1.4 flag-on Check | ℝ, (3,4), λ=1 | ln4≤ln5; soft_(1/2)(ln3,ln4)=ln5 | correct | none |
| 2.1 pull-back | distance 3, isometry / dilation by 2 | distance 3 / 6, compared with required 3 | isometry hypothesis matters | none |
| 3.1 shared-bit rate | one-site ℓ² price, t=1 | ln√2/ln2=1/2 | normalisation correct | none |
| 3.2 recognition | two scalar summands 1,1 at one real site | sum value ln2; soft_(1/2)(0,0)=ln√2; soft_1(0,0)=ln2 | Split width and Fold width differ as claimed | none |
| 3.3 cold rate | wire length 3, two labels | price 3ln2; rate 3 | correct | none |
| 4.1 height negative control | Q identically −∞, K=ℚ, s={∞,2}, a_v=−1 | error 0≤exp(−n), weighted rate −2<0 | excludes bottom function | none |
| 4.2 anchor subadditivity | binary wire, opposite unit displacements | H at sum 0; sum of H values 2ln2 | inequality holds | none |
| 5.1 square device obstruction | E={0} | every pair distance 0, required distance 1 | no outline, hence no Square | none |
| 5.2 span composition | nonzero x∈V, J=1, menu {(1,x)} | exact test has one vector, entropy log₂1=0≤εn | boundary instance fits | none |
| 5.3 height | one-site scalar T=1, δ>0 | a nonzero Z costs 0>−nδ; Z=0 has error 1, forcing a_v≥0 | nonnegative weighted sum | none |
| 6.1 CN | x=0,y=2,o=1,z=3 in ℝ,t=1/2 | 4 = (9+1)/2−4/4 = 4 | equality | none |
| 6.1 excluded metric | ℓ¹ square as in Check | left 4; right 1/2+1/2−1=0 | false outside class | none |
| 6.2 homogeneity | right triangle label, dilation 3 | (2+√2)/2≈1.707107; dilated 5.121320 | factor 3 | none |
| 6.3 positive dimension | E={0} | wire distance 0; outline would require 1 | excludes square-device conclusion | none |
| 7.1 conversion | wire length 3, q=2 | ln2·3log₂2=3ln2 | bit/nat conversion correct | none |
| 7.1 last Check | E={0},p=0, nonzero T | H(r_*T)=0=rH(T), and translation value 0 | price is exact | R01 |
| 7.2 rescaling | saving 1 bit | saving ln2≈0.693147 nats>0 | sign preserved | none |
| 8.1 extraction | p(g^n)=(2^n+1)/2, n=1,2 | p=1.5,2.5; q=2,4; limiting root 2 | correct | none |
| 8.1 boundaries | p≡0; trivial monoid p(1)=1 | first forces q(1)=0≠1; second q(1)=1, roots 1 | normalisation matters | none |
| 9.1 burst | U=(1),T=(1,1),t=1 | ln√2=0+(1/2)ln2 | equality | none |
| 9.2 rate bound | singleton infinite site | ρ=1/2=w+c=0+1/2 | equality | none |
| 10.1 scalar extraction | x=1,A=−1,B=2 | q=0<1; Z=0 costs −∞≤−n; error charge 0≤2n | conclusion holds | none |
| 11.1 stationary measure | singleton X, nonnegative constants | μ(X)=1; ∫c=c≥0 | valid | none |
| 11.1 empty space | X=∅,0∈S | no point where 0≥0; probability would require 0=1 | premise excludes it | none |
| 11.2 cloud surplus | scalar T=1 | each surplus n_v(0−0)=0, every partial sum 0 | valid | none |
| 11.3 climate sign | ℚ,T=2,t=1 | sum over {∞}:ln2; over {∞,2}:ln2−ln2=0 | enlargement decreases sum | none |
| 12.1 denominator clearing | ℚ,T=1/2 | gains −t ln2,+t ln2; total 0 | finite negative/positive terms cancel | none |
| 13.1 grid | n=0, nonempty I | origins 1, checks 0; probe=δ | valid | none |
| 13.1 board | |I|=1,n=1 | four grids, two boards with first bit 0; probe=(1,1) | valid | none |
| 13.2 parity inequality | same, infinite place | left (t/2)ln2; right t ln2−(t/2)ln2 | equality | none |
| 14.1 continuity | T=(3,4),T′=(3,0) | abs(5−3)=2≤4 | corrected Check holds | none |
| 15.1 density | ℚ(√2), completions vs ℂ-family | two real weights 1/2+1/2=1; closure in ℂ is ℝ | density distinction valid | none |
| 15.2 AP/BAP | ℚ(i),E=ℝ² | complex-place weight 2/2=1; dimension 2≥2 | hypotheses match | none |
| 15.3 plane | ℚ(√−3),dim E=2 | 1≤2≤2; complex-place weight 1 | imported planar instance fits | none |
| 16.2 units | scalar 2,λ=1 | 1 bit × ln2=ln2 nats | λ unchanged | none |
| proposed descent addition | ℚ→ℚ₃,T=(1,0),U=(3,1) | a=1/3 residual norm 3; b=0 residual norm 1≤3 | valid | none |
| proposed tilt addition | Euclidean norm,x₁=e₁,x₂=e₂ | f(u)=√2; sum g(x_i)=√2; f(u)−f(u−e₁)=√2−1<1/√2 | repaired sum argument, not termwise bound | none |

### Sampled source comparison

OAI26lib was read as text. Source locators below identify the source module and its numbered extraction lines; they do not claim a build of that development. Grid and Test were retrieved through the sources service from the authors' repository at the recorded commit; the existing manifest entry was preserved.

| sampled target | source opened and comparison |
|---|---|
| 1.2 | OAI26lib HeckeWeil/T/Defs.lean, Cost 169–173 and Compatible 201–211: arbitrary finite spectator, continuity, upper bound and inherited cost agree. |
| 1.3 | Same module, Thermal 214–230, ArithmeticPrices 249–253, BigArithmeticPrices 275–279: regular probabilities, support, stationarity, integrability, unconditional sum, quantifier order and dimension restrictions agree. |
| 2.1 | OAI26lib HeckeWeil/Flats/Spec.lean 15–16 and HeckeWeil/T/Prices.lean 54–60; PlanarPricesInPositiveCharacteristic §1.2, API, supplies the actual pull-back. Its wire distance becomes d_p(f(a),f(b)), so the isometry hypothesis gives the claimed flat. |
| 3.1 | OAI26lib Core/Book.lean 25–59, Core/Fold.lean 26–43, Core/Shared.lean 32–37. Crude's empty-family case in the source is automatic at bottom; the design's nonempty convention agrees for books obeying the rules. |
| 4.2 | OAI26lib Exact/Anchor.lean 28–39: placement subadditivity and integral nonzero input, finite s containing infinity, δ>0 and infinitely many powers match after positive rate rescaling. |
| 5.1 | OAI26lib Cube/Spec.lean 25–35, 48–74 and ArithmeticTensorPricesPartII §9.0, Square devices: the unit pair is existential, and Square requires an outline for every test. Thus the zero-space non-example is justified, not a vacuous universal statement. |
| 6.1 | OAI26lib Transcendence/Tensor/WireGeometry/Comparison.lean, Family.cat 301–304, has precisely the displayed CN inequality with t∈[0,1] and Between. Full reconstruction of the Family assumptions through the supplier was not completed in this round. |
| 7.1 | OAI26lib Exact/Convert.lean, price 143–158, subadd 161–178, exactPrice 180–204: source differentiates conversion without homogeneity from subadditivity and exactness with it. R01 concerns the added Check. |
| 8.1 | OAI26lib ExtendedRiemannHypothesis/Price/Envelope/Extract.lean, extract 65–68 and Transcendence/Schanuel/ThermalPrice/Eigenvector.lean, find 215–217: nonnegativity, p(1)=1, orbit bounds and the eventual strict inequality are present. |
| 11.2 | OAI26lib Cloud/Feasible.lean, surplus 73–74; Cloud/System.lean, tested 57–60, gain 148–149, Climate 163–171. Weighted surplus and unweighted gain are distinguished correctly. |
| 11.3 | OAI26lib Cloud/Feasible.lean 76–88 and Cloud/System.lean exists_climate 173–183: the anchor and density at infinite places are explicit. The finite-sum integration agrees. |
| 13.1 | OAI26lib Parity/Grid.lean 23–56 and Parity/Test.lean 25–68: Fin n checks, Fin(n+1) origins, touch, board, raw layout and restricted sync agree. Test 70–77 proves the probe nonzero and integral. |
| 15.2 | OAI26lib HeckeWeil/T/Prices.lean 31–49 and 51–72: the global Flats.API is in scope, and total complexity is used for the two coefficient families' density. The design keeps flats as explicit inputs. |
| 15.3 | ACT Theorem A.1, printed p.6, lines 283–307, supplies the manuscript comparison, not the formal planar flat. The latter is ArithmeticTensorPricesPartII §8.4(d), and the design explicitly retains its status. |
| 16.2 | OAI26RHE Definition 3.25, printed p.124, lines 6303–6327; Theorem 3.27, printed p.125, lines 6342–6364. Binary units, integral inputs, primewise laws, local-degree probabilities and joint convexity match. No simultaneous ℚ̄-valued construction is claimed for §15.1. |

### Suppliers and ownership

The two repairs change Checks only, not prerequisite clauses. Their cross-roadmap references and the citations directly involved in R01 were resolved as follows.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| repaired 1.2 | ArithmeticTensorProductFormula §2.1 | yes, board design | yes | cold tariff, max norm and empty-domain operator norm |
| repaired 1.2 | ArithmeticTensorProductFormula §2.2 | yes, board design | yes | local scalar tensor products include zero |
| repaired 1.2 | ArithmeticTensorProductFormula §2.3 | yes, board design | yes | local operator bound |
| repaired 1.4 | ArithmeticTensorProductFormula §2.1 | yes, board design | yes | flag off requires nonarchimedean value |
| repaired 1.4 | ArithmeticTensorProductFormula §2.3 | yes, board design | yes | entry-size price |
| 7.1 | ArithmeticTensorProductFormula §2.3 | yes, board design | yes | exactness means homogeneity and translation invariance |
| 7.1 | ArithmeticTensorPrices §9.2 | yes, main | yes | moving-leg bound, clause (c), line 637 |
| 7.1 | ArithmeticTensorPricesPartII §1.2 | yes | yes | local-price translation invariance, clause (a) |
| 7.1 | PlanarPricesInPositiveCharacteristic §1.4 | yes, open head | yes | local price from dual-test price |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.1 | yes, open head | yes | joint convexity |
| 7.1 | PlanarPricesInPositiveCharacteristic §5.2 | yes, open head | yes | shared-bit value on convex subsets of an inner product space |
| 5.1 | ArithmeticTensorPricesPartII §9.0 | yes | yes | complete square-device definitions |
| 6.2 | PlanarPricesInPositiveCharacteristic §5.3 | yes, open head | yes | compactness, minimality, homogeneity |
| 11.1 | ClassicalErgodicTheory §0.6 | yes, main | yes | Radon representation and compactness, lines 353–363; feasibility applied to zero gives nonemptiness |
| 11.1 | AmenableGroups §9.2 | yes, main | yes | common fixed point for commuting continuous affine maps, lines 1293–1302 |
| tilt addition | ConvexAnalysisAndDuality §3.1 | yes, main | comparison only | directional derivatives, lines 414–427; the group proof is separately written |

The proposed height, descent and tilt additions are written in the supplier-contract section; they are not represented here as existing sections on main. The descent and tilt routes were checked against their explicit examples above. The height addition agrees with ArithmeticTensorPrices §11.1, lines 739–744: adding the infinite places contributes arch(T), while taking only infinity at negative rates contradicts the inequality.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and ArithmeticTensorPrices; dual-test carriers, spans, wire laws and planar devices belong to ArithmeticTensorPricesPartII §§6.1–6.2, 8.4, 9.0; pull-backs, joint convexity, shared-bit values and minimal homogeneity belong to PlanarPricesInPositiveCharacteristic §§1.2, 5.1–5.3; flexible prices and the older height predicates belong to ArithmeticTensorPrices §§8.3, 11.1. The present design owns the arbitrary-dimensional anchor and thermal-family constructions. The roadmap-service object search for dominated homomorphisms, composition of asymptotic spans and invariant probability by separation returned no matches on main or open heads; this does not prove absence under other vocabulary.

At the pins, the opened measure declarations are Mathlib `MeasureTheory.Measure.support_mem_ae_of_regular`, `Mathlib/MeasureTheory/Measure/Support.lean:177`, and `MeasureTheory.Measure.InnerRegularCompactLTTop.map_of_continuous`, `Mathlib/MeasureTheory/Measure/Regular.lean:994`. The latter explicitly requires Borel spaces and continuity, supplied by the compact price-space construction. `stdOrthonormalBasis` is at `Mathlib/Analysis/InnerProductSpace/PiL2.lean:1060`. These checks do not amount to opening every library name in the design.

Dependency output:

```text
candidate: ArithmeticTensorProductFormulaPartIII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 68 roadmaps, 250 edges, 0 problem(s)
```

Section output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Downstream use: thermal families from a rational flat, 5 clauses: rational flat → §2.1; number field and positive dimension → §7.2; H chosen before k,t → §15.1; dense coefficient family and positive temperature → §§1.1,14.1; probability, regularity, compatibility, stationarity, integrability and summability → §§1.3,12.1,14.1.

Downstream use: AP/BAP, 4 clauses: required dimensions → §15.2; transfer to E → §2.1; total complexity and dense families → §1.1; thermal laws → §15.1. The planar seed is separately imported with its status in §15.3.

Downstream use: recognition, 4 clauses: tariff and rules → ArithmeticTensorProductFormula §2.1 and §3.1 here; finite nonempty support → §3.1; crude bound → §3.2; exact split rate and padded Fold width → §§3.2–3.3.

Filed text: 16 sections compared; departures: none identified. Sections 1–16 of board issue 40701 correspond to Layers 1–16, with subdivisions and added targets; the statements, positive-dimension restrictions, conditional flat hypotheses, T1/T2 distinctions and manuscript-only statuses remain. The locally owned CN and nonarchimedean recognition clauses follow the ownership decisions in the review brief, rather than introducing a supplier dependency on the planned second part. R01 concerns a Check absent from the filed text.

### Beyond the filed text

The design adds compactness bounds, dimension-by-dimension and planar consequences, explicit general-site formulations, numerical Checks and expanded supplier routes. The two latest repairs add a nonzero-matrix qualification and a nonzero 2-adic value to existing Checks. They leave the filed statements unchanged.

Source independence: 15 sampled comparisons and five further comparisons (coefficient fields, Crude, surplus tests, the conversion route and the scalar manuscript comparison) against OAI26lib, ACT and OAI26RHE showed no copied prose. OAI26lib occurs in 32 of 35 Locators paragraphs, the largest share. Its module imports, rather than a book contents page, exhibit flat → anchor and extraction → climate → parity → thermal dependencies; no contiguous chapter arrangement was identified. A complete new arrangement audit of all source modules was not performed.

Research link: OpenAI (2026), OAI26lib Exact/Convert, Cloud/System and HeckeWeil/T/Prices, connects dual-test tensor geometry to stationary arithmetic price laws. OAI26RHE Theorem 3.27 states the related Euclidean product formula. This connection rests on the opened declarations and manuscript statement.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”: openai/math carries the tensor prices, anchors and thermal families. The decision covers their unrefereed status and research fit. The subject is arithmetic tensor geometry, convexity and probability; the opened source declarations connect it to number-field places and compact-space measure theory.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). No Suggested.lean was reviewed, and no Lean build, binder probe or one-tactic probe was run.
- The complete requested audit was not finished: not every untouched library declaration or cross-roadmap citation was reopened, and not every unsampled T2 proof step was independently reconstructed. The evidence above records actual checks; the passing gates are not a substitute for the missing audit.
- For §6.1 the source conclusion was read, but all four Family assumptions were not traced through the supplier. No required change is inferred from that incomplete verification.
- The source development was consulted as text, not built. The deeper Coffer, Cube and extraction proof bodies retain their stated T2 status; this report supplies no new formal certification of them.
- FritzVS2 is a comparison-only citation. Its locator was not freshly certified in this round; no finding is based on it.
- No missing source request remains: the temporary failure to classify the authors' raw repository URL was resolved by fetching the same URL with the permitted author-page classification.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b0b73bc4c23930001b37efd94ba474ae7b08428b", "job": "REV-DESIGN-ArithmeticTensorProductFormulaPartIII~3", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
