<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46351#issuecomment-8090865192 -->
Review (codex) of b3fb535

Verdict: needs_changes

**Source independence:** 20 design passages compared with OAI26lib (all 15 sampled targets and 1.1, 2.7, 3.11, 4.13, 5.23), plus the nine manuscript-comparison passages against OAI26TSF/OAI26BSD; 29 passages across 3 sources. Counting explicit source-key occurrences in paragraphs after the conventions and before References, OAI26lib has the largest share, 27 of 46 citation occurrences (TSF 13, BSD 6). No copied prose found; module arrangement and TSF contents compared: no one-to-one chapter plan.

**Research link:** The README and OpenAI (2026), OAI26TSF Theorem 15.1 and §8.2.6, connect these contracts and entropy bounds to interpolation at retained places in an arithmetic-square construction, used in the collection's conditional programmes for elliptic L-functions and Tate–Shafarevich finiteness. The formal source carries the stated intermediate targets.

**Scope:** in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI/math formal collection carrying these targets. It meets the unrefereed-publication, personal-mathematics and fit tests here. The objects and conclusions are mathematics: number fields, length categories and entropy inequalities. The foundational gap to pinned carriers is exposed by the earlier supplier chain, including R01.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) Five cited supplier theories have no available roadmap supplying the prerequisites.

   The premiere and the hall cannot be implemented from the supplied roadmaps because their basic objects and hypotheses are imported from unavailable suppliers. In `packages/InterpolationAtRetainedPlacesPartIII/design/README.md`, the needs of 3.11 and 3.12, lines 378 and 408, require InterpolationAtRetainedPlacesPartII §§1.1, 1.6–1.9, 2.13–2.15 and 3.19, ObstructionToMixingPartIII §6.21 and SimultaneousArithmeticRealization §§3.15, 4.16 and 4.17. The supplier contracts, lines 938–967, additionally require ObstructionToMixingPartII §1.1 and InterpolationAtRetainedPlaces §§1.1, 1.3, 1.4, 2.6, 2.7, 2.9 and 6.21. None of these five roadmap names resolves on main or in the supplied open heads; none has a package in the supplied board index or the packages inspected. The corresponding formal-source files are evidence for the mathematics, but are not an earlier Tau Ceti supplier. In contrast, the four HyperfiniteLengthCategories designs do exist on the board and are not part of this finding.

   Make the missing prerequisite units available through their original earlier owners, with resolvable section citations, before accepting this supply contract. If they are genuinely new prerequisites, the design must explicitly plan their ownership and statements under the design-stage addition rules instead of claiming an existing supplier. Preserve the filed ownership unless the original text has actually moved. The two existing `gaps` entries cover only the graph criterion and tube offers; neither supplies playhouses, stocks, marks or the obstruction theory. The downstream clause checks below identify precisely where this blocks each headline. This finding does not ask the design worker to write supplier additions now.

2. **F02** (P2) The big-rack Check applies the product-dimension formula to an arbitrary zone.

   The Check of 1.2, README line 116, would let an implementer discard correlations between coordinates: it says the dimension of a zone of the big wire is the sum of the dimensions of its components. For the diagonal line in K², the dimension is 1 and both projected dimensions are 1, giving 1 ≠ 2; the same construction occupies two coordinates of a larger product, with the other coordinates zero. The cited `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, §4.17(c), line 652, states the formula for a **product** zone ΠU, not an arbitrary zone.

   Replace the opening assertion by: “For a legal family of zones U_j, the product zone Π_j U_j has dimension Σ_j dim U_j.” The following constant-product calculation can then stay: two copies of a line have dimension 2, and Chorus copies of a zone of dimension m have dimension res(Ej_12)·m. Keep the diagonal as a negative control against the stronger assertion.

3. **F03** (P2) The tube-offer route uses conjugation where it needs multiplication by Frobenius.

   The colour selection in 4.28(b), README line 637, does not give the unique colour required by its averaging argument. OAI26lib, `RankCircuits/DeskTheory/Palette.lean`, `reward_coin` and `palette` (extraction lines 59–64 and 84–104), requires Frob_v^j·σ = colour(e_i). Conjugation cannot replace this: in the group C₂, with Frob_v = 1 and colour(e_i) the nonidentity element c, every conjugate of Frob_v is 1, whereas Frob_v·σ = c has the unique solution σ = c. If “Frobenius conjugate” instead means conjugating σ by Frob_v, take Frob_v = c and target colour 1: cσc⁻¹ = 1 selects σ = 1, whereas cσ = 1 selects σ = c.

   Write “for the unique σ satisfying Frob_v·σ = colour(e_i), namely σ = Frob_v⁻¹·colour(e_i)” at j = 1. This is also the formula in `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`, §3.6(b), route steps 1–2, lines 303–304, at pull request 8422. The corrected equation gives the required single summand in the C₂ test.

4. **F04** (P2) The shadow reward requires the expanded tube to fit inside the entry band.

   The hypothesis at the start of 4.28(b)'s route, README line 637, is too weak for the cited sensor reward. OAI26lib, `RankCircuits/DeskTheory/Palette.lean`, `reward_coin` (lines 59–64), assumes Fits for expand(b,k), whose endpoints are a/k and kb, rather than for b. The sensor clause in `TauCetiRoadmap/PressureLawsAndTaggedPackets/README.md`, §2.5, lines 494–499, at pull request 7656, tests that expanded slab. At η = 1/4, k = 5/4 and t = 0, p·tube(0) = (p,17p/16) lies strictly inside (9p/10,6p/5), but p·expand(tube(0),k) = (4p/5,85p/64) does not: 4/5 < 9/10 and 85/64 > 6/5.

   Require p·expand(tube(−t),1+η) to be inside the entry band. Specify the windows log(a_i)+2η < log p−t ≤ log(b_i)−2η used to obtain that inclusion; OAI26lib `RankCircuits/DeskTheory/Pitch.lean`, `fits` and `soil_fits`, lines 79–96 and 120–124, supplies this step. These margins exclude the displayed counterexample and explain the loss 4η already present in the limit formula. The supplier's §3.6(b), route step 1, also states the expanded-band hypothesis.

5. **F05** (P2) Each tube reward is missing the factor e^t needed by the asserted limit.

   The reward order_i·log(p)/(p·bill) in 4.28(b)'s route, README line 637, is incompatible with the immediately following positive limit after multiplication by e^(−t)·bill. In OAI26lib `RankCircuits/DeskTheory/Palette.lean`, `coin`, lines 56–57, the denominator is factor(b,k); `Pitch.lean`, `cost`, lines 63–69, gives factor(tube(−t),1+η) = e^(−t)·bill. Thus the reward is e^t·order_i·log(p)/(p·bill). With η = 1/4, order = 1, p = 2 and t = log 2, the written value is 8 log 2/19 ≈ 0.291851; the source's value is 16 log 2/19 ≈ 0.583703.

   Insert e^t in the reward. OAI26lib `RankCircuits/DeskTheory/Soil.lean`, `soil_pay`, lines 702–728, then gives exactly the stated normalized limit. Without that correction, the reciprocal-prime sum over the fixed logarithmic window has a finite limit, so the extra e^(−t) forces the written normalized sum to 0. For example, over ℚ a single entry of order 26 on (1,2), with η = 1/32, has the asserted positive limit 26(log 2−1/8) ≈ 14.771827, not 0. Its breadth and length satisfy the two η bounds. This repair restores the normalization used to obtain the offer of rate (ℓ(e)−6)e^t.

6. **F06** (P2) The add-query non-example fails in characteristic two.

   The test “add on a line” in `packages/InterpolationAtRetainedPlacesPartIII/design/plan.json`, line 170, asserts RankEcho fails for a = b = id and c = 0 without restricting K. Over 𝔽₂, a+b = 0 = c and the answer is (0,0). Directly computing the report on the six one-dimensional input factors gives image dimension 5, equal to 4·dim V + dim(graph id) = 5, so RankEcho holds. Over ℚ the corresponding rank is 6, and RankEcho fails. README line 176 includes 2 ≠ 0 but also calls (0,2p) nonzero without requiring p ≠ 0; at p = 0 it is zero.

   State the non-example over a field of characteristic different from two and evaluate at p = 1 (or explicitly require p ≠ 0), in both texts. Retain the characteristic-two calculation as a positive control: the query detects the actual identity c = a+b, rather than the chosen names of the maps.

**Summary.** The design needs changes: five unavailable supplier theories leave central constructions unsupported, and five additional findings correct mathematical assertions in routes or Checks. The sampled formal statements have the intended source counterparts, and the 27 numbered sections of the filed text are carried with their statuses. There are three small corrections and no format notes; the design itself has not been changed.

## C01 — The numerical comparison of entropy bounds has no admissible parameters.

In the Check of 4.14, README line 478, η = 1/4 forces ℓ(e) ≤ 4, whereas B ≥ 0 and w = 10 require ℓ(e) ≥ 17. The arithmetic 1700e^(−10) ≈ 0.0772 is correct, but no instance of the theorem tests it. Use η = 1/32 instead: over ℚ one entry of order 26 on (1,2) has breadth 26 and length 26 log 2 ≈ 18.021827; with B = 0 and w = 10, all the numerical side conditions hold. The bound becomes 102500e^(−10)·#J ≈ 4.653493·#J. A zero signal supplies a compatible tagged test. Update the repeated numerical example with it.

## C02 — The planned embedding count is padding in the acceptance file.

README line 57 plans #(L × Arch K) = rods as a theorem of `Suggested.lean`. Since rods is defined to be [K:ℚ]·#L, this is just `Fintype.card_prod`, `NumberField.Embeddings.card` and commutativity of multiplication, followed by coercion simplification if rods is real-valued. I opened the embedding count at the pin in `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean`, line 61. Delete it from `Suggested.lean` (at this design stage, remove it from the planned signatures); the statement and its Check stay in 4.16. Apply the same headline-only criterion when selecting among the planned elementary matrix identities and scalar dial estimates.

## C03 — The planned module docstring omits the hall-action headline.

The summary names three headline theorems, but the not-statable list in README line 57 names Delivered, the premiere and strict entropy, omitting the hall action. The hall action requires the same absent Performance, Mill and length-category carriers as §§2.6–2.9. Add it to the planned module docstring's not-statable list, with those missing carriers; no scalar or matrix substitute is needed.

## Verified sound

This is a design review. I read the 27 numbered target sections (counting 2.3(f) within 2.3, and 4.28 as the additional target), the conventions, routes, Checks, plan and three-entry source manifest. I compared all 27 numbered sections of the filed text, board issue 41810, including the quantifier order, constants, statuses and manuscript comparisons. No prior review or maintainer note was supplied. No roadmap file or source-manifest entry was changed.

**Seeded source sample.** All 15 requested targets were checked against the named formal files at OAI26lib commit 25d68c0. No locator was marked unverified in the design. The following records give source declarations and extraction lines, not an assertion that the external formal development was rebuilt. ER means `lean/OAI/NumberTheory/EllipticRank`; DT means `lean/OAI/NumberTheory/RankCircuits/DeskTheory`.

| Target | Source opened; decisive declarations and conditions | Outcome |
| --- | --- | --- |
| 1.2 | ER/Ambient/Rack.lean, bank laws and chassis, lines 110–134; Gauge.lean, gauge and pairing, 107–141; Tuning.lean, mesh/rebate/width bounds, 17–31 | Target corresponds; arbitrary-zone Check is R02. |
| 2.3 | ER/Arrow/Chime.lean, Echo and Echo.mem, 67–99; Alto.lean, keeps/adds/slides/squares/isGraph/active, 46–114 | Rank threshold is 4·dim V + dim Y; 2.3(f) is the advertised generalization. R06 concerns the new Check. |
| 2.4 | ER/Arrow/Legato.lean, links and image laws, 21–86; Repeat.lean, repetition, 36–83; Subaction.lean, stable restriction, 19–72 | Surjectivity, injectivity, legality and smallness guards are retained. |
| 2.5 | ER/Gate/Unwrap.lean, convex_extra, 149–160; Arrow/Broadcast.lean, Direct/Voice and reading equalities, 23–38; Audition.lean, the two audit bounds, 26–34 | Affine convexity and both directions of the dimension audit correspond. |
| 2.6 | ER/Arrow/Hall.lean, inscription/hall/line, 24–92; Booth.lean, pick/return and dimensions, 29–88 | Airy and the mill are present; pad multiplicity is retained. |
| 2.8 | ER/Arrow/Ensemble.lean, echo-to-rank construction, 64–82 | Six inputs and four syndrome copies agree. |
| 2.9 | ER/Arrow/Round.lean, 23–38; Steps.lean, 42–67; Prelude.lean, 27–55; Curtain.lean, 24–59 | Composition directions, scalar compatibility, missing-table zero and lane commutation agree. |
| 3.12 | ER/Ambient/Rehearsal.lean, playhouse_veto/Virtuosity/premiere, 21–59 | WAPI and all six hypotheses plus Choreography and Virtuosity remain; supplier realization is blocked by R01. |
| 4.14 | ER/Ambient/Acoustics/Mortality.lean, low_strict_sep/low_strict, 18–34 and 56–69 | Galois, Laws, tags, finite lanes, breadth/length bounds and B+7+w margin agree. |
| 4.15 | ER/Ambient/Acoustics/Whisper.lean, 21–73; Reverb.lean, 23–57; Still.lean, 24–57 | Ringed cores, Reach, Soft and the ε^101 conclusion agree. |
| 4.16 | ER/Ambient/Acoustics/CastingCall.lean, 22–73; HouseQuiet.lean, 18–42 | Positive attendance and par/rent normalizations; per-seat summation gives 1/n. |
| 4.17 | ER/Ambient/Acoustics/Tape.lean, 24–92; Sings.lean, 25–80; Timbre.lean, 22–64 | Least absolute residues, typing and the shade/Hears equivalence agree; aliases are explicit. |
| 4.18 | ER/Ambient/Acoustics/Released.lean, 17–99; Cutout.lean, 43–91 | Curtained, Released and output-width hypotheses remain; the peak error is (2·pad+1)/n. |
| 4.28 | DT/Palette.lean, reward_coin/palette, 59–128; Pitch.lean, cost/fits/soil_fits, 63–96, 120–124; Soil.lean, soil_pay/floor_le/soil_palette, 702–794; Offer.lean, Offer.collection, 89–111 | The intended statements are supported; R03–R05 correct the explanatory route. |
| 5.25 | ER/Ambient/Gallery/ColorGuard.lean, Colored/Guard, 26–46; Wheelhouse.lean, cart bounds/tappedness, 50–108 | NilSale and Starry occur where needed; Colored includes all three page classes. |

I also opened the formal definitions/targets used for the added checks of 1.1 (Dense/GridOps), 2.7 (Arrow/Solo), 3.11 (Ambient/Showpiece and Delivered), 4.13 (Acoustics/Wharf) and 5.23 (Gallery/Tapped), and the Gallery Span and TicketHall contracts. Source identifiers are not proposed declarations in this roadmap; the conventions explicitly say so.

**Computed adversarial pass.** The finite-dimensional rows below test the claimed algebraic laws in concrete models, not the existence of a playhouse with all analytic hypotheses. Scalar tests of internal normalizations likewise do not claim that small integers satisfy the dial's enormous bounds. Positive source matching and these tests are distinct evidence; neither is presented as a new proof of the deep headlines.

| Statement | Instances tried | Values computed on each side | Result / change |
| --- | --- | --- | --- |
| 1.1 table/action | K = ℚ(i), basis (1,i), one lane; empty lanes; nonintegral 1/2 over ℚ | R(i) = [[0,−1],[1,0]], R(i)² = −I = R(−1); empty matrices agree entrywise; coeff(1/2)=0, coeff(1)=1 | Column convention and integral guard matter; no change. |
| 1.2 big-rack dimension | Two coordinates, diagonal line versus product of lines | diagonal: dim=1, sum of projected dims=2; product: dim=2=1+1; three copies of dim 2: 6=3·2 | R02. |
| 2.3 report and graph criterion | V=ℚ or 𝔽₂, a=b=id,c=0; full, vertical and diagonal relations | answer at 1: (0,2) versus (0,0); report ranks 6 versus 5, threshold 5 in both. (dim R,dim X,dim dom R): full (2,1,1), vertical (1,1,0), diagonal (1,1,1), zero (0,0,0) | Each graph inequality excludes a different nongraph; R06 fixes the Check. |
| 2.4 links and repetition | f=0 from a=0 to b=id; f=id; two or zero copies of a one-dimensional kernel | link equation 0=0 holds for f=0, but f(graph a) has dim 0 while graph b has dim 1; two copies give 2=2·1; empty product 0=0·1 | Surjectivity cannot be dropped from graph-image equality; no change. |
| 2.5 convexity/audit | Affine inequality on tables p=0,q=2 and their midpoint; matching upper/lower audit c=3 | midpoint value (0+2)/2=1; affine bound 1≤1; audit gives dim≤3 and 3≤dim, hence dim=3 | Correct sign on both audit directions. Carrier supply remains R01. |
| 2.6 hall and booth | Two pads of a one-dimensional booth | dim hall=2=2·1; dim full pair=4; pick₀(poke₀(1))=1; poke₀(pick₀(0,1))=(0,0)≠(0,1) | Retract, not a two-sided inverse for one pad. |
| 2.7 ready-table kernel | Zero map on a two-dimensional hall | ker dim=2; at tol=1 RHS=2, at tol=0 RHS=0; invalid table is assigned map 0 and cannot be inferred Ready(0) | Junk value and Ready guard remain distinct. |
| 2.8 echo rank | dim hall=1 and dim Y=1 | syndrome dimension=4; allowed report dimension=4+1=5; a vertical plane instead gives 4+2=6 | Confirms the four-copy threshold used by 2.3. |
| 2.9 hall action/composition | A=[[1,1],[0,1]], B=[[1,0],[1,1]] | AB=[[2,1],[1,1]], BA=[[1,1],[1,2]]; applying B then A to (1,0) gives (2,1), reverse gives (1,1) | Order-sensitive witness; no commuting-table assumption introduced. |
| 3.11 Delivered | Quantifier pattern and root restriction | ∃K0∀s differs from ∀s∃K0 already for predicate K0=s on two indices 0,1: false versus true. In ℚ(√−3), (a+b√−3)²=−1 requires 2ab=0 and a²−3b²=−1, with no rational solution | Uniform constant and internal root are genuine restrictions; no weakening. |
| 3.12 premiere | P=false over a scenery satisfying Premises | Virtuosity antecedent P is false, so Virtuosity=true; required ∃q P(q)=false, so Choreography=false | Vacuity does not discharge the conjunction. This tests logic, not existence of a scenery; R01 blocks the construction. |
| 4.13 dial inequalities | Intermediate estimates at N=10^6,n=N^10000; ε≤1/4 | N³=10^18 versus nN^(−10)/2=5·10^59939; 4≤N^88=10^528; 200ε^97≤200/4^97<1 | Arithmetic chain has the right exponents. These values test the intermediate estimates only. |
| 4.14 entropy | Empty lanes; η=1/4,w=10; corrected η=1/32,B=0,w=10, entry order 26 on (1,2) | Empty:0≤0. Original:ℓ≤4 and ℓ≥17 incompatible. Corrected:ℓ≈18.021827, breadth·η=0.8125, ℓ·η≈0.563182; coefficient=1/1025, RHS per lane≈0.004540, divided bound≈4.653493 | The theorem's guards exclude empty entries (0≥8 fails); C01 corrects its example. |
| 4.15 cores/Soft | Band (1,2), trim=0.1; narrow band (1,1.2); integer coordinate bounded by e^(−1) | Core endpoints≈1.105171,1.809675, length≈0.493147=log 2−0.2; log1.2≈0.182322<0.2, not ringed; abs(integer)≤0.367879 forces 0 | Strict ringed test and soft-zero route consistent. |
| 4.16 attendance | K=ℚ(i), three lanes; one slot with mass ω and 2N row labels | rods=2·3=6; attendance=2Nω; attendance·par=(2Nω)(6n)=12nNω=E; attendance·rent=12n²Nω=Z | Degree and pad factors agree; positivity is required and retained. |
| 4.17 recording/range | Modulus 4; two coordinates of value 1; rational coefficient 1/2 acting on 2 | Least absolute representatives are 0,1,2,−1 and recover residues 0,1,2,3; 1+1=2≤e but 2>e⁰; (1/2)·2=1, whereas coefficient truncation before multiplication gives 0 | Correct tie convention and +1 range slack; song action is not arbitrary integral truncation. |
| 4.18 release/peak | span=0 with n·fold>0; one input, input span 0 | Bound e^(−n·fold)<1 forces integer coordinates 0; error pad·2/n+1/n at pad=1 equals 3/n, not 2/n | Zero-width injectivity step and final error agree. |
| 4.28 colour | C₂, Frob=1, target c≠1 | conjugates of Frob=1; Frob·c=c; unique multiplicative solution σ=c | R03. |
| 4.28 expansion | η=1/4,t=0,k=5/4, entry band (9p/10,6p/5) | unexpanded endpoints (1,17/16)p fit; expanded (4/5,85/64)p do not | R04. |
| 4.28 rewards | η=1/4,t=log2,p=2,order=1; positive-window example η=1/32,order=26,band(1,2) | Written coin≈0.291851 versus source coin≈0.583703; written normalized limit=0 versus 26(log2−1/8)≈14.771827 | R05. |
| 4.28 empty family/move | e empty; two successive scalar entropy losses 1 and 2 | ℓ=0, rate=−6e^t≤0, zero rewards suffice; total loss=3=1+2 and two slippages C add to 2C | No positivity of the offered rate is tacitly assumed. |
| 5.20–5.21 panel/run | One coordinate panel, two paths; empty panel as product-law test | spool identifies V² with V×V, dimensions 2=1+1; empty panel dimensions0=0; m copies of pair volume 2v give2mv | Inverse and multiplicity directions consistent. |
| 5.22 plain read | Algebraic normalization n=2, ent=3, E=5, Z=nE | n·ent/Z=6/10=3/5=ent/E | Confirms cancellation; not asserted to be an admissible dial. |
| 5.23 tappedness | Diagonal U in K², f=fst; compare f=0 | fst is injective on U: dim f(U)=1=dim U; with f=0,0≠1 and nonzero spool cannot factor through f | Tappedness excludes the zero-map countermodel. |
| 5.24 clamp | bar=2, x=−1,1,3 | min(2,max(0,x))=0,1,2 respectively | Section saturates at bar; dimension conclusions use Starry as stated in the target. |
| 5.25 cold contract | Linear model of a surjective evaluation equation with two input factors of dimension3, output dimension4, slot dimension1 | Source dimension=2·3+4=10; rank=1; kernel=9; lower-bound expression=2·3+4−1=9 | Matches cart kernel normalization. This is a dimension-model test, not construction of a client. |
| 5.26 contract record | Colored and Launch fields compared with Fair | Colored supplies 3 page classes; Launch adds20 fields; total3+20=23; Regatta uses Fair, not arbitrary buoyant data | No unsupported claim of unconditional fairness. |

For the rank-query computation, with input coordinates (x,y,i,j,k,l), the six output coordinates are (i−x,j−x,k−x,l−j,y,y+i+j). The kernel equations give y=0, i=j=k=l=x and 2x=0. Thus the kernel dimension is 0 over ℚ and 1 over 𝔽₂, proving the ranks 6 and 5 without relying on a numerical rank routine.

**Pinned declarations and duplication by object.** I opened the following declarations at the pinned Mathlib; the constructions are imported rather than claimed as new foundational work. Searches of both pinned libraries for the playhouse/desk/hall-action, RankEcho, scope-law, strict-entropy and cart-zone objects found no matching implementation. This is evidence about the pins, not a claim about all future versions. The matrix and embedding APIs do not provide these heavy carriers.

| Declaration | File and line at the pin | What it actually supplies |
| --- | --- | --- |
| LinearMap.toMatrix' | Mathlib/LinearAlgebra/Matrix/ToLin.lean:377 | Linear equivalence from maps between finite coordinate modules to matrices; the README adds the kit-coordinate composite. |
| Algebra.leftMulMatrix; leftMulMatrix_mulVec_repr | Mathlib/LinearAlgebra/Matrix/ToLin.lean:1033, 1056 | Regular representation; matrix times basis coordinates equals coordinates of multiplication. |
| AlgHom.mapMatrix | Mathlib/Data/Matrix/Basic.lean:698 | Entrywise algebra homomorphism, with finite square indices. |
| Matrix.compAlgEquiv | Mathlib/Data/Matrix/Composition.lean:182 | Block-matrix algebra equivalence, entries indexed ((i,k),(j,l)). |
| convexHull_min | Mathlib/Analysis/Convex/Hull.lean:66 | Convex superset contains the hull; it does not establish convexity of extras. |
| ge_of_tendsto | Mathlib/Topology/Order/OrderClosed.lean:132 | Generated by `to_dual` from le_of_tendsto; the limit filter is nontrivial. |
| Real.tendsto_exp_atTop | Mathlib/Analysis/SpecialFunctions/Exp.lean:212 | exp tends to +∞. |
| Chebyshev.isEquivalent_theta_id | Mathlib/NumberTheory/LSeries/WeakPNT.lean:104 | Qualitative prime number theorem used by the primed form. |
| Asymptotics.IsEquivalent.comp_tendsto | Mathlib/Analysis/Asymptotics/AsymptoticEquivalent.lean:473 | Composes asymptotic equivalence with a tending map. |
| NumberField.Embeddings.card | Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61 | Count of embeddings into an algebraically closed characteristic-zero field. |
| ZMod.valMinAbs; ZMod.coe_valMinAbs | Mathlib/Data/ZMod/ValMinAbs.lean:27, 39 | Balanced representatives, positive half-modulus tie; reduction recovers the residue. Modulus zero keeps the integer. |

The generic graph criterion is not the elementwise graph criterion already owned by HyperfiniteLengthCategoriesPartIII §3.11: the new implication uses dimension detection and rank–nullity to prove its hypotheses. The planned addition 2.3(f) is suitably general. The second planned addition, 4.28, extracts two steps from PressureLawsAndTaggedPacketsPartIV §3.6 into separately stated contracts, as the plan acknowledges. Keeping each here while its owning supplier is not on main follows the design-stage rules; absence of an addition file is not a finding. The corrected route is still needed.

**Supplier resolution.** I read all needs lines and the supplier contracts. The following groups give the available interfaces checked. The remaining five names are R01, not silently assumed contracts.

| Supplier and version | Sections opened | Contract checked |
| --- | --- | --- |
| HyperfiniteLengthCategories, board design | 2.4, 2.5, 3.6, 4.12 | Internal types, quotation/transfer, maps and packing. |
| HyperfiniteLengthCategoriesPartII, board design | 1.1, 1.2, 2.6, 2.7, 4.12, 5.14 | Scales, moderate/tiny, residues and their guards, smallness, residue sums and scale sequence. |
| HyperfiniteLengthCategoriesPartIII, board design | 2.4, 2.7, 3.9–3.13, 4.15, 4.17 | Length axioms, dimension detection, relations, maps, products; legality restrictions retained. |
| HyperfiniteLengthCategoriesPartV, board design | 1.2(d) | Ready is existence of an observer with fullness True satisfying the specification. |
| RestrictionSpacesOfStations, PR 9131, 6d21986 | 1.4, 1.6, 1.7, 1.21, 3.13, 5.17–5.18 | Kit, stamp, parameters, regular representation, whole objects, byMap and gauges. |
| RestrictionSpacesOfStationsPartII, PR 9230, 8a7fff1 | 1.1–1.4, 2.7, 3.8, 3.9, 3.13, 3.16, 4.18, 5.19 | Widths and OK matrices; chassis/printings; SectionPage, ColdPage, MM, Pages, Gauges, PlusPage. |
| RestrictionSpacesOfStationsPartIII, PR 9112, cd41dea | 2.7–2.9, 2.12 | Grid action, masks, clients/carts, Sale and Watered. |
| RestrictionSpacesOfStationsPartVI, PR 9166, befb4d3 | 1.1, 1.2, 1.4, 5.31 | Boats; Fair has three page classes plus twenty fields; Regatta is conditional on Fair. |
| GlobalAndLocalRegisters, PR 9167, 7c69287 | 2.5, 2.6, 3.7, 3.9, 3.10, 4.12, 5.13, 5.15 | Good-world evaluation, readers, compiler pairing, mill and delivery. |
| SimultaneousFeasibilityOfPrices, PR 8975, a3ca37f | 1.7 | Blanket and Prices require convex-hull membership. |
| ActivationOfProjectedProductsPartII, PR 8982, 63c359e | 1.2–1.3 | Type closure, entropy at a rig and capacity bounds. |
| PressureLawsAndTaggedPackets, PR 7656, 4300cfd | 1.5–1.9, 2.1, 2.3, 2.5–2.6 | Tags, flow laws, desks, WAPI, Grading, expanded sensor slab, Laws and Harvest. |
| PressureLawsAndTaggedPacketsPartIII, PR 8415, 2c122f3 | 3.7, 3.8, 4.9 | PrismAPI, its asserted theorem, WAPI from it and WAPI theorem. These make the primed forms legitimate supplier applications. |
| PressureLawsAndTaggedPacketsPartIV, PR 8422, 9924448 | 3.4, 3.6 | Prime windows, shadow bound and Harvest; the offer route's three discrepancies are R03–R05. |

The closest-roadmap comparison read scope and ownership in `TauCetiRoadmap/RestrictionSpacesOfStationsPartIII/README.md` (lines 558–582), `TauCetiRoadmap/SimultaneousArithmeticRealizationPartV/README.md` (794–816), `TauCetiRoadmap/GlobalAndLocalRegisters/README.md` (592–607), `TauCetiRoadmap/SimultaneousArithmeticRealizationPartII/README.md` (784–805) and `TauCetiRoadmap/RestrictionSpacesOfStationsPartVI/README.md` (1071–1091). Main examples read were EntropyAndSourceCoding and ProbabilisticAndMetricNumberTheory. Searches by objects and comparison of the scopes found no second copy of this roadmap or second owner for its new hall realization. No dropped-id or conflicting-head case was present in the supplied comparisons.

Overlap check: read RestrictionSpacesOfStationsPartIII (PR 9112: owns grid actions, masks and Sale), SimultaneousArithmeticRealizationPartV (PR 9168: owns Audience realization), GlobalAndLocalRegisters (PR 9167: owns registers, mills and deliveries), SimultaneousArithmeticRealizationPartII (PR 8905: owns ordinary table operators and piles), RestrictionSpacesOfStationsPartVI (PR 9166: owns Fair and Regatta); this roadmap owns the induced hall action, showpieces and run contracts that use those objects. The other two closest-roadmap lists supplied no additional names.

**Headline and downstream use.** The summary's three headlines are the premiere, strict entropy and hall action. Delivered is the first headline's conclusion. None is statable on the available pinned carriers with only a few simple definitions: a playhouse, setup/desk, performance/mill and length category are substantial constructions. No `Suggested.lean` is expected at this stage. The proposed acceptance-file selection needs C02–C03; no elaboration, `#check` binder probe or tactic probe was run. The padding assessment is by the definitions and pinned cardinality lemmas, as allowed in this lane. There is no sorry'd data, `set_option` or imported roadmap module in a design Lean file, because there is no such file.

Downstream use: premiere/Delivered, 8 clauses: uniform K0≥10^12 → 3.11(f), 3.12(c); soundstages and internal √−1 → 3.11(f), but missing InterpolationAtRetainedPlacesPartII §1.1 (R01); playhouse with matching sound → 3.12 route, but missing that Part's §§2.13–2.15 (R01); showpiece for all views/racks → 3.11(b); Pages/PlusPage → RestrictionSpacesOfStationsPartII §§3.16, 5.19; Signed/Ready → 3.11(b),(d); Veto → 3.12(a), but missing ObstructionToMixingPartIII §6.21 (R01); Gauges → 3.11(f) and RestrictionSpacesOfStationsPartII §4.18. The six premises remain premises; supplying a name for them does not prove them.

Downstream use: strict entropy, 7 clauses: Galois number field/finite lanes → 4.14; setup, Laws and desk → PressureLawsAndTaggedPackets §§1.9, 2.5; separated tagged entries → its §2.6; B,η,w and the three numerical margins → 4.14; offers → planned 4.28(b), with R03–R05; entropy-decreasing tag-carrying move → planned 4.28(c); one-entry Harvest and limiting argument → PressureLawsAndTaggedPacketsPartIV §3.6 and pinned ge_of_tendsto. This statement has a provider for each clause; the route corrections do not change its conclusion.

Downstream use: hall action, 7 clauses: performance/Airy/stock → 2.6–2.7, but missing InterpolationAtRetainedPlacesPartII and SimultaneousArithmeticRealization (R01); mill → GlobalAndLocalRegisters §5.13; hall and booth → 2.6; graph-defined play and scalar button → 2.7; add/square/composition/missing/lane laws → 2.8–2.9; stable restriction/repetition → 2.4 and HyperfiniteLengthCategoriesPartIII §§3.12–4.17; kernel bound with tol≥0 and moderate → 2.7(b), 2.10(b). ObstructionToMixingPartII §1.1, the claimed stock-action interface, is also missing (R01).

**Fidelity and additions.** No filed headline was removed or changed to a conditional status beyond the condition already filed. In particular 3.12 keeps “T1 given” the same Part II premises, and 4.14 remains T2; the primed forms are additions, not replacements. Echo→RankEcho, audience→attendance, Range→Within, play on songs→drive, wheel→carousel, Plain→Bare and Hall→Ledger are declared disambiguations. The table records the numbered sections of the filed text of board issue 41810, not a source's chapter numbering.

| Filed section | Design location | Result |
| --- | --- | --- |
| 1 | 1.1 | reworded; regular representation cited to RestrictionSpacesOfStations §1.21 and pinned Mathlib |
| 2 | 1.2 | reworded |
| 3 | 2.3(a)–(e) | reworded; general criterion added as (f) |
| 4 | 2.4 | reworded |
| 5 | 2.5 | reworded |
| 6 | 2.6 | reworded |
| 7 | 2.7 | reworded |
| 8 | 2.8 | reworded |
| 9 | 2.9 | reworded |
| 10 | 2.10 | reworded |
| 11 | 3.11 | reworded; ∃K0∀s∃z∃b retained |
| 12 | 3.12 | reworded; six premises and conditional route status retained |
| 13 | 4.13 | reworded; all five inequalities retained |
| 14 | 4.14 | reworded; PNT cited to its pinned Mathlib realization; inline supplier steps factored into planned 4.28 |
| 15 | 4.15 | reworded |
| 16 | 4.16 | reworded; subadditivity still cited to InterpolationAtRetainedPlaces §2.6(a) |
| 17 | 4.17 | reworded; explicit alias Within/drive |
| 18 | 4.18 | reworded; (2·pad+1)/n error retained |
| 19 | 4.19 | reworded |
| 20 | 5.20 | reworded |
| 21 | 5.21 | reworded |
| 22 | 5.22 | reworded; explicit alias Bare |
| 23 | 5.23 | reworded |
| 24 | 5.24 | reworded |
| 25 | 5.25 | reworded |
| 26 | 5.26 | reworded; explicit alias Ledger |
| 27 | What the manuscripts state | moved; nine comparisons retained |

Filed text: 27 sections compared; departures: none.

## Beyond the filed text

The design adds the general graph criterion 2.3(f), the stated offer/move contracts 4.28, primed forms obtained by instantiating PrismAPI/WAPI/PNT, explicit block-matrix comparison and coefficient dependence in 1.1, the disambiguation conventions, ownership/acceptance-file plan and Checks. These are reviewed as additions; R02–R06 and C01 concern additions, while R01 concerns inherited supplier assertions. The end goal in the summary carries the filed conditional arithmetic programme and its chain through Parts IV–V.

## Not verifiable

- Lean elaboration: **not available (this lane does not elaborate)**. Consequently no claim is made that a future acceptance file elaborates, has only sorry warnings, or retains all intended binders. The external OpenAI development was read, not built.
- The five supplier roadmaps in R01 could not be opened because no text was available under those names in the supplied main/open/board universe. Source counterparts do not verify their claimed section numbering or their supplier interfaces. Their existence is the blocking issue, not a waived source citation.
- Claims that later roadmaps discharge all six premises and construct the final performance were not established by this review. The premiere here is conditional and is reviewed in that form. The source terms and the maintainer scope decision are not an independent verification of the ultimate arithmetic conclusions.
- No third-party source was unavailable for the requested 15-target sample; the three source entries and the cached formal files were readable. No new source key or request for a source was needed.

Automatic checks set aside as false positives: the 26 UNRESOLVED lines saying “no roadmap has that name” for HyperfiniteLengthCategories (5), HyperfiniteLengthCategoriesPartII (5), HyperfiniteLengthCategoriesPartIII (15) and HyperfiniteLengthCategoriesPartV (1). Their board designs and cited sections were opened. The other 93 unresolved lines concern the five absent suppliers and support R01. No UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED result was set aside.

**Mechanical checks.** The dependency check completed with the following output:

    candidate: InterpolationAtRetainedPlacesPartIII is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartVI (the intake inserts it when its design is accepted)
    depcheck: 152 roadmaps, 806 edges, 0 problem(s)

Being absent from the merge order at the design stage is not a defect. The section check's full output follows; its synthetic TauCetiRoadmap path refers to the candidate design.

| Section-check output |
| --- |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:80: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: HyperfiniteLengthCategories §4.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: HyperfiniteLengthCategoriesPartII §5.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: InterpolationAtRetainedPlacesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:109: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §2.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.11: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:168: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: HyperfiniteLengthCategoriesPartIII §4.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:195: ObstructionToMixingPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: InterpolationAtRetainedPlacesPartII §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: SimultaneousArithmeticRealization §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: SimultaneousArithmeticRealization §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:219: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: HyperfiniteLengthCategoriesPartIII §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: InterpolationAtRetainedPlacesPartII §1.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:246: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:269: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:269: SimultaneousArithmeticRealization §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:269: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:287: SimultaneousArithmeticRealization §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: SimultaneousArithmeticRealization §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: SimultaneousArithmeticRealization §3.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:311: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:334: HyperfiniteLengthCategoriesPartIII §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:334: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:334: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:334: ObstructionToMixingPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: HyperfiniteLengthCategories §3.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: InterpolationAtRetainedPlacesPartII §1.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:378: ObstructionToMixingPartIII §6.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: HyperfiniteLengthCategoriesPartV §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §1.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §2.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §2.14: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §2.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: InterpolationAtRetainedPlacesPartII §3.19: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: ObstructionToMixingPartIII §6.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: SimultaneousArithmeticRealization §4.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:408: SimultaneousArithmeticRealization §4.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:443: SimultaneousArithmeticRealization §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:500: InterpolationAtRetainedPlaces §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:500: InterpolationAtRetainedPlaces §2.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:500: InterpolationAtRetainedPlacesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: InterpolationAtRetainedPlaces §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: InterpolationAtRetainedPlacesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: SimultaneousArithmeticRealization §2.10: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: SimultaneousArithmeticRealization §2.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:531: SimultaneousArithmeticRealization §2.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlaces §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlaces §1.3: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlaces §1.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlaces §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: InterpolationAtRetainedPlacesPartII §3.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:558: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlaces §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlaces §1.4: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlaces §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlacesPartII §3.16: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: InterpolationAtRetainedPlacesPartII §3.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:589: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.30: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.33: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:617: InterpolationAtRetainedPlacesPartII §5.34: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:676: InterpolationAtRetainedPlacesPartII §1.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:676: SimultaneousArithmeticRealization §2.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:676: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:676: SimultaneousArithmeticRealization §3.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:700: HyperfiniteLengthCategories §2.5: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:700: InterpolationAtRetainedPlaces §6.21: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:700: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:700: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:719: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:719: SimultaneousArithmeticRealization §2.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:719: SimultaneousArithmeticRealization §3.13: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:738: HyperfiniteLengthCategoriesPartIII §2.7: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: HyperfiniteLengthCategoriesPartII §2.6: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §1.1: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §1.2: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §1.8: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §1.9: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §3.17: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §5.33: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:769: InterpolationAtRetainedPlacesPartII §5.34: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.29: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.32: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.33: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:800: InterpolationAtRetainedPlacesPartII §5.34: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:822: InterpolationAtRetainedPlacesPartII §2.15: no roadmap has that name |
| UNRESOLVED: TauCetiRoadmap/InterpolationAtRetainedPlacesPartIII/README.md:822: InterpolationAtRetainedPlacesPartII §5.28: no roadmap has that name |
| sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at 8a7fff1); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); GlobalAndLocalRegisters (#9167 at 7c69287); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); RestrictionSpacesOfStationsPartVI (#9166 at befb4d3) |
| sections: 119 finding(s) against ef0d3d9e98b3 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block) |

**Source independence and research scope.** The formal-library source has no chapter table of contents: the applicable arrangement is its module tree and imports. I compared those with the five mathematical layers and also read the manuscript contents (OAI26TSF, extraction lines 702–737). The design groups Rack/Gauge with Dense/GridOps, Arrow with Gate/Unwrap, and inserts the DeskTheory offer interface into the entropy layer. Its cross-layer necessities are 1→2→3, and 1,2,3,4→5; Layer 4 is independent of 1–3. The manuscript chapters 8, 14 and 15 are comparisons across these layers, not a consecutive chapter plan. No copied table, figure, exercise list or source prose was found in the compared passages. Shared formulas and formal names express the same mathematical definitions, rather than borrowed explanatory prose.

Source independence: 20 design passages compared with OAI26lib (all 15 sampled targets and 1.1, 2.7, 3.11, 4.13, 5.23), plus the nine manuscript-comparison passages against OAI26TSF/OAI26BSD; 29 passages across 3 sources. Counting explicit source-key occurrences in paragraphs after the conventions and before References, OAI26lib has the largest share, 27 of 46 citation occurrences (TSF 13, BSD 6). No copied prose found; module arrangement and TSF contents compared: no one-to-one chapter plan.

Research link: The README and OpenAI (2026), OAI26TSF Theorem 15.1 and §8.2.6, connect these contracts and entropy bounds to interpolation at retained places in an arithmetic-square construction, used in the collection's conditional programmes for elliptic L-functions and Tate–Shafarevich finiteness. The formal source carries the stated intermediate targets.

Scope: in scope by a maintainers' decision — decision 1, “Roadmaps whose headline targets and central notions,” covers the OpenAI/math formal collection carrying these targets. It meets the unrefereed-publication, personal-mathematics and fit tests here. The objects and conclusions are mathematics: number fields, length categories and entropy inequalities. The foundational gap to pinned carriers is exposed by the earlier supplier chain, including R01.

## Source issues

- none

## For the human reviewers

- No source-licence determination was made beyond the manifest's recorded Apache-2.0 author-repository status. There is no Lean file under review from which to assess copied binder-level formalization; that check remains for the package stage.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b3fb535e01c2f837abe3e6c4e0aa7ab265ed8e90", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartIII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
