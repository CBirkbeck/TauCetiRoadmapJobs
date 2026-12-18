# Review of HopfBiGaloisFoldings (pull request #6838 at 5bd951b)
**Verdict:** needs changes

**Summary.** Changes are needed: three findings. With the conventions the README fixes, the folded grading of §3.2 does not satisfy the Yetter–Drinfeld condition once Σ has an element of order greater than two (computed on the Heisenberg group of order 27); Layer 3 cites a supplier section for Nichols algebras over nonabelian groups that it does not contain; and the central quotient of §§1.4, 2.4 and 4.2 is also planned by HopfCentralQuotients §0.1. There are four small corrections and one format note, none blocking. Lentner's thesis could not be read, so its Theorems 1.6, 1.13 and 3.6 were checked only through their restatements; nothing is left for a human to decide.

## R01 (P1) — With the conventions of §§0.3 and 3.1, the grading of §3.2 gives `g·M̃_h = M̃_(g⁻¹hg)`, not `M̃_(ghg⁻¹)`, so `M̃` is not a Yetter–Drinfeld module when Σ has exponent greater than two

An implementer who follows §3.2 as written cannot prove its second claim, and §3.3 builds `B(M̃)#kG` on it.

The README fixes `τ(g,h)=s(g)s(h)s(gh)⁻¹`, `σ_t=t∘τ` (§0.3, line 36), the action `g·_σ x_h=σ(g,h)σ(h,g)⁻¹ g·x_h` and `u_t:F_(σ_t)(M)≅M` (§3.1, line 114), and `M_h^p={x∈M_h | u_t(x)=t(p)x}`, `M̃_g=M_(πg)^(g s(πg)⁻¹)` (§3.2, line 122). Since `u_t` is a morphism out of `F_(σ_t)(M)`, for `x∈M_h^p` one gets `u_t(g·x)=σ_t(g,h)⁻¹σ_t(h,g)·t(p)·g·x`. In `G`, `[s(g),s(h)]=τ(g,h)τ(h,g)⁻¹`, so `σ_t(g,h)σ_t(h,g)⁻¹=t([g,h])` and `g·M_h^p=M_h^([g,h]⁻¹p)`. The stated grading needs `M_h^([g,h]p)`, because `ghg⁻¹=[g,h]h`. The two agree only when `[g,h]²=1`.

Instance: `Γ=C₃×C₃=⟨a,b⟩`, `G` the Heisenberg group of order 27 with `s(aⁱbʲ)=AⁱBʲ`, `[A,B]=z`, `Σ=⟨z⟩`, `t(z)=ω` a primitive cube root. Take `M=kx₀⊕kx₁⊕kx₂` in degree `b` with `a·xᵢ=ωⁱc·xᵢ` and `u(xᵢ)=xᵢ₊₁`; then `u(a·_σ xᵢ)=ω^(i+1)c·xᵢ₊₁=a·u(xᵢ)`, so this is folding data. The vector `v=x₀+x₁+x₂` has `u(v)=v`, so `v∈M̃_B`. But `a·v=c(x₀+ωx₁+ω²x₂)` has `u`-eigenvalue `ω²=t(z⁻¹)`, so `A·v∈M̃_(z⁻¹B)`, while `ABA⁻¹=zB`. The examples of ALS all have Σ of order two, where the two gradings coincide.

Smallest change: invert one convention, for example define `M_h^p` by `u_t(x)=t(p)⁻¹x` (equivalently `M̃_g=M_(πg)^(s(πg)g⁻¹)`), and use the same choice for the generator images in §3.3 and the reindexing in §3.4. The order-27 instance above would serve as a Check; the `C₃` worked example on idempotents does not see this sign.

## R02 (P2) — Layer 3 cites HopfologicalAlgebra §7.3 for Nichols algebras and bosonizations over the nonabelian group `G`, which that section does not state

§§3.1–3.3 need `B(M)` for an arbitrary finite-dimensional Yetter–Drinfeld module over `kΓ` and `B(M̃)#kG` over the nonabelian `G`, and list HopfologicalAlgebra §7.3 for it (lines 118, 126, 134; contract at line 183). That section builds the bicharacter-braided category of `G`-graded spaces for abelian `G` only, and "Nichols algebras in the finite diagonal cases used here", namely `k[d]/(d^N)`. NonsymmetricTannakaReconstruction §5.4 gives Yetter–Drinfeld modules and the bosonization `R#K` over any Hopf algebra, but not `B(V)`.

The general `B(V)=T(V)/I` over the Yetter–Drinfeld category of §5.4 is CoalgebraFiltrationsAndChevalley §3.1, which this pull request already depends on. Add it to the `*Needs:*` lines of §§3.1–3.3 and to the contracts. The same contract paragraph (line 195) says that roadmap's "§§1.1 and 3.1 supply Hopf coradical filtrations"; at its head §1.1 is pointedness and the Taft–Wilson layer, §3.1 is Nichols algebras, and the coradical filtration is §0.2. §4.1 (line 152) should cite §0.2 for the filtration.

## R03 (P2) — The quotient of a finite-dimensional Hopf algebra by a central group algebra, with its coinvariants, dimension and faithful flatness, is planned both here and in HopfCentralQuotients §0.1

§2.4 says "Construct the required faithful-flat and canonical-map comparisons here" for `H=A/(k^K)^+A` (line 104), §1.4 proves the same statements for the reconstructed `A`, and §4.2 applies them to "a specified central Hopf inclusion kΣ" (line 156). HopfCentralQuotients §0.1, an open roadmap, constructs `H/(k[A])⁺H` for a central finite group `A` of grouplikes and proves the coinvariant and exact-sequence statements, `dim K=dim H/|A|` and faithful flatness. For abelian `K` (so `k^K≅k[K̂]`), which is the case of Layers 3 and 4, these are the same object with two owners, and neither roadmap names the other.

Smallest change: either cite HopfCentralQuotients §0.1 in §§2.4 and 4.2 for the quotient, coinvariants, dimension and flatness and keep here only what it lacks (the bi-Galois property of the blocks `e_tA`, the canonical map, the case of nonabelian `K`), adding it to the suppliers this pull request depends on; or say in the scope section, in one clause, that the statement here is for a central `k^K` with `K` arbitrary and that HopfCentralQuotients is to cite it.

## C01 — HopfologicalAlgebra §2.1 is cited for "rigid representation categories", which it takes from QuantumGroups §8.5

The contract (line 183) and §2.1's `*Needs:*` (line 84) use HopfologicalAlgebra §2.1 for rigidity of `Rep(A)`. That section extends the monoidal structure to all modules and fixes the dual action; the category of finite-dimensional modules with its duals is `FiniteHopfModuleCat k H` of QuantumGroups §8.5, which it consumes. Cite QuantumGroups §8.5 beside it.

## C02 — Character separation and the count `|Hom(Σ,kˣ)|=|Σ|` over a general field are already in Mathlib

§0.3 asks to "Include character separation, orthogonality, cardinality and inversion over k" and the contract (line 199) describes Mathlib's material as complex-analytic. At the pin, `CommGroup.exists_apply_ne_one_of_hasEnoughRootsOfUnity` and `CommGroup.card_monoidHom_of_hasEnoughRootsOfUnity` (Mathlib `GroupTheory/FiniteAbelian/Duality`) give separation and cardinality for any commutative monoid with enough roots of unity. Cite them in the contract; orthogonality, the idempotents and the Hopf isomorphism `kΣ≅k^(Σ̂)` remain targets.

## C03 — Neither theorem of `Suggested.lean` is a headline, and the second is stated over ℂ where the README works over `k`

`blockIdempotent_mul_of_ne` closes with one call of `aesop` after unfolding, so it asks an implementer for nothing. `fourierIdempotent_mul_self` is one clause of §0.3 for `k=ℂ`; the same statement elaborates for `[Field k] [CharZero k]` and `t : Σ →* kˣ`, and §0.3 itself says complex statements are no substitute. Would you mark the first as a sanity check (or move it to the README as a Check) and state the second over `k`, together with orthogonality for `t≠u`, which is what §1.1 and §3.3 use?

## C04 — The module docstring does not say which headline theorems are not statable and what each lacks

It says only that the reconstruction is a "construction target". At the pins the missing carriers are: bi-Galois objects and the cotensor product of bicomodule algebras (Tau Ceti has right comodule algebras only), a Hopf algebra structure on the function algebra `K → k`, and Nichols algebras of Yetter–Drinfeld modules. Name the headlines (the Hopf algebra of a coherent system, its central exact sequence and graded representation category, the inverse reconstruction, `A≅B(M̃)#kG`) with these carriers, so that a reader can tell when each becomes statable.

## N01 — The sources are cited by labels of their TeX files, which a reader of the arXiv PDF cannot find

By content, in ALS v1: `lem:sigma` is Lemma 3.1, `def:folding-data` Definition 3.2, `lemma:folding-data` Remark 3.4, `subec:folding-data` §3.2, `thm_NicholsFolding` Theorem 3.6, `thm:folding` Theorem 3.7 with Remark 3.8 after it, "Foldings of liftings" §6.3, the doubled `A₂` case Example 6.5. In L v3: `def_TwistedSymmetryWithRespect` Definition 3.2, `def_TwistedSymmetryGroup` Definition 3.5, `sec_Construction` §3.2, `thm_Construction` Theorem 3.6, `cor_braidingIsomorphic` Corollary 3.8, the remark after it Remark 3.9. In FMM v1: `th:tensorpb` Theorem 2.7, `le:inv-examples` Lemma 4.1, `th:bigal-pseudonat` Theorem 4.5. The printed numbers would serve every reader.

## Questions for the author

- §2.4 states the inverse reconstruction for a central `k^K` with `K` any finite group. ALS §6.3 states it for a central subgroup Σ, that is for abelian `K`. Does Theorem 3.6 of the thesis cover nonabelian `K`? The thesis could not be read here.
- ALS Theorem 3.7 is stated without proof and its coproduct uses `(id⊗u_t″)Δ_H`. After the sign of R01 is settled, which block family of an eigenvector `x∈M^p` is the skew-primitive generator of degree `p·s(h)` in §3.3? This was not computed.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `dim B=dim H` | `B⊗B≅B⊗H`, `B≠0` | `(dim B)²=dim B·dim H` | holds | none |
| 0.3 idempotents | `Σ=C₃`; general Σ | `p·e_t=t(p)e_t`; `e_t e_u=δ_(t,u)e_t`; image of `e_t` in `k^(Σ̂)` is `δ_t` | holds | none |
| 0.3 cocycle and commutator | Heisenberg order 27 | `τ(a,b)=1`, `τ(b,a)=z⁻¹`, `[A,B]=z=τ(a,b)τ(b,a)⁻¹` | holds | none |
| 1.1 `dim A` | blocks | `Σ_t dim B_t=|K|·dim H` | holds | none |
| 1.2 coproduct, counit | `1_A`; `K=C₃`; `H=k` | `Δ(1)=Σ_(u,v)e_u⊗e_v=1⊗1`; `(ε⊗id)Δ|B_t=(ε_H⊗id)δ_(1,t)=id`; `Δ(e_1)` three terms | holds; ALS Thm 3.7 and §6.3 agree | none |
| 1.3 antipode | block `t≠1`; `t=1` | `S(b_u)b_v∈B_(u⁻¹)B_v=0` unless `uv=1`; on `B_1` sum lies in `⊕_u B_u`, equals `ε_H·1_A` | consistent; construction itself in the thesis | none |
| 1.4 exact sequence | general | `ker π=⊕_(t≠1)B_t=(k^K)⁺A`; coinvariants of `δ_(t,1)` are `k·e_t`; `A⊗_(k^K)A=⊕_t B_t⊗B_t` | holds; L Remark 3.9 | R03 |
| 2.1 grading | `V_u⊗W_v` | `e_t` acts through `Σ_(uv=t)e_u⊗e_v`, so degree `uv`; `H=k` gives `Vec_K` | holds; ALS Remark 3.8 | C01 |
| 2.2 invertible bimodules | FMM Lemma 4.1, Thm 2.7(c) | `(L□_B K)-Mod≃L-Mod⊠K-Mod` for `L` Galois | source supports | none |
| 2.3 balanced product | FMM Thm 2.7, Cor 4.9 | kernel of `BiGal(H)→BrPic` is `InnbiGal(H)` | source supports; coherence is a target here | none |
| 2.4 inverse | abelian `K` | `e_1A≅A/(1−e_1)A=A/(k^K)⁺A`; blocks nonzero by freeness over `k^K` | holds; nonabelian `K` not in ALS | R03, question |
| 3.1 `F_σ` | abelian Γ | `b_σ(g,h)=σ(g,h)/σ(h,g)` equals ALS `σ(hgh⁻¹,h)σ⁻¹(h,g)`; `F_ηF_σ=F_(ησ)` | holds; ALS §3.1, Def 3.2 | R02 |
| 3.2 folded module | Heisenberg order 27, `Σ=C₃` | `A·v` has eigenvalue `t(z⁻¹)`; needed `t(z)`; `z⁻¹B≠zB` | fails | R01 |
| 3.3 degree zero | `kG e_t` | `s(g)s(h)e_t=σ_t(g,h)s(gh)e_t`, so `kG≅⊕_t k_(σ_t)Γ` | holds; ALS Thm 3.7 | R01, R02 |
| 3.4 split check | `τ=1`, `u=id` | all of `M` has `p=1`, so `M̃_g≠0` only for `g=s(πg)`; `A=H⊗k^(Σ̂)≅H⊗kΣ` | holds | none |
| 4.1 filtered systems | ALS §6.3 | `gr A′=⊕gr B′_t≅⊕B_t` given the stated comparisons | supported as hypotheses state | R02 |
| 4.2 doubled `A₂` | ALS Example 6.5 | change of basis `x_i=z_i±q_ij z_ī`; μ symmetric, λ antisymmetric | matches source | R03 |
| `blockIdempotent_mul_of_ne` | one-tactic probe | closes by `aesop` with the definition unfolded | padding | C03 |
| `fourierIdempotent_mul_self` | `simp` probe; general field | not closed by `simp`; general-`k` form elaborates | true, ℂ only | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §§7.1–7.2 | yes | yes | bi-Galois objects, cotensor, equivalence |
| 0.1 | HopfologicalAlgebra §1.2 | yes | yes | `antipode_bijective` |
| 1.3 | HopfologicalAlgebra §1.2 | yes | yes | |
| 2.1 | HopfologicalAlgebra §2.1 | yes | partly | rigidity is QuantumGroups §8.5 (C01) |
| 2.1 | FiniteTensorAndExactModuleCategories §§0.1–0.2, 1.1 | yes | yes | |
| 2.2 | FiniteTensorAndExactModuleCategories §§1.1, 2.1–2.2 | yes | yes | exactness by projectivity |
| 2.2 | TensorMoritaAndCentres §§2.1–2.2 | yes | yes | balanced products, inverse witnesses |
| 2.2 | NonsymmetricTannakaReconstruction §7.2 | yes | yes | |
| 2.3 | TensorMoritaAndCentres §2.1 | yes | yes | |
| 3.1 | NonsymmetricTannakaReconstruction §§4.2, 5.4, 7.1–7.2 | yes | yes | twists, Yetter–Drinfeld modules, `R#K` |
| 3.1 | HopfologicalAlgebra §7.3 | yes | no | one-generator Nichols algebras only (R02) |
| 3.2 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | |
| 3.2 | HopfologicalAlgebra §7.3 | yes | no | abelian group only (R02) |
| 3.3 | HopfologicalAlgebra §7.3 | yes | no | abelian group only (R02) |
| 3.4 | FiniteTensorAndExactModuleCategories §0.4 | yes | yes | Deligne product |
| 4.1 | PrincipalDiagonalHopfLiftings §§0.2–0.3, 3.2–3.3 | yes, at its open head | yes | cleft sections, left Hopf algebra, `u(λ)`, exhaustion |
| 4.1 | CoalgebraFiltrationsAndChevalley §§1.1, 3.1 | yes, at its open head | no | coradical filtration is §0.2 (R02) |
| 4.2 | PrincipalDiagonalHopfLiftings §§1.2, 3.2–3.3 | yes, at its open head | yes | normalized parameters |

- Source locators checked against the text: 21 (ALS 12, L 5, FMM 4), all by content since the README gives TeX labels.
- Library declarations opened at the pin: Mathlib `GroupTheory/FiniteAbelian/Duality` (two theorems), `RingTheory/HopfAlgebra/MonoidAlgebra` (instance), `RingTheory/Idempotents`; Tau Ceti `Algebra/Bialgebra/ComoduleAlgebra` (no bi-Galois or cotensor declaration found).
- Cross-roadmap citations resolved: 18 rows above; four suppliers on main, two at their open heads.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 42 roadmaps, 137 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with two `sorry` warnings and nothing else. The four elaborated types were compared with §§0.3 and 1.1; no binder lost.
- Downstream use: the Hopf algebra of a coherent system (thesis Theorem 1.6, from ALS §6.3), 6 clauses: `k` → Conventions; `H` → Mathlib `HopfAlgebra`; `B_t` bi-Galois → NonsymmetricTannakaReconstruction §7.1; `B_t□_H B_u` as bicomodule algebra → §0.1 on its §7.2; coherent `δ` → §0.2; Hopf structure → §§1.1–1.3. Not statable at the pins (C04).
- Downstream use: `A≅B(M̃)#kG` (ALS Theorem 3.7), 5 clauses: central extension and `σ_t` → §0.3; folding data → §3.1; `M̃` → §3.2 (R01); `B(M̃)` over `G` → CoalgebraFiltrationsAndChevalley §3.1, not cited (R02); isomorphism → §3.3.
- Downstream use: `Rep(A)` is faithfully `K`-graded with neutral component `Rep(H)` (ALS Remark 3.8), 3 clauses: components → §2.1; neutral component → §§1.4, 2.1; invertible bimodules → §§2.2–2.3 on FMM.

Overlap check: read PrincipalDiagonalHopfLiftings, CoalgebraFiltrationsAndChevalley, HopfCentralQuotients, NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, FusionExtensionsAndBrauerPicard; bi-Galois objects and cotensor: NonsymmetricTannakaReconstruction §§7.1–7.2 (cited); Nichols algebras: CoalgebraFiltrationsAndChevalley §3.1 (R02); central group-algebra quotient: HopfCentralQuotients §0.1 and here (R03); invertible bimodule components of a grading: FusionExtensionsAndBrauerPicard §2.1 for fusion categories, here for `Rep` of a finite Hopf algebra (scope section names it).

Ownership against open pull requests was checked with the search over open heads; DiagonalNicholsAlgebrasAndPointedGeneration and ArithmeticNicholsRigidity share no object stated here.

Source independence: 14 passages compared with 3 sources, none shared beyond formulas; largest share ALS, 17 of 30 source citations; contents compared with ALS (§3.1, §3.2, Remark 3.8, §6.3 against Layers 3, 0 and 3, 2, 1 and 4): independent.

Research link: Layers 1–3 are the folding construction of Lentner (thesis 2012; J. Algebra 2014) as used by Angiono–Lentner–Sanmarco (2023) to classify pointed Hopf algebras over nonabelian groups; Layer 2 is the Hopf case of invertible bimodule categories of Femić–Mejía Castaño–Mombelli (2014). Rests on the sources read.

Scope: mainstream mathematics — Angiono–Lentner–Sanmarco, Proc. London Math. Soc. 127 (2023) 1185–1245; Lentner, J. Algebra 419 (2014) 1–33; Femić–Mejía Castaño–Mombelli, J. Pure Appl. Algebra 218 (2014) 2096–2118; venues verified in Crossref metadata. No cited author matches the pull request's author.

## Not verifiable

- Lentner, *Orbifoldizing Hopf- and Nichols algebras* (LMU dissertation, 2012), Theorems 1.6, 1.13, 3.6: no legal copy found through the sources service; checked only as restated in ALS §6.3 and L Remark 3.9. The antipode formula of §1.3 and the nonabelian-`K` case of §2.4 rest on it.
- Schauenburg, Comm. Algebra 24 (1996): not opened; used only through NonsymmetricTannakaReconstruction §§7.1–7.2 and FMM §4.
- EGNO §§7.12, 7.16, 8.24: not opened; cited for context only.
- The TeX labels themselves: only the PDFs were read (N01).

## Source issues

- **Error** in ALS at Theorem 3.6 with §§3.1–3.2, printed pp. 13–15: the source says that with `u_t:F_(σ_t)(M)→M` and eigenspaces `u_t(m)=t(p)m` the grading `M̃_g=M_ḡ^(g s(ḡ)⁻¹)` is Yetter–Drinfeld; it should be the inverse eigenvalue or inverse index, since `g·M^p=M^([g,h]⁻¹p)`; affects a stated result.

## For the human reviewers

- none
