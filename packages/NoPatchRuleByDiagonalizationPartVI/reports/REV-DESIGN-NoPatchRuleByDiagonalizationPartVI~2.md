<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/42233#issuecomment-7939091774 -->
Review (codex) of b6783d3

Verdict: needs_changes

**Source independence:** 20 passages compared with one source, OAI26lib: the fifteen sampled sections plus the graft-area route, box route, signed-family lifting route, child-budget route and final masking route. No copied source prose or reused table/figure was identified. OAI26lib supplies all 15 numbered-section Locator paragraphs and both addition locators. Its module headings were compared in place of a book's contents: the network→decoder→cut→polygon→uncrossing→straightening→clipping order is forced by Needs lines 2.3, 2.4, 3.1–3.2, 4.1–4.4 and 5.1–5.4; the layers group the mathematics needed for the end theorem.

**Research link:** OpenAI (2026), OAI26lib `PatchCrossing.lean`, lines 14–24, connects the crossing replacement to approximate stabilizer rank and arithmetic-circuit coefficient lower bounds. `PatchFinish.lean` and `Final.lean` supply its role in the diagonal obstruction. This line rests on the source; it does not certify the advertised later arithmetic applications.

**Scope:** in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI mathematics collection. PatchCrossing, PatchDecoder, PatchPolygon, PatchStraighten and PatchFinish carry the central notions and headlines. The field is finite combinatorics and tensor mathematics, with direct contact to pinned Mathlib dissociation. Published-mathematics and importance/fit exceptions are covered by that decision; no refereed venue is claimed.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The two supplier inputs still have no installed section or packaged addition.

   Sections 3.1 and 3.2 still depend on sections that the suppliers do not contain. In `packages/NoPatchRuleByDiagonalizationPartVI/design/README.md`, lines 241 and 269 name a layer and “the section this roadmap adds at its end”; lines 625 and 629 give the intended §5.6 and §6.5. In `packages/NoPatchRuleByDiagonalizationPartVI/design/plan.json`, lines 463 and 559 still use `gap:dissociated-size` and `gap:noncrossing-split`; lines 1207 and 1218 contain the unit text. There is no `packages/NoPatchRuleByDiagonalizationPartVI/additions.json` or corresponding unit file. On main, `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md` ends Layer 5 at §5.5, and `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/README.md` ends Layer 6 at §6.4. Neither supplies the claimed new section. The open revision's §6.5 concerns tableaux, not splitting (C01).

   Re-raised: F01. The repair supplied useful, reviewable unit text, but keeping it in the plan does not close the supplier contracts. Its explanation that addition files were unavailable in that design-fix stage explains the partial repair; it does not establish that the additions exist. Materialise the two already-written units as the supplier additions, with their records, and cite the resulting sections from the Needs lines; resolve the two gap prerequisites to those sections. No mathematical rewrite is needed: in ℤ/4 the subset sums of {1,2} are 0,1,2,3, giving 4 ≤ 4; with D = {(0,3)} and (a,b) = (0,5), m = 3 gives two compatible pairs whereas m = 1 leaves a crossing. The new exhaustive splitting count is also correct, as recorded below.

**Summary.** The area-calculus ownership and the collision Check are repaired. The two supplier additions have precise statements and correct routes, but they remain plan entries rather than the additions consumed by their citations. There is one P2 finding, one small correction about a competing section number, and no format notes; the sampled mathematical statements and the recomputed witnesses support the proposed route.

## C01 — Two different additions use SymbolicMethodAndCombinatorialClasses §6.5.

The number alone cannot identify the intended splitting theorem after both changes merge. The planned addition in `packages/NoPatchRuleByDiagonalizationPartVI/design/README.md`, line 629, and `design/plan.json`, line 1218, uses §6.5; open pull request 6060 uses that number for “Two-row tableaux and Dyck words” in `TauCetiRoadmap/SymbolicMethodAndCombinatorialClasses/README.md`, line 1323. These are different objects. The second to merge renumbers its addition and its citations. This is not a dependency on that revision: its tableaux theorem supplies none of 3.2's splitting argument.

## Verified sound

The fifteen numbered design sections, their statements, routes, Checks and supplier contracts were read. The previous review's computed rows were used as prior evidence only for unchanged passages; every seeded section was reopened against its source. The five layers contain forty plan target records and forty-two test records. No design, filed text, supplier, source manifest or pinned-library file was changed.

### Previous findings

| Previous finding | Repaired passage and verification | Status |
|---|---|---|
| F01, supplier additions | The contracts now specify “§5.6” and “§6.5”, and the plan contains each complete unit. The source suppliers and addition files still do not contain those units. Their mathematics and numbering against main were checked separately. | Partly repaired; R01. |
| F02, area-calculus ownership | Section 2.1 now says “its concatenation identity … gives the substitution”; its Needs line is `NoPatchRuleByDiagonalizationPartII §1.1`. Section 2.2's route uses the join and renaming of §1.3, and 2.3 deletes zero vectors using §1.1(c). Part II §§1.1–1.3 and §§2.3, 2.6 were read on the board's remote-main ref. | Repaired. |
| F03, collision Check | Section 2.3 now says “the sum of g(c) over all states c with f(c) = f(a)” and gives Q = {a,b}, both weights 1. The sum is 2; adding a third coincident state changes it to 3, as the corrected formula predicts. | Repaired. |

The pattern sweep found no remaining independent target for Part II's concatenation or zero-insertion calculus. The network-specific substitution remains a consequence of that calculus. The other collision-sensitive statement, grafting, retains injectivity of Λ; its Check specifies a one-state second network, so duplicating its label doubles precisely one contribution. The changed addition Checks were recomputed, including the ℤ/8 example and the complete splitting count.

### Source locators

OAI26lib was read at commit 25d68c0. These are source files with declaration locators, not paginated articles: no printed page is asserted. Extraction line numbers below locate the corresponding file within OAI26lib. All fifteen sampled sections have support; statements explicitly written here were checked by their displayed routes. No additional source was required and no locator marked unverified was found in the design.

| Section sampled | Source declarations read | Hypotheses and comparison |
|---|---|---|
| 1.1 Terms on labels and the crossing rule | `PatchCrossing.lean`, `Label`, `Table`, `Term`, `Term.contract`, `Term.Small`, `CrossingRule`, lines 38–82 | Natural widths, integral entries, u+v≤w, exponent bound and quantifier order agree. Equivalence with the supplier is a separate argument using binary labels and real parts. |
| 2.1 Signed areas of concatenated lists | `PatchNetwork.lean`, `area_subst`, lines 188–194; `DiskBasic.lean`, `area_append`, `area_cons_closed`, lines 36–60 | x=−y and y+Σc=0 are retained. The newly cited concatenation identity supplies the calculation. |
| 2.2 Networks, grafting and pieces | `PatchNetwork.lean`, `Legal`, `Good`, `Joint.good`, `Joint.eval_graft`, `good_rename`, `eval_rename`, `eval_ofFn`, `to_piece`, lines 41–54, 219–233, 274–281, 310–378 | Finite vertices, distinct boundary stubs for goodness, injective signal labels, list lengths and #V≤3s agree. Evaluation itself allows arbitrary lists. |
| 2.3 Boxes and decoders | `PatchDecoder.lean`, `Node.good`, `Node.small`, `Node.eval`, `Decoder`, `leaf`, `fork`, `finish`, lines 86–122, 154–168, 188–191, 234–237 | Constant length k≤4, injectivity for the box evaluation, root range, width 3d+2w and #V+1≤2|l| agree. |
| 2.4 Spanned and decodable tables | `PatchDecoder.lean`, `Spanned`, `Thin`, `Thin.leaf`, `Thin.fork`, `exists_digits`, `Thin.expand`, `spanned_of_small_family`, `thin_wide`, lines 284–304, 324–325, 349–353, 370–397 | The source's `Thin` is the design's decodable predicate. The fork requires disjoint lists; wide decoding requires s>0. Consumer thinness follows by finishing the decoder. |
| 3.1 Signed representatives on a cut | `PatchCut.lean`, `dissociated_size`, `signed_family`, `spanned_of_decomp`, lines 32–47, 89–96, with proof lines 49–85 and 98–121 | The modulus 2^(b+d+2), coefficient bound and strict lifting margin agree. Zero rectangle terms contribute zero; cancellation is needed only for nonzero terms. Supplier packaging remains R01. |
| 3.2 Non-crossing relations and interval trees | `PatchCut.lean`, `Noncrossing`, `Allowed`, `Allowed.split`, `interval`, `thin_noncrossing`, lines 130–140, 164–190 | Relations need not be matchings; the interval theorem retains 0<s≤N and j<N for every chord. The integer-pair addition follows by the bounded maximum argument written in the plan. |
| 4.1 Mixing spaces, strands and webs | `PatchPolygon.lean`, `Space`, `Local`, `SeparableAt`, `Separable`, `Edge`, `Strand`, `Web`, `add`, `split`, `Tag`, `card_tag`, `rect`, `thin_cut_bound`, `energy_le`, `trace`, `mask` | The sole mixing axiom is the involution identity, lines 31–35. The cut bound is lines 277–279; energy is lines 307–308; trace and mask are lines 333–357. No unstated coordinate-product axiom is used. |
| 4.2 Polygons and their decoders | `PatchPolygon.lean`, `Polygon`, `Small`, `Small.eval_bound`, `Small.interval_span`, `Small.thin`, lines 326–330, 367–370, 388–396, 429–433 | Both numerical hypotheses, 0<s≤N and noncrossing of Fat_k are retained. The 302w piece width follows from decoder finishing. |
| 4.3 The initial polygon | `PatchInitial.lean`, `leg_bound`, `initial`, lines 90–100, with its construction | The source requires injective darts, not stubs. It permits K=0 and gives the same 4K sites and smallness constant K. |
| 4.4 Uncrossing by two potentials | `PatchUncross.lean`, `horiz_potential`, `vert_potential`, `drop`, `Spot`, `spot`, `floor`, `eval_test`, `child`, lines 79–106, 116–162, 278–282 | The source proves positivity; the design states and derives the two exact differences. Child height C+4B+4 and energy(Q)+k≤energy(P) agree. |
| 5.1 Precision and approximation by pieces | `PatchStraighten.lean`, `strip`, `Almost`, `trans`, `scale`, `sum`, `Approx`, `Approx.of_thin`, `Approx.combine`, `Spot.approx`, lines 98–144, 191–245 | Error losses and all budgets agree. The source's natural k extends to integer k: k<0 forces the multiplier to be zero or the index set empty. |
| 5.2 Straightening | `PatchStraighten.lean`, `eventually_exp`, `div_lower`, `depth_lemma`, `straighten`, lines 155–183, 263–268, 318–335 | D,J>0, eventual width uniform in s and P, and the induction over all C,A,D are retained. h is fixed before choosing w. |
| 5.3 Clipping and the exact expansion | `PatchFinish.lean`, `clip`, `edge_expansion`, `Polygon.Approx.exact_expansion`, lines 30–39, 89–94, 116–123; `PatchSpec.lean`, `Piece.Bounds`, lines 56–60 | Inclusive clipping bounds and strict narrow-width bounds agree. The error tables have Mw+1 digits each. |
| 5.4 Masks and crossing implies patch | `PatchFinish.lean`, `mask_small`, `mask_id`, `partition_mask`, `Piece.Bounds.masked`, `CrossingImpliesPatch.assemblyStep`, lines 169–179, 188–190, 226–229, 237–267; `PatchSpec.lean`, `PatchRule`, lines 80–87; `Flavor.lean`, lines 15–47 | The proof chooses M=12000K+3 and does not use the lower bounds on L,H or the stub hypothesis. This supports the separately retained filed form and general dart form. |

The uses in 5.4 were also checked: `Final.lean`, `NoCrossing.assemblyStep`, lines 50–59, takes the five named inputs; `TensorHeight.lean`, `noCrossing`, lines 41–48, supplies them. `SpectralPrices/Exact.lean`, `of_thin`, `of_spot`, `depth_lemma` and `straighten`, uses residue identities and zero-exponent pieces. These observations concern the intermediate interface, not a verification of the ultimate arithmetic claims.

### Computed adversarial pass

Each row records values, not a claim that testing proves the theorem. The tests were recomputed for this review. The source-signature and proof-route checks above cover the general statements.

| Statement | Instances tried | Values on the two sides | Result | Change |
|---|---|---|---|---|
| 1.1 crossing contraction | All 16 bit quadruples | (indicator, ε formula) is always (0,0) or (1,1) | Pass | None |
| 1.1 zero precision and width | A=0; w=0 | Empty family, z=indicator: residual 0≤1; at w=0 there is 2^0=1 label | Pass | None |
| 1.1 side convention | w=1, widths (1,0) | Rank across 12\|34 is at most 1; crossing indicator rank is 4 | Distinguishes diagonal wiring | None |
| 2.1 substitution | a=((1,0)), b=((0,1)), c=((0,1),(1,0)), x=(1,1), y=−x | 3+(−1)=2, right side 2 | Pass | None |
| 2.1 closing hypothesis | a=b=(), c=((1,0)), y=(0,1), x=−y | Left −1, right 0; y+Σc=(1,1) | Negative control | None |
| 2.1 empty case | All lists empty, x=y=0 | 0+0=0 | Pass | None |
| 2.2 graft order | The two one-vertex flows in its Check | Total area 0; boundary l++t++r has area 0; l++r++t has area 2 | Pass | None |
| 2.2 disc comparison | One vertex, four stubs, one boundary stub | V−E+F₀=1−0+0=1; exposed flow and area are 0 | Pass | None |
| 2.2 empty evaluation and injective labels | Empty network; duplicate label for a one-state second network | Empty evaluation 1=2^0; original contribution 1 versus repeated sum 1+1=2 | Pass; injectivity needed | None |
| 2.3 fibre sum | Two and three coincident states, all weights 1 | Evaluation 2=1+1; with third state 3=1+1+1 | Repaired Check passes | F03 repaired |
| 2.3 leaf and fork bounds | d=0,w=1; two leaves | States 4=2^(3d+2w); vertices plus one 1+1+1+1=4=2(1+1) | Pass | None |
| 2.3 unused port | Message (1,0) at a stub outside the prescribed boundary | (1,0)≠swap(1,0)=(0,1); legal contribution 0 | Pass | None |
| 2.4 digits and empty boundary | n=2, x=−4,−3,0,3,4; s=0 | Digits (0,0,−1),(1,0,−1),(0,0,0),(1,1,0),(0,0,1) sum respectively to −4,−3,0,3,4; decoder inequality at s=0 would give #V+1≤0 | Pass; s>0 essential | None |
| 2.4 splice | x=(1,2,3),z=(4,5,6), l=(0),r=(2) | Direct and iterated splice both (1,5,3) | Pass | None |
| 3.1 counting input | {1,2} and {1,3} in ℤ/4; {1,2,4} in ℤ/8 | Subset sums 0,1,2,3 are distinct, 4≤4; second family has 0=1+3; third has eight distinct sums, 8≤8 | Mathematics passes | R01 concerns supply only |
| 3.1 lifting and rectangle identity | b=d=0; equality kernel on two distinct diagonal inputs | Margin 2<4; mixed product 0 versus original product 1 | Pass; equality kernel is not one rectangle | None |
| 3.1 empty index sets | X=∅; T=∅ | Choose I=∅; cardinal 0≤2^d; in T=∅ every row equality has zero coordinates | No hidden nonemptiness | None |
| 3.2 split addition | All noncrossing pair sets on 0,…,6 and every compatible a+2≤b | 25,216 sets, 164,992 admissible instances, 0 failed splits; for D={(0,3)}, (0,5), m=3 gives 0 crossings and m=1 gives 1 | Pass | R01 concerns supply only |
| 3.2 interval convention | All increasing endpoint pairs below 10; [0,2),[2,4) | 0 discrepancies between crossing and failure of nesting/disjointness; half-open intersection has size 0, closed intersection size 1 | Pass | None |
| 4.1 mixing and fixed tags | Bits at sites 0,1, x=(0,0),y=(1,1) | Equality indicator mixed product 0 versus original 1; with either fixed tag both products 0 | Pass | None |
| 4.1 loops and potentials | N=4, loop width 1; edges (0,2),(0,3) | Loop load 2, energy 0; potentials 4 and 3 | Pass | None |
| 4.2 decoder budget | N=4,w=17,k=1 | 16≤17; tag exponents 1104≤1105; decoder-piece width 5134≤17000 | Pass | None |
| 4.2 smallest numerical case | w=0; w=1,C=0 | At w=0 the hypothesis would require 2≤1, false; at w=1 it reads 102≤34359738368 | No accidental zero-width application | None |
| 4.3 initial polygon | One vertex with two legs, w=1; empty patch | Loads 14 and 2, both ≤32; empty state product and evaluation 1=1 | Pass | None |
| 4.4 potential identities | All 3,003 quads with N≤14 | 0 discrepancies; N=4: 8−6=2 in both; N=5: 12−8=4 and 12−10=2 | Pass | None |
| 4.4 child decrease | N=5,k=3,u=v=1; k=u=v=0 | New 18+3=21≤36 old; at zero width 0+0=0 | Pass | None |
| 5.1 precision loss | x=1/4,y=0,z=2,k=1 | Residual 1/2 equals the 1-close tolerance 1/2 and exceeds the 2-close tolerance 1/4 | Pass | None |
| 5.1 integer extension and strip | k=−1; x=12,k=n=2 | 2ℤ∩[−1/2,1/2]={0}; an index count ≤1/2 is 0; 12=4·3 with 3≤4 | Pass | None |
| 5.2 depth and division | N=4,J=17,w=17; w=2,D=3 | h=278529, energy bound 139264<278529·1; invalid division hypothesis gives 2>0 | Pass; D≤w needed | None |
| 5.2 growth | w=3,a=b=2,D=1 | 2w+2=8=2^w | Pass | None |
| 5.3 clipping | x=5,f=(4,3/4),l=h=1 | Residual 1/4=2^(−2); retained sum 0; 2^(−1)·2+2·2=5 | Pass | None |
| 5.3 windows | K=M=L=H=w=1 | Edge exponents {−1,0} and {1,2}; narrow interval (0,1) contains neither | Pass | None |
| 5.4 count threshold | K=1,w=18,19 | 432110>262144; 456116≤524288 | Pass | None |
| 5.4 arbitrary boundary and zero legs | Message (5,1) masked at width 2; s=0 negative patch | 5≥4 kills the state, value 0; closed value −1 cannot equal a nonnegative sum of 2^e | Pass; s≥1 needed | None |

### Library and ownership audit

The pins in the plan agree with `lake-manifest.json`: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The following declarations were opened at those pins:

- `Mathlib/Combinatorics/Additive/Dissociation.lean`, line 48: `MulDissociated`, with `AddDissociated` generated by `to_additive`. The predicate is injectivity of finite-subset products; it does not assert that an arbitrary set is finite.
- The same file, line 109: `Finset.mulSpan`, generating `Finset.addSpan`; line 139: `Finset.exists_subset_mulSpan_card_le_of_forall_mulDissociated`, generating the exact additive declaration cited in 3.1. The latter assumes a finite ambient commutative group with decidable equality, as used for the product of ZMod groups.
- `Mathlib/Data/ZMod/Defs.lean`, line 138: `ZMod`, whose zero-modulus branch is ℤ. The modulus used here is 2^(b+d+2)>0, so that branch is never used.
- `Mathlib/Order/Filter/AtTopBot/Defs.lean`, line 43: `Filter.atTop`.
- `Mathlib/Algebra/BigOperators/Finprod.lean`, line 102: `finprod`, with `finsum` generated additively. They have junk values for infinite support, but all evaluation and weight carriers here are finite.
- `TauCeti/Order/NestedOrDisjoint.lean`, line 43: `TauCeti.NestedOrDisjoint` is a≤b or b≤a or disjointness, matching the interval comparison.
- `TauCeti/Combinatorics/ChordDiagram.lean`, lines 102–114: noncrossing matchings on permutations, not arbitrary chord relations with shared endpoints. It is not the splitting input of 3.2.

Object searches across the pinned libraries, main roadmaps, board packages and the open-roadmap search distinguished tensor-network evaluation from graph-flow networks and coding decoders. No existing declaration of the network/decoder/mixing-space objects used here was found. Existing dissociation and signed-digit results are cited. Growth of exponentials is standard library background; the design's explicit quotient estimate is supplied with its elementary route. No second copy of this roadmap on main was found.

The scope paragraphs read include `TauCetiRoadmap/ArithmeticTensorPrices/README.md`, line 900; `TauCetiRoadmap/AlmostPeriodicityAndBohrSets/README.md` and its Layer 5; and the open heads of NoPatchRuleByDiagonalization (pull request 7807), PlanarPricesInPositiveCharacteristic (7654), ArithmeticTensorPricesPartII (6991), RankTestsAndBlockApproximation (7661), and ArithmeticTensorProductFormula (7719). The abstract mixing-space statements here extend the concrete splicing model of PlanarPricesInPositiveCharacteristic §2.3; the latter's instances are explicitly identified. The area calculus now has one owner, Part II. The new finite dissociation bound extends the character-focused supplier; the splitting result extends triangulations to arbitrary noncrossing sets of integer pairs.

Overlap check: read PlanarPricesInPositiveCharacteristic, NoPatchRuleByDiagonalization, ArithmeticTensorPricesPartII, RankTestsAndBlockApproximation, ArithmeticTensorProductFormula, ArithmeticTensorPrices and AlmostPeriodicityAndBohrSets; port maps/rules/pieces belong to NoPatchRuleByDiagonalization, concrete polygons and consumer thinness to PlanarPricesInPositiveCharacteristic, patch bounds and its named input to ArithmeticTensorPricesPartII, square terms and closeness to ArithmeticTensorPrices, and character dissociation estimates to AlmostPeriodicityAndBohrSets. The abstract decoders and mixing-space extension belong here; no shared owned object was found with the rank-test or product-formula roadmaps. The separate §6.5 collision is C01.

### Supplier resolution

Part II's accepted design was read at the board's remote-main ref, including its review status and placement after EdgeSeparatorsOfMinorSparseGraphs. Its absence from this branch and from the content repository is not absence of the roadmap. The base roadmap is now available at pull request 7807, head bc4377d; the other current supplier heads read were BooleanCircuitsAndBitArithmetic 9cb6560, PlanarPricesInPositiveCharacteristic 36ed10d and ArithmeticTensorPricesPartII 571f6d5.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ArithmeticTensorPrices §3.1 | Yes, main, line 235 | Yes | Real parts and closeness. |
| 1.1 | ArithmeticTensorPrices §5.1 | Yes, main, line 370 | Yes | Same integral tables, load and exponents. |
| 2.1 | NoPatchRuleByDiagonalizationPartII §1.1 | Yes, accepted board design | Yes | Concatenation and zeros. |
| 2.2 | NoPatchRuleByDiagonalization §2.1 | Yes, open head, line 146 | Yes | Port maps, flows and area identity. |
| 2.2 | NoPatchRuleByDiagonalization §3.2 | Yes, open head, line 264 | Yes | Rules, stub partition functions, pieces. |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.2 | Yes, accepted board design | Yes | Boundary sums with no 2-torsion; ℚ² qualifies. |
| 2.2 | NoPatchRuleByDiagonalizationPartII §1.3 | Yes, accepted board design | Yes | Renaming, connected joins and total areas. Both grafted pieces are nonempty because p and q exist. |
| 2.2 | NoPatchRuleByDiagonalizationPartII §2.3 | Yes, line 166 | Yes | Count criterion with a nonempty boundary. |
| 2.2 | NoPatchRuleByDiagonalizationPartII §2.6 | Yes, line 226 | Yes | Same criterion for maps with stubs, including the boundary order. |
| 2.3 | NoPatchRuleByDiagonalization §2.1 | Yes | Yes | Flows and disks. |
| 2.3 | NoPatchRuleByDiagonalization §3.2 | Yes | Yes | Local rules and pieces. |
| 2.3 | NoPatchRuleByDiagonalizationPartII §1.1 | Yes | Yes | Deleting zero vectors. |
| 2.3 | NoPatchRuleByDiagonalizationPartII §1.2 | Yes | Yes | Stub vanishing over ℚ². |
| 2.4 | BooleanCircuitsAndBitArithmetic §4.4 | Yes, open head, line 584 | Yes | Clause (i), including the prescribed top digit. |
| 2.4 | PlanarPricesInPositiveCharacteristic §2.3 | Yes, open head, line 185 | Yes | Thinness as signed combinations represented by pieces. |
| 3.1 | AlmostPeriodicityAndBohrSets Layer 5, intended §5.6 | Layer found; unit not installed | Only the plan text states it | R01. |
| 3.1 comparison | AlmostPeriodicityAndBohrSets §5.3 | Yes, main | Yes | Maximal dissociated subset; no use of its analytic bound. |
| 3.2 | SymbolicMethodAndCombinatorialClasses Layer 6, intended §6.5 | Layer found; unit not installed | Only the plan text states it | R01 and C01. |
| splitting addition | SymbolicMethodAndCombinatorialClasses §6.1 | Yes, main, line 750 | Yes | Definitions of crossing diagonals and maximal triangulations; the maximum argument supplies the extension. |
| 4.2 | PlanarPricesInPositiveCharacteristic §2.3 | Yes | Yes | Concrete polygon comparison and thinness. |
| 4.3 | NoPatchRuleByDiagonalization §3.2 | Yes | Yes | Stub partition function; the extension to distinct darts is defined in 2.2 here. |
| 4.3 | PlanarPricesInPositiveCharacteristic §2.3 | Yes | Yes | Its initial polygon is the stub special case. |
| 4.4 | PlanarPricesInPositiveCharacteristic §2.3 | Yes | Yes | Concrete spots and children. |
| 5.1 | ArithmeticTensorPrices §3.1 | Yes | Yes | Real closeness and sum rule. |
| 5.1 | NoPatchRuleByDiagonalization §3.2 | Yes | Yes | Pieces. |
| 5.3 | NoPatchRuleByDiagonalization §3.2 | Yes | Yes | Piece partition functions and their bounds. |
| 5.3 | ArithmeticTensorPricesPartII §8.1 | Yes, open head, line 684 | Yes | Inclusive exponent range and strict narrow window. |
| 5.4 | NoPatchRuleByDiagonalization §1.1 | Yes, open head | Yes | Dyadic expansion is equality in ℝ. |
| 5.4 | NoPatchRuleByDiagonalization §3.2 | Yes | Yes | Patch rule with L,H>2M and s>0. |
| 5.4 | ArithmeticTensorPrices §5.1 | Yes | Yes | Crossing rule for (d). |
| 5.4 | ArithmeticTensorPricesPartII §8.1 | Yes | Yes | Input (b), line 702, and real-part reduction, line 713. |
| 5.4 | PlanarPricesInPositiveCharacteristic §2.3 | Yes | Yes | Masks and the residue comparison's polygon inputs. |
| 5.4 uses | NoPatchRuleByDiagonalization §5.2 | Yes | Yes | Failure of patch rule and pointer to this part's route. |
| 5.4 uses | PlanarPricesInPositiveCharacteristic §3.1 | Yes, line 271 | Yes | Exact resolutions modulo m. |
| 5.4 uses | PlanarPricesInPositiveCharacteristic §3.2 | Yes, line 294 | Yes | Residue implication, not the dyadic approximation theorem. |

Dependency check output:

```text
candidate: NoPatchRuleByDiagonalizationPartVI is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 72 roadmaps, 252 edges, 0 problem(s)
```

Section check output:

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:93: NoPatchRuleByDiagonalizationPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §1.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:129: NoPatchRuleByDiagonalizationPartII §2.6: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalizationPartII §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartVI/README.md:163: NoPatchRuleByDiagonalizationPartII §1.2: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at bc4377d); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); PlanarPricesInPositiveCharacteristic (#7654 at 36ed10d); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 7 finding(s) against 8ad636a60614 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The supplied order predates Part II's insertion; the board's remote-main order places Part II after EdgeSeparatorsOfMinorSparseGraphs. This roadmap must follow that supplier when inserted. Part II has no prerequisite edge back to Part VI. The references from earlier texts to this part describe a later proof route, not an input used to construct the definitions consumed here.

### Headline and downstream-use checks

The README's headlines are crossing implies patch (5.4(b)–(d)), straightening (5.2(c)), and decoders without fat crossings (4.2(b), finished through 2.3(d)). Its formal-statements paragraph also proposes the crossing-rule comparison, signed family and potential identities. No `Suggested.lean` or package metadata exists in this design. Consequently there are no actual sorried theorems, data definitions, imports, namespace collisions or elaborated binder scopes to certify; the one-tactic and `#check` probes do not apply yet. Elaboration: **not available (this lane does not elaborate; say so in the report)**. The proposed large collection of definitions is not certified as a valid eventual acceptance file by this review.

Downstream use: crossing implies patch, 6 clauses: CR and its word/label comparison → 1.1 and ArithmeticTensorPrices §§3.1, 5.1; arbitrary finite patch with distinct dart legs → 2.2 and 4.3; uniform eventual approximation → 5.2(c); exact count and exponent/width bounds → 5.3(c); M=12000K+3 → 5.4(b)–(c); equality at every natural-signal boundary → 5.4(a). The internal proof needs the two supplier additions of R01.

Downstream use: straightening, 5 clauses: polygon and smallness → 4.2; uniform eventual width for all s,P → 5.2(b); energy bound → 4.1(e); child energy decrease → 4.4(c); precision and piece count → 5.1 and 5.2(c).

Downstream use: decoders without fat crossings, 5 clauses: compatible interval splits → 3.2 and the planned splitting addition (R01); bounded signed representatives → 3.1 and the planned counting addition (R01); tag count → 4.1(c)–(d); decoder along the boundary → 2.4(a) and 3.2(b); every signed combination is a piece at width 302w → 2.3(d) and 4.2(b).

### Filed text

The following comparison is against the filed text of board issue 40782. All fourteen numbered sections retain their stated mathematical content and T1 status. The stronger dart form remains beside the filed stub form. “Decodable” is the source-level predicate called “thin” in the filed text; consumer thinness is separately identified, not substituted for it.

| Filed section | Design location | Comparison |
|---|---|---|
| 1 | 1.1 | Reworded; the converse comparison is added separately. |
| 2 | 2.1–2.2 | Reworded; Part II ownership restored; its filed §1 follows the accepted §§1.1–1.3, and its disc comparison follows §§2.3, 2.6. |
| 3 | 2.3 | Reworded; Part II's zero-vector and stub-vanishing inputs restored. |
| 4 | 2.4 | Reworded; signed digits cited at BooleanCircuitsAndBitArithmetic §4.4(i), the current location of the filed §4(d)(i). |
| 5 | 3.1 and counting contract | Reworded; full addition text retained, installation is R01. |
| 6 | 3.2 and splitting contract | Reworded; full addition text retained, installation is R01. |
| 7 | 4.1 | Reworded; finite mixing spaces, local maps, tags, cut and energy bounds retained. |
| 8 | 4.2 | Reworded; both numerical hypotheses and s bounds retained. |
| 9 | 4.3 | Reworded; arbitrary distinct darts retained. |
| 10 | 4.4 | Reworded; exact differences, spot identity and child budgets retained. |
| 11 | Conventions and 5.1 | Reworded; integer-k zero case explained explicitly. |
| 12 | 5.2 | Reworded; positivity of D made explicit in the quotient inequality already under D≥1. |
| 13 | 5.3 | Reworded; bounds and all three expansion statements retained. |
| 14 | 5.4 | Reworded; original (b) retained, its filed generality separately numbered (c); Uses follows PlanarPricesInPositiveCharacteristic's present §§2.3 and 3.2. |

Filed text: 14 sections compared; departures: none.

## Beyond the filed text

The design adds the equivalence of the two crossing-rule presentations, a separate substitution target derived from the restored owner, an explicit renaming statement, the comparison of decodability with consumer thinness, the half-open laminar-interval comparison, concrete-model comparisons for polygons, and further Checks. It separately numbers the already-filed general patch implication and adds the equivalent-rule formulation. The repaired fibre-sum example and the exhaustive addition count are correct additions. No filed headline is replaced by a Check or made conditional on a new assumption.

## Not verifiable

- Lean elaboration and one-tactic probes are unavailable in this design lane; no passing build is claimed. No acceptance-file encoding has yet been supplied.
- The external formal development was read as text. Its complete import/axiom closure and the ultimate arithmetic applications were not replayed.
- The historical random-web counts in 4.1 lack a seed and supplied test program. The explicit computations here verify witnesses and inequalities, not those historical counts.
- Installation of the proposed supplier units cannot be certified from the absent addition records and files; R01 identifies the missing deliverables.

Automatic checks set aside as false positives: all seven `UNRESOLVED` lines above saying that NoPatchRuleByDiagonalizationPartII has no roadmap are contradicted by its accepted board design at the remote-main ref; every named section was read. The apparent dependency of the splitting citation on pull request 6060 is also false: that revision's §6.5 has a different subject. Its actual consequence is the numbering collision C01. A literal search missing the additive dissociation declaration is explained by the opened `to_additive` declaration.

Source independence: 20 passages compared with one source, OAI26lib: the fifteen sampled sections plus the graft-area route, box route, signed-family lifting route, child-budget route and final masking route. No copied source prose or reused table/figure was identified. OAI26lib supplies all 15 numbered-section Locator paragraphs and both addition locators. Its module headings were compared in place of a book's contents: the network→decoder→cut→polygon→uncrossing→straightening→clipping order is forced by Needs lines 2.3, 2.4, 3.1–3.2, 4.1–4.4 and 5.1–5.4; the layers group the mathematics needed for the end theorem.

Research link: OpenAI (2026), OAI26lib `PatchCrossing.lean`, lines 14–24, connects the crossing replacement to approximate stabilizer rank and arithmetic-circuit coefficient lower bounds. `PatchFinish.lean` and `Final.lean` supply its role in the diagonal obstruction. This line rests on the source; it does not certify the advertised later arithmetic applications.

Scope: in scope by a maintainers' decision — Decision 1, “Roadmaps whose headline targets and central notions”, covers the non-refereed OpenAI mathematics collection. PatchCrossing, PatchDecoder, PatchPolygon, PatchStraighten and PatchFinish carry the central notions and headlines. The field is finite combinatorics and tensor mathematics, with direct contact to pinned Mathlib dissociation. Published-mathematics and importance/fit exceptions are covered by that decision; no refereed venue is claimed.

## Source issues

- none

## For the human reviewers

- The external formal development was inspected as text only. Its complete proof dependencies and ultimate arithmetic applications were not replayed; the evidence here concerns the intermediate statements in OAI26lib's cited modules.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "b6783d3ca19908a27e7063e64e83c53c36c1ffc4", "job": "REV-DESIGN-NoPatchRuleByDiagonalizationPartVI~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-4"} -->
