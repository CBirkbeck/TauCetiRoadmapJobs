<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/48366#issuecomment-8147546105 -->
Review (codex) of 7110629

Verdict: needs_changes

**Source independence:** 12 passages compared with 1 source, OAI26lib; no copied prose found; largest share OAI26lib, 5 of 5 target Locators blocks; module contents and dependency arrangement compared: independent.

**Research link:** OpenAI (2026), OAI26lib RC/Flags, supplies the view calculus used in the collection's formal arithmetic programme. The README and filed motivation connect it through MinimalCostLifts and the named consumers to zeros and ranks of elliptic L-functions. The targets reviewed here concern ordered fields, lattices and flags, not algorithms.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the only source is the unrefereed OpenAI formal library, which carries 1.1–1.4 (files read) and the instance of 0.5. Field: mathematics (ordered fields, lattices). Fit: the lowest rungs are the family's board designs.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) The readings and representing flags used by three headline constructions still have no available supplier section.

   An implementer cannot obtain the input that defines leakage, descent and the refinement drop from the cited roadmap. In `packages/MinimalCostLiftsPartII/design/README.md`, the definitions and routes of 1.1, 1.2 and 1.4 use MinimalCostLifts §1.1(a)–(c); their Needs lines are at lines 134, 177 and 252, and the supplier contract is at lines 319–323. The contract still begins “§1.1(a): for a view V at g, x ∈ R_G reads a ∈ R_g”. MinimalCostLifts has no folder on content main and no open roadmap pull request; its board package contains the target and source material but no design. Its proposed id 1.1 occurs in `packages/MinimalCostLifts/target.md`, lines 76–79, as a numbering recommendation. `merge-order/ORDER.txt` contains the HyperfiniteLengthCategories family and RestrictionToSynchronizedIntervals, but not MinimalCostLifts.

   Re-raised: F01

   The repair's reason, that admitting Part I is outside this package, explains why it made no edit; it does not establish the supplier section or permit this design to be accepted with that dependency unresolved. This is not a demand to write a supplier addition during design. Preserve the filed ownership and have Part I's design admitted first, then resolve the three contract clauses against its actual section and place Part II after it. The needed content is identifiable: the filed text of MinimalCostLifts, board issue 45556, §1(a)–(c), supplies exactly these readings, representation laws and legal and bounded lifts. OAI26lib RC/Flags/Reads.lean, Reads.shrink, Projects.clip, projects_choose and Pt.box.lift_raw also support those inputs. Neither a filed specification nor an external formalisation is an admitted roadmap section. No mathematical restatement or change of owner is necessary; the remaining decision is scheduling the supplier.

**Summary.** The design still requires MinimalCostLifts §1.1, which has no design and is not an admitted supplier. The repaired mathematical passages and all five sampled sections check out against the stated inputs and source declarations; the four filed sections are preserved. There is one re-raised P1 finding, no small corrections and one format note.

## N01 — Use section signs in the remaining supplier citations on Needs and Dependencies lines.

In `packages/MinimalCostLiftsPartII/design/README.md`, lines 81, 101, 134, 177, 212, 252 and 271, write, for example, “HyperfiniteLengthCategoriesPartVI §0.17” and “MinimalCostLifts §1.1”. The repeated full-name singleton citations were retained by the repair; this note does not claim a demonstrated lost dependency edge or add a second blocking finding.

## Verified sound

The review covered the five target blocks, their routes and API clauses, 19 Checks, the plan's hypotheses and prerequisites, all four numbered filed sections, and the previous repair. No design file was changed. The source manifest retains the author's entry unchanged. There are no declared supplier additions (`gaps` is empty), executable algorithms, machine paths, copied source passages, sorry'd data or option overrides in the design.

**Previous remarks, checked individually.**

| Previous remark | Result | Passage checked in the repaired README |
| --- | --- | --- |
| F01, unavailable MinimalCostLifts §1.1 | Not repaired; R01 | Lines 131–134 still use “MinimalCostLifts §1.1(b)” for representing flags and “MinimalCostLifts §1.1(c)” for legal representatives. The present supplier state was checked independently. |
| C01, re-proving monotonicity already in Mathlib | Repaired | Line 76 now says “s = (√s)² is a square in O” and “ρ is monotone by Mathlib `ringHom_monotone`”. The convexity argument stays; the actual pinned hypotheses of that theorem apply. Both added names are in the Needs line and supplier contract. |
| C02, pointer for the infinitesimal example | Repaired | Line 89 gives “ε = res_G(1/v(G))” and the bound “n ≥ 1”. HyperfiniteLengthCategoriesPartII §2.6(b) and its Check “R_G is archimedean only at ⊥”, lines 940–942, support the reciprocal and the strict bounds. |
| N01, missing section signs | Not repaired; N01 | Line 81 still has “HyperfiniteLengthCategoriesPartVI 0.17”; the same repeated-singleton form remains throughout the listed Needs and Dependencies lines. |
| N02, three meanings of u | Repaired | Line 162 uses “φ : carrier(V) ≅ carrier(W)” beside “u(V) = u(W)”; line 236 uses “objects V_i”. The corresponding routes and plan statements use φ, φ′, φ_i and V_i consistently. |

The two new Mathlib citations, the explicit infinitesimal, the changed isomorphism notation and the changed object notation were reviewed anew. The same patterns were checked throughout the remaining design. The earlier computed examples were independently recalculated below; no uncomputed assertion of soundness from the earlier review was used as a substitute for reading a sampled target.

**Source sample.** All five seeded sections were read against OAI26lib at commit 25d68c071b4859f800ddbe07a3d51f37830104d2. There are no additional author-flagged unverified locators. The manifest's ViewLeak text was read locally; Descend, ViewMove, Drop, Refine, Rich/Move and Reads were obtained through the sources service from the author's repository. These are source-code locators, with no printed page numbers.

| Target | Source and exact supporting declarations | Comparison |
| --- | --- | --- |
| 0.5 | RC/Flags/Drop.lean, Tracks, Pt.Fits, Drop, Drop.tr, Drop.mass, Drop.d, Drop.le_iff, Drop.eq_iff, Drop.box; extraction lines 23–28, 32–75, 82–92, 125–176 | The source proves the residue-field instance, not the general ordered-field theorem. The README explicitly labels the generalisation as written here. Its route derives square closure of O, invokes pinned `ringHom_monotone`, then derives the tracking and drop laws by the cited pair-law identities. Composites use the convex preimage subring, not a globally defined composite on K. |
| 1.1 | RC/Flags/ViewLeak.lean, jointUnit, small_leak, Projects.leak, Projects.leak_left, Pt.legal_leak, leak_triangle, leak_comp_le, leak_sort, leak_add_add, leak_clip, leak_smul, leak_seg; extraction lines 32–36, 46–71, 82–107, 117–224 | All declarations on the locator line were located. The composition inequality includes W.unit ≤ max V.unit U.unit; scaling uses max(a,0); the segment inequality requires 0 ≤ a ≤ 1. The larger unit is essential to independence of representatives. |
| 1.2 | RC/Flags/Descend.lean, Descends, Descends.map, Projects.map, legal_map, mono, const, shift, scale, CutIsometry.over, descends, owe, embeds; extraction lines 26–81, 90–133. RC/Flags/ViewMove.lean, move_isometry, rich_desc_move, move, legal_move, move_trans, leak_move_right, leak_eq_owe, act_mul and the MulAction instance; lines 30–75, 93–153. RC/Rich/Move.lean, rich_move, rich_smul, rich_sub_smul; lines 16–34 | All names on the locator line are present. Equal units are retained for moves. The variable-index richness theorem requires petit target views and isomorphisms, rich input points and descent. The helper for rich flags assumes wealth and rich graphs; the README's two-case route supplies these in the wealth case and uses petit points in the other case. |
| 1.3 | RC/Flags/Drop.lean, Tracks.eq, Tracks.mod, tracks, Fits.bound, fits_clip, fits_same, Fits.both, the structure Drop, its law and AllLegal instance, and Drop.zero through Drop.box; extraction lines 23–28, 39–75, 82–176 | All clauses match, including legality only on fitting points and g ≤ h in a drop. The source's square-root step is inside Drop.d, lines 137–139. The extra composition result follows from 0.5 and the nested tiny ideals. |
| 1.4 | RC/Flags/Refine.lean, refine, tracks_refine, Tiny.of_refine, fits_refine, Pt.fit_clips, drop, legal_drop, drops, drop_rep, drop_project, drop_onto, drop_leak, drop_move, drop_act; extraction lines 31–65, 100–113, 128–205 | All listed declarations are present. Pt.fit_clips allows a testable index at any universe level and any g; it splits into g < h and h ≤ g. The drop has value zero off fitting points, is onto from fitting points, and commutes with moves under equal units. |

The seven inspected source files have no `sorry`, `admit`, `native_decide` or axiom declaration. This is inspection of their text and stated proof terms, not a build or an audit of their transitive imports. The rich clauses retain their filed relative T1 status with the named T2 suppliers.

**Adversarial mathematics.** In the scalar rows, a one-point model has weight 1, pairing xy, owe(x,y,a) = max(x−y+a,0), d = d₁ = |x−y| and t•x = max(t,0)x. In the standard-part rows ε is positive infinitesimal, O is the finite subring, ρ is standard part and δ agrees with ρ on O. Symbolic infinitesimal computations are in an ordered field with square roots. The table groups formulas sharing the same instance; it includes every sampled target, each headline and the constructions affected by R01.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: truncated action and total square root | x = 2, t = −1; radicand −1 | (−1)•2 = 0 = max(−1,0)·2; linear scaling would give −2. √(−1) = 0 and its square is max(−1,0) = 0 | Correct | None |
| 0.5(a), square closure used by the new citation | s = 0, 1/4, 4 | √s = 0, 1/2, 2; bounds max(1,s) = 1, 1, 4; squares = 0, 1/4, 4 | Supplies the actual IsSquare hypothesis in O | None |
| 0.5(a), necessity of the square-root hypothesis | Conjugation on ℚ(√2), O = K | √2−1 > 0 maps to −√2−1 < 0; a proposed square root of 3 would force rational r² = 3 or s² = 3/2 | The non-monotone map is excluded by the hypotheses | None |
| 0.5(a), tracking arithmetic and uniqueness | a = 1+ε ↦ 1; a′ = 1 ↦ 1 | Sum 2+ε ↦ 2 = 1+1; difference ε ↦ 0 = 1−1; product 1+ε ↦ 1; max ↦ 1, min ↦ 1; absolute value ↦ 1; √(1+ε) ↦ 1; 0 ↦ 0 and 1 ↦ 1 | Correct, with one tracked value for each a ∈ O | None |
| 0.5(b), fitting and arbitrary segment parameters | x = −2, y = 3, common box 3; t = −1, 2 | x+y = 1 has box 6; min = −2 and max = 3 have box 3; clamped segments = −2, 3, each in box 3; (−1)•x = 0, shift(x,1) = −1 | Closure and clamping hold | None |
| 0.5(b), negative clipping radius and non-fitting input | a = −1; arbitrary x, including ε⁻¹ | min(max(x,1),−1) = −1 = c(−1); absolute value 1 gives box 1 in O, whereas ε⁻¹ itself has no finite box | No hidden nonnegative-radius or fitting-input condition | None |
| 0.5(c), all derived operations in a nontrivial drop | x = 1+ε, y = 1, a = ε ↦ 0 | δx = δy = 1; shift = 1+2ε ↦ 1; clip = ε ↦ 0; seg = 1+ε−ε² ↦ 1; tr ↦ 1, d ↦ 0, norm ↦ 1, owe at a ↦ 0, tail at a ↦ 0, d₁ ↦ 0; mass 1 ↦ 1 | Each image equals the corresponding operation after dropping | None |
| 0.5(c), both directions of order and equality criteria | (x,y) = (1+ε,1), (1,2), (2,1) | ρ(owe at 0) = 0,0,1; δx ≤ δy = true,true,false. ρ(d) = 0,1,1; δx = δy = true,false,false | Correct; drop does not reflect the original order | None |
| 0.5(c), pairing and wrong weight | Identity from weight 1 to weight 2; zero map at weight 1 | Pairing at (1,1): 1 versus 2; d(0,1): 1 versus √2. Zero map sends c(1) to 0 instead of 1 | Wrong models excluded by pairing and constants | None |
| 0.5(c), direction of owe in two coordinates | Weights (1,2), X = (1,0), Y = (0,3), threshold 1, identity drop | tr X = 1, tr Y = 6, π(X,Y) = 0, d² = 19, owe = 2 and d₁ = 7 on both sides; the reversed-threshold convention gives owe = 0 | Agrees with HyperfiniteLengthCategoriesPartVI §0.17 | None |
| 0.5, zero-weight cone and identity drop | Empty weighted index; identity on a boxed cone | Empty sums give mass, pairing, trace, distances and owes all 0; one point maps to itself. For weight 1, identity keeps d(1,2) = 1 and constants 1,2 | Degenerate model and embedding comparison agree | None |
| 0.5, composites | Standard part followed by id on ℝ | O″ = O; ε ↦ 0 ↦ 0, 1+ε ↦ 1 ↦ 1; box 2 maps to box 2 at both steps. Generally a ≤ x ≤ b gives ρa ≤ ρx ≤ ρb in O′ | Correct restricted composite | None |
| Repaired 0.5 Check, infinitesimal | G > ⊥; control G = ⊥; n = 0 | res_G(v(G)) > n for standard n, so 0 < ε = 1/res_G(v(G)) < 1/n for n ≥ 1. At ⊥, ε = 1/2 > 1/3; at n = 0, 1/0 = 0 < ε | Both controls are excluded explicitly | None |
| 1.1(a), joint unit and representation | Dimension-one carrier, V unit res_G v(G), W unit 1; flags 0 and const_1 | Both represent the sole point of V. Raw leaks to 0 are 0 and 1; readings in W are 0 and 1; readings at the joint unit are 0 and 0 | Correct mathematical construction; supplier unresolved in R01 | R01 |
| 1.1(b)(1), triangle and monotonicity | Scalar identity map, p = 3, q = 0, p′ = 1, q′ = 2 | Triangle: 3 ≤ 2+0+2 = 4. With p ≤ p′ and q′ ≤ q, e.g. p=1,p′=3,q′=0,q=2: 0 ≤ 3 | Directions correct | None |
| 1.1(b)(2)–(3), identity, zero, sign and sum | Indicator of a line versus 0; f = id over 𝔽₂, f′ = f | Identity leak = owe = 1; zero leak = 0; −f = f gives 1 = 1; f+f = 0 gives 0 ≤ 1+1 | Includes characteristic 2 | None |
| 1.1(b)(4), composition | Outer units 1, middle unit res_G v(G), identity carrier maps | Without the unit hypothesis: outer leak 1, two right-hand leaks 0 and 0. At units all 1 and q=p: 1 ≤ 0+1 | The stated hypothesis excludes the counterexample | None |
| 1.1(b)(5)–(6), sorting, addition, shift, clip, scale and segment | Scalar p=3,p′=1,q=0,q′=2; shift −4; clip ±1; t=1/2 | Sorting 2 ≤ 3; addition 2 ≤ 3; shift 3 = 3; clip at 1 gives 1 ≤ 3, at −1 gives 0 ≤ 3; scaling −1 gives 0 = 0·3; segment 1 ≤ 3/2. Equal constants give 0 | Correct, including negative clipping | None |
| 1.2(a), descent depends on the units | Same line views as 1.1, identity cut map | over(const_1,0)=1 reads 0 in V and 1 in W; reverse-direction relative over is divided by res_G v(G) | Descent fails V→W and holds W→V | None |
| 1.2(a), constant, shift, scale and functoriality | Identity descent on scalar points; p=2, shift 3, scale −1 | f_*c(2)=2; f_*shift(2,3)=5=shift(2,3); f_*((−1)•2)=0; composite of identity maps gives 2 on both sides | Correct, conditional on available representatives | R01 |
| 1.2(b), descent without cut isometry | Projection 𝔽₂²→𝔽₂; two lines distinct from its kernel | D(x,y)=1, D(πx,πy)=0; indicator d₁ before =2, after =0 | Separates descent from isometry and injectivity | None |
| 1.2(c)–(d), composition direction and renamed φ | Three lines in 𝔽₂²; a=(1 2), b=(2 3), p=project 1_ℓ₁ | a(b(ℓ₁))=ℓ₂, b(a(ℓ₁))=ℓ₃; their indicator d₁=2. leak_a(p,project 1_ℓ₂)=0=owe at equal points; leak_a(p,p)=1=owe(project 1_ℓ₂,p,0) | Left action and leakage identities hold | None |
| 1.2(c)–(d), inverse and trivial action | a transposition; zero-dimensional carrier | a⁻¹a sends ℓ₁ to ℓ₁; zero-dimensional carrier has one point, both action composites give that point, d₁=0 | No nonzero-rank condition needed | None |
| 1.3(a)–(c), tracking and identifying points | g<h, a=res_h(1/v(h)); drop of a weight-one refined view | a ≠ 0, a tracks 0; owe(c(a),0,0)=a>0 and d(c(a),0)=a, both tracking 0; δc(a)=δ0=0 | Correct; weights of objects admitting drops track as required | None |
| 1.3, equal scales and composites | g=h; k≤g≤h | At equal scales Tracks(a,b) iff a=b; 1 tracks 1, never 0. res_k(val(res_g(val a)))=res_k(val a) on the k-moderate domain; a=1 gives 1=1 and k-tiny a gives 0=0 | Correct domains and direction | None |
| 1.4(a) and joint refinement | x=u(V)res_G(1/v(h)), g<h | Refined reading res_h(1/v(h))≠0; coarse reading 0; first tracks second. Both joint-refinement units are max(u(V),u(W)), with carrier carrier(V) | Correct | None |
| 1.4(b), all index sizes and scale cases | I empty; h≤g; g<h with fitting box b₀ | Empty family has no constraints. For h≤g, clip(z_i,b)=z_i and d₁=0. For g<h, price at the box is b₀+res_h(v(h))·0=b₀; a minimiser has 0≤β≤b₀ and 0≤d₁≤b₀/res_h(v(h)), whose value is g-tiny | Correct; legal selection uses a nonempty cap mesh | None |
| 1.4(c), identity, surjectivity and junk | h=g; then probability view, g<h and b=res_h v(h) | At h=g, drop(x)=x. Every project_V X has preimage project_refine(V) X. For non-fitting c(b), drop=0, but drop(c(1))=c(1); 1≤b while owe(c(1),0,0)=1 | No monotonicity is asserted off fitting points | R01 for representation input |
| 1.4(d), moves and leakage under drop | Permutations a,b above, indicators at both scales and infinitesimal constant | Indicator leakage 0 or 1 tracks the same 0 or 1; both drop∘act(a) and act(a)∘drop send the first indicator to the second. Both send c(a₀), a₀=res_h(1/v(h)), to 0 | Compatibility holds on fitting points | None |

Ordered fields exclude the zero ring and positive characteristic as coefficient fields of 0.5; the length-category tests separately include vector spaces over 𝔽₂. Constants ensure the cone carrier is nonempty. The empty weighted model tests zero mass without imposing a positive-mass hypothesis. The proof routes, unlike finite examples alone, account for arbitrary legal families and the richness clauses.

**Supplier and duplication audit.** The plan has 39 supplier-section entries: 38 were located in the admitted family designs or in the stated open heads; the remaining entry is R01. Every Needs line and supplier-contract item was read. The following records the mathematical content and locations actually opened; board designs are cited as such rather than described as content-main roadmaps.

| Supplier | Sections and evidence read | What they supply |
| --- | --- | --- |
| HyperfiniteLengthCategories | `packages/HyperfiniteLengthCategories/design/README.md`, §3.8 line 340; §4.9 line 382; §4.11 line 442 | Testable types and retractions to probes, spaces and laws, pulled-back/function laws, legality and closure. |
| HyperfiniteLengthCategoriesPartII | `packages/HyperfiniteLengthCategoriesPartII/design/README.md`, §1.1 line 647; §1.2 line 697; §2.6 line 883; §2.7 line 955; §3.8 line 1031; §3.9 line 1084 | Moderate/tiny closure and nesting, ordered residue inclusion and residue homomorphism, square roots, legal arithmetic, extrema and legal minimisers, nonempty cap mesh. |
| HyperfiniteLengthCategoriesPartIII | `packages/HyperfiniteLengthCategoriesPartIII/design/README.md`, §2.4 line 191; §§3.9–3.13 lines 391, 414, 435, 463, 498 | Length categories, subobjects, D, graphs, maps, isomorphisms and the composition convention. The contraction cited from §3.12(d) follows from D(fU,fY)=D(U,f⁻¹(fY)) and Y≤f⁻¹(fY), using §3.12(b) and monotonicity of dimension. |
| HyperfiniteLengthCategoriesPartIV | `packages/HyperfiniteLengthCategoriesPartIV/design/README.md`, §§1.3–1.4 lines 108,134; §2.5 line 189; §2.7 line 258; §3.9 line 346; §3.11 line 424; §§4.12–4.13 lines 512,542 | Cut maps, moves, layer comparison, flag leakage, feed, boxes, charts and chart points. Joint frames, cited only to distinguish terminology, are §3.9. |
| HyperfiniteLengthCategoriesPartV | `packages/HyperfiniteLengthCategoriesPartV/design/README.md`, §2.8 line 244; §§3.11–3.12 lines 323,364; §3.14 line 410; §§4.15–4.17 lines 452,475,497 | Petit and rich families, wealth, rich graphs and images, rich flags and points. The wealth/non-wealth distinction and T2 routes of the rich clauses remain explicit. The unrelated reward refinement is §2.8(d). |
| HyperfiniteLengthCategoriesPartVI | `packages/HyperfiniteLengthCategoriesPartVI/design/README.md`, §§0.17–0.18 lines 47,90; §§1.1–1.2 lines 189,214; §§2.5–2.7 lines 296,313,329; §3.9 line 390 | Pair-law cones, their derived operations and separation identities, arenas with B and R, boxes over every testable index, hinge comparison, and the arena of views. |
| RestrictionToSynchronizedIntervals | Open pull request 9486, `TauCetiRoadmap/RestrictionToSynchronizedIntervals/README.md`, §0.19 line 48, §1.1 line 198, §1.2 line 222, head 0bd4f27 | The Check-only embedding comparison, common boxes at the probes' level, embeddings and isomorphisms including legality and richness. |
| NonstandardExtensionsAndTransfer | Open pull request 8484, `TauCetiRoadmap/NonstandardExtensionsAndTransfer/README.md`, §0.13 line 38, head 5eb3800 | Convex subrings and monotone ordered residue maps. The target uses the definition, and compares clause (c). |
| StochasticOrders | Main, `TauCetiRoadmap/StochasticOrders/README.md`, §4.1 lines 404–414 | Increasing convex order and stop-loss comparison, used only as a comparison. No step identifies this real probability theorem with the arena theorem. |
| MinimalCostLifts | Proposed numbering in `packages/MinimalCostLifts/target.md`, lines 76–79; filed text, board issue 45556, §1; OAI26lib RC/Flags/Reads.lean | Mathematical content identified, but no supplier design: R01. Its §3.3 in the terminology paragraph is also proposed numbering, not a second independent supply issue. |

The comparison with the common-box theorem in RestrictionToSynchronizedIntervals is sound: that theorem is stated for every internal index of the probes' level, whereas the source proof and the actual route in 1.4(b) use HyperfiniteLengthCategoriesPartVI §1.2(a) for every testable index. The former citation is retained as a comparison, not used outside its universe hypothesis.

The pins in `lake-manifest.json` agree with the plan: Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. The library declarations opened were:

- `Field`, `Mathlib/Algebra/Field/Defs.lean:180`; `LinearOrder`, `Mathlib/Order/Defs/LinearOrder.lean:60`; `IsStrictOrderedRing`, `Mathlib/Algebra/Order/Ring/Defs.lean:74`; `Lattice`, `Mathlib/Order/Defs/Lattice.lean:225`.
- `Subring`, `Mathlib/Algebra/Ring/Subring/Defs.lean:166`; `Subring.toIsStrictOrderedRing`, `Mathlib/Algebra/Ring/Subring/Order.lean:38`; `RingHom`, `Mathlib/Algebra/Ring/Hom/Defs.lean:308`; `Monotone`, `Mathlib/Order/Monotone/Defs.lean:62`; `ringHom_monotone`, `Mathlib/Algebra/Order/Archimedean/Real/Hom.lean:36`.
- `SemigroupAction` and `MulAction`, `Mathlib/Algebra/Group/Action/Defs.lean:102` and `:133`: the product acts by applying the second factor and then the first.
- `ArchimedeanClass.FiniteElement`, `ArchimedeanClass.stdPart`, `ArchimedeanClass.stdPart_add`, `ArchimedeanClass.stdPart_mul`, `Mathlib/Algebra/Order/Ring/StandardPart.lean:49`, `:274`, `:335`, `:360`. FiniteElement is the finite valuation subring. stdPart returns zero on infinite inputs; the addition and multiplication theorems require finite inputs, as the Check does.

In particular a `Subring` alone supplies no convexity, a `Lattice` supplies no pairing or joint law, and a `Field` supplies no square-root operation. The README adds those hypotheses explicitly. Searches by the objects and operations in both pinned libraries found no implementation of these pair-law cones, view leakage, cut isometries or drops; the few “joint unit” matches concern groupoid lifts, unit coordinates and eigenvectors. Main/open-roadmap searches for the same constructions found no competing owner. The board search located these constructions only in this design. Basic ordered-ring monotonicity is now imported from Mathlib; cones remain owned by HyperfiniteLengthCategoriesPartVI and their embeddings by RestrictionToSynchronizedIntervals.

The scope and ownership of all five closest open roadmaps were read: RestrictionToSynchronizedIntervals (pull request 9486, scope lines 650–664); ExtractionOfGaussianFlags (9330, lines 473–493); ExtractionOfGaussianFlagsPartII (9329, lines 693–699); ExtractionOfGaussianFlagsPartV (9510, lines 615–631); SamplingFromExpandingNetsPartII (9109, lines 663–673). The two other closest-roadmap lists were empty. Their shared flag, scale and arena vocabulary comes from the same earlier family. Their Gaussian hinges, vertical transfers, rays over ensembles and sampling theorems are different objects. No second copy on main, competing change to this roadmap, dropped cited id or open-revision-only cited id was found.

Overlap check: read RestrictionToSynchronizedIntervals, ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartV, SamplingFromExpandingNetsPartII; arena embeddings and isomorphisms belong to RestrictionToSynchronizedIntervals; flags and flag leakage to HyperfiniteLengthCategoriesPartIV; scales and residues to HyperfiniteLengthCategoriesPartII; pair-law cones and arenas to HyperfiniteLengthCategoriesPartVI. None of these neighbours owns this roadmap's leakage of points, descending cut maps or drops.

**Order checks.** Dependency check output:

```
candidate: MinimalCostLiftsPartII is not in the merge order yet; checked as if placed after RestrictionToSynchronizedIntervals (the intake inserts it when its design is accepted)
depcheck: 161 roadmaps, 1043 edges, 0 problem(s)
```

Section check output:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NonstandardExtensionsAndTransfer (#8484 at 5eb3800); RestrictionToSynchronizedIntervals (#9486 at 0bd4f27)
sections: 0 finding(s) against 9ba955ae56d7 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD or CYCLE line. The internal edges are 1.1→1.2, 0.5→1.3 and 1.1,1.2,1.3→1.4. MinimalCostLifts' filed first section does not consume Part II, so the identified problem is availability, not a demonstrated cycle. Neither successful check supplies its absent section.

**Headlines, completeness and Lean.** The three Summary bullets are leakage with composition; moves and the carrier automorphism action; and the calculus of drops, including the onto refinement drop and its compatibility. The README gives the hypotheses in 0.5 and 1.1–1.4 and a Needs line and source/derivation for every target block. All 19 Checks are true in their specified instances and test a normalization, a missing hypothesis, a wrong model or a specialization.

This is a design with no Suggested.lean. Elaboration: **not available (this lane does not elaborate; say so in the report)**. No one-tactic elaboration probe or `#check @name` run is claimed. The formal-statements paragraph plans the general 0.5 headline on ordinary ordered-field and lattice carriers, with real definitions of the cone and drop data. It names the missing views, flags, readings, legality and rich-family carriers for the Layer 1 headlines. No sorried theorem, import list or actual Lean definition exists to assess for padding or missing binders at this stage. The plan's API names are proposals, not claimed pinned declarations; all backticked library names in the README were resolved.

Downstream use: leakage with composition, 6 clauses: views and points → HyperfiniteLengthCategoriesPartIV §§4.12–4.13 and HyperfiniteLengthCategoriesPartVI §3.9; carrier maps → HyperfiniteLengthCategoriesPartIII §3.12; flag leakage → HyperfiniteLengthCategoriesPartIV §2.7; representations and readings → MinimalCostLifts §1.1, unresolved R01; independence and joint unit → §1.1(a); composition and its unit hypothesis → §1.1(b)(4). This is the interface named by the Summary and used by SimultaneousTranslatedFlagsPartV.

Downstream use: moves and refinement drops, 8 clauses: scales → HyperfiniteLengthCategoriesPartII §1.2; carrier isomorphisms and product convention → HyperfiniteLengthCategoriesPartIII §3.13(c); arena isomorphisms → RestrictionToSynchronizedIntervals §1.2(c); move and left action → §1.2(c)–(d); tracking and fitting → §1.3(a); refined view → §1.4(a); representatives for the onto map → MinimalCostLifts §1.1, unresolved R01, and §1.4(c); compatibility with leakage and action → §1.4(d). The filed consumer statements of SimultaneousTranslatedFlagsPartVI, SimultaneousVerticalRestrictionPartII and PresentationsOfRampStatesPartII use precisely these fitting-point clauses; the last uses the onto fitting lift to read envelopes at coarser precision.

Downstream use: calculus of ρ-drops, 6 clauses: ordered fields and homomorphism → pinned `Field`, `LinearOrder`, `IsStrictOrderedRing`, `RingHom`; square-root data and pair-law cones → HyperfiniteLengthCategoriesPartVI §0.17; convex subring → NonstandardExtensionsAndTransfer §0.13; tracking and fitting → §0.5 definitions and (a)–(b); drop laws and order/equality detection → §0.5(c); composite domain and map → §0.5 API. No extra condition on surjectivity of ρ or completeness of the fields is used.

**Filed comparison.** The filed text of MinimalCostLiftsPartII, board issue 45557, was compared clause by clause, including quantifiers, statuses and cross-roadmap attribution.

| Filed section | Design location | Outcome |
| --- | --- | --- |
| §1, leakage | 1.1(a), 1.1(b)(1)–(6) | Reworded; larger unit, composition hypothesis, all six rules and T1 status retained. |
| §2, descent, moves and action | 1.2(a)–(d) | Reworded; φ replaces the overloaded u. The relative T1 qualification for rich clauses and the named T2 suppliers remain. |
| §3, drops | 1.3(a)–(c) | Reworded; domain restriction, legality, six drop laws and order/equality criteria retained. The general 0.5 theorem is an additional target, not a replacement. |
| §4, refinement and drop | 1.4(a)–(d) | Reworded; every testable index and any scale in (b), onto fitting lift, junk value and compatibilities retained. The common-box route uses the supplier valid for all testable indices and retains the filed RestrictionToSynchronizedIntervals citation as a comparison. |

The opening end goals, standing conventions and formal-development status are retained. References to filed Part I §1 still point to MinimalCostLifts; R01 is the unresolved availability of that owner, not a departure to another one.

Filed text: 4 sections compared; departures: none.

Beyond the filed text: the general ordered-field target 0.5 and its Checks; tracking closure in 1.3(a); identity/composition API clauses, joint refinement and the remaining Checks; and the PresentationsOfRampStatesPartII consumer. These additions were included in the source, supplier and mathematical review above.

**Source independence and scope.** Twelve passages were compared: the five target statements/definitions and seven further passages (the independence route in 1.1, the normalized-integral route in 1.2(b), the two richness cases in 1.2(c), the law paragraph in 1.3, the clipping route in 1.4(b), the legal-drop route in 1.4(c), and the onto/compatibility passage in 1.4(c)–(d)). The source is Lean, not the README's prose. Shared expressions are formulas and standard or explicitly defined names; no reproduced source sentence or clause-by-clause prose paraphrase was found. No source tables, figures, exercise lists or numerical datasets are reused.

The source is a formal repository with module headings and imports rather than a paginated table of contents. Its relevant modules were compared with the two roadmap layers: Layer 0 has no separate source module and states the general algebraic form; 1.2 combines Descend, ViewMove and Rich/Move; 1.1 before 1.2 and 1.1–1.3 before 1.4 are forced by the stated dependencies. The organization does not reproduce a run of source chapters.

Source independence: 12 passages compared with 1 source, OAI26lib; no copied prose found; largest share OAI26lib, 5 of 5 target Locators blocks; module contents and dependency arrangement compared: independent.

Research link: OpenAI (2026), OAI26lib RC/Flags, supplies the view calculus used in the collection's formal arithmetic programme. The README and filed motivation connect it through MinimalCostLifts and the named consumers to zeros and ranks of elliptic L-functions. The targets reviewed here concern ordered fields, lattices and flags, not algorithms.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: the only source is the unrefereed OpenAI formal library, which carries 1.1–1.4 (files read) and the instance of 0.5. Field: mathematics (ordered fields, lattices). Fit: the lowest rungs are the family's board designs.

## Not verifiable

- MinimalCostLifts §1.1 as an admitted roadmap section: it has no design at the available heads; R01. Its filed specification and the external Reads declarations were readable.
- Lean elaboration, binder checks and one-tactic probes: unavailable in this design lane; there is no Suggested.lean.
- The transitive proof closure of OAI26lib was not built. The sampled files' declarations and proof text were read. The rich supplier proof outlines remain T2 as disclosed; this review does not upgrade them.
- No external source text needed for this sample remains unread. An initial sources-service licence-class refusal was resolved by identifying the OpenAI author repository and fetching through the service with that classification.

## Source issues

- none

## For the human reviewers

- MinimalCostLifts still has no design. The sole blocking finding re-raises F01, previously marked not actionable within this package. Resolve the admission order of Part I and Part II; the mathematical supplier contract matches board issue 45556, §1.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "7110629c911239033aab846921d0b3ec74a68fc7", "job": "REV-DESIGN-MinimalCostLiftsPartII~2", "model": "gpt-6-astra", "scope": "decided", "supplier_gaps": "add", "worker": "chris-3"} -->
