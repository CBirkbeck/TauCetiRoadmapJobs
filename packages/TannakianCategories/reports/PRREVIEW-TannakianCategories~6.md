# Review of TannakianCategories (pull request #3922 at e68409f)

**Verdict:** needs changes

**Summary.** Needs changes, with one finding. As §0.3 defines it, `FIB(C)` has an empty fibre over the zero ring, so it is not a stack for the fpqc topology in the sense of Mathlib's `Pseudofunctor.IsStack`, and the gerbe statement of §3.2 inherits the defect; one clause in the definition of a fiber functor repairs it. The three findings and four small corrections of the previous review are all repaired at this head. There are four new small corrections and two format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — With fiber functors required to be faithful over every `R`, the fibre of `FIB(C)` over `Spec 0` is empty, so `FIB(C)` is not a stack for the fpqc topology

An implementer asked to prove §0.3 ("Prove that it is a stack for the fpqc topology (Mathlib `Pseudofunctor.IsStack`)", line 137) cannot, and §3.2, whose gerbe predicate (AlgebraicModuliForArithmeticGeometry §4.1, `IsGerbe`) extends `IsStack`, fails with it. The Conventions (lines 72–74) make a fiber functor over `R` "exact faithful", and the README computes the consequence itself: the Check of §0.1 (line 108) says that over `R = 0` no functor is faithful unless `C = 0`, and the Check of §0.3 (line 155) calls `FIB(C)` "empty". So the fibre over `Spec 0` is the empty category for every tensor category `C` (`End(𝟙) = k` has two elements, `Mod_0` has one-element Hom sets). But the empty family covers the empty scheme: Mathlib has `zariskiTopology ≤ fpqcTopology` (`zariskiTopology_le_fpqcTopology`, `Mathlib/AlgebraicGeometry/Sites/Fpqc.lean`), and the empty family of open immersions is jointly surjective onto `Spec 0`. `IsStack` (`Mathlib/CategoryTheory/Sites/Descent/IsStack.lean`, field `essSurj_of_sieve`) then asks that the functor from the fibre over `Spec 0` to the descent data of the empty sieve, a category with one object, be essentially surjective. From the empty category it is not.

Deligne 1990, 1.9 (p.114) avoids this: a fiber functor over `S` is an exact `k`-linear symmetric monoidal functor, with no faithfulness clause; faithfulness is a consequence when `S ≠ ∅` (the argument the README already uses in §1.3 and §4.4: for `X ≠ 0` the evaluation `X^∨ ⊗ X → 𝟙` is an epimorphism, so `ω(X) ≠ 0`). The smallest repair is in the Conventions: "…a `k`-linear exact symmetric monoidal functor `ω : C → Mod_R` with values in `Proj_R`; for `R ≠ 0` it is automatically faithful (Deligne 1990, 2.10(ii), p.124), and over `R = 0` there is exactly one." The fibre over `Spec 0` is then the terminal groupoid. Two Checks follow: in §0.1, "over `R = 0` the unique functor to `Mod_0` is a fiber functor and is not faithful unless `C = 0`"; in §0.3, "`FIB(C)` has no object over any nonzero `R`" (the conclusion `End(𝟙) = 0` stands: the only cartesian functor takes the zero module as value). The Lean statements carry `[Nontrivial R]` and are unaffected. Restricting the site to nonzero algebras would also do, but then the topology is no longer the one restricted from Mathlib.

## C01 — The parenthetical of §2.4 identifying `Λ(id_C)` with `⊗` of an ind-object of `C ⊗ C` holds only where `C ⊗ C` exists as a tensor category

§2.4 opens "For a tensor category `C`" and adds "equivalently `⊗` applied to the ind-object of `C ⊗ C` of §2.2" (lines 385–386). §2.2 constructs `C ⊗ C` only for a `C` with a fiber functor, and Deligne 1990, 8.1 (p.176) states that §8 assumes the finiteness condition (2.12.1) and that `C ⊗ C` is again a tensor category, which he proves for `k` perfect or `C` Tannakian and leaves open otherwise. The definition through 6.12 and 8.4 needs neither. Would you scope the clause: "for Tannakian `C`, equivalently …"?

## C02 — The module docstring of `Suggested.lean` does not say why the torsor dictionary (§1.3) and faithfully flat descent of representations (§4.2) are not stated

The summary names both among the results ("`Rep(G)` descends along any faithfully flat base change", lines 32–33; "torsors as exact tensor functors", line 52), and the docstring's list of what is not statable (lines 34–52) covers neither, so a reader cannot tell whether they were overlooked. §1.3 lacks fpqc torsors at the pins. §4.2 lacks a base-change functor between comodule categories and a category of comodules with descent data; the object-level construction is in Tau Ceti as `TauCeti.Comodule.baseChange` and `TauCeti.Comodule.Hom.baseChange` (`TauCeti/Algebra/Coalgebra/Comodule/BaseChange.lean`), which §4.2's *Needs* line and the Tau Ceti contract could cite. One sentence for each in the docstring is enough.

## C03 — The last Check of §4.4 says neither hypothesis of (2) can be dropped and gives a witness for one

"Neither hypothesis of (2) can be dropped: the categories `Ver_{pⁿ}`, `n ≥ 2`, are … not Frobenius exact" (lines 658–659) shows only that Frobenius exactness cannot be dropped. The source has the other half: Coulembier–Etingof–Ostrik, Remark 1.3(1), records Frobenius exact pre-Tannakian categories that are not of moderate growth, built from ultraproducts. Add that clause, or say "Frobenius exactness cannot be dropped".

## C04 — The summary calls `R ↦ C_R` "an fpqc stack of tensor categories", while `C_R` is not a tensor category in the README's sense

The Conventions reserve "tensor category over `k`" for an abelian category with `End(𝟙) = k`. §4.3 (lines 544–548) says correctly that `C_R` is "a rigid symmetric monoidal `R`-linear category" and that `R ↦ C_R` is "a stack of categories": for `R` not a field `C_R` is not abelian (representations of `𝔾_m` on finite projective `ℤ`-modules lack the cokernel of `p`), and `End(𝟙) = R`. In line 31, "an fpqc stack of rigid symmetric monoidal linear categories" would match §4.3.

## N01 — §1.2 cites Tau Ceti for the field case only; injectivity is also there over a principal ideal domain with `H` free, as `TauCeti.Tannaka.fgPointTensorIsoHom_injective` (`TauCeti/Algebra/AlgebraicGroup/Representation/Tannaka/Monoidal.lean`), and could be named beside `fgPointTensorIsoEquiv`.

## N02 — Two lines of `Suggested.lean` (48 and 148) and nineteen of the README (for example 502, 607, 635) exceed 100 characters.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions, fiber functor over `R` | `R = 0`; `R ≠ 0`, `X ≠ 0` | `Mod_0` Hom sets have 1 element, `End(𝟙) = k` has ≥ 2: never faithful; `R ≠ 0`: ev epi gives `ω(X) ≠ 0` | Faithful clause excludes `R = 0` | R01 |
| 0.1 rank = `dim X` | Vect over `R = 0`; odd line; char `p` | no faithful functor; symmetry −1 vs +1; rank·1 = `dim X`·1 in `R` | Checks true; DM 1.9, p.30; Deligne p.165 | R01 (Check wording) |
| 0.2 Isom functors | Vect, `ω = −⊗R`; zero transformation | `Aut_R = 1`, `Aut_k = Spec(R⊗R)`; unit not preserved | True; DM 1.13; Deligne 1.9, 1.11, p.115 | none |
| 0.3 `FIB(C)` is an fpqc stack | `Spec 0` with the empty sieve; sVec; Vect; `𝒢 = Spec R` | fibre over 0: ∅; descent data of empty sieve: 1 object; `End(𝟙)`: 0, k, R | Not `IsStack` as defined | R01 |
| 1.1 comodules over flat `H` | `𝔾_m` over ℤ; `ℤ/p` trivial | f.g. subcomodules `⊕ aₙℤtⁿ`, free; coker of `p : ℤ → ℤ` | True; Serre §1.5 pp.39–40, §2.2 p.41 | none |
| 1.2 `fgPointTensorIsoHom_bijective` | `μ_p`/ℤ, `A = 𝔽_p[ε]`; `H = R₀`; `R = 0`; trivial comodule `R/I` | `(a+bε)^p = a`: `G(A) = {1+bε}`, p elements; `g = ε∘η_H`; `η_{R/I} = id` by naturality | True; route closes without projectivity | N01 |
| 1.2 `pointsMulEquivTensorAut` | body read | `MulEquiv.ofBijective` of the theorem | Packaging, kept by the author | none |
| 1.4 `exists_tensorAutDualNumberKerMulEquivDerivation` | `d₁ + d₂`; existence of `g` for each `d`; `𝔾_m` | `(ε+d₁ε)*(ε+d₂ε) = ε+(d₁+d₂)ε`; `h ↦ ε(h)+d(h)ε` multiplicative; `D = a·n` | True; `e` pinned for every `d` | none |
| 2.2 Deligne's theorem | Vect; `S = Spec k`; `Rep_k(G)` | `L = B⊗B`; `G_ω`; `S×S×G` | Matches Deligne 1.12, p.116; 2.13(i), p.125 | none |
| 2.3 `exists_faithfullyFlat_monoidalIso` | `Rep_ℚ(μ₂)`, twist by `ℚ(√2)`; `C = 0`; `R = 0` | tensor iso needs `2a² = 1`: none over ℚ, one over `ℚ(√2)`; `C = 0` excluded by `hEnd` | True; Deligne 1.10, 1.13(a) | none |
| 2.4 `π(C)` | Deligne 6.12, 8.1, 8.4, 8.12, 8.13; `Rep(G)`; Vect | `Λ_C(Id,Id) ∈ Ind(C)`; `C⊗C` tensorial only for `k` perfect or `C` Tannakian; `G` by conjugation; 1 | Carrier right; parenthetical unscoped | C01 |
| 3.1 Tannakian | `Vect(k')` over `k`; sVec | `End(𝟙) = k' ≠ k`; `dim L = −1` | True; DM 3.7, 3.8, p.33 | none |
| 3.2 gerbe of fiber functors | `Rep(G)`; `IsGerbe` extends `IsStack` | `TORS(G)`; fibre over `Spec 0` must be terminal | True once R01 is repaired | R01 |
| 3.3 representations of gerbes | `TORS(1)`; Saavedra example | Vect; `σ`-twists not locally isomorphic, `End(𝟙) = k'` | True; DM 3.6, 3.14, 3.15, pp.32, 35–36 | none |
| 3.4 algebraic | `𝔾_m`; `ℤ̂` | weight-one generator; union of `Rep(ℤ/n)` | True; DM 3.10, Appendix p.70 | none |
| 4.1 scalar extension | Vect; `Rep_ℝ(μ₂)`, `ℂ`; separable `k'` | finite `A`-modules; 2 simples; `(X⊗Y)/I = e(X⊗Y)`, `End(i𝟙) = k'` | True; DM pp.33–34, 3.11, 3.12 | none |
| 4.2 faithfully flat descent | `R = R₀×R₀`; purely inseparable degree `p` | datum = iso `M₁ ≅ M₂`; `k'⊗k' = k'[x]/(x−α)^p` local | True; `comonadicExtendScalars` at the pin | C02 |
| 4.3 descent of Tannakian categories | Vect(k') trivial datum; `Rep(𝔾_m)` with cocycle `c`; `R = 0` | `Aut^⊗(id) = 1`: unique datum; simple weight-one object has dim `d = ind`, neutral ⇔ `d = 1`; `C_0` terminal | True; DM 3.13, p.35 | C04 (summary) |
| 4.4 characteristic 0 | odd line `L`; `Rep(G)`; odd ideal of `R` | `dim L = −1`; antisymmetrizer = `n!`; `Sym²L = 0`; finite sums of square-zero elements nilpotent | True; Deligne 2002 0.5, 0.6, 0.9, 2.1, 4.5–4.6; Deligne 1990 7.1 | none |
| 4.4 `tannakian_iff_dim_nat` | (i)⇒(ii) at a prime of `R`; sVec | `dim X = rank` in `κ(𝔭) ⊇ k`, so in ℕ; `−1 ∉ ℕ` and no fiber functor | True; `η_ X Xᘁ ≫ β ≫ ε_ X Xᘁ` is `ev∘β∘coev` | none |
| 4.4 characteristic `p` | `p = 2, 3`; `Ver_{pⁿ}`; arbitrary `k` | `Ver₂ = Vec`, `Ver₃ = sVec`; not Frobenius exact for `n ≥ 2`; CEO §2 takes `k` arbitrary | True; Thm 1.1, 1.2, 5.3, 7.12, 7.13, Cor 4.11 | C03 |
| 5.1 tensor derivations | `μ_p` in char `p`; Vect; `D_𝟙` | Lie = k, `G(k) = 1`; 0; `D_𝟙 = 2D_𝟙` | True | none |
| 5.2 lifts to dual numbers | `μ_p` over `𝔽_p[ε]`; smooth `G` | `A^×/(A^×)^p = 1+𝔽_pε ≅ 𝔽_p`, `H¹(𝔽_p, μ_p) = 1`; section lifts by formal smoothness | True | none |
| 5.3 deformations of the group | `μ_p` lifts; flatness of `Aut_R(ω)` | commutative: inner twist trivial; base change of the groupoid, flat over `S×S`, along the diagonal | True | none |
| Headline: Deligne reconstruction, gerbe, super fiber functor, CEO | carriers at the pins | no groupoid schemes, `IsGerbe`, `Λⁿ`, super modules, `Ver_p` in Mathlib or Tau Ceti | Not statable; docstring says so | none |
| Headline: descent of `Rep(G)` (§4.2), torsor dictionary (§1.3) | carriers at the pins | `Comodule.baseChange` exists; no base-change functor, no descent-data category, no torsors | Not stated, docstring silent | C02 |

Earlier findings (previous review, at cf1cfca): R01 repaired (`exists_faithfullyFlat_monoidalIso` and `tannakian_iff_dim_nat` added; the docstring says what (iii) lacks). R02 repaired ("when `𝒢` is a gerbe … `End(𝟙) = k`", with a new Check). R03 repaired ("the ind-object `Λ = Λ(id_C)` of `C`"; see C01 for the added parenthetical). C01–C04 repaired (theorem named as headline; §1.3 says which cases the sources prove; §0.1 cites `mapExactPairing`; description lists PivotalSpherical and HopfologicalAlgebra). N01, N02 repaired. The question on §4.1 is answered by the separable case with the separability idempotent.

- Source locators checked against the text: 47 (Deligne 1990: 16; Deligne–Milne: 15; Deligne 2002: 6; Coulembier–Etingof–Ostrik: 8; Serre 1968: 2). Sections 1.4, 4.2, 5.1–5.3 state that no source covers them; their mathematics was computed instead.
- Library declarations opened at the pins: 15. Tau Ceti: `fgPointTensorIsoHom`, `fgPointTensorIso`, `fgPointTensorIsoEquiv`, `fgPointTensorIsoHom_injective`, `tensorAutMapValueHom`, `pointsFunctorIsoTensorAutFunctor`, `mapExactPairing`, `mapRightDualIso`, `tensorPow`, `Comodule.baseChange`. Mathlib: `Pseudofunctor.IsStack`, `Scheme.fpqcTopology`, `comonadicExtendScalars`, the monoidal instance of `ModuleCat.extendScalars`, `Algebra.Smooth`.
- Cross-roadmap citations resolved: 30, on main (MotivesAndAlgebraicCycles §§3.5, 3.6, 6.1–6.3, 6.8; AlgebraicModuliForArithmeticGeometry §§3.1, 4.1, 4.2, 4.6, 4.9, 4.12, 4.20; SchemeAndStackFoundations §§1.1, 1.14–1.16, 1.24, 1.25, 2.3; PivotalSpherical Layers 1, 2, 7; HopfologicalAlgebra §7.3; RelativeFarguesFontaine §7.0) and at their open heads (NonsymmetricTannakaReconstruction Conventions, §§1.0, 2.0; QuantumGroupsAtRootsOfUnity §9.2).
- Automatic checks: all passed on this head. Nothing outside the folder changes.
- Elaboration of `Suggested.lean`: four `sorry` warnings and nothing else. Elaborated types compared with the README: no binder lost (the nine category instances reported as possibly dropped are all present in both tensor-category theorems).
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `constructor <;> simp`, `aesop`, an anonymous constructor): closes none of the four theorems.
- Dependency check: `depcheck: 49 roadmaps, 217 edges, 0 problem(s)`.

Downstream use: Deligne's reconstruction theorem (summary and §2.2), 8 clauses: tensor category → Conventions; fiber functor over `Spec B ≠ ∅` → §0.1; groupoid functor `Aut^⊗_k(ω)` → §0.2; representability → NonsymmetricTannakaReconstruction §2.0 (commutative base); faithful flatness for any `k` → §2.2 route; `Rep(S : G)` → §2.1; equivalence → NonsymmetricTannakaReconstruction §§1.0, 2.0 with §2.1; converse (iii) → §2.2 route.

Downstream use: `FIB(C)` is an affine gerbe and `C ≃ Rep_k(FIB(C))` (summary and §3.2), 6 clauses: fpqc stack → §0.3 (R01: fails over `Spec 0` as defined); gerbe predicate → AlgebraicModuliForArithmeticGeometry §4.1; local nonemptiness → §3.1; local isomorphism → §2.3; affine automorphism groups → §§2.2–2.3; `Rep_k(𝒢)` with `End(𝟙) = k` for a gerbe → §0.3.

Downstream use: Deligne's dimension criterion (summary and §4.4), 7 clauses: characteristic 0 → hypothesis; Tannakian → §3.1; `dim X` → Mathlib `η_`, `β_`, `ε_` (PivotalSpherical Layers 1–2, 7); `Λⁿ` → §4.4; super fiber functor → §4.4 through §4.1 (separable case); super modules → §4.4 extending HopfologicalAlgebra §7.3; (i) ⇒ (ii) → §0.1. In Lean: (i) ⇔ (ii) stated as `tannakian_iff_dim_nat`; the attempt needed `[EssentiallySmall.{u} C]` and `R : Type u`, both in the Conventions.

Overlap check: read NonsymmetricTannakaReconstruction, QuantumGroupsAtRootsOfUnity, StackPointsAndResidualGerbes, OcneanuRigidity, FunctorOfPoints and MotivesAndAlgebraicCycles. Coend Hopf-algebroid reconstruction over a base, representability and commutativity for braided `ω`, and faithful flatness over a perfect field: owner NonsymmetricTannakaReconstruction §§1.0, 2.0, cited here (its scope section names this roadmap as owner of the symmetric theory). `Ver_p`: owner QuantumGroupsAtRootsOfUnity §9.2, cited. Neutral reconstruction, finite type and neutral torsors: owner MotivesAndAlgebraicCycles §§6.1–6.3, 6.8, cited. Nothing else shared.

Source independence: 57 passages compared with 5 sources (the 47 locators and 10 prose passages from §§0.3, 2.2, 3.3, 3.4, 4.1, 4.3, 4.4 and two docstrings); longest shared runs are nine words ("is algebraic if and only if it has a tensor generator") and six ("the largest quotient of `X ⊗ Y`"), both forced by the statement; largest share Deligne 1990, 18 of 61 source mentions, with Deligne–Milne at 16; contents compared with Deligne 1990 §§1–8 and Deligne–Milne §3: independent (Layers 1 and 5 and §§4.2, 4.4 have no counterpart, Layer 2 merges Deligne's §§1, 6 and 8, and the order Layer 3 → Layer 4 is forced by the *Needs* lines of §§4.1 and 4.3).

Research link: §4.4 states the theorems of Coulembier–Etingof–Ostrik (2023) and Deligne (2002) on symmetric tensor categories of moderate growth; Layers 2–3 are Deligne's (1990) reconstruction and the gerbe of fiber functors used for non-neutral motives. Rests on the README's §4.4 and the Introduction of Coulembier–Etingof–Ostrik.

## Not verifiable

- Saavedra Rivano 1972, Bruguières 1994 and Broshi 2013: not read; cited only through Deligne–Milne 3.13–3.14, NonsymmetricTannakaReconstruction §2.0 and Scholze–Weinstein's attribution.
- Hai 2008 and Scholze–Weinstein, Theorem 19.5.1: texts readable, locators outside this round's sample and not rechecked.
- Deligne 1990 is an image-only scan read through OCR: statements and page numbers were checked, displayed formulas in 1.11–1.14 and 6.12 only as far as legible.

## Source issues

- **Gap** in DeligneMilne at §3, pp.30 and 32: the source says fibre functors with values in any `k`-algebra `R` are faithful and form a stack; it should exempt `R = 0`, where no faithful one exists, as Deligne 1990, 1.9 does; affects nothing.
- **Misprint** in Deligne2002 at proof of Proposition 4.5, p.24: the source says the ideal generated by the odd part of `R` is nilpotent; it should be a nil ideal, since infinitely many odd generators need not give a nilpotent ideal; affects nothing.

## For the human reviewers

- none
