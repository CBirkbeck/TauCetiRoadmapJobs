# Review of FiniteTwoTransitiveGroups (pull request #3297 at feb8179)

**Verdict:** needs changes

**Summary.** The mathematics holds up under computation: every explicit matrix, group order, orbit size and identity I tested in §§2.4, 3.3, 3.5, 3.6 and 4.2–4.5 is correct, including the Ree norm argument and rank-one relation. There are two blocking findings, both about the Ree groups. §3.5 plans the root groups, Bruhat decomposition, generation, perfectness and simplicity of ²G₂(q) a second time, on its own matrix model, although CFSGBasicProperties §5.1 owns them, and no roadmap owns the isomorphism between the two models. And the 2-transitive action of `reeGroup m` can be stated at the pins but is missing from `Suggested.lean`. There are four small corrections and two format notes, none blocking; the human reviewers have one scope question and two source-access questions.

## R01 (P2) — §3.5 plans ²G₂(q) a second time, and no roadmap owns the isomorphism with the classification index's Ree group

This matters for two reasons. The simplicity of ²G₂(3^(2m+1)) ends up with two owners and two proofs. And the `ree` row becomes the only Lie-type row of the §5.1 table whose socle is not the group of the classification index, so a consumer who meets ²G₂(q) through `TauCeti.CFSGIndex` cannot reach this row.

CFSGBasicProperties §5.1 (its README on main, lines 762–776) covers `reeG2 m` for m ≥ 1. On the designated carrier it builds the twisted root groups, the opposite groups, the Weyl representatives and the Bruhat cells, and it proves generation, the commutator relations, perfectness and `IsSimpleGroup d.Group`. CFSGStatement (README line 264) names that carrier: the 7-dimensional short-root model over 𝔽₃. That is the representation in which Kemper–Lübeck–Magaard compute the matrices x(t, u, v), h(λ) and r of §3.5 (KemperLuebeckMagaard2001 lines 29–39 and 207–229). §3.5 (README lines 699–787) proves all of these facts again on `reeGroup m`. Scope (lines 1342–1346) keeps "their order, action and simplicity" here and says the identification "is not a target here", and `Suggested.lean` line 257 states `isSimpleGroup_reeGroup` again.

The smallest change is to treat the Ree row as the Suzuki row is treated:
- take the socle `CFSGIndex.Group (.lie ⟨.reeG2 m, hv⟩)`;
- cite CFSGBasicProperties §5.1 for its root groups, Bruhat decomposition and simplicity;
- build only the action on the cosets of its Borel subgroup here, by §1.1, with its degree and the failure of 3-transitivity.

If the explicit matrices stay as the working model, which is reasonable for the action, add a target identifying `reeGroup m` with the index group (the kind of comparison CFSGBasicProperties §2.6 describes). That target can be owned here or declared as a gap on CFSGBasicProperties §5.1. Simplicity then follows through it, and the second proof can go.

## R02 (P2) — The 2-transitive action of `reeGroup m` is statable at the pins and missing from `Suggested.lean`

The first headline says every group on the list is "proved 2-transitive of the stated degree". The file tests that headline only on the PSL, Suzuki and three Mathieu rows. For the family this roadmap builds itself, the file states the group law, the norm, the order and simplicity, but not the action. The docstring (lines 29–31) calls the action "a README target" without naming any missing carrier.

The statement below uses only the file's own definitions and Mathlib's action on `ℙ K V` of a group acting linearly (`Mathlib/LinearAlgebra/Projectivization/Action.lean` line 44). It elaborates at the pins in a scratch copy of the file. It is true for every m, including m = 0, where `reeGroup 0` (order 1512, computed) is PΓL₂(8) on 28 points.

```lean
theorem isMultiplyPretransitive_two_reeGroup (m : ℕ) :
    let K := GaloisField 3 (2 * m + 1)
    let e : Fin 7 → K := Pi.single 0 1
    let pt : Projectivization K (Fin 7 → K) := Projectivization.mk K e (by simp [e])
    IsMultiplyPretransitive (reeGroup m) (MulAction.orbit (reeGroup m) pt) 2 ∧
      Nat.card (MulAction.orbit (reeGroup m) pt) = (3 ^ (2 * m + 1)) ^ 3 + 1 ∧
      ¬ IsMultiplyPretransitive (reeGroup m) (MulAction.orbit (reeGroup m) pt) 3 := sorry
```

The smallest change is to add this statement. If R01 is repaired by moving the row to the index group, name the Ree action in the docstring as not statable instead, because the Borel subgroup of the index group is not at the pins. As far as I can see, several other rows' actions would also be statable:
- the unitary action on isotropic points (§3.3) and the symplectic action on Ω± (§3.6), each with one short definition with a real body;
- A₇ on 15 points, M11 on 12, PSL₂(11) on 11 and the group of order 1512 on 28, from data the README already writes down.

I elaborated only the Ree statement. State these rows, or name each in the docstring with what it lacks.

## C01 — Most targets carry no source locator

Sections 1.1–1.3, 2.1–2.3, 2.5, 3.1, 3.2, 3.4, 4.1, 4.3, 4.5, 4.6, 5.2, 5.4 and 5.5 give hypotheses and proof routes but no locator. A reader therefore cannot check the classical facts against a text: sharply k-transitive groups, ΓL(V) and the normalizer of SL(V), the transitivity of the Mathieu groups, the stabilizer data of Co3. Add one locator per section, either to a book the roadmap already cites (Dixon–Mortimer, Cameron's *Permutation Groups*, Huppert–Blackburn III) or, for the sporadic actions, to the ATLAS page of the representation.

## C02 — `range_linearToInt_le_semilinearGroup` holds by unfolding the definitions

The theorem (`Suggested.lean` line 140) closes with `rintro _ ⟨g, rfl⟩; exact ⟨RingEquiv.refl K, fun c v => g.map_smul c v⟩`, which I elaborated at the pins. It asks an implementer for nothing, and the next theorem, `specialLinearInt_le_semilinearGroup`, covers its content. Mark it as a sanity check in its docstring, or move it to the README as a Check.

## C03 — §1.1 lists a Tau Ceti theorem among the things to prove

The sentence at line 139 ("the orbits of `stabilizer G a` on `Ω` correspond to the double cosets") is listed under "prove". Tau Ceti already has it: `TauCeti.orbitRel_smul_iff_mem_doubleCoset_stabilizer` and `TauCeti.mem_doubleCoset_iff_mk_mem_orbit` (`TauCeti/GroupTheory/DoubleCoset/Orbits.lean` lines 204 and 100), and the section's Needs line already cites both. Write it as "by Tau Ceti's …" rather than as a target.

## C04 — The description lists only three of the seven supplier roadmaps

The description names PrimitiveGroupSocles, SporadicOrders and CFSGBasicProperties. The README also consumes four more:
- CFSGStatement (the index and its groups);
- FiniteGroupInvariants §0.7;
- PotentialAutomorphyDworkMotivesPartII §§0.5 and 0.7;
- QuadraticFormInvariantsPartII §0.3.

Add them to the sentence that lists what the roadmap takes from other roadmaps.

## N01 — Code-font names and declarations do not match

`AlmostSimpleStatement`, `TwoTransitiveStatement` and `r.Point` are written in code font but are not declared; the docstring explains why. Conversely, `linearToInt`, `specialLinearInt`, `isometryInt`, `reeRoot`, `reeTorus` and `reeWeyl` are declared but never named in the README. Write the first three in prose or mark them as proposed names, and name the others where §§2.1, 3.5 and 5.3 define them.

## N02 — An unneeded `[Finite K]` hypothesis

`not_isMultiplyPretransitive_three_projectiveSpecialLinearGroup` (line 189) carries `[Finite K]`, which its statement does not need: PSL preserves collinearity over any field. Dropping it, together with the finiteness assumption of §3.2 for this item, would match the generality of Mathlib's action.

## Questions for the author

- §5.3 (line 1115) cites "Hering 1974, type IV" for the normality of the quaternion and extraspecial subgroups in classes B1 and B2, but the description says Hering's 1974 paper was not consulted. Was that locator read? I could not open Hering 1974 or Liebeck–Praeger–Saxl legally.
- The References entry for Cameron's *Permutation Groups* says that Table 7.3 omits the case SL₂(5) ⊴ H at 3⁴. Was this checked against the printed table, and is a correction known? I could not read the book legally.

## Verified sound

| Statement | Instances tried | README side | Computed side | Result |
| --- | --- | --- | --- | --- |
| 1.2 sharp transitivity and the Lean iff | A₅ (k = 3), S₄ (k = 3, 4), M11, M12 | A_n sharply (n−2)-transitive; bound k + 2 ≤ n | 60 = 5·4·3; S₄ has 24 = 4·3·2 = 4·3·2·1, so the bound is needed; 7920 = 11·10·9·8; 95040 = 12·7920 | holds |
| 2.1 ΓL(V) and the normalizer of SL(V) | 𝔽₄ and 𝔽₉ as lines; V = 0 | orders 6 and 16; σ not unique for V = 0 | 3·2 = 6 = \|GL₂(2)\|; 8·2 = 16, index 3 in 48; 1 + cEᵢⱼ ∈ SL gives the ℤ-span M_n(K) | holds |
| 2.2 ΓL₁ checks | 𝔽₉, 𝔽₂₅, Frobenius of 𝔽₄ | Q8 regular in ΓL₁(9); transitive subgroups of orders 24, 24, 48 | ⟨ζ², ζφ⟩ fixed-point-free; the three index-2 subgroups: ⟨ζ⟩ and ⟨ζ², ζφ⟩ regular, ⟨ζ², φ⟩ fixes 1 | holds |
| 2.3 stabilizer orders | SL₂(𝔽₃), Sp₄(𝔽₂), SL₁ | 3 and 48; SL₁ not transitive | 24/8 = 3; 720/15 = 48; SL₁ is trivial | holds |
| 2.4 quaternion normalizers | p = 3, 5, 7, 11, 23 and 13 | order 24(p−1), transitive; for p = 13 orbits 72 and 96 | orders 48, 96, 144, 240, 528, all transitive; p = 13: 288, orbits 72 + 96 for columns and rows | holds |
| 2.4 SL₂(5) data | q = 11, 19, 29, 59; q = 31 | A² = B³ = (AB)⁵ = −1; \|S\| = 120; \|SZ\| = 60(q−1), transitive; q = 31: 1800, orbits 360/600 | all relations hold; 120; 600, 1080, 1680, 3480, transitive; graph with SL₂(5) has order 120; q = 31: 1800, 360 + 600 | holds |
| 2.4 the 𝔽₉ model and the extraspecial group R | J, A, B, Z; Q ⊗ D | S has orbits 40, 40; ⟨S, Z⟩ of order 480, transitive; \|N\| = 3840, N/R ≅ S₅ | orbits 40 + 40 for columns and rows; 480, transitive; \|R\| = 32, \|Z(R)\| = \|R′\| = 2, 11 involutions; \|N\| = 3840 with image of order 120 on five R-orbits of 16 | holds |
| 2.4 A₇, A₆, SL₂(13), PSU₃(3) | the stated generators and images | element orders 7,3 / 5,3 / 26,26 / 8,4,8; groups 2520, 360, 2184, 6048 | same orders and groups; every graph has the group's order; A₇ 2-transitive on 15; A₆ orbits 90 + 120 on ordered pairs | holds |
| 2.4 the seven regular groups | 5², 7², 11² (twice), 23², 29², 59² | each regular on the p² − 1 nonzero vectors | orders 24, 48, 120, 120, 528, 840, 3480, one orbit each | holds |
| 2.5 2⁶ with a normal U₃(3) | an element of order 31 | 31 does not divide 12096, so N fixes a vector | 12096 = 2⁶·3³·7; an order-31 element of GL₆(2) has a 1-dimensional fixed space | holds |
| 3.2 PSL checks | PSL₃(2), PΓL₂(9), q = 8 | two-point stabilizer of order 4, orbits 1 and 4; 1440; (q−1)e < (q−1)(q−2) | 168/42 = 4; 5040 does not divide 1440; 3 < 6 | holds |
| 3.3 SU₃(q) | q = 2, 3, 4 | orders 72, 6048, 62400; at q = 4, orbits 3, 15, 15, 15, 15 | 216/3 = 72; 27·8·28 = 6048; 64·15·65 = 62400; a⁵ gives the orbit of 3, β-orbits are 4 × 15; generation and n(α) uniqueness by hand | holds |
| 3.4 Sz(q) | m = 0, 1 | 29120 and 9 orbits of 7; Sz(2) of order 20 | 64·65·7 = 29120; 63/7 = 9; 4·5·1 = 20 | holds |
| 3.5 Ree identities | q = 3, 27 (the norm also at 243) | group law, inverse, torus, r² = 1, r h r = h(λ⁻¹), rank-one relation | all hold; N vanishes only at 0 and takes 2, 26, 242 values; σ-steps of the norm proof checked symbolically | holds |
| 3.5 order at m = 0 | `reeGroup 0` | 1512, derived subgroup 504 | enumeration: 1512 and 504 | holds |
| 3.6 Sp₂ₘ(2) on quadratic forms | m = 2, 3, 4 | sizes of Ω±; suborbits 2^(2m−2) and 2^(2m−2) + ε2^(m−1) − 2 | 10/6, 36/28, 136/120; suborbits 4,4; 16,18 / 10,16; 64,70 / 54,64; transvection rule holds | holds |
| 4.1 Mathieu stabilizers | M11, M12, M24 | orders 8, 8, 48 | 7920/990, 95040/11880, 244823040/5100480 | holds |
| 4.2 M11 on 12 points | ATLAS M11G1-p12B0 | a′ of order 2 with 4 fixed points, b′ of order 4 fixed-point-free, a′b′ of order 11; three-point stabilizer of order 6, orbits 3 and 6 | identical values, including a′0 = 5, b′0 = 5, b′⁻¹0 = 3; graph of order 7920; 3-transitive, two orbits on 4-tuples | holds |
| 4.4 HS on 176 points | ATLAS HSG1-p176bB0, p100B0 | order 44352000; stabilizer 252000, transitive on 100; two-point orbits 12, 72, 90 | Schreier–Sims: 44352000 on 176 and on 276; stabilizer transitive on 100; orbits 12, 72, 90; a′0 = 1, b′0 = 2, b′⁻¹0 = 18 | holds |
| 4.5 Co3 on 276 points | ATLAS Co3G1-p276B0 | stabilizers 1796256000 and 6531840; orbits 112 and 162 | 495766656000; point stabilizer transitive on 275; 6531840 with orbits 112 + 162 | holds |
| 5.1 table and socles | degrees 12 and 28; psl 2 4; validity of the indices | four rows of degree 12; largest k = 5 at (2, 4) | psl 2 11, m11_12, m12, alternating 12; PΓL₂(4) = S₅; Tau Ceti requires q ≥ 3 for both G₂ and ²A₂ | holds |
| 5.3 IsHeringClass and AffineStatement | V = 0; 𝔽₃²; sign of 2^{1+4}; 2⁴ with A₆ | no class holds at V = 0; R of minus type | at V = 0: finrank 0 and card 1; Q ⊗ D has 11 involutions (minus type), Out = S₅ | holds |
| 5.2, 5.4 statements | \|Ω\| ≤ 1; infinite Ω; V ⋊ H | a regular normal subgroup is excluded | T simple forces \|Ω\| ≥ 2; a finite G is not transitive on an infinite Ω; T ∩ V = 1 forces V ≤ C(T) | holds |
| 5.5 consequences | S₃ on 3; rows with largest k ≥ 4 | the bound of four points is needed | alternating, psl 2 4, m11, m12, m23, m24; S₃ is 3-transitive with \|V\| = 3 | holds |
| Headline 1 in Lean (R02) | the Ree action | absent from `Suggested.lean` | the statement elaborates with the file's own definitions | R02 |
| Ree ownership (R01) | CFSGBasicProperties §5.1; CFSGStatement line 264 | Ree simplicity owned here | §5.1 owns `reeG2 m` simplicity on the 7-dimensional short-root carrier | R01 |
| `range_linearToInt_le_semilinearGroup` (C02) | one-tactic probe | a target | closes by `rintro`/`exact` | C02 |

- Source locators checked against the text: 8. KemperLuebeckMagaard2001 pp. 1–5 (matrices, law, torus, n); Tits1960 §5, Théorème 6, p. 76; GAP `grp/ree.gi`; ATLAS files of M11 on 11 and 12 points, HS on 100 and 176, and Co3 on 276.
- Library declarations opened at the pin: 23. Mathlib: Projectivization/Action.lean 44, 178, 219; Cardinality.lean 100; Algebra/Group/End.lean 755 (AddAut is additive). Tau Ceti: Suzuki/Simple.lean 84, 148, 173; Suzuki/Generated.lean 270, 339, 349; Symplectic Transitivity.lean 75, Iwasawa.lean 120, Perfect.lean 229; SymplecticBasis.lean 357; PSL/Simple.lean 127, 142; LineHyperplane.lean 201; DoubleCoset/Orbits.lean 100, 204; FrobeniusGroup/Basic.lean 248; TrivialIntersection.lean 115; CFSG/Index.lean 128–182; HigmanSims/Basic.lean 49–99.
- Cross-roadmap citations resolved: 14, all present. PrimitiveGroupSocles §§1.3, 1.4, 2.1, 3.1–3.3, 5.1, 5.2 (at its open head); SporadicOrders Layers 0 and 1; CFSGBasicProperties T2, T3 (§5.1), P1, §8.1; CFSGStatement; FiniteGroupInvariants §0.7; PotentialAutomorphyDworkMotivesPartII §§0.5, 0.7; QuadraticFormInvariantsPartII §0.3; PolynomialGaloisGroupsPartIII Layer 1.
- Automatic checks: all passed. Dependency check output: `depcheck: 45 roadmaps, 389 edges, 0 problem(s)`; no change outside the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives 29 `sorry` warnings and no error. I compared the elaborated types of all 43 declarations with the README: no binder lost and no change needed.
- Probes in a scratch copy: PSL 2-transitivity is not an instance (it needs a short transfer from SL); the Ree action statement elaborates; `range_linearToInt…` closes in two tactics.
- Computations: plain Python, by enumeration and by Schreier–Sims (deterministic, with negative controls), for §§2.4, 3.5, 3.6, 4.2, 4.4 and 4.5.

Overlap check: read PrimitiveGroupSocles, LocalFiniteGroupTheory, CFSGBasicProperties, CFSGStatement, SporadicOrders. Shared objects and owners: Burnside's theorem and affine groups (PrimitiveGroupSocles, cited); the sporadic models (SporadicOrders, cited); the classification index (CFSGStatement, cited); the simplicity of ²G₂(q) and its root-group calculus (CFSGBasicProperties §5.1, also planned here, R01). Ownership against the open roadmaps outside the listed checkouts was not checked.

Source independence: 6 passages compared with 4 sources (KemperLuebeckMagaard2001 ×3, Tits1960, GAP `ree.gi`, the ATLAS M11 page); no wording shared beyond formulas and names. Largest share: DixonMortimer1996, 3 of 14 in-text locators. Its contents could not be compared: neither its text nor its table of contents is legally readable.

Research link: the propositions of Layer 5 state the classification of finite 2-transitive groups (Hering 1974/1985; Curtis–Kantor–Seitz 1976; Cameron 1981; Liebeck 1987, Appendix 1), which Liebeck uses for the affine rank-3 groups. This rests on the README's References and Scope.

## Not verifiable

- DixonMortimer1996 (Springer, paywalled): the locators in §§2.4, 3.3 and 3.6. I checked the statements by computation instead.
- Cameron 1981 (Bull. LMS; the DOI page returned 403) and Cameron, *Permutation Groups* (CUP): the provenance of the §5.1 table and the Table 7.3 remark.
- Liebeck 1987 (Proc. LMS; the DOI page returned 403): the classes and tables of §5.3.
- Huppert–Blackburn III, Hering 1974 and 1985, Liebeck–Praeger–Saxl 2010, Kantor 1985: no legal copy found.
- Curtis–Kantor–Seitz 1976: the AMS host is in no licence class of the sources service.

## Source issues

- none

## For the human reviewers

- Not tested: DixonMortimer1996 has the largest share of locators (3 of 14), and neither its text nor its table of contents could be read, so the wording and arrangement checks were not run against it.
- Not tested: the §5.1 table cites Cameron 1981 §5 and *Permutation Groups* Table 7.4, and the §5.3 classes cite Liebeck 1987, Appendix 1, Tables 10–11. None could be read, so reuse of those tables was not checked.
- Licence: README §3.5 and `Suggested.lean` lines 200–232 reproduce the matrix entries of Kemper–Lübeck–Magaard. These are defining formulas, cited, and the same entries appear in GAP's GPL-licensed `grp/ree.gi`.
- Licence: README "Existing formalizations" names finite-simple-groups-lean and AxiomMath/CFSG. `Suggested.lean` was not compared with either.
- Scope: completeness of the classification enters only as hypotheses (`AffineStatement`, `AlmostSimpleStatement`); deriving them from `TauCeti.ClassificationStatement` is excluded (README lines 1307–1314). The author asks whether to plan it as further roadmaps.
