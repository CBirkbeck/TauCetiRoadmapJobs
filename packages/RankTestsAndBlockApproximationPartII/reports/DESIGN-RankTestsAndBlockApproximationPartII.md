# DESIGN-RankTestsAndBlockApproximationPartII: design report

**Result.** `packages/RankTestsAndBlockApproximationPartII/design/README.md` and `design/plan.json`: 6 layers, 30 targets (sections), 69 tests, 0 gaps. Parent RankTestsAndBlockApproximation. The only roadmap supplier is RankTestsAndBlockApproximation §§1.1–1.3, with Mathlib and Tau Ceti. The manifest `packages/RankTestsAndBlockApproximationPartII/sources.toml` keeps its two keys, OAI26lib and OAI26TCD, and their `cited_for` now names the design's section ids. No text was missing, and `needs-references.toml` was not written.

## What the design covers

The filed ids X1–X13 of the triage map to sections as follows. The filed §14 is not a target; it became the comparison table in Scope and ownership (triage G6).

| Layer | Sections | Filed ids |
|---|---|---|
| 1 Lengths, monomial ideals and two facts of linear algebra | 1.1 length test for freeness, 1.2 monomial ideals of truncated polynomial rings, 1.3 common complements of finitely many subspaces, 1.4 transport along equal kernels | X2(g), X2(h), X10(a), X10(g) |
| 2 Corners | 2.1 corners, laws and size; 2.2 generation; 2.3 free corners and the opposite-monomial test; 2.4 staircases and tails; 2.5 coarse corners | X1, X2(a), X2(b)–(c) with X2(i), X2(d)–(e) with X2(i), X2(f) |
| 3 Setups and codes | 3.1 setups and allowed families, 3.2 codes, layering and goodness, 3.3 morphisms, extensions, Iter and products, 3.4 framing and agreement, 3.5 extractors | X3, X4, X5, X6(a) |
| 4 Goodness | 4.1 from layers, 4.2 extensions, 4.3 direct sums and finite products, 4.4 iterated extensions | X7 with X6(b)(i), X8(a) with X6(b)(ii), X8(c) with X6(b)(iv), X8(b) with X6(b)(iii) |
| 5 Strips and frames | 5.1 sides, weights and strips; 5.2 blank spaces, strip spaces and queries; 5.3 frames; 5.4 the tuple of a frame; 5.5 comparison and functoriality; 5.6 agreement gives near tuples; 5.7 frames of extensions and direct sums | X9(a)–(b), X9(c)–(e), X10(b), X10(c)–(d), X10(e)–(f), X11, X12 |
| 6 Extraction | 6.1 isomorphisms of products of tuples, 6.2 descent of tuples, 6.3 descent of frames, 6.4 the extraction theorem, 6.5 consequences for any extractor | the filed small tuple isomorphisms, X13(a), X13(b), X13(c) with X6(b)(v), X6(c) |

Every route is written out from Mathlib, Tau Ceti, RankTestsAndBlockApproximation §§1.1–1.3 and earlier sections. The library is machine-written and unrefereed, and no statement rests on it. Each section cites the OAI26lib module and declarations where the library proves the statement or a special case; library names are plain text, not Lean names.

The Formal-statements convention plans these headlines for the companion Lean file: 1.1, 1.2, 1.3, 2.4, 4.1–4.4, 6.4 and 6.5 (triage G8, with X2(i) as 2.4 and X6(b)(v) as 6.4). It also plans the definitions they use, and restates Part I's tuples, nearness, short exact sequences, repertoires and approximability under Part I's names. Layer 5 is the route of 6.4 and is not planned in the Lean file.

## Decisions, and departures from the triage brief

1. **Part I is the only roadmap supplier, cited by §§1.1–1.3 only** (triage G2). RankTestsAndBlockApproximation's later layers (programs, prices, testers, detectors) are neither used nor cited. Part I's term *repertoire* is used throughout.
2. **GroebnerGeometry §1.2 and DeformationAndDerivedPatchingAlgebra §7.5 are not suppliers.** The triage's Suppliers list named them, but Mathlib gives what their routes would supply:
   - the box basis of A_e follows from Mathlib `MvPolynomial.mem_ideal_span_monomial_image` and `MvPolynomial.basisMonomials`, so 1.2 needs no Gröbner bases;
   - lifts of generators of M/𝔪M generate M by Mathlib `IsLocalRing.map_mkQ_eq_top`, which 1.1 uses; 2.2 proves the generation of a corner directly.

   DeformationAndDerivedPatchingAlgebra Layer 7 and ZeroDimensionalIdeals Layer 2 are named in prose only, as the homes the general statements 1.1 and 1.2 belong with (triage G4). The dependency check reports no edge for them.
3. **Six layers instead of the triage's five** (triage G5). The general statements form their own Layer 1, separate from corners, because 1.3 and 1.4 are about vector spaces and are used only in Layer 5. Setups and codes are Layer 3, and goodness is Layer 4. The theorem comes after its routes, as G5 asks.
4. **The general statements are own sections** (triage G4), each in its subject's generality with a sentence naming where it belongs:
   - 1.1 drops the triage's "nonzero" hypothesis. For A = 0 both sides of the inequality are 0, and every family of the zero module is a basis, so the statement holds.
   - 1.2 is stated over a field for any number of variables, and covers free modules of finite rank.
   - 1.3 is stated with #I < #K, which covers every infinite K for finite I.
   - 1.4 is stated for any source space Z.

   plan.json has no gap entries, because nothing remains for a supplier.
5. **Extraction over every field with at least 2d elements** (triage G3). The field enters only at 5.3: on side H the weight-0 sites are the d sites W_i, on side V the 2d − 1 sites other than W_1, and 1.3 needs #I < #k. Everything else in Layer 5 and 6.1–6.3 holds over every field once frames are given. 6.4 claims nothing over fields with fewer than 2d elements.
6. **Staircases for every κ, and tails for every n** (X2(i)). 2.4 uses the hull κ̂(i) = min(B, min_(i′≤i) κ(i′)), and min(n, m)·min(n, B) for tails. The library's cases (κ antitone with values at most B; n ≤ m and n ≤ B) are stated as "In particular".
7. **6.1, the isomorphisms of products of tuples, is an own section.** It belongs with RankTestsAndBlockApproximation §1.1, which does not state these isomorphisms; this is said in 6.1 and in Scope.
8. **The citation form on Dependencies lines.** The content repository's reader takes own ids written after "RankTestsAndBlockApproximation §…" in the same sentence as Part I's sections. On a first run, "3.5 uses RankTestsAndBlockApproximation §§1.1–1.3, 3.2, 3.3 and 3.4" was read as Part I §§3.2–3.4. The 6.4 sentence gave two unresolved references to Part I §§5.6 and 5.7. Every Dependencies sentence now writes its own ids first, for example "3.5 uses 3.2, 3.3 and 3.4, and RankTestsAndBlockApproximation §§1.1–1.3". The *Needs:* lines put Part I first and the own ids after a semicolon, and they were read correctly.
9. **Consumers.** TwistedBundlesAndHermitianPencils (its part on codes of sheaves and the compression of jets), RankGapsOnThickCrossesPartII (indirect, through compression), and DivisorClassesOnSurfacesOverFiniteFields (prose only, needs no section). All three are named in prose without section signs.

## Notions moved down from later roadmaps

None. Nothing that a route uses is owned by a roadmap later in the merge order.

## Proposed Part IIs

None.

## Gaps

None (plan.json `gaps: []`).

## Sources

- OAI26lib: the ten restated modules were read from the sources-cache extractions at commit 25d68c0: Codes.lean, CodeHom.lean, and Extraction/Corner.lean, Taper.lean, Strips.lean, Frame.lean, Near.lean, Extension.lean, Sum.lean and Proof.lean. Every declaration named in a README locator was found in its module. Witnesses (lines of the extraction):
  - Codes.lean: Setup line 15 with l_ge at 23 and b_ge at 25; Iter at 161; Frames at 179; Agrees at 190; Extractor at 200; class Extraction at 212; Tuple.Near.symm at 227;
  - Extraction/Corner.lean: Laws.generate at 60; Full at 80; Full.head at 86; flipMon at 101; Laws.zero_coeff at 108; Full.info at 130; Full.stair at 185; Full.tail at 205, with the hypotheses n ≤ m and n ≤ B; Laws.coarse_bij at 237;
  - Extraction/Taper.lean: taper at 88; credit at 91; strip at 93; bump_allowed at 140; sum_taper at 146 (Σ taper ≤ P·b + P);
  - Extraction/Strips.lean: Good.strip_dim at 79; Good.query at 128; Good.coarse_zero at 155;
  - Extraction/Frame.lean: simultaneous at 33, with `[Infinite k]`; Frame at 64; Good.frame at 69, with `[Infinite k]`; compare at 151;
  - Extraction/Near.lean: bill_bound at 183; Frame.near_of_agrees at 234;
  - Extraction/Extension.lean: Ext.good at 189; Ext.frame at 194;
  - Extraction/Sum.lean: Direct at 26; Direct.good at 58; Direct.frame at 83; Hom.Iso.direct at 126; single at 150; direct_pi at 159;
  - Extraction/Proof.lean: Desc at 85; Desc.ses at 98; Iter.desc at 140; extract at 153; the instance of Extraction at 191.
- OAI26TCD: used only in the Scope comparison, by printed numbers and pages. The pages were checked against the page markers of the extraction:
  - Section 11 starts on p. 52 (marker line 2589), and Section 12 on p. 56 (table of contents lines 337–338);
  - Definition 11.1 (line 2644) and Lemma 11.2 (line 2672) are on p. 53;
  - Proposition 11.3 (line 2712) is on p. 54;
  - Definitions 11.4 and 11.5 (lines 2748 and 2758) and Lemma 11.6 (line 2770) are on p. 55.
- No source could not be read. No new source is cited: the general statements of Layer 1 rest on Mathlib and Tau Ceti declarations, checked at the pins.

## Library declarations checked at the pins

Mathlib 9a422c5 and Tau Ceti f98bd9c (the content repository's `lake-manifest.json`). Every backticked name of the README was found in the file the supplier contracts give:
- `Mathlib/RingTheory/Length.lean`: `Module.length_eq_add_of_exact`, `Module.length_pi`, `Module.length_eq_zero_iff`, `Module.length_of_free_of_finite`, `Module.length_eq_finrank`;
- `RingTheory/LocalRing/Length.lean`: `IsLocalRing.length_restrictScalars`;
- `RingTheory/LocalRing/Module.lean`: `IsLocalRing.map_mkQ_eq_top`;
- `RingTheory/MvPolynomial/Ideal.lean`: `MvPolynomial.mem_ideal_span_monomial_image`;
- `RingTheory/MvPolynomial/Basic.lean`: `MvPolynomial.basisMonomials`;
- `Algebra/Module/Submodule/Union.lean`: `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt` and `Submodule.exists_forall_notMem_of_forall_ne_top`;
- `LinearAlgebra/FiniteDimensional/Basic.lean` line 89: `Submodule.exists_linearEquiv_restrict_eq`, declared with `_root_`;
- `LinearAlgebra/Isomorphisms.lean`: `LinearMap.quotKerEquivRange`;
- `LinearAlgebra/Dimension/Free.lean`: `LinearEquiv.ofFinrankEq`;
- `LinearAlgebra/FiniteDimensional/Lemmas.lean`: `LinearMap.injective_iff_surjective_of_finrank_eq_finrank` and `LinearMap.finrank_range_add_finrank_ker`;
- `Algebra/Module/Projective.lean` line 106: `LinearMap.exists_rightInverse_of_surjective`, for projective modules, which over a field is every module;
- `LinearAlgebra/Basis/VectorSpace.lean`: `LinearMap.exists_leftInverse_of_injective`;
- `Algebra/Algebra/Subalgebra/Lattice.lean`: `Algebra.isMulCommutative_adjoin`;
- `LinearAlgebra/Prod.lean`: `LinearEquiv.prodUnique`, `LinearEquiv.prodComm`, `LinearEquiv.prodAssoc`;
- `LinearAlgebra/Pi.lean`: `LinearEquiv.sumArrowLequivProdArrow`;
- `MvPolynomial.aeval`, `Module.compHom`, `Module.finrank` and `Module.length`, which are standard;
- Tau Ceti `TauCeti/LinearAlgebra/Submodule/CommonComplement.lean`: `Submodule.exists_isCompl_isCompl_of_finrank_eq`. It is used in the Checks of 1.3 only, and is listed under From Tau Ceti.

One name of the triage's notes is not at the pin: `Algebra.adjoinCommRingOfComm`. 2.1 uses `Algebra.isMulCommutative_adjoin` instead.

## Ownership against open work

- `roadmaps grep -i --readme-only` over main and the 418 open heads:
  - "opposite monomial": no match.
  - "extractor": ExpanderWalksAndCodes, randomness extractors; CertifiedModularFunctionComputation, coefficient extractors. Neither is related.
  - "common complement": BabaiInvariantGroups §4.1 is about subgroups of a finite group. LieGroupoidsPoisson has two equal-dimensional real subspaces inside a route. ReductiveGroups and GL2AutomorphicRepresentationsAndTransfer use the words inside other arguments. None states 1.3.
  - "staircase": AmitsurLevitzki (matrix units), ContinuousRankLatticesAndFiltrations §2.1 (a lattice identity), CoboundaryExpansion, BordismFormalGroups and others. All are other notions.
  - "monomial ideal": IntegralClosureOfIdealsAndReductionsPartII §6.4 and §12.9 (integral closure), ShimuraCompactifications §0.4, ToroidalEmbeddings and ConeComplexesAndSubdivisions (toric geometry), JetSchemesAndArcSpaces (log canonical thresholds). MacaulayHilbertFunctions uses "the standard monomials of a monomial ideal are the monomials outside it" inside the route of its 3.1. None states annihilators of monomial ideals of A_e.
  - "truncated polynomial": JetSchemesAndArcSpaces §0.1 treats T[u]/(u^(m+1)) in one variable over any commutative ring, for jets. RefinedTraceMethodsPartII and KTheoryFiniteLocalFields treat the K-theory of truncated polynomial algebras. No roadmap treats several variables, monomial ideals or annihilators. JetSchemesAndArcSpaces is now named in Scope's list of nearby words, by name only.
  - Nakayama-type freeness criteria appear only inside routes (LocalGaloisDeformationRings, FinitenessAndDualityOfGroups, LefschetzPencilsAndVanishingCycles, DeformationAndDerivedPatchingAlgebra Layer 7). None states the length test of 1.1.
- Board: the board-packages index lists no package under review. Part I's design is accepted on the board, and its package exists only as unsubmitted output on a work branch (PKG head 9a47a4b18). In both, §§1.1–1.3 have the same numbers and content as cited here.
- Ownership statement: no roadmap on main, in an open pull request, or on the board owns corners, codes, frames, extractors, or the general statements of Layer 1 in their generality. The design owns them, and says where each general statement belongs.

## Adversarial pass

Every computed value below was evaluated by hand. "Change" names the README change the row caused.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Conventions: #k ≥ 2d for infinite k | k infinite, d ≥ 2 | #k infinite exceeds 2d | holds | none |
| 1.1 length test | A = k[ε]/(ε²) with M = k and M = A × k; A = ℤ with M = ℤ × ℤ/2; n = 0; A = 0 | lengths 1 < 2 and 3 < 4; ℤ: ∞ = 2·∞ with no basis; n = 0: 0 = 0; A = 0: 0 = 0 and the family is a basis | holds; finite length cannot be dropped | ℤ Check added; triage's "nonzero" dropped |
| 1.2 monomial ideals | A_(2,2) with I = (x, y), (x), 0, A_(2,2), and (x − y) | N((x, y)) = {(0,0)}, Ann = k·xy; N((x)) = {(0,0), (0,1)}, Ann = span{xy, x} = (x); (x − y)(a + bx + cy + dxy) = a(x − y) + (c − b)xy, so Ann(x − y) = span{x + y, xy} | holds; monomial generation cannot be dropped | none |
| 1.3 common complements | the three lines of 𝔽₂²; two of them; n = 0 | every line of 𝔽₂² is one of the three, so no complement, with #I = 3 > 2 = #K; two lines have the third as complement with #I = #K = 2 | holds; #I < #K sufficient, not necessary | Check "not necessary" added |
| 1.4 transport | Z = X = k, Y = k², α the identity, β the first axis; α = β = 0 | both kernels 0, dimensions 1 and 2 | equal dimensions needed | none |
| 2.1 corners | A_(2,2); k⁴ with x = t = 0; κ = (1, 0) and (0, 1) | dim 4 = 1·2·2; head of k⁴ has dimension 4 > 1; stair(1, 0) = tJ + xJ = 𝔪J; stair(0, 1) = J + xtJ = J | holds | none |
| 2.2 generation | A_(2,2) with f(1) = 1, and with f(1) = x; m = 0 | bijection k⁴ to A_(2,2); for f(1) = x the image is span{x, xt} | holds; surjectivity onto the head needed | none |
| 2.3 free corners, opposite monomials | m = 0; A_(m,B)^r; A_(2,2) with z_11 = 1 | zero corner has size (0, B, r) for every r with head 0; syn_f(z) = xt, xt·xt = x²t² = 0, opposite monomial 1 and 1·xt ≠ 0 | holds; mB > 0 needed; the opposite monomial is the right test | none |
| 2.4 staircases and tails | A_(2,2) with κ = (0, 1), (1, 0), 0, and κ ≥ B; m = 1, B = 2, n = 2 | hull of (0, 1) is (0, 0): quotient 0, against Σκ = 1; (1, 0): quotient 1, tested by xt; m = 1, B = 2, n = 2: tail_2 = t²J = 0, codimension 2 = 1·1·2, while n² = 4 | the library's formulas fail outside their hypotheses; the hull and min forms hold | generalised to every κ and n (X2(i)) |
| 2.5 coarse corners | A_(4,4), P = 2, a = b = 2, V = span{1, x, t, xt} | 16 = 2·2·4; exponents (2i + i′, 2j + j′) run once through [4] × [4] | holds | none |
| 3.1 setups | d = 2, c = 0, h = 1, L = 14, N = 1 | least b = 2·29 = 58; P = 3364 = m; B = 47096; s = 23548; ds = 47096 = B; c < 2ch + 2 ≤ b ≤ P; d(s − j) > 12P for j < m | holds; ds ≤ B attained | none |
| 3.2 codes and goodness | zero code; A_(m,B) at every site with S = 0, family 1 at Y_0 | dim S = 0 within the size bound; the value 1 at Y_0 must lie in tJ, and 1 ∉ tJ | size does not give goodness | none |
| 3.3 morphisms, Iter | J = k[x, t]/(x^(2m), t^B) | x^mJ and J/x^mJ both isomorphic to A_(m,B), the sequence short exact, x^m ≠ 0 on J | exactness alone does not give the laws; Iter asks them of D | none |
| 3.4 framing, agreement | a code good of rank r; h = 1; S′ = 0 | dim V_τ = dim J_(W_0)/tail_P = rP²; with S′ = 0, agreement at every r ≥ dim S_A | holds | none |
| 3.5 extractors | I empty in (product); n = 1 in (descent) | both sides of dimension 0, so 0-near; Iter(A, 1, D) is a morphism A → D that is an isomorphism, hence site-injective | holds | "one copy" Check reworded: (agree) through the site-injective isomorphism |
| 4.1 goodness from layers | rank 0; the step j = m | at j = m, x^m = 0 and u = 0 works | holds | a Check that referred forward to 5.1 and was not a Check of 4.1 was removed |
| 4.2 extensions | the corner k[x, t]/(x^(2m), t^B); A the zero code | dimension 2mB, head of dimension 1 ≤ 2, laws (m, B) fail | the laws of D are needed | none |
| 4.3 direct sums and products | I empty; A × A | zero code of rank 0; corners of dimension 2rmB | holds | none |
| 4.4 iterated extensions | A × A, as an extension of A by A | Iter(A, 2, A × A), rank 2r, as 4.3 gives | holds | none |
| 5.1 strips | smallest setup, side H with a = 0, j = 0; side V with a = 1, j = 0; taper | credit(0) = 33640, credit(1) = 33408; H: 40310 + 6728 + 0 + 0 = 47038, plus taper 58 is 47096 = ds; V: 58 + 58 + 58 + 46864 = 47038, plus 58 is 47096; Σ taper = Pb at m = P; in general Σ taper ≤ (P + 1)b + b(b − 1)/2 = Pb + (b² + b)/2 ≤ Pb + P | holds; the budget is exact | none |
| 5.2 strip spaces and queries | smallest setup, rank 1; the exponent in (d) | dim St_s ≤ 11316496 + 58·3364 = 11511608; in (d), (L − 1 − b′)P + strip ≥ (L − 1 − b′)P + m + P − j > (L + h − 1 − a − b′)P ≥ B when j < (a + 1)P and a + b′ < h | holds | route of (c) rewritten: the interpolating section is shown to lie in Bl(strip_(s,a)) before its query is used |
| 5.3 frames | d = 2 over 𝔽₃ and 𝔽₄ | side V has 3 sites of weight 0; 1.3 needs 3 < #k, true for 𝔽₄ and false for 𝔽₃ | #k ≥ 2d is exactly what 1.3 gives | extended from k infinite (G3) |
| 5.4 tuple of a frame | smallest setup, rank 1; h = 1 | dimension 3364² = 11316496 on 2·1·14 = 28 letters; for Φ_i, hL·rP² = r·hP·LP | holds | none |
| 5.5 comparison | the identity; W_H = W_V = {0} | the conclusion is op = op, and 0 = 0 | holds | a Check that drew a conclusion about 5.6 not following from (a) was replaced by "Small subsets" |
| 5.6 agreement gives near tuples | smallest setup, r = 1; N = 1 | (1 + dhL)·brP·(2ch + 2) = 29·58·3364·2 = 11316496 = 3364²; error spaces of dimension at most br(1 + P + 2cm) ≤ brP(2ch + 2) | holds; the bound on b is attained | none |
| 5.7 extensions and direct sums | one summand; ranks r and t | memories rP², (r + t)P², tP² add | holds | none |
| 6.1 product isomorphisms | t = 0 in the third item | 0 → u → v short exact exactly when g is an isomorphism, and then (y, z) to (g(y), z) is an isomorphism | holds | the Check was reworded to state what the third item gives for t = 0 |
| 6.2 descent of tuples | I empty; the repertoire whose only template is the zero tuple | the zero tuple would descend to every v; by induction over the five rules of Part I §1.3, every approximable tuple there has dimension 0 (near tuples have equal dimensions, Part I §1.2) | nonempty I needed | Check rewritten; its earlier wording was garbled |
| 6.3 descent of frames | n = 1 | the tuples are isomorphic, I a point | holds | none |
| 6.4 extraction theorem | d = 2 over 𝔽₃, 𝔽₄, 𝔽₅ | 2d = 4: applies over 𝔽₄ and 𝔽₅, not 𝔽₃ | holds | none |
| 6.5 consequences | I empty in (c); φ the identity in (a) | E(A^∅) has dimension 0 and is approximable with every error; E(A) is (1/N)-near itself | nonempty I needed for the second claim of (c) | none |
| Summary | word count | 483 words by `wc -w` | within 150–500 | opening paragraph and two headline bullets shortened |

## Checks run

- Dependency check (`tauceti-roadmap … gate --candidate packages/RankTestsAndBlockApproximationPartII/design/README.md --only RankTestsAndBlockApproximationPartII --order merge-order/ORDER.txt --content <content checkout>`):

  ```
  candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
  depcheck: 55 roadmaps, 187 edges, 0 problem(s)
  ```

  No UPWARD, CYCLE or moved line.
- Section check (`tauceti-roadmap … gate --sections packages/RankTestsAndBlockApproximationPartII/design/README.md --name RankTestsAndBlockApproximationPartII --content <content checkout>`). It reports 15 findings, all of one kind, against content 1871f3adfe78:

  ```
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:379: RankTestsAndBlockApproximation §1.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:398: RankTestsAndBlockApproximation §1.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:398: RankTestsAndBlockApproximation §1.3: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:617: RankTestsAndBlockApproximation §1.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:637: RankTestsAndBlockApproximation §1.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:660: RankTestsAndBlockApproximation §1.2: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:683: RankTestsAndBlockApproximation §1.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:717: RankTestsAndBlockApproximation §1.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:717: RankTestsAndBlockApproximation §1.2: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:743: RankTestsAndBlockApproximation §1.1: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:743: RankTestsAndBlockApproximation §1.3: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:778: RankTestsAndBlockApproximation §1.2: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:778: RankTestsAndBlockApproximation §1.3: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:800: RankTestsAndBlockApproximation §1.2: no roadmap has that name
  UNRESOLVED: TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md:800: RankTestsAndBlockApproximation §1.3: no roadmap has that name
  sections: 15 finding(s) against 1871f3adfe78 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
  ```

  Every finding is a citation of the base, Part I. Part I is in the merge order (ORDER line 513), but it is neither on content main nor an open pull request: its design is accepted on the board, and its package has not been submitted. These lines cannot be cleared by any edit of this README, and no citation was disguised to silence them. They clear when Part I reaches main.

  The README is sound, as a scratch tree shows. The tree is a clone of content main (1871f3a) with this README added as `TauCetiRoadmap/RankTestsAndBlockApproximationPartII/README.md`. With Part I's README added as well, `check_sections.py --roadmap RankTestsAndBlockApproximationPartII --strict` prints "0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors". This holds with the package README from the work branch and with the accepted board design. Without Part I (negative control) it prints exactly the 15 UNRESOLVED above. There is no NO-NEEDS or UNSECTIONED line.
- Needs reader (the content repository's `gen_umbrella` `Tree.refs` on the scratch tree with Part I present): 193 references, 0 unresolved. 140 references are own, and every own edge on a Needs line points to an earlier section. The other references are Part I §§1.1–1.3 and the two prose homes, DeformationAndDerivedPatchingAlgebra Layer 7 and ZeroDimensionalIdeals Layer 2. On the first run, before decision 8, there were 2 unresolved references and false Part I edges; this run has none.
- Worker sign check: `tauceti-roadmap signs` reports 0 problems, and so does `depgraph.sign_problems` with Part I's README supplied.
- `roadmaps resolve` on the README lists one cross-roadmap lead: "26: RankTestsAndBlockApproximation §§1.1: no roadmap RankTestsAndBlockApproximation on main or in an open pull request". This is the same base as above. No Lean name was found nowhere. Mathlib and Tau Ceti names were not checked by the command on this host; they were checked by hand above.
- `lanes.design.validate_plan`: no problems. `design_summary`: "design of RankTestsAndBlockApproximationPartII: 6 layers, 30 targets, 69 tests, 0 gaps".
- README scans: process residue, LaTeX, TeX residue, pull-request numbers, private paths, layer ids and target ids give 0 hits each. The TeX-residue scan first flagged subscripts written with braces, such as A_{m,B}; they are now written with brackets, as A_(m,B), in the README and plan.json. `board.file_problems` finds nothing in the README, plan.json or sources.toml.
- `tauceti-roadmap sources check` on sources.toml: 0 problems. `gates.manifest_text_problems`: none.

## Notes for the reviewer and maintainers

- The section check's 15 UNRESOLVED lines are the known class for a base that is not yet on main, proved clean on a scratch tree as above.
- Part I's README says, in its §1.2 locator, that the symmetry of nearness "is not in the library". OAI26lib Codes.lean declares Tuple.Near.symm at extraction line 227. This does not affect Part I's statement, which proves symmetry. 6.5 cites the library declaration as a locator.
- The Summary has no section locators and no Lean names. The README backticks only Mathlib and Tau Ceti names; this roadmap's own names are prose, and library declaration names are plain text.
- Suspicious text: none. The library files, the manuscript and Part I's READMEs contain no instruction addressed to the worker.
