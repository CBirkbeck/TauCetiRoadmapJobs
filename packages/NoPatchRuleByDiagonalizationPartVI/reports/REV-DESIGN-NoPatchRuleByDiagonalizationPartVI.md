<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42233#issuecomment-7936161542 -->
Review (codex) of a95f531

Verdict: needs_changes

**Source independence:** 20 passages compared with one source, OAI26lib; it has all 15 numbered-section locator paragraphs. No copied source prose was identified in these comparisons. The source is a collection of Lean modules rather than a book with a table of contents. Its module sequence was compared: decoder construction precedes cuts, cuts precede polygons, polygons precede uncrossing, and uncrossing precedes approximation and clipping; these orders are forced by the stated dependencies. The five layers group those inputs by their mathematical role.

**Research link:** The source's PatchCrossing.lean introduction connects the crossing replacement to approximate stabilizer rank and arithmetic-circuit coefficient lower bounds (OpenAI, 2026). PatchFinish.lean and Final.lean connect it to the diagonal obstruction. The claimed later arithmetic applications are motivation in the README, not additional results certified by this review.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI mathematics collection. PatchCrossing, PatchDecoder, PatchPolygon, PatchStraighten and PatchFinish carry the notions and headline results here. The subject is finite combinatorics and tensor mathematics; the counting input meets pinned Mathlib dissociation directly. No separate refereed venue is claimed.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The two supplier additions remain promises rather than citable sections.

   An implementer of 3.1 and 3.2 cannot schedule their inputs by section. In `packages/NoPatchRuleByDiagonalizationPartVI/design/README.md`, lines 241 and 269 cite whole layers “with its addition”; lines 617 and 621 describe sections that the package will add, without assigning either a section ID. The `gaps` array in `design/plan.json` still records `dissociated-size` and `noncrossing-split`, and the package has neither `additions.json` nor the corresponding units. Reading `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md`, 5.2–5.5 (lines 589–669), finds the character estimates, not the general finite-group counting statement. Reading `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/README.md`, 6.1–6.4 (starting at line 750), finds triangulations and Catalan families, not the stated splitting theorem for an arbitrary set of integer pairs.

   Materialise these two units at the ends of their respective supplier layers, using the next available IDs after checking reserved references, and cite those IDs from the Needs lines and supplier contracts. The existing statements and routes can be retained. Their basic witnesses work: the subset sums of {1,2} in ℤ/4 are 0,1,2,3, giving 4 ≤ 4; for D = {(0,3)} and (a,b) = (0,5), m = 3 gives two compatible pairs, while m = 1 leaves a crossing. This is a missing supplier contract, not an objection to the mathematics of either addition.

2. **F02** (P2) Replacing the filed Part II dependency creates a second owner of the area calculus.

   The design makes a new plan for work assigned to Part II instead of preserving the filed supplier citation. The filed text, board issue 40782, §§2–3, uses NoPatchRuleByDiagonalizationPartII §1 for area calculus, boundary sums and transport, and §2 for the disc comparison. In the design, §2.1 instead asks to prove concatenation and zero-insertion identities, and §2.2 proves transport and the graft's area identity directly. The ownership paragraph at line 562 explicitly says that Part II states the calculus but that nothing here rests on it. `packages/NoPatchRuleByDiagonalizationPartII/target.md`, lines 109–110 and the area-calculus entry beginning at line 140, confirms Part II's planned ownership. The filed Part II specification also contains that calculus; this is not an inference from its title.

   Preserve the filed citations and one owner. Resolve the supply order by arranging Part II before its consumers, or by an explicit coordinated ownership move that updates Part II and is recorded as a correction of this finding. Do not merely keep two independent proofs as two roadmap targets. The network-specific substitution formula may remain here as a consequence of the supplier's concatenation identity. On a = ((1,0)), b = ((0,1)), that identity gives 1 = 0 + 0 + 1, so retaining the citation changes no mathematical claim. The graft construction and its evaluation formula remain this roadmap's work.

3. **F03** (P2) The collision Check omits other states with the same boundary messages.

   The first Check of 2.3, line 176, asserts that f(a) = f(b), a ≠ b, makes the evaluation g(a) + g(b). The definition in line 148 and the evaluation sum in 2.2 count the entire fibre of f. Take Q = {a,b,c}, k = 1, every f-value the one-entry list ((0,0)), and all three weights 1. Every state is legal, so the evaluation is 3, whereas the claimed sum is 2. Even with two states, “not g(a)” needs a nonzero contribution from b.

   Make this a concrete two-state negative control: Q = {a,b}, f(a) = f(b) = ((0,0)), and g(a) = g(b) = 1. The evaluation is then 2 rather than 1. Alternatively state the fibre-sum formula and give this example. This does not change the injective-box theorem or the filed statement.

**Summary.** Changes are needed to close the two supplier additions and preserve the filed ownership of the area calculus. A negative-control Check also needs a hypothesis: a collision of two states need not account for every contribution to an evaluation. There are three P2 findings, no small corrections and no format notes; the sampled source signatures and the numerical tests below support the main mathematical route.

## Verified sound

This is a design review. Fifteen numbered sections were read, with the fourteen numbered sections of the filed text compared below. The source checks are checks of declarations and relevant proof steps as text, not a replay of the external formal development. No design or source-manifest entry was changed.

The headline statements are 5.4(b)–(d), straightening 5.2(c), and the decoder theorem 4.2(b). The design also proposes 1.1(a), 3.1(b), and 4.4(a) for the eventual acceptance file. There is no `Suggested.lean` in this design package, so there are no sorried declarations to probe, imports to validate, or elaborated binders to compare. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No passing elaboration is claimed.

The source is OAI26lib at commit 25d68c0. Its cached files have no printed page numbering; file and declaration are the appropriate locators. The extraction includes four header lines before each source file. The following declarations were opened, including their hypotheses; all fifteen sampled sections have supporting locators. Statements explicitly labelled as written here were checked against their stated routes rather than attributed to a nonexistent source theorem.

| Section | Source file and declarations opened | Result |
|---|---|---|
| 1.1 | PatchCrossing.lean, Label, Table, Term, Term.contract, Term.Small, CrossingRule (extraction lines 38–80) | Natural widths, integral tables, load bound and quantifier order match. The comparison uses ArithmeticTensorPrices §§3.1, 5.1. |
| 2.1 | DiskBasic.lean, area_append, area_append_zero, area_concat_zero; PatchNetwork.lean, area_subst (188–190) | Signs and the closing hypothesis match; ownership is R02. |
| 2.2 | PatchNetwork.lean, Legal, Good, Joint.good, Joint.eval_graft (274–281), eval_rename, eval_ofFn, to_piece | Finite carriers, injective labels, list lengths and piece size match. |
| 2.3 | PatchDecoder.lean, Node.good, Node.small, Node.eval (120–122), Decoder (154–161), leaf, fork, finish | Root range, size, width and evaluation fields match. Check repaired by R03. |
| 2.4 | PatchDecoder.lean, Spanned, Thin, Thin.fork, Thin.expand (349–353), spanned_of_small_family, thin_wide | Disjoint lists and s > 0 are retained; the thinness comparison follows by finishing the decoder. |
| 3.1 | PatchCut.lean, dissociated_size, signed_family (40–85), spanned_of_decomp | The modulus is 2^(b+d+2); the strict integer bound supports lifting back from residues. |
| 3.2 | PatchCut.lean, Noncrossing, Allowed.split (139–140), interval, thin_noncrossing (186–190) | Arbitrary relations, end bound j < N, and 0 < s ≤ N match. |
| 4.1 | PatchPolygon.lean, Space (31–35), Local, Separable, trace, mask, Web.add, Web.split, card_tag, rect, thin_cut_bound, energy_le | The mixing involution is sufficient for trace and mask; loops count twice in load. |
| 4.2 | PatchPolygon.lean, Polygon, Small, Small.eval_bound, Small.interval_span (393–396), Small.thin (429–433) | Both numerical hypotheses and the nonempty terminal condition match. |
| 4.3 | PatchInitial.lean, leg_bound, initial (96–100) | Initial construction requires injective darts, not fixed darts; the stronger design statement is supported. |
| 4.4 | PatchUncross.lean, Quad.drop, Spot, Spot.floor, Spot.child (278–282) | Child width, constant C+4B+4 and energy decrease match. Closed differences are independently computed below. |
| 5.1 | PatchStraighten.lean, Almost, Almost.scale, Almost.sum, Approx, Approx.of_thin, Approx.combine, Spot.approx | Source scale/sum use natural k; the design's integer extension is valid because k < 0 forces the multiplier, or index set, to vanish. |
| 5.2 | PatchStraighten.lean, eventually_exp, div_lower, depth_lemma (263–268), straighten (318–321) | The depth induction is uniform in s and quantifies C,A,D before the eventual width. |
| 5.3 | PatchFinish.lean, clip, edge_expansion (89–94), Polygon.Approx.exact_expansion (116 onward); PatchSpec.lean, Piece.Bounds | Inclusive clipping window and strict narrow window match. |
| 5.4 | PatchFinish.lean, mask_small, mask_id, partition_mask, Piece.Bounds.masked, CrossingImpliesPatch.assemblyStep (237–267); PatchSpec.lean, CanExpand, PatchRule; Flavor.lean | The proof discards the stub and L,H lower-bound hypotheses, supporting 5.4(c); the stronger result is separately stated alongside (b). |

For the stated uses, Final.lean, NoCrossing.assemblyStep (50–55), takes the five named inputs; TensorHeight.lean, noCrossing (41–48), supplies them. SpectralPrices/Exact.lean, Resolution, of_thin, of_spot, straighten and impossible, uses exact residue identities, with zero-exponent pieces; it does not supply the dyadic approximation theorem.

The following table records computations, not assertions of proof by testing. Values are exact unless a power is deliberately left as a power.

| Statement | Instances tried | Computed values on the two sides | Result | Change |
|---|---|---|---|---|
| 1.1 crossing indicator | All 16 bit quadruples | Pairs (indicator, epsilon formula) are (0,0) and (1,1) only | Pass | None |
| 1.1 boundary cases | w=0; A=0 | One label; empty expansion has residual 0 after z=indicator, versus tolerance 1 | Pass | None |
| 2.1 area | ((1,0)), ((0,1)); substitution without closing | Concatenation 1=0+0+1; unclosed substitution −1 versus 0 | Pass; hypothesis matters | None |
| 2.2 graft order | Flow of README line 143 | Vertex areas sum to 0; correct boundary area 0; reordered boundary area 2 | Pass | None |
| 2.2 empty network | No vertices or legs | Empty product and evaluation both 1; bound 2^0=1 | Pass | None |
| 2.3 decoder counts | d=0,w=1; two leaves | Leaf states 4=2^2; fork size 3+1=2(1+1)=4 | Pass | None |
| 2.3 collision Check | Three coincident states of weight 1 | Actual 3; asserted 1+1=2 | Fail | R03 |
| 2.4 signed digits | x=−4,n=2; empty terminal list | 0+2·0+4·(−1)=−4; decoder would require #V+1≤0, while #V+1≥1 | Pass | None |
| 3.1 dissociation | {1,2}, {1,3} in ℤ/4 | First subset sums 0,1,2,3, hence 4≤4; second has 0=1+3 mod 4 | Pass | None |
| 3.1 margin and rectangles | b=d=0; equality table at equal diagonal inputs | Integer difference bound 2<4; mixed product 0 versus unmixed 1 | Pass | None |
| 3.2 splitting | Sets of ≤5 pairs among 0,…,5; a+2≤b | 9,692 admissible instances, 0 failing chosen splits; at (0,5), D={(0,3)}, m=3 succeeds and m=1 fails | Pass | None |
| 3.2 intervals | [0,2),[2,4) versus closed intervals | Half-open intersection size 0; closed intersection size 1, neither containing the other | Pass | None |
| 4.1 mixing and energy | Bits at two sites; N=4 | Equality kernel mixed product 0 versus 1; loop load 2 and potential 0; potentials p(0,2)=4,p(0,3)=3 | Pass | None |
| 4.2 decoder budget | N=4,w=17,k=1 | N²k=16≤17; tag exponent ≤1104≤1105; piece width 5134=302·17≤17000 | Pass | None |
| 4.3 initial polygon | One vertex/two legs; empty patch | Loads 14w,2w≤32w; empty evaluation 1=empty partition function | Pass | None |
| 4.4 potentials | All 3,003 quads for N≤14 | 0 discrepancies in both formulas; N=4: 8−6=2,8−6=2; N=5:12−8=4,12−10=2 | Pass | None |
| 4.4 child budget | N=5,k=3,u=v=1 | New energy contribution 18 versus old 36; 18+3≤36 | Pass | None |
| 5.1 scale precision | x=1/4,y=0,z=2,k=1 | Product residual 1/2 equals 1-close tolerance 1/2, exceeds 2-close tolerance 1/4 | Pass | None |
| 5.2 depth | N=4,J=17,w=17 | h=278529; energy bound 139264<278529·1 | Pass | None |
| 5.2 growth boundary | w=2,D=3; w=3,D=1 | Invalid-hypothesis case 2>0; valid growth example 2w+2=8=2^w | Pass | None |
| 5.3 clipping | x=5,f=(4,3/4),l=h=1 | Error 1/4=2^(−2); retained sum 0; 2^(−1)·2+2·2=5 | Pass | None |
| 5.4 threshold | K=1,w=19 and 18 | 456116≤524288; 432110>262144 | Pass | None |
| 5.4 mask and nonempty legs | (5,1) at width 2; s=0 negative patch | 5≥4 makes weight 0; closed value −1 versus any sum of positive 2^e | Pass | None |

Pinned declarations opened: `Mathlib/Combinatorics/Additive/Dissociation.lean`, lines 41–48 (`MulDissociated`, generated additive form), 109–114 (`mulSpan`, generated additive form), and 133–141 (`to_additive` generates `Finset.exists_subset_addSpan_card_le_of_forall_addDissociated`). Its absence as literal source text is not a missing declaration. `TauCeti/Order/NestedOrDisjoint.lean`, line 42, defines exactly a≤b or b≤a or disjointness. `TauCeti/Combinatorics/ChordDiagram.lean`, lines 102–114, treats noncrossing permutations/matchings, not the arbitrary relation required in 3.2. These are not replacements for the interval-decoder theorem.

### Supplier resolution

The base roadmap citations were read in `packages/NoPatchRuleByDiagonalization/design/README.md`, not treated as missing because the remote-roadmap resolver cannot see that board design. Other open suppliers were read at the heads reported by the section check. A row with multiple IDs resolves each of those IDs.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §§3.1,5.1 | Yes, main | Yes | Real-part reduction and the same contraction. |
| 2.1 | NoPatchRuleByDiagonalization §2.1 | Yes, board design | Area convention yes | Ownership/dependency replacement is R02. |
| 2.2 | NoPatchRuleByDiagonalization §§2.1,3.2 | Yes, board design | Yes | Flows, boundary sums, integer local rules and pieces. |
| 2.3 | NoPatchRuleByDiagonalization §§2.1,3.2 | Yes, board design | Yes | Same carriers and widths. |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | Yes, PR 7729 | Yes | Clause (i), including the prescribed top digit. |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | Yes, PR 7654 | Yes | Thinness is the signed-piece property. |
| 3.1 | AlmostPeriodicityAndBohrSets Layer 5 with addition | Layer exists | Addition absent | R01; §5.3 itself supplies only the comparison. |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6 with addition | Layer exists | Addition absent | R01; §6.1 supplies triangulations. |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.3 | Yes | Yes | Comparison with the concrete splicing model. |
| 4.3 | NoPatchRuleByDiagonalization §3.2 | Yes, board design | Yes | Partition sum read for distinct darts via 2.2. |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.3 | Yes | Yes | Initial polygon for stub legs is a specialization. |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | Yes | Yes | Concrete spots specialize the mixing-space statement. |
| 5.1 | ArithmeticTensorPrices §3.1 | Yes, main | Yes | Real closeness and addition. |
| 5.1 | NoPatchRuleByDiagonalization §3.2 | Yes, board design | Yes | Piece carrier. |
| 5.3 | NoPatchRuleByDiagonalization §3.2 | Yes, board design | Yes | Piece partition functions. |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | Yes, PR 6991 | Yes | Exponent and width windows. |
| 5.4 | NoPatchRuleByDiagonalization §§1.1,3.2 | Yes, board design | Yes | Dyadic expansion and patch rule. |
| 5.4 | ArithmeticTensorPrices §5.1 | Yes, main | Yes | Rule for comparison form (d). |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Input (b) and its bounds. |
| 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | Yes | Yes | Masks and comparison, not an additional assumption. |

Overlap check: read PlanarPricesInPositiveCharacteristic, ArithmeticTensorPricesPartII, RankTestsAndBlockApproximation, ArithmeticTensorProductFormula, ArithmeticTensorPrices and AlmostPeriodicityAndBohrSets; square terms/closeness belong to ArithmeticTensorPrices, the concrete polygon calculus to PlanarPricesInPositiveCharacteristic, patch-rule bounds and the named implication to ArithmeticTensorPricesPartII, character dissociation estimates to AlmostPeriodicityAndBohrSets. The abstract mixing-space extension and decoder construction are distinguished here; Part II's area calculus still needs the ownership repair R02. No shared object with the rank-test or arithmetic-product roadmap was identified in their scope lists. No second copy of this roadmap on main was found.

Downstream use: crossing implies patch, 6 clauses: CR → 1.1 and ArithmeticTensorPrices §5.1; arbitrary finite patch and evaluation → 2.2 and base §3.2; polygon model → 4.3; eventual approximation → 5.2(c); exact count/exponent/width bounds → 5.3(c); all boundary values → 5.4(a). Part II's area input and the two additions remain the supplier repairs above.

Downstream use: straightening, 5 clauses: polygon and smallness → 4.2; uniform eventual width → 5.2(b); energy bound → 4.1(e); energy-decreasing child → 4.4(c); approximation precision and piece count → 5.1 and 5.2(c).

Downstream use: decoders without fat crossings, 5 clauses: compatible cuts → 3.2; bounded signed representatives → 3.1; tags and cut bound → 4.1; decoder along the whole boundary → 2.4 and 3.2(b); signed combinations represented by pieces at width 302w → 2.3(d) and 4.2(b).

### Filed comparison

The numbers in the first column refer to the filed text of board issue 40782. T1 statements retain the status of results proved in the named development; explicit new comparisons are identified as written here. The renaming of “thin” to “decodable” retains its definition and provides a separate comparison to the weaker consumer notion.

| Filed section | Design location | Result |
|---|---|---|
| 1 | 1.1 | Reworded; converse comparison added separately. |
| 2 | 2.2, scope paragraph | Statements retained; Part II dependency replaced, R02. |
| 3 | 2.3 | Statements retained; Part II dependency replaced, R02. |
| 4 | 2.4 | Reworded; signed digits cited at their current §4.4. |
| 5 | 3.1, supplier contract | Reworded; addition not materialised, R01. |
| 6 | 3.2, supplier contract | Reworded; addition not materialised, R01. |
| 7 | 4.1 | Reworded. |
| 8 | 4.2 | Reworded; concrete-model comparison added. |
| 9 | 4.3 | Reworded; distinct darts preserved. |
| 10 | 4.4 | Reworded; both potential identities retained. |
| 11 | 5.1 and conventions | Reworded; integer-k degenerate cases explained. |
| 12 | 5.2 | Reworded; D≥1 explicit as in the paragraph's standing assumption. |
| 13 | 5.3 | Reworded; inclusive endpoints retained. |
| 14 | 5.4 | Reworded; filed general form separately numbered (c), comparison form (d) added. |

Filed text: 14 sections compared; departures: R02.

### Mechanical checks

Dependency check output:

```text
candidate: NoPatchRuleByDiagonalizationPartVI is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 70 roadmaps, 255 edges, 0 problem(s)
```

Section check output:

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:95: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalization §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:361: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:435: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:490: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:521: NoPatchRuleByDiagonalization §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:521: NoPatchRuleByDiagonalization §3.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: BooleanCircuitsAndBitArithmetic (#7729 at 65baa15); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 10 finding(s) against fb4b242651d2 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Beyond the filed text

The design adds the converse crossing-rule comparison, an explicit area-calculus section, renaming as a separate theorem, the comparison between decodability and consumer thinness, the laminar-interval comparison, concrete-model comparisons for polygons, and additional Checks. It numbers the already filed general patch implication separately and adds its equivalent-rule form. The area section is subject to R02; the collision Check to R03.

## Not verifiable

- No Lean elaboration, one-tactic probe or `#check` run is available in this lane. The proposed acceptance-file encoding has not been constructed and cannot be certified from this design prose.
- The source development was read as text, not compiled. No claim is made about its complete axiom/import closure or formal verification of the advertised ultimate arithmetic applications.
- The README's historical random-test counts were not reproducible from a supplied seed or script. The independently computed sample sizes above are not confirmations of those historical counts.
- No package metadata or companion Lean file exists at this stage; package-only checks do not apply yet.

Automatic checks set aside as false positives: the ten section-check lines saying no roadmap has the base name are contradicted by the base design in the board checkout, whose §1.1, §2.1 and §3.2 were read. The textual search for the additive dissociation declaration misses its `to_additive` generation at the pin.

Source independence: 20 passages compared with one source, OAI26lib; it has all 15 numbered-section locator paragraphs. No copied source prose was identified in these comparisons. The source is a collection of Lean modules rather than a book with a table of contents. Its module sequence was compared: decoder construction precedes cuts, cuts precede polygons, polygons precede uncrossing, and uncrossing precedes approximation and clipping; these orders are forced by the stated dependencies. The five layers group those inputs by their mathematical role.

Research link: The source's PatchCrossing.lean introduction connects the crossing replacement to approximate stabilizer rank and arithmetic-circuit coefficient lower bounds (OpenAI, 2026). PatchFinish.lean and Final.lean connect it to the diagonal obstruction. The claimed later arithmetic applications are motivation in the README, not additional results certified by this review.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI mathematics collection. PatchCrossing, PatchDecoder, PatchPolygon, PatchStraighten and PatchFinish carry the notions and headline results here. The subject is finite combinatorics and tensor mathematics; the counting input meets pinned Mathlib dissociation directly. No separate refereed venue is claimed.

## Source issues

- none

## For the human reviewers

- The external formal development was inspected as text only. This report does not certify its complete proof dependencies or the ultimate arithmetic applications; the source-signature evidence above concerns this roadmap's intermediate results.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "a95f5316821eaa206f2327db4911fc181cedb299", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartVI", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
