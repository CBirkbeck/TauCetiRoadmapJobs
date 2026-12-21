<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/41351#issuecomment-7923252192 -->
Review (codex) of 00af8b4

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** Decision 1 covers the OpenAI tensor development and its unrefereed sources. The field and library fit are mathematical and supported by native Gaussian, sphere and characteristic-function APIs. The two general analytic extensions exceed the source statements opened here; no refereed source for their entire generality was verified. Their coverage by the decision remains a human question.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 24 passage groups compared with 2 sources, no copied expression identified; largest share OAI26lib, 49 of 67 source attributions in the 49 Locators paragraphs; source guide, module organization and OAI26RHE contents compared: the roadmap has its own organization.

**Research link:** OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored prices, far-hub volumes and Bose integrals in their arithmetic tensor programme. The collection's guide lean/docs/386.md connects that programme to elliptic Riemann hypothesis, rank and Tate–Shafarevich claims. This records the sources' connection, not an independent verification of those later claims.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The contraction covector need not have operator norm √q over every permitted valued field.

   The explanation of the movement bound asserts an equality that fails for fields allowed by the addition. In `packages/ArithmeticTensorProductFormula/additions/archimedean-local-prices.md`, line 12, the covector equating two indices is assigned operator norm √q, while line 3 permits every field and every absolute value. Take K = 𝔽₂ with the trivial absolute value and q = 2. On the four coordinates indexed by pairs, the contraction is A(x) = x₀₀ + x₁₁. Its output has absolute value at most 1; every nonzero input has ℓ² norm at least 1; and a coordinate vector on the diagonal attains ratio 1. Thus ‖A‖ = 1, whereas √q = √2. Enumerating all sixteen inputs gives ratios 0, 1/√3, 1/√2 and 1, including the prescribed ratio 0 at the zero vector.

   Replace “has operator norm √q” by “has operator norm at most √q.” The triangle inequality and Cauchy–Schwarz give this upper bound for every allowed absolute value. Consequently the stated movement upper bound (W({a,b}) + λ)·log₂ q still follows. The repaired assertion reads 1 ≤ √2 on the counterexample; equality can be mentioned separately for ℝ or ℂ with the usual absolute value. Add this characteristic-two counterexample as a Check if retaining the equality discussion.

2. **F02** (P2) The boundedness of volume over prices has lost the hypothesis that the generator is full.

   The second bullet of §7.1(a), `packages/ArithmeticTensorProductFormula/README.md`, line 935, asserts boundedness for the unrestricted generator introduced at line 929. The preceding bullet restricts its own limit assertion to full generators, but does not put that restriction on the next bullet. The filed text, board issue 40657, §7(a), places both assertions under “For g full.” The cited formal statement agrees: OAI26lib, HeckeWeil/T/VolAPI.lean, `vol_bound`, extraction lines 133–135, explicitly takes `(hg : g.Full)`. The route at README line 952 also uses a matrix supplied by full row rank.

   Restore “For g full,” at the start of the boundedness bullet. This is a departure from the filed statement and an unsupported strengthening, not a claim that the unconditional assertion has been disproved. The distinction matters because a zero matrix with two rows is now admitted: its rank is 0 rather than 2, its real hub price is 0, and the cold-tariff residual is −J·ln 2, equal to −0.693147 at J = 1 and −1.386294 at J = 2 and tending to −∞. The real-limit argument cannot apply to that generator. The repair leaves the separate empty-row and singleton statements in place.

**Summary.** Possibly out of scope: two general analytic extensions exceed the formal source's stated setting; no refereed source covering their full generality was verified. Both previous findings are repaired, but the archimedean supplier addition asserts a false operator-norm equality, and the volume boundedness statement drops a filed hypothesis. There are two P2 findings, no small corrections and no format notes. The main signature file and both supplier additions elaborate; the dependency and section checks pass.

## Verified sound

The mathematical package files and the author's source-manifest entries were left unchanged. This review covers the supplied README, signature file, metadata, manifest, addition index and all six addition files. No maintainer notes were supplied. The review starts from main 784cd2c and the supplied open heads; an external source was read as text, never executed.

### Previous findings and changed passages

| previous finding | repaired passage | result and computation |
|---|---|---|
| Round 5 F01, uncapped occupations | README line 8: “over all occupations n ≥ 0 when q = 0, and over those below q when q ≥ 1” | Repaired. At a = 1, Z₀ = 1/(1−e⁻¹) = 1.581976707 and ln Z₀ = 0.458675145. At q = 3, a = 0, Z₃ = 3; at q = 1, Z₁ = 1. These agree with §9.1, §9.5 and `occupationPartition`. |
| Round 5 F02, strict positivity for wires | README line 302: “the wire on q ≥ 2 letters” | Repaired. At endpoint distance 1, q = 1 gives 0 and is excluded from the strict-positivity Check; q = 2 gives ln 2 = 0.693147181 > 0. The entry-size Check immediately above now also assumes W(u) > 0. |

The repaired patterns were searched through the partition, GHZ, soft-maximum, wire, hub, fee and switch formulas. Empty families still have extended-real value −∞; the real value of −∞ is distinguished from it. The q = 0 occupation convention is consistent in the opening, §9.1, §9.5 and Lean. The singleton and empty-row exceptions remain explicit. R01 is another small-field issue in an older explanatory paragraph, not a reversal of either repair.

### Adversarial computations

This table records the seeded targets, all nine headline statements, the additions, the findings and representative intervening interfaces. Values are exact where displayed symbolically; decimals are rounded. Previously computed rows were reused only for unchanged statements with actual numerical or symbolic values, and the boundary substitutions below were checked again. A finite test is evidence against a mistaken convention, not a proof of a quantified theorem.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 Gaussian width | empty set, singleton, unit segment | 0; √(2π)·E⟨G,x⟩ = 0; √(2π)·E(G⁺) = 1 | normalization and empty convention agree | none |
| 1.2 Gaussian formula | unit segment in dimension 3; zero-dimensional span | spherical coefficient 4 times 1/4 = 1, Gaussian expression 1; zero-dimensional values 0 = 0 | both headline forms agree | none |
| 1.2/1.4 far point | perpendicular unit segment, J = 10 and 100 | W−J = (1−J+√(J²+1))/2 = 0.524937811 and 0.502499938, limit W(segment)/2 = 0.5 | factor 1/2 correct | none |
| 1.4 cloud and ball bounds | unit segment, r = −2; S = {±e}, R = 1 | cloud width 2 = |−2|·1; W(S) = 2 ≤ 4 ≤ 10; adding y = 0 gives 2 ≤ 0+10 | sign and filed constant retained | none |
| 2.1 tariffs | trivial absolute value on 𝔽₂, x = (1,1), flags off/on | norms 1 and √2, respectively; c_C = 0 or λ/2; zero matrix operator norm 0 in both cases | flag is independent of whether the absolute value is ultrametric | none |
| 2.3 repaired wire Check | distance 1, q = 1,2 | 0 and ln 2 = 0.693147181; strict claim now only for q ≥ 2 | previous F02 repaired | none |
| 2.4 nonarchimedean dictionary | 3-adic value of scalar 3, λ = 2 | P = −2 ln 3 = −2.197224577; F = log₂(1/9) = −3.169925001; (ln 2)F = P | scale and bit/nat conversion agree | none |
| 2.4 flag negative control | 𝔽₂, trivial absolute value, W = 0, flag on | P(e₁+e₂) = (ln 2)/2, F = 1/2; flag-off direct-sum law would give 0 | the two dictionaries are distinct | none |
| 2.5 archimedean dictionary | usual ℝ, vector (3,4), W = 0, λ = 1 | P = ln 5 = 1.609437912; soft at correction 1/2 also ln 5; width 0 would give ln 4 = 1.386294361 | correction λ/2 required | none |
| Archimedean addition, movement explanation | 𝔽₂, trivial absolute value, diagonal contraction q = 2 | supremum of all ratios = 1; asserted value √2 = 1.414213562 | equality false; upper bound holds | R01 |
| 3.1/3.2 views, scores and expansion | three-corner square; two empty-carrier presentations | generated box has 3 words, tuple product 4; mixed difference of x₁x₂ is 1, of additive scores 0; empty tuple-carrier counts 0 versus 1, but both expansions have price −∞ | injectivity is not surjectivity; zero expansions agree | none |
| 3.3 scored norm and toll | (1,1), scores (0,ln 2), λ = 1 | flag-off norm 2 and charge ln 2 = 0.693147181; flag-on norm √5 and charge (ln 5)/2 = 0.804718956 | exponential weights are applied before the norm | none |
| 4.1 finiteness, constants and atoms | one nonzero entry 3, 3-adic λ = 1; constant score 2; zero tensor | base price −ln 3; shifted price 2−ln 3 = 0.901387711; zero value −∞ with real value 0 | correct signs and distinction of real/extended values | none |
| 4.1 reindexing | swap entries and their scores together | maximum of (0,2) and maximum of (2,0) both 2; zero supports give −∞ on both sides | data, scores and coefficients must travel together | none |
| 4.2 faces, products and shifts | cold atom (1,1), scores (0,2); face keeps first entry; tensor square; shift 3 | face 0 ≤ 2; product 4 = 2+2; shift 5 = 2+3 | inequality directions agree | none |
| 4.3 sums and copies | binary cut wire of weight 1 | rank price ln 2 = soft₁(0,0) = 0.693147181 | direct-sum normalization agrees | none |
| 4.4 relocation and convexity | binary wire moved across a cut; score vectors (0,2),(2,0) | price 0→ln 2, cost ln 2; midpoint maximum 1 ≤ (2+2)/2 = 2 | correct direction | none |
| 4.5 local matrix bound | one coordinate, 3-adic A = 3, source score 2, target score 5 | input price 2; toll 3−ln 3 = 1.901387711; output 5−ln 3 = 3.901387711 = input+toll | scalar valuation and score difference agree | none |
| 4.5 expansion/homogeneity | identity expansion; cold one-site score 2 scaled by a = 0,3 | expansion value 2 = 2; scaled values 0 and 6 equal a·2; zero tensor remains −∞ | scaling does not turn the zero tensor into a finite price | none |
| 4.6 limit | binary copies with scores (0,1) | a₁ = 1, a₂ = 2, a₃ = 2+ln 3 = 3.098612289 ≥ a₂+a₁; limit ln(1+e) = 1.313261688 | superadditive normalization agrees | none |
| 5.1 generators | I₂, zero 2-row matrix, empty rows, I₂⊗I₂ | ranks 2,0,0,4; fullness true,false,true,true | empty fullness and nonzero are distinct | none |
| 5.2 tagged sum/concatenation | two one-row identity wires | tagged matrix I₂ has 2 rows and rank 2; concatenation (1,1) has 1 row and rank 1 | operations distinguished | none |
| 5.3 hub normalization | two-row wire, J = 100, r‖a‖ = 1 | residual (√10001−100)ln 2 = 0.003465649 → 0; omitting c_C at λ = 1 leaves (ln 2)/2 = 0.346573590 | required subtraction verified | none |
| 5.4 laws and unit | Dirac law at a price; r = 1, s₀ = {e} | average of constant 3 is 3; unit = 1+3c_C, hence 1 cold and 2.5 when c_C = 1/2 | support and correction count agree | none |
| 6.2 obtainability | g = binary wire_a, a ≠ 0, confinement set empty; shift 0 | required support {a} is not contained in {0}, before and after shift; comparison is false in both cases | initial comparison premise retained | none |
| 7.1 boundedness scope | zero matrix with two rows at cold tariff | rank 0 ≠ 2; residual −J ln 2 gives −0.693147181, −1.386294361 at J = 1,2 and no real limit | excluded by filed/source fullness, admitted by current bullet | R02 |
| 7.1 determinants/shifts/products | diag(1,3), 3-adic λ = 1; full one-row wire shifted by 2 | determinant increment −ln 3 = −1.098612289; shifted volume 2 = 0+2; product of two such wires 4 = 2+2 | signs and per-row units agree | none |
| 7.2/7.3 labels and collapse | I₂ at the origin with zero scores; singleton label class; cold collapse | totals 0 and sum of totals 0; label error 2·10·unit·ln 1 = 0; collapse bound 0 ≤ ln 1 = 0 | boundary consistent | none |
| 7.4 large-width soft maximum | weights (1/2,1/2), values (0,2) | nats at w = 100,1000: 1.004999917,1.000500000 → 1; bits: 1.003465708,1.000346574 → 1 | conversion and weights correct | none |
| 7.4 countable maximum | c_n = −n, w = 1; empty family | nat sum 1.581976707, logarithm 0.458675145; bit sum 2, logarithm 1; empty extended supremum −∞, not log 0 = 0 | nonemptiness retained | none |
| 7.5 tagged sums | two one-row wires, r = ‖a‖ = 1, cold tariff | correction (1/2)(2 ln 2−0) = ln 2 = 0.693147181; direct hub limit gives same total; bound 2 ln 2 = 1.386294361 | entropy coefficient agrees | none |
| 8.1 fees | one shifted wire, shift 1; J = 1 then 0 | J = 1: 1 ≤ ln e = 1; totalized J = 0 formula would say 1 ≤ 0 | J > 0 necessary and present | none |
| 8.2 partition fees | two-row wire at origin, one class, q = 1/2 | φ_J = −J ln 2; fee = J ln(2e^(−ln 2)) = 0; M = v = 0; error ln 1 = 0 | one-class reduction agrees | none |
| 9.1 occupations/densities | q = 0,1,3; a = 1 or 0; r = 0 | Z₀(1) = 1.581976707, Z₁(0) = 1, Z₃(0) = 3; β(0) = β_q(0) = 0 | repaired opening matches body and Lean | none |
| 9.3 positivity and split | q = 2, r = 1 | β = 0.317083560; β₂ = 0.014460460 ≥ 0; 16β(2) = 0.302623101; sum = β; β ≤ 1/π = 0.318309886 | power four and signs agree | none |
| 9.3 scaling | s = 2 on ℝ³ | density multiplier 2⁴ divided by Jacobian 2³ equals 2; hence map F_(q,2) = 2 B_q | dimension and measure factor agree | none |
| 9.3 integrability | uncapped versus q = 1 | uncapped radial first-moment integrand near 0 is 4/r, divergent; β₁ = β−β = 0, integrals 0 | near-zero restriction essential | none |
| 9.4 lens/spectrum | s = 0, τ = 1 | plane integral 2∫₀∞ r/(1+r²)² dr = 1 = τ⁻²; spectrum mass ∫[2(1+x²)^(3/2)]⁻¹dx = 1; its x² moment diverges | finite mass does not imply the excluded square moment | none |
| 9.5 hinge headline | q = 0, unit u, a = 1; u = 0; q = 2, a = 0 | Σ_(n≥1)e^(−n)/n = 0.458675145 = ln Z₀(1); u = 0 gives 0 = 0; capped boundary gives ln 2 = 0.693147181 | domains and normalization agree | none |
| 9.5 homogeneous headline | q = 2, f = norm; f = x₁²/norm | 4 ln 2 = 2.772588722; second function gives (4/3)ln 2 = 0.924196241 on both radial and Gaussian sides | Borel extension includes a non-PL example | none |
| 10.2 matching/routes | one word, coefficient 3 at 3-adic tariff, input score 0, output score ln 3 | output ln(1/3)+ln 3 = 0 = input; allowed score difference ω(3) = ln 3 | valuation sign correct | none |
| 10.3 atom/sum laws | scores −1/(n+1), values 1; binary GHZ at width 1 | supremum 0, attained by no word; GHZ price ln 2 = 0+ln 2 | no maximum asserted for infinite words | none |
| 10.4 multiplexing | two one-word features of prices 0 at width 1 | exp(price of tagged sum) = exp(ln 2) = 2 = 1+1 | tag set and soft-sum units agree | none |
| 11.1 profiles | fixed context value 3, cash shifts 2 and 4 | (3+2)+4 = 9 = 3+(2+4) | context shift law agrees | none |
| 11.2–11.4 taps and excess | tap mask, y = 0; hinge of height 1 | mask normalizer 0; values yⁿ = 1,0,0,…; profile of tap at y = 0 is the unit; ex(hinge,0) = 0.458675145 | zero-degree term and sign retained | none |
| 11.5 determination | δ₁ and δ₁+δ₀, x = 1, a = 1/2; B₀ thresholds | both hinge values 1/2, masses 1 and 2; ∫₀∞ln Z₀(a)da = π²/6 = 1.644934067; positive second moment π²/3 = 3.289868134 | no-atom condition essential | none |
| 11.6–11.7 packets/roots | y = 0; no banks; top pairs 0 and (e,−1), then (e,0) | unit tap squares to unit; empty excess sum 0 and cash [0] unit; first top-pair integral 0.458675145, tied-intercept positive hinge ∞ | strict intercept and membership conditions retained | none |
| 12.1 density bound | (d,p₁,‖p₂‖) = (1,0,0),(2,0,0),(2,1,1),(100,1,2) | LHS 0.651011215,0.224652772,0.121096372,1.803650646; RHS 189666.054616249 | constant, max norm and p₁ ≥ 0 agree | none |
| 13.1 switch headline | one row, a = b = 0, s = −2,0,2 | volume/call = 2/2,0/0,0/0; absolute differences 0 and bound 0 | degenerate baseline agrees | none |
| Invariant-measure addition | dimension 0; δ₂+δ₋₂ on ℝ, f = x⁺; Gaussian dimension 3 | 0 = 0; 2 = 4·1/2, whereas mass substitution gives 1; 0.398942280 = 1.595769122·1/4 | first radial moment, not total mass | none |
| Invariant-measure negative control | δ_e in dimension 3, f = ⟨e,x⟩⁺ | left side 1, proposed invariant formula right side 1/4 | invariance hypothesis excludes it | none |
| Hinge addition, second difference | δ₁ on ℝ, y = 0, z = 1 | ψ(0)−(ψ(1)+ψ(−1))/2 = 1−cos 1 = 0.459697694, equal to weighted mass | sign and factor 1/2 correct | none |

For the remaining abstract laws, the comparison was by their quantifiers, algebraic constructions and routes, rather than by pretending that a concrete Gaussian-width price on Site had been constructed here. In particular, fullness of tariffs is global in Layers 4 and 6–8; nonarchimedean tariffs are required in Layers 10–11 and the switch theorem; the universal switch constant precedes all fields, prices, row sets and placements. The table does not use a zero-width price as a purported instance of a Gaussian-width price.

### Seeded sources and additional comparisons

All fifteen seeded groups were opened at their locators. No author-marked unverified locator was found. OAI26lib references below are at commit 25d68c0, with paths under lean/OAI/NumberTheory. Extraction line numbers are only report witnesses. OAI26RHE page numbers were read from its printed running heads, not inferred from PDF page markers.

| target | source opened | comparison |
|---|---|---|
| 1.4 | OAI26lib HeckeWeil/T/WidthAPI.lean, `width_cloud`, `width_hub`, `width_ball`, `width_insert_ball`, lines 54–66; T/Width/Hub.lean, `cloud_rule`, `hub_rule`, instance, lines 107–133 | Arbitrary real r, nonempty cloud in the limit, constant 10 and the insertion bound agree. The stronger constant 4 is derived separately; the filed constant 10 remains. |
| 2.1 | HeckeWeil/T/Defs.lean, `Tariff`, `cold`, `c`, `charge`, `F`, `op`, lines 33–89; T/Generator.lean, `Full`, lines 74–75; OAI26RHE §3.10, pp.301–302 | The flag-off implication, positive scale, total ratio at zero and the complex full-tariff condition agree. The manuscript is correctly limited to trivial valuation. |
| 2.4 | T/Defs.lean, `IsLocal`, `Price`, lines 91–127; ArithmeticTensorPrices §§8.3–8.5,9.2 and ArithmeticTensorPricesPartII §1.2 | This is explicitly the package's comparison, not a theorem attributed to the manuscript. Factor normalization gives operator norm max entry in the ultrametric case; the bit/nat conversion and relocation law match the suppliers. |
| 2.5 | T/Defs.lean, `F`, `op`, `Price`, lines 80–127; supplied ArithmeticTensorPrices §8.6 | The flag-on dictionary preserves the ℓ² operator norm and λ/2 correction. The manuscript is expressly not cited for an archimedean case. R01 concerns the addition's explanation, not these six laws. |
| 3.3 | T/Generator.lean, `Score`, `Fs`, `toll`, `Box`, `score`, lines 29–32,65–70,90–100; OAI26RHE Definition 3.149, p.302 | Scores are exponentiated in magnitude before the norm; source boxes have constant total score on supported words. Histogram sectors in the manuscript are distinguished from this definition. |
| 4.1 | T/ScoreAPI.lean, `score_eq_bot`, `score_const`, `score_atom`, `score_delta`, `score_congr`, lines 27–71; T/Scored.lean, lines 22–33; OAI26RHE Lemma 3.150, p.302 | Separating views, full tariffs, data-matching maps and support conditions are retained. The source interface is realized by the named instance as text. |
| 4.5 | T/ScoreAPI.lean, `score_bound`, `score_mv`, `score_expand`, `score_hom`, lines 165–197; T/Scored.lean, lines 53–56 | Locality, score hypotheses and exact-price homogeneity agree. The arbitrary-site part is justified by the package's earlier dictionary and expansion route, not silently attributed to the Euclidean source. |
| 5.1 | T/Generator.lean, `Gen`, `Full`, operations, lines 115–223; OAI26RHE Definition 3.151, p.304 | Finite separating columns and linear independence of rows are distinguished from nonzero coefficients. The manuscript's full-row condition concerns its limit, not every generator. |
| 7.4 | T/Volume/Gibbs.lean, expansion and entropy bound, lines 90–105,164–167; Prism/Ghz.lean, `ghz_hasSum`, lines 42–72; supplied ArithmeticTensorPrices §8.7 | Probability weights, positive width and nonempty countable family agree. The supplied proof of the bit version is explicit. |
| 7.5 | T/VolAPI.lean, `total_sum`, `total_sum_bound`, lines 146–160; OAI26RHE Lemma 3.152 and (3.26), p.304 | Full summands, confinement, the half-width coefficient and row-count entropy agree. Empty-row terms are read with total real logarithms and contribute zero. |
| 9.1 | Prism/Therm.lean, `fullBeta`, `beta`, `bose`, `Occ`, `partition`, lines 20–44; Prism/Kernel.lean, `scaled`, `kernel`, `flux`, `slice`, `lens`, `spectrum`, `scope`, lines 15–41; OAI26RHE Definition 3.57, p.178 | Density normalization, fourth power, q = 0 occupation disjunction and the two scope cases agree. The manuscript's mixture presentation is distinguished from the density definition. |
| 9.3 | Prism/KernelAPI.lean, scaling, splitting and integrability fields, lines 18–48 | Scaling is by s times the measure after pushing forward in three dimensions. Global integrability is capped; uncapped integrability is away from zero. |
| 10.2 | Prism/FeatureAPI.lean, `shade`, `MatchFeatures`, `Routes`, lines 18–48 | Box conditions, injectivity, finite fibres, support coverage and the valuation sign agree. |
| 10.3 | Prism/FeatureAPI.lean, `SaleRules`, lines 63–92 | Finite, zero, shift, product, atom, match, route, face, box, sum and chord laws agree. Infinite atoms use a supremum, not an attained maximum. |
| 11.1 | Prism/Bell.lean, `onF`, `run`, `Bell`, `eval`, `cash`, `via`, `through`, `send`, lines 19–73; monoid and cash laws, lines 170–214 | Profiles are the range of evaluations on all contexts; multiplication and transformation descend through contextual equality. The nonarchimedean standing hypothesis supplies `Quiet`. |

Eight additional prose comparisons used §§1.1,1.3,4.2,8.1,9.5,11.4,12.1,13.1, plus the switch docstring. In particular, OAI26lib Prism/Root/Unique.lean, `unique`, lines 186–228, requires s-finiteness and no mass at zero; Prism/Wire/Radial.lean, `radial`, lines 139–164, carries the exact weighted constant; Prism/Wire.lean, `WireAPI.vol_sub_call`, lines 16–27, carries the stated universal quantifiers and logarithmic error. Prism/Wire/Conclusion.lean, lines 37–82, supplies the construction from the earlier interfaces and the constant 2·universal. OAI26RHE Proposition 3.154, printed p.305, is the separately described stronger bound for a different switch; it has not been substituted for the filed formal-library statement.

### Lean acceptance test and pinned-library audit

The main `lake env lean` invocation from the content checkout exited 0 with exactly nine warnings, all “declaration uses `sorry`.” Each supplier addition was appended to a copy of its main-branch signature file and elaborated separately: both exited 0, with only `sorry` warnings (13 for MeanWidthAndCauchyFormulas including its existing targets; 56 for InfinitelyDivisibleLawsAndTriangularArrays including its existing targets). No missing Tau Ceti object required a build.

A fresh file containing all 59 `#check @…` commands was elaborated. The apparent missing `Field K` binders of `pad`, `groupAlong` and `toBits` are unnecessary: coordinate rearrangement and multiplication of a real price by a fixed scalar do not require them. The nine theorem types retain their needed hypotheses; the switch constant is uniformly quantified. Every declaration's own name is represented in the README. There is no sorry'd definition, opaque data, axiom, forbidden option, or foreign-roadmap import in the acceptance file.

All nine admitted main theorems, and both added supplier theorems, were probed on copies with `rfl`, `infer_instance` and a goal-closing `simp` attempt. None closed. The plausible one-lemma matches opened at the pins do not prove these statements: the Gaussian homogeneous-factorization lemma fixes the Gaussian measure; spherical uniqueness concerns a measure already on the sphere; characteristic-function uniqueness requires equality of characteristic functions of finite measures. Each needs substantive constructions to reach the new additions. No padding deletion is justified by these probes.

| README headline | declaration in Suggested.lean | outcome |
|---|---|---|
| 1.2 Gaussian formula | `firstIntrinsicVolume_eq_sqrt_two_pi_mul_integral_sup'`, line 91 | Nonempty finite S, arbitrary ambient inner-product space and finite-dimensional subspace containing S are explicit. |
| 1.2 far-point limit | `tendsto_firstIntrinsicVolume_insert_smul_sub`, line 101 | Unit direction, orthogonality and nonempty S retained. |
| 2.4 nonarchimedean dictionary | `isPrice_iff_isLocalPrice`, line 392 | Forward map, existence and uniqueness on finite layouts all stated; flag off and powered absolute value explicit. |
| 2.5 archimedean dictionary | `isPrice_iff_isArchLocalPrice`, line 405 | Same three clauses with flag on; λ remains separate from the absolute value. |
| 9.5 hinge integral | `integral_hinge_boseMeasure`, line 533 | Uncapped positive threshold and capped nonnegative threshold both stated. |
| 9.5 homogeneous integral | `integral_boseMeasure_of_homogeneous`, line 542 | q ≥ 1, measurable f, positive homogeneity and bounded sphere restriction explicit. |
| 11.5 Bose determination | `eq_boseMeasure_zero_of_integral_hinge_eq`, line 555 | S-finite μ, no atom at zero and integrable equal hinges explicit. |
| 12.1 density bound | `boseDensity_bound`, line 569 | d ≥ 1, p₁ ≥ 0, max norm and constant agree. |
| 13.1 switch estimate | `exists_abs_volumePerRow_switch_sub_le`, line 608 | Universal constant, nonempty finite rows, every field, flag-off tariff, price, positive r and arbitrary a,b,s. |

All nine headlines are statable and present; there is no replacement headline or missing-carrier claim. The local predicates in the dictionary signatures explicitly reproduce the cited owners' definitions because roadmap modules cannot be imported. Their fully qualified names remain in this package's namespace; they do not declare a second supplier namespace.

Pinned declarations opened and compared include the following. Paths are relative to the respective library repositories.

| library file and line | declaration(s) and significance |
|---|---|
| Mathlib/Probability/Distributions/Gaussian/Multivariate.lean:64,125 | `ProbabilityTheory.stdGaussian`, `stdGaussian_map`; finite-dimensional Gaussian carrier and isometry invariance, with Borel hypotheses on the latter. |
| Mathlib/Probability/Distributions/Gaussian/Real.lean:222 | `ProbabilityTheory.gaussianReal`; mean 0, variance 1 in the switch statement. |
| Mathlib/MeasureTheory/Integral/DominatedConvergence.lean:68 | `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`; measurable family, integrable domination and almost-everywhere limit are needed in §1.2. |
| Mathlib/Analysis/Convex/StrictConvexBetween.lean:143 | `Isometry.affineIsometryOfStrictConvexSpace`; no surjectivity hypothesis is imposed. |
| Mathlib/MeasureTheory/Measure/Haar/InnerProductSpace.lean:154 | `LinearIsometryEquiv.measurePreserving`; finite-dimensional Lebesgue invariance. |
| Mathlib/Data/Fintype/EquivFin.lean:79 | `Fintype.equivFin`; tuple numbering in the grouping definition. |
| Mathlib/Analysis/InnerProductSpace/PiL2.lean:1060 | `stdOrthonormalBasis`; the span presentation of first intrinsic volume. |
| Mathlib/Analysis/Subadditive.lean:158 | `Subadditive.tendsto_lim`; lower bounded normalized sequence, applied after reversing the superadditive sign. |
| Mathlib/LinearAlgebra/Matrix/Transvection.lean:732 | `Matrix.diagonal_transvection_induction_of_det_ne_zero`; invertible diagonal and transvection inputs match §7.1. |
| Mathlib/MeasureTheory/Constructions/HaarToSphere.lean:299 | `MeasureTheory.integral_fun_norm_addHaar`; radial integral used directly for the three-dimensional slice. |
| Mathlib/MeasureTheory/Measure/CharacteristicFunction/Basic.lean:259 | `MeasureTheory.Measure.ext_of_charFun`; finite measures on a complete second-countable Borel inner-product space. The hinge addition supplies finiteness after weighting. |
| Mathlib/MeasureTheory/Integral/Layercake.lean:494 | `MeasureTheory.lintegral_comp_eq_lintegral_meas_lt_mul`; nonnegative layer-cake calculation for hinge tails. |
| Mathlib/Analysis/Convex/Cone/Extension.lean:144 | `riesz_extension`; positivity on the cone and the order-cofinal domain are part of the extension route. |
| Mathlib/MeasureTheory/Integral/RieszMarkovKakutani/Real.lean:66 | `RealRMK.rieszMeasure`; positive linear functional on compactly supported continuous functions, locally compact Hausdorff Borel carrier. |
| Mathlib/Analysis/Complex/Exponential.lean:284,564,659 | `Real.pow_div_factorial_le_exp`, `Real.abs_exp_sub_one_sub_id_le`, `Real.add_one_le_exp`; respectively nonnegative argument, absolute argument ≤1, and all real arguments. |
| Mathlib/Analysis/SpecialFunctions/JapaneseBracket.lean:134 | `integrable_one_add_norm`; decay exponent exceeds finite dimension. |
| TauCeti/LinearAlgebra/CoordTensor/Basic.lean:99 | `TauCeti.CoordTensor`: dimensions and coefficients only; zero dimensions are allowed, and a field is not built into the carrier. |
| TauCeti/LinearAlgebra/Matrix/Kronecker/Pi.lean:87 | `Matrix.kroneckerPi`; product of local matrices on grouped coordinate indices. |
| TauCeti/Geometry/Euclidean/IntegralGeometry/IntrinsicVolume.lean:109 | `TauCeti.intrinsicVolume`: Steiner-interpolation definition. This does not already supply the Gaussian comparison; the geometric supplier is still needed. |
| TauCeti/Analysis/SpecialFunctions/Log/SoftMaximum.lean:51,219,235 | `TauCeti.softMaximum`, `sup'_le_softMaximum`, `softMaximum_le_sup'_add_log_card_div`; nonempty real families, with inverse temperature 1/w in nats. |
| TauCeti/Probability/Distributions/Uniform/Sphere/Basic.lean:85,97,283 | `uniformSphereMeasure`, its zero-dimensional value, and `stdGaussian_map_sphereDirection_prod_norm`; sphere measure is zero in dimension zero, not a probability on an empty sphere. |
| TauCeti/Probability/Distributions/Chi/Gaussian.lean:60; Chi/Moments.lean:98 | `stdGaussian_map_norm`, `integral_id_chiMeasure`; the three-dimensional Gaussian radial mean is 2√(2/π). |
| TauCeti/Probability/Distributions/Uniform/Sphere/Rotation.lean:82 | `eq_measure_univ_smul_uniformSphereMeasure`; applies to the finite radial-weighted directional measure in the addition. |
| TauCeti/Probability/Distributions/Uniform/Sphere/Norm.lean:82 | `integral_stdGaussian_of_posHomog`; an existing Gaussian case, not the arbitrary invariant-measure statement. |

Object searches in the pinned libraries and through the roadmap search service did not identify an existing scored-view price, limiting volume per row, Bose density with these parameters, or switch estimate that duplicates a headline here. The invariant-measure addition reduces to existing spherical uniqueness, and the hinge addition reduces to finite-measure characteristic-function uniqueness; neither input is the addition's conclusion. The ordinary real soft maximum and its elementary bounds are already cited rather than proposed again.

### Supplier and overlap audit

The following citations were resolved against main, except the new-roadmap heads explicitly named below, and the supplied additions. Repeated uses of the same supplier section in a Needs list are represented by their consuming section. The package's unchanged supplier-contract list was also matched to these entries.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | LowRankRandomizedAndTensorApproximation §3.1 | main, README line 324 | yes | Gaussian width on Euclidean coordinates; √(2π) rescaling is explicit. |
| 1.2 | SpectralPointsOfPlacedTensors §8.1 | pull request 6836, ccb2323, README line 673 | yes | Intrinsic volume and spherical support formula; Gaussian comparison stays here. |
| 1.2 | StandardDistributions §10.4 | main, README line 5776 | yes | Chi mean. |
| 1.2 | StandardDistributions §12.1 | main, README line 8132 | yes | Uniform direction and independent Gaussian radius. |
| 1.3 | SpectralPointsOfPlacedTensors §8.1 | same head | yes | Intrinsic-volume laws; Gaussian formula supplied by 1.2. |
| 1.4 | StandardDistributions §10.4 | main | yes | Dimension-three radial mean. |
| 2.2 | SpectralPointsOfPlacedTensors §1.3 | same head | yes | Placed tensors and grouping at each site. |
| 2.3 | ArithmeticTensorPrices §8.1 | main, README line 525 | yes | Extended soft maximum in bits. |
| 2.3 | ArithmeticTensorPrices §8.4 | main, Layer 8 | yes | Width functions and local prices. |
| 2.4 | ArithmeticTensorPrices §8.3 | main, Layer 8 | yes | Flexible prices for nonarchimedean absolute values. |
| 2.4 | ArithmeticTensorPrices §8.4 | main | yes | Local-price direct-sum law. |
| 2.4 | ArithmeticTensorPrices §8.5 | main | yes | Geometric prices. |
| 2.4 | ArithmeticTensorPrices §9.2 | main, README line 636 | yes | Wire value and moving a grouped leg. |
| 2.4 | ArithmeticTensorPricesPartII §1.2 | pull request 6991, 571f6d5 | yes | Translation invariance with pair width equal to norm distance. |
| 2.4 | SpectralPointsOfPlacedTensors §1.3 | pull request 6836 | yes | Dictionary's placed tensor. |
| 2.5 | ArithmeticTensorPrices §8.1 | main | yes | Bit soft maximum. |
| 2.5 | ArithmeticTensorPrices §8.4 | main | yes | Width function and comparison boundary. |
| 2.5 | ArithmeticTensorPrices §8.6 / Layer 8 addition | supplied archimedean-local-prices.md | yes, with R01 | The six laws are present; explanatory norm equality needs repair. |
| 2.5 | SpectralPointsOfPlacedTensors §1.1 | pull request 6836 | yes | Grouping along a map and injective padding. |
| 2.5 | SpectralPointsOfPlacedTensors §1.3 | same head | yes | Placed tensors and restriction. |
| 4.1 | ArithmeticTensorPrices §9.1 | main, Layer 9 | yes | One-site entry bound. |
| 4.3 | ArithmeticTensorPrices §8.4 | main | yes | Block-family local-price law. |
| 4.3 | ArithmeticTensorPrices §9.2 | main | yes | Sum, copy and relocation comparisons. |
| 4.3 | LargeDeviations §6.1 | main, README line 750 | yes | Finite-alphabet types and polynomial count of types. |
| 4.4 | ArithmeticTensorPrices §9.2 | main | yes | Movement bound. |
| 4.4 | ArithmeticTensorPricesPartII §1.1 | pull request 6991 | yes | Joint convexity of placements. |
| 4.4 | ArithmeticTensorPricesPartII §1.2 | same head | yes | Translation invariance. |
| 4.6 | SubadditiveAndMultiplicativeErgodicTheorems §1.1 | main, README line 139 | yes | Real Fekete lemma cited through the pin. |
| 7.4 | ArithmeticTensorPrices §8.1 | main | yes | Soft maximum with −∞ and width zero. |
| 7.4 | ArithmeticTensorPrices §8.7 / Layer 8 addition | supplied soft-maxima-large-width-countable.md | yes | Both limits, with an explicit empty-family exception. |
| 7.4 | OnlineConvexOptimization §3.2 | main, README line 336 | yes | Gibbs variational formula and entropy bound. |
| 7.5 | OnlineConvexOptimization §3.2 | main | yes | H(p) ≤ ln card. |
| 9.1 | StandardDistributions §1.3 | main, README line 504 | yes | Geometric occupations; capped moments are finite sums here. |
| 9.2 | MeanWidthAndCauchyFormulas §3.4 / Layer 3 addition | supplied homogeneous-integrals-invariant-measures.md | yes | Arbitrary invariant measure with integrable radial norm. |
| 9.2 | StandardDistributions §12.1 | main | yes | Uniform spherical law. |
| 9.4, contextual comparison | RadonTransform §6.1 | pull request 6098, README line 500 | yes as comparison | Radial transform; the actual prerequisite is Mathlib polar integration, not this open roadmap. |
| 9.5 | StandardDistributions §1.3 | main | yes | Uncapped occupation moments. |
| 9.5 | StandardDistributions §10.4 | main | yes | Gaussian radial calibration. |
| 11.5 | InfinitelyDivisibleLawsAndTriangularArrays §3.8 / Layer 3 addition | supplied hinge-determination-of-measures.md | yes | S-finite Borel Hilbert-space uniqueness with threshold integrability. |
| 12.1, contextual comparison | AsymptoticExpansions §5.2 | main, README line 731 | yes as comparison | Endpoint asymptotic expansion; not asserted to imply the weighted estimate. |
| 12.1, contextual comparison | AsymptoticExpansions §5.9 | main, README line 964 | yes as comparison | Interior multidimensional expansion; the distinct boundary problem is acknowledged. |
| Archimedean addition §8.6 | SpectralPointsOfPlacedTensors §1.1 | pull request 6836 | yes | Grouped legs and padding. |
| Archimedean addition §8.6 | SpectralPointsOfPlacedTensors §1.3 | same head | yes | Placed tensor and local action. |

The additions occupy the next units after ArithmeticTensorPrices §8.5, MeanWidthAndCauchyFormulas §3.3 and InfinitelyDivisibleLawsAndTriangularArrays §3.7. Their local prerequisites were read: block families and widths in ArithmeticTensorPrices §§8.1,8.2,8.4; spherical calibration in MeanWidthAndCauchyFormulas §3.2; and Lévy-measure uniqueness, second moments and the exponential-law Check in InfinitelyDivisibleLawsAndTriangularArrays §§3.2,3.4,3.7. The hinge addition's main proof independently supplies the required weighted finite measures. Its exponential-law Check has second-moment integral 1 and integrated positive hinge 1/2.

ArithmeticTensorPrices was inspected on main and in pull requests 5447, 7134 and 7654. Their ownership paragraphs retain local/flexible/geometric prices in that roadmap; none owns the scored-price or Bose interfaces here. ArithmeticTensorPricesPartII owns joint placement convexity and translation. PlanarPricesInPositiveCharacteristic, pull request 7654, README lines 609–636, owns planar dual-test constructions and explicitly defers local-price definitions. PortfolioTheory's scope concerns investment portfolios and risk; no tensor-price construction is shared. There is no second copy of this roadmap on main, conflicting change to its folder, dropped cited supplier id or duplicate addition id in the supplied heads.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic, ArithmeticTensorPrices (main and pull requests 5447,7134,7654), and PortfolioTheory; local/flexible/geometric prices belong to ArithmeticTensorPrices, placement convexity and translation to ArithmeticTensorPricesPartII, and positive-characteristic planar dual-test constructions to PlanarPricesInPositiveCharacteristic. PortfolioTheory shares no object. The results-and-headings closest list was empty.

The dependency command returned:

```text
depcheck: 67 roadmaps, 242 edges, 0 problem(s)
```

The section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at ccb2323); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against 784cd2cc8ac9 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED defect was reported. Every Needs paragraph was read for supplier direction and for the hypotheses actually used. The four named additions are supplied units, not promises or conditional gaps. The remaining addition-index record identifies the Gaussian comparison owned here while its intended supplier remains open. `core = true` is appropriate for this number-theoretic and analytic roadmap.

### Downstream use

The three end interfaces tested are taken from the opening headlines and §§1.2,9.5,13.1, rather than from the names of later arithmetic consumers.

Downstream use: Gaussian first-intrinsic-volume formula, 5 clauses: finite nonempty set and intrinsic volume → SpectralPointsOfPlacedTensors §8.1 and §1.2; finite-dimensional containing subspace → native `Submodule` plus §1.2; Gaussian measure → `ProbabilityTheory.stdGaussian`; normalization → StandardDistributions §§10.4,12.1 and §1.2; orthogonal far-point limit → §1.2's dominated-convergence route. Both signatures elaborate with Borel structure on the containing subspace.

Downstream use: Bose hinge and homogeneous integrals, 6 clauses: radial density and measure → §9.1 and native `Measure.withDensity`; occupation domain → §9.1; permitted thresholds → §9.5(f); integrability → §9.3(d); measurable homogeneous function with bounded sphere restriction → §9.2 and MeanWidthAndCauchyFormulas §3.4; normalization and ln q → §9.5(f),(g),(h). The explicit Lean binders retain these distinctions, including q = 1 and the zero direction.

Downstream use: two-wire estimate, 8 clauses: finite nonempty rows and arbitrary field → §13.1; flag-off tariff and actual price laws → §§2.1,2.3; switch data → §§5.2,13.1; full-row volume limit → §§5.3,7.1; positive r and arbitrary placements/score → §13.1; Gaussian call → `ProbabilityTheory.gaussianReal`; uniform constant and density error → §§12.1,13.1; packet comparison → §§10.4,11.6,11.7. The Lean signature uses the actual switch and volume definitions and quantifies the constant before all parameters. R02 concerns the separate overgeneralized volume bullet; the switch itself has independent full rows.

### Fidelity to the filed text

All thirteen numbered sections of the filed text in board issue 40657 were compared, including statuses and supplier citations. The filed T1/T2 distinction remains in the Conventions and section statuses; the package does not claim that it built the external formalization. Previously corrected false boundary statements were checked against their findings instead of being restored.

| filed section, board issue 40657 | package location | comparison |
|---|---|---|
| §1 | §§1.1–1.4 | Reworded and split. Gaussian formula, all laws, cloud limit and constant-10 bounds remain. The wider ambient-space target and constant-4 derivation are additions. |
| §2 | §§2.1–2.5; ArithmeticTensorPrices addition §8.6 | Reworded; all six laws and both dictionaries remain. Empty-layout correction follows design F01; arbitrary-site extension retains the Euclidean case. Supplier's old insertion point is represented by its new appended unit. |
| §3 | §§3.1–3.3 | Reworded. Scores, boxes, expansions and scored norms remain; the tuple-carrier clarification preserves the expansion even at the empty carrier. |
| §4 | §§4.1–4.6 | Reworded. Clauses (a)–(l) remain with full-tariff convention; the limit statement (m) is added alongside them. Existing supplier cases are cited. |
| §5 | §§5.1–5.4 | Reworded. Generator, law, tiling and good-law data remain. Empty-row hub/volume corrections follow design F05. |
| §6 | §§6.1–6.2 | Corrected: package F01 for the initial obtainability premise in the shift/product rules. Other comparison clauses remain. |
| §7 | §§7.1–7.5; ArithmeticTensorPrices addition §8.7 | Departure R02: fullness omitted from boundedness. Previously corrected empty/singleton-row and countable-family exceptions follow design F02/F05; the rest of (a)–(l) remains. |
| §8 | §§8.1–8.2 | Reworded, with the established J > 0 and empty-row corrections. Products, wire, concatenation and partition bounds remain. |
| §9 | §§9.1–9.5; MeanWidthAndCauchyFormulas addition §3.4 | Reworded. All densities, occupations, scope cases, integrability, lens, hinge and homogeneous formulas remain. The filed PL case is expressly retained inside the Borel extension. General invariant integration is supplied under the appended id; RadonTransform §6.1 remains a contextual comparison. |
| §10 | §§10.1–10.4 | Reworded, with corrected countable-empty and multiplexing tag conditions. Matching, routes, all price laws and the derived GHZ/multiplexing formulas remain. |
| §11 | §§11.1–11.7 | Reworded. All definitions and five packet/root clauses remain; the general hinge-determination addition supplies the named uniqueness input. The strict top-pair correction follows design F06. |
| §12 | §12.1 | Same inequality, hypotheses, constant and route; contextual comparisons with AsymptoticExpansions §§5.2,5.9 retained. |
| §13 | §13.1 | Same formal-library estimate and universal quantifiers. The manuscript's stronger statement and different switch remain a comparison, not a substitute. |

The opening carries all three filed end goals. Their names follow the corresponding filed targets to TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions, RankAndOrderOfVanishingForRationalEllipticCurves, and TorsorPointsAndPairingIncrementsForTateShafarevichClasses. They are downstream context, not supplier edges or theorems claimed proved by this package.

Filed text: 13 sections compared; departures: R02.

### Wording, arrangement, research connection and scope

The fifteen sampled passages, eight further prose passages and the switch docstring were compared with the relevant source text. No copied expressive paragraph, proof narrative, example list, table or figure was identified. Shared formulas, short standard terms and formal declaration names are mathematical content or locators. The proposed Lean signatures have different names and local carrier presentations from the external library; no exact name/binder/statement reuse requiring a separate licence finding was established.

The README has 49 Locators paragraphs: 49 cite OAI26lib and 18 also cite OAI26RHE, giving 67 source attributions by that explicit counting convention. The manuscript's contents (OAI26RHE extraction lines 762–778) and its relevant subsections were read; its masks precede scored prices, whereas the package puts the score/volume prerequisites before the feature/mask construction. The formal collection's module organization and guide lean/docs/386.md were also read. Package Layer 4 extracts scored rules from modules importing the generator definitions, while the package's generator layer follows it; the analytic generalizations have their own supplier sections. Thus there is no one-to-one adoption of a source's section sequence. The principal mathematical chains are §§3.3→4.1–4.5→5.3→7.1, §§9.1→9.3/9.5→11.2–11.7, and §§10.4/11.7/12.1→13.1, as their Needs lines record.

Source independence: 24 passage groups compared with 2 sources, no copied expression identified; largest share OAI26lib, 49 of 67 source attributions in the 49 Locators paragraphs; source guide, module organization and OAI26RHE contents compared: the roadmap has its own organization.

Research link: OpenAI (2026), OAI26RHE §§3.10–3.11 and OAI26lib HeckeWeil/T and HeckeWeil/Prism, use scored prices, far-hub volumes and Bose integrals in their arithmetic tensor programme. The collection's guide lean/docs/386.md connects that programme to elliptic Riemann hypothesis, rank and Tate–Shafarevich claims. This records the sources' connection, not an independent verification of those later claims.

The field is mathematics: tensor geometry, convexity and measure integration. OAI26RHE identifies itself as an OpenAI preprint, and OAI26lib is a formal-code repository, not a refereed publication. Maintainers' decision 1 covers those source-carried headline targets and central notions. The sources identify OpenAI, not the submitting account, as author. The lowest-level carriers are already native to the pins. The remaining scope question is confined to the wider Borel homogeneous theorem and separable-Hilbert hinge determination, whose source counterparts opened here concern Site and, for the Bose homogeneous formula, PL functions.

Scope: POSSIBLY OUT OF SCOPE — Decision 1 covers the OpenAI tensor development and its unrefereed sources. The field and library fit are mathematical and supported by native Gaussian, sphere and characteristic-function APIs. The two general analytic extensions exceed the source statements opened here; no refereed source for their entire generality was verified. Their coverage by the decision remains a human question.

## Beyond the filed text

The package adds arbitrary-site price and scored-price formulations while retaining the Euclidean cases; the wider ambient-space Gaussian formula and explicit constant-4 estimates beside the filed constant-10 estimates; the box-limit statement; the Borel homogeneous extension and general Hilbert-space hinge theorem; and negative controls for empty carriers, the tariff flag, scalar scales and corrected boundaries. The archimedean dictionary and finite-dimensional invariant-integration target themselves were already requested in the filed text. No arithmetic-price existence theorem is added to this part.

## Not verifiable

- The external formal library was read as source text. Its entire import closure was not built or audited for admissions or additional axioms; a successful `sorry` elaboration of this package is not evidence that that external development is axiom-free.
- No independently verified refereed source covering the full generality of the two analytic extensions was established. Their stated routes and pinned inputs were checked; the scope decision is reserved below.
- Numerical substitutions do not certify every value of the density inequality or construct a Gaussian-width price on Site. The quantified claims were compared with their formal-source statements and the stated routes instead.

Automatic checks set aside as false positives: the reported missing ArithmeticTensorPrices §§8.6,8.7 and MeanWidthAndCauchyFormulas §3.4 are the supplied addition units; `Tariff.vecNorm` is declared in this package and appeared in the fresh signature output. The absent `Field K` binders on `pad`, `groupAlong` and `toBits` are unnecessary. No dependency or section-check failure was set aside.

## Source issues

- none

## For the human reviewers

- OAI26lib's homogeneous Bose formula is for PL functions on Site; its hinge uniqueness is on Site. The Borel and separable-Hilbert extensions in the additions exceed these statements. Decision 1's coverage of that generality remains unresolved.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "00af8b45ecbc4e20e0eb69c9cb0745ee94b9bdda", "job": "REV-PKG-ArithmeticTensorProductFormula~6", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-31"} -->
