# Review of TannakianCategories (pull request #3922 at 1256f13)

**Verdict:** accepted

**Summary.** Accepted: no finding. The finding of the previous review (a fiber functor required to be faithful left `FIB(C)` with an empty fibre over the zero ring, so it was not an fpqc stack) is repaired by dropping the faithfulness clause and proving faithfulness over nonzero bases, and its four small corrections and two format notes are repaired as well. There are two small corrections, neither blocking: §3.3 restricts the equivalence `𝒢 ≃ FIB(Rep_k(𝒢))` to a narrower class of gerbes than Deligne 1990 and the roadmap's own §2.2(iii) give, and two Checks tacitly assume a nonzero base now that the Conventions admit `R = 0`. Nothing is left for a human to decide.

## C01 — §3.3 proves `𝒢 ≃ FIB(Rep_k(𝒢))` only for algebraic gerbes or bands defined over `k`, while §2.2(iii) and Deligne 1990, 3.4–3.6 give it for every affine gerbe

§3.3 (lines 459–464) states the equivalence "when `𝒢` is algebraic … or when its band is defined by an affine group scheme over `k`", after Deligne–Milne 3.14, and the classification that follows is therefore only for algebraic Tannakian categories. Deligne–Milne's 3.14 calls the general case open, but that question is settled by the theorem this roadmap already proves in §2.2. Deligne 1990, 3.6 (pp.130–131; Deligne1990 lines 727–736) shows that every gerbe with affine band is equivalent to the gerbe `𝒢_{S:G}` of a `k`-groupoid `G` acting transitively on a nonempty `S` and affine over `S × S`; (3.2.1) identifies the representations of `𝒢_{S:G}` with `Rep(S : G)` (line 654); and Théorème 1.12(iii) gives `G ≅ Aut^⊗_k(ω_G)`, so by 3.4 (lines 670–676) the morphism `𝒢 → FIB(Rep_k(𝒢))` is an equivalence. An implementer following §3.3 would prove less than Layers 2–3 already supply, and a reader would take the non-algebraic case to be out of reach.

Would you state the equivalence for every affine gerbe over `k`, with Deligne 1990, 3.4–3.6 and 1.12(iii) as the locator and §2.2(iii) in the route, and let the classification run over all Tannakian categories and all affine gerbes? The algebraic case and the `H²` classification for a commutative algebraic `A` then stay as the special cases they are.

## C02 — Two Checks hold only over a nonzero base, which the Conventions no longer assume

The Conventions now admit fiber functors over `R = 0`, and two Checks written before that change are silent about the base. In §0.2 (line 138), "The zero natural transformation is not a tensor morphism, since it does not preserve the unit": over `R = 0` the zero transformation is the identity of the unique fiber functor and is a tensor morphism. In §2.1 (lines 325–326), the representations of the trivial groupoid `S × S ⇒ S` are "equivalent to finite-dimensional `k`-vector spaces": for `B = 0` they form the zero category. Adding "over a nonzero `R`" to the first and "for `B ≠ 0`" to the second makes both true as written.

## Questions for the author

- none

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Conventions and 0.1, fiber functor over `R` | `R = 0`; `R ≠ 0` with `X ≠ 0`; odd line, char ≠ 2 | `Hom` in `Mod_0`: 1 element, `End(𝟙) = k`: ≥ 2, so unique and not faithful; `ev` epi gives `ω(X)^∨ ⊗ ω(X) ↠ R`, `ω(X) ≠ 0`; symmetry −1 vs +1 | True; Deligne 1990 2.10(ii), 2.10.1, p.124; Deligne–Milne p.30 has "faithful" | none |
| 0.2 tensor morphisms, `Isom` functors | `Vect_fd(k)`, `ω = − ⊗ R`; zero transformation over `R ≠ 0` and `R = 0` | `Aut^⊗_R = 1`, `Aut^⊗_k = Spec(R ⊗ R)`; unit `1 ↦ 0 ≠ 1`; over `0`: zero = identity, is tensor | True for `R ≠ 0`; Deligne 1.9, 1.11, p.115 | C02 |
| 0.3 `FIB(C)` is an fpqc stack | `Spec 0` with the empty sieve; sVec in char 0; `Vect`; `𝒢 = Spec R` | fibre over 0: 1 object, descent data of empty sieve: 1 object; `−1 = rank` impossible in a residue field of char 0; `End(𝟙)`: 0, `k`, `R` | True; Deligne–Milne p.32 | none |
| 1.2 `fgPointTensorIsoHom_bijective` | `μ_p` over ℤ, `A = 𝔽_p[ε]`; `H = R₀`; `M ⊂ H` with `A ⊗ M → A ⊗ H` not injective | `(a+bε)^p = a`: `G(A) = {1+bε}`, `p` elements; weight `n`: `1+naε`; trivial = trivial; `g(m) = (ε ⊗ 1)λ_M(m ⊗ 1)` needs no injectivity | True; Serre §1.5, Prop. 2 and Cor., p.40 | none |
| 1.2 `pointsMulEquivTensorAut` | body read | `MulEquiv.ofBijective` of the theorem | Packaging, kept by the author | none |
| 1.4 `exists_tensorAutDualNumberKerMulEquivDerivation` | `d₁ + d₂`; arbitrary `M`; `𝔾_m` | `(ε+d₁ε)*(ε+d₂ε) = ε+(d₁+d₂)ε`; `λ − 1` kills `ε(B ⊗ M)`, so `λ = 1 + εD` without flatness; `D = a·n` | True; each `d` has its `g`, so `e` is pinned | none |
| 2.1 groupoids and `Rep(S : G)` | trivial groupoid, `B ≠ 0` and `B = 0`; Galois `k'/k` | descent data along `k → B` = `Vect_fd(k)`; zero category; `k' ⊗ k' ≅ ∏_Γ k'` | True for `B ≠ 0`; Deligne 1.6–1.7, 1.14–1.15 | C02 |
| 2.2 Deligne's theorem | `Vect`; `S = Spec k`; `Rep_k(G)` with `ω ⊗ B` | `L = B ⊗ B`; `G_ω`; `S × S × G` | Matches Théorème 1.12, p.116 (`S ≠ ∅`, (i)–(iii)); 2.13(i), p.125; 1.16, p.118 | none |
| 2.3 `exists_faithfullyFlat_monoidalIso` | `Rep_ℚ(μ₂)`, twist by 2; `R = 0`; `R'` | tensor iso needs `a² = 2`: none over ℚ, one over `ℚ(√2)`; `R'` faithfully flat over nontrivial `R` is nonzero | True; Deligne 1.10, p.115, 1.13(a), p.116 | none |
| 2.4 `π(C)` | Deligne 6.13, 8.1, 8.12–8.13; `Rep(G)`; `Vect` | `TΛ = Λ_T(Id, Id)` (p.160); §8 assumes (2.12.1) and `C ⊗ C` tensorial (p.176); `G` by conjugation; 1 | True; parenthetical now scoped | none |
| 3.1 Tannakian | `R ≠ 0` with residue field `κ`; `Vect(k')` over `k`; sVec | `ω ⊗ κ` exact (projective values), so agrees with the field-extension definition; `End(𝟙) = k' ≠ k`; `dim L = −1` | True; Deligne–Milne 3.7 ("nonzero"), 3.8, p.33 | none |
| 3.2 gerbe of fiber functors | any `R`, `ω₀` over `R₀ ≠ 0`; `Spec 0`; `Rep(G)` | `R → R ⊗_k R₀` free, so a cover carrying `ω₀ ⊗ (R ⊗ R₀)`; fibre terminal; `TORS(G)` | True; Deligne–Milne 3.9, p.33 | none |
| 3.3 representations of gerbes | arbitrary affine gerbe; `TORS(1)`; Saavedra's example | `𝒢 ≃ 𝒢_{S:G}` (Deligne 3.6), `Rep = Rep(S : G)` (3.2.1), `G ≅ Aut^⊗_k(ω_G)` (1.12(iii)); `Vect`; `End(𝟙) = k'` | True, narrower than available; Deligne–Milne 3.6, 3.14, 3.15, pp.32, 35–36 | C01 |
| 3.4 algebraic | `𝔾_m`; `ℤ̂` | weight-one generator; union of `Rep(ℤ/n)` | True; Deligne–Milne 3.10, p.33, Appendix, p.70; Deligne 6.20 | none |
| 4.1 scalar extension | `Vect`; `Rep_ℝ(μ₂)`, ℂ; separable `k'`; general `C` | finite `A`-modules; 2 simples; `End(i𝟙) = k' ⊗ k = k'`; quotient by a finite sum of images exists without finite length | True; Deligne–Milne pp.33–34, 3.11, 3.12 | none |
| 4.2 faithfully flat descent | `R = R₀ × R₀`; purely inseparable degree `p` | free of rank 2, datum = iso `M₁ ≅ M₂`; `k' ⊗ k' ≅ k'[x]/(x−α)^p` local | True; `comonadicExtendScalars` takes `f.FaithfullyFlat` at the pin | none |
| 4.3 descent of Tannakian categories | `i ⊣ j`; `Vect(k')`; `Rep(𝔾_m)` with cocycle `c` | `Hom(k' ⊗ X, Y) = Hom(X, jY)`, exact and faithful so conservative; `Aut^⊗(id) = 1`; neutral ⇔ `[c] = 0` | True; Deligne–Milne 3.13, p.35, 4.1, p.36 | none |
| 4.4 characteristic 0 | odd line `L`; (ii) ⇒ (iii); odd ideal of `R` | `dim L = −1`, `Λⁿ L ≠ 0`, `Sym² L = 0`; `dim Λ^{d+1} = 0` but `dim(Y^∨ ⊗ Y) = 1 + dim K ≥ 1`; nil, not nilpotent, for infinitely many odd generators | True; Deligne 2002 0.5, 0.6, 0.9, 1.4, 2.1, 4.5–4.6; Deligne 1990 7.1, p.165 | none |
| 4.4 `tannakian_iff_dim_nat` | (i) ⇒ (ii) at a prime of `R`; sVec; `R = 0` | rank in `κ(𝔭) ⊇ k` is in ℕ; `−1 ∉ ℕ` and no fiber functor; over `R = 0` the left side would hold for sVec, so `Nontrivial R` is needed and present | True | none |
| 4.4 characteristic `p` | `p = 2, 3`; `Ver_{pⁿ}`; arbitrary `k` | `Ver₂ = Vec`, `Ver₃ = sVec`; not Frobenius exact for `n ≥ 2`; 7.12 gives a field extension, 7.13 needs `k` algebraically closed | True; Thm 1.1, 1.2, Rem. 1.3(1), Cor. 4.11, Thm 5.3, 7.12, 7.13 | none |
| 5.1 tensor derivations | `μ_p` in char `p`; `Vect`; `D_𝟙` | Lie algebra `k`, `G(k) = 1`; 0; `D_𝟙 = 2D_𝟙` | True | none |
| 5.2–5.3 lifts and deformations | `μ_p` over `𝔽_p[ε]`; smooth `G`; commutative `G` | `A^×/(A^×)^p = 1 + 𝔽_pε ≅ 𝔽_p`, `H¹(𝔽_p, μ_p) = 1`, `μ_p(𝔽_p) = 1`; section lifts; inner twist trivial | True | none |
| Headlines not stated: Deligne reconstruction, gerbe, super fiber functor, Coulembier–Etingof–Ostrik, descent (§4.2), torsor dictionary (§1.3) | carriers at the pins | no groupoid schemes, `IsGerbe`, `Λⁿ`, super modules, `Ver_p`; `CategoryTheory.Sheaf.Torsor` exists, `TauCeti.HopfAlgebra.pointsFppfSheaf` is fppf only; `TauCeti.Comodule.baseChange` is one comodule | Not statable; docstring says so for each | none |

Earlier findings (previous review, at e68409f):

- R01 (faithfulness makes the fibre over `Spec 0` empty): repaired. Conventions: "a `k`-linear exact symmetric monoidal functor … It is faithful when `R ≠ 0` (§0.1); over `R = 0` there is exactly one"; §0.1 proves faithfulness over nonzero `R` with Deligne 1990, 2.10(ii); the Checks of §0.1 and §0.3 are rewritten; both Lean statements drop `Faithful` and keep `[Nontrivial R]`.
- C01 (§2.4 parenthetical): repaired, "when `C` has a fiber functor over a nonempty base, so that `C ⊗ C` of §2.2 is a tensor category".
- C02 (docstring silent on §1.3 and §4.2): repaired, two new bullets naming the missing carriers; §4.2 cites `TauCeti.Comodule.baseChange`.
- C03 (one witness for two hypotheses): repaired, "ultrafilter constructions give Frobenius exact pre-Tannakian categories that are not of moderate growth".
- C04 (summary's "stack of tensor categories"): repaired, "an fpqc stack of rigid symmetric monoidal linear categories".
- N01 (injectivity over a principal ideal domain): repaired, §1.2 names `TauCeti.Tannaka.fgPointTensorIsoHom_injective`. N02 (long lines): repaired, no line of either file exceeds 100 characters.

Counts:

- Source locators checked against the text: 55 in 7 sources (Deligne 1990: 17; Deligne–Milne: 16; Deligne 2002: 7; Coulembier–Etingof–Ostrik: 8; Serre 1968: 6; Scholze–Weinstein: 1). Hai 2008's theorem numbers (2.1.2, 2.2.4, 2.2.5, 2.2.6, §§1.1–1.2, 1.6–1.8) exist as cited. Sections 1.4, 4.2 and 5.1–5.3 say that no source covers them; their mathematics was computed.
- Library declarations opened at the pins: 19. Tau Ceti: `fgPointTensorIsoHom`, `fgPointTensorIsoHom_injective`, `fgPointTensorIsoEquiv`, `pointsFunctorIsoTensorAutFunctor`, `tensorAutMapValueHom`, `tensorAutFunctor`, `scalarExtensionMonoidalFunctor`, `tangentKer`, `derivationMulEquivTangentKer`, `derivationLinearEquivTangentKer`, `Bialgebra.CounitAlgebra.algEquivSelf`, `mapExactPairing`, `mapRightDualIso`, `tensorPow`, `Comodule.baseChange`, `Comodule.Hom.baseChange`, `HopfAlgebra.pointsFppfSheaf`, `CategoryTheory.Sheaf.Torsor`. Mathlib: `Pseudofunctor.IsStack`, `Scheme.fpqcTopology`, `zariskiTopology_le_fpqcTopology`, `comonadicExtendScalars`, `Comonad.comonadicOfHasPreservesFSplitEqualizersOfReflectsIsomorphisms`.
- Cross-roadmap citations resolved: 30, on main (MotivesAndAlgebraicCycles §§3.5, 3.6, 6.1–6.3, 6.8; AlgebraicModuliForArithmeticGeometry §§3.1, 4.1, 4.2, 4.6, 4.9, 4.12, 4.20; SchemeAndStackFoundations §§1.1, 1.14–1.16, 1.24, 1.25, 2.3; PivotalSpherical Layers 1, 2, 7; HopfologicalAlgebra §7.3; RelativeFarguesFontaine §7.0; VectorBundlesAndIsocrystals Layer 6; ReductiveGroups Layers 0, 1, 3) and at their open heads (NonsymmetricTannakaReconstruction Conventions, §§1.0, 2.0; QuantumGroupsAtRootsOfUnity §9.2).
- Automatic checks: all passed on this head. Nothing outside the folder changes. The pull request's title and description agree with the head.
- Elaboration of `Suggested.lean`: four `sorry` warnings and nothing else. Elaborated types compared with the README: no binder lost (the nine category instances listed as possibly dropped from the two tensor-category theorems are all present in the elaborated types).
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop`, `constructor <;> simp`, `exact?`) on a copy: closes none of the four theorems.
- Dependency check: `depcheck: 51 roadmaps, 233 edges, 0 problem(s)`.

Downstream use: Deligne's reconstruction theorem (summary and §2.2), 8 clauses: tensor category → Conventions; fiber functor over `Spec B ≠ ∅`, faithful → §0.1; groupoid functor `Aut^⊗_k(ω)` → §0.2; representability → NonsymmetricTannakaReconstruction §2.0 (commutative base); faithful flatness for any `k` → §2.2 route; `Rep(S : G)` → §2.1; equivalence → NonsymmetricTannakaReconstruction §§1.0, 2.0 with §2.1; converse (iii) → §2.2 route.

Downstream use: `FIB(C)` is an affine gerbe and `C ≃ Rep_k(FIB(C))` (summary and §3.2), 6 clauses: fpqc stack → §0.3 (fibre over `Spec 0` now terminal); gerbe predicate → AlgebraicModuliForArithmeticGeometry §4.1; local nonemptiness → §3.1; local isomorphism → §2.3; affine automorphism groups → §§2.2–2.3; `Rep_k(𝒢)` with `End(𝟙) = k` for a gerbe → §0.3.

Downstream use: Deligne's dimension criterion (summary and §4.4), 7 clauses: characteristic 0 → hypothesis; Tannakian → §3.1; `dim X` → Mathlib `η_`, `β_`, `ε_` (PivotalSpherical Layers 1–2, 7); `Λⁿ` → §4.4; super fiber functor → §4.4 through §4.1 (separable case); super modules → §4.4 extending HopfologicalAlgebra §7.3; (i) ⇒ (ii) → §0.1. In Lean: (i) ⇔ (ii) is `tannakian_iff_dim_nat`, which needs `[EssentiallySmall.{u} C]`, `R : Type u` and `Nontrivial R`, all in the Conventions and §3.1.

Overlap check: read NonsymmetricTannakaReconstruction, QuantumGroupsAtRootsOfUnity, StackPointsAndResidualGerbes, FunctorOfPoints, OcneanuRigidity and MotivesAndAlgebraicCycles. Coend Hopf-algebroid reconstruction over a base, representability and commutativity for braided `ω`, and faithful flatness over a perfect field: owner NonsymmetricTannakaReconstruction §§1.0, 2.0, cited here (its scope section names this roadmap as owner of the symmetric theory). `Ver_p`: owner QuantumGroupsAtRootsOfUnity §9.2, cited. Neutral reconstruction, finite type and neutral torsors: owner MotivesAndAlgebraicCycles §§6.1–6.3, 6.8, cited. Super fiber functors, the dimension criterion, Frobenius exactness of tensor categories, non-neutral Tannakian categories and `π(C)` are stated by no other roadmap on main or in the open pull requests searched. Nothing else shared.

Source independence: 62 passages compared with 7 sources (the 55 locators and 7 prose passages: §0.3, §1.1, the route of §1.3, the statement of §2.2, §3.4, §4.1 and the list of §4.4); longest shared runs are nine words ("is algebraic if and only if it has a tensor generator") and eight ("is Frobenius exact and of moderate growth"), both forced by the statement; largest share Deligne 1990, 20 of 66 source mentions, with Deligne–Milne at 17; contents compared with Deligne 1990 §§1–9 and Deligne–Milne §3: independent (Layers 1 and 5 and §§4.2, 4.4 have no counterpart, Layer 2 merges Deligne's §§1, 3, 6 and 8, and the order Layer 3 → Layer 4 is forced by the *Needs* lines of §§4.1 and 4.3).

Research link: §4.4 states the theorems of Coulembier–Etingof–Ostrik (2023) and Deligne (2002) on symmetric tensor categories of moderate growth; Layers 2–3 are Deligne's (1990) reconstruction theorem and the gerbe of fiber functors, used for non-neutral categories such as motives. Rests on the README's summary and §4.4 and on the Introduction of Coulembier–Etingof–Ostrik.

## Not verifiable

- Saavedra Rivano 1972, Bruguières 1994 and Broshi 2013: not read; cited only through Deligne–Milne 3.13–3.14, NonsymmetricTannakaReconstruction §2.0 and Scholze–Weinstein's attribution.
- Deligne 1990 is an image-only scan read through OCR: statements and page numbers were checked, displayed formulas in 1.11–1.14, 6.12 and (8.13.1) only as far as legible.

## Source issues

- **Gap** in DeligneMilne at §3, pp.30 and 32: the source says fibre functors with values in any `k`-algebra `R` are faithful and form a stack; it should exempt `R = 0`, where no faithful one exists, as Deligne 1990, 1.9 does; affects nothing.
- **Error** in DeligneMilne at 3.14, p.35: the source says that whether an affine gerbe is equivalent to the fibre functors of its representation category is open in general; it should be answered positively by Deligne 1990, 3.4–3.6 with Théorème 1.12(iii); affects a stated result.
- **Misprint** in Deligne2002 at proof of Proposition 4.5: the source says the ideal generated by the odd part of `R` is nilpotent; it should be a nil ideal, since infinitely many odd generators need not give a nilpotent ideal; affects nothing.

## For the human reviewers

- none
