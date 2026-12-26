Verdict: design
Name: CoherentArithmeticCategories
Base: none
Owner: none

# Coherent arithmetic categories, Part I: coherent structures over a generic category, the arithmetic of rank and degree, and the strictification of coherent arithmetic categories and of the functors between them

## Scope

This is a new roadmap. It is Part I of a five-part family. Parts II–V are their own board targets:
- Part II (#45713, claimed): the degree calculus, supermodularity, domains and pole degrees, bands, slope classes;
- Part III (#45714): forms, lines and maps of bundles, the lattice of commensurable forms;
- Part IV (#45715): charts and the echelon retraction;
- Part V (#45716): the free extension of a chart and the realization of a lawful monoidal chart.

By the board's convention for families they become CoherentArithmeticCategoriesPartII, …, PartV on this base. The filed
text (`packages/CoherentArithmeticCategories/filed.md`) is the specification, and the design reads all of it. The
report (`reports/TARGET-CoherentArithmeticCategories.md`) records the searches and the check of the filed mathematics.

**Why `design`.** Nothing on main, in an open roadmap pull request, in a board package or in either pinned library
states any of the following (report, "Searches"):
- a coherent structure: an abelian additive category with cuts C, an exact symmetric functor η to a ranked generic
  category G, a charge d, and a bundle predicate tied to η by bundle_iff, pos, torsion, cover and the product formula
  d_mul;
- the rank and degree calculus of such a structure (2.1)–(2.11);
- strict coherent arithmetic categories, with roofs (chosen presentations by bundles) and the rules rename and compare;
- replacements and adjustable triples, or the strictification theorem (3.3).

The two roadmaps with "coherent arithmetic" in their text, CompletedCohomologyPartII §0.2 and ArithmeticKTheoryPartII,
use the words for local systems. They are not this object. The objects here are built from AbelianCategoriesWithLength
and TensorAbelianEnvelopes, so this roadmap is not a Part II of either: those are general families, and both of their
triage briefs name this roadmap as their consumer and as the owner of coherent structures and their strictification.

**No merge.** I compared the target with every open target and design on the board by mathematical object, reading the
issue bodies as data. Every neighbour cites this part or compares with it, and none restates it:
- **Parts II, III and V** cite this part's §§1–3 by its filed item numbers. Part II's "owned elsewhere" paragraph
  assigns the definitions (1.4)–(1.11) and the calculus (2.1)–(2.9) to this part. Part IV builds charts without a
  category of bundles and names (3.3) only in the family's headline list.
- **TensorAbelianEnvelopesPartV** (#45605, submitted brief) owns relabelling, the lift along a full and faithful map
  and the replacement of a functor along a section of links, (1.1), (1.2), (5.2)–(5.4). Its brief records that this part
  has its own strictification, of coherent arithmetic categories over a generic category, and that it applies those
  items without restating them. Its general strictification theorem (5.6) is not used here.
- **PlacesAndFreshTilts I, II** (#45870, #45871): places of a strict coherent category; they cite (1.1), (1.9),
  (1.13), (2.2)–(2.8).
- **TensorCompatibleDegreeExtensions** (#46285): carpets, rank lattices with a degree over a strict symmetric monoidal
  category, and the extension of the degree. It cites TensorAbelianEnvelopes, not coherent structures.
- **OppositeLengthCategories** (#45683): it names M3's coherent opposite only as a comparison, and says that no bundle
  or degree occurs in its theorem.
- **FunctorsOnRankUltraproducts** (#46266 and later parts), **SlopeLawsAndMaximisers** (#47119, #47117, #46191) and
  **RecordingOnMatchedPairs** (#46392, #46393, which cite CoherentArithmeticCategories Part IV only): no coherent
  structure is defined there.

**What this part owns.** Six layers, one per filed section, each named by its mathematics. The order is forced:
- §2 needs §1;
- §4 needs (2.6), (2.7)(c) and (2.11);
- §5 needs §4 and the definition (3.1);
- §6 needs §§1–3, with (2.4) and (2.6).

The layers:
- **Layer 1, coherent structures and their vocabulary (filed §1).** Coherent structures over G (1.1), coherent
  arithmetic categories (1.2), rank and torsion objects (1.3), saturation (1.4), rational and visible cuts and the degree
  of a cut (1.5), integral maps, lifts and "lies below" (1.6), lines and transport (1.7), the conditions Metric, Dense
  and TorComplete (1.8), strict coherent arithmetic categories with roofs (1.9), rational maps, pole degree,
  commensurable forms, formGap, formDist, meet, join and domain (1.10), bands (1.11), FormComplete (1.12), and maps of
  strict coherent arithmetic categories (1.13). These are definitions. The Checks and the paragraph against M3 are prose.
- **Layer 2, rank, degree and tensor products (filed §2).** Rank (2.1), torsion objects (2.2), degree (2.3), equal
  generic image (2.4), generic isomorphisms (2.5), bundles (2.6), arrows into bundles (2.7), tensor products (2.8), the
  degree of products of cuts (2.9), the reflection of the order by products with an object of positive rank (2.10), and
  bundles among factors with EnoughFlat (2.11). It adds the general statements 2.12 and 2.13 (G1 below).
- **Layer 3, replacements and the strictification theorem (filed §3).** Replacements (3.1), adjustable triples (3.2),
  the strictification theorem (3.3) with its clauses present and adjust, and the uniqueness (3.4). This is the headline
  of the part.
- **Layer 4, labels: links with chosen presentations, their sums and products (filed §4).** Links of η and comparisons
  (4.1), normal elements (4.2), requests and labels (4.3), rigidity (4.4), existence (4.5), zero and sums (4.6), unit
  and products (4.7), and the monoid of labels with its coherence identities (4.8).
- **Layer 5, existence of a strict replacement (filed §5).** Reflection of tensor properties along an exact symmetric
  functor that reflects cuts (5.1), then on the category D of labels: J (5.2), roofs (5.3), the new generic fibre
  (5.4), rename and compare (5.5), chosen subobjects and quotients (5.6), tags (5.7), the coherent structure on D
  (5.8), and the equivalence c, which proves present (5.9).
- **Layer 6, adjusting a functor to a strict map (filed §6).** Rank and bundles along c (6.1), aligned links (6.2),
  normal links (6.3), compatibility of λ with the operations (6.4), and the replacement c′, which proves adjust and the
  uniqueness (3.4) (6.5).

**Boundaries.** Imported by name and section, never restated:
- **AbelianCategoriesWithLength** (#45546): additive categories with cuts, [subobjects], [quotients], [abelian] (§1),
  the abelian case (§3(g)), and charges, lengths, rel, rd, ranked and complete lengths (§4).
- **AbelianCategoriesWithLengthPartII** (#45547): maps on a domain, PP maps, links and transport (§1); transfer of
  subobjects (§3(b), (d)); local completeness and charges from short exact sequences (§4(a), (b)); reflection,
  exactness and the links of subobjects and quotients (§5(a), (d), (e)).
- **TensorAbelianEnvelopes** (#45601): tensor products, flat, RightExact, Biexact, rectangles, FlatRects, PureRects,
  StrictZero and tags (§1); the rules and templates of rectangles (§2); exactness and EnoughFlat (§3); ProductLength,
  Splits, Sym, the strict forms, monoidal transformations, the monoid of links and the tags of links (§4).
- **TensorAbelianEnvelopesPartII** (#45602): equality of maps (1.1), composites (1.3), and lifting a tensor product
  along a faithful functor (2.2).
- **TensorAbelianEnvelopesPartV** (#45605): relabellings (1.1), (1.2), the lift along a full and faithful map (5.2),
  and the replacement along a section of links with its strictness (5.3), (5.4).
- **Not in this part, as filed.** The theorems on saturation, domains and pole degrees (Part II §§1, 3); those on forms,
  maps of coherent categories and lines (Part III §§1–5); charts (Part IV); the envelope of a chart (Part V).
  TorComplete under FormComplete is Part III §2(2.7), and Metric for a realized closed chart is Part V §4(4.3)(c). Both
  are named in (1.8) as pointers only.

### Constraints for the design

- **C1, the formal setting is the family's.**
  - The category is AbelianCategoriesWithLength's (its brief's C1; recommended form: a Mathlib category with a faithful
    additive functor to abelian groups, with the type of all arrows for the total operations).
  - "Strict" means equalities of objects, as in TensorAbelianEnvelopes' brief (its C1). The equalities of (1.7), (1.9),
    (1.13), (3.1) and (3.3), for example η(L) = 1, η°(c(A)) = η(A), F.c(A) = target of λ_A, are equalities, never
    isomorphisms. The consumers apply them as equalities.
  - The library's carrier `Sheet` and its single universe are encodings. The design follows the family's universe form
    (AbelianCategoriesWithLength's G2).
- **C2, the ids are the filed item numbers.**
  - Filed (n.m) becomes section n.m of Layer n, with its filed letters unchanged: (2.7)(a)–(e), (4.5)(a)–(d),
    (5.1)(a)–(c), (5.5)(a)–(d), (6.2)(a)–(c).
  - Parts II, III, V and PlacesAndFreshTilts I, II cite these numbers ((1.1), (1.9), (1.13), (2.1)–(2.7) and (3.3)
    most; report, "Consumers"). No filed item is renumbered.
  - New items take the next free number in their layer: 2.12 and 2.13 (G1).
- **C3, the theorem is stated before its proofs.**
  - (3.3) is stated in Layer 3. Its present clause is proved in 5.9, and its adjust clause in 6.5. (3.4) is proved in
    6.5.
  - The design uses the form of TensorAbelianEnvelopesPartV's brief (its C3, after the accepted VerticalFluxReduction
    design). The Needs paragraph of (3.3) lists what the statement uses: (3.1), (3.2), Layer 1, and the suppliers of its
    terms. Its Status reads "T1, proved in 5.9 (present) and 6.5 (adjust)".
  - 5.9 and 6.5 cite (3.1) and (3.2), which are backward edges. No Needs paragraph of Layer 3 cites Layers 4–6.
- **C4, citing the suppliers.** All five suppliers are board-only: neither on main, nor in an open pull request, nor in
  the merge order.
  - Translate the filed forms as follows:
    - "AbelianCategoriesWithLength Part I §n(x)" becomes AbelianCategoriesWithLength §n(x);
    - "AbelianCategoriesWithLength Part II §N(x)" becomes AbelianCategoriesWithLengthPartII at the id its design gives
      filed §N (its brief recommends 1.1 = §1, 2.5 = §5, 3.3 = §3 and 4.4 = §4);
    - "TensorAbelianEnvelopes Part I §n(n.m)" becomes TensorAbelianEnvelopes n.m;
    - "TensorAbelianEnvelopes Part II §n(n.m)" becomes TensorAbelianEnvelopesPartII n.m;
    - "TensorAbelianEnvelopes Part V §n(n.m)" becomes TensorAbelianEnvelopesPartV n.m.
  - While a supplier is board-only, its citations on Needs lines and in Dependencies paragraphs take the bare form
    ("TensorAbelianEnvelopesPartV 5.3"). Prose keeps §. Never write a roadmap name followed by a comma and a locator
    word.
  - Re-check every citation against the suppliers' designs when they exist. Their filed texts match every item cited
    here (report, "Supplier contracts").
- **C5, the later parts are prose.** Every reference to Parts II–V is forward. It stays prose and never appears on a
  Needs line: the scope's headline list, the "owned elsewhere" sentence, the last two sentences of (1.8), and the line
  against M3 that cites Part II §1(1.3), §2(2.6)(c).
- **C6, words and names.**
  - Write AbelianCategoriesWithLength's rd for the filed d₁ (the distance of the length) and say once that d₁ is the
    same. "Length" is AbelianCategoriesWithLength's real length, not Mathlib's `CategoryTheory.length`.
  - "Strict" has four senses here: strict tensor products, ranked lengths, Strict maps (TensorAbelianEnvelopes 4.7),
    and strict coherent arithmetic categories (1.9). "Strictification" is (3.3). Say which sense each occurrence
    carries.
  - Lean declarations of the roadmap avoid the library's names (`Coh`, `Coh.Over`, `Strictifier`, `Replacement`,
    `CanAdjust`, `Label`) and live in the roadmap's namespace. The README may use the filed words.
  - The filed Source lines cite line ranges; the README cites files and declaration names (Sources).
- **C7, chosen data.**
  - sat_A(X) (1.4), lift and incl (1.6), transport (1.7), meet and join (1.10), and the fixed choices of (4.2), (4.6),
    (4.7), (5.6) and (5.7) are choices "if there is one". The README defines them as choices.
  - `Suggested.lean` defines none of them by `Classical.choose`, `.choose` or `Classical.epsilon`: the gate refuses a
    definition that chooses its datum. A Lean statement that needs one is stated on the predicate (Saturated, Integral,
    Below), with the datum as a quantified argument. No headline needs one.
- **C8, the acceptance test.** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - (3.3) in Prop form: present as existence (`Nonempty`) of a replacement for every coherent arithmetic category, and
    adjust as the existence of F and τ with the four properties;
  - (3.4) as uniqueness of F.c and τ;
  - (2.10) and (2.11);
  - 2.12 against pinned Mathlib and Tau Ceti alone;
  - 2.13.

  The definitions (1.1), (1.2), (1.9), (1.13), (3.1) and (3.2) are structures with no chosen datum. The definitions of
  the suppliers that they need are restated minimally with identical bodies, or imported from the suppliers'
  `Suggested.lean` once those exist (TensorAbelianEnvelopes' brief, its C7). Do not invent a second form.
- **C9, the Checks and the illustration stay prose.** The filed Checks are part of the specification and are written
  in the design's own words:
  - 1 is a bundle of rank one, and zero objects are bundles;
  - pos speaks of M(A) ≠ 0;
  - why rename needs "A is not a bundle";
  - deg_A(0) = 0 and deg_A(M(η(A))) = d(A);
  - B = 0 in (2.10);
  - the product formula fails for two torsion factors (the skyscraper k ⊗ k ≅ k);
  - roofs are identities when every object is a bundle.

  The illustration by coherent sheaves on a smooth projective curve is not strict. It is used by no route and stays
  prose.
- **C10, the library and M3 are compared, and the status is worded truthfully.**
  - OAI26lib is read as text for the definitions and routes, and never built. Every filed Source range lands on the
    declaration it names, and none of the 21 files has `sorry`, `admit`, an axiom or `native_decide` (report). The
    import closure was not traced. So the README says "proved in the files the Source lines name", and names the
    exceptions written here: (3.4), the Checks, the comparisons and 2.12, 2.13.
  - OAI26RHE (M3) is cited by printed number and page and never as a route: the opening of §5.1 and Definition 5.2
    (p. 488), Definitions 5.3, 5.5, 5.6 and the proof of Lemma 5.4 (p. 489), and Definition 5.34 (p. 503).
- **C11, (5.1) stays here.** The reflection of flatness, RightExact, Biexact, rectangle structures, FlatRects and
  PureRects along an exact symmetric functor that reflects cuts is general mathematics (OAI26lib
  Cat/Maps/TensorReflect.lean). No TensorAbelianEnvelopes part states it (report). It stays here as filed, in Layer 5.
  If a TensorAbelianEnvelopes design states it first, cite that instead.

### Notes for the design

- **N1, the tensor-free core (optional).** The routes of (2.1)–(2.7) use only G ranked with StrictZero, η exact,
  the charge, bundle_iff, pos and torsion. No tensor field is used. The design may state them for that substructure
  and keep the filed statements on W as the forms the consumers cite. It is not required.
- **N2, (1.10)–(1.12) for any W.** The library defines rational maps, poles and forms for every W, and the filing says
  they are meant for strict W, where η(A ⊞ B) = η(A) ⊞ η(B). Keep them for every W, as filed, and say this once.
- **N3, tags.** (1.9) asks for tags on C, of the kind TensorAbelianEnvelopes 1.10 gives on G. If that design adopts tags
  over an arbitrary label type (its brief's G2), C and G take the same label type here.

## Final targets

W is a coherent arithmetic category (1.2) with parts C, G, η, d and Bundle. r(A) = rk η(A), and Tor A means r(A) = 0.
Strict W, V are as in (1.9). Every filed item is T1: the route written is complete from Mathlib, the cited supplier
sections and earlier items. Locators are the filed item numbers (C2) and the files and declarations of OAI26lib, under
lean/OAI/NumberTheory/BSD/RADCOM.

1. **Coherent structures and coherent arithmetic categories (filed (1.1)–(1.3); C03/Coh/Defs.lean, `Coh.Over`,
   `Coh`).** Definitions as filed:
   - C is abelian with a right exact tensor product and a rectangle structure;
   - η is total, PP and Sym;
   - d is a charge, and Bundle is a predicate with the eight properties bundle_iff, pos, torsion, cover, one, mul, flat
     and d_mul;
   - G is abelian and Biexact with a rectangle structure, StrictZero, tags, and a ranked length with ProductLength.
2. **The vocabulary of cuts, maps and forms (filed (1.4)–(1.8), (1.10)–(1.12); C03/Coh/Defs.lean, C03/Coh/MapDefs.lean).**
   Definitions as filed:
   - saturated cuts and sat_A(X) with pre, post, inc, proj, for any A;
   - Host, Reg and Visible (closure for rd on the cuts of G), and deg_A(X) = d(sat_A(X));
   - Integral, lift, Below and incl; Line and transport;
   - Metric, Dense and TorComplete;
   - Rational, pole, Comm, formGap, formDist, meet, join and domain; band, bandProj, bandCut and bandForm;
   - FormComplete.
3. **Strict coherent arithmetic categories and their maps (filed (1.9), (1.13); C03/Coh/Defs.lean `Coh.Strict`,
   C03/Coh/MapDefs.lean `Map`, `Map.Over`).** Definitions as filed:
   - tags and StrictZero on C, and η Strict;
   - roofs ρ_A with roof_tgt, roof_src, roof_epi, roof_id, rename, compare, roof_mul, roof_plus, roof_tag, roof_quot and
     roof_sub;
   - maps F = (c, g) with eta_ob, eta_arr, rk, d, bundle and roof, and "lies over g′". If g′ is exact symmetric and
     Strict, (F.c, g′) is again a map.
4. **Rank, torsion and degree (filed (2.1)–(2.5); C03/Coh/Basic.lean).**
   - r is ≥ 0 and additive on short exact sequences and sums, and monotone along monos and epis.
   - Tor A ⇔ η(A) = 0. The torsion objects are closed under subobjects, quotients, sums and extensions.
   - d is additive and invariant under isomorphism. A torsion object has d ≥ 0, with equality only for M(A) = 0.
   - (2.4): for U ≤ V ≤ M(A) with η(U) = η(V), d(U) ≤ d(V), with equality only for U = V. d is strictly monotone below a
     cut with η = 0.
   - (2.5): a mono (epi) that does not raise (lower) the rank is a generic isomorphism. A mono with η(f) epi, or an epi
     with η(f) mono, compares degrees and is iso when the degrees agree.
5. **Bundles and arrows into bundles (filed (2.6), (2.7); C03/Coh/Basic.lean).**
   - Bundles are closed under subobjects, isomorphism, extensions and ⊞ (both directions). A torsion bundle is a zero
     object, so a nonzero bundle has r > 0.
   - Arrows into a bundle are determined by η and vanish on cuts that η kills.
   - For a bundle source, mono ⇔ η(f) mono. A generic isomorphism from a bundle does not lower the degree, and is iso
     when the degrees agree.
6. **Tensor products (filed (2.8)–(2.11); C03/Coh/Mul.lean).**
   - r(1) = 1, r(A ⊗ B) = r(A)·r(B), and Tor(A ⊗ B) ⇔ Tor A or Tor B.
   - d(1) = 0, d(A ⊗ B) = d(B ⊗ A), and the product formula also with a bundle on the right.
   - The degrees of U·M(B) and M(A)·U.
   - (2.10): for r(B) > 0, with B arbitrary, U ↦ U·M(B) and U ↦ M(B)·U reflect 0 and the order of cuts.
   - (2.11): bundles among the factors of a bundle A ⊗ B; C has EnoughFlat.
7. **The strictification theorem (filed (3.1)–(3.4), the headline; C03/Strict/Signature.lean `Replacement`,
   `CanAdjust`, `Strictifier`; C03/Strict/Proof.lean `strictifier`).**
   - (present) Every coherent arithmetic category W has a replacement: a coherent structure over the same G whose
     coherent arithmetic category W° is strict, with an exact symmetric equivalence c : W.C → W°.C. The generic fibre
     of c(A) and of c(f) is that of A and of f, as equalities, and c matches the unit and product isomorphisms of η,
     bundles and degrees.
   - (adjust) Let W, V be strict, c : W.C → V.C exact symmetric, g : W.G → V.G exact symmetric and Strict, and
     (c, g, i) adjustable (3.2). Then there are a map F : W → V lying over g and an iso monoidal transformation
     τ : c → F.c with η(τ_A) = i(A) for every A.
   - (3.4), written here: in adjust, F.c and τ are unique.
   - T1, proved in 5.9 (present) and 6.5 (adjust and (3.4)) (C3).
8. **The monoid of labels (filed (4.1)–(4.8); C03/Strict/Labels.lean, Add.lean, Tensor.lean).**
   - Comparisons of links of η, and their uniqueness into bundles.
   - Normal elements; requests and labels with top(x).
   - Rigidity (4.4) and existence (4.5)(a)–(d).
   - Zero and sums with the roof identity (4.6); unit and products with the roof identity away from zero objects (4.7).
   - Labels form a monoid with the unit and associativity identities of (4.8).
9. **Existence of a strict replacement (filed (5.1)–(5.9); Cat/Maps/TensorReflect.lean, C03/Strict/Alias.lean, Lift,
   Draft, Sub, Tag, Transport, Inverse, Proof).**
   - (5.1)(a)–(c): flatness, Biexact and RightExact are reflected along an exact symmetric functor that reflects cuts.
     The rectangle structure lifts under the template hypothesis, and FlatRects and PureRects pass to the source.
   - (5.2)–(5.4): the relabelled category D of labels, J and its symmetric structure, roofs in D, and the new generic
     fibre η° with the iso monoidal β.
   - (5.5): rename and compare for D, and M(x) = 0 only for the label 0.
   - (5.6): chosen subobjects and quotients compatible with η° and the roofs, so D is abelian with StrictZero.
   - (5.7): tags with the roof rule, and apartness.
   - (5.8): the strict coherent structure (η°, d°, good) on D.
   - (5.9): the equivalence c, which proves present.
10. **Adjusting a functor (filed (6.1)–(6.5); C03/Strict/Adjust.lean, Aligned.lean, Normal.lean, Proof.lean).**
    - r(c(A)) = r(A), and c(A) is a bundle exactly when A is.
    - Aligned links (6.2)(a)–(c). The unique normal link λ_A of each object (6.3).
    - λ respects 0, 1, ⊞, ⊗, tags, subobjects and quotients (6.4).
    - The replacement c′ of c along the λ_A, with τ, gives the map F of adjust, and is the only one (6.5).

General statements (principle 3), each a final target beside the filed ones, which stay as filed:

- **G1, the filed comparisons of §2 made theorems (items 2.12 and 2.13, written here).** The filing's §2 Compare
  paragraph says, in prose, three things about C: the torsion objects are closed under subobjects, quotients and
  extensions; −d + i·r is a Bridgeland stability function; and torsion objects and bundles form a torsion theory.
  Pinned Mathlib and Tau Ceti carry each of these, so the general statements are:
  - **2.12 (Mathlib form).** Let C be an essentially small Mathlib `Abelian` category. Let r and d be
    `TauCeti.AbelianK0.AdditiveInvariant C ℝ`, with r ≥ 0 everywhere and d > 0 on every X with r(X) = 0 that is not
    `IsZero`. Put Tor X :⇔ r(X) = 0, and Bun X :⇔ every subobject S of X with r(S) = 0 is ⊥. Then:
    - (a) Tor is a `CategoryTheory.ObjectProperty.IsSerreClass`;
    - (b) there is a `CategoryTheory.StabilityFunction C` whose central charge sends `TauCeti.AbelianK0.of X` to
      −d(X) + r(X)·i for every X;
    - (c) Bun is the right orthogonal of Tor (`CategoryTheory.ObjectProperty.rightOrthogonal`), and Tor lies in the left
      orthogonal of Bun. If every X has a subobject S with r(S) = 0 and Bun(X/S), then
      `CategoryTheory.Abelian.TorsionTheory Tor Bun` holds.
  - *Route of 2.12.*
    - (a): r is additive and ≥ 0.
    - (b): lift X ↦ −d(X) + r(X)·i along `TauCeti.AbelianK0.lift`. Its argument is positive: Im > 0 when r(X) > 0, and
      the value is a negative real when r(X) = 0 and X is not zero.
    - (c): the image of an arrow from a torsion object to Bun is a torsion subobject of the target, hence ⊥. An object
      orthogonal to all of Tor has its torsion subobjects ⊥. With the decomposition, an object orthogonal to all of Bun
      has X → X/S zero and epi, so X ≅ S is torsion.
  - **2.13 (the coherent instance).** For W, with the Mathlib abelian structure on C of AbelianCategoriesWithLength
    §3(g), the hypotheses of 2.12 hold for r and d:
    - additivity by (2.1), (2.3) and the identification of short exact pairs with `ShortComplex.ShortExact`
      (AbelianCategoriesWithLengthPartII §4(b)(i) with the bridge its brief's G3 adds);
    - positivity by pos;
    - Bun = Bundle by bundle_iff and the lattice isomorphism of §3(g);
    - the decomposition by torsion.

    So the torsion objects form a Serre class, (Tor, Bundle) is a Mathlib torsion theory, and −d + i·r is a Tau Ceti
    stability function on C. C is small in the family's setting, hence essentially small.
  - *Searched.* Neither library nor any roadmap states 2.12. BridgelandStability §2.1 defines stability functions; its
    only rank-and-degree object is Tau Ceti's lattice-theoretic `TauCeti.RankDegree`, with which it says it makes no
    comparison. §7.1 there treats torsion pairs in general. WeakStabilityConditions §0.1 has no library carrier, so the
    filed i·r comparison stays prose (report).
  - If AbelianCategoriesWithLengthPartII's design states the bridge elsewhere or not at all, 2.13 cites it there or
    states it as its first clause, as TensorAbelianEnvelopes' brief does for its G3.

## Suppliers

The filing asks no supplier for an addition, and none is needed. Every supplier item cited was read where it stands, in
the supplier's filed text on the board (report, "Supplier contracts"):

- **AbelianCategoriesWithLength** (#45546; design job #46901, no README yet; not in the merge order):
  - §1(a), (c), (d): the definition, [subobjects], [quotients], [abelian], the lattice of cuts;
  - §3(g): the abelian case, used in (1.1) and 2.13;
  - §4(a), (b), (d), (e), (f), (g): charges and their rules, lengths, rank, rel and rd, inequalities, the ranked
    criteria (a mono that does not raise the rank is iso), and complete lengths for Metric.
- **AbelianCategoriesWithLengthPartII** (#45547; design job #46900; not in the merge order):
  - §1(a), (b), (f): maps on a domain, PP maps, links and transport;
  - §3(b), (d): transfer of subobjects and existence of data (5.6);
  - §4(a): "complete on U" for a charge (TorComplete);
  - §4(b): the charge from an additive function on objects (5.8); (i) with its G3 bridge for 2.13;
  - §5(a), (d), (e): reflection, exactness and the links of subobjects and quotients ((5.1), (6.4)).
- **TensorAbelianEnvelopes** (#45601; design job #47178; not in the merge order):
  - (1.1), (1.3), (1.4), (1.6)–(1.10), (1.15);
  - (2.2), (2.3);
  - (3.2), (3.3), (3.5);
  - (4.1), (4.2), (4.5)–(4.9), (4.11).
- **TensorAbelianEnvelopesPartII** (#45602; design job #47189): (1.1) equality of maps and of Sym structures, (1.3)
  composites, (2.2) the tensor product lifted along a faithful functor.
- **TensorAbelianEnvelopesPartV** (#45605; submitted brief, no design job yet): (1.1), (1.2) relabellings, (5.2) the
  lift along a full and faithful map, (5.3), (5.4) the replacement along a section of links and its strictness. Its
  (5.6) is not used.
- **Mathlib** (pinned; names verified): `CategoryTheory.Abelian`, `CategoryTheory.ObjectProperty.IsSerreClass`,
  `CategoryTheory.ObjectProperty.rightOrthogonal`, `CategoryTheory.ObjectProperty.leftOrthogonal`,
  `CategoryTheory.Abelian.TorsionTheory`, `CategoryTheory.ShortComplex.ShortExact`, `Complex.arg`.
- **Tau Ceti** (pinned; names verified): `TauCeti.AbelianK0`, `TauCeti.AbelianK0.of`,
  `TauCeti.AbelianK0.AdditiveInvariant`, `TauCeti.AbelianK0.lift` (CategoryTheory/GrothendieckGroup/Abelian.lean);
  `CategoryTheory.StabilityFunction` (CategoryTheory/Abelian/StabilityFunction.lean).
- **Roadmaps on main, comparisons only, never on a Needs line**, each section read:
  - WeakStabilityConditions §0.1 (weak stability functions and the zero-charge subcategory);
  - BridgelandStability §2.1 (stability functions), §7.1 (torsion pairs);
  - SlopesOfHermitianVectorBundles §§1.1, 1.2, 1.7 (degree, sub-bundles, the degree of a tensor product);
  - ArakelovGeometryAndAbelianHeights §1.1 (Hermitian vector bundles over the integers);
  - VectorBundlesAndIsocrystals, "Saturation and torsion degree on the geometric curve" (a generic injection of
    bundles has nonnegative degree defect, zero exactly for an isomorphism);
  - StableHomotopyKTheory §4.23 (permutative strictification);
  - DiagrammaticCoherence §2.1 (the planar comparison).

## Consumers

Board targets that cite this part by its filed item numbers (issue bodies read as data; counts in the report):
- **CoherentArithmeticCategoriesPartII** (#45713): (1.1), (1.2), (1.4)–(1.7), (1.9)–(1.11), (2.1), (2.3), (2.4),
  (2.6), (2.7), (2.9), (3.3).
- **CoherentArithmeticCategoriesPartIII** (#45714): (1.1), (1.2), (1.5), (1.7)–(1.10), (1.12), (1.13), (2.1)–(2.4),
  (2.6)–(2.9), (2.11), (3.3).
- **CoherentArithmeticCategoriesPartV** (#45716): (1.1), (1.2), (1.4), (1.7)–(1.10), (3.1), (3.3). Its realization of
  a chart is a strict coherent arithmetic category, and it applies the replacement.
- **CoherentArithmeticCategoriesPartIV** (#45715) names (3.3) in the family's headline list only. Its charts carry no
  category of bundles.
- **PlacesAndFreshTilts** (#45870): (1.1), (1.9), (1.13), (2.2)–(2.6). **PlacesAndFreshTiltsPartII** (#45871): (1.1),
  (1.9), (1.13), (2.4)–(2.8).
- **Likely later consumers:** OppositeLengthCategories' third part (degrees of dual subobjects of bundles), and the
  roadmap on limits of categories of bundles along ultrafilters that FunctorsOnRankUltraproducts names. Neither is on
  the board.
- **End goal named by the filing:** RankAndOrderOfVanishing (#7620). Its README does not mention coherent categories,
  so the link stays in prose.

## Sources

Every text below was read through the sources service. None is missing, and no references request was made.

- **OAI26lib**: OpenAI, the formal library of the openai/math repository at commit 25d68c0, Apache-2.0, licence class
  author-page, certified. Same key as in the collection's other packages; keyed here by C03/Coh/Defs.lean.
  - Restated, under lean/OAI/NumberTheory/BSD/RADCOM:
    - C03/Coh/{Defs, MapDefs} (§1), with Cat/Defs.lean for the last clause of (1.4);
    - C03/Coh/{Basic, Mul} (§2);
    - C03/Strict/Signature and C03/Strict/Proof, theorem `strictifier` (§3);
    - C03/Strict/{Labels, Add, Tensor} (§4);
    - C03/Strict/{Alias, Lift, Draft, Sub, Tag, Transport, Inverse, Proof} and Cat/Maps/TensorReflect (§5);
    - C03/Strict/{Adjust, Aligned, Normal, Proof} (§6).
  - All 21 files were read at that commit. Every filed Source line range lands on the declaration it names. No file
    has `sorry`, `admit`, an axiom or `native_decide` (report, table).
  - The files are machine-written and unrefereed. They are consulted as text for definitions and routes, never built,
    and cited by file and declaration name.
- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19,
  2026 edition (M3). Same repository and commit, author-page, certified. Printed pages equal the page positions (running
  heads checked). Compared only:
  - the opening of §5.1 and Definition 5.2 "Coherent arithmetic category" (p. 488);
  - Definition 5.3, Lemma 5.4 (its proof), Definitions 5.5 and 5.6 (p. 489);
  - Definition 5.34 "Forms of a generic object" (p. 503).

  The filed line against M3 was checked item by item: ℚ-linearity, lexicographic positivity, the supremum degree with
  −∞, boundedness and the two metric conditions, saturation in bundles only, and the coherence identifications at the
  start of §5.1. All agree.
- **Roadmaps:** the five suppliers at their filed texts and triage briefs on the board, and the roadmaps on main listed
  under Suppliers, read at the cited sections.
- No book or paper is needed. The written-here items are (3.4), 2.12, 2.13, the Checks and the comparisons. Each has a
  complete route from Mathlib, Tau Ceti, the cited supplier sections and earlier items (report, "Check of the filed
  mathematics").

## Risks

- **R1, all five suppliers are board-only.**
  - AbelianCategoriesWithLength I, II and TensorAbelianEnvelopes I, II have accepted briefs and open design jobs, but
    no README. TensorAbelianEnvelopesPartV has a submitted brief only. None is in the merge order, nor on main, nor in an
    open pull request.
  - Their ids may change (AbelianCategoriesWithLengthPartII's L.N form, C4). The section check reads none of them, so
    citations take the bare form while that lasts (C4).
  - Placement: this roadmap comes after all five, and so after AbelianCategoriesWithLengthPartIII, which
    TensorAbelianEnvelopesPartV needs. It comes before CoherentArithmeticCategories II–V and PlacesAndFreshTilts I, II.
    The placement is the intake's task.
- **R2, Suggested.lean has no pinned base except 2.12.** Neither library has additive categories with cuts, strict
  tensor products in the family's sense, maps with a domain, links, Sym or Strict maps. The acceptance test needs the
  suppliers' definitions in their roadmaps' form (C8). 2.12 is the one headline stated against pinned Mathlib and Tau
  Ceti alone.
- **R3, equalities of objects.** The content of §§3, 5, 6 is equalities of objects, arrows and functors (C1). In a
  Mathlib category these need `CategoryTheory.eqToHom`, or the family's typing of arrows. Weakening them to
  isomorphisms would break every consumer.
- **R4, the theorem before its proofs (C3).** (3.3) is stated in Layer 3 and proved in Layers 5 and 6. A reviewer who
  asks for the proof edge is answered by the precedent of C3. The forward edge would make no cycle.
- **R5, chosen data (C7).** The library defines sat, lift, transport, meet and join by `Classical.epsilon` or
  `.choose`, and fixes labels, sums, products, subobjects and tags by `.choose`. Copying those definitions into
  `Suggested.lean` would be refused by the gate. The README states them as choices, and the Lean statements quantify
  over the datum.
- **R6, 2.13 depends on a bridge in a supplier.** The identification of short exact pairs with Mathlib's
  `ShortComplex.ShortExact` is AbelianCategoriesWithLengthPartII's G3, not yet designed. If it is dropped there, 2.13
  states it (G1).
- **R7, sources.** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its own
  route, and they are cited as locators and for comparison. Both are legally readable (Apache-2.0, on the authors'
  repository). The library's import closure was not traced for `sorry`; the status wording of C10 does not need it.
  No text is missing.
