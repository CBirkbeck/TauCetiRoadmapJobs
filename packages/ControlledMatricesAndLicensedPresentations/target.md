Verdict: design
Name: ControlledMatricesAndLicensedPresentations
Base: none
Owner: none

## Scope

This is Part I of a new two-part roadmap. Part II is the open target
`TARGET-ControlledMatricesAndLicensedPresentationsPartII` (#50381), a consumer of this part. Part I
is general algebra on idempotent matrices and the projective modules they present. Nothing on main,
in an open roadmap pull request, on the board or in the pinned libraries owns its objects (see the
report). It owns:

- **Layer 1: ideals on size controls and idempotents modulo an ideal (filed §§1–3).**
  - Size controls on a family of rings R = (R_i) over an index set I: allowed shape families and
    good matrix families, with the preadditive category G(C) they form.
  - Ideals on a size control, as two-sided ideals of G(C) in the sense of `TauCeti.MorphismIdeal`,
    and the quotient Q(C).
  - Idempotents modulo an ideal C and the category P(C). Its objects keep an actual presenting
    matrix family. P(C) is equivalent to the Karoubi envelope of Q(C) (§2(b)). Chosen
    representatives, free objects F(m).
  - Retracts onto free objects, idempotent completeness and finite biproducts of P(C) (§3).
- **Layer 2: transforms and external products (filed §§4–6).**
  - Transforms between ideals and the functors P(T) they induce. This includes the Karoubi
    extension of an additive semifunctor, a general statement.
  - Reindexing f* along maps of index sets, with strict composition.
  - The Kronecker condition "(C, D) multiplies into E", with its commutation clause.
  - The external product ⊠ : P(C) × P(D) → P(E), additive in each variable.
  - Biadditive functors, with comparisons and associativity constraints (no coherence).
  - Permutation similarities and their arrows h_r. The swap, associativity and unit comparisons of
    ⊠ are natural, and the pentagon holds when (C, C) multiplies into C.
- **Layer 3: subring supports and coefficient comparisons (filed §§7–8).**
  - Idem(R) for one ring R and its identification with finitely generated projective right
    R-modules.
  - Idem_S(R): objects and arrows over a subring S. Change of ring φ_*. Commuting subrings in a
    common subring and their ⊠. Evaluation at an index.
  - The relation f ↦_φ f′ between arrows whose matrices are related by the entrywise map of a
    ring homomorphism φ.
- **Layer 4: budgets, tameness, matrix functions and local nets of subrings (filed §§9–11).**
  - Budgets b = (v, T) on index sets, their size u_b, domination b ≤ b′ and the bump b⁺.
    Shape families that fit a budget.
  - Tame structures L on a ring with rules (i)–(v). Matrix families good for b. The size control
    with zero ideal C(L, b, S) for a family S of subrings.
  - Faithful normalized product-bounded matrix functions ν, with the metric they induce.
    Completeness of a tame structure for ν.
  - Local nets of subrings (what Part II calls support systems s ↦ R_s).
- **Layer 5: licensed projective families (filed §§12–15).**
  - Finite dual bases and the matrices mat_(α,β)(f) of arrows (what Part II calls enc_(α,β)(f)).
    Tautological dual bases and uniqueness of splittings.
  - Licensed projective families for (L, b, S): licences Lic_X(r, c) with (L1)–(L4), good arrows,
    the preadditive category V(L, b, S), pullbacks r*, concrete objects.
  - The equivalence Φ : P(C) ≃ V(L, b, S) for the zero ideal C of the trivializing size control,
    with finite biproducts and idempotent completeness of V(L, b, S) (§14).
  - Tensor products of licensed families over commuting supports, compatible with pullback (§15).
- Filed §16 compares with the manuscripts and states nothing. It becomes the README's comparison
  section.

**Ids.** The design keeps the filed section number as the minor id, numbered continuously through
the layers: 1.1–1.3, 2.4–2.6, 3.7–3.8, 4.9–4.11, 5.12–5.15. The lettered clauses stay as filed. Part
II (#50381) already cites Part I by these numbers: §§2, 2(d), 3(a), 4, 4(c), 5, 5(b)–(d), 6(a)–(c), 7,
7(b)–(d), 8(a)–(b), 9, 9(a)–(c), 10(a), 10(c), 11(d), 12(a)–(b), 13(a)–(d), 14(b), 15(b) and 16.
GrowthBoundsAndRankEstimatesForDepthMatrices already names this target as the consumer of its
1.1–1.3.

**Layers.** They are forced by the dependencies as filed:
- §10 needs §1 (size controls) and §5 (Kronecker products of good families).
- §11 needs §§7, 9 and 10.
- §§12–15 need §§3(a), 5, 7, 9, 10 and 12.

§9 needs only the growth classes of GrowthBoundsAndRankEstimatesForDepthMatrices, so it could stand
earlier. It is kept in Layer 4 with the tame structures that use it. No layer is named after a
source chapter.

**Not in this part.**
- The growth classes ℓ, allowances, polynomial bounds and moderate size at a scale:
  GrowthBoundsAndRankEstimatesForDepthMatrices 1.1–1.3 (filed §§1–3), cited and not restated.
- The tame systems of that roadmap (its 1.6) are a different object. They mark families of
  morphisms of a preadditive category at one real parameter u. The tame structures of §10 are
  ring-level, have a two-parameter budget (v, T) and a scaled sum rule. Its triage and design both
  say that the ring-level structures belong here and that it does not plan them.
- Morphism ideals and their quotients, the Karoubi envelope of matrices over a ring, f.g.
  projective modules as a Karoubi envelope, the noncommutative mixed-product rule, and the descent
  of bifunctors to ideal quotients: Tau Ceti (see Suppliers). These are cited, not restated.
- Changes of coefficients of licensed families, spanning sets of vectors, subpresheaves indexed by
  parameters, budget relaxation and bundles: Part II (#50381).
- The quotient by arrows of small matrix-function value followed by idempotent completion (OAI26SAC1
  Definition 9.5). §§1–2 allow such a quotient, but every ideal built in this part is zero.
- The projective slot calculus (OAI26SAC1 Lemma 10.6), the log-ring structure on tame
  endomorphisms of a rank-one lattice (OAI26SAC2 Corollary 8.13) and reduction along a reference
  lattice (OAI26SAC3 Definition 7.8). As filed, they are named only in the comparison and must stay
  off every Needs line.

**Merge check (open board items).** There is no merge.
- #50381 is this part's Part II and consumes it.
- DESIGN-GrowthBoundsAndRankEstimatesForDepthMatrices (#50401, design submitted as board PR #50421)
  is a supplier. Its target #50377 (Part II) does not cite this one.
- DESIGN-OperatorCostsGaugesAndLogVolume (#50409) treats metric modulars on preadditive categories
  and tame morphisms of weight ≤ 0. Its additive group norm on Hom groups comes from a modular, not
  from a matrix function that is bounded on products by each factor (§11(a)). The two share only
  the growth supplier.
- TARGET-RelayPathsAndTimeProjections (#50380) uses the Karoubi envelope of a path category.
  TARGET-RadialInterpolationAndSimplexCohomology (#50384) and TARGET-IndAndProObjectsPartII/III
  (#50378, #50382) use idempotents and idempotent completeness. TARGET-SpectralGatesAndWittVectorTests
  (#50385) has subrings of additive endomorphisms. None of them plans size controls, idempotents
  modulo an ideal, budgets, tame structures or licensed families.
- The board packages RealisationOfMatrixRankFunctionals and LogVolumesOfLabelledMatricesAndTheirModels
  treat Sylvester-type rank functionals (additive on block diagonals) and log volumes of labelled
  matrices. ν of §11(a) asks for no block additivity. They are neighbours, not owners.

## Final targets

Notation as filed: shape families m, n over I; M(m, n) the matrix families; ≡ congruence modulo an
ideal; ⊗ the indexwise Kronecker product; arrows X → Y are matrices with rows n_Y and columns n_X.
Each locator is the filed section, which becomes the README section, followed by the collection's
file (OAI26lib, folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD, commit a2bbc6f; the file:line
positions of the filing were checked at §§5, 6, 11(d), 13, 14 and 15).

**Headlines.**

1. **Idempotents modulo an ideal form an idempotent-complete additive category (§§2(b), 3(b), 3(d)).**
   Let C be an ideal on a size control over a family of rings R over I.
   - The functor X ↦ (n_X, [e_X]) from P(C) to the Karoubi envelope of Q(C) = G(C)/C is additive,
     fully faithful and surjective on objects.
   - P(C) is idempotent complete, and X ⊕ Y = (n_X + n_Y, block-diagonal e) is a biproduct.
   - F(0) is a zero object, so P(C) has finite biproducts.

   Lean: Log/Category.lean, Log/Additive.lean.
2. **External products (§5(c)).** Let C, D, E be ideals on size controls over one family R, with
   (C, D) multiplying into E (§5(b)): Kronecker products of good families are good, they lie in E
   when one factor lies in C or D, and entries of C-good and D-good families commute index by index.
   Then X ⊠ Y = (n_X·n_Y, e_X ⊗ e_Y) and [a] ⊠ [b] = [a ⊗ b] define a functor
   P(C) × P(D) → P(E), additive in each variable, with ρ(f ⊠ g) ≡ ρ(f) ⊗ ρ(g) (equality when E is
   zero). Lean: Log/Kronecker.lean, Log/Kronecker/KronBiAdd.lean.
3. **Coherence of ⊠ (§6(b),(c)).** Under the filed multiplication hypotheses, the swap
   X ⊠ Y → Y ⊠ X, the associativity (X ⊠ Y) ⊠ Z → X ⊠ (Y ⊠ Z) and the units X ⊠ F(1) → id*X,
   F(1) ⊠ Y → id*Y are natural isomorphisms given by permutation similarities. Reindexing commutes
   with ⊠ on objects and arrows.
   - If (C, C) multiplies into C, the pentagon holds for the associativity isomorphisms.
   - Lean: Log/Relabel.lean has the swap, associativity and unit relabellings with their naturality.
     It has no pentagon: the pentagon is derived here by the square criterion of §6(b) from an
     identity of bijections of index sets.
4. **Licensed families are idempotents modulo the zero ideal (§14(a)–(c)).** Let L be a tame
   structure on a ring R, b a budget on I and S = (S_i) subrings of R. Let C be the zero ideal of a
   size control on the constant family R whose good families are exactly the families good for b
   with entries a_i ∈ S_i (C(L, b, S) of §10(d) is one).
   - Φ : P(C) → V(L, b, S), X ↦ ((n_X(i), e_X(i)))_i, a ↦ (a_i)_i, is additive, full and faithful.
   - For every licensed family X and α ∈ Lic_X, (ι_(α_i))_i and (π_(α_i))_i are mutually inverse
     isomorphisms X ≅ Φ(X_α), so Φ is an equivalence with an additive quasi-inverse.
   - V(L, b, S) has finite biproducts and is idempotent complete.

   Lean: Log/Virtual.lean.
5. **Tensor products over commuting supports (§15(b),(c)).** Let S, T, U be families of subrings
   over I with S_i, T_i commuting and contained in U_i. Then ⊠ is a functor
   V(L, b, S) × V(L, b, T) → V(L, b, U), additive in each variable. Its licences are the Kronecker
   products of licences, and evaluation at i takes it to ⊠ of §7(d). It preserves concreteness and
   commutes on the nose with pullback r* along r : J → I (b∘r ≤ c, larger supports).
   Lean: Log/VPTensor.lean.
6. **Pullback of licensed families (§13(c)).** For r : J → I and a budget c on J with b∘r ≤ c, and
   subrings T_j ⊇ S_(r(j)), r* is an additive functor V(L, b, S) → V(L, c, T) with
   Lic_(r*X) = Lic_X(r, c), and pullbacks compose as an equality of functors. Lean: Log/VP.lean.

**Definitions** (no headline number; as filed, with the collection's files): size control and its
ideals (§1(a); Log/ControlDefs.lean, Log/Ideal.lean); idempotent modulo C and P(C) (§2(a);
Log/Category.lean); transform (§4(a); Log/Transform.lean); Kronecker condition (§5(b)); biadditive
functor (§5(d); SharedCat/BiAdd.lean); permutation similarity (§6(a)); Idem(R), Idem_S(R) (§7(a),(b);
Log/ControlRaw.lean, Log/RawOver.lean); the relation ↦_φ (§8(a); Log/Entrywise.lean); budget, size,
domination, bump, fitting (§9(a); Log/LogDefs.lean, Log/Basic.lean); tame structure and good family
(§10(a),(c)); matrix function, ν-closed sets, completeness, local net of subrings (§11;
Log/LogDefs.lean, Log/Support.lean); finite dual basis and mat_(α,β) (§12(a)); licensed projective
family and V(L, b, S) (§13(a),(b); Log/VP.lean).

**General statements stated in place** (no owner found; each is general and applied at once):
- the Karoubi extension of an additive semifunctor (§4(b));
- the Karoubi half of the descent of biadditive functors (§5(c)) — see G2 for the quotient half;
- the biadditive-functor interface with comparisons and associativity constraints (§5(d));
- corner idempotents of a retract (§3(c));
- isomorphisms in a Karoubi envelope from intertwining isomorphisms, and the square criterion
  (§6(b));
- the Kronecker swap under commuting entries and the Kronecker units (§6(c));
- lifts of functors through a subcategory given by a multiplicative class of arrows (§7(b)) — see G1
  for the iso clause;
- domination of ν by inner rank (§11(a));
- the corner description of arrows (§12(a)) and uniqueness of splittings (§12(c)).

**Generality decisions.**
- **G1. Owners the filing missed.** The filing lists several short facts as "without an owner".
  These are already in the pinned libraries and become citations, not general statements:
  - §5(a), the mixed product under commuting entries, is Tau Ceti `Matrix.mul_kronecker_mul_of_commute`.
    It holds over any non-unital semiring, with the filed hypothesis: (a ⊗ b)(c ⊗ d) = (ac) ⊗ (bd)
    when every entry of c commutes with every entry of b;
  - the Karoubi-envelope identification used in §7(a) is Tau Ceti
    `CategoryTheory.Mat_.singleObjHomEquiv` (it carries the transpose),
    `CategoryTheory.Idempotents.Karoubi.homOfMatrix` and
    `CategoryTheory.Idempotents.Karoubi.nonempty_iso_iff_idempotentEquivalent`;
  - the iso clause of §7(b) (an isomorphism lies in the subcategory iff both its arrows do) is
    Mathlib `CategoryTheory.WideSubcategory.isoMk`, and Idem_S(R) is an instance of Mathlib's
    `CategoryTheory.InducedWideCategory`.

  The Kronecker swap of §6(c) has only special cases in Tau Ceti:
  `Matrix.reindex_finProdFinEquiv_kroneckerMap_swap` (index sets Fin n) and
  `Matrix.reindex_finProdFinEquiv_kronecker_comm` (commutative entries). The statement for
  arbitrary finite shapes and commuting entries stays a general statement, with these named as the
  nearest.
- **G2. §5(c) in two halves.** The quotient half is Tau Ceti `TauCeti.MorphismIdeal.map₂`. It takes
  a curried bifunctor additive in each variable that carries the ideals into each other, and gives
  additivity and linearity in each variable (its instances) and uniqueness (`map₂_unique`). This is
  the §5(d) convention. The Karoubi half, for three categories A × B → Z, is stated here. Its nearest
  cases are:
  - Tau Ceti `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`, the one-category monoidal
    case;
  - Mathlib `CategoryTheory.Idempotents.functorExtension₂`, the one-variable case.

  The design may derive the Karoubi half from these, extending first in one variable and then in
  the other (the functor category into an idempotent-complete category is idempotent complete). It
  must then check the explicit formula (X ⊗ Y, e ⊗ f).
- **G3. Index universes.** Tame structures, goodness and licences quantify over all budgets on all
  index sets. So, as in GrowthBoundsAndRankEstimatesForDepthMatrices (its G1), they are stated with
  the universe of their index sets as a parameter. The collection's lowest universe is the case the
  filing states, and the filed statements are that instance. Shapes stay finite types with decidable
  equality in the lowest universe, which loses nothing, since every finite type is equivalent to
  some Fin n.
- **G4. One ring in Layers 4–5.** Licensed families live over one ring R with support subrings S_i,
  as filed. What varies with the index is the support, and the consumers (Part II, change of
  coefficients along φ : R → R′) need exactly this. No wider form is asked.

**Checks the design should carry** (witnesses worked out in the triage; the design should recheck
them):
- On ℤ, "x_i is of moderate size in v at scale T" is a tame structure. (ii) holds by
  ℓ(xy) ≤ ℓ(x) + ℓ(y), (iv) by GrowthBounds 1.3(a) at scale T, (v) by a polynomial count of
  factors, and (iii) by GrowthBounds 1.2(c). It is complete for ν = rank over ℚ: an increment bound
  below 1 forces x(i, j) to be constant from j = 1 on. ν = rank satisfies §11(a), and its value at
  a scalar is the discrete metric.
- Rule (v) cannot ask only for moderate size of n_i. For the structure above, with T = 1 and
  v_i = i, the product of n_i = ⌈exp(i)⌉ factors 2 is not of moderate size (the counterexample of
  GrowthBounds 1.3).
- The mixed product needs its commutation hypothesis, which is why §5(b) asks for it. Over the
  quaternions, with 1 × 1 matrices a = d = (1), b = (i), c = (j), one side is k and the other −k.

## Suppliers

No roadmap on main or in an open roadmap pull request supplies this part, and it writes no addition
to any roadmap. The filing says "No section writes an addition", and this triage found no statement
it needs that a supplier roadmap lacks.

- **GrowthBoundsAndRankEstimatesForDepthMatrices** (board only: triaged design, design submitted as
  board PR #50421; not on main, not in the merge order). Used:
  - its Conventions: ℓ(x) = log(1 + |x|), sc(T) = max(1, T), Nat.card;
  - 1.1(a),(b): allowances, the four growth classes and their rules (filed §1(a),(b));
  - 1.2(a)–(c): moderate size at a scale (filed §2(a)–(c));
  - 1.3(a),(d): sums over finite fibres and finite covers (filed §3(a),(d)).

  The filing cites them as "GB §§1(a,b), 2(a–c), 3(a,d)". The design cites the design's numbers
  (in the bare form accepted for a board-only supplier). It must re-check them if that design is
  renumbered before it merges. The merge order must put it before this part.
- **Tau Ceti** (pinned). Declarations named in the filing, all found at the pin:
  - `TauCeti.MorphismIdeal`, `TauCeti.MorphismIdeal.Quotient`,
    `TauCeti.MorphismIdeal.quotientFunctor_map_eq_zero_iff`;
  - `TauCeti.ModCat`, `TauCeti.ModCat.nonempty_projEquivKaroubiMat`;
  - `CategoryTheory.Functor.additive_of_flip_obj`, `CategoryTheory.Functor.additive_flip_obj`;
  - `Matrix.IdempotentEquivalent`, `IsIdempotentElem.matrix_map`, `Matrix.map_kronecker`;
  - `TauCeti.hasFiniteBiproducts_of_hasBinaryBiproducts`;
  - `TauCeti.FiniteProjectiveModules.extendScalarsOfIdempotentIso`,
    `TauCeti.FiniteProjectiveRight.exists_biprod_iso_free`.

  Found here in addition (G1, G2):
  - `Matrix.mul_kronecker_mul_of_commute`;
  - `TauCeti.MorphismIdeal.map₂`, `TauCeti.MorphismIdeal.map₂_unique`;
  - `CategoryTheory.Idempotents.Karoubi.instMonoidalCategory`;
  - `CategoryTheory.Mat_.singleObjHomEquiv`, `CategoryTheory.Idempotents.Karoubi.homOfMatrix`,
    `CategoryTheory.Idempotents.Karoubi.nonempty_iso_iff_idempotentEquivalent`;
  - `Matrix.reindex_finProdFinEquiv_kroneckerMap_swap`, `Matrix.reindex_finProdFinEquiv_kronecker_comm`;
  - `TauCeti.FiniteProjectiveRight` (the category that §7(a) identifies with Idem(R));
  - `TauCeti.MorphismIdeal.karoubi`, the extension of an ideal to the Karoubi envelope (a neighbour
    of §2; not needed by the filed routes).
- **Mathlib** (pinned). The declarations of the filed General inputs, all found at the pin. The
  additive form of `GroupNorm.toNormedCommGroup` is `AddGroupNorm.toNormedAddCommGroup`.
  `CategoryTheory.bifunctorComp₁₂` and `CategoryTheory.bifunctorComp₂₃` are in
  CategoryTheory/Functor/Trifunctor. Added here: `CategoryTheory.WideSubcategory.isoMk`,
  `CategoryTheory.InducedWideCategory` and `CategoryTheory.Idempotents.functorExtension₂`.

## Consumers

- **ControlledMatricesAndLicensedPresentationsPartII** (#50381, open target). It cites the sections
  listed under Ids, with the words "projectors for an ideal" (P(C)), "support systems" (§11(d)) and
  enc_(α,β) (mat_(α,β) of §12). The design should give these as alternative names in its index so
  that Part II's citations read directly.
- The family the filing names, none of them filed on the board or in a pull request yet:
  - ArithmeticModelsForRestriction, BettiAndKummerColumns and CoefficientSystemsAndLocalConditions
    (Parts IV, V);
  - MatrixSheavesAndScalarExtensionPartII, RankTestsAndFrameConditions and
    ProjectiveFramesAndHighTwistsPartII;
  - IntegralDescentAndPrimeWindowsPartIV, LatticeRealizationsAndTheProductFormulaPartII and
    LegMotionsJetPairingsAndInvariantCoefficientsPartIV.

  The family's stated end goal is LeadingTermsOfLFunctionsOfAbelianVarieties.

## Sources

All are legal (author-page: the authors' own repository openai/math, Apache-2.0). All are recorded
in `packages/ControlledMatricesAndLicensedPresentations/sources.toml` at commit a2bbc6f, and all were
read. No text is missing.

- **OAI26lib**, the collection's formal library (Lean 4, machine-written, not built here): folder
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD. Read:
  - Log/{ControlDefs, Ideal, Category, Additive, Transform, Kronecker, Kronecker/KronBiAdd, Relabel,
    ControlRaw, RawOver, Entrywise, LogDefs, Basic, Support, VP, Virtual, VPTensor}.lean;
  - SharedCat/BiAdd.lean.

  None contains sorry, admit or an axiom. Cited for provenance (the Lean locators of each section).
- **OAI26SAC1**, "Synthetic arithmetic cohomology I. Construction and Riemann–Roch" (OpenAI, 2026):
  Definitions 9.1–9.2 (p. 54), 9.3–9.5 (p. 55), Lemma 10.6 (pp. 58–59). Comparison only (filed §16).
- **OAI26SAC2**, "Synthetic arithmetic cohomology II. Comparison to Galois cohomology": Definition
  8.12 (p. 46), Corollary 8.13 (p. 47), Definition 8.14 (pp. 47–48). Comparison only.
- **OAI26SAC3**, "Synthetic arithmetic cohomology III. Periods, heights and regulators": Definition
  7.8 (pp. 37–38). Comparison only.

In all three manuscripts the printed page numbers equal the page positions (checked). Standard facts
(idempotent matrices and projective modules, Karoubi envelopes) rest on the cited Mathlib and Tau
Ceti declarations, whose docstrings name their textbook sources.

## Risks

- **Supplier not yet merged.** GrowthBoundsAndRankEstimatesForDepthMatrices exists only on the board
  (design under review). If its ids move (filed §n → n.x), the §§9–10 citations move with them. The
  merge order must place it before this part, and neither is in the merge order yet.
- **Strict equalities of functors.** §4(c) (g*∘f* = (f∘g)*), §13(c) and §15(c) assert equalities of
  functors and of objects. These hold only because objects of P(C) carry an actual matrix, not a
  class (§2(b)). In Lean such equalities are fragile under dependent types. The design should state
  them on objects and arrows, or as isomorphisms with identity components, wherever an equality of
  functors is not needed downstream.
- **Suggested.lean needs real definitions.** The headlines need size controls, P(C), budgets, tame
  structures and V(L, b, S), none of which is in the libraries. The acceptance test must define
  these without sorry'd data. That is long but elementary. The design may choose as headlines the
  statements (1), (2), (4), (5) that need the fewest definitions.
- **No foundations far above the library.** Everything is elementary category theory and matrix
  algebra over the pinned Mathlib and Tau Ceti (morphism ideals, Karoubi envelopes, f.g. projective
  modules are all present). The collection proves every filed section without sorry. The pentagon
  of §6(c) and the general forms of the short facts are the only routes written afresh.
- **Source character.** The manuscripts and the Lean collection are machine-written and not
  refereed. Only the comparison section rests on the manuscripts; every statement rests on its
  route.
