Verdict: design
Name: PositivePrimitiveCategoriesOfDiagrams
Base: none
Owner: none

# Positive primitive categories of diagrams: rank data of quiver diagrams in additive categories with a length, the universal abelian ranked category of a diagram, and a criterion for a strict symmetric tensor product on it

## Scope

This target was filed as board issue #46074 and is the whole roadmap: it has one part. The filed text,
`packages/PositivePrimitiveCategoriesOfDiagrams/filed.md`, is the specification. The report
(`reports/TARGET-PositivePrimitiveCategoriesOfDiagrams.md`) records the searches, the check of every supplier citation
against the supplier's filed text, the check of the library names, and the check of the filed mathematics.

**Why `design`.** The roadmap's objects are new to the collection:
- diagrams of the shape of an arbitrary quiver in an additive category with cuts;
- formal terms built from the edges, and the rank data of a diagram (the length of the image of every term's value);
- positive primitive formulas as data, and their values;
- the seed of a diagram and the categories it generates;
- universal diagrams (positive primitive categories), and functors of two variables on generated categories;
- whiskering edges, the grid condition, and the tensor criterion (B).

Nothing on main, in the open roadmap pull requests, on the board or in the pinned Mathlib and Tau Ceti states any of
these (report, "Searches"). The roadmap builds on two board families, AbelianCategoriesWithLength (Parts I–III) and
TensorAbelianEnvelopes (Parts I–IV, VI), but continues neither in its own direction: those families own categories with
cuts, lengths, seeds, simulations, tensor products and the abelian envelope, and this roadmap applies them to diagrams. So
it is a new roadmap, not a Part II. Every one of those suppliers' triage briefs already lists this target as a consumer,
with the sections it cites here.

**Not a merge.** No open target or design plans the same theory. These are the nearest; each shares a supplier or an
idea, not an object:
- **TensorAbelianEnvelopesPartIV** (target #45604, design job #47209) is a supplier: it owns the abelian envelope
  (E1)–(E12). Its triage brief made the filed (3.6) here its own general statement G1, item 4.11 (extension of
  transformations along a spanning map). It asked that this roadmap cite 4.11 rather than state (3.6) again (C3 below).
- **UniversalAbelianTensorFactorizations** (open PR #6766) builds, for an additive functor F : D → C into an abelian
  category, Freyd's free abelian hull, its Serre-kernel quotient A(F), and their monoidal structure. That is the route of
  M3 5.10.3.1, which this filing explicitly does not take: here no free abelian category is formed, the datum is rank
  data, not a functor, and the universal problem runs over all abelian ranked targets with proportional ranks.
- **MotivesAndAlgebraicCycles** §§5.1, 5.2, 5.6 (open PR #6633) treat Nori's diagram category of a representation in
  finite-dimensional vector spaces. That is another universal problem, linear over a field and with a fibre functor (filed
  (3.10)). Tau Ceti has `Prefunctor.DiagramCoalgebra` and `Prefunctor.exists_subquotientHull_diagramLift` for it.
- **DimensionModulesAndDefinableSubspaces** §§8.1, 8.2 (open PR #7645) treat labelled formulas over a ring, with matrix
  equations and outputs, and the length formula of its 8.2(b). They are the module counterpart of the filed (2.3), (2.5).
  The filing proves no comparison and asks for none.
- **AbelianCategoriesWithLengthPartIV** §4(e) uses Mathlib's Serre quotient in a different construction. It is cited
  here for comparison only, as filed.
- **CoherentArithmeticCategoriesPartV** (#45716) shares TensorAbelianEnvelopesPartIV as a supplier, not an object. Its
  brief says the same.
- **FunctorsOnRankUltraproducts** I–V, **TensorCompatibleDegreeExtensions**, **RecordingOnMatchedPairs**: other
  constructions on additive categories with a length (rank ultraproducts, carpets, matched pairs). There is no common
  object.

**What this roadmap owns.** Five layers from the filed §§1–5, each named by its mathematics. The order is forced by the
dependencies, not taken from a source: §2 needs the terms and ranks of §1; §3 needs the formulas of §2 (the seed, the
display and well-definedness, (2.6)); §4 needs the generated categories of §3 ((3.4), (3.5)); §5 needs §§1–4.
- **Layer 1, diagrams of quivers, terms and rank data (filed §1, items 1.1–1.6).**
  - Quivers (Mathlib's `Quiver`).
  - Diagrams, morphisms of diagrams, composites with a map and sums.
  - Formal sums of vertices and terms (syntax without scalars), tests and rank data.
  - The calculus of morphisms and of transport along links.
  - The rules for rank data: bounds, invariance under isos, behaviour under PP maps and short exact families, and
    additivity on sums.
- **Layer 2, positive primitive formulas (filed §2, items 2.1–2.6).** Pair, copair and sum terms; the lemma (2.2);
  formulas as data and their values; the calculus ⊤, ⊥, image, sum, box, preimage, meet; the length of a value from rank
  data (2.5); scaling, and the transfer of inclusions and equalities to a scaled diagram in a ranked category (2.6).
- **Layer 3, generated categories, universal diagrams and Theorem (A) (filed §3, items 3.1–3.10).**
  - The definition (U1)–(U6) of a universal diagram and of a positive primitive category (3.1).
  - The seed of a diagram, with weak pullbacks (3.2), and the strict display of a scaled diagram (3.3).
  - Generated categories, with their existence from a vertex of rank zero (3.4), and maps and transformations out of
    them (3.5).
  - The envelope of a generated category (3.7), Theorem (A) (3.8), uniqueness up to equivalence (3.9, written here), and
    the remarks (3.10).
  - Filed (3.6) is not owned here (C3).
- **Layer 4, functors of two variables on generated categories (filed §4, items 4.1–4.4).** Functors and
  transformations determined on generators; sums of functors; functors of two variables, their flips and composites;
  uniqueness and extension of their transformations from generators.
- **Layer 5, whiskering edges, the grid condition and Theorem (B) (filed §5, items 5.1–5.10).**
  - Whiskering and symmetry edges, coherence (C1)–(C9), strictness (S1)–(S5) and the grid condition (G1)–(G4).
  - Theorem (B) (5.5).
  - Families of functors and their lifts (5.6), rows and models (5.7).
  - From the grid condition to rectangles of product length (5.8), the laws (5.9), and the envelope (5.10).
- Filed §6 states nothing. It describes the use of (B) and belongs in the README's paragraph on consumers.

**Boundaries.** These are owned elsewhere and imported by name and section, never restated:
- AbelianCategoriesWithLength with AbelianCategoriesWithLengthPartII and AbelianCategoriesWithLengthPartIII: additive
  categories with cuts, lengths, maps, PP maps, links, transformations, seeds, displays, simulations and the map out of
  a simulation.
- the TensorAbelianEnvelopes family (TensorAbelianEnvelopes and its Parts II, III, IV and VI): strict symmetric tensor products
  and their classes; whiskering data and their extension theorem; induced arrows of subquotients and the rules for total
  maps; the abelian envelope (E1)–(E12); the extension of transformations along a spanning map (TensorAbelianEnvelopesPartIV
  4.11); pulled-back lengths.
- Mathlib: `Quiver`, `Prefunctor`, `CategoryTheory.Paths`, `CategoryTheory.Free`, `CategoryTheory.Mat_`, the monoidal
  and braided laws named in (5.2), and `CategoryTheory.ObjectProperty.IsSerreClass` with `isoModSerre`.
- Tau Ceti: `TauCeti.QuiverRep`, `TauCeti.subquotientHull`, `Prefunctor.DiagramCoalgebra`, `Prefunctor.diagramLift`,
  `Prefunctor.exists_subquotientHull_diagramLift` and `CategoryTheory.Functor.reconstructionEquivalence`. All are named
  for comparison, and none is used in a proof (filed Sources).
- Not in this roadmap, as filed: Freyd's free abelian category, the Serre quotient by objects of length zero, and any
  comparison of B with them, with M3's interval category or with Nori's diagram category. A later part could state the
  first comparison, citing UniversalAbelianTensorFactorizations. This one does not.

### Constraints (binding on the design)

- **C1, ids and layers.** Filed item (n.m) becomes item n.m of Layer n, with the filed letters (a), (b), … and the
  clause labels (U1)–(U6), (C1)–(C9), (S1)–(S5), (G1)–(G4) unchanged. The new general statements take new numbers and
  never renumber filed ones: G1 is 3.11, G2 and G3 are 5.11 and 5.12 (Final targets). No board target cites this roadmap
  by number yet, so the filed numbering is kept for the source's Lean locators and for the roadmap on marked restriction
  families, which will cite (3.8) and (5.5).
- **C2, the theorem before its proof (Layer 5).** The filed (5.5) states (B) before the items that prove it ((5.6)–(5.10)).
  Follow the precedent of TensorAbelianEnvelopesPartIV R3:
  - 5.5 states (B), and its *Needs:* line lists only 5.1–5.4, 3.1 and the suppliers;
  - the proof is a closing item that cites 3.4, 5.8(f), 5.9(d) and 5.10, and names 5.5;
  - so no item cites a later one and nothing forms a cycle.
  - (3.8) and (3.9) already follow their proof items and need no such split.
- **C3, the filed (3.6) is cited, not stated.** It is TensorAbelianEnvelopesPartIV item 4.11, G1 of that roadmap's triage
  brief: D has [subobjects], j spans, H, K : D → E are total PP maps, and the arrows a_X are natural and carry H(U) into
  K(U). Then there is exactly one transformation H → K with components a_X, and it is invertible when the a_X are iso
  with a_X(H(U)) = K(U).
  - 3.7(a) cites that item.
  - Keep the number 3.6 free, or use it for a one-line pointer with no statement: the design chooses, and nothing cites
    3.6.
  - If TensorAbelianEnvelopesPartIV's design drops 4.11, state it here as 3.6 with the filed route, and with a sentence
    saying where it belongs.
- **C4, citing the suppliers.**
  - Translate the filed forms as follows. "AbelianCategoriesWithLength Part I §n(x)" becomes
    "AbelianCategoriesWithLength §n(x)"; "Part II §" becomes "AbelianCategoriesWithLengthPartII §"; "Part III §" becomes
    "AbelianCategoriesWithLengthPartIII §"; "Part IV §4(e)" becomes "AbelianCategoriesWithLengthPartIV §4(e)".
  - Of the other family: "TensorAbelianEnvelopes Part I §1(1.1)" becomes "TensorAbelianEnvelopes 1.1";
    "Part II §4(4.5)" becomes "TensorAbelianEnvelopesPartII 4.5"; and likewise for Parts III, IV and VI. Written
    literally, the filed forms would point into the first part of each family.
  - Never write a roadmap name followed by a comma and a locator word ("Part", "§", "Theorem").
  - All eight suppliers are board-only: none is on main, none is in an open pull request, none is in the merge order.
    While that lasts, their citations on *Needs:* lines and in Dependencies paragraphs take the bare form,
    "AbelianCategoriesWithLengthPartIII 3.5; TensorAbelianEnvelopesPartIV 1.6", with the full name before each id and no
    sign. Prose keeps §. No Conventions bullet may contain the literal marker "*Needs:*" followed by signed examples of
    these names.
  - Before submission, check the job's open-pull-requests list. A supplier that has opened a pull request is signed
    again.
  - Cite the suppliers at their filed numbering, which the filed text here matches item by item (report, "Supplier
    contracts"). Their briefs map filed §N(x) of the AbelianCategoriesWithLength parts to L.N(x) and keep the filed (n.m)
    of the TensorAbelianEnvelopes parts as item n.m. Re-check every citation against their designs when those exist.
- **C5, terminology.**
  - "Diagram" is a representation of a quiver. It is MotivesAndAlgebraicCycles' representation of a Diagram, not that
    roadmap's Diagram, which is the quiver itself (filed (1.1)). For a Mathlib category it is `Prefunctor`.
  - "Positive primitive formula" is a datum on a quiver (two formal sums and two terms). It is not a first-order formula
    of `FirstOrder.Language`, and not the labelled formula of DimensionModulesAndDefinableSubspaces §8.1.
  - "Length" is a real monotone charge on cuts (AbelianCategoriesWithLength §4(d)), not Mathlib's composition length;
    "ranked" means strictly monotone.
  - "Exact functor" is a total PP map out of an abelian category (AbelianCategoriesWithLengthPartII §5(d)).
  - The README says each of these once, in its Conventions.
- **C6, the setting of diagrams.**
  - Shapes are Mathlib quivers, with vertices and edges in the lowest universe, as filed.
  - If AbelianCategoriesWithLength's design puts a Mathlib category on a category with cuts, a diagram is a `Prefunctor`
    into it. This removes the source Lean's separate hypothesis that the arrows have the right ends (`Rep.Valid`).
  - Otherwise follow that design's form, and state the ends as part of the datum, never as a free-standing hypothesis of
    each theorem.
  - Terms are an inductive type indexed by source and target formal sums. Their values are defined by recursion.
- **C7, the acceptance test.** `Suggested.lean` states, with `sorry`, no sorry'd data and no `set_option`:
  - Theorem (A) 3.8, the uniqueness 3.9, Theorem (B) 5.5, and G1–G3, the existential ones in Prop form (there exist an
    additive category with cuts with the listed classes and a diagram in it with the listed properties);
  - the simple definitions with bodies: formal sums, terms and their values, tests, rank data, the universal diagram
    (U1)–(U6), whiskering edges, coherence, strictness and the grid condition.
  - The definitions of AbelianCategoriesWithLength, of TensorAbelianEnvelopes and of their parts come from those
    roadmaps' `Suggested.lean`, imported as `TauCetiRoadmap.<Name>.Suggested`, which is the pattern of main.
  - No headline is statable against pinned Mathlib alone (R1).
- **C8, Source lines become declaration names.** The filed Source paragraphs cite the library by line range. The README
  cites files and declarations of OAI26lib, never `line N`. For example:
  - C06/PP/TensorDefs.lean: the class `TensorTheory` with its fields `free` (A) and `tensor` (B); `Braid`,
    `Braid.Coherent`, `Braid.Strict` and `Braid.Grid`.
  - C06/PP/Abel.lean: `free`, `Raw.abel` and `Raw.result`.
  - C06/PP/Defs.lean: `Tree`, `Wire`, `Test`, `cost` and `Free`.
  - C06/PP/Raw.lean: `Generated`, `Raw` and `raw`.

## Final targets

Let Q be a quiver, with vertices and edges in the lowest universe. R, B, D are additive categories with cuts
(AbelianCategoriesWithLength §1(a)); "abelian" is the class [abelian] of §1(c) there; a length is a monotone charge and
"ranked" means that it is strictly monotone (§4(d) there). Diagrams, tests and rank data are those of 1.1–1.3; a
universal diagram with the rank data of e is a diagram satisfying (U1)–(U6) of 3.1, and a positive primitive category of e
is an abelian ranked B with such a diagram. The filed headlines are T1 ((A), (3.9)) and T2 ((B)): the route written is
complete from the cited supplier sections and earlier items.

1. **Theorem (A), existence of a positive primitive category (filed 3.8).** Let R be ranked, e a diagram of shape Q in R,
   and suppose that rk e(x) = 0 for some vertex x. Then there are an abelian ranked B and a diagram b of shape Q in B
   that is universal with the rank data of e.
   - R is not assumed abelian.
   - *Route (filed).* 3.4 gives a ranked C with a diagram c generating C and rank_c = rank_e. TensorAbelianEnvelopesPartIV
     (E1), (E9) and (E10) give the envelope j : C → B with a length that j preserves, for which B is ranked. Then apply
     3.7(e).
   - *Lean:* OAI26lib, C06/PP/Abel.lean, `free`, and the field `TensorTheory.free` of C06/PP/TensorDefs.lean.

2. **Uniqueness up to equivalence (filed 3.9, written here).** Let b in B and b′ in B′ be universal with the rank data of
   e, with B and B′ abelian and ranked. Then:
   - there are total PP maps F : B → B′ and F′ : B′ → B with F∘b = b′ and F′∘b′ = b, which keep ranks;
   - F′∘F and F∘F′ are isomorphic to the identity maps by transformations that are the identity at the b(x), respectively
     at the b′(x), and these transformations are unique with that property;
   - two maps F as in (U4), for the same d and k, are isomorphic by exactly one transformation that is the identity at the
     b(x).
   - *Route (filed).* (U4) with k = 1 gives F and F′; then (U5) and (U6).

3. **Theorem (B), the tensor criterion (filed 5.5).** Assume:
   - the vertices of Q form a monoid, and M is a system of whiskering edges on Q (5.1);
   - R is abelian and ranked, and e is a diagram of shape Q in R;
   - rk e(x) = 0 for some vertex x, and rk e(1) = 1;
   - e is coherent for M ((C1)–(C9) of 5.2);
   - the grid condition (G) of 5.4 holds for (e, b), for every abelian ranked B and every diagram b in B that is
     universal with the rank data of e.

   Then there are an abelian ranked B, with a tensor product, a rectangle structure, Biexact and ProductLength
   (TensorAbelianEnvelopes 1.1, 1.5, 1.6, 4.1), and a diagram b in B that is universal with the rank data of e and strict
   for M ((S1)–(S5) of 5.3).
   - (B) asserts existence only.
   - *Route (filed).* 3.4, 5.8(f), 5.9(d) with TensorAbelianEnvelopesPartII 4.5, and 5.10 with TensorAbelianEnvelopesPartIV
     (E2), (E9), (E10), (E12) and TensorAbelianEnvelopes 4.10.
   - *Lean:* the field `TensorTheory.tensor`; C06/PP/Abel.lean, `Raw.result`.

General statements (principle 3). Each is a final target beside the filed ones, which stay as filed:

4. **G1, Theorem (A) without a vertex of rank zero (item 3.11).** Let Q have at least one vertex, R be ranked, and e be any
   diagram of shape Q in R. Then e has a positive primitive category.
   - *Why.* The filing says that the vertex of rank zero only supplies the zero object that the existence of a
     simulation asks for (AbelianCategoriesWithLengthPartIII §3(e)). So the hypothesis belongs to the route, not to the
     mathematics.
   - *Route.* Let Q⁺ be Q with one isolated vertex x₀ added, and e⁺ the diagram that agrees with e on Q and takes a zero
     object of R at x₀. Then (A) applies to e⁺, and a universal b⁺ for e⁺ restricts to a universal b for e:
     - Ranks. Take a diagram over Q⁺ whose value at x₀ is a zero object. The rank of each of its tests is the rank of a
       test of Q in its restriction, or 0. The translation of terms that deletes the summands at x₀ is the same for every
       diagram, by induction on terms.
     - (U2) and (U4). A diagram d over Q with scaled rank data extends by a zero object of D at x₀, with the same
       scaling, and the map given by (U4) for b⁺ restricts to the one wanted.
     - (U3). b⁺(X) is isomorphic to b(X°), where X° deletes the summands at x₀; a zero object is a subquotient of any
       b(y).
     - (U5) and (U6). The component at x₀ is the unique arrow between zero objects.
   - *Check.* For Q with no vertex there is no positive primitive category: formal sums are nonempty, so (U3) would ask
     that the zero object of B be a subquotient of some b(X), and there is none. So "at least one vertex" cannot be
     dropped.
   - The design may instead allow the empty formal sum, with value the chosen zero object. That route also changes the
     strictness of 3.4, so the adjoined vertex is recommended.

5. **G2, Theorem (B) over a ranked R not assumed abelian (item 5.11).** The statement of 5.5 with "R abelian and ranked"
   replaced by "R ranked".
   - *Why.* The filing records that the four lemmas composing the proof (3.4, 5.8(f), 5.9(d), 5.10) do not ask that R is
     abelian. The abelian hypothesis comes from the Lean's class field, not from the route.
   - *Route.* That of 5.5, unchanged.

6. **G3, Theorem (B) without a vertex of rank zero (item 5.12).** The statement of G2 without the hypothesis "rk e(x) = 0
   for some vertex x".
   - *Route.* If some vertex has rank zero, apply G2. Otherwise build an enlarged datum and apply G2 to it:
     - Adjoin to the monoid an absorbing element 0, and to Q one vertex 0 with one loop ε.
     - Put 0·f = f·0 = x·ε = ε·y = ε and σ(0, y) = σ(y, 0) = ε. Let e⁺ take a zero object of R at 0, and its identity at
       ε.
     - Coherence of e⁺ holds, since every new identity lives at a zero object; and rk e⁺(1) = 1.
     - Grid condition. A universal b⁺ for e⁺ restricts to a universal b for e (as in G1), and (G) for (e, b) gives G_y
       and η_g for y and g in Q. Take G_0 = 0 and η_ε = 1. Relabel each G_y at the single zero object b⁺(0) to the chosen
       zero object e⁺(0): a total PP map can be changed at one zero object by conjugating with the unique iso, and b⁺(0) is
       no b⁺(x) for x in Q, since these have positive rank. Then (G1)–(G4) hold for (e⁺, b⁺); (G4) follows by the
       translation of G1.
     - Apply G2 to e⁺, and restrict b⁺ to Q. It is universal for e as in G1, and it is strict for M because Q is a
       submonoid.
   - The design checks this route against the literal equalities of (G1)–(G3) (R4).

## Suppliers

The filing asks no supplier for an addition. Every supplier statement it cites was read where it stands, in the filed
text of that supplier, and the citations match item by item (report, "Supplier contracts"). All suppliers are board
targets with triage briefs; none has a design; none is in the merge order.

- **AbelianCategoriesWithLength** (target #45546; design job #46901):
  - §1(a), (c), (d): the definition, the classes [subobjects] and [abelian], and the lattice of cuts.
  - §§2, 3(a)–(f): images and preimages; the pair, copair, ⊞ and boxes; the graph criterion; factorisation; sums of
    arrows.
  - §3(g): Mathlib's `CategoryTheory.Abelian`, for the reading of "abelian" in the Scope.
  - §4(a), (b), (d), (e), (f): charges and their rules; lengths, rk and len f; the inequalities; and, in a ranked
    category, len f = 0 exactly when f = 0, as used in (2.6).
- **AbelianCategoriesWithLengthPartII** (target #45547; design job #46900):
  - §1(a), (b), (d), (f), (g), (h): maps, PP maps, their consequences, links with transport, strict additivity and
    embeddings, and transformations.
  - §4(c): lengths along maps; §5(b): an embedding is faithful.
  - §5(d): a total map out of an abelian category is PP exactly when it is exact on short exact sequences, which is the
    "exact functor" of the Scope.
- **AbelianCategoriesWithLengthPartIII** (target #45548; design job #46934):
  - §1(a)–(c): preadditive data, seeds and weak pullbacks, for 3.2.
  - §3(b): displays, for 3.3.
  - §3(e): the existence of a simulation, which needs an object with ⊤ = ⊥, for 3.4.
  - §3(f): the total PP map out of a simulation, for 3.4.
- **AbelianCategoriesWithLengthPartIV** (target #45549): §4(e), for comparison only.
- **TensorAbelianEnvelopes** (Part I; target #45601):
  - 1.1–1.8: the strict symmetric tensor product, with its comparison with Mathlib's `MonoidalCategory` and
    `SymmetricCategory`, and the classes 1.5, 1.6 (rectangle structures, PureRects, FlatRects, Biexact).
  - §4 with 4.1 (ProductLength) and 4.10 (StrictMul carries the strictness (S1)–(S5) along j).
- **TensorAbelianEnvelopesPartII** (target #45602):
  - 1.1: functors that agree on arrows and cuts are equal.
  - 3.3 and 3.6: transformations on sums, and composites of transformations with functors.
  - 4.1–4.3: whiskering data, the laws (L1)–(L9) and the rank test.
  - 4.4: products of cuts are the rectangles.
  - 4.5: the extension theorem, a class argument of 5.9(d) and (B).
  - 4.6(a), (c): uniqueness of the extension, and len M(1).
- **TensorAbelianEnvelopesPartIII** (target #45603): 2.1 and 2.5 (arrows induced on subquotients, through Part IV
  4.11), and 4.4 (the rules for total maps).
- **TensorAbelianEnvelopesPartIV** (target #45604; design job #47209):
  - 1.1: spanning, for (U3).
  - 1.3: extension along j.
  - 1.6 with (E1), (E2), (E3), (E6), (E8), (E9), (E10), (E12): the abelian envelope, the class argument of 3.7(b), (d),
    (e), 3.8, 5.8(f), 5.10 and (B).
  - 4.11, its brief's G1: the filed (3.6) (C3). It is proved there from its 4.6 and 4.8, which this roadmap then no
    longer cites.
  - 1.10(a), its brief's G4: membership in `TauCeti.subquotientHull`, for the Mathlib reading of (U3), if that design
    keeps it; otherwise the reading stays prose.
- **TensorAbelianEnvelopesPartVI** (target #45606): 1.12, the length V ↦ len H(V) pulled back along a PP map (3.4, 3.7(d));
  and the argument of 2.11 for strict preservation of binary sums (3.4).
- **Mathlib** (pinned; every name found in the pinned source, report):
  - `Quiver`, `Prefunctor`, `CategoryTheory.Paths`, `CategoryTheory.Free`, `CategoryTheory.Mat_`;
  - for 5.2, `CategoryTheory.MonoidalCategory.id_whiskerLeft`, `whiskerRight_id`, `tensor_whiskerLeft`,
    `whisker_assoc`, `whiskerRight_tensor`, `whisker_exchange`, `CategoryTheory.SymmetricCategory.symmetry`,
    `CategoryTheory.BraidedCategory.braiding_naturality_left`, `CategoryTheory.BraidedCategory.hexagon_reverse`;
  - for comparison, `CategoryTheory.ObjectProperty.IsSerreClass` and `CategoryTheory.ObjectProperty.isoModSerre`.
- **Tau Ceti** (pinned; for comparison): `TauCeti.QuiverRep`, `TauCeti.subquotientHull`, `Prefunctor.DiagramCoalgebra`,
  `Prefunctor.diagramLift`, `Prefunctor.exists_subquotientHull_diagramLift` and
  `CategoryTheory.Functor.reconstructionEquivalence`.
- **For comparison only, never on a *Needs:* line:**
  - MotivesAndAlgebraicCycles §§5.1, 5.2, 5.6 (open PR #6633);
  - DimensionModulesAndDefinableSubspaces §§8.1, 8.2 (open PR #7645);
  - UniversalAbelianTensorFactorizations (open PR #6766).

## Consumers

- No board target and no roadmap cites this one yet (report, "Consumers").
- The filing names its consumer as the collection's roadmap on marked restriction families, which is not yet filed on
  the board. It takes (A) and (B) through the class of 3.8 (OAI26lib, C06/Transfer/SupplyProof.lean), calls (B) once,
  proves the coherence of the diagram it gives, and takes (G) from another class.
- M3 uses the tensor category of (B) to obtain a section action from its Theorem 7.2 (M3, the paragraph before
  Definition 8.15, p. 832).
- End goal named by the filing: RankAndOrderOfVanishing (open PR), through that roadmap.
- The README's paragraph on consumers holds the filed §6.

## Sources

Every text below was read through the sources service and is recorded in
`packages/PositivePrimitiveCategoriesOfDiagrams/sources.toml`. None is missing, so no `needs-references.toml` was
written.

- **OAI26lib** — OpenAI, the formal library in openai/math at commit 25d68c0, folder
  lean/OAI/NumberTheory/BSD/RADCOM/C06/PP (Apache-2.0; author's repository).
  - Restated as text, by file and declaration (C8); nothing was built.
  - TensorDefs.lean, Abel.lean, Defs.lean and Raw.lean were read, and the filed line ranges of (5.1)–(5.5), (3.4) and
    (3.8) agree with them.
- **OAI26RHE** — OpenAI, *The Riemann hypothesis for elliptic curves over Q and their symmetric powers*, December 19, 2026
  edition (M3; Apache-2.0; author's repository; machine-written, not refereed). For comparison only:
  - Definitions 8.15–8.17 (pp. 832–833);
  - the paragraphs "Minimizing ranks" and "Constructing the tensor product" in the proof of Proposition 8.18 (p. 835;
    the proposition's title is "Transfer of an elliptic action");
  - 5.10.3.1 with Definition 5.73, and the first paragraph of 5.10.3.2 (p. 540);
  - Definition 5.64 (p. 535); Definitions 2.59 (p. 52), 5.5 (p. 489) and 7.13 (p. 722).
- **BVP18** — L. Barbieri-Viale and M. Prest, *Definable categories and T-motives*, Rend. Sem. Mat. Univ. Padova 139
  (2018), read as arXiv 1604.00153v2. For comparison (3.10):
  - the universal abelian category Ab(D) of a quiver, an unnumbered Theorem of the introduction in arXiv v2 (M3 cites the
    published version as Theorem 1.1), proved in §1.3;
  - Freyd's free abelian category, §1.2;
  - pp-pairs, §2.1.
- **BVHP20** — L. Barbieri-Viale, A. Huber and M. Prest, *Tensor structure for Nori motives*, Pacific J. Math. 306
  (2020), read as arXiv 1803.00809v2. For comparison (§5): Propositions 1.4, 1.8, 1.10 and 1.13; Definition 2.1 (tensor
  quivers, which carry relations); Theorems 2.9 and 2.10.
- **Gab62** — P. Gabriel, *Des catégories abéliennes*, Bull. Soc. Math. France 90 (1962), Numdam. For comparison: Chapter
  III, §1, quotient categories (p. 365).
- Freyd's 1966 La Jolla paper is named only as M3 cites it. It is not recorded, since no statement or comparison here
  needs its text; BVP18 §1.2 recalls the construction.

## Risks

- **R1, no pinned base.** Neither library has additive categories with cuts, lengths or the abelian envelope. Every
  headline needs AbelianCategoriesWithLength's and TensorAbelianEnvelopes' definitions in those roadmaps' forms (C7). The
  design cannot complete `Suggested.lean` until those designs exist.
- **R2, all suppliers are board-only and outside the merge order.**
  - AbelianCategoriesWithLength I–IV and TensorAbelianEnvelopes I–IV and VI have triage briefs but no design. Their
    design jobs are blocked on the board.
  - Their numbering may change. The section check reads none of them, so their citations take the bare form (C4).
  - This roadmap has to be placed after TensorAbelianEnvelopesPartIV and TensorAbelianEnvelopesPartVI. That placement
    is the intake's task.
- **R3, the formal setting is fixed elsewhere (C6).** The universal property, 3.4 and (B) assert literal equalities of
  objects and arrows (F∘b = d, strict preservation of binary sums, (G1)–(G3), (S1)–(S5)). How they are stated depends on
  AbelianCategoriesWithLength's design. A setting without literal objects would force 3.1, 3.4 and 5.3–5.5 to be restated
  up to isomorphism.
- **R4, the general statements.**
  - G1 rests on the translation of terms that deletes an isolated vertex with value zero. It is routine but syntactic.
  - G3 rests, in addition, on relabelling a total PP map at one zero object, and on the case split by whether some vertex
    already has rank zero.
  - G2 is the filed route unchanged.
  - If a route fails at a literal equality, the README says so, with the failing equality, and keeps the filed statement
    as the final target. It does not weaken the general statement silently.
- **R5, size.** About ninety numbered clauses in five layers, with the Lean's proof of (B) in four files. The filed
  numbering keeps them; do not split the layers further.
- **R6, sources.** The library and M3 are machine-written and unrefereed. No statement rests on them: each has its own
  route, and they are cited as locators and for comparison. All texts are legally readable (Apache-2.0 on the authors'
  repository; arXiv; Numdam).
