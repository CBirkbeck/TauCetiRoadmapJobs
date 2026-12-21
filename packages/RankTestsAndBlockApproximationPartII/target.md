Verdict: part-ii
Name: RankTestsAndBlockApproximationPartII
Base: RankTestsAndBlockApproximation
Owner: none

## Scope

RankTestsAndBlockApproximation, Part II: codes evaluated at corners, staircase interpolation, frames, and the extraction of approximable tuples from codes.

**What it is.** A *corner* is a finite-dimensional space with two commuting nilpotent endomorphisms x, t. It is a module over A_{m,B} = k[x, t]/(x^m, t^B). A *code* is a space of sections S with linear evaluations into 2d corners (sites Y_i, W_i, i < d).

A code is *good of rank r* for a setup q when it has the expected dimensions and interpolates any prescribed values modulo every allowed staircase of cutoffs.

The headline is the extraction theorem of the source library (OAI26lib, `RankTests/Codes.lean` and the folder `RankTests/Extraction`, at commit 25d68c0). It has two halves:
- goodness follows from interpolation layer by layer, and passes to extensions, iterated extensions and finite products;
- over a field with enough elements there is an *extractor*: a map from codes to tuples on Λ = [d] × [h] × [L] with five properties. A good code of rank r gives a tuple of dimension rP² that it frames. Codes that agree give (1/N)-near tuples. Products are respected up to (1/N)-nearness. Approximability over a repertoire passes from an iterated extension down to its piece, at cost 1/N.

**Base.** The base is RankTestsAndBlockApproximation ("Part I"), a design on the board: `packages/RankTestsAndBlockApproximation`, design head 25fd8e4, with a repair round running. This part uses only its Layer 1, imported by section and not restated:
- 1.1: tuples, maps, isomorphisms, short exact sequences, products Π and ×, copies t^I and repertoires;
- 1.2: δ-nearness, with "isomorphic tuples are 0-near", composition (errors add), products and symmetry;
- 1.3: approximability over a repertoire, with its five rules and its passage to isomorphic tuples, larger errors and copies.

The direction of supply is Part I → this part → the consumers below. Part I's later layers (programs, prices, testers, detectors) are neither used nor cited.

**Ids.** X1–X13 are the filed §§1–13, and parts keep the filed letters. New parts get new letters: X2(g), X2(h), X2(i), X10(g). The filed §14 is not a target (G6).

Status words keep their filed meaning:
- T1: the route is complete from Mathlib, Tau Ceti, the cited sections and earlier sections.
- T2: the statement is exact and the route is an outline of the library's steps.

Every filed route is T1. The design writes all of them out.

**The roadmap owns:**
- **Modules over truncated polynomial rings, and two facts of linear algebra.**
  - The length test for freeness (X2(g)).
  - Monomial ideals of A_e = k[X_1, …, X_n]/(X_1^(e_1), …, X_n^(e_n)) and their annihilators (X2(h)).
  - Common complements of finitely many subspaces of one finite codimension (X10(a)).
  - Transport along equal kernels (X10(g), the filed §11 step (1)).
  - Corners, morphisms, coarse corners, and free corners with their staircase and tail quotients (X1, X2(a)–(f), X2(i)).
- **Codes.**
  - Setups and allowed cutoffs (X3).
  - Codes, laws, size, layering and goodness, with morphisms, extensions, iterated extensions Iter(A, n, D) and products (X4).
  - Framing a tuple, and agreement of codes (X5).
  - The definition of an extractor (X6(a)).
- **Goodness.**
  - Goodness from layers (X7).
  - Goodness of extensions, iterated extensions and direct sums (X8).
  - The goodness half of the theorem, X6(b)(i)–(iv).
- **Strips, frames and their tuples.**
  - Strips, blank spaces and queries (X9).
  - Frames and the tuple of a frame, the comparison lemma, and the functoriality of frames (X10(b)–(f)).
  - Agreement gives near tuples (X11).
  - Frames of extensions and of direct sums (X12).
- **Extraction.**
  - Small isomorphisms of tuples used by descent: u × 0 ≅ u, × commutative and associative, t^I × t^J ≅ t^(I ⊔ J). Part I does not plan these; they are stated here about Part I's objects.
  - Descent of tuples and of frames along iterated extensions (X13(a)–(b)).
  - The extractor (X13(c)).
  - The extraction half of the theorem, X6(b)(v), and its consequences X6(c).

**Not in this roadmap:**
- *The consumer.* The library applies the theorem in one place, its compression of jets (folder `FunctionFieldBSD/JetCompression`), to codes of sheaves of modules at marked points. That folder is not restated here. TwistedBundlesAndHermitianPencils (board target #40654) plans its Part IV for "packets, codes of sheaves at marked points, interpolation and the compression statement". That is where those codes belong.
- *The manuscript's form.* OAI26TCD §11 (pp. 52–56) states the following, none of which is stated here and on none of which anything here depends:
  - diagrams of branch sections (Definition 11.1, p. 53);
  - Lemma 11.2 (p. 53);
  - the choice of frames (Proposition 11.3, p. 54);
  - the tuple extracted from a diagram and the reduction of tuples by Zariski closure (Definitions 11.4–11.5, p. 55);
  - Lemma 11.6 (p. 55).

  DivisorClassesOnSurfacesOverFiniteFields (design on the board) states the manuscript's frames and letters on a cross in its §8.2. It states the joint J7 (the manuscript's Theorem 3.11), whose proof in the manuscript goes through §11, in its §8.4, as a named input that no statement asserts. This roadmap neither proves J7 nor uses it.
- *Part I's objects*, listed under **Base** above.

**Comparison with the manuscript** (the filed §14, kept as a Scope paragraph with one line per difference; printed numbers and pages only, never lines of `build/main.tex`):

| Point | Manuscript | Here |
|---|---|---|
| Frames | Lifts (0, m) through a map W₁ ⊕ W₂ → V/X′Y′V ⊕ M whose kernel is O((d/P)N), giving isomorphisms R ⊗ M → V (Proposition 11.3, p. 54) | 2d sites, staircase interpolation, frames chosen in strip spaces, exact bounds (X9–X10) |
| Tuple | Read off from e₂⁻¹e₁ in the monomials (X′)^i(Y′)^j, i, j < d (Definition 11.4, p. 55) | Letters indexed by [d] × [h] × [L], read at the sites Y_i, zero below total degree h (X5(a)) |
| Comparison of tuples | Zariski closure of simultaneous conjugates, with errors on a common subspace of codimension O(Nd³/P) (Definition 11.5, p. 55) | Part I's approximability with error 1/N; degeneration enters as Part I's splitting rule |
| Agreement | Lemma 11.6(i) (p. 55): maps between diagrams with small cokernel and defects | Common sections with identical monomial relations and one-sided codimension r, concluding (1/N)-nearness (X11) |
| Jets | Lemma 11.6(ii): j copies of the tuple of a fibre reduce to the tuple of the jet | Descent from an iterated extension of n copies (X13) |
| Sums | The remark after Definition 11.5 | The (product) property |
| Fields | An algebraic closure of 𝔽_p | Goodness over every field; extraction over every field with at least 2d elements (G3) |

**Decisions of this triage** (the design follows them):

- **G1. A Part II of RankTestsAndBlockApproximation: not a duplicate, a new roadmap, or a merge.**
  - *Not a duplicate.* Searches of main, the open roadmap pull requests and the board found no roadmap stating any of these objects: codes evaluated at corners, staircase interpolation, frames in strip spaces, extractors, the length test, annihilators of monomial ideals in A_e, or common complements of more than two subspaces. The pinned libraries have only these neighbours:
    - Tau Ceti `Submodule.exists_isCompl_isCompl_of_finrank_eq` and `LinearMap.exists_injective_comp_of_surjective`, the case of two subspaces of X10(a) (G4);
    - Mathlib's lemmas on unions of subspaces and on lengths.
  - *A Part II, not a new roadmap.* Its output language is Part I's: tuples, nearness and approximability (1.1–1.3). Part I's design names this extraction as "a Part II of this roadmap" that uses 1.1–1.3, and its Downstream consumers list this name.
  - *Not a merge into DESIGN-RankTestsAndBlockApproximation.* That design excludes the extraction explicitly, and its theory is disjoint: it shares Layer 1, not one target.
  - *Not a merge into the other open targets.*
    - RankGapsOnThickCrossesPartII (#40651) §15(b): frames of twisted bundles at marked points, and compressed carriers. These are geometric objects, and that roadmap takes compression as a hypothesis of bounded exponent.
    - TwistedBundlesAndHermitianPencils (#40654): codes of sheaves and the compression statement, planned for its Part IV, a consumer.
    - DivisorClassesOnSurfacesOverFiniteFields (#40552): the manuscript's frames, as above.
  - *Name.* Kept. It is unused on main, in the open pull requests and on the board.
- **G2. Part I is cited by its design's section numbers, and Part I's word "repertoire" is used.**
  - The filed references map as follows:
    - "Notation and conventions" (isomorphisms and short exact sequences of tuples) → 1.1;
    - "§1(a)" → 1.1;
    - "§1(b)" → 1.2;
    - "§1(c)" → 1.3;
    - "the Facts of §1" → 1.2 (0-nearness of isomorphic tuples, composition) and 1.3 (approximability passes to isomorphic tuples).
  - The symmetry of nearness, which the filed route of X6(c) proves on the way, is Part I 1.2. Cite it there.
  - The filed word for a finite family of templates is Part I's *repertoire*. The library calls it Catalog. Part I's README scan rejects the other word.
  - The small isomorphisms of tuples that descent uses are listed under "The roadmap owns". They are stated here with Part I's objects as inputs, because Part I 1.1 does not plan them. If Part I's repair adds them to 1.1, cite 1.1 instead.
- **G3. Extraction over every field with at least 2d elements.**
  - The field is used only where frames are chosen (X10(b)): a subspace of the strip space of each side on which the queries at the sites of weight 0 are all bijective.
  - Side H has d such sites, the W_i. Side V has 2d − 1, every site but the payer W_1.
  - X10(a) needs only that k is infinite or has more elements than the family (Mathlib `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`). Hence frames exist, and an extractor exists, whenever #k ≥ 2d.
  - Everything after X10(b) holds over every field once frames are given, and so does X13(a)–(b).
  - The library's form (k infinite, through `Submodule.exists_forall_notMem_of_forall_ne_top`) is the special case and becomes a Check.
  - Goodness (X6(b)(i)–(iv), X7–X8) and X1–X5 hold over every field, as filed.
  - Nothing is claimed over a field with fewer than 2d elements.
- **G4. The general statements are written in their generality as this roadmap's own sections, and the special cases become corollaries or Checks.** An addition cited from a Needs line deadlocks the package gate, so each is stated here, with one sentence naming the supplier layer it belongs in.
  - *X2(g), length test for freeness.* Let A be a nonzero commutative ring of finite length over itself, and M an A-module generated by a finite family (m_1, …, m_n). Then length(M) ≤ n·length(A), with equality exactly when the family is a basis.
    - Hence, for a local ring (A, 𝔪) of finite length and a finitely generated M: length(M) ≤ length(A)·dim_(A/𝔪)(M/𝔪M), with equality exactly when M is free, and then every lift of a basis of M/𝔪M is a basis.
    - For a local k-algebra with residue field k, length over A is k-dimension (Mathlib `IsLocalRing.length_restrictScalars`, `Module.length_eq_finrank`).
    - Route: the surjection A^n → M and additivity of length (Mathlib `Module.length_eq_add_of_exact`, `Module.length_of_free_of_finite`, `Module.length_eq_zero_iff`).
    - It belongs beside DeformationAndDerivedPatchingAlgebra §7.5.
  - *X2(h), monomial ideals of A_e.* Let e = (e_1, …, e_n) with every e_i ≥ 1, and let I be an ideal of A_e generated by monomials.
    - The annihilator of I is spanned by the X^(e − 1 − a), for the box exponents a (a_i < e_i) with X^a ∉ I.
    - I is the set of elements killed by all of them.
    - For a free A_e-module F of rank ρ, IF is the common kernel on F of these monomials, and dim_k F/IF = ρ·#{a in the box : X^a ∉ I}.
    - Route: the box monomials form a basis (GroebnerGeometry §1.2, via Mathlib `MvPolynomial.mem_ideal_span_monomial_image`). The coefficient of the top monomial X^(e − 1) in X^(e − 1 − a)·f is the coefficient of X^a in f.
    - It belongs with ZeroDimensionalIdeals, beside §2.1, as filed.
  - *X2(i), corners in general.* Let J obey the laws (m, B) and have size (m, B, r) with mB > 0. Then:
    - J is free of rank r over A_{m,B};
    - for every κ : [m] → ℕ, dim J/stair(κ) = r·Σ_i min(B, min_(i′ ≤ i) κ(i′)), and v ∈ stair(κ) exactly when the opposite monomials of the positions (i, j) with j < min(B, min_(i′ ≤ i) κ(i′)) kill v;
    - for every n, dim J/tail_n = r·min(n, m)·min(n, B), with the test over i < min(n, m), j < min(n, B).

    The filed X2(d) (κ antitone with κ ≤ B) and X2(e) (n ≤ m, B) are the library's cases (Corner.lean, `Full.stair`, `Full.tail`), and their direct routes stay as alternatives. Checks:
    - the filed κ = (0, 1) at m = B = 2: the hull is (0, 0), so stair(κ) = J and the dimension is 0;
    - n = m + 1 ≤ B: tail_n = t^n J has codimension r·m·n.
  - *X10(a), common complements.* Let K be a field, X a K-space, I a finite set and f_i : X → Z_i surjections onto spaces of one finite dimension n. Suppose K is infinite or #I < #K. Then some subspace U ⊆ X maps bijectively onto every Z_i.
    - For #I ≤ 2 no hypothesis on K is needed (Tau Ceti `Submodule.exists_isCompl_isCompl_of_finrank_eq`, over any division ring).
    - Check: the three lines of 𝔽₂² have no common complement, so the hypothesis cannot be dropped.
    - A home of its own is to be named by the design. No roadmap states it.
  - *X10(g), transport along equal kernels* (the filed §11 step (1)). Let α : Z → X and β : Z → Y be linear with equal kernels, and dim X = dim Y finite. Then β = u ∘ α for a linear isomorphism u. Route: Mathlib `Submodule.exists_linearEquiv_restrict_eq`.
- **G5. The organisation is derived from the mathematics, with the theorem after its routes.** The filed order ("Layer 3 the theorem, Layer 4 its route") is not kept. Proposed layers, to be fixed by the design:
  1. Modules over truncated polynomial rings: X2(g)–(i), X10(a), X10(g), X1, X2(a)–(f).
  2. Codes: X3, X4, X5, X6(a).
  3. Goodness: X7, X8, then X6(b)(i)–(iv).
  4. Strips and frames: X9, X10(b)–(f), X11, X12.
  5. Extraction: the small tuple isomorphisms, X13, X6(b)(v), X6(c).
- **G6. The filed §14 becomes the comparison paragraph above.**
  - The design cites OAI26TCD only by printed numbers and pages.
  - It cites DivisorClassesOnSurfacesOverFiniteFields in prose only, never as a supplier, since that roadmap is downstream of this family and not yet in the merge order.
- **G7. Statements and locators.**
  - Identifiers of the library appear only as locators, by file and declaration name, never by line.
  - The filed Source lines were checked against the library at 25d68c0, and their line ranges are right. The design converts them to declaration names, for example `Code.of_layer`, `Code.Ext.good` and `Frame.near_of_agrees`.
- **G8. Suggested.lean.**
  - Headlines:
    - X6(b)(i)–(iv);
    - X6(b)(v) in the form #k ≥ 2d, as Nonempty of an extractor structure;
    - X6(c);
    - X2(i);
    - X2(g);
    - X2(h);
    - X10(a).
  - Definitions: corners, codes, setups with P, m, B and s, allowed cutoffs, laws, size, layers, goodness, morphisms, extensions, Iter, products, framing, agreement, and the extractor structure.
  - Part I's `Tuple`, `Tuple.Near` and `App` are restated under Part I's names, since a roadmap file cannot import another.
  - The library's class `Extraction` is not used; its five fields are stated as theorems.

## Final targets

Notation: k is a field, d ≥ 2 and q = (c, h, L, N, b) is a setup. A setup requires h ≥ 1, L ≥ d(h + 6), N ≥ 1 and b ≥ (2ch + 2)(1 + dhL)N. Put P = b², m = hP, B = LP and s = (h + 6)P. Spaces and index types are in the lowest universe, as in Part I. Locators are OAI26lib modules under `RankTests/`.

- **X6(b)(i) Goodness from layers.** A code of size (q, r) that is layered for q is good of rank r, over every field. Locator: `Extraction/Proof.lean`, `Code.of_layer`.
- **X6(b)(ii) Extensions.** Let A be good of rank r, E′ good of rank t, and D an extension of E′ by A that obeys the laws of q. Then D is good of rank r + t. Locator: `Extraction/Extension.lean`, `Code.Ext.good`.
  - Check: the laws of D are a real hypothesis. k[x, t]/(x^(2m), t^B) is an extension of two copies of A_{m,B}, yet x^m ≠ 0 on it.
- **X6(b)(iii) Iterated extensions.** If A is good of rank r and Iter(A, n, D), then D is good of rank n·r. Locator: `Extraction/Proof.lean`, `Code.Iter.good`.
- **X6(b)(iv) Finite products.** For a finite type I and codes A_i good of ranks r_i, Π_i A_i is good of rank Σ_i r_i. For I empty this is the zero code, good of rank 0. Locator: `Extraction/Sum.lean`, `Code.direct_pi` with `Code.Direct.good`.
- **X6(b)(v) Extraction.** If #k ≥ 2d, in particular if k is infinite, an extractor for k and q exists. An extractor is a map E from codes to tuples on Λ such that:
  - (dim) dim E(A) = rP² when A is good of rank r;
  - (frames) a good A frames E(A) in the sense of X5(a);
  - (agree) for A and D good of rank r with A agreeing with D at rank r, E(A) is (1/N)-near E(D);
  - (product) for finite I and good A_i, Π_i E(A_i) is (1/N)-near E(Π_i A_i);
  - (descent) for A good of rank r with Iter(A, n, D): if E(D) is approximable over a repertoire C with error e, then E(A) is approximable over C with error e + 1/N.

  Locators: `Codes.lean`, `Extractor`; `Extraction/Proof.lean`, `Code.extractor`, in the library's form with k infinite; `Extraction/Frame.lean`, `Code.Good.frame`. The form with #k ≥ 2d is G3.
- **X6(c) Consequences**, for any extractor E:
  - a site-injective morphism between codes good of rank r gives (1/N)-near tuples;
  - approximability of every E(A_i) with error e gives that of E(Π_i A_i) with error e + 1/N;
  - for I finite, E(A) and E(A^I) pass approximability to each other with cost 1/N, the passage from A^I to A needing I nonempty;
  - A^I is good of rank #I·r;
  - a code isomorphic to a code good of rank r is good of rank r.

  Locator: `Codes.lean`, `Extractor.hom`, `Extractor.app_pi`, `Extractor.app_copies`, `Extractor.app_of_copies`, `Code.Good.copies`, `Code.Good.iso`.
- **X11 Agreement gives near tuples.** If A and D are good of rank r, A agrees with D at rank r, and F, G are frames of A and D, then the tuple of F is (1/N)-near the tuple of G, over every field. Locator: `Extraction/Near.lean`, `Code.Frame.near_of_agrees`, `Code.Frame.near`.
- **X13(b) Descent of frames.** If Iter(A, n, D) and F is a frame of A, then D has a frame whose tuple descends to the tuple of F, over every field. Locator: `Extraction/Proof.lean`, `Code.Iter.desc`.
- **X2(i) Free corners**, with X2(g), X2(h), X10(a) and X10(g) as stated in G4, and X2(a)–(f) as filed. Locator: `Extraction/Corner.lean`, `Laws.generate`, `Full.head`, `Laws.zero_coeff`, `Full.stair`, `Full.tail`, `Laws.coarse_bij`. The general forms in G4 have no counterpart in the library.

The intermediate sections X1, X3–X5, X7–X10 and X12–X13 are as filed, with the corrections of G2–G4.

## Suppliers

- **RankTestsAndBlockApproximation** (Part I; design on the board, not yet in the merge order). Used: §1.1 (tuples, maps, isomorphisms, short exact sequences, Π, ×, copies, repertoires), §1.2 (nearness, 0-nearness of isomorphic tuples, composition, products, symmetry) and §1.3 (approximability with its five rules, passage to isomorphic tuples, larger errors and copies). It must precede this roadmap in the merge order.
- **GroebnerGeometry §1.2** (on main): the standard-monomial basis of a quotient by an ideal with a Gröbner basis, through Tau Ceti's normal forms. Used for the box basis of A_e in X2(h) and X2(i).
- **DeformationAndDerivedPatchingAlgebra §7.5** (on main): across a nilpotent ideal, lifts of generators of M/IM generate M. Used in X2(a) and X2(g).
- **ZeroDimensionalIdeals** (on main) is not a supplier. It is named once as the intended home of X2(h).
- **Mathlib**:
  - `MvPolynomial.mem_ideal_span_monomial_image`;
  - `IsLocalRing.length_restrictScalars`, `Module.length_eq_add_of_exact`, `Module.length_of_free_of_finite`, `Module.length_eq_finrank`, `Module.length_eq_zero_iff`;
  - `Submodule.exists_forall_notMem_of_forall_ne_top` and `Submodule.iUnion_ssubset_of_forall_ne_top_of_card_lt`;
  - `Submodule.exists_linearEquiv_restrict_eq`;
  - `LinearMap.finrank_range_add_finrank_ker` (rank–nullity);
  - `LinearMap.exists_rightInverse_of_surjective`.
- **Tau Ceti**: `Submodule.exists_isCompl_isCompl_of_finrank_eq` and `LinearMap.exists_injective_comp_of_surjective`, the case of two maps of X10(a) over any division ring, for a Check.

## Consumers

- **TwistedBundlesAndHermitianPencils**, Part IV as its filing (#40654) plans it: "codes of sheaves at marked points, interpolation and the compression statement". This is the library's `JetCompression` folder. It uses X6(b)(i) (`JetCompression/PanelCode.lean`), X6(b)(iii)–(iv), (dim), (frames), (agree), (product) and (descent), X6(c), and X6(b)(v) over an algebraically closed field of prime characteristic.
- **RankGapsOnThickCrossesPartII** (#40651) §15(b)–(c) takes "compressed of degree c" as a hypothesis of bounded exponent. It reaches this roadmap only through the compression statement above, so it is an indirect consumer.
- **DivisorClassesOnSurfacesOverFiniteFields** (design #40552) may name this roadmap in prose, as the library's linear algebra behind the manuscript's §11. It needs no section of it.

## Sources

- **OAI26lib**: the formal library of openai/math, folder `lean/OAI`, commit 25d68c0. Apache-2.0, author-page, certified. It is machine-written and unrefereed, read as text, with nothing built.
  - Restated: `RankTests/Codes.lean`, `RankTests/CodeHom.lean`, and `RankTests/Extraction/{Corner, Taper, Strips, Frame, Near, Extension, Sum, Proof}.lean`.
  - Read for Part I's notions: `RankTests/Approx.lean` and `RankTests/MatrixTuples/Base.lean`.
  - Located only: `JetCompression` and `Assembly/TateSurface.lean`.
  - All twelve files read contain no sorry and no axiom.
- **OAI26TCD**: OpenAI, *The Tate conjecture for divisors in positive characteristic*, OpenAI Math Release preprint, December 19, 2026 edition, `paper.pdf` at the same commit. Author-page, certified. Used only for the comparison paragraph: §11, pp. 52–56; Definition 11.1 and Lemma 11.2, p. 53; Proposition 11.3, p. 54; Definitions 11.4–11.5 and Lemma 11.6, p. 55. The printed pages equal the PDF positions, and the main.tex labels are not cited.
- No book or paper is needed. The general statements G4 are standard commutative algebra and linear algebra, with routes from Mathlib written here.
- No text is missing, and no references request was filed.

## Risks

- **The base is a design under repair.** Part I's design (head 25fd8e4) has a review with findings F01–F02 and C01–C04, and a repair round is running. None of them renumbers 1.1–1.3. The design must still re-read Part I's README at its latest head before citing, and must use "repertoire", never the other word.
- **Merge order and the section gate.** Part I is neither on main, nor an open roadmap pull request, nor in the merge order. Until it is, this roadmap's citations of Part I §§1.1–1.3 are UNRESOLVED in the section check ("no roadmap has that name"), and the package gate does not accept an explanation. The design can be written and reviewed now. The package should follow Part I's roadmap pull request, or be proved clean on a scratch tree carrying Part I's head.
- **Restated definitions.** Suggested.lean restates Part I's `Tuple`, `Tuple.Near` and the inductive `App`. They must match Part I's Suggested.lean when that exists, or a consumer sees two `Tuple`s.
- **Size.** The design has about 13 filed sections plus five general statements. The numerology of setups (taper, credit, strips, the bound on b) must be recomputed in Checks, not copied. The filed computations were sampled and hold:
  - Σ_σ strip + taper + c = d(s − j);
  - dim St_s ≤ rP² + br(P + 2cm);
  - N times the size of the error space is at most rP².
- **Fields.** G3 extends the library's statement from infinite fields to #k ≥ 2d, through Mathlib's finite-field avoidance lemma. If a step needs more, the design keeps the library's form (k infinite) and records the gap. Fields with fewer than 2d elements are not claimed.
- **Source status.** The library is machine-written and unrefereed. Every route is written out here from Mathlib, Tau Ceti and earlier sections, and no statement rests on the library.
