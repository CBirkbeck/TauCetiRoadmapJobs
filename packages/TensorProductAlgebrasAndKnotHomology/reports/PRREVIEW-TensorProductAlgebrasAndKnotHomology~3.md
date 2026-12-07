# Review of TensorProductAlgebrasAndKnotHomology (pull request #4041 at f8a6c66)

**Verdict:** accepted

**Summary.** Accepted: no finding. All eight findings of the previous review are repaired (divided-power words, the reversed crystal isomorphism, `C^↑`, the convention of Layer 2.2, Losev–Webster's Prop. 3.2 as a target, homogeneous parameters for finiteness, the labels of Prop. 9.18, the minuscule matrix algebras), and the recomputed Checks agree with the statements. There are three small corrections, none blocking: the route to `η` in Layer 3 leaves injectivity and surjectivity unjustified, parabolic category `O` is assigned to an unwritten roadmap although main has it, and the Ringel duality cited in Layer 6 is stated by its supplier under a narrower hypothesis. There are three format notes. Two points are left to the human reviewers: three prerequisite roadmaps of Layers 9.4 and 10 do not exist, and a licence question on the Provenance section.

## C01 — The route to `η` in Layer 3 justifies neither its injectivity nor its surjectivity onto `V_𝒜(λ)`

An implementer who follows the route (Layer 3, lines 427–434) obtains only a surjection from `K₀(T^λ)` onto the `𝒜`-span of the `p(w)`. The route says that, the form being nondegenerate, "the kernel of the surjection from the free module on divided-power words is the radical on both sides. Hence the `p(w)` span `V_𝒜(λ)` over `𝒜`".

On the side of `K₀`, spanning (Lemma 4.37) and the matching of forms (Lemma 4.36) give only that the kernel lies in the radical. Equality is the nondegeneracy of the Euler form on `K₀`, which nothing before 4.4 provides. Webster's proof of Thm. 4.38 gets injectivity differently: the number of indecomposable projectives of `T^λ(ν)` up to shift is at most the rank of the weight space, by induction on `ℓ`, counting the simple modules of the last factor by its crystal. On the other side, the image of `η` is by construction the span of the `p(w)`, so "Hence the `p(w)` span" is the claim itself; 0.1 (lines 158–160) refers to this step for its proof. The statement is true and has a direct proof: for `u` a divided-power monomial, `u(x ⊗ v_{λ_ℓ}) = x ⊗ uv_{λ_ℓ}` plus terms `u′x ⊗ u″v_{λ_ℓ}` with `u″` of smaller height and coefficients in `𝒜` (the coproduct of Conventions 7), so `V_𝒜(λ) = U⁻_𝒜 · (V_𝒜(λ⁻) ⊗ v_{λ_ℓ})`, and induction on `ℓ` gives the `p(w)`.

Smallest change: replace the two sentences by "so `[P(w)] ↦ p(w)` is a well-defined surjection onto the span of the `p(w)`; that span is `V_𝒜(λ)`, by induction on `ℓ` from the coproduct on divided powers; and the map is injective because `T^λ(ν)` has at most `rank V_𝒜(λ)_{|λ|−ν}` indecomposable projectives up to shift (Webster, proof of Thm. 4.38; KLRAlgebras §6.2 for the last factor)". In 0.1, say that the spanning of the `p(w)` is proved there by that induction.

## C02 — BGG and parabolic category `O` for `gl_N` are attributed to a roadmap "not yet written", but main has them

The contract "From roadmaps not yet written" (lines 1030–1032) and 9.4 (lines 821–823) hand "BGG and parabolic category `O` for `gl_N`" to a roadmap that does not exist, so a reader concludes that the carrier of Webster's Cor. 9.10 has no owner. LocallyAnalyticRepresentationsOfLocalGroups, on main, defines in its §4.2 the category `O` of a split reductive Lie algebra over a field of characteristic `0` and the parabolic subcategories `O^𝔭`, with their abelian, noetherian and artinian properties, and in its §4.3 the generalized Verma modules and the simple objects.

The contract would cite those two sections for `O`, `O^𝔭` and parabolic Verma modules of `gl_N`, and keep under "not yet written" only what nobody owns: the block decomposition and projective functors, twisting, Zuckerman and Enright–Shelton functors, the Koszul grading, and category `O` for `gl_{n|m}`.

## C03 — The Ringel duality that Layer 6 takes from StratifiedAlgebras S5.2 is stated there, for preorders, only over an algebraically closed field

Layer 6 (lines 652–653) cites "Ringel duality for standardly stratified algebras from StratifiedAlgebras S5.2" for `T^λ` over an arbitrary field `𝕜` (Conventions 4), and the contract (lines 988–990) says "also for standardly stratified algebras". By 4.2 (lines 489–492), `T^λ` is, in that roadmap's vocabulary, prestandardly stratified over a preorder, and standardly stratified only when the strata are singletons. S5.2 treats standardly stratified algebras with a total order on the simple labels over any field, and "genuine preorders" only "over an algebraically closed field" (after Frisk).

The text would say which part is used: the prestandard statement of S5.2, with the passage to a general `𝕜` through the absolute irreducibility of the simple modules (4.2); or only the definition of the Ringel dual as the endomorphism algebra of a tilting generator, the theorem being Webster's Thm. 6.14 and Cor. 6.19.

## N01 — `Suggested.lean` still imports another roadmap's module

Line 9 imports `TauCetiRoadmap.KLRAlgebras.Suggested`, from which every statement of the file takes `SymmetrizedCartanMatrix`, `KLRParameters`, `height`, `evalComm`, `braidDefect` and `CyclotomicKLRAlgebra`. The rule is `import Mathlib` followed by `TauCeti.*` modules only; the two `TauCeti.*` imports added at this head are right. None of these carriers is in the pinned Tau Ceti, so the choice is between this import and a module docstring that names the Layer 1 statements as not statable at the pins.

## N02 — Two sentences stay close to their sources' wording

The route of Losev–Webster's Prop. 3.2 in 5.1 (lines 565–572) runs through the same five steps as the source's proof, in its order, and its last clause shares most of its words with the source's last sentence. The regrading sentence of 9.1 (lines 755–756) is the source's with the pronouns replaced; a formula would say it: Webster's bidegree (homological `i`, internal `j`) is Bar-Natan's homological degree `i + j` and internal degree `j`.

## N03 — The dependency line of 0.3 omits what the stringy structure uses

The stringy standard basis (lines 228–234) uses the crystals `B(λ_r)` and their string parametrizations (KacMoodyPartII §3.2), the map `η` (Layer 3) and the basis statement of Layer 10. The *Needs:* line (lines 236–237) lists none of them; the last two would be marked as forward references.

## Verified sound

Earlier findings, at this head:

| Earlier remark | Passage at this head | Result |
| --- | --- | --- |
| R01 divided powers | Conventions 5, 8; 0.1 "`p(w) = Fᵢ^(m) p(w⁻)`"; Layer 3 "classes `[P(w)]` of divided-power words span" | repaired; residue in C01 |
| R02 crystal order | 5.3 "`b_ℓ ⊗ ⋯ ⊗ b₁ ∈ B(λ_ℓ) ⊗ ⋯ ⊗ B(λ₁)` … is an isomorphism of crystals" | repaired |
| R03 `C^↑` | 4.4 "`C^i_j = 0` whenever `i ≥ N` or `i + j ≤ M`" | repaired |
| R04 convention of 2.2 | 2.2 "transported by that translation: the object `λ` … is the object `−λ` there" | repaired |
| R05 Prop. 3.2 unowned | 5.1 item "*Uniqueness of simple categorifications*" with hypotheses (1)–(3) | repaired |
| R06 finiteness | 4.2 "Over `𝕜` and for homogeneous parameters"; `finite_tensorProductAlgebra (hP : P.IsHomogeneous)` | repaired |
| R07 Prop. 9.18 | 9.4 "for `λ = (ω₁, …, ω₁)`, where the parabolic is the Borel subalgebra" | repaired |
| R08 minuscule | 4.2 "a matrix algebra over `𝕜`, not necessarily `𝕜` itself" | repaired |
| C01–C06, N01 | contract with sections; shift `⟨dᵢλ_ℓ(i)⟩`; root function `(0, λ + λ*, 0)`; sanity-check docstrings; `nonempty_cyclotomicEquiv`; split *Needs:*; headings without numbers | repaired |
| N02 import | line 9 unchanged | not repaired (N01) |

| Statement | Instances tried | README / Lean side | Computed or source side | Result |
| --- | --- | --- | --- | --- |
| 0.1 `p(w)`, `s(w)`, spanning | `sl₂ (ω,ω)` weight 0; `(2ω)`, `ν = 2α` | `p(1,2,i) = qFv⊗v + v⊗Fv`; `p(1,i^(2)) = F^(2)v` | same; `F²v = [2]F^(2)v`; span by coproduct induction | holds; C01 |
| 0.2 form | `sl₂ (ω,ω)` weight 0 | `⟨Fx,Fx⟩ = 1+q²`, `⟨Fx,Fv⊗v⟩ = q`, `⟨v⊗Fv,Fv⊗v⟩ = q−q⁻¹` | `1 + q(q−q⁻¹) + 1`; `q⁻¹ + q − q⁻¹`; flip-unitary with `ψ` on both pairs | holds |
| 0.3 pre-canonical structures | `sl₂ (ω,ω)`: order, `ψ`, Gram | `ψ(v⊗Fv) = v⊗Fv + (q−q⁻¹)Fv⊗v`, `a ≺ b` | from `ψ(Fx) = Fx`: same; partial sums `(0,α,α) > (0,0,α)`; Defs 1.1, 1.7, Prop. 1.10 read | holds; N03 |
| 1.1 red triple | polynomial representation on `e(i,r,i)` | `+Σ y_p^a y_{p+2}^b` | `A − B = (y₁^λ − y₃^λ)/(y₁ − y₃)`; `braidDefect(X₀^λ) = Σ X₂^a X₀^{λ−1−a}` | holds |
| 1.2 degrees, red strands | `genDegree`; Prop. 4.19, Def. 4.20, Prop. 4.21 | `2dᵢ`, `−dᵢaᵢⱼ`, `dᵢλ_r(i)`; `e_{λ′}` reds adjacent | Def. 4.4; `κ(k) = κ(k+1)` | holds |
| 1.3 basis | `N = 0`; `ν = αᵢ`; admissibility against reduced words | index one element; four families | `T̃ = k`; red pair never inverted by `σ` | holds |
| 1.4 cyclotomic, examples | `sl₂ (ω,ω)`: `α`, `2α`; `sl₃` | `2 + 2q + q²`; `Mat₃`; 19 | Gram sum `1+q+q+1+q²`; `(1+2)² = 9`; source: 19 | holds |
| 2.1 functors, shift | `P(i^(m))` shift; `𝔍^R𝔉ᵢ𝔍` | `⟨dᵢm(m−1)/2⟩`; `𝔉ᵢ⟨dᵢλ_ℓ(i)⟩` | lowest degree `−dᵢm(m−1)` centred; map of degree `d` is `M⟨d⟩ → N` | holds |
| 2.2 action | TwoKacMoodyAlgebras Conventions, §§1.5, 3.1, 4.1 | `Fᵢ` here is `Eᵢ` there, `λ ↦ −λ` | "Translating sources" the same; `R^Λ(β)` in weight `−Λ + β` | holds |
| Layer 3 `η` | `(2ω)`, `ν = 2α`; route | `[P(1,i,i)] = [2][P]`; kernel "radical on both sides" | `dim = [2]²` at `q = 1` is 4; injectivity needs rank count | C01 |
| 4.1 standards | `a = (1,i,2)`, `b = (1,2,i)` | `S(a) = P(a)`, `S(b)` simple | `dim P(a) = 2`; `P(b)/⟨σe(b), ye(b)⟩` of dimension 1 | holds |
| 4.2 stratification, finiteness | `sl₄`, `ω₂`; `(2ω)` weight 0; `e_0` | `Mat₂(𝕜)`; `𝕜[y]/(y²)`; `e_0T^λe_0 ≅ R^{|λ|}` | words `(2,1,3)`, `(2,3,1)`; adjacent-red words with a black first are violating | holds |
| 4.3 | Thm. 5.30, Prop. 5.31, Cor. 5.32, Prop. 5.33 | summands of `P⁰`; `End(P⁰) ≅ R^{|λ|}` | three equivalent conditions; same isomorphisms | holds |
| 4.4 `C^↑` | resolution of `𝕜` over `𝕜[y]/(y²)`; `A⟨−2n⟩` | `N = 1`, `M = −1`; excluded | `i + j ∈ {n, n+2}`; `i + j = −3n, −3n+2` | holds |
| 5.1–5.2 | Losev–Webster Prop. 3.2, §3.2, Thm. 6.1, Cor. 6.3–6.5 | hypotheses (1)–(3); (TPC1)–(TPC3); infinite field | same in source | holds; N02 |
| 5.3 crystal | `sl₂ (ω,ω)` | `f̃(b₊,b₊) = (b₊,b₋)` | head of `P(1,2,i)`; signature `(++)`, rightmost `+`; Kashiwara `b₁ ⊗ b₀` reversed | holds |
| Layer 6 | `sl₂ (ω,ω)`; S5.2 | `v^{1/2}`, `−v^{−3/2}`; Ringel dual from S5.2 | `[P⁰⟨−1/2⟩] = v^{1/2}`; S5.2: preorders over algebraically closed fields | holds; C03 |
| Layer 7 | `sl₂`, `ω` | `ℜ = [1]⟨−3/2⟩`, class `−v^{3/2}` | `(−1)·q^{−3/2}` | holds |
| 8.1 Snyder–Tingley | `sl₂`, `ω`, framing 0 | sign `(−1)^{1·(0−1)}` | Prop. 8.8 exponent `2ρ^∨(λᵢ)(wr − 1)`; `−[2]` | holds |
| 8.2 | unknot `2ω` at `t = 1` | `[3]` | numerator `q⁻² − q⁻²` is 0; series in `t` | holds |
| 9.2 arc algebras | `m = 1` | five-dimensional, two simples | Thm. 3.7, 3.1 read; KhovanovArcAlgebras §3.1: rank 5 | holds |
| 9.3 foam homology | Mackaay–Webster Thm. 5.10, B, 4.20, 5.3, 3.29, Prop. 4.21, Cor. 5.5 | `𝒲^{i, j+wwr} ≅ 𝒬ℛ^{i+j, −j}` | same display; all statements present | holds |
| 9.4 category `O` | Cor. 9.10, Prop. 9.11, 9.14, Cor. 9.15, Prop. 9.18, 9.20, 9.21; BLW Thm. 2.12, 5.12, B | labels as stated; owner "not yet written" | 9.18 `(ω₁,…,ω₁)`; 9.21 `ω₁, ω_{n−1}`; main has `O`, `O^𝔭` | holds; C02 |
| Layer 10 Check | `sl₂ (ω,ω)` | Gram `[[1,q],[q,1+q²]]`; unitriangular for `a ≺ b` | same; `δ` modulo `qℤ[[q]]` | holds |
| `basis_theorem` | `height ν + ℓ = 0, 1` | every `k`, every `P` | `Fin (0−1) = Fin 0`; one index | holds |
| `nonempty_cyclotomicEquiv` | `ν = 0`; `ν = αᵢ`, `Λ(i) = 0` | `T^{(Λ)} ≅ R^Λ` | `k ≅ k`; `0 ≅ 0` | holds |
| gradings, finiteness, `K₀` | one-tactic probes | `hP` in all four signatures | `simp`, `infer_instance`, `AlgEquiv.refl` all fail | not padding |

- Source locators checked against the text: 88, in Webster-KI (arXiv:1309.3796v3) 58, Losev–Webster (arXiv:1303.1336v3) 11, Webster-CB (arXiv:1209.0051v5) 8, Webster-TPAG (arXiv:1312.7357v2) 3, Mackaay–Webster (arXiv:1502.06011v1) 7, BLW (arXiv:1310.0349v3) 3; examples: Webster-KI line 1799, 1930, 2391, 2471, 2994; Losev–Webster line 263, 1046.
- Library declarations opened at the pins: `TauCeti.permCoxeterSystem` (TauCeti/GroupTheory/Perm/Coxeter.lean), `TauCeti.LaurentK0` (TauCeti/CategoryTheory/GrothendieckGroup/Laurent/Basic.lean), `gradedFiniteModulesExactStructure`, `gradedFiniteProjectiveModulesExactStructure` (TauCeti/Algebra/Category/GradedModuleCat/CartanMap/Basic.lean), `smulGradedDimension` (…/Idempotent/GradedDimension.lean); KLRAlgebras' `braidDefect`, `evalComm`, `CyclotomicKLRAlgebra`. No Stendhal or KLR object in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: section citations in 14 roadmaps, on main (KLRAlgebras, KacMoody, KacMoodyPartII, QuantumEnvelopingAlgebras, DiagrammaticCoherence, KhovanovHomology, Foams, DGAInfinity) and at open heads (TwoKacMoodyAlgebras, StratifiedAlgebras, QuantumGroupsAtRootsOfUnity, KhovanovArcAlgebras, EquivariantGlNLinkHomology, GlNLinkHomologyFunctoriality); all found.
- Dependency check: `depcheck: 49 roadmaps, 216 edges, 0 problem(s)`; no upward or cyclic supplier. The pull request changes nothing outside the folder.
- Elaboration: `lake env lean` on `TauCetiRoadmap/TensorProductAlgebrasAndKnotHomology/Suggested.lean` gives eight `sorry` warnings and nothing else. `#check @` of 17 declarations: every elaborated type matches its README statement, no binder lost.
- Automatic checks: the TeX hit is set aside (below); the import hit is real (N01).
- Downstream use: `K₀(T^λ) ≅ V_𝒜(λ₁) ⊗ ⋯ ⊗ V_𝒜(λ_ℓ)` (summary, Layer 3), 7 clauses: `T^λ(ν)` → 1.1; grading → 1.2; split graded `K₀` → `TauCeti.LaurentK0`; `V_𝒜(λ_r)` → KLRAlgebras §6.1; tensor product and `U_𝒜`-action → 0.1, QuantumEnvelopingAlgebras §1.2; divided-power functors → 2.1; `η` and the forms → 0.2, Layer 3. Not statable at the pins (no `V_𝒜(λ)`); the docstring says so.
- Downstream use: Losev–Webster uniqueness (5.2), 6 clauses: tensor product categorification → 5.1; Rouquier 2-representation → TwoKacMoodyAlgebras §3.1 with 2.2; stratification → 4.2; simple categorifications → 5.1; splitting and double centralizer → 5.2; `T^λ`-mod as an instance → 5.1. Downstream use: `Φ(T)` decategorifying to Reshetikhin–Turaev (8.2), 6 clauses: tangles → DiagrammaticCoherence §§1.5, 7.1; functors → Layers 6–7; `C^↑` → 4.4; `DerivedCategory` → Mathlib; ribbon category → QuantumGroupsAtRootsOfUnity §§2.2–2.3, 8.1; evaluation → DiagrammaticCoherence §8.1. Neither is statable; the docstring says so.

Overlap check: read TwoKacMoodyAlgebras, KhovanovArcAlgebras, EquivariantGlNLinkHomology (open), KLRAlgebras, KacMoodyPartII, DiagrammaticCoherence (main), and StratifiedAlgebras, QuantumGroupsAtRootsOfUnity, LocallyAnalyticRepresentationsOfLocalGroups for the objects they share. Owners: `𝒰(𝔤)`, cyclotomic and universal 2-representations, Rickard complexes: TwoKacMoodyAlgebras; `R^Λ`, `K₀(R^Λ)`: KLRAlgebras; `K_Λ`: KhovanovArcAlgebras; `KhR_N`: EquivariantGlNLinkHomology; crystals and global bases: KacMoodyPartII; framed tangles and evaluation: DiagrammaticCoherence; based modules in finite type: QuantumGroupsAtRootsOfUnity; `O`, `O^𝔭`: LocallyAnalyticRepresentationsOfLocalGroups (C02); `T^λ` and its invariants: this roadmap. None is owned twice.

Source independence: 16 passages compared with 6 sources; none copied; the closest are the two of N02 (longest shared run five words); largest share Webster-KI, about 130 of 194 locators; contents compared with Webster-KI: Layers 1–4 and 6–8 follow the order of its §§4–8, forced by the *Needs:* lines (2 on 1, 3 on 2, 4 on 1–3, 6 on 1–5, 7 on 4–6, 8 on 6–7), and Layers 0, 5, 8.1, 9 and 10 have no counterpart section: independent.

Research link: the headline targets are Webster's categorification of Reshetikhin–Turaev invariants (Webster, Mem. AMS 2017) and Losev–Webster's uniqueness theorem (Selecta 2015), used by Brundan–Losev–Webster (IMRN 2017) for super category `O` and by Mackaay–Webster (Adv. Math. 2018) to compare type A homologies; rests on the README's references and the texts read.

## Not verifiable

- Lusztig, *Introduction to quantum groups* (book, no open copy): 27.3.1–27.3.2 in 0.3 and Layer 10; not checked.
- Webster, *Weighted Khovanov–Lauda–Rouquier algebras*, Cor. 4.12 and Thm. 4.5 (Layer 10): text fetched, locators not opened, outside the sample.
- Bao–Wang, Snyder–Tingley, Elias–Williamson, Stroppel–Webster, Brundan–Stroppel, Rouquier, Kang–Kashiwara, Queffelec–Rose: cited outside the sample; not opened.
- The Provenance section's public formalization was not compared with `Suggested.lean`.

Automatic checks set aside as false positives: the TeX-syntax scanner flagged `v^{1}` on README line 176, which lies inside a code span; the span before it opens on line 175 and closes on line 176, and the scanner did not follow it across the line break.

## Source issues

- **Gap** in Webster-KI at the proof of Theorem 4.38, p. 46: the source says the integral form is the quotient of the formal span of the vectors `p` by the kernel of the form; it should first show that these vectors span the tensor product of integral forms over `ℤ[q, q⁻¹]`; affects the proof.
- **Misprint** in Webster-KI at Definition 5.1, p. 49: the source says the submodule is generated by images from triples greater than or equal to the given one; it should be strictly greater, else the standard module is zero; affects nothing.
- **Misprint** in Webster-KI at the display defining root functions, §5.1, p. 48: the source says block `k` sums letters with `κ(k−1) < j ≤ κ(k)`; it should be `κ(k) < j ≤ κ(k+1)`, as Proposition 5.3 uses; affects nothing.
- **Misprint** in Webster-KI at Proposition 4.32, p. 43: the source says the shift is `(−μ^i)`; it should be `(−dᵢμ^i)`, the degree of the red–black crossing that the proof cites; affects a stated result.
- **Misprint** in Webster-KI at Theorem 5.28, p. 59: the source says classes lie in `K₀ ⊗ ℤ((q))`; with its convention `[A(i)] = q^i[A]` (p. 6) its resolution gives series in `q⁻¹`, so it should be `ℤ((q⁻¹))`; affects nothing.

## For the human reviewers

- Scope of supply: 9.4 and the symmetric-type item of Layer 10 rest on three roadmaps the README itself lists as not yet written (category `O` functors and Koszul grading, the Brundan–Kleshchev isomorphism, geometric KLR algebras); README lines 1028–1040.
- Licence: the Provenance section (README lines 1042–1054) names a public Apache-2.0 formalization, `apellis/categorification-lean`, with `Stendhal.TensorProductAlgebra`; `Suggested.lean` declares `TensorProductAlgebra` by a `RingQuot` presentation. The two were not compared.
