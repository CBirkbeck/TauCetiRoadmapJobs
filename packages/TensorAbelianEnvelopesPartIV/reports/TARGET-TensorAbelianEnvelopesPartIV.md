# Triage report: TARGET-TensorAbelianEnvelopesPartIV (board issue #45604)

Verdict: **part-ii**, name TensorAbelianEnvelopesPartIV, base TensorAbelianEnvelopes. Brief: `packages/TensorAbelianEnvelopesPartIV/target.md`.

## Summary

The filing is Part IV of the eight-part family TensorAbelianEnvelopes: the abelian envelope of a small additive category
with cuts (tiles (X, hi, lo) standing for hi/lo), the extension of PP maps, transformations, symmetric monoidal
structures, charges and lengths to it, and the tensor envelope. Nothing on main, in the open roadmap pull requests, on the
board or in the pinned libraries owns it. The two board targets that use it cite its filed item numbers. No sibling part
restates it. It follows the family convention (part-ii on Part I), as the triages of TensorAbelianEnvelopes Part I and
AbelianCategoriesWithLength II–IV did. Four general statements are added: G1 extension of non-invertible transformations
along a spanning map (which PositivePrimitiveCategoriesOfDiagrams already states as its (3.6)); G2 (E4) under the
hypotheses its route uses; G3 (E3) up to isomorphism without injectivity on objects; G4 the comparison with Mathlib's
exact functors and Tau Ceti's subquotient hull. No text is missing; `needs-references.toml` was not written.

## Searches

All issue, pull-request and README text was read as data. No suspicious instruction was found in any of it.

**Board (consolidation).**
- I compared the target by mathematical object with every open target and design in the brief's list.
- Issue bodies were read from the cache of the Part I triage job (same day): TensorAbelianEnvelopes II, III, V–VIII;
  CoherentArithmeticCategories I–V; OppositeLengthCategories; PlacesAndFreshTilts I, II;
  ProjectionValuedMeasuresOnRankedRingsPartII; PositivePrimitiveCategoriesOfDiagrams; FunctorsOnRankUltraproducts I–IV;
  TensorCompatibleDegreeExtensions I, II; RecordingOnMatchedPairs I, II; AbelianCategoriesWithLength I–IV.
- A read-only `gh issue list` search of open board issues for the phrases "TensorAbelianEnvelopes Part IV" and
  "Part IV §1(1.6)" returned no further targets. GitHub's search is by words. Each hit was checked for a literal
  citation of this part: only CoherentArithmeticCategoriesPartV (#45716), PositivePrimitiveCategoriesOfDiagrams (#46074)
  and TensorAbelianEnvelopesPartIII (#45603, forward prose) cite it.
- The "Roadmaps cited" lines of the siblings show the family's own dependencies:
  - Part II cites Part I;
  - Part V cites I, II;
  - Part VI cites I, II, III, V;
  - Part VII cites I, II, VI;
  - Part VIII cites I, III, V, VII.

  None cites Part IV. Part V's "free replacement of an abelian tensor category" is strictification, not an envelope.
- AbelianCategoriesWithLengthPartIII (board brief, design job #46934): seeds, models, displays and simulations. It has no
  abelian envelope. Its §3(a) (raw data) is the route of (2.3) here, so it is a supplier.
- FunctorsOnRankUltraproducts I compares its rank ultraproduct with a Serre quotient (its §4(e)). That is another
  construction.
- CoherentArithmeticCategoriesPartV's "envelope of a chart" (its (4.8)) is a realization of charts that takes (1.6) here
  as a class argument, so it is a consumer.

**Roadmaps on main and in open pull requests** (`roadmaps grep -i --readme-only` for "abelian envelope|abelian hull|exact
hull|left heart|Freyd|free abelian category"; `roadmaps show`):
- UniversalAbelianTensorFactorizations (#6766), §0.2 free abelian hull Ab(D) (Freyd, via Mathlib's RightFreyd) with the
  universal property for all additive functors; §1.1 Serre-kernel factorization A(F). It is a different universal
  property for a different input (no cuts), so it is a comparison only.
- AccessibleTensorTowersAndCompactReconstruction (#6785) uses UATF's hull. Not related.
- DeligneAbelianEnvelopesAndTensorIdeals (#6828): Deligne's abelian envelope of Rep(S_d) as a heart. Another notion.
- DeligneInterpolationCategories (main): additive/Karoubi envelopes. Another notion.
- DeligneSkeinRecognitionAndDeformations (#6738) mentions envelopes only as owned by DeligneInterpolationCategories.
- GeneralAlgebraicKTheoryPartII (#4629): the prestable Freyd envelope of an additive ∞-category. Another notion.
- LocallyAnalyticDistributions §0.0 (main, merge order 57), "Left hearts and strict exactness". The filed Compare names
  it; it is another construction for another input.
- The other hits are Freyd–Yetter coherence, Freydoon Shahidi and BoundedConicHulls' "exact hull". Irrelevant.
- `open-pull-requests.md` and `board-packages-index.txt` contain no TensorAbelianEnvelopes or AbelianCategoriesWithLength
  roadmap, and none is in `merge-order/ORDER.txt`.

**Pinned libraries.**
- Mathlib has the following, none with chosen subobject lattices and none extending cut-compatible maps:
  - `CategoryTheory.Preadditive.RightFreyd` (cokernel completion by right homotopy);
  - the Serre localization (`CategoryTheory.ObjectProperty.IsSerreClass`, Abelian/SerreClass/Localization.lean, with
    `whiskeringLeft` fully faithful on exact functors);
  - the Freyd–Mitchell embedding (`CategoryTheory.Abelian.freyd_mitchell`).
- Tau Ceti has `TauCeti.subquotientHull` (TauCeti/CategoryTheory/Abelian/SubquotientHull.lean): Y is a quotient of a
  subobject of a finite power of X. This is the Mathlib reading of "spans" (G4(a)). PositivePrimitiveCategoriesOfDiagrams
  (U3) already points to it.
- Searched in both libraries without a hit: "abelianEnvelope", "AbelianEnvelope", "abelianHull", "subquotient" (beyond
  the hull), tiles or windows of a category with cuts.
- Exactness lemmas verified in `Mathlib/Algebra/Homology/ShortComplex/ExactFunctor.lean`: `CategoryTheory.Functor.exact_tfae`,
  `preservesFiniteLimits_tfae`, `preservesFiniteColimits_tfae`.

## Why part-ii and not design or merge

- **Not a duplicate.** No owner exists (Searches).
- **Not a merge.** The targets that touch the envelope are consumers: CoherentArithmeticCategoriesPartV uses (E2), (E3),
  (E4), (E8), and PositivePrimitiveCategoriesOfDiagrams uses all of (1.6). UniversalAbelianTensorFactorizations and the
  Deligne roadmaps plan other theorems.
- **The one statement two targets would both state** is G1 (PositivePrimitiveCategoriesOfDiagrams (3.6)). It is the
  natural generality of (E5) and its proof is this part's (4.8). Since this part is the supplier, G1 belongs here. That is
  an ownership note for the consumer, not an overlap of theories.
- **Part II, not design.** The filing is Part IV of a filed family whose Part I has a triage brief (`design`). The board
  convention makes later parts Part II roadmaps on the first part. Part I's brief says so.

## Supplier contracts

Each cited item was read in the supplier's filed text on the board. The board copies of TensorAbelianEnvelopes Part I's
filed text and brief are in board commit "TARGET-TensorAbelianEnvelopes: triage of TensorAbelianEnvelopes". Part III is
read from its issue body.

| Filed citation | Supplier item read | Match |
|---|---|---|
| ACWL Part I §1(a), (c), (d) | definition, classes, lattice of cuts | yes |
| ACWL Part I §3(c) | graph criterion | yes |
| ACWL Part I §3(d) | factorisation through mono / epi, uniqueness | yes |
| ACWL Part I §3(g) | [abelian] is Mathlib `Abelian`, cuts = subobjects | yes |
| ACWL Part I §4(c)(ii), (iii) | charges equal on objects are equal; c(X) ≥ 0 ⇒ monotone, > 0 ⇒ strict | yes |
| ACWL Part I §4(g)(iv), §4(h) | closed bounded sets complete; completeness from L(X) | yes |
| ACWL Part II §1(a), (b), (g), (h) | maps, PP, embeddings, strictly additive, transformations; stability under composition | yes |
| ACWL Part II §3(a) | copies: unique total map with F(X) = o(X), F(f)∘e_X = e_Y∘f | yes |
| ACWL Part II §4(b)(i) | additive on SES ⇒ unique charge (abelian C) | yes |
| ACWL Part II §4(c) | lengths along maps, rd preserved | yes |
| ACWL Part II §5(b) | embeddings full and faithful | yes |
| ACWL Part II §5(d)(iii) | over [subobjects], exact in the middle ⇔ PP, F(U) = im F(i_U) | yes |
| ACWL Part III §3(a) | raw data (O, Z, ⊞, E_A, W(A, B), good subgroups) ⇒ additive category with cuts | yes |
| TAE Part I (1.1)–(1.8), §2(2.2), (2.4), (2.5), (2.7), §3(3.3), (3.4), §4(4.1), (4.5)–(4.8), (4.12) | as in Part I's brief, Final targets 1–12 | yes |
| TAE Part III (1.1), (1.2), (1.7) | presentation, pull/push, ends; interval isomorphism | yes |
| TAE Part III (2.1), (2.5), (2.7), (2.10), (2.12), (2.13), (2.17) | spanning arrows and induced arrows; their calculus; flattening; lengths of pulls; sums | yes |
| TAE Part III (3.2), (3.6)(a), (3.7), (3.8) | presentations under maps; validity of s ⊗ t under RightExact + flat host and middle; products of induced arrows; ends of products | yes |

Name translations are needed (brief C4):
- the filed "AbelianCategoriesWithLength Part II §…" would point into Part I;
- the filed d₁ is AbelianCategoriesWithLength's rd.

No addition is asked of any supplier.

## Consumer census

- CoherentArithmeticCategoriesPartV (#45716):
  - Conventions: spans and FlatImage at this part's (1.1), (1.2);
  - (3.7) port: assumes the whole of (1.6) and uses (E2), (E3), (E4), (E8), with the Lean route in steps (1)–(3);
  - §4: the Needs lines cite this part's (1.1)–(1.6) and (1.6); (4.8) takes the theorem as a class argument.
- PositivePrimitiveCategoriesOfDiagrams (#46074):
  - (U3) cites (1.1) and reads it with `TauCeti.subquotientHull`;
  - §3 opens with "(E1)–(E12) are the items of" this part's (1.6);
  - its (3.6) is G1, with the route of this part's (4.8) and Part III (2.1), (2.5), and it notes that (4.6) recalls
    Part III's criterion;
  - (3.7)(b), (d), (e), (3.8), (5.5), (5.8)(f), (5.10) take (1.6) as a class argument.
- TensorAbelianEnvelopesPartIII (#45603), closing paragraph: says what this part reads from Part III. Forward prose only.
- So the ids must stay the filed (n.m), with (E1)–(E12) as labels of clauses of 1.6 (brief C2).

## Check of the filed mathematics

Every route was read and checked step by step. Notes:

- **§1.**
  - The definitions are coherent.
  - (1.8)'s route is correct. K∘H extends j₁ along j₁ (objects, arrows and cuts by (1.3) twice), and a_X = 1 is an
    isomorphism on generators because every cut of j₁X is some j₁(U).
  - It needs composites of PP maps to be PP, which is AbelianCategoriesWithLengthPartII §1 ("stable under composition,
    the action of a composite being U ↦ G(F(U))"). That is added to its Needs (brief C3).
  - Check: if every M(X) = 0, spanning forces M(A) = 0. If C is abelian, the identity is an envelope.
- **(2.3).**
  - The Γ description is right. Γ is the preimage of the graph; pr₁(Γ) = hi_I because the graph is defined on all of
    E_I; in₂⁻¹(Γ) = lo_J because the graph is single-valued.
  - The converse is AbelianCategoriesWithLength §3(c) applied to Γ/(lo_I ⊞ lo_J).
  - Example: with C = ℤⁿ and all subgroups as cuts, the arrow 2n ↦ n from (ℤ, 2ℤ, 0) to all(ℤ) is a homomorphism with a
    subgroup graph, and no integer a has a·2n = n.
  - This C has [subobjects] (subgroups of ℤⁿ are free) but not [quotients] (ℤ/2 is not free). That is consistent with
    D ≠ C.
- **(2.5), (2.6).**
  - AbelianCategoriesWithLengthPartII §3(a) applies with s the identity, since all(X ⊞ Y) = all(X) ⊞ all(Y) literally.
  - Spanning by (X, hi, 0) → all(X) and (X, hi, 0) → I is right.
- **(2.7)(b).** im i = j(U) and i(ker p) = j(L) by surjectivity on cuts; L ≤ U by reflection. Correct.
- **§3.**
  - (3.1) is substitution.
  - (3.2)(a): j keeps preimages and meets. Under reflection, j(N_a) ≤ j(N_b) gives N_a ≤ N_b.
  - (3.2)(c): pull is injective on cuts. The last "if" uses only j(ic) = j(kc), so it holds for F in E, which need not
    reflect. That is what (3.6) needs.
  - (3.3) uses AbelianCategoriesWithLength §3(d).
  - (3.4): S is a cut through k(ker(r − s)). It becomes j(U) by surjectivity on cuts at X_T ⊞ X_J ∈ Dom j. pr₁(U) = hi_T
    because cls_B is onto and j is injective on cuts.
  - (3.6):
    - windows for F in E need E abelian ((2.7)(a));
    - H(f) comes by descent in E;
    - exactness comes by the last clause of (3.2)(c);
    - PP comes by AbelianCategoriesWithLengthPartII §5(d)(iii);
    - the extension identities come by the choice and (3.2)(b).
  - The Check H(ℤ/n) ≅ F(ℤ)/nF(ℤ) is exactness of 0 → ℤ → ℤ → ℤ/n → 0 under H.
- **§4.**
  - (4.1): the lower ends of both bracketings agree by distributivity, and all(1) is a unit since M(1)·U = U.
  - (4.2): the modular-law argument was followed line by line; PureRects is used only to replace W·hi ∩ hi·lo by W·lo.
  - (4.4): RightExact, and flatness of (X, U, 0) since lo = 0 makes every (d, K) good. FlatImage holds because two monos
    with one image are isomorphic (AbelianCategoriesWithLength §3(d)).
  - Check: in ℤⁿ with the Kronecker product, (ℤ, ℤ, 2ℤ)·(ℤ, ℤ, 2ℤ) = (ℤ, ℤ, 2ℤ), and 2ℤ·ℤ ∩ ℤ·2ℤ = 2ℤ ≠ 4ℤ.
  - (4.6): forks by Part III flattening and the comparison iso.
  - (4.7): induced arrows are unique because i_t is mono and p_s epi; validity of H(P) holds because PP maps keep kernels
    and images.
  - (4.8): the Lean (Cat/Abel/Natural.lean, `extend_iso`) indeed assumes only `[D.Reg] [j.Spans]` with H, K total PP. With
    a non-invertible a_X the same route gives a transformation. This is G1.
  - (4.9): validity of P ⊗ Q needs RightExact and flat host and middle (Part III (3.6)(a)). H(i) ⊗ H(i′) is mono since
    s^H is iso.
  - (4.10): its first sentence lists the hypotheses actually used (G2). Steps 1–5 were checked, including the
    associativity cancellation by H(e).
- **§5.**
  - (5.1): both sides equal q(hi_T) − q(N_b), by rank–nullity, using hi_T ∩ ker a ≤ N_a ≤ N_b.
  - (5.2)(a): a covering test of 1_A between two windows.
  - (5.2)(b): add the two balances, using ic(f) = kc(g).
  - (5.3): AbelianCategoriesWithLengthPartII §4(b)(i) for existence; uniqueness by AbelianCategoriesWithLength §4(c)(ii)
    and (5.2)(c).
  - (5.4), (5.5): AbelianCategoriesWithLength §4(c)(iii).
  - (5.6): pull_A and j keep rd; intervals are complete (§4(g)(iv)); then §4(h).
  - (5.7): Biexact keeps monos (Part I §3(3.3)) and im(i ⊗ k) = im i·im k. The short exact K ⊗ B → P ⊗ B → A ⊗ B
    removes the hypothesis one factor at a time.
  - Check: on ℤⁿ the rank vanishes on ℤ/2, so D is not ranked.
- **G3.**
  - If jX = jX′ with X, X′ ∈ Dom j, fullness and faithfulness give a unique g : X → X′ with j(g) = 1. It is iso because
    j reflects isomorphisms (AbelianCategoriesWithLengthPartII §5(a)).
  - Then b_X = F(g)⁻¹ is natural: H(j(f)) = F(g_Y∘f∘g_X⁻¹) by the strict construction on the chosen representatives.
  - The route of (3.6) needs no other change.

## Library locators

- All 33 files named by the filing were fetched through the sources service at openai/math commit 25d68c0:
  - Cat/Abel: Defs, Spec, Proof, Tile, Realize, Window, Class, Interval, Existence, Test, Core, Descend, Universal, Acts,
    Follow, Extend, Mul, Whisker, TensorArr, TensorLaws, TensorExact, Fork, Natural, MonoCheck, Compare, LiftSplit,
    GeneratorCoherence, ExtendSym, Charge, Product;
  - Cat/Maps/RegPP, C03/Envelope/Signature, Join/Part06.
- The key file (Spec.lean) is in the package manifest. The others are in a scratch manifest, not committed.
- Extraction lines are file lines + 4. Witnesses:
  - Spec.lean (OAI26lib lines 15–100): class `AbelTheory`, with fields `abel` (E1) at OAI26lib line 17, `tensor` (E2)
    line 24, `extend` (E3) line 32, `extend_sym` (E4) line 42, `extend_iso` (E5) line 52, `trans_ext` (E6) line 59,
    `monoidal` (E7) line 66, `charge` (E8) line 78, `length` (E9) line 83, `ranked` (E10) line 87, `complete` (E11)
    line 91, `product_length` (E12) line 95. These are exactly the filed lines 13, 20, 28, 38, 48, 55, 62, 74, 79, 83,
    87, 91, and each statement matches the filed hypotheses.
  - Proof.lean: `public theorem theory : AbelTheory` at file line 14 (filed 14–26).
- Every other filed range starts at the declaration it names. Examples:
  - Defs 11 `Spans`, 20 `FlatImage`, 30 `ExtendsAlong`, 38 `ExtendsSymAlong`, 47 `GeneratorIso`;
  - Tile 18 `Tile`, 59 `Leg`, 137 `Realization`;
  - Window 85 `choose_fixed`; Class 79 `canon`, 89 `reflect_eq`, 94 `has_window`;
  - Existence 13 `abel`, 19 `tensor`;
  - Natural 17 `trans_over`, 27 `trans_ext`, 74 `extend_iso`;
  - Charge 29, 70, 101, 116 `ranked`, 131 `complete`;
  - ExtendSym 93 `extend_sym`; Compare 71 `image_host_flat`;
  - Signature 48 `Available`; Part06 243 the `AbelTheory`-taking theorem; RegPP 12 `regPP`.
- None of the 33 files contains `sorry` or an axiom.

## Sources

- **Package manifest** (`sources check`: 0 problems):
  - OAI26lib (author-page, certified; keyed by Cat/Abel/Spec.lean);
  - OAI26RHE (author-page, certified; same sha256 as the collection's other packages);
  - HKRW23 (arXiv:2105.11483v2, open-repository, certified; doi 10.4171/RMI/1388).
- **M3 printed pages.** They equal the page positions. Verified on the running heads: Definition 5.30 p. 499
  (OAI26RHE line 25521); Definition 5.31 and Proposition 5.32 p. 500 (lines 25534, 25540); the pointer to [HKRW,
  Theorem 3.20] p. 501 (line 25601); "Transport on intervals" p. 505 (line 25809); Theorem 5.39 p. 507 (line 25887);
  the category of intervals in its proof p. 515 (line 26283); Definition 5.59 p. 530 (line 27038).
- **M3's Proposition 5.32** builds its abelian envelope from finitely presented functors modulo effaceable ones
  (OAI26RHE lines 25600–25605). That confirms the filed Compare.
- **HKRW23** (arXiv v2):
  - Theorem 1.3 (HKRW23 line 102): an additive regular category embeds in its left heart, closed under subobjects, with
    every object a quotient of one of it;
  - Proposition 3.14 (line 714): the 2-universal property of the left heart among conflation-exact functors that
    preserve kernels;
  - Theorem 3.20 (line 766): the left heart as mod(E)/eff(E).

  The filed text names it as "not used". It is kept as a comparison only, by these numbers.
- Nothing is missing, so no `needs-references.toml` was written.

## Decisions recorded for the design

- Verdict part-ii on TensorAbelianEnvelopes. The ids are the filed (n.m); the new items are 1.10 (G4), 3.7 (G3), 4.11
  (G1) and 4.12 (G2).
- (1.6) is stated in Layer 1, and its Needs line omits the proof items (C3).
- All suppliers are cited in the bare form while board-only (C4).
- The Checks stay prose (C6).
- The acceptance test is (E1)–(E12), (1.8), G1, G3 (and G4 if the setting allows), with no pinned-Mathlib-only headline
  (C7).
- M3 and HKRW23 are compared only (C9).
