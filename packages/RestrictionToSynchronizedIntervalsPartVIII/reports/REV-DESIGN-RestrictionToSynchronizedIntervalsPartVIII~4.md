<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47462#issuecomment-8115507231 -->
Review (codex) of fe80425

Verdict: needs_changes

**Source independence:** 25 passages compared with 3 sources, no copied prose found; largest share OAI26lib, 22 of 22 numbered-target locator paragraphs; contents/module arrangement compared with OAI26lib and the manuscript comparison with OAI26TSF/OAI26BSD: the build order is forced by the stated dependencies.

**Research link:** OpenAI (2026), OAI26lib Desk/Finale and Production, uses this assembly in its arithmetic programme; the README connects it to zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups. OAI26TSF §§17–18 and OAI26BSD §3 supply the compared manuscript constructions. This statement rests on those source texts and the README.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these headlines and central carriers. The subject is mathematics of internal length categories and arithmetic. Production.production and Desk.arranges connect it to the formal arithmetic programme; no refereed venue is asserted for the three OpenAI sources. The lower interfaces are supplied by the named foundational roadmaps.

1. **F01** (P1) The closing statement uses supplier sections that are not present at the available heads.

   An implementer cannot assemble the advertised proof of 5.21 from the named roadmap interfaces. In `packages/RestrictionToSynchronizedIntervalsPartVIII/design/README.md`, lines 724–728, steps 1–3 require Audience, Hospitality and Uniform together with P(1/2) from SimultaneousArithmeticRealization §§3.15(e), 4.16(b) and 4.17(c); step 5 requires an unconditional delivery from GlobalAndLocalRegistersPartV §6.16(d). The Needs line, line 736, and the supplier contracts repeat these dependencies. Neither supplier has a README on content main or at an available open-roadmap head. At the board's main head, each of `packages/SimultaneousArithmeticRealization/` and `packages/GlobalAndLocalRegistersPartV/` contains its filed text, target, sources and reports, but no design README or package README. No additional head for either package was supplied. Their filed targets establish the intended ownership; they do not supply the cited design sections.

   This is a missing interface, not a counterexample to the source theorem: OAI26lib, ER/Production.lean, `production`, lines 36–48, really uses hospitality, fees and delivery in this assembly. Nor is it one of this design's two declared planned additions: neither missing interface has a `gaps` entry. Make the existing suppliers' designs available for review and place them before this consumer, retaining their ownership and the cited statements; then resolve the four citations against those heads. Keep the filed form and proved status of 5.21. Making it conditional on these extra premises would not repair its specification. The same inspection after that change must find the Audience definition, modular-prices-to-Hospitality implication, joint Uniform/P(1/2) conclusion and unconditional delivery, with the hypotheses used here.

**Summary.** The previous finding and small correction are repaired, including the zero-object cases in the revised Checks. One blocking finding remains: the closing statement consumes four sections of two suppliers whose designs are absent from the supplied repository and board heads. The mathematical source checks support the statements inspected; there are no small corrections or format notes in this round.

## Verified sound

Read the five layers, the 22 plan targets, all 63 plan tests, both planned additions, the source manifest and the 22 numbered sections of the filed text. Rechecked the previous remarks first, then the changed passages and the same zero/nonzero pattern elsewhere. Reopened the 15 seeded source targets, including 1.23 and 3.15, and reviewed the remaining material rather than treating an earlier prose assurance as a computation. No maintainer notes were supplied. The design files and source manifest were not changed.

### Previous remarks and the changed passages

| previous remark or repair | status | repaired passage and verification |
| --- | --- | --- |
| Round 3 F01: swap on a zero section | repaired | The Check of 2.5, line 289, now chooses “x = 1” and says “At the width 0” and “the swap is the identity”. RestrictionSpacesOfStationsPartII §3.8(2) gives dim S.V(0) = 0; HyperfiniteLengthCategoriesPartIII §3.9(c) makes the section zero. At width 1, the two coordinate readings on (u, 0) are 0 and u ≠ 0. The plan test has the same qualification. |
| Round 3 F01: the variant patch on X = 0 | repaired | The Check of 1.3, line 192, now says “would not be additive when X ≠ 0” and “On X = 0 both patches are 0”. Its additional condition “val dim X is not tiny at G” correctly prevents a nonzero high image from disappearing after transfer. On a line at the trivial zoom the image dimension is 1; for dimension 1/Ej_20 transferred from EjS_50 to EjS_17 the carried dimension can be 0. |
| Round 3 C01: fields of an ask | repaired | In 4.17(c), line 619, “the rate and compiler clauses of (a)” replaces the reference to all clauses of (a). RestrictionToSynchronizedIntervals §5.16(a), README line 569, includes those two fields and no lane-count field. The latter remains in the history of 4.18(e). |
| Pattern repair in 3.9 | sound | The Check now distinguishes pegs ≠ ⊥ from pegs = ⊥. Replacing lock = 0 by lock = id gives yield ⊥; this differs from the intended pegs in the first case and agrees in the second. The cube-1 example has peg H.v(1) of dimension 1. |
| Pattern repair in 3.10 | sound | The unscaled bid differs from the middle cost, up to the stated tiny error, by the factor 1 − 1/Ej_12 times that cost. This vanishes at cost 0. Since 1/2 ≤ 1 − 1/Ej_12 ≤ 1, the error is tiny exactly when that cost is tiny. |
| Earlier evaluation-width repair, retained | sound | In 3.14(a), line 519, the phrase “widths x and μ_s” supplies both arguments of ER/Arrow/Jam.lean, `ev`, lines 26–27. RestrictionToSynchronizedIntervalsPartIV §1.1(a), line 91, supplies the second width for a marquee; a live slot has it by RestrictionSpacesOfStationsPartII §1.1(c), line 67. The uses in 2.5, 3.13 and 3.15 retain these providers. |
| Earlier inverse and bottom-image repairs, retained | sound | The inverse counterexample in 1.23 uses a non-surjective inclusion over ℚ, not the zero object. The route of 1.1 cites HyperfiniteLengthCategoriesPartIII §2.6(e) for the bottom image. The plan's inverse test explicitly excludes the zero target and records 0 = id there. |

The new extra hypothesis in the run Check of 1.3 is useful: preservation of dimension only up to a lower-scale tiny error cannot detect every nonzero high object. No theorem was narrowed by this change.

### Source sample

All formal locators below were opened in OAI26lib at commit 25d68c0, under `lean/OAI/NumberTheory/EllipticRank/`. They use file and declaration names rather than invented theorem or page numbers. The manifest's three works cover the citations. No locator is flagged unverified by the design. A textual search of the 31 formal files listed in the References found no `sorry`; this does not certify their imports or their builds.

| seeded target | source file and declarations inspected | hypotheses or normalization checked |
| --- | --- | --- |
| 1.1 Cables | Shuttle/Cable.lean: Cable, zip, zip_bot, zip_sup, zip_inf, equal_weight, dim_zip, ht_zip, pow, zip_pow | Retraction on all pins at ⊤; image followed by drop; dimensions and heights compared at the lower scale; small index type and legal product family. |
| 1.3 Spelled isomorphisms and relays | Shuttle/Fold.lean: Fold, weight, combine, pow, prodPow, powSwap; Shuttle/Relay.lean: Relay, patch, run, run_comp, run_add, send_probe, Runs.copi, Runs.inverse | Both spellings; lucid objects for weight transport; a common amplification; legal copairings; inverse hypotheses f∘f′ = id and g′∘g = id in the stated directions. |
| 1.23 The calculus of links | Desk/Style.lean: link_copair, link_neg, link_copi, link_eval, link_id, link_inv, lines 30–50 | The common target endomorphism, small internal index, legal family and two-sided inverse. The extra sum law follows by distributing composition over addition. |
| 2.4 The roost and its guards | Desk/Roost.lean: Roost, notches, rowCount, slot_bound, ribbon, rig, Guards, guards_small, play | Four roost fields; SlackN_630000000 and EjN_18; guard-size estimate; play requires zero height and invariance. |
| 2.7 Carried residues | Desk/Carry.lean: Carry, add, sub, mul, div, res, tiny, mono, transit | No scale ordering in the definition; ordering and moderateness in res; smaller target scale in transit; nonzero target denominator for division. |
| 3.9 The regime and the pool | Ambient/Pool.lean: regime, pool, paint, read_paint | High scale EjS_50; l = Ej_15, L = Ej_16; roll cardinal Ej_30; lock = 0; output picks both coordinates. |
| 3.10 Bids and saturated carts | Desk/Order.lean: guess_quality, guess_close, bid_close, bid_bound, market, Best, exists_best, best_sat, order | Prediction is fixed first; bid = Ej_12·guess; maximization convention; δ = 1/Ej_13; fixed zero coordinate; saturation at Ej_12. |
| 3.12 Synchronized cuts and validity | Desk/Threshold.lean: enter_attuned, extend_radix, toll_carry, gain_carry, price_mono, mint, Dressed, valid | Synchronization for the applicable clauses; Y ≤ Y′; dimension difference at least 1 for minting; factor 10; all four Dressed clauses. |
| 3.13 Paint recipes | Desk/Dress.lean; Desk/Curtain.lean: velvetEv, velvetBr, velvetVx; Desk/Box.lean: velvetCol, velvetIssue, velvetTube, dressed, valid_ask | Canvases at both evaluation widths; live/CheapB for branching; Pass for matrix transport; legal families of graph paints. |
| 3.14 Jams and restricted actions | Arrow/Jam.lean; Arrow/AtHome.lean: beat_active; Arrow/Little.lean: ker_sub_le, sub_weight, links_of_map; Arrow/Keeps.lean: keeps_pins, keeps_pin; Arrow/Session.lean: spark, jam | Both widths in ev; tol ≥ 0 and moderate; whole ambient object in links_of_map; Sharp in preservation; kernel bound against the ambient booth. |
| 3.15 The setup | Arrow/Activate.lean: double, opener, start; Arrow/SetList.lean: Premiere.setup; Desk/Style.lean: link_alarm, link_tube, base_clean, good, setup | Injectivity of doubling uses the plate page; veto/activation tolerance 1/Ej_20; Premiere; every jam's first map good; guard/tube links use 1.23. |
| 4.16 The hit and the seats | Desk/Hit.lean: reb_restrict_inf, reb_restrict_dim, Hit, hit, mint, pass, amountCarry, seat_dim | L ≤ U′ and L ≤ V′ for meets; U′ ≤ U for dimension; synchronized sector ends, dimension ≥ 1, penalty ≤ dim/100; seat endpoints and carried dimensions. |
| 4.17 The ask | Desk/Ask.lean: lane_bound, room, discount, scope, file, good_menu, meshSale | receipt ≤ EjS_17 and h < receipt; positive unit; sound rolling; compiler and rate fields separated from history's lane bound. |
| 4.18 Redemption | Desk/Redeem.lean: ratio, forwards, price, dock, album, history, redeemed, lines 49–103 | Ratio uses dim U/dim obj(σ), not dim U; amount > 0; matching at receipt; SoundScan and Gauges; one use of the rendering contract. |
| 5.20 The arrangement | Desk/Finale.lean: at_roost, at_playhouse, arranges; Desk/Result.lean: Arranges | All five hypotheses; one real k chosen before the filing; internal square root of −1 for the stage; output dock, album and history on the finish parameters. |

Also reopened Shuttle/Send and Shuttle/Run for 1.2, Desk/Connection for 2.5, Desk/Charge for 2.8, Desk/Request for 3.11, Desk/Exit for 5.19 and Production for 5.21. In particular, `rebase_done` gives the same family `roll z` for both Sound and SoundScan; `production` has the rendering contract as its sole explicit hypothesis. These support the source statuses retained from the filing, subject to the build limitation below.

The manuscript comparison was checked at OAI26TSF Definition 17.16 and Theorem 17.17, printed p. 472 (clause (ii) continues on p. 473); Definition 18.1, p. 476; Definition 18.2 and Proposition 18.3, p. 477; Theorem 18.5, p. 484; and OAI26BSD Theorems 3.65, 3.75, 3.80 and 3.82, pp. 88, 96, 102 and 107. The comparison correctly distinguishes the manuscript's menu/minimax construction from the net of carts, keeps the rendering contract as a hypothesis, and does not identify the two sets of scales. The source proof of 3.82 lists F, G = e_.2, H = e_.6 and S = e_.9.

### Adversarial computations

Finite vector-space calculations below test the indicated algebraic law or negative control; they are not claimed to instantiate an entire nonstandard roost. Equality and order tests include the zero object, a nonzero line, empty products and failure when the relevant hypothesis is removed. The noncommutative-group test is inapplicable to these additive maps; no assertion here silently extends to arbitrary group homomorphisms.

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1, lattice/weight transport | Projection ℚ² → ℚ; U = ℚ(1,0), V = ℚ(1,1); inclusion ℚ → ℚ² with retraction; zero object | Projection: image(U∩V) = 0, image U∩image V = ℚ; dim image ℚ² = 1 versus dim ℚ² = 2. Inclusion: dimensions 0→0 and 1→1; all four meets/joins of 0 and ℚ agree. Zero case 0 = 0. | Retraction excludes the wrong model. | none |
| 1.2, knot/graph/run | Plain shuttle on a line, (id,0); zero object; relation v−f(u) ∈ W with W a line | At pin 1 the knot sides are 1 and 0; at the zero object both 0. Relation has full domain but vertical part W of dimension 1, against 0 required for a graph. | Full pin identity and vertical condition matter. | none |
| 1.3, repaired additivity | E = {0,1}, X = ℚ, variant f×id at (0,1); X = 0; image dimension tiny below | Variant at 2id gives (0,1); twice variant at id gives (0,2); difference (0,−1), image dimension 1. On X = 0 both 0. A high dimension 1/Ej_20 can carry to 0 at EjS_17. | Both new qualifications are necessary and sufficient for the stated controls. | none |
| 1.3, inverses/products | Identity relay on ℚ, f′ = 0, g′ = id; E empty | run(0)(1) = 0 versus id(1) = 1. With E empty, dim X^E = 0 and all induced maps of that zero object are 0 = id. | The nonzero-target control excludes the degenerate case explicitly. | none |
| 1.23, links | a = b = diag(1,2), f = diag(1,0); b′ = diag(2,1); inclusion ℚ → ℚ² and left inverse h(u,w)=u+w | f a(1,0) = b f(1,0) = (1,0), but b′ f(1,0) = (2,0). For a=0, b=diag(0,1): f a = b f = 0 and h f = 1, but h b(0,1)=1 versus a h(0,1)=0. Empty copair is 0 on a zero product. | Shared target and bijectivity are real conditions. | none |
| 2.4, guards | depth=2, k=3, N=1, ports=11; logarithmic sizes 3 and 1 | 4·24·3·8·121 = 278784; (3+1)/log 2 = 5.7708 ≤ 8. | Count and depth bound agree. | none |
| 2.5, repaired listening | Two coordinates at width 1 and at width 0 | At (u,0), u≠0: listen₀∘swap = 0, id∘listen₀ = u. At width 0: dim = unit·res 0 = 0; both listens 0; swap = id = run(id). | Positive and negative controls now correct. | none |
| 2.6, tube directions | Two quota indices and one-dimensional constituent sections | Column source dimension 2+1=3, center 1, extra 1, full load 3+1=4. Negating one component sends (1,1) to 0 rather than 2 in the sum component. | Product nesting and sign in the copair agree with the source. | none |
| 2.7, Carry/division | ε=1/Ej_20, high EjS_50 and low EjS_17; x=1, denominator=res ε | High res ε ≠0, low res ε=0. High reciprocal represents Ej_20, not low-tiny; low 1/0=0. For denominator 1, both quotients stay 1. | Nonzero target denominator is essential. | none |
| 2.8, toll | Bare top; a toy power of four copies with charge 3 per copy | Top charge 0. Power charge 4·3=12; singleton replacement gives 3, difference 9. At charge 0 both give 0. | Chorus multiplicity occurs once. | none |
| 3.9, regime and repaired lock | High roll count; cube-1 pegs; bottom pegs | log₂ abs Ω = e^31, hence abs Ω=Ej_30 ≤ Ej_50; Ej_30 is not EjS_17-small. lock=0 yields pegs; lock=id yields ⊥. At cube 1, peg dimension 1 versus 0; at bottom both 0. | Scale and nonzero qualifications distinguish the variants. | none |
| 3.10, bid and strict gap | e=3 and e=2; bid replacements; toy Ej_12=4, high cost 3 then 0 | 1+2·3^14=9565939 < 14348907=3^15; 1+2·2^14=32769 >32768=2^15. Gains δ and 2δ respectively pass and fail gain≤δ. Correct bid 12 versus unscaled 3; error 9=(1−1/4)12; at cost0 both0. | Sign, scale factor and e≥3 used correctly. | none |
| Planned PotentialGamesAndPriceOfAnarchy §1.4 | One player, Φ=(1,−1), L=1; δ=3 or 1; k=0,L=0; empty players; Φ(n)=−n | At δ3: 2<3 and −1≥−2; at δ1: 2<1 false and −1≥0 false at the fixed coordinate. k0 would assert 0<0. Empty players give the unique profile and no improving step; the fixed-player premise becomes 0>2L, false. On ℕ the drop ⌈δ⌉+1>δ always exists. | Telescoping, nonempty strategies for existence, and the stated edge hypotheses suffice. | none |
| 3.11, top price | R=4,s=1,c=3,r=2,t=1000; negative R control | Rc−s−rR = 3 ≤ tR/1000=4. With R=−1,c=r=2,s=0 the putative bound is 0≤−1, false. Bottom price F−F−r·0=0. | Nonnegative total dimension and price sign are correct. | none |
| 3.12, monotonicity/minting | x=3,y=2,g=−1/2; endpoints equal | max(x−y,0)=1 ≤ abs((y−x)−g)+max(−g,0)=1/2+1/2. Omitting the last term gives 1≤1/2, false. Equal endpoints give dimension difference0, so fail the minting premise 1≤0. | Both error terms and positive amount are retained. | none |
| 3.13, evaluation recipe | Width x and plus μ_s with a marquee; live (1,2,1) | Two canvas factors, one at x and one at μ_s, plus one coating: 2+1 ingredients, versus 1+1 if the target canvas is omitted. Live μ_s=log2≈0.6931 is a width; the marquee also supplies μ_s as a width for plus slots. | The repaired route has both typed graph endpoints. | none |
| 3.14, jam evaluation | Not-roomy plus slot (1,2,loft), then live (1,2,1); id and zero jams | First μ_s=loft·log2≥loft/2 is not basic-moderate: Width(1)=true, Width(μ_s)=false. Live μ_s=log2 is moderate and below floorWide. For id/zero, intertwining sides are f=f and 0=0; graph height0 under SectionPage. | Extra width hypothesis prevents an ill-typed use. | none |
| 3.15, setup | ℚ²/ℚe₁; nonzero characteristic-2 control; e=10,n=5 in activation exponent | Doubling e₂ gives 2e₂≠0, kernel dimension0. On a nonzero characteristic-2 vector space doubling has kernel dimension1, so arbitrary vector spaces cannot replace the plate hypotheses. 10−10^21 < −5·10^9 gives the asserted sample power gap. | Doubling uses the specified page; activation uses the scale gap. | none |
| 4.16, meet/seats | U=ℚ², v=ℚe₁,L=ℚe₂,U′=ℚ(1,1); then L=0 | Without L≤U′: U′∩((U∩v)+L)=U′, whereas (U′∩v)+L=L. With L=0 both0. Restriction endpoints have dimensions dim L−dim L=0 and dim U−dim L=1. | Modular-law hypothesis and seat normalization agree. | none |
| 4.17, scope/ask | h=QS_400000000, receipt=SlackS_600000000, middle EjS_17 | h<receipt<EjS_17<EjS_50. Choosing high EjS_50 as the scope would require EjS_50≤EjS_17, false. Two of the three clauses of (a) are ask fields; the lane clause is the third and belongs to history. | Scope direction and repaired field list agree. | none |
| 4.18, ratio/redemption | dim σ=4, dim U=2; top and bottom | Correct normalized dimension2/4=1/2, versus unnormalized2. Top ratio4/4=1; bottom0/4=0; rendered unit1. No division by0 since dim σ≥1. | The portal uses normalized ratios. | none |
| 5.19, one family | A sound-only family and a scan-only family, then source witness roll z | Pairs (Sound,Scan)=(1,0),(0,1) each have conjunction0; source witness has (1,1), conjunction1. | Two existential witnesses cannot replace the one required witness. | none |
| 5.20, uniform constant | Toy relation k=z on z∈{1,2}; boundary k=10^12 | ∀z∃k has value true; ∃k∀z false. At the bound 10^12≤10^12 is true. Source takes k from Delivered before choosing the filing. | Quantifier order and inclusive bound preserved. | none |
| 5.21, prime count and composition | y=1,2,C=1; explicit supplier outputs | At1: abs(0−1)=1≤1. At2: 2−log2≈1.30685≤sqrt2(1+log2)^2≈4.05418. Three required SAR section outputs and one delivery output have no available design provider. | Numerical Check is true; assembly is blocked by missing interfaces. | R01 |

### Library and ownership audit

The plan pins match the content manifest: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. Opened at those pins:

- `Mathlib/Order/ModularLattice.lean`, line 163, `sup_inf_assoc_of_le`: it requires x ≤ z, precisely the endpoint inclusion used in 4.16.
- `Mathlib/Algebra/Order/GroupWithZero/Basic.lean`, line 615, `pow_lt_pow_right₀`: it requires 1 < a and m < n, as supplied at a=2 in 3.10.
- `Mathlib/NumberTheory/LSeries/RiemannZeta.lean`, line 186, `RiemannHypothesis`: the predicate concerns nontrivial zeros with real part 1/2; its definition is not a proof of the prime-counting claim. The README names the latter implication only through RankAndOrderOfVanishing §4.1(b).

Object searches in both pins did not find this collection's internal types, scales, length-category pins/zones, chutes, roosts, jams or arrangement carriers. Ordinary modules, modular lattices and game-theory equilibria do not provide those structures. The roadmap appropriately cites the modular identity and power inequality instead of replanning them. No declaration of this design competes with a pinned declaration.

The open/main ownership search by objects and laws found the rolling-family boundary in RestrictionSpacesOfStationsPartIII, rather than a second proof of this assembly. In its open pull request 9112, `TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/README.md`, line 526, the generic soundness/mesh interface is separated from the collection's eventual rolling proof. InterpolationAtRetainedPlacesPartIII, open pull request 9349, `TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md`, §2.4 at line 179, owns links, composition, products, tuples and pullback actions. It does not already state the additional copair/inverse package of 1.23. That planned local section names its natural owner; no competing supplier addition is written at this stage.

PotentialGamesAndPriceOfAnarchy on main, `TauCetiRoadmap/PotentialGamesAndPriceOfAnarchy/README.md`, §§1.1–1.3, lines 89, 138 and 177, has exact potentials, improvement paths for finite strategy sets and closed-path criteria. Its §1.2 does not give the bounded-potential theorem on arbitrary strategy sets with a fixed coordinate. The planned §1.4 is a genuine general addition, at the end of the existing layer; clause (b) retains the filed single-function form. ApproximateNashEquilibria and RegretMinimizationAndEquilibria concern mixed finite games and regret, not this fixed-coordinate assertion. The elementary telescoping proof supplies the generalization without importing an algorithm.

Overlap check: read InterpolationAtRetainedPlacesPartIII, RestrictionSpacesOfStationsPartIII, RestrictionToSynchronizedIntervalsPartIII, VerticalFluxReductionPartII and InterpolationAtRetainedPlacesPartV, the five entries across the closest-roadmap lists; owners respectively are links/repetitions/actions and showpiece data, carts/spans/rolling interfaces, marquees/parcels/spreads, requests/validity/setups/flux, and Delivered from its six hypotheses. This roadmap owns transport through a chute and the assembly on a roost. No second copy on main, competing revision, dropped cited id or conflicting addition was found. The other two closest-roadmap lists were empty.

### Supplier resolution and order

Supplier sections were opened at content main, at the provided open-roadmap heads, or in the readable board designs. The important repaired and closing interfaces resolve as follows; this is a design review, so no supplier unit has yet been written.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.13 and 4.17 | yes, board design | yes | Dimension detects the zero subobject; bijections preserve dimension; image and product weight laws. |
| 1.3 | VerticalFluxReduction §2.3; ExtractionOfGaussianFlags §1.1; RestrictionSpacesOfStations §3.13; InterpolationAtRetainedPlacesPartIII §2.4 | yes | yes | Spellings, exchanges, lucid objects and small powers, with their hypotheses. |
| 1.23 | InterpolationAtRetainedPlacesPartIII §2.4 | yes, open pull request 9349 | yes | Existing link relation and foundational laws; extra closure laws are owned locally. |
| 2.5 | RestrictionSpacesOfStationsPartII §§1.1 and 3.8; HyperfiniteLengthCategoriesPartIII §3.9 | yes | yes | Width0, section dimension and zero detection for the repaired Check. |
| 2.5, 3.9 | InterpolationAtRetainedPlacesPartIII §§1.2 and 3.11 | yes | yes | Solo unit1, chorus product, Pages and Signed, and the cube pin used by the controls. |
| 3.10 | PotentialGamesAndPriceOfAnarchy §1.1 and planned §1.4 | §1.1 on main; §1.4 planned here | yes as a planned addition | Declared gap approximate-improvement-paths; not a missing-delivery finding at design stage. |
| 3.13–3.15 | RestrictionToSynchronizedIntervalsPartIV §1.1 | yes, board design, line 91 | yes | Marquee gives Width(μ_s) for a plus slot; not true of every plus slot without it. |
| 4.17 | RestrictionToSynchronizedIntervals §5.16 | yes, open pull request 9486 | yes | Ask fields at line 569 support the corrected rate/compiler wording. |
| 5.19 | RestrictionToSynchronizedIntervalsPartVII §5.25; RestrictionToSynchronizedIntervalsPartII §4.12 | yes, board designs | yes | One rolling family, soundness and sound scan. |
| 5.20 | InterpolationAtRetainedPlacesPartIII §3.11; InterpolationAtRetainedPlacesPartII §§1.1 and 1.8; RestrictionToSynchronizedIntervalsPartII §§3.8, 4.13 and 4.14 | yes | yes | Delivered, the stage and square root, finish parameters and the exact Arranges quantifiers. |
| 5.21 | PressureLawsAndTaggedPackets §2.1; PressureLawsAndTaggedPacketsPartIII §§3.7, 3.8 and 4.9 | yes | yes | WAPI/PrismAPI definitions and their instances; the explicit-hypothesis variant remains separate. |
| 5.21 | SimultaneousArithmeticRealization §§3.15, 4.16 and 4.17 | no design at available heads | not resolvable | R01. SimultaneousArithmeticRealizationPartV §5.24(c) supplies Audience conditionally but does not replace these definitions and joint Uniform/P theorem. |
| 5.21 | GlobalAndLocalRegistersPartV §6.16 | no design at available heads | not resolvable | R01. GlobalAndLocalRegisters §5.15(d) defines a delivery, not its unconditional construction. |
| 5.21 | InterpolationAtRetainedPlacesPartV §5.27(c) | yes, open pull request 9376, line 864 | yes, conditional on six inputs | Those inputs include the missing interfaces, which this result does not discharge. |
| 5.21 | ArithmeticTensorProductFormulaPartX §4.2; ObstructionToMixingPartIII §6.21; SamplingFromExpandingNetsPartII §4.19; SimultaneousNearMinimizers §4.21 | yes | yes | Modular prices, the mixing goal from sampling, and oracle readiness. |
| 5.21 | VerticalFluxReductionPartIII §4.18; VerticalFluxReduction §3.7; ExtractionOfGaussianFlagsPartVI §5.17; ExtractionOfGaussianFlags §3.14 | yes | yes | The stated strictification/extraction route and the stackable test. |

The remaining contracts resolve to the named generic constructions: GlobalAndLocalRegisters §§2.5, 5.13 and 5.15; HyperfiniteLengthCategories §§2.5, 4.9, 4.11 and 4.12; Parts II, III, V and VI of that family at the scale/length/sector sections listed below; RestrictionSpacesOfStations and Parts II–III at the slot, section, cart and span sections of the supplier table; InterpolationAtRetainedPlaces §6.21 and Parts II–III at the playhouse and Signed sections; VerticalFluxReductionPartII §§1.1–1.3, 2.4, 2.7 and 2.8; ObstructionToMixingPartII §1.1; and the existing sections of RestrictionToSynchronizedIntervals and Parts II–IV and VII. ValuationsOfOrderedFields §§2.1(d) and 2.2(d) are a comparison with residue places, not a prerequisite substituted for Carry.

The dependency command returned:

```text
candidate: RestrictionToSynchronizedIntervalsPartVIII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 172 roadmaps, 1027 edges, 0 problem(s)
```

There is no UPWARD or CYCLE line. This output does not supply the missing sections in R01.

The section command returned 82 UNRESOLVED lines and no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Its final output was:

```text
sections: 82 finding(s) against d42a74f04bcc (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 82 messages have the same suffix, “no roadmap has that name”. Grouping repeated messages, the complete set is:

| named supplier | reported sections | occurrences | manual result |
| --- | --- | ---: | --- |
| HyperfiniteLengthCategories | 2.5, 4.9, 4.11, 4.12 | 4 | present in board design |
| HyperfiniteLengthCategoriesPartII | 1.1, 1.2, 2.6, 2.7, 5.14 | 16 | present in board design |
| HyperfiniteLengthCategoriesPartIII | 2.4–2.7, 3.9–3.13, 4.15–4.17 | 21 | present in board design |
| HyperfiniteLengthCategoriesPartV | 1.1, 1.2 | 2 | present in board design |
| HyperfiniteLengthCategoriesPartVI | 4.14 | 1 | present in board design |
| VerticalFluxReduction | 2.3, 3.7 | 4 | present in board design |
| VerticalFluxReductionPartIII | 4.18 | 1 | present in board design |
| RestrictionToSynchronizedIntervalsPartII | 3.8, 3.10, 3.11, 4.12–4.14 | 9 | present in board design |
| RestrictionToSynchronizedIntervalsPartIV | 1.1, 2.4, 4.11–4.14, 5.15, 5.16 | 16 | present in board design |
| RestrictionToSynchronizedIntervalsPartVII | 4.21, 4.22, 4.24, 5.25 | 4 | present in board design |
| SimultaneousArithmeticRealization | 3.15, 4.16, 4.17 | 3 | R01 |
| GlobalAndLocalRegistersPartV | 6.16 | 1 | R01 |

### Headlines and downstream use

The Summary's headlines are transport, validity/setup, sound rolling, arrangement, and the closing joint prime-count/arrangement statement. README line 103 correctly plans a docstring-only Lean file: all need the nontrivial internal-category, plate, request or playhouse carriers absent from the pins. There is no `Suggested.lean` in this design to elaborate or probe. No elementary inequality or Check is proposed as a substitute headline. The two backticked Mathlib declarations are library citations; the proposed constructions are named in prose. The one-tactic padding probe and `#check @name` comparison therefore have zero declarations to test at this stage. Elaboration: **not available (this lane does not elaborate)**.

For the downstream check, the three final results are taken from Layer 5 and the filed headline sections 19–21. The intermediate transport and valid/setup headlines were also checked in the source and adversarial tables above.

Downstream use: RebaseDone, 4 clauses: rooted plain plates → RestrictionSpacesOfStationsPartIII §2.12; rolling-family carrier → its §2.13(a); one sound family → RestrictionToSynchronizedIntervalsPartVII §5.25; sound scan of that same family → its §5.25 with RestrictionToSynchronizedIntervalsPartII §4.12. Local assembly: 5.19.

Downstream use: Arranges under five hypotheses, 8 clauses: one real k ≥ 10^12 → Delivered in InterpolationAtRetainedPlacesPartIII §3.11(f); every filing with K0 = ★k → RestrictionToSynchronizedIntervalsPartII §§3.10 and 4.13; every concert → ExtractionOfGaussianFlags §2.9; valid request and setup → 3.13 and 3.15; answer and hit → assumed flux theorem/stackable test with 4.16; sound rolling and scan → assumed RebaseDone, 5.19; rendering outcome → assumed RestrictionToSynchronizedIntervals §6.17 with 4.17; dock on the filing's parameters with album and history → 4.18 and the finish identity of RestrictionToSynchronizedIntervalsPartII §4.13. This conditional result is completely specified.

Downstream use: closing statement, 6 clauses: rendering contract → RestrictionToSynchronizedIntervals §6.17; PrismAPI and WAPI, or their instances → PressureLawsAndTaggedPackets §2.1 and PartIII §§3.7–3.8, 4.9; P(1/2) and Uniform → intended SimultaneousArithmeticRealization §4.17(c), unresolved in R01; Audience/Hospitality → intended §§3.15 and 4.16 plus PartV §5.24, unresolved in R01; delivery → intended GlobalAndLocalRegistersPartV §6.16(d), unresolved in R01; assembly of Delivered, flux, rolling and arrangement → InterpolationAtRetainedPlacesPartV §5.27(c), VerticalFluxReductionPartIII §4.18, 5.19 and 5.20. The source's joint conclusion exists; its roadmap proof route is incomplete at the available heads.

### Fidelity

Compared the filed text of board issue 42334 section by section, including quantifiers, constants, statuses and owner citations. The filing's short numbers follow the named text to the supplier headings used here. The newly unavailable supplier interfaces are R01, not grounds to weaken the filed closing statement.

| section of the filed text, board issue 42334 | design location | disposition |
| --- | --- | --- |
| 1 | 1.1 | reworded; retraction and all transport laws retained |
| 2 | 1.2 | reworded; numerator/denominator, knots and graph transport retained |
| 3 | 1.3 | reworded; spellings, amplification, Runs and both inverse hypotheses retained |
| 4 | 2.4 | reworded; roost, guard constants and bounds retained |
| 5 | 2.5 | reworded; the repair changes Checks, not the filed transport assertion |
| 6 | 2.6 | corrected: F07 of the earlier repair; required evaluation width is supplied by the marquee |
| 7 | 2.7 | reworded; Carry and its hypotheses retained |
| 8 | 2.8 | reworded; chorus factor and filled-cart qualifications retained |
| 9 | 3.9 | reworded; the exact high parameters in its filed route explain the regime inequalities; pool and paint retained |
| 10 | 3.10 and planned PotentialGamesAndPriceOfAnarchy §1.4(b) | reworded; both filed single-function clauses retained beside the general cost-game addition |
| 11 | 3.11 | reworded; request fields, constants and top-price bound retained |
| 12 | 3.12 | reworded; synchronization, minting and Dressed clauses retained |
| 13 | 3.13 | corrected: F08 of the earlier repair; both evaluation canvases have widths |
| 14 | 3.14 | corrected: F01 of the earlier evaluation-width review; ev requires both widths, not merely the source width |
| 15 | 3.15 and 1.23 | reworded; setup retained and the link rules in its route collected in a named section |
| 16 | 4.16 | reworded; endpoint inclusions, dimension and penalty bounds retained |
| 17 | 4.17 | corrected: C01; only rate/compiler clauses are ask fields; the lane bound remains in history |
| 18 | 4.18 | reworded; normalized ratio, dock, album and history retained |
| 19 | 5.19 | reworded; same sound family with scan and closed-term status retained |
| 20 | 5.20 | reworded; uniform k and five-hypothesis proved status retained |
| 21 | 5.21(a) | reworded; rendering-only hypothesis and joint conclusion retained |
| 22 | What the manuscripts state | moved; all six comparisons and their citations retained |

Filed text: 22 sections compared; departures: none.

### Source independence and scope

The wording comparison covered the 15 seeded passages, five further passages in 1.2, 2.5, 2.8, 3.11 and 5.21, and five manuscript-comparison passages. Formulas, standard structure fields and short names coincide as required by the mathematics; no copied prose or reused table/example collection was found. OAI26lib has a module graph rather than a chapter table of contents. Layer 1's transport is needed by 2.5–2.8; the request in 3.11 needs 3.10 and the guards/tubes; 3.12–3.13 provide validity; 3.14–3.15 provide setup; 4.16–4.18 consume the request and answer; 5.20 consumes redemption. These Needs lines force the principal order. The separate general link calculus and general potential theorem are organized by the inputs required, not by a manuscript chapter sequence.

Source independence: 25 passages compared with 3 sources, no copied prose found; largest share OAI26lib, 22 of 22 numbered-target locator paragraphs; contents/module arrangement compared with OAI26lib and the manuscript comparison with OAI26TSF/OAI26BSD: the build order is forced by the stated dependencies.

Research link: OpenAI (2026), OAI26lib Desk/Finale and Production, uses this assembly in its arithmetic programme; the README connects it to zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups. OAI26TSF §§17–18 and OAI26BSD §3 supply the compared manuscript constructions. This statement rests on those source texts and the README.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI mathematics collection carrying these headlines and central carriers. The subject is mathematics of internal length categories and arithmetic. Production.production and Desk.arranges connect it to the formal arithmetic programme; no refereed venue is asserted for the three OpenAI sources. The lower interfaces are supplied by the named foundational roadmaps.

## Beyond the filed text

The design adds the named section 1.23 for link closure already used in the filed proof route; the explicit PrismAPI/WAPI variant 5.21(b); the arbitrary cost-game generalization and approximate-equilibrium consequence in planned PotentialGamesAndPriceOfAnarchy §1.4(a), (c); explanatory Checks, notation distinctions, supplier contracts and the pin-based Lean scope statement. The single-function theorem and rendering-only closing theorem remain beside those additions. No source build or new formal theorem is claimed to have been executed by this review.

## Not verifiable

- The four supplier sections in R01 cannot be opened at the available heads. The absence was checked in content main, the supplied open heads, the board checkout and board main; the filed records of the two roadmaps are present. No claim is made that an unpublished or unprovided branch cannot contain their designs.
- Lean elaboration and a one-tactic probe are not available in this lane; this is a design with no `Suggested.lean`. The source collection was read as text, not rebuilt. The absence of `sorry` in the 31 inspected source files does not establish the assumptions of their entire import closure.
- Automatic checks set aside as false positives: 78 UNRESOLVED occurrences for the ten readable board designs in the table above. Their sections were opened directly. The remaining four occurrences are R01 and are not set aside. No dependency-check output was set aside.

No source text needed for this review was inaccessible; no new source request was necessary.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "fe80425820e93ea18d0a39cf4ff071ab29be50e1", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartVIII~4", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
