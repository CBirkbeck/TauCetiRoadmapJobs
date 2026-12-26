<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46328#issuecomment-8092121392 -->
Review (codex) of 9a4306b

Verdict: needs_changes

**Source independence:** 21 passages compared with 2 sources, no copied prose identified; largest share OAI26lib, 28 of 28 target locator lines; library file organisation and OAI26TSF contents compared: dependency-driven organisation, no copied contents sequence found.

**Research link:** The section and cold-slot constructions support interpolation at retained places in OpenAI (2026), OAI26TSF Theorem 15.1. The README places them through InterpolationAtRetainedPlacesPartV in conditional arithmetic assemblies for elliptic L-functions and Tate–Shafarevich groups. Evidence: the README motivation and the manuscript's interpolation chapter; the downstream assemblies were not independently verified.

**Scope:** in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the publication, personal-mathematics and fit tests for openai/math. The field is mathematics; Sections.span and Guard.blues carry the two principal targets. The generic isomorphism is standard linear-algebraic mathematics. The extra tape estimate and instance removal are derivations from that same development.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The bare supplier references conceal prerequisites from section scheduling.

   The scheduler cannot use all the prerequisites that the mathematical routes require. In the Conventions of `packages/InterpolationAtRetainedPlacesPartIV/design/README.md`, line 33, the text expressly says that InterpolationAtRetainedPlaces and Parts II–III and HyperfiniteLengthCategories and Parts II–III “are written without the section sign” on Needs lines and in Dependencies paragraphs. For example, 0.27's Needs line, line 81, names `HyperfiniteLengthCategoriesPartIII 2.7` and `HyperfiniteLengthCategoriesPartIII 3.9`; the route actually uses their modularity and quotient-dimension formulas. These statements can be read in `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, §§2.7 and 3.9, lines 278 and 391. Likewise, the newly repaired 2.5(c) has bare references to HyperfiniteLengthCategoriesPartII 1.2 and 5.14 on line 257. Their contents are readable in that supplier's design, lines 697 and 1470. This is a real prerequisite, not just a stylistic preference about section signs.

   Use the full supplier name followed by § for each individual section, or §§ for a list, on these Needs lines and Dependencies paragraphs, and remove the exception in line 33. For example, write `HyperfiniteLengthCategoriesPartIII §2.7; HyperfiniteLengthCategoriesPartIII §3.9`. The same change on a read-only review copy makes the section checker examine these references; the unchanged design reports zero section findings, whereas the signed copy exposes 132 unresolved references to the six families. Their admission or availability must be reported separately, not hidden by citation syntax. This repair is entirely within this design and neither replans those suppliers nor asks this worker to admit them. It is distinct from the earlier F01's admission-order request.

**Summary.** The design needs one correction to its supplier citations: six families are deliberately cited in a form that omits their dependency edges from the section check. The repaired mathematical arguments and the fifteen sampled source comparisons withstand the checks below; the earlier supplier-admission finding is not re-raised. There is one P2 finding, one small correction and no format notes; the current designs of InterpolationAtRetainedPlaces and Parts II–III could not be independently reopened in the supplied checkout.

## C01 — The provenance sentence should except the new tape inequality.

The Conventions, line 38, still say that every statement of 1.1–5.26 has its own closed declaration in the named library files. New 2.5(c), line 250, instead proves the stronger inequality `6·master + 2 ≤ widthTape` here. Its own route correctly distinguishes that result from OAI26lib Sec/ThroughSlot.lean, masterFits (line 69), which states only `2·master ≤ widthTape`, and from the intermediate inequalities inside Sec/NightSky.lean, axis_pair (line 106), and Bl/Amplifier.lean, loud_fits (line 29).

Add 2.5(c) to the exceptions in line 38, alongside 0.27, 5.28 and the Checks. The new inequality and its derivation should stay: the polynomial bound and its two uses check out below. This corrects the provenance of an addition, not its mathematics or its status as T1 given the cited inputs.

## Verified sound

The review read all 28 numbered design sections and their statements, routes, Checks and Needs lines, the plan, the two-entry source manifest, and all 26 numbered sections of the filed text. The earlier review was used only where it recorded actual computed values; the sampled sections and repaired passages were checked again. The source declarations were read as text, including the surrounding instance binders; this is not a claim to have compiled the external development.

The design develops general constructions at the stated scale, retains the full strip and arbitrary small legal-family statements, and does not select good primes or a route-specific carrier. No computational algorithm, sorry-defined data, set_option, private machine path or source passage was found in the reviewed design. The previous roadmaps remain suppliers rather than being planned again. The one violation found is the representation of supplier edges in R01.

### Earlier remarks, checked individually

| Earlier remark | Disposition in this round | Repaired passage and evidence |
| --- | --- | --- |
| F01, admission of InterpolationAtRetainedPlaces and Parts II–III | Not repaired as an admission fact; the repair's “not actionable in this package” disposition is respected, not re-raised | The design still names OffBook in Part II §5.28 and Span/Guard in Part III §§5.24–5.25, e.g. its lines 911 and 933. The repair says that changing these owners would replan other roadmaps and that admission cannot be performed by an edit here. That reason is sound. The available order and open-head index still do not establish admission of the three. Their purported newer designs cannot be verified in this snapshot; see Not verifiable. |
| C01, the meet argument used an unavailable w | Repaired | In 2.8(b), line 356: “For the meet, which needs no w”, followed by the upper bound `dim v x + dim v y − dim(v x ⊔ track(natMat m)(v y))`, then field (6). At x = y = bar this bound is still ≤ 0 without a third width. |
| C02, three tape comparisons | Repaired mathematically | 2.5(c), line 250: “6·master + 2 ≤ widthTape. In particular 2·master ≤ widthTape and 2·master + 1 ≤ widthTape.” Its route uses the scale separation explicitly; 2.6(g) and 4.16(b) now invoke it. Its blanket provenance needs C01 above. |
| C03, nonexistent lettered Grading clause | Repaired | 3.12(a), line 462, now uses Grading's “clause (merge)” and “clause (kernel)”. PressureLawsAndTaggedPackets §2.3, lines 423–435 at its open head, has these clauses and the required entropy, domination and vanishing identities. |
| C04, unsigned supplier citations | Partly repaired | RestrictionSpacesOfStationsPartII now has signs, including “§§3.8, 3.9 and 5.19(a)” in 5.23(c); these sections exist at its open head. The Conventions explicitly retain the bare form for the six other families. R01 applies the present requirement that their prerequisites be recorded even before those suppliers become readable to the gate. |
| C05, undefined d | Repaired | Line 40 identifies d as “the scale bigger or basic according as the flag roomy is set or not”, citing RestrictionSpacesOfStationsPartII §1.1. Its definition at line 50 of that supplier agrees. |
| C06, WAPI unnecessarily attributed to the sections theorem | Repaired | Line 12 says “under the instance argument PrismAPI, and the cold-slot theorem also under WAPI”. The same distinction occurs in 5.28, lines 927 and 935. Sec/Sections.lean, lines 24 and 51, has PrismAPI and OffBook; Bl/Guard.lean, lines 20 and 49, additionally has WAPI. |
| N01, process wording | Repaired | 5.28, line 927, now says “The statements 2.11 and 5.26”. |
| N02, unconditional T1 label | Repaired | 5.28, line 937: “(a) and (b) T1 given the cited; (c) T1 given the cited.” |

The repaired patterns were sought elsewhere: no remaining meet argument uses an undeclared w; the three strengthened tape uses agree; the remaining Grading reference and the two headline-instance descriptions agree with their owners. The remaining unsigned-citation pattern is precisely R01. The scalar d is introduced before its uses.

### Source sample

All fifteen seeded targets were compared with OAI26lib at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. There are no author-flagged unverified locators in the design or manifest. Sec and Bl below mean the Sections and Blues directories under `lean/OAI/NumberTheory/EllipticRank/Ambient/`. Source line numbers below identify the cached source text, not proposed roadmap locators. Code sources have declaration locators, not printed theorem/page numbers.

| Target | Source opened and decisive locator | What the comparison established |
| --- | --- | --- |
| 0.27 | Sec/Crochet.lean, enter, approach, access, baste, baste_eq, lines 26–58 | The source supplies the disjoint case, not the general second-isomorphism statement. The design says so and derives the general case from the supplier's quotient and dimension formulas. |
| 1.1 | Sec/Headroom.lean, definitions and laws, lines 21–98 | Box and Blend, strict decoding radius, the negative-radius case and the entropy bound have the stated domains and hypotheses. |
| 1.2 | Sec/Polyphony.lean, mix, mix_track, mix_record, budgeted_track, strut_nil, lines 26–99 | The matrix/coordinate actions agree; the budget for table A requires integrality, while the action identity does not. |
| 2.4 | Sec/LinePress.lean, crash_limit, score_guard, dim_ceiling, dim_zero, lines 71–112 | Size, Print and Scored are required in the dimension estimate; the zero-axis conclusion follows from the nonnegative dimension. |
| 2.7 | Sec/LastSeat.lean, rolls_size, wire_cap, roll_pattern, end, tail, last_slot, canopy, lines 28–87 | The last exponent is rolls − 1; the width and kernel assertions use the stated instance assumptions. |
| 2.8 | Sec/Hem.lean, Bound, track, dim_weld, weld, apart, pad laws, Ready, reserve, lines 25–105 | All six Bound fields match. apart takes no w. Ready compares with bar, not with the target width y. |
| 2.10 | Sec/VerticalStitch.lean, vx, vy₂, vy, radix, lines 29–74; Sec/SectionSeal.lean, stub and page, lines 24–97 | vx and vy₂ have the stated zero branches; radix requires widths; stub keeps the vertical maps and sets its other fields to zero/bottom/false. |
| 2.11 | Sec/Sections.lean, hem_bound and span, lines 24–51 | PrismAPI and OffBook suffice; Span includes Starry, the scope law with Canopy, and a printing with SectionPage. |
| 3.14 | Bl/TwoTracks.lean, product-entropy argument; Bl/Feedback.lean, noDoubling and reflect, lines 33–76 | The no-doubling assertion does not require WAPI; reflection requires OffBook and uses the late-desk hypothesis. |
| 4.15 | Bl/StageRight.lean, voiced/active/Released.linear; Bl/Wash.lean, wash and paint laws; Bl/Headset.lean, tight_diff/tight_track; Bl/ExitMusic.lean, washed_out, lines 25–29 | The no-wrap inequalities, integrality, finite reaching family, Curtained, Laws and WAPI appear where the design requires them. |
| 4.18 | Bl/Mortal.lean, washed, kill_cube, detect, detect_eq, lines 32–86; Bl/Chorister.lean, detect_all, lines 56–61 | Small legal apart families and the reach inequality are retained. The eventual wash assertion is simultaneous in i, not separate eventualities without a common desk. |
| 5.20 | Bl/Stalls.lean, hull_eq, ribbon, ribbon_dim, ribbon_graph, lines 28–74; Bl/Intermission.lean, castLine, cast_graph, cast_zone, cast_mark, ev_self, lines 30–76 | The graph construction has Lamp, Strip and Handy and uses WAPI; the default is zero. The restriction law is for a subslot of a lamp. |
| 5.21 | Bl/ChorusLaws.lean, res_ev, res_br, br_one/add/mul/full; Bl/Louder.lean, ev_epi and ev_vx, lines 51–62 | Composition order, all Handy assumptions, the Full condition, μ_s ≤ y for surjectivity and the descent hypothesis agree. |
| 5.22 | Bl/AllCast.lean, slot dimension, reach_only, reach_rank, concert, split, lines 27–89 | The small legal family, apartness, strip assumptions and reach bound agree. The dimension clause omits WAPI as stated. |
| 5.26 | Bl/Guard.lean, club_sale, colored_jazz, blues, lines 20–51 | The three pages, sale, two graph identifications, cart identification and MM inclusion are exactly the six numbered outputs; blues consumes Span and NilSale. |

The additional changed-scale proofs were compared with Sec/ThroughSlot.lean, masterFits, Sec/NightSky.lean, axis_pair, and Bl/Amplifier.lean, loud_fits. The newly reviewed unsampled blocks were also compared with Bl/Rebound, Backrow, Chair, Chorale, Dyestuff, Echo, Playback, Jazz, FullHouse, CoverCharge, SoloLane, InkCart and ReturnTickets. In particular, the sample-generation hypothesis in FullHouse.sold_out includes sample(0), and ReturnTickets.gen uses the single-lane generators; neither premise has been lost in 5.24–5.25.

The manuscript comparisons were read in OAI26TSF §15.1, Theorem 15.1 and Definitions 15.2–15.3 (printed pp. 398–399), Definitions 15.5–15.6 (p. 400), Definition 15.8 (p. 401), and §15.2 with its integer-width, implication and critical-width arguments (pp. 406–409). The running heads, rather than the extraction's page markers, establish these page numbers. The design correctly distinguishes the manuscript's quotient slots from the library's critical sections, and does not claim the manuscript's branch-rank formula in 5.21(b).

### Adversarial computations

These are diagnostics of the statements and conventions, not substitutes for their proofs. A finite-dimensional model tests the algebraic identities; a finite numerical value in a scale estimate tests that inequality, not the existence of a finite model of an entire nonstandard run. Each row records actual values or symbolic expressions on both sides. The table includes the fifteen sampled targets, the headlines, the changed mathematics and the previously only summarised blocks.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 0.27(a)–(c) | Distinct lines Y,T in K²; Y=T a line; zero wire | Distinct: dim quotient = 2−1 = 1 = 1−0. Equal: both quotients in (a) have dimension 0; the map in (c) is 0 from a space of dimension 1. Zero wire: 0−0=0. | General theorem passes; (c)'s disjointness is essential. | None |
| 1.1 | k=2, integers −1, 2, −2; empty voices; w<0 | record(−1)=3 and replay(3)=−1. replay(2)=2, while record(−2)=2. At w=log 2, 2e^w=4=2^k, so strict decoding excludes the collision. Empty sum and entropy are 0; e^w<1 forces each integer coordinate to 0. | Both directions and strictness pass. | None |
| 1.2 | One coordinate, M=2; modulus 4 | 2·1=2>e⁰=1, but 2=e^(log 2). M=4 acts as 4 on integers and 0 modulo 4. M=0 sends every coordinate to 0. | Budget and recording laws distinguish the wrong zero-budget and nonmodular variants. | None |
| 1.3 | u=w=0, m=55, k=12; m=2; scalar iff at m=3 | log 55=4.0073≥4; log 55+4=8.0073≤12 log 2=8.3178. The nine values x+55y, x,y∈{−1,0,1}, are distinct. For m=2, 1+2·0=−1+2·1; the separation premise fails. Scalar tests: 3≤3 iff 1≤1, and 6≤3 iff 2≤1, both sides false in the second pair. | Separation and scalar iff pass. | None |
| 2.4 | Width 0; identity/scored matrix | Ceiling is dim axis(0)≤unit·0=0, and nonnegative dimension gives dim=0. The image term for identity is axis(0), so join and single axis are both bottom. | No spurious positive-dimensional zero section. | None |
| 2.5(a),(b) | m=1, x=0 | logSize 1=0; the lower bound becomes unit·res y≤dim axis(y). The ceiling gives the reverse inequality; both sides equal unit·res y. | Dimension recovery passes. | None |
| 2.5(c) | bar≥2; polynomial bound at bar=2; weak replacement tape=2master | 12bar²+4≤16bar²≤bar⁶; at 2 these are 52≤64≤64. Scale separation gives bar⁶≤Q_i^j<Q_l=rolls≤2tape, hence 6master+2<tape. In the weak replacement, y=master and logSize m=master+ε give 2master+ε>tape+1/n when ε>1/n. | Strong bound supplies what the old weak one did not. | Provenance C01 only |
| 2.6(g) | x=y=master, logSize m=x+ε, 0≤ε<1 | y+logSize m=2master+ε<2master+1≤tape<tape+1/n. For w=min(x,logSize m), w≈x and the two axis dimensions both equal unit·res x. | Repaired application of 2.5(a) passes. | None |
| 2.7 | n=1,3,10; last exponent versus rolls | floor(n/log 2)=1,4,14; L log 2=0.6931,2.7726,9.7041, respectively ≥n−1. The last-seat bound is n≤L log 2+1. Replacing rolls−1 by rolls makes it n≤1, false at n=3. | Correct floor direction and exponent. | None |
| 2.8 | Two disjoint lines; two equal lines; x=y=bar | Distinct: meet bound 1+1−2=0. Equal: field (6) would require 2≤1, false. At x=y=bar, the valid bound is 2unit·B−dim(join)≤0; no w with x+y≈w in the strip is used. | Repaired meet route covers its full statement. | None |
| 2.8(c) | Scalar 2 at equal widths; split at y and bar−y | The tiny budget log 2/n is positive: x+log 2/n>x but ≤x+1<bar for a width. Residues of y and bar−y sum to B; hence the split dimensions sum to unit·B. | Ready must compare to bar; the design does. | None |
| 2.9 | Y=Ke₁, with T=Ke₂ or K(e₁+e₂) | baste sends (a,b) to (a,0) in the first case and (a−b,0) in the second. At b=0 both give (a,0). | Quotient direction and dependence on complement are correct. | None |
| 2.10 | m=1, x=0, w=y; Ready false | Copair is 0×V(y)→V(y), (0,q)↦q; source and target dimensions are 0+d=d. Outside Ready, vx=0; no radix claim applies there. | Correct totalisation and radix boundary. | None |
| 2.11 | Clamped widths −1,0,bar,bar+1 | min(bar,max(0,x)) is 0,0,bar,bar, respectively; dimensions are 0,0,unit·B,unit·B. The unrestricted bound is unit·B, whereas the exact width formula is only on the strip. | Headline generality agrees with the six Bound fields. | None |
| 3.12 | Uniform one-bit additive signal, f=0, g=id, E=1 | heard(id)=log 2, heard(f,g)=log 2, heard(f)=0, crowd=log 2, tOh(g)=log 2. Both sides of the bound are 2log 2. For g=0 it reduces to log 2≤log 2. | Ruzsa normalisation and zero map pass. | None |
| 3.13 | Projection order and finite intersections of row bases; empty preorder contrast | For c refining b via f and d refining c via g, (f∘g)(a_d)=f(a_c)=a_b. ZeroCue(f), ZeroCue(g) give (f,g)(a_b)=(0,0); the paired basic set lies in both. On an empty preorder atTop=bottom, whereas a nonempty directed one has empty set outside atTop. | Direction is correct; nonemptiness is supplied under PrismAPI/OffBook, not inferred from directedness alone. | None |
| 3.14 | A zone of dimension r; kernels of f and (f,g) | Sum-image of U×U is U, so its dimension is r, not 2r. With rank(f,g)≤rank f and the reverse projection inequality, both ranks equal ρ; both kernels have dimension r−ρ. Thus f(a)=0 implies g(a)=0. | No-doubling and reflection use the right comparison. | None |
| 4.15 | k=4, w=0, coordinates 1 and −1; nonwrap failure at modulus 4 | Difference 2 is within e^(w+1)=e, and 2e=5.4366<16; replay(record 2)=2. Modulo 4, the integer difference 2−(−1)=3 records to 3 but replays to −1; the stronger radius premise excludes this. | No-wrap hypothesis is essential and present. | None |
| 4.16 | w=6master·n, n=1 and 3; Mild differences | n=1: w+2=6master+2≤tape. n=3: w+2=18master+2≤18master+6≤3tape. At w=5loud, w+1≤6loud since loud≥1; log 2+w<w+2. | Repaired tape budget covers the difference and logarithmic step. | None |
| 4.17 | Equal readings and identity card | For a=a′, echo(a−a′)=echo(0)=0=echo(a)−echo(a). With A=1 the card equality is echo(output)=echo(input), since tint(1)=id. | Difference and card direction agree with the suppliers. | None |
| 4.18 | Empty slot family; one slot of band (1,2), thickness 1 | Empty sum is 0, and Size x with x≤0 gives x=0 and axis=0. One slot has μ=log 2>0. A putative empty-family detection at x=1 would require 1≤0 and is excluded. | Reach hypothesis prevents vacuity. | None |
| 5.19 | Band (1,2), thickness 1; a spot of thickness 2bar | μ=log 2=0.6931<1≤bar. The second spot fails Lamp because 2bar≤bar is false; the Lamp predicate is stronger than Spot. | Strip bound and lamp distinction pass. | None |
| 5.20 | Critical width x=μ_s, A=1; general ribbon to X(s); nonlamp input | At critical width ev=id, graph dimension is d and vert=0. Generally dim ribbon≥a+d−d=a and vert=0 imply dim dom≥a, while dim dom≤a; hence full domain. On a nonlamp castLine=0 and no graph-identification theorem applies. | The dimension argument fixes a genuine map; zero is excluded on positive-dimensional critical slots. | None |
| 5.21 | Zero and identity branches; two noncommuting matrices | At μ=log 2, dim X=unit·log 2>0: br(0)=0 is not bijective, br(1)=id is. With A=[[1,1],[0,1]], B=[[1,0],[1,1]], AB e₁=(2,1) while BA e₁=(1,1). The law uses A after B, the AB order. | Full and composition order are substantive. | None |
| 5.22 | Empty family; one lamp at x=μ_s and x=1, unit=1 | Empty product rank=0=min(res x,0). At critical width, rank id=log 2=min(log 2,log 2). At x=1, rank=log 2<1 and kernel dimension=1−log 2≈0.30685. | Min formula passes; detection cannot extend beyond total slot length. | None |
| 5.23 | Split (1,2) at 3/2, thickness 1 | μ_fore=log(3/2)=0.405465 and μ_aft=log(4/3)=0.287682; sum=log 2=0.693147=μ_parent. The critical evaluation has source and target dimension unit·log 2 and zero kernel. | Split-at-notch and dial input agree. | None |
| 5.24 | R=T=graph(2·id) in K²; T=K²; absent sample(0) | Graph: dim vert T+dim X=0+1=1=dim R. With T=K² the fee would be 1+1≤1, false. For X=0,Y=K,R=0×K,T=0 and no samples, the fee is 0≤1 but R≠T; sample(0) excludes it. | Dimension and generation hypotheses both matter. | None |
| 5.25 | Two single lanes and zero cart, evaluation=id in a linear model | (a₁,a₂)=single₁(a₁)+single₂(a₂). With coefficients 0, target equation is b=0, target relation has dimension 2 and vertical part 0=ker id; lower bound is 2+1−1=2. | Single-lane generation and vertical-kernel formula agree. | None |
| 5.26 and 5.28 | Critical evaluation, zero height object, assembled printing | The graph of critical evaluation has dimension d and vertical part 0; hull(0)=0 and height(0)=0, so the sale expression uses the cart-zone height with no extra term. The retained SectionPage has 9 clauses; cold and plus contribute 13 and 3; Guard's six outputs match colored_jazz. | Assembly preserves the computed maps and uses NilSale; 5.28 obtains it from its named supplier, not from an arbitrary printing. | None |
| R01 dependency witness | 0.27 modularity and quotient inputs; original and signed reference | The dimension calculation needs (dim Y+dim T−dim meet)−dim T=dim Y−dim meet. The original line encodes 0 of these two section references for resolution; both become visible when signed. | Mathematics requires the omitted dependency edges. | R01 |

### Library and ownership audit

The pins in the plan agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened at those pins, not looked up in a newer library:

| Declaration | Pinned file and line | Relevant restriction |
| --- | --- | --- |
| ZMod.valMinAbs_spec | `Mathlib/Data/ZMod/ValMinAbs.lean`, 82 | Requires nonzero modulus; the interval is open on the negative end and closed on the positive end. The modulus 2^k is nonzero. |
| Nat.lt_floor_add_one | `Mathlib/Algebra/Order/Floor/Semiring.lean`, 63 | Natural floor; used for the positive dial parameter. |
| Filter.atTop_neBot; Filter.eventually_atTop | `Mathlib/Order/Filter/AtTopBot/Basic.lean`, 67 and 80 | Nonempty directed preorder; directedness alone is insufficient. |
| Matrix.mulVec_injective_iff_isUnit | `Mathlib/LinearAlgebra/Matrix/NonsingularInverse.lean`, 358 | Finite square matrix over a field, as used before transfer; not a theorem for arbitrary coefficient rings. |
| LinearMap.quotientInfEquivSupQuotient | `Mathlib/LinearAlgebra/Isomorphisms.lean`, 116 | Modules and submodules; not the scaled length-category structure with pins and zones. |
| Chebyshev.tendsto_theta_div_atTop | `Mathlib/NumberTheory/LSeries/WeakPNT.lean`, 98 | The θ-form qualitative prime number theorem, named only as background to the upstream quiet bound. |

Searches by objects as well as proposed names found no pinned Tau Ceti or Mathlib construction of the run, its axes, castLine or duetMask, and no second copy of this roadmap on main. The module/submodule second-isomorphism theorem is correctly cited as a counterpart, rather than replanned. Searches of main and the open roadmap texts for the second-isomorphism construction and the cable/strip/cold-map objects did not identify a competing owner of 0.27's scaled-zone statement. HyperfiniteLengthCategoriesPartIII provides its ingredients, not that assembled theorem.

The single planned addition, `second-isomorphism-theorem-length-category`, is owned here in Layer 0 and listed in the plan's gaps and the supplier contracts. Section 0.27 says it belongs beside HyperfiniteLengthCategoriesPartIII §3.14. That supplier is not on main; the self-owned design entry and standalone section are the permitted form. No supplier unit is due in this design, and this planned addition is not an unresolved gap.

The following available supplier texts were opened. Line numbers are of their README, with the open-head provenance stated explicitly; groups in a row collect citations to the same owner, not interchangeable suppliers.

| Supplier and head | Sections resolved | Content checked |
| --- | --- | --- |
| HyperfiniteLengthCategories, board design | 2.5 (204), 4.11 (442) | Transfer, legality of composites and legal case splits. |
| HyperfiniteLengthCategoriesPartII, board design | 1.1 (647), 1.2 (697), 2.6 (883), 2.7 (955), 4.12 (1304), 5.14 (1470) | Asymptotic relations, moderate/tiny elements, residue field, smallness, residue sums, Q/QS scale separation. |
| HyperfiniteLengthCategoriesPartIII, board design | 2.4 (191), 2.7 (278), 2.22(c) (359), 3.9–3.14 (391–522), 4.15–4.17 (580–654) | Zones, modularity, the vector-space test model, objects/quotients, graph criteria, rank–nullity, inverse maps, products and single-lane generation. |
| RestrictionSpacesOfStations, PR 9131, 6d21986 | 1.3 (106), 1.6 (180), 1.7 (211), 5.18 (603), 5.19 (630) | Guarded boxes, slots, scale conditions, reductions and height-zero preservation. |
| RestrictionSpacesOfStationsPartII, PR 9230, 8a7fff1 | 1.1–1.5 (50–173), 2.7 (229), 3.8 (269), 3.9 (292), 3.13 (423), 5.19 (624) | Widths/d, matrices and budgets, plain sheets and crops, printings, all three page contracts and MM. |
| RestrictionSpacesOfStationsPartIII, PR 9112, cd41dea | 1.3, 1.5; 2.7–2.9 (331–377) | Consequences of already assumed pages; grid action; masks, carts and Sale. This design proves the run-specific maps before establishing the pages, so it does not duplicate the implication from pages. |
| RestrictionSpacesOfStationsPartV, PR 9182, 6bc38e1 | 2.9 (408) | Strip is [0,bar], and widths are strips. |
| RestrictionSpacesOfStationsPartVI, PR 9166 | 1.2 (88), scope (1071) | Fair assumes the pages; it does not construct this run's cold printing. |
| PressureLawsAndTaggedPackets, PR 7656, 4300cfd | 1.7–1.9 (256–287), 2.1 (366), 2.3 (423), 2.5 (475) | Flow operations, desks, WAPI, Grading's merge/kernel clauses and Laws. |
| PressureLawsAndTaggedPacketsPartIII, PR 8415, 2c122f3 | 3.7 (335), 3.8 (373), 4.9 (412) | PrismAPI, its theorem, and the implication/theorem giving WAPI. |
| PressureLawsAndTaggedPacketsPartIV, PR 8422, 9924448 | 1.1 (50), 2.3 (163) | Entropy identities and the kit's flow laws without WAPI. |
| PressureLawsAndTaggedPacketsPartV, PR 8425, aa68aba | 1.1 (47), 1.2 (75) | Decks and the Ruzsa inequality with the required homomorphism. |
| GlobalAndLocalRegisters, PR 9167, 7c69287 | 3.9 (311), 5.13 (465) | Projections/fineness, mill volume bound, image/product laws. |
| ActivationOfProjectedProductsPartII, PR 8982, 63c359e | 1.2(b) (99) | A function of maps of the given type has that type. |
| BooleanCircuitsAndBitArithmetic, PR 7729 | 4.2 (542) | The two's-complement convention: the word 10 has value −2, distinct from the least-absolute-residue tie convention. This is a comparison, not a construction imported into the proof. |

The five closest roadmaps' scopes were read, including the page/framework-versus-construction distinction. No conflicting open revision, dropped cited id, duplicate addition id or second copy of this roadmap was found. The main-roadmap examples read for house style were FiniteGroupInvariants and BelyiMaps; no change of this design's layout is requested.

Overlap check: read RestrictionSpacesOfStationsPartIII, RestrictionSpacesOfStationsPartVI, RestrictionSpacesOfStationsPartII, RestrictionSpacesOfStations, GlobalAndLocalRegisters; owners are respectively consequences and operations of abstract pages, Fair, sheets/printings/page predicates, slots/gauges/reductions, and registers/mill. InterpolationAtRetainedPlacesPartIV owns the run-specific construction proving the pages and the additional scaled-zone isomorphism. The closest-on-main and closest-by-results lists contained no entries.

### Dependency checks

The prescribed dependency command, on the unchanged design, returned:

```text
candidate: InterpolationAtRetainedPlacesPartIV is not in the merge order yet; checked as if placed after RestrictionSpacesOfStationsPartV (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 807 edges, 0 problem(s)
```

The prescribed section command returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e); RestrictionSpacesOfStations (#9131 at 6d21986); RestrictionSpacesOfStationsPartII (#9230 at 8a7fff1); GlobalAndLocalRegisters (#9167 at 7c69287); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RestrictionSpacesOfStationsPartV (#9182 at 6bc38e1); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba)
sections: 0 finding(s) against 6aa40bfc4cd5 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. This establishes the mechanically recognised edges only, not the six omitted families. On a copy changing only their reference syntax, the same section command returned 132 UNRESOLVED findings, all involving those families; representative output was `HyperfiniteLengthCategoriesPartIII §2.7: no roadmap has that name` at line 81. This is not evidence that its board design is absent: that design was opened above. It shows why a clean check of the original must not be treated as checking those references.

Within the repaired mathematics, 2.5(c) uses scale facts preceding the run's analysis; 2.6(g) and 4.16(b) depend on it, not conversely. The general isomorphism 0.27 feeds 2.9 and then 2.10. The pages of 5.23 are obtained from the constructed maps rather than assumed to prove those same maps. No new internal cycle was found.

### Headline and downstream-use checks

The four headline assertions in the Summary are the sections theorem, the cold-slot theorem, existence of a coloured printing, and the general second-isomorphism theorem. Their precise targets are 2.11, 5.26, 5.28(c) and 0.27, respectively; 5.28(a)–(b) remove the proved instance propositions. This is a design: no Suggested.lean is present or due in the reviewed files. Consequently there are no sorried declarations to probe for padding, no binder elaboration to inspect and no claimed passing Lean acceptance test. The source identifiers are expressly source locators, not undeclared proposed Lean declarations. The scaled length-category/run carriers needed by these headlines were not found at the pinned libraries; substituting ordinary vector spaces would not state these headlines.

Downstream use: sections theorem, 5 clauses: OffBook run and its sheets → InterpolationAtRetainedPlacesPartII §5.28 and PartIII §§5.21, 5.24 (named owners; current designs not independently available); six Bound fields → 2.11(a), 2.5–2.6; Starry and scope law → 2.6(c),(e); Canopy → 2.7(d); printing with all nine section clauses → 2.10(c)–(d), checked against RestrictionSpacesOfStationsPartII §§2.7 and 3.8.

Downstream use: cold-slot theorem, 8 clauses: Span/NilSale hypotheses → 5.26 and the contracts assigned to InterpolationAtRetainedPlacesPartIII §§5.24–5.25 and PartII §5.32; jazz printing → 5.23(b); the three pages → 5.23(c), matching RestrictionSpacesOfStationsPartII §§3.8, 3.9, 5.19; Sale → 5.25(c) and the cart-price input named in PartIII §5.25(d), matching RestrictionSpacesOfStationsPartIII §2.9; evaluation graph → 5.20(d); branch graph → 5.20(d), with Handy supplied from CheapB; cart zone → 5.25(c); MM inclusion → 5.24(c). The six output fields were independently matched with Bl/Guard.lean, colored_jazz.

Downstream use: coloured printing without instance assumptions, 4 clauses: PrismAPI → PressureLawsAndTaggedPacketsPartIII §3.8; WAPI → its §4.9(d); Span and Guard under OffBook → 5.28(a)–(b); NilSale and hence existence of Colored(jazz p) → the theorem assigned to InterpolationAtRetainedPlacesPartII §5.32 and 5.28(c). The last supplier is an explicitly recorded verification limit, not a new unowned clause. For the separate isomorphism headline, the numerator/denominator and induced map are 0.27's definitions, bijectivity is 0.27(a), and its dimension identity is 0.27(b).

### Filed text

The specification is board issue 41811. Each numbered section retains its clauses, hypotheses and statuses; the design's added layer prefix changes the locator, not the subject. The form of the filed section and cold-slot headlines is retained alongside the instance-free consequences, rather than replaced by them.

| Filed section, board issue 41811 | Design section | Comparison |
| --- | --- | --- |
| 1, boxes and blends | 1.1 | Reworded; definition and T1 assertions retained. |
| 2, mixing | 1.2 | Reworded; integrality remains on the budget. |
| 3, radix packing | 1.3 | Reworded; all six clauses and constants retained. |
| 4, ceiling | 2.4 | Reworded; T2 retained. |
| 5, dimension | 2.5(a)–(b) | Reworded; both filed T2 assertions retained; (c) is additional. |
| 6, width rule | 2.6 | Reworded; all seven clauses retained. |
| 7, last seat | 2.7 | Reworded; rolls−1 and the split T1/T2 status retained. |
| 8, strip package | 2.8 | Reworded; six fields retained; meet route repaired without changing its statement. |
| 9, trimming | 2.9 | Reworded; now also cites the general theorem 0.27, with the same filed disjoint case and maps. |
| 10, vertical maps/stub | 2.10 | Reworded; totalisation and all four conclusions retained. |
| 11, sections theorem | 2.11 | Reworded; PrismAPI and OffBook retained, WAPI not added. |
| 12, doubling bound | 3.12 | Reworded; Grading citation follows its actual labelled clauses. |
| 13, benches | 3.13 | Reworded; preorder, filter, small legal families and all eventual assertions retained. |
| 14, reflection | 3.14 | Reworded; no extra WAPI assumption. |
| 15, colours at a desk | 4.15 | Reworded; finite reaching family and no-wrap conditions retained. |
| 16, colours on a bench | 4.16 | Reworded; Short/Mild constants and T2 retained. |
| 17, readings | 4.17 | Reworded; all five clauses retained. |
| 18, detection | 4.18 | Reworded; reach and smallness hypotheses retained. |
| 19, lamps/marks | 5.19 | Reworded; the scale comparison still marked T2. |
| 20, ribbon/maps | 5.20 | Reworded; WAPI at graph construction and zero default retained. |
| 21, laws | 5.21 | Reworded; Full, Handy and descent conditions retained. |
| 22, joint evaluation | 5.22 | Reworded; min formula, small legal apart family and T2 retained. |
| 23, cold printing | 5.23 | Reworded; all three page contracts cited at their owner's current ids. |
| 24, masks | 5.24 | Reworded; sample(0), generation and fee hypotheses retained. |
| 25, carts | 5.25 | Reworded; NilSale/client/filled hypotheses and clause statuses retained. |
| 26, cold-slot theorem | 5.26 | Reworded; six numbered fields and T1-given-earlier status retained. |

The opening end goals and the direction through Part V remain those of the filed motivation. Supplier citations retain their owners; section numbers for readable suppliers follow the same subjects at their present heads. In particular, the filed second-isomorphism application remains in 2.9, while 0.27 adds the general result. The repaired routes do not drop filed targets or lower their status.

Filed text: 26 sections compared; departures: none.

### Beyond the filed text

The design adds general 0.27, the explicit tape estimate 2.5(c), the instance-free assembly 5.28, worked Checks and convention witnesses, a distinction between the manuscript and library constructions, and explicit supplier/ownership contracts. The first and third additions were already part of the earlier design; the new scale estimate has been checked above. No supplier construction has been moved into this roadmap merely to avoid admitting its owner.

### Source independence and scope

The wording comparison covered the fifteen sampled sections plus 2.5's new route, 3.12's Grading route, 3.13's bench/filter definition, 4.16's quotient/reading construction, 5.24's sample argument, and the manuscript-comparison passage. The equations and conventional short names are shared mathematics; no copied prose passage or copied source table was found. No Suggested.lean declaration has been adapted in these design files.

All 28 target locator lines cite OAI26lib; two of them expressly distinguish results written here. OAI26TSF is used for comparisons. The library's corresponding Sections/Blues file organisation and the manuscript's contents (OAI26TSF lines 702–725, chapter 15 on p. 398) were compared with the six mathematical layers. The plan does not follow the manuscript's chapter sequence. Its principal ordering is forced by explicit needs: 1.3 feeds 2.4–2.5; 2.8 and 0.27 feed trimming and the section printing; 3.13 feeds reflection/readings; 4.18 feeds graph uniqueness and joint evaluation; those feed 5.23–5.26. Layer 0 is a general prerequisite separated from the source's later disjoint application. No arrangement finding is warranted merely because the source's proof has the same necessary dependencies.

Source independence: 21 passages compared with 2 sources, no copied prose identified; largest share OAI26lib, 28 of 28 target locator lines; library file organisation and OAI26TSF contents compared: dependency-driven organisation, no copied contents sequence found.

Research link: The section and cold-slot constructions support interpolation at retained places in OpenAI (2026), OAI26TSF Theorem 15.1. The README places them through InterpolationAtRetainedPlacesPartV in conditional arithmetic assemblies for elliptic L-functions and Tate–Shafarevich groups. Evidence: the README motivation and the manuscript's interpolation chapter; the downstream assemblies were not independently verified.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the publication, personal-mathematics and fit tests for openai/math. The field is mathematics; Sections.span and Guard.blues carry the two principal targets. The generic isomorphism is standard linear-algebraic mathematics. The extra tape estimate and instance removal are derivations from that same development.

## Not verifiable

- **Current designs of InterpolationAtRetainedPlaces and Parts II–III.** Their newer designs reported by the repair could not be reopened in the supplied board checkout, on content main or at a listed open head. The board-package index was read before drawing this limit. It does not license a claim that those designs exist nowhere. Consequently their complete present section numbering, every cited clause and the NilSale provider in 5.28(c) have not been independently certified at a current design head. The earlier admission-order F01 is left with its settled disposition; its requested external action is not disguised as a fresh mathematical finding.
- **Lean elaboration:** not available (this lane does not elaborate). No Lean command was run. There is no Suggested.lean in the reviewed design, so the one-tactic padding probe and elaborated-binder checks have no declarations to test. The external source proofs were inspected as text, not rebuilt.
- **T2 proof execution and the full arithmetic end-goal assemblies.** The sampled signatures and the explicit repaired inequalities were checked. This review does not establish that all of the source library's scale tactics execute at this repository's different pins, or re-prove its downstream arithmetic theorems. These limitations do not change the filed statuses.
- No cited source text required a new access request. Both manifest entries were readable through their already cached legal sources; the manifest was left unchanged.

Automatic checks set aside as false positives: none on the unchanged design. The signed-copy diagnostic's “no roadmap has that name” messages for the three HyperfiniteLengthCategories designs describe the gate's resolution domain, not the absence of their readable board texts.

## Source issues

- none

## For the human reviewers

- Admission of InterpolationAtRetainedPlaces and Parts II–III remains an external ordering question. The repair reports submitted designs, but they are not admitted in the supplied order and their newer design texts are unavailable here. This review does not ask for replanning them.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "9a4306b25db40c5a75f23bdd516bcb04ab932203", "job": "REV-DESIGN-InterpolationAtRetainedPlacesPartIV~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
