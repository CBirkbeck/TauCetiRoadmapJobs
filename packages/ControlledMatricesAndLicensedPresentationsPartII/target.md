Verdict: part-ii
Name: ControlledMatricesAndLicensedPresentationsPartII
Base: ControlledMatricesAndLicensedPresentations
Owner: none

# Controlled matrices and licensed presentations, Part II: change of coefficients, spanning sets of vectors, subpresheaves indexed by parameters, relaxation of budgets, and bundles of licensed families

Filed as board issue #50381. The filed text (`packages/ControlledMatricesAndLicensedPresentationsPartII/filed.md`)
is the specification, and the design reads all of it. This brief records why the target is the
second part of ControlledMatricesAndLicensedPresentations, how it must cite Part I and
GrowthBoundsAndRankEstimatesForDepthMatrices, which of its general facts the pinned libraries
already state (G1–G5), and the risks. The report,
`packages/ControlledMatricesAndLicensedPresentationsPartII/reports/TARGET-ControlledMatricesAndLicensedPresentationsPartII.md`,
lists every search behind it.

## Scope

### Why `part-ii`

- The base, ControlledMatricesAndLicensedPresentations (Part I), is board target #50376. Its triage
  (verdict `design`, merged as board PR #50451: `packages/ControlledMatricesAndLicensedPresentations/target.md`;
  its design job #50456 is claimed, with no design yet) plans size controls, idempotents modulo an ideal
  P(C), external products, Idem(R) and Idem_S(R) with the change of ring φ_*, the relation between
  arrows whose matrices correspond under the entrywise map of a ring homomorphism, budgets, tame
  structures, local nets of subrings, finite dual bases, licensed projective families V(L, b, S)
  with pullbacks, the equivalence with P(C), and tensor products over commuting supports. That
  triage lists exactly the content of this target under "Not in this part" and names this target as
  its Part II and consumer.
- This part continues the same objects in the same direction. Every section either extends a Part I
  construction from one ring to a ring homomorphism (Layer 1), adds vectors and spanning sets to the
  categories Part I builds (Layer 2), or adds families of admissible points and bundles of licensed
  families over them (Layer 3). No statement of Part I is planned again, and Part I uses nothing of
  this part, so supply runs one way.
- The filed name follows the family's convention, and Part I's triage and
  GrowthBoundsAndRankEstimatesForDepthMatrices's submitted design (board PR #50421, its "Downstream
  consumers") already use it.

### What this part owns

- **Layer 1, change of coefficients (filed §§1–3).**
  - Change of ring on finite dual bases and on the matrices of arrows in dual bases (§1(a)).
  - Morphisms of tame structures, as ring homomorphisms sending tame families to tame families, with
    strict identities and composites; the unrestricted structure Any(R); the pullback structure
    φ*L′ (§1(b), (c)).
  - The change of coefficients φ_*: V(L, b, S) → V(L′, b, S′) for a morphism φ and supports with
    φ(S_i) ⊆ S′_i, strictly functorial in φ and strictly compatible with pullback (§2).
  - Matching finite dual bases along φ, transport of goodness and of arrows between matching
    licensed families, and the canonical comparison isomorphism X′ ≅ φ_*X (§3).
- **Layer 2, vectors and spanning sets (filed §§4–8).**
  - Vectors as arrows from a chosen unit, pointed functors and their action on vectors, pointed
    functors from product categories, spanning structures, preservation of spans (§4, preliminary
    definitions).
  - The general statement on finite dual bases of an object over another object with vectors in a
    prescribed set (filed in the Needs line of §4; G1), finite spanning as a spanning structure on
    any preadditive category with a unit, and its instances for Idem(R), Idem_S(R) and P(C) (§4(a)–(c)).
  - A selection principle along maps with finite fibres, stated in general and applied to column
    labels (§5; G2).
  - Vectors of licensed families, hitting the columns of an arrow, spanning sets of licensed
    families, and their stability under retracts, evaluation, pullback and change of coefficients;
    every licensed family is spanned (§6).
  - Products of vectors for ⊠ of projectors for ideals and of licensed families, with the swap,
    unit and associativity comparisons (§7), and products of hitting and spanning sets (§8).
- **Layer 3, subpresheaves indexed by parameters, relaxation, bundles (filed §§9–12).**
  - Categories of parameters as Grothendieck constructions of functors from index sets to preorders,
    subpresheaves of the functor of families indexed by them, pullbacks, products and containment
    (§9).
  - Allowed growth for a budget and the relaxations b⁽ⁿ⁾ of a budget (§10).
  - Subpresheaves indexed by real parameters and their relaxation to subpresheaves indexed by
    budgets (§11).
  - Bundles of licensed families over a subpresheaf indexed by budgets with a support system, their
    evaluation, pullback and the concrete bundles, and lifts of families of arrows (§12).
- Filed §13 compares with the manuscripts and states nothing. It becomes the README's comparison
  section ("What the manuscripts state").

### Ids

Keep the filed section number as the minor id, numbered continuously through the layers, as Part I
does: 1.1–1.3, 2.4–2.8, 3.9–3.12, with the lettered clauses as filed. No other board item cites this
part yet (the family's consumers are not filed), but this keeps the family's numbering uniform and
keeps the filed cross-references (§§1(b), 3(e), 10(6), 11(a) in §13) valid.

The general statement on finite dual bases over an object is filed inside the Needs line of §4. A
README cannot state a result on a Needs line: the design should state it in the body of 2.4, as a
labelled general statement before (a), so that (a) and (b) can apply it. It should not get a section
of its own, which would shift every later id.

### Citing Part I and GrowthBounds

Part I has only a merged triage and a claimed design job (#50456) so far. Its triage fixes its ids
as filed §N = minor id: 1.1–1.3, 2.4–2.6, 3.7–3.8, 4.9–4.11, 5.12–5.15. The filed citations of this
target map as follows.

| Filed citation here | Part I id | What is used |
| --- | --- | --- |
| Part I §2(d) | 1.2(d) | free objects F(m), the unit F(1) |
| Part I §3(a), 3(d) | 1.3(a), 1.3(d) | retract of F(n_X) onto X; finite biproducts of P(C) |
| Part I §4(c) | 2.4(c) | reindexing r* |
| Part I §5(b)–(d) | 2.5(b)–(d) | "(C, D) multiplies into E", ⊠, biadditive functors |
| Part I §6(a)–(c) | 2.6(a)–(c) | permutation similarities, h_r, square criterion, swap/unit/associativity |
| Part I §7(a)–(e) | 3.7(a)–(e) | Idem(R), Idem_S(R), φ_*, commuting subrings and their ⊠, evaluation |
| Part I §8(a), (b) | 3.8(a), (b) | the relation f ↦_φ f′ (filed here as Γ_φ) and its closure properties |
| Part I §9(a)–(d) | 4.9(a)–(d) | budgets, u_b, domination, fitting |
| Part I §10(a)–(c) | 4.10(a)–(c) | tame structures and good matrix families |
| Part I §11(d) | 4.11(d) | local nets of subrings (filed here as support systems) |
| Part I §12(a)–(c) | 5.12(a)–(c) | finite dual bases, mat_(α,β) (filed here as enc_(α,β)), τ_X |
| Part I §13(a)–(d) | 5.13(a)–(d) | licensed families, licences, (L1)–(L4), good arrows, r*, concrete objects |
| Part I §14(b) | 5.14(b) | every licensed family is isomorphic to a concrete one |
| Part I §15(b) | 5.15(b) | ⊠ over commuting supports |
| Part I §16 | Part I's comparison section | cited in prose only (no id) |

Vocabulary. The filing uses four words that Part I's triage renders differently: "projectors for
an ideal" for idempotents modulo an ideal (P(C)), enc_(α,β) for mat_(α,β), "support system" for a
local net of subrings, and Γ_φ for the relation f ↦_φ f′. The design should write Part I's words,
as fixed by Part I's design once it exists, and give the filed words once in Conventions as
aliases.

GrowthBoundsAndRankEstimatesForDepthMatrices (GB) keeps filed §N as its ids too (submitted design,
board PR #50421): GB §1(a), (b)(i)–(v) = GB 1.1(a), (b)(i)–(v); GB §2 = GB 1.2; ℓ and sc are in its
Conventions. Its design already names this part as a consumer of 1.1(a), (b) and 1.2.

Both suppliers are board-only. The design should cite them in the form the worker's section check
accepts for board-only suppliers at the time (the bare form `ControlledMatricesAndLicensedPresentations 5.13`
on Needs lines while Part I has no content pull request; signed as soon as it has one).

### Not a duplicate: what is already stated

Searched by object in every roadmap on main, the open roadmap pull requests at their heads, the
board's packages and open items, and the pinned Mathlib and Tau Ceti (report, "Searches").

| Filed item | Stated already | Relation |
| --- | --- | --- |
| §1 φ_* on dual bases, morphisms of tame structures | Part I 3.7(c) (φ_* on Idem(R), Idem_S(R)), 3.8(b) (f ↦_φ φ_*f) | new at the level of dual bases and tame structures |
| §2 φ_* on licensed families | nowhere | new |
| §3(d) transport of arrows | Part I 3.8(b): the same transport in Idem(R), index by index | new for licensed families (needs goodness, §3(c)); cites 3.8(b) for each index |
| §4 general result (iii) | Tau Ceti `CategoryTheory.Functor.hom_ext_of_sum_comp_eq_id` | *cited* (G1) |
| §4 general result (i), with biproducts | Tau Ceti `TauCeti.additiveClosure_iff_exists_sum_comp_eq_id` (assumes finite biproducts) | the filed form (no biproducts, prescribed set s) is new (G1) |
| §4(c) vectors of Idem(R) are columns | Part I 3.7(a) (the projective module of X as the columns v with p_X·v = v) | *cited*; col/row and the sum formula are new |
| §4(c) F(1) an additive generator, separator | Tau Ceti `TauCeti.IsAdditiveGenerator`, `TauCeti.IsAdditiveGenerator.isSeparator`; ArtinAlgebras 0.5 | *cited*, as filed |
| §5 selection principle | Mathlib has only its ingredients (`Finite.exists_infinite_fiber`, `Set.Infinite.natEmbedding`) | general statement stated in place (G2) |
| §§6–8 spanning sets, hits, products | nowhere | new |
| §9 subpresheaves indexed by parameters | Mathlib `CategoryTheory.Grothendieck`, `CategoryTheory.Subfunctor` (the general constructions) | new as a structure; built from these |
| §§10–11 allowed growth, relaxations, real parameters | GB 1.1, 1.2 (growth classes); GB 1.4 countably tested requirements, which are special subpresheaves indexed by real parameters (pointwise tests give reindexing, 1.4(i) gives change of parameter) | new; §11(a) is the general notion, and the design may record GB 1.4 as an instance |
| §12 bundles | nowhere | new |

### No merge

Every open target and design on the board was compared by object (report, "Consolidation and verdict" and "Searches"). None plans
change of coefficients of licensed families, spanning sets of vectors, subpresheaves indexed by
parameters, relaxation of budgets or bundles:

- TARGET-ControlledMatricesAndLicensedPresentations (#50376, triage merged) is the base, and
  DESIGN-ControlledMatricesAndLicensedPresentations (#50456, claimed after this job's board list was
  taken) designs it. Its triage excludes every object of this part and names it as Part II; the two
  parts were filed separately on purpose, so this target is not narrower than that design but its
  continuation.
- DESIGN-GrowthBoundsAndRankEstimatesForDepthMatrices (#50401) is a supplier (growth classes). Its
  countably tested requirements (1.4) are predicates G(u, x) with a pointwise countable test,
  monotone under polynomial change of parameter; the pointwise test makes them stable under
  reindexing, so each is a subpresheaf indexed by real parameters in the sense of §11(a), with every
  point good. GB plans neither the general notion, nor relaxation to budgets, nor anything else of
  this part: a neighbour and an instance, not an overlap.
  TARGET-GrowthBoundsAndRankEstimatesForDepthMatricesPartII (#50377) treats weight systems and
  propagator products.
- DESIGN-BandsAndRealizationOfWideSystems (#50404) works with exact interval diagrams in a
  preadditive category; its later parts (columns in chosen coordinates, lifting to coefficient
  subrings) are announced for interval diagrams, not licensed families, and are not filed.
- DESIGN-OperatorCostsGaugesAndLogVolume (#50409) has tame morphisms for metric modulars;
  DESIGN-EntropyTopologiesAndProbes (#50399) has subsheaves of reduced sheaves on a probe site;
  DESIGN-PlacedFormatsAndFrequencyMeasures (#50411) has a change of coefficients of label factors.
  These share words, not objects.
- The remaining open items (IndAndProObjects and its Parts II–III, RelayPathsAndTimeProjections,
  RadialInterpolationAndSimplexCohomology, SpectralGatesAndWittVectorTests, PairedComplexes…,
  DeckDescentForLocalCohomology and the blocked designs) treat other objects.

## Final targets

Notation as filed and as in Part I: R, R′ rings (associative, unital, not necessarily commutative),
L, L′ tame structures on them (Part I 4.10), b a budget on an index set I (Part I 4.9),
S = (S_i), S′ = (S′_i) families of subrings, V(L, b, S) the licensed projective families
(Part I 5.13). Each locator is the filed section, which becomes the README section, followed by the
collection's file (OAI26lib, folder lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD at commit a2bbc6f;
every Source line range of the filing was checked against the declarations it names). The
collection's names are written unbackticked in parentheses.

**Headlines.**

1. **Change of coefficients (§2(a)–(c)).** Let φ: R → R′ be a ring homomorphism sending every
   family tame for a budget in L to a family tame for the same budget in L′, and let φ(S_i) ⊆ S′_i
   for all i.
   - X ↦ φ_*X = (φ_*X_i), with Lic_(φ_*X)(r, c) = {(φ_*α_j)_j : α ∈ Lic_X(r, c)}, and
     (φ_*f)_i = φ_*f_i define an additive functor V(L, b, S) → V(L′, b, S′), faithful when φ is
     injective, which evaluation at each i carries to φ_* of Part I 3.7(c).
   - The licensed families of φ_*X are exactly the φ_*α, α ∈ Lic_X, and φ_*X is concrete when X is.
   - As equalities of functors: (id)_* = id; ψ_*∘φ_* = (ψ∘φ)_*; r*∘φ_* = φ_*∘r* for every pullback
     of Part I 5.13(c) with compatible supports.

   Lean: Log/BaseChange.lean (PlotHom.vp, vp_id, vp_trans, vp_pull).
2. **The canonical comparison (§3(d), (e)).** Keep φ and the supports as in 1. Let X, Y be in
   V(L, b, S) and X′, Y′ in V(L′, b, S′), and suppose X′ matches X: some α ∈ Lic_X and
   α′ ∈ Lic_X′ have ι_(α′_i) = φ(ι_(α_i)) and π_(α′_i) = φ(π_(α_i)) entrywise, with equal shapes,
   for every i; likewise Y′ matches Y.
   - Every arrow f: X → Y has exactly one f^φ: X′ → Y′ whose matrices are the entrywise images of
     those of f; f^φ is an isomorphism when f is, with inverse (f⁻¹)^φ.
   - κ_X = (1_X)^φ: X′ → φ_*X is an isomorphism, and κ_Y∘f′ = φ_*f∘κ_X whenever the matrices of f′
     are the entrywise images of those of f.

   Lean: Log/Based.lean (Based, castMap, comparison, naturality).
3. **Spanning sets of licensed families (§6(c)–(f)).** On V(L, b, S), with unit F(1), the sets of
   vectors that span (there are a concrete W and p: W → X, q: X → W with p∘q = 1_X such that the
   set hits the columns of p) form a spanning structure; every object is spanned by all of its vectors;
   evaluation at each i sends a spanning set to a set spanning X_i finitely, in Idem(R) and in
   Idem_(S_i)(R); pullbacks r* preserve spans; for every morphism φ as in 1, injective or not, φ_*
   is pointed by the 1 × 1 identity matrices and preserves spans. Lean: Log/VPVector.lean
   (Spans, VectorSpan instance, all_spanned, Spans.eval, SpanPush instances for pull and vp).
4. **Spans multiply (§8(b), (c)).** Let S_i and T_i be commuting subrings contained in U_i for
   every i. If s hits the columns of p: X′ → X in V(L, b, S) and t those of q: Y′ → Y in
   V(L, b, T), then s × t hits the columns of p ⊠ q; if s spans X and t spans Y, then s × t spans
   X ⊠ Y in V(L, b, U). Lean: Log/VectorTensor.lean (Hits.prod, SpanProd instance for tensor).
5. **Relaxation (§10(5), (6); §11(b), (c)).** For a budget b = (v, T) and its relaxations
   b⁽ⁿ⁾ = ((2 + |v|)^(n+1), T):
   - w is allowed for b (w/sc(T) polynomially bounded in v) iff w is linearly bounded in
     u_(b⁽ⁿ⁾) for all large n, iff it is for one n;
   - f is of moderate size in v at scale T iff f is of exponential-linear size in u_(b⁽ⁿ⁾) for all
     large n, iff for one n;
   - for a subpresheaf H indexed by real parameters, H^rel (x admissible for b when x is
     H-admissible at u_(b⁽ⁿ⁾) for all large n) is a subpresheaf indexed by budgets, and every x that
     is H-admissible at a parameter allowed for b is H^rel-admissible for b.

   Lean: Log/Relax.lean (allowed_iff, scalable_iff, HardScope.relax, fam_allowed, soft).
6. **Bundles (§12(b), (c)).** For a bundle B on (G, live, L, (R_s)) and a pair (x, Ω) fitting
   (G, live) for b, B(x, Ω) = (B(x_i)) with Lic(f, c) = Rep_B(x∘f, c) is an object of
   V(L, b, (R_(Ω_i))) whose licensed families are Rep_B(x, b); pullbacks along b∘f ≤ c and
   enlargements of Ω are equalities of objects; and bundles pull back along maps g: Y → X with a
   contained subpresheaf and larger supports. Lean: Log/Bundle.lean (VPBundle.obj, obj_reparam,
   obj_enlarge, pull).

**General statements stated in place** (each general and applied at once):

- **Finite dual bases over an object (§4, the filed Needs line; G1).** In a preadditive category,
  for objects M, X and a set s of arrows M → X: X has a finite dual basis over M in s when
  1_X = Σ_k v_k∘c_k for finitely many v_k ∈ s and c_k: X → M. Clauses (i)–(v) as filed: comparison
  with generation of Hom(M, X) over End(M) and with the additive closure; enlargement of s and
  transport along split epimorphisms; detection of arrows; additive functors and functors of two
  variables additive in each; change of M along an isomorphism. No biproducts are assumed.
- **Selection along maps with finite fibres (§5; G2).** For p: E → I with finite fibres and
  h: ℕ → E there is an infinite N ⊆ ℕ on which h is constant or p∘h is injective; the instance for
  column labels; both fail without finiteness (the filed examples).
- **Finite spanning (§4(a), (b)).** In a preadditive category with a unit, finite spanning is a
  spanning structure, preserved by additive pointed functors and by biadditive pointed functors from
  product categories.

**Definitions** (as filed): morphisms of tame structures, Any(R), φ*L′ (§1(b), (c);
Log/BaseChange.lean, PlotHom, any, comap); matching dual bases and matching licensed families (§3(a);
Log/Based.lean, Sent, Based); vectors, pointed functors, spanning structures (§4;
SharedCatVector.lean, Vec, Push, Prod, VectorSpan); vectors of licensed families, hits, spans
(§6(a), (b); Log/VPVector.lean); categories of parameters and subpresheaves indexed by them (§9(a);
the collection declares the case of budgets, Log/Scope.lean, Scope); allowed growth and relaxations
(§10; Log/Relax.lean, Allowed, step, relax); subpresheaves indexed by real parameters (§11(a);
HardScope); bundles, concrete bundles, lifts (§12(a), (d), (e); Log/Bundle.lean).

**Generality decisions.**

- **G1. The general statement of §4.** No roadmap, Mathlib or Tau Ceti states finite dual bases of
  an object over another object with vectors in a prescribed set, without biproducts. Parts are
  present and become citations:
  - clause (iii) (arrows agreeing on the v_k are equal) is Tau Ceti
    `CategoryTheory.Functor.hom_ext_of_sum_comp_eq_id`, which needs no biproducts; with F the
    identity functor it is (iii), and for an additive F it gives detection on F(v_k) at once;
  - the biproduct clause of (i) is Tau Ceti `TauCeti.additiveClosure_iff_exists_sum_comp_eq_id`,
    which assumes finite biproducts in the category;
  - Tau Ceti `CategoryTheory.Functor.isZero_obj_of_sum_comp_eq_id` (an additive functor killing M
    kills X, no biproducts) is a neighbour;
  - the dual basis lemma is Mathlib `Module.Finite.exists_comp_eq_id_of_projective`, and the right
    End(M)-module structure on Hom(M, X) is Mathlib `moduleEndLeft`.

  ArtinAlgebras 0.5 (main) owns additive generators in categories with finite biproducts; its
  predicate is Tau Ceti `TauCeti.IsAdditiveGenerator`. The filed statement is strictly more general
  (no biproducts, prescribed s) and ArtinAlgebras's scope (Krull–Schmidt categories) does not call
  for it, so it stays here as filed, with ArtinAlgebras 0.5 named as the nearest roadmap. No addition
  is asked of any roadmap.
- **G2. The selection principle of §5.** Mathlib has `Finite.exists_infinite_fiber` (finite
  codomain) and `Set.Infinite.natEmbedding`, not the statement. It stays a general statement with the
  filed route.
- **G3. Index universes.** As in Part I (its G3) and GB (its G1): tame structures, licences,
  subpresheaves and bundles quantify over index sets, so they are stated with the universe of index
  sets as a parameter; the lowest universe is the filed case. The category of parameters of §9(a) is
  the Grothendieck construction over the opposite of the category of index sets of that universe.
- **G4. Morphisms of tame structures are a property.** §1(b) defines a morphism as a ring
  homomorphism with a property. The collection's structure also carries, as data, the image of sets
  of families of dual bases under φ_*, which makes §2(c) hold by definition (filed Source note).
  That is a Lean convenience, not mathematics: the design states the filed definition and proves
  §2(c).
- **G5. Pointed functors act by a formula.** §4 defines F•v = F(v)∘ι_F. The collection's classes
  carry the action as a datum with this formula as a law. The design states the formula as the
  definition, as filed, for pointed functors of one variable and from product categories, between
  arbitrary categories (the filed deduction); preadditivity enters only where finite spanning does.

**Checks the design should carry** (worked out here; the design should recheck them):

- φ_* need not be faithful: for the reduction φ: ℤ → 𝔽₂, a morphism L → Any(𝔽₂) for every L by
  §1(c), the nonzero arrow (2) of F(1) goes to 0.
- The support inclusion cannot be dropped from §3(d): take φ = id of ℚ, L = L′ = Any(ℚ), S_i = ℚ,
  S′_i = ℤ and X = X′ = F(1). X′ matches X (concrete objects with equal identities, §3(b)), but the
  arrow (1/2) of F(1) over ℚ has as its only possible partner (1/2), which is not over ℤ.
- Spanning is stronger than spanning at each index: on I = ℕ, in V(Any(ℤ), b, ℤ), let s be the
  vectors e_j of F(1) with entry 1 at index j and 0 elsewhere (0/1 columns of a constant shape, so
  vectors). Each {(e_j)_i : j} spans F(1)_i finitely, but s does not span F(1): for any splitting
  p∘q = 1 through a concrete W, request at i_n = n a label whose column of p_n is nonzero; one
  vector of s would then be nonzero at infinitely many indices. So the converse of §6(d) fails.
- The filed examples of §5: finite fibres (I a point, E = ℕ, h the identity) and finite m_i
  (I a point, m = ℕ, x_n = n) cannot be dropped.
- For v = 0, b⁽ⁿ⁾ = (2^(n+1), T) and u_(b⁽ⁿ⁾) = sc(T)·(1 + 2^(n+1)); the families allowed for b are
  those with w/sc(T) bounded.

## Suppliers

The two suppliers this part rests on are board-only (Part I and GrowthBounds). On main it cites only
ArtinAlgebras 0.5, as filed (§4's Needs line); no open roadmap pull request supplies it. It writes no
addition to any roadmap: the filing asks for none, and the one general statement it states (G1) has
no owner.

- **ControlledMatricesAndLicensedPresentations** (Part I; board target #50376, triage merged as
  board PR #50451; design job #50456 claimed, no design yet; not on main, not in the merge order).
  The sections in the table under "Citing Part I and GrowthBounds". The merge order must place Part I
  before this part.
- **GrowthBoundsAndRankEstimatesForDepthMatrices** (board design submitted as board PR #50421; not
  on main, not in the merge order). Conventions (ℓ, sc), 1.1(a), (b)(i)–(v) (allowances, linear,
  polynomial, exponential-linear and moderate size, their rules) and 1.2 (moderate size at a scale).
  Used in §§10–11. The merge order must place it before this part (Part I needs it too).
- **ArtinAlgebras** (main, `TauCetiRoadmap/RepresentationTheory/ArtinAlgebras`), 0.5: additive
  closures and additive generators, named as the nearest roadmap of G1 and for §4(c)'s additive
  generator. The Lean statements used are Tau Ceti's.
- **Tau Ceti** (pinned). Named in the filing, all found at the pin: `TauCeti.additiveClosure_iff`,
  `TauCeti.additiveClosure_iff_exists_sum_comp_eq_id`, `TauCeti.IsAdditiveGenerator`,
  `TauCeti.IsAdditiveGenerator.isSeparator`, `IsIdempotentElem.eq_sum_smul_col`. Found here in
  addition (G1): `CategoryTheory.Functor.hom_ext_of_sum_comp_eq_id`,
  `CategoryTheory.Functor.isZero_obj_of_sum_comp_eq_id`.
- **Mathlib** (pinned). The declarations of the filed General inputs and Needs lines, all found at
  the pin: `Matrix.map`, `Matrix.map_mul`, `Matrix.mul_apply`, `CategoryTheory.Retract.map`,
  `map_sum`, `map_list_prod`, `CategoryTheory.coyonedaEquiv`, `CategoryTheory.prod'`,
  `CategoryTheory.IsSeparator`, `CategoryTheory.isSeparator_def`, `CategoryTheory.moduleEndLeft`,
  `Module.Finite.exists_comp_eq_id_of_projective`, `CategoryTheory.Preadditive.sum_comp`,
  `CategoryTheory.Preadditive.comp_sum`, `CategoryTheory.Functor.map_sum`,
  `CategoryTheory.Idempotents.Karoubi.decompId`, `Finite.exists_infinite_fiber`,
  `Set.Infinite.natEmbedding`, `CategoryTheory.Grothendieck`, `CategoryTheory.Subfunctor`,
  `CategoryTheory.Subfunctor.preimage`, `CategoryTheory.Limits.limitObjIsoLimitCompEvaluation`,
  `Asymptotics.isBigO_top`, `Asymptotics.IsBigO.comp_tendsto`, `Asymptotics.IsBigO.add`,
  `Asymptotics.IsBigO.mul`, `Filter.eventually_map`, `Filter.eventually_atTop`, `Filter.atTop_neBot`,
  `Filter.map_neBot` (an instance), `Equiv.ofInjective`.

## Consumers

None is filed on the board, opened as a pull request or in the merge order yet. The filing names, as
planned users: ProjectiveFramesAndHighTwists, SensorDescentAndColumnDetection,
SheafOperationsAndBinomialCompression and CoefficientSystemsAndLocalConditionsPartIII, and, among the
29 parts of the family that are planned to cite it, most often TwistGeometryAndCountingDataPartIII,
RankTestsAndFrameConditionsPartII, PeriodsPackingAndTheExternalFactorPartIV,
RectangularVanishingAndDualityPartIII, DisplacementAndTestsForFramesAndSharpPairsPartIII,
JetOperatorsAndFinitePlaceWindowsPartIV and MatrixSheavesAndScalarExtensionPartII. The family's end
goal is LeadingTermsOfLFunctionsOfAbelianVarieties. The design should word these as planned
("plans", "is planned to build on"), never as existing roadmaps.

## Sources

All are legal (author-page: the authors' own repository openai/math, Apache-2.0), recorded in
`packages/ControlledMatricesAndLicensedPresentationsPartII/sources.toml` at commit a2bbc6f under the
keys Part I uses, and read. No text is missing.

- **OAI26lib**, the collection's formal library (Lean 4, machine-written, not built here): folder
  lean/OAI/NumberTheory/BirchSwinnertonDyer/BSD, files Log/{BaseChange, Based, VPVector,
  VectorTensor, Scope, Relax, Bundle}.lean, ControlVector.lean and SharedCatVector.lean. None contains
  sorry, admit or an axiom; the blobs are the same at 0364b3e. Cited for provenance (the Lean locators
  of each section). Declarations to cite by file and name, not by line.
- **OAI26SAC1**, "Synthetic arithmetic cohomology I. Construction and Riemann–Roch" (OpenAI, 2026):
  Definition 9.2 (pp. 54–55) and Definition 9.4 (p. 55). Comparison only (filed §13(a), (b)).
- **OAI26SAC2**, "Synthetic arithmetic cohomology II. Comparison to Galois cohomology" (OpenAI, 2026):
  Definition 8.11 (p. 46), Corollary 8.13 with its proof (p. 47). Comparison only (filed §13(c)).

The filing's "l." line numbers are those of its own extraction of the PDFs; the README must cite
these works by definition number and printed page only (printed pages equal page positions in both,
checked).

## Risks

- **Suppliers not merged.** Part I has only a merged triage (its design job #50456 is claimed);
  GrowthBounds has a design under review.
  Neither is in the merge order. The order must be GrowthBounds, then Part I, then this part. If Part
  I's design renumbers (its triage fixes filed §N = minor id), the table of citations above moves
  with it; the design must read Part I's design README for its final ids and names.
- **Citation form.** While Part I and GrowthBounds are board-only, the section check may refuse
  signed citations of them on Needs lines; use the form the check accepts at the time and sign once
  content pull requests exist.
- **Strict equalities.** §2(c) and §12(b) assert equalities of functors and of objects. As in Part I,
  they hold because objects carry actual matrices and licences, but they are fragile under dependent
  types in Lean. The design should state them on objects and arrows, or as isomorphisms with
  identity components, wherever a consumer does not need equality of functors.
- **Suggested.lean needs Part I's definitions.** The headlines need Idem(R), budgets, tame
  structures, finite dual bases and V(L, b, S) (Part I) and GB's growth classes, none of which is in
  the libraries. The acceptance test must restate them exactly as Part I's and GB's `Suggested.lean`
  define them, without sorry'd data. That is long but elementary. The design may choose as Lean
  headlines those needing the fewest definitions: the general statement of §4 (pure category
  theory), the selection principle of §5, the relaxation of §§10–11 (budgets and GB's growth classes
  only), then §3(e).
- **Lean details.** Pointed functors between categories whose hom-sets lie in different universes
  need lifted hom-sets (as filed for `coyonedaEquiv`). Mathlib's `Grothendieck` takes a functor to
  `Cat`, so preorders of parameters become categories and the reindexing functor must be strictly
  functorial (it is: b ↦ b∘f).
- **No foundations far above the library.** Everything is elementary category theory, matrix
  algebra and growth bounds over the pinned Mathlib and Tau Ceti; the collection proves every filed
  section of §§1–12 without sorry, and the deductions have short routes.
- **Source character.** The manuscripts and the Lean collection are machine-written and not
  refereed. Only the comparison section rests on the manuscripts; every statement rests on its route.
