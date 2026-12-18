# Review of CoalgebraProjectionCocycleDeformations (pull request #6854 at 48162f5)
**Verdict:** needs changes

**Summary.** Needs changes: four findings. §4.1 plans the Gaussian binomial polynomials that Tau Ceti already has at the pin; the coradical filtration and the Nichols/PBW inputs that §§0.1, 1.3, 4.1 and 4.3 rest on have no stated provider; Layers 1–3 are restricted to bijective antipode although the source and the Lean file need only a Hopf algebra; and `Suggested.lean` states no theorem although statements of §§1.2 and 2.2 can be written at the pins. Every formula of the eleven sections was compared with Ardizzoni–Beattie–Menini and agrees, including the README's corrections of the source's slips. There are five small corrections and three format notes, and one fact for the human reviewers about §4.3.

## R01 (P2) — §4.1 plans the Gaussian binomial polynomials, their truncation and their root-of-unity values as new constructions, but Tau Ceti has them at the pin

An implementer following §4.1 ("Construct Gaussian binomial polynomials G(n,j) in k[Q] by G(n,0)=1, G(0,j+1)=0 and G(n+1,j+1)=G(n,j)+Q^(j+1)G(n,j+1)", lines 265–270) would build a second copy of a library object. At the pinned Tau Ceti, `TauCeti.gaussianPoly` in `TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.lean` is defined by exactly this recursion (`gaussianPoly_zero_right`, `gaussianPoly_zero_succ`, `gaussianPoly_succ_succ`), with its evaluation `TauCeti.gaussianBinomial`; the truncation for j>n is `TauCeti.gaussianBinomial_eq_zero_of_lt`; the comparison with the symmetric coefficient is `TauCeti.gaussianBinomial_sq` (`QuantumGroups/QuantumInteger/Gaussian.lean`); the Vandermonde convolution is `TauCeti.quantumBinomial_add_left_eq` (`QuantumGroups/QuantumInteger/Vandermonde.lean`); and the values at a root of unity are the quantum Lucas theorem `TauCeti.quantumBinomial_mul_add_mul_add` (`QuantumGroups/QuantumInteger/Lucas.lean`), from which G(r+k,k)(q)=1 for k<r and the value 2 at k=r both follow.

The smallest change: replace the construction sentence by a citation of these declarations, and keep as targets of §4.1 only what the library lacks in the form used: the Chu–Vandermonde identity and the inverse-q identity in the Gaussian normalisation, and the specialisation G(r+k,k)(q)=1 for 0≤k<r, each derived from the declarations above. The *Needs:* line then names Tau Ceti's Gaussian binomials instead of "polynomial rings". The description's sentence that the recurrence and identities "are construction targets, not claims of an existing Mathlib q-binomial API" needs the same change.

## R02 (P2) — The coradical filtration of §§0.1 and 1.3 and the Nichols algebra and PBW basis of §§4.1 and 4.3 are used with no section, supplier or library declaration providing them

§0.1 speaks of the "nth coradical piece" of a coaugmented connected coalgebra and §1.3 lists "coradical filtration and iterated reduced coproducts" on its *Needs:* line, but no section defines the filtration or connectedness, and neither pinned library has a coradical filtration (a search of Mathlib and Tau Ceti for it returns nothing). The induction of §1.3 also uses the fact that in a connected coalgebra `Δ(r) − 1⊗r − r⊗1` lies in `Rₙ₋₁⊗Rₙ₋₁` for r in Rₙ (the source takes it from Montgomery, Lemma 5.3.2, and the vanishing of the powers from Lemma 5.2.10); the README states neither. Likewise §4.1 says "The Nichols algebra R has PBW basis" and offers "Reuse the quantum-linear-space PBW theorem" without saying whose, and §4.3 needs the Nichols algebra of a Yetter–Drinfeld module over a nonabelian group algebra; NonsymmetricTannakaReconstruction §5.4 defines no Nichols algebra, and HopfologicalAlgebra §7.3 covers only abelian gradings with one generator.

The owners exist only as open roadmaps: CoalgebraFiltrationsAndChevalley §0.2 states the coradical filtration and §3.1 the Nichols algebra `B(V)=T(V)/I` over NonsymmetricTannakaReconstruction §5.4; DiagonalNicholsAlgebrasAndPointedGeneration §4.1 states the quantum linear space with its monomial basis and dimension `∏N_i`. Either cite those sections on the *Needs:* lines of §§0.1, 1.3, 4.1 and 4.3 and name the two roadmaps as dependencies in the description, or state what is used here: a section in Layer 0 defining the coradical filtration of a coaugmented coalgebra, connectedness, and the two facts above with their locators; and in §4.1 the definition of the algebra with relations `x_i^r=0`, `x₂x₁=q x₁x₂` as a braided Hopf algebra, without calling it the Nichols algebra unless that identification is a target.

## R03 (P2) — Layers 1–3 assume a bijective antipode, which neither the source nor the constructions use

The Conventions make "bijective antipode" a standing hypothesis so that the Yetter–Drinfeld braiding is a `BraidedCategory` (lines 21–28), and say themselves that the source's formulas use only the forward switches. The source's Definition 2.9 and every result the layers restate are for an arbitrary Hopf algebra H: the braided tensor coalgebra `Δ_C=(id⊗c⊗id)(Δ⊗Δ)`, the product of `R#_ξH`, Ψ, Φ, Ω and Ω′ use `c_(R,R)`, `c_(R,H)` and `c_(H,R)` in one direction only, and the README already writes each of them by formula. A Hopf algebra with non-bijective antipode with A=H, π=σ=id is a splitting datum for the source and for `SplittingDatum` in `Suggested.lean`, and is excluded by Layer 1; so the prose and the Lean file are at different generalities, and the generalized projection theorem would be formalised for a smaller class than the one it is known for.

The smallest change: state Layers 0–3 for every Hopf algebra H, with the coalgebra objects taken in the monoidal category of left-left Yetter–Drinfeld modules and the three switches as the explicit maps of §1.1; and add "bijective antipode" only to the sentences that invoke the braided category of NonsymmetricTannakaReconstruction §5.4 as a `BraidedCategory`.

## R04 (P2) — `Suggested.lean` states no theorem, although results of §§1.2 and 2.2 can be written at the pins with the definitions it already has

The file contains `SplittingDatum`, `IsHBilinear` and `IsHBalanced` and nothing that uses them, so it tests nothing the finished roadmap proves, and its docstring names no headline theorem as not statable nor what each lacks. I elaborated three statements against the pins on a copy of the file (`sorry` the only warning): (a) for `d : SplittingDatum k H A`, with the coinvariants defined as the submodule `LinearMap.eqLocus (lTensor A d.projection ∘ comul) ((TensorProduct.mk k A H).flip 1)`, the map `r⊗h ↦ r·σ(h)` from coinvariants ⊗ H to A is bijective (the linear core of §1.2); (b) with a normalized convolution-invertible 2-cocycle written through Mathlib's `WithConv` on `A ⊗ A →ₗ k`, an H-bilinear cocycle is H-balanced (the first claim of §2.2); (c) `TauCeti.gaussianBinomial q (r + j) j = 1` for `IsPrimitiveRoot q r` and `j < r` (§4.1).

The smallest change: state (a) and (b), which is what the three definitions are there for, and say in the module docstring which headline theorems are not statable and the carrier each lacks (a pre-bialgebra with cocycle in the Yetter–Drinfeld category for the bialgebra isomorphism `A ≅ R#_ξH` and for the bijection of §2.2; the twisted bialgebra `A^γ` for §3.1; the lifting as a presented Hopf algebra for §§4.1–4.2).

## C01 — The source locators are TeX labels, which a reader of the article cannot look up, and four of them are placed in the wrong section

Every `Source:` line cites labels of the arXiv TeX (`te: Rassoc`, `eq:YD6'`, …). The article prints numbers, and a reader holding the PDF or the journal version finds none of these names. By content, in arXiv v3: §0.1 is Definition 2.1, Lemma 2.3, Remark 2.4, Lemma 2.7, Remark 2.8; §1.1 is Definition 2.9, §2.2.1 with (5)–(8), Definition 2.5 with (2), Proposition 2.6 and (9); §1.2 is §§2.2.2–2.2.4 with (10), (13), (14); §1.3 is Theorem 3.7; §2.1 is Proposition 4.9; §2.2 is Lemma 4.5, Definition 4.7 with (24)–(25), (21)–(22), Theorem 4.10; §3.1 is Lemma 4.6, Theorem 4.11, Corollary 4.12; §3.2 is Corollary 4.13; §4.1 is Lemma 5.1, (30)–(32), Propositions 5.3, 5.6, 5.9, Corollaries 5.4, 5.5, 5.8, (34); §4.2 is Example 3.5 with (18). I matched these by statement, not by label, so please confirm them when replacing the labels.

The quantum linear space, the lifting presentation and the nonassociativity example are in §3 of the article (Definition 3.2, Proposition 3.3, Examples 3.4–3.5), not in §2 as the `Source:` lines of §§4.1 and 4.2 say.

## C02 — Layers 0–3 are stated in arbitrary characteristic, while the source assumes characteristic zero throughout, and the README does not say on what the wider statement rests

The Conventions say "arbitrary characteristic in Layers 0–3". The article's standing hypothesis (end of its Introduction) is characteristic zero "for simplicity", with the remark that many results hold more generally. The proofs printed in the article for Lemmas 2.3 and 2.7, Proposition 2.6, Theorem 3.7, Lemmas 4.5 and 4.6, Proposition 4.9 and Theorems 4.10 and 4.11 use no division, so I expect the wider statement to be right; but the pre-bialgebra structure on the coinvariants and the bialgebra isomorphism ω of §1.2 are quoted there from Schauenburg and from Ardizzoni–Menini–Ştefan and Ardizzoni–Menini–Stumbo, which the README does not cite. A sentence in the Conventions saying that the source assumes characteristic zero and that the proofs of the listed statements are characteristic-free, with a locator in those papers for §1.2, would let a reader check it.

## C03 — The monoidal equivalence of comodule categories is attributed to NonsymmetricTannakaReconstruction §4.2, which states the twisted fiber functor and its reconstructed bialgebra, not the equivalence

The Summary says §4.2 "owns … the resulting monoidal equivalence of finite right comodule categories", and §3.2 applies §4.2 to construct the equivalence between the comodules of A and of `A^γ`. §4.2 there proves that `J^σ` is a monoidal structure on the forgetful functor and that the bialgebra reconstructed from `(forget, J^σ)` is `H_σ`; the equivalence follows only together with its §2.2 (bialgebra reconstruction), and is stated outright, for Hopf algebras, in its §7.2. Cite NonsymmetricTannakaReconstruction §§2.2 and 4.2 on the *Needs:* line of §3.2 (and §7.2 if the Hopf case is meant), and reword the Summary sentence.

## C04 — "Thus α=γ_a*γ₁*γ₂ is a cocycle on A" in §4.1 uses a general lemma that no section states

The step from "γ₁ is a cocycle on A, γ₂ on `A^(γ₁)`, γ_a on `A^(γ₁*γ₂)`" to "the convolution product is a cocycle on A" is the article's Corollary 4.4 (through Lemma 4.3): for β a cocycle on A and γ a cocycle on `A^β`, `γ*β` is a cocycle on A. Layers 2–3 do not state it and NonsymmetricTannakaReconstruction §4.2 does not either. Add it as a sentence of §2.2 or §4.1 with these hypotheses and its locator.

## C05 — Two sentences of the description no longer describe the head

"it has not been compiled locally … CI validation is pending": the module `TauCetiRoadmap.CoalgebraProjectionCocycleDeformations.Suggested` builds at this head. "not claims of an existing Mathlib q-binomial API": true of Mathlib, but Tau Ceti has the Gaussian binomials (R01), so the sentence should say which library declarations §4.1 uses.

## N01 — The normalisation of `[m]_q!` in §4.1 has no witness

`[m]_q` is the Gaussian integer `1+q+…+q^(m−1)` here, not the symmetric quantum integer, and Tau Ceti has both. A Check with one value would pin it: `γ_a(x₂²,x₁²)=(1+q)a²` (the article's Example 5.10).

## N02 — Three terms are used before they are defined

`Z²_H(A,k)` in §2.2 (the H-bilinear normalized invertible 2-cocycles on A) is never introduced; "principal realization" in the Summary and §4.3 is not defined (degrees central in the group and characters of the whole group, as in Andruskiewitsch–Schneider); and the Conventions announce "Two source slips" and list three.

## N03 — The README has no reference list

The one source is given in the Conventions; Montgomery's lemmas (R02) and the papers behind §1.2 (C02) would need entries once they are cited.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 Ψ algebra isomorphism, inverse `ε_H∘f` | H=k; ABM Lemma 2.3 | H=k: Ψ=id; `ε_H(z₋₁)v(z₀)=v(z)` | agrees | none |
| 0.1 Φ_M homomorphism for composition | order of product | `Φ(α)Φ(β)(x⊗m)=x¹⊗α(x²)β(x³)m=Φ(α*β)` | homomorphism, not anti | none |
| 0.1 geometric inverse on connected coalgebra | n-th piece | ABM Remark 2.4: `(uε−f)^(n+1)=0` on Cₙ | agrees; filtration unowned | R02 |
| 1.1 splitting datum; cocycle axioms | ABM Def. 2.9, (2), (5)–(8) | `c_(R,H)(r⊗h)=r₋₁h⊗r₀` recomputed from (10), (13) with h=1 | agrees | R03 |
| 1.2 biproduct, τ, ω | A=H, π=σ=id; trivial datum | R=k·1; `ξ(r,s)=π(r)π(s)=ε(r)ε(s)` | agrees with (10), (13), (17) | none |
| 1.3 associativity criterion | ABM Thm 3.7 | (ii)⇔(iii) by Remark 2.8, (iii)⇒(i) by (6): no connectedness | agrees | R02 |
| 2.1 Ω, Ω′ | ABM Prop. 4.9 | `Ω′(v)(r#h,s#h′)=v(r,h·s)ε(h′)`; `ΩΩ′=id` | agrees | none |
| 2.2 bijection of cocycles | ABM Def. 4.7, Thm 4.10 | identity (24) with `Φ_R(ξ)`; normalization on `1_R`, `ε_R` | agrees; README corrects (25) | none |
| 3.1 twisted biproduct | ABM Thm 4.11, Lemma 4.6 | `ξ_v=(u_Hv)*ξ*Ψ(v⁻¹)`; `τ_γ=τ` | agrees | none |
| 3.2 associativity transport | ABM Cor. 4.13 | `Φ(u_Hv)Φ(Ψ(v⁻¹))=id ⇒ Φ(u_Hv)=Φ(Ψ(v))` | agrees | C03 |
| 4.1 Gaussian recursion and root value | n=2, j=1; r=3, k=3 | G(2,1)=1+Q; G(6,3)(q)=C(2,1)·1=2; G(r+k,k)(q)=1 for k<r | README right, ABM (31) wrong at k=r | R01 |
| 4.1 presentation of the twist | ABM Props 3.3, 5.9 | `x₂x₁=χ₁(g₂)x₁x₂`, `χ₁(g₂)=χ₁(g₁)=q` from `χ₂=χ₁⁻¹` | agrees | R02, C04 |
| 4.2 no associative coinvariants | (x₁,x₂,x₂), (x₂,x₁,x₁) | `τ(x₁x₂)=x₁x₂−β(g−1)`; differences `−β(q⁻²−1)x₂`, `a(1−q²)x₁`, `χ₁(g₁g₂)=q²` | README right; ABM signs wrong | none |
| 4.3 equivariant example | orders, action, ξ_v | \|G\|=3·25³=46,875; dim=125·46,875=5,859,375; `g_i⁵` acts by `ζ⁵=1`; `v+v⁻¹`: a−a=0 | agrees | human bullet |
| `SplittingDatum`, `IsHBilinear`, `IsHBalanced` | elaborated types against §§1.1, 2.1 | fields `πσ=id`, `π(σ(h)aσ(h′))=hπ(a)h′`; no binder lost | agree with README | R04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | left-left YD(K), braiding `v₋₁·w⊗v₀`, same convention |
| 1.1 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | |
| 1.2 (Check) | NonsymmetricTannakaReconstruction §5.4 | yes | yes | Radford's theorem for Hopf maps ι, π |
| 2.2 | NonsymmetricTannakaReconstruction §4.2 | yes | yes | cocycle identity and twist of its Conventions equal ABM (21) and `A^γ` |
| 3.1 | NonsymmetricTannakaReconstruction §4.2 | yes | yes | |
| 3.2 | NonsymmetricTannakaReconstruction §0.1 | yes | yes | monoidal forgetful functor |
| 3.2 | NonsymmetricTannakaReconstruction §4.2 | yes | in part | the equivalence needs its §2.2 as well (C03) |

- Source locators checked against the text: 37 labels of the README, matched by statement to the numbered items of ABM arXiv v3 (list in C01).
- Library declarations opened at the pin: `TauCeti.gaussianPoly`, `gaussianBinomial`, `gaussianBinomial_eq_zero_of_lt`, `gaussianBinomial_sq`, `quantumBinomial_add_left_eq`, `quantumBinomial_mul_add_mul_add`; Mathlib `LinearMap.convMul`, `BialgHom`.
- Cross-roadmap citations resolved: 7 (table above), all on main.
- Dependency check: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `Suggested.lean` elaborates with no warning; `#check` of the three declarations: no binder lost, nothing changed.
- One-tactic probe: no theorem in the file, nothing to probe. Scratch statements (a)–(c) of R04 elaborate.
- Downstream use: `A ≅ R#_ξH` for a splitting datum, 5 clauses: splitting datum → §1.1 and `SplittingDatum`; YD(H) → NonsymmetricTannakaReconstruction §5.4; braided tensor coalgebra → Conventions; pre-bialgebra with cocycle → §1.1; biproduct, τ, ω → §1.2.
- Downstream use: `(R#_ξH)^γ ≅ R^v#_(ξ_v)H` with `Z²_H(A,k)≃Z²_H(R,k)`, 5 clauses: cocycle and `A^γ` → NonsymmetricTannakaReconstruction §4.2; bilinear, balanced → §2.1; `Z²_H(R,k)` → §2.2; Φ, Ψ → §0.1; `R^v`, `ξ_v` → §3.1. Downstream use: the lifting as `(B(V)#k[Γ])^α`, 4 clauses: Nichols algebra and PBW basis → no provider (R02); Gaussian binomials → Tau Ceti (R01); γ_i, γ_a → §4.1; composition of twists → no section (C04).

Overlap check: read CoalgebraFiltrationsAndChevalley, PrincipalDiagonalHopfLiftings, HopfBiGaloisFoldings, HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, GenericQuantumGroupTensorCategories; Yetter–Drinfeld modules, Radford's theorem and cocycle twists: NonsymmetricTannakaReconstruction (cited); coradical filtration and Nichols algebras: CoalgebraFiltrationsAndChevalley (not cited, R02); existence of a deforming cocycle for principal diagonal liftings: PrincipalDiagonalHopfLiftings §3.3, a different statement from the explicit quantum-plane cocycle of §4.1; splitting data and pre-bialgebras with cocycle: this roadmap alone.

Source independence: 11 passages compared with 1 source, none shared beyond formulas; largest share ABM, 37 of 37 locators; contents compared with ABM: independent (Layer 1 merges its §§2.2 and 3, Layers 2–3 split its §4, Layer 4 joins §5.1 with Example 3.5 and omits §§5.2–5.3; the order is forced by the *Needs:* lines 1.1←0.1, 2.1←1.2, 3.1←2.2, 4.1←3.2).

Research link: The targets are the main results of Ardizzoni–Beattie–Menini (2010), which give explicit cocycles for the liftings of quantum linear spaces of Andruskiewitsch–Schneider (1998), known to be cocycle deformations by Masuoka (2008) and Grunenfelder–Mastnak; rests on the source's introduction.

Scope: mainstream mathematics — Ardizzoni–Beattie–Menini, Journal of Algebra (Elsevier), 2010, DOI 10.1016/j.jalgebra.2010.04.027, carries Layers 0–4.2; venue read from the arXiv record of 0906.0239 ("J. Algebra, to appear", related DOI). No cited author matches the pull request's author. §4.3 is a worked example derived from these results.

## Not verifiable

- The TeX labels themselves: only the PDF of arXiv:0906.0239v3 was readable, so each label was matched to a numbered item by its statement.
- The published pagination and numbering of the Journal of Algebra version: behind a paywall; the arXiv v3 text (dated after refereeing) was used.
- Schauenburg (2000) §6.1, Ardizzoni–Menini–Ştefan (2007) Theorem 3.64 and Ardizzoni–Menini–Stumbo (2007) Proposition 3.4, which the source quotes for §1.2: not cited by the README and not opened.
- Montgomery, Lemmas 5.2.10 and 5.3.2, behind §§0.1 and 1.3: not opened.

## Source issues

- **Error** in ABM at equation (31), p. 19: the source says the Gaussian binomial of r+k over k at a primitive r-th root of unity is 1 for k ≤ r; it should be for k < r, since at k = r the value is 2; affects nothing.
- **Misprint** in ABM at Example 2.10, p. 5: the source says the projection of the biproduct sends r#h to r times the counit of h; it should be the counit of r times h; affects nothing.
- **Misprint** in ABM at Definition 4.7, equation (25), p. 13: the source says the normalization uses the unit and counit of H; it should be the unit and counit of R; affects nothing.
- **Misprint** in ABM at §2.2.3, the action on the coinvariants, p. 7: the source says both Sweedler factors of h carry the index 1; it should be index 1 on the left and 2 under the antipode; affects nothing.
- **Misprint** in ABM at Example 3.5, p. 9: the source says the commutation term is a(g₁g₂−1) in one line and the final coefficient is a(q²−1); it should be a(1−g₁g₂) and a(1−q²); affects nothing.
- **Misprint** in ABM at the opening of §3, p. 8: the source says the multiplication is associative if Ψ(ξ) is the identity; it should be Φ(ξ); affects nothing.

## For the human reviewers

- §4.3 (README lines 334–387) is the contributor's own example: line 375 calls it "a new explicit specialization" that is "not a theorem asserted in that paper"; it has no source locator. The other ten sections are located in the Journal of Algebra article.
