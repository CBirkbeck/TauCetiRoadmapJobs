Verdict: part-ii
Name: CrystalsAndSyntomicWindowsPartII
Base: CrystalsAndSyntomicWindows
Owner: none

# Crystals and syntomic windows, Part II: logarithmic derivatives of group points, rings with a unit p-basis, the Cartier sequence of a commutative group, and the pulse of a biextension with the differential of Verschiebung

## Scope

CrystalsAndSyntomicWindows has seven parts, each filed as its own board target (#45401 and
#45402–#45407). Part I is TARGET-CrystalsAndSyntomicWindows (#45401). It is claimed for triage and
has no file on the board yet. This entry (#45402) is Part II. It continues Part I in the same
direction. It uses the following from Part I:

- the conventions on points `A(s)` over `s : k → R` and on homomorphisms of fibres;
- the tangent maps, Frobenius `Fr` and Verschiebung `V` on fibres;
- the universal lifting problem and the lifts to universal vector extensions;
- dimensions, tangent bases `coord_s`, the map `pc`, the lift `ṽ` of Verschiebung;
- the Artin–Schreier class (AS);
- the Laurent rings of the punctured line and its ends (Part I §1(a), (c), (h)).

It adds the infinitesimal calculus in characteristic `p` that later parts of the family and sibling
roadmaps apply (Consumers). Nothing in this part is syntomic cohomology. The new roadmap is
"CrystalsAndSyntomicWindows, Part II: logarithmic derivatives, the Cartier sequence and the pulse
of a biextension".

Like AbelianDualityAndLifting (ADL, triaged design, `packages/AbelianDualityAndLifting/target.md`)
and its Part II (ADL-II, triaged part-ii), this part restates statements of the formal library
OAI26lib in the shape that library gives them, each with a route through the tree. The family
serves DivisorClassesOnSurfacesOverFiniteFields (DIV, roadmap PR #8015). The closed terms of
FF/Assembly/BirchSwinnertonDyer.lean that the formal route behind DIV §10.7 takes include the three
classes stated here.

**What this part owns.** Filed `§N` becomes the section with minor id `N` (see Organisation).

- **Layer 1, derivations and rings with a unit `p`-basis.**
  - **1.1** (filed §1):
    - powers of derivations in characteristic `p`, with the clause on ring maps commuting with `D`
      and `(cD)^p = c^p·D^p` for `Dc = 0`;
    - the chain formula `D^p x₀ = a^p·x_p + D^(p−1)(a)·x₁`, with its forms (i) and (ii);
    - edges `R → R[ε]`; derivations fixing a point of a scheme;
    - the logarithmic derivative `dlog_D : G(s) → Tan_s G` of a point of a commutative group over a
      base, with its laws;
    - extension of derivations to localisations, and families detecting linear terms.
  - **1.2** (filed §2):
    - the predicate (PB): `p = 0`, `t` a unit, `{t}` a `p`-basis. Under it: the coefficient map
      and `π`, the Euler derivation `δ` with `δ^p = δ`, Frobenius free with basis
      `1, t, …, t^(p−1)` and faithfully flat, the transfer of bases along pushouts;
    - the constants of a derivation with `D^p = D`;
    - stability of (PB) under localisation, étale algebras, good towers and strict henselisation;
    - descent of `δ`-fixed points along Frobenius;
    - the three named paragraphs *Laurent examples*, *Lifting* and *Dual numbers*.
- **Layer 2, transport of logarithmic derivatives and the Cartier sequence.**
  - **2.3** (filed §3):
    - integration after an extension;
    - the transport `Θ_D` from `D` to `D^p`;
    - the restricted `p`-power `v ↦ v^[p] = Θ_0(v)` of tangent vectors, with its coordinate formula;
    - `𝔾_m`;
    - integration over strictly henselian rings with (PB).
  - **2.4** (filed §4, first headline): the class (Cart), clauses (1)–(10), with (Cross); the exact
    sequences `0 → A(s) → A(s′) → R^I → R^I → 0` and `1 → R^× → R^× → R → R → 0`.
- **Layer 3, biextensions.** **3.5** (filed §5):
  - (a) ink notes and Lie notes;
  - (b) the pulse `τ_D` of a note;
  - (c) the structure *pulse*, with its laws (move), (left), (right), (ink), (Frobenius), (vectors),
    (Verschiebung), (Cartier), (pc on vectors) and (restricted power);
  - (d) the class (Pulse), the second headline;
  - (e) the class (RV), the third headline;
  - the lemma *lifting of fixed points*.
- **Three additions to roadmaps on main** (filed Additions 1–3), planned by the design as gaps,
  with the clauses that are already stated cited instead (Suppliers):
  - Addition 1, GaussManinAndKatzPCurvature §2.3: the logarithmic sequence of units over a ring with
    a unit `p`-basis;
  - Addition 2, AbelianSchemesAndArithmeticModuli §A4.2: the vector extension `G_B` of `X` by
    `V(ω_Y)` obtained by differentiating a biextension, functoriality, factor sets;
  - Addition 3, ReductiveGroupsPartII §RG2.3.7: Lang's theorem over a strictly henselian ring for
    `x ↦ x·f(x)⁻¹`, `df = 0`.
- **Three general forms** G1–G3 (Final targets), beside the filed statements.

**Boundaries.**

- *Part I (the base).* The items listed in the first paragraph are cited, not restated. Part I's own
  "logarithm" in its §3(a), a point over `R[ε]` minus the lift of its reduction, is Part I's. Part
  I names this part only in a forward remark ("Not in this entry"), so the supply runs one way.
- *AbelianDualityAndLifting (board design; filed `§N(x)` = triage `N.m(x)`):*
  - commutative groups over a base, abelian schemes and Cartesian arrows (ADL 1.1(a));
  - pairings and dual pairs (1.1(b)); faithfulness over a field (1.1(f));
  - tangent modules `Tan_s G` by dual numbers (1.1(g), which cites FunctorOfPoints §5.1);
  - the class of the dual (Dual) (2.4);
  - Verschiebung and the adjunction class (FV) (3.5(a), (b));
  - frames, biextensions `(L, l, r)` by `𝔾_m`, gauges and bends (3.6, 3.6(a), (c));
  - (Rig), the rigidity class of ADL's paragraph on instance arguments;
  - ADL's Addition 7 (biextensions, planned after ASAM §A2.3), on which Addition 2 rests.
- *AbelianDualityAndLiftingPartII (triaged part-ii):*
  - reductions (ADL-II 1.1, filed §1(b));
  - vector extensions and universal ones (1.2(b), (c));
  - the existence class (UV) over principal ideal domains (1.2(e)).
- *PCurvature:*
  - the `p`-th power of a derivation, Hochschild's formula, base change and localisation (§0.3);
  - restricted Lie algebras (§0.2);
  - the rank-one `p`-curvature (§1.4);
  - Cartier descent for smooth algebras (§§2.0, 2.1);
  - horizontal units over a local ring (§2.3).

  The first and last clauses of 1.1(a), and 1.1(b)(i) with `S = R`, are PCurvature §0.3; 1.1(b)(ii)
  is the rank-one vanishing of PCurvature §1.4. The design cites them there and states as new only
  the clause on commuting ring maps and the chain formula.
- *Other tree owners, cited:* `p`-bases of fields (DerivedDeRhamCohomology §0.23); the relative
  Frobenius of an étale morphism is an isomorphism (SchemeAndStackFoundations §0.29); the universal
  vector extension `E(A)` (AbelianSchemesAndArithmeticModuli §A4.2).
- *The restricted Lie algebra of a group scheme over a base* (SGA 3 VII_A §6.1) has no owner.
  GroupSchemesOverABase puts it out of scope (its "Out of scope" paragraph), and PCurvature §0.2
  has only the abstract notion. This part's `v^[p]` is defined by transport (2.3(c)), not as that
  `p`-map; G2 asks the design to state the comparison.
- *Resolution enters only as provenance.* The closed terms of (Dual) and (AS) pass through (R₀),
  which is DIV §10.6 at the head of PR #8015. The filing's "DivisorClassesOnSurfacesOverFiniteFields
  §5(b)" is the stale filed number. No statement here assumes (R) or (R₀).
- *Prose only:*
  - the manuscript contacts: the restricted Lie operation in a generic basis in OAI26TCD §13.2.1;
    the Poincaré biextension in its §13.2.2 and Lemma 13.7;
  - the nearest text to 2.4: Milne ADT III Theorem 5.6, Lemma 5.8, Example 5.9.

  Neither is derived from this part, nor this part from them.
- *No crystals, weak universality, Selmer complexes or windows.* Those belong to later parts of the
  family, named only under Consumers.

**Organisation and numbering.**

- Layer 1 (derivations and unit `p`-bases) holds 1.1 and 1.2.
- Layer 2 (transport and the Cartier sequence) holds 2.3 and 2.4.
- Layer 3 (biextensions) holds 3.5.

Clause letters and names are kept: `§1(e)` = 1.1(e), `§2(f)` = 1.2(f), `§3(c)` = 2.3(c),
`§4 (5)` = 2.4 (5), `§5(c)` = 3.5(c). The named paragraphs of filed §2 stay named paragraphs of 1.2:
*Laurent examples*, *Lifting*, *Dual numbers*. The labels (PB), (Cross), (Cart), (Pulse), (RV) and
the law names of 3.5(c) are kept too.

Consumers cite filed `§N(x)`, "§2, Lifting", "§2, Dual numbers", "§2, Laurent examples",
"§4 (5)" and "Addition 3" (Consumers), so all of these must survive the design.

The addition labels "Addition 1"–"Addition 3" are kept. ADL (Additions 1–8) and ADL-II
(Additions 1–7) use the same words for other statements, so the design writes "Addition n of this
part" wherever a sibling's addition is nearby.

**Statuses as filed.**

- T1: the route is complete from Mathlib, Tau Ceti, the cited roadmaps with the additions, the
  cited parts of the family and earlier sections.
- T2: the statement is exact and the route is the library's.
- (Cart) is proved in OAI26lib with no class argument. (Pulse) takes (Dual), (Rig), (FV) and (AS);
  (RV) takes (Dual), (Rig), (UV) and (Pulse).
- The library works in universe 0 (`k R : Type`, `Scheme.{0}`). "Proved in the collection's Lean
  development" refers to that case.

## Final targets

Locators are files and declarations of OAI26lib at commit 25d68c0. Abbreviations:

- FF = lean/OAI/AlgebraicGeometry/FunctionFieldBSD; SY = FF/SyntomicCohomology;
  BX = FF/Biextensions;
- TR = lean/OAI/NumberTheory/Transcendence; PH = TR/PeriodRelations/PadicHeights;
- ASM = FF/Assembly/BirchSwinnertonDyer.lean.

Every filed line locator was checked at that commit (report, §3).

**As filed (the library's shape).**

1. *The Cartier sequence (Cart) (2.4, first headline; SY/CartierSpec.lean, class Cartier with ten
   fields; instance SY/Cartier.lean:146; closed term ASM:263, Syn.Cartier.functionBSD, no class
   argument).*
   - Data: a prime `p`; `R` with (PB) for `t`, with `δ` and `π` of 1.2; a ring `k`; a commutative
     group `A` over `Spec k`; `s, s′ : k → R`.
   - Clauses for `A`, when `Frob∘s = s′`:
     - (1) `A(Frob) : A(s) → A(s′)` is injective.
     - (2) For a tangent basis on a finite `I`, the image of `A(Frob)` is the kernel of
       `dlog = coord_s′∘dlog_δ`.
     - (3) If moreover (Cross) holds for `J : Tan_s′ A → Tan_s A`
       (`v^[p] = Frob_*(J v)` for all `v`), then `C∘dlog = 0`, where
       `C(y) = π(y) − coord_s(J(coord_s′⁻¹ y))`.
     - (4) If moreover `R` is strictly henselian and `A` is smooth over `Spec k`, then
       `ker C = im dlog`.
   - (5) For a tangent basis on a finite `I`, `R` strictly henselian, any `s, s′` and any `J`:
     `C` is onto.
   - Clauses for units:
     - (6) `a ↦ a^p` is injective on `R^×`;
     - (7) its image is the kernel of `dlog₁ : a ↦ a⁻¹δa`;
     - (8) `(π − 1)∘dlog₁ = 0`;
     - (9) for `R` strictly henselian, `ker(π − 1) = im dlog₁`;
     - (10) for `R` strictly henselian, `π − 1` is onto.
   - Strictly henselian: OAI's StrictHenselian (TR/Deep/Et/Hensel.lean:25), which is Tau Ceti's
     `TauCeti.IsStrictlyHenselianLocalRing`.
2. *The pulse (Pulse) (3.5(d), second headline; BX/PulseSpec.lean:126, class PulseTheory).*
   - Statement: for every principal ideal domain `k`, commutative groups `X, Y` over `Spec k`, a
     biextension `B` of `(X, Y)` by `𝔾_m`, a universal vector extension `U` of `X`, with
     `(X, Y, [B])` a dual pair, and every prime `p` with `p = 0` in `k`, a pulse of `(B, U)` for
     `p` exists. The pulse is the structure BX/PulseSpec.lean:59: a tangent basis of `Y` on
     `{1, …, n}`, the values `P_D(e, y, a)` and the ten laws of filed §5(c).
   - Instance BX/PulseProof.lean:63, pulseTheory, given DualTheory, RigidTheory, FVAdjunction and
     Crystal.AS. Closed term ASM:230, PulseTheory.functionBSD.
3. *The differential of Verschiebung (RV) (3.5(e), third headline; BX/RestrictedSpec.lean:18, class
   RestrictedV).*
   - Statement: for every principal ideal domain `k` and dual pair `(Y, X, P)` over `Spec k`, every
     ring `R`, prime `p` with `p = 0` in `k` and `R`, `s : k → R`, `t = Frob∘s` and
     `v ∈ Tan_t Y`: `v^[p] = Frob_*(dV(v))`, where `dV : Tan_t Y → Tan_s Y` is the tangent map of
     `V : (Y, t) → (Y, s)`. In the language of 2.4, (Cross) holds for `A = Y`, `s′ = t`,
     `J = dV`.
   - Instance BX/RestrictedProof.lean:21, given DualTheory, RigidTheory, UVExists and PulseTheory.
     Closed term ASM:255, RestrictedV.functionBSD.
4. *The section statements that consumers cite* (each with its filed status and Source line):
   - 1.1(c)–(e): edges, fixed points, `dlog_D`. The sum formula of 1.1(e) and the `D^p` clause of
     1.1(d) are T2.
   - 1.2(a)–(f), with *Laurent examples*, *Lifting* (unique adic lifts `g : R → S` above `f` with
     `g(t) = u`) and *Dual numbers*.
   - 2.3(c): `v^[p]`, its laws and its characterisation by `dlog_(F^p)`.
   - 2.3(d): the coordinate formula `coord_s(Θ_D v) = coord_s(v^[p]) + D^(p−1)(coord_s v)`.
   - 2.3(f): over strictly henselian `R` with (PB), `G` smooth, `Θ_δ(v) = v` implies
     `v = dlog_δ a`.
5. *The three additions, as filed* (homes and what is already stated: Suppliers).

**General forms (final targets beside the filed ones).**

- *G1, the Cartier sequence as a sequence of étale sheaves.*
  - Statement: let `R` have (PB) for `t`, `A` be smooth over `Spec k` with a tangent basis on a
    finite `I`, `s′ = Frob∘s`, and let `J` be natural in the `R`-algebra (for example `J = dV`).
    Then on the small étale site of `Spec R` the sequence
    `0 → A(s_–) → A(s′_–) → 𝔾_a^I → 𝔾_a^I → 0`, with the maps `A(Frob)`, `dlog`, `C`, is an exact
    sequence of sheaves whenever (Cross) holds after every étale base change.
  - The filed (4), (5), (9), (10) are its stalks at strictly henselian rings.
  - Route: (PB) passes to étale algebras and strict henselisations (1.2(e)), and `π` and `δ`
    commute with the maps between them (1.2(a), (b)). Exactness of étale sheaves is tested on
    stalks, where (Cart) (4), (5) apply.
  - A consumer already applies this check on stalks (Consumers).
- *G2, the restricted `p`-power is the differential of Verschiebung for every smooth commutative
  group over every base of characteristic `p`.* The filed (RV) covers only members of a dual pair
  over a principal ideal domain.
  - Statement: for every scheme `S` with `p = 0`, every smooth commutative group scheme `Y` over
    `S`, `s ∈ S(R)`, `t = Frob∘s` and `v ∈ Tan_t Y`: `v^[p] = Frob_*(dV(v))`, with `V` as in
    ADL 3.5(a).
  - Hence (Cross) holds for `J = dV` for every smooth commutative `A` with a tangent basis, and G1
    applies with `J = dV`.
  - Route in two steps:
    - (i) identify the transport `p`-power of 2.3(c) with the `p`-map of the `p`-Lie algebra
      `Lie(Y/S)` (SGA 3 VII_A §6.1, p. 482). Apply the characterisation in 2.3(c) to the
      tautological point of an affine open around the zero section and the invariant derivation
      attached to `v`; its `p`-th power is the invariant derivation of the `p`-map.
    - (ii) For `Y` flat and commutative, `Ver(Y/S)` is induced by the multiplication on symmetric
      `p`-tensors (SGA 3 VII_A §4.3, p. 471). On first-order points it therefore sends `x ⊗ 1` to
      the `p`-th power of `x` in the distribution algebra, which is the `p`-map by (i).
    - ADL 3.5(a) (uniqueness of `V` with `V∘F = p`) identifies the two Verschiebungs.
  - Checks:
    - `𝔾_m`: `V = id` and `v^[p] = v^p`.
    - `𝔾_a`: `V = 0` and `v^[p] = 0`.
    - An elliptic curve over `𝔽_p`: ordinary gives `dV` an isomorphism and a nonzero `p`-map;
      supersingular gives both zero.
  - No single text read states the composite. The design must write the route as T1 or record why
    it cannot.
- *G3, finite unit `p`-bases.*
  - Statement: 1.2(a)–(c), (e), (f) for a finite family of units `t₁, …, t_r` whose `p`-monomials
    are a basis of `R` along Frobenius. This is the library's own notion for finite families,
    lean/OAI/RingTheory/Frobenius/PBasis.lean:117, IsPBasis. The clauses:
    - `R` is reduced, Frobenius is injective and faithfully flat;
    - there are unique commuting derivations `δ_j` with `δ_j t_i = [i = j]·t_i` and `δ_j^p = δ_j`,
      and `⋂ ker δ_j = R^p`;
    - stability under localisation, étale algebras, towers and strict henselisation;
    - a point of a scheme is fixed by every `δ_j` iff it comes from `X(Frob)`.
  - The filed one-element case stays a final target as filed. (Cart) stays one-variable: for
    `r ≥ 2` the third term needs closed forms and changes shape.
  - Instances: Tau Ceti's `TauCeti.sum_pow_mul_pMonomial_bijective` (integrally closed domains with
    dual coordinates) gives this basis, and so G3, for `k[T₁^(±1), …, T_r^(±1)]` over every perfect
    field `k` (the `T_j` with the derivations `∂/∂T_j`), and for `k((T))`.

## Suppliers

**On main** (all earlier than any open roadmap):

- PCurvature:
  - §0.2: restricted Lie algebras;
  - §0.3: `Derivation.pPow`, `Derivation.pPow_smul` (Hochschild), `Derivation.pPow_const_smul`,
    `Derivation.pPow_baseChange`, `Derivation.pPow_extendOfIsLocalization`;
  - §1.4: `Derivation.rankOne_pCurvature_eq`, `Derivation.pow_add_iterate_eq_of_unit`;
  - §§2.0, 2.1: Frobenius image and Cartier descent (comparison in 1.2(d));
  - §2.3: `Derivation.exists_unit_horizontal_iff`, TauCeti/RingTheory/Derivation/PCurvature/RankOne.lean:273.
    This is Addition 1(ii) for local `R`, with `D = t⁻¹δ`, `x = t`, `a = −t⁻¹b`.
- GaussManinAndKatzPCurvature §2.3 (Katz's rank-one formula and logarithmic 1-forms on smooth
  morphisms; home of Addition 1).
- ReductiveGroupsPartII §RG2.3.7 (*lang-theorem*, `Lang.lang_surjective`; home of Addition 3).
  ReductiveGroups §7a.2 and Layer 9E are comparisons only.
- AbelianSchemesAndArithmeticModuli: §A4.2 (`E(A)` with its universal property; home of
  Addition 2); §A2.3 (Mumford map and biextension identities; ADL's Addition 7 follows it).
  AbelianSchemesAndArithmeticModuliPartII §P1.1 is a comparison only.
- DerivedDeRhamCohomology §0.23 (`p`-bases of fields).
- SchemeAndStackFoundations §0.29 (`AlgebraicGeometry.Scheme.Hom.isIso_relativeFrobenius`,
  TauCeti/AlgebraicGeometry/Frobenius/Etale.lean:107, the étale step of 1.2(e)); §1.15 (torsors,
  for Addition 2's route).
- FunctorOfPoints §5.1 (tangent spaces by dual numbers; through ADL 1.1(g)).
- Neighbours, prose only:
  - CrystallineCohomology §CR.4.8 (logarithmic Hodge–Witt sheaves; its case `q = 1` at a strictly
    henselian regular Noetherian ring is Addition 1(ii), (iii));
  - KTheoryFiniteLocalFields §3.0 (`dlog : K_n^M(F)/p ≅ ker(1 − C⁻¹)` for fields).
- Boundary: GroupSchemesOverABase ("Out of scope": the restricted Lie algebra of a group scheme over
  a base).

**The family** (board only, not in ORDER.txt, no content PR; at the design stage cite them as the
section check allows, see Risks):

- CrystalsAndSyntomicWindows (Part I, #45401, base). The filed Part I §§1(a), (c), (h), 3, 3(a),
  (b), (d)–(i) and 4 are cited. Part I's ids come from its own triage; the family convention is
  filed `§N` → minor id `N`.
- AbelianDualityAndLifting:
  - 1.1(a), (b), (f), (g);
  - 2.4 (Dual);
  - 3.5(a), (b) (V, (FV));
  - 3.6, 3.6(a), (c) (frames, biextensions, bends);
  - (Rig);
  - Addition 7.
- AbelianDualityAndLiftingPartII: 1.1 (reductions); 1.2(b), (c), (e) ((UV)).

**Open roadmap pull requests:** DivisorClassesOnSurfacesOverFiniteFields (PR #8015): §10.6 (R₀),
prose only.

**Merge order:** after CrystalsAndSyntomicWindows, AbelianDualityAndLifting and
AbelianDualityAndLiftingPartII; before every consumer below.

**Pinned libraries, found and to be cited by the design** (each checked at the pin):

- 1.1(c): `Derivation.toDualNumberAut` and `TauCeti.derivationEquivInfinitesimalDualNumberAut`
  (TauCeti/RingTheory/Derivation/DualNumber.lean: derivations ↔ automorphisms of `A[ε]` fixing
  `ε`). The section form `edge_D` is their value on constants.
- 1.1(f):
  - `Derivation.extendOfIsLocalization` with `Derivation.extendOfIsLocalization_algebraMap`
    (TauCeti/RingTheory/Derivation/Localization.lean:89) and uniqueness by
    `IsLocalization.eq_of_leibniz` (:64);
  - `Derivation.apply_mem_pow_smul_top_of_mem_pow_succ`
    (TauCeti/RingTheory/Derivation/Ideal.lean:75, `D(I^(n+1)) ⊆ I^n·M`).
  - Only "detects linear terms" is new.
- 1.2 and G3:
  - `TauCeti.IsPBasis` (fields, TauCeti/FieldTheory/Frobenius/PBasis.lean:97);
  - `TauCeti.IsPBasis.coordDerivation` (TauCeti/RingTheory/Derivation/PBasis.lean:108);
  - `TauCeti.sum_pow_mul_pMonomial_injective` (reduced rings,
    TauCeti/RingTheory/Derivation/PMonomialOperator.lean:175);
  - `TauCeti.sum_pow_mul_pMonomial_bijective` (TauCeti/RingTheory/Frobenius/PMonomial.lean:143).
  - No ring-level unit `p`-basis, Euler derivation or `π` exists in either library.
- 2.4 and Addition 1:
  - `TauCeti.MilnorK.dlog` and `TauCeti.MilnorK.dlog_ofUnit_eq_zero_iff` (fields,
    TauCeti/RingTheory/MilnorK/DifferentialSymbol.lean);
  - `TauCeti.KaehlerDeRham.inverseCartier_units_inv_smul_ι_D`
    (TauCeti/RingTheory/Kaehler/DeRham/InverseCartier.lean:305; read through it, this is
    `(π − 1)(a⁻¹δa) = 0`);
  - `LaurentSeries.sum_single_mul_contract_pow_card` (TauCeti/RingTheory/LaurentSeries/Cartier.lean).
- Addition 3:
  - `TauCeti.GroupScheme.surjective_qPowerFrobeniusCommGrpHom_comp_sub_id`
    (TauCeti/AlgebraicGeometry/GroupScheme/Lang/Surjective.lean:86);
  - `TauCeti.GroupScheme.etale_qPowerFrobeniusCommGrpHom_comp_sub_id` (Lang/Etale.lean:112);
  - `TauCeti.IsStrictlyHenselianLocalRing` (TauCeti/RingTheory/Henselian/Strict.lean:99);
  - `TauCeti.IsStrictlyHenselianLocalRing.existsUnique_algHom_comap_maximalIdeal_of_etale`
    (:141), the last step of its route.
- Addition 2:
  - `CategoryTheory.ShortComplex.baerSum` with
    `CategoryTheory.ShortComplex.ShortExact.extClass_baerSum`
    (TauCeti/Algebra/Homology/Ext/BaerSum.lean);
  - `TauCeti.CommHopfAlgCat.IsShortExact.regularVectorSection`
    (TauCeti/Algebra/AlgebraicGroup/VectorExtension/Section.lean:265);
  - `TauCeti.CommHopfAlgCat.IsShortExact.vectorFactorSet`
    (TauCeti/Algebra/AlgebraicGroup/Representation/PointsAction/VectorExtension.lean:129).

**The additions**, each searched in the libraries, the supplier's own text and all roadmaps
(report, §2):

- *Addition 1 (GaussManinAndKatzPCurvature §2.3).* §2.3 is stated for smooth morphisms of
  `𝔽_p`-schemes and for closed 1-forms. A ring with a unit `p`-basis need not be of finite type or
  Noetherian.
  - Cite for (i): PCurvature §1.4 and the Tau Ceti inverse Cartier operator.
  - Cite for (ii) at local `R`: PCurvature §2.3.
  - Cite the field and regular cases: KTheoryFiniteLocalFields §3.0 and CrystallineCohomology §CR.4.8.
  - The addition is the whole of (i)–(iii) over a ring with a unit `p`-basis: the Zariski-local
    form of (ii) and its global form when rank-one projectives are free.
- *Addition 2 (AbelianSchemesAndArithmeticModuli §A4.2).* No roadmap, Mathlib or Tau Ceti
  declaration has biextensions (ADL's Addition 7 plans them). Nothing builds `G_B` either.
  - Cite: the Baer sum and the vector-extension sections and factor sets above, for the route of
    (a) and the converse of (c).
  - The addition is the whole of (a)–(c).
- *Addition 3 (ReductiveGroupsPartII §RG2.3.7).* §RG2.3.7, ReductiveGroups §7a.2 and Tau Ceti have
  Lang's theorem only over finite fields and their algebraic closures. The Tau Ceti étaleness of
  `F∘ψ − id` is over a finite field.
  - The addition is the relative form: `R` strictly henselian, `G` smooth with connected closed
    fibre, `df = 0`; `Φ(x) = x·f(x)⁻¹` étale and onto `G(R)`.
  - Its case `G = 𝔾_a^n`, `f = L∘Fr` is SY/Lang.lean:25, the step (Cart) (5) uses.

## Consumers

Board targets that cite this part by filed `§N(x)`, named paragraph or addition:

- CrystalsAndSyntomicWindowsPartIII (#45403): §§1(c)–(e), 1(d), 1(e), "through §2(f)"; §4 in its
  boundary remark.
- CrystalsAndSyntomicWindowsPartIV (#45404): §§1(c)–(e); "§2, Dual numbers".
- CrystalsAndSyntomicWindowsPartVI (#45406):
  - §§1(e), 2(a), 2(e) and "§2, Lifting", "§2, Laurent examples";
  - §4 (5), (Cart), Addition 3 (its case `𝔾_a^n`); §5(e) (RV).
- AbelianDualityOnToriPartII (#45409):
  - §§1(e), 2, 2(a), (b), "Laurent examples" and (e) (seeds);
  - §4 (the Cartier class and the logarithmic Cartier sequence of `𝔾_m`);
  - §5(c) (pulses), §5(d), §5(e).
- FunctionFieldLeadingTermsPartIV (#45413): §§4, 5(d), (e), through the closed terms Syn.Cartier,
  PulseTheory and RestrictedV (prose).
- CrystalsAndSyntomicWindows Parts I, V and VII name this part only in the family's list of
  headlines.

Through these the family reaches DivisorClassesOnSurfacesOverFiniteFields §10.7 (prose there).

## Sources

- **OAI26lib** (certified, author page): OpenAI, the formal library of github.com/openai/math,
  folder lean/OAI, commit 25d68c0, Apache-2.0, machine-written and unrefereed, read as text.
  - All 54 files of the filed Source lines were read at that commit, and every filed line locator
    names the declaration the filing describes (report, §3).
  - The design should cite file and declaration names (unbackticked), as ADL does.
- **OAI26TCD** (certified, author page): OpenAI, *The Tate conjecture for divisors in positive
  characteristic*, preprint, December 19, 2026 edition, same repository and commit. Contacts only:
  - §13.2.1 (p. 64): the restricted Lie operation `x ↦ C·x^[p]` in a generic basis, citing Milne
    ADT III B.4–B.5;
  - §13.2.2 and Lemma 13.7 (pp. 64–65): the Poincaré biextension.
- **MilneADT** (certified, open repository, author-hosted; key shared with
  DivisorClassesOnSurfacesOverFiniteFieldsPartIII): Milne, *Arithmetic Duality Theorems*, 2nd ed.
  - Chapter III, Theorem 5.6 (p. 268), Lemma 5.8 (p. 269), Example 5.9 (p. 270): the nearest text to
    2.4.
  - Appendix B, Proposition B.4 and Corollary B.5 (pp. 314–315): the preprint's reference.
- **SGA3-VIIA** (certified, the re-edition editors' page, the class the board accepted for
  sga3-vi-a): Gabriel, SGA 3 Exposé VII_A, re-edition (Documents Mathématiques 7). Two sections, for
  the route of G2:
  - 4.3 (p. 471): `Ver(G/S)` for flat commutative `G`, through the multiplication on symmetric
    tensors;
  - 6.1 (p. 482): the `p`-Lie algebra structure of `Lie(G/S)`.
- The suppliers' own sources carry the cited tree theorems: Katz 1970/1972 for PCurvature and
  GaussManinAndKatzPCurvature; Milne's *Algebraic Groups* for §RG2.3.7; Mazur–Messing and Illusie
  for ASAM §A4.2.
- No text could not be read; `needs-references.toml` is not written.

## Risks

- **The family is on the board only.** Part I, ADL and ADL-II have no content PR and are not in
  ORDER.txt.
  - At the package stage, signed and bare citations of such names on *Needs* lines are refused by
    the section check. Cite them in prose, Scope and contracts, and per section in `### Dependencies`
    paragraphs, signed. Put tree owners on the *Needs* lines.
  - Part I's ids are not fixed yet. The design must read Part I's triage and keep its mapping.
- **Additions to roadmaps on main.**
  - Three planned additions; at the design stage they are `gaps` entries.
  - At the package stage the section check applies no addition. *Needs* lines then cite the home
    layer, for example "GaussManinAndKatzPCurvature Layer 2 (…)". The exact `§` ids stay in prose.
  - Addition 2 rests on ADL's Addition 7, itself a planned addition to the same roadmap (ASAM). The
    design must order the two units (Addition 7 after §A2.3, Addition 2 in §A4.2) and must not cite
    an id before it exists.
- **The `p`-map comparison (G2).**
  - The identification of the transport `p`-power with SGA 3's `p`-map is not in OAI26lib ("the
    Lean files of this part build no bracket and no restricted Lie algebra").
  - No text read states `Lie(Ver) = p`-map as one statement.
  - If the design cannot write route (i)–(ii) as T1, it must keep G2 as a stated target with its
    status and say why. It must not drop it silently.
- **Acceptance test.** The headlines are classes over the library's own objects: groups over
  `Spec k` as functors of points, tangent bases as natural isomorphisms, biextensions in frame
  coordinates. A `Suggested.lean` within the pins should state:
  - the units case of (Cart) (6)–(10) for a ring with a unit `p`-basis, defined simply through the
    `p`-monomial sum as in `TauCeti.sum_pow_mul_pMonomial_bijective`, with
    `TauCeti.IsStrictlyHenselianLocalRing`;
  - the vector-group case of Addition 3;
  - (Cart) and (RV) for Mathlib group objects `CommGrp (Over (Spec k))`, with points as morphisms
    and `dlog` as a difference of `R[ε]`-points, avoiding sorry'd data.

  The biextension statements (Pulse) need ADL's carriers, which do not exist at the pin. They may
  have to stay in prose until ADL and ASAM's Addition 7 land.
- **Size.** Five sections, three of them long (1.2, 2.3, 3.5 with ten laws), and three additions.
  It is large, but every foundation has a home: on main (PCurvature, ASAM, SSF, RG-II) or in the
  family's earlier targets.
- **Comparison with `E(A)`.** For a dual pair and the Poincaré class, `G_B` of Addition 2 and ASAM's
  `E(X)` are both vector extensions of `X` by `V(ω_(X^∨))`. 3.5(a)(ii) proves in effect that the
  universal map between them is an isomorphism. The filing claims no comparison. The design may
  record it as a remark at Addition 2's home, but should not make the filed statements depend on it.
