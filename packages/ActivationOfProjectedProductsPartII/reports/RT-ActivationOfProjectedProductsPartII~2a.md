<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45189#issuecomment-8066869031 -->
Red team round 2 pass a (claude) of 4b06598

Verdict: accepted

**Source independence:** 21 passages compared with 2 sources (OAI26TSF at nine locators, OAI26lib docstrings and definitions in twelve files), none shared beyond formulas and declaration names; largest share OAI26lib, 17 of 18 locator lines; contents compared with the file list of OAI26lib under `EllipticRank/ANG` (61 files, 28 used, several to a section, the order forced by the `*Needs:*` lines of 1.2–1.5, 2.6–2.9 and 3.11–3.13) and with OAI26TSF §8.3: independent.

**Research link:** 4.15(c) is the inequality that OpenAI (2026), Finiteness of Tate–Shafarevich groups of abelian varieties over number fields, assumes as Assumption 8.62 and reduces by Proposition 8.43; Layers 1–3 formalise its §§8.3.1–8.3.3. Rests on the README Summary and on OAI26TSF pp. 184–222, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for OAI26TSF and OAI26lib (openai/math, unrefereed; declarations opened). Field: mathematics (convex geometry, entropy inequalities over number fields). Authors: OpenAI, not the pull request's author. Fit: serves TateShafarevichFiniteness; 3.10(e) is statable at the pins.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three format notes, none blocking. Every earlier finding is repaired or settled, and no repair introduced an error. This round could open two things the first round could not: the accepted design of ActivationOfProjectedProducts (Part I), against which every cited clause was checked, and the 61 files of the formal library under `EllipticRank/ANG` with the files of `Apex` and `Gate/Drum`, against which every statement marked "proved in the collection's Lean development" was compared.

Source independence: 21 passages compared with 2 sources (OAI26TSF at nine locators, OAI26lib docstrings and definitions in twelve files), none shared beyond formulas and declaration names; largest share OAI26lib, 17 of 18 locator lines; contents compared with the file list of OAI26lib under `EllipticRank/ANG` (61 files, 28 used, several to a section, the order forced by the `*Needs:*` lines of 1.2–1.5, 2.6–2.9 and 3.11–3.13) and with OAI26TSF §8.3: independent.

Research link: 4.15(c) is the inequality that OpenAI (2026), Finiteness of Tate–Shafarevich groups of abelian varieties over number fields, assumes as Assumption 8.62 and reduces by Proposition 8.43; Layers 1–3 formalise its §§8.3.1–8.3.3. Rests on the README Summary and on OAI26TSF pp. 184–222, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics test for OAI26TSF and OAI26lib (openai/math, unrefereed; declarations opened). Field: mathematics (convex geometry, entropy inequalities over number fields). Authors: OpenAI, not the pull request's author. Fit: serves TateShafarevichFiniteness; 3.10(e) is statable at the pins.

## Earlier findings

| Earlier remark | State at this head | Witness |
| --- | --- | --- |
| Round 1, pass b, F01 (P2): 3.13(d) fails for an origin chosen signal by signal | repaired | 3.12(b), line 409: "made as a function of the set {K : Typed(K, x)} alone: signals typed on the same sectors have the same origin … So origin(x∘π) = origin(x)"; Conventions, Choices, line 44: "every statement holds for every such choice"; route of 3.13(d), line 459: "origin(x∘π) = origin(x) (3.12(b))". The library's definition is of this kind (OAI26lib ANG/Projection.lean, origin, a choice operator applied to the predicate "typed on · "; ANG/Perm.lean, origin_perm), so the repaired text now says what the library does. On the instance of the finding (origin [0, 1] against [−1, 1], J = [0, 1]) both sides are now trimmed from one sector. |
| Round 1, pass a, C01: the `*Needs:*` lines of 3.10 and 3.11 name a layer of ConvexAnalysisAndDuality, not the two sections | not changed, and rightly | The two units are not in that roadmap until the port; the section check refuses an id that no text defines yet, and §1.5 at the open revision of that roadmap is another section. The ids stand in the routes, the Dependencies paragraph (line 479) and the contracts (lines 703–704). |
| Round 1, pass a, C02 and pass b, C01: the route of the elimination unit used a step that needs a topology | repaired | `additions/fourier-motzkin-elimination.md`: "each Tau Ceti's scalar step `TauCeti.exists_nonneg_mul_le_iff` applied at each point … it asks for no topology on `A`"; its `*Needs:*` line names that declaration (pinned `TauCeti/Analysis/Convex/FourierMotzkin.lean`, namespace `TauCeti`, read). README line 660 follows. |
| Round 1, pass a, C03: "rig" credited to PressureLawsAndTaggedPacketsPartIV §2.2 | repaired | Conventions, line 38: "The *rig* of a context c of a kit's flow is this roadmap's name for the product of the reels of the desks of c". That section's paragraph on the setup of a kit and its API clause "Products of ready reels are ready" were read at the open head and say what the sentence takes from them. |
| Round 1, pass a, N01 and pass b, N02: two adders of ConvexAnalysisAndDuality §1.5 | settled as not actionable here; the reason holds | See N03. |
| Round 1, pass a, N02: `IsConvexPolyhedron` without its namespace | repaired | `additions/cuts-of-convex-bodies-by-hyperplanes.md` writes `TauCeti.IsConvexPolyhedron` twice. |
| Round 1, pass b, N01: the Check of 4.15 uses 4.16 without saying only the Check does | repaired | Line 542: "by 4.16(a), (c), which this Check alone uses and which take from 4.15 only the definitions of its clause (a)". |
| Design round 1, F01 (the sections of Part I), settled as not actionable in this package | the reason has changed and still holds | Part I now has an accepted design on the board and stands before this roadmap in the board's merge order, but has no text on main or in an open pull request. On a scratch copy, `ActivationOfProjectedProducts §§1.1 and 1.2` added to the `*Needs:*` line of 2.8 makes the section check answer "no roadmap has that name" for both ids. So the lines cannot carry it yet. See "For the human reviewers". |

## N01 — The Conventions recall the faces of a sector as "the forms that cut them out, with −e_∗"; the supplier excludes the zero form.

PressureLawsAndTaggedPacketsPartIV §5.10 takes as faces the members of the cutting set other than 0, with p ↦ −p_∗, and the route of 3.13(a) (line 456) and the Check of 1.18 on redundant forms use that the faces are nonzero. Adding "other than 0" to the parenthesis in "Sectors" (line 34) makes the recall agree with its owner.

## N02 — "Deep term" (Conventions, line 21) is used once and defined nowhere.

The sentence goes on to say what is meant ("all hold for any costs, any kit and any number field"), so the first half could be dropped or reworded as "No theorem here takes a hypothesis on the costs, the kit or the field".

## N03 — Two other texts add a section 1.5 to ConvexAnalysisAndDuality.

The open pull request that carries SimultaneousFeasibilityOfPricesPartII, and the board package of that name, add `1.5 Alternatives for convex sets` at the end of the same layer; this package adds 1.5 (elimination) and 1.6 (cuts). The second to merge renumbers its addition and its citations. Until then the overlap listing reads this README's `ConvexAnalysisAndDuality §1.5` (lines 356, 479, 637, 660) as that other section.

## Adversarial table

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, ω for d = 1 | [−1, 1]; [0, 1]; ℝ | ∫ (1/2)(1 + s²)^(−3/2) ds = [s/(2√(1 + s²))]: 0.707107; 0.353553; 1 | agrees with PressureLawsAndTaggedPacketsPartIV §5.10 Checks (c₁ = 1/2) | none |
| 1.1(b), booth inequality | s ∈ (0, 1), s → 0 | (1 − s)p + s(p + r/s) = p + r; s·solo(f, r/s) = solo(f, r); bound (1 − s)q + s·c₀ + solo(f, r) | holds | none |
| 1.1(c), second composition rule | u, w, w′, z | q(u+z+w′) ≤ q(u+z+w+w′) ≤ q(u+z+w) + c′ ≤ q(u+z) + c + c′ | holds | none |
| 1.3(b), (c) and Checks | U = {0}, V = {0, p}; p = e_∗, −e_∗, m₁ on [−1, 1] | h_V − h_U = p⁺; 0.707107; 0; (1 − 1/√2)/2 = 0.146447 | holds; equal to OAI26lib ANG/Raw/Copy.lean (offer_sharp, solo_le_rise, Hue.of_faces, Hue.capacity) | none |
| 1.4(a), (b) | A ≤ 0 with A + B of either sign; f = m₁ − m_∗, g = e_∗; f = c·e_∗ (c > 0), g = 0 | max(A+B, 0) ≤ \|A+B\| + \|A−B\| + 2A (0 ≤ 0, or 2(A+B)); n(x + y − 2n) ≤ ‖ĝ‖² from the two squares; √2·0.146447 = 0.207107 ≤ 2; c²·mass(K) > 0 | holds; the control fails as said | none |
| 1.5(c) | Step 1 with (f, g) := (r, s·p) in 1.4(b); Step 2 with w = −max(B, 0)·e_∗; r = 0, f = g = id in ℤ/2 | solo(f, r + sp) ≤ 2s²‖p̂‖²·rangeLog f/‖r̂‖ < s·e; price (1 − s)e + that < e; w, w + r ≤ 0 on K and L; s·solo(f, p − w) → 0; control: f + g = 0 known, solo(id, e_∗) = 0.707107·0.693147 = 0.490129 > 0 | holds; r ≠ 0 needed; equal to OAI26lib ANG/Raw/Pivot.lean (pivot) | none |
| 1.18 | ι = ∅; [−1, 1] with two labels; a redundant nonzero form | log #A; 0.490129; chamber unchanged (a nonzero form ≤ 0 on a cone is < 0 on its interior) | holds; OAI26lib ANG/Pads.lean (fresh_hue, fresh_e, fresh_ht) take no kit, estate or world rule | none |
| 2.7(c), against Part I §1.2(b) | the four clauses of legality as that design states them | nonconstant argument; ht(pad) = 0; ent of the residual ≤ mass(K)·log m ≤ (mass L + mass R)·log m = e(pad), the slope not the rate; recovery is 2.7(b) with Y the argument and the residual at depth d, X the pad, s the common start | matches | none |
| 2.8, rule ground in the realm of 2.9 | P(t) = t·e_∗ | D·(P(−2w) + 2w·e_∗) = D·(−2w + 2w)·e_∗ = 0, the tap at 0 | consistent; the rule is the library's (ANG/Realm.lean, Realm.ground) | none |
| 3.10(d), directly | X, Y disjoint compact convex | an affine h ≤ −1 on X, ≥ 1 on Y; f∘dir = λh with λ ≥ max(−min_X a, max_Y b) | holds | none |
| 3.10(e) and `polyhedralCone_sandwich` | V = 0; X = Y = 0, Z = V; V = ℝ, X = Z = ℝ, Y = 0, ℓ = id, a = id, b = c = 0 | f = 0; f = c; hypothesis 0 ≤ 1 holds while f = id and f = 0 are both forced. Route: ℓ(p + q) = 0 forces p = q = 0, (0, −1) ∉ bad, f = g(·, 0)/g(0, −1) ≤ h on bad ∋ (p, a p), (q, b q), (−r, −c r) | true as typed; Lean equals README; `PointedCone.DualFG` at the pin is `∃ s : Finset M, dual p s = C` | none |
| 3.11(a) | f = 0; f = c·e_∗; ι = ∅; m₁ − 2m_∗, 2m_∗ − m₁, m₁ on [−1, 1] | all only; all (c ≤ 0), none (c > 0); no split; s − 2 < 0, 2 − s > 0, split at 0 | exactly one | none |
| 3.12(e) | K, K′ ∈ {sectors of x}; all, none, split | each case is a piece: x with z = 0; 0 with z = x (f ≠ 0); L(x) with z = R(x); after none the path continues 0 → 0 | two paths from x along t, ends agree | none |
| 3.12 Checks | K = [−1, −1/2], J = [1/2, 1]; K = [−1, 1], J = [0, 1]; both orders of the faces | 1/2 − s ≥ 1 on K: none, 0; −m₁ splits into [0, 1], [−1, 0], m₁ − m_∗ and −e_∗ are all before or after | hold | none |
| 3.13(b), transparent x | L ∩ J = ∅, any Q | 3.10(d) gives g_t ≤ t·e_∗ on L and ≥ Q(t) on J; y moved from ground to g, x held at g, product, projection, move on J | holds | none |
| 3.13(c) | cell inside R_i; cell missing every R_i; M ⊆ N | one term agrees with y′, the others have disjoint interiors; excluded by the cover (first form) or both sides transparent; cells inside N or with cone interior off cone(N) ⊇ cone(M) | holds; hypotheses equal those of OAI26lib ANG/Crossing.lean (proj_cover, resolution, proj_nested, product_cover, triple_cover) | none |
| 3.13(e) | cell K″ ⊆ J; cell with cone interior off cone(J) | every slice is all, trim = y′; a trim with no none ends on a sector inside K″ ∩ J, impossible, so both trims are 0 | holds | none |
| 4.14(b), (c) against the library | every clause of Hop.Cert.Valid, Spec.Valid, Block.Valid, Cert.Valid | row exponent: dim ι = #ι + 1, so (R_y/R_x)^(dim+1)/t^dim = (R_y/R_x)^(d+2)/t^(d+1); dens(R) = normalizer(d+1)/R^(d+2); all other clauses equal | README equals OAI26lib AX/ACT/Cert.lean, AX/ACT/Hop.lean | none |
| 4.14(e) | w = 2, n = 2, z = 0.3; w ≤ 0 | knots ∓1/2; tangent(1/2, 0.3) = 0.05, tangent(−1/2, 0.3) = −0.55; \|w\|/n ≥ w/n, strict clauses vacuous | holds | none |
| 4.15 | no edges; a = b = 1/4, k = 2; b − a = 1/(2k) | left ≤ 0 ≤ right; factor 1, coefficient 4 + 4 = 8; factor 0 | holds; statement equals OAI26lib AX/Spirit.lean (Spirit, Drum.val, Drum.Ready) | none |
| 4.16(a), H ≤ κ | cheap f live at a foot X | exact(0, f) appended to X@0 at 0 (live), exact(1, f) to exact(0, f) at κ (cheap), composed by Part I §3.8(c); then Part I §4.11(c) | holds | none |
| 4.16(f) | m = 2^k, B = ℤ/2 | φ∘y is a function of y, so typed and held where y is; (d) recovered | holds | none |
| unit 1.5 (elimination) | A = B = ℝ, F₁ = y − x, F₂ = −y; n = 0; B = 0; rows y ≤ −1, −y ≤ 0 | resultant −x, [0, ∞); both sides A; G = F; 0 ≤ −1, empty | true as typed | none |
| unit 1.6 (cuts) | P = [−1, 1], g = x, x − 5, 0; m = 0 | (−1, 0), (0, 1); P and ∅; for g = 0 the formula gives ∅ for a piece with interior (−1, 1); one piece P | true as typed | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes (open head) | yes: reads, tests, exact tests | |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes (open head) | yes: sites and mixes; configurations; costs with mono, free, convex at every flavour | |
| 1.1 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes (open head) | yes: labs, reels, stations, prices as limits, cold price 0 under 0, fin ≤ cold, push and homogeneity; charts in 5.10(f) | |
| 1.1 | ArithmeticTensorProductFormulaPartX §2.4 | yes (open head) | yes: sites of a scene, steps and mixes | |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §2.2 | yes | yes | |
| 1.3 | PressureLawsAndTaggedPacketsPartII §1.3 | yes | yes: copy at the nonarchimedean flavours, of which cold is one | |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.10 | yes | yes: the desk of a ready reel; 5.10(e) for U ⊆ V finite, U nonempty | 5.10(e) rests on LowRankRandomizedAndTensorApproximation §3.6, which the same open head adds |
| 1.3 | ArithmeticTensorProductFormula §1.1 | yes (open head) | yes: w(S) = √(2π)·∫ max ⟨g, x⟩ dγ | |
| 1.3 | PressureLawsAndTaggedPackets §§1.7 and 1.9 | yes | yes | |
| 1.4 | ArithmeticTensorProductFormula §§1.1 and 1.3 | yes | yes | |
| 1.4 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (d) for H ≥ 0 continuous, positively homogeneous | |
| 1.18 | PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: the fresh sector station is the promoted crown reel of the normals; 5.11(a), (b) are the desk forms | |
| 2.6 | PressureLawsAndTaggedPacketsPartII §1.3; PressureLawsAndTaggedPacketsPartIV §§2.2, 5.10 and 5.11 | yes | yes: ht ≥ 0, ht of a product; mass | |
| 2.7 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPacketsPartIV §§1.1, 2.2 and 2.3 | yes | yes: 1.1(c) Q(v, s + x, t shifted by x) = Q(v, s, t); 2.3(a) flow laws for every kit; the setup of a kit | |
| 3.10 | ConvexAnalysisAndDuality Layer 1 (elimination) | the unit 1.5 of this package | yes | N03 |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: (a) | N01 |
| 3.11 | ConvexAnalysisAndDuality Layer 1 (cuts) | the unit 1.6 of this package | yes, with m = 1 and P = K | |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes: mass, the density of Λ in (c) | |
| 4.14 | ActivationOfProjectedProductsPartIII §2.18 | yes (open head) | yes: chunks, Wet with its two cases, payoff, fleets; equal to OAI26lib AX/Shape.lean | its own needs are the libraries only |
| 4.15 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPacketsPartIV §§2.2 and 5.11 | yes | yes | |

Dependency check: `depcheck: 131 roadmaps, 627 edges, 0 problem(s)`. No UPWARD or CYCLE line.

Section check: 0 findings; the citations of the six roadmaps not on main (ArithmeticTensorProductFormulaPartX, PressureLawsAndTaggedPackets, its Parts II and IV, ArithmeticTensorProductFormula, ActivationOfProjectedProductsPartIII) were read against the heads of the open pull requests that add them. No CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## Verified sound

- Declarations read: 1 of `Suggested.lean` and 2 of the supplier units. `polyhedralCone_sandwich` was compared with its elaborated type: finite dimension, three `DualFG` hypotheses for the pairing `LinearMap.id` on `Module.Dual ℝ V`, both positivity hypotheses, the level-1 inequality and the three conclusions. No section variable, no `set_option`, no sorry'd data, `theorem` throughout; its three import modules exist at the pin.
- Headline theorems: capacity, the pivot, the sandwich, the angular projection with the resolution, the activation inequality. Only the sandwich for cones is statable and it is stated; the module docstring names the others with the carriers they lack. No padding: the pinned Tau Ceti has the scalar and one-parameter elimination steps, Minkowski–Weyl for cones, Farkas' lemma for matrices, Gordan's alternative and the sign cells of an arrangement on the whole space, none of which gives the sandwich, the projection along a factor of any dimension, or the cut of a convex body in one step.
- Targets read: 18 sections with all clauses, 4 Examples paragraphs, 2 supplier units. Checks tested: 37 in the README and 6 in the units; none false, vacuous or a restatement.
- Formal library, opened this round: all 57 files named in the Locators lines are in the cache at commit 25d68c0, and each of the 399 declaration names read from those lines is declared in its file. Statements compared hypothesis by hypothesis: Layer 1 against ANG/Raw (Price, Type, Product, Copy, Rise, Pivot); 2.6–2.9 against ANG/Studio, Pads, Perm, Vertical, Realm, May; 3.10–3.13 against ANG/Polyhedron, Hull, Balance, Slice, Splice, Path, Projection, Algebra, Refine, Product, Crossing; 4.14–4.16 against AX/ACT/Cert, AX/ACT/Hop, AX/ACT/Knot, AX/Shape, AX/Spirit and the five files of Gate/Drum. No difference in a hypothesis, constant or quantifier.
- Part I, opened this round in its accepted design on the board: §§1.1(a), (c), (d), (i), 1.2(a), (b), (c), (iii), 2.4(h), 2.5, 3.6(b), (i), 3.7, 3.8 with (c) and (f), 4.11 with (c), 5.12(a), (b), (c) exist under these ids and state what Layers 1–4 take from them (all 58 mentions in the README checked).
- Sibling citations checked: the 22 rows above; ActivationOfProjectedProductsPartIV §§1.1, 2.8, 3.9, 3.13, 4.17 by heading in its accepted design, which cites this roadmap's 4.14 and 4.15 as the Downstream paragraph says; ConvexAnalysisAndDuality §§1.3, 1.4, 2.4 and TensorProductCombinatorics §1.3 on main.
- Library names: `TauCeti.exists_nonneg_mul_le_iff`, `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep`, `TauCeti.IsConvexPolyhedron`, `PointedCone.fg_iff_dualFG`, `Matrix.forall_dotProduct_le_iff_exists_vecMul_add_vecMul_eq`, `TauCeti.Convex.signCell` with `isOpen_signCell`, `closure_signCell`, `iUnion_signCell`, `signCell_disjoint`, and Mathlib `PointedCone.DualFG` were opened at the pins under these namespaces.
- Supplier units: general statements of convex geometry; ConvexAnalysisAndDuality Layer 1 on main ends at 1.4 and names neither id; no roadmap on main or at an open head states either (TensorProductCombinatorics §1.3 asks for elimination for rational polyhedra as an adapter); no record line, no gap wording, no source line. Ownership: no roadmap on main or open declares `polyhedralCone_sandwich` or either unit's declaration.
- Locators verified: OAI26TSF Definitions 8.24, 8.26, 8.27, 8.28, 8.41, 8.42, 8.61, Proposition 8.43 and Assumption 8.62 at the printed pages given, with items 1, 4, 5, 8, 9 and 10 of 4.17 against the text.
- Policy: the pull request changes only the package folder and its reports; no pull-request number, process narrative, machine path, `lemma` or gap wording in the README, the Lean file or the units.
- Filed text: 17 sections compared; departures: none.

## Not verifiable

- OAI26TSF, Proposition 8.43: the extraction flattens the displayed fraction, so whether N divides the whole bracket, as item 9 of 4.17 writes it, could not be read; the factor, the leakage L and 1/a are as stated.
- Zie95, Lecture 1: uncertified, cited by its locator without the text.
- The clauses marked T2: the laws of labs, reels and stations in RankCircuits/DeskTheory were checked for the presence of the named declarations only, not statement by statement.
- No Lean was run in this pass; the elaborated type of the headline was read from the worker's record.

## Source issues

- none

## For the human reviewers

- **Not tested.** Part I (ActivationOfProjectedProducts) has an accepted design on the board, placed before this roadmap, but no text on main or in a pull request; the `*Needs:*` lines cannot name it yet, and the Dependencies paragraphs do.
- **Licence.** OAI26TSF and OAI26lib: repository openai/math, recorded in `sources.toml` as Apache-2.0, machine-written and unrefereed; the licence file itself was not opened in this pass.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "4b065982a808b472bba97d96a246c14c9040c156", "job": "RT-ActivationOfProjectedProductsPartII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
