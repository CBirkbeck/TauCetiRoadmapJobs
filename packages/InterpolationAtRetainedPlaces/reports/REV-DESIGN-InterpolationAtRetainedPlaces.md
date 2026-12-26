<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46294#issuecomment-8089540042 -->
Review (codex) of f39c9e7

Verdict: needs_changes

**Source independence:** 20 selected statement/definition/proof-route passages compared with 2 sources (OAI26lib and OAI26TSF); no copied prose passage identified. OAI26lib has the largest share, appearing in all 22 primary target-locator paragraphs. Its module organisation, rather than a book table of contents, was compared: the roadmap groups modules by mathematical outputs. The dependencies force marks before marked packets and loads before wheels; the dial is an independent branch. No chapter-by-chapter prose arrangement was identified.

**Research link:** The README and OpenAI (2026), OAI26TSF Theorem 15.1, connect these entropy, lattice-value and restriction-system tools to interpolation at retained places; Theorem 8.19 supplies the manuscript's simultaneous-divisibility comparison. The formal Frost and Rectangle files state the local headline interfaces. This review does not certify the later arithmetic assemblies.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI mathematics collection carrying the ceiling, spin, dial and discount. The subject is mathematics: entropy inequalities, number-field lattices and linear restriction systems. The source signatures were read in openai/math; native finite counting and localisation connect its lowest layer to Mathlib. The decision supplies the publication and fit exception.

1. **F01** (P1) Five essential supplier roadmaps have no accessible units in the supplied repository state.

   An implementer cannot obtain the coordinates, live slots, length categories, legality calculus or stage interfaces on which the headlines depend. In `packages/InterpolationAtRetainedPlaces/design/README.md`, lines 848–851 require RestrictionSpacesOfStationsPartII §§1.1 and 1.3; lines 864–866 require SimultaneousArithmeticRealization §§2.8, 3.12, 3.13 and 3.15; lines 880–890 require HyperfiniteLengthCategories §§4.9–4.12, HyperfiniteLengthCategoriesPartII §§1.2, 1.4, 2.6, 2.7 and 4.12, and HyperfiniteLengthCategoriesPartIII §§2.4, 2.7, 3.10, 3.12, 3.13, 4.15 and 4.17. Each corresponding `roadmaps show` lookup returns no roadmap on main or in an open roadmap pull request. The supplied main tree, open-roadmap list and board-package index supply no readable copy of these five. Their names in the merge order do not supply their statements. The plan's `gaps` array is empty (line 1297).

   Resolve these interfaces to their actual owning texts before acceptance. If the names represent work that has not yet been supplied, the design must explicitly plan the necessary statements with an eligible owner and matching prerequisites, rather than claim they are supplied today. Keep the general interfaces: replacing coordinates or length categories with route-specific substitutes would not repair this. This finding concerns the supplied state, not a claim that these roadmaps have never existed.

2. **F02** (P2) The mesh-coupon definition binds the cell endpoint and its value to the same symbol.

   This changes the object used to prove the discount. In §5.22, line 666, the cell already has fixed endpoints `(a_i, b_i)`, but the coupon then chooses “reals a_i” and uses `Value(D_i, w, E, (a_i, b_i), f, a_i)` and `(1/a_i − 1/b_i)·a_i`. OAI26lib, `Rectangle/Probe/Value.lean`, `Mesh.Coupon` (extraction lines 34–38), instead fixes the band `g.cell i` and independently chooses its value. For a cell `(1,2)` and a value 0, the correct summand is `(1 − 1/2)·0 = 0`; interpreting the new binder consistently gives the band `(0,2)`, which is not a band, while retaining the endpoint throughout forces value 1 and summand 1/2. These are different objects, not equivalent notations.

   Keep the fixed endpoints and call the chosen values `ρ_i`: require `Value(D_i, w, E, (a_i,b_i), f, ρ_i)` and `r ≤ Σ_i (1/a_i − 1/b_i)·ρ_i`. Make the same substitution in route step 6 and the zero-digit Check. The cell `(1,2)`, value 0 then remains a valid zero-digit coupon with total value 0.

3. **F03** (P2) The five-cell depth Check rounds an exact endpoint upward.

   The second computation in the Check of §5.22, line 689, gives the wrong value for its defined sum. For `p=3, N=5, h=2, μ=3/10`, the five depths are exactly `(9,11,13,17,20)`: the last quotient is `2·3/(3/10)=20`, not a number just above 20. The five contributions are approximately `(0.532597783, 0.522546904, 0.495737412, 0.520394878, 0.491461879)`, totalling `2.562738857`, not `2.587312`. The printed value is obtained by replacing the final depth 20 with 21; its excess is `0.3·(3^(−4/5)−1/3) ≈ 0.024573094`.

   Replace the sum by `≈ 2.562739` and record the depths, preserving the correct upper bound `≈ 3.037151`. Compute the last endpoint as exactly 3 before applying the ceiling. This also makes the Check detect the relevant rounding error.

4. **F04** (P2) The design replaces two filed citations of the rebates roadmap.

   The filed text, board issue 41808, §16 imports the pane/probe material through PressureLawsAndTaggedPacketsPartIV §7, and §19 imports its coupon bound through §7(3). In the present numbering this is §3.7. Its actual text at pull request 8422, `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartIV/README.md`, §3.7 route step 3, line 337, explicitly describes coupons and states the bound with the same dimension, digit, depth and mesh-error factors. In this design, §5.16's needs at line 573 instead names RestrictionSpacesOfStationsPartV §1.1, and §5.19's needs at line 654 instead names §5.22; the exact contracts at lines 827–830 omit §3.7 entirely. The historical relationship remains only in commentary.

   Retain the filed citation to PressureLawsAndTaggedPacketsPartIV §3.7 alongside the newly explicit providers, and explain that §5.22 isolates the intermediate statement used in that route. Likewise retain the filed provenance of the pane/probe interface in §5.16. This does not require deleting §5.22 or changing its mathematics. It preserves the filed supply relationship while distinguishing the intermediate interface from the supplier's headline Rebates theorem.

5. **F05** (P2) Several prerequisite citations omit the section sign required to identify the supplier edge.

   The prerequisite prose contains bare supplier/id combinations that the scheduling grammar cannot safely distinguish from local ids. Examples are `RestrictionSpacesOfStationsPartII 1.3` in §2.9, line 311, the repeated `HyperfiniteLengthCategoriesPartIII 3.12` in §4.15, line 526, and the four bare SimultaneousArithmeticRealization ids in §6.20, line 724. The same pattern occurs in §§3.12, 3.14, 5.19, 6.21 and the corresponding Dependencies paragraphs. For example this design has a local §3.12 as well as a citation of the supplier's §3.12; the two prerequisites have entirely different subjects.

   Write the full name and sign for each citation, for example `RestrictionSpacesOfStationsPartII §1.3` and `HyperfiniteLengthCategoriesPartIII §§2.4, 3.10, 3.12 and 3.13`. Apply the correction to both Needs and Dependencies. This is separate from R01: correct syntax still cannot supply an unavailable roadmap.

**Summary.** Changes are needed: several essential supplier interfaces cannot be resolved in the supplied repository state, and the mesh-coupon definition identifies two independent parameters. The review also finds an incorrect numerical Check, a departure from filed supplier citations, and mechanically ambiguous prerequisite citations. There are two small corrections and no format notes; this is not a certification of the unavailable supplier interfaces.

## C01 — The planned Lean file includes common-denominator statements that are already library applications.

The Formal statements paragraph, line 54, promises signatures for §1.2(a) and §3.14(a). The former is directly `IsLocalization.exist_integer_multiples_of_finite`, opened in `Mathlib/RingTheory/Localization/Integer.lean:105`; the latter uses `exists_integral_multiples`, opened in `Mathlib/RingTheory/DedekindDomain/IntegralClosure.lean:115`, followed by taking the absolute value of the integer. These are supplier facts, not the roadmap's deep acceptance tests. Omit them from the planned `Suggested.lean` (or delete them there if already generated). Keep their mathematical explanations and library citations in the README. No Lean file exists in this design to probe or edit.

## C02 — The two-map clearing locator misspells the source declaration.

The locator for §1.2, line 107, and its plan entry use `exists_recast2`. OAI26lib `Frost/Shade.lean`, extraction line 55, names it `exists_recast₂`. Use the actual declaration spelling so the locator is searchable; the mathematical statement is unchanged.

## Verified sound

Read all 22 numbered design sections and the 21 numbered sections of the filed text. Read the plan's target statements and supplier list. No computational algorithm, route-specific prime restriction, machine path, or edit of a supplier is proposed in the inspected design. No previous review or maintainer note was supplied. The design is not a second copy of a roadmap found on main.

The following are computations, not proofs of the general theorems. The table includes every seeded target, all four opening headlines, and the numerical and definitional findings.

| Statement | Instances tried | Values on the two sides | Result / change |
| --- | --- | --- | --- |
| 1.1 mark laws | zero group; nowhere predicate on zero map | every map = 0, hence mark = true; nowhere(0) = false versus required true | Trivial-group and negative-control Checks hold |
| 1.2 clearing | K=ℚ, f=(1/2,1/3), d=6 and 12 | cleared vectors (3,2), (6,4); 12·(3,2)=6·(6,4)=(36,24) | Independence equation holds |
| 1.3 hue orders | t=0.3,0.2; n=5 and 0 | ceil(1.5)=2 ≥ ceil(1)=1; both orders 0 at n=0, ideal power 0 = whole ring | Correct direction and zero order |
| 1.4 mask | A=1, u=2, v=5, one lane | v−Au=3=v−u; A_12=1 sends row 1 to lane 2 | Sign and coupling correct |
| 2.5 packets | entropy e=3, slicing by 0/id; meld e=2,3 | 3−0=3; 3−3=0; 2+3=5 | Checks agree with reveal and product laws |
| 2.6 columns | empty index; diagonal with ent y=2 | 0≤0; ent x=2≤4, mean 1≤2 | Nonemptiness for a selected column is explicit |
| 2.7 integer boxes | x=0,1,2,2.5; X(1)²; x=−10 | sides 1,3,8,13; log 9=2 log 3=2.197224577; log 1=0>−9 | Stated hypotheses distinguish the negative case |
| 2.8 small decks/cube | w=z=3; one-dimensional w=1 cube | 2e³=40.171074≤e⁴=54.598150; support {0,1,2}, ent=log 3=1.098612≥1 | Correct |
| 2.9 ceiling/profile | D=2, bands (1,1.5),(1.5,2), t=(1/2,1), n=4 | orders (2,4); length 1.961658506 = nΣtℓ; breadth 6≤10 | Correct normalisation; empty profile length/breadth 0 |
| 2.10 cap/coat | one lane, surcharge 1, n=2,t=b=1, u=v=0 | slush=1+100 log 11=240.789527; mcap=242.789527; zero signal entropy=0 | Bound positive; empty sum fits |
| 2.11 chunks | m=3,b=2; 7,1 and 10,1 | modulus 3; chunks (2,0), distance 6<e²; chunks (0,0), distance 9>e² | Separation and necessity of distance bound hold |
| 3.12 swatches | ℚ(i), basis (1,i); 3 blocks, 2 lanes, ht=12 | radius bound 10·2=20; tiling radius 3, chosen radius≤4; 12/3=2·12/6=4 | Correct scaling |
| 3.13 spin | D=2,L=1,m=1,ℓ=log2,g=1,u=v=0,w=10 | 2(20−log2−2/e)=37.142187874; w=−1 fresh rod desk gives 0≥−C | Ready bound and unrestricted rod widths agree |
| 3.14 twist | K=ℚ,A=1/2,d=2,p₁=1,p₂=−1 | twist=−3=2(−1−1/2); flare=12.693147; e^(flare−4)=5961.915974>3 | Denominator and sign correct |
| 4.15 dial | two one-dimensional summands at a notch | projector diag(1,0), rank=1=dim fore; complement rank=1; endpoint ranks 0 and 2 | Correct increasing convention; reversed endpoint product 0≠id |
| 5.16 hearing/blends | k_D=0; coefficients (2,3), constant payload 4 | ideal=R, dual=R^N; admissible value ρ≤0; blend=2·4+3·4=20=(2+3)·4 | Degenerate pane and linearity correct |
| 5.17 posted tags | cabin order 0; K=ℚ | branch power=1, every divisibility true; ghost=F; one-colour product=its single factor | Correct |
| 5.18 weave | cabin order 0 | Θ=F^L; weave=T^I; both lengths=0 | Correct |
| 5.19 discount allowance | D=2,L=m=b=n=1,p=2 | naive=5.545177444; lint=3.511474544; total=9.056651989 | Matches expanded allowance; subtraction is of fee−lint |
| 5.22 coupon definition | fixed cell (1,2), value 0 | correct weighted value 0; literal reused binder gives invalid band (0,2), or fixed binder forces value 1 | R02 |
| 5.22 price/depth | p=2,N=10,h=1,μ=.01 | depth sum .720167335≤.752896754 | Correct |
| 5.22 price/depth | p=3,N=5,h=2,μ=.3 | depths (9,11,13,17,20), sum 2.562738857≤3.037150637; printed sum 2.587312 | R03 |
| 6.20 codes | masses 1/2,1/3, volume≤1; bits=0 | counts by length 1+2+4+1=8; roll size 2=2^(0+1) | Correct |
| 6.21 product ores | empty family; factor dimensions 2,3 | count/cap/dimension 0; product dimension 2+3=5 | Correct algebraic boundary checks |

Source sampling: the 15 seeded targets were compared with the formal declarations listed below. These checks concern statement support and binder hypotheses, not independent verification of all proofs in the external development. Finite alphabets, finite lane sets, nonempty block sets, Galois and PrismAPI hypotheses were checked where the displayed signatures require them. No author-labelled unverified locator was found in the plan.

| Targets | Source declarations read at OAI26lib commit 25d68c0 | Outcome |
| --- | --- | --- |
| 1.1 | Frost/Mark.lean, Mark, accepts, neg, add, of_sub, sum, pull, all, both, Stronger | Supports the predicates and closure laws |
| 1.2 | Frost/Shade.lean, Clears, exists_recast, exists_recast₂, pass_iff, shade, shade_iff | Supports statement; C02 spelling |
| 1.3 | W/Tag.lean, tag_mul_cancel; Frost/Crayon.lean, entry, hue, hue_mono | Nonzero scalar and Galois/PrismAPI hypotheses present in source |
| 1.4 | Frost/Crayon.lean, spray, maskMap, act_palette, dyeMask_vanish | Same sign and coupling condition |
| 2.5 | Frost/Packet.lean, Sprig, clasp, meld, route, slice_kernel, foldPackets | Same Grading-based constructions |
| 2.6 | Frost/Shard.lean, subarray, big_column, Sink, Envelope, Load, quote | Nonempty indices and per-block factors agree |
| 2.7 | Rectangle/Tin.lean, side, In, mod_inj, log_card, log_card_le | Same real widths and finite/nonempty counting hypotheses |
| 2.8 | Rectangle/Capacity.lean, Small, ent_le, cube, ent_cube, support_cube | Same good-flow and injectivity requirements |
| 2.10 | Frost/Coat.lean, Fits, Bounds, cap, masked_cap, coat | Same surcharge and enlarged widths |
| 3.12 | Frost/Swatch.lean, mono_paint, all_paint, align, direct_load; Analytic/Box.lean, rad_bound | Same order positivity, width thresholds and dimension factors |
| 3.13 | Frost/Spin.lean, Wheel.Ready, rod_block, spin | Same joint injectivity and all-real u,v |
| 3.14 | Frost/Twist.lean, Denomu, exists_denomu, twist_K, twist_tag, flare, twist_size | Same positive denominator and flare constants |
| 5.16 | Rectangle/Probe/Blend, HueLink, Reel, Salvage; Local/Dual, dual_dual | Reach and finite-dimensional coefficient pairing match |
| 5.19 | Rectangle/Sale.lean, Discount; Mail/Price.lean, lint_covers, discount | Same additive lint and weighted saving |
| 5.22 | Rectangle/Probe/Value.lean, Value, Mesh.Coupon, Mesh.price; Scan, Tune, Depth | Price supported; definition needs R02 |

Additional formal statements read include Frost/Ceiling, Granule and Dial, Mail/Braid and Salvo, and EllipticRank/Flux/Rich, Broad, BroadGate, Pool and OrePi. OAI26TSF printed pp. 172–176 support the box, identity-mask, one-record and cokernel comparisons; Theorem 8.19 explicitly distinguishes the wide-output bound from the positive-part bound in its third case. Theorem 15.1 and Definition 15.2 were read at printed p. 399. These manuscript comparisons are not substitutes for the formal declarations' different hypotheses.

Pinned library evidence: `IsLocalization.exist_integer_multiples_of_finite` in `Mathlib/RingTheory/Localization/Integer.lean:105`; `exists_integral_multiples` in `Mathlib/RingTheory/DedekindDomain/IntegralClosure.lean:115`; `Ideal.absNorm_mem` in `Mathlib/RingTheory/Ideal/Norm/AbsNorm.lean:361`; `NumberField.Embeddings.card` in `Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean:61`; `IsGalois.card_aut_eq_finrank` in `Mathlib/FieldTheory/Galois/Basic.lean:106`. The embeddings count requires an algebraically closed target and the automorphism count requires Galois; the README uses ℂ and a Galois number field respectively.

Ownership was searched by common denominators, mesh coupons, wise restrictions and product ores across the available roadmap collection, and by the specialised carriers in the pinned Tau Ceti. The common-denominator results are already Mathlib inputs. Meshes and scanners are explicitly owned by RestrictionSpacesOfStationsPartV §1.1; that roadmap's boundary distinguishes them from the inline route of PressureLawsAndTaggedPacketsPartIV §3.7. The latter explicitly says its intermediate objects are not separately stated; therefore isolating an intermediate interface is not itself a second roadmap or a reason to delete §5.22. No shared-id conflict or dropped-id overlap was found in the supplied overlap information.

Overlap check: read RestrictionSpacesOfStations (pull request 9131), RestrictionSpacesOfStationsPartV (9182), RestrictionSpacesOfStationsPartVI (9166), GlobalAndLocalRegisters (9167), PressureLawsAndTaggedPacketsPartIV (8422); kits/stamps/radial views belong to RestrictionSpacesOfStations, meshes/panes/scanners/lands/berths to its PartV, fair-boat dyes to its PartVI, registers/ores/mills to GlobalAndLocalRegisters, flow calculus/rebates to PressureLawsAndTaggedPacketsPartIV; this roadmap owns desk marks, wise-system dials and the explicit coupon interface. The main-vocabulary and results/headings closest lists were empty.

The dependency command returned:

    candidate: InterpolationAtRetainedPlaces is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartV (the intake inserts it when its design is accepted)
    depcheck: 153 roadmaps, 806 edges, 0 problem(s)

The section command returned:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); SimultaneousArithmeticRealizationPartII (#8905 at 31ebd7a); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); RestrictionSpacesOfStations (#9131 at 6d21986); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); RestrictionSpacesOfStationsPartIV (#9137 at b1f4b7f); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); SimultaneousFeasibilityOfPrices (#8975 at a3ca37f); GlobalAndLocalRegisters (#9167 at 7c69287)
    sections: 0 finding(s) against 8addeac9c57a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Neither command reports an upward edge or cycle. These outputs do not establish the five unavailable suppliers in R01.

The opening headlines are the entropy ceiling, spin, discount and dial. The subsidiary endpoint results named for the planned Lean docstring are the coat, lattice value, mesh price and product ores. This design has no Suggested.lean; elaboration is **not available (this lane does not elaborate; say so in the report)**. No build, one-tactic probe or elaborated-type check was run. C01 is a reading-based check of the planned acceptance-test contents, not a report of a successful Lean probe.

Downstream use: entropy ceiling, 5 clauses: finite lane coordinates → §2.9 and RestrictionSpacesOfStationsPartII §1.3 (unresolved, R01); separated profile → §2.9(a); tags → §1.3; Harvest bound → PressureLawsAndTaggedPackets §2.6; explicit ceiling → §2.9(b).

Downstream use: ready wheel, 5 clauses: nonempty blocks and joint injectivity → §3.13; pads in boxes and tagged → §3.12(b),(c); bounded rods → §3.13(a); entropy lower bound → §3.13(b); height bound → dutyB and §3.12(b). The coordinate interface remains subject to R01.

Downstream use: discount, 6 clauses: atlas and cells → RestrictionSpacesOfStationsPartV §1.1; integral message/Note → its §3.16; land containments → its §§1.2, 2.7, 2.8, 3.10; lattice values → §5.18; weighted coupon price → §5.22 (R02); read and averaged saving → §5.19, with the coordinate supplier unresolved under R01.

Filed text: 21 sections compared; departures: R04.

## Filed text

The following rows refer to the filed text of board issue 41808. The status labels T1/T2 and the original conditional clauses remain; primed clauses are additions, not replacements.

| Filed section | Design section | Disposition |
| --- | --- | --- |
| 1 | 1.1 | reworded |
| 2 | 1.2 | reworded; common denominator cited to pinned Mathlib |
| 3 | 1.3 | reworded; original PrismAPI clauses retained |
| 4 | 1.4 | reworded; palette renamed wire mark |
| 5 | 2.5 | reworded |
| 6 | 2.6 | reworded |
| 7 | 2.7 | reworded |
| 8 | 2.8 | reworded |
| 9 | 2.9 | reworded |
| 10 | 2.10 | reworded; cap renamed mcap |
| 11 | 2.11 | reworded |
| 12 | 3.12 | reworded |
| 13 | 3.13 | reworded |
| 14 | 3.14 | reworded; common denominator cited to pinned Mathlib |
| 15 | 4.15 | reworded |
| 16 | 5.16 | mathematics reworded; supplier citation not carried, R04 |
| 17 | 5.17 | reworded |
| 18 | 5.18 | reworded |
| 19 | 5.19 | mathematics reworded; supplier citation replaced, R04 |
| 20 | 6.20 | reworded |
| 21 | 6.21 | reworded; read renamed yield |

## Beyond the filed text

The design adds the explicit mesh-coupon section §5.22, primed forms discharging PrismAPI through its named proof, computed Checks, a layer guide and ownership/terminology distinctions. Its expansion of the finite common-denominator citation uses Mathlib rather than introducing a new result. The new coupon definition and one new Check require R02–R03.

Source independence: 20 selected statement/definition/proof-route passages compared with 2 sources (OAI26lib and OAI26TSF); no copied prose passage identified. OAI26lib has the largest share, appearing in all 22 primary target-locator paragraphs. Its module organisation, rather than a book table of contents, was compared: the roadmap groups modules by mathematical outputs. The dependencies force marks before marked packets and loads before wheels; the dial is an independent branch. No chapter-by-chapter prose arrangement was identified.

Research link: The README and OpenAI (2026), OAI26TSF Theorem 15.1, connect these entropy, lattice-value and restriction-system tools to interpolation at retained places; Theorem 8.19 supplies the manuscript's simultaneous-divisibility comparison. The formal Frost and Rectangle files state the local headline interfaces. This review does not certify the later arithmetic assemblies.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI mathematics collection carrying the ceiling, spin, dial and discount. The subject is mathematics: entropy inequalities, number-field lattices and linear restriction systems. The source signatures were read in openai/math; native finite counting and localisation connect its lowest layer to Mathlib. The decision supplies the publication and fit exception.

## Not verifiable

- The exact supplier contracts of the five roadmaps in R01 cannot be checked at the supplied heads: no readable supplier text is present. Accordingly, the whole supplier audit and the associated downstream interfaces are not certified by this report, despite the zero-result mechanical checks.
- There is no Lean file at this stage and this lane does not elaborate. Assertions about all absent formal carriers are not a substitute for the package-stage signature audit.
- OAI26BSD's comparison locators were located in the cached extraction, but its entire scope comparison, and every clause of the later production assembly, were not independently verified. They are not used as evidence for a mathematical finding here.
- The full external formal development was read selectively as source text, not rebuilt. The scope decision does not turn this into an independent verification of its arithmetic end theorems.
- Initial fetch failures for two formal modules were resolved by subsequent legal fetches at the same commit. No unresolved source request remains.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f39c9e7ed29663b6cfe9b6fc75bd842dc5ed0620", "job": "REV-DESIGN-InterpolationAtRetainedPlaces", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
