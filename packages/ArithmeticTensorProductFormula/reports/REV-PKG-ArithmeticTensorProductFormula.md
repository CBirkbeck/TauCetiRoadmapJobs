<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41351#issuecomment-7913736039 -->
Review (codex) of 63b1ab4

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The subject is mathematics, and decision 1 covers the OpenAI tensor development, its unrefereed publication and research fit. However, the located formal sources state invariant averaging on Site and uniqueness against B₀ on Site; §§9.2 and 11.5 make arbitrary finite-dimensional invariant measures and all separable Hilbert spaces separate headlines. No refereed source for those generalities is cited or was located in the supplied sources. The native Gaussian and measure interfaces provide a close library connection.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 21 passages compared with 2 source works; no copied expressive passage found. Largest share OAI26lib, 48 of 66 positive source-by-section locator occurrences (49 target sections; §4.6 explicitly says the library has no counterpart). Library module organization and OAI26RHE contents compared: the dependency-forced order and added general clauses give an independent arrangement.

**Research link:** OpenAI (2026), OAI26RHE §§3.10–3.11 and its later separating-test discussion, uses scored tensor volumes and Gaussian two-wire estimates in its arithmetic-lattice program. The formal source carries the corresponding Bose, mask and wire interfaces. The package connects these to pinned Gaussian probability, intrinsic-volume carriers and characteristic-function uniqueness.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The shift and product comparison rules omit the original comparison.

   The fourth and fifth bullets of §6.2(1), packages/ArithmeticTensorProductFormula/README.md lines 854–855, assert comparisons without assuming g ← h (c). These cannot be unconditional compatibility laws. Take the cold tariff over ℚ, r = 1, two rows, s₀ = ∅, g = wire_a for a ≠ 0, and h = wire_0. The support of g is {a}, which is not contained in {0}; thus g ← h (0) is false by the confinement condition of §6.1, independently of whether a price exists. Setting both shifts and c to zero contradicts the shift bullet. For the product bullet take g′ = h′ = a one-row wire at 0 and d = 0. Its premise holds by reflexivity, whereas g ⊗ g′ still has support {a} and cannot satisfy the asserted comparison.

   OAI26lib HeckeWeil/T/GetsAPI.lean, shift and prod, extraction lines 40–48, explicitly takes the premise p : Gets C r s c g h in both declarations; prod also takes the second comparison. Add “if g ← h (c)” to the shift bullet and “if g ← h (c) and g′ ← h′ (d)” to the product bullet. The counterexample is then excluded at the missing premise. The same abbreviated omission occurs in the filed text §6(1), board issue 40657: record this mathematical correction rather than preserving the omission.

2. **F02** (P2) The archimedean dictionary is statable at the pins and is missing from the acceptance test.

   The explanation in the module docstring, packages/ArithmeticTensorProductFormula/Suggested.lean lines 51–56, and README line 1860 leaves the headline §2.5(e) untested on the ground that grouping legs is unavailable. Grouping requires only a short definition on the existing coordinate-tensor carrier, not construction of a missing mathematical object. TauCeti/LinearAlgebra/CoordTensor/Basic.lean line 99 supplies its format and coefficient fields; Mathlib/Algebra/BigOperators/Fin.lean line 619 supplies the product-index equivalence named by the supplier. Arbitrary finite products can also be numbered directly.

   This definition elaborated at the pins, including empty fibres and zero-dimensional legs:

   ~~~lean
   noncomputable def group {K I J : Type} [Fintype I] [Fintype J]
       (σ : I → J) (T : TauCeti.CoordTensor K I) :
       TauCeti.CoordTensor K J := by
     classical
     exact {
       dim := fun j => Fintype.card (∀ i : {i // σ i = j}, Fin (T.dim i))
       coeff := fun x => T.coeff fun i =>
         (Fintype.equivFin (∀ k : {k // σ k = σ i}, Fin (T.dim k))).symm
           (x (σ i)) ⟨i, rfl⟩ }
   ~~~

   I also elaborated the full three-clause dictionary—forward passage to bits, existence of a layout-price extension, and uniqueness on finite layouts—with a concrete predicate expressing the six archimedean laws and padding invariance. Its moving-leg clause groups a tensor on Option S along the maps sending none to a or b and fixing S. The only extra warning was the admitted dictionary theorem. Fibres of dimensions 2 and 3 give dimension 6, an empty fibre gives 1, and a fibre containing a zero-dimensional leg gives 0, precisely as SpectralPointsOfPlacedTensors §1.1 specifies. Keep a simple grouping definition and a concrete archimedean local-price predicate, state §2.5(e), and remove its “not statable” explanation. No supplier theorem or API catalogue needs to be reproduced.

3. **F03** (P2) The general additions assigned to existing suppliers are instead claimed as this roadmap's property.

   The ownership paragraph in packages/ArithmeticTensorProductFormula/README.md lines 1827–1835 makes four general constructions local targets even though their sections identify the earlier roadmaps in which they belong: archimedean local prices (§2.5, line 362), the large-width and countable soft maxima (§7.4, line 1034), invariant-measure integration (§9.2, line 1199), and hinge determination (§11.5, line 1579). These are not consumer-specific formulations: the first does not mention a tariff in its definition, the next concerns arbitrary finite probability vectors and countable real families, and the last two concern arbitrary invariant measures and separable Hilbert spaces. Keeping them here reverses the intended ownership of reusable prerequisites. The filed text §2, §7 and §9, board issue 40657, explicitly requests the first three as additions to ArithmeticTensorPrices and MeanWidthAndCauchyFormulas.

   I opened the active main roadmaps. ArithmeticTensorPrices §8.1 and §8.4, TauCetiRoadmap/ArithmeticTensorPrices/README.md lines 525 and 577, do not contain these extensions; Layer 8 ends at §8.5, line 596. MeanWidthAndCauchyFormulas §3.1, its README line 233, gives spherical mean width, and Layer 3 ends at §3.3, line 294. InfinitelyDivisibleLawsAndTriangularArrays §3.2, its README line 313, gives the Lévy representation, and Layer 3 ends at §3.7, line 411. None is a completed-roadmap folder or merely an open new roadmap.

   Supply these as additions at the ends of those layers and cite them from the present sections: ArithmeticTensorPrices §§8.6–8.7, MeanWidthAndCauchyFormulas §3.4, and InfinitelyDivisibleLawsAndTriangularArrays §3.8 are free at the inspected main head. Preserve this roadmap's section identifiers and its readable specializations. The Gaussian clause §1.2 is different: its supplier SpectralPointsOfPlacedTensors is still an open new roadmap, so retaining that clause here is permitted. Empty additions.json and the absence of a literal gap token do not settle this ownership issue.

4. **F04** (P2) The filed bounds with constant 10 have been replaced by the stronger bounds with constant 4.

   A reader following the filed targets loses their original statements. Filed text §1(b), board issue 40657, asks for w(S) ≤ 10R and w(S ∪ {y}) ≤ ‖y‖ + 10R. In packages/ArithmeticTensorProductFormula/README.md line 166 the targets instead use 4. Line 175 only reports what the source states; it does not retain those two filed formulas as targets following from the improvement. OAI26lib HeckeWeil/T/WidthAPI.lean, width_ball and width_insert_ball, extraction lines 62–66, confirms the filed constants.

   The improvement itself is correct: √(2π) E‖G₃‖ = 4, so for R ≥ 0 the new bounds imply the filed ones. Retain the two constant-10 bounds explicitly as consequences, beside the additional sharper bounds, without changing either proof or the later constants. At R = 1 the estimates are respectively w(S) ≤ 4 ≤ 10 and w(S ∪ {y}) ≤ ‖y‖ + 4 ≤ ‖y‖ + 10.

5. **F05** (P2) The filed Radon-transform citation has disappeared.

   The filed text §9 and its source list, board issue 40657, cite RadonTransform §6.1 for the slice calculation. Packages/ArithmeticTensorProductFormula/README.md §9.4, lines 1261–1268, replaces that reference with Mathlib's radial-integration lemma and does not record the filed citation. This is a fidelity departure even though the direct computation is correct.

   The cited result exists: RadonTransform pull request 6098, TauCetiRoadmap/RadonTransform/README.md §6.1, line 499, states the radial hyperplane integral. In dimension 3 it is exactly 2π times the integral of r f₀(r) from |a| to infinity. Thus it specializes to the slice computation here; at the zero-frequency density and height 2 both calculations give 1/4. Restore the filed reference as a comparison/provenance citation and explain that §9.4 proves the needed specialization directly from Mathlib. Keep it outside Needs, since this open roadmap is not an allowed supplier in the supplied order. Record that distinction in the filed-text account rather than silently dropping the citation.

**Summary.** Possibly out of scope: two generalized analytic headlines go beyond the formal statements located in the approved OpenAI development. The package needs five corrections that block acceptance: missing comparison premises, an omitted statable headline, misplaced supplier additions, and two departures from the filed specification. The existing Lean file elaborates successfully; the report also records one small correction and no format notes.

## C01 — The dimension-one calibration has the right value but the wrong factors.

In the constant Check of §1.2, packages/ArithmeticTensorProductFormula/README.md line 128, the first substitution into d κ_d / κ_(d−1) is written 2·2/2. For dimension 1 the factors are 1·2/1, since κ₀ = 1. Both expressions equal 2, so no theorem or numerical value changes; replace just those factors.

## Verified sound

I read the five package inputs, all 49 numbered sections in 13 layers, all nine admitted theorem statements, and the 13 numbered sections of the filed text. No second copy of this roadmap on main was found. There are no supplier-addition files, sorry-valued definitions, set_option commands, computational algorithms, or prime exclusions in the package. The core = true classification agrees with its number-theoretic and analytic subject. The author files and existing source entries were preserved.

Earlier design repairs were also consulted to avoid undoing their mathematical corrections. The current text retains conditional gluing when X is empty; nonempty countable families in §7.4; positive J in the concatenation-fee rule; positive-radius monotonicity in §9.3; bounded spectrum test functions at zero frequency; the strict top-intercept condition in the one-row formula; and a > 0 in the uncapped partition formula. These conditions agree with the source declarations inspected here.

**Elaboration and acceptance statements.** Running lake env lean on the unchanged Suggested.lean from the content checkout finished successfully with exactly nine warnings, all for sorry. A separate copy with #check @ applied to all 56 declarations also elaborated. The two apparent binder losses, coordData and hubData, are harmless: their definitions only construct equivalence relations and use neither a coefficient field nor a field instance. The theorem signatures retain the finite-dimensional, Borel, completeness, second-countability, s-finiteness, nonempty-row, nonarchimedean, and positivity assumptions they need.

All 56 declaration names occur in the README. The reported unresolved Tariff.vecNorm is present at Suggested.lean line 145. The imports resolve at the pins and contain no other roadmap's module. Each of the nine sorry proofs was replaced on a copy by a one-tactic attempt using rfl, infer_instance, or simp; all nine attempts failed to close their goals. I found no one-library-lemma match on opening the relevant pinned carriers and comparison declarations. No padding deletion is requested.

The headline inventory is:

| README headline | Acceptance statement | Outcome |
|---|---|---|
| §1.2 Gaussian formula | firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup' | stated; finite-dimensional containing subspace and Borel measure retained |
| §1.2 far-point limit | tendsto_firstIntrinsicVolume_insert_smul_sub | stated; nonempty S, unit e and orthogonality retained |
| §2.4 nonarchimedean dictionary | isPrice_iff_isLocalPrice | all three dictionary clauses stated; field, scale and absolute value retained |
| §2.5 archimedean dictionary | named as unavailable in module docstring | R02: native carrier and full signature probe elaborate |
| §9.2 invariant-measure integration | integral_eq_integral_norm_mul_integral_uniformSphereMeasure | stated; norm integrability and sphere bound retained |
| §9.5(f) Bose hinges | integral_hinge_boseMeasure | stated; a > 0 or capped q ≥ 1 and a ≥ 0 retained |
| §9.5(h) homogeneous integrals | integral_boseMeasure_of_homogeneous | stated; q ≥ 1, Borel measurability and sphere bound retained |
| §11.5 hinge determination | measure_eq_of_integral_hinge_eq | stated on complete second-countable real inner product spaces with the two measure hypotheses |
| §12.1 density bound | boseDensity_bound | stated; d ≥ 1, p₁ ≥ 0 and the stated constant retained |
| §13.1 two-wire estimate | exists_abs_volumePerRow_switch_sub_le | stated; universal C precedes every row, field, tariff, price and geometric parameter |

**Computed adversarial checks.** Finite calculations below are exact unless decimals are displayed. Numerical integrations are independent Simpson checks of the displayed one-dimensional densities, not substitutes for proofs. “Pass” refers to the tested instance and stated hypotheses.

| statement | instances tried | computed values on the two sides | result | change |
|---|---|---|---|---|
| §§1.1–1.3 Gaussian normalization | segment {0,2} on ℝ; 3–4–5 triangle; singleton and zero space | √(2π)·2 E[G⁺] = 2 = length; half perimeter = 6; singleton/zero-space values 0 = 0 | pass | C01 fixes factor labels only |
| §1.2 far-point limit | base segment of length 1; J = 100 | (1+100+√10001)/2 − 100 = 0.5024999375; limiting W(S)/2 = 0.5 | pass | none |
| §1.4 radius bounds | R = 1; R = 0, S = {0} | √(2π)·2√(2/π) = 4 ≤ 10; at R = 0, 0 ≤ 0 | both constants valid | R04 preserves the filed targets |
| §§2.1, 2.5 archimedean norm | T = (3,4), λ = 1; two disjoint coordinate blocks | (1/2)ln(9+16) = ln5 = 1.609437912; correction 0 would give ln4 = 1.386294361 | pass; wrong correction excluded | R02 concerns statement coverage |
| §2.2 layouts/grouping | three points 00,01,10; product {0,1}²; empty index set; fibres of sizes 2,3 | first gluing misses 11; product realizes 4/4 tuples; conditional empty gluing true; grouped size 6, empty fibre 1, zero factor 0 | pass | grouping obstruction removed by R02 |
| §2.4 dictionary | 3-adic A = 3 diag(1,3), λ = 1; real covector (1,1) | op norm = max entries = 1/3; charge = −ln3 = −1.098612289, divided by ln2 = log₂(1/3); real max-norm op norm = 2 > 1 | normalization and nonarchimedean restriction pass | none |
| §3.2 boxes/scores | view on 00,01,10; additive and multiplicative scores on {0,1}² | closure of {00,01} is itself; closure of {01,10} adds 00; mixed difference of x₁+x₂ is 0, of x₁x₂ is 1 | pass | none |
| §3.2 expansion | nonseparating two-element view with coefficients 1,−1; separating view | merged coefficient 1−1 = 0; separated coefficients remain 1,−1 | pass; separation is essential to nonzero criterion | none |
| §3.3 scored price/norm/toll | cold entry price, s = (0,3), T = (1,1) or (1,0); scalar map 3 at 3-adic tariff | price = charged scored norm = 3 or 0; toll = −ln3 at zero scores; zero tensor price −∞ and real value 0 | pass | none |
| §4.1 atom and entry bounds | one site, scores (0,3), coefficients (1,1); all zero | atom value = 3 = charged scored max; zero value −∞ on both sides | pass | none |
| §4.2 faces, cuts, products, scalars, shifts | cold entry price; face keeps first of scores (0,3); tensor with scores (0,2); shift 4 | face value 0 ≤ 3; second-coordinate cut 3 ≤ 3; product 5 = 3+2; shift 7 = 3+4; nonzero cold scalar adds 0 | pass | none |
| §4.3 sums/copies | cold cut-rank price W = 1, two copies at scores (0,1); cancellation | copies value ln(1+e) = 1.313261688; unscored direct sum ln2 = 0.693147181; T+(−T) has price −∞ ≤ soft of two finite prices | pass | none |
| §4.4 relocation, convexity, translation | zero-width entry price; two scores (2,0),(0,2), equal weights; identity and coincident placements | relocation/translation price 3 = 3, cost 0; midpoint price 1 ≤ (2+2)/2 = 2 | pass; source Euclidean proof uses pair distances as stated | none |
| §§4.5–4.6 matrix toll and limit | 3-adic diagonal above; two-copy cut price, n = 1,2,3,10,1000 | scalar toll −1.098612289; a_n/n = 1,1,1.032870763,1.180666249,1.309701715, all below ln(1+e) = 1.313261688; a₃ = 3.098612289 ≥ 3 | pass | none |
| §§5.1–5.2 generators/tags | two one-row identity wires at 0, tagged sum and concatenation | direct sum matrix I₂ has rank 2; concatenation (1,1) has rank 1; both tag sets {0} | pass | none |
| §5.3 hub and volume | two-row wire, J = 100, r‖a‖ = 1; empty rows; archimedean λ = 1 | adjusted hub (√10001−100)ln2 = 0.003465649, limit 0; empty hub −∞ but volume 0; omitting c_C leaves (ln2)/2 = 0.346573590 | pass | none |
| §5.4 law | Dirac law at one price; constant functions 2 and 3 | averages 2,3 and 5, with 5 = 2+3; average volume of an identity wire 0 | pass | none |
| §6.2 shift/product | R = {1,2}, s₀ = ∅, g = wire_a with a ≠ 0; h = wire_0 | required inclusion {a} ⊆ {0} is false; claimed shifted comparison at a_shift=b_shift=c=0 is false; product with a one-row identity still has support {a} | fails without original comparison | R01 |
| §6.2 zero/single summand costs | zero coefficients; k = 1 or singleton I | zero test −∞ ≤ every test; u₀ ln1 = 2u₀ ln1 = 0 | pass within confinement | none |
| §§7.1–7.3 volume laws | zero/one row; diag(1,3) at 3-adic tariff; nonempty shifted full generator | empty total 0; one-row value equals its scored row; determinant increment ln(1/3) = −1.098612289; total shift on two rows = 2c | pass on stated full-generator instances | none |
| §7.4 large-width/countable soft maximum | q = (1/2,1/2), c = (0,2); c_i = −i | w = 100,1000 gives 1.004999917,1.000500000 → mean 1; countable value 0.458675145, first ten 0.458629744; empty family −∞ versus real log junk 0 | pass | ownership R03 |
| §7.5 tagged volume entropy | two equal one-row blocks, width W = 2, r = 1 | entropy ln2; per-row correction (W/2)ln2 = 0.693147181; total correction 2ln2 = 1.386294361 | pass | none |
| §§8.1–8.2 fees | cold wire at 0, J = 1, row scores 0; per-row q = (1/2,1/2) | fee ln2; adding row scores ln(1/2) makes fee ln(1)=0, matching weighted zero volumes; empty-row fee real value 0 | pass; positive J retained | none |
| §§9.1–9.3 Bose densities | r = 1, q = 0 or 1; origin junk value; q = 1 splitting | β(1) = 0.317083560; β₁(1)=0; β(0)=0, so decrease cannot include 0; B₁+F_(0,s)=0+F_(0,s) | pass with positive-radius restriction | none |
| §9.2 invariant integration | Gaussian in dimension 3 and f=x₁⁺; δ₁+δ₋₁ in dimension 1; noninvariant δ_e | 0.398942280 = 1.595769122/4; 1 = 2·(1/2); noninvariant case 1 ≠ 1/4 | pass; invariance necessary | ownership R03 |
| §9.4 lens/spectrum | zero frequency, height 2; q=0,s=1,height 1 | lens mass = spectrum mass = 1/4; other mass = 0.920673594; truncated second moment at M=100 is 4.298392362 and diverges, while constant test mass is 1 | pass; boundedness at s=0 necessary | R05 preserves provenance |
| §9.5 hinge | unit u, a=1, q=0 or 2; u=0 | projected-density integrals 0.458675145383 and 0.313261687518; ln Z values 0.458675145387 and 0.313261687518; u=0 gives 0=0 | pass | none |
| §9.5 homogeneous | q=2, f=norm or x₁²/norm | radial integral 2.772588722239 = 4ln2; second value 0.924196240747 = √(2π)·(2√(2/π)/3)ln2; q=1 gives 0=0 | pass beyond PL | none |
| §9.5 partition domains | q=0, a=±ln2 or 0; q=2,a=0 | at ln2 sum=2 and geometric expression=2; at −ln2 totalized tsum=0 but expression=−1; at 0 uncapped hinge diverges; capped Z₂(0)=2 | pass with stated hypotheses | none |
| §10.2 matching/routes | one word, K=ℚ, cold tariff, identity correspondence, score 0→0; unit scalar | relators agree; coefficient equation 1=1·1; score bound 0≤0+0; fee 0 | pass; removing coefficient compatibility would allow 1=0 | none |
| §§10.3–10.4 features/multiplexing | zero feature; cold GHZ with two words and width 1; scalar word 1 | zero sale −∞; GHZ price ln2, so exp(price)=2=1+1; scalar price 0 | pass with tag/support hypotheses | none |
| §11.1 profiles | identity K-linear context; pure scalar 1, shifted by 2 then 3 | profile evaluation 0, then 2, then 5; cash multiplication yields 2+3=5; pure zero evaluates −∞ | pass | none |
| §11.2 taps/masks/banks | main pair 0, branch x₁+1; y=3, d=(1,1); tap mask; empty bank | profile min(0,x₁+1); score −1, coefficient 2·3=6; normalizer ln Z₀(1)=0.458675145; tap normalizer 0; empty-bank product 1 | pass; coefficient becomes 0 in characteristics 2 and 3 | none |
| §11.3 muting/reads | zero signal; multiply a read by a=3 at 3-adic scale 1; a=0 | zero readable at all levels; shade(3)=ln3=1.098612289, so c≤ln3; for a=0 implication imposes no upper bound | pass; direction of valuation shift retained | none |
| §§11.4,11.6–11.7 roots/masks | coefficient of X² in 3+2X+X²; empty bank; strict versus equal top intercept | extracted value 1; empty-bank excess 0 and profile [0]; at equal intercept distinct slopes give a degree-one positive part near 0 and divergent uncapped integral | pass with strict intercept condition | none |
| §11.5 hinge uniqueness | μ=δ₂, x=1; compare δ₁; also add δ₀ | at a=1 hinges 1 versus 0; integrated tails 2 versus 1/2; δ₀ contributes 0 to every positive-threshold hinge | pass; no-mass-at-zero condition necessary | ownership R03 |
| §12.1 density bound | d=1,1000,10³⁰; p₁ and ‖p₂‖ each in {0,1,10} | origin errors 0.651011215,0.022863421,0.002445054; grid maximum 10.292761302 < 189666.054616249 | pass on 27 points; proof inequalities also checked | none |
| §13.1 two-wire estimate | one row and arbitrary s; or a=b=0 and any row count | both volume and Gaussian call = max(−s,0); error 0; at a=b=0 right side 0; integral defining ρ = π, yielding C≈2383470.95 | pass; quantifier order universal | none |

The width, fee, capped-kernel and switch checks were also compared with their appearances in the supplier/source interfaces. No convention change between bits and nats, Gaussian variance 1, Euclidean Site norm, max norm in the focused coordinates, or the branch score −s was found.

**Seeded source verification.** All fifteen requested locators were opened. No additional locator is expressly labelled unverified. “Read by statements only” and “not built” are limits on proof verification, not missing source texts. Paths in the following table are relative to OAI26lib's lean/OAI/NumberTheory; line numbers refer to the supplied extraction.

| sampled section | text actually read | result |
|---|---|---|
| 2.4 | HeckeWeil/T/Defs.lean, Tariff, IsLocal, Price, lines 33–127; T/Score/Joint.lean, abvOfUltra and toERH, lines 28–77; current ArithmeticTensorPrices §§8.3–8.5,9.2 | underlying nonarchimedean laws support the stated dictionary; numbering-independent layout extension is explained in the README |
| 3.2 | T/Generator.lean, Score and Box, lines 29–32,90–91; ExtendedRiemannHypothesis/Price/View/Expansion.lean, Space/layout/expand, lines 40–70 | finite expansion sums on fibres; separation and rectangular closure distinguished |
| 3.3 | T/Generator.lean, Fs/toll/vval/score, lines 65–100; T/Compare.lean, scoreReal, lines 148–150; OAI26RHE Definition 3.149, printed p.302 | manuscript's letter sectors are distinguished from all constant-score boxes |
| 4.2 | T/ScoreAPI.lean, score_face through score_compare, lines 72–110; OAI26RHE Lemma 3.150, pp.302–303 | separating views, actual scores and scalar charge agree |
| 4.3 | T/ScoreAPI.lean, score_direct/score_sum/score_copies, lines 111–134; OAI26RHE Lemma 3.150, pp.302–303 | nonempty supporting set and width+c_C retained; direct sum distinguished from ordinary sum |
| 4.4 | T/ScoreAPI.lean, score_move/convex/joint/transl, lines 135–163; T/Score/Joint.lean, lines 81–157 | Euclidean source uses pair distances; README supplies the real-normed-space extension through the two current supplier clauses |
| 5.3 | T/Generator.lean, Site/hub/cloud and hubPrice/vol/total, lines 105–111,216–226; OAI26RHE Definition 3.151, p.304 | subtraction (J+c_C)ln(card R), real-value convention, limUnder and empty rows agree |
| 6.2 | T/GetsAPI.lean, GetsRules/GetsAPI, lines 23–142; T/Compare.lean, Gets, lines 119–125 | R01; other tested clauses retain confinement, number-of-summands and nonempty-price conditions |
| 9.4 | Prism/Kernel.lean, lens/spectrum/scope, lines 31–41; Prism/KernelAPI.lean, lines 44–64 | scope alternatives and boundedness at s=0 agree; density equality is measure-theoretic, so its value at a single point is harmless |
| 9.5 | Prism/KernelAPI.lean, bose_hinge/partition_full/partition_zero/bose_hom, lines 57–67; Prism/Pupil/Spin.lean, lines 77–174 | hinge domain exact; the source homogeneous theorem is PL on Site, while the README explicitly proves its Borel homogeneous extension |
| 10.2 | Prism/FeatureAPI.lean, MatchFeatures and Routes, lines 24–48 | all-point data agreement, finite fibres, pushforward sum and score inequality retained |
| 11.1 | Prism/Bell.lean, Feature.onF/run/Bell/cash/via/through/send, lines 19–73; ordered-monoid construction, lines 170–195 | test profiles are the range of evaluation, not arbitrary functions; nonarchimedean and sale rules are in scope |
| 11.2 | Prism/Mask.lean, lines 17–144; OAI26RHE Definitions 3.55–3.56, p.177 | signs, multinomial, minimum profile and strict goodness agree with the library; manuscript's more general arrays are distinguished |
| 11.3 | Prism/Mask.lean, Mute/Read, lines 140–144; Prism/Sensor.lean, ValGE/Infers, lines 56,102–113; OAI26RHE Definitions 3.60–3.61, pp.181–182 | the least-relation rules and conditional valuation inequality agree |
| 11.5 | Prism/Root/Unique.lean, unique and weighted Fourier argument, lines 141–228; pinned Measure.ext_of_charFun | source proves the Site/B₀ instance; the README's general Hilbert-space argument uses finite cosine-weighted measures and a countable cover, with the necessary hypotheses |

The manuscript's printed page headers were read, rather than inferred from extraction page markers. The additional headline locators WidthAPI.width_ball/width_insert_ball, Wire/Radial.radial and Wire.vol_sub_call were opened, together with Wire/Conclusion.wireAPI. Proposition 3.154, printed p.305, is stronger and concerns the manuscript's differently tagged switch; the package does not claim that result as its own target.

**Pinned-library audit.** These are the declarations whose content supplies the substantive analytic and algebraic steps. Paths below are library-relative at the pins, not references to newer online versions.

| declaration opened | file and line | content checked |
|---|---|---|
| ProbabilityTheory.stdGaussian; stdGaussian_map | Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64,125 | finite-dimensional carrier; Borel hypotheses on the probability and image laws |
| ProbabilityTheory.gaussianReal | Mathlib/Probability/Distributions/Gaussian/Real.lean:222 | second parameter is variance; 0 1 is the required standard law |
| tendsto_integral_filter_of_dominated_convergence | Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:68 | integrable domination and almost-everywhere convergence |
| Isometry.affineIsometryOfStrictConvexSpace | Mathlib/Analysis/Convex/StrictConvexBetween.lean:143 | strict convexity of the codomain; surjectivity is not required |
| stdOrthonormalBasis | Mathlib/Analysis/InnerProductSpace/PiL2.lean:1060 | native orthonormal coordinates in finite dimension |
| Subadditive.tendsto_lim | Mathlib/Analysis/Subadditive.lean:158 | bounded-below normalized subadditive sequence |
| Matrix.diagonal_transvection_induction_of_det_ne_zero | Mathlib/LinearAlgebra/Matrix/Transvection.lean:732 | nonzero determinant, diagonal and transvection inputs |
| convexOn_exp; ConvexOn.map_sum_le | Mathlib/Analysis/Convex/SpecificFunctions/Basic.lean:62; Mathlib/Analysis/Convex/Jensen.lean:66 | nonnegative weights summing to one |
| Real.log_le_sub_one_of_pos; Real.abs_exp_sub_one_sub_id_le | Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309; Mathlib/Analysis/Complex/Exponential.lean:564 | positive logarithm argument; remainder bound for abs(x)≤1 |
| Real.add_one_le_exp; Real.pow_div_factorial_le_exp | Mathlib/Analysis/Complex/Exponential.lean:659,284 | exponential lower bounds used in the radial estimate |
| MeasureTheory.integral_fun_norm_addHaar | Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:299 | radial integral with the dimension and unit-ball-volume constant |
| MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul | Mathlib/MeasureTheory/Integral/Layercake.lean:494 | nonnegative measurable function and locally integrable weight |
| MeasureTheory.Measure.ext_of_charFun | Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259 | finite measures on a complete second-countable real inner product space; used after weighting |
| riesz_extension; RealRMK.rieszMeasure | Mathlib/Analysis/Convex/Cone/Extension.lean:144; Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66 | positive extension and locally compact Hausdorff measure construction |
| integrable_one_add_norm | Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean:134 | exponent strictly greater than finite dimension |
| TauCeti.intrinsicVolume | TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109 | interpolation-based intrinsic volume; this is a carrier, not the new Gaussian formula |
| TauCeti.CoordTensor; Matrix.kroneckerPi | TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99; TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean:87 | zero dimensions permitted; entries of a product of local matrices |
| TauCeti.softMaximum and its two bounds | TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51,219,235 | real finite families; inverse-width parameter, not the package's WithBot extension |
| TauCeti.Probability.uniformSphereMeasure; stdGaussian_map_sphereDirection_prod_norm | TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean:85,283 | zero-dimensional sphere is empty; direction/radius product law requires a sphere point |
| TauCeti.Probability.stdGaussian_map_norm; integral_id_chiMeasure | TauCeti/Probability/Distributions/Chi/Gaussian.lean:60; TauCeti/Probability/Distributions/Chi/Moments.lean:98 | chi norm law and mean, including degree zero |
| TauCeti.Probability.eq_measure_univ_smul_uniformSphereMeasure | TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean:82 | s-finite invariant measure on the sphere; the weighted measure in §9.2 is finite |

Native absolute values, matrices, EuclideanSpace, WithBot, EReal, finite products and Nat.multinomial were also inspected. The acceptance file deliberately constrains PriceFn only on finite layouts. Its broader function domain is not confused with an unconstrained theorem about arbitrary prices.

**Supplier citations.** Main-roadmap citations were resolved on main. The two new suppliers were read at SpectralPointsOfPlacedTensors pull request 6836, ccb2323, and ArithmeticTensorPricesPartII pull request 6991, 571f6d5. Line numbers for those READMEs omit the display tool's leading comment.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | main README:324 | yes | Gaussian width without this normalization |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | PR 6836 README:671 | yes | spherical intrinsic-volume formula |
| 1.2 | StandardDistributions §§10.4,12.1 | main README:5776,8132 | yes | chi mean and Gaussian polar decomposition |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | PR 6836 README:671 | yes | intrinsic-volume laws |
| 1.4 | StandardDistributions §10.4 | main README:5776 | yes | three-dimensional chi mean |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | PR 6836 README:78 | yes | placed tensors; layout encoding is local |
| 2.3 | ArithmeticTensorPrices §§8.1,8.4 | main README:525,577 | yes | soft maximum and local-price law |
| 2.4 | ArithmeticTensorPrices §§8.3–8.5,9.2 | main README:557,577,596,631 | yes | flexible/local/geometric prices and relocation |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | PR 6991 README:66 | yes | translation invariance with pair-distance width |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | PR 6836 README:78 | yes | grouped placed tensors |
| 2.5 | ArithmeticTensorPrices §§8.1,8.4 | main README:525,577 | yes for the cited background | archimedean extension is new; R03 |
| 4.1 | ArithmeticTensorPrices §9.1 | main README:618 | yes | entry bound and simple tensors |
| 4.3 | ArithmeticTensorPrices §§8.4,9.2 | main README:577,631 | yes | cut prices and local-price sums |
| 4.3 | LargeDeviations §6.1 | main README:750 | yes | finite-alphabet type counts and entropy bounds |
| 4.4 | ArithmeticTensorPrices §9.2 | main README:631 | yes | relocation |
| 4.4 | ArithmeticTensorPricesPartII §§1.1,1.2 | PR 6991 README:42,66 | yes | joint placement convexity and translation |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | main README:139 | yes | bounded Fekete theorem |
| 7.4 | ArithmeticTensorPrices §8.1 | main README:525 | yes for finite soft maximum | extensions belong in an addition; R03 |
| 7.4 | OnlineConvexOptimization §3.2 | main README:336 | yes | finite Gibbs variational formula |
| 7.5 | OnlineConvexOptimization §3.2 | main README:336 | yes | entropy correction |
| 9.1 | StandardDistributions §1.3 | main README:504 | yes | geometric occupation moments |
| 9.2 | StandardDistributions §12.1 | main README:8132 | yes | uniform sphere |
| 9.5 | StandardDistributions §§1.3,10.4 | main README:504,5776 | yes | geometric cumulants and chi mean |

Every external Needs citation is covered above; the supplier contracts and dependency paragraphs repeat these citations. The additional ownership comparisons with MeanWidthAndCauchyFormulas §3.1, InfinitelyDivisibleLawsAndTriangularArrays §3.2, and AsymptoticExpansions §§5.2,5.9 were read. The last gives fixed-amplitude Laplace expansions, not the uniform weighted density estimate of §12.1.

The dependency check output was:

~~~text
depcheck: 65 roadmaps, 233 edges, 0 problem(s)
~~~

The section check output was:

~~~text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 8c9484b1fba1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
~~~

There was no UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED result. The five findings are substantive reading/probe results, not translations of these checks.

**Overlap and duplication.** Searches by scored prices, Bose measures, hinge determination, countable soft maxima and archimedean local prices found no second existing target with the same statement. The closest scopes were opened, including the current ArithmeticTensorPrices main text and its revisions in pull requests 5447, 7134 and 7654. Their ownership paragraphs retain local prices and the finite soft-maximum extension. The new PlanarPricesInPositiveCharacteristic in pull request 7654 owns planar existence and related characteristic-p comparisons, not scored-price volumes or Bose kernels; its README lines 610–636 identifies that boundary. PortfolioTheory's README lines 596–628 owns investment-growth results; DiscriminantAnalysisAndLogisticRegression's README lines 535–558 owns statistical likelihood and classification results. Neither owns an object of this package. No dropped cited id, conflicting change to this package, or open-revision-only identifier was found. The proposed later ArithmeticTensorProductFormula parts are not current suppliers; their consumer descriptions were treated as planned uses.

Overlap check: read ArithmeticTensorPricesPartII (6991), ArithmeticTensorPrices (main, 5447, 7134, 7654), PlanarPricesInPositiveCharacteristic (7654), PortfolioTheory (main), and DiscriminantAnalysisAndLogisticRegression (main), plus SpectralPointsOfPlacedTensors (6836); finite soft maxima and local prices → ArithmeticTensorPrices, placement convexity/translation → ArithmeticTensorPricesPartII, placed tensors/intrinsic volume → SpectralPointsOfPlacedTensors, planar existence → PlanarPricesInPositiveCharacteristic; no shared owned object with the two statistical/financial roadmaps. R03 locates the general extensions with their suppliers. The results/headings closest list was empty.

Downstream use: local-price dictionaries, 6 clauses: field/absolute value/positive scale → §2.1; layouts and native coordinate tensors → §2.2 and TauCeti.CoordTensor; six price laws → §2.3; nonarchimedean local-price carrier → ArithmeticTensorPrices §§8.3–8.4 and explicit local predicates; nats-to-bits passage, extension and uniqueness → §2.4 and its Lean theorem; archimedean laws/dictionary → §2.5, with missing acceptance statement R02. The full native signature probe elaborated.

Downstream use: Bose integral and determination results, 7 clauses: density and scope → §9.1; integrability → §9.3; finite lenses → §9.4; partition and hinges → §9.5(f)–(g); invariant homogeneous reduction → §9.2 and pinned sphere uniqueness; homogeneous Bose values → §9.5(h); no atom at zero, integrable hinge tails, separable Hilbert carrier and weighted-measure uniqueness → §11.5 and pinned Measure.ext_of_charFun. All corresponding acceptance statements elaborate; the wider-source/scope question is recorded below.

Downstream use: two-wire estimate, 8 clauses: finite nonempty rows and field → §13.1; nonarchimedean tariff and Gaussian-width price → §§1.1,2.1,2.3; tagged switch → §§5.2,13.1 and switchData/switchMatrix; per-row volume and convergence → §§5.3,7.1; packet and root comparisons → §§10.4,11.6–11.7; radial approximation → §12.1; Gaussian call with variance 1 → §13.1 and ProbabilityTheory.gaussianReal; constant preceding all parameters → §13.1 and the existential Lean theorem. R01 corrects an intermediate comparison interface.

**Filed-text comparison.** The following comparison uses the numbered sections of the filed text, board issue 40657. Mathematical corrections already made in the design repairs were not treated as departures to be reversed.

| filed section | package location | comparison |
|---|---|---|
| §1 | §§1.1–1.4 | Gaussian formula, width laws and hub limit carried; the zero-dimensional specialization is included; constant-10 bounds not retained as targets: R04 |
| §2 | §§2.1–2.5 | tariff, layouts, six laws and both dictionaries carried; any-site form is an additional generalization; requested archimedean supplier addition is locally owned: R03 |
| §3 | §§3.1–3.3 | views, scores, boxes, fibre-sum expansion and scored norms carried, with the supremum convention made precise |
| §4 | §§4.1–4.6 | rules and Fekete limit carried; additional generic-site formulation retains the Euclidean instance |
| §5 | §§5.1–5.4 | generators, operations, hub volume, laws and tilings carried; empty cases explicitly corrected in earlier repairs |
| §6 | §§6.1–6.2 | comparison definition and rules carried; the shared premise omission itself needs mathematical correction R01 |
| §7 | §§7.1–7.5 | volume rules and entropy carried; finite/countable soft extensions reassigned from the filed supplier: R03 |
| §8 | §§8.1–8.2 | fee and positive per-row-weight rules carried, with earlier nonempty/positive-J repairs preserved |
| §9 | §§9.1–9.5 | Bose objects and identities carried; homogeneous PL case retained explicitly inside the added Borel theorem; invariant-measure supplier addition reassigned: R03; Radon citation missing: R05 |
| §10 | §§10.1–10.4 | features, matching, routes, sale rules, GHZ and multiplexing carried, including repaired finite/support conditions |
| §11 | §§11.1–11.7 | profiles, masks, reads, root extraction and five mask rules carried; general Hilbert-space determination is an addition |
| §12 | §12.1 | full weighted inequality, constant and route carried; reproducible numerical grid replaces the informal random sample |
| §13 | §13.1 | library two-wire bound, universal quantifier order, explicit constant and manuscript comparison carried |

The T1/T2 distinctions, source-instance locators and distinction between the manuscript's assertions and the library's targets remain visible. The introduction's nine-to-ten-part allocation concerns later planned material; no target of §§1–13 is removed by it.

Filed text: 13 sections compared; departures: R03, R04, R05.

**Beyond the filed text.** The package adds the explicit native Lean encodings and acceptance signatures; the generic-site price formulation; zero-dimensional cases of the Gaussian/invariant-measure identities; the Borel homogeneous extension of the PL integral formula; the separable-Hilbert hinge-determination theorem; additional negative controls and the evaluation of the explicit two-wire constant. Their mathematical statements were checked as additions, not used to erase filed specializations.

**Source independence and scope.** I compared the fifteen sampled passages and six further passages (§§1.2,2.1,5.2,8.1,12.1,13.1) with their cited text, and inspected the acceptance-file definitions against the source interfaces. No copied expressive passage, copied exercise/example list, or source table was found. Shared formulas and short conventional names do not constitute copied prose. The source library has a module/import organization rather than a book's table of contents; its relevant module headings and import edges were read. The manuscript's contents and tensor-section sequence were also read: its masks and measure occur around §3.4, before scores/volumes in §3.10, whereas this roadmap puts the analytic and tensor prerequisites where the switch proof needs them. Its Needs chain forces widths → prices → scores → generators/comparisons/volumes, and Bose/features → masks/root extraction → switch; it does not reproduce the manuscript's order.

Source independence: 21 passages compared with 2 source works; no copied expressive passage found. Largest share OAI26lib, 48 of 66 positive source-by-section locator occurrences (49 target sections; §4.6 explicitly says the library has no counterpart). Library module organization and OAI26RHE contents compared: the dependency-forced order and added general clauses give an independent arrangement.

Research link: OpenAI (2026), OAI26RHE §§3.10–3.11 and its later separating-test discussion, uses scored tensor volumes and Gaussian two-wire estimates in its arithmetic-lattice program. The formal source carries the corresponding Bose, mask and wire interfaces. The package connects these to pinned Gaussian probability, intrinsic-volume carriers and characteristic-function uniqueness.

Scope: POSSIBLY OUT OF SCOPE — The subject is mathematics, and decision 1 covers the OpenAI tensor development, its unrefereed publication and research fit. However, the located formal sources state invariant averaging on Site and uniqueness against B₀ on Site; §§9.2 and 11.5 make arbitrary finite-dimensional invariant measures and all separable Hilbert spaces separate headlines. No refereed source for those generalities is cited or was located in the supplied sources. The native Gaussian and measure interfaces provide a close library connection.

## Not verifiable

- The OpenAI development was read as source text; its full import closure was not built, and absence of sorry or additional axioms throughout that closure was not established. The package elaboration is not evidence that the external proofs are axiom-free.
- The full later arithmetic-price existence construction and the planned consumers were not available as completed/current supplier contracts and were not certified.
- The supplied near-match service had failed LeanSearch requests. I used direct pinned-source searches and opened the relevant candidates instead; no claim of an exhaustive semantic search over every library theorem is made.
- No source text needed for the seeded sample remained unavailable, and no outstanding reference request is needed.
- The operator/agent identity is not a named mathematical author in the available package metadata. Personal authorship of the two generalizations cannot be determined from that metadata.

Automatic checks set aside as false positives: Tariff.vecNorm is declared at Suggested.lean line 145; the missing coefficient-field binders of coordData and hubData are unused by their setoid-valued definitions. No dependency or section-check result was set aside.

## Source issues

- none

## For the human reviewers

- Scope: §§9.2 and 11.5 extend the located Site-only source statements to wider spaces. OAI26lib Pupil/Spin.radial_average and Root/Unique.unique do not state those generalities. Please decide whether decision 1 covers these additional headlines or requires published support.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "63b1ab4600eaced3a9e1bbab5de722f124f98477", "job": "REV-PKG-ArithmeticTensorProductFormula", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-4"} -->
