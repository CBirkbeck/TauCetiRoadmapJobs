Verdict: part-ii
Name: CoherentArithmeticCategoriesPartIV
Base: CoherentArithmeticCategories
Owner: none

# Coherent arithmetic categories, Part IV: charts — degrees on cuts given frame by frame over an additive category with cuts, the calculus of rational, integral and tight arrows, slices, stable finite sums and products — and the echelon retraction of the cuts of a finite biproduct onto the homogeneous cuts

## Scope

The roadmap is **"CoherentArithmeticCategories, Part IV: charts and the echelon retraction"**. It is Part IV
of a five-part family:
- Part I (CoherentArithmeticCategories, board target #45712, claimed, no triage file yet) gives the
  definition, the arithmetic of rank and degree and strictification;
- Part II (#45713) is triaged (`part-ii`, brief committed on the board);
- Parts III and V (#45714, #45716) are open targets: forms and lines of bundles, and the envelope of a chart.

The filed text (`packages/CoherentArithmeticCategoriesPartIV/filed.md`) is the specification. The report
(`reports/TARGET-CoherentArithmeticCategoriesPartIV.md`) records the searches, the supplier contracts and the
check of the filed mathematics.

**Why `part-ii`.** The filing is "Part IV of the roadmap CoherentArithmeticCategories". The board convention for
the later parts of a filed family is `part-ii` on the family's Part I (CoherentArithmeticCategoriesPartII,
TensorAbelianEnvelopes Parts II–VII, AbelianCategoriesWithLength Parts II–IV). It goes in the family's direction:
Part V realizes a lawful monoidal chart of this part by a strict coherent arithmetic category of Part I. As filed,
**no statement takes anything from Parts I–III**. The design cites none of them on a *Needs:* line, and the
dependency is on the suppliers below only.

**Not a duplicate.** Searches covered main, the open roadmap pull requests, the board's targets and designs, and
the pinned Mathlib and Tau Ceti (report, "Searches"). None of them states any of these:
- a family of degrees on the cuts of an additive category with cuts, indexed by frames with a sum;
- rationality, poles, integrality or tightness of arrows read from the degree of their graph;
- pinches along projectors, or a retraction of the cuts of a finite biproduct onto the homogeneous cuts.

The nearest objects are other objects, and each is a comparison only:
- the reduced row echelon form, with its pivots (Mathlib `Matrix.IsReducedRowEchelon`; Tau Ceti
  `Module.Basis.flagPivots`, `Module.Basis.flagEchelon`; SchubertGeometry §1.3; ClassicalArithmeticCompletion
  §3.19). That is a basis of U itself; the echelon here replaces U by another, homogeneous cut;
- homogeneous submodules for a direct sum decomposition (Mathlib `Submodule.IsHomogeneous`);
- invariant submodules of an endomorphism (Mathlib `Module.End.invtSubmodule`);
- degrees along a linear map of Hermitian bundles, slopes of tensor products and orthogonal idempotents
  (SlopesOfHermitianVectorBundles §§1.4, 1.7, 2.6, inside RiemannHypothesisForDirichletLFunctions on main);
- the rank pseudometric and maps that keep the valuation (ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2).

**Not a merge.** No open target or design plans this theory:
- CoherentArithmeticCategoriesPartV (#45716) is the main consumer. It cites this part's filed § letters (Consumers)
  and restates none of it.
- RecordingOnMatchedPairs (#46392) and RecordingOnMatchedPairsPartII (#46393) take only the projectors of filed §1.
- TensorAbelianEnvelopesPartVII (#47239, design) owns stacks (its 2.1) and supplies them. Its brief already names
  this part as a consumer.
- TensorCompatibleDegreeExtensions (#46285) is a different structure. Its carpets attach abstract rank lattices to
  the objects of a monoidal category, with one degree per object. Its (2.9) and (3.9) carry a parallel notion of
  integrality by the degree of a graph (C10). The overlap is in area, not in objects.
- TensorAbelianEnvelopesPartVIII (#46113, available) files, among known facts on finite biproducts, two box
  clauses that filed §1(a) also states (C9) and the tensor product of stacks that §5(f) uses (C11). It plans other
  objects.
- SlopeLawsAndMaximisersPartII (#47117) supplies degrees and degree laws on one lattice. This part puts many of them
  on the objects of one category.

**What this part owns.** Four layers, each named by its mathematics. The order is forced:
- filed §1 uses no degree;
- §2 defines what §3 computes with;
- §4 uses §§2–3;
- §5 uses §§1–4 (§5(b) uses §1 and §5(a); §5(f), last clause, uses §4).

The layers:
- **Layer 1, homogeneous cuts of a finite biproduct and the echelon retraction.** Item 1.1 (filed §1) and the
  general form 1.6 (G1) for pairwise commuting projectors.
- **Layer 2, charts and the calculus of their arrows.**
  - Item 2.2 (filed §2): shells, shapes, charts, rational, integral and tight arrows, isometries and matches, the
    ten laws, fullness, closedness, products and monoidal charts, shapes of frames, constructions from shapes,
    degrees on a slice.
  - Item 2.3 (filed §3): separation, poles, the fundamental inequality, tightness, composition, the additive
    structure, and post- and precomposition.
- **Layer 3, slices.** Item 3.4 (filed §4): sliced frames, arrows under arrows, one host, certifying and building
  sliced frames.
- **Layer 4, stable finite sums, boxes and products.** Item 4.5 (filed §5): integral projectors, the echelon raises
  the degree, boxes, maps of stable stacks, existence of totals, products. Also the general form 4.7 (G2) for
  commuting integral projectors.

**Boundaries.** These are owned elsewhere and imported by name and item, never restated (C2 gives the
translations):
- AbelianCategoriesWithLength: categories with cuts, the lattice of cuts, images and preimages, matrices and boxes,
  the graph criterion, factorisation, charges, lengths, rel and rd (§§1–4).
- AbelianCategoriesWithLengthPartII: kernels and images of the factors (its 1.1(i)).
- SlopeLawsAndMaximisersPartII: degrees, degree laws, normalised closed degrees and slope laws (1.1(a), 1.1(b),
  3.5(a)).
- TensorAbelianEnvelopes: the tensor product, Biexact, rectangle structures, crosses, distributivity arrows, the
  first rules and the kernel of a tensor product (1.1, 1.5, 1.6, 1.11, 1.13, 2.1, 2.2, 3.12).
- TensorAbelianEnvelopesPartIII: slices (subquotient presentations) and their calculus, the exchange τ, the
  associativity α of sums and the shear (1.1, 1.2, 1.4–1.6, 1.10, 2.1–2.3, 2.7–2.12, 2.17, 3.4–3.6, 3.8, 4.5, 4.6).
- TensorAbelianEnvelopesPartV: the chosen subobject of the least cut is a zero object (1.3).
- TensorAbelianEnvelopesPartVII: stacks with their boxes, lifts, descents, matrix and diagonal arrows, and
  comparisons (2.1).
- ContinuousRankLatticesAndFiltrationsPartIII: relative rank and rank pseudometric (§2.1, §2.2(h)).
- Not in this part, as filed: the free extension of a chart to subquotients and the envelope of a chart (Part V);
  everything of Parts I–III.

### Constraints for the design

- **C1, ids.** Consumers cite the filed § letters (Consumers). So the minor id of each filed item is its filed §
  number, and its clause letters stay unchanged:

  | filed | item | layer |
  |---|---|---|
  | §1, with its Definitions paragraph, (a)–(e) | 1.1 | 1 |
  | §2(a)–(k) | 2.2 | 2 |
  | §3(a)–(g) | 2.3 | 2 |
  | §4(a)–(d), with (d)(i)–(x) | 3.4 | 3 |
  | §5(a)–(f), with the named bullets of (d) | 4.5 | 4 |

  - Labels inside items stay as filed: (L1)–(L10) in 2.2(e) and (B1)–(B4) in 2.2(h). "Filed §n(x)" is read as
    "item k.n(x)" by the table. The README says this once.
  - New items take the next free minor numbers: **1.6** = G1, **4.7** = G2. No filed item is renumbered, merged
    or split.
- **C2, citing suppliers.** Translate the filed forms:

  | filed | write |
  |---|---|
  | AbelianCategoriesWithLength Part I §n(x) | AbelianCategoriesWithLength §n(x) (re-check against the ids its design gives the § letters) |
  | AbelianCategoriesWithLength Part II §3, closing clause | AbelianCategoriesWithLengthPartII 1.1(i) (that brief's C3 moves the remark there) |
  | SlopeLawsAndMaximisers Part II §1(a), (b), §5(a) | SlopeLawsAndMaximisersPartII 1.1(a), 1.1(b), 3.5(a) |
  | TensorAbelianEnvelopes Part I §k(k.m) | TensorAbelianEnvelopes k.m |
  | TensorAbelianEnvelopes Part III §k(k.m) | TensorAbelianEnvelopesPartIII k.m |
  | TensorAbelianEnvelopes Part V §1(1.3) | TensorAbelianEnvelopesPartV 1.3 |
  | TensorAbelianEnvelopes Part VII §2(2.1) | TensorAbelianEnvelopesPartVII 2.1 |
  | ContinuousRankLatticesAndFiltrationsPartIII §2.1, §2.2(h) | unchanged, signed |

  - ContinuousRankLatticesAndFiltrationsPartIII is in an open roadmap pull request (#7443) and in the merge order
    (position 7). Its citations keep the section sign.
  - The other seven suppliers are board designs only: not on main, not in an open roadmap pull request, not in
    the merge order. While that lasts, their citations on *Needs:* lines and in Dependencies paragraphs take the
    bare form, with the full name before each id ("TensorAbelianEnvelopesPartIII 2.7; TensorAbelianEnvelopesPartIII
    2.8"). Prose keeps §.
  - Before each round, check the open pull requests and sign each supplier that has opened one. The unknown set
    is per name.
  - A Conventions bullet that describes this form must not contain the *Needs:* marker followed by signed
    examples of these names.
  - Never put a roadmap name before a comma and a locator word ("Part", "Theorem", "p.", "items", "tables").
    "AbelianCategoriesWithLength Part II §3" written literally would point into Part I.
- **C3, direction of supply.** Three filed pointers go forward inside this part. They stay prose, never on a
  *Needs:* line:
  - the Compare of filed §1 names "§3(a)" (item 2.3(a));
  - filed §3(f) says "(an equality, §5(d))" (item 4.5(d));
  - the Compare of filed §2 says "§5(f) deduces the degree of a cell" (item 4.5(f)).

  More rules:
  - 1.1 never cites 1.6, and 4.5(b) never cites 4.7. The general items cite the filed ones, never the reverse.
  - Part I's filed prose points to this part's §2(g) (closed charts). That is Part I's matter.
  - The comparisons are prose only: SlopesOfHermitianVectorBundles §§1.4, 1.7, 2.6, SchubertGeometry §1.3,
    TensorCompatibleDegreeExtensions (2.9), and the Mathlib and Tau Ceti echelon forms. So is the end goal
    RankAndOrderOfVanishing named in Why.
- **C4, terminology.** The README says each of these once.
  - The filed "gap" is AbelianCategoriesWithLength's relative rank rel (its §4(a); ContinuousRankLatticesAndFiltrationsPartIII
    §2.1), and "d₁" is the rank distance rd. Use rel and rd, and mention gap and d₁ once.
  - "Slice" is TensorAbelianEnvelopesPartIII's subquotient presentation (that brief: "later parts say slice").
  - "Stack" is TensorAbelianEnvelopesPartVII's finite biproduct with its structure arrows, not a sheaf-theoretic
    stack.
  - "Chart", "frame", "shell" are this part's words. A chart is not a manifold chart (Mathlib `ChartedSpace`). A
    frame is an element of the shell's index set, not a basis and not an order-theoretic frame.
  - "Integral", "rational", "tight" are properties of arrows between frames, not ring-theoretic notions.
  - "Box" has two senses: the direct sum U ⊞ V of cuts, and "boxed by a product" ((B1)–(B4)).
  - "Echelon" is the retraction of 1.1, not a row echelon form.
  - "Homogeneous" is filed §1's notion. Mathlib's `Submodule.IsHomogeneous` is its module form.
  - "Projector" is an idempotent endomorphism (Mathlib `IsIdempotentElem` in the endomorphism ring, in the setting
    of C5).
  - "Degree law", "normalised closed degree" and "slope law" are SlopeLawsAndMaximisersPartII's.
  - "Length" is AbelianCategoriesWithLength's real length.
  - Lean names of the roadmap avoid the source library's names (`Shell`, `Shapes`, `Chart`, `Law`, `Full`, `Boxed`,
    `Monoidal`, `Corr`, `Match`, `Rational`, `Integral`, `Tight`, `Isom`, `Stable`, `Split`, `pinch`, `echelon`,
    `proj`, `Sliced`). They also avoid TensorAbelianEnvelopesPartVII's `Stack` and Mathlib's `IsHomogeneous`.
- **C5, setting and encodings.**
  - The category with cuts and its formal setting are AbelianCategoriesWithLength's (its brief's C1: a Mathlib
    category with `Preadditive`, a zero object and binary biproducts, with a faithful additive functor to
    `AddCommGrpCat`). The filed "the Lean's composition is total, and every hypothesis on ends is the matching of
    ends" then becomes typing. The README says once that those hypotheses are absorbed into the types.
  - Stacks are TensorAbelianEnvelopesPartVII 2.1. Under that setting a stack is a Mathlib `CategoryTheory.Limits.Bicone`
    whose structure arrows sum to the identity (`CategoryTheory.Limits.isBilimitOfTotal`,
    `CategoryTheory.Limits.biproduct.total`).
  - Degrees follow SlopeLawsAndMaximisersPartII's encoding (its C7: a function to `WithBot ℝ`, regular meaning
    finite). The filed pair form translates as follows. Reg_A(X) means c_A(X) ≠ ⊥, and deg_A(X) is the real value.
    "Agreement of the degrees, regularity included" (2.2(c)) is equality.
  - pole(f) is "defined for every f" (2.2(d)) in the Lean. The design says how it is read off a non-regular graph
    (for instance with the real part, ⊥ read as 0) and that no statement depends on that value: every statement
    on poles assumes f rational.
  - Frames form a type in any universe. The Lean's `Type 1` is a Lean note.
  - The strict forms (η(A + B) = η(A) ⊞ η(B), η(A ⊠ B) = η(A) ⊗ η(B), η(I) = 1, strict shapes) are equalities of
    objects, as filed. Keep them, and do not re-encode them up to isomorphism; Part V relies on them.
  - The echelon is defined along a list of indices. The Lean takes one fixed order (`Finset.univ.toList` through
    `Fintype.ofFinite`). Define the echelon along an explicit enumeration, state 1.1 for the fixed one as filed,
    and record in 1.6 that every list in which each index occurs gives the same theorems (G1). The result depends
    on the order (Check below).
  - total(O, t, a) and amp(A, t) (2.2(j)) are definitions by choice with a fallback, not sorry'd data.
- **C6, the acceptance test.**
  - `Suggested.lean` states the headlines with `sorry`: 1.1(c) and 1.1(d) (the charge clause and the rd clause),
    2.3(c) (the fundamental inequality), 2.3(e) (subadditivity of poles under composition, and integral arrows
    closed under composition) and 4.5(b) (the echelon of a regular cut of a stable total is regular and has at least
    its degree). Recommended as well: 1.6 and 4.7.
  - Neither library has these definitions. Restate, with identical bodies, those of the suppliers' `Suggested.lean`
    files once they exist (AbelianCategoriesWithLength: categories with cuts, cuts, images, charges, len, rel, rd;
    TensorAbelianEnvelopesPartVII: stacks; SlopeLawsAndMaximisersPartII: degrees and degree laws). Until then use
    the encodings of C5.
  - Shell, chart, the laws (L1)–(L10), rational, pole, integral, pinch and echelon are defined here, as filed.
  - Import only the needed Mathlib and Tau Ceti modules. No sorry'd data and no `set_option`.
- **C7, Source lines.** The filed Source lines give OAI26lib line ranges. They were checked at commit 25d68c0 and
  agree with the files (report). The README cites file and declaration names instead, unbackticked, never
  `line N`. For example:
  - Cat/Stack/Echelon.lean (pinch_mono, charge_pinch, pinch_preserves, split_echelon, charge_echelon, gap_echelon,
    d1_echelon, echelon_preserves);
  - Cat/Stack/Split.lean (Split, split_iff_box, split_iff_project, Split.le_iff);
  - C09/Chart/Basic.lean (separate_left, separate_right, pole_nonneg, deg_le, tight_of_le);
  - C09/Chart/Graph.lean (pole_comp, pole_pair, pole_copair);
  - C09/Chart/Additive.lean (Rational.pole_inv, tight_section, tight_retraction, shear, Law.integral_of_shear);
  - C09/Chart/Stack.lean (deg_pinch, le_pinch, tight_proj, le_echelon, deg_box, pole_diag);
  - C09/Chart/Box.lean (pole_mul_id, cell, defect).
- **C8, Checks and comparisons.** The filing has Compare paragraphs and no Checks. The design keeps each Compare to
  one line citing M3 by definition or proposition number with its printed page (Sources). It adds at least these
  Checks, both verified here:
  - *The echelon depends on the order.* In K ⊕ K with its two projections, the diagonal line Δ is pinched along
    e₁ first to K ⊕ 0 (Δ ∩ ker e₁ = 0, e₁(Δ) = K ⊕ 0; the second pinch fixes it), and along e₂ first to 0 ⊕ K. Both
    are homogeneous of dimension 1 = dim Δ, as 1.1(c), (d) say.
  - *The module form* of the filed Compare (written here, by induction on k): for modules pinched in the order
    i₁, …, i_n, the echelon of U is Σ_k e_(i_k)(U ∩ F_(k−1)), F_k being the sum of the summands after the k-th.
    The design writes its route. The example above is its case n = 2.
- **C9, two box clauses shared with TensorAbelianEnvelopesPartVIII.**
  - Filed §1(a) states pr_j(box U) = U_j and, for U ≤ M(T) and a box V, U ≤ V iff pr_i(U) ≤ pr_i(V) for all i.
    TensorAbelianEnvelopesPartVIII §4(b) (#46113, available, not triaged) files the same two facts.
  - 1.1(a) keeps its statements: the homogeneity clauses are this part's, and the consumers cite 1.1(a).
  - If TensorAbelianEnvelopesPartVIII is earlier in the merge order when the design runs, its §4(b) is cited for
    those two facts in the route of 1.1(a). Otherwise they are proved here, and the report of this job flags the
    overlap for that part's triage.
- **C10, a parallel notion on the board.** TensorCompatibleDegreeExtensions (2.9) calls an arrow of a carpet
  integral when its graph is regular with degree at least the total degree of the source. Here integrality is
  pole 0 (2.2(d)). The README may name it in one comparison line. Neither part cites the other.
- **C11, the constructions of stacks used in 4.5.** Filed §5(d), (e), (f) use stacks built from others. They are:
  - the one-term stack of an object;
  - the two-term stack of X ⊞ Y;
  - the stack of s and t over the disjoint union;
  - the termwise sum of two stacks over ι;
  - the composite over a sigma type and over ι × κ;
  - the tensor product of stacks over ι × κ, with its one-sided forms.

  TensorAbelianEnvelopesPartVII 2.1 defines stacks only (read). Its (2.2) is the canonical iterated binary sum,
  which the route of 4.5(e) may use. No supplier states these constructions as items.
  - The design defines them in 4.5, in a Definitions paragraph before (d), and checks the relations of
    TensorAbelianEnvelopesPartVII 2.1 for each in one line (written here).
  - Mathlib's forms for its biproducts are comparisons: `CategoryTheory.Limits.limitBiconeOfUnique`,
    `CategoryTheory.Limits.BinaryBicone.toBiconeIsBilimit`, `CategoryTheory.Limits.biproductBiproductIso` (an
    iterated biproduct is a biproduct over a sigma type), `CategoryTheory.leftDistributor` and
    `CategoryTheory.rightDistributor`.
  - TensorAbelianEnvelopesPartVIII §4(e) (#46113) files the tensor product over ι × κ. As in C9, cite it if that
    part is earlier in the merge order when the design runs.

## Final targets

G is an additive category with cuts (AbelianCategoriesWithLength §1(a)), not assumed abelian. Classes ([abelian],
[subobjects], [length], [Tensor], [Rectangle], [Biexact]) are assumed only where named. s is a stack over a finite
index type ι (TensorAbelianEnvelopesPartVII 2.1) with parts X_i, total T, arrows inc_i, pr_i, and projections
e_i = inc_i∘pr_i. c is a chart with real values on a shell S over G. Statuses are as filed: T1 means the written
route is complete, and T2 means the statement is exact with the Lean's steps listed. Every filed statement restates
a declaration with a closed term of OAI26lib (no sorry, no axiom; report).

1. **Item 1.1, homogeneous cuts and the echelon retraction** (filed §1; Cat/Stack/Split.lean, EchelonDefs.lean,
   Echelon.lean). Definitions:
   - U is homogeneous if U = box(i ↦ pr_i(U)).
   - A projector is an arrow p : X → X with p∘p = p.
   - pinch_p(U) = (U ∩ ker p) + p(U).
   - The echelon of U pinches once along each e_i, in the fixed order.

   Claims:
   - (a) Homogeneous cuts are the boxes. For U ≤ M(T), U is homogeneous iff e_i(U) ≤ U for every i. Homogeneous
     cuts are closed under ∩ and + and contain 0 and M(T). A homogeneous V lies above U ≤ M(T) iff
     pr_i(U) ≤ pr_i(V) for every i. Homogeneity is kept by reindexing, by images under inc_i, and by images and
     preimages along diagonal arrows.
   - (b) pinch_p is monotone and lands below M(X). It fixes every U ≤ M(X) with p(U) ≤ U, and p(pinch_p U) = p(U).
     It keeps every charge on cuts below M(X) (so len, under [length]). It is transported along f with
     f∘p = q′∘f.
   - (c) **Theorem (echelon retraction).** The e_i are pairwise orthogonal commuting projectors. The echelon is a
     monotone retraction of the cuts below M(T) onto the homogeneous cuts. Headline.
   - (d) **Theorem.** For U ≤ M(T), q(echelon U) = q(U) for every charge q. Under [length]:
     rel(echelon U, echelon V) ≤ rel(U, V) for U ≤ M(T) and any cut V, and rd(echelon U, echelon V) ≤ rd(U, V) for
     U, V ≤ M(T). The rd clause is ContinuousRankLatticesAndFiltrationsPartIII §2.2(h) for the monotone,
     len-preserving echelon. Headline.
   - (e) Transport along f : T → T_t with f∘e_i = e_i^t∘f, and its relational form.

   T1. Checks: C8.
2. **Item 1.6 (G1), pinching along commuting projectors** (written here). Let p_1, …, p_n be a list (repetitions
   allowed) of pairwise commuting projectors on an object X, and π = pinch_(p_n)∘⋯∘pinch_(p_1). Then:
   - π is monotone, and π(U) ≤ M(X) for every cut U.
   - For U ≤ M(X): q(πU) = q(U) for every charge q, and p_k(πU) ≤ πU for every k.
   - π fixes every U ≤ M(X) with p_k(U) ≤ U for all k. These invariant cuts are closed under ∩ and + (p(U ∩ V) ≤
     p(U) ∩ p(V), and p(U + V) = p(U) + p(V) by AbelianCategoriesWithLength §2(c)). So π is a monotone,
     charge-preserving retraction of the cuts below M(X) onto the cuts invariant under every p_k.
   - Under [length]: rel(πU, πV) ≤ rel(U, V) for U ≤ M(X) and any cut V, and rd(πU, πV) ≤ rd(U, V) for U, V ≤ M(X).
   - Transport: for pairwise commuting projectors q_1, …, q_n on Y and f : X → Y with f∘p_k = q_k∘f for all k,
     f(U) ≤ V implies f(π_p U) ≤ π_q V.
   - Consequently 1.1(c)–(e) hold for the echelon taken along any list of indices in which every index occurs. The
     e_i commute by 1.1(c), and a cut below M(T) invariant under every e_i is homogeneous by 1.1(a).

   Route: as filed for 1.1(b)–(e). The homogeneity step of filed §1(c) uses only 1.1(b) and the commutation of the
   projectors, never their orthogonality nor Σ e_i = id; those enter only through 1.1(a). In modules the
   invariant cuts are the meet of the `Module.End.invtSubmodule` (p_k) (Mathlib), a comparison. T1.
3. **Item 2.2, shells, charts and their laws** (filed §2; C09/Chart/Defs.lean, Shapes.lean, Pressure/SlicedDefs.lean).
   Definitions, as filed:
   - (a) shell: frames F, valid frames, η : F → Ob G, a sum + with η(A + B) = η(A) ⊞ η(B);
   - (b) shapes sub, quot, move;
   - (c) chart: a degree c_A on the cuts of G for each frame, with d(A) = deg_A(M(η A)), compared by agreement and
     mapped along φ : V → W;
   - (d) rational, pole(f) = d(A) − deg_(A+B)(Γ_f), integral, tight, isometry, correspondence, match;
   - (e) lawful: (L1)–(L10). (L4) is SlopeLawsAndMaximisersPartII 1.1(b), and τ, α are TensorAbelianEnvelopesPartIII
     4.5;
   - (f) full for shapes [abelian];
   - (g) closed [length], with the slope law of SlopeLawsAndMaximisersPartII 3.5(a);
   - (h) products, boxed charts (B1)–(B4) and monoidal charts;
   - (i) OK, sliced, stable stacks;
   - (j) strict shapes, domain, range, slice frame, total and amp;
   - (k) the slice degree D_s. "D_s is sliced from D along s" is T1.
4. **Item 2.3, rational, integral and tight arrows** (filed §3; C09/Chart/Basic.lean, Graph.lean, Additive.lean,
   Tight.lean). c is lawful.
   - (a) Separation: deg_(A+B)(X) ≤ deg_A(in₁⁻¹X) + deg_B(pr₂X), and its mirror, with all four cuts regular;
     d(A + B) = d(A) + d(B).
   - (b) pole(f) ≥ 0 for rational f, with integral ⇔ pole ≤ 0 ⇔ deg_(A+B)(Γ_f) = d(A). Images, preimages, kernel
     and image of a rational arrow at regular cuts are regular.
   - (c) **Fundamental inequality.** For f rational from A to B, X regular for A and Y regular for B:
     deg_A(X) + deg_B(Y) − pole(f) ≤ deg_A(X ∩ f⁻¹Y) + deg_B(f(X) + Y). Its special cases are as filed. Headline.
   - (d) Tightness tests, the degree formulas along tight arrows, regularity along rational arrows, isometries and
     correspondences.
   - (e) **Composition, pairs, copairs.** pole(g∘f) ≤ pole(f) + pole(g), and likewise for (f, g) and [f, g].
     Integral arrows are closed under all three. Headline. T2.
   - (f) The additive structure:
     - inverses, with pole(f⁻¹) = pole(f) + d(B) − d(A);
     - zero arrows, in_i and pr_i, τ and α;
     - sections and retractions;
     - sums, negatives and differences;
     - f ⊞ g;
     - the shear of an integral f is an isometry, and its converse.
   - (g) Post- and precomposition with rational monos and epis and with tight ones; changes of frame along
     isometric identities.

   T1, except (e), which is T2.
5. **Item 3.4, slices** (filed §4; C09/Chart/Slice.lean). c is lawful.
   - (a) What "A is sliced to B along s" gives: ends and validity; transfer of regularity along pull_s and push_s;
     deg_A(pull_s X) = deg_A(lo s) + deg_B(X), and d(B) = deg_A(hi s) − deg_A(lo s). So c_B is sliced from c_A in the
     sense of 2.2(k). Also changes of frame and sums.
   - (b) Arrows under arrows: rationality with pole(g) ≤ pole(f), integrality, and the criterion for tightness (the
     fundamental inequality of 2.3(c) is an equality at X = hi s, Y = lo t).
   - (c) One host.
   - (d)(i)–(x) certify and build sliced frames: (v) under [abelian], (vi)–(x) for a full chart.

   (a)–(c) T1; (d) T2.
6. **Item 4.5, stable stacks, boxes and products** (filed §5; C09/Chart/Stack.lean, StackMaps.lean, Box.lean).
   c is lawful.
   - (a) Integral projectors p on η(A):
     - degrees add across im p and ker p;
     - pinch_p(X) is regular with deg_A(pinch_p X) = deg_A(X ∩ ker p) + deg_A(pX) ≥ deg_A(X);
     - p is tight;
     - finite additivity along integral projectors.
   - (b) **Theorem (the echelon raises the degree).** Let s be stable from (a_i) to A. The e_i are integral from A
     to A. The box of regular cuts is regular, and conversely. For X regular for A, the echelon of X is regular and
     deg_A(X) ≤ deg_A(echelon X). Headline (the filing's leading statement beside 1.1).
   - (c) deg_A(box U) = Σ_i deg_(a_i)(U_i) and d(A) = Σ_i d(a_i); inc_i and pr_i are tight.
   - (d) Maps of stable stacks: sums; components; diagonals with pole(diag f) = Σ_i pole(f_i); stable stacks under
     reindexing, sums and composition; change and uniqueness.
   - (e) [abelian], c full: s is stable from (a_i) to total(O, s, a), and from the constant family to amp(A, s).
   - (f) [Tensor], [Rectangle], [length], c, c′, e boxed:
     - d(A ⊠ B) = d(A)·rk η(B) + rk η(A)·d(B), pole(f ⊗ id) = pole(f)·rk η(B), and the bound for f ⊗ g;
     - δ and δ′ are isometries;
     - the cell formula;
     - stability of product stacks;
     - with [subobjects], [Biexact]: the defect formula, products of tight arrows are tight, and products of slices.

   (a)–(c) T1; (d)–(f) T2.
7. **Item 4.7 (G2), pinching a regular cut along commuting integral projectors** (written here). c is lawful and
   A valid. Let p_1, …, p_n be pairwise commuting projectors on η(A), each integral from A to A, with π as in 1.6.
   - For X regular for A, π(X) is regular, deg_A(X) ≤ deg_A(πX), and p_k(πX) ≤ πX for every k.
   - π fixes each regular X invariant under every p_k.
   - So π is a monotone retraction of the regular cuts of A onto the regular cuts invariant under every p_k, and it
     does not decrease the degree.
   - The echelon clause of 4.5(b) is the case p_k = e_(i_k), for any list of indices in which each index occurs.
     The e_i are integral by 4.5(b)'s first clause.

   Route: induction along the list, with 4.5(a) at each pinch (regularity, and the degree does not decrease) and 1.6
   for invariance and fixed points. T1.

## Suppliers

The filing asks no supplier for an addition. Each cited statement was read where it stands, and all agree with the
filed citations (report, "Supplier contracts").

- **AbelianCategoriesWithLength** (board design #46901). It is cited for:
  - §1(a), (c), (d): categories with cuts, [subobjects] and [abelian], the lattice of all cuts and its modularity;
  - §2: images and preimages, in particular §2(c), images of finite sums;
  - §3(a)–(d): matrices, boxes U ⊞ V, the graph criterion Γ_f = im(id, f), factorisation through a mono or an epi;
  - §4(a): charges with rank–nullity along every arrow, and rel;
  - §4(d): lengths, rk, rd.
- **AbelianCategoriesWithLengthPartII** (board design #46900). Its 1.1(i) (filed §3, closing clause) gives the
  kernels and images of the factors. Cited in 2.2(j) and 3.4(d)(vi) only.
- **SlopeLawsAndMaximisersPartII** (board design #47117):
  - 1.1(a): degrees, regular elements;
  - 1.1(b): degree laws and normalised closed degrees;
  - 3.5(a): the slope law of a degree.

  Its C7 fixes the encoding (C5). It names this part as the user of the pair form.
- **TensorAbelianEnvelopes** (board design #47178):
  - 1.1: the strict symmetric tensor product;
  - 1.5: Biexact;
  - 1.6: rectangle structures;
  - 1.11: crosses U ◇ V;
  - 1.13: the distributivity arrows δ, δ′;
  - 2.1, 2.2: distributivity and the first rules, among them im(f ⊗ g) = im f·im g;
  - 3.12: ker(f ⊗ g) = ker f·M(Y) + M(X)·ker g.
- **TensorAbelianEnvelopesPartIII** (board design #47197):
  - 1.1, 1.2, 1.4–1.6, 1.10: slices, pull, push, lo, hi, standard slices;
  - 2.1–2.3, 2.7–2.12, 2.17: arrows under arrows, the same subquotient, flattening, images and kernels, sums of
    slices;
  - 3.4–3.6, 3.8: changing one object, tensor products of slices;
  - 4.5: τ and α;
  - 4.6: the shear sh_f.

  Its brief lists these ids for this part, except 1.5 (lo s ≤ pull_s(V) ≤ hi s, pull_s(M(Q_s)) = hi s). Filed §4(a)
  uses 1.5 for d(B), and the filing cites it in "(1.4)–(1.6)".
- **TensorAbelianEnvelopesPartV** (board design #47225). Its 1.3 gives the zero object at the least cut, for 4.5(e).
  Its brief places it before this part.
- **TensorAbelianEnvelopesPartVII** (board design #47239). Its 2.1 gives stacks, boxes, lifts, descents, diagonal
  and matrix arrows and comparisons. Its 2.2, the canonical iterated binary sum, may serve the route of 4.5(e). Its
  brief lists this part as a consumer of 2.1. The constructions of new stacks used in 4.5 are not among its items
  (C11).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open roadmap pull request #7443, merge order 7):
  - §2.1: relative ranks;
  - §2.2(h): a monotone map that keeps the valuation is 1-Lipschitz for rd. This gives the rd clause of 1.1(d) and
    1.6.
- **Mathlib** (pinned), cited by name:
  - `CategoryTheory.Limits.Bicone`, `CategoryTheory.Limits.isBilimitOfTotal`, `CategoryTheory.Limits.biproduct.total`,
    `CategoryTheory.Limits.biprod.braiding`, `CategoryTheory.Limits.biprod.associator`, `IsIdempotentElem`, for C5
    and the comparisons;
  - comparisons only, as filed: `CategoryTheory.Abelian.hasFiniteBiproducts`,
    `CategoryTheory.Idempotents.isIdempotentComplete_of_abelian`, `Submodule.IsHomogeneous`,
    `Matrix.IsReducedRowEchelon`;
  - comparison only, for G1: `Module.End.invtSubmodule`;
  - comparisons only, for C11: `CategoryTheory.Limits.limitBiconeOfUnique`,
    `CategoryTheory.Limits.BinaryBicone.toBiconeIsBilimit`, `CategoryTheory.Limits.biproductBiproductIso`,
    `CategoryTheory.leftDistributor`, `CategoryTheory.rightDistributor`.
- **Tau Ceti** (pinned), comparisons only:
  - `Module.Basis.flagPivots`, `Module.Basis.flagEchelon` (TauCeti/LinearAlgebra/Basis/Flag.lean);
  - `TauCeti.IsSubmodular`, for the reading of (L4) as submodularity of −deg_A on the regular cuts.
- **Main, comparisons only (prose):** SlopesOfHermitianVectorBundles §§1.4, 1.7, 2.6 (inside
  RiemannHypothesisForDirichletLFunctions) and SchubertGeometry §1.3.

Placement: after the eight suppliers above, which in turn follow their own bases (SlopeLawsAndMaximisers before
SlopeLawsAndMaximisersPartII; TensorAbelianEnvelopes before its Parts III, V and VII). This part is independent of
CoherentArithmeticCategories Parts I–III and comes before Part V and RecordingOnMatchedPairs.

## Consumers

Each board issue was read as data, and the filed ids it cites are listed (translate with C1).

- **CoherentArithmeticCategoriesPartV** (#45716):
  - §1(c), (d), in its Scope, as a headline of the family;
  - §2 (shells), §2(e) (L4), §2(f), §2(j), §2(k);
  - §3(a), (b), (c), (d), (e), (f), (g);
  - §5(f), including its last clause;
  - §§2, 3, 5 and §§2–5 on its *Needs* lines.
- **RecordingOnMatchedPairs** (#46392) and **RecordingOnMatchedPairsPartII** (#46393): §1, its Definitions
  (projectors). That is item 1.1. They build the projector along a complement themselves.
- **CoherentArithmeticCategories** (#45712): a prose pointer to §2(g) (closed charts), in its (1.8). It is upward
  from Part I and stays prose there.
- **End goal named by the filing:** RankAndOrderOfVanishing (open roadmap pull request). The route goes through
  Part V and limits of the realized categories along ultrafilters.

## Sources

Both sources are recorded in `packages/CoherentArithmeticCategoriesPartIV/sources.toml`. Both are legal (the
authors' public repository, Apache-2.0, licence class author-page), certified, at commit 25d68c0. There is no
references request.

- **OAI26RHE** (M3 of the filing): OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric
  powers*, OpenAI Math Release preprint, December 19, 2026 edition. Machine-written and not peer reviewed. The
  running heads read p. 490, p. 499 and p. 501, and the printed pages equal the page positions. Locators checked in
  its text:
  - Definition 5.6 "Pole degree" (p. 489), and the paragraph after it on tensoring by a bundle (p. 490);
  - Definition 5.7 "Product grid" (p. 490);
  - Definition 5.30 "Degrees on expressions" (pp. 499–500);
  - Definition 5.31 "Rational intervals of expressions" (p. 500);
  - Proposition 5.32 "Abelian envelope" and its proof (pp. 500–501), for these steps:
    - splitting a cut of a direct sum against the first axis;
    - nonnegativity of the pole degree;
    - composition through the triple sum;
    - additivity on direct sums;
    - the shear making the identity integral;
    - injections, projections, sums, negatives and inverses;
    - prefix inclusions and suffix projections made integral by a shear.

  Compared only. No statement of this roadmap rests on it.
- **OAI26lib**: the formal library in openai/math, folder lean/, keyed by BSD/RADCOM/Cat/Stack/Echelon.lean. The 13
  files of the filed Source lines were read at the same commit, with no sorry and no axiom:
  - Cat/Stack/{Split, EchelonDefs, Echelon};
  - C09/Chart/{Defs, Shapes, Basic, Graph, Additive, Tight, Slice, StackMaps, Stack, Box};
  - Pressure/SlicedDefs.

  The filed line ranges agree with the files. The library is cited by file and declaration name (C7).
- No book or paper is needed. The comparisons are roadmaps on main and the Mathlib and Tau Ceti declarations named
  above.

## Risks

- **R1, board-only suppliers.** Seven of the eight suppliers are board designs, not in the merge order. Citations
  stay bare until each opens a pull request (C2), and placement waits for all of them. The ids were checked against
  their briefs. AbelianCategoriesWithLength's design may give its § letters other ids: re-check at design time.
- **R2, the size of the acceptance test.** The headlines need the setting of a category with cuts, stacks, charges
  and lengths, degrees, shells, charts and the ten laws. None of these is in the libraries. If the suppliers'
  encodings are not fixed when the design runs, the design fixes them as AbelianCategoriesWithLength's C1 and
  SlopeLawsAndMaximisersPartII's C7 recommend (C5), and says so.
- **R3, strict equalities of objects.** The filed strict forms and strict shapes are equalities of objects (C5).
  A design that moved them to isomorphisms would change the statements Part V cites.
- **R4, order of the echelon.** The filed echelon uses the Lean's opaque order of a finite type. Stating the
  theorems for every enumeration (1.6) removes the dependence; the filed statements stay as filed.
- **R5, the shared box clauses and the stack constructions** (C9, C11). If TensorAbelianEnvelopesPartVIII is
  triaged first and claims them, cite it. The constructions of C11 are elementary, but they are definitions this
  part must write.
- **R6, section-check pitfalls:**
  - the three forward prose pointers (C3);
  - "Name, Part …" and locator-word forms (C2);
  - Conventions bullets with the *Needs:* marker and signed board-only names (C2);
  - the process-word scan of the worker, which refuses the British spelling of "catalog".
- **Sources.** Machine-written and unrefereed. Every filed statement is a closed term of OAI26lib and every route
  is written in the filing. The report spot-checks the mathematics, and no error was found. No text is missing.
