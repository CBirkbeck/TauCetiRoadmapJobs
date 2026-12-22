Verdict: part-ii
Name: HyperfiniteLengthCategoriesPartIII
Base: HyperfiniteLengthCategories
Owner: none

# Hyperfinite length categories, Part III: length categories at a scale, with precisions and signatures, the zone lattice and leakage, objects and maps as subquotients and additive relations, hyperfinite products, sums, joins and meets, the dimension of a hyperfinite product, telescoping, triangular rank and iterated composites

Filed as board issue #41554. The design reads the whole filed text in
`packages/HyperfiniteLengthCategoriesPartIII/filed.md`; that text is the specification. This brief
records the verdict and binds the design to the corrections and conventions C1–C9 and to the general
target G1 below. The report (`reports/TARGET-HyperfiniteLengthCategoriesPartIII.md`) records the
searches and the clause-by-clause check of the filed mathematics.

## Scope

| Part | Roadmap | State on the board |
| --- | --- | --- |
| I | HyperfiniteLengthCategories | target #41552, triaged (design); the brief is on its board branch |
| II | HyperfiniteLengthCategoriesPartII | target #41553, claimed; no triage file yet |
| III | this roadmap | target #41554 |
| IV | HyperfiniteLengthCategoriesPartIV | target #41555, available |
| V | HyperfiniteLengthCategoriesPartV | target #41556, available |
| VI | HyperfiniteLengthCategoriesPartVI | target #41557, available |

**Why `part-ii`.** The target is the third filed part of a six-part family and goes in the family's
direction. Part I builds the universe, with internal types, transfer and legal families. Part II adds
scales, the residue field R_G and residue sums. This part builds on both the objects that Parts
IV–VI and about forty other board targets use: length categories at a scale and their calculus.
By the board's convention for the later parts of a family, Part I is the Base (as for the
SimultaneousArithmeticRealization, ActivationOfProjectedProducts and PressureLawsAndTaggedPackets
parts).

**No merge, not a duplicate.** I compared the target by mathematical object with every open target
and design on the board, with main, with the open roadmap pull requests, and with the pinned Mathlib
and Tau Ceti (report, "Searches"). No one else owns these objects: wires with abelian arrow groups,
pins at a precision, zones with a length in R_G, the axioms (D), (RN), (LI) and (T), objects as
subquotients of a wire, additive relations and maps between them, hyperfinite products, sums, joins
and meets, weights, and telescoping and triangular rank over internal index types.

- Parts IV–VI and every other target that names length categories *cite* this part; none states it.
- DimensionModulesAndDefinableSubspaces (open PR #7645) states the image–preimage Galois connection,
  modularity and rank–nullity for strict submodule calculi. Those calculi have finite arities,
  matrices over a commutative ring and real values, and take (P6) as an axiom. The filing keeps that
  roadmap as a comparison, and rightly: no length category is a DM calculus. Its values lie in R_G,
  its arrow groups are abstract and its products run over internal index types.
- ContinuousRankLatticesAndFiltrations §10 (open PR #6941; measured submodule systems, values in
  [0, ∞]) is another comparison. Its axiom (iv), rel(tA + D, D) = rel(A, t⁻¹D), has the shape of
  filed §12(d).
- NonstandardExtensionsAndTransfer (design #42755) §§3 and 6 is a comparison only. NET's own triage
  records it that way.
- Mathlib has only the classical model (`Module.length`, `LinearMap.finrank_range_add_finrank_ker`,
  the modular lattice of submodules). Tau Ceti has only `TauCeti.IsSubmodular`.

**What this part owns.** The five filed layers, in the filed order (the order the dependencies force):

- **Layer 1 (filed §§1–3), precisions and signatures.**
  - Precisions (a scale s.q ≤ G with a positive unit), vanishing at a precision, precision orders (§1).
  - Signatures: knobs, coherence, arities (§2).
  - The ordinary signature: internal standard abelian groups (§3, T2).
- **Layer 2 (filed §§4–8), the axioms and zones.**
  - The definition of a length category at G (§4).
  - Pins (§5).
  - The zone lattice (§6).
  - Detection, rank–nullity, the modular law and where(U, f, V) (§7).
  - The leakage D and its laws (§8).
- **Layer 3 (filed §§9–14), objects and maps.**
  - Objects as subquotients and their subobject lattice (§9).
  - Wire maps that descend, and binary products (§10).
  - Additive relations, lifting and graphs (§11).
  - Maps, images, preimages, kernels and rank–nullity (§12).
  - Injective, surjective and bijective maps, isomorphisms, automorphism groups and endomorphism
    rings (§13).
  - Subobjects as objects, quotients, and the leakage of subobjects (§14).
- **Layer 4 (filed §§15–17), hyperfinite constructions.**
  - Hyperfinite products and meets (§15).
  - The codiagonal, hyperfinite sums of elements and of maps, and joins (§16).
  - Weights and the dimension of a hyperfinite product (§17). §17(d) is the family's first headline.
- **Layer 5 (filed §§18–20), telescoping and triangular rank.**
  - Telescoping of maps over internal subsets, and sums of copies (§18).
  - Peeling and triangular rank (§19).
  - Iterated composites and their costs (§20).

Boundaries:

- **Imported, never restated.**
  - Part I §§4(c), 5, 6, 8(d), 9, 10, 11, 12 (with the filed letters).
  - Part II §§1, 2(b)–(d), 5(a), 6(a), 7(d), 12(a)–(b), 13(a), (c), (d), (e), 14(f).
  - ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.3, with the addition of C4.
  - Mathlib (see Suppliers).
- **No construction of a length category** and no statement of the collection's top-level proofs on
  ranks, as filed. §3 gives a signature, not a length category.
- **Other files of the library's HX folders are not in this part.**
  - Under `RC/HX`: `Bar*`, `Roll*`, `Compact`, `Finite`, `Hyper`, `Simp`.
  - Under `ER/HX`: everything except Tel, HSum, Peel, Advance, Journey.

  The consumer targets restate those they use: rolls in GlobalAndLocalRegistersPartII §16; bars in
  RestrictionSpacesOfStations Part I; `RollPi`, `BarProduct` and `Compact` in
  RestrictionToSynchronizedIntervals Part I; `BarSaturation` in its Part VI; `ER/HX` Travel, Splice
  and Tail in VerticalFluxReduction Part I. The design does not take them in.

### Corrections and conventions (binding on the design)

- **C1, section ids.** About forty board targets cite this part by the filed section numbers and
  clause letters (Consumers). The design keeps the numbers §1–§20 and the clause letters. Where a
  README heading cannot carry a clause letter, it records one convention that maps each filed
  `§k(x)` to its place, as Part I's triage prescribes for Part I. Parts II and IV–VI are cited
  only in the form `Part II §k(x)`, by their filed letters.
- **C2, citations.**
  - The manuscript (OAI26TSF) is cited by printed number and page, never by lines of
    `build/main.tex` or of the PDF, which the filing gives throughout ("PDF l.…; TEX …"):
    - Definition 5.1, p. 73;
    - Definition 7.10, p. 132;
    - §7.3.4, pp. 134–135, with the paragraph on triangular matrices (pp. 134–135) and the partial
      products formed by one unipotent system (p. 135);
    - Definition 7.12 and §7.3.5, p. 136;
    - Definitions 7.13 and 7.15 and Lemma 7.16, p. 137.
  - The formal library (OAI26lib) is cited by file path and declaration name at commit 25d68c0, never
    by line numbers. Abbreviations: `RC/HX` = `lean/OAI/NumberTheory/RankCircuits/HX`, `ER/HX` =
    `lean/OAI/NumberTheory/EllipticRank/HX`.
  - The filed Source lines' line ranges become declaration names. The library calls a length category
    `HX` and a precision `Obs`; the roadmap's own names are the design's choice.
- **C3, direction of supply.**
  - Needs lines cite only earlier sections, Part I, Part II, ContinuousRankLatticesAndFiltrationsPartIII
    (with C4) and Mathlib.
  - Never Parts IV–VI or any consumer. The filing names them only in its Scope.
  - Never DimensionModulesAndDefinableSubspaces, ContinuousRankLatticesAndFiltrations §10,
    NonstandardExtensionsAndTransfer or the manuscript, which stay comparisons.
- **C4, the addition to ContinuousRankLatticesAndFiltrationsPartIII.** The filed §8 cites CRLF-III
  §2.1(b), (d), (e), (h) and §2.3(a) for dim, which takes values in R_G. CRLF-III states those
  clauses for val : L → ℝ only. At the head of its PR #7443 its Conventions, its Lean predicates
  `IsIsotoneValuation` and `IsPositiveValuation`, and `rankDist` are all ℝ-valued. The design files
  the addition written in the Needs of filed §8, with its content unchanged, to CRLF-III's
  Conventions. It reads
  §§2.1, 2.2(a)–(f), (h), (i), 2.3, 3.1(a)–(b) and 3.2 for val : L → Γ, Γ a linearly ordered
  abelian group, and records the clause-by-clause reading (Suppliers). Triage checked every covered
  clause's route in Γ (report). If CRLF-III does not take the addition, C4's fallback applies: this
  part states §8(a)–(b) directly, with the elementary routes of `RC/HX/Leak.lean` (each is one or two
  steps from §7). Consumers that cite "the addition written in HLC-III §8" would then cite §8 here.
- **C5, statuses.**
  - Every section is T1 except §3, which is T2, and §1(b), which is cited from Part II.
  - §3's route passes through Part I §12(b), which is T2 there.
  - The Check lines of §§4, 17, the remark that closes §7 and the addition of §8 are the filing's own.
    The design keeps them marked as such.
- **C6, statability of `Suggested.lean`.** No definition there may rest on a sorried proof. These
  constructions need a theorem:
  - the ordinary signature, which needs the coherence of §3(a) (T2): the library's `Sig` contains
    `Coherent`, and `HX` takes `ordinarySig G` as its default signature;
  - the product object Π_i X_i (den ≤ num needs §15(a));
  - maps built from descending wire maps (§12(a), the graph at ⊤);
  - eval_i, single_i, diag, Πf, block and copi (§§15(c), (f));
  - the codiagonal map, hence Σ and ⋁ on subobjects (§16(a)–(b): descent needs the telescoping
    route of §16(a)).

  So:
  - the signature stays an explicit parameter, with no default, and §3(a) is stated as a theorem
    about the ordinary knobs;
  - subobject constructions use encodings that need no proof, for instance the hull of §9(d) for
    ⋁ and Π, with the identities proved as theorems;
  - existence statements (§13(b), §20(a)) stay existence statements;
  - or the needed short facts are proved in `Suggested.lean`.

  The acceptance test states at least §17(d). It should also state §7(c)–(d), §12(c)–(d), §16(a),
  §17(b), §19(c)–(d) and §20(a), (c), with only the definitions these need. It imports the
  `Suggested` modules of Parts I and II for internal types, legality, scales, R_G and residue sums.
  Roadmaps on main do this: 23 `Suggested.lean` files import another roadmap's.
- **C7, terminology.** "Length category at a scale" is the collection's term. It is not Gabriel's
  length category (an abelian category whose objects have finite length), which other roadmaps on
  main use (VectorBundlesAndIsocrystals, the representation-theory roadmaps). The README says so
  once, in its Conventions.
- **C8, the predicate (O) and the default signature.** (O) is a field with default `True`. The
  library's `rplot` is a predicate on families of zones over internal types of level 3. Every
  statement holds for every value of (O). The default signature is the ordinary one, subject to C6.
- **C9, one owner of the Γ-reading of CRLF-III.** ObstructionToMixing Part I (#41706) writes its own
  addition to CRLF-III §2.3 for an isotone modular valuation with values in a linearly ordered
  abelian group. That is a sub-case of C4's addition, and the board should have one such clause.
  The ObstructionToMixing design should cite C4's addition, not file a second one. ExtractionOfGaussianFlagsPartIV
  (#42166) asks for a separate section after CRLF-III §3.3, the quotient by a convex subgroup. That
  request is distinct from C4 and is not this part's.

## Final targets

Each filed section is a final target, at the filed generality and with the filed status. The locator
`filed §k(x)` is the section and clause of the filed text. Lean locators are files and declarations
of OAI26lib at commit 25d68c0. For the files triage did not read, the design checks the declaration
names the filed Source lines point to. Notation as filed: G a scale, R = R_G, kx a signature at G, C
a length category at G with signature kx, index types internal types of the lowest universe, and
"for legal W" the Lean's legality hypotheses. Triage checked every route (report, "Checks").

1. **Precisions** (filed §1; `RC/HX/Obs.lean`: `Obs`, `Obs.Vanish`, `Obs.vanish_iff`, `vanish_top`,
   `Obs.small`; `RC/HX/ObsOrder.lean`: `ObsOrder`, `LeAt`, `EqAt`, `LeAt.of_le`, `LeAt.trans`).
   - (a) A precision s is a scale s.q ≤ G with a unit s.u > 0 in R; ⊤ = (G, 1). x ∈ R vanishes at
     s iff val(x/s.u) is s.q-tiny, and x vanishes at ⊤ iff x = 0.
   - (b) An s.q-small type is G-small (cited, Part II §§2(c)–(d), 12(a)).
   - (c) The laws of a precision order.
   - T1 for (a) and (c).
2. **Signatures** (filed §2; `RC/HX/Signature.lean`: `Knobs`, `Ar`, `Coherent`, `Sig`).
   - (a) The knobs: wires, arrow groups, the arity predicate, codes, binary and hyperfinite products
     with tuple, eval, diag, single and subtotal, and the derived operations.
   - (b) Coherence, and the legality of the derived operations.
   - (c) A signature at G: coherent knobs in which every G-small type is an arity.
   - T1.
3. **The ordinary signature** (filed §3; `RC/HX/Wire.lean`: `StdWire`, `Wire`, `Arr`, the coherence
   instance and the signature).
   - (a) Over testable index types the ordinary knobs satisfy the identities of §2(b) (with
     families: for legal W, f), and eval_i∘block(f) = f_i∘eval_i. All their operations are legal,
     and the ordinary knobs are coherent.
   - (b) They form a signature at every G.
   - T2: the route names the Lean's steps, as filed.
4. **Length categories at a scale** (filed §4; `RC/HX/Basic.lean`: the structure `HX`). The
   definition with data (i)–(iii) and the axioms (E), (M), (D), (Z), (RN), (L), (LI), (T), (O),
   exactly as filed. The Check: at ⊤, U ≤ V with len U = len V gives U = V. Definition.
5. **Pins** (filed §5; `RC/HX/Pin.lean`, `RC/HX/Pi.lean`, `RC/HX/WirePi.lean`, `RC/HX/Codiag.lean`:
   `Pin.sum` and its laws). Clauses (a)–(d) as filed: the additive laws, pins of A × B, evaluation
   and tuples over s.q-small I, and Σ of pins with f(Σx) = Σfx for legal x. T1.
6. **Zones and their lattice** (filed §6; `RC/HX/Zone.lean`, `RC/HX/ZoneDim.lean`).
   - (a) U ≤ V is tested at ⊤.
   - (b) U ⊓ V = fst(ker(U × V, sub)) and U ⊔ V = add(U × V), with elementwise memberships at every s.
   - (c) ⊆[s] is a precision order.
   - (d) where(U, f, V).
   - (e) The image laws, and dim = len.
   - T1.
7. **Detection, length, rank–nullity and modularity** (filed §7; `RC/HX/ZoneDim.lean`: `leak`,
   `leAt_iff_vanish`, `dim_mono`, `eq_of_le_of_dim_ge`, `leak_nonneg`, `dim_ker_add_image`,
   `dim_image_of_inj`, `dim_inf_add_sup`, `leak_eq`, the `IsModularLattice` instance,
   `dim_whereIn`). For zones U, V of A and f : A → B, with D(U, V) = dim U − dim(U ⊓ V):
   - (a) U ⊆[s] V iff D(U, V) vanishes at s, and D(U, V) = 0 iff U ≤ V.
   - (b) dim is monotone and strict, D ≥ 0, dim ⊥ = 0, and dim U = 0 iff U = ⊥.
   - (c) dim ker(U, f) + dim f(U) = dim U, and dim(U × V) = dim U + dim V.
   - (d) dim(U ⊓ V) + dim(U ⊔ V) = dim U + dim V, D(U, V) = dim(U ⊔ V) − dim V, and the zones of A
     form a modular lattice (Mathlib `IsModularLattice`).
   - (e) dim where(U, f, V) = dim U − D(f(U), V).
   - The closing remark (dim is a positive valuation in CRLF-III's sense, read in R by C4) is the
     filing's.
   - T1.
8. **Leakage of zones** (filed §8; `RC/HX/Leak.lean`: `leak_mono_left`, `leak_anti_right`,
   `leak_le_dim`, `dim_le_add_leak`, `leak_inf`, `sup_leak`, `leak_triangle`, `leak_inf_le`,
   `leak_sup_le`, `leak_prod`, `leak_le`, `leak_image_le`).
   - (a)–(b) The relative-rank laws. Route: CRLF-III §§2.1(b), (d), (e), (h) and 2.3(a) with the
     addition of C4.
   - (c) D(U × V, W × Z) = D(U, W) + D(V, Z).
   - (d) The comparison through a zone R and arrows f, g.
   - (e) D(f(U), f(V)) ≤ D(U, V).
   - T1.
9. **Objects, elements and subobjects** (filed §9; `RC/HX/Object.lean`, `RC/HX/Sub.lean`).
   - (a) Objects as (wire, num, den) with den ≤ num; elements at s are num/(den ∩ num).
   - (b) The bounded modular lattice of subobjects, with ⊆[s].
   - (c) dim U = dim U(zone) − dim den, and the laws of §7 for subobjects.
   - (d) hull(Y) = (Y ⊓ num) ⊔ den.
   - T1.
10. **Wire maps that descend; binary products** (filed §10; `RC/HX/External.lean`, `RC/HX/Prod.lean`).
    - (a) push and pull, with dim(U ⊓ pull ⊥) + dim push(U) = dim U.
    - (b) X × Y, with dim(X × Y) = dim X + dim Y.
    - T1.
11. **Additive relations and graphs** (filed §11; `RC/HX/Rel.lean`: `dom`, `range`, `inv`, `vert`,
    `ker`, `relImage`, `relPreimage`, `after`, `pair`, `dim_vert_add_dom`, `dim_ker_add_range`,
    `zone_dom`, `Zone.lift_image`, `lift_view`; `RC/HX/Graph.lean`).
    - (a) The relational operations.
    - (b) dim vert R + dim dom R = dim R, and dim ker R + dim range R = dim R.
    - (c) Lifting over a testable index.
    - (d) Graphs at s, and run.
    - T1.
12. **Maps, images and kernels** (filed §12; `RC/HX/Hom.lean`; `RC/HX/Image.lean`: `image`,
    `preimage`, `ker`, `range`, `rank`, `image_leAt`, `image_le`).
    - (a) The additive category of objects and maps.
    - (b) The Galois connection of image and preimage (Mathlib `GaloisConnection`) and the
      image–preimage identities.
    - (c) Rank–nullity on every subobject, dim ker f + rank f = dim X, and the bounds on rank.
    - (d) D(f(U), V) = D(U, f⁻¹V).
    - (e) push and pull are image and preimage.
    - (f) Legal lifting.
    - T1.
13. **Injective and surjective maps; isomorphisms** (filed §13; `RC/HX/Factor.lean`; `RC/HX/Iso.lean`:
    `Obj.Iso`, `Obj.Aut`, `Obj.End`).
    - (a) The criteria by kernel, range and dimension.
    - (b) Factorisation through injective or surjective maps, and inverses.
    - (c) Isomorphisms; Aut X is a group acting on subobjects (Mathlib `MulAction`); End X is a ring
      whose units are Aut X (Mathlib `Units`).
    - T1.
14. **Subobjects as objects, quotients, leakage of subobjects** (filed §14; `RC/HX/Quotient.lean`;
    `RC/HX/Leak.lean`: `leak_le`, `leak_relImage_le`, `leak_image_le`, `leak_preimage_le`,
    `Injective.leak_image`, `Surjective.leak_preimage`).
    - (a) U as an object, X/U, the induced maps, and zones as objects.
    - (b) §8(a)–(c) for subobjects, the comparison through a subobject R, D(R(U), R(V)) ≤ D(U, V)
      for relations, and the cases of equality for injective and surjective maps.
    - T1.
15. **Hyperfinite products and meets** (filed §15; `RC/HX/Pi.lean`, `RC/HX/PiMap.lean`,
    `RC/HX/Meet.lean`: `pi`, `zone_pi`, `eval_mem`, `pi_mono`, `pi_inf`, `Descends.diag`, `diag`,
    `Obj.Sub.meet`, `meet_le`, `le_meet`; `RC/HX/DescPi.lean`). For G-small I, clauses (a)–(f) as
    filed: product zones, product objects with pi, Πf, block and single, products of subobjects,
    the meet ⋀ = diag⁻¹(ΠU), and the maps of descending wire families. T1.
16. **Codiagonal, hyperfinite sums and joins** (filed §16; `RC/HX/Codiag.lean`: `image_codiag_le`;
    `RC/HX/Sum.lean`, `RC/HX/SumHom.lean`; `RC/HX/Join.lean`: `Obj.Sub.join`, `join_eq`, `le_join`,
    `join_leAt_iff`, `join_le`, `sum_mem_join`, `pi_eq_join`). For G-small I:
    - (a) codiag(Π_I U) ≤ U, by telescoping (Part II §13(c)).
    - (b)–(c) Σ of elements and of maps, and copi.
    - (d) Joins and their laws.
    - T1.
17. **Weights and the dimension of a hyperfinite product** (filed §17; `RC/HX/Weight.lean`:
    `IsWeight`, `IsWeight.split`, `IsWeight.pi`, `dim_isWeight`, `Zone.dim_pi`; `RC/HX/DimPi.lean`:
    `Zone.pi_inf`, `Zone.leak_pi`, `leak_meet_le`, `leak_join_le`, `leak_meet`, `join_leak`,
    `dim_join_le`, `Obj.dim_pi`).
    - (a) The laws of a weight.
    - (b) w(ΠU) = Σ_i w(U_i), the residue sum of Part II §12(b), for G-small I and legal W, U.
    - (c) dim is a weight; D(ΠU, ΠV) = Σ D(U_i, V_i).
    - **(d) Headline.** For a G-small internal type I and a legal family A : I → objects of C,
      dim Π_i A_i = Σ_i dim A_i.
    - (e) The leakage bounds for ⋀ and ⋁.
    - The Check (I empty; A not legal) is the filing's.
    - T1.
18. **Telescoping maps over internal subsets; sums of copies** (filed §18; `ER/HX/Tel.lean`:
    `range_bot_iff`, `rank_eq_zero`, `partSum`, `partSum_plus`, `ipred_constant`, `sum_of_steps`;
    `ER/HX/HSum.lean`: `sum_reindex`, `sum_pair`, `sum_bool`, `copies_two_ker`). Clauses (a)–(e) as
    filed. T1.
19. **Peeling and triangular rank** (filed §19; `ER/HX/Peel.lean`: `NSA.peel_chain`, `peel` and what
    follows; `ER/HX/Advance.lean`: `bijective_of_lower`).
    - (a) Σ r ≤ Y(I) − Y(∅) under the score order.
    - (b) Σ r ≤ dim ⋁U.
    - (c) Σ_i dim (b_i∘a_i)(U_i) ≤ dim Z, and Σ_i rank(b_i∘a_i) ≤ dim Z.
    - (d) A map D : ΠA → ΠA with injective diagonal blocks, and vanishing blocks from i to j
      whenever w_i ≤ w_j, is bijective.
    - T1.
20. **Iterated composites and their costs** (filed §20; `ER/HX/Advance.lean`: `drive`, `path`,
    `advance`, `advance_succ`; `ER/HX/Journey.lean`: `Legal.pay_steps`, `advance_square`,
    `advance_in`, `advance_short`, `advance_null`).
    - (a) The legal family advance(n, f, k).
    - (b) Naturality.
    - (c) advance(n, f, k)(U_0) ≤ U_k, and the bounds res(n)·p on the cokernel and kernel losses.
    - (d) F(n) ≤ F(0) + res(n)·p.
    - T1.

### General statement beside the filed ones (principle 3)

The filed calculus is stated for length categories at a scale G, with values in the residue field
R_G and with legality throughout. Layers 2–3 do not need either. Their routes use only:

- the memberships of (Z);
- the axioms (E), (M), (D) and (RN);
- vanishing at ⊤ being equality with 0;
- the laws of R as a linearly ordered abelian group.

So they hold in a general setting. The filed sections stay final targets as filed, and this one is
added:

- **G1, algebraic length categories.**
  - *Setting.* Fix:
    - a linearly ordered abelian group Γ;
    - a type P of precisions with an element ⊤;
    - for each s ∈ P, a set N_s ⊆ Γ (the values that vanish at s), with N_⊤ = {0}.
  - *Definition.* An algebraic length category over (Γ, P, N) consists of:
    - wires, abelian groups Arr(A, B), identities, composition, and binary product wires with
      pairing, fst, snd, inl and inr satisfying the binary identities of filed §2(b);
    - for each s ∈ P and wire A, an abelian group Pin_s(A) with an action of arrows, additive in
      both arguments, unital and compatible with composition;
    - for each wire, zones, each with a subgroup of elements at every s and a length in Γ;
    - the axioms (E), (M), (D), (Z) and (RN) of filed §4, with "vanishes at s" read as membership
      in N_s.

    It has no legality, no (LI), no (T) and no (O).
  - *Claim.* These filed statements hold in every algebraic length category, with R replaced by Γ
    and every legality clause dropped:
    - filed §§5(a)–(b), 6, 7, 8, 9, 10, 11(a), (b), (d), 12(a)–(e), 13 and 14, and
      §17(a) for weights with values in Γ;
    - §8 in the Γ-reading of CRLF-III that C4 adds.

    Their filed routes read verbatim. Not covered: §§11(c) and 12(f), which use (LI), and everything
    involving hyperfinite products (§§5(c)–(d), 15–20).
  - *Instances.*
    - The length categories of filed §4, forgetting (L), (LI), (T) and (O). Here Γ = R_G, P is the
      precisions at G, and N_s is the set of elements vanishing at s. Each N_s is a convex subgroup:
      x lies in it iff val(x/s.u) is s.q-tiny, and the s.q-tiny elements form a convex subgroup by
      their definition in Part II §2(d). N_⊤ = {0} by filed §1(a). G1 itself needs neither
      convexity nor closure, only N_⊤ = {0}.
    - Finite-dimensional vector spaces over a field K. Take one precision, the vectors as pins, the
      subspaces as zones, len = dim in ℤ and the linear maps as arrows. §§7, 12 and 13 then become
      Mathlib's rank–nullity and the modular law of submodules. This instance is a check of the
      axioms.

  The design does one of two things:
  - **Recommended.** Develop these sections for algebraic length categories, and derive the filed
    sections as the instance. In Lean, the library's `HX` would extend an algebraic parent structure.
  - Or state the filed sections and record G1 with routes that read verbatim in the general setting.

  Either way, the filed section numbers stay (C1).

## Suppliers

All must precede this roadmap in the merge order.

- **HyperfiniteLengthCategories** (Part I; target #41552, triaged as `design`; not yet in
  `merge-order/ORDER.txt`). Imported by filed letter, each checked against the filed text of Part I:
  - §4(c): the standard internal type of a standard type;
  - §5: transfer and ★;
  - §6: internal maps, products, predicates, finiteness, |A|ₕ, [n], Dyn and box;
  - §8(d): every testable type is an internal retract of a probe;
  - §9(b), (d): legality, and the calculus "legal functions send plots to plots";
  - §10(a), (c): the law box, and "legal on a testable type is internal";
  - §11(a), (b): ★ preserves plots, and definitions by cases;
  - §12(a)–(e): packing, packed plots (T2), sections, presented families, selection.
- **HyperfiniteLengthCategoriesPartII** (target #41553, claimed). Imported by the letters of its
  issue text, each checked:
  - §1(a): ≼_g and ≺_g;
  - §2(b)–(d): v(G) ≥ 2, the order of scales, moderate and tiny;
  - §5(a): C_G, whose nonzero elements are not tiny;
  - §6(a): R_G with val, where distinct elements differ by a non-tiny amount;
  - §7(d): small types are testable;
  - §12(a)–(b): small types, and the residue sum with Σ c = res(|I|ₕ)·c;
  - §13(a), (c), (d), (e): telescoping over a strict total order, the non-increasing and additive
    forms for g′ = G, and ascend and descend for moderate n;
  - §14(f): internal bijections.

  Part II's filed text cites Part III only in its Scope, so there is no cycle.
- **ContinuousRankLatticesAndFiltrationsPartIII** (open PR #7443; `merge-order/ORDER.txt` line 7).
  - *Citations:* §2.1(b), (d), (e), (h) and §2.3(a), read where they stand; each matches the use in
    filed §8(a)–(b).
  - *Addition requested* (C4), to its Conventions. The identities and inequalities of these clauses
    hold for val : L → Γ, a linearly ordered abelian group, in place of ℝ, with rel and rd in Γ and
    2·x = x + x:
    - §2.1, and §2.2(a), (c), (d);
    - §2.2(b): rd ≥ 0, rd(a, a) = 0, symmetry and the triangle inequality;
    - §2.2(e): the inequality;
    - §2.2(f): the three inequalities;
    - §2.2(h): val′ with values in the same Γ;
    - §2.2(i): k ∈ Γ;
    - §2.3;
    - §3.1(a)–(b) and §3.2, for val with (V1) and strictly increasing.

    The routes there read in Γ with one change. The last two inequalities of §2.2(f) go through
    §1.1(a) and real powers. In Γ they follow instead from §2.2(e) at (a, b, a′, b′) = (u, u, a, b),
    since both terms on the left are ≥ 0. The addition does not cover:
    - §2.2(g);
    - the topological sentences of §2.2(e)–(f) and of §3.1;
    - §3.1(c);
    - §3.3.

    In Lean the addition generalises the value type of `IsIsotoneValuation`, `IsPositiveValuation`
    and `rankDist`, or adds Γ-valued twins of them.
  - *Searched for an existing statement:* CRLF-III at its PR head and on the board, CRLF Parts I, II
    and IV, DimensionModulesAndDefinableSubspaces, every roadmap on main and open (`roadmaps grep`
    for isotone/positive valuations, relative rank and ordered-group values), Mathlib
    (`Order/ModularLattice.lean`; no lattice valuations) and Tau Ceti (`TauCeti.IsSubmodular`, a
    single inequality with values in any ordered `K`, with none of the relative-rank laws). None
    states the Γ-valued clauses, so the whole addition is recorded.
  - *Other users:*
    - InternalWeakCurves Part I (#42777) needs §2.2(a)–(f), (h);
    - VerticalFluxReduction Part I (#42191) needs §2.2(a), (b), (e);
    - ExtractionOfGaussianFlagsPartIV (#42166) needs §§2.1 and 3.2;
    - HyperfiniteLengthCategoriesPartIV and PartVI cite the addition "written in Part III";
    - ObstructionToMixing Part I (#41706) duplicates part of it (C9).
- **Mathlib**, at the pin (names checked):
  - `AddCommGroup`, `AddSubgroup`, `QuotientAddGroup`, `AddMonoidHom`;
  - `AddMonoidHom.fst`, `AddMonoidHom.snd`, `AddMonoidHom.inl`, `AddMonoidHom.inr`,
    `AddMonoidHom.prod` (`Algebra/Group/Prod.lean`);
  - `AddMonoidHom.single` (`Algebra/Group/Pi/Lemmas.lean`, additive form of `MonoidHom.mulSingle`);
  - `AddMonoidHom.pi` (`Algebra/Group/Pi/Hom.lean`, additive form of `MonoidHom.pi`);
  - `Finset.sum`, `Lattice`, `IsModularLattice` (`Order/ModularLattice.lean`), `GaloisConnection`
    (`Order/GaloisConnection/Defs.lean`), `OrderIso`, `Group`, `MulAction`, `Ring`, `Units`.
- **Comparisons only, never in Needs** (C3):
  - DimensionModulesAndDefinableSubspaces §§1.1 (P6), 3.4(d), 4.1, 4.6(b) (open PR #7645; each read
    and matching the filed comparison);
  - ContinuousRankLatticesAndFiltrations §10;
  - NonstandardExtensionsAndTransfer §§3, 6;
  - the manuscript.
- **Merge order:**
  - after HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII and
    ContinuousRankLatticesAndFiltrationsPartIII, and so after NonstandardExtensionsAndTransfer,
    Part I's supplier;
  - before HyperfiniteLengthCategoriesPartIV–VI and every consumer below.
- Tau Ceti supplies nothing here: it has no length functions, no subquotient calculus and no
  nonstandard code at the pin.

## Consumers

The sections each target cites were read from its issue text (data), with the abbreviations those
texts use (`HLC-III`, `HLC III`, `HyperfiniteLengthCategoriesPartIII`, and `Part III` inside the
family).

- **HyperfiniteLengthCategoriesPartIV** (#41555): §§1, 8, 9, 12–14, 16, 17.
- **HyperfiniteLengthCategoriesPartV** (#41556): §§4, 6, 9–17.
- **HyperfiniteLengthCategoriesPartVI** (#41557): §§8, 9, 14–17, with the addition of C4.
- **RestrictionToSynchronizedIntervals**, Parts I–VIII (#42327–#42334): §§1, 4–18. §§8–15 are cited
  by almost every part, and §18 by Part III.
- **VerticalFluxReduction**, Parts I–III (#42191–#42193): §§1, 2, 4–18. Part I uses C4 and §18(c).
- **RestrictionSpacesOfStations**, Parts I–III, V, VI (#41560–#41562, #41564, #41565): §§1, 2, 4,
  6–10, 12–17.
- **GlobalAndLocalRegisters**, Parts I–V (#41566–#41569, #41571): §§1, 2, 4, 6–17.
- **ExtractionOfGaussianFlags**, Parts I–VI (#42163–#42168): §§7–9, 12–17. Part IV uses C4.
- **InterpolationAtRetainedPlaces**, Parts I–V (#41808–#41812): §§4, 7, 9–15, 17.
- **ObstructionToMixing**, Parts I–III (#41706–#41708): §§2, 4, 7–9, 12–15, 17–20.
- **SamplingFromExpandingNets**, Parts I–II (#41558, #41559): §§9, 12, 15–19.
- **InternalWeakCurves**, Parts I–II (#42777, #42778): §4 ("every pair of length categories at one
  scale"), §§2, 6–17, with C4.
- Through these, the top-level statements of the family: TateShafarevichFiniteness,
  RankAndOrderOfVanishing and ZerosOfEllipticLFunctions (open PRs). None cites this part directly.

## Sources

- **OAI26TSF.** OpenAI, *Finiteness of Tate–Shafarevich groups of abelian varieties over number
  fields*, preprint (M2), `paper.pdf` in the authors' repository openai/math at commit 25d68c0.
  - Apache-2.0, licence class author-page, certified in `sources.toml`, with the same key and file as
    Part I and the other packages of this collection.
  - Machine-written and not refereed. A comparison only.
  - Checked locators (printed pages equal page positions):
    - Definition 5.1 "Leakage between cuts", p. 73, with the remark after it that images do not
      increase leakage (filed §8(e));
    - Definition 7.10 "Family axioms", p. 132;
    - §7.3.4 "Linear systems on direct sums", pp. 134–135: sums of short families of arrows, the
      join as the image of the map from the sum and the meet as the kernel of the map to the sum of
      quotients (p. 134), and the paragraph on rank and invertibility of lower triangular matrices
      with the partial products of one unipotent system (pp. 134–135);
    - Definition 7.12 "Image under a relation", with the contraction of the directed loss, p. 136;
    - §7.3.5, p. 136;
    - Definitions 7.13 and 7.15 and Lemma 7.16 "Strictification", p. 137.

    Every filed description of these agrees with the text.
- **OAI26lib.** The formal library of openai/math, `lean/OAI`, at commit 25d68c0.
  - Apache-2.0, licence class author-page, certified, keyed by `RC/HX/Basic.lean`.
  - Every file the filing names exists at that commit.
  - Read and matched to the filed clauses and line locators (report): Obs, ObsOrder, Signature, Wire,
    Basic, ZoneDim, Leak, Weight, DimPi, Codiag, Rel, Image, Iso, Join, Meet and Sub under `RC/HX`,
    and Tel, HSum, Peel, Advance and Journey under `ER/HX`.
- No book or paper is cited, and none is needed. All texts are readable, so there is no
  `needs-references.toml`.

## Risks

- **Suppliers not yet written.**
  - Part I is triaged but undesigned.
  - Part II is still in triage, and its section ids are the filed ones.
  - CRLF-III is an open PR without the Γ-clause (C4).

  The design rechecks every cited id against their READMEs once they exist, and the merge order must
  put all three first.
- **The addition (C4) may not be taken.** Then this part states §8(a)–(b) itself, about ten short
  lemmas. Five consumer targets that cite "the addition written in HLC-III §8" then cite this part's
  §8. ObstructionToMixing Part I must not file a second Γ-reading (C9).
- **Sorried data in `Suggested.lean`** (C6). Several constructions need a theorem: the ordinary
  signature, Π of objects, the maps from descending wire maps, and the codiagonal with Σ and ⋁.
  Without the encodings or short proofs of C6, the acceptance test would carry definitions built on
  `sorry`.
- **Elaboration.** Every library file sets `synthInstance.maxSize 4096` and `backward.*` options,
  and the structure has fields at universe levels 1–3. `Suggested.lean` may use no `set_option`, so
  its statements must elaborate under the defaults. Each needs a check by `lake env lean`, and
  elaboration time needs watching.
- **Size.** 20 sections with about 200 clauses. Only §3 is T2. The acceptance test states headlines
  only (C6), not the API.
- **Section ids** (C1). About forty consumer targets cite the filed numbers and letters, so
  renumbering breaks them.
- **Machine-written sources.** Both sources are unrefereed. Triage checked the route of every section
  of §§1–20 and found no error (report). The Check lines, the §7 remark and the §8 addition are the
  filing's own and were checked too.
- **Terminology** (C7). "Length category" collides with Gabriel's notion, so the README fixes the
  meaning once.
- No foundation far above the library. Every route uses Mathlib, Parts I–II, CRLF-III with C4, and
  earlier sections.
