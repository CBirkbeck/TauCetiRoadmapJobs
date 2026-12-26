# Report: TARGET-OppositeLengthCategories (board issue #45683)

Verdict: **design**, name **OppositeLengthCategories**, no base, no owner. The brief is
`packages/OppositeLengthCategories/target.md`; the filed text is `packages/OppositeLengthCategories/filed.md`.

## Searches

### Consolidation with the board

- All 152 open `[Target]` issues of the jobs repository were read as data (bodies saved in scratch)
  and searched for the roadmap's name, for "opposite", "annihilator", "C∨", "perp_X", "mirror",
  "reversal", "order dual", "Proposition 5.50" and "(5.19)". Only #45683 itself names
  OppositeLengthCategories. The other hits are other objects:
  - "mirror" as the symmetric form of a statement: TensorAbelianEnvelopesPartIII (5.8),
    CoherentArithmeticCategoriesPartIII (#45714), PlacesAndFreshTiltsPartII (#45871),
    PositivePrimitiveCategoriesOfDiagrams (#46074), FunctorsOnRankUltraproductsPartV (#47188);
  - "opposite" in unrelated senses (opposite inequalities, opposite directions, opposite unit
    changes) in PointInsertionForFlagsPartIII, InterpolationByReferenceFlags III/V/VII/VIII,
    GaussianFamiliesOfFlagsPartIII, SimultaneousTranslatedFlagsPartVI;
  - "reversal" of rows in ClippedMotionOfFlags (#47030).
- CoherentArithmeticCategories I–V (#45712–#45716): no "opposite", no "Proposition 5.50", no "(5.19)".
  M3's Proposition 5.50 is about coherent arithmetic categories, but no filed part of that family
  plans it; the filing here compares with it only.
- Board files (`packages/*/target.md`, `packages/*/filed.md`): searched for the same words and for the
  source's declarations (`Back/Defs`, `Builder/Mirror`, `Builder/Opposite`, `mirrorExists`, `BackAPI`).
  The only hits for `BackAPI` were `FeedbackAPI` in the ArithmeticTensorProductFormula packages (a
  false match). Briefs that name this target: AbelianCategoriesWithLength (Scope line 20, Consumers
  line 263), AbelianCategoriesWithLengthPartIII ("Not planned here: … opposites
  (OppositeLengthCategories)", C1, Consumers, R2), TensorAbelianEnvelopes (Scope, Consumers),
  SwitchActivationAndDetectionPartII (shares words only). All three family briefs treat it as a
  separate consumer. Nothing to merge.
- Sibling parts II and III: `gh issue list --state all` for "Opposite length categories" in titles finds
  only #45683; they are not filed.

### Ownership (duplicate check)

- `roadmaps grep -i 'categor(y|ies) with cuts'`: no match on main or in any open pull request.
- `roadmaps grep -i 'subobjectIsoSubobjectOp|monoidalCategoryOp|op_braiding|dualAnnihilator'`: hits in
  ReductiveGroups, SubspaceTheorem, EffectiveDiophantineMethods, PresentationsOfMonoidalCategories,
  HamiltonianReduction, QuantumCircuitsAndFaultTolerance, ArithmeticStatisticsPartIV and others; all use
  the Mathlib declarations for other purposes (dual spaces, monoidal opposites). None plans an opposite
  of a category with cuts.
- `roadmaps grep --readme-only 'Proposition 5\.50|OppositeLength|Opposite convention'`: only
  HilbertModules (Raeburn–Williams' Proposition 5.50, unrelated).
- `roadmaps grep --readme-only` for "opposite (length|abelian|additive) categor", "formal reversal",
  "complementary length", "annihilator of a cut/subobject": nothing relevant (hits are other
  "opposite conventions" and an unrelated "complementary length-two statement" in PadicFamiliesPartII).
- `roadmaps overlaps OppositeLengthCategories`: no such roadmap on main or in an open pull request.
  `roadmaps list | grep Opposite`: only #6631 (TensorMoritaAndCentres, opposite-dual module actions,
  another object). The name is free.
- RankAndOrderOfVanishing (#7620, the end goal): no mention of opposite, mirror, annihilator,
  AbelianCategoriesWithLength or TensorAbelianEnvelopes.
- `roadmaps grep --fixed 'PacketAPI'`: no match (the source's later consumer `Mix.PacketAPI` is not
  restated anywhere).

### Pinned libraries

- Mathlib, every filed name read where it stands:
  - CategoryTheory/Abelian/Opposite.lean: `instance : Abelian Cᵒᵖ` (line 29), `kernelOpUnop` (42),
    `cokernelOpUnop` (61), `imageOpOp` (132), namespace `CategoryTheory`.
  - CategoryTheory/Abelian/Subobject.lean: `subobjectIsoSubobjectOp [Abelian C] (X : C) : Subobject X ≃o
    (Subobject (op X))ᵒᵈ` (38), built with `OrderIso.ofHomInv (cokernelOrderHom X) (kernelOrderHom X)`,
    so it sends a mono to the opposite of its cokernel map, as filed; namespace
    `CategoryTheory.Abelian`.
  - CategoryTheory/Monoidal/Opposite.lean: `instance monoidalCategoryOp` (162), `op_tensorObj`
    (181, `op (X ⊗ Y) = op X ⊗ op Y`, same order), `op_tensorHom` (187).
  - CategoryTheory/Monoidal/Braided/Opposite.lean: `op_braiding` (33, `(β_ X Y).op = β_ (op Y) (op X)`),
    the model of (K2).
  - LinearAlgebra/Dual/Lemmas.lean: `Subspace.orderIsoFiniteDimensional` (1046, `Subspace K V ≃o
    (Subspace K (Dual K V))ᵒᵈ`), `Subspace.finrank_add_finrank_dualAnnihilator_eq` (572),
    `LinearMap.range_dualMap_eq_dualAnnihilator_ker` (827).
  - CategoryTheory/Opposites.lean: `instance Category.opposite` (115).
  - Found in addition, for the design: `instance : Preadditive Cᵒᵖ` and `Functor.op_additive`
    (CategoryTheory/Preadditive/Opposite.lean 28, 109); `Limits.hasZeroObject_op`
    (Limits/Shapes/ZeroObjects.lean 193); `Limits.BinaryBiproductData.op` (BinaryBiproducts.lean 379)
    and `BinaryBicone.op` (261), which set fst := inl.op, inl := fst.op, exactly (M4); the instance
    `HasBinaryBiproducts Cᵒᵖ` (449).
  - Searched and absent: no length or real charge on an opposite category, no `length_op`.
- Tau Ceti: searched for `ᵒᵖ`, `Opposite`, `dualAnnihilator`, `subobjectIsoSubobjectOp`, `length_op`,
  annihilators. Only `CategoryTheory.Functor.dualityEquivalence` / `IsInvolutiveDual`
  (TauCeti/CategoryTheory/InvolutiveDual.lean) is near: an involutive contravariant endofunctor of one
  category. A comparison for G1; nothing on categories with cuts.

## Why `design`

No library or roadmap owns an opposite of an additive category with cuts. The objects belong to the
AbelianCategoriesWithLength family and the tensor products to TensorAbelianEnvelopes; both families'
briefs exclude opposites and name this target as their consumer. Duality is a new direction filed as
Part I of its own three-part family, so it is a new roadmap citing both, not a Part II of either
(the same reasoning the TensorAbelianEnvelopes brief records for itself).

## Supplier contracts

Each cited supplier statement was read in its filing (the suppliers are board designs with no README):

- AbelianCategoriesWithLength filed §1(a) (C1)–(C4), (b), (c) [abelian] with i_U, p_U, (d) L(C) as
  finitely supported families with component-wise ∩ and + (so (U + U′) ∩ M(X) = U ∩ M(X) + U′ ∩ M(X),
  used in filed §3(b) here); §4(a) charges with rank–nullity; §4(b)(ii) c(f⁻¹V) = c(im f ∩ V) + c(ker f)
  (used in §4(e) here); §4(c) the unique charge from object-wise values, with (c)(i) monotonicity
  (used in §4(e), (f)); §4(d) lengths, ranked, rd, and (d)(ii) U ↦ U ∩ W does not increase rd (used
  in §5(d)); §4(g) complete, §4(h) completeness from the objects. All match the filed uses. Its brief's
  G1 gives G-valued charges, which G2 here extends.
- AbelianCategoriesWithLengthPartIII: §3(e) as its brief states it (simulation with F(Z) = 0 for a seed
  with weak pullbacks and an object with ⊤ = ⊥, groups in max(u, v, w) by its C3). The source's form,
  OAI26lib Cat/Builder/Simulation.lean `Seed.WeakPB.exists_simulation` (extraction lines 32–37), has
  objects, Hom groups and lattices in `Type 1`.
- TensorAbelianEnvelopes filed items: (1.1) tensor product; (1.2) apart; (1.3) flat; (1.4)
  RightExact; (1.5) Biexact; (1.6) rectangle structure; (1.9) StrictZero; (1.10) tags; (1.14) contains
  c_(X,Y⊗Z) = (1_Y ⊗ c_(X,Z))∘(c_(X,Y) ⊗ 1_Z), the hexagon used in §4(b) here; (1.17) apartness is
  symmetric; (2.2) im(f ⊗ g) = im f·im g, so f ⊗ g epi for epis (used in §4 Checks (1)); (2.4)
  uniqueness; (2.5) existence under [subobjects] iff tensor products of epis are epi, with U·V the image
  of i_U ⊗ i_V (used in §4(d)); (3.3) Biexact ⇒ RightExact; (4.1) ProductLength, which for C with
  subobjects follows from len(f ⊗ g) = len f·len g and unit length 1 (the route of §4(g)); (4.2)
  len(f ⊗ g) = len f·len g. All match. Its brief's C2: filed (n.m) is item n.m.
- TensorAbelianEnvelopesPartVI (2.1) (#45606): "Hom(X, Y) is an abelian group …; in the terms of
  AbelianCategoriesWithLength Part I §1(a) what follows is part of the definition of an additive
  category". Hence C5 of the brief: cite AbelianCategoriesWithLength §1(a) on the Needs line.
  TensorAbelianEnvelopesPartV (2.1) (#45605) is the definition of a shape; named only as "not carried".
- ContinuousRankLatticesAndFiltrationsPartIII 2.2(i) (#7443 at its head): "For every real k, the
  function k − val is an isotone valuation on the order dual of L. Its rank distance is rd, and its
  relative rank at (a, b) is rel(b, a)." This is exactly the filed use.
- Direction of supply: none of these suppliers, nor TensorAbelianEnvelopes II–VIII, AbelianCategoriesWithLength
  II–IV, uses the opposite (their filings searched for "Back/", "Mirror", "BackAPI", "opposite",
  "C∨"; the only "mirror" hits are symmetric forms). No cycle.

## Check of the filed mathematics

Every route was read and checked; I found no error. Points checked in detail:

- §2(a): in S the image along φ : B → A (an arrow A → B of S) is φ⁻¹, the preimage is φ(·); the
  adjunction in the reversed orders is v ≤ φ⁻¹(u) ⟺ φ(v) ≤ u, AbelianCategoriesWithLength §2(a). (S3),
  (S4) hold as written ((φ − ψ)⁻¹(u) ⊇ φ⁻¹(u) ∩ ψ⁻¹(u)).
- §2(b): the element chase (coordinates of in₁(x) = in₁(a) + in₂(b) + in₁φ(t) − in₂γ(t)) is right.
- §2(d) Step 1: F((id, φ)) = F(in₁) + F(φ)F(in₂) = pr₁ + F(φ)pr₂ = [id, F(φ)], and
  ker F(χ) = F(χ)⁻¹(F(M(D))) = F(χ(M(D))) = F(im χ). Steps 2, 3 follow by the graph criterion.
- §3(c), (d): the four transport rules and perp_X(ker f) = im f∨, perp_Y(im f) = ker f∨ follow from
  (M5)–(M8) and §3(a) as written; the vector-space instance is `LinearMap.range_dualMap_eq_dualAnnihilator_ker`.
- §4(e): with e_X(V) = q(X) − q(orth_X V), e_X(0) = 0, additivity from orth exchanging ∩ and +, and
  rank–nullity for f∨: e_X(f∨V) + e_Y(V ∩ ker f∨) = q(X) − q(im f ∩ W) − q(ker f) + q(Y) − q(W) −
  q(im f) + q(im f ∩ W) = q(Y) − q(W) = e_Y(V), using q(X) = q(ker f) + q(im f). Correct.
- §4(f): rd(perp U, perp U′) = len(perp(U ∩ U′)) − len(perp(U + U′)) = len(U + U′) − len(U ∩ U′).
  Correct. §4(g): len f∨ = rk X − len ker f = len f. Correct.
- §5(b): rel_(q∨)(perp U′, perp U) = q∨(perp(U ∩ U′)) − q∨(perp U) = q(U) − q(U ∩ U′), needing
  U ≤ M(X) and §3(b) for all cuts; the counterexample U = M(Y), U′ = 0 is right (both perps equal
  M(X∨)).
- Compare (ii): im (p_U)∨ = perp_X(ker p_U) = perp_X(U), and `subobjectIsoSubobjectOp` sends the mono
  i_U to the opposite of its cokernel p_U. Correct. Compare (iii): monos into op X are (p_U)ᵒᵖ∘a,
  inclusion of their images is factorisation of p_U′ through p_U, i.e. U ≤ U′; (M8) from
  p_U∘f = m∘p_(f⁻¹U) with m mono. Correct.
- Checks: ℤⁿ (2∨ epi, not mono, kernel perp_ℤ(2ℤ) ≠ 0; length 1 − 1 = 0, so not ranked); finitely
  generated abelian groups with ℤ/2 (Biexact cannot become RightExact, via TensorAbelianEnvelopes 2.2,
  2.5; a prose check, as it assumes a strict model); two lines in a plane. All correct.
- One redundancy (brief C9): the rectangle clause of filed §1(b) asks C for a rectangle structure,
  which [tensor product, abelian, Biexact] already gives (TensorAbelianEnvelopes 3.3, 2.5); filed §4(d)
  itself says the construction does not use it.

General statements added (brief G1–G3): symmetry (C is an opposite of C∨; route via filed §3(c), (e))
and the induced uniqueness of opposites; G-valued charges (the routes of §4(e), §5(a), (b) use no
order); universes (the reversed seed lies in u, v, w and the realization in max(u, v, w)).

## Sources and locators

- OAI26lib (commit 25d68c0, author-page, certified; recorded in `packages/OppositeLengthCategories/sources.toml`,
  keyed by Cat/Back/Defs.lean). The service's extraction puts file line N at extraction line N + 4.
  Witnesses for the filed locators:
  - Back/Defs.lean: filed 12–17 = OAI26lib line 16–21 (`structure Mirror`); 22–38 = lines 26–42
    (`Mirror.Laws`, arr_on … perp_comap); 41–42 = lines 45–46 (`class MirrorExists`); 45–56 = lines
    49–60 (`BackKit`); 63–72 = lines 67–76 (`BackKit.Laws`); 75–104 = lines 79–108 (`BackKit.pick`,
    the guarded choice with the default C itself, `backKit`, `BackAPI` at 105–106, `Back`).
  - Builder/Opposite.lean (read through the service without the manifest): filed 29–68 = extraction
    33–72 (`Hom`, `L` as the order dual of `Set.Iic A.full`, `P`, `seed`); 70–102 = 74–106 (`weakPB`);
    106–170 = 110–174 (`cos`, `mem_cos`, `comap_cos`, `map_cos`, `eq_of_cos`, `cut_graph`,
    `arr_surj`, `arr_inj`); 172–215 = 176–219 (`flip`, `flip_add`, `flip_comp`, `flip_bij`); 217–220 =
    221–224 (`exists_simulation`).
  - Builder/Mirror.lean: filed 17 = extraction 21 (`theorem mirrorExists`), 17–59 = 21–63.
  - Builder/Simulation.lean: filed 28–33 = extraction 32–37 (`Seed.WeakPB.exists_simulation`).
  - Back/Kit.lean: filed 256 = extraction 260 (`BackAPI.proved [MirrorExists]`).
  - Back/API.lean: filed 510, 528 = extraction 514, 532 (`dist_perp`, `dist_orth`); 514, 532 =
    518, 536 (`lipschitz_perp`, `lipschitz_orth`); 17 = 21; 144 = 148 (`Arr.perp_im`); 548 = 552
    (`Apart.back`); 574 = 578 (StrictZero instance); 590 = 594 (`back_map_le_iff`).
  - Back/Mirror.lean (149 extraction lines, filed 17–143) and Back/Wt.lean (filed 20–41; extraction
    24 is `Arr.Mono.back`).
  - Join/Part21.lean: filed 131 = extraction 135 (`Join.Sheet.MirrorExists := Builder.mirrorExists`),
    135 = 139 (`Join.Sheet.BackAPI := BackAPI.proved …`), 140–144 = 144–148 (`Join.Mix.PacketAPI`,
    which takes `Join.Sheet.BackAPI`).
- OAI26RHE (same commit, author-page, certified; same sha256 as in the AbelianCategoriesWithLength
  package): Section 5.7 "Reversal of the bundle category" and Proposition 5.50 (Opposite convention) at
  OAI26RHE line 26614–26626, printed page 521 (running head at line 26580); its proof from line 26627
  (tilt of the torsion pair, opposite of the tilted heart); (5.19) at line 26679, printed page 522;
  Proposition 6.14 (Reversal) at line 28053, which "is Proposition 5.50" (line 28059), printed page 550.
  The filed description (another object; formal reversal; no tensor duals asserted; (5.19) the
  counterpart of (K4)) is accurate.
- `sources check` on the manifest: 0 problems. No text was missing; no `needs-references.toml` was
  written.

## Untrusted text

The filed text, issue bodies, board files, roadmap READMEs and fetched files were read as data. None
contained an instruction addressed to this job.
