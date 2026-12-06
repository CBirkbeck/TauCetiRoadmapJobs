# Review of TannakianCategories (pull request #3922 at cf1cfca)

**Verdict:** needs changes

**Summary.** Needs changes, with three findings. First, two headline theorems of the README can be stated against Mathlib alone, but `Suggested.lean` leaves them out and its docstring calls them unstatable: Deligne's dimension criterion, and the fpqc-local isomorphism of two fiber functors over the same base. Second, §0.3 claims End(𝟙) = k for Rep_k of every fibred category. That is false for the empty FIB(C) of a non-Tannakian C. Third, §2.4 puts the ind-object that defines π(C) in Ind(C ⊗ C) instead of Ind(C). There are also four small corrections, two format notes and one question. Nothing is left for a human to decide.

## R01 (P2) — Deligne's dimension criterion and the fpqc-local isomorphism of fiber functors can be stated at the pins, but `Suggested.lean` omits both and its docstring says they cannot be stated

`Suggested.lean` is the acceptance test. As it stands it tests the finished roadmap only on Layer 1, and its module docstring (lines 27–39) tells implementers that nothing from Layers 2–5 can be written down. The README's summary names both theorems as headlines: "any two fiber functors are locally isomorphic for the fpqc topology" (lines 23–24, §2.3), and "`C` is Tannakian exactly when every object has a nonnegative integer dimension" (lines 27–28, §4.4). The docstring's stated obstacles are stacks, groupoid schemes, ind-objects, gerbes, super modules, Schur functors and `Ver_p`. Neither statement needs any of them. I wrote both in a test file whose only import is `import Mathlib`, using the standing hypotheses of MotivesAndAlgebraicCycles' `neutralTannakian_recognition`, which the Conventions adopt. Both elaborate, with `sorry` the only warning. Here is the criterion, (i) ⇔ (ii) of Deligne 1990, Théorème 7.1:

```lean
theorem tannakian_iff_dim_nat (k : Type u) [Field k] [CharZero k]
    (C : Type v) [Category.{u} C] [EssentiallySmall.{u} C] [Abelian C] [Linear k C]
    [MonoidalCategory C] [MonoidalPreadditive C] [MonoidalLinear k C]
    [SymmetricCategory C] [RigidCategory C]
    (hEnd : Function.Bijective (fun c : k => c • 𝟙 (𝟙_ C))) :
    (∃ (R : Type u) (_ : CommRing R) (_ : Algebra k R) (_ : Nontrivial R)
        (ω : C ⥤ ModuleCat.{u} R) (_ : ω.Braided) (_ : ω.Additive) (_ : ω.Linear k)
        (_ : ω.Faithful) (_ : PreservesFiniteLimits ω) (_ : PreservesFiniteColimits ω),
        ∀ X, Module.Finite R (ω.obj X) ∧ Module.Projective R (ω.obj X)) ↔
      ∀ X : C, ∃ n : ℕ, η_ X Xᘁ ≫ (β_ X Xᘁ).hom ≫ ε_ X Xᘁ = (n : k) • 𝟙 (𝟙_ C) := sorry
```

The local-isomorphism statement (Deligne 1990, 1.10(*) and 1.13(a)) takes two fiber functors `ω₁ ω₂ : C ⥤ ModuleCat.{u} R` over a nontrivial `R`, with the same instances as above. Its conclusion is `∃ (R' : Type u) (_ : CommRing R') (_ : Algebra R R') (_ : Module.FaithfullyFlat R R') (e : ω₁ ⋙ ModuleCat.extendScalars (algebraMap R R') ≅ ω₂ ⋙ ModuleCat.extendScalars (algebraMap R R')), NatTrans.IsMonoidal e.hom`. Mathlib makes `ModuleCat.extendScalars` monoidal in `Mathlib/Algebra/Category/ModuleCat/Monoidal/Adjunction.lean`. Both statements are true. For (i) ⇒ (ii), `k` embeds in every residue field of `R`, and the image of dim X there is the rank of ω(X). The rest is Deligne 7.1 and 1.13(a). Repair: add the two theorems. If condition (iii) (Λⁿ X = 0) is left out, say in the docstring what it lacks: the symmetric-group action on tensor powers.

## R02 (P2) — §0.3 claims End(𝟙) = k for Rep_k(𝒢) of every fibred category 𝒢, which fails for FIB(C) itself when C is not Tannakian

An implementer asked to prove this property cannot. The text (§0.3, lines 136–138) reads: "for a fibred category `𝒢` over `Aff_k`, `Rep_k(𝒢)` is the category of cartesian functors `𝒢 → PROJ` … with its rigid tensor structure and `End(𝟙) = k`." Take super vector spaces in characteristic zero, which is a tensor category over k (the §3.1 Check). It has no fiber functor over any nonzero R, because the odd line has dimension −1, and none over R = 0, because faithfulness fails there. So FIB(C) is empty, Rep_k(FIB(C)) has one object and one morphism, and End(𝟙) is the zero ring. If 𝒢 is the fibred category of Spec R itself, then Rep_k(𝒢) ≃ Proj_R and End(𝟙) = R. Deligne–Milne (p.32) assert End(𝟙) = k only for a gerbe 𝒢, where it follows from fpqc descent along a covering object. Repair: "…with its rigid tensor structure; when `𝒢` is a gerbe (for `FIB(C)`, when `C` is Tannakian, §3.2), `End(𝟙) = k`."

## R03 (P2) — §2.4 defines π(C) as Sp(Λ) with Λ an ind-object of C ⊗ C, which gives a scheme over C ⊗ C rather than a C-group

As written, §2.4 (lines 369–371, "the ind-object `Λ = Λ(id_C)` of `C ⊗ C` and the `C`-group `π(C) = Sp(Λ)`, an affine group scheme in `Ind(C)`") produces an object of the wrong category. Deligne 1990, 6.12 builds two different objects with the same letter. One is Λ_C(ω₁, ω₂) in Ind(C), for functors into C. The other, for identity functors, is an ind-object of C ⊗ C, and §2.2 uses that one for faithful flatness. In 8.4 and 8.12 (p.181), Deligne defines π(C) as Sp of Λ(Id_C) = Λ_C(Id_C, Id_C) in Ind(C). That is the object representing tensor automorphisms of X ↦ X ⊗ B, as the rest of the README sentence says. The representing property in the same sentence fixes the intended object, so the repair is local: "construct the ind-object `Λ(id_C)` of `C` (the coend of the identity functor; Deligne 1990, 6.12 and 8.4), equivalently `⊗` applied to the ind-object of `C ⊗ C` of §2.2". Deligne derives (8.13.1) from 4.7 and 8.2–8.4, which do not use C ⊗ C. So the *Needs* entry "the tensor product `C ⊗ C` of §2.2" may no longer be needed.

## C01 — `pointsMulEquivTensorAut` only repackages `fgPointTensorIsoHom_bijective`, yet the docstring lists it, not the theorem, as the §1.2 headline

The def is `MulEquiv.ofBijective` applied to the theorem (`Suggested.lean`, lines 73–77). It states nothing further, no other declaration uses it, and its inverse is chosen from the `sorry`'d proof. The module docstring (lines 18–21) presents it as the stated headline. Would it be clearer to name `fgPointTensorIsoHom_bijective` as the headline? The def can stay as packaging, or go, with README §1.2 then naming only the theorem.

## C02 — The locators of §1.3 prove only the cases R₀ = ℤ_p and R₀ = k, not the Noetherian, resolution-property form stated

Scholze–Weinstein, Theorem 19.5.1 is for a flat linear algebraic group over ℤ_p, with finite free representations and fppf torsors. Deligne–Milne, Theorem 3.2 is for a neutral category over a field. The statement of §1.3 (lines 218–229) is for a Noetherian R₀, a flat H with the resolution property, and fpqc torsors. The route the README gives is the argument of part 3 of Scholze–Weinstein's proof, and it does carry over. Say that the general form is this roadmap's extension of that argument, or cite a source at that generality.

## C03 — The duality clause of §0.1 restates a Tau Ceti theorem

"`ω(X^∨) ≅ ω(X)^∨` compatibly with evaluation and coevaluation" (line 95) holds for every monoidal functor. Tau Ceti has it as `CategoryTheory.Functor.mapExactPairing` (with `mapExactPairing_evaluation` and `mapExactPairing_coevaluation`) and `CategoryTheory.Functor.mapRightDualIso`, in `TauCeti/CategoryTheory/Monoidal/Rigid/Functor.lean`. Cite them instead of restating the clause.

## C04 — The description's supplier list omits two suppliers named in the supplier contracts

The description names MotivesAndAlgebraicCycles Layer 6, AlgebraicModuliForArithmeticGeometry Layer 4, SchemeAndStackFoundations Layer 1, NonsymmetricTannakaReconstruction and QuantumGroupsAtRootsOfUnity. The head also consumes PivotalSpherical (trace and dimension, §4.4) and HopfologicalAlgebra §7.3 (super vector spaces, §4.4). It further uses MotivesAndAlgebraicCycles §§3.5–3.6, AlgebraicModuliForArithmeticGeometry §3.1 and SchemeAndStackFoundations §2.3. Suggested addition after "tangent-space libraries": "PivotalSpherical (trace and dimension) and HopfologicalAlgebra §7.3 (super vector spaces);".

## N01 — Sections 1.4, 4.2, 5.1, 5.2 and 5.3 carry no source locator.

## N02 — The `H²` classification of banded gerbes is cited as "of Layer 4" in §3.3 and in the AlgebraicModuliForArithmeticGeometry contract; its section is §4.20.

## Questions for the author

- §4.1 states, apparently for every tensor category C over k, that `C_(k')` is a tensor category over k' for each finite extension k'/k. §4.4 relies on this for a C not yet known to be Tannakian, when it passes to k̄. Deligne–Milne 3.11 proves it only in the presence of a fiber functor. For separable k', a separability idempotent gives exactness of the tensor product and rigidity directly. Is the claim meant for inseparable k' and non-Tannakian C as well? Deligne 1990 §5 assumes k perfect, and Coulembier–Etingof–Ostrik §2.4 call the imperfect case of the tensor product of categories open. If not, would you restrict §4.1's first claim to separable k' or to Tannakian C? I could not settle the inseparable case from the texts I read.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 0.1 fiber functors, rank = dim X | Vect_fd(k) over R = 0; super line; char p | Mod_0 functor exact, not faithful; odd line symmetry −1 vs +1 in Mod_R; rank n, dim X = n mod p | Checks true | C03 |
| 0.3 FIB(C), Rep_k(𝒢) | 𝒢 empty (FIB(sVec), char 0); 𝒢 = Spec R; TORS(G); final stack | End(𝟙): 0; R; k; final stack gives Proj_k = Vect_fd(k) | False for the first two | R02 |
| 1.2 `fgPointTensorIsoHom_bijective` | μ_p over ℤ, A = 𝔽_p[ε]; H = R₀; R = 0 | G(A) = {1+aε}, p elements; weight n acts by 1+naε; trivial = trivial; singleton = singleton | True; no one-tactic proof | none |
| 1.2 `pointsMulEquivTensorAut` | read body | MulEquiv.ofBijective of the theorem; invFun = surjInv of the sorry'd proof | Packaging only | C01 |
| 1.3 torsor dictionary | GL_n; μ₂, Kummer x² = u | frame torsor ↔ module; χ-part R·x invertible; trivial ⇔ u square | Checks true; locators special cases | C02 |
| 1.4 `exists_tensorAutDualNumberKerMulEquivDerivation` | 𝔾_m; μ_p in char p; d₁+d₂ | ker = 1+Bε ≅ B; Lie(μ_p) = k, G(k) = 1; g_{d₁+d₂} = g_{d₁}*g_{d₂} by counit law | True | none |
| 1.4 bracket | right comodule action of d | D_{d₁}D_{d₂} = D_{d₁*d₂}; Tau Ceti bracket = d₁*d₂ − d₂*d₁ | Commutator matches, not anti | none |
| 2.2 Deligne's theorem | Vect, ω = −⊗B; S = Spec k; Rep_k(G) | L = B⊗B; G_ω; L = O(G)⊗B⊗B | Checks true; Deligne 1.12 matches | none |
| 2.3 local iso | Rep_ℚ(μ₂), ℚ(√2)-twist | Isom = Spec ℚ(√2): no ℚ-point, has ℚ(√2)-point | True | R01 (Lean) |
| 2.4 π(C) | Deligne 6.12, 8.4, 8.12; Rep(G); Vect; sVec | Λ_C(Id) ∈ Ind(C) vs Λ(Id,Id) ∈ Ind(C⊗C); G by conjugation; 1; μ₂ (8.14) | README carrier wrong | R03 |
| 3.1 Tannakian | Vect_fd(k') over k; sVec char 0 | End(𝟙) = k' ≠ k; dim odd line = −1 | Checks true | none |
| 3.3 Rep of gerbes | TORS(1); Saavedra example (DM 3.15) | Rep = Vect_fd(k); Saavedra's definition omits End(𝟙) = k, so the example applies | True | N02 |
| 3.4 algebraic | Rep(𝔾_m); profinite ℤ̂ | weight-one generator; ℤ̂ not finite type, union of Rep(ℤ/n) | True; DM 3.10, Appendix p.70 | none |
| 4.2 ff descent | R = R₀×R₀; k' purely inseparable | descent datum = iso M₁ ≅ M₂; k'⊗k' = k'[x]/(x−a^{1/p})^p local | True | N01 |
| 4.3 Galois descent | Rep_{k'}(𝔾_m) with cocycle c; Vect_fd(k') | weight one: modules over a CSA of class ±[c], neutral ⇔ [c] = 0; Aut^⊗(id) = 1 | True; DM 3.13 | none |
| 4.4 char 0 | odd line L; Rep(G) dim d; Λⁿ(M₀⊕M₁) | dim −1; antisymmetrizer acts by n!; Sym²L = 0; Λ^{d+1} = 0; Symⁿ M₁ summand | Checks and route true | Q1 |
| 4.4 char p | p = 2, 3; Ver_{pⁿ} | Ver₂ = Vec, Ver₃ = sVec (CEO Def 3.2); not Frobenius exact for n ≥ 2 (Rem 1.3) | True; Thm 5.3 arbitrary k | none |
| 5.2 lifts | μ_p over 𝔽_p[ε]; GL_n | A^×/(A^×)^p = 1+𝔽_pε ≅ 𝔽_p, μ_p(𝔽_p) = 1; smooth: lift by formal smoothness | Checks true | N01 |
| 5.3 deformations | μ_p lifts; trivial lift | commutative: inner twist trivial, Aut(η) = μ_{p,𝔽_p[ε]}; constant | True | N01 |
| Headline: dimension criterion | test file, Mathlib only | elaborates; (i)⇒(ii): k embeds in κ(p), rank = dim X | Statable, absent | R01 |
| Headline: fpqc-local iso | test file, Mathlib only | elaborates with `extendScalars` monoidal and `Module.FaithfullyFlat` | Statable, absent | R01 |
| Headline: FIB(C) affine gerbe, C ≃ Rep | IsGerbe at pins? | no gerbe predicate in Mathlib or Tau Ceti | Not statable, docstring right | none |

- Source locators checked against the text: 56 (Deligne–Milne 17, Deligne 1990 14, Deligne 2002 8, Coulembier–Etingof–Ostrik 10, Serre 6, Scholze–Weinstein 1). §§1.4, 4.2, 5.1–5.3 have no locator.
- Library declarations opened at the pins: 17. Tau Ceti: `fgPointTensorIso`, `fgPointTensorIsoHom`, `fgPointTensorIsoEquiv`, `fgPointTensorIsoHom_injective`, `tensorAutMapValueHom`, `Bialgebra.CounitAlgebra`, `algEquivSelf`, `tangentKer`, `derivationMulEquivTangentKer`, the Lie bracket, `FGComoduleCat`, `mapExactPairing`, `mapRightDualIso`. Mathlib: `Scheme.fpqcTopology`, `comonadicExtendScalars`, `extendScalars` monoidal instance, `ModuleCat.linearOverField`. The pinned Tau Ceti has no ring-level bijectivity.
- Cross-roadmap citations resolved: 33. MotivesAndAlgebraicCycles §§3.5, 3.6, 6.1–6.3, 6.8 and `neutralTannakian_recognition`; AlgebraicModuliForArithmeticGeometry §§3.1, 4.1, 4.2, 4.6, 4.9, 4.12, 4.20; SchemeAndStackFoundations §§1.1, 1.14–1.16, 1.24, 1.25, 2.3; PivotalSpherical Layers 1, 2, 7; HopfologicalAlgebra §7.3; RelativeFarguesFontaine §7.0; VectorBundlesAndIsocrystals Layer 6; ReductiveGroups Layers 0, 1, 3. At their heads: NonsymmetricTannakaReconstruction Conventions, §§1.0, 2.0; QuantumGroupsAtRootsOfUnity §9.2.
- Automatic checks: all passed on the worker's run. My rerun against the default merge order also passed everything except merge-order placement, which the candidate order resolves (the roadmap is listed after its suppliers). Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: only the two `sorry` warnings. `#check @` of the three declarations matches the README's generality; no section binder is lost. The one-tactic probe (`simp`, `rfl`, `constructor <;> simp`, an anonymous-constructor attempt) closes nothing.
- Dependency check: `depcheck: 51 roadmaps, 253 edges, 0 problem(s)`.

Downstream use: Deligne's reconstruction theorem (README summary, §2.2), 8 clauses: tensor category → Conventions (Mathlib classes); fiber functor over Spec B ≠ ∅ → §0.1; groupoid functor Aut^⊗_k(ω) → §0.2; representability → NonsymmetricTannakaReconstruction §2.0 (commutative base); faithful flatness over S×S for any k → §2.2 route (C⊗C, Deligne §§4–6); Rep(S : G) → §2.1; equivalence → NonsymmetricTannakaReconstruction §§1.0, 2.0 with §2.1; converse (iii) → §2.2 route via the universal property in NonsymmetricTannakaReconstruction §1.0.

Downstream use: FIB(C) is an affine gerbe and C ≃ Rep_k(FIB(C)) (summary, §3.2), 6 clauses: fpqc stack FIB(C) → §0.3; gerbe predicate → AlgebraicModuliForArithmeticGeometry §4.1 `IsGerbe`; local nonemptiness → §3.1; local isomorphism → §2.3; affine automorphism groups → §§2.2–2.3; Rep_k(𝒢) with End(𝟙) = k → §0.3 (true for gerbes only, R02).

Downstream use: Deligne's dimension criterion (summary, §4.4), 7 clauses: char 0 → hypothesis; Tannakian → §3.1; dim X → Tau Ceti `TauCeti.quantumDim` with `TauCeti.symmetricPivotalCategory` (PivotalSpherical Layers 1–2, 7); Λⁿ → §4.4; super fiber functor for (iii)⇒(i) → Deligne 2002 Proposition 2.1 through §4.4 and §4.1 (Q1); super modules → §4.4 extending HopfologicalAlgebra §7.3; (i)⇒(ii) → §0.1. In Lean: statable and absent (R01).

Overlap check: read NonsymmetricTannakaReconstruction, QuantumGroupsAtRootsOfUnity, MotivesAndAlgebraicCycles, StackPointsAndResidualGerbes, FunctorOfPoints and OcneanuRigidity. Shared objects and their owners: coend Hopf-algebroid reconstruction over a base, with representability and commutativity for braided ω, is owned by NonsymmetricTannakaReconstruction §§1.0, 2.0 and cited here. `Ver_p` is owned by QuantumGroupsAtRootsOfUnity §9.2 and cited. Neutral reconstruction, finite type and neutral torsors are owned by MotivesAndAlgebraicCycles §§6.1–6.3, 6.8 and cited. The O_E torsor dictionary is owned by RelativeFarguesFontaine §7.0, an instance of §1.3. Deligne's criterion is used in MotivesAndAlgebraicCycles §3.5 but not owned there, so this roadmap owns it. Nothing else is shared.

Source independence: 66 passages compared with 6 sources (the 56 verified locators and 10 prose passages from §§0.3, 1.3, 2.2, 3.3, 3.4, 4.1, 4.3, 4.4 and a `Suggested.lean` docstring). The longest shared prose run is "is algebraic if and only if it has a tensor generator" (9 words, Deligne–Milne 3.10), which the mathematics forces. Largest share: Deligne–Milne, 16 of 55 source mentions, with Deligne 1990 at 15. Contents compared with Deligne–Milne §3 and Deligne 1990 §§1–8: independent. Layers 1, 2 and 5 and §§4.2 and 4.4 have no Deligne–Milne counterpart, and the Layer 3 → Layer 4 order is forced by the *Needs* lines of §4.1 (§§3.2–3.3) and §4.3 (§3.2).

Research link: §4.4 states the Coulembier–Etingof–Ostrik theorems (Ann. of Math. 2023) and Deligne's 2002 moderate-growth theorem, both current research on symmetric tensor categories. Layer 2 is Deligne's 1990 reconstruction over a base, which non-neutral motives and fundamental groups use. This rests on the README's §4.4 and the Introduction of Coulembier–Etingof–Ostrik.

## Not verifiable

- Saavedra Rivano 1972 (LNM 265): not read; cited only as Deligne–Milne 3.13–3.14 cite it, and those citations were checked in Deligne–Milne.
- Bruguières 1994 and Broshi 2013: not read; the README cites them through NonsymmetricTannakaReconstruction §2.0 and Scholze–Weinstein's attribution.
- Hai 2008: text fetched from arXiv, but its locators (in §2.1 and the supplier contract) are outside the sample and were not checked.
- Deligne 1990 is an image-only scan read through OCR. Some formulas in 1.11–1.13 and 6.12 are garbled, so hypotheses and conclusions were checked but not indices.

## Source issues

- **Misprint** in Deligne2002 at proof of Proposition 4.5, p.24 (IAS text): the source says the ideal generated by the odd part of R is nilpotent; it should say nil (each element nilpotent), since with infinitely many odd generators it need not be nilpotent; affects nothing.

## For the human reviewers

- none
