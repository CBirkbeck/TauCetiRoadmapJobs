<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46343#issuecomment-8092153530 -->
Review (codex) of f589797

Verdict: needs_changes

**Source independence:** 20 passages compared with 3 sources; no protected prose or example-list reuse found. Counting once per numbered design section per cited work, the largest share is OAI26lib, 27 of 33 section–source links; OAI26TSF has 5 and OAI26BSD 1. OAI26lib's module arrangement and OAI26TSF's contents were compared: the organization is dependency-driven, not a transcription of their contents.

**Research link:** The hot realization and conditional performance connect to OpenAI (2026), OAI26TSF Theorem 15.1, interpolation at retained places, and its use in the arithmetic-square program. The README identifies subsequent applications to elliptic L-function zeros and ranks and Tate–Shafarevich finiteness; the source theorem supports the interpolation connection.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the unrefereed openai/math sources carrying these headlines. Soundings, Deadweight, CastOff and Perform were read. The field is number theory; the interpolation connection is OAI26TSF Theorem 15.1. Native filter and measure interfaces provide contact with Mathlib; the custom carriers come through named suppliers.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) The widening rule in 4.21(a) loses the on-flag case of the filed statement

   An implementer needs the rule that membership outside the flag suffices, including when the chip actually belongs to the flag. In 4.21(a), line 666 of `packages/InterpolationAtRetainedPlacesPartV/design/README.md`, “a vector in X whose chip is off f” asks for both membership in X and exclusion from f. The filed §21(a), board issue 41812, instead asks for membership in X **whenever** the chip is off f. This is an implication, not a conjunction. OAI26lib, Amb/Lighthouse/Shallows.lean, `holds_widen`, extraction lines 57–63, has precisely the implication as its hypothesis.

   Take one chip c in f, X_c = 0 and u = 1 in a nonzero coefficient field. The filed premise `(c ∉ f → u ∈ X_c)` is true, and u belongs to widen(X,f)_c = ⊤. The design's premise is false, so its new clause supplies nothing in this case; its other clause X ≤ widen supplies only 0. Restore the sentence as: “If c ∉ f implies u ∈ X_c, then u ∈ widen(X,f)_c.” This is the smallest repair, follows from the existing definition, and recovers the case used when passing from sonar to deep in 4.22(a). The current weakened assertion is true, but it is a departure from the filed statement.

2. **F02** (P2) Six required suppliers are represented only by filed specifications, so the design has no permitted supply for their prerequisites

   The route to the performance cannot yet be scheduled from the suppliers this design names. The Conventions, line 30, explicitly say that InterpolationAtRetainedPlaces, its Parts II–IV, SimultaneousArithmeticRealization and ObstructionToMixingPartIII use “the ids their texts are expected to carry, not ids of an accepted text.” Their package folders contain filed specifications and target material but no design or package README. None has a roadmap on main or in the supplied open heads, and none is in `merge-order/ORDER.txt`. I checked the package index and the six folders as well as resolving each name through the roadmap service. These are existing filings, not nonexistent mathematical subjects; they are nevertheless not among the permitted suppliers at these heads.

   The missing supply is substantive. For example, 5.27's Needs, line 871, consumes the premiere theorem of InterpolationAtRetainedPlacesPartIII §3.12, the sections and guard of Part IV §§2.11 and 5.26, Audience/Hospitality/Uniform from SimultaneousArithmeticRealization §§3.15, 4.16 and 4.17, and the obstruction goal from ObstructionToMixingPartIII §6.21. The plan lists 44 section contracts across these six suppliers, with `gaps: []`. The filed specifications describe those contracts, but no current eligible supplier section supplies them. A source declaration is not a substitute for that ownership and supply edge.

   Complete the existing supplier designs and put the suppliers before this roadmap, then resolve these contracts to their actual section IDs. Keep the filed owners and do not duplicate their plans here. If ownership is instead moved, the design must explicitly plan that move and the necessary statements; merely labelling IDs “expected” does not supply them. This is not a request to write a design-stage supplier addition now, nor a finding that this candidate itself is absent from the merge order. Both automatic checks pass because the six filed-only suppliers are outside the set of roadmap texts they resolve; their output below does not certify these contracts.

3. **F03** (P2) The quantifier Check assumes that an internal soundstage constant is the image of a real number

   The Check on the order of quantifiers, README line 878 and `design/plan.json` line 1176, says that s.K0 = ★K0 would hold by choosing K0 from s. That is false for the soundstages quantified over. OAI26lib, Amb/Budget.lean, `StageData` and `StageLimits`, extraction lines 45–75, puts s.K0 in ℝˢ and requires only 10^12 ≤ s.K0 ≼ 1. Amb/Delivered.lean quantifies the proposed K0 in ℝ. An internal bounded element need not be standard.

   For a positive nonzero infinitesimal ε, the value s.K0 = 10^12 + ε satisfies the displayed bound but equals ★K for no real K: equality would make the nonzero standard difference K − 10^12 infinitesimal. Changing only that field preserves the other stage limits. Keep the theorem's correct order ∃K0 ∀s, and replace the Check's explanation with the actual problem: after swapping to ∀s ∃K0, choose one of 10^12 and 10^12 + 1 whose image differs from s.K0; the equality antecedent is false and the conditional conclusion becomes vacuous. For s.K0 = 10^12 choose K0 = 10^12 + 1, obtaining False → P = True for any P. This repairs the Check and its plan copy without changing any headline or filed statement.

**Summary.** The previous blocking finding is repaired, but this design still needs changes. One filed membership rule has been weakened, six required suppliers have no eligible roadmap text, and a Check incorrectly treats an internal constant as necessarily standard. There is also one small correction and one format note; neither blocks acceptance.

## C01 — The zero-pin Check does not distinguish the deep filter from the bottom filter

The first Check of 5.23, README line 775 and `design/plan.json` line 1005, derives eventual membership of color(0) in Fl and calls this evidence that the germ is not trivial. The same eventual proposition holds for ⊥, for which every set is eventual. Thus that calculation cannot perform the advertised test, although the complete fairness assertion does exclude ⊥ when the fleet is nonzero.

Use a nonzero fleet pin i instead. At X = Fl, the left side of field (12) is false because raft(Fl) = ⊥; at the bottom filter its right side is true. The adjacent zero-colouring Check already provides the nonzero-dimension argument, val(dim fleet/unit) ≈ 2·bar³, so this requires only changing the test's pin and conclusion. Keep the zero-pin computation if wanted, under a title describing what it actually tests.

## N01 — Board-supplier citations still omit their section signs

The signed citations to RestrictionSpacesOfStationsPartII are repaired. Other individual citations still use forms such as `HyperfiniteLengthCategories 2.5` and `InterpolationAtRetainedPlacesPartIII 5.24`; use § with each full roadmap name when resolving the suppliers. These are repeated single citations, not the ambiguous unsigned tails of a mixed list.

## Verified sound

The review covered the 27 numbered design sections, all five layer dependency paragraphs, the 46 Checks, the 22 supplier entries of the plan, the source manifest, and the filed specification. No design, plan, filed text or supplier file was changed. The manifest's existing entries were preserved when the source service fetched two further files of OAI26lib. The plan pins agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008.

### Previous review, finding by finding

| Previous remark | Result | Repaired passage and verification |
| --- | --- | --- |
| F01: headline hypotheses | Repaired | Summary lines 8–9 now say “whose theater's setup has Laws, an estate of its desk kit” and “Under the prism statement PrismAPI, for a run with OffBook … on a hyperfinite type I”. Sounding.lean's `Sounding` and Deadweight.lean's `lock_sea`, `weight_lock`, `lock_earth` require exactly these inputs. WAPI and provisions remain on the dimension formula. The downstream Fair sentence also now includes PrismAPI, WAPI and provisions. |
| C01: prospective IDs described as established | Repaired as a wording correction | Line 30 says “expected to carry, not ids of an accepted text”; the six filed layer schemes match this description, and Part I's nonexistent 5.22 is gone. This does not resolve the distinct supply defect R02. |
| C02: order-zero and digit Checks | Repaired | Line 151 says “the route of (a) gives the cost 0, at most the bound”; line 325 says “the route of (b) breaks”. Both changes are mirrored in the plan. At order zero the route gives 0 while the stated bound can be 1/(2√2); −2 and 2 collide modulo 4 without proving a payment false in the zero-cost flow. |
| C03: big-rack projection omitted from route | Repaired | Line 819 says “the same projection, applied at each voice i of the big rack” and “every ear_j … is the transferred ear of a voice”. Splice.lean `splice_pin`, `spliceEar_big`, `big_pin` and CurtainCall.lean `soloEar` give that argument. It uses GlobalAndLocalRegisters §5.13(v), not a cyclic dependency on 5.26(b). |
| N01: unsigned supplier citations | Partly repaired | RestrictionSpacesOfStationsPartII is now signed, including the Needs of 3.13, 3.14, 4.19, 4.20, 4.22, 5.24 and 5.25. The remaining style issue is N01 above. |

I checked all changed passages and searched for their patterns elsewhere: Summary and downstream hypotheses, expected-ID descriptions, zero-order payment conclusions, digit separation claims, and uses of the big-rack projection. The new §4.21 finding is in previously unchanged text. The previous adversarial table did not test that membership implication; its §4.21 rows tested only the filter and measure clauses. I did not treat a previous “sound” summary as a computation.

### Source sample and hypothesis checks

All 15 seeded targets were checked against the named source files at commit 25d68c0. No locator in the current author text is flagged unverified. Here Amb means `lean/OAI/NumberTheory/EllipticRank/Ambient`, and RC means `lean/OAI/NumberTheory/RankCircuits`, within OAI26lib. These are source paths, not proposed Tau Ceti modules. The checks are textual comparisons of declarations and their surrounding binders, not fresh kernel checks of the source development.

| Target | Source opened at its locator | What the text supports |
| --- | --- | --- |
| 1.1 Stops, focus, alarms, payment and baffles | Amb/Marina/Sounding.lean `Stops`, `stopMass`, `taper`, `Focus`; Klaxon.lean; Baffle.lean; RC/Rectangle/Probe/Pays.lean, Radio.lean and Scan.lean | Finite indices; injectivity and coordinate bound in Focus; the chosen finite generators modulo the pane floor; spectator-quantified Pays; Flow.Laws for payment and checks. Radio.lean lines 25–39 generate floor ⊔ X, not necessarily X itself. |
| 1.3 Baffled signals pay by aperture mass | Amb/Marina/Baffle.lean `pay_probe`; Doppler.lean `pay_row`, `ray_step`, `ray_tune`, `tune` | The order decrement is natural subtraction; μ ≥ 0; pane duality reverses the scan's payment direction. The sector-mass factor is present. |
| 1.4 Fresh chambers | Amb/Marina/Anechoic.lean `anechoic` | WAPI, Laws, an estate, finite types, arbitrary real w; ceiling of exp w, including w < 0. M2 §15.2.2, printed p. 414, explicitly links fresh digits to aperture and sector projections. |
| 1.5 Comparing two focused signals | Amb/Marina/Crosstalk.lean | Laws and w ≥ 0; independent deck sums; entropy upper bound w + 3; the entropy subtracted in the fee comparison is that of the paying signal y. |
| 1.6 The sounding | Amb/Marina/Sounding.lean `Sounding`; Quayside.lean; Soundings.lean | WAPI/Laws/estate inputs and both constants 8; the auxiliary fresh signal has the same width w, and the second bound compares the two signals twice. The repaired Summary agrees. |
| 2.10 Weighing a panel | Amb/Tide/Tonnage.lean | The factors count, number-field weights, E, n and laneFactor appear as stated; the weighing inequalities are the normalized sounding, under its hypotheses. |
| 2.11 Audible lots, cues, focused halyards | Amb/Marina/Humming.lean `Audible`, `sing_le`, `clear`; Amb/Tide/Bullhorn.lean; Amb/Tide/Rigging.lean | Difference audibility is factorization through the heard difference; OffBook and Feed for clearness; curtained printing and the +4 margin for the bull; single-path support for halyards and braces. |
| 3.12 Cues, floods, mutes, meters | Amb/Marina/Mayday.lean | Cued includes feed and clear; valid commands for the intersection law; membership of p in the menu for the meter/dimension comparison and Bonus implication. |
| 3.13 Locks | Amb/Tide/Floodgate.lean | PrismAPI and hyperfinite I; OffBook for the stated lock conclusions where specified; `lock_meter` has WAPI/provisions but does not require OffBook. The digit threshold is w + 2 ≤ n·fare(p,j). |
| 4.20 The sonar | Amb/Radio/MarkerBuoy.lean; DepthChart.lean `sonar_sail`, `sonar_raft`, `sonar_raft₂`, `sonar_track`, `sonar_diff`, `sonar_add`; Ration.lean `sonar_prune`; Till.lean `clears` | OffBook/PrismAPI, p in menu, fleet membership and Fl ≤ X; Starry for raft/prune/clearance. `sonar_track` requires no additional assumption that the tracked pin already belongs to the fleet. Till separates the exact inequality from its approximate version by narrowing the width. Clause (f) is the added general filter deduction. |
| 4.21 Dry flags and the deep filter | Amb/Lighthouse/Shallows.lean, ChannelBuoy.lean and Graves.lean | Dryness, volume comparison, filter order and safe-chip estimate are supported. `holds_widen` gives the stronger filed rule: R01. General clauses (d)–(e) follow from the listed filter and finite-measure inputs. |
| 5.23 Fairness of the boat of a coloured printing | Amb/Lighthouse/CastOff.lean `flotilla`, `fair`, `launch`; Amb/Basin/Fair.lean | All 20 Fair fields, their three page classes, PrismAPI/WAPI, OffBook, Starry, provisions and colouring. Fair is a supplier hypothesis, and this section constructs its instance. M2's stronger kernel equality is correctly distinguished from the library's inclusion. |
| 5.24 Engagements | Amb/Foyer/Engagement.lean | Stitch preserves the three pages and the data appearing in Colored; Hall, provisions and NilSale feed the construction through Regatta. |
| 5.25 The curtain call | Amb/Foyer/CurtainCall.lean, Refreshment.lean; Splice.lean for the repaired route | Roof restrictions are top; rooted/watered have their air and Sale assumptions; every big-rack ear is covered; equal dimensions upgrade inclusion into the product to equality. |
| 5.27 Virtuosity, the schedule and the performance | Amb/Foyer/Schedule.lean `virtuosity`, `schedule`; Perform.lean `perform`; Delivered.lean; Premiere.lean | Six hypotheses under PrismAPI and WAPI, with standard ∃K0 before ∀soundstage and an internal square root of −1. The closed source term is conditional exactly as stated. R03 concerns the added Check, not this declaration. |

The manuscript comparisons were checked at their own numbering and printed pagination: OAI26TSF Definition 8.13, p. 173; §8.3, p. 184; §8.7, p. 219; Theorem 15.1, p. 399; §15.1.5, p. 402; Definition 15.15, p. 403; and §15.2.2, p. 414. The page heads and section beginnings agree. OAI26BSD Definition 3.42, p. 63, uses the four stated scales. These are comparisons, not claims that the manuscripts prove the exact six-hypothesis Lean signature. In particular, M2's locally sufficient-width kernel equality has not silently become the roadmap's monochrome inclusion.

### Adversarial calculations

The following table records the seeded targets, all four headlines, both new mathematical findings and the other sections' principal controls. Numeric rows are tests of the displayed formulas at their indicated ordinary special cases; they do not purport to realize all internal stage data by small standard numbers. Infinitesimal comparisons are tested symbolically, with their scale hypotheses retained.

| Statement | Instances tried | Values on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 stopMass, taper, Focus, Pays | One interval sector [−1,1], one tape coordinate; empty stops; a constant map from two symbols; zero-cost flow | mass = taper = 1/√2 = 0.70710678; empty sum = 0; two symbols mapped to 0 violate injectivity despite satisfying the bound; Pays at r = 0 is 0 ≤ 0 and at r = −1 is 0 ≤ −1 | Definitions distinguish the wrong constant map and a negative payment | None |
| 1.2 slab normalization | Band (1,2), sector [−1,1] | μ = 1 − 1/2 = 1/2; sector/slab mass = 1/(2√2) = 0.35355339 | Correct normalization; zero endpoint is outside the band hypotheses | None |
| 1.3(a),(b) | m = 0 and 1, μ = 1; X = Y | m − (m−1) = 0 and 1; route costs 0 and 0.35355339 versus stated bound 0.35355339; len(X,X) = 0, payment 0 | Previous correction valid; direction Y pays X matches duality | None |
| 1.4 | w = 1 and w = −1 | side(1) = 3, entropy log(3)/√2 = 0.776836 versus lower bound 0.707107; replacing ceiling by floor gives 0.490129; side(−1) = 1, entropy 0 ≥ −0.707107 | Ceiling and negative-width case both correct | None |
| 1.5 | w = 0, one integral coordinate in each summand | Each input in {−1,0,1}; sum in {−2,…,2}; log 5 = 1.609438 ≤ w+3 = 3; sum magnitude ≤ 2 < e | The slack 3 covers the two-input range; entropy term uses y | None |
| 1.6 | Empty stops; w = 0 and fresh entropy 0, writing T = taper | Empty fees and charges = 0; first comparison overhead 3T ≤ 8T; two comparisons give 6T−ent(x) ≤ 8T−ent(x), with slacks 5T and 2T | Constants and empty case consistent under the stated Laws/estate | None |
| 2.7 normalization | Degree 2, equal place weights; p outside menu | Σ_v wt_K/Z = (1/2+1/2)/Z = 1/Z; outside menu fee = 0 and Bonus's implication is vacuous | No stray degree factor | None |
| 2.8 delay, relay, trials | Delay a = 0, pulse d = 0; identity relay | a·n·b = d·μ = a·n·a_cell = 0; wait(t,0) = t; relay along id compares the same read on both sides | Directions agree | None |
| 2.9 digit separation | w = 0, p = 2, j = 3; w = 1, p = 2, j = 2 | 2 ≤ 3 log 2 = 2.079442; difference bound 2 < 8. In the second case w+2 = 3 > 2 log 2 = 1.386294, and −2 ≡ 2 mod 4 | Bad instance defeats injectivity, not every payment | None |
| 2.10 normalization | bar = 3, n = 5, E = 7, Z = nE = 35, y = 1.3, degree weights summing to 1 | dialFee(scanTime·y) = 30·1.3/35 = 1.114285714; 2·bar·y/E = 7.8/7 = 1.114285714 | Identity correct | None |
| 2.11 audible differences | Difference map; span-log ω = 0, alphabet modulus 2^6 | δ(a,b) = a−b, δ(b,a) = −δ(a,b); ω+4 = 4 ≤ 6 log 2 = 4.158883; two integer difference values differ by at most 4 < 64 | Sign and modular separation agree with source | None |
| 3.12 mute/meter | Flood dimension 2, mute dimensions 2 and 1; two complementary line mutes | dim flood−dim mute = 0 and 1; corresponding meters ≈ 0 and ≈ 1. Intersection dimension 0 gives total loss 2 | Zero command and sum/intersection orientation correct | None |
| 3.13 digit threshold | w = 0, p = 2, n·fare = j log 2 | j = 3 gives 2 ≤ 2.079442; j = 2 gives 2 > 1.386294 | The +2 margin cannot be discarded from the route | None |
| 3.14 weight of lock | X = Fl and X = O^I | vol(Fl,Fl) = 0 and dim lock(Fl) = 0; at O^I both normalized flood and lock dimensions ≈ strings·vol(Fl,O^I) | Extremes agree; equality uses nested equal-dimensional zones | None |
| 3.15 SpanIso | Identity on a two-dimensional space; projection onto a line; zero space | Identity: image dimension 2 = 2, kernel 0. Projection: 1 ≠ 2, excluded. Zero case: 0 = 0 and kernel 0 | Dimension clause excludes a surjection with nonzero kernel | None |
| 3.16 raft | Floor, integral land, zero pulse | raft(Fl) = 0; val(dim raft(O^L)/unit) ≈ 2·bar³, ≥ 16 for bar ≥ 2; time(0) = id and ρ_0 = id | Nonzero fleet and direction of pullback consistent | None |
| 4.17 access | Product of two one-dimensional ports, coordinate projections | Product dimension 2, projected dimensions 1 and 1; stereo(t,0) is silent iff t is silent since silence(0) = True | Product is above both sessions in the stated order | None |
| 4.18 specimen filter | Valid zero command; addition of two silent commands | Seeing 0 imposes no read, so its trial set is the whole set; silence(t+u) = silence(t) ∧ silence(u), hence the intersection of the two conditions | Filter axioms need no separate inner NeBot assumption | None |
| 4.19 Same | X = 2ℤ; pairs (3,1), (2,1); X = 0 and top | Differences 2 ∈ 2ℤ and 1 ∉ 2ℤ; at 0, membership iff x=y; at top, always true | Both directions and subtraction convention correct | None |
| 4.20(f) | Singleton index, principal filter at 0; empty index | For P(0) = Q = True: True ↔ True; for both False: False ↔ False. Empty index and Q=False: hypothesis True, conclusion True ↔ False | Nonempty outer index is necessary; no requirement on each inner filter | None |
| 4.20(b)–(e) | Zero pin; prune on/off flag; equality-width boundary | Zero lies in lock and yields eventual membership; prune is 1 on flag and 0 off; at x=fare, rangeLog(x)+2 ≤ n·fare follows from n·fold ≥ 2 | The lifted equivalences and clearance boundary agree with source | None |
| 4.21(a) widening | c ∈ f, X_c = 0, u = 1 | Filed premise True, u ∈ widen=True; design conjunction False | Filed case lost | R01 |
| 4.21(d) | Dry-set family empty, {∅}, and a family containing all chips | Empty family: even univ absent; {∅}: resulting filter = F; all chips permitted: every U admitted, filter = ⊥ ≤ F | Empty-member assumption and filter order correct | None |
| 4.21(e) | ℓ=.5, t=.1, e=.01, masses .51 and .28 | .51−.28 = .23; 2t+3e = .20+.03 = .23 | Sharp bound; measurable inner set and finiteness retained | None |
| 4.22 | Equal-dimensional nested locks; zero pin and zero pen | If A≤B and dim A=dim B=1, kernel/codimension 0 and A=B; with i=j=0 and r=0, difference r(color i)−color j lies in Fl by the zero-colour clause | Deep equivalence uses widening plus dimension; no converse obtained just from filter monotonicity | R01 restores its membership input |
| 5.23 | i=0; nonzero i at X=Fl; zero colouring | For i=0, both proper germ and ⊥ give eventual membership True. For nonzero i, membership in raft(Fl)=0 is False, while bottom eventuality is True. Zero colouring likewise contradicts field (12) and dim fleet/unit ≈ 2bar³ ≥16 | Full Fair excludes both wrong models; the printed zero-pin Check does not exclude ⊥ | C01 |
| 5.24 | Stitch(t,t); arbitrary replacement of its hot data | Seven retained printing components agree with t; twenty replacement components equal their own originals when h=t; each field of stitch(t,t) equals the corresponding field of t | Identity Check true; page preservation uses supplier §1.3 | None |
| 5.25 | Width 0; width 2 with solo unit 1 and big multiplicity N | Dimensions 0=unit·0; solo 2=1·2; big product dimension 2N=N·2; each projection image has dimension 2 | Repaired all-ear projection supplies the product inclusion before dimension equality | None |
| 5.26 | Solo rack | spliceEar=id, so spliceEar(pull(cable k))=pull(cable k)=pin(v,k) | Direction of signature comparison correct | None |
| 5.27 | K0=10^12; s.K0=10^12+ε; swapped quantifiers | Boundary 10^12≤10^12 is True; for nonzero infinitesimal ε, s.K0 is not ★K for any real K; choosing K from {10^12,10^12+1} unequal to s.K0 makes equality False and the implication True | The theorem is uniform; the Check's explanation is false | R03 |

Zero rings, arbitrary nonabelian groups, inseparable “number fields”, and infinite standard tape indices are not admissible special cases of the stated carriers. No exclusion of ramified primes or of p=2 occurs. The p=2 digit test explicitly exercises that prime. Conversely, the generic filter clauses do admit ⊥ and empty index types where not excluded; the table tests those cases rather than silently assuming properness. Denominators E, Z, n, unit and the prism mesh have their positive hypotheses in the listed suppliers; the remaining uncertainty is their unavailable roadmap supply in R02, not an observed sign change in the source signatures.

### Duplication, pinned declarations and supplier resolution

The native definition of `Filter` at Mathlib/Order/Filter/Defs.lean:75 has a collection of sets and the univ, upward-closure and binary-intersection laws. It has no nonemptiness/properness field. `IsDirectedOrder` at Mathlib/Order/Directed.lean:173 abbreviates pairwise directedness and also does not assert nonemptiness. These two distinctions are needed in 4.20(f) and the deep-filter construction.

| Pinned declaration opened | File and line at the pin | Use verified |
| --- | --- | --- |
| `Filter`, `Filter.inter_mem`, `Filter.map`, `Filter.bind` | Mathlib/Order/Filter/Defs.lean:75, 117, 407, 454 | Native filter carrier, intersections, preimage definition of map, bind as join(map). |
| `Filter.atTop` | Mathlib/Order/Filter/AtTopBot/Defs.lean:43 | Infimum of principal upper sets; empty carrier gives bottom. |
| `Filter.eventually_map`, `Filter.eventually_bind` | Mathlib/Order/Filter/Map.lean:40, 938 | The two eventuality expansions used for sonar. |
| `Filter.eventually_const`, `Filter.eventually_congr` | Mathlib/Order/Filter/Basic.lean:671, 711 | NeBot is explicit for constant propositions; eventual equivalence gives equivalence of eventualities. |
| `Filter.atTop_neBot` | Mathlib/Order/Filter/AtTopBot/Basic.lean:67, with the directed preorder binders at line 31 | Nonempty directed preorder supplies precisely the outer properness needed. |
| `IsDirectedOrder` | Mathlib/Order/Directed.lean:173 | Directedness, with the underlying two-point upper-bound field at line 167. |
| `MeasureTheory.measureReal_sdiff` | Mathlib/MeasureTheory/Measure/Real.lean:344 | Inclusion, measurable inner set and finite outer measure, matching 4.21(e). |
| `Chebyshev.tendsto_theta_div_atTop` | Mathlib/NumberTheory/LSeries/WeakPNT.lean:98 | Qualitative θ(x)/x→1, not a new target of this roadmap. |

Object searches of pinned Mathlib and Tau Ceti did not locate the proposed alarm/payment, focused-signal, lock/raft, coloured-boat or performance constructions. Searches used their operations and relations as well as names: costs of adjoining tests, submodule scans, hot images, colour/filter membership and dimension-volume comparisons. Open-roadmap searches for sonar found no owner; hotPair located RestrictionSpacesOfStationsPartVI's interface and its consequences. This agrees with its explicit boundary in `TauCetiRoadmap/RestrictionSpacesOfStationsPartVI/README.md`, lines 136 and 1091, at pull request 9166: it assumes Fair and does not construct the instance. Its hotPair, generic boat and Fair definitions are imported here, not planned a second time.

The following contracts were read at the available heads or accepted board designs. The plan contains 71 section contracts in these 16 available suppliers; the README also explicitly cites RestrictionSpacesOfStationsPartII §3.9, which I opened. A statement's occurrence in the source library was not counted as a roadmap provider.

| Supplier | Sections resolved | Content supplied |
| --- | --- | --- |
| PressureLawsAndTaggedPackets, pull request 7656 | §§1.1, 1.2, 1.5–1.8, 2.1–2.3, 2.5 | Frames/cells/mass, Hit, tests/flows, contexts, Sound, Probing, WAPI and Laws. |
| PressureLawsAndTaggedPacketsPartIII, pull request 8415 | §§3.7, 3.8, 4.9 | PrismAPI, its proof and WAPI from it. |
| PressureLawsAndTaggedPacketsPartIV, pull request 8422 | §§1.1, 2.2, 5.10, 5.11 | Flow calculus, estates under WAPI, sectors/mass and fresh desks with walls. |
| PressureLawsAndTaggedPacketsPartV, pull request 8425 | §§1.1, 1.2 | Independent decks, entropy and data processing. |
| ActivationOfProjectedProductsPartII, pull request 8982 | §§1.2, 1.3 | Station types, coordinates, sums and capacity. |
| RestrictionSpacesOfStations, pull request 9131 | §§1.6, 2.8, 5.18 | Stamps, rolling action and reductions, with products and dimensions. |
| RestrictionSpacesOfStationsPartII, pull request 9230 | §§1.1, 1.2, 3.8, 3.9, 3.13, 3.16, 4.18, 5.19 | Widths, matrices, pages, MM, Gauges, plus slots and air. |
| RestrictionSpacesOfStationsPartIII, pull request 9112 | §§2.9, 2.10, 2.12 | Sale, synchronized cuts, rooted/watered plates. |
| RestrictionSpacesOfStationsPartIV, pull request 9137 | §§1.1, 2.9 | Relative lengths and crate quotients/indices. |
| RestrictionSpacesOfStationsPartV, pull request 9182 | §§1.1–1.6, 2.7–2.9, 3.10, 3.14, 3.16 | Atlases, lands, finite measure/cloud, pulses, volume, rods/pens, winds, prune/zip, ghosts and Note. Its §1.5(d) provides two separate pulse representatives, as needed in 3.16(d). |
| RestrictionSpacesOfStationsPartVI, pull request 9166 | §§1.1–1.4, 5.31 | Pixels, boat/Fair/Fair⁰, stitch/hoist, Regatta and its theorem. |
| GlobalAndLocalRegisters, pull request 9167 | §§2.6, 3.9, 3.10, 5.13–5.15 | Good-world evaluation, bundles/namings/commands, projection of zones, mute laws and delivery. |
| HyperfiniteLengthCategories, accepted design | §§2.4, 2.5, 4.9, 4.11 | Internal types, transfer, spaces/plots and legality closure. |
| HyperfiniteLengthCategoriesPartII, accepted design | §§1.1, 1.2, 2.6, 4.10, 5.14 | Orders of magnitude, scales/residue, finite-support measures and scale sequences. |
| HyperfiniteLengthCategoriesPartIII, accepted design | §§2.5, 2.7 | Pins, zones, image/kernel dimension laws and nested equal-dimension equality. |
| HyperfiniteLengthCategoriesPartV, accepted design | §1.2 | Ready and the selection interface. |

The six other plan suppliers have only the filed ownership contracts identified in R02. Their expected IDs agree with their filed layer schemes, but I do not mark those as resolved section citations. No source/target owner was reassigned, no supplier addition was declared, and no duplicate of this roadmap on main was found. The open-head overlap audit lists no conflicting revision, removed cited ID, or ID requiring an open revision's numbering. The lists of closest roadmaps on main and by results/headings are empty.

Overlap check: read RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartV, GlobalAndLocalRegisters, RestrictionSpacesOfStationsPartIII and RestrictionSpacesOfStationsPartII; boat/Fair/Regatta belong to PartVI, lands/cloud/volume/pulses/pens to PartV, commands and generic mute laws to GlobalAndLocalRegisters, Sale/Sync/rooted plates to PartIII, and page/Gauges/air interfaces to PartII. This roadmap owns their alarm/lock/raft realization and Fair instance; no second owner was found in those five scopes.

### Mechanical checks and design form

Dependency check output:

```text
candidate: InterpolationAtRetainedPlacesPartV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 810 edges, 0 problem(s)
```

Section check output:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartII (#8982 at 63c359e); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); GlobalAndLocalRegisters (#9167 at 7c69287); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at 8a7fff1); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea)
sections: 0 finding(s) against 6aa40bfc4cd5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE output. R02 is a manually verified absence of eligible supply, not a reinterpretation of a scanner message. Every numbered section has a Needs line, a status and a locator. The dependency chain from sounding through weighing, locks, truth, deep colours and Fair forces the layer order; the all-ear argument adds no reverse edge from 5.25 to 5.26. The general filter and measure clauses keep their explicit nonemptiness, directedness, finite-measure and measurability hypotheses. No computational algorithm, route-specific restriction to good primes, sorry'd data, `set_option`, machine path or source-code block occurs in the design.

This is a design, with no `Suggested.lean`. Elaboration: **not available (this lane does not elaborate)**. The README's four headlines are sounding (1.6), weight of a lock (3.14), Fair (5.23) and performance (5.27). Their custom carriers are not present at the pins; the package must document that limitation and state any headline made statable by its permitted simple definitions. The general filter lemmas are not substitutes for those headlines. There are zero sorried theorem declarations to probe here, zero imports to validate, and zero declaration types on which to run `#check`; no passing Lean build or “sorry-only warnings” claim is made. All 13 distinct backticked identifiers in the README are library identifiers, resolved above; the plan's proposed target names are not presented as existing Lean declarations.

### Downstream use

The statements tested were the three end interfaces named in the Summary and consumers: the lock's dimension-volume theorem, Fair for the constructed boat, and Delivered. The sounding's hypotheses and normalization were separately checked above. Providers marked “filed only” below are the failure R02, not successful interface checks.

Downstream use: weight of a lock, 7 clauses: run and provisions → InterpolationAtRetainedPlacesPartII §§1.1, 2.15 and PartIII §5.21 (filed only, R02); hyperfinite type and dimension → HyperfiniteLengthCategories §§2.4–2.5 and PartIII §2.7; Laden → 3.14; lock → 3.13; land/floor/integral land and volume → RestrictionSpacesOfStationsPartV §§1.2, 1.6; PrismAPI/WAPI → PressureLawsAndTaggedPacketsPartIII §§3.7–3.8, 4.9; floor-zero, volume formula and integral equality → 3.14(a)–(b).

Downstream use: Fair of the constructed boat, 9 clauses: boat and twenty-field Fair interface → RestrictionSpacesOfStationsPartVI §§1.1–1.2; run/OffBook → PartIII §5.21 and PartII §5.28 (filed only, R02); Starry → PartIII §5.24 (filed only, R02); provisions → PartII §2.15 (filed only, R02); colouring/three pages → PartIII §5.25 and PartIV §5.26 (filed only, R02); fleet and rafts → 3.15–3.16; deep germ → 4.21–4.22 (R01); twenty field proofs → 5.23's field-by-field table; instance arguments → PressureLawsAndTaggedPacketsPartIII §§3.8, 4.9. “PartII” through “PartIV” in this audit line mean the corresponding InterpolationAtRetainedPlaces parts, not new supplier shorthand in the design.

Downstream use: Delivered, 10 clauses: one standard K0 ≥10^12 and all soundstages with s.K0=★K0 → 5.27 and PartIII §3.11 (filed only, R02); internal square root of −1 → 5.27/PartII §1.1 (filed only); goal → ObstructionToMixingPartIII §6.21 (filed only); Audience → SimultaneousArithmeticRealization §3.15 (filed only); Hospitality → its §4.16 (filed only); Uniform → its §4.17 (filed only); selection Ready → HyperfiniteLengthCategoriesPartV §1.2; delivery → GlobalAndLocalRegisters §5.15(d); playhouse/showpiece/Premiere, including veto → PartIII §§3.11–3.12 (filed only); Gauges at (mid,big) and the assembly → RestrictionSpacesOfStationsPartII §4.18 and 5.24–5.27. No one of the six hypotheses is silently proved or dropped by the design. R03 changes only its quantifier Check.

### Fidelity and additions

Each numbered section of the filed specification in board issue 41812 was compared with the design section having that minor ID, with hypotheses, letters and statuses. The following compact ledger records the whole comparison.

| Filed section | Design | Result |
| --- | --- | --- |
| §1 | 1.1 | Reworded; definitions and klaxon API retained, payment API made explicit. |
| §2 | 1.2 | Reworded, same slab normalization. |
| §3 | 1.3 | Reworded; repaired Check changes no target. |
| §4 | 1.4 | Reworded; same estate/Laws/WAPI and all real widths. |
| §5 | 1.5 | Reworded; both comparisons retained. |
| §6 | 1.6 | Reworded; filed sounding retained beside the class-explicit formulation. |
| §7 | 2.7 | Reworded; normalization retained. |
| §8 | 2.8 | Reworded; delay directions, relays and trial equivalence retained. |
| §9 | 2.9 | Reworded; digit-input payment facts also at 1.1(d); no theorem weakened by the repaired negative control. |
| §10 | 2.10 | Reworded; both weighing inequalities retained. |
| §11 | 2.11 | Reworded; audible/cued and halyard/braces hypotheses retained. |
| §12 | 3.12 | Reworded; validity/menu conditions retained. |
| §13 | 3.13 | Reworded; hyperfiniteness and clause-specific OffBook retained. |
| §14 | 3.14 | Reworded; finiteness limited to flood/lock statements as filed. |
| §15 | 3.15 | Reworded; SpanIso properties made clause (e). |
| §16 | 3.16 | Reworded; two pulse representatives and both raft forms retained. |
| §17 | 4.17 | Reworded; reversed access preorder retained. |
| §18 | 4.18 | Reworded; Truth equivalence retained. |
| §19 | 4.19 | Reworded; zero-read clause needs no OffBook, later comparisons do. |
| §20 | 4.20 | Reworded; clauses (a)–(e) retained, general (f) added. |
| §21 | 4.21 | NOT CARRIED in full: implication in (a) weakened, R01; other clauses retained. |
| §22 | 4.22 | Reworded; both colour equivalences, beam, monochrome and duplex retained. |
| §23 | 5.23 | Reworded; Fair and Launch retained, class-free corollary added. |
| §24 | 5.24 | Reworded; engagement fields and hypotheses retained. |
| §25 | 5.25 | Reworded; all four clauses retained, big-rack proof input repaired. |
| §26 | 5.26 | Reworded; signature and existence assertions retained. |
| §27 | 5.27 | Reworded; six-hypothesis performance and proved-source status retained; class-free corollary added. |

The six surrounding unnumbered filed paragraphs were also compared: scope/end goals, conventions/standing class assumptions, layers, status meanings, ownership and source comparisons remain represented. The Summary retains all three ultimate end goals and the named chain. The source's use of an internal square root of −1, standard K0, veto and inclusion rather than sufficient-width kernel equality is explicitly distinguished. No finding in this report asks to weaken the filed source status or to replace a filed owner by a similar roadmap.

Filed text: 27 numbered sections and six unnumbered paragraphs compared; departures: R01.

## Beyond the filed text

The design adds the general sonar equivalence 4.20(f), general filter construction and finite-measure inequality 4.21(d)–(e), class-explicit sounding 1.6(c), separated SpanIso clause 3.15(e), Fair⁰ and performance corollaries 5.23(c)/5.27(d), and the 46 Checks. It also supplies precise scanners/radios/payment definitions and exact supplier/ownership bookkeeping. The added filter and measure claims follow from the pinned definitions and declarations listed above; they are not alternative headlines. R03 concerns an added Check, and R01 is a change to a filed claim rather than an addition.

## Source independence and research connection

I compared the 15 sampled passages and five further passages (1.2, 2.9, 3.14, 4.19 and 5.26) with their source text, including definitions, formulas and proof routes. No copied explanatory sentence, borrowed example list, table or figure was found. Shared formal names and forced mathematical expressions were not counted as copied prose. The code sources organize their files in Marina, Tide, Radio, Lighthouse and Foyer, whereas this design groups by the input needed for fee bounds, normalized commands, hot dimensions, filter truth and assembly. Layer 2 crosses Marina/Tide/Radio and Layer 4 crosses Radio/Lighthouse. The chain 1.6 → 2.10 → 3.13–3.14 → 4.18–4.22 → 5.23 forces the mathematical progression. OAI26TSF's contents, printed p. 15, and §§8 and 15 do not give a one-to-one run of sections corresponding to these layers.

Source independence: 20 passages compared with 3 sources; no protected prose or example-list reuse found. Counting once per numbered design section per cited work, the largest share is OAI26lib, 27 of 33 section–source links; OAI26TSF has 5 and OAI26BSD 1. OAI26lib's module arrangement and OAI26TSF's contents were compared: the organization is dependency-driven, not a transcription of their contents.

Research link: The hot realization and conditional performance connect to OpenAI (2026), OAI26TSF Theorem 15.1, interpolation at retained places, and its use in the arithmetic-square program. The README identifies subsequent applications to elliptic L-function zeros and ranks and Tate–Shafarevich finiteness; the source theorem supports the interpolation connection.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”, covers the unrefereed openai/math sources carrying these headlines. Soundings, Deadweight, CastOff and Perform were read. The field is number theory; the interpolation connection is OAI26TSF Theorem 15.1. Native filter and measure interfaces provide contact with Mathlib; the custom carriers come through named suppliers.

## Not verifiable

- Elaboration and source-library kernel checking were not available in this lane. Source proof terms were read, not rebuilt; no claim is made about their axioms or reproducibility under this project's different pins.
- The 44 expected section contracts in the six filed-only suppliers cannot be certified against an eligible README: R02. Their mathematical intentions can be read in the filings and source library, which is weaker than establishing the required supply.
- No missing source text remains. Ration.lean and Till.lean were obtained through the sources service from the authors' repository at the recorded commit, retaining the existing OAI26lib key and manifest entry.
- The author's personal identity was not established from the supplied design. All three source works are attributed to OpenAI; scope is settled for the carried formal material by decision 1, not by an inferred identity match or a claimed refereed publication.

Automatic checks set aside as false positives: none. The two passing gates have the coverage limit described under R02.

## Source issues

- none

## For the human reviewers

- Supply sequencing needs resolution: six filed-only prerequisites in README line 30 have no eligible supplier text. R02 should be settled through the existing owners and merge order, without starting duplicate roadmaps.
- The previous licence concern about an unfilled copyright placeholder is not evidence of a missing licence: OAI26lib's LICENSE contains that placeholder in the standard Apache-2.0 application appendix, lines 182–205. No external Lean declaration was copied into this design.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f5897977be2a25a24b8f46618b43889815df1212", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
