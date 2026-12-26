<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46294#issuecomment-8091773949 -->
Review (codex) of b0e679d

Verdict: needs_changes

**Source independence:** 20 primary definition/statement/route passages compared with OAI26lib, plus seven manuscript-comparison passages checked against OAI26TSF (2 sources); no copied prose passage identified. OAI26lib has 22 of 22 primary target-locator paragraphs. Its module organisation and imports, and OAI26TSF's contents on printed p.15, were compared: marks feed dye masks, packet bounds feed wheels, and hearing/weaves feed the discount, while the dial is a separate branch. The layers do not reproduce a run of the manuscript's chapters. Formal formulas and forced hypotheses, rather than the source's expository prose, account for the common notation.

**Research link:** OpenAI (2026), OAI26TSF Theorem 15.1 and §8.2, connect these entropy, lattice-value and restriction-system tools to interpolation at retained places. OAI26BSD Proposition 3.43 connects that interpolation to the coefficient-field comparison. This line rests on those texts and the README's stated family goal; it does not certify the later arithmetic assemblies.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection carrying the ceiling, spin, dial and discount. It supplies the publication, personal-mathematics and fit exception for that source. The subject is mathematics, with finite counting and localisation at its Mathlib boundary. The verified source venue is OpenAI's unrefereed 2026 release, not a journal.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The opening discount bound subtracts lint instead of adding it.

   The headline in the Summary of `packages/InterpolationAtRetainedPlaces/design/README.md`, line 11, gives a stronger and false bound when it says “minus fee(v) − lint.” The route of §5.19, line 651, instead takes ρ(v) = fee(v) − lint, so the cost allowance is the naive cost **− fee(v) + lint**. This is also the expression in OAI26lib, `Rectangle/Mail/Price.lean`, discount, lines 108 and 131; lint_covers, lines 62–72, adds the allowance.

   The boundary instance is K = ℚ, one lane, p = 2, m = 1, n = 0, b = 2, and a stamp with band (1,2). Choose the identity message and pen, X the whole land, and the zero masked signal. All room orders are zero, so the canonical and separated berths are the whole space and fee(v) = 0; the four land inclusions hold. Atlases allow n = 0 (RestrictionSpacesOfStationsPartV §1.1), and order-zero lattices are the whole space (RestrictionSpacesOfStationsPartIV §4.16). The read has depth 2bn = 0 and cost increment 0, whereas the naive allowance is 0 and lint = 1. The opening formula reads 0 ≤ −1; §5.19 correctly gives 0 ≤ 1. Change the opening words to “minus (fee(v) − lint)” or write “− fee(v) + lint.” The body theorem and its filed form need no change.

2. **F02** (P2) The zero-mass Check is false for a negative volume bound.

   The second Check of §6.20, `packages/InterpolationAtRetainedPlaces/design/README.md`, line 733, claims infinitely many codes of volume at most x when a colour has mass zero. The x in clause (a) is an arbitrary real. Take the grid with one colour of mass zero, modulus 2 and one hidden repetition. There is one constant-colour code of each length, all of volume 0. At x = −1 the set of codes of volume at most x is empty, of cardinality 0; at x = 0 it contains one code of each natural length and is infinite. Grids permit zero masses (SimultaneousFeasibilityOfPrices §1.1(a), line 55), so this is an instance of the Check's setting.

   Replace the final words by “infinitely many of volume at most 0.” This retains the intended negative control for strict positivity and leaves the correctly stated positive-mass theorem unchanged. The plan's corresponding test, which only says there are infinitely many codes, does not itself assert the false bound.

3. **F03** (P2) Section 2.8 narrows the filed closure laws to finite coordinate sets.

   An implementer would supply less than the filed text requests. The opening of §2.8 in `packages/InterpolationAtRetainedPlaces/design/README.md`, line 274, assumes “I finite” for the definition of Small and all of clause (a); the target's hypotheses in `packages/InterpolationAtRetainedPlaces/design/plan.json`, line 352, do the same. In the filed text §8 (board issue 41808), I is unrestricted for Small, monotonicity, mapping, zero, addition and scalar repetition. Finiteness is introduced for the entropy bound and the cube. The source agrees: OAI26lib `Rectangle/Capacity.lean`, lines 18–65, has an arbitrary type I; `[Finite I]` first enters ent_le at line 67. No earlier repair records a correction authorising this narrowing.

   For example, with I = ℕ, A = ℤ and f(a)(i) = a, the point deck at 1 satisfies Small(f,1,d): each coordinate gives 1 ≤ 1. Adding two such point decks gives Small(f,2,d+d), each coordinate giving 2 ≤ 2. These are valid filed instances excluded by the new standing assumption. Remove “I finite” from the opening and the global plan hypothesis, and put it on the entropy assertion and clause (b). This restores the filed statement without extending the entropy estimate to infinite coordinates.

**Summary.** Changes are needed in three places: the opening discount bound subtracts the error allowance, the zero-mass Check omits a restriction on the volume bound, and §2.8 restricts filed closure laws to finite coordinate sets. The earlier coupon, rounding, provenance and citation-syntax findings are repaired; readable supplier texts also resolve the earlier availability objection, subject to the intake detail recorded below. There is one small correction about the planned Lean acceptance test and no format notes.

## C01 — The planned acceptance test still includes elementary ceiling API.

The Formal statements paragraph, `packages/InterpolationAtRetainedPlaces/design/README.md`, line 53, promises all of §2.7(a) in Suggested.lean. At least its two ceiling estimates are one-lemma applications: after unfolding side, the lower estimate is `Nat.le_ceil (Real.exp x)` and the upper estimate is `Nat.ceil_lt_add_one (Real.exp_pos x).le`. These declarations are in the pinned `Mathlib/Algebra/Order/Floor/Semiring.lean`, lines 179 and 357. They do not test the roadmap's finished mathematics.

Delete those sorried API statements from the planned Suggested.lean; keep the definitions needed by the counting targets and keep the facts in the README, citing these library declarations. This is a reading-based padding check: the design has no Lean file to elaborate or edit.

## Verified sound

Read the six layers, all 22 targets and 53 plan tests, the supplier contracts, the filed specification's 21 numbered sections, the previous review and repair, and the source manifest. The plan's pins agree with the supplied manifest: Mathlib `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and Tau Ceti `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`. There are no planned supplier additions (`gaps` is empty). No computational algorithm, restriction to favourable primes, copied source passage, machine path, sorry'd data or set_option was found in the design. No main-branch copy of this roadmap was found.

### Earlier findings and repairs

| Earlier remark | Disposition and passage checked | Evidence |
| --- | --- | --- |
| F01, supplier availability | Repaired as an availability objection; the repair's “not actionable” disposition is not re-raised. The unchanged contracts say “§1.3: coeff and act, coord_L, the surcharge” and “§2.4: length categories at a scale.” | RestrictionSpacesOfStationsPartII is now readable at pull request 9230; §§1.1 and 1.3 state the used interfaces. The three HyperfiniteLengthCategories designs are readable on the board, with the cited units listed below. The submitted SimultaneousArithmeticRealization design at board commit `0a2018a` supplies §§2.8, 3.12, 3.13 and 3.15. That is evidence of an owner and text, not a claim that the latter is already on main or in the merge order. |
| F02, coupon binders | Repaired. §5.22, line 667, chooses “reals ρ_i, one for each cell i” and says “the endpoints a_i, b_i stay those of the cell.” | Fixed cell (1,2) and value 0 give weighted value 0; the endpoint-tied value 1 is inadmissible at zero digits. The plan, route step 6 and zero-digit Check use the same independent values. |
| F03, ceiling at the last endpoint | Repaired. §5.22, line 690, records “the depths are (9, 11, 13, 17, 20)” and “≈ 2.562739.” | Recomputed contributions are 0.532597783, 0.522546904, 0.495737412, 0.520394878 and 0.491461879. Their sum is 2.562738857; using 21 instead adds 0.024573094. |
| F04, filed rebates citations | Repaired. §5.16 cites “PressureLawsAndTaggedPacketsPartIV §3.7 (the pane and probe data of its route)”; §5.19 cites it for “the coupon bound of its route.” | Read pull request 8422, `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`, §3.7, route steps 2–3, lines 336–337. The restored supplier entry, line 831 here, accurately distinguishes the intermediate interfaces from Rebates. |
| F05, bare supplier identifiers | Repaired differently. The Layer 4 Dependencies now uses “HyperfiniteLengthCategoriesPartIII §§2.4, 3.10, 3.12 and 3.13”; Layer 6 uses “SimultaneousArithmeticRealization §§2.8, 3.12, 3.13 and 3.15.” | The Needs lines explicitly direct readers to these per-section lists. The old bare-id ambiguity is absent. These board dependencies were resolved manually, rather than inferred from the zero-finding gate output. |
| C01, common-denominator padding | Repaired. The Formal statements paragraph says “the Lean file does not restate them.” | Both exact Mathlib declarations were reopened at the pin. |
| C02, locator spelling | Repaired. The §1.2 locator and plan use “exists_recast₂.” | OAI26lib `Frost/Shade.lean`, line 55, has that spelling. |

The changed coupon definition, price route, zero-digit Check, depth computation, restored supplier citations and dependency paragraphs were reviewed again. The same patterns were searched elsewhere: endpoint and value parameters remain distinct in fee(v), exact ceilings were checked at the other endpoint examples, and the signed supplier lists retain their roadmap names. The remaining padding pattern in the planned acceptance test is C01 above.

### Computed adversarial checks

These are separating instances and consistency computations, not substitutes for the general proofs. The table covers all 15 seeded targets, all four opening headlines and every finding. Unchanged calculations supported by numerical rows in the earlier review were checked against the present formulas; the new boundary instances are explicit below.

| Statement | Instances tried | Values computed on the two sides | Result / change |
| --- | --- | --- | --- |
| 1.1 mark | zero group; nowhere predicate | every map = 0, hence every mark is true; nowhere(0) = false versus the required true | Zero and vanishing laws distinguish the false model. |
| 1.2 clearing and independence | f = (1/2,1/3), clearings 6 and 12 over ℚ | cleared vectors (3,2) and (6,4); 12(3,2) = 6(6,4) = (36,24) | The cross-multiplication and dye cancellation agree. |
| 1.3 orders and saturation | thicknesses .3 and .2, n = 5,3,0; scalar 0 excluded | orders (2,1), (1,1), (0,0); order-zero ideal power = whole ring; 0f = 0 regardless of f | Correct monotonicity and necessary nonzero multiplier. |
| 1.4 mask and row convention | one lane A=1,u=2,v=5; A₁₂=1,u=(0,1),v=0 | mask = 3 = v−u; second example mask = (−1,0), while the transposed matrix gives (0,0) | Sign and input-lane-2 to output-lane-1 convention agree with the Check. |
| 2.5 packet operations | entropy 3, slice by zero/id; meld entropies 2 and 3 | kernel entropies 3−0=3 and 3−3=0; product entropy 2+3=5 | Consistent with reveal and merge laws. |
| 2.6 columns/load | empty I; diagonal push with ent y=2 | empty inequality 0≤0; diagonal ent=2≤2+2=4, mean=1≤2 | Selected-column conclusion explicitly needs nonempty I. |
| 2.7 box counting | x=0,1,2,2.5; X(1)²; x=−10 | sides 1,3,8,13; log 9=2 log 3=2.197224577; log side(−10)=0>−9 | Counting is sharp; x≥0 is needed for the stated coarse log bound. |
| 2.8 small sums and cube | w=z=3; one coordinate,w=1 | 2e³=40.171074≤e⁴=54.598150; cube support {0,1,2}, log 3=1.098612≥1 | Finite entropy calculation holds. |
| 2.8 closure laws | I=ℕ, f(a)(i)=a, d=point(1) | at every i, abs(f(1)(i))=1≤1 and abs(f(2)(i))=2≤2 | Valid filed infinite-index instances are omitted: R03. |
| 2.9 profiles and ceiling | D=2; bands (1,1.5),(1.5,2); thicknesses .5,1; n=4 | orders 2,4; weighted profile length 2 log 1.5+4 log(4/3)=1.961658506=nΣtℓ; breadth=6≤2(4+1)=10 | Weight 1/D cancels the two colours; empty profile has length and breadth 0. |
| 2.10 masked cap and coat | n=2, band (1,2), thickness=b=u=v=o=1 | max(0,1−2 log2)=0; mcap=4+100 log12=252.490664979; zero-signal entropy=0 | Enlarged-width and positive-log arguments agree. |
| 2.11 granules | m=3,b=2, pairs (7,1),(10,1); m=0 | modulus ceil(e²/3)=3; chunks (2,0) at distance 6<e²; chunks (0,0) at distance 9>e²; division by 0 gives chunk 0 | Separation needs m>0 and the distance hypothesis. At w=g=0, log side=0≤1. |
| 3.12 radius and load | ℚ(i), basis (1,i), B=0; three blocks, two lanes, ht=12 | radius estimate 20; basis tiling radius 3 and r≤4; ht/blocks=12/3=4=2·12/6 | Correct basis and per-block normalisations. |
| 3.13 spin | D=2,L=1,m=1,ℓ=log2,g=1,u=v=0,w=10; rod width −1 | lower bound 2(20−log2−2/e)=37.142187874; at width −1 the fresh box has one point, entropy 0≥−C | Arbitrary real rod widths are consistent; positive pad width remains explicit. |
| 3.14 twist | ℚ,A=1/2,d=2,p₁=1,p₂=−1 | twist=−3=2(−1−1/2); flare=12.693147; exp(flare−4)=5961.915974>3; denominator 1 fails | Direction and positive denominator agree. |
| 4.15 dial | X=one-dimensional fore ⊕ one-dimensional aft | dial=diag(1,0), rank=1=dim fore; endpoint projectors 0,id have ranks 0,2; log1.5+log(4/3)=log2 | Increasing convention and additive fine lengths agree. |
| 5.16 hearing and blends | k_D=0; constant payload 4, coefficients 2,3 | pane ideal=R, dual=R^N, allowed value ρ≤0; blend=2·4+3·4=20=(2+3)4 | Unit-ideal and coefficient conventions agree. For eμ=.2 and band (1,1.5), thresholds are t≤.133333 and t≥.2. |
| 5.17 posted tags | room order 0; K=ℚ | every branch power=1, ghost=F, divisibility automatic; single-colour product equals its factor | Order-zero Check holds. |
| 5.18 weave/value | room order 0, g_X^L⊆Θ | Θ=F^L, weave=T^I, len(weave,T^I)=0=len(Θ,sep^L) | Whole-space boundary agrees with the length convention. |
| 5.19 allowance | D=2,L=m=b=n=1,p=2 | naive=5.545177444, lint=3.511474544; corrected upper allowance=9.056651989−fee | The body adds lint. |
| Opening discount | K=ℚ,L=m=1,p=2,n=0,b=2,X=whole land, zero signal | actual increment=0; fee=0, naive=0, lint=1; printed bound −1, correct bound +1 | R01. |
| 5.22 coupon | p=2,N=1,cell (1,2),k_D=0,value 0 | (1−1/2)·0=0; endpoint-tied value 1 would require 1≤0 | Earlier F02 repaired, with a separating Check. |
| 5.22 price/depth | p=2,N=10,h=1,μ=.01 | depth sum .720167335≤.752896754; 10 err=.717734625≤.742896754 | Last depth is exactly 200. |
| 5.22 repaired depth sum | p=3,N=5,h=2,μ=.3 | depths 9,11,13,17,20; sum 2.562738857≤3.037150637; changing last depth to 21 gives 2.587311951 | Earlier F03 repaired. |
| 6.20 codes and dyadic roll | masses 1/2,1/3,x=1; bits=0 | counts by length 1+2+4+1=8, n≤6; roll size 2; for values 3,5, 2·mean=8=3+5 | Finiteness and fairness Checks agree. |
| 6.20 zero-mass Check | one colour of mass 0, x=−1 and 0 | every code has volume 0; count below −1 is 0, count at most 0 is infinite | R02. |
| 6.21 product ores | empty family; two fine factors of dimensions 2,3 | empty count/cap/dimension=0; sum capacities and product dimension both 2+3=5 | Product, rather than intersection, normalisation agrees. |

### Sources and statement support

All 15 seeded targets were checked at the formal source declarations, including their standing hypotheses; there is no author-labelled unverified locator in the design or plan. The locators below are in OAI26lib at commit `25d68c071b4859f800ddbe07a3d51f37830104d2`. Paths starting Frost or Rectangle are under `lean/OAI/NumberTheory/RankCircuits`; Flux is under `lean/OAI/NumberTheory/EllipticRank`. These are signature and proof-route inspections, not a rebuilt certification of the external development.

| Target | Source opened | Hypotheses and result checked |
| --- | --- | --- |
| 1.1 | Frost/Mark.lean: Mark, accepts, neg, add, of_sub, sum, pull, all, both, Stronger | Abelian values; differences, carries, vanish and zero; finite sums use a finite set. |
| 1.2 | Frost/Shade.lean: Clears, exists_recast, exists_recast₂, pass_iff, shade, shade_iff | Finite alphabets for clearing; both denominators nonzero; dye invariance gives independence. |
| 1.3 | W/Tag.lean: tag_mul_cancel; Frost/Crayon.lean: entry, hue, hue_mono | Galois and PrismAPI in scope; nonzero integral scalar; order and band inclusion point in the stated direction. Primed clauses use the cited proof of PrismAPI. |
| 1.4 | Frost/Crayon.lean: palette, spray, act, maskMap, act_palette, dyeMask_vanish | Matrix rows, v−Au sign, matching shades on nonzero entries, and vanishing first input agree. |
| 2.7 | Rectangle/Tin.lean: side, X, In, mod_inj, log_card, log_card_le | Real widths, positive natural side, finite nonempty alphabet for counting, x≥0 for the coarse estimate. |
| 2.8 | Rectangle/Capacity.lean: Small, mono, map, of_map, add, nsmul, ent_le, cube | General I in closure laws, finite I in ent_le and cube: R03. Good flow supplies the fresh finite packet. |
| 2.9 | Frost/Ceiling.lean: Trim, profiles, ell_profiles, breadth_profiles, ceiling | Galois, Harvest, ordered bands, thickness bound and w≥0; constants C and 100 agree. |
| 2.10 | Frost/Coat.lean: Fits, Bounds, cap, masked_cap, coat | Grading, Harvest and the stated prism assumptions; enlarged widths nonnegative, M+1≤exp d. |
| 2.11 | Frost/Granule.lean: chunk, sep, log_fine, chunk_cost, exact_seq | Positive modulus only for separation; entropy clause still handles modulus 0; uniform incremental bound is for every test t. |
| 3.12 | Frost/Swatch.lean: mono_paint, all_paint, align, direct_load; Analytic/Box.lean: rad_bound | rad_bound needs B≥0; nonzero order, g≥1, separate width thresholds 10 and 0, finite nonempty blocks. |
| 3.13 | Frost/Spin.lean: Wheel, Ready, rod_block, spin | Jointly determining rods/pads, nonempty lanes, order>0, w≥10, g≥1; u and v arbitrary reals. |
| 5.16 | Rectangle/Probe/{Blend,HueLink,Reel,Salvage}.lean; Local/Dual.lean | Reach supplies the pane floor in hearing; double dual applies above the floor; two intercept inequalities have different endpoints. |
| 5.18 | Rectangle/Mail/{Braid,Salvo}.lean: weave_cost, weave_floor, Letter.value | Ghost inclusion for the length identity; integral message, image of canonical lattice, and both annihilator inclusions for value. No extra Galois hypothesis is inserted here. |
| 5.22 | Rectangle/Probe/Value.lean: Value, Mesh.Coupon, Mesh.price; Mesh, Scan and Depth | Separate coefficient and setup fields; independent cell values; h≥0; flow laws and Probing. Mesh N>0 and μ>0 justify the denominators. |
| 6.20 | Flux/{Rich,Broad,BroadGate}.lean: RichAt, Rich, finite codes, Line, Broad, rich, Cast.rich | Finite colours and positive masses for code finiteness; finite U for lines; broad script and Meets for richness. |

Additional fresh comparisons covered Frost/Packet, Shard, Twist and Dial and Rectangle/Mail/Price. In particular, the lit-cell assertion in §5.19 is supported: activity means a whole scaled closed cell lies strictly inside the band (RestrictionSpacesOfStationsPartV §1.3), and §3.10 identifies the room shift with that lap when s.b≤b. Merely knowing the upper endpoint lies inside would not have sufficed; the cited definition supplies both endpoints.

Read OAI26TSF Definition 8.12, printed p.172; the estimate preceding Definition 8.14 and that definition, p.173; Example 8.15 and Definition 8.16, p.174; Theorem 8.19, p.175; and Definition 8.20, p.176. They support the explicitly labelled comparisons, not a replacement of the formal statements: integer side versus ceiling side, sector-normalised versus unnormalised entropy, and integral cokernel length versus the mesh sum remain distinguished. The positive-part bound is specifically the third case of Theorem 8.19. Theorem 15.1 and Definition 15.2, p.399, support the family's stated interpolation goal. The OAI26BSD scope locators Definition 3.28, p.50; Definition 3.32, p.52; Definition 3.42 and Proposition 3.43, p.63; and Definition 3.44, p.68, were also opened. Their numbered statements match the advertised subjects. All three cited works have one manifest entry; no new source or manifest edit was needed.

### Suppliers, ownership and the pins

The direct providers were resolved by reading their statements, not just their headings. The comparison-only references also resolve: EntropyAndSourceCoding §1.1 on main states joint-label submodularity, and OperatorTheory/UnboundedOperators §1.5 states spectral families of orthogonal projections. Neither supplies the arithmetic flow or wise-system carrier. This inventory groups repeated uses of the same interface. Open-roadmap numbers identify the reviewed versions; citations in the design itself use names and sections.

| Provider inspected | Sections and what they supply |
| --- | --- |
| PressureLawsAndTaggedPackets, pull request 7656 | §§1.3–1.10: signal models, branches, worlds, tests, flows, desks, batches; §§2.1–2.3, 2.5, 2.6, 2.12: WAPI, Probing, Grading, Laws, Harvest and Packets. |
| PressureLawsAndTaggedPacketsPartIII, pull request 8415 | §§3.7, 3.8 and 4.9: prism statement, its proof, branch divisibility and WAPI. |
| PressureLawsAndTaggedPacketsPartIV, pull request 8422 | §§1.1, 3.7 and 4.8: flow estimates, the rebates route and basis tilings. |
| PressureLawsAndTaggedPacketsPartV, pull request 8425 | §§1.1–1.2: decks, supports and flow-entropy laws. |
| PressureLawsAndTaggedPacketsPartXI, pull request 8338 | §§1.1–1.3: tag rules, reveals/pairs and batch copies/spreads. |
| RestrictionSpacesOfStations, pull request 9131 | §§1.1, 1.4, 1.6, 1.7: matrix sizes, kits, stamps, station parameters; §§3.11–3.12: radial views and ranks; §§4.14–4.16: kernels, quotes and under. |
| RestrictionSpacesOfStationsPartII, pull request 9230 | §1.1, lines 52–73: live slots and downward closure; §1.3, lines 112–130: coeff/act, coord_L and surcharge. |
| RestrictionSpacesOfStationsPartIV, pull request 9137 | §§1.1, 1.4, 1.5, 2.6, 2.7, 2.9, 3.10, 3.12, 4.15–4.17: relative lengths, localisation, congruences, canonical/fork/crate lattices, stitching, separated lattices, lanes, cabins and letters. |
| RestrictionSpacesOfStationsPartV, pull request 9182 | §§1.1, 1.2, 1.6, 2.7, 2.8, 3.10, 3.16: meshes/panes/scanners, lands, req, pens, winds, rooms/berths and Note. |
| SimultaneousArithmeticRealizationPartII, pull request 8905 | §§1.1–1.2: budgets, packet carriers, good flows, entropy preorder and independent products. |
| SimultaneousFeasibilityOfPrices, pull request 8975 | §§1.1, 1.4–1.7: finite-colour grids, codes, bundles/products, scales, rolls, coupons, palettes, extras and rkey. |
| GlobalAndLocalRegisters, pull request 9167 | §§2.5, 3.7–3.9, 5.13: inputs, many, projections, Ore, capacity, fineness and mills; the mill's clause (v) supplies the image and dimension comparisons. |
| HyperfiniteLengthCategories, board design | §§4.9–4.12, starting at lines 382, 423, 442 and 475 of `packages/HyperfiniteLengthCategories/design/README.md`: laws, internal legality, closure and packing. |
| HyperfiniteLengthCategoriesPartII, board design | §§1.2, 1.4, 2.6, 2.7, 4.12, starting at lines 697, 765, 883, 955 and 1304: scales, mids, residue field, small types and residue sums. |
| HyperfiniteLengthCategoriesPartIII, board design | §§2.4, 2.7, 3.10, 3.12, 3.13, 4.15, 4.17, starting at lines 191, 278, 414, 463, 498, 580 and 644: length categories, dimension detection, products, maps/rank-nullity, inverses and hyperfinite-product dimensions. |
| SimultaneousArithmeticRealization, submitted board design at `0a2018a` | `packages/SimultaneousArithmeticRealization/design/README.md`, §§2.8, 3.12, 3.13, 3.15, starting at lines 299, 415, 444 and 503: positive stage masses, demands/scripts, casts/Meets/Direct and extra. The winner inequality supplies the last step of §6.20(d). |

The board-provider qualification is material: it resolves the earlier assertion that no readable owning text exists, but does not assert that those designs have already become main-branch APIs. The absence of a main/open copy of the base SimultaneousArithmeticRealization remains an intake matter under the earlier repair's settled disposition; no substitute construction is planned here.

Pinned declarations reopened include:

- `IsLocalization.exist_integer_multiples_of_finite`, `Mathlib/RingTheory/Localization/Integer.lean:105`, for a finite indexed family in a localisation.
- `exists_integral_multiples`, `Mathlib/RingTheory/DedekindDomain/IntegralClosure.lean:115`, with the domain and algebraic-extension context.
- `Ideal.absNorm_mem`, `Mathlib/RingTheory/Ideal/Norm/AbsNorm.lean:361`.
- `IsGalois.card_aut_eq_finrank`, `Mathlib/FieldTheory/Galois/Basic.lean:106`, with finite dimension and Galois assumptions.
- `NumberField.Embeddings.card`, `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61`, with algebraically closed target; the use here is the complex embeddings.
- `Nat.le_ceil` and `Nat.ceil_lt_add_one`, `Mathlib/Algebra/Order/Floor/Semiring.lean:179` and `:357`; `Real.log_le_sub_one_of_pos`, `Mathlib/Analysis/SpecialFunctions/Log/Basic.lean:309`, requiring a positive argument.
- `Algebra.TensorProduct.basis`, `Mathlib/RingTheory/TensorProduct/Free.lean:65`, the scalar-extension basis, with its actual ring, algebra and module binders.
- The imported integer divisibility lemma is used with the advertised signature in `Mathlib/Data/Int/Basic.lean:79` and `:84`; these are uses of the core declaration, not its definition.

Object searches covered common denominators, mesh coupons, wise restriction systems, product ores and the specialised setup/prism carriers, using the roadmap search and the pinned Mathlib/Tau Ceti trees. Generic finite sums, localisation and tensor bases are library inputs. The arithmetic desk, flow, prism and scaled-length-category interfaces are not declarations of the pinned libraries; no alternate names for them were found by the object searches. Every backticked mathematical identifier in this design is a library name, not a proposed declaration of its own. The section-heading code span in Conventions is not an identifier.

The closest-roadmap scope paragraphs were read at their supplied heads. In particular, `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`, line 585, excludes separately stated intermediate mesh/pane/coupon targets even though its §3.7 uses them inside the proof route. Thus §5.22's explicit intermediate theorem is not a second plan of Rebates. The product-ore comparison is a transfer of the same bundle operation to a different catalog, with no mutual dependency. No shared-id conflict, dropped cited id, open-only revision dependency, or competing head changing this roadmap was established.

Overlap check: read RestrictionSpacesOfStations (pull request 9131), RestrictionSpacesOfStationsPartV (9182), RestrictionSpacesOfStationsPartVI (9166), PressureLawsAndTaggedPacketsPartIV (8422), GlobalAndLocalRegisters (9167); kits/stamps/radial views belong to RestrictionSpacesOfStations, meshes/panes/scanners/lands/berths to its PartV, fair-boat dyes to its PartVI, flow calculus and Rebates to PressureLawsAndTaggedPacketsPartIV, and registers/Ore/mills to GlobalAndLocalRegisters. Desk marks, dials of wise systems, mesh-coupon price and the specialised ore product are the present targets. The closest-main and results/headings lists contain no additional roadmaps.

The prescribed dependency check returned:

    candidate: InterpolationAtRetainedPlaces is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartV (the intake inserts it when its design is accepted)
    depcheck: 154 roadmaps, 812 edges, 0 problem(s)

The prescribed section check returned:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at 7c69287)
    sections: 0 finding(s) against 3c5c0564d90c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither output contains UPWARD or CYCLE. The design has no supplier addition to apply or review. The manual board-provider checks above are necessary because the section checker does not resolve those indirect Needs references.

### Acceptance-test plan and downstream use

The Summary's four headlines are the entropy ceiling, spin, discount and dial. The Formal statements paragraph identifies all four as not statable at the pins because their actual carriers are supplied by the roadmap family. It also names the coat, value, coupon price and product ores. It proposes native-carrier statements for box counting, granules and bounded-volume code finiteness; apart from C01, it does not substitute arbitrary predicates for the absent carriers. A board roadmap's proposed carrier is not a pinned import. No Suggested.lean exists in this design, so there is no build result, no theorem-by-theorem executed tactic probe and no elaborated-binder inspection to report.

For the downstream-use check I took the ceiling, spin and discount from the Summary and the tools explicitly promised to InterpolationAtRetainedPlacesPartII. The dial was separately checked against its source and the scaled-length-category providers above.

Downstream use: entropy ceiling, 6 clauses: number field/Galois and degree normalisation → pinned automorphism count; kit and coordinates → RestrictionSpacesOfStations §1.4 and its PartII §1.3; finite ordered stamps and their orders → §1.3 here and RestrictionSpacesOfStations §1.6; trimmed signal → §2.9 definition; Harvest → PressureLawsAndTaggedPackets §2.6; bound with maximum and slush → §2.9(b).

Downstream use: spin, 6 clauses: flow with Grading and Packets → PressureLawsAndTaggedPackets §§2.3 and 2.12; nonempty lanes and positive order → §3.13 hypotheses; arbitrary real rod widths → §3.13(a); tagged pad batches and common blocks → §3.12(b)–(c); joint signal and acceptance → §3.13 Wheel/Ready; entropy and duty bounds → §3.13(b).

Downstream use: discount, 7 clauses: atlas at every prime, allowing level zero → RestrictionSpacesOfStationsPartV §1.1; integral message and Note → its §3.16 and PartIV §4.17; land and four inclusions → §§1.2, 2.7, 2.8 and 3.10 of PartV; masked input → §5.19 definition; lattice value → §5.18(b); weighted coupon price → §5.22 with Probing and flow laws from PressureLawsAndTaggedPackets; per-embedding error allowance and quantified incremental cost → §5.19, with the Summary sign corrected by R01.

### Filed text

Compared the numbered sections of the filed text, board issue 41808, with their definitions, theorem clauses, statuses and owner citations. “Reworded” below includes disambiguating names, not changing the object. The added primed clauses retain the original PrismAPI-conditional clauses beside them. The restored rebates citations follow the same supplier text to its present numbering. The filed common-denominator facts are carried by the named Mathlib declarations; the prohibited LinearFormsInLogarithms supplier is not reinstated.

| Filed section | Design section | Disposition |
| --- | --- | --- |
| §1 Marks | 1.1 | Reworded; laws, acceptance and closure retained. |
| §2 Shades and clearing | 1.2 | Reworded; clearing existence cited through its Mathlib owner; independence retained. |
| §3 Saturation/tag dye | 1.3 | Reworded; original conditional clauses retained. |
| §4 Palettes/crayons/mask | 1.4 | Reworded; wire terminology distinguishes the unrelated palettes. |
| §5 Packet operations | 2.5 | Same mathematical clauses and Grading hypothesis. |
| §6 Columns/sinks/loads | 2.6 | Same; Shannon comparison remains comparison only. |
| §7 Integer boxes | 2.7 | Same hypotheses and constants; library ceiling facts retained in prose. |
| §8 Small decks/cubes | 2.8 | NOT CARRIED in full generality: R03, finite I imposed on closure laws. |
| §9 Entropy ceiling | 2.9 | Same hypotheses, constants, comparison and status. |
| §10 Masked cap/coat | 2.10 | Reworded; cap renamed mcap, conditional originals retained. |
| §11 Granules/exact sequences | 2.11 | Same, including m>0 only for separation and the all-tests incremental hypothesis. |
| §12 Swatches | 3.12 | Reworded; both width regimes, per-colour/all-colour statements and direct load retained. |
| §13 Spin | 3.13 | Same readiness statement, arbitrary u,v and original prism hypothesis. |
| §14 Denominators/twists | 3.14 | Reworded; existence cited through Mathlib, twist and flare retained. |
| §15 Wise systems/dial | 4.15 | Same algebraic radial-view and rank clauses. |
| §16 Hearing/blends | 5.16 | Reworded; coefficient module, Reach and spot disambiguate names; filed rebates provenance restored. |
| §17 Posted/dispatch | 5.17 | Reworded; denominator and pane depth separated. |
| §18 Weaves/value | 5.18 | Reworded; Θ for the submodule, same inclusions and length identity. |
| §19 Discount | 5.19 | Same theorem and allowance; rebates provenance restored. R01 concerns the added opening summary, not this carried theorem. |
| §20 Rich/broad | 6.20 | Same statements and statuses; R02 concerns an added Check. |
| §21 Pools/ores | 6.21 | Reworded; yield for the image zone, same legality, product and dimension statements. |

Filed text: 21 sections compared; departures: R03.

### Beyond the filed text

The additions are the explanatory overview and ownership distinctions, worked Checks, the explicit mesh-coupon price target §5.22, primed forms discharging PrismAPI through its supplier's theorem, and the planned native-carrier acceptance tests. The coupon addition states the intermediate bound of the filed rebates route and preserves that citation. R01 and R02 concern added explanatory material; they do not license weakening a filed theorem.

Source independence: 20 primary definition/statement/route passages compared with OAI26lib, plus seven manuscript-comparison passages checked against OAI26TSF (2 sources); no copied prose passage identified. OAI26lib has 22 of 22 primary target-locator paragraphs. Its module organisation and imports, and OAI26TSF's contents on printed p.15, were compared: marks feed dye masks, packet bounds feed wheels, and hearing/weaves feed the discount, while the dial is a separate branch. The layers do not reproduce a run of the manuscript's chapters. Formal formulas and forced hypotheses, rather than the source's expository prose, account for the common notation.

Research link: OpenAI (2026), OAI26TSF Theorem 15.1 and §8.2, connect these entropy, lattice-value and restriction-system tools to interpolation at retained places. OAI26BSD Proposition 3.43 connects that interpolation to the coefficient-field comparison. This line rests on those texts and the README's stated family goal; it does not certify the later arithmetic assemblies.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI formal collection carrying the ceiling, spin, dial and discount. It supplies the publication, personal-mathematics and fit exception for that source. The subject is mathematics, with finite counting and localisation at its Mathlib boundary. The verified source venue is OpenAI's unrefereed 2026 release, not a journal.

## Not verifiable

- Lean elaboration is **not available (this lane does not elaborate; say so in the report)**. No Lean build, executed one-tactic probe or `#check @name` inspection was run. There is no Suggested.lean in the design.
- The current main/open-content state does not provide the base SimultaneousArithmeticRealization; the used statements were read in its recorded submitted board design at `0a2018a`. Selection and incorporation of that head are not certified here. The three HyperfiniteLengthCategories suppliers were read as board designs, not as merged library APIs.
- The scope-only references to ObstructionToMixingPartIII §6.21 and GlobalAndLocalRegistersPartV §6.16 could be compared with their filed board texts but not resolved to current design README heads in the supplied checkout. They are not Needs edges or inputs to this part's theorems. No claim of absence of their mathematical constructions is made.
- The external formal development was inspected as source, not rebuilt; this review does not certify its entire imports or the eventual zeros, rank or finiteness assemblies.

Automatic checks set aside as false positives: the unresolved-name leads for HyperfiniteLengthCategories §§4.9, HyperfiniteLengthCategoriesPartII §2.6 and HyperfiniteLengthCategoriesPartIII §2.4 were resolved in the readable board designs. The SimultaneousArithmeticRealization §2.8 lead was resolved only at the recorded board head, with the limitation above. No nonzero result of either prescribed gate was suppressed.

## Source issues

- none

## For the human reviewers

- SimultaneousArithmeticRealization's submitted design at `0a2018a` supplies the cited sections, but the inspected merge order has no base-roadmap entry. Its competing submitted heads and placement remain an intake decision; this review does not choose between them.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b0e679d19c312d8c0cef2f5a0646ea54e4f754fe", "job": "REV-DESIGN-InterpolationAtRetainedPlaces~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
