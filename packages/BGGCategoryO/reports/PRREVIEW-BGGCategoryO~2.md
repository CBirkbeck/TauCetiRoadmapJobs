# Review of BGGCategoryO (pull request #7170 at 64da79b)
**Verdict:** needs changes

**Summary.** Changes are needed: five stated results are false as written, namely the reduction of Soergel bimodules to `C` in §4.3 that §5.2's proof of the Kazhdan–Lusztig conjecture consumes, translation of projectives in §3.1, the domain of the Bernstein–Gelfand morphism theorem in §3.3, both extension-closure claims (§§0.1, 7.1) and the grading rule of the Koszul duality functor in §6.3. The plan also has ownership and ordering defects: Gabber–Kac is already asserted by KacMoody §1.3 and §1.1 claims to supply earlier roadmaps, material owned on main by LocallyAnalyticRepresentationsOfLocalGroups and SpringerResolutionAndCharacteristicCycles is restated, two needs lines omit the section that proves their statement, and `Suggested.lean` omits a statable headline because its docstring wrongly says the pins have no category of Lie modules; a transposed Serre-relator formula and a wrong DGAInfinity pointer complete the eleven findings. There are four small corrections and two format notes. Left for humans: Humphreys, the most-cited source, and four others could not be read here.

## R01 (P1) — The two-sided reduction of Soergel bimodules in §4.3 gives the wrong Hom spaces, so §5.2 cannot compute `dim Hom_C(D_x, D_y)` from it

§5.2 identifies `dim Hom_O(P(x·0), P(y·0))` with a Hom-formula count through this comparison. As written, the comparison is false. In the comparison bullet of §4.3 (line 618) the claim is `Hom_C(D_x, D_y) ≅ K ⊗_R Hom^•(B_{x^{−1}}, B_{y^{−1}}) ⊗_R K`. Take `sl₂` and `x = y = s`. A bimodule endomorphism of `B_s = R ⊗_{R^s} R` is determined by the image of `1 ⊗ 1`, and every element is allowed because `R^s` acts the same on both sides. So `End^•(B_s) ≅ B_s` as `R`-bimodules, and `K ⊗_R End^•(B_s) ⊗_R K ≅ K ⊗_{R^s} K = K` is one-dimensional. On the other side, `D_s = C ⊗_{C^s} K = C = K[x]/(x²)` (since `C^s = C^W = K`), and `End_C(D_s)` is two-dimensional. That matches `dim End_O P(−2) = 2` in the Checks of §2.4 and §4.1. The one-sided reduction `End^•(B_s) ⊗_R K ≅ R/R^s_+R` is two-dimensional. That is the value at `v = 1` of the graded rank `1 + v⁻²` in SoergelBimodules §1.4's Check, which is what §5.2 needs.

Repair: state the comparison one-sided, `Hom_C(D_x, D_y) ≅ Hom^•(B_{x^{−1}}, B_{y^{−1}}) ⊗_R K`, give it a source locator, and change "the form §5.2 consumes" accordingly.

## R02 (P1) — §3.1's formula for translation of projectives onto a wall fails for most `w`

The fourth bullet of §3.1 (line 491) asks to prove `T_λ^μ P(w · λ) ≅ P(w · μ)` whenever `μ` lies in the facet closure, for every `w`. Take `sl₂`, `λ = −2`, `μ = −1` and `w = 1`. `P(−2)` has Verma factors `M(0)` and `M(−2)`, and by the second bullet both translate to `M(−1)`, as in the §3.1 Check. So `T_λ^μ P(−2)` has length two, while `P(1 · μ) = P(−1) = M(−1)` is simple. The correct statement is translation out of the wall: `T_μ^λ P(w · μ) ≅ P(w · λ)` when `w · μ` lies in the upper closure of the facet of `w · λ`. It follows by adjunction: `Hom(T_μ^λ P(w·μ), L(y·λ)) = [T_λ^μ L(y·λ) : L(w·μ)]`, which is `1` exactly for that `y`. This is the form §3.2 and the self-dual projective of Theorem 7.16 use.

Repair: replace the formula by this one, keeping "translation sends projectives to projectives".

## R03 (P1) — The morphism theorem of §3.3 is stated on too large a category and is then false

The second bullet of §3.3 (line 523) says the evaluation `Hom(F, G) → Hom(F M(λ), G M(λ))` is injective for projective functors restricted to "the modules annihilated by a power of the kernel of a central character". Take `F = G = Id` on the `sl₂` principal block and modules killed by the square of that kernel. Multiplication by `c − χ(c)`, with `c` the Casimir, is a natural endomorphism of `Id`. It is nonzero on `P(−2)`, because `Z(𝔤) → End P(−2) ≅ K[x]/(x²)` is onto (§4.1, first bullet and Check). It is zero on every Verma module, so the evaluation is not injective. Bernstein–Gelfand prove the theorem on the subcategory of modules with `J_θ M = 0` (BernsteinGelfand §3.5, lines 653–672).

Repair: replace "annihilated by a power of the kernel" with "annihilated by the kernel".

## R04 (P1) — Both extension-closure claims are wrong, in opposite directions

§0.1 (line 126) asks to prove that `O` is closed under extensions in the category of `𝔤`-modules. That is false. For `sl₂`, induce from `𝔟` the two-dimensional module `K[t]/(t²)` on which `e` acts by `0` and `h` by `λ + t`. The result is a `𝔤`-module extension of `M(λ)` by `M(λ)` on which `h` does not act semisimply, so it is not in `O`. KacMoody §3.3 on main excludes the same Jordan-block extensions.

§7.1 (line 778) asks to prove that `O^𝔭` is not closed under extensions in `O`. That is also false. In an extension in `O` of two objects of `O^𝔭`, every vector generates a finite-dimensional `𝔩_I`-submodule: Noetherianity of `U(𝔩_I)` bounds the kernel part. With `𝔥` semisimple these submodules are semisimple, so `O^𝔭` is a Serre subcategory (Mazorchuk, *Lectures on algebraic categorification*, arXiv:1011.0144, §4.6, p. 21, Mazorchuk 1011.0144 line 1112). For `𝔭 = 𝔤` this is Weyl's theorem.

Repair: in §0.1, drop the clause or say that an extension in `𝔤`-mod of objects of `O` lies in `O` exactly when `𝔥` acts semisimply on it; in §7.1, say that `O^𝔭` is closed under extensions in `O`.

## R05 (P1) — The grading rule of the contravariant Koszul duality functor in §6.3 has the wrong sign

The third bullet of §6.3 (line 760) gives `K(M⟨n⟩) = K(M)[−n]⟨−n⟩`. That is the rule of BGS's covariant functor (Theorem 1.2.6, BGS line 205). For the contravariant `K^d = K ∘ d` of BGS Theorem 3.11.1, with `d(M⟨i⟩) = (dM)⟨−i⟩` (BGS line 1670), the rule is `K^d(M⟨n⟩) = K^d(M)[n]⟨n⟩` (BGS line 1686). With BGS's shift `(M⟨n⟩)_j = M_{j−n}`, the stated rule fails at once. In the `sl₂` principal block there are nonzero maps `P_x → P_y⟨−1⟩` (degree-one arrows). Under the stated rule they would correspond to `Ext^{−1}(L_y⟨1⟩, L_x) = 0`.

Repair: write `K(M⟨n⟩) = K(M)[n]⟨n⟩`, and fix the convention for `⟨1⟩` in §6.2, where the graded category is introduced.

## R06 (P2) — The Gabber–Kac theorem has two owners, and §1.1 claims to supply roadmaps that it consumes

§1.1 lists KacMoody §§1.1–1.4 among its needs (line 250). KacMoody §1.3 on main already asserts the conclusion for the Serre-presented algebra: an invariant form with nondegenerate pairings `𝔤_α × 𝔤_{−α}`, "transported to the Serre presentation through Theorem 9.11", which is Kac's Gabber–Kac theorem. `𝔯` pairs to zero with `𝔤` (for `x ∈ 𝔯 ∩ 𝔤_α`, `[x, y] = (x, y) ν^{−1}(α)` lies in `𝔯 ∩ H = 0`). So §1.3's nondegeneracy already gives `𝔯 = 0`, and the Garland–Lepowsky route of §1.1 proves nothing that its own needs do not. The supplier contract for CohomologyOfGroupSchemesAndCurrentAlgebras (lines 942–949) also says that "§1.1 then supplies §4.4 for `𝔤(A)` itself". That is a later roadmap supplying the prerequisite of earlier roadmaps, a supply in the wrong direction.

Repair, offered as options: cite KacMoody §1.3 for nondegeneracy on `𝔤(A)` and derive `𝔯 = 0` from it, keeping the `𝔤̄(A)` statements only if something here uses them, and remove the sentence about supplying §4.4. Or, if the proof is to be planned in the repository, put it in KacMoody before §1.3 uses it, by a route available there.

## R07 (P2) — Statements owned on main by LocallyAnalyticRepresentationsOfLocalGroups and SpringerResolutionAndCharacteristicCycles are restated here, and the "corollaries" paragraph points the wrong way

LocallyAnalyticRepresentationsOfLocalGroups §4.2 (on main) proves, for split reductive Lie algebras over any field of characteristic zero, that `O` and `O^𝔭` are Noetherian, Artinian and closed under submodules, quotients and finite direct sums. Its §4.4 proves that the restricted duality is exact, contravariant and involutive, preserves characters and fixes simples. These are restated in §0.1, §0.3, §2.2 and §7.1. §7.1 even lists LocallyAnalytic §§4.2–4.3 among its needs, while lines 887–890 call LocallyAnalytic §§4.1–4.5 corollaries of this roadmap, so each hands the material to the other. SpringerResolutionAndCharacteristicCycles §11.3 (on main) owns the principal-block multiplicity theorem `[M(ww₀·0) : L(vw₀·0)] = P_{w₀w,w₀v}(1)` in characteristic zero. §5.1's regular case and §5.2's proof plan it again; the Check of §5.1 and lines 890–891 acknowledge that it is the same theorem.

Repair: cite LocallyAnalytic §4.2 and §4.4 for those properties and state here only what they lack (non-algebraic weights, tensoring with finite-dimensional modules, the `Hom`/`Ext` statements of §2.2). Cite Springer §11.3 for the principal block and keep the singular, nonintegral and Koszul-grading material that needs Layer 4. Reword lines 887–892 as citations of earlier owners.

## R08 (P2) — Two needs lines omit the section that proves part of their statement, and the omitted edges close cycles

§5.1 states the regular integral case with no route; its proof is §5.2 ("Prove the regular integral case for `λ = 0`"). Yet §5.1's needs (line 668) do not list §5.2, and §5.2's needs (line 705) list §5.1. A scheduler would release §5.1 before the theorem it states can be proved. Likewise the last bullet of §2.4 (line 436) uses the translation equivalences of §3.1, whose needs are §§2.1–2.4. That bullet also leaves "the block data" undefined; §4.4 states the precise version.

Repair: drop §5.1 from §5.2's needs and add §5.2 to §5.1's. Move the last bullet of §2.4 to §3.1, or delete it in favour of §4.4.

## R09 (P2) — `Suggested.lean` omits a statable headline because its docstring wrongly says the pins have no category of Lie modules

The module docstring (lines 37–42) and README line 68 say the pins have no category of Lie modules. The pinned Tau Ceti has `TauCeti.LieModuleCat` (`Algebra/Category/LieModuleCat/Basic.lean`). With one definition, the Summary's headline that `O` has enough projectives elaborates at the pins:

```lean
abbrev CategoryO : Type _ := ObjectProperty.FullSubcategory
  (fun M : LieModuleCat.{max u v} K L ↦ IsCategoryO H (borelSubalgebra H b) M)
theorem enoughProjectives_categoryO : EnoughProjectives (CategoryO b) := sorry
```

So does the projectivity of `M(λ)` for dominant `λ` (§1.5), with the object `⟨LieModuleCat.of K L (VermaModule b lam), isCategoryO_vermaModule b lam⟩`. Quotient-closure of `O` makes epimorphisms surjective, so `Projective` has its intended meaning.

Repair: state these headlines, and rewrite the docstring's reason for the rest (what is missing is, for example, the abelian structure and the standard-filtration multiplicities, not the category).

## R10 (P2) — The Serre-relator weights in §1.1's route have their indices transposed

Line 239 gives the weights of `H_2(𝔫̄⁻, K)` as `−(α_i + (1 − a_ij)α_j)`. With `a_ij = α_j(h_i)` (KacMoody Conventions; Tau Ceti `CartanRealization.root_coroot`), the relator `(ad f_i)^{1−a_ij} f_j` has weight `−((1 − a_ij)α_i + α_j) = s_i s_j · 0`. For `B₂` with `a_12 = −1` and `a_21 = −2`, the relator weights are `−(2α_1 + α_2)` and `−(α_1 + 3α_2)`, while the text gives `−(α_1 + 2α_2)` and `−(3α_1 + α_2)`. The `A₂` Check cannot detect the error because `A₂` is symmetric.

Repair: write `−((1 − a_ij)α_i + α_j)` for `i ≠ j`.

## R11 (P2) — §6.1 cites DGAInfinity §11.3 for the BGS derived equivalence, which §11.3 does not state

Line 715 cites "the derived equivalence of BGS Theorem 1.2.6 (DGAInfinity §11.3)". DGAInfinity §11.3 defines the derived Koszul dual `E(A) = RHom_A(S, S)` and its minimal model. The BGS bounded equivalence for Koszul rings (BGS, Theorem 2.12.6) is DGAInfinity §11.2b, and §6.3's equivalence rests on it.

Repair: cite DGAInfinity §11.2b there and add it to §6.1's needs line.

## C01 — `finrank_lieModuleHom_vermaModule_le_one` is weaker than "`dim Hom ≤ 1`"

`Module.finrank` is `0` on an infinite-dimensional space (Mathlib `Module.finrank_of_not_finite`), so the declaration (lines 108–110) also holds if the `Hom` space were infinite-dimensional. `Module.rank K (VermaModule b mu →ₗ⁅K,L⁆ VermaModule b lam) ≤ 1` says what §1.2 says.

## C02 — "thm:SC" is a TeX label, not a locator

Lines 701 and 1031 cite Elias–Williamson by the label `thm:SC`. In the published and arXiv versions, Soergel's conjecture is Theorem 1.1 (EliasWilliamson line 188).

## C03 — The description's list of cited roadmaps omits two suppliers

The sentence "cites KacMoody, StratifiedAlgebras, … and SoergelBimodules" leaves out LocallyAnalyticRepresentationsOfLocalGroups (§§4.2–4.3, a need of §7.1) and SpringerResolutionAndCharacteristicCycles (§11.3, cited in §5.1). Adding both would make the list complete.

## C04 — §7.5 cites two theorems only through a survey

Backelin's Koszulity of singular and parabolic blocks and Ryom-Hansen's matching of translation and Zuckerman functors are cited "as reported in Humphreys §13.15" (lines 844–846). Citing the two original articles with theorem numbers would give an implementer the hypotheses.

## N01 — Process narrative and pull-request numbers in the README

"open PR 7172" (lines 54 and 985) and "which was not read" (line 621) describe the drafting, not the mathematics.

## N02 — Fourteen of the fifteen Lean declarations are not named in the README

Only `IsLieSubquotient` is named (line 206). Naming the theorems of `Suggested.lean` in §§1.2, 1.4 and 1.5 would let a reader match statements.

## Questions for the author

- §4.3 says `B^C_y` is "Soergel's indecomposable graded `C`-bimodule" of Soergel 1990, Zerlegungssatz 1(iii). Does that paper define `C`-bimodules, or `C`-modules only? Soergel 1990 could not be read here.
- §3.3 defines projective functors restricted to `O`, while Bernstein–Gelfand's Definition 3.1 restricts to `Z`-finite modules. Is the classification intended for the restriction to `O` (Humphreys §10.5, unread here)?

## Verified sound

| statement | instances | values computed | result | change |
| --- | --- | --- | --- | --- |
| §0.1 extension closure in `𝔤`-mod | `sl₂`, thick Verma from `K[t]/t²`, `h ↦ λ+t` | extension of `M(λ)` by `M(λ)`; `h` not semisimple on `1⊗1` | false | R04 |
| §0.3 Checks | `sl₂`, `λ=n`; `A₁^(1)`, `λ=−ρ` | `[M(n):L(n)]=[M(n):L(−n−2)]=1`; steps `λ−nkδ` for all `n,k≥1` since `(kδ,kδ)=0` | holds | none |
| §1.1 relator weights | `A₂`; `B₂` (`a₁₂=−1`, `a₂₁=−2`) | `A₂`: `−(2α₁+α₂)`, `−(α₁+2α₂)` agree; `B₂`: text `−(α₁+2α₂)`, true `−(2α₁+α₂)`, `−(α₁+3α₂)` | false for `B₂` | R10 |
| §1.1 Gabber–Kac ownership | KacMoody §1.3 on main | nondegenerate `𝔤_α×𝔤_{−α}` on Serre algebra ⇒ `𝔯 ⊆` radical `= 0` | double owner | R06 |
| §1.2 `dim Hom ≤ 1`, Lean | `sl₂` `Hom(M(−2),M(0))`; non-finite space | dim `1`; `finrank = 0` when not finite | Lean weaker | C01 |
| §1.3 determinant | `sl₂`, `η=nα`; `A₁^(1)`, `η=δ` | `n!∏_{j<n}(λ(h)−j) = n!∏_{k≤n}(⟨λ+ρ,α^∨⟩−k)`; factor `(λ+ρ,δ)`, exponent `1` | holds | none |
| §1.4 BGG theorem (Lean) | `sl₂` `λ=0,−1,½`; `sl₃` `λ=0` | `M(0)`: `L(0),L(−2)`; `M(−1)`, `M(½)` simple; `sl₃`: six factors, each once | holds | none |
| §1.4 Kac–Kazhdan (Lean) | `I=∅`; `A₁`, `λ(h)=n` | no roots, `M` one-dimensional simple; step `n+1`: `2(λ+ρ,α)=(n+1)(α,α)` | holds | none |
| §1.5 integral Weyl group | `sl₃`, `λ=½ϖ₁` | `⟨λ,α^∨⟩ = ½, 0, ½`; `Φ_[λ]={±α₂}`, `W_[λ]={1,s₂}` | holds | none |
| §2.1 blocks | `sl₂`, `λ=−3/2` | `s·λ=−½`; both weights antidominant and dominant; two semisimple blocks | holds | none |
| §2.4 reciprocity, `A_0` | `sl₂` principal | `End P(0)=1`, `End P(−2)=2`, Homs `1,1`; total `5`; gldim `2=2ℓ(w₀)` | holds | R08 (last bullet) |
| §2.6 BGG resolution | `sl₂`, `λ=n`; `Ext¹(M(−2),M(0))` | `0→M(−n−2)→M(n)→L(n)→0`; `Ext¹ ≅ K` (restriction map is zero) | holds | none |
| §3.1 projectives | `sl₂`, `λ=−2`, `μ=−1`, `w=1` | `T P(−2)` has flag `M(−1),M(−1)`; `P(−1)=M(−1)` simple | false | R02 |
| §3.2 wall-crossing | `sl₂`, `λ=−2`, `w=1` | `Θ M(−2)=P(−2)`: submodule `M(0)=M(s·λ)`, quotient `M(−2)`; `(P(λ):M(w·λ))=1` | holds | none |
| §3.3 morphism theorem | `sl₂`, `Id`, kernel squared | `c−χ(c) ≠ 0` on `P(−2)`, `= 0` on Vermas | false as stated | R03 |
| §3.3 Check | `sl₂` on `K₀` | `θ_s` matrix `[[1,1],[1,1]]`, square `= 2×` itself | holds | none |
| §3.4 twisting | `sl₂`, `λ=0` | `s·0=−2<0`, `T_s M(0) ≅ M(−2)`; braid relation vacuous in rank one | holds | none |
| §4.1 Endomorphismensatz | `sl₂` `λ=0`; `λ=−ρ` | `End P(−2)=K[x]/x²`, dim `2=|W|`; `C^W=K`, `End M(−ρ)=K` | holds | none |
| §4.3 comparison | `sl₂`, `x=y=s` | two-sided reduction dim `1`; `End_C(D_s)` dim `2`; one-sided dim `2` | false | R01 |
| §5.1 KL regular | `sl₂`, `λ=−2`; `S₄` | `[M(0):L(−2)]=P_{1,s}(1)=1`, `P_{s,1}=0`; `3412`, `4231` give `1+q`, value `2` | holds | R07, R08 |
| §5.1 singular | `sl₂`, `λ'=−2 → λ=−1` | survivor `x=1` is minimal; `[M(−1):L(−1)]=P_{s,s}(1)=1` | holds | none |
| §5.2 proof | uniqueness of `N=LLᵀ` | `L'^{−1}L` is lower and upper unitriangular, so `I`; `P_{u⁻¹,v⁻¹}=P_{u,v}` | holds once R01 is repaired | R01 |
| §6.1 Koszul rings | BGS lines 45, 171, 204 | definition and Theorem 1.2.5 match; equivalence in DGAInfinity §11.2b, not §11.3 | wrong pointer | R11 |
| §6.3 duality | BGS lines 1670, 1686; `sl₂` principal | BGS `[n]⟨n⟩`, README `[−n]⟨−n⟩`; degree-one arrow `↦ Ext^{−1}=0` | sign wrong | R05 |
| §6.3 Checks | `sl₂`, `λ=−ρ`; `𝔮=𝔟` | both algebras `K`; self-duality is BGS Remark (2), line 102 | holds | none |
| §7.1 `O^𝔭` | `𝔭=𝔤`; Serre subcategory | finite-dimensional modules closed under extensions by Weyl | false | R04 |
| §7.2 parabolic Vermas | `𝔭=𝔤`, `𝔭=𝔟`; `sl₃`, `I={α₁}` | `M_I(λ)=L(λ)`; `M_∅=M`; `s₂·0=−α₂` with `⟨−α₂,α₁^∨⟩=1` | holds | none |
| §7.4 BGG–Lepowsky | `sl₃`, `I={α₁}`, `λ=0` | `^IW={1,s₂,s₂s₁}`, `m=3−1=2`, `s₂s₁·0=−α₁−2α₂`, pairing `0` | holds | none |
| §7.5 Koszulity | BGS line 1627 | `A_Q`, `A^Q` Koszul, `A_q ≅ A^Q` | holds | C04 |
| Lean KK simplicity | `I=∅`; `A₁` `λ(h)=n≥0` | simple; step at `β=α` exists, so not simple | holds | none |
| Lean headlines, statability | `EnoughProjectives (CategoryO b)` | elaborates with the `LieModuleCat` full subcategory | headline absent | R09 |

- Source locators checked against the text: BGS 13 (Definition 1.1.2; Theorems 1.1.1, 1.1.3, 1.2.5, 1.2.6, 3.7.1, 3.9.1, 3.10.2, 3.11.1, 3.11.4; Proposition 3.11.6; Remarks (2) and (3)), Bernstein–Gelfand 6 (Definition 3.1, Lemma 3.2, Theorems 3.3–3.5, §1.12), Elias–Williamson 2 (Theorem 1.1, abstract), Soergel 2007 consulted for §4.3.
- Library declarations opened at the pins: `TauCeti.CartanRealization` (`root_coroot`), `CartanRealization.InvariantForm`, `posRootCone`, `KacMoody.PresentedLieAlgebra` Serre relators, `VermaModule`, `irreducibleQuotient`, `weylVector`, `dotAction`, `vermaCentralCharacter_eq_iff` (algebraically closed), `LieModuleCat`, `weylCoxeterSystem`, `CoxeterSystem.BruhatLE`, `IsCategoryO`, `borelSubalgebra`; no Kazhdan–Lusztig polynomials or Weyl-group coinvariant algebra at the pins.
- Cross-roadmap citations resolved (table below): 22 rows; supplier sections read on main (KacMoody, CohomologyOfGroupSchemesAndCurrentAlgebras, StratifiedAlgebras, KazhdanLusztigCombinatorics, ReflectionInvariantTheory, DGAInfinity, LocallyAnalyticRepresentationsOfLocalGroups, SpringerResolutionAndCharacteristicCycles, HigherHidaAndColemanTheory, LieHighestWeight) and at the head of SoergelBimodules.
- Dependency check output: `depcheck: 42 roadmaps, 138 edges, 0 problem(s)`; no UPWARD or CYCLE line. The upward supply of R06 has no needs edge, so the check cannot see it.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the nine `sorry` warnings. `#check @` of all 15 declarations shows no lost binder (the "dropped" leads are namespace mismatches; `[LieModule K L S]` is dropped from `IsLieSubquotient` harmlessly). One-tactic probes (`infer_instance`, `simp`) close nothing, so there is no padding.
- Downstream use: BGG theorem, 6 clauses: `𝔤` Killing split → Mathlib `IsKilling`, `IsTriangularizable`; base → Mathlib `RootPairing.Base`; `M(λ)` → Tau Ceti `VermaModule`; `L(μ)` → Tau Ceti `irreducibleQuotient`; subquotient → `IsLieSubquotient`; `μ ↑ λ` → `StronglyLinked` with Tau Ceti `weylVector`.
- Downstream use: Kac–Kazhdan theorem, 7 clauses: `A` → Tau Ceti `SymmetrizableDatum`; realization → `CartanRealization`; `𝔤(A)` → `KacMoody.PresentedLieAlgebra`; form → `InvariantForm` with `hB` and `dualForm`; `ρ` → hypothesis `hrho`; positive roots → `IsPositiveRoot`; `M(λ)`, `L(μ)` → `KacMoody.VermaModule`, `IrreducibleModule`.
- Downstream use: Kazhdan–Lusztig conjecture (regular integral), 6 clauses: `𝔤` → Conventions; `λ` antidominant regular integral → Conventions/`IsAntidominant`; `(W,S)` → Tau Ceti `weylCoxeterSystem`; `[M:L]` → §0.3, Tau Ceti `jordanHolderMultiplicity`; `P_{x,w}` → KazhdanLusztigCombinatorics §1.3; proof's Hom count → §4.3, false as stated (R01). Not statable in Lean: no Kazhdan–Lusztig polynomials at the pins (confirmed).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.1 | KacMoody §3.1 | main | yes | finite-type comparison with Tau Ceti Verma modules |
| §0.1 | KacMoody §3.3 | main | yes | Kac's `O` |
| §0.2 | KacMoody §3.4 | main | yes | radical of the contravariant form |
| §0.3 | KacMoody §§3.3, 4.1–4.2 | main | yes | characters in the completed ring |
| §1.1 | KacMoody §§1.1–1.4 | main | yes, and more | §1.3 already asserts nondegeneracy on the Serre algebra (R06) |
| §1.1 | CohomologyOfGroupSchemesAndCurrentAlgebras §4.4 | main | yes, for `𝔤(A)` | route rerun on `𝔤̄(A)`, stated here |
| §1.3 | KacMoody §§1.2–1.4, 3.4, 4.2–4.3 | main | yes | partition function from root partitions |
| §1.4 | KazhdanLusztigCombinatorics §1.1 | main | yes | native `BruhatLE` |
| §1.5 | ReflectionInvariantTheory §§3.1–3.2 | main | yes | Tau Ceti `weylCoxeterSystem` |
| §2.2 | KacMoody §3.4 | main | yes | |
| §2.4 | StratifiedAlgebras S2.2, S2.3, S8.1 | main | yes | S8.1 over `ℂ`, transferred by §0.2 |
| §2.5 | StratifiedAlgebras S3.1 | main | yes | |
| §4.1 | ReflectionInvariantTheory §3.5 | main | yes | characteristic zero |
| §4.2 | StratifiedAlgebras S2.2 | main | yes | projective generator |
| §4.3 | SoergelBimodules §§1.2–1.4, 4.5 | open head | yes | |
| §4.4 | ReflectionInvariantTheory §3.1 | main | yes | |
| §5.1 | KazhdanLusztigCombinatorics §§1.3–1.4 | main | yes | |
| §5.1 Check | SpringerResolutionAndCharacteristicCycles §11.3 | main | yes | same theorem owned there (R07) |
| §5.2 | SoergelBimodules §§1.4, 4.2, 4.5 | open head | yes | §4.5 covers every finite-type Cartan matrix, so the transpose too |
| §5.2 | KazhdanLusztigCombinatorics §1.3 | main | partly | gives `P_{x,y}` and `C'_y = Σ v^{ℓ(x)−ℓ(y)} P_{x,y}(v²) H_x`; the route's `P_{u⁻¹,v⁻¹} = P_{u,v}` is stated neither there nor in §1.2 |
| §6.1 | DGAInfinity §§11.2–11.4 | main | partly | equivalence is in §11.2b (R11) |
| §6.2 | KazhdanLusztigCombinatorics §1.4; SoergelBimodules §§1.3–1.4, 4.5 | main / open head | yes | |
| §7.1 | LocallyAnalyticRepresentationsOfLocalGroups §§4.2–4.3 | main | yes | also restated here (R07) |
| §7.3 | StratifiedAlgebras S2.2 | main | yes | intrinsic form: length category, finitely many simples, projective generator, `End(P)` finite over `K` |

Overlap check: read SoergelBimodules, KacMoody, TensorProductAlgebrasAndKnotHomology, CohomologyOfGroupSchemesAndCurrentAlgebras, LieHighestWeight (and LocallyAnalyticRepresentationsOfLocalGroups, SpringerResolutionAndCharacteristicCycles, HigherHidaAndColemanTheory, KhovanovArcAlgebras, RepresentationTheory).
- Soergel bimodules and Soergel's conjecture: owned by SoergelBimodules, which says this roadmap consumes them.
- Kac–Moody Verma modules and Kac's `O`: owned by KacMoody.
- Garland–Lepowsky: owned by CohomologyOfGroupSchemesAndCurrentAlgebras.
- Gabber–Kac: KacMoody §1.3 and this roadmap (R06).
- `O`, `O^𝔭` basics and the restricted duality: LocallyAnalyticRepresentationsOfLocalGroups §§4.2, 4.4 and this roadmap (R07).
- Principal-block Kazhdan–Lusztig multiplicities: SpringerResolutionAndCharacteristicCycles §11.3 and this roadmap (R07).
- Algebraic BGG resolution: HigherHidaAndColemanTheory §6.5(0) states it only over its own coefficient field, a special case, so no conflict.
- TensorProductAlgebrasAndKnotHomology names a future category-`O` roadmap as supplier (blocks, projective, twisting and Zuckerman functors, Koszul grading; also `gl(m|n)` and Enright–Shelton, which this roadmap excludes): no conflict.
- LieHighestWeight excludes the linkage principle of `O`: nothing shared.
- Ownership was checked against the open pull requests listed with files.

Source independence: 15 passages compared with 5 sources (BGS, Bernstein–Gelfand, Elias–Williamson, Soergel 2007, Mazorchuk's lectures), none shared beyond forced formulas and definitions; largest share Humphreys, about 73 of 125 locators in the layers; contents compared with Humphreys through the chapter numbers of the README's own section locators, the text being unreadable: the layers regroup chapters 1, 3–13 (Layer 2 draws on chapters 1, 3, 4, 6, 11; Layer 3 on 7, 10, 12), so the arrangement is independent.

Research link: Layer 5 is the Kazhdan–Lusztig conjecture by the algebraic route of Soergel (1990) and Elias–Williamson (2014), whose abstract records that the conjecture follows by Soergel's results (EliasWilliamson lines 8–12). Layer 6 is the Koszul duality of Beilinson–Ginzburg–Soergel (1996, Theorems 1.1.1 and 1.1.3). This rests on the sources read.

Scope: mainstream mathematics — BGS, J. Amer. Math. Soc. 9 (1996) (read: header of the text); Bernstein–Gelfand, Compositio Math. 41 (1980) (read: Numdam); Kac–Kazhdan, Adv. Math. 34 (1979) and Soergel, J. Amer. Math. Soc. 3 (1990) (venues from their DOIs); Humphreys, AMS GSM 94 (2008), not opened. The author `kim-em` is not an author of any cited source.

## Not verifiable

- Humphreys, GSM 94: the author's page was refused by the sources service as not shown to be an author's page; AMS returned 403. All Humphreys locators are unchecked.
- Soergel 1990 (J. Amer. Math. Soc. 3): AMS returned 403 to the service.
- Kumar 2002 (Birkhäuser) and Kac–Kazhdan 1979 (Adv. Math.): paywalled; cited by locator only.
- Cline–Parshall–Scott 1988 (Crelle): publisher host not in a licence class.

Automatic checks set aside as false positives: the TeX-syntax hits at lines 296–297 lie inside an inline code span that runs over a line break, which is valid Markdown.

## Source issues

- none

## For the human reviewers

- Not tested: Humphreys, the source with the largest share (about 73 of 125 locators), could not be read here, so the wording and arrangement checks against it rest on its section numbers only; Soergel 1990, Kumar, Kac–Kazhdan and Cline–Parshall–Scott were not read either.
- Licence: the description says the author read "the 2008 preprint version" of Humphreys' book; the service could not classify its university host as the author's own page.
