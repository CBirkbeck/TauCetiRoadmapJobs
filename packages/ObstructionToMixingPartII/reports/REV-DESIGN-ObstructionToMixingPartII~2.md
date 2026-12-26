<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46253#issuecomment-8090342138 -->
Review (codex) of e493149

Verdict: needs_changes

**Source independence:** 20 passages compared with 2 sources: the 15 seeded sections plus the action, tag, stock, bobbin and basket passages. No copied prose, table, figure or exercise sequence was identified. OAI26lib has the largest share, 21 of 28 section-level locator groups (21 formal-library groups and seven manuscript comparisons). Its file organization and the manuscript contents were compared with the four layers: the layers group constructions by their mathematical dependencies, without a one-to-one run of source chapters. Mathematical fields and formulas necessarily agree.

**Research link:** OpenAI (2026), OAI26lib Geo/Relative.lean, relative, and Production.lean, production, connect these finite stock, activation and stake constructions to the sampling-conditional obstruction used in the arithmetic assemblies. OAI26TSF Theorem 12.9 states the manuscript's obstruction to mixing. This line rests on the source declarations and the README's explicitly named end goals, not independent verification of those assemblies.

**Scope:** in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the publication, personal-mathematics and importance tests for these openai/math constructions. Both sources are unrefereed OpenAI releases, 2026. The objects are mathematical finite geometry, additive-category actions and inequalities serving number theory; basic finite carriers exist at the pins, while the named category and activation infrastructure is planned by suppliers.

1. **F01** (P2) The scalar-sum Check needs a nonempty stock.

   The Check in 1.2, `packages/ObstructionToMixingPartII/design/README.md`, line 115, asserts that identity plus identity is not a scalar for the arbitrary stock of line 98. Take colours, labels and slots all empty. This is a stock: OAI26lib Housing/Basic.lean, Stock (extraction lines 138–147), requires finiteness, whereas nonemptiness is a separate field of Fits (line 160). There is exactly one matrix on the empty slot type; identity + identity = 0, which is a scalar by Housing/Closure.lean, Scalar.zero (line 91). No diagonal entry exists. The same unrestricted assertion occurs in `design/plan.json`, line 105, in the test named sum_not_scalar.

   Change just the Check and that test to begin “For a stock with at least one slot”. At a chosen slot its diagonal entry is 2, whose absolute value exceeds 1, so the repaired Check fails exactly as intended. Keep the closure theorem over arbitrary stocks: it also holds for the empty stock.

2. **F02** (P2) A drum line between halls cannot be the star of a parade.

   The Layer 3 example in `packages/ObstructionToMixingPartII/design/README.md`, line 475, promises “a parade whose star is a drum line between two halls”, but this contradicts the definition it illustrates. A parade's star has no cable labels (3.14, line 438). A line between bobbins contains the cable (x, z, a) for every pair of endpoints (3.11; OAI26lib Geo/Bobbin.lean, line, extraction lines 72–76). Each hall has echo(j)·copies slots, a positive number, by 3.13(a) and Geo/Yards.lean, ground_card (line 82). Thus a line between halls has at least one cable label, while the required number is zero. The definition in Geo/Pad.lean, Parade, lines 24–32, explicitly imposes this exclusion too.

   Replace only that example with “the packed line from attic(j, {u}) to hall(j, u)”. This line is packed by the Sends assertion of 3.13(b) and 3.11(c); its cable labels are allowed because it is presented as a packed line. Keep the surrounding march and padded-parade examples.

**Summary.** Two false examples need correction: the sum of two identity scalars can be a scalar on an empty stock, and a nonempty drum line between halls cannot be the star of a parade. All three previous blocking findings are repaired, and the 22 filed sections are carried without departure. There are two P2 findings, no new small corrections and no format notes; the current SimultaneousArithmeticRealization supplier text could not be verified.

## Questions for the author

Which current text supplies SimultaneousArithmeticRealization §§1.1–1.6? Its board package contains the filing and target, which identify the intended owner, but no design or roadmap README was available; the roadmap lookup found neither a main nor an open-pull-request copy. The previous review's claim to have read a submitted design cannot certify these citations at the current heads. This question concerns access to the existing owner, not a request to re-plan its material here.

## Verified sound

The review read all four layers, all 22 targets, their routes and 51 Checks, the plan, manifest and filed statements. It checked the changed passages afresh and searched for the repaired patterns elsewhere. The adversarial record below includes every seeded target, every headline and both new findings. Values in toy examples test the indicated algebra or normalization; they are not claimed to satisfy the enormous bounds of a stage unless explicitly stated.

The design has no supplier additions and its plan has an empty gaps list. No computational algorithm, copied source passage, sorry'd data, set_option, private machine path, route-specific restriction or re-planned existing roadmap was found in the material under review. The certificate in 1.7 is a mathematical witness to an inequality, not an executable certification procedure. The dependency chain 1.3 → 1.6 → 1.7, 2.8 → 2.9 → 2.10 → 3.11 → 3.13 → 3.14 → 3.15, and 2.8/3.13 → 4.16 → 4.20 → 4.21 explains the mathematical layer order.

### Previous remarks, checked individually

The earlier report's R01–R03 are called F01–F03 in the repair report. None is re-raised.

| Earlier remark | Repaired passage in the design README | Verification | Status |
|---|---|---|---|
| F01: reversed multiplication witness | Conventions, line 37: “the two hold together only when scalar(a) = 0”; the Check of 1.1 repeats the corrected implication | For a = E₁₀ and b = E₀₀, ab = a and ba = 0. Transposition gives bᵀaᵀ = E₀₁ and aᵀbᵀ = 0: a nonzero model of the reversed law, not of the stated law. | repaired |
| F02: share fraction substituted for stake | Summary, line 12: “The stake of the nodes of a board, half their share fraction”; the same paragraph bounds “lost stake” | 4.16 defines sh/(2·#shares). Total stake is 1/2, not 1; the Summary now agrees with 4.16(c) and 4.21(b). | repaired |
| F03: roadmap imports in the proposed Lean acceptance file | Conventions, Formal statements, line 52: “against the pinned Mathlib and Tau Ceti alone” and “states no theorem” | Each listed headline needs missing stock, activation, stage or suite carriers; searches at both pins found no such API. No surrogate theorem or proposed roadmap import remains. | repaired |
| C01: wrong object in a Check's title | 2.10, line 357: “Two slots, one colour” | The two stage slots share their layer, board and grid cell; the cell, hence the colour, agrees. Their copy indices may differ. | repaired |
| C02: unnecessary impossible premise in the coin Check | 4.16, line 506: “1/2 ≤ A²·2·coin” | It gives coin ≥ 1/(4A²) ≥ A⁻³ since A ≥ 4. No extra comparison of a fixed positive stake with an arbitrarily small coin remains. | repaired |
| N01: process wording | Formal statements, line 52, and Scope and ownership, lines 655–673 | The former filing and hand-off clauses are absent; the replacement describes mathematical ownership and the pinned acceptance file. | repaired |
| N02: overloaded letters | Conventions, line 39: “Some letters are also bound inside one section, and that binding holds there” | The following list distinguishes tag H, frame parameter H, layer count H, pack M, repetition bound N, the two κ's, widths and the triple w. Each agrees with its use. | repaired |

### Seeded source sample

Both recorded sources were readable in the legal source cache at commit 25d68c0. No locator was marked unverified in the manifest. The formal source is cited below relative to `lean/OAI/NumberTheory/EllipticRank`; line references are to its extraction, not printed pages. The manuscript references use the numbers actually printed on its pages. This checks source statements and the relevant proof steps as text, not a fresh build of openai/math.

| Sampled target | Source opened and evidence | Result |
|---|---|---|
| 1.2 Closure of scalars and signed cell tables | OAI26lib Housing/Closure.lean, edge_mul/edge_post/edge_pre, Scalar.place, mul_left/mul_right, post_apply/pre_apply, Scalar.mul/neg/zero/identity and Gate.zero/neg/post/pre | Nonzero-term and single-term arguments agree, including arbitrary finite stocks. The added Check fails on the empty one: R01. |
| 1.3 Pieces, panels and packs | Housing/Panel.lean, Piece and Panel, especially Panel fields at lines 112–156; Housing/Pack.lean, pack and split-union assertions | The piece, panel conditions, pack and union statements match. Finite indexing, disjointness, nonempty column/row and matching requirements are retained where used. |
| 1.4 Weights of sets of slots | Housing/Weight.lean, weight_empty (22), the sum/union laws and full_pos (58); Housing/Sums.lean | Empty weight is zero; positive total weight uses Fits, which provides inhabited slots and good cells. Cover inequalities do not require a disjoint cover. |
| 1.5 Frame boxes | Housing/Frame.lean, radius/Good/Envelope/Wide/Thin (29–50), dens (61), normal_core (103), Wide.cell (115), Thin.pin (128), Thin.brick (132) | Positivity and lower level bounds are retained. The thin pin estimate requires the absolute active tag to be 1. Density exponent d+8 equals (d+6)+2. |
| 1.6 Panels at frames | Housing/PanelFrame.lean, gx/gy/gz (32, 39, 46), member existence (58–66), wide and thin bounds (78–93) | All three frames, recentring of tag 0 and the covers agree. The t = 10 bound uses the larger frame range. |
| 1.7 The certificate of a pack and panel activation | Housing/Canon.lean (20–36); DeclareACT.lean actSpec/block/cert; Block.lean valid (111–114); Cert.lean valid (47–53); Activate.lean claim (103–106), ready (128–134) | The quantifiers over D, h and N, #D·N ≤ s⁻¹⁰, the claim and payload coverage condition agree. The empty D case has mass and claim zero. |
| 2.8 Layers, nodes and slots of a stage | Geo/Tower.lean height (29), echo (60), grid/shares (99–114); Geo/Population.lean Node/Share/Fork/Batch/Slot (25–54), nonemptiness (63–69) and counts | H = ceil(16L), echo(j) = 4^(8j), distinct copy indices and nonempty finite carriers match. The construction uses the medium interface, not an equality of particular lane encodings. |
| 3.12 Bridges | Geo/Limits.lean scale (28–30), quota (48), bridge_ready (102–104) | The uppermost layer's omitted input weight and H ≥ 16L give the claimed tolerance. Readiness requires packedness as well as coverage. |
| 3.13 Masks, attics and halls | Geo/Yards.lean shareCount, roof_card (72), ground_card (82), attic (99), hall (119); Geo/Routes.lean descend (23), ascend (37), forward (54) | Mask weights, common-cell bobbins and all three Sends assertions agree; the red parity and link-tag changes have the stated directions. |
| 3.14 Padded parades | Geo/Pad.lean Parade (24–32), event (53–57), out_pack (129), ready (137), seat_edge/seat_table (149–162) | The absence of cable labels is an essential hypothesis of the split-family construction. The theorem agrees; the added Layer 3 example does not: R02. |
| 3.15 The walk | Geo/Walk.lean march (20), walk (35), walk_ready (37), walk_edge (58) | The empty masks eliminate the over pieces. Nonzero entries preserve the node and change hub/stage status. |
| 4.17 Switches and diagonal masks | Geo/Switch.lean colour/cell (29 onward), product formulas (74–119), diagonal formulas (131–162), restriction (171–180) | Source specializes to stock(p). The added arbitrary-stock statement explicitly keeps colours, sufficient for scalarity; the filed specialization remains in (b). |
| 4.19 Stakes of scenes | Geo/Faces.lean stake_rough (20), stake_clear (23), stake_mist (30) | N², 1/N and the minus sign before streak·count agree; standing bounds ensure the elementary inequalities in the route. |
| 4.21 Balance and the chosen suite | Geo/Balance.lean atlas (21), close_av (25), lost_stake (40), balanced (49), suite/suite_ok/lost_bound (70–75); Geo/Sample.lean Atlas/regular | The source's nonempty averaging hypothesis is retained in the Check; source/target cylinder sizes I and 2I and the price ratio cancel as claimed. |
| 4.22 What the manuscript states | OAI26TSF Definitions 8.5–8.6, p. 169; Definitions 8.7–8.9, p. 170; Theorem 12.9, pp. 338–339; §12.4.2, p. 341; repeated-copy paragraph, p. 345 | All seven comparisons match the cited text. The manuscript is compared, not substituted for the formal statements or their hypotheses. |

### Adversarial computations

| Statement | Instances tried | Values computed on both sides | Result | Change |
|---|---|---|---|---|
| 1.1 action and multiplication convention | Two slots of one colour, a = E₁₀, b = E₀₀; transpose model on ℤ² | ab = E₁₀, ba = 0; bᵀaᵀ = E₀₁, aᵀbᵀ = 0. Both action laws together force scalar(a) = 0. Additivity at 0 gives scalar(0) = 0 and gate(0) = 0. | Correct repaired witness; zero action is excluded on nonzero V by scalar(identity) = id. | none |
| 1.2 closure and scalar-sum Check | Empty slots; one slot; two differently coloured slots | Empty: identity + identity = 0 and Scalar(0) is true. One slot: diagonal 2, absolute bound 2 ≤ 1 false. Different colours: identity·E₁₀ = E₁₀, colour condition false. | Closure holds; first Check overclaims. | R01 |
| 1.3 pieces, panels, packs | Empty family; two pieces sharing an input; row ratio t = 1/2 | Empty union has empty supports, table 0 and splitness true. Shared input belongs to two pieces, multiplicity 2 > 1, so splitness false. (1+t)^8 = 6561/256 on both sides of the row-factor simplification. | Empty pack is allowed; overlapping families are not certified by the union theorem. | none |
| 1.4 weight | Empty set; disjoint singleton sets of payloads c,d; a duplicated singleton | 0; c+d = c+d; union weight c ≤ 2c, with strict inequality for c > 0. Total weight > 0 uses a slot of positive payload. | Addition needs disjointness, subadditivity does not. | none |
| 1.5 frame and density | z = 0; d = 1000, s = 10⁻⁶; active tag 2 with p_a = 2 | radius(0) = dens(0) = 0. ((d+8)s^500)/s^498 = 1.008·10⁻⁹ ≤ 1. For the wrong tag, p_a·t_a−1 = 3 instead of 0. | Zero is handled as a junk value; active-tag hypothesis excludes the wrong normalization. | none |
| 1.6 panel frames | Largest ratio t = 10; smallest t = s; recentred tag H = −1 | Output level 11z ≤ 11M ≤ 10^60 M. Label level sz ≥ s^10 zmin. New tag has absolute value 1 ≤ s⁻³. | All fit the stated enlarged frame bounds. | none |
| 1.7 activation certificate and headline | D empty; s = 10⁻⁶; t = 1/2 | Empty: #D = mass = claim = 0. q = 10⁻¹², h_e/ε = 10⁻⁶⁰, δ/ε = 10⁻¹²⁰, θ = 10^600. Lane bound factor s⁻²⁰⁰⁰⁰s²¹⁰⁰⁰s⁻¹⁰ = s^990. Row factor (1+t)^7(1+t) = 6561/256. 10⁴s² = 10⁻⁸ = s/100 ≤ s/4. | Correct normalization and certificate bounds, including empty repetitions. | none |
| 2.8 stage population | First successor layer; junk-size toy L = 1/32 | echo(1) = 65536, multiplied by 4⁻⁸ gives 1. For toy L, ceil(16L) = 1 but L + 1/2 = 17/32, showing why stage bounds cannot be discarded in the upper estimate. Actual stages have L enormous and positive. | Quantifiers stay over stages; no small-L extension is claimed. | none |
| 2.9 tags and cells | Blank board, one blue push; hub layer j = 3 | Tags (0,1,w,0,0,0) become (0,1,w,1,0,0). Hub tags are (0,0,1,0,0,0). Distinct copies keep the same grid cell and hence the same colour. | Sign and colour convention agree with Paint and Booth. | none |
| 2.10 stock-fit headline | Self-cable; dummy brick; slot count upper bound | Self-cable level difference and active-tag difference are both 0, so it is not a good active brick. Dummy has active shift 1 and H shift 0. Slot counts bounded by zmin^420 + zmin^460 ≤ zmin^500 at the stage's zmin. | The good/dummy branch is necessary; total finite stock bounds have room. | none |
| 3.11 bobbins and packed lines | Empty source bobbin under Sends; two positive endpoints | Close(a,0,y) forces 0 ≤ y ≤ e^a·0 = 0. Empty endpoints give zero edges. One endpoint pair gives exactly the cable (x,z,a). | Empty and nonempty cases agree with line and Sends. | none |
| 3.12 bridge headline | Successive layers; omit only the top layer | echo factor 4⁸, volume factor 4^d, density factor 4⁻(d+8): product 1. With common layer weight q, total Hq and open-layer weight (H−1)q have ratio 1 + 1/(H−1) ≤ exp(1/(2L)). | The payload hypothesis of 1.7 is met; s ≤ 1/L is supplied by the stage. | none |
| 3.13 masks, attics and halls | Empty mask; one node; the three jumps | Empty roof has cardinality 0; a hall has echo(j)·copies > 0. Ratios P, 4/P and 4 satisfy P·(4/P) = 4. Tag 1 increments +1, −1, 0; red parity changes by ±1 in the third jump. | Correct signs, cardinalities and directions. | none |
| 3.14 padded-parade headline and example | Empty star; drum line between halls at layers j,k | Empty star has 0 cable labels. Hall-to-hall line has echo(j)·echo(k)·copies² > 0 cable labels, whereas Parade requires 0. For a genuine parade, the star contributes 0 cable labels and decoding gives at most 1 constituent per support element. | Padded theorem retains its needed hypothesis; example violates it. | R02 |
| 3.15 walk headline | Empty masks, hub-to-hub pair and diagonal pair | over(j) has source and target ∅, hence 0 edges. Every surviving edge changes the hub/stage indicator 0 ↔ 1, so diagonal and hub-to-hub entries are 0. | Consistent with the ready padded piece and node preservation. | none |
| 4.16 stake headline and repaired Summary | All nodes; four equally weighted shares; coin lower bound | Total stake 4/(2·4) = 1/2, wrong normalization 4/4 = 1. Sum of scene stakes 1/2 ≤ 2A²·coin gives coin ≥ 1/(4A²) ≥ A⁻³ for A ≥ 4. | Repaired Summary and Check agree with the theorem. | none |
| 4.17 switches and masks | Empty switch; swap of two same-colour slots; P={0}, Q={1} | Empty op = 0. Swap squared = I₂ = diag(src). For g=[[1,2],[3,4]], diag(Q)g diag(P)=[[0,0],[3,0]]. A swap between different colours has a nonzero forbidden entry. | Source/target order is correct; colour preservation is essential. | none |
| 4.18 baskets | Four shares: b={1,2}, c={3}; b={1,2,3}, c={2,3} | First a={1,2,3}: 3/8 = 2/8+1/8. Second a={3}: 1/8 = 3/8+2/8−1/2. Empty exchange has src=dst=∅. | Modulo-total advancement uses total density 1/2 consistently. | none |
| 4.19 face estimates | Minimum n = 2^40; full-fog expansion | n=1099511627776 > 2·10⁷; 2/n≈1.819·10⁻¹² < (log 2)³≈0.333025. With coin=scale·unit and streak=coin·signal, (stake−scale·price)−coin(1−price/unit−signal·count)=stake−coin+streak·count. | Constants and full-fog sign agree. | none |
| 4.20 clips and flags | Toy: 2 passes, 4 digits, 2 grid points; k=2, one chosen pass and grid point; k=0 and k=n | Selected count 2 of 16, proportion 1/8 = (2/4)·(1/4). k=0 gives 0; k=n and T=true gives full scene and factor 1. | The two independent frequencies multiply with the stated clip factor. | none |
| 4.21 atlas, balance and chosen-suite headline | s=10⁻⁶; retained main terms; empty average | Lower atlas ratio (3/5)s⁻⁵⁰ = 0.6·10^300 ≥ 1. Lost bound ratio [(1/2)A⁻¹²⁰]/A⁻¹⁰⁰ = A⁻²⁰/2 ≤ 1/2. Main coefficients price(s)·C·α/I and price(t)·R/(2I) coincide after C=R/(1+t)^8 and price(t)=price(s)·2α/(1+t)^8. Error sum 2s^450+s^500+2s^300 ≤ 5s^300 ≤ s^10. Empty mean 0 is not Close(0) to 1; passes are nonempty. | Correct cancellation; nonempty averaging explicitly retained. | none |
| 4.22 manuscript comparison | Six tags; one layer step in each presentation | g+2=8 for g=6. Manuscript Q ratio 2 versus stock Q ratio 4. Manuscript link alternates 0,1; stock red tag alternates 0,1 while hub/stage link changes 0→1→0. | These are identified differences, not asserted equalities. | none |

### Library and ownership audit

The pins in the plan agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened at those pins, rather than inferred from names:

| Pinned file and line | Declaration and what it supplies |
|---|---|
| Mathlib/Logic/Equiv/PartialEquiv.lean:113, 144, 546 | PartialEquiv, symm and ofSet. The structure supplies partial inverses on source/target sets, not colours, finiteness or nonemptiness; 4.17 adds colour preservation. |
| Mathlib/Data/Finset/Card.lean:679 | Finset.exists_subset_card_eq, with requested size bounded by the set's cardinality. |
| Mathlib/Data/Fintype/Card.lean:134 | Finset.card_compl; natural subtraction is used only with card ≤ the total. |
| Mathlib/Data/Fintype/EquivFin.lean:142 | Fintype.equivOfCardEq, an equivalence of finite types with equal cardinality. |
| Mathlib/Data/Fintype/BigOperators.lean:202 | Fintype.card_fun: #functions = (#codomain)^(#domain), including empty domain. |
| Mathlib/Algebra/BigOperators/Finprod.lean:93, 416 | The to_additive declarations generate finsum and finsum_eq_sum_of_fintype. |
| Mathlib/Algebra/Order/Floor/Defs.lean:125, 129 | Nat.floor and Nat.ceil are native FloorSemiring operations, with natural-valued floor taking zero below zero. |
| Mathlib/Algebra/Order/Floor/Semiring.lean:47, 63, 179, 357 | Nat.floor_le, lt_floor_add_one, le_ceil and ceil_lt_add_one. The required nonnegativity for floor_le and ceil_lt_add_one is satisfied by the positive stage quantities. |
| TauCeti/RepresentationTheory/SignedPermutation.lean:116 | signedPermRep concerns a total monoid action and sign cocycle on a finitely supported module. It does not define stock scalars, partial switches, panels or readiness. |

Object searches of the pinned sources, main roadmaps, available board packages and the open-head roadmap service found no second owner of the new actions, panels, packed stage stock, padded parades or stakes. Shared finite-set and partial-equivalence constructions are cited above. Existing scalar/table API is explicitly cited to SimultaneousArithmeticRealization in 1.2(c)–(d), whose current text remains unavailable as explained below. The arbitrary-stock switch extension is a mathematical specialization of PartialEquiv with a new colour law, not a second declaration of PartialEquiv.

Read ownership boundaries at the open heads: `TauCetiRoadmap/ActivationOfProjectedProductsPartV/README.md`, lines 612–634 (pull request 8490), owns certificate-to-light estimates; `TauCetiRoadmap/SimultaneousArithmeticRealizationPartII/README.md`, lines 784–809 (pull request 8905), owns operators, crossings and responses; `TauCetiRoadmap/ActivationOfProjectedProductsPartII/README.md`, §4.14, line 486 (pull request 8982), owns abstract activation certificates and knots; `TauCetiRoadmap/SimultaneousArithmeticRealizationPartIII/README.md`, lines 690–711 (pull request 8995), owns live signals and initial supplies; `TauCetiRoadmap/SamplingFromExpandingNetsPartII/README.md`, lines 663–673 and §4.19(b), line 606 (pull request 9109), owns the sampling input. These are not competing definitions of the present panels, stage stock or walk. No conflicting revision, dropped cited id or second copy on main was identified.

Overlap check: read ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIII and SamplingFromExpandingNetsPartII; abstract certificates and knots belong to ActivationOfProjectedProductsPartII, certificate-to-light estimates to ActivationOfProjectedProductsPartV, operator/response theory to SimultaneousArithmeticRealizationPartII, live-signal supplies to SimultaneousArithmeticRealizationPartIII, and sampling to SamplingFromExpandingNetsPartII. This design owns the panel-specific certificate, stage stock, padded pieces and stakes. The other two closest-roadmap lists contained no entries.

### Suppliers and mechanical checks

The current board designs resolve ObstructionToMixing §§0.28, 1.1–1.3, 1.5–1.7, 2.8, 3.13–3.15, 3.17–3.18, 4.19–4.21, 5.24, 5.26 and 5.27: their environment/comparison, stage, price, board, rise, retention, suite, counting and medium statements cover the uses here. Particularly, `packages/ObstructionToMixing/design/README.md`, §5.26(e), line 808 onward, and §5.27(d), line 833 onward, explicitly allow every medium, justifying this design's extension beyond the formal source's chosen medium. The half-share normalization is not imported from that supplier; it is defined here in 4.16.

HyperfiniteLengthCategories §§2.4–2.5 and 4.9–4.10 supply internal dependent types, quotation and legality; HyperfiniteLengthCategoriesPartII §1.2 supplies scales; HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.9 and 3.12 supply signatures, length categories, objects and their additive endomorphisms and kernels. These sections were opened in their board designs. The variable dimension of an internal stock is covered by dependent internal types, not an assumed constant standard dimension.

At the open heads, ActivationOfProjectedProductsPartII §4.14(a),(c),(e) at 63c359e and PressureLawsAndTaggedPacketsPartIV §5.10 at 9924448 were opened. The former supplies the range, blocks, claim and knot estimates used in 1.7 and the grids; the latter supplies the angular density and cone interpretation used in 1.5–1.7. With d ballast coordinates and six tags, its exponent #Axis+2 is d+8. No upward or cyclic edge was reported. The 34 unresolved SimultaneousArithmeticRealization references are not certified by these checks.

Dependency-check output:

```text
candidate: ObstructionToMixingPartII is not in the merge order yet; checked as if placed after ObstructionToMixing (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 794 edges, 0 problem(s)
```

The section check emitted 90 UNRESOLVED lines, all saying “no roadmap has that name”: 47 for ObstructionToMixing, 34 for SimultaneousArithmeticRealization, 4 for HyperfiniteLengthCategories, 1 for HyperfiniteLengthCategoriesPartII and 4 for HyperfiniteLengthCategoriesPartIII. It emitted no CYCLE, HELD, NO-NEEDS or UNSECTIONED diagnostic. Its exact output follows, split into short blocks for readability.

```text
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategories §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategories §2.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategories §4.10: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategories §4.9: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategoriesPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategoriesPartIII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategoriesPartIII §2.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategoriesPartIII §3.12: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: HyperfiniteLengthCategoriesPartIII §3.9: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: SimultaneousArithmeticRealization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:81: SimultaneousArithmeticRealization §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:107: SimultaneousArithmeticRealization §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:145: SimultaneousArithmeticRealization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:145: SimultaneousArithmeticRealization §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:145: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:165: SimultaneousArithmeticRealization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:165: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:165: SimultaneousArithmeticRealization §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:197: SimultaneousArithmeticRealization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:197: SimultaneousArithmeticRealization §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:197: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:197: SimultaneousArithmeticRealization §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:197: SimultaneousArithmeticRealization §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:220: SimultaneousArithmeticRealization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:220: SimultaneousArithmeticRealization §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:259: SimultaneousArithmeticRealization §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:259: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:259: SimultaneousArithmeticRealization §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:259: SimultaneousArithmeticRealization §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:259: SimultaneousArithmeticRealization §1.6: no roadmap has that name
```

```text
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:296: ObstructionToMixing §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:296: ObstructionToMixing §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:296: ObstructionToMixing §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:296: ObstructionToMixing §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:296: ObstructionToMixing §2.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:296: ObstructionToMixing §3.13: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:296: ObstructionToMixing §5.24: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:296: ObstructionToMixing §5.26: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:296: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:320: ObstructionToMixing §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:320: ObstructionToMixing §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:320: ObstructionToMixing §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:320: ObstructionToMixing §2.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:320: ObstructionToMixing §5.24: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:320: SimultaneousArithmeticRealization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:348: ObstructionToMixing §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:348: ObstructionToMixing §3.13: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:348: ObstructionToMixing §3.14: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:348: ObstructionToMixing §3.15: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:348: ObstructionToMixing §3.17: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:348: ObstructionToMixing §3.18: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:348: ObstructionToMixing §5.24: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:348: ObstructionToMixing §5.26: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:348: SimultaneousArithmeticRealization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:384: SimultaneousArithmeticRealization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:384: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:401: ObstructionToMixing §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:401: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:425: ObstructionToMixing §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:425: SimultaneousArithmeticRealization §1.3: no roadmap has that name
```

```text
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:497: ObstructionToMixing §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:497: ObstructionToMixing §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:497: ObstructionToMixing §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:497: ObstructionToMixing §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:497: ObstructionToMixing §5.24: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:497: ObstructionToMixing §5.26: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:497: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:519: SimultaneousArithmeticRealization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:519: SimultaneousArithmeticRealization §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:556: ObstructionToMixing §1.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:556: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §3.13: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §3.15: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §3.18: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §4.19: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §4.20: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §4.21: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §5.24: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §5.26: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: ObstructionToMixing §5.27: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:579: SimultaneousArithmeticRealization §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:607: ObstructionToMixing §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:607: ObstructionToMixing §3.13: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:607: ObstructionToMixing §3.15: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:607: ObstructionToMixing §4.19: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:607: ObstructionToMixing §4.20: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:607: ObstructionToMixing §4.21: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:607: ObstructionToMixing §5.26: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/ObstructionToMixingPartII/README.md:607: SimultaneousArithmeticRealization §1.3: no roadmap has that name
```

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
sections: 90 finding(s) against b63f1b887e6d (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

### Headline acceptance test and downstream use

The Summary names panel activation (1.7(c)), stock fit (2.10(c)), bridge/padded-piece/walk readiness (3.12, 3.14, 3.15), and scene stakes and regular-suite loss (4.16, 4.21), with the further end result on balance in 4.21(c). The proposed Formal statements paragraph lists these and their missing carriers. Searches at the pins support that account: native finite sets and partial equivalences alone do not provide the environment/stock, activation-certificate, stage, panel or regular-suite APIs. Describing them all from scratch would be the forbidden long encoding rather than a few simple definitions. There is no Suggested.lean in this design; consequently there are no sorried theorems to probe for padding, no declarations to #check and no import header to elaborate. Elaboration: not available (this lane does not elaborate; say so in the report). No Lean command was run.

Downstream use: panel activation, 6 clauses: valid environment → SimultaneousArithmeticRealization §1.1(a), current text unavailable; fitting stock → its §1.1(e), unavailable; packed piece → 1.3(c); payload coverage → 1.4 and the Up convention; repetitions h,D,N and Ready → its §1.2(e), unavailable, checked directly in OAI26lib Housing/Activate.lean; valid certificate and claim → 1.7(b) and ActivationOfProjectedProductsPartII §4.14(c). The source supports the complete assertion; current supplier resolution is incomplete.

Downstream use: stock and ready gates for a stage, 6 clauses: stage and environment → ObstructionToMixing §1.1; arbitrary medium → its §5.26(e) and §5.27(d); stock construction and fit → 2.8–2.10, with Fits owned by the unavailable SimultaneousArithmeticRealization §1.1(e); packed bridge covering open layers → 3.11–3.12; padded parade and agreement on seats → 3.13–3.14; walk's readiness and node-preserving alternating edges → 3.15. The source text confirms the construction for the chosen medium, and the resolved supplier's medium axioms cover the generalization.

Downstream use: stakes and retained masks needed by the veto, 6 clauses: stage, boards and prices → ObstructionToMixing §§1.1–1.7; share counts and stake → 2.8, 3.13 and 4.16; price/coin and full-fog comparisons → 4.16(c), 4.19; retained masks and frequencies → 4.20 using ObstructionToMixing §§5.26–5.27; regular suite at ν(s) → 4.21(a),(d) using ObstructionToMixing §4.20(a); balance and lost-stake bound → 4.21(b),(c). Identifying these stakes with lengths is expressly left to ObstructionToMixingPartIII, not asserted by this design.

### Filed text and additions

The filed text is board issue 41707. Its §§1–22 correspond to design §§1.1–1.7, 2.8–2.10, 3.11–3.15 and 4.16–4.22 respectively. Each definition, theorem, constant, quantifier and status is retained. The hyperfinite-category references follow their current numbering without switching owners. In particular the filed stage-specific §17 is retained as 4.17(b), beside the general extension (a). The fixes to the Summary and Checks do not alter filed §§16 or 21. Neither R01 nor R02 concerns a filed statement.

Filed text: 22 sections compared; departures: none.

## Beyond the filed text

The design adds Checks, worked values and explicit proof routes; the action's elementary additive API; colour-preserving switch calculus for arbitrary stocks alongside the filed stage case; the all-media formulation supported by ObstructionToMixing §§5.26(e), 5.27(d); and ownership, supplier and pinned-Lean guidance. The new false examples are R01 and R02. The end-goal chain is retained from the filing rather than invented from roadmap names.

Source independence: 20 passages compared with 2 sources: the 15 seeded sections plus the action, tag, stock, bobbin and basket passages. No copied prose, table, figure or exercise sequence was identified. OAI26lib has the largest share, 21 of 28 section-level locator groups (21 formal-library groups and seven manuscript comparisons). Its file organization and the manuscript contents were compared with the four layers: the layers group constructions by their mathematical dependencies, without a one-to-one run of source chapters. Mathematical fields and formulas necessarily agree.

Research link: OpenAI (2026), OAI26lib Geo/Relative.lean, relative, and Production.lean, production, connect these finite stock, activation and stake constructions to the sampling-conditional obstruction used in the arithmetic assemblies. OAI26TSF Theorem 12.9 states the manuscript's obstruction to mixing. This line rests on the source declarations and the README's explicitly named end goals, not independent verification of those assemblies.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) covers the publication, personal-mathematics and importance tests for these openai/math constructions. Both sources are unrefereed OpenAI releases, 2026. The objects are mathematical finite geometry, additive-category actions and inequalities serving number theory; basic finite carriers exist at the pins, while the named category and activation infrastructure is planned by suppliers.

## Not verifiable

- SimultaneousArithmeticRealization §§1.1–1.6 could not be opened at a current roadmap head or board design. Its filing and target establish the intended owner but do not replace that supplier contract. The previous review reported a submitted design; that text is absent from the files available this round. Consequently 34 section diagnostics remain unresolved, and the dependent clauses above are not marked supplier-verified. This is not a claim that its mathematics is false or that no owner was ever assigned.
- ObstructionToMixingPartIII, InterpolationAtRetainedPlacesPartIII and VerticalFluxReductionPartII–III have target material but no available roadmap README against which to verify their detailed consumer statements. The formal source supports the advertised mathematical direction, including the sampling hypothesis of Geo/Relative.lean, NeedsSampling and relative; it does not certify future roadmap section numbers.
- This lane does not elaborate Lean. It did not rebuild either external formal source or check a kernel-produced proof artifact. There is no Suggested.lean to test at this design stage.
- Automatic checks set aside as false positives: 56 “no roadmap has that name” diagnostics, namely ObstructionToMixing (47), HyperfiniteLengthCategories (4), HyperfiniteLengthCategoriesPartII (1) and HyperfiniteLengthCategoriesPartIII (4). Their cited sections were found and read in current board designs. The other 34 diagnostics were not set aside.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "e49314953ced967dcd80d7c70aec94869d0dec8b", "job": "REV-DESIGN-ObstructionToMixingPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
