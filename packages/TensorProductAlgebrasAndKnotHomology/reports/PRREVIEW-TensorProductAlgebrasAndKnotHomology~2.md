# Review of TensorProductAlgebrasAndKnotHomology (pull request #4041 at 6b9226b)

**Verdict:** needs changes

**Summary.** Changes are needed. The main defect is mathematical: Stendhal words carry no divided powers, so the vectors `p(w)` and the classes `[P(w)]` do not span the integral forms over `𝒜`. This already fails for `sl₂` with label `2ω`, and it breaks the targets of 0.1 and the route to the Grothendieck group isomorphism of Layer 3. Seven further findings: the crystal isomorphism of 5.3 holds only with the factors reversed relative to KacMoodyPartII's tensor rule; `C^↑` is not Webster's category; Layer 2.2 uses the opposite convention from TwoKacMoodyAlgebras; one input of Losev–Webster uniqueness has no provider; finite-dimensionality is claimed for more parameters than its route covers; and two sentences overstate their sources (the hypothesis of Prop. 9.18, and minuscule weight spaces). There are also six small corrections and two format notes, and one licence question for the human reviewers.

## R01 (P1) — Stendhal words without divided powers do not reach the integral forms, so the spanning and basis claims of 0.1 and the spanning step of Layer 3 are false over `𝒜`

The 0.1 targets cannot be proved as stated, and the route to the headline `K₀(T^λ) ≅ V_𝒜(λ)` passes through a false step. 0.1 (lines 145–147) asks to "Prove that the `p(w)` span `V_𝒜(λ)` over `𝒜` (Webster, Lemma 4.37) and that the pure tensors `s(w)` … form an `𝒜`-basis". The route of Layer 3 (lines 373–375) uses that "the classes `[P(w)]` span".

Counterexample: take `𝔤 = sl₂`, `λ = (2ω)` and black content `2α`. The only non-violating word is `(1, i, i)`, and `p(1, i, i) = F²v = [2]F^{(2)}v`. But `V_𝒜(2ω)` has basis `v, Fv, F^{(2)}v` (KLRAlgebras §6.1, Check), and `[2] = q + q⁻¹` is not a unit of `𝒜`. On the categorical side, `T^{(2ω)}(2α) ≅ R^{2ω}(2α) ≅ Mat₂(𝕜)` and `P(1, i, i) ≅ P⟨1⟩ ⊕ P⟨−1⟩`, so in this weight the `[P(w)]` span only `[2]·K₀`.

No word `𝐢` has `F_𝐢v = F^{(2)}v`, so no choice of words makes the `s(w)` an `𝒜`-basis either. The same "standard basis `{s(w)}`" is ordered in 0.3 (line 187), and reappears as `[S(w)]` in the pre-canonical structure of Layer 10 (line 734). Webster's statements are for Stendhal triples "possibly with divided powers" (Webster, Def. 4.34, p. 44), and the `P^κ_𝐢` of his Lemma 4.37 include them.

Smallest repair: let words carry divided-power letters `i^{(m)}`, as Webster does. Then:
- `P(w)` is cut out by the divided-power idempotents of KLRAlgebras Layer 3;
- `p(w)` and `s(w)` are built with `Fᵢ^{(m)}`;
- the standard basis of 0.3 and Layer 10 is indexed by these words.

Alternatively, state the spanning over `ℚ(q)` only and obtain the `𝒜`-statements from the divided-power functors of the `𝒰̇`-action.

## R02 (P2) — The crystal isomorphism of 5.3 is false with KacMoodyPartII's tensor product rule unless the factors are reversed, and the README leaves the choice open

5.3 (lines 522–525) asserts an isomorphism from "`B(λ₁) ⊗ ⋯ ⊗ B(λ_ℓ)` of KacMoodyPartII §2.3 (with its tensor product rule, to be compared with Webster's ordering of factors and recorded)". The Check (lines 530–533) leaves the answer open ("according to the convention"), so it pins nothing. The two readings give different statements, and only one is true.

For `sl₂`, `λ = (ω, ω)`: `𝔉` applied to the simple module `𝕜` of `T^λ(0)` gives `P(1, 2, i)`. Its head is `S(1, 2, i)`, with root function `(0, 0, α)`, so under the bijection of 4.2 it carries the label `(b₊, b₋)`. Hence `f̃(b₊, b₊) = (b₊, b₋)`.

KacMoodyPartII §0.3 uses Kashiwara's rule, and its own Check gives `f̃(b₀ ⊗ b₀) = b₁ ⊗ b₀`. Losev–Webster's rule (Def. 7.1 and Thm. 7.2: `f̃` acts in the group holding the rightmost uncrossed `+`) agrees with the computation above, and it is Kashiwara's rule with the factors reversed.

Repair: state the crystal isomorphism as `b_ℓ ⊗ ⋯ ⊗ b₁ ∈ B(λ_ℓ) ⊗ ⋯ ⊗ B(λ₁)` (KacMoodyPartII's rule) ↦ the head of `𝕊(L_{b₁} ⊠ ⋯ ⊠ L_{b_ℓ})`. Equivalently, use Losev–Webster's signature rule on `B(λ₁) × ⋯ × B(λ_ℓ)`. The Check would then say that `f̃` sends the simple module of `T^λ(0)` to the head of `P(1, 2, i)`, labelled `(b₊, b₋)`.

## R03 (P2) — The category `C^↑` of 4.4 is not Webster's Def. 4.8, and it contains complexes whose classes are not in `K₀ ⊗ ℤ((q))`

4.4 (lines 465–467) defines `C^↑` by asking that "for each degree only finitely many homological degrees contain projectives generated in that degree, and these degrees are bounded below uniformly". Webster's Def. 4.8 (pp. 32–33, restated before Thm. 5.28 on p. 59) asks for constants `M, N` with `C^i_j = 0` when `i ≥ N` or `i + j ≤ M`. That is a homological bound plus a bound on `i + j`, and the README's condition has neither.

Read with homological degrees bounded below (the reading under which the README's own Check resolution qualifies), the condition admits the following complex: `A = 𝕜[y]/(y²) = T^{(2ω)}(α)`, with `A⟨−n⟩` in homological degree `n ≥ 0` and zero differentials. Its class `Σₙ (−1)ⁿ q^{−n}[A]` is not in `ℤ((q))`. Under the other reading, the category admits complexes that are unbounded on the side Webster bounds, where the functors of Layer 6 (defined on bounded-above derived categories) do not apply. So the equivalences and decategorifications of Layers 6–8 are stated on the wrong category.

Repair: state Webster's condition. Take complexes of finitely generated graded projectives (or of finite-dimensional graded modules) with `C^i_j = 0` whenever `i ≥ N` or `i + j ≤ M`, for constants depending on the complex. Here `i` is the cohomological degree and `j` the internal degree.

## R04 (P2) — Layer 2.2 states the `𝒰`-action in the convention opposite to TwoKacMoodyAlgebras', so its `ℓ = 1` comparison with that roadmap's cyclotomic action is false as written

2.2 (lines 346–354) sends "the weight `|λ| − ν` to `T^λ(ν)`-gmod, `Fᵢ` and `Eᵢ` to `𝔉ᵢ` and `𝔈ᵢ`", with dots and crossings on the `Fᵢ`. It then says "For `ℓ = 1` this is the action of TwoKacMoodyAlgebras on `R^Λ`-modules".

TwoKacMoodyAlgebras uses the opposite convention:
- the quiver Hecke generators sit on the `Eᵢ`, with `Fᵢ` right adjoint;
- `R^Λ(β)` is placed in weight `−Λ + β`, and `Eᵢ` acts by induction (its §4.1);
- sources that put the generators on the `F`'s are translated by `λ ↦ −λ`, `Fᵢ ↔ Eᵢ` (its Conventions, "Translating sources").

For `ℓ = 1`, then, 2.2 gives the highest-weight action with `Fᵢ` acting by induction, while that roadmap constructs the lowest-weight action with `Eᵢ` acting by induction. The two differ by its Chevalley involution (its §1.5), which also changes the parameters. 2.2 says neither which adjunction between induction and restriction it uses, with which shift, nor how its action is obtained from that roadmap's `𝒰`. Layer 5 (Losev–Webster's axioms, which also put the quiver Hecke action on the `F`'s) depends on that answer.

Repair: say that Layers 2 and 5 use the `F`-convention of Webster and Losev–Webster, obtained from that roadmap's `𝒰` through its translation `λ ↦ −λ`, `Eᵢ ↔ Fᵢ` (its Conventions and §1.5). Replace the `ℓ = 1` sentence by "this is TwoKacMoodyAlgebras' cyclotomic 2-representation (§4.1) transported by that translation and by 1.4". Alternatively, restate 2.2 in that roadmap's own convention (`T^λ(ν)` in weight `−|λ| + ν`, `Eᵢ ↦ 𝔉ᵢ`).

## R05 (P2) — Losev–Webster's uniqueness of simple categorifications, an input of the uniqueness theorem of 5.2, is attributed to TwoKacMoodyAlgebras, which does not state it

5.1 (lines 482–484) takes "uniqueness of simple categorifications of `V(λ)` (Losev–Webster, Prop. 3.2), from TwoKacMoodyAlgebras". Losev–Webster's proof of Thm. 6.1 invokes Prop. 3.2 in its induction.

TwoKacMoodyAlgebras, as it now stands, has:
- morphisms of 2-representations as strong transformations (§3.1);
- the cyclotomic 2-representation (§4.1);
- Rouquier's universality and structure theorems (§4.2).

It has no statement that an artinian–noetherian categorification of `V(λ)` with highest weight piece `Vect` and nilpotent `y` is strongly equivariantly equivalent to `R^λ`-mod. Losev–Webster derive this from exactly those §4.2 results: their proof cites Rouquier 5.7 and *Quiver Hecke algebras* 4.25. So the headline of 5.2 rests on a statement that no roadmap specifies.

Repair: add Losev–Webster Prop. 3.2 as a target of 5.1, with its hypotheses:
- an artinian and noetherian `𝕜`-linear abelian category with a Rouquier action by exact functors;
- `ℚ ⊗ K₀ ≅ V(λ)`;
- the highest weight subcategory equivalent to `Vect`;
- `y` nilpotent on each `Fᵢ`.

Give it the *Needs:* TwoKacMoodyAlgebras §§3.1, 4.1–4.2. Alternatively, record it as a supplier gap on that roadmap.

## R06 (P2) — Finite-dimensionality of `T^λ(ν)` is stated for all parameters, but its route is Webster's, which assumes homogeneous parameters

1.4 (lines 305–310) states "Over a field `𝕜`, `T^λ(ν)` is finite-dimensional". `finite_tensorProductAlgebra` (`Suggested.lean`, line 338) carries no homogeneity hypothesis, unlike `free_finite_laurentK0`, the file's other statement over a field.

The route is Webster's Lemma 5.25 and Prop. 5.31. Webster assumes throughout that every `Qᵢⱼ` is homogeneous (Webster, §2.2, p. 8). His Lemma 5.25 rests on the standard filtrations of Prop. 5.21, whose proof ends with a dimension count that uses the graded Euler form (Lemma 4.36, Thm. 4.38). Nothing in the README covers inhomogeneous parameters, whereas KLRAlgebras §6.2 does cover them for `R^Λ`, through Kang–Kashiwara's Lemma 4.3.

Repair: add `P.IsHomogeneous` to 1.4 and to `finite_tensorProductAlgebra`, or give a route that is valid for all parameters.

## R07 (P2) — Webster's Prop. 9.18 matches braiding with twisting functors only for the labels `(ω₁, …, ω₁)`, but 9.4 states it for all fundamental labels

9.4 (lines 708–712) works with `T^{(ω_{π₁}, …, ω_{π_ℓ})}` and lists that "braiding functors match twisting functors and cups and caps match Enright–Shelton functors (Webster, Prop. 9.18, Prop. 9.20)". Prop. 9.18 (p. 94) assumes `λ = (ω₁, …, ω₁)`, so that the parabolic is the Borel subalgebra. Only Prop. 9.20 (cups and caps) is stated for general fundamental labels.

Repair: restrict the braiding clause to `λ = (ω₁, …, ω₁)`, or cite a source for general fundamental labels.

## R08 (P2) — The route to quasi-heredity in 4.2 says each `T^{(λ_r)}(μ)` is `𝕜` for minuscule `λ_r`, which is false

4.2 (lines 435–437) reads: "`End(S) ≅ 𝕜` for every indecomposable standard module because each `T^{(λ_r)}(μ)` is `𝕜` when `λ_r` is minuscule".

Counterexample: `sl₄`, `λ_r = ω₂`, black content `α₁ + α₂ + α₃`. The non-zero words are `(2, 1, 3)` and `(2, 3, 1)`. All four pairings `⟨F_𝐢v, F_𝐣v⟩` equal `1`, and the crossing between the two words squares to the unit `t₁₃`. So `R^{ω₂}(α₁ + α₂ + α₃) ≅ Mat₂(𝕜)`. Webster's proof of Prop. 8.3 says only that these weight spaces are equivalent to `Vect`, and that is all the argument needs.

Repair: "each `T^{(λ_r)}(μ)` is Morita equivalent to `𝕜` (a matrix algebra over `𝕜`)".

## C01 — The TwoKacMoodyAlgebras contract describes that roadmap as not yet written

Line 845 says that roadmap "has no merged text or open pull request". It is now an open roadmap with numbered sections, yet the *Needs:* lines of 2.2, 5.1, 5.2 and 9.3 cite it without sections. The sentence would be replaced by the sections consumed: §§1.3–1.5, 3.1–3.4, 4.1–4.2 and 5.1–5.3.

## C02 — The direction of the shift in `𝔍^R𝔉ᵢ𝔍` is left to the implementer

2.1 (lines 339–340) ends with "prove the sign of the shift from Conventions 7". The comparison map is right multiplication by the red–black crossing, which is homogeneous of degree `dᵢλ_ℓ(i)`. So in Conventions 7, `𝔍^R𝔉ᵢ𝔍 ≅ 𝔉ᵢ⟨dᵢλ_ℓ(i)⟩`. Webster's `(−μ^i)` becomes `⟨μ^i⟩` in that convention, but it lacks the factor `dᵢ` that his own proof gives (see Source issues). Would state it so.

## C03 — `(0, 2ρ^∨(λ))` in Layer 7 is Webster's `κ`, not a root function

Lines 576–577 call `(0, 2ρ^∨(λ))` the root function of the standard module whose head is `L_λ`. In Webster's Lemma 7.3 that superscript is `κ`: no black strand left of the first red strand, and `2ρ^∨(λ)` black strands left of the second. In the README's terms the word is `(1, 𝐢^λ, 2)`, with root function `(0, λ + λ*, 0)`.

## C04 — Three statements of `Suggested.lean` ask an implementer for little

`nonempty_algEquiv_zero` and `subsingleton_of_isEmpty` restate the Checks of 1.1 (the boundary cases `ν = 0` and `ℓ = 0`). `free_finite_laurentK0` holds for every finite-dimensional graded algebra over a field, by graded Krull–Schmidt, so given `finite_tensorProductAlgebra` it does not test the categorification of Layer 3. Would mark the first two as sanity checks in their docstrings, and say in the third's docstring that it is a consequence of finite-dimensionality, not the comparison with `V_𝒜(λ)`.

## C05 — The module docstring names a declaration that does not exist

Line 30 of `Suggested.lean` calls the cyclotomic comparison `cyclotomicEquiv`; the declaration is `nonempty_cyclotomicEquiv`.

## C06 — Three dependency lines do not match what their items use

- The *Needs:* line of 1.2 lists 1.3, and that of 1.3 lists 1.2. The grading item of 1.2 needs only 1.1, and its red-strand isomorphisms need 1.3, so 1.2's line would be split by item.
- 0.3 orders the standard basis "by the dominance order of Layer 4.1", which its *Needs:* line omits and which would make Layer 0 depend on Layer 4. The order would be defined on words in 0.1.
- The finiteness item of 1.4 is proved, as it says itself, in 4.2. It would live in 4.2 only, with 1.4 pointing forward to it.

## N01 — Five supplier-contract headings carry pull-request numbers

Lines 869, 875, 898, 902 and 908 (for example "(PR 3300)"). Cite the roadmaps by name.

## N02 — `Suggested.lean` imports another roadmap's module

Line 7 imports `TauCetiRoadmap.KLRAlgebras.Suggested`. The file reaches `TauCeti.permCoxeterSystem`, `TauCeti.LaurentK0` and `TauCeti.gradedFiniteProjectiveModulesExactStructure` only through that import. The rule is `import Mathlib` followed by the `TauCeti.*` modules the file uses.

## Verified sound

| Statement | Instances tried | README / Lean side | Computed or source side | Result |
| --- | --- | --- | --- | --- |
| 0.1 `p(w)`, `s(w)` | `sl₂`, `(ω, ω)`, weight 0; `(2ω)`, weight `−2ω` | `p(1,2,i) = qFv⊗v + v⊗Fv`; `p` span `V_𝒜` | first value recomputed; `p(1,i,i) = [2]F^{(2)}v` | R01 |
| 0.2 form | `sl₂`, `(ω, ω)`, weight 0, from (a)–(c) | `⟨Fx,Fx⟩ = 1+q²`, `⟨Fx,Fv⊗v⟩ = q`, `⟨v⊗Fv,Fv⊗v⟩ = q−q⁻¹`, `⟨Fv⊗v,v⊗Fv⟩ = 0` | same values; also `⟨Fv⊗Fv,Fv⊗Fv⟩ = 1`; Prop. 4.33, (3.30) match | holds |
| 1.1 presentation | polynomial representation on `e(i,r,i)`; cost on `e(i,r)`, `e(r,i)` | defect `+Σ y_p^a y_{p+2}^b`; `σ²e = y^λ` | `(y₁^λ − y₃^λ)/(y₁ − y₃)`, sign independent of which crossing carries `y^λ` | holds |
| 1.2 degrees | `genDegree` against Def. 4.4; red triple homogeneity | `−dᵢaᵢⱼ`, `2dᵢ`, `dᵢλ_r(i)` | Def. 4.4 the same; both sides `2dᵢλ − 2dᵢ` | holds; C06 |
| 1.3 basis | `ν = 0, ℓ = 0`; `ν = αᵢ, λ = (λ₁)` | index set one element; `y^a e`, `σy^a e` | element `e(∅) = 1`; `T^λ(αᵢ) = k[y]/(y^{λ₁(i)})` | holds |
| 1.4 Checks | `sl₂ (ω,ω)` weight 0 and `−2ω`; `sl₃ (ω₁,ω₂)` weight 0 | dims 5, `Mat₃`, 19 | Gram sums at `q = 1`: 5; 9; `A,B,B,C` gives 19 | holds |
| 1.4 finiteness | parameters inhomogeneous | no `hP` | Webster assumes `Qᵢⱼ` homogeneous; Lemma 5.25 uses graded dimension count | R06 |
| 2.1 shift | `𝔍^R𝔉ᵢ𝔍` | sign left open | right multiplication by crossing, degree `dᵢλ_ℓ(i)`: `𝔉ᵢ⟨dᵢλ_ℓ(i)⟩` | C02 |
| 2.2 action | `ℓ = 1` against TwoKacMoodyAlgebras §4.1 | `Fᵢ ↦` induction, weight `Λ − β` | `Eᵢ ↦` induction, weight `−Λ + β` | R04 |
| Layer 3 | `sl₂ (ω,ω)` weight 0; `(2ω)` weight `−2ω` | Gram `[[1,q],[q,1+q²]]`; `[P(w)]` span | gdim Homs `1, q, q, 1+q²`; `[P(1,i,i)] = [2][P]` | R01 |
| 4.1 order, `S(w)` | `a = (1,i,2)`, `b = (1,2,i)` | `α_b < α_a`; dims `S(a)=2`, `S(b)=1`, `P(b)=3` | §5.1 partial sums left of red `j` agree; same dims | holds |
| 4.2 stratification | `(2ω)` weight 0; minuscule `sl₄ ω₂` | `𝕜[y]/y²` not QH; "`T^{(λ_r)}(μ)` is `𝕜`" | not QH confirmed; `R^{ω₂}(α₁+α₂+α₃) ≅ Mat₂(𝕜)` | R08 |
| 4.3 | Thm. 5.30, Prop. 5.31, Cor. 5.32, Prop. 5.33, Thm. C | `End(P⁰) ≅ R^{|λ|}` | `End(P⁰) ≅ T^{|λ|} ≅ R^{|λ|}` via Cor. 4.21, Thm. 4.18 | holds |
| 4.4 `C^↑` | `A⟨−n⟩` in homological degree `n` | admitted | class `Σ(−1)ⁿq^{−n}[A] ∉ ℤ((q))`; Def. 4.8 excludes it | R03 |
| 4.4 Check | resolution of `𝕜` over `𝕜[y]/y²` | `[A]/(1+q²)` | `Σ(−1)ⁿq^{2n}[A]`, generators in degree `2n` | holds |
| 5.1 TPC | Losev–Webster §3.2 | (TPC1)–(TPC3), infinite field | same axioms, infinite field | holds |
| 5.2 uniqueness | Losev–Webster Thm. 6.1, Thm. A, Thm. 4.10, Cor. 4.11, Thm. 5.1, Cor. 6.3–6.5 | locators | all present, statements match | holds; R05 |
| 5.3 crystal | `sl₂ (ω,ω)`, `f̃` on `T^λ(0)` simple | open convention | head of `P(1,2,i)`, label `(b₊,b₋)`; Kashiwara gives `b₁⊗b₀` | R02 |
| Layer 6 Check | `sl₂ (ω,ω)` | `v^{1/2}`; `v^{1/2}`, `−v^{−3/2}` | `(c(ν) − c(λ) − c(μ))/2` gives `1/2`, `−3/2`; Webster (1.1) normalization | holds |
| Layer 7 Check | `sl₂`, `ω` | `ℜ = [1]⟨−3/2⟩`, `−v^{3/2}` | Def. 7.12 transcribed; standard twist `v^{(ω,ω+2ρ)} = v^{3/2}` | holds; C03 |
| 8.1 ST structure | `sl₂`, `ω`, framing 0 | sign `(−1)^{1·(0−1)}` | Prop. 8.8 exponent `2ρ^∨(λᵢ)(wr − 1)`; `−[2]` | holds |
| 8.2 | Thm. 8.6, Prop. 8.1, Thm. 8.2, Prop. 8.3, Prop. 8.4, Thm. 8.11 | unknot `2ω` at `t = 1`: `[3]` | `q⁻² + 1 + q² + 0`; Thm. 8.11 shift `⟨4(λ,ρ)⟩` | holds |
| 9.2 | `m = 1` | both five-dimensional, two simples | TPAG Thm. 3.7, Thm. 3.1; KhovanovArcAlgebras §3.1 rank 5 | holds |
| 9.4 | Cor. 9.10, Prop. 9.11, 9.14, Cor. 9.15, Prop. 9.18, 9.20, 9.21; BLW | braiding = twisting for fundamental labels | Prop. 9.18 only `(ω₁,…,ω₁)`; BLW Thm. 2.12, 5.12, B, alg. closed char 0 | R07 |
| `basis_theorem` | `ν = 0`, `ℓ = 0`; `N − 1` junk | every `k`, every `P` | one index; `Fin (0−1) = Fin 0` harmless | holds |
| `nonempty_cyclotomicEquiv` | `ν = 0`; `ν = αᵢ`, `Λ(i) = 0` | `T^{(Λ)} ≅ R^Λ` | `k ≅ k`; `0 ≅ 0`; cyclotomic relation on leftmost strand matches red-left | holds |
| `free_finite_laurentK0` | `ℓ = 0`, `ν ≠ 0` | free, finite | `K₀ = 0`; in general a consequence of finite-dimensionality | C04 |

- Source locators checked against the text: about 95. These are 70 in Webster (arXiv:1309.3796v3) and 16 in Losev–Webster (arXiv:1303.1336v3), plus TPAG 1312.7357v2 (6), Canonical bases 1209.0051v5 (3), Mackaay–Webster 1502.06011v1 (1) and BLW 1310.0349v3 (3). Examples: Webster line 436 (homogeneous `Qᵢⱼ`); line 1799 (Def. 4.8); line 2391 (Def. 4.34, divided powers); line 4709 (proof of Prop. 8.3); line 5236 (Prop. 9.18); Losev–Webster lines 1023–1058 (Def. 7.1, Thm. 7.2).
- Library declarations opened at the pins:
  - Tau Ceti: `permCoxeterSystem` (TauCeti/GroupTheory/Perm/Coxeter.lean:195), `LaurentK0` (TauCeti/CategoryTheory/GrothendieckGroup/Laurent/Basic.lean:103), `gradedFiniteModulesExactStructure` and `gradedFiniteProjectiveModulesExactStructure` (TauCeti/Algebra/Category/GradedModuleCat/CartanMap/Basic.lean:400, 409), `GradedModuleCat` and `shiftObj` (…/GradedModuleCat/Basic.lean:62, 273), `smulGradedDimension` (…/Idempotent/GradedDimension.lean:173).
  - Mathlib: `DerivedCategory` (Mathlib/Algebra/Homology/DerivedCategory/Basic.lean:87), `IsIdempotentElem` (Mathlib/Algebra/Group/Idempotent.lean:37), `DirectSum.Decomposition` (Mathlib/Algebra/DirectSum/Decomposition.lean:55).
- Cross-roadmap citations resolved:
  - on main: KLRAlgebras (8 names, §§1.1–6.2), KacMoody (Layer 0, §2.1), KacMoodyPartII (§§0.3, 1.2, 2.3, 3.2, 5.2, Layer 5), QuantumEnvelopingAlgebras (§§1.1–1.3, 3.1, 4.1), DiagrammaticCoherence (§§1.4, 1.5, 7.1, 8.1, 8.2), KhovanovHomology (§§3.4, 3.6, 3.7, Layer 4), Foams (§§4.1, 4.2), DGAInfinity (§11.2);
  - at open heads: QuantumGroupsAtRootsOfUnity (§§2.1–2.3, Layer 3, 6.1–6.2), StratifiedAlgebras (S1.2, S1.3, S2.2, S2.3, S5.1–S5.2, `IsPrestandardlyStratified`, `IsQuasihereditary`, dual-numbers example), KhovanovArcAlgebras (§§1.3, 3.1, 4.3), EquivariantGlNLinkHomology (Conventions, §§2.2–2.3, Scope), GlNLinkHomologyFunctoriality (§0.3, Layer 2, §2.2), TwoKacMoodyAlgebras (§§1.3–1.5, 3.1–3.4, 4.1–4.2, 5.1–5.3).
  - All found, except the uniqueness statement attributed to TwoKacMoodyAlgebras (R05).
- Dependency check output: `depcheck: 51 roadmaps, 250 edges, 0 problem(s)`. No upward or cyclic supplier.
- Automatic checks: the TeX-syntax hit was set aside (below); the pull-request-number hits are real (N01); the import hit is real (N02).
- Elaboration: `lake env lean` on `TauCetiRoadmap/TensorProductAlgebrasAndKnotHomology/Suggested.lean` exits 0 with 8 `sorry` warnings and nothing else. `#check @` of 22 declarations (all 8 theorems and 14 definitions) gives elaborated types that match the README statements; no binder is lost.
- Downstream use: `K₀(T^λ) ≅ V_𝒜(λ₁) ⊗ ⋯ ⊗ V_𝒜(λ_ℓ)` (README summary, Layer 3), 7 clauses:
  - `T^λ(ν)` → 1.1;
  - grading → 1.2 with `IsHomogeneous`;
  - split graded `K₀` → `TauCeti.LaurentK0` of `gradedFiniteProjectiveModulesExactStructure`;
  - `V_𝒜(λ_r)` → KLRAlgebras §6.1 / KacMoodyPartII §5.2;
  - tensor product with `U`-action → QuantumEnvelopingAlgebras §1.2, 0.1;
  - divided-power action on `K₀` → 2.2 through TwoKacMoodyAlgebras `𝒰̇` (convention: R04);
  - `[P(w)] ↦ p(w)` with Euler form → 0.1, 0.2, Layer 3 (spanning over `𝒜`: R01).
  - Not statable at the pins: Tau Ceti has only `U_q(sl₂)`. The docstring is right.
- Downstream use: Losev–Webster uniqueness (5.2), 6 clauses:
  - TPC → 5.1;
  - Rouquier 2-representation → TwoKacMoodyAlgebras §3.1;
  - standard stratification (Losev–Webster Def. 2.1) → 4.2;
  - simple categorifications → none (R05);
  - splitting and double centralizer → 5.2 targets;
  - `T^λ`-mod is a TPC → 5.1.
  - Not statable; the docstring says so.
- Downstream use: tangle functor `Φ(T)` decategorifying to RT (8.2), 6 clauses:
  - framed tangles and Morse words → DiagrammaticCoherence §§1.5, 7.1;
  - functors → Layers 6–7;
  - categories `C^↑` → 4.4 (definition wrong: R03);
  - derived categories → Mathlib `DerivedCategory`;
  - ribbon category → QuantumGroupsAtRootsOfUnity §§2.2–2.3 with 8.1;
  - RT evaluation → DiagrammaticCoherence §8.1.
  - Not statable; the docstring says so.

Overlap check: read TwoKacMoodyAlgebras, KhovanovArcAlgebras, EquivariantGlNLinkHomology, AnnularKhovanovHomology and SpidersAndWebs (open), and KLRAlgebras, KacMoodyPartII and DiagrammaticCoherence (main). Shared objects and their owners:
- cyclotomic 2-representation, Rickard complexes, foamation: TwoKacMoodyAlgebras;
- `R^Λ`, `K₀(R^Λ)`: KLRAlgebras;
- `K_Λ`: KhovanovArcAlgebras;
- `KhR_N`: EquivariantGlNLinkHomology;
- crystals: KacMoodyPartII;
- framed tangles and RT evaluation: DiagrammaticCoherence;
- bar involution on tensor products: QuantumGroupsAtRootsOfUnity §6.2 in finite type, this roadmap 0.3 for symmetrizable data;
- Webster's algebras and invariants: this roadmap, as TwoKacMoodyAlgebras and EquivariantGlNLinkHomology state.

Each is cited and none is owned twice. Ownership against open pull requests was checked through their heads.

Source independence: 24 passages compared with 6 sources, none shared beyond statements the mathematics forces (theorem statements of about a dozen words, the TPC axioms). The largest share is Webster (arXiv:1309.3796v3), about 130 of 182 numbered locators. Contents compared with Webster: Layers 1–4 and 6–8 run in the order of its §§4–8, but the *Needs:* lines force that order (2 on 1, 3 on 2, 4 on 1–3, 6 on 1–5, 7 on 4–6, 8 on 6–7). Layers 0, 5, 8.1 and 10 have no counterpart chapter, and each layer's scope is the roadmap's own: independent.

Research link: the headline targets are Webster's categorification of Reshetikhin–Turaev invariants for every simple `𝔤` (Webster, Mem. AMS 2017) and Losev–Webster uniqueness (Selecta 2015). Brundan–Losev–Webster (IMRN 2017) use the latter for the graded super Kazhdan–Lusztig conjecture, and Mackaay–Webster (Adv. Math. 2018) use the former to compare type A knot homologies. This rests on the README's references, BLW Thm. B and Mackaay–Webster Thm. A.

## Not verifiable

- Lusztig, *Introduction to quantum groups* (book, not openly available): Thm. 27.3.2 in Layer 10, outside the sample; not checked.
- Bao–Wang, Snyder–Tingley, Elias–Williamson, Stroppel–Webster, Brundan–Stroppel, Rouquier, Kang–Kashiwara, Queffelec–Rose and *Weighted KLR algebras*: cited outside the sample; not opened.

Automatic checks set aside as false positives: the TeX-syntax scanner flagged `v^{1}` on README line 153, which lies inside a code span that opens on line 152; the scanner did not follow the span across the line break.

## Source issues

- **Misprint** in Webster-KI at Def. 5.1, p. 49: the source says the submodule is generated by images from triples greater than or equal to the given one; it should be strictly greater, else the identity lies in it and the standard module is zero; affects nothing.
- **Misprint** in Webster-KI at the display defining root functions, §5.1, p. 48: the source says block `k` sums letters with `κ(k−1) < j ≤ κ(k)`; it should be `κ(k) < j ≤ κ(k+1)` (the block right of red strand `k`, as Prop. 5.3 uses); affects nothing.
- **Misprint** in Webster-KI at Prop. 4.32, p. 43: the source says the shift is `(−μ^i)`; it should be `(−⟨αᵢ, μ⟩) = (−dᵢμ^i)`, the degree of the red–black crossing that the proof cites; affects a stated result.
- **Misprint** in Webster-KI at Thm. 5.28, p. 59 (with Notation, p. 6): the source says classes lie in `K₀ ⊗ ℤ((q))`; with its convention `[A(i)] = q^i[A]`, its own resolution gives series in `q⁻¹`, so it should be `ℤ((q⁻¹))`; affects nothing.

## For the human reviewers

- The Provenance section (README lines 933–943) names a public Apache-2.0 formalization, `apellis/categorification-lean`, with a declaration `Stendhal.TensorProductAlgebra`. `Suggested.lean` declares `TensorProductAlgebra` by a `RingQuot` presentation. The two files were not compared, so whether a licence applies is open.
