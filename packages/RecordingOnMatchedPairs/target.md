Verdict: design
Name: RecordingOnMatchedPairs
Base: none
Owner: none

# Recording on matched pairs, Part I: arrays of cuts on pair objects and their amplification, the rank estimate for a triangular step, catalytic rank ultraproducts, simultaneous correction, and fees with the statement of the theorem on compatible projectors of small fee

Filed as board issue #46392. The design reads the whole filed text, `packages/RecordingOnMatchedPairs/filed.md`, which
is the specification. This brief records the verdict and binds the design to the conventions C1–C10, the general
statements G1–G2 and the notes below. The report (`reports/TARGET-RecordingOnMatchedPairs.md`) records the searches, the
check of every filed route, the check of every library locator and the consumer census.

## Scope

### Why `design`

This is a new roadmap, Part I of the family RecordingOnMatchedPairs. Its Part II is the open board target
RecordingOnMatchedPairsPartII (#46393), which proves the theorem that this part states; it becomes a Part II roadmap on
this base, by the board's convention for the later parts of a filed family. The later matter named in the filed Scope
(records on matched pairs and their displays, the recording estimate and the selection of a record) is not filed yet.

- **No duplicate.** No roadmap on main, no open roadmap pull request, no board package or target, and neither pinned
  library states packs of objects with arrays of cuts on their pair objects, catalytic categories, the gain of an arrow
  between two cuts, the triangular rank estimate, matching in rank ultraproducts, simultaneous correction to exact
  matching, or fees with nine laws (report, "Searches"). The only "catalytic" in the roadmaps is the catalytic form of a
  Strassen preorder (SpectralPointsOfPlacedTensors, open pull request #6836), another notion.
- **No merge.** The neighbours share suppliers or a word, not a theory. Their own briefs already say so:
  - RecordingOnMatchedPairsPartII (#46393): the sibling part, a consumer (Consumers).
  - ProjectionValuedMeasuresOnRankedRingsPartII (design #47868): projectors and the ranked ring End(X) of one object;
    its §2(c) only compares with this part's projector along a complement (Notation). No pack, no amplification.
  - ApproximateCommutationInRankedRings I–II (designs #47901, #47926): correction of almost commuting elements in a
    ring with a pseudo-rank function. Their briefs record this part's correction (4.6) as another setting.
  - PositivePrimitiveCategoriesOfDiagrams (design #47877): rank data of positive primitive formulas on diagrams. This
    part approximates by crosses instead, and compares with the manuscript's positive primitive formulas in prose only.
  - CoherentArithmeticCategoriesPartIV (design #47295) owns projectors (its 1.1) and is a supplier; its brief says
    this part builds the projector along a complement itself.
  - TensorAbelianEnvelopes I, V, VI, VIII and FunctorsOnRankUltraproducts I, II are suppliers. Their briefs list this
    part as a consumer and say it plans nothing of theirs.

### What this part owns

General mathematics on small additive categories with cuts that carry a strict symmetric tensor product and a real
length. No curve, flag, place or ground field enters. Five layers, as filed (§§1–5), each named by its mathematics:

- **Layer 1, arrays of cuts on pair objects (filed §1).** Packs on (I, J), their monoid, reindexing and liveness;
  arrays, bounded arrays, local pairs and cross arrays; simple arrays of count m and arrays approximable at (m, δ);
  links λ^(P,Q) through the interchange; amplification of arrays and of arrows with its rules (1.4)–(1.7); the doubling
  pack, the diagrams d_ij and the transport π (1.8); table rings, rise_Q, blocks, the left and right site actions and
  left-local elements (1.9).
- **Layer 2, gain and the triangular rank estimate (filed §2).** Catalytic categories (2.1); the gain of an arrow
  between two cuts with its rules (2.2); the gain of an upper triangular matrix arrow (2.3); the triangular step β(f)
  and its gain (2.4); adequacy (2.5); the rank estimate (2.6), a headline.
- **Layer 3, matching in rank ultraproducts (filed §3).** Near matching in one category (3.2); the theorem that a rank
  ultraproduct along a countably incomplete ultrafilter with an object of rank strictly between 0 and 1 is catalytic
  (3.1), a headline, with G1.
- **Layer 4, simultaneous correction (filed §4).** Exact gain and balance (4.1); correcting one arrow (4.2); a common
  catalyst for finitely many pairs (4.3); matching of cuts (4.4); splitting after tensoring (4.5), with G2; the theorem
  of simultaneous correction (4.6), a headline.
- **Layer 5, fees and the statement of the theorem on compatible projectors (filed §5).** Automorphism arrays (5.1);
  fees with bound b and their nine laws (5.2); light families (5.3); halves (5.4); the statement (5.5), a headline
  stated here as a proposition and proved in Part II.

Filed §6 states nothing: it names the uses (the recording estimate, the ultrapower to which (3.1) is applied). It
belongs in the README's paragraph on consumers.

The order is forced and has no upward edge: Layer 1 needs only the suppliers; Layer 2 needs only the suppliers (it uses
the doubling of TensorAbelianEnvelopesPartVIII, not packs); Layer 3 needs Layer 2; Layer 4 needs Layer 2; Layer 5 needs
Layers 1 and 2 (packs, links, doubling, approximable arrays, [Catalytic]). Layer 3 is a leaf: nothing later in this part
or in Part II uses it (Part II takes [Catalytic] as a hypothesis).

### Boundaries (owned elsewhere, imported by name and section, never restated)

- AbelianCategoriesWithLength (board design #46901): categories with cuts, [subobjects], [quotients], [abelian], images,
  preimages, the graph criterion, charges, lengths, rel, strictness, the total composition and addition.
- AbelianCategoriesWithLengthPartIV (board design #47006): rank ultraproducts, their presentation (ob, arr, cut),
  fitting families, the chosen rank ultraproduct.
- TensorAbelianEnvelopes (board design #47178): [Tensor], [Biexact], [Rectangle], [FlatRects], [PureRects], crosses,
  [ProductLength] and their rules. TensorAbelianEnvelopesPartV (#47225): the interchange m (its 4.2).
  TensorAbelianEnvelopesPartVI (#47224): End(X) as a ring (its 2.1). TensorAbelianEnvelopesPartVIII (#47899): biproduct
  diagrams, boxes, matrix arrows, d ⊗ X and the doubling (its 1.1–1.5).
- CoherentArithmeticCategoriesPartIV (board design #47295): projectors (its 1.1).
- FunctorsOnRankUltraproducts (board design #47924): isomorphisms modulo rank zero and right fractions (its 1.4, 1.6,
  2.1). FunctorsOnRankUltraproductsPartII (triage submitted, board pull request #47941): the tensor product of a rank
  ultraproduct and its lengths (its 1.1, 1.3, 1.4).
- LengthSpacesAndPointedLimitsDictionary (open pull request #6314): countably incomplete ultrafilters (§1.7).
- ContinuousRankLatticesAndFiltrationsPartIII (open pull request #7443): the rules §2.1(b), (h) for rel.
- Not in this part: the shear cost, its calculus and the proof of (5.5) (RecordingOnMatchedPairsPartII); records on
  matched pairs and the recording estimate (later parts, not filed).

### Constraints for the design

- **C1 (ids: the filed numbers are kept).** Part II cites this part by its filed numbers: §1(1.1)–(1.9), §2(2.1),
  (2.2), (2.4)–(2.6), §4(4.1), (4.5), (4.6), §5(5.1)–(5.5) (Consumers). So filed (n.m) is item n.m of Layer n, with its
  clauses (i)–(iii) unchanged. New matter takes the next free letter or number inside the item it extends: G1 as
  3.1(b) beside the filed statement 3.1(a) (or a new item 3.3, if the design prefers), G2 as a last clause of 4.5. The
  README publishes the table "filed (n.m) is item n.m" once. No filed item is renumbered.
- **C2 (the statement (5.5) here, its proof in Part II).** The filing states (5.5) here with status "proved in the
  collection's Lean; route: Part II §6(6.8)", and gives an outline "for orientation only".
  - State 5.5 as a named proposition (a definition, T1), in the form of the source's single proposition for each
    universe of I: the order of the quantifiers (ε, then δ, then m, then b, then C, I, d, P, U, V) is part of it.
  - Its proof is Part II's headline (6.8). That is a forward reference to a later part: it stays prose in the status
    line ("proved in RecordingOnMatchedPairsPartII"), never on a Needs line or in a Dependencies paragraph.
  - The outline (steps (1)–(8)) names Part II's items. Keep it in the README as orientation, marked so, with no status
    and no Needs; or shorten it to a pointer. Its constants (δ = (ε/1200)², η = ε/1200) are Part II's.
  - The written-here remark q∘p = p (from im p ≤ im q and p∘q = p) is T1 here.
  - Part II's proof must prove exactly the proposition of 5.5. If the two designs differ, Part I's form governs and
    Part II adapts.
- **C3 (the formal setting is AbelianCategoriesWithLength's).** That brief's C1 fixes the setting for the whole family
  (recommended: Mathlib category theory with a faithful additive functor to `AddCommGrpCat`, cuts as admissible
  subgroups, total composition and addition on the type of all arrows). This part uses the total operations
  explicitly: sign(p) = id_(source p) − (p + p) for any arrow p; composites with mismatched ends are 0; sums of
  nonparallel arrows return the first argument. Brackets ([Tensor], [Rectangle], [ranked], …) are class hypotheses,
  named on each statement as filed. Index sets I, J, K, K′ are sets of any universe (filed §1 header); the README says
  once which universes the Lean form fixes.
- **C4 (citing the suppliers).** Translate the filed forms:
  - "AbelianCategoriesWithLength Part I §n(x)" is AbelianCategoriesWithLength §n(x); "AbelianCategoriesWithLength Part
    IV §1(x)" is AbelianCategoriesWithLengthPartIV 1.1(x), and "§3(e)" there is 3.3(e).
  - "TensorAbelianEnvelopes Part I §k(k.m)" is TensorAbelianEnvelopes k.m; Parts V, VI, VIII are
    TensorAbelianEnvelopesPartV 4.2, TensorAbelianEnvelopesPartVI 2.1, TensorAbelianEnvelopesPartVIII 1.1–1.5.
  - "CoherentArithmeticCategories Part IV §1" is CoherentArithmeticCategoriesPartIV 1.1.
  - "FunctorsOnRankUltraproducts Part I §k(k.m)" is FunctorsOnRankUltraproducts k.m; "Part II" is
    FunctorsOnRankUltraproductsPartII k.m, clauses unchanged.
  - The board-only suppliers (all but the last two above) take the family's form while they are board-only: either bare
    ids after the folder name on the lines of needs and in the Dependencies paragraphs, or lines of needs naming them
    without ids and signed ids in the Dependencies paragraphs; one form throughout, never mixed. The two open pull
    requests are cited signed: LengthSpacesAndPointedLimitsDictionary §1.7, ContinuousRankLatticesAndFiltrationsPartIII
    §2.1(b), (h).
  - Never write a roadmap name followed by a comma and a locator word ("Part", "Theorem", "p.").
  - Re-check every supplier citation against the suppliers' designs when they land (report, "Supplier census", lists
    the filed items each one was checked against).
- **C5 (the length of a biproduct diagram).** The route of (2.3) uses len box_d(U, U′) = len U + len U′ for U ≤ M(A),
  U′ ≤ M(B) and any binary biproduct diagram d, citing "TensorAbelianEnvelopes Part VIII §1(1.2)". As filed there (1.2)
  does not say it; TensorAbelianEnvelopesPartVIII's brief adds it as its G1, the last clause of its 1.2. Cite that
  clause. If that design drops it, the route of (2.3) writes it out from TensorAbelianEnvelopesPartVIII 1.2
  (box_d(U, U′) = i₀(U) + i₁(U′), with im i₀ ∩ im i₁ = 0) and AbelianCategoriesWithLength §4(b)(i), (iii).
- **C6 (stale and prose-only citations).**
  - The filing's field "why it matters" cites RankAndOrderOfVanishing §§7, 9, 10. That roadmap (open draft pull
    request #7620, merge order 61) has Layers 1–6 and items 1.1–6.3 only. The use is prose: the end goal is its short-model joint
    statement 5.4 and the rank equality 6.3, stated there given named inputs. Never on a Needs line.
  - The manuscript M3 (key OAI26RHE) and Tau Ceti's `TauCeti.IsVonNeumannRegularCategory` are compared only (the
    Compare paragraphs of §§3, 5). No statement rests on them.
- **C7 (homonyms).** Say once in the README's Conventions:
  - "fee" is (5.2)'s function with nine laws, not the fees or budgets of SwitchActivationAndDetection or
    TensorizationAndEdgeCollisions;
  - "shear" (Part II) is not FrobeniusShearsOnGrids' block shears; "record" is not PointInsertionForFlags' records;
    "pack" is not the packets or packs of HyperfiniteLengthCategories or ActivationOfProjectedProducts;
  - "catalytic" is (2.1), not the catalytic form of a Strassen preorder (SpectralPointsOfPlacedTensors);
  - "amplification" is tensoring at the sites (1.3), not ApproximateCommutationInRankedRings' amplification of a
    family of ring elements;
  - "length" is AbelianCategoriesWithLength's real monotone charge, not `CategoryTheory.length`; "rank ultraproduct" is
    AbelianCategoriesWithLengthPartIV's presentation notion; "gain" is rel(f(U), V).
- **C8 (the Checks are kept, in the design's own words).** The filed Checks and remarks are part of the specification:
  the reading of simple arrays as intersections of at most m crosses (1.2); the maximality remark in (2.1); in §3, that
  the presentation does not make every arrow an arr of a fitting family (Step 2 supplies it), that countable
  incompleteness enters only through n, and the case rk X = 0 in (3.2)(ii); in §4, δ = 0 in (4.6) and U_k ∈ {0, M(X_k)}
  in (4.5); the remarks after (5.2), in (5.4) and after (5.5). Add two non-vacuity Checks (written here, T1; report):
  - finite-dimensional vector spaces over a field, with len the dimension, are catalytic with W = 1: for len a = len b
    choose f carrying im a isomorphically onto a complement of ker b, so that b∘f∘a has rank len a;
  - for b ≥ 0 the zero function is a fee with bound b (each law holds with both sides 0, (F8) since δ ≥ 0), so the
    hypotheses of (5.5) are not vacuous: take the strict model of finite-dimensional ℚ-vector spaces (objects n ∈ ℕ,
    arrows matrices, Kronecker product as tensor, cuts the subspaces, len the dimension), I one point and d = 0. The
    design checks this model against the suppliers' definitions; if one of them excludes it, the Check names another
    or is dropped, and the report says why.
- **C9 (the acceptance test).** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - (2.6), with gain, adequacy and β(f) as simple definitions;
  - (4.6), and (4.5) in the form of G2;
  - (3.1) in the form of G1, if the suppliers' acceptance tests give the presentation and the tensor product of a rank
    ultraproduct; else the README states it and the acceptance test omits it (say so in the README);
  - the definitions of (5.2), (5.3), (5.4) (a fee as a structure whose law fields are Props) and the proposition of 5.5
    as a `def … : Prop`. It is not proved here, so it is not a `theorem … := sorry` in this file;
  - optionally the second Check of C8, as an existence statement with `sorry`.

  How to state them: the category with cuts, its length, the tensor product, rectangles and the doubling come from the
  suppliers' `Suggested.lean` files (AbelianCategoriesWithLength, TensorAbelianEnvelopes, TensorAbelianEnvelopesPartV,
  TensorAbelianEnvelopesPartVIII). Restate them with identical bodies, or import them, as those designs decide; do not
  invent a second form. Lean names live in the roadmap's namespace and avoid the source's (`Pack`, `Fee`, `Projection`,
  `boost`, `Adequate`, `Halves`), which docstrings may name for comparison. Import the Mathlib modules needed, not all of
  Mathlib.
- **C10 (sources).** The README cites the formal library (key OAI26lib) by folder, file and declaration, never by line;
  the filed line ranges become declaration names (report, "Library locators", gives them). M3 is cited by printed number
  and page (Sources).

## Final targets

Throughout, C is a small additive category with cuts (AbelianCategoriesWithLength §1(a)), M(X) the full cut of X,
len a length, rk X = len M(X), len f = len(im f), rel(U, V) = len U − len(U ∩ V); "strict length" ([ranked]) means
len is strictly monotone. For an arrow f and cuts U, V, gain(f; U, V) = rel(f(U), V) = len(f(U) + V) − len V; and
(f; U, V) is δ-adequate on X when min(len U, rk X − len V) − gain(f; U, V) ≤ δ·rk X. C is catalytic when for all arrows
a, b with len a = len b there are an object W with rk W > 0 and an arrow f : (target a) ⊗ W → (source b) ⊗ W with
len((b ⊗ id_W)∘f∘(a ⊗ id_W)) = len a·rk W.

1. **The rank estimate (filed (2.6); item 2.6; headline; T1).** Let C carry a strict symmetric tensor product ⊗ with
   unit 1 and symmetries c, a rectangle structure with PureRects, and a length with ProductLength
   (TensorAbelianEnvelopes 1.1, 1.6, 1.8, 4.1). Let X be an object, r = rk X, f : X → X, U, V ≤ M(X) and n ∈ ℕ. Let β(f)
   be the matrix arrow [f ⊗ id_X, c_(X,X); 0, f ⊗ id_X] on the doubling of X ⊗ X (TensorAbelianEnvelopesPartVIII 1.5),
   an endomorphism of X ⊗ X ⊗ (1 ⊞ 1), and Û = U·M(X)·M(1 ⊞ 1), V̂ = V·M(X)·M(1 ⊞ 1). If (f; U, V) is
   2/(n + 2)-adequate on X, then (β(f); Û, V̂) is 2/(n + 3)-adequate on X ⊗ X ⊗ (1 ⊞ 1), an object of rank 2r². No
   relation between len U and len V is assumed. It rests on the exact formula (2.4):
   gain(β(f); Û, V̂) = 2r·G + (len U − G)(r − len V − G), with G = gain(f; U, V).
2. **Rank ultraproducts with an object of fractional rank are catalytic (filed (3.1); item 3.1; headline; T1).**
   - (a) *As filed.* Let 𝒰 be a countably incomplete ultrafilter (LengthSpacesAndPointedLimitsDictionary §1.7) on a set
     I in bijection with a set of the fixed universe (AbelianCategoriesWithLengthPartIV 3.3(e)); let every C_i be
     abelian (both subobjects and quotients) with a strict symmetric tensor product, Biexact, a rectangle structure, a
     length (not necessarily strict) and ProductLength; let C be a rank ultraproduct of (C_i) along 𝒰 with its
     presentation (AbelianCategoriesWithLengthPartIV 1.1(b), (d)), carrying the tensor product of
     FunctorsOnRankUltraproductsPartII 1.3. If C has an object X with 0 < rk X < 1, then C is catalytic.
   - (b) *G1, general form.* The same for an ultrafilter 𝒰 on a set I of any universe, for every presentation with a
     strict length (not only the chosen rank ultraproduct), with the hypotheses on C_i asked for almost all i along 𝒰
     only. Status T1: the filed route uses only the rules of the presentation, FunctorsOnRankUltraproducts 1.4, 1.6,
     2.1 and FunctorsOnRankUltraproductsPartII 1.1, 1.3(i), (ii), 1.4(i), and in Step 1 it uses the components only for
     almost all i (choose W_i = 1, f_i = 0 elsewhere). Condition: those suppliers state their items in this form (their
     briefs' G1 for every presentation, and FunctorsOnRankUltraproductsPartII's G2 for almost all i). If one of them
     keeps "every C_i", (b) keeps it too, and still drops the size of I.
   - *Why.* The filed statement is already "for every rank ultraproduct"; only the size of I and "every i" remain from
     the source's chosen object. The collection applies (3.1) to an ultrapower (filed §6), and consumers compare
     several rank ultraproducts (FunctorsOnRankUltraproducts' brief, G1).
3. **Simultaneous correction (filed (4.6); item 4.6; headline; T1).** Let C be abelian with a strict symmetric tensor
   product, a rectangle structure with FlatRects, a strict length with ProductLength, and catalytic. Let K be finite,
   and for k ∈ K let X_k be objects, U_k, V_k ≤ M(X_k) with len U_k + len V_k = rk X_k, f_k : X_k → X_k, and δ a real
   with every (f_k; U_k, V_k) δ-adequate on X_k. Then there is an object W with rk W > 0 such that for every k some
   g : X_k ⊗ W → X_k ⊗ W has len g ≤ δ·rk(X_k ⊗ W) and gain(f_k ⊗ id_W + g; U_k·M(W), V_k·M(W)) = len(U_k·M(W)); by
   (4.1) this says that U_k·M(W) and the preimage of V_k·M(W) under f_k ⊗ id_W + g are complementary in X_k ⊗ W.
   - **Splitting after tensoring (filed (4.5); item 4.5; T1)**, with **G2**: for objects X_k and cuts U_k ≤ M(X_k), k
     in a finite set, there is W with rk W > 0 such that every X_k ⊗ W has a projector onto U_k·M(W). As filed it
     assumes (4.4)'s hypotheses ([abelian], [FlatRects]) and [ranked]. G2: [subobjects] suffices, with neither
     [quotients] nor [FlatRects]. Route: apply (4.3) to a_k = i_(U_k) and b_k = id_(sub(U_k)), both of length len U_k
     (AbelianCategoriesWithLength §4(b)(vi)); then im(a_k ⊗ id_W) = U_k·M(W) (TensorAbelianEnvelopes 2.2) and
     ker(b_k ⊗ id_W) = 0; (2.2) and (4.1) give U_k·M(W) ∩ ker f = 0 and U_k·M(W) + ker f = M(X_k ⊗ W); take the projector
     along ker f (graph criterion, AbelianCategoriesWithLength §3(c)).
4. **Fees and the statement of the theorem on compatible projectors of small fee (filed (5.2), (5.3), (5.5); items 5.2,
   5.3, 5.5; headline; definitions T1).** For a finite set I, a real b and C with a tensor product and a length, a fee
   for (C, I) with bound b is a real function d_P(x) of a pack P on (I, I) and a family x of arrows indexed by I × I,
   satisfying the nine laws (F1)–(F9) of filed (5.2) on live packs and automorphism arrays. A family p is ε-light on P
   when every row mask and every column mask of the signs of the p_ij has fee at most ε (5.3). The proposition 5.5 is:
   for every ε > 0 there is δ > 0 such that for every m ∈ ℕ there is b > 0 such that, for every C that is abelian with
   [Tensor], [Rectangle], [Biexact], a strict length, [ProductLength], [Catalytic] and [Halves], every nonempty finite
   set I, every fee d for (C, I) with bound b, every live pack P and all arrays U ≤ V on P approximable at (m, δ), there
   are a live pack Q and families p, q with p_ij a projector on (P·Q)_ij onto U^Q_ij, q_ij one onto V^Q_ij,
   p_ij∘q_ij = p_ij for all i, j, and p and q ε-light on P·Q. It is stated here; its proof is the headline (6.8) of
   RecordingOnMatchedPairsPartII (C2).

Supporting definitions of Layer 1 (packs, arrays, crosses, simple and approximable arrays, links, amplification,
doubling, table rings) carry T1 and are not final targets; their laws (1.4)–(1.9) are T1 with the filed routes.

## Suppliers

All are earlier in the merge order than this roadmap must be; none cites it. The worker places this roadmap after all
of them (the board-only ones are not in the merge order yet).

- **AbelianCategoriesWithLength** (board design #46901, blocked): §1(a), (c), §2(c), (f), §3(a), (c), §4(a), (b)(i)–(iii),
  (v), (vi), (d), (e), (f), and the total composition and addition of §1. Checked against its filed text.
- **AbelianCategoriesWithLengthPartIV** (board design #47006): 1.1(a), (b) (rules (5), (12), (13), (15), (18)), (d),
  (e), (g), (h), (j), 3.3(e), and its Conventions' total operations. Its brief (C1, N3) keeps these ids for this
  consumer.
- **TensorAbelianEnvelopes** (board design #47178): 1.1, 1.5–1.8, 1.11 (crosses), 1.14–1.16, 2.2, 2.6, 3.9, 3.10, 3.15,
  4.1–4.3. Its brief's census lists this part.
- **TensorAbelianEnvelopesPartV** (board design #47225): 4.2, the interchange m (Mathlib's `MonoidalCategory.tensorμ`).
- **TensorAbelianEnvelopesPartVI** (board design #47224): 2.1, End(X) as a ring.
- **TensorAbelianEnvelopesPartVIII** (board design #47899): 1.1–1.5, and the last clause of 1.2 (its brief's G1, the
  length of a box of a biproduct diagram; C5).
- **CoherentArithmeticCategoriesPartIV** (board design #47295): 1.1, projectors (idempotents).
- **FunctorsOnRankUltraproducts** (board design #47924): 1.4, 1.6 with (1.6)(iii), 2.1.
- **FunctorsOnRankUltraproductsPartII** (triage submitted, board pull request #47941): 1.1, 1.3 with (i), (ii), 1.4(i).
- **LengthSpacesAndPointedLimitsDictionary** (open pull request #6314; merge order 522): §1.7, countably incomplete
  ultrafilters and the function n : I → ℕ tending to infinity.
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443; merge order 7): §2.1(b), (h).
- **Mathlib** (all found in the pinned version, at the files the filing names): `CategoryTheory.MonoidalCategory.tensorμ`,
  `IsIdempotentElem`, `CategoryTheory.Limits.BinaryBicone`, `CategoryTheory.Limits.isBinaryBilimitOfTotal`,
  `CategoryTheory.Limits.Biprod.ofComponents`, `CategoryTheory.leftDistributor`, `CategoryTheory.rightDistributor`, the
  `Ring (End X)` instance of `Mathlib/CategoryTheory/Preadditive/Basic.lean`, `Pi.ring`, `Pi.evalRingHom`,
  `RingHom.range`, `Ultrafilter`, `CountableInterFilter`, `Filter.Tendsto`, `exists_nat_pow_near`,
  `exists_pow_lt_of_lt_one`, `pow_unbounded_of_one_lt`, `tendsto_natCast_atTop_atTop`, `Filter.Tendsto.const_div_atTop`,
  `le_of_tendsto_of_tendsto`, `Real.sqrt_le_iff`, `Real.le_sqrt_of_sq_le`, `Invertible`.
- **Tau Ceti**: `TauCeti.IsVonNeumannRegularCategory`, for comparison only (filed §5, Compare (v)).

Additions asked of suppliers: the filing asks none. The one statement it cites that a supplier did not file (the length
of a box of a biproduct diagram) is already TensorAbelianEnvelopesPartVIII's G1 (C5).

## Consumers

- **RecordingOnMatchedPairsPartII** (#46393, available target): cites §1(1.1)–(1.9), §2(2.1), (2.2), (2.4)–(2.6),
  §4(4.1), (4.5), (4.6), §5(5.1)–(5.5), and proves (5.5) as its (6.8). It does not use §3.
- **Later parts of the family** (records on matched pairs and their displays; the recording estimate and the selection
  of a record; not filed): the filing says the recording estimate takes (5.5) as a hypothesis, supplies a fee, and gets
  halves from linearity over ℚ (filed §6).
- **End goal named by the filing (prose only):** RankAndOrderOfVanishing (open draft pull request #7620), its short-model joint
  statement 5.4 and rank equality 6.3, through the grids and calibration of simultaneous translations (C6).
- **Comparisons only, not consumers:** ProjectionValuedMeasuresOnRankedRingsPartII §2(c) compares its projectors with
  this part's projector along a complement; ApproximateCommutationInRankedRings I–II compare their correction with (4.6).

## Sources

- **OAI26lib** (certified, author-page; openai/math at commit 25d68c0, Apache-2.0; in `sources.toml`, keyed by
  `lean/OAI/NumberTheory/BSD/RADCOM/MRP/Fee.lean`). Machine-written, unrefereed, read as text and not built. Restated
  folder `lean/OAI/NumberTheory/BSD/RADCOM/MRP`: Pack.lean, Amp.lean, PackAPI.lean, Grow.lean, Bit.lean, Table.lean
  (Layer 1); Catalytic.lean, Gain.lean (Layer 2); CatalyticUP.lean with Cat/FreeUl.lean (Layer 3); Correction.lean
  (Layer 4); Fee.lean, and Projection.lean for the closed term `projection` of (5.5) (Layer 5). Outlined only: Shear,
  SmallRank, RightCost, Match, Kernel (Part II's). Every filed line range was checked against the file at that commit
  (report, "Library locators"); none has a sorry, an admit or an axiom.
- **OAI26RHE** (M3; certified, author-page; same repository and commit): compared only. Theorem 5.65 (p. 536);
  Definition 7.13 (p. 722); Theorem 7.16 and Proposition 7.17 (p. 723), with the paragraphs of the proof of 7.17:
  Enlargements (p. 723), Automorphisms with small support and the bound (7.6) (p. 724), Shears (p. 724), Inner inverses
  (p. 725), Projections and records (pp. 726–727); Definition 7.18 (p. 724). Printed page numbers equal the page
  positions of the file.
- Mathlib and Tau Ceti as under Suppliers. No other paper or book is cited, and none is needed: every route is written
  out in the filing.
- No text is missing; `needs-references.toml` is not written.

## Risks

- **R1 (the suppliers are designs not yet written).** Nine of the eleven suppliers are board designs or a submitted
  triage, blocked or waiting, with no README. Their ids are the ones their briefs fix (C4), and each brief lists this
  part as a consumer, but every citation must be re-checked when their designs land; the design job may have to wait
  for them.
- **R2 (no pinned base for the acceptance test).** Neither library has categories with cuts, strict tensor products on
  them, rectangles or rank ultraproducts. `Suggested.lean` restates minimal definitions that must agree with the
  suppliers' acceptance tests (C9); (3.1) may have to stay in the README if the presentation and the tensor product of
  a rank ultraproduct are not stated there.
- **R3 (the statement and its proof live in two parts).** The proposition 5.5 is stated here and proved in
  RecordingOnMatchedPairsPartII. The two designs must agree on its exact form (C2); a mismatch leaves 5.5 unproved.
- **R4 (G1 depends on the suppliers' generality).** G1 needs FunctorsOnRankUltraproducts and
  FunctorsOnRankUltraproductsPartII to state their items for every presentation and for almost all i. If they keep the
  chosen object or "every C_i", G1 shrinks as said in target 2(b).
- **R5 (machine-written sources).** The restated Lean and M3 are machine-written and unrefereed. Every route that this
  part marks T1 is written out in the filing and was checked by hand (report, "Check of the filed mathematics"); M3 is
  compared only.
