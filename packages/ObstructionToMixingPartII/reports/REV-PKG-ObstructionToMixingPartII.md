<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46477#issuecomment-8093356258 -->
Review (codex) of 02367da

Verdict: needs_changes

**Source independence:** 28 passages compared with 2 sources, including the 15 sampled sections, six further mathematical sections and seven manuscript comparisons. No non-forced copied passage or reused table was found. OAI26lib has the largest share: 21 of 22 numbered sections' source attributions, with multiple declaration locators in each. Its dependency-organised formal files have no textbook table of contents; the four roadmap layers group their constructions by the headline interfaces. The manuscript's contents and §§8, 12 were compared: no one-to-one chapter arrangement. Needs lines 198, 221, 260, 349, 385, 402, 445, 498 and 610 force the essential construction order.

**Research link:** The README and OAI26lib Geo/Relative.lean, Relative, connect these readiness constructions to the obstruction goal conditional on sampling. Production.lean then uses that goal in the formal arithmetic assembly. OpenAI's 2026 Tate–Shafarevich preprint supplies the stated arithmetic motivation; this review does not assert an unconditional consequence beyond those inputs.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying these definitions and theorems. It meets the publication, personal-mathematics and importance tests here. The subject is combinatorial geometry and length-category mathematics; the bottom interfaces use finite sums, partial bijections and real inequalities. The sources identify themselves as a 2026 preprint and formal repository, not refereed venues.

1. **F01** (P1) The sections supplying stocks, readiness and their geometric estimates are unavailable.

   An implementer cannot obtain the principal inputs of panel activation or the stock construction from the cited roadmap. In `packages/ObstructionToMixingPartII/README.md`, the conventions at line 35, the needs of 1.1 at line 82 and the supplier contract at lines 692–699 consume SimultaneousArithmeticRealization §§1.1–1.6: cells, bricks, stocks, Fits, signed tables, Ready, sector estimates and the range bound. I checked main, the available open heads, the board package index, the merge order and the supplier's board folder. There is no roadmap README or design README for that supplier, and its base name is absent from the merge order. Its filed text, board issue 41546, is a specification rather than the cited section contract. The similarly named Parts II and III do not repair this: SimultaneousArithmeticRealizationPartII, pull request 8905, `TauCetiRoadmap/SimultaneousArithmeticRealizationPartII/README.md`, line 802, itself assigns these foundations to the absent base roadmap. ObstructionToMixing §0.28, `packages/ObstructionToMixing/design/README.md`, lines 56–66, does provide environments and logarithmic comparison, but not stocks, Ready or the cell and brick estimates.

   Supply the missing prerequisite statements before treating these citations as dependencies. If the base supplier is not available to precede this package, state the necessary foundations in new sections here, explicitly retaining their intended ownership in SimultaneousArithmeticRealization, and cite those sections. Reuse ObstructionToMixing §0.28 for the comparison calculus it actually supplies. Merely linking the external formal library or repeating the supplier's name does not create the roadmap contract. The test for the repair is concrete: every absent entry in the supplier table below must resolve to a statement, including the universal repetition quantifier in Ready and the range estimate used in 1.7.

2. **F02** (P2) Activity does not exclude zero gates on the zero object.

   The second Check of 1.1 attributes more force to activity than its definition has. In `packages/ObstructionToMixingPartII/README.md`, line 93 says that activity excludes the all-zero gate family, immediately after line 92 constructs the zero action on V = 0. For this action, every gate has kernel ⊤ = ⊥, so every readiness implication required by activity holds. This is also explicitly acknowledged in ObstructionToMixingPartIII §4.11, `packages/ObstructionToMixingPartIII/design/README.md`, line 469. The kernel and subobject definitions giving this calculation are HyperfiniteLengthCategoriesPartIII §§3.9(b), 3.12(b), `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, lines 395 and 467.

   Replace the last clause of the Check with: “For the stock of a stage on an object of length 1, activity excludes zero gates: the walk is ready by 3.15, while the zero endomorphism has kernel ⊤ ≠ ⊥.” This preserves the action definition and the zero-object Check. On V = 0 the corrected claim makes no assertion; on a length-one object the ready walk supplies a gate whose zero value would contradict activity.

**Summary.** Changes are needed because the central supplier SimultaneousArithmeticRealization has no available roadmap containing the sections this package consumes. A Check also incorrectly says that activity excludes zero gates, although an action on the zero object is active. There are two findings, no small corrections and no format notes; the Lean file elaborates, and the sampled source statements agree with their cited formal definitions and theorems.

## Verified sound

Read all 22 numbered sections, their routes, all 21 Check blocks, the opening conventions and ownership contracts, the Lean file, metadata, both source entries and the empty additions list. No previous review or maintainer note was supplied. No package input was changed. No computational procedure, admitted data definition, `set_option`, imported roadmap module or private machine path occurs in the package. The core classification is appropriate to its combinatorial and categorical mathematics.

### Source verification

All 15 seeded sections were checked against OAI26lib at commit 25d68c071b4859f800ddbe07a3d51f37830104d2, using the authors' files under `lean/OAI/NumberTheory/EllipticRank`. These are declaration locators, not printed-page locators. The manifest contains no locator flagged unverified. The additional files were fetched through the sources service under the existing OAI26lib key; its recorded entry was preserved.

| sampled section | source locator opened | hypothesis and conclusion comparison |
| --- | --- | --- |
| 1.1 | Housing/Action.lean, Action and its fields | Internal environment and stock, scale, signature, category and object; scalar/gate domains and the conditional algebraic laws agree. The extra API follows from additive cancellation. R02 concerns the added Check, not the source. |
| 1.2 | Housing/Closure.lean, Scalar.mul/neg/zero/identity, Gate.zero/neg/post/pre, edge_mul/post/pre | Colour preservation and the at-most-one incidence conditions are retained; additivity is not asserted for arbitrary sums of scalars. |
| 1.4 | Housing/Weight.lean, weight_sum/const/cover, payload_pos, full_pos; Housing/Sums.lean | Finite sums, positive payload under validity/goodness, and a cover inequality rather than equality for overlapping sets. |
| 1.5 | Housing/Frame.lean, Frame.Good, Envelope, Wide, Thin, normal_mem, Envelope.normal_core, Thin.brick | Positive frame level/width, six tag coordinates, normalisation bounds and the distinguished thin coordinate are present; the scalar definitions have the stated zero junk values. |
| 1.6 | Housing/PanelFrame.lean, Valid.t_pos/gx/gy/gz/wide_x/wide_z/thin | Valid panels supply positive parameters, nonempty index sets, the tag-H bound and the three frame comparisons. |
| 2.10 | Geo/Lights.lean, light_good and spark_cover; Geo/Inventory.lean, Cable.dummy/good, Stage.stock, fits | Flash and cable goodness, dummy cases, finite slot/label data and all Fits fields are included. The source uses the chosen medium; the README additionally explains its extension to every medium. |
| 3.11 | Geo/Bobbin.lean, Sends, line, good; Geo/Drum.lean, valid, packed | Jump, row-count, width and tag conditions agree; the empty-input case is handled separately in packed. |
| 3.12 | Geo/Limits.lean, bridge_ready | Packedness and inclusion of every open-layer slot are hypotheses; readiness has tolerance 1/L. |
| 3.14 | Geo/Pad.lean, Parade.Good, event_pack, out, ready, seat_edge, seat_table | Disjointness, occupancy and support conditions refer to the stated seats; the star agreement is restricted to those seats. |
| 3.15 | Geo/Walk.lean, march, walk_ready, walk_edge | The walk is the padded empty-star parade; nonzero entries have the specified hub/stage endpoints in one node. |
| 4.16 | Geo/Stake.lean, stake, stake_all, valuation, value_near, coin_comp, coin_rule | The denominator is twice the positive total share count; the half normalisation and exponential/coin bounds agree. |
| 4.17 | Geo/Switch.lean, Switch.op/pre/post/undo/redo, diag.onGate_eval | The source gives the stage case. The general stock case is separately identified as an addition, using colour-preserving partial bijections and the existing matrix laws. |
| 4.18 | Geo/Basket.lean, Adds, Advance, exists_advance, exchange | Advance has separate nonwrapping and wrapping cases; exchange has equal-load and roof conditions. |
| 4.19 | Geo/Faces.lean, stake_rough, stake_clear, stake_mist | The clear and full-fog hypotheses, signal/count factor and numerical errors agree. |
| 4.20 | Geo/Expose.lean, flag_stake, clip_stake, input_stake, head_stake | Cylinder size, restricted read coordinate and averages over passes/grids occur with the correct normalisations. |

The remaining numbered mathematical sections were read against Housing/Panel, Pack, Canon, DeclareACT, Block, Cert and Activate; Geo/Tower, Population, Paint, Booth, Yards, Routes, Balance and Sample. In particular, Housing/Ready.lean, Ready, quantifies over every finite repetition type, every shift bounded by 1, and every N ≥ 1 with cardinality times N at most s^(−10); Housing/Activate.lean, Piece.Packed.ready, supplies the exact headline, not a single-repetition substitute. Geo/Balance.lean, Step.lost_stake, applies to every regular suite, and suite_ok/lost_bound supply the chosen instance. The general-medium extension uses ObstructionToMixing §§5.26(e), 5.27(d), which explicitly give the counting and cylinder laws for every medium.

For 4.22 I read OAI26TSF Definitions 8.5–8.6, printed p. 169; Definitions 8.7–8.9, p. 170; Theorem 12.9, p. 338 and its requirements/repetition discussion, p. 339; §12.4.2, p. 341; and “Lengths of repeated copies”, p. 345. The manuscript's doubling/layer conventions are distinguished from the formal library's factor-four construction. Its theorem is compared with its requirements, not substituted for a proved unconditional input. No source mistake was established.

### Adversarial computations

The table records explicit reductions and negative controls. Small finite counting examples test identities after expanding the definitions; they are not claimed to be complete stages, whose parameters are enormous. When a test removes a hypothesis, that is stated. Eᵢⱼ is the two-by-two matrix unit with row i and column j. These computations supplement the signature and proof-route review; numerical agreement alone is not a proof of the general theorems.

| statement | instances tried | computed values on the two sides | result | change |
| --- | --- | --- | --- | --- |
| Conventions: Up/Close and multiplication | x=2,y=1; a=0 or log 2; a=E₁₀,b=E₀₀ | Up requires 2≤1, false, or 2≤2, true; ab=E₁₀ and ba=0. Transposition gives E₀₁ and reverses the product. | Direction and logarithmic convention distinguish the reversed model. | none |
| 1.1 action and activity | V=0; constant identity on nonzero V | On zero: id=0, all compositions/sums=0 and ker(0)=⊤=⊥. On nonzero V, additivity at zero would require id=2id, hence id=0. | Zero is an active action; constant nonzero scalar identity fails. | R02 |
| 1.2 closure | One slot; two slots of one colour; no slots | One-slot id+id has entry 2, exceeding the scalar incidence bound 1. E₁₀E₀₀=E₁₀. On the empty carrier the zero matrix equals identity. | Closure is conditional; zero/negative/product clauses have the intended domains. | none |
| 1.3 pieces and split packs | Empty family; two one-edge pieces sharing their input | Empty union table=0. The union has 2 edges through x; the first constituent has only 1 of them. Thus the assertion that every union edge through its input belongs to that constituent is false without splitness. | Splitness prevents the wrong union model. | none |
| 1.4 weights | One slot of payload 3, covered twice; empty set | weight(union)=3; sum of covering weights=6. weight(empty)=0. | Inequality is correct; equality without disjointness fails. Fits supplies nonempty slots for full_pos. | none |
| 1.5 frame boxes | Scalar functions at z=0; thin active tag with t=2, p=2; normaliser k=0 | dens(0)=0 by total division and radius(0)=0 by multiplication. Active-tag error is abs(2·2−1)=3, whereas abs(pₐ−tₐ)=0. At k=0, abs(k−1)=1 exceeds εs⁹ in a valid environment. | Junk values and the thin unit tag do not replace positive/good-frame hypotheses. | none |
| 1.6 panel frames | At the centre; ratio parameter t=0 compared with t=10 | Centre displacement=0, so its box inequality is 0≤radius. Output level at t=10 is 11z; t=0 violates t≥s>0. | Centre, ratio direction and strict positivity are consistent. | none |
| 1.7 certificate and panel activation | Empty repetition D; empty input piece with nonempty fitting stock; seven mutable axes and t=1/2 | D empty gives mass=claim=0. Empty input gives weight=0 versus positive total W, so the required W≤exp(tol/2)·0 fails. The block factor is (3/2)⁸=6561/256=25.62890625. | Empty certificates do not prove the positive-mass headline; the exponent is eight, not seven. | none; prerequisite availability R01 |
| 2.8 layers and counts | One layer increment; empty product in a generic finite count | echo multiplies by 4⁸=65536; payload scaling is 4^(−8), product=1. A zero-coordinate grid has cardinality n⁰=1, including n=0. | Replication and homogeneity balance; product conventions agree. | none |
| 2.9 tags and boxes | Two knots, width 2; adjacent one-bit move | Knots are −1/2 and 1/2; half-width 1/2 gives intervals [−1,0] and [0,1]. A one-bit move changes its hue tag by 1 and the others by 0. | Cover has a shared boundary; the target-minus-source convention gives the stated stripe. | none |
| 2.10 stock fit and dummy cables | Cable from a fork to itself, before and after the dummy branch | Raw tag difference=0 and raw widths=0; active magnitude must be 1 and widths at least 1/M>0. Dummy data use active magnitude 1 and positive thin widths s¹⁰⁰⁰. | The dummy branch is necessary; no zero-width brick is passed to Fits. | none; prerequisite availability R01 |
| 3.11 bobbin row and line | Jump t=1, zero tag difference as a negative control; empty X and Z | The cardinality comparison has #X·2⁸=256#X=#Z, and hence also meets the weaker panel row inequality. Zero tag difference has magnitude 0 rather than 1. Empty line table=0. | Row and tag conditions exclude the wrong nonempty panel; packedness handles the empty case. | none |
| 3.12 bridge weight | Scalar bound H≥16L, using L=1,H=16 to test the bound only | Total/open weights have ratio H/(H−1)=16/15≈1.066667≤3/2≤exp(1/2). Replica factor 65536 times 4^(−8)=1. | The omitted top layer has the correct orientation and size; toy L is not a stage assertion. | none |
| 3.13 attics and halls | Descend then ascend, for a dial P in [3/2,5/2] | Level ratios P and 4/P multiply to 4. The corresponding tag-1 increments +1 and −1 sum to 0; tag H is unchanged. | Consecutive floors and opposite tag changes match. | none |
| 3.14 padded parade | Empty star/seats; an open hub and an open stage slot | Star table on seats=0=restricted output table. Open hub has one descending event; open stage has one ascending event; the top stage has zero ascending events. | Padding supplies exactly the open-layer inputs and need not preserve the star off seats. | none |
| 3.15 walk | One node and its two kinds of slots | Descending hub-to-stage and ascending stage-to-next-hub entries are 1; hub-to-hub and stage-to-stage entries are 0. | Every nonzero entry has opposite slot kind in the same node. | none |
| 4.16 stakes and coins | Total shares T>0; a subset with T/4 shares; excluded T=0 | All-node stake=T/(2T)=1/2; subset stake=(T/4)/(2T)=1/8. At T=0 total division gives 0, not 1/2. For A=4, 1/(4A²)=1/A³=1/64. | Positive total shares are essential and supplied; coin lower-bound arithmetic is consistent. | none |
| 4.17 switches and masks | Partial bijection 0↦1; Q={1},P={0}, G=[[2,3],[5,7]] | op=E₁₀, reverse=E₀₁; reverse·op=E₀₀ and op·reverse=E₁₁. diag(Q)Gdiag(P)=[[0,0],[5,0]]. | Source/range identities differ as required. PEquiv.toMatrix needs the inverse partial equivalence for this convention. | none |
| 4.18 baskets | Four-share counting model, loads 2+1 or 3+2 | Densities 1/4+1/8=3/8 in the nonwrapping case; 3/8+1/4=1/8+1/2 in the wrapping case. | Both branches of Adds have the correct half-period. Equal loads give equally sized roofs for exchange. | none |
| 4.19 scene estimates | N=2⁴⁰ in the coefficient inequality | 2/N≈1.8189894·10^(−12), whereas (log 2)³≈0.33302465. Dividing the full-fog error N^(−43) by signal=(log 2)³/(2N⁴⁰) yields 2N^(−3)/(log 2)³. | The error conversion and clear/full-fog distinction agree. | none |
| 4.20 clips/flags/heads | Product with 2 passes, read range 4, 2 grid cells, one phase; k=2 and one selected grid per pass | Selected 4 of 16 nodes gives 1/4; (k/4)·average(1/2,1/2)=1/4. k=0 gives 0 on both sides; k=4 with all grids gives 1 on both sides. | The average and read-coordinate factors are both needed. | none |
| 4.21 lost stake and averages | Stake factor ≤1/2, cylinder factor ≤1; nonempty average of 1,3 compared with 2 | Loss≤(1/2)A^(−120)≤A^(−100); ratio at A=4 is about 4.54747·10^(−13). Average(1,3)=2. The empty average is 0 and cannot be Close to 2. | Required nonempty pass types and atlas bounds are provided by stage/cylinder laws. | none |
| 4.22 manuscript comparison | Library layer step versus manuscript layer step | Library level multiplier=4, manuscript multiplier=2; these are recorded as different conventions, not equated. | Comparison preserves the distinction. | none |

### Supplier resolution and order

The dependency check returned:

```text
depcheck: 145 roadmaps, 747 edges, 0 problem(s)
```

The section check returned:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ActivationOfProjectedProductsPartII (#8982 at 63c359e)
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These outputs establish no detected cycle or upward edge; they do not establish the absent supplier's existence. R01 results from opening and resolving the claimed contracts independently. There are no supplier additions. Every numbered unit has a needs line. Panel construction precedes readiness; stock construction precedes bobbins, then bridges and padding; stakes precede the retained/lost-stake estimates. No local dependency cycle was found.

In the table, “design” refers to the available earlier board design, not a declaration in the pinned library. Its file is `packages/<roadmap>/design/README.md`. For the two open suppliers, the file is `TauCetiRoadmap/<roadmap>/README.md` at the heads printed above. The cited sections were read, including the statements and not only their headings. Repeated citations have separate rows for their consuming sections.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SimultaneousArithmeticRealization 1.1 | no available section | no | R01 |
| 1.1 | SimultaneousArithmeticRealization 1.2 | no available section | no | R01 |
| 1.1 | HyperfiniteLengthCategories 2.4 | design, line 159 | yes | internal types |
| 1.1 | HyperfiniteLengthCategories 2.5 | design, line 204 | yes | transfer and quotation |
| 1.1 | HyperfiniteLengthCategories 4.9 | design, line 382 | yes | legality |
| 1.1 | HyperfiniteLengthCategories 4.10 | design, line 423 | yes | internal legality |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | design, line 697 | yes | scales |
| 1.1 | HyperfiniteLengthCategoriesPartIII 1.2 | design, line 115 | yes | signature |
| 1.1 | HyperfiniteLengthCategoriesPartIII 2.4 | design, line 191 | yes | length category |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | design, line 391 | yes | objects |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.12 | design, line 463 | yes | maps and kernels |
| 1.2 | SimultaneousArithmeticRealization 1.2 | no available section | no | R01 |
| 1.3 | SimultaneousArithmeticRealization 1.1 | no available section | no | R01 |
| 1.3 | SimultaneousArithmeticRealization 1.2 | no available section | no | R01 |
| 1.3 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 1.4 | SimultaneousArithmeticRealization 1.1 | no available section | no | R01 |
| 1.4 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 1.4 | SimultaneousArithmeticRealization 1.4 | no available section | no | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.1 | no available section | no | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.2 | no available section | no | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.4 | no available section | no | R01 |
| 1.5 | SimultaneousArithmeticRealization 1.5 | no available section | no | R01 |
| 1.5 | PressureLawsAndTaggedPacketsPartIV §5.10 | PR 8422, line 465 | yes | slope sectors and density |
| 1.6 | SimultaneousArithmeticRealization 1.1 | no available section | no | R01 |
| 1.6 | SimultaneousArithmeticRealization 1.4 | no available section | no | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.2 | no available section | no | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.4 | no available section | no | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.5 | no available section | no | R01 |
| 1.7 | SimultaneousArithmeticRealization 1.6 | no available section | no | R01 |
| 1.7 | ActivationOfProjectedProductsPartII §4.14 | PR 8982, line 486 | yes | problems/certificates/knots as used |
| 1.7 | PressureLawsAndTaggedPacketsPartIV §5.10 | PR 8422, line 465 | yes | slope sectors and density |
| 2.8 | ObstructionToMixing 1.1 | design, line 120 | yes | stage/envelope bounds |
| 2.8 | ObstructionToMixing 1.2 | design, line 143 | yes | shapes and moves |
| 2.8 | ObstructionToMixing 1.3 | design, line 165 | yes | dials and bounds |
| 2.8 | ObstructionToMixing 1.7 | design, line 273 | yes | frequencies and rounding |
| 2.8 | ObstructionToMixing 2.8 | design, line 311 | yes | boards and push |
| 2.8 | ObstructionToMixing 3.13 | design, line 470 | yes | rises and ratios |
| 2.8 | ObstructionToMixing 5.24 | design, line 771 | yes | steps and board bound |
| 2.8 | ObstructionToMixing 5.26 | design, line 808 | yes | medium, lanes, cylinders |
| 2.8 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 2.9 | SimultaneousArithmeticRealization 1.1 | no available section | no | R01 |
| 2.9 | ActivationOfProjectedProductsPartII §4.14 | PR 8982, line 486 | yes | problems/certificates/knots as used |
| 2.9 | ObstructionToMixing 1.1 | design, line 120 | yes | stage/envelope bounds |
| 2.9 | ObstructionToMixing 1.2 | design, line 143 | yes | shapes and moves |
| 2.9 | ObstructionToMixing 1.3 | design, line 165 | yes | dials and bounds |
| 2.9 | ObstructionToMixing 2.8 | design, line 311 | yes | boards and push |
| 2.9 | ObstructionToMixing 5.24 | design, line 771 | yes | steps and board bound |
| 2.10 | SimultaneousArithmeticRealization 1.1 | no available section | no | R01 |
| 2.10 | ActivationOfProjectedProductsPartII §4.14 | PR 8982, line 486 | yes | problems/certificates/knots as used |
| 2.10 | ObstructionToMixing 1.1 | design, line 120 | yes | stage/envelope bounds |
| 2.10 | ObstructionToMixing 3.13 | design, line 470 | yes | rises and ratios |
| 2.10 | ObstructionToMixing 3.14 | design, line 496 | yes | step boxes |
| 2.10 | ObstructionToMixing 3.15 | design, line 520 | yes | palette counts |
| 2.10 | ObstructionToMixing 3.17 | design, line 568 | yes | passes and assignments |
| 2.10 | ObstructionToMixing 3.18 | design, line 594 | yes | tiles and centres |
| 2.10 | ObstructionToMixing 5.24 | design, line 771 | yes | steps and board bound |
| 2.10 | ObstructionToMixing 5.26 | design, line 808 | yes | medium, lanes, cylinders |
| 3.11 | SimultaneousArithmeticRealization 1.1 | no available section | no | R01 |
| 3.11 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 3.12 | ObstructionToMixing 1.1 | design, line 120 | yes | stage/envelope bounds |
| 3.12 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 3.13 | ObstructionToMixing 1.3 | design, line 165 | yes | dials and bounds |
| 3.13 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 4.16 | ObstructionToMixing 1.1 | design, line 120 | yes | stage/envelope bounds |
| 4.16 | ObstructionToMixing 1.5 | design, line 220 | yes | prices and lanes |
| 4.16 | ObstructionToMixing 1.6 | design, line 246 | yes | unit, signal and count |
| 4.16 | ObstructionToMixing 1.7 | design, line 273 | yes | frequencies and rounding |
| 4.16 | ObstructionToMixing 5.24 | design, line 771 | yes | steps and board bound |
| 4.16 | ObstructionToMixing 5.26 | design, line 808 | yes | medium, lanes, cylinders |
| 4.16 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 4.17 | SimultaneousArithmeticRealization 1.1 | no available section | no | R01 |
| 4.17 | SimultaneousArithmeticRealization 1.2 | no available section | no | R01 |
| 4.19 | ObstructionToMixing 1.6 | design, line 246 | yes | unit, signal and count |
| 4.19 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 4.20 | ObstructionToMixing 1.7 | design, line 273 | yes | frequencies and rounding |
| 4.20 | ObstructionToMixing 3.13 | design, line 470 | yes | rises and ratios |
| 4.20 | ObstructionToMixing 3.15 | design, line 520 | yes | palette counts |
| 4.20 | ObstructionToMixing 3.18 | design, line 594 | yes | tiles and centres |
| 4.20 | ObstructionToMixing 4.19 | design, line 634 | yes | retention frequencies |
| 4.20 | ObstructionToMixing 4.20 | design, line 658 | yes | regular suites |
| 4.20 | ObstructionToMixing 4.21 | design, line 682 | yes | bad-set frequency |
| 4.20 | ObstructionToMixing 5.24 | design, line 771 | yes | steps and board bound |
| 4.20 | ObstructionToMixing 5.26 | design, line 808 | yes | medium, lanes, cylinders |
| 4.20 | ObstructionToMixing 5.27 | design, line 833 | yes | passes for every medium |
| 4.20 | ActivationOfProjectedProductsPartII §4.14 | PR 8982, line 486 | yes | problems/certificates/knots as used |
| 4.20 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |
| 4.21 | ObstructionToMixing 1.3 | design, line 165 | yes | dials and bounds |
| 4.21 | ObstructionToMixing 3.13 | design, line 470 | yes | rises and ratios |
| 4.21 | ObstructionToMixing 3.15 | design, line 520 | yes | palette counts |
| 4.21 | ObstructionToMixing 4.19 | design, line 634 | yes | retention frequencies |
| 4.21 | ObstructionToMixing 4.20 | design, line 658 | yes | regular suites |
| 4.21 | ObstructionToMixing 4.21 | design, line 682 | yes | bad-set frequency |
| 4.21 | ObstructionToMixing 5.26 | design, line 808 | yes | medium, lanes, cylinders |
| 4.21 | SimultaneousArithmeticRealization 1.3 | no available section | no | R01 |

The contract-only citation ObstructionToMixing §0.28 resolves at lines 56–66 to the environment and comparison definitions and calculus. The distinctions between similarly named objects in the conventions are not dependency edges. The downstream activity definition resolves to ObstructionToMixingPartIII §4.11, lines 448–469 of its design, and its veto consumes readiness rather than supplying it.

### Pinned library and duplication audit

The pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. I opened the following declarations and elaborated a separate `#check @name` probe for all 27 names in the Mathlib contracts. It exited successfully; the explicit types agree with their uses over integers, reals and finite slot types. There are no package declarations whose section binders could disappear.

| pinned source file | declarations opened and line evidence |
| --- | --- |
| Mathlib/Algebra/BigOperators/Finprod.lean | finsum, generated additively from finprod at line 102; finsum_eq_sum_of_fintype, generated from finprod_eq_prod_of_fintype at line 416 |
| Mathlib/Algebra/Order/Floor/Defs.lean | Nat.floor and Nat.ceil, lines 125 and 129 |
| Mathlib/Algebra/Order/Floor/Semiring.lean | Nat.floor_le, line 47; Nat.lt_floor_add_one, line 63; Nat.le_ceil, line 179; Nat.ceil_lt_add_one, line 357; nonnegativity conditions retained |
| Mathlib/Logic/Equiv/PartialEquiv.lean | PartialEquiv, line 113; symm, line 144, and symm_symm, line 301; ofSet, line 546; these are total maps with specified source/target, not finite-support matrices |
| Mathlib/Basic/PEquiv.lean | PEquiv, line 52; symm_symm, line 126; ofSet, line 193; ofSet_univ, line 226; self_trans_symm, line 244; symm_trans_self, line 254; Option-valued partial bijections |
| Mathlib/Data/Matrix/PEquiv.lean | toMatrix, line 57; toMatrix_apply, line 62; toMatrix_mul_apply, line 66; mul_toMatrix_apply, line 73; toMatrix_refl, line 91; toMatrix_trans, line 135 |
| Mathlib/Data/Finset/Card.lean | Finset.exists_subset_card_eq, line 679 |
| Mathlib/Data/Fintype/Card.lean | Finset.card_compl, line 134 |
| Mathlib/Data/Fintype/EquivFin.lean | Fintype.equivOfCardEq, line 142 |
| Mathlib/Data/Fintype/BigOperators.lean | Fintype.card_fun, line 202 |

The matrix definition tests whether the column belongs to the partial image of the row. Thus the package's forward-action matrix is the matrix of the inverse partial equivalence, as its route says. No second implementation of these matrix identities is requested in Suggested.lean. Object searches of the pins and roadmap texts found no existing owner of the stage stock, panel-to-certificate construction, padded walk or stake estimates other than this planned family. Ordinary angular measures in other settings are not the required slope-sector/certificate interface.

The closest scopes read were ActivationOfProjectedProductsPartV (pull request 8490, scope at line 612), SimultaneousArithmeticRealizationPartII (8905, line 784), ActivationOfProjectedProductsPartII (8982, line 621), SimultaneousArithmeticRealizationPartIII (8995, line 690), and SamplingFromExpandingNetsPartII (9109, line 663), each in its `TauCetiRoadmap/<name>/README.md`. Repeated certificates and digit-wire packs in the first are different objects from stock panels here; realization and sampling in the other parts are consumers or complementary constructions. The source-file and object comparisons did not reveal a competing owner for this package's new targets. There is no second copy of this roadmap on main, conflicting revision, dropped cited id or competing supplier addition at the available heads. Two existing main roadmaps were also read for local practice: PolynomialMethodInCombinatorics and HankelFormsAndRealMomentProblems.

Overlap check: read ActivationOfProjectedProductsPartV, SimultaneousArithmeticRealizationPartII, ActivationOfProjectedProductsPartII, SimultaneousArithmeticRealizationPartIII and SamplingFromExpandingNetsPartII; activation certificates and knots belong to ActivationOfProjectedProductsPartII §4.14, slope sectors and their measure to PressureLawsAndTaggedPacketsPartIV §5.10, stage geometry to ObstructionToMixing, and stock/Ready foundations are assigned to SimultaneousArithmeticRealization but unavailable (R01). The main-vocabulary and result-heading lists contained no further roadmaps.

### Lean headlines, padding and downstream use

The README's headlines are panel activation (1.7(c)), fit of the stage stock (2.10(c)), ready bridges/parades/walk (3.12, 3.14, 3.15), and stake/coin calibration with the regular-suite loss bound (4.16(c), 4.21(b),(d)). The module docstring identifies every one and the missing carriers. These require the substantive environments, certificate geometry, stages and media; they are not a few simple aliases or predicates on an existing pinned interface. The empty declaration body is therefore appropriate. No stand-in was introduced, and no statable headline was identified as omitted.

`lake env lean` on the package's Suggested.lean, run from the pinned content checkout, exited 0 without warnings. There are zero named declarations and zero sorried theorems, so the declaration-type audit and one-tactic padding probe have empty domains; no padding correction is due. No Tau Ceti module needed building. Proposed formal-source names in the locator lists are explicitly distinguished from names declared by this package.

Downstream use: panel activation, 6 clauses: valid environment and fitting stock → proposed SimultaneousArithmeticRealization §1.1 (unavailable, R01); packed piece → 1.3; near-total input weight → 1.4 and 1.7(c); arbitrary admissible repetitions → proposed SimultaneousArithmeticRealization §1.2(e) (R01); valid certificate → ActivationOfProjectedProductsPartII §4.14(c), constructed by 1.5–1.7; uniform claim bound → 1.7(b),(c). Housing/Ready.lean and Housing/Activate.lean confirm the intended quantifier order.

Downstream use: stage stock and ready gates for the veto, 6 clauses: stage and arbitrary medium → ObstructionToMixing §§1.1, 5.26(e), 5.27(d); finite slots/labels and Fits → 2.8–2.10, with the missing Fits contract in R01; cable panels → 3.11; open-layer input coverage → 3.12; padding and seat agreement → 3.14; ready walk and endpoint restriction → 3.15. Part III's §4.11 adds length 1, no 2-torsion and activity rather than deriving them here.

Downstream use: lost stake for every regular suite, 6 clauses: positive total shares and half normalisation → 2.8 and 4.16; board-price calibration → 4.16(c); cylinder/read/pass/grid coordinates → ObstructionToMixing §§5.26–5.27 and 4.20 here; fine bounded atlas → 4.21(a); regular-suite existence and bad-frequency bound → ObstructionToMixing §§4.20(a), 4.21(a); conversion to stake and bound A^(−100) → 4.20 and 4.21(b),(d). The comparison calculus used in this chain exists in ObstructionToMixing §0.28, although the cited base supplier remains unresolved.

### Filed text and additions beyond it

All 22 sections of the filed text, board issue 41707, were compared with their corresponding sections. Definitions, theorem clauses, constants, T1/T2 statuses and citations are retained. The general-medium wording includes the filed chosen medium as its specified instance, and general switch calculus is added beside the filed stage case rather than replacing it. R02 concerns an additional Check, not a filed assertion.

| filed section, board issue 41707 | package section | comparison |
| --- | --- | --- |
| 1 | 1.1 | reworded; action laws retained |
| 2 | 1.2 | reworded; closure retained |
| 3 | 1.3 | reworded; pieces, panels and packs retained |
| 4 | 1.4 | reworded; weight laws retained |
| 5 | 1.5 | reworded; frame conditions retained |
| 6 | 1.6 | reworded; panel-frame comparisons retained |
| 7 | 1.7 | reworded; certificate and readiness retained |
| 8 | 2.8 | reworded; layers, populations and counts retained |
| 9 | 2.9 | reworded; tags and cells retained |
| 10 | 2.10 | reworded; labels, bricks and Fits retained |
| 11 | 3.11 | reworded; bobbins and drums retained |
| 12 | 3.12 | reworded; bridge theorem retained |
| 13 | 3.13 | reworded; masks, attics and halls retained |
| 14 | 3.14 | reworded; padded parades retained |
| 15 | 3.15 | reworded; walk and endpoint property retained |
| 16 | 4.16 | reworded; stakes and calibration retained |
| 17 | 4.17(b) | retained beside general clause (a); matrix identities cited to Mathlib |
| 18 | 4.18 | reworded; baskets and exchange retained |
| 19 | 4.19 | reworded; scene estimates retained |
| 20 | 4.20 | reworded; clips, flags and heads retained |
| 21 | 4.21 | reworded; balance, regular suites and loss retained |
| 22 | 4.22 | reworded; manuscript comparison retained |

Filed text: 22 sections compared; departures: none.

## Beyond the filed text

The package adds the action API, negative controls and numerical Checks, the general-stock version of switch calculus, explicit generality over every medium while retaining the chosen instance, pinned matrix-law citations, and the explanation of why no headline signature is yet statable. These were reviewed with the filed targets; R02 addresses the added zero-gate commentary. It adds no supplier unit.

## Not verifiable

The missing roadmap contracts in R01 cannot be resolved at an available head. Their mathematical source files are readable, but a source declaration is not the missing roadmap section. The complete external OAI formal development and its ultimate arithmetic assemblies were not recompiled; the review checked the named signatures, definitions and proof bodies as source text. No cited source text remains inaccessible, and there is no outstanding reference request.

The identity of the other operator's author was not supplied, so a personal-author comparison cannot be independently completed. The source authorship is OpenAI, and the maintainers' explicit decision covers this formal collection; no additional scope assumption is inferred from an operator's identity.

## Source independence, research connection and scope

Source independence: 28 passages compared with 2 sources, including the 15 sampled sections, six further mathematical sections and seven manuscript comparisons. No non-forced copied passage or reused table was found. OAI26lib has the largest share: 21 of 22 numbered sections' source attributions, with multiple declaration locators in each. Its dependency-organised formal files have no textbook table of contents; the four roadmap layers group their constructions by the headline interfaces. The manuscript's contents and §§8, 12 were compared: no one-to-one chapter arrangement. Needs lines 198, 221, 260, 349, 385, 402, 445, 498 and 610 force the essential construction order.

Research link: The README and OAI26lib Geo/Relative.lean, Relative, connect these readiness constructions to the obstruction goal conditional on sampling. Production.lean then uses that goal in the formal arithmetic assembly. OpenAI's 2026 Tate–Shafarevich preprint supplies the stated arithmetic motivation; this review does not assert an unconditional consequence beyond those inputs.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the unrefereed OpenAI formal collection carrying these definitions and theorems. It meets the publication, personal-mathematics and importance tests here. The subject is combinatorial geometry and length-category mathematics; the bottom interfaces use finite sums, partial bijections and real inequalities. The sources identify themselves as a 2026 preprint and formal repository, not refereed venues.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "codex", "head": "02367da04f521839c70f9ba72f20d1a6d7922b15", "job": "REV-PKG-ObstructionToMixingPartII", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
