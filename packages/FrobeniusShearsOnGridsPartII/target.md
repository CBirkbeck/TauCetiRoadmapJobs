Verdict: part-ii
Name: FrobeniusShearsOnGridsPartII
Base: FrobeniusShearsOnGrids
Owner: none

## Scope

FrobeniusShearsOnGrids is a family of six filed parts (board targets #46661, #46788, #46995, #47125,
#47241, #47367). This entry is its Part II, under the filed name. It is a Part II by the family's
numbering and in the same direction as Part I, but it takes nothing from Part I. Its *Needs* lines
cite no section of FrobeniusShearsOnGrids (#46661). That part holds moves realizing marker changes,
the compensated extension by a reserve and the transfers of positive forms and grid maps, and none of
these enters here. So the merge order places this part after its three suppliers and before Parts
III, IV and VI, with no edge to Part I in either direction.

**What it owns.** These are finite constructions on the cells of a rack (RestrictionToSynchronizedIntervalsPartII)
over the master grid G = G_d of a job, with d = ℓ^k (EllipticCurveEnvironments). There are also two
pieces of general mathematics, on 2 × 2 matrices and on finite abelian groups. The design should
number section n of the filing as k.n, with k its layer, and keep every clause letter. Consumers
already cite "Part II §3(c5)", "§6(e)" and so on, and these become 1.3(c5), 3.6(e).

- *Layer 1, cells and the action of the master pair.*
  - 1.1: pairs of rows a = (l, h, v) with rows a₀, a₁, rows outside a, and "b follows a", together
    with the internal pairs (Duet).
  - 1.2: relay(g, π) and hush(ρ) on Cell = Registry × Pod, read through (reg, observe) and pack;
    blocks block_a and insertions ι_a; lid, lines, drum and notes of a packet; play_l, emit_a and the
    warp warp_a(f).
  - 1.3: restriction F|_a of F ∈ AddAut(D), D = G × G, to a note; twirl_a(F), playNote_a(F) and
    spin_a(F); the horizontal maps P_A and the product shears S_L with their exchange rule.
- *Layer 2, four factors and the splitting of a pair of grids.*
  - 2.4: the factors C(p, a) = [a, p; −p, 0], four-factor data W and W(p), entrywise bounds, the
    bounded four-factor decomposition of SL₂(ℂ), and its rounding through a ring whose image is a
    t-net.
  - 2.5: the matrix action act_f on M × M; the kernel count N_f; the coset splitting of a finite
    abelian group; splittings of G_n × G_n along act_f(W(q)).
- *Layer 3, adjacent levels.*
  - 3.6: the swap sw and swing between the notes at a and b and the drum; restriction res_j of
    endomorphisms of G to letters; the unravelling condition (blind, tag, port) and the correcting
    permutation.
  - 3.7: the equivariant extension Π; the cell permutation vault, its observation code(v) and
    agreement off the tail.
  - 3.8: commutation of all these with paints.
- *Relation to the manuscript* (the filed §9): items (1)–(7) compare these constructions with M1
  Definition 4.120, Theorem 4.121 and Section 4.12.1. No clause of Theorem 4.121 is stated.

Some clauses of the filing state facts that hold for any group homomorphism into a permutation group,
or for every abelian group. These are 1.2(a1)–(a2), relay being the conjugate of g × hear(π) by
(reg, observe), and 1.3(d1) with P_A and S_L, which is about every abelian group G. The design should
write them at that generality, the master grid being one instance.

**Boundaries; not restated here.**
- From RestrictionToSynchronizedIntervalsPartII: the rack, the deck (step, cut, side), packets,
  letters, Dummy, Annex, the radio and hear, cells, advance, cellShift, observe and pack (its 1.3,
  1.4), and payloads, paints, stir, tug, paintPacket and paintCell (its 2.6, 2.7).
- From EllipticCurveEnvironments: the torus T², the grids G_n, environments and jobs (its 1.1, 4.13).
- From HyperfiniteLengthCategories: transfer and internal types (its 2.4, 2.5, 3.6), used in 1.1(c)
  only.
- The internal (transferred) forms of 1.2, 1.3 and 3.8 are FrobeniusShearsOnGridsPartIII's (#46995),
  which cites this part for the finite statements.
- The reels, the semidirect product of shears and horizontal maps, and the Frobenius shear identity
  are FrobeniusShearsOnGridsPartIV's (#47125).
- Row readouts and pole bounds are FrobeniusShearsOnGridsPartVI's (#47367).
- The raw flag, the lengths of descriptions, the phases and the distance conclusions of M1 Theorem
  4.121 are outside this part.

**Already in the libraries, cited and not restated.**
- Mathlib: permutations and their product (`Equiv.Perm.mul_apply`), translations (`Equiv.addLeft`),
  `Equiv.prodCongr`, `Function.update`, `AddAut`, `AddSubgroup.torsionBy` and
  `AddEquiv.prodCongr`; `Equiv.prodShear`, the bijection underlying S_L.
- Mathlib: the determinant of a 2 × 2 matrix and of a product, `Matrix.transvection` (L(a)), the
  entrywise sup norm (`Matrix.norm_le_iff`) and covers (`Metric.IsCover`).
- Mathlib: the module of vectors over a matrix ring (`Matrix.Module.matrixModule`,
  `Matrix.Module.smul_apply`), adjugates (`Matrix.adjugate_mul`, `Matrix.mul_adjugate`), the first
  isomorphism theorem (`LinearMap.quotKerEquivRange`), the coset count
  (`AddSubgroup.card_eq_card_quotient_mul_card_addSubgroup`) and the coset decomposition
  (`AddSubgroup.addGroupEquivQuotientProdAddSubgroup`).
- Mathlib: `Finite.equivFinOfCardEq`, `ZMod.card`, `Function.Involutive.toPerm`, `AddAction`,
  `AddActionHom` and the orbit decomposition of a free action (`MulAction.selfEquivOrbitsQuotientProd'`
  with its additive form).
- Tau Ceti: torsion of a product (`TauCeti.AddSubgroup.torsionByPiEquiv`), nested torsion
  (`TauCeti.AddSubgroup.torsionByTorsionByEquiv`), restriction of an additive equivalence to torsion
  (`AddEquiv.torsionByCongr`) and of a linear map (`TauCeti.torsionByMap` with `_id`, `_comp`, `_zero`,
  `TauCeti.coe_torsionByMap_apply`).
- Tau Ceti: fibres of a homomorphism (`AddMonoidHom.subtypeFiberEquivKer`) and the evaluation of the
  free orbit decomposition (`MulAction.selfEquivOrbitsQuotientProd'_symm_apply`, additive form).
- Tau Ceti, for comparison only: generation of SL over a field by transvections
  (`Matrix.SpecialLinearGroup.closure_range_toSpecialLinearGroup_eq_top_of_field`) and the shear of a
  product by a continuous homomorphism (`MonoidHom.prodShear`, multiplicative, with
  `MonoidHom.prodShear_trans_prodShear`). Tau Ceti has no additive `AddEquiv` form of the shear and no
  exchange rule with P_A, so S_L and its laws are this roadmap's.

## Final targets

The filed headlines, with hypotheses (ids as proposed above). The objects are those of the filed
Notation: a rack r, an environment E and a job u of E with d = ℓ^k ≥ 100 (EllipticCurveEnvironments
4.13(c), (d)), step p = step(u) ≥ 1, and cut and side of RestrictionToSynchronizedIntervalsPartII
1.3(d). Locators are files under `lean/OAI/NumberTheory/RankCircuits/` of OAI26lib, cited by
declaration.

1. **1.3(c2), spin intertwines translations.** For every pair of rows a, every F ∈ AddAut(D) and
   every registry ρ: spin_a(F)·cellShift(ρ) = cellShift(twirl_a(F)ρ)·spin_a(F) in Perm(Cell).
   Locator: Crystal/Spin.lean, `spin_shift`.
2. **2.4(c), bounded four factors.** Let A ∈ M₂(ℂ) with det A = 1, and let r ≥ 1 with |A_ij| ≤ r for
   all i, j. Then there are a, b, c ∈ ℂ and d ∈ ℤ with |a|, |b|, |c| ≤ 10r², |d| ≤ 1 and
   C(1, a)·C(1, b)·C(1, c)·C(1, d) = A. Locator: Crystal/Round.lean, `cup_decompose`.
3. **2.4(d), rounding.** Let A and r be as in 2.4(c) and R any ring. Let f : R → ℂ be a ring
   homomorphism and t ∈ ℝ, such that every z ∈ ℂ has some x ∈ R with |z − f(x)| ≤ t. Let p ∈ ℕ.
   Then some W = (x₁, x₂, x₃, x₄) ∈ R⁴ satisfies |(p³·A − f(W(p)))_ij| ≤ 24·(10pr² + t)²·t for all
   i, j, where W(p) = C(p, x₁)·C(p, x₂)·C(p, x₃)·C(1, x₄) and f acts entrywise. Locator:
   Crystal/Round.lean, `round_cup`.
4. **2.5(c5), kernel count.** Let R be a commutative ring and n ≠ 0 a natural number. Let
   f : R → End_ℤ(G_n) be a ring homomorphism, W ∈ R⁴ and q ∈ ℕ. Then N_f(W(q), q⁶) holds:
   - det W(q) is the image of q⁶ in R;
   - if q⁶ divides n, the kernel of act_f(W(q)) on G_n × G_n has exactly q¹² elements.

   Locator: Crystal/Quilt.lean, `nice_mat`.
5. **2.5(d), coset splitting.** Let G₁ and H be finite abelian groups, and Φ : G₁ → G₁ and
   γ : G₁ → H additive maps with γ surjective and ker Φ ⊆ ker γ. Let u, v ∈ ℕ with #ker Φ = u and
   #G₁ = u·(#H·v). Then there is a bijection e = ((e₁, e₂), e₃) : G₁ → (Fin u × Fin v) × H with
   e₁(x + Φy) = e₁(x) and e₃(x + Φy) = e₃(x) + γ(y) for all x, y. Locator: Crystal/Quilt.lean,
   `bucket`.
6. **2.5(e), splitting of a pair of grids.** Let n ≠ 0, R and f be as in 2.5(c5), W ∈ R⁴, and
   n = m·q¹². Then G_n × G_n has a splitting along B = act_f(W(q)). That is a bijection onto
   (Fin(q¹²) × Fin(q³⁶)) × (G_m × G_m) whose header h and last coordinate κ satisfy, for all x and y:
   - h(x + By) = h(x);
   - h(x + q¹²·y) = h(x);
   - κ(x + By) = κ(x) + q¹²·y, taken coordinatewise.

   Locator: Crystal/Quilt.lean, `Hand`, `hand_exists`.
7. **3.6(e), a correcting permutation exists.** Let b follow a, R be a commutative ring,
   f : R → End_ℤ(G) a ring homomorphism and W ∈ R⁴. Then some w ∈ Perm(Note_a) unravels
   U = act_f(W(p)): it satisfies the laws (blind), (tag) and (port) of the filed §6(e). Locator:
   Crystal/Swap.lean, `Unravels`, `unravels_exists`.
8. **3.7(b3), vault intertwines.** Let b follow a, U : D → D be additive and w ∈ Perm(Note_a). Then
   for every v ∈ Cord, vault·cellShift(ι_a(U_* v))·hush(ι_b v) = cellShift(ι_b v)·vault. Locator:
   Crystal/Lift.lean, `vault_send`.
9. **3.7(c), observation of vault.** For every cell x: observe(vault x) = hear(code(tick_b x))(observe x),
   where code(v) = advance(ι_b v)·sw·warp_a(w)·advance(ι_a(U_* v))⁻¹. Locator: Crystal/Lift.lean,
   `vault_obs`.
10. **3.7(d), agreement off the tail.** If w unravels U, then for every v ∈ Cord and every packet ξ:
    - (d1) the packets advance(ι_b v)(sw(warp_a(w)ξ)) and sw(warp_a(w)(advance(ι_a(U_* v))ξ)) have
      equal lids, equal lines and equal drum headers;
    - (d2) so do code(v)ξ and sw(warp_a(w)ξ).

    Locator: Crystal/Lift.lean, `Also`, `sw_warp_send`, `code_also`.
11. **3.8(e), vault commutes with paints.** For every paint s of r, every additive U : D → D and
    every w ∈ Perm(Note_a), vault commutes with paintCell(s). Locator: Crystal/Hue.lean,
    `painted_vault`.

The filed wording is narrower than the mathematics at four places. Each general form below is a
final target beside the filed one, and the filed one stays a target as filed, as the instance named.

- **G1 (2.4(c′), (d′), (e)): four factors over every field, bounds over every normed field.**
  - (e) Over every field K, every A ∈ SL₂(K) equals C(1, a)·C(1, b)·C(1, c)·C(1, d) with
    a, b, c ∈ K and d ∈ {0, 1}. Indeed b = A₁₀ − A₁₁d is nonzero for d = 0 or for d = 1, since
    det A = 1 forbids A₁₀ = A₁₁ = 0; and a = (1 − A₀₀ + A₀₁d)/b, c = (1 − A₁₁)/b. The filed route
    already proves the identity over any field.
  - (c′) For a normed field 𝕜 (Mathlib `NormedField`), A ∈ SL₂(𝕜) and r ≥ 1 with ‖A_ij‖ ≤ r, the
    same holds with ‖a‖, ‖b‖, ‖c‖ ≤ 10r² and d ∈ {0, 1}.
  - (d′) 2.4(d) holds with 𝕜 in place of ℂ, for a ring homomorphism f : R → 𝕜 whose image is a t-net
    in 𝕜.

  The routes use only the triangle inequality, multiplicativity of the norm, ‖1‖ = 1 and
  ‖(p : 𝕜)‖ ≤ p. The filed 2.4(c), (d) are the case 𝕜 = ℂ. Rounding at a finite place, which the
  manuscript does locally, needs this generality.
- **G2 (2.5(c5′), (e′)): every free ℤ/n-module of finite rank.** Replace G_n by a module M ≅ (ℤ/n)^k.
  - (c5′) For q⁶ | n, the kernel of act_f(W(q)) on M × M has q^(6k) elements.
  - (e′) For n = m·q¹², M × M has a splitting along act_f(W(q)) onto
    (Fin(q^(6k)) × Fin(q^(18k))) × (M[m] × M[m]). Its last coordinate is multiplication by q¹².

  The only fact about G_n the routes use is the divisibility (b1), which holds coordinatewise in
  (ℤ/n)^k. The filed forms are k = 2 through (ℤ/n)² ≅ G_n (EllipticCurveEnvironments 1.1(b)).
- **G3 (3.7(a′)): equivariant extension for every group.** Let V be any group, A, B : V → Perm(X)
  homomorphisms and t : X → V with t(A(v)x) = v·t(x) = t(B(v)x). Let P ∈ Perm(X) with t∘P = t, and
  Π(x) = B(t x)(P(A((t x)⁻¹)x)). Then (a1)–(a3) hold as filed, with φ a group endomorphism of V in
  (a3). The routes never use commutativity, so the filed abelian, additive form is the instance.
- **G4 (3.6(b)–3.8): the fixed bijections as data.** The filing fixes Dummy ≃ Header × Tail and
  slicer : Note_a ≃ Dummy × Note_b by choice. Take them as parameters instead. 3.6(c)–(e), 3.7 and
  3.8 then hold for every such pair, and the filed statements are the instance at the chosen pair.
  This also keeps choice out of the definitions.

## Suppliers

Every cited clause was read where it stands, at the head named. The filing asks no supplier for an
addition. Its sentence "It adds to RestrictionToSynchronizedIntervalsPartII and
EllipticCurveEnvironments: …" lists what this roadmap contributes, not statements for them to write.

- **RestrictionToSynchronizedIntervalsPartII**: board package, review accepted 2026-12-27 (board PR
  #47588), not yet a roadmap pull request; merge order 656. Its Conventions table maps the family's
  §n to k.n, so the filed §§3(a), (d), 4(a)–(c), 6(b), 7(a), (b) are its 1.3(a), 1.3(d), 1.4(a)–(c),
  2.6(b), 2.7(a), 2.7(b).
  - 1.3(a): Row = Level × Bool × Copy, Col = Marker ⊔ Bit, Axis, and the internal rack with
    row(i, b, c).
  - 1.3(d): step, cut(i) = step^(12i), side(i), and side(i)·cut(i) = d.
  - 1.4(a): Marks, Bits, Letter(i) = G_side(i), Letters, Dummy = ℤ/step⁴⁸, Annex, Packet, Registry.
  - 1.4(b): Pod, Cell, and hear, a homomorphism Perm(Packet) → Perm(Pod).
  - 1.4(c): signal, chop(i), modulate, advance with advance(ρ + σ) = advance(ρ)∘advance(σ),
    cellShift, observe with observe∘cellShift(ρ) = hear(advance ρ)∘observe, and pack, the inverse of
    (register, observe).
  - 2.6(b): paints as payloads.
  - 2.7(a): stir.
  - 2.7(b): paintPacket, which changes only the marks as a function of marks and bits; tug and its
    formula; paintCell = tug(s⁻¹) × hear(paintPacket s), a homomorphism with its shift law and
    observe law.
- **EllipticCurveEnvironments**: PR #9292 (draft) at 597216f; merge order 93. Its section n of
  Layer L is L.n, so the filed §1(a)–(d) and §13(c), (d) are its 1.1(a)–(d) and 4.13(c), (d).
  - 1.1(a), (d): the projection ℝ² → T² and division by n, used for (b1) of 2.5.
  - 1.1(b): G_n, #G_n = n² for n ≥ 1, and G_n ⊆ G_m for n | m.
  - 4.13(c), (d): environments, jobs, and d = ℓ^k ≥ 100.
- **HyperfiniteLengthCategories**: board design, accepted; no package yet; merge order 530. Used for
  1.1(c) only. The filed §§4(c), (d), 5(a)–(e), 6(a)–(c) are its 2.4(c), (d) (internal types,
  representation), 2.5(a)–(e) (transfer, the quotation) and 3.6(a)–(c) (internal maps, predicates,
  [n] with its value map into ℕˢ).
- **Mathlib and Tau Ceti**: the declarations listed under Scope. All exist at the pins: each was
  found by name in the pinned trees.
- **Not a supplier.** FrobeniusShearsOnGrids (Part I, #46661) is cited nowhere in this part.

## Consumers

- **FrobeniusShearsOnGridsPartIII** (#46995) transfers the finite objects and statements of 1.1(c),
  1.2(b), (c), 1.3(b), (c), (c2), (c4)–(c6), (d), (d3), (d4) and 3.8(d) to the internal rack. Its
  comparison cites 2.4(c), (d), 2.5(c)–(e), 3.6(a)–(c), (e), 3.7(b3), (d) and the manuscript items
  (1)–(7).
- **FrobeniusShearsOnGridsPartIV** (#47125) needs 1.1(a), 1.2(b), 1.3(b), (c5), (c6), (d) and (d1):
  the shear and horizontal-map laws behind its semidirect product.
- **FrobeniusShearsOnGridsPartVI** (#47367) uses pairs of rows and Duet (1.1, 1.1(c)). It also
  separates its own "notes" from the notes of 1.2.
- FrobeniusShearsOnGridsPartV (#47241) mentions this part only to separate its own "port" from the
  port of 3.6(b): a homonym, not a use.
- Through Parts III–VI, the family's end goals named in the filing: ZerosOfEllipticLFunctions and
  RankAndOrderOfVanishing, both stated given named inputs.

## Sources

| Key | Work | Locators | Where read | Licence class |
| --- | --- | --- | --- | --- |
| OAI26BSD | OpenAI, *On the Birch and Swinnerton-Dyer Conjecture for elliptic curves over ℚ*, December 19, 2026 edition (M1) | Definition 4.120 and Theorem 4.121 (p. 286); Section 4.12.1, the proof of Theorem 4.121 (pp. 287–298) | openai/math at commit 25d68c0, paper.pdf | author-page (Apache-2.0), certified |
| OAI26lib | OpenAI, the formal library of the same repository | RankCircuits/Crystal: Duet.lean (1.1), Wire.lean (1.2), Spin.lean (1.3), Round.lean (2.4), Quilt.lean (2.5), Swap.lean (3.6), Lift.lean (3.7), Hue.lean (3.8), by declaration name; imported Igneous/Packet.lean, Igneous/Rack.lean, Marker/Packet.lean and EC/Torus.lean are restated by the suppliers | openai/math at commit 25d68c0 | author-page (Apache-2.0), certified |

Both entries are in `sources.toml`; OAI26BSD has the same key and sha256 as the family's other
packages. All the filed line locators of §§1–8 land on the named declarations. None of the eight
Crystal files contains sorry, admit, axiom or native_decide, and they carry no copyright line. The
manuscript is cited by printed number and page only. No text is missing, so there is no
`needs-references.toml`.

## Risks

- **Suppliers not yet on main.** RestrictionToSynchronizedIntervalsPartII is a board package without
  a roadmap PR, HyperfiniteLengthCategories is a board design only, and EllipticCurveEnvironments is a
  draft PR. Until they land, the section check will report their ids UNRESOLVED. That is sequencing,
  not a defect to repair by restating them here. Their ids could still move: re-check 1.3, 1.4, 2.6,
  2.7, 1.1, 4.13 and 2.4, 2.5, 3.6 at design time.
- **Statability.** 2.4(c), (d), 2.5(d), G1–G3, and 2.5(c5), (e) (with G_n as the n-torsion of
  `UnitAddCircle × UnitAddCircle`, or by G2) can be stated against the pinned Mathlib.
  1.3(c2), 3.6(e), 3.7(b3), (c), (d) and 3.8(e) are about racks, packets, the radio and cells. Those
  carriers are defined only in RestrictionToSynchronizedIntervalsPartII's README, whose
  `Suggested.lean` states payloads alone, and hear is built from a chosen block embedding. The design
  must either name these headlines in the docstring as unstatable at the pins, or abstract the radio:
  the routes of 1.2, 1.3 and 3.6–3.8 use only that hear is a homomorphism and the advance and observe
  laws of 1.4(c).
- **Choice in definitions.** The filed 3.6(b) fixes two bijections by choice, and the gate refuses
  `.choose` in definitions. G4 removes this.
- **Homonyms.** p is the job's step and also a ring element in C(p, a); d is ℓ^k and also the fourth
  factor; a is a pair of rows and also a matrix parameter; f is the ring homomorphism and also the
  argument of warp. The filed "local" convention for §§4–5 must be kept explicit. Further clashes:
  block_a against the block action of RestrictionToSynchronizedIntervalsPartII 1.4(b); cut(i) against
  cuts of flags elsewhere; note against the notes of SimultaneousTranslatedFlagsPartII (a board design;
  its filed §9); port against
  FrobeniusShearsOnGridsPartV; Tether (Crystal/Lift) against SimultaneousVerticalRestriction 2.13.
- **Manuscript comparison.** Items (4)–(5) of the filed §9 record that the splitting does not match
  the manuscript's kernel and coset sizes; only the totals agree. They must stay "the manuscript
  states" items without status, and no distributional claim is made.
- **Statuses.** The collection proves the theorems of the Locators by closed terms in those files.
  The clauses added here (G1–G4, the Remarks marked "argued here") have no declaration and must be
  marked as written here.
