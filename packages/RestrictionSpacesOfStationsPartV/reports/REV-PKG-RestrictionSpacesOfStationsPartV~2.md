<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45859#issuecomment-8082380409 -->
Review (codex) of 9720dc0

Verdict: accepted

**Source independence:** 20 passages compared with OAI26lib this round (the fifteen sampled sections plus 0.22, 1.3, 1.5, 2.7 and 4.19), with no copied explanatory prose identified; the previous seven manuscript provenance comparisons are retained, not represented as fresh source readings. OAI26lib has 22 of 22 numbered-target locator blocks, plus seven separate manuscript comparison entries elsewhere. Its module arrangement was compared with the roadmap: atlas→measure/lands→volume→berths→depth and match→selector→node are forced by the needs lines. The weighted-family generalization and native-integration interface are separately motivated by those uses, not a chapter-by-chapter summary.

**Research link:** The README connects these local lattice lengths, separation depths and node volumes to OpenAI (2026), OAI26TSF §§16.1–16.2 and OAI26BSD §§3.33–3.34, and through Part VI to its named rank and Tate–Shafarevich programme. This records the roadmap's research connection, not independent verification of those end results.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal collection carrying the station, berth and node results. The field is mathematics (number theory, module indices and nonstandard integration); publication and importance/fit are covered by that decision. Layer 0 connects directly to pinned Mathlib submodules, indices, logarithms and finite sums.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The previous depth-sign finding is repaired: positivity before taking residues is no longer confused with strict positivity afterwards. The sampled mathematical checks and Lean elaboration pass, with no new finding, small correction or format note. Several suppliers remain available only as board designs; that verification limit is recorded below.

## Previous finding

F01 (also called R01 in the previous review's table): **repaired**. In the Check of 3.13, `packages/RestrictionSpacesOfStationsPartV/README.md`, line 562, the replacement says “strictly decreasing exactly when res(fare(p, e)·ν_s) > 0” and “dep(s, p, a.twist 1) = dep(s, p, a)”. Both clauses follow from the unchanged theorem 3.13(d). The added witness uses band (1,2), thickness 1 and e=n: ν=1/2, load=1 and res((log p)/2)≥1/4. The theorem gives negative depth, whereas reversing its sign would give positive depth contrary to berth containment and monotonicity of drag.

The source confirms subtraction of the residue: OAI26lib, Rectangle/Dock/Keel.lean, wharf_twist, lines 101–105. HyperfiniteLengthCategoriesPartII §2.6(b), `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, lines 896–906, identifies equal residues with tiny differences for moderate arguments and fixes rational constants. RestrictionSpacesOfStationsPartII §§1.1 and 1.6, `packages/RestrictionSpacesOfStationsPartII/design/README.md`, lines 50–79 and 192–208, supply the live example and validity under twisting. No filed theorem changed. A search of the other residue/sign passages found that 1.5(e), 3.14(e),(g) and 4.19(f) explicitly assume the requisite residue inequality; they do not repeat the repaired inference.

## Verified sound

The package contains 22 numbered targets and no supplier additions (`additions.json` is empty). The Lean file contains two genuine definitions and five theorem targets. No sorry'd data, options, computational procedure, roadmap import or free predicate standing in for a missing construction occurs there. The metadata's `core = true` agrees with its number-theoretic subject. The two Mathlib imports exist at the pins.

Elaboration of `packages/RestrictionSpacesOfStationsPartV/Suggested.lean` from the content checkout returned exit 0, with exactly five `declaration uses sorry` warnings and no others. A separate copy tested **every** sorried theorem with `simp [weightedLength, weightedDebt]`, `rfl` and `infer_instance`; none closed. That copy also elaborated `#check @name` for all seven declarations. All ring, module, finite-index, monotonicity and endpoint hypotheses remain in their types. The scratch probe emitted unused-simp-argument warnings in addition to its expected sorry warnings; these are not warnings of the package file. The index lemmas below operate on one component, so none alone is an `exact` proof of the weighted-sum statements. No padding was identified.

Headline coverage: weighted lengths and debts (0.22) and geometric telescoping (0.23) are stated in Lean. Atlas existence (1.1(b)), floor volume (1.6(h)), clearing (3.11), depth (3.13(d)) and node volume (4.19(e)) are named in the module docstring with the absent internal station/prism carriers. Their absence is not filled by scalar substitutes. The new general weighted calculus admits arbitrary rings and modules, empty families and arbitrary real weights for identities; monotonicity alone requires nonnegative weights.

### Computed adversarial checks

The unchanged rows below retain the previous review's **computed** instances, as permitted for untouched text; they are not upgraded into proofs by testing. The sampled formulas were read again against the statements and sources. The geometric-mesh remainders, altitude and new depth witness were recomputed this round: respectively 0.038545977555, 0.028918902639, 0.061933612059 and −0.346573590280. Finite mesh models test the standard atlas formulas, not all the nonstandard station hypotheses simultaneously.

| Statement | Instances tried | Values on the two sides | Result; change |
| --- | --- | --- | --- |
| 0.22(a), weightedLength_add | ℤ, weight 1, 4ℤ ≤ 2ℤ ≤ ℤ; zero index type | log 2 + log 2 = log 4 = 1.386294; empty sums 0 = 0 | Pass |
| 0.22(a), finiteness | 0 ≤ 2ℤ ≤ ℤ | 0 + log 2 = 0.693147 versus 0 | Correctly excluded by commensurability |
| 0.22(b),(d) | X=4ℤ, Y=2ℤ, E=3ℤ | intersections 12ℤ,6ℤ; both indices 2 and both lengths log 2 | Pass |
| 0.22(c), weightedLength_le_of_commensurable | W=4ℤ, X=2ℤ, Y=Z=ℤ | log 2 ≤ log 4; with weight −1: −0.693147 > −1.386294 | Nonnegative weights necessary |
| 0.22(e), weightedLength_comap_eq_map | multiplication by 2; X=ℤ,Y=4ℤ; zero map | both indices 2, both lengths log 2; zero map gives index 1 on both sides, lengths 0 | Pass |
| 0.22(f), weightedDebt_add | X=2ℤ,Y=3ℤ,Z=ℤ | log(2/3)+log 3 = log 2; reversed debt −log(2/3) | Pass |
| 0.23, telescoping_geometricMesh | δ=log(2)/10, α=1.05, β=1.9 | log difference minus 8δ = 0.038545978 in [0,0.138629436]; reciprocal remainder 0.028918903 ≤ 0.136711357 | Pass |
| 0.23 endpoints and monotonicity | α=β=2^(3/10); f=−log on preceding band | empty sum and difference 0; decreasing f gives −0.038545978 < 0 | Pass; negative control rejects decreasing f |
| 1.1 atlas/ceiling | p=2, N=3 or 2, n=1; μ=.01, b_i=1.5, h=1.001 or −1 | err .259921 ≤ .367879; .414214 > .367879; depth 151 gives 1.5015 ≤ 1.51 ≤ 1.5115; negative h gives depth 0 | Pass |
| 1.2 lands/floor | empty lanes; K=ℚ, one lane, crate C(1,1) | empty vectors give index 1 and length 0; one lane gives index q and length μ | Pass |
| 1.3 measure/clipping/fog | p=2,N=10; fog (3,3.8) | mass .717734625 between .693147181 and .742896754; fog cells 6,7,8, mass .215320388; log ratio .236388778 ≤ .358867313 | Pass |
| 1.3 lap uniqueness | one cell, interval (.9,9.5) | three layers [1,2],[2,4],[4,8] instead of one; log(9.5/.9)−log 2 > 2log 2 | Correctly excluded by β≤pα |
| 1.4 native integration | counting H points, f=1/H, g=0, 1/H tiny | pointwise residues 0=0, integrals 1 versus 0; zero measure gives 0=0 | Mass hypothesis necessary |
| 1.5 pulses | h=−1; rhythm 8 | pulse −1 has height 0 versus −1; rhythm 8 has heights in [2bar,2bar+8/n²] | Nonnegative h necessary; correct factor 2 |
| 1.6 floor headline | empty I, I=L, I=L⊔L | multiple 0,1,2; volumes respectively 0, approximately 2bar³, approximately 4bar³; density normalization cancels [k:ℚ] | Pass under stated moderate-multiple hypothesis |
| 2.7 rods | r(x,y)=x+y, X=O×0,Y=0×O; r=U on a cabin | image of meet 0 versus meet of images O; cabin pullback and image indices both q^[k:ℚ] | Correctly states joins for images; volume agrees |
| 2.8 winds | p^(−1); integral scalar 1 versus 1/p | O maps to p^(−1)O, strictly larger; 1 preserves O, 1/p does not | Nonnegative exponent/integrality restrictions necessary |
| 2.9 walls/bows | wall(j,8)+U^4 wall(j,2); bands (1.05,1.9),(1.9,3.8) | surviving generators p^j,U^(6beat), wall(j,6); common active cells 1–8 give nonzero product | Pass; separation hypothesis necessary |
| 3.10 rooms | p=2,N=10, band (.55,.9) | active cells 2–7, lap −1, pitches .615572 through .870551; unlit order 0 gives ghost=F | Pass; natural-only shifts fail |
| 3.11 clearing headline | ℚ(i),p=2,m=3; unramified p; ℚ(√−3),p=3 | cl=1, sepBill=6, ratioBill=3, fullBill=9; unramified sepBill=0; at 3 ceil(1/2)=1 versus floor(1/2)=0 | Pass |
| 3.12 gaps/altitude | one lit lane, m=1; band (3,3.8) | positive U-gap [k:ℚ]μ, reversed gap its negative; altitude integral .061933612 versus .070175439, remainder .008241827 | Pass |
| 3.14 score/exchange | p=3,j=1,e=2,n=10; ratio mode x=1,y=−e_j | score(2e_j)=2log 3/10=.219722458=fare(3,2); ratio tax and e_jx+y both 0 | Pass |
| 3.15 grids | i=0; m=2,k=1,d=e_j | grid(0,d,K)=K; e_jk+d=2e_j=e_jm and X_j² lies in (p,U^e_j) | Pass |
| 3.16 tax/visa | shift increment 1, A=1; A=p | scalar tax factor p^(−1), absolute value p>1; compensated factor p^(−1)p=1 | First rejected, twist visa admitted |
| 4.17 lens matches | p=2,k=1, bands (1.05,1.9),(2.1,3.8) | active cells both 1–8; shifts 0 and 1; k=0 would make both shifts 0 | Pass; positive k necessary |
| 4.18 selector | residue coordinates (a,b), focus (1,0) | fx=(a,0), x−fx=(0,b); opposite focus gives sum (a,b), identity | Pass; records the direction of the two ghosts |
| 4.19 node headline | p=3,k=1,bands (1,2),(3,6), thicknesses 1 | ν_t=1/6; both node formulas log 3/6=.183102048; m_t=5,p^k=2 requires j=3, giving 5≤6 | Pass |
| 4.20 trim/notch | q=0,m≥1; all weights w=0 | notch order min(m,max(0,1))=1, not 0; inverse diagonal product 1·1=1 | Pass |

| 3.13 repaired depth Check | e=1, valid a, live s, p in menu | fare·ν=(log p)ν/n is tiny; res=0; dep(a.twist 1)=dep(a)−0=dep(a) | Pass; previous F01 repaired |
| 3.13 repaired sign witness | band (1,2), thickness 1, e=n, a=canon | ν=1/2, load=1; res((log p)/2)≥1/4; dep≤−1/4<0; at p=2: −0.3465735903 versus 0 | Pass; opposite sign contradicts drag≤0 |
| 1.2 lands, rank zero | I empty, any chip | F^I is zero; O^I=Fl=0; index=1, length=log 1=0 | Pass |
| 4.18 selector direction, explicit coordinates | residue coordinates (2,3), focus (1,0) | fx=(2,0), x−fx=(0,3); reversed focus gives (0,3); sum=(2,3) | Pass; opposite selector violates the stated ghost direction |

### Source sample

All fifteen seeded targets were compared with the indicated declarations at commit 25d68c0. These are Lean file/declaration locators, not printed theorem or page numbers. The cached files identify that commit; no claim about a newer version is made. The “located” Probe and Local files were also inspected where they support the sample. Generalizations 0.22 and 0.23 have their own routes; the formal collection does not purport to state their full new generality.

| Target | OAI26lib locator read | Specific hypothesis or conclusion checked |
| --- | --- | --- |
| 0.23 | Rectangle/Probe/Clip.lean, cutpoints, telescopes, clip, clip_ell, clip_mu; lines 21–55, 85–103 | monotone function, upper endpoint increment bound; source band is slim; README's general mesh route handles coincident endpoints |
| 1.1 | Engine/Atlas.lean, Atlas, Nonempty, Chip.fits; lines 21–40, 53–68; Probe/Mesh.lean, fine; Probe/Depth.lean, ceilDepth_fit/over | PrismAPI, arbitrary atlas parameters, positive mesh, nonnegative input only for the upper ceiling bound |
| 1.2 | Engine/Land.lean, Land, earth, sea, modular-lattice instance, holds_sup; lines 25–39, 85–89, 137–141; Probe/Crate.lean, rix_crate | family of submodules, chipwise lattice, floor containment and finite crate index |
| 1.4 | Engine/Mass.lean, Native, eval_monoNative/addNative/subNative/mulNative, bounds_aux, eval_aeqNative; lines 40–109 | native integrands; no slim-support assumption; moderate mass required for approximation |
| 1.6 | Engine/Mass.lean, density_all, vol_constant, vol_all; lines 143–177; Engine/Volume.lean | hyperfinite lanes and moderate multiple; normalization cancels degree and number of lanes |
| 2.8 | Deck/Wind.lean, comm, le_iff, pull, vol; Deck/Gust.lean, ballast_le_nat/anti; Deck/Nib.lean, nib_le | localization linearity; integer winds but natural exponent for unconditional shrinking; integral matrix entries |
| 2.9 | Deck/Box.lean, wall_cross, wall_6, cross_6; lines 44–74 | stroke addition, j≤K for cross_6, modular-lattice argument |
| 3.10 | Dock/Room.lean, room, slot_lap, room_part, fog_of_sub; lines 29–82 | clamp by J, zero order off the active cells, bound s.b≤b for the pitch statement |
| 3.11 | Dock/Clear.lean, berth_sep/ratio, fullBill_ratio, berth_low/high; lines 23–62 | all slots and primes, sum of bills and direction of both containments |
| 3.12 | Dock/Totals.lean, delta_gust/ballast/sep; Dock/Altitude.lean, altitude_clip/mass/total; Dock/Fares.lean, vol_gust, debt_ballast/sep | square of runs for separation, reciprocal pitch, live/menu and moderate-load hypotheses |
| 3.13 | Dock/Keel.lean, stow_valid, drag_twist, mod_drag, wharf_twist; lines 32–105 | clipping to a light mode, validity, residue subtraction rather than strict decrease |
| 3.15 | Dock/Grid.lean, crate_cover, grid_ghost, sea_grid, pull_grid, stock_grid; lines 29–33, 63–114 | e_j k+d≤e_j m; floor hypothesis retained for (d) |
| 3.16 | Dock/Post.lean, Note.stable; Dock/Tax.lean, Tax, tax_twist, Tax.mul; Dock/Visa.lean, permits_exist, Visa.sends, visa_ok | integrality AND (separated OR coherent), compensated shift, actual pen witness, product order |
| 4.17 | Lens/Match.lean, LensMatch, step, on, off, Pairing.fit; lines 26–58, 82–92 | k>0, both stamps bounded by atlas bound, equal active cells and shift difference k |
| 4.18 | Lens/Polaris.lean, residue, residue', pull_polaris, sends_sum, slit_fill, polaris_onto, polaris_mono; lines 49–113 | split hypothesis; focus is 1 on first residue and 0 on second; sum preserves joint |

The node headline was additionally checked in Lens/Measure.lean, LensMatch.len and Pairing.vol_joint_exact/vol_joint, lines 28–30 and 50–64. The file's pairing supplies live slots, menu membership and positive shift difference. Source statements were read as text, not rebuilt.

### Library and ownership audit

Opened at the pin: `Mathlib/GroupTheory/Index.lean`, relative-index definition at line 63, comap at 89, injective map at 94, tower at 126, monotonicity at 404 and 409, nonvanishing transitivity at 414 and index-one criterion at 487. The additive counterparts are generated by `to_additive`. The native definition is `(H.subgroupOf K).index`; it does **not** assume finiteness and returns zero for infinite index. This is why the README needs commensurability for logarithmic additivity. These componentwise results are cited rather than independently owned here.

The same-object comparison distinguishes the pin's `TauCeti.Prism` (`TauCeti/RingTheory/Prismatic/Prism.lean`, line 76: a delta ring and Cartier ideal with derived completeness) and `TauCeti.MapFiber.Atlas` (`TauCeti/Topology/FiberBundle/MapFiber.lean`, line 239: trivializations of a map) from this roadmap's objects. They cannot supply its missing carriers. The localization compatibility is in `Mathlib/RingTheory/Localization/Basic.lean`, line 135; the algebraic-closedness instance for the p-adic completion is in `Mathlib/NumberTheory/Padics/Complex.lean`, line 252. The existing library/API comparisons do not reveal a direct replacement for a headline.

Open-head object search found no competing owner of the weighted family calculus, native-integrand extension or polar selector. The nearest scopes were read at their listed heads: RestrictionSpacesOfStationsPartIII (pull request 9112), SamplingFromExpandingNetsPartII (9109), PressureLawsAndTaggedPacketsPartX (8814), SimultaneousArithmeticRealizationPartIII (8995) and PressureLawsAndTaggedPacketsPartIV (8422). Part III supplies local differents and tolls; its grid actions are different from these lands. Part IV explicitly leaves meshes, scanners and panes as intermediate objects of its rebate route, rather than statements it owns. The sampling, radio and realization objects in the other three scopes are different despite overlapping vocabulary. There is no second copy of this roadmap on main, and no dropped-id or conflicting-head overlap was listed.

Overlap check: read RestrictionSpacesOfStationsPartIII, SamplingFromExpandingNetsPartII, PressureLawsAndTaggedPacketsPartX, SimultaneousArithmeticRealizationPartIII, PressureLawsAndTaggedPacketsPartIV; local differents and tolls belong to RestrictionSpacesOfStationsPartIII; prisms to PressureLawsAndTaggedPacketsPartIII; mesh/scanner statements here are not owned as statements by PressureLawsAndTaggedPacketsPartIV; internal scales and residue integration belong to HyperfiniteLengthCategoriesPartII, with the native-integrand extension stated here at 1.4(a).

### Supplier direction and changed-section citations

Every numbered direct supplier reference was located in the available package/design or open-head text. The publication limitation for the five design-only suppliers remains below. The changed section's citations were read as follows; all its needs remained unchanged by the repair.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.13 | RestrictionSpacesOfStationsPartII 1.1 | design, line 50 | yes | live cap and d-moderateness; (1,2), thickness 1 is explicitly live |
| 3.13 | RestrictionSpacesOfStationsPartII 1.6 | design, line 192 | yes | valid modes, additive load and valid twists |
| 3.13 | RestrictionSpacesOfStationsPartII 3.10 | design, line 319 | yes | sepBill and ratioBill definitions; no flight-page assumption consumed |
| 3.13 | RestrictionSpacesOfStationsPartIII 1.2 | open head, section 1.2(d) | yes | nonnegative differents moderate at u without pages |
| 3.13 | RestrictionSpacesOfStationsPartIII 1.6 | open head, section 1.6(d) | yes | bill bounds for station parameters alone |
| 3.13 | RestrictionSpacesOfStationsPartIV 1.1 | design, line 103 | yes | additive gap on commensurable modules |
| 3.13 | HyperfiniteLengthCategories 4.10 | design, section 4.10 | yes | internal maps and predicates are legal |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.2 | design, section 1.2 | yes | order of scales; moderate/tiny closure and direction |
| 3.13 | HyperfiniteLengthCategoriesPartII 1.4 | design, section 1.4 | yes | mid between distinct scales |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | design, line 883 | yes | residue equality, order and rational normalization |

The dependency check returned:

    depcheck: 140 roadmaps, 698 edges, 0 problem(s)

The section check returned:

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3)
    sections: 0 finding(s) against e81d6d7ec1c1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No upward edge, cycle or supplier addition was introduced. The internal order supports the construction: atlas before lands/measure, those before volume, berths before their clearing and depth, splitting before the selector and node volume. These are mathematical dependencies, not merely a source's exposition order.

Downstream use: floor volume, 5 clauses: atlas → 1.1; hyperfinite lanes/multiple → 1.2 and 1.6; floor → 1.2; menu and moderate multiple → 1.6(h); normalized estimate → 1.6(f)–(h). The internal atlas carrier is absent from the pinned libraries, as the Lean docstring records.

Downstream use: clearing and depth, 6 clauses: live slots → RestrictionSpacesOfStationsPartII §1.1; valid modes/twists → its §1.6; berths → 3.10; bills → 3.11; residue-valued depth → 3.13(d); exchange estimates → 3.14. The changed Check now agrees with all six clauses.

Downstream use: node volume, 5 clauses: pairing → RestrictionSpacesOfStationsPartII §2.7; matching active cells/distinct shifts → 4.17(a); joint and freejoint → 4.17; index comparison → RestrictionSpacesOfStationsPartIV §5.18(c) and 4.19(e); integrated approximation → 3.12(c) and 4.19(e).

Filed text: 21 sections compared; departures: none.

The filed sections 1–20 of board issue 41564 correspond to 1.1–4.20, preserving minor numbers, clauses and definition/T1 statuses. Filed section 21 is the seven-item Provenance comparison. The repair concerns an added Check; the filed section 13(d) is unchanged. The summary preserves the three end goals and the intermediate fair-boat printing of Part VI, with the named-input qualification. The two additional general tools supplement the filed results.

Source independence: 20 passages compared with OAI26lib this round (the fifteen sampled sections plus 0.22, 1.3, 1.5, 2.7 and 4.19), with no copied explanatory prose identified; the previous seven manuscript provenance comparisons are retained, not represented as fresh source readings. OAI26lib has 22 of 22 numbered-target locator blocks, plus seven separate manuscript comparison entries elsewhere. Its module arrangement was compared with the roadmap: atlas→measure/lands→volume→berths→depth and match→selector→node are forced by the needs lines. The weighted-family generalization and native-integration interface are separately motivated by those uses, not a chapter-by-chapter summary.

Research link: The README connects these local lattice lengths, separation depths and node volumes to OpenAI (2026), OAI26TSF §§16.1–16.2 and OAI26BSD §§3.33–3.34, and through Part VI to its named rank and Tate–Shafarevich programme. This records the roadmap's research connection, not independent verification of those end results.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions,” covers the unrefereed OpenAI formal collection carrying the station, berth and node results. The field is mathematics (number theory, module indices and nonstandard integration); publication and importance/fit are covered by that decision. Layer 0 connects directly to pinned Mathlib submodules, indices, logarithms and finite sums.

## Beyond the filed text

Layer 0 generalizes weighted lengths/debts and geometric telescoping. The package adds the Lean acceptance signatures, computed Checks, explicit ownership boundaries and printed-page provenance pointers. The revised residue/sign Check is among these additions.

## Not verifiable

The OAI26lib development was read as text, not compiled. Proof bodies at the cited locators do not constitute an independent kernel check of that development or its transitive assumptions. Only this package's acceptance signatures and probe copy were elaborated here.

RestrictionSpacesOfStations, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStationsPartIV, HyperfiniteLengthCategories and HyperfiniteLengthCategoriesPartII have matching board designs but no supplied published head in the open-roadmap index. Their sections exist in those designs, and the roadmaps occur earlier in the merge order; their current publishable-head identity was not established. The board package index was read before making this distinction. The successful section check does not fill that verification gap.

The supplied library-search service had failed semantic searches; this review therefore used the pinned definitions, direct object searches and tactic probes, not the absence of a semantic-search hit as proof of uniqueness. The preceding table records selected computed witnesses; it does not certify every transitive source proof. No automatic-check failure was set aside as a proved false positive.

## Source issues

- none

## For the human reviewers

- Five supplier texts were available only as board designs, as identified above. Their publishable heads remain unverified; the dependency check does not certify those heads.
- OAI26lib was inspected as text without a build. Its manifest records Apache-2.0; the manuscript provenance comparisons remain those of the preceding review rather than a fresh build or independent verification of the collection.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9720dc088f129441fe7bc66693f24bbd32a63f07", "job": "REV-PKG-RestrictionSpacesOfStationsPartV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-30"} -->
