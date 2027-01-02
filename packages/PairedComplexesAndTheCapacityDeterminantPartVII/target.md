Verdict: design
Name: PairedComplexesAndTheCapacityDeterminantPartVII
Base: none
Owner: none

# Paired Complexes and the Capacity Determinant, Part VII: elementary functions of cells and admissible functions, weights, stocks with their sections, vanishing, entropy and sensor conditions, Galois worlds and surveys, test sites, plazas, rigs and scopes

Filed as board issue #50369. The filed text (`packages/PairedComplexesAndTheCapacityDeterminantPartVII/filed.md`,
§§1–23 in six layers) is the specification, and the design reads all of it. This brief records why
the target is a new roadmap and not a Part II, a duplicate or a merge. It lists what other roadmaps
and the libraries already state, so that the design cites those items and does not restate them
(C1–C9), the general forms to state beside the filed ones (G1–G3), the two additions as they stand
after the searches (A1, A2), and the risks. The report
(`reports/TARGET-PairedComplexesAndTheCapacityDeterminantPartVII.md`) lists every search behind it.

## Scope

### Why `design`

- **Not a Part II.** The filed name makes this the seventh part of PairedComplexesAndTheCapacityDeterminant.
  Part I of that name (board target #50368, claimed) treats paired complexes over a preadditive
  category, their assembled cochain complexes and homotopies (collection folder BSD/P3/Paired). This
  target uses nothing of it: no paired complex, lane, pivot or homotopy occurs in §§1–23, and the
  filing names no section of Part I. Parts II–VI are filed nowhere on the board. A `part-ii` verdict
  would make Part I a supplier, which is false and would put a false edge into the merge order.
  The filing uses "part" for the whole Birch–Swinnerton-Dyer family of the collection: its
  Notation calls EntropyTopologiesAndProbes "another part".
- **The name is kept.** No roadmap, open pull request or board package uses it. The family's later
  targets (the eight consumers named in the filing) will cite it by this name. It does not describe
  the content (Risk R8), and a human may rename the roadmap before the design starts.
- **Not a duplicate.** No roadmap on main, no open roadmap pull request, no board package and no
  pinned library declaration states cells and elementary functions on Λ, admissible functions,
  weights, the sections or vanishing conditions, pencils with parametrized target, stocks, sensors,
  the entropy law, worlds, shapes, surveys, presentations of Galois groups, plazas, rigs or scopes
  (report, "Searches"). Several filed items are owned elsewhere, and the design cites them (the
  boundary table below).
- **No merge.** Only §§20–21 overlap another open target. EntropyTopologiesAndProbes (#50364, filed
  first, claimed) owns probes. A test site (§20(a)) is a saturated probe of that roadmap with a
  functor to nonempty profinite spaces. The cost, reduced sheaves and entropy of §20(b) are that
  roadmap's §§4, 7 and 14, and the real dimension of §21(a) is its §16. The other 21 sections are a
  different theory: merging them into ET would make ET plan Galois cells, pencils of curves and
  stocks. So ET is a supplier, and §§20–21 import it by name and section (C6). Every other open
  target and design was compared by object (report, "Board").

### What this roadmap owns

Section ids L.n, where n is the filed section number and L its layer, with the letters kept (filed
§n(x) is L.n(x)). The ids are 1.1–1.3, 2.4–2.8, 3.9–3.11, 4.12–4.15, 5.16–5.19 and 6.20–6.23.

- **Layer 1 (1.1–1.3), cells, elementary and admissible functions, weights.** Totally imaginary
  Galois number fields in Q̄. Places as `AbsoluteValue.Place`, with their masses. Place cells and
  time cylinders with their measures. The space 𝒫 with H and the pinned elements. Regular families,
  admissible functions, presentations and 𝒮. Weights (width, μ, ν, energy) with their two
  conditions.
- **Layer 2 (2.4–2.8), dimension functions, sections and vanishing.** The valuation distance of an
  arbitrary function on a lattice (general). List tensor products and direct images of families of
  subobjects (general; C3). Positive dimension functions and categories with a chosen one. Drops,
  auxiliaries, evaluations and the sections conditions. Tests, margins, joint kernels and the
  vanishing conditions.
- **Layer 3 (3.9–3.11), base-point-free pencils.** Curves over number fields with an embedding
  into Q̄. ℙ¹(S) as Module.Grassmannian with base change. Pencils and their isomorphisms. Frames,
  frame torsors and homogeneous values. Sections of tensor powers, arcs, zero counts, deg P and its
  comparison with deg π. Generators, homogeneous free bases, vanishing orders and slots.
- **Layer 4 (4.12–4.15), filtrations, sensors, entropy law, stocks.** Systems J of decreasing
  left-continuous real filtrations. Flag expressions with weak and strict levels (C5). Rectangles,
  label cuts, cylinders and sensors. The entropy inequality and the entropy law, with the n-fold
  chain rule for finite linearly ordered O (FT11). Stocks and sensor closure.
- **Layer 5 (5.16–5.19), Galois worlds and presentations.** N_S and decomposition groups of places
  of Q̄, with right-invariant clopens. Worlds over S. Modes, paints, admissibility, relatedness,
  labels and hues. Shapes, windows, masks, good paints, ℓ-short shapes and reach(S). Surveys,
  presentations with their standard model, and global and local tags.
- **Layer 6 (6.20–6.23), test sites, plazas and scopes.** Test sites as saturated probes of ET with
  a functor X to nonempty profinite spaces (C6). L(U, A), readable bits, signals, their order,
  info_A and intersections. Categories with a monic coreflective subcategory and a real dimension,
  and dimensioned test sites (C6). Plazas, charts and rigs (C7). Alphabets, scopes and
  certification.

### Boundaries: owned elsewhere, cited and never restated

| Filed item | Stated already | Relation |
| --- | --- | --- |
| §20(a) test site without X | EntropyTopologiesAndProbes §§1–3: probe kits (K1)–(K6), loss (L1)–(L3), saturation (S1) = tails, (S2) = cones | identical axioms; the collection's `lift_exists` with monic ι_f is (K5) |
| §20(a) the topology J | ET §6 (1), J_P: null arrows in S and cost(f*S) = 0 | the Lean's field `J` with `cover` is J_P |
| §20(b) cost, reduced sheaves, entropy | ET §4 (cost), §7(b) (reduced), §14 (ent(X) = H(⊤, 0)) | identical; Subsingleton = zero for abelian groups |
| §21(a) nulls through ι_Y, Z(f) a relative kernel | ET §1(e) (general statement on coreflections onto N-trivial objects) | the converse direction is G2 |
| §21(a) δ | ET §16, (D1)–(D5), λ(f) = δY − δX + δZ(f), the probe P_δ (11) | identical axioms |
| §21(b) ultrapower and its saturation | EntropyTopologiesAndProbesPartII (weighted ultrapowers; its §3 (2), per ET §3), not yet filed | Risk R1 |
| §12(b) shifts, rescalings, meets, right limits | ContinuousRankLatticesAndFiltrationsPartV 1.1, 1.2, 3.9 (filed §§1, 2, 9) | on decreasing families |
| §12(b) weak level of a sum | CRLF V 3.8 (filed §8): x ∗ y = meet over a + b < c of x_a ⊔ y_b, the left regularisation of the inf-join convolution | identical formula (C5) |
| §12(a) each t ↦ J(A, s, x, t) | CRLF V 1.1(a) (filed §1(a)): a real filtration of the complete lattice of subobjects | CRLF V's triage names this target as a consumer of §1(a) |
| §4 d for any v | ContinuousRankLatticesAndFiltrationsPartIII, Conventions (rd for any val) | the two identities are stated only in the isotone case |
| §6(a) the distance on subobjects | CRLF III §2.2(b) (rd is a pseudometric for an isotone valuation), §3.1 (a metric iff strictly increasing) | size is an isotone valuation, strictly increasing by positivity (C4) |
| §5(a) list tensors of objects and morphisms | Tau Ceti `TauCeti.listTensor`, `TauCeti.listTensorMap` | the same recursion; contrary to the filing, the morphism form exists |
| §22(a) Ind, Pro, IP(Δ), PIP(Δ) and the two embeddings | IndAndProObjects §1(b), (c), §4(b), (c) (Ind C, Pro A and IP(A) abelian), §6 (the ind- and constant embeddings and their composites) | the plaza takes the abelian structures as data (C7) |
| §10 the second addition | Tau Ceti `TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_toFixedRankOne_obj` with `TauCeti.AlgebraicGeometry.LineBundleClass.eulerDegree_mk` | a citation, no addition (A2) |
| §1 the addition, first clauses | Tau Ceti `AbsoluteValue.instMulAction`, `AbsoluteValue.under_smul`, `AbsoluteValue.Place.instMulAction`, `AbsoluteValue.Place.under_smul`, `AbsoluteValue.Place.exists_smul_eq_of_under_eq`, `AbsoluteValue.Place.exists_under_eq`, `ValuationSubring.exists_algEquiv_smul_eq_of_comap_eq_of_isGalois` | cited; the rest is A1 |
| §14(a) the two-label chain rule | Tau Ceti `TauCeti.labelEntropy_pair_eq_add`, `TauCeti.conditionalLabelEntropy_pair_eq_add` | the n-fold form is stated nowhere (FT11) |

Neighbours that are not suppliers, for a comparison sentence only:
- AbelianCategoriesWithLength (board design, blocked): §4 (lengths, the rank distance, strict and
  complete lengths) and §3(g), (h) (comparison with Mathlib's abelian categories).
- TensorAbelianEnvelopes (board design, blocked), Part I: lengths multiplicative on products, and
  products of subobjects as rectangle structures.
- MultitensorFusionGraphs (open PR #7893) §2.3: dimension functions on multifusion categories.

These work on additive categories with cuts or on semisimple categories. §6 is stated on Mathlib's
`Abelian` and `MonoidalCategory`, as the collection's consumers need.

Homonyms, not overlaps: the hues, shapes, drops and joint kernel of ObstructionToMixing §§1.2,
2.10; the cells, masses and stocks of SimultaneousArithmeticRealization; the `Press/Survey.lean`
of the ArithmeticTensorProductFormula family.

### Conventions and decisions for the design

- **C1. Numbering.** Use the ids above. Publish the filed→design table in the design's report.
  Keep every letter, since the consumers will cite "§n(x)".
- **C2. Statuses.** Keep the filed statuses: T1 where the route is written out, and "definitions"
  where a section only defines. The comparisons the filing draws from its definitions (the list in
  its Scope paragraph) become T1 items with their routes, not bare remarks. They are FT1–FT17.
- **C3. §5 is mostly cited.** §5(a) defines ⊗_l and ⊗_i as `TauCeti.listTensor` and
  `TauCeti.listTensorMap` over `Finset.toList`; the collection's `tensorList` and `tensorListMap`
  are the same recursion. §5(b) keeps the direct image under a functor of finitely many variables
  as a general statement (CategoryTheory.Limits.imageSubobject), with ⊤ for the empty family via
  `CategoryTheory.imageSubobject_eq_top_iff_epi`.
- **C4. §§4 and 6 through CRLF III.** §4 stays a general statement here, with the sentence that it
  belongs beside the rank quantities of ContinuousRankLatticesAndFiltrationsPartIII (Conventions,
  §2.2). In §6, size is modular and monotone, so CRLF III §2.2(b) makes d a pseudometric, and
  positivity of dim makes it a metric (CRLF III §3.1). §6(a) should say which of its conditions
  this leaves as a genuine hypothesis: completeness, and the existence of arbitrary joins and
  meets.
- **C5. §12(b) through CRLF V.** Weak levels are defined for arbitrary families v(m)(t), as filed.
  When the atoms are decreasing in t, which holds for every atom a sensor uses (label cuts and
  filtration levels are antitone, and ⊠ is monotone), shifts, rescalings, meets, sums and strict
  levels are the reindexing, levelwise meet, x ∗ y and right limits of CRLF V 1.1, 1.2 and 3.8.
  Their properties are cited, not reproved (G-form G3 below).
- **C6. §§20–21 through ET.** A test site is a probe of ET §2 that is saturated in the sense of ET
  §3, with J = J_P of ET §6 and a functor X from T to nonempty compact Hausdorff totally
  disconnected spaces (covariant, continuous maps). Cost, Reduced and entropy are ET §4, §7(b) and
  §14 (ent = H(⊤, 0)). Only L, pull, readable bits, signals, ≤, info_A and intersections (§20(c))
  are new. §21(a) constructs an ET probe kit from the coreflective data (G2), and its δ is an ET
  §16 real dimension. §21(b) is ET Part II's weighted ultrapower of P_δ, presented as sequences
  modulo u (Risk R1).
- **C7. §22 through IndAndProObjects.** IP(Δ) = Ind(Pro Δ) and PIP(Δ) = Pro(IP(Δ)) are that
  roadmap's objects. Its §4(b), (c) give abelian structures for abelian Δ, so the design says
  whether the plaza's "abelian structures given as data" agree with them (a comparison). The two
  functors of a plaza are that roadmap's §6 embeddings. The collection's Laurent/Plaza.lean writes
  its own abbreviation for Pro, (Ind Cᵒᵖ)ᵒᵖ on a large category, which is the formula of
  `TauCeti.Pro`; the design uses `TauCeti.Pro`.
- **C8. Additions.** Only the reduced forms A1 and A2 below. The design writes nothing into
  EntropyTopologiesAndProbes, CRLF III, CRLF V or IndAndProObjects.
- **C9. Universes as in the Lean.** The category of §6 and §15 is a small category whose objects
  and morphisms lie in the universe one above the lowest (`C : Type 1`, `SmallCategory C`). The
  test category is `T : Type` with sheaves in `AddCommGrpCat.{0}`. A plaza has morphisms in the
  lowest universe and objects one above.

## Final targets

Each is stated for the roadmap's objects as defined in the cited filed section. The locator is the
collection's file (OAI26lib, under lean/OAI/NumberTheory/BirchSwinnertonDyer/BSDSpec) and its
declaration. The definitions of §§1–23 are the roadmap's main content and are not repeated here.

- **FT1 (1.1(c), (d)).** Let F ⊂ Q̄ be a totally imaginary Galois number field and v a place of F
  over p, a prime or ∞. The mass 1/#{places of F over p} equals [F_v : ℚ_p]/[F : ℚ], which is
  2/[F : ℚ] over ∞. For a time cylinder (F, g, a, b) with a < b, its set has measure (b − a)/[F : ℚ]
  for Lebesgue measure times the normalised Haar measure of G. (SAC/Poles.lean: `placeMass`,
  `Band.set`, `Cell.mass`; needs A1.)
- **FT2 (1.1(e)).** H is the indicator of the place cell of ℚ(i) at ∞, and every pinned element of 𝒫
  is a combination of H and place-cell indicators. Give the places of Q̄ the topology of A1(b), the
  disjoint union over p of the profinite spaces of places over p. Then every compact open set is a
  finite disjoint union of place cells of one level, and the pinned elements are exactly the
  extensions by zero to Λ of the compactly supported locally constant real functions on the places
  of Q̄. (`poleSpace`, `H`, `Pin`; Tau Ceti `LocallyConstant.compactlySupported_eq_span`.)
- **FT3 (1.2(b), (c)).** s: 𝕋 → ℝ is admissible exactly when σ ↦ s(·, σ) is locally constant on G and
  the family (s(·, σ))_(σ∈G) is regular. The admissible functions form a real subspace, so 𝒮 is the
  set of admissible functions. Every s ∈ 𝒮 is presented, along the inclusion, by a regular family
  over a totally imaginary Galois number field. (`Regular`, `Admissible`, `seamSpace`, `Presents`,
  `lift`.)
- **FT4 (1.3).** Let K be a Galois number field, j: K → Q̄ a ℚ-embedding, p any family indexed by
  Gal(K/ℚ), and s ∈ 𝒮 presented by (j, p). Then each p_g and each t ↦ e^t·p_g(t) is integrable.
  The sum over g of ∫ p_g, divided by [K : ℚ], is the integral of s over 𝕋 for Lebesgue measure
  times η, and likewise with the factor e^t. So the condition on μ and ν does not depend on the
  presentation, and condition (i) of weights always holds. (`Weights`.)
- **FT5 (2.4).** For every lattice L and every v: L → ℝ, d(x, y) = v(x ⊔ y) − v(x ⊓ y) is symmetric
  with d(x, x) = 0. On {0 < 1}, every v is a valuation, and v(0) = 1, v(1) = 0 give d(0, 1) = −1.
  (SAC/StatementsSACSections.lean: `gap`.)
- **FT6 (2.5(b)).** The direct image of the empty family is ⊤, in particular ⊠ over the empty index
  set is ⊤ in 1. (`tensorPi`, `rectangle`.)
- **FT7 (2.6(a), comparison).** For C as in §6(a), positive dimension functions correspond to the
  unital ring homomorphisms K₀(C) → ℝ (`TauCeti.ExactK0.liftRingHom`) that are ≥ 0 on classes of
  objects and vanish on the class of an object only when it is zero. (`Length`.)
- **FT8 (3.9(b)).** For p ∈ G(1, S²; S), q ∈ G(1, T²; T) and a ring map i: S → T, q is the base
  change of p along i (`Module.Grassmannian.map`) exactly when some i-semilinear map from the line
  of p to the line of q sends each coordinate of p to the corresponding coordinate of q.
  (SAC/Pencil.lean.)
- **FT9 (3.10(c)).** For a base-point-free pencil P, deg P equals the degree of the finite surjective
  map π: Z → ℙ¹ on the base change Z of its curve to Q̄. (SAC/Pencil.lean; needs A2.)
- **FT10 (4.12(b)).** The weak level of e + f at t is the left regularisation of the lattice-valued
  infimal convolution of weak(e) and weak(f). For decreasing weak(e) and weak(f) it is x ∗ y of CRLF V
  3.8, and the strict level is its right limit. (SAC/StatementsSACSensors.lean.)
- **FT11 (4.14(a)).** For a probability vector p on a finite Ω, a finite linearly ordered O and
  y: Ω → ∏_o Y_o, the H_o sum to the entropy of the law of y, and H_o is the conditional entropy
  H(y_o | y_(<o)) (`TauCeti.conditionalLabelEntropy`). This is the n-fold chain rule, by induction
  from `TauCeti.labelEntropy_pair_eq_add`.
- **FT12 (5.16(a), (b)).** The set of g ∈ G fixing j(K) pointwise for every number field K unramified
  outside S and every ℚ-embedding j is the fixing subgroup of ℚ_S
  (`TauCeti.RestrictedRamification.maxUnramifiedOutside`). The clopens of G/D_u correspond, by
  inverse image, to the clopens of G invariant under right multiplication by D_u.
  (LAU/Survey.lean.)
- **FT13 (5.17(b)).** In each mode, being related on F is an equivalence relation on paints. The
  labels on F are the locally constant maps on the quotient, composed with the quotient map. A
  label on ∅ is constant. (LAU/Survey.lean.)
- **FT14 (5.18(b), (c)).** reach(S) is the logarithm of the least prime outside S. A shape without
  leaves has every paint good and is ℓ-short for every real ℓ. (LAU/Survey.lean.)
- **FT15 (5.19(b)).** Every survey (j, r) of a number field K over a world W extends to a
  presentation. The standard model, with H = Gal(Q̄/j(K)), Q = H/(H ∩ N_S) ≅ Gal(j(K)ℚ_S/j(K)) and
  D_w the stabiliser of r_w in H, satisfies the axioms. (LAU/Survey.lean; Mathlib
  `AlgEquiv.ker_restrictNormalHom`, `AlgEquiv.restrictNormalHom_surjective`,
  `ValuationSubring.decompositionSubgroup`.)
- **FT16 (6.20(c)).** A signal is the same as a subpresheaf of L(−, Bool) that equals its J-closure
  (`CategoryTheory.Subfunctor.sheafify`), contains every bit on N-trivial objects, and contains every
  bit that no member separates. (LAU/Site.lean: `TestSite.Signal`.)
- **FT17 (6.21(a)).** In a category with a monic coreflective subcategory, an arrow into Y is null
  exactly when it factors through ι_Y, and the projection Z(f) → X of the chosen pullback is a
  relative kernel of f. (LAU/Dimensioned.lean: `QuietSource`; ET §1(e).)

General forms, to be stated beside the filed ones:

- **G1 (1.3, non-vacuity).** Weights exist. Take the width to be the integral against the cell
  measure (normalised counting on the places over each p, Lebesgue times η on 𝕋), μ and ν the two
  integrals of FT4, and energy 0. This checks that the masses of FT1 are additive under refinement
  of levels, which is where A1's transitivity enters, and it guards the roadmap against an empty
  structure. Recommended as a headline of the acceptance test.
- **G2 (6.21(a)).** A small category with nonempty Hom-sets, a terminal object, chosen binary
  products, a full coreflective subcategory with monic counit that contains the terminal object
  and is closed under binary products, and chosen pullbacks along the counits, is a probe kit of
  ET §1 whose null arrows are those factoring through the subcategory. This is the converse of ET
  §1(e), and with δ it is an ET §16 real dimension.
- **G3 (6.20(a)).** The comparison that a test site is exactly a saturated probe with J = J_P and a
  functor to nonempty profinite spaces. Together with C5 for §12(b), no theory of ET or CRLF V is
  restated.

Additions, as they stand after the searches:

- **A1 (GlobalFields, filed §1).** Cited, not added: the action of automorphisms on absolute values
  and on places, and preservation of the place below (the Tau Ceti names in the boundary table).
  Also cited: transitivity on the places over a place for a possibly infinite Galois extension
  (`AbsoluteValue.Place.exists_smul_eq_of_under_eq` in characteristic 0, and
  `ValuationSubring.exists_algEquiv_smul_eq_of_comap_eq_of_isGalois` for the nonarchimedean case
  over any field), existence of extensions (`AbsoluteValue.Place.exists_under_eq`), the degree sum
  (`AbsoluteValue.sum_finrank_quotient_eq_finrank_quotient_mul_finrank`, GlobalFields §0.4), and,
  at finite places of number fields, the fundamental identity
  (`Ideal.ncard_primesOver_mul_ramificationIdxIn_mul_inertiaDegIn`) with
  `NumberField.FinitePlace.localDegree_def`. The addition keeps:
  - (a) σ extends to an isometric isomorphism L_w → L_(σw) over K_v, so [L_w : K_v] = [L : K]/#{w | v}
    for L/K finite Galois, at every place (Milne-ANT Proposition 8.10 and its proof, p. 139);
  - (b) for Ω/K algebraic, the places of Ω over v are the inverse limit of the finite sets of places
    over v of a cofinal family of finite subextensions. They form a profinite space, with a basis of
    compact open sets given by the restrictions. No topology on places exists in either library.
  The filed generality (any field K) is kept, and the instance used is K = ℚ with Ω = Q̄ or F.
- **A2 (AlgebraicCurves, filed §10).** The second addition is stated in Tau Ceti (boundary table) and
  is dropped. For the first, Mathlib defines the order of vanishing as a length (`Ring.ord`) and
  identifies it with the valuation on a discrete valuation ring (`Ring.ord_eq_addVal`). With
  `IsLocalRing.length_restrictScalars` and `Module.length_eq_finrank` this gives
  ord_x(f) = dim_k O_(X,x)/(f) at a closed point with residue field k, and AlgebraicCurves §12A
  reads ord_x through the discrete valuation ring stalk. The addition keeps only two statements:
  the characterisation of ord_x(f) as the least order of γ*f over arcs Spec k⟦t⟧ → X centred at x,
  attained by every γ inducing an isomorphism of the completed local ring with k⟦t⟧ (these exist by
  AlgebraicCurves §9.2 at rational places); and the k-dimension of a finite zero scheme as the sum of
  the local orders.

## Suppliers

On main:
- **GlobalFields** §0.4 (places above a locally compact place, the product decomposition, the
  degree sum); the home of A1.
- **AlgebraicCurves** §9.2 (the completed valuation ring at a rational place is k[[T]]), §12A (curves
  as schemes, ord_x through the stalk); the home of A2.
- **AutomorphicBundles** §0.8 (sections as equivariant functions), for §10(b).
- **AlgebraicModuliForArithmeticGeometry** §1.1 (projective quotients; ℙ¹ representing the
  Grassmannian functor), for §9(b), (c).

Open roadmap pull request:
- **ContinuousRankLatticesAndFiltrationsPartIII** (#7443, merge order 7): Conventions (rd for any
  val), §2.2(b), §3.1, §3.2; for §§4 and 6 (C4).

Board targets, earlier filed; the design follows their designs:
- **EntropyTopologiesAndProbes** (#50364, claimed): §§1–3, 4, 6, 7(b), 14 and 16, for §§20, 21 and
  23 (C6).
- **EntropyTopologiesAndProbesPartII** (named in ET's filing, not yet on the board): the weighted
  ultrapowers of probes and their saturation, for §21(b).
- **ContinuousRankLatticesAndFiltrationsPartV** (#50362, submitted): 1.1, 1.2, 3.8, 3.9 (filed §§1,
  2, 8, 9), for §12 (C5).
- **IndAndProObjects** (#50366, claimed): §1(b), (c), §4(b), (c) and §6, for §22 (C7).

Libraries: every declaration named in the filing's General inputs exists at the pins (report). The
Tau Ceti and Mathlib names added by this brief are in the boundary table, A1 and A2.

Merge order: after GlobalFields, AlgebraicCurves, AutomorphicBundles,
AlgebraicModuliForArithmeticGeometry, CRLF III, ET (and its Part II when filed), CRLF V and
IndAndProObjects. Not after PairedComplexesAndTheCapacityDeterminant (Part I), which it does not use.

## Consumers

The filing names eight later parts of the family: AnalyticRecurrencesAndWindowEstimates,
CellCochainsAndColouredContractions, CollarsAndPairedDisksPartV,
DisplacementAndTestsForFramesAndSharpPairsPartII, LatticeReadingsAndLocalLandingPartVI,
PencilSectionsAndGlobalRoomCountsPartV, ProjectiveModelsForTheMissingOrderCriterionPartIII and
RangeAndSharpnessOfCompactComparison. None of them is yet on main, in an open pull request or on the
board. Its end goal, LeadingTermsOfLFunctionsOfAbelianVarieties, is not yet on the board either.
They use the stock with its conditions (§§6–15), the worlds and surveys (§§16–19) and the test sites,
plazas, rigs and scopes (§§20–23) as the vocabulary of the hypotheses of the collection's BSDSpec
files.

## Sources

- **OAI26lib**: the collection's formal library (openai/math, Apache-2.0, machine-written and
  unrefereed), read as text at the head a2bbc6f through the sources service (licence class
  author-page, certified). The files are lean/OAI/NumberTheory/BirchSwinnertonDyer/BSDSpec
  SAC/Poles.lean (§§1–3), SAC/StatementsSACSections.lean (§§4–8, 13(a)), SAC/Pencil.lean (§§9–11),
  SAC/StatementsSACSensors.lean (§§5, 12–14), SAC/StatementsSACStock.lean (§15), Laurent/Survey.lean
  (§§16–19), Laurent/Site.lean (§20), Laurent/Dimensioned.lean (§21), Laurent/Plaza.lean and
  Laurent/Rig.lean (§22) and Laurent/Scope.lean (§23). Every filed file:line locator was checked
  against these eleven files, and they match (report). In the README, cite these by path and
  declaration name.
- **Milne-ANT**: J. S. Milne, *Algebraic Number Theory*, course notes v3.08 (2020), from the author's
  page (certified). Theorem 3.34 (p. 59), Proposition 8.2 (p. 136), and the paragraph "Decomposition
  groups" with Proposition 8.10 and its proof (p. 139); for A1(a).
- No manuscript is needed. The filing cites none, and ET's filing already holds the manuscript
  comparisons for probes. No text is missing, so `needs-references.toml` is not written.

## Risks

- **R1. ET Part II is not filed.** §21(b) needs the weighted ultrapower of a probe with loss the
  ultralimit of λ. If EntropyTopologiesAndProbesPartII does not state that construction in this
  form (the loss as an ultralimit in [0, ∞], not a standard part), §21(b) stays a definition here,
  with a comparison, and the saturation of such ultrapowers becomes a citation to be added when
  ET Part II exists.
- **R2. Three suppliers are board targets.** ET, CRLF V and IndAndProObjects are not yet designed.
  Their ids may change in design, and their citations stay in the bare form until they open pull
  requests. Sequencing them before this roadmap is the intake's task.
- **R3. A1(b) has no foundation in the libraries.** The topology on the places of Q̄ over p is new.
  FT2 and the compact-open description depend on it. It is elementary (an inverse limit of finite
  discrete sets), but it needs care at ∞. There a totally imaginary F has [F : ℚ]/2 complex places,
  and the places of Q̄ over ∞ are the embeddings Q̄ → ℂ modulo complex conjugation, a profinite
  space on which G acts transitively.
- **R4. FT9 is the longest route.** Base change of the curve to Q̄ along j, finiteness and surjectivity
  of π, deg π as the degree of the function field extension, the pullback formula
  (`TauCeti.AlgebraicGeometry.FiniteLocallyFreeSheaf.FixedRank.vectorBundleDegree_pullback_eq_finrank_functionField_mul_of_isCurveOver`),
  the effective Cartier degree
  (`TauCeti.AlgebraicGeometry.Scheme.CartierDivisor.IsEffective.eulerDegree_toLineBundleClass`) and
  A2 all enter. The foundations exist in
  Tau Ceti. The bridge between AlgebraicCurves §9.2 (function-field side) and arcs on the scheme
  is the new part.
- **R5. Weak levels on arbitrary families.** CRLF V states x ∗ y for decreasing maps. The filed weak
  levels accept arbitrary v(m)(t). Outside the decreasing case, the design proves only what §12
  needs and does not claim CRLF V's laws there (C5).
- **R6. Vacuity.** The stock conditions (§§7, 8, 14, 15) and the scope conditions (§23) are
  hypotheses of the collection's BSDSpec files, and nothing here shows that stocks or scopes
  exist. G1 guards weights only. The README says plainly that these structures are hypotheses.
- **R7. Source quality.** The collection is machine-written and unrefereed. Every T1 route here is
  written from the definitions and the cited owners, not from a collection proof (the filing claims
  none for the comparisons).
- **R8. The name.** It describes Part I, not this content. The roadmap depends on no part of that
  name. A human may prefer a descriptive name; the design keeps the filed one unless told otherwise.
