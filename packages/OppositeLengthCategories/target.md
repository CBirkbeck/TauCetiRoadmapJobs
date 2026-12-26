Verdict: design
Name: OppositeLengthCategories
Base: none
Owner: none

# Opposite length categories, Part I: the opposite of an additive category with cuts, with annihilators, reversed arrows, the same tensor product and complementary lengths

## Scope

This is a new roadmap, Part I of a three-part family that the filing names (I, opposites; II, flags
with normalised lengths in an opposite; III, dual subobjects of bundles and the reading of finite
binary labels as flags in an opposite). Parts II and III are not filed on the board: no target,
design or pull request carries them (report, "Searches"). The filed text,
`packages/OppositeLengthCategories/filed.md`, is the specification, and the design reads all of it.
The report, `reports/TARGET-OppositeLengthCategories.md`, records the searches, the check of every
filed route and the check of every filed locator.

### Why `design`

- **Nobody owns it.** No roadmap on main, no open roadmap pull request, no board package, target or
  design, and neither pinned library states an opposite of an additive category with cuts: a second
  such category with bijections on objects and arrows that reverse composition and with mutually
  inverse order-reversing maps between the cuts of X and of X∨ (report, "Searches"). Mathlib has the
  abstract opposite category and, for abelian categories, its abelian structure and the subobject
  order isomorphism; it has no opposite realised again by abelian groups and lattices of subgroups,
  which is what the whole family needs and what filed §2 builds for every C, abelian or not.
- **Not a Part II.** The objects are those of AbelianCategoriesWithLength (a four-part family of
  board designs, #46901, #46900, #46934, #47006) and the tensor products are those of
  TensorAbelianEnvelopes (board design #47178 and its parts). Both families' triage briefs list
  opposites as *not planned there* and name this target as a consumer:
  `packages/AbelianCategoriesWithLength/target.md` (Scope and Consumers),
  `packages/AbelianCategoriesWithLengthPartIII/target.md` ("Not planned here", C1, Consumers) and
  `packages/TensorAbelianEnvelopes/target.md` (Scope, Consumers). Duality is a new direction, not a
  continuation of either base, and it is filed as Part I of its own family. So it is a new roadmap
  that cites both, as the TensorAbelianEnvelopes brief did for the same reason.
- **No merge.** Every open target and design on the board was compared by object (issue bodies and
  board files read as data). None states an opposite, an annihilator map on cuts or a transfer of
  charges and lengths to an opposite. The words "mirror" and "reversal" occur elsewhere with other
  meanings (the symmetric form of a statement in TensorAbelianEnvelopesPartIII, CoherentArithmeticCategoriesPartIII
  and PositivePrimitiveCategoriesOfDiagrams; the reversal of a pair of rows in ClippedMotionOfFlags).
  CoherentArithmeticCategories I–V (#45712–#45716) contain no opposite and do not cite M3's
  Proposition 5.50. SwitchActivationAndDetectionPartII's brief already records this target as
  sharing words only.

### What this part owns

All of it is general mathematics on one small additive category with cuts; no bundle, degree or
field of scalars occurs (filed §6). Five groups of statements, from the filed §§1–5:

- **Opposites and their laws (filed §1(a)–(c)).** The data of an opposite (C∨, X ↦ X∨, f ↦ f∨,
  perp_X, orth_X) with the laws (M1)–(M8); a structured opposite, carrying each structure that C
  has; the laws (K1)–(K4). The statement of the headline (filed §1(d)) as a proposition, and the
  opposite C∨ fixed by choice once the headline is proved.
- **The calculus of annihilators on any opposite (filed §3(a)–(f)).** Order, meets and joins,
  images and preimages in both directions, kernels and images (perp_X(ker f) = im f∨,
  perp_Y(im f) = ker f∨), the exchange of mono and epi, exact and short exact pairs, the arithmetic
  of arrows, biproduct arrows, and the objects sub_X(U)∨ and (X/U)∨. Only (M1)–(M8) are used.
- **Existence of an opposite by reversing the lattices (filed §2(a)–(e)).** The reversed seed S of
  C, its weak pullbacks by an explicit cut of a biproduct, the bijection of arrows obtained from a
  simulation of S through the graph criterion, and the resulting opposite. This is the only place
  where the deep cited theorem (AbelianCategoriesWithLengthPartIII §3(e), simulations of seeds)
  enters.
- **The structure carried to any opposite, and the proof of the headline (filed §4(a)–(h)).**
  Chosen subobjects and quotients with (K1); the tensor product with the factors in the same order
  and the braiding reversed, (K2); flatness and Biexact; the unique rectangle structure of C∨; the
  charge q∨ with (K3); the length with (K4), the isometry of perp_X for the rank distance,
  rankedness and completeness; ProductLength. Then §4(h) joins §2(e) and §4(a)–(g) into §1(d).
- **Rules for the opposite (filed §5(a)–(g)).** Charges and relative ranks reversed, lengths and
  ranks kept, perp_X and orth_X isometries on single objects and 1-Lipschitz on all cuts, flatness
  and apartness kept, the comparison rules f∨(perp_Y V) ≤ perp_X(U) ⟺ f(U) ≤ V and its dual, and
  StrictZero for C∨.
- **Comparisons (filed §1, Compare (i)–(iii), written here).** With Mathlib's opposite category,
  its abelian structure, its subobject order isomorphism and the monoidal and braided structures of
  an opposite; and the construction of an opposite for abelian C from Mathlib's `Abelian Cᵒᵖ`
  without §2.

Filed §6 states nothing: it says what later statements take (the fixed C∨, the laws and the rules
of §§3, 5). It goes into the README's paragraph on consumers.

### Boundaries (imported by name and section, never restated)

- **AbelianCategoriesWithLength** (board design #46901): additive categories with cuts, ker, im,
  mono, epi, exactness and [abelian] (filed §1(a)–(c)); the lattice L(C) and its component rules
  (§1(d)); the image–preimage adjunction (§2(a)); biproduct arrows (§3(a)); the graph criterion
  (§3(c)); induced arrows on quotients (§3(e)); the abelian comparison in both directions (§3(g),
  (h)); charges, their rules and their construction object by object (§4(a)–(c)); lengths, rel and
  rd (§4(d)); completeness and completeness from the objects (§4(g), (h)); and its general statement
  G1 (charges in any abelian group).
- **AbelianCategoriesWithLengthPartIII** (board design #46934): seeds (filed §1(a), (b)), weak
  pullbacks (§1(c)), displays and simulations (§3(b)), the calculus of displays (§3(c)) and the
  existence of simulations (§3(e)).
- **TensorAbelianEnvelopes** (board design #47178): tensor product, apart, flat, RightExact,
  Biexact, rectangle structure, StrictZero (filed (1.1)–(1.6), (1.9)); the second hexagon (1.14);
  symmetry of apartness (1.17); the first rules (2.2), uniqueness (2.4) and existence (2.5) of a
  rectangle structure; Biexact implies RightExact (3.3); ProductLength (4.1) and its consequences
  (4.2).
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443, merge order 7): 2.2(i),
  the valuation k − val on the order dual of one lattice.
- **Mathlib**: opposite categories, their preadditive, zero-object, biproduct, abelian, monoidal
  and braided structures, the subobject order isomorphism of an abelian category, and the
  annihilator of a subspace (Suppliers).
- **Not in this part, as filed:** flags and normalised lengths in an opposite (Part II); dual
  subobjects of bundles, degrees, and the reading of finite binary labels as flags (Part III); tags
  and shapes, which a structured opposite does not carry (TensorAbelianEnvelopes (1.10) and
  TensorAbelianEnvelopesPartV 2.1, prose only); no tensor dual or pairing X ⊗ X∨ → 1 is given.

### Constraints for the design

- **C1, the formal setting is AbelianCategoriesWithLength's.** That brief (its C1) fixes the setting
  of the family: recommended, a Mathlib category with `Preadditive`, a chosen zero object, chosen
  binary biproducts and a faithful additive functor to `AddCommGrpCat`; else the source's one-group
  form with total composition and addition. This part follows whatever that design fixes.
  - In the Mathlib form, "a bijection f ↦ f∨ of all arrows" is a family of bijections
    Hom(X, Y) → Hom(Y∨, X∨), or equivalently a functor from Mathlib's `Cᵒᵖ` to C∨ that is bijective
    on objects and on each Hom set (filed Compare (i)). The total forms of (M3) for non-matching
    arrows (filed §3(e), last sentence) belong only to the one-group form; state them only if that
    form is chosen.
  - (M2), (M4), (K1) and (K2) are equalities of objects and arrows, with the chosen 0, biproducts,
    subobjects, quotients and tensor product. Mathlib's `CategoryTheory.Limits.BinaryBiproductData.op`
    exchanges inl with fst exactly as (M4) asks, which the design can use in Compare (iii).
  - The bracketed items of a structured opposite (filed §1(b)) are structures on C∨ given as
    functions of the corresponding structures on C (the source passes them as instance arguments).
- **C2, the headline is a proposition; the chosen opposite is data without a proof.** The
  acceptance test states §1(d) as two existence statements. The fixed opposite C∨ is defined by a
  choice guarded by a decidable test, as the source does: take some data satisfying the laws if such
  data exists, and a default (C itself, with identity bijections) otherwise. This needs no proof and
  no sorry'd data. The rules of filed §5 are then stated for that C∨ with no hypothesis: they follow
  from the proved headline. The source states them under a class that asserts the laws; the README
  says this once in a Lean note and does not copy the class.
- **C3, no cycle: the headline is stated early and proved last.** §1(d) needs §§2 and 4, which need
  §1(a)–(c). State §1(a)–(c) and the proposition of §1(d) in the first layer; prove it as the last
  item of the structure layer (filed §4(h)), with a pointer at §1(d). The calculus of filed §3 uses
  only (M1)–(M8) and goes before §4; filed §2 needs only §1(a) and the suppliers. One order that the
  dependencies allow, with layers named by their mathematics:
  1. opposites and their laws (filed §1(a)–(c), the statement (d), the Remark and the Checks);
  2. the calculus of annihilators on any opposite (filed §3);
  3. existence of an opposite by reversing the lattices (filed §2);
  4. structure carried to an opposite, and the proof of the headline (filed §4);
  5. rules for the opposite, and the comparisons with Mathlib (filed §5, filed §1 Compare).

  Layers 2 and 3 may be exchanged. Never name a layer after a file or a section of the source.
- **C4, ids.** Keep each filed section as one item whose minor id is the filed § number, with the
  filed letters unchanged: filed §N(x) is item k.N(x) in whichever layer k holds it (in the order
  above: 1.1, 2.3, 3.2, 4.4, 5.5). The Compare paragraph of filed §1 needs §§3, 4, so it becomes its
  own item in the last layer, with the next free minor id 7 and its letters (i)–(iii); 6 stays unused,
  as filed §6 states nothing. No consumer cites this part yet, but Parts II and III will be filed with the filed
  numbers (the Scope cites "Part I §1(d)"); publish the table filed §N(x) ↔ k.N(x) once in the
  README. New items (G1–G3) take new letters at the end of the item they extend.
- **C5, citing the suppliers.**
  - Translate the filed "AbelianCategoriesWithLength Part I §n(x)" to "AbelianCategoriesWithLength
    §n(x)", "… Part III §n(x)" to "AbelianCategoriesWithLengthPartIII §n(x)", and "TensorAbelianEnvelopes
    Part I §n(n.m)" to "TensorAbelianEnvelopes n.m" (that brief's C2: filed (n.m) is item n.m).
  - The three suppliers are board designs with no content pull request. Cite them at their filed
    numbering, and re-check every citation against their designs when those exist (the
    AbelianCategoriesWithLengthPartIII brief recommends filed §1 → 1.1, §3 → 3.3). On Needs lines and
    in Dependencies paragraphs use the form the gate accepts at design time for suppliers without a
    content pull request; ContinuousRankLatticesAndFiltrationsPartIII is an open pull request and is
    cited signed.
  - **Hom groups come from AbelianCategoriesWithLength §1(a), not TensorAbelianEnvelopesPartVI.**
    The filed §2 Needs cites TensorAbelianEnvelopes Part VI §2(2.1) for the groups Hom(X, Y). That
    item says itself that in the terms of AbelianCategoriesWithLength §1(a) the group structure is
    part of the definition (a `Preadditive` category in the recommended setting). Cite
    AbelianCategoriesWithLength §1(a) on the Needs line and TensorAbelianEnvelopesPartVI 2.1, if at
    all, in prose. Otherwise this part would wait in the merge order for TensorAbelianEnvelopes
    Parts II–VI, which it does not use.
  - Write AbelianCategoriesWithLength's names rel and rd for the filed gap and d₁, and mention the
    filed names once.
- **C6, homonyms and Lean names.** "Opposite" here is a category with cuts realised by groups; it is
  not Mathlib's `Opposite` or `Cᵒᵖ`, which the README keeps for the abstract opposite of Compare.
  Write C∨, X∨, f∨ for this part's objects. "Annihilator" is perp_X and orth_X, not
  `Submodule.dualAnnihilator`, which is the model of Checks (1). No tensor dual is asserted. "Length"
  and "charge" are AbelianCategoriesWithLength's (that brief's C4). The roadmap's Lean names avoid
  `Opposite` and `op` as structure names; the source's names (`Mirror`, `BackKit`, `Back`) need not
  be kept.
- **C7, the Checks and the comparison with M3 are kept.** The filed Checks are part of the
  specification, in the design's own words: finite-dimensional vector spaces with duals, transposes
  and annihilators, and the strict model of the spaces kⁿ with transposed matrices; all M(X) = 0;
  ℤⁿ with all subgroups, where multiplication by 2 has a non-mono, epi opposite; Biexact cannot be
  weakened to RightExact (finitely generated abelian groups and ℤ/2, a prose check, as it assumes a
  strict model); the opposite of a non-ranked length is not ranked; negative charges; two lines in a
  plane for the reversed relative ranks, and the need for U ≤ M(X) in §5(b). The comparison with M3
  (Proposition 5.50, its proof, (5.19)) stays prose: M3's statement is on coherent arithmetic
  categories with bundles and degrees, another object, and its proof goes through a tilt in the
  bounded derived category.
- **C8, the acceptance test.** `Suggested.lean` states with `sorry`, no sorry'd data and no
  `set_option`:
  - §1(d), both clauses, as existence statements (C2);
  - from §3(d), for any opposite: perp_X(ker f) = im f∨, and f∨ is mono iff f is epi;
  - from §5(c), (d), for the fixed C∨ of a category with a length: rk X∨ = rk X, len f∨ = len f,
    and rd(perp_X U, perp_X U′) = rd(U, U′) for U, U′ ≤ M(X);
  - G1 below.

  These need the definitions of AbelianCategoriesWithLength (additive category with cuts, charge,
  length) and TensorAbelianEnvelopes (tensor product, Biexact, rectangle structure, ProductLength).
  Import their `Suggested.lean` once they exist; do not restate their definitions unless their
  designs ask for it (the AbelianCategoriesWithLengthPartIII brief's C8 says the same).
- **C9, a redundant bracket.** In filed §1(b) the rectangle clause asks C for [tensor product,
  abelian, Biexact, a rectangle structure], and the construction (filed §4(d)) does not use the
  rectangle structure of C. Under [tensor product, abelian, Biexact] C has one anyway
  (TensorAbelianEnvelopes 3.3 and 2.5). The design may state the clause under [tensor product,
  abelian, Biexact] and keep the filed bracket in a remark; the content is the same.

## Final targets

C is an additive category with cuts (AbelianCategoriesWithLength §1(a)) throughout; f : X → Y is an
arrow, U, U′ cuts of C, V, V′ cuts of C∨. OAI26lib is the source's library, OAI26RHE the manuscript
M3 (Sources).

1. **Opposites and structured opposites** (filed §1(a)–(c); OAI26lib Cat/Back/Defs.lean, the
   structures `Mirror`, `Mirror.Laws`, `BackKit`, `BackKit.Laws`). An opposite of C is an additive
   category with cuts C∨ with a bijection of objects X ↦ X∨, a bijection of arrows f ↦ f∨ and maps
   perp_X : L(C) → L(C∨), orth_X : L(C∨) → L(C) for every X, with (M1) f∨ : Y∨ → X∨; (M2) 0∨ = 0
   and (X ⊞ Y)∨ = X∨ ⊞ Y∨; (M3) identities, composites (reversed) and sums of parallel arrows kept;
   (M4) pr₁, pr₂ of X ⊞ Y go to in₁, in₂ of X∨ ⊞ Y∨; (M5) perp_X(U) ≤ M(X∨), orth_X(V) ≤ M(X);
   (M6) perp_X(orth_X V) = V ∩ M(X∨), orth_X(perp_X U) = U ∩ M(X); (M7) both maps antitone; (M8)
   perp_X(f⁻¹U) = f∨(perp_Y U) for U ≤ M(Y). A structured opposite adds, for each structure C has,
   the same structure on C∨ (filed §1(b)), with (K1) (i_U)∨ = p_(perp_X U), (p_U)∨ = i_(perp_X U);
   (K2) 1∨ = 1, (X ⊗ Y)∨ = X∨ ⊗ Y∨, (f ⊗ g)∨ = f∨ ⊗ g∨, (c_(X,Y))∨ = c_(Y∨,X∨); (K3)
   q∨(perp_X U) = q(X) − q(U) for every charge q and U ≤ M(X); (K4) len(perp_X U) = rk X − len U.
   Definitions; the Remark (q∨ and the length are determined by (K3), (K4)) is T1.
2. **The headline** (filed §1(d); OAI26lib Cat/Builder/Mirror.lean `Builder.mirrorExists`,
   Cat/Back/Kit.lean `BackAPI.proved`, assembled in Join/Part21.lean as `Join.Sheet.MirrorExists`
   and `Join.Sheet.BackAPI`). Every additive category with cuts has an opposite, and has a
   structured opposite with (K1)–(K4). T1 from targets 3 and 5, given
   AbelianCategoriesWithLengthPartIII §3(e). One structured opposite C∨ is then fixed by choice (C2).
3. **Existence by reversing the lattices** (filed §2; Cat/Builder/Opposite.lean `Opposite.seed`,
   `Opposite.weakPB`, `Opposite.cos`, `Opposite.arr_surj`, `Opposite.arr_inj`, `Opposite.flip_bij`,
   `Opposite.exists_simulation`; Cat/Builder/Mirror.lean). (a) The objects of C, the groups
   Hom_C(B, A) as arrows A → B, the biproducts with injections and projections exchanged, and the
   lattices L(A) with the order reversed, with image φ⁻¹ and preimage φ(·), form a seed. (b) It has
   weak pullbacks: for φ : T → A, γ : T → B, u ∈ L(A), v ∈ L(B) with γ⁻¹(v) ≤ φ⁻¹(u), the cut
   W = in₁(u) + in₂(v) + im(in₁φ − in₂γ) of A ⊞ B has in₁⁻¹(W) = u, v ≤ in₂⁻¹(W) and
   (in₁φ − in₂γ)⁻¹(W) = M(T). (d) For a simulation F of this seed with F(0) = 0, φ ↦ F(φ) is a
   bijection from the arrows B → A of C onto the arrows F(A) → F(B). (e) X∨ = F(X), f∨ = F(f),
   perp_X(U) = F(U ∩ M(X)) and orth_X its inverse on L(X∨) form an opposite of C. T1 given
   AbelianCategoriesWithLengthPartIII §3(e).
4. **The calculus of annihilators** (filed §3(a)–(f), for any opposite; Cat/Back/Mirror.lean,
   Cat/Back/API.lean, e.g. `Arr.perp_im`, Cat/Back/Wt.lean). For all cuts: perp_X(U ∩ M(X)) =
   perp_X(U); perp_X(U) ≤ V ⟺ orth_X(V) ≤ U; perp_X and orth_X exchange ∩ and +;
   perp_X(f⁻¹U) = f∨(perp_Y U), perp_Y(fU) = (f∨)⁻¹(perp_X U) and the two dual rules;
   perp_Y(im f) = ker f∨ and perp_X(ker f) = im f∨; f∨ is mono iff f is epi, epi iff f is mono, iso
   iff f is; (g∨, f∨) is (short) exact iff (f, g) is; (f, g)∨ = [f∨, g∨], [f, g]∨ = (f∨, g∨),
   (f ⊞ g)∨ = f∨ ⊞ g∨; [abelian, (K1)] sub_X(U)∨ = X∨/perp_X(U) and (X/U)∨ = sub_(X∨)(perp_X U). T1.
5. **The structure on an opposite** (filed §4(a)–(h); Cat/Back/Kit.lean `Mirror.kit`,
   `Mirror.kit_laws`). For any opposite: [abelian] the arrows (p_(orth V))∨ and (i_(orth V))∨ are
   chosen subobjects and quotients with (K1); [tensor product] (b) defines a tensor product on C∨
   with (K2); X∨ is flat iff X is, so Biexact passes; [tensor product, abelian, Biexact] C∨ has
   exactly one rectangle structure; every charge q gives the charge q∨(V) = q(X) − q(orth_X V) with
   (K3); for a length this is a length with (K4), perp_X is an isometry of L(X) onto L(X∨) for rd,
   and ranked and complete pass to C∨; ProductLength passes. (h) With target 3 this proves target 2.
   T1.
6. **Rules for the opposite** (filed §5(a)–(g); Cat/Back/API.lean `dist_perp`, `lipschitz_perp`,
   `dist_orth`, `lipschitz_orth`, `Apart.back`, `back_map_le_iff`). For the fixed C∨:
   q∨(X∨) = q(X), q∨(im f∨) = q(im f); rel_(q∨)(perp_X U′, perp_X U) = rel_q(U, U′) for U ≤ M(X)
   and every cut U′, and the dual rule; rk X∨ = rk X, len f∨ = len f, len(orth_X V) = rk X − len V;
   perp_X and orth_X are isometries on single objects and 1-Lipschitz on all cuts; flat and apart
   are kept; f∨(perp_Y V) ≤ perp_X(U) ⟺ f(U) ≤ V and f(orth_X Q) ≤ orth_Y(P) ⟺ f∨(P) ≤ Q;
   [abelian, StrictZero] C∨ has StrictZero. T1.
7. **Comparisons with Mathlib** (filed §1 Compare (i)–(iii), written here). (i) For every opposite,
   op X ↦ X∨, fᵒᵖ ↦ f∨ is an isomorphism of categories from Mathlib's `Cᵒᵖ` onto C∨, additive, with
   0 and ⊞ kept and injections exchanged with projections. (ii) For [abelian] C, reading cuts as
   subobjects (AbelianCategoriesWithLength §3(g)), perp_X is
   `CategoryTheory.Abelian.subobjectIsoSubobjectOp` at X and orth_X its inverse. (iii) For [abelian]
   C an opposite exists without target 3: Mathlib's `Abelian Cᵒᵖ` with a faithful exact functor to
   abelian groups (AbelianCategoriesWithLength §3(h)), X∨ = op X, f∨ = fᵒᵖ,
   perp_X(U) = im F((p_U)ᵒᵖ). T1.

General statements (principle 3). The filed statements are already at full generality (every
additive category with cuts, abelian or not); these three are added beside them, and the filed ones
stay final targets as filed.

- **G1, symmetry and uniqueness.** If (C∨, ∨, perp, orth) is an opposite of C, then C with the
  inverse bijections, perp′_(X∨) = orth_X and orth′_(X∨) = perp_X is an opposite of C∨. Route: (M1)–
  (M3), (M5)–(M7) are those of C∨ read backwards; (M4) is target 4's in_i ↦ pr_i (filed §3(e)); (M8)
  is orth_Y((f∨)⁻¹V) = f(orth_X V) (filed §3(c)). Consequently any two opposites of C are joined by
  bijections on objects, arrows and cuts (∨₂ after the inverse of ∨₁, and perp₂ after orth₁) that
  keep composition, sums, 0, ⊞ with its four arrows, order, images and preimages. Why: the double
  opposite is C again, and a later statement may use any opposite; the filed §3 states the rules
  in both directions without saying this. Tau Ceti's `CategoryTheory.Functor.dualityEquivalence`
  (involutive dualities of one category) is a comparison only.
- **G2, charges with values in any abelian group.** AbelianCategoriesWithLength's general statement
  G1 has charges with values in an abelian group G. For such q, q∨(V) = q(X) − q(orth_X V) is a
  G-valued charge on any opposite, with (K3), and the rules of filed §5(a), (b) hold for it. Route:
  filed §4(e) and §5(a), (b) use additivity and rank–nullity only, never the order of ℝ.
- **G3, universes.** For C with objects in a universe u, arrows in v and groups in w, the headline
  holds with C∨ having objects in u, arrows in v and groups in max(u, v, w): the reversed seed has
  objects in u, arrow groups in v and lattices of subgroups in w, and
  AbelianCategoriesWithLengthPartIII's realization lands in max(u, v, w) (that brief's C3). So C∨
  is of the same kind whenever u and v are at most w, as for a small category with groups in the
  universe of its objects; the source's single universe (`Type 1`) is that case.

## Suppliers

The filing asks no supplier for an addition. Each cited statement was read where it stands (report,
"Supplier contracts").

- **AbelianCategoriesWithLength** (board design #46901, triage merged, no design yet; filed numbering):
  §1(a)–(d) (definition, ker/im/mono/epi/exact, [abelian] with i_U and p_U, L(C) with
  (U + U′) ∩ M(X) = U ∩ M(X) + U′ ∩ M(X)); §2(a) (adjunction, used in the seed's (S1) and in §5(f));
  §3(a) ((f, g), [f, g], f ⊞ g); §3(c) (graph criterion, §2(d)); §3(e) (induced mono on quotients,
  Compare (iii)); §3(g), (h) (Compare (ii), (iii)); §4(a)–(d) (charges, (b)(ii) for §4(e), (c) and
  (c)(i) for §4(e), (f), (d)(ii) for §5(d)); §4(g), (h) (complete, §4(f)); G1 (for G2 here).
- **AbelianCategoriesWithLengthPartIII** (board design #46934, triage merged, no design yet; filed
  numbering, recommended ids 1.1(a)–(c), 3.3(b), (c), (e)): seeds and weak pullbacks §1(a)–(c);
  displays and simulations §3(b); the calculus of displays §3(c) (F of a meet in the reversed order
  is a sum); the existence of simulations §3(e), with its universe form (G3).
- **TensorAbelianEnvelopes** (board design #47178, triage merged, no design yet; filed (n.m) is item
  n.m): 1.1–1.6, 1.9, 1.14, 1.17, 2.2, 2.4, 2.5, 3.3, 4.1, 4.2.
- **ContinuousRankLatticesAndFiltrationsPartIII** (open pull request #7443 at its head; merge order
  7): 2.2(i), for the comparison in filed §5 ("on one lattice").
- **TensorAbelianEnvelopesPartVI** (board target #45606) 2.1 and **TensorAbelianEnvelopesPartV**
  (#45605) 2.1: prose only (C5; filed §1(b), "Not carried").
- **Mathlib** (pinned; each read where it stands):
  - Opposite categories: `CategoryTheory.Category.opposite` (CategoryTheory/Opposites.lean); the
    instance `Preadditive Cᵒᵖ` and `CategoryTheory.Functor.op_additive`
    (CategoryTheory/Preadditive/Opposite.lean); `CategoryTheory.Limits.hasZeroObject_op`;
    `CategoryTheory.Limits.BinaryBiproductData.op`, `CategoryTheory.Limits.BinaryBicone.op` and the
    instance `HasBinaryBiproducts Cᵒᵖ` (CategoryTheory/Limits/Shapes/BinaryBiproducts.lean).
  - Abelian: the instance `Abelian Cᵒᵖ`, `CategoryTheory.kernelOpUnop`,
    `CategoryTheory.cokernelOpUnop`, `CategoryTheory.imageOpOp` (CategoryTheory/Abelian/Opposite.lean);
    `CategoryTheory.Abelian.subobjectIsoSubobjectOp` (CategoryTheory/Abelian/Subobject.lean), built
    from the cokernel order map.
  - Monoidal: `CategoryTheory.monoidalCategoryOp`, `CategoryTheory.op_tensorObj`,
    `CategoryTheory.op_tensorHom` (CategoryTheory/Monoidal/Opposite.lean);
    `CategoryTheory.op_braiding` (CategoryTheory/Monoidal/Braided/Opposite.lean), the model of (K2).
  - Linear algebra, for Checks (1): `Subspace.orderIsoFiniteDimensional`,
    `Subspace.finrank_add_finrank_dualAnnihilator_eq`, `LinearMap.range_dualMap_eq_dualAnnihilator_ker`
    (LinearAlgebra/Dual/Lemmas.lean).
- **Tau Ceti** (pinned): `CategoryTheory.Functor.dualityEquivalence` and
  `CategoryTheory.Functor.IsInvolutiveDual` (TauCeti/CategoryTheory/InvolutiveDual.lean), a
  comparison for G1 only. Tau Ceti has no opposite of a category with cuts and no length on an
  opposite.

## Consumers

- **The family:** OppositeLengthCategories Parts II and III, as the filing describes them (flags with
  lengths divided by rank in an opposite; dual subobjects of bundles and the reading of finite binary
  labels as flags). Neither is filed. Their headline "laws for reading finite binary labels as flags
  in an opposite" is the source's `Mix.PacketAPI`, which the source's assembly (Join/Part21.lean,
  `Join.Mix.PacketAPI`) proves from `Join.Sheet.BackAPI`, this part's headline. No roadmap, pull
  request or board target restates `PacketAPI` (report).
- **Briefs that list this part as a consumer of theirs:** AbelianCategoriesWithLength,
  AbelianCategoriesWithLengthPartIII and TensorAbelianEnvelopes (all board designs). None of them uses
  the opposite, so there is no cycle.
- **End goal named by the filing:** RankAndOrderOfVanishing (open pull request #7620), through the
  collection's last stage; its README does not cite this part directly.

## Sources

Every text below was read through the sources service; none is missing, and no request was made.

- **OAI26lib**: OpenAI, the formal library of the openai/math repository, commit 25d68c0,
  Apache-2.0, licence class author-page, certified; the same key as in the AbelianCategoriesWithLength
  and TensorAbelianEnvelopes packages. Machine-written and unrefereed; consulted as text for
  definitions and routes, never built. Files under lean/OAI/NumberTheory/BSD/RADCOM:
  - Cat/Back/Defs.lean (target 1, the statement of target 2);
  - Cat/Builder/Opposite.lean, Cat/Builder/Mirror.lean, Cat/Builder/Simulation.lean (target 3);
  - Cat/Back/Mirror.lean, Cat/Back/API.lean, Cat/Back/Wt.lean (targets 4, 6);
  - Cat/Back/Kit.lean (target 5);
  - Join/Part21.lean (the assembly; Consumers).

  The filed line ranges of every one of these files match that commit (report). The README cites
  files and declaration names, never line numbers.
- **OAI26RHE**: OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric
  powers*, December 19, 2026 edition (M3), same repository and commit, author-page, certified;
  printed pages equal page positions. Compared only: Section 5.7, Proposition 5.50 (Opposite
  convention) and its proof (pp. 521–523), equation (5.19) (p. 522), and Proposition 6.14 (Reversal,
  p. 550), which restates it.
- **Mathlib** and **Tau Ceti**, as under Suppliers.
- Roadmaps: ContinuousRankLatticesAndFiltrationsPartIII at its pull-request head; the board briefs of
  AbelianCategoriesWithLength, its Part III and TensorAbelianEnvelopes.
- No book or paper is needed. The "written here" items (the Remark, Compare (i)–(iii), the Checks,
  the routes) have complete routes in the filing from Mathlib, the cited supplier sections and
  earlier items (report, "Check of the filed mathematics"). Linear duality for Checks (1) is in
  Mathlib.

## Risks

- **R1, the suppliers are not designed.** AbelianCategoriesWithLength, its Part III and
  TensorAbelianEnvelopes have merged triage briefs and open design jobs but no README and no
  `Suggested.lean`. Their designs may renumber (their briefs map filed ids to item ids) and may fix
  the formal setting differently. The design cites their filed numbering and re-checks every citation
  when their designs exist; its `Suggested.lean` imports theirs once they exist (C8). Nothing in this
  part can be stated on Mathlib alone: every statement needs the definition of an additive category
  with cuts, and the structured clause needs TensorAbelianEnvelopes' definitions. So the design
  should start once the designs of AbelianCategoriesWithLength and TensorAbelianEnvelopes have fixed
  the setting and their `Suggested.lean` (C1, C8); it restates none of their definitions unless their
  designs ask for it.
- **R2, one deep theorem under everything.** Targets 2, 3, 5 and 6 rest on
  AbelianCategoriesWithLengthPartIII §3(e), the simulation of seeds with weak pullbacks, which rests
  on that part's realization theorem (filters over paths of refinements). A change of its hypotheses
  (biproducts in the seed, the object with ⊤ = ⊥, universes) changes filed §2(c). For abelian C,
  Compare (iii) gives an independent route from Mathlib's `Abelian Cᵒᵖ` and Freyd–Mitchell.
- **R3, strict equalities in a Mathlib setting (C1).** (M2), (M4), (K1), (K2) and §3(f) are
  equalities of objects. They hold for the construction (targets 3 and 5 define C∨'s objects, sums
  and tensor products by transport), but only if the chosen biproducts, subobjects, quotients and
  tensor products are data of the definition, as AbelianCategoriesWithLength's brief recommends.
- **R4, universes (G3).** A definition that pins groups to the universe of objects would make the
  headline false as stated for categories whose objects or arrows live in a larger universe than
  their groups, or need a universe lift.
- **R5, sorry'd data (C2).** The fixed opposite is data. Defining it from the proved headline would
  need the proof in the acceptance test; the guarded choice avoids this.
- **R6, homonyms (C6).** Mathlib's `Opposite`, `Cᵒᵖ` and `dualAnnihilator`, "dual" in the sense of
  tensor duals, and the filed gap and d₁ against rel and rd.
- **R7, merge order.** No part of either supplier family is in the merge order yet. This roadmap must
  follow AbelianCategoriesWithLength, its Parts II and III (Part III cites Part II), and
  TensorAbelianEnvelopes; with C5 it need not follow TensorAbelianEnvelopes Parts II–VI.
- **R8, sources.** The library and M3 are machine-written and unrefereed. No statement rests on M3,
  and every route is checked here from Mathlib and the supplier statements (report).
