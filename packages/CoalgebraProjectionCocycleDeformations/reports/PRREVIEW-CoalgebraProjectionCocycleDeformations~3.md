# Review of CoalgebraProjectionCocycleDeformations (pull request #6854 at 639a06c)
**Verdict:** accepted

**Summary.** Accepted: no finding. The four findings of the previous review are repaired, and every formula of the twelve sections was compared again with Ardizzoni–Beattie–Menini (arXiv v3) and agrees, including the README's six corrections of the source and the three Lean theorems. There are three small corrections (an index inherited from the source's own inconsistency in §4.1, the missing `core` key, and a missing need of §1.3) and four format notes, none blocking. One fact is left for the human reviewers: §4.3 is the contributor's own worked example, derived from the published results and labelled as such.

## C01 — In §4.1 the displayed linking relation is the lifting of Proposition 3.3 with a₂₁=a, not a₁₂=a

An implementer who defines the family of liftings by the relation of [ABM, Proposition 3.3] and then reads "the lifting of [ABM, Proposition 3.3] with a_12=a" (§4.1, line 405) gets a different algebra from the one displayed three lines above. Proposition 3.3 prints `x_i x_j = χ_j(g_i) x_j x_i + a_ij(1 − g_i g_j)`. With (i,j)=(2,1) this is `x₂x₁ = χ₁(g₂)x₁x₂ + a₂₁(1−g₁g₂) = q x₁x₂ + a₂₁(1−g₁g₂)`, so the README's relation `x₂x₁=q x₁x₂+a(1−g₁g₂)` has a₂₁=a. With (i,j)=(1,2) it is `x₁x₂ = q⁻¹x₂x₁ + a₁₂(1−g₁g₂)`, i.e. `x₂x₁ = q x₁x₂ − q a₁₂(1−g₁g₂)`, so a₁₂=−q⁻¹a, in agreement with the source's own rule `a_ji = −χ_j(g_i)⁻¹ a_ij`. The source writes "a₁₂ = a" in Examples 3.4–3.5 beside the relation with a₂₁, and the README inherits that. The displayed presentation is right and is what Proposition 5.9 proves; only the index is off. Write "with a_21=a (equivalently a_12=−q⁻¹a)", and the slip can join the list in the Conventions.

## C02 — `metadata.toml` lacks `core = true`

The file holds only `topic = "math.QA"`. The roadmap is algebra (Hopf algebras), and its neighbours on main with the same topic (NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles, QuasiHopfAlgebrasAndTwists) carry `core = true`. Without the key, workers that choose core roadmaps pass this one over. Add the line `core = true` after the topic.

## C03 — The route named for §1.3 uses the biproduct of §1.2, which its *Needs:* line does not list

§1.3 says "The forward implication is the coradical induction of the source" and lists `*Needs:* §§0.1, 0.2, 1.1` (line 235). The induction in the proof of [ABM, Theorem 3.7] is carried out inside `R#_ξH`: it expands `(r#1)(s#1)` by (13), applies `id_R⊗ε_H` by (15), and uses the associativity of the product of `R#_ξH` on `(r#1)(s#1)(t#1)`. Those are the bialgebra laws of §1.2, so an implementer following the named route is blocked until §1.2 is done. Add §1.2 to the line (no cycle arises: §1.2 needs only §1.1).

## N01 — "following Ardizzoni, Beattie and Menini" in the Summary (line 6)
A roadmap does not say it follows a source. "the theory of Ardizzoni, Beattie and Menini" or "(Ardizzoni–Beattie–Menini)" says the same without it.

## N02 — `SplittingDatum`, `mulInclusion` and `IsTwoCocycle` (as a structure) are declared in `Suggested.lean` but §§1.1, 1.2 and 2.2 do not name them
The README names the other six declarations where it states them; naming these three in the same way lets each Lean name be matched to its prose statement.

## N03 — The entry [ABM] in the References gives "J. Algebra (2010)" without volume and pages
It is J. Algebra 324 (2010), no. 4, 673–705.

## N04 — The braided tensor coproduct of the Conventions has no computed witness
The Checks of §0.1 say that it "is not replaced by the ordinary one" without a value. One that tells them apart: for H=k[Γ] and primitive x, y of degrees g, h in R, `Δ_C(x⊗y)` contains the term `(1⊗g⋅y)⊗(x⊗1)`, where the ordinary tensor coalgebra has `(1⊗y)⊗(x⊗1)`.

## Questions for the author

- §4.3 identifies the Nichols algebra of a Yetter–Drinfeld module over the nonabelian `k[G]` with the quantum linear space "with the same braiding". That uses the fact that B(V) depends, as a braided Hopf algebra, only on the braided vector space (V,c). Is CoalgebraFiltrationsAndChevalley §3.1 ("transport under braided equivalence") meant to provide it? I could not tell from that section whether its transport covers the passage from `YD(k[G])` to the diagonal braided vector space, since that passage is not an equivalence of categories.

## Earlier findings

- R01 (Gaussian binomials planned again): repaired. §4.1 now reads "The Gaussian binomials are Tau Ceti's: G(n,j)=`TauCeti.gaussianBinomial` q n j", and keeps only three identities the pinned library lacks; all fifteen cited declarations exist at the pin.
- R02 (coradical filtration, Nichols algebra and PBW basis unowned): repaired. §0.2 is new and cites "the coradical filtration (Cₙ) of CoalgebraFiltrationsAndChevalley §0.2", with the two facts from Montgomery stated; §§4.1 and 4.3 cite CoalgebraFiltrationsAndChevalley §3.1 and DiagonalNicholsAlgebrasAndPointedGeneration §4.1, and the description names both as dependencies.
- R03 (bijective antipode): repaired. "H is a Mathlib `HopfAlgebra`; its antipode is not assumed bijective", with bijectivity kept for the Checks of §1.2 and for Layer 4.
- R04 (`Suggested.lean` states no theorem): repaired. Three theorems are stated, and the module docstring lists the headline theorems that are not statable with the carrier each lacks.
- C01–C05 and N01–N03 of that review: all applied (printed numbers in place of TeX labels; the characteristic paragraph in the Conventions; §3.2 cites NonsymmetricTannakaReconstruction §§0.1, 2.2, 4.2; the composition lemma in §2.2; the description rewritten; the Check on `[2]_q!`; `Z²_H` and "principal" defined; a reference list).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 Ψ, Φ_M, Remark 2.4(ii) | ABM Def. 2.1, Lemmas 2.3, 2.7, Remark 2.8 | `Φ(α)Φ(β)(x⊗m)=x¹⊗α(x²)β(x³)m=Φ(α*β)(x⊗m)`; `Ψ⁻¹(f)=ε_H f` | agrees | none |
| 0.2 connected coalgebras | n=1; x=1_C; k[G] | `Δ1−1⊗1−1⊗1=−1⊗1∈C₀⊗C₀`; `γ(1_C)=0` so `γ^(n+1)=0` on Cₙ; coradical of k[G] is k[G] | agrees with ABM Remark 2.4(i) | none |
| 1.1 splitting datum, axioms (5)–(8) | ABM Def. 2.9, (2), (5)–(8); biproduct with h=1 | both sides of (5) on `(r#1)(s#1)`: `m(z¹)₋₁ξ(z²)⊗m(z¹)₀ = ξ(z¹)(z²)₋₁⊗m((z²)₀)`, so `c_(R,H)(r⊗h)=r₋₁h⊗r₀` | agrees | none |
| 1.2 biproduct, τ, ω; `bijective_coinvariants_mulInclusion` | general datum; A=H, π=σ=id; trivial datum | `ω⁻¹ω(r⊗h)=τ(r₁)⊗π(r₂)h=r⊗h`; `ωω⁻¹(a)=a₁σ(Sπ(a₂)π(a₃))=a`; A=H: R=k1; trivial: `ξ=ε⊗ε` | true for every Hopf H, no bijective antipode | none |
| 1.3 associativity criterion | ABM Thm 3.7, Remarks 2.8, 2.11 | (ii)⇔(iii) and (iii)⇒(i) use no connectedness; (i)⇒(ii) computed in `R#_ξH` by (13), (15) | agrees | C03 |
| 2.1 Ω, Ω′ | ABM Prop. 4.9 | `Ω′(v)(r#h,s#h′)=v(r,h⋅s)ε(h′)`; `ΩΩ′(v)(r,s)=v(r,s)` | agrees | none |
| 2.2 Lemma 4.5(i); `IsTwoCocycle.isHBalanced_of_isHBilinear` | (21) at y=σ(h) | LHS `ε(h₁)ε(z₁)γ(x,σ(h₂)z₂)=γ(x,σ(h)z)`; RHS `ε(x₁)ε(h₁)γ(x₂σ(h₂),z)=γ(xσ(h),z)` | true; Lean field `cocycle` evaluates to (21) on x⊗y⊗z | none |
| 2.2 composition lemma and bijection | ABM Lemma 4.3, Cor. 4.4, Def. 4.7, Thm 4.10 | `(B^β)^γ=B^(γ*β)`; convolution of H-bilinear maps: factor `ε(h₁)ε(h₂)=ε(h)`; (25) with 1_R, ε_R | agrees; README corrects (25) | none |
| 3.1 twisted biproduct | ABM Lemma 4.6, Thm 4.11, Cor. 4.12; §4.3 instance | `ξ_v=(u_Hv)*ξ*Ψ(v⁻¹)`; instance: `a(1−g_i⁵)` against `ε` for the plain conjugate | agrees; Check true | none |
| 3.2 associativity transport | ABM Cor. 4.13 | `Φ(ξ_v)=Φ(u_Hv)Φ(ξ)Φ(Ψ(v))⁻¹=PΦ(ξ)P⁻¹` when `Φ(Ψv)=Φ(u_Hv)=P` | agrees | none |
| 4.1 Gaussian identities; `gaussianBinomial_add_self_eq_one` | a=b=j=1; a=2,b=1,j=2; n=2,k=1; r=2,k=1,2; r=3,k=3 | `q+1=G(2,1)`; `(1+q)q+1=G(3,2)`; `(1+q⁻¹)q=1+q`; `G(3,1)(−1)=1`; `G(4,2)(−1)=2`; `G(6,3)(ω)=2` | README right, ABM (31) wrong at k=r | none |
| 4.1 cocycles and presentation | ABM (33), (34), Props 5.3, 5.6, 5.9, Prop. 3.3 | H-linearity: `χ₁^r=1`, `χ₂^mχ₁^m=1`; `x₂x₁=χ₁(g₂)x₁x₂+a₂₁(1−g₁g₂)`, `χ₁(g₂)=q` | presentation agrees; index is a₂₁ | C01 |
| 4.2 no associative coinvariants | (x₁,x₂,x₂), (x₂,x₁,x₁) | `τ(x₁x₂)=x₁x₂−β(g−1)`; differences `−β(q⁻²−1)x₂` and `a(1−q²)x₁`; `χ₁(g)=q²`, `χ₂(g)=q⁻²` | README right; ABM signs wrong | none |
| 4.3 equivariant example | orders, action, braiding, v, ξ_v | `|G|=3·25³=46,875`; `125·46,875=5,859,375`; `q_ii=ζ`, `q_ij=1`; `v(g_j⋅,g_j⋅)`: factor `ζ^5=1`; `ξ_v=a−a g_i⁵`; `m^v`: `a−a=0` | agrees | human bullet |
| `SplittingDatum`, `coinvariants`, `mulInclusion`, `IsHBilinear`, `IsHBalanced`, `IsTwoCocycle` | elaborated types against §§1.1, 1.2, 2.1, Conventions; instance A=H | fields `πσ=id`, `π(σ(h)aσ(h′))=hπ(a)h′`; eqLocus of `(id⊗π)Δ` and `a↦a⊗1`; `r⊗h↦rσ(h)`; `(id, id)` elaborates as a datum | agree with README; no binder lost | N02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | NonsymmetricTannakaReconstruction §5.4 | yes, main | yes | left-left YD(K), `δ(h⋅v)=h₁v₋₁S(h₃)⊗h₂⋅v₀`, braiding `v₋₁⋅w⊗v₀` |
| 0.2 | CoalgebraFiltrationsAndChevalley §0.2 | yes, open head | yes | wedge filtration, exhaustion, `Δ(Cₙ)⊆ΣCᵢ⊗Cⱼ` |
| 1.1 | NonsymmetricTannakaReconstruction §5.4 | yes | yes | |
| 1.2 (Check) | NonsymmetricTannakaReconstruction §5.4 | yes | yes | Radford's theorem for Hopf maps ι, π |
| 2.2 | NonsymmetricTannakaReconstruction §4.2 | yes | yes | its cocycle identity and twist equal ABM (21) and `A^γ` |
| 3.1 | NonsymmetricTannakaReconstruction §4.2 | yes | yes | |
| 3.2 | NonsymmetricTannakaReconstruction §§0.1, 2.2, 4.2 | yes | yes | `J^σ`, reconstructed bialgebra `H_σ`, reconstruction equivalence, right comodules |
| 4.1 | CoalgebraFiltrationsAndChevalley §3.1 | yes, open head | yes | `B(V)=T(V)/I` over YD of NonsymmetricTannakaReconstruction §5.4 |
| 4.1 | DiagonalNicholsAlgebrasAndPointedGeneration §4.1 | yes, open head | yes | `x_ix_j=q_ijx_jx_i` (i<j), `q_ij=χ_j(g_i)`: `x₁x₂=q⁻¹x₂x₁`; bounded monomial basis, dimension ∏N_i |
| 4.3 | CoalgebraFiltrationsAndChevalley §3.1 | yes, open head | yes | arbitrary YD modules; see the question above |
| 4.3 | DiagonalNicholsAlgebrasAndPointedGeneration §4.1 | yes, open head | yes | N_i=5, q̃_ij=1 |

- Source locators checked against the text: all 33 locators into ABM (arXiv:0906.0239v3, read in full), each at its printed number; the six slips listed in the Conventions confirmed at ABM lines 243, 328–335, 381, 448–451, 829 and 1428.
- Library declarations opened at the pin: the fifteen Tau Ceti names of §4.1 (`TauCeti/RingTheory/Polynomial/GaussianBinomial/Basic.lean`, `TauCeti/Algebra/Ring/QPochhammer/Basic.lean`, `TauCeti/QuantumGroups/QuantumInteger/{Gaussian,Vandermonde,Lucas,Factorial}.lean`); no Gaussian-normalised Chu–Vandermonde, inverse-q identity or root-of-unity value there; no Yetter–Drinfeld modules, coradical filtration, Nichols algebra or bialgebra cocycle twist in either pinned library.
- Cross-roadmap citations resolved: 11 (table above): 7 on main, 4 at the heads of the open pull requests that add the two suppliers.
- Dependency check: `depcheck: 102 roadmaps, 439 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the two open suppliers read at their heads.
- Automatic checks: all passed. `Suggested.lean` elaborates with `sorry` the only warning; elaborated types of the nine declarations compared with the README, nothing lost. One-tactic probe (`simp`, `rfl`, `infer_instance`, `exact?`) closes none of the three theorems.
- Downstream use: `A ≅ R#_ξH` for a splitting datum, 5 clauses: splitting datum → §1.1 and `SplittingDatum`; YD(H) → NonsymmetricTannakaReconstruction §5.4; braided tensor coalgebra → Conventions; pre-bialgebra with cocycle → §1.1; biproduct, τ, ω → §1.2 (linear core in Lean).
- Downstream use: `Z²_H(A,k)≃Z²_H(R,k)` and `(R#_ξH)^γ≅R^v#_(ξ_v)H`, 5 clauses: cocycle and `A^γ` → NonsymmetricTannakaReconstruction §4.2; bilinear, balanced → §2.1; `Z²_H(R,k)` → §2.2; Φ, Ψ → §0.1; `R^v`, `ξ_v` → §3.1. Downstream use: the lifting as `(B(V)#k[Γ])^α`, 4 clauses: Nichols algebra → CoalgebraFiltrationsAndChevalley §3.1; monomial basis → DiagonalNicholsAlgebrasAndPointedGeneration §4.1; Gaussian binomials → Tau Ceti; composition of twists → §2.2.
- Filed text: none found.

Overlap check: read PrincipalDiagonalHopfLiftings, ArithmeticNicholsRigidity, HopfBiGaloisFoldings, CoalgebraFiltrationsAndChevalley, DiagonalNicholsAlgebrasAndPointedGeneration, NonsymmetricTannakaReconstruction, HopfBraidingAndDoubles; Yetter–Drinfeld modules, Radford's theorem, cocycle twists: NonsymmetricTannakaReconstruction (cited); coradical filtration and Nichols algebras: CoalgebraFiltrationsAndChevalley (cited); quantum linear spaces: DiagonalNicholsAlgebrasAndPointedGeneration (cited); existence of deforming cocycles through cleft objects: PrincipalDiagonalHopfLiftings §3.3, a different statement from the explicit cocycle of §4.1; splitting data and pre-bialgebras with cocycle: this roadmap alone, and no roadmap on main or open cites it.

Source independence: 17 passages compared with 1 source (the statement at each of the twelve sections and five passages of prose and docstrings), none shared beyond formulas; largest share ABM, 33 of 42 locators; contents compared with ABM: independent (Layer 1 joins its §2.2 with Theorem 3.7 of §3, Layers 2–3 split its §4, Layer 4 joins §5.1 with Examples 3.4–3.5 and omits §§5.2–5.3; the order is forced by the needs 1.1←0.1, 2.1←1.2, 3.1←2.2, 4.1←3.2).

Research link: The targets are the main results of Ardizzoni–Beattie–Menini (2010), which give explicit cocycles for the liftings of quantum linear spaces of Andruskiewitsch–Schneider (1998), known to be cocycle deformations by Masuoka (2008) and Grunenfelder–Mastnak; rests on the source's introduction, read this round.

Scope: mainstream mathematics — Ardizzoni–Beattie–Menini, Journal of Algebra 324 (2010), no. 4, 673–705 (Elsevier) carries Layers 0–4.2; venue verified from the Crossref record of doi:10.1016/j.jalgebra.2010.04.027 and the arXiv record of 0906.0239. No cited author matches the pull request's author. §4.3 is a worked example derived from these results.

## Not verifiable

- Montgomery, Lemmas 5.2.10 and 5.3.2, behind §0.2: a book with no legal open copy; cited as ABM quotes them (Remark 2.4(i) and the proof of Theorem 3.7), and both statements were checked by hand on C₀ and C₁.
- Schauenburg (2000) 6.1, Ardizzoni–Menini–Ştefan (2007) Theorem 3.64 and Ardizzoni–Menini–Stumbo (2007) Proposition 3.4, behind §1.2: not opened; the README cites them as quoted by ABM and asks for the proofs over k. The linear isomorphism ω and formula (10) were recomputed directly for an arbitrary Hopf algebra.
- Kassel, Proposition IV.2.3: not opened; the identity was checked on two instances.
- The pagination of the Journal of Algebra version: behind a paywall; the README states that its locators are to arXiv v3, which was read.

## Source issues

- **Misprint** in ABM at Examples 3.4–3.5, p. 8: the source says the lifting with relation x₂x₁ = q x₁x₂ + a(1−g₁g₂) has a₁₂ = a; it should be a₂₁ = a, that is a₁₂ = −q⁻¹a, by the relation of Proposition 3.3; affects nothing.
- **Error** in ABM at equation (31), p. 19: the source says the Gaussian binomial of r+k over k at a primitive r-th root of unity is 1 for k ≤ r; it should be for k < r, since at k = r the value is 2; affects nothing.
- **Misprint** in ABM at Example 2.10, p. 5: the source says the projection of the biproduct sends r#h to r times the counit of h; it should be the counit of r times h; affects nothing.
- **Misprint** in ABM at Definition 4.7, equation (25), p. 13: the source says the normalization uses the unit and counit of H; it should be the unit and counit of R; affects nothing.
- **Misprint** in ABM at §2.2.3, the action on the coinvariants, p. 7: the source says both Sweedler factors of h carry the index 1; it should be index 1 on the left and 2 under the antipode; affects nothing.
- **Misprint** in ABM at Example 3.5, p. 9: the source says the commutation term is a(g₁g₂−1) in one line and the final coefficient is a(q²−1); it should be a(1−g₁g₂) and a(1−q²); affects nothing.
- **Misprint** in ABM at the opening of §3, p. 8: the source says the multiplication is associative if Ψ(ξ) is the identity; it should be Φ(ξ); affects nothing.
- **Misprint** in ABM at the last display of the proof of Theorem 3.7, p. 11: the source says the counit of H is applied to elements of R; it should be the counit of R; affects nothing.

## For the human reviewers

- §4.3 (README lines 458–514) is the contributor's own worked example: it says of itself "This section has no source locator" and "It is not a theorem asserted in [ABM]". The other eleven sections are located in the Journal of Algebra article.
