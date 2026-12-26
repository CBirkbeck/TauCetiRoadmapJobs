Verdict: part-ii
Name: AbelianCategoriesWithLengthPartIII
Base: AbelianCategoriesWithLength
Owner: none

# Abelian categories with a length, Part III: seeds of lattices over preadditive categories, their exact realization by subgroups of abelian groups, simulations in additive categories with cuts, and lengths on simulations

Filed as board issue #45548. It is Part III of a four-part roadmap:
- Part I, AbelianCategoriesWithLength (#45546): triage merged (board pull request #46877, verdict `design`); its design
  job #46901 is open and has no design yet.
- Part II, AbelianCategoriesWithLengthPartII (#45547): triage merged (board pull request #46878, verdict `part-ii` on
  Part I); its design job #46900 is open and has no design yet.
- Part IV, AbelianCategoriesWithLengthPartIV (#45549): an open target. It applies this part (§§1(i), 3(e), 4(b), (d), (e)).

The design reads the whole filed text, `packages/AbelianCategoriesWithLengthPartIII/filed.md`. This brief records the
verdict and binds the design to the conventions C1–C8, the general statements G1–G4 and the notes N1–N3 below. The
report (`reports/TARGET-AbelianCategoriesWithLengthPartIII.md`) records the searches, the consumer census, the check of
every filed route and the check of every filed library locator.

The most important items:
- **Part III of AbelianCategoriesWithLength.** Parts I and II have one additive category with cuts and the maps between
  such categories. This part starts from data with no category of groups at all: a preadditive category with a bounded
  lattice on each object and images and preimages along arrows (a *seed*). It proves that a seed is realized by
  subgroups of abelian groups exactly when it has weak pullbacks, builds from a realization an additive category with
  cuts that simulates the seed, and carries real ranks to it as charges and lengths. It cites Part I (§§1–4) and Part II
  (§§1, 2) and is cited by Part IV, so it sits between them.
- **No duplicate and no merge.** No roadmap on main, no open roadmap pull request, no board package or target and
  neither pinned library states seeds, their models, displays or simulations (report, "Searches"). The one roadmap with
  the same construction is DimensionModulesAndDefinableSubspaces §§2.2–2.4 (open pull request #7645). It proves a
  representation theorem for other data, with a value and without bounded lattices. Neither theorem contains the other
  (Scope, "Neighbours"). Every board target that uses seeds or simulations cites this part by section and restates
  nothing.
- **Four general statements (G1–G4).** The realization theorem needs no biproducts (G1). Over an R-linear category every
  model is a model in R-modules (G2). A seed has a simulation exactly when it has weak pullbacks and an object with a
  one-element lattice (G3). The rank–nullity transfer and the charge of a value hold with values in any abelian group
  (G4). Each has its route below, and the filed statements stay final targets as filed.

## Scope

### Why `part-ii`

The filing names itself Part III of AbelianCategoriesWithLength, and it continues that roadmap in its own direction.
Part I defines additive categories with cuts, their calculus, charges and lengths. Part II has maps between them and the
extension of an exact action from a wide additive subcategory. This part has a way to *build* such a category, with a
length, from lattice data alone. Every statement of §§3–4 is about Part I's categories, charges and lengths, and §3(f)
and §4(a) apply Part II §2. Part IV builds rank ultraproducts with this construction. The board's convention for the
later parts of a filed family is a Part II roadmap on the first part; Part II's triage applied it, and Part I's triage
says Parts II–IV "become Part II–IV roadmaps on this base". The name is the filed one.

As a roadmap: "AbelianCategoriesWithLength, Part III: seeds of lattices with weak pullbacks, their realization by
subgroups, simulations and lengths".

### What this part owns

All of it is general mathematics: small preadditive categories and lattices, with no arithmetic.

- **Seeds (filed §1).** Preadditive data with chosen binary biproducts and the lift, descent and sum of arrows (a). A
  seed: a bounded lattice L(A) on each object A (neither modular nor complete), and for f : A → B maps f_* ⊣ f^* with
  (S1)–(S4) (b). Weak pullbacks (c). Models, that is exact realizations by subgroups (d), and the intersection property
  (e). Also:
  - the calculus of a seed, with the box of two lattice elements (f);
  - the consequences for a model: biproducts, joins as sums, the criteria M(f) = 0 and M(f) = M(g), and modularity of
    L(A) (g, with the Remark);
  - excision, and the theorem that excision gives weak pullbacks (h);
  - weak pullbacks from a strictly monotone rank with rank–nullity, with values in a cancellative commutative monoid
    (i).
- **The realization theorem (filed §2).** Every seed with weak pullbacks has a model with the intersection property,
  with groups in universe max(u, v, w). The converse is written here: a seed with a model has excision. So excision,
  weak pullbacks, having a model and having a model with the intersection property are equivalent. The route is the
  filed one: nodes are finite paths of refining edges; F is the filter of sets that hold beyond some extension of every
  node; sections are families of arrows compatible almost everywhere; with the patching lemma, stable nodes, generic
  sections and lifting; and the model is the quotient by the sections that vanish.
- **Simulations (filed §3).**
  - (a) Raw data define an additive category with cuts whose morphisms are all homomorphisms with a good graph.
  - (b) Displays of a seed in an additive category with cuts: strict displays, exact copies, simulations, and the
    intersection property.
  - (c) The calculus of displays.
  - (d) The simulation of a model.
  - (e) The existence theorem: a seed with weak pullbacks and an object Z with ⊤ = ⊥ in L(Z) has a simulation with
    F(Z) = 0 and the intersection property.
  - (f) The displayed arrows form a wide additive subcategory. Every display G of the seed then gives an exact action of
    it, and by Part II §2(c) a total PP map H with H∘F = G on objects, displayed arrows and cuts.
- **Lengths on a simulation (filed §4).**
  - (a) Rank–nullity on the arrows of a wide additive subcategory gives rank–nullity on all arrows, by covers.
  - (b) Values on a seed: real functions, modular, with rank–nullity.
  - (c) The unique charge on a simulation that extends a value.
  - (d) A strictly monotone value gives a length for which the category is ranked.
  - (e) The corollary that combines §1(i), §3(e) and §4(d).

The closing paragraph of the filing states nothing. It says where Part IV and the collection apply the theorem. It goes
into the README's paragraph on consumers.

### What it does not own

- **Part I (AbelianCategoriesWithLength) owns:**
  - additive categories with cuts, (C1)–(C4), ker, im, mono, epi and the lattice of all cuts (§1);
  - the calculus of images and preimages (§2);
  - biproducts, boxes, the graph criterion and the comparison with Mathlib's abelian categories (§3(a)–(c), (g), (h));
  - charges and lengths, and charges built from their values object by object (§4(a), (c), (d)).
- **Part II (AbelianCategoriesWithLengthPartII) owns:**
  - total PP maps (§1(a), (b));
  - wide additive subcategories, exact actions, tests and covers with (C1)–(C5), and the extension theorem (§2).
- **Part IV owns** rank ultraproducts. It applies §§1(i), 3(e), 4(b), (d), (e) here, in its §3.
- **Mathlib owns** Galois connections, subgroups with images, preimages and quotients, filters, the modular lattice of
  subgroups, preadditive and linear categories, binary biproducts, subobject lattices, and the Freyd–Mitchell theorem.
- **Not planned here:** tensor products (TensorAbelianEnvelopes), opposites (OppositeLengthCategories), diagrams
  (PositivePrimitiveCategoriesOfDiagrams), coherent categories (CoherentArithmeticCategories), degree extensions
  (TensorCompatibleDegreeExtensions). Each cites this part and builds its own seeds.

### Neighbours (comparisons, not owners)

- **DimensionModulesAndDefinableSubspaces §§2.1–2.4** (open pull request #7645; merge order 11, before this family).
  Its representation theorem 2.4 uses the same construction: chains of covers, the filter of almost all chains,
  compatible choice, and points modulo null families. It treats other data:
  - objects sorted by finite arities, with matrices over a commutative ring R as arrows;
  - a relative image tA + B and a relative preimage A ∩ t⁻¹B, which exist without ⊥ or ⊤;
  - a monotone real value with (P6) and strictness;
  - the result is R-submodules of the powers of one module.

  Here the arrows are those of any preadditive category, the lattices are bounded, no value is given, and the result is
  abelian groups (R-modules under G2). DimensionModules 2.4 covers the lattice calculus of a discrete valuation ring,
  which has no least or greatest subspace and is outside this part. This part covers any preadditive category with
  bounded lattices, which is outside that one. So neither contains the other, and the construction is planned twice
  only in the sense that two different theorems share a method. The README says so in a Comparison paragraph. DM's
  filter is defined on its chains of covers, not on an arbitrary preorder, so there is no statement to import.
- **ContinuousRankLatticesAndFiltrations §9.1** (open pull request #6941; merge order 6). By §1(g) and G2, the
  subgroups M_u of a model of an R-linear seed over finite arities with R-matrices form a submodule system in the sense
  of 9.1. That is how the collection reads its own application (MatrixSeed). This is a comparison (a Check), not a
  supplier.
- **Mathlib `CategoryTheory.Abelian.freyd_mitchell`.** It starts from an abelian category and gives a full exact
  embedding into modules. Here no abelian category is given, no fullness is claimed, and every existing meet becomes
  an intersection. Mathlib's `CategoryTheory.epi_iff_surjective_up_to_refinements` (Refinements.lean) is the abelian
  form of the "refinement along an edge" idea of Step 1. Both are comparisons only.

### Conventions (binding on the design)

- **C1 (ids; the filed numbering is cited).** Board targets cite the filed numbering with its letters: Part IV cites
  §§1(a)–(c), (i), 2, 3(b), (c), (e), 4(b), (d), (e); TensorAbelianEnvelopes IV and V cite §3(a), and TensorAbelianEnvelopes VI cites
  §§1(a), (b), 3(f); OppositeLengthCategories cites §§1(a)–(c), 3(b), (c), (e);
  CoherentArithmeticCategories V cites §§1(a)–(c), 3(c), (e); PositivePrimitiveCategoriesOfDiagrams cites §§1(a)–(c),
  3(b), (e), (f); TensorCompatibleDegreeExtensions cites §§1(a)–(c), (f), (h), (i) (report, "Consumer census").
  - So each filed section stays one item whose minor id is the filed § number, with the filed letters unchanged: filed
    §N(x) is L.N(x). This is the convention of Part II's triage (its C1).
  - Recommended: 1.1(a)–(i) = filed §1, 2.2 = filed §2, 3.3(a)–(f) = filed §3, 4.4(a)–(e) = filed §4.
  - The general statements take new letters at the end of the item they extend: G1 and G3 as new clauses of 2.2 and
    3.3, G2 as 2.2 or 1.1(j), G4 as clauses of 4.4. No filed letter is renumbered.
  - The README publishes the table filed §N(x) ↔ L.N(x) once, so that consumers can re-point their citations.
- **C2 (layers from the mathematics; the order the dependencies force).** Four layers, named by their mathematics:
  1. seeds of lattices over preadditive categories (filed §1);
  2. the realization of a seed by subgroups (filed §2);
  3. additive categories with cuts from raw data, and simulations (filed §3);
  4. charges and lengths on a simulation (filed §4).

  Dependencies, all downward:
  - §1(f) needs (a), (b); §1(g) needs (d), (f); §1(h) needs (f); §1(i) needs (h).
  - §2 needs §1(b)–(e), and §1(d), (h) for the converse.
  - §3(a) needs Part I §1 only.
  - §3(c) needs §1(a), (f) and §3(b).
  - §3(d) needs §1(g) and §3(a), (b).
  - §3(e) needs §2 and §3(d).
  - §3(f) needs §3(c) and Part II §§1(a), (b), 2(a), (c).
  - §4(a) needs Part I §2 and Part II §2 (covers, (C4)).
  - §4(c), (d) need §3(c), (f), §4(a), (b) and Part I §4(c).
  - §4(e) needs §1(i), §3(e) and §4(d).

  There is no cycle. §3(a)–(c) do not need §2, so the design may put them in Layer 2 or 3. Do not name a layer after a
  file or a section of the source.
- **C3 (formal setting: Part I's).** Part I's triage (its C1, G2) fixes the setting for the family. It recommends
  Mathlib's category theory, a faithful additive functor to `AddCommGrpCat`, and separate universes for objects, arrows
  and groups. This part follows whatever Part I's design fixes:
  - Seeds are stated on a Mathlib category with `Preadditive` (recommended), not on the library's own `Preadd`
    structure. Chosen binary biproducts are data (for example `BinaryBiproductData` for each pair) and are assumed only
    where they are used (G1). Mathlib's `isBinaryBilimitOfTotal` and `IsBilimit.binary_total` are the filed §1(a)
    criterion.
  - Strictness of a display (F(A ⊞ B) = F(A) ⊞ F(B), with the structural arrows) and bijectivity on objects are
    equalities of objects. They are taken with the chosen biproducts of Part I's definition, as filed ("this part keeps
    the equalities").
  - Universes. §2 is stated for objects, arrows and lattices in universes u, v, w, with groups in max(u, v, w).
    §3(d), (e) and §4(e) are stated for every universe that Part I's definition allows. The library's pin to `Type 1`
    is an encoding, not a hypothesis (N2).
- **C4 (citing the base and Part II).** Parts I and II are board designs with no README yet.
  - Cite them at their filed numbering, which this filing matches item by item (report, "Supplier contracts"):
    - Part I §1(a)–(d), §§2, 3(a)–(c), §4(a), (c) (with (i)), (d);
    - Part I §3(g), (h), in Checks and comparisons only;
    - Part II §1(a), (b), §2(a), (c), and (C4) of its "Tests and covers".
  - Re-check every citation against their designs when they exist. Part II's design will renumber its filed §2 as
    L.2 (its C1), for example 3.2(c).
  - While they are board-only, citations on Needs lines and in Dependencies paragraphs take the bare form ("Name 3.4").
    Never write the name followed by a comma and a locator word such as "Part" or "Theorem".
- **C5 (homonyms; Lean names).**
  - "Weak pullback" here is a condition on the lattices (filed §1(c)). It is not Mathlib's
    `CategoryTheory.Limits.HasWeakPullback` (a weak limit of a cospan, Mathlib/CategoryTheory/Limits/WeakLimits).
  - "Seed" is not M3's Definition 3.69 (a polynomial system). "Model" is not a model of a first-order theory.
    "Simulation" and "display" are this part's words.
  - "Length" is Part I's real monotone charge, not `CategoryTheory.length` (C4 of Part I's triage).
  - The README's Conventions say this once. Lean names live in the roadmap's namespace and avoid the library's
    structure names: `Preadd`, `Seed`, `WeakPB`, `Model`, `Excision`, `Raw`, `Display`, `Strict`, `ExactCopy`,
    `Simulation`, `Value`, `Relates`, `Wires`.
- **C6 (the Checks are kept).** The filed Checks are part of the specification, written in the design's own words:
  - §1, the small abelian category with its subobject lattices as a seed with weak pullbacks, using
    `CategoryTheory.Abelian.epi_pullback_of_epi_f`; one-element lattices; S empty in (e);
  - §2, one-element lattices, the least probe, and "the class of the generic section of (A, u) is nonzero iff u ≠ ⊥";
  - §3(f), G = F, and the library's arbitrary value off W, which no law reads;
  - §4, v = 0, and finite-dimensional vector spaces with dimension.

  The new Checks of G1 and G2 below are added.
- **C7 (comparisons stay prose).** M3 (OAI26RHE) is cited by printed number and page as a comparison, never as a route:
  Definition 3.69, the paragraph on modules after Definition 5.5, and "Transport on intervals". Three other comparisons
  are prose and never on a Needs line:
  - Mathlib's `freyd_mitchell`;
  - DimensionModulesAndDefinableSubspaces §2.4, which is earlier in the merge order, so a Check may cite it;
  - ContinuousRankLatticesAndFiltrations §9.1.
- **C8 (the acceptance test).** `Suggested.lean` states the headlines with `sorry`, no sorry'd data and no
  `set_option`:
  - §1(i) (weak pullbacks from a rank);
  - §2 with G1 (existence of a model with the intersection property, as `∃`, the model a structure whose fields are
    data and laws, which is a simple definition), and the converse;
  - §3(e) (existence of a simulation);
  - §4(d) or §4(e) (the length).

  The statements of §§3–4 need Part I's definitions of an additive category with cuts, a charge and a length. Import
  Part I's `Suggested.lean` once it exists. Do not restate those definitions here unless Part I's design asks for it.
  The §1 and §2 headlines need only Mathlib (`Preadditive`, `GaloisConnection`, `AddSubgroup`, `Filter`).

### Notes

- **N1 (the library's form, for Lean notes only).** The library calls an additive category with cuts a `Sheet`. It
  puts all groups in one ambient group, and its arrows form one type with source and target. Its raw data put the
  ambient group as the product of all E_A (Cat/Builder/RawSheet.lean, `sheet`). A display of it is a structure with
  `obj`, `arr` and `cut`. None of this enters a statement (C3).
- **N2 (universe pins in the library).** Raw data (Raw.lean) and the existence of simulations (Simulation.lean) fix
  objects, arrows, lattices and groups in `Type 1`. The realization theorem (Barr.lean, `WeakPB.exists_model`) and
  values (Charge.lean) are universe-polymorphic. The filed §2 universe clause is the library's `Model.{u,v,w,max u v w}`.
- **N3 (status words).** Every filed statement is T1: the route written is complete from Mathlib, Parts I and II and
  earlier sections. The report checked each route (report, "Check of the filed mathematics"). The "written here" items
  are:
  - the Remark and the Check of §1;
  - the converse in §2;
  - the uniqueness in §4(c);
  - the corollary §4(e);
  - the other Checks.

  Each has a complete route in the filing. G1–G4 are also T1, with the routes below.

## Final targets

All hypotheses are the filed ones. A seed is filed §1(a)–(b) (preadditive data with chosen binary biproducts; under G1
for §1(b)–(e) and §2 without biproducts). C, D are additive categories with cuts (Part I §1(a)). Locators are the
filed letters (C1).

1. **The calculus of a seed and of its models (filed §1(f), (g)).** For f, g : A → B:
   - f_* and f^* are monotone and adjoint, with f_*⊥ = ⊥, f^*⊤ = ⊤, f_* preserving ⊔, f^* preserving ⊓,
     (f∘g)^* = g^*∘f^* and 0^* = ⊤;
   - (−f)_* = f_* and (f + g)_*u ≤ f_*u ⊔ g_*u;
   - box(u, v) = fst^*u ⊓ snd^*v equals inl_*u ⊔ inr_*v. It is an order embedding of L(A) × L(B) preserving ⊓, ⊔, ⊤
     and ⊥, with fst_*box(u, v) = u, [f, g]_*box(u, v) = f_*u ⊔ g_*v and (f, g)^*box(u, v) = f^*u ⊓ g^*v.

   In a model:
   - M(A ⊞ B) ≅ M(A) × M(B) carries M_box(u,v) onto M_u × M_v;
   - M_(u⊔v) = M_u + M_v;
   - f_*u ≤ v iff M(f)(M_u) ⊆ M_v; M(f) = M(g) iff (f − g)_*⊤ = ⊥;
   - every L(A) is modular (the Remark: u ↦ M_u is an injective lattice homomorphism into the modular lattice of
     subgroups, Mathlib's `IsModularLattice` instance on `AddSubgroup` of a commutative group).

   T1.
2. **Excision and weak pullbacks from a rank (filed §1(h), (i)).**
   - (h) If f_*(u ⊓ Ker g) = f_*u always implies g_*(u ⊓ Ker f) = g_*u, the seed has weak pullbacks, with witness
     D = A ⊞ B, p = fst, q = snd, w = box(u, v) ⊓ Ker(f∘fst − g∘snd).
   - (i) Let Λ be a cancellative commutative monoid with a preorder, and dim : L(A) → Λ strictly monotone on each L(A)
     with dim(f_*u) + dim(u ⊓ Ker f) = dim u. Then the seed has excision, hence weak pullbacks. For excision, "u ≤ v
     and dim u = dim v imply u = v" suffices.

   T1.
3. **The realization theorem (filed §2; headline).** Every seed with weak pullbacks has a model with the intersection
   property. With objects, arrows and lattices in universes u, v, w, the groups can be taken in max(u, v, w).
   Conversely, a seed with a model has excision (written here). So for a seed these are equivalent:
   - excision;
   - weak pullbacks;
   - having a model;
   - having a model with the intersection property.

   T1. Library: Barr.lean `WeakPB.exists_model`.
4. **Additive categories with cuts from raw data (filed §3(a)).** Let O be a set with Z ∈ O and ⊞ on O. Let E_A be
   abelian groups with E_Z = 0 and E_A × E_B ≅ E_(A⊞B). Let W(A, B) be subgroups of given maps, containing identities
   and the structural injections and projections, and closed under composition. Let good subgroups of each E_A contain
   0 and E_A, be closed under ∩, and be stable under images and preimages of given maps. Then there is an additive
   category with cuts with objects O, zero object Z, biproducts ⊞ and M(A) = E_A. Its cuts are the good subgroups, and
   its morphisms A → B are all homomorphisms whose graph in E_(A⊞B) is good. Every given map is a morphism, and mono
   and epi are injective and surjective. T1.
5. **The calculus of displays (filed §3(b), (c)).** The definitions of display, strict display, exact copy, simulation
   and intersection property. For a display:
   - F(0) = 0 and F(−f) = −F(f);
   - F(u ⊔ v) = F(u) + F(v); im F(f) = F(f_*⊤); ker F(f) = F(f^*⊥);
   - strict displays carry lifts, descents, boxes and (id, f)_*⊤ to their counterparts in C;
   - for an exact copy, u ↦ F(u) is an order isomorphism of L(A) onto the cuts of F(A), and F(f) = F(g) iff
     (f − g)_*⊤ = ⊥, which then forces G(f) = G(g) for every display G;
   - F(f) is mono iff f^*⊥ = ⊥, and epi iff f_*⊤ = ⊤.

   T1.
6. **Existence of simulations (filed §3(d), (e); headline).** A seed (in the universes of C3) with a model and an object
   Z with ⊤ = ⊥ in L(Z) has a simulation F with F(Z) = 0. The simulation has the intersection property if the model
   does. Hence (with target 3) every seed with weak pullbacks and such a Z has a simulation with F(Z) = 0 and the
   intersection property. T1. Library: Simulation.lean `WeakPB.exists_simulation`.
7. **The displayed arrows and the universal map (filed §3(f)).** For a simulation F in C:
   - the arrows F(f) form a wide additive subcategory W (Part II §2(a));
   - for every display G of the seed in D, F(A) ↦ G(A), F(f) ↦ G(f), F(u) ↦ G(u) is a well-defined exact action of W;
   - the total PP map H : C → D of Part II §2(c) extends it.

   T1. Library: Universal.lean `Simulation.universal`.
8. **Rank–nullity from a wide additive subcategory (filed §4(a)).** Let W be a wide additive subcategory of C and
   e_X(U) a real number for each object X and each cut U of X. If e_Y(f(U)) + e_X(U ∩ ker f) = e_X(U) holds for every f
   in W, it holds for every morphism of C. Route: the graph cover of Part II (C4), and three uses of the rule. T1.
   Library: Charge.lean `Wires.nullity`.
9. **Charges and lengths on a simulation (filed §4(b)–(d); headline).** Let F be a simulation of a seed in C and v a
   value: real, modular on each L(A), with v(f_*x) + v(x ⊓ Ker f) = v(x).
   - There is exactly one charge q on C with q(F(u)) = v(u).
   - If v is strictly monotone on each L(A), C has a length for which it is ranked and len F(u) = v(u).

   T1. Library: Charge.lean `exists_charge`, `exists_length`. Uniqueness is drawn here from Part I §4(c).
10. **The corollary (filed §4(e)).** A seed in the universes of C3, with an object Z with ⊤ = ⊥ in L(Z) and a value
    strictly monotone on each L(A), has a simulation F in an additive category with cuts ranked by a length, with
    F(Z) = 0, the intersection property, and len F(u) = v(u). T1, combined here from targets 2(i), 6 and 9. This is the
    form Part IV §3(b) uses.

The definitions of filed §1(a)–(e) and §3(b), and the Remark of §1(g), are the language of these targets and are
stated in full.

### General statements beside the filed ones (principle 3)

- **G1 (the realization theorem without biproducts).**
  - *Statement.* Define seeds, weak pullbacks, models and the intersection property (filed §1(b)–(e)) over any category
    with `Preadditive`, with no chosen biproducts. Then every seed with weak pullbacks has a model with the
    intersection property, in universe max(u, v, w), and every seed with a model has excision.
  - *Route.* Steps 1–7 of filed §2 never use ⊞. They use:
    - additivity of composition, for Γ(X) and for the action of arrows;
    - (S2)–(S4), for Γ_w(X);
    - (S1), for preimages;
    - weak pullbacks, in Step 5.

    The converse uses only the model laws.
  - *Where biproducts are needed.* §1(f), the join clause and the Remark of §1(g), §1(h) and §§3–4.
  - *Check, written here (biproducts are needed for the Remark).* Take one object A with Hom(A, A) = ℤ and L(A) = N₅,
    the pentagon, which is not modular. Put n_* = n^* = id for n ≠ 0, 0_*u = ⊥ and 0^*v = ⊤. Then (S1)–(S4) hold.
    Weak pullbacks hold: for n_*u ≤ m_*v with n, m ≠ 0, take p = m, q = n, w = u; if n = 0, take p = 1, q = 0, w = u;
    if m = 0 ≠ n, then u = ⊥ and w = ⊥ works. So this seed has a model, and L(A) is not modular. Hence in G1 a model
    need not carry ⊔ to +, and the Remark needs ⊞.
  - *Why.* The general form is the one a library wants on Mathlib's `Preadditive`. Consumers with biproducts lose
    nothing. The filed §2 stays a final target as filed.
- **G2 (models over a linear category are models in modules).**
  - *Statement.* Let R be a ring, the category R-linear (Mathlib `CategoryTheory.Linear R`), and M a model of a seed on
    it. Then:
    - r·x = M(r·id_A)(x) makes each M(A) an R-module;
    - each M(f) is R-linear and M(r·f) = r·M(f);
    - with biproducts, the isomorphism M(A) × M(B) ≅ M(A ⊞ B) of §1(g) is R-linear;
    - every M_u is an R-submodule exactly when (r·id_A)_*u ≤ u for all r, A and u.
  - *Route.* r ↦ M(r·id_A) is a ring homomorphism R → End(M(A)): use functoriality, additivity and bilinearity of
    composition, then Mathlib's `Module.compHom`. Next, M(f)∘M(r·id_A) = M(r·f) = M(r·id_B)∘M(f). Finally
    M(r·id_A)(M_u) = M_((r·id_A)_*u), which lies in M_u iff (r·id_A)_*u ≤ u, by the order clause of a model.
  - *Check, written here (the condition on the lattices is needed).* Over R = ℚ, take one object A with
    Hom(A, A) = ℚ and L(A) = ℤ ∪ {±∞}. Put q_*u = u − v₂(q) and q^*v = v + v₂(q) for q ≠ 0, with ±∞ fixed, 0_*u = −∞
    and 0^*v = +∞. Then (S4) is the ultrametric inequality v₂(q − q′) ≥ min(v₂(q), v₂(q′)). Put M(A) = ℚ,
    M_u = 2^(−u)·ℤ_(2), M_(+∞) = ℚ and M_(−∞) = 0. This is a model, and the M_u are not ℚ-subspaces;
    (1/2)_*u = u + 1.
  - *Why.* The collection's own application (filed closing paragraph: MatrixSeed and Representation) reads the model
    of a ℚ-linear seed over finite index sets as ℚ-subspaces of the powers of one ℚ-vector space. That reading is G2
    with ⊞ (M(I) ≅ M(1)^I). With it, the comparison with ContinuousRankLatticesAndFiltrations §9.1 is exact.
- **G3 (simulations exist exactly under the filed hypotheses).**
  - *Statement.* For a seed in the universes of C3, these are equivalent:
    - it has weak pullbacks and an object Z with ⊤ = ⊥ in L(Z);
    - it has a simulation in some additive category with cuts.
  - *Route.* (⇒) is target 6. For (⇐), let F be a simulation in C. Then M(A) = M(F(A)), M(f) = F(f) and M_u = F(u) is
    a model: the display laws are the model laws, and the first exact-copy clause is the order clause. So the seed has
    excision (target 3) and weak pullbacks (target 2(h)). The zero object of C is F(Z) for exactly one Z, and
    F(⊤_Z) = M(0) = 0 = F(⊥_Z) gives ⊤ = ⊥ by the exact-copy clause.
  - *Why.* It shows that neither hypothesis of §3(e) can be dropped. It gives OppositeLengthCategories, CoherentArithmeticCategories V and
    PositivePrimitiveCategoriesOfDiagrams an exact criterion.
- **G4 (values in any abelian group).**
  - *Statement.* §4(a) holds with e_X(U) in any abelian group (any cancellative commutative monoid). §4(b), (c) hold
    for values and charges with values in any abelian group G.
  - *Route.* §4(a) cancels κ and uses no order. §4(c) uses (I.1) and (I.2) of Part I §4(c), which hold for G-valued
    charges by Part I's G1 ("charges with values in any abelian group"). §4(d), (e) keep ℝ.
  - *Condition.* G4 for §4(b), (c) depends on Part I's design stating its G1. If it does not, state G4 for §4(a) only,
    and keep §4(b), (c) real.

## Suppliers

- **AbelianCategoriesWithLength (Part I; base; board design #46901, no README yet).** Cite bare while board-only (C4).
  The filed citations were checked against Part I's filed text (#45546) and match:
  - §1(a) with (C1)–(C4): the zero object, chosen biproducts, the faithful functor M and the cuts, with (C4), the graph
    rule, used in §3(a);
  - §1(b)–(d): ker, im, mono, epi; the lattice of all cuts;
  - §2: images and preimages, the identity f(V ∩ f⁻¹U) = f(V) ∩ U used in §4(a), kernels;
  - §3(a)–(c): matrices, boxes U ⊞ V and graphs;
  - §3(g), (h): the relation with Mathlib's abelian categories, in the Check of §1 only;
  - §4(a), (d): charges, lengths, ranked;
  - §4(c): (I.1) existence of a charge from object-wise modular functions with rank–nullity, (I.2) its uniqueness, and
    (I.3) = §4(c)(i), strict monotonicity from the objects.
- **AbelianCategoriesWithLengthPartII (board design #46900, no README yet).** Cite bare while board-only. Checked
  against #45547:
  - §1(a), (b): total PP maps;
  - §2(a): wide additive subcategories and exact actions;
  - §2(c): the extension theorem, used in §3(f);
  - "Tests and covers", (C4): (Γ_f, pr₁, pr₂) is a cover of f, used in §4(a).
- **Mathlib (pinned; each name read where it stands):**
  - `CategoryTheory.Preadditive`, `CategoryTheory.Linear` (G2), `CategoryTheory.Limits.BinaryBiproductData`,
    `CategoryTheory.Limits.isBinaryBilimitOfTotal` and `CategoryTheory.Limits.IsBilimit.binary_total`
    (Mathlib/CategoryTheory/Preadditive/Biproducts.lean), for §1(a);
  - `GaloisConnection`, for §1(f);
  - `AddSubgroup.map`, `AddSubgroup.comap`, the `IsModularLattice` instance on subgroups of a commutative group
    (Mathlib/Algebra/Group/Subgroup/Order.lean, additive form by `to_additive`), `QuotientAddGroup.mk'`, `Filter`,
    `Module.compHom` (G2);
  - for the Check of §1: `CategoryTheory.Subobject`, `CategoryTheory.Subobject.exists`,
    `CategoryTheory.Subobject.pullback`, `CategoryTheory.Subobject.existsPullbackAdj`,
    `CategoryTheory.Abelian.epi_pullback_of_epi_f`;
  - comparisons only: `CategoryTheory.Abelian.freyd_mitchell` (Mathlib/CategoryTheory/Abelian/FreydMitchell.lean),
    `CategoryTheory.epi_iff_surjective_up_to_refinements`, and `CategoryTheory.Limits.HasWeakPullback` (a homonym, C5).
- **Tau Ceti (pinned).** Nothing is needed. `CategoryTheory.Subobject.isModularLattice` is the Tau Ceti form of the
  modularity behind the Check of §1, as Part I §3(g) uses it.
- **Comparisons, not suppliers:**
  - DimensionModulesAndDefinableSubspaces §§2.2–2.4 (open pull request #7645);
  - ContinuousRankLatticesAndFiltrations §9.1 (open pull request #6941).
- **Additions.** The filing asks no supplier for an addition, and none is needed. Two items could be argued to belong
  to the base, and both stay here as filed:
  - §4(a) is about wide additive subcategories only. No consumer cites it from Part II, and Part II's filed §4 does not
    state it.
  - §3(a) is a construction of Part I's categories. TensorAbelianEnvelopes IV and V cite it as "Part III §3(a)".

## Consumers

Board targets that cite this part (filed letters, C1; report, "Consumer census"):
- **AbelianCategoriesWithLengthPartIV (#45549):**
  - §1(a)–(c), (i) (its (R1));
  - §2;
  - §3(b), (c), (e) (its (R2));
  - §4(b), (d) (its (R3)) and §4(e), in its §3(a), (b).
- **TensorAbelianEnvelopes:**
  - Part IV (#45604): §3(a);
  - Part V (#45605): §3(a);
  - Part VI (#45606): §§1(a), (b), 3, 3(f).
- **OppositeLengthCategories (#45683):** §§1(a)–(c), 3(b), (c), (e). Its §2 rests on §3(e).
- **CoherentArithmeticCategories Part V (#45716):** §§1(a)–(c), 3(c), (e).
- **PositivePrimitiveCategoriesOfDiagrams (#46074):** §§1(a)–(c), 3(b), (e), (f).
- **TensorCompatibleDegreeExtensions (#46285):** §§1(a)–(c), (f), (h), (i).

The filing's end goal, through these roadmaps, is RankAndOrderOfVanishing (open pull request). The collection also
applies §2 directly outside this family (filed closing paragraph). That use is G2's reading.

## Sources

Every text below was read through the sources service. None is missing, and no references request was made.
`packages/AbelianCategoriesWithLengthPartIII/sources.toml` records both keys (0 problems on `sources check`).

- **OAI26lib.** OpenAI, the formal library of the openai/math repository, at commit 25d68c0, Apache-2.0, licence class
  author-page, certified. Same key as in Parts I and II. Machine-written and unrefereed. It is read as text and cited
  by file and declaration name, never by line.
  - Files restated, under lean/OAI/NumberTheory/BSD/RADCOM/Cat/Builder:
    - §1: Seed, PreaddPlus, SeedBasic, SeedPlus, Model, SeedPullback;
    - §2: Barr (the key file);
    - §3: Raw, RawBasic, RawSheet, RawAPI, Display, DisplayAPI, ModelRaw, Simulation, DisplayWires, Relates, Universal;
    - §4: Charge.
  - Located, not restated:
    - Cat/Defs, Cat/Length and Cat/Length/Build (Part I);
    - Builder/Wires, Test, WireTests and Extend (Part II);
    - C02/Window/Exact/MatrixSeed and Representation (the collection's own use).
  - All 28 files were read. Every filed line range lands on the declaration it names, and none has a `sorry`, an
    `admit` or an axiom (report).
- **OAI26RHE.** OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers*, December 19,
  2026 edition (M3), same repository and commit, author-page, certified. Printed pages equal page positions. Compared
  only (C7):
  - Definition 3.69 (p. 189), where "seed" means another notion;
  - the paragraph on modules after Definition 5.5 (p. 489), which cites the Freyd–Mitchell theorem as [Mit, VI, §7,
    Theorem 7.2 and Metatheorem 7.3];
  - "Transport on intervals" (pp. 505–506).
- **Mitchell's book** ([Mit]) is named only through M3's citation. It is not a source, as filed, and no statement needs
  it.
- **No book or paper is needed.** The routes are the filed ones and are complete (report). I found no classical
  publication of the realization theorem in this form. The roadmap's Comparison paragraph names Mathlib's
  `freyd_mitchell` and DimensionModulesAndDefinableSubspaces §2.4.

## Risks

- **R1 (the base is not designed).** Parts I and II have merged triage briefs and open design jobs (#46901, #46900),
  but no design.
  - Their designs may renumber. Part II's brief already maps its filed §N(x) to L.N(x).
  - This brief's citations are to their filed numbering, in the bare form (C4). The design re-checks them when the
    designs land.
- **R2 (merge order).** No part of the family is in the merge order yet. This part must follow Parts I and II and
  precede Part IV, TensorAbelianEnvelopes IV–VI, OppositeLengthCategories, CoherentArithmeticCategories V,
  PositivePrimitiveCategoriesOfDiagrams and TensorCompatibleDegreeExtensions.
- **R3 (the formal setting).** Strict displays and simulations compare objects by equality (C3). The design must use
  Part I's choice of setting and chosen biproducts, or the equalities of §3(b) will not typecheck against Part I's
  `Suggested.lean`. With Mathlib categories this is unusual but legitimate: the biproducts are chosen data.
- **R4 (Suggested.lean depends on Part I's).** The §3–§4 headlines need Part I's definitions (C8). If Part I's
  `Suggested.lean` is not merged first, state the §1(i) and §2 headlines (Mathlib only) and record §3(e) and §4(d) in
  the README until the import is available.
- **R5 (universes).** The library pins §3 to `Type 1` (N2). A design that copies the pin would make §3(e) unusable for
  consumers in other universes. C3 removes it, in step with Part I's G2.
- **R6 (G4 depends on Part I's G1).** If Part I keeps charges real, G4 shrinks to §4(a) (G4, "Condition").
- **R7 (homonyms, C5).** Mathlib's `HasWeakPullback`, M3's "seed" and Part I's "length".
- **R8 (sources).** The library and M3 are machine-written and unrefereed. No statement rests on them: each filed
  statement has a complete route here, checked in the report, and they are cited as locators and comparisons. Both are
  legal (Apache-2.0 on the authors' repository) and in the cache.
