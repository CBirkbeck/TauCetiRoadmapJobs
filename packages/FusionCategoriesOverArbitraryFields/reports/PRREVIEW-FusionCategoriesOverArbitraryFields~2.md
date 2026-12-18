# Review of FusionCategoriesOverArbitraryFields (pull request #7101 at 20dcf4c)
**Verdict:** needs changes

**Summary.** Changes are needed: eight findings. The weight symmetry `d_i = d_{iᵛ}` of 0.2, stated in `Suggested.lean` for an arbitrary index set, is false for infinite bases (an explicit ring is given below), and 1.3 and the Summary assert the weak based ring with weights `dimₖ End(S)` without the split-unit hypothesis that 1.2 carries. The fourth-power restriction `n = 4ᵐ` is statable at the pins and is absent from the Lean file; three supplier citations do not state what is used or leave a second owner; 4.2 is false at `m = 0`. There are seven small corrections and two format notes, none blocking; one licence question is left for a human.

## R01 (P1) — The symmetry `d_i = d_{iᵛ}` does not follow from the weak based ring axioms when the basis is infinite

Section 0.1 says "The basis index may be infinite here", 0.2 (line 75) asks to prove `d_i = d_{iᵛ}`, and `WeakBasedRingData.weight_dual` (`Suggested.lean`, line 79) states it for every `ι`. An implementer is asked to prove a false theorem.

Let `A` be the ℤ-span, inside the integer functions on `ℂˣ × ℂˣ` under convolution `(f∗g)(u,w) = Σ_v f(u,v) g(v,w)`, of the indicator functions `b_(a,b,c)` of the curves `uᵃ = c·vᵇ` (`a, b ≥ 1` coprime, `c ∈ ℂˣ`). The sums are finite, the indicators are independent, the unit is `b_(1,1,1)` (the diagonal), and

    b_(a,b,c) ∗ b_(a',b',c') = h · (sum of g distinct basis elements),   h = gcd(b, a'),

so the structure constants are nonnegative. Transposition is a ring anti-automorphism permuting the basis involutively, `(a,b,c)ᵛ = (b,a,c⁻¹)`. The diagonal occurs in `b_i ∗ b_j` only for `j = iᵛ`, with coefficient `b`. So every field of `WeakBasedRingData` holds with `weight (a,b,c) = b`, while `weight ((a,b,c)ᵛ) = a`. Concretely `b_(1,2,1) ∗ b_(2,1,1) = 2·1` and `b_(2,1,1) ∗ b_(1,2,1) = 1 + b_(1,1,−1)`: weights 2 and 1.

For a finite basis containing the unit the statement is true: computing `τ(b_i b_j b_{kᵛ})` in two ways gives `N_ij^k d_k = N_{j kᵛ}^{iᵛ} d_i`, and three applications give `r_k = r_i r_j` whenever `b_k` occurs in `b_i b_j`, where `r_i = d_i / d_{iᵛ}`; the powers of `b_i` are nonzero, so `r_iⁿ` takes finitely many values and `r_i = 1`. The smallest change is to state 0.2 and `weight_dual` for a finite basis with unit a basis vector (`[Finite ι]`, `B.IsUnital`), or else to make `weight (dual i) = weight i` a field of the structure; either way the ring above is a negative-control Check. (I did not settle the finite case with a non-basis unit.)

## R02 (P2) — 1.3 and the Summary give the weights `dimₖ End(S)` without the split-unit hypothesis of 1.2

Section 1.3 (lines 125–127) equips the Grothendieck group "of a finite semisimple rigid category" with weights `S ↦ dimₖ End(S)` and proves the axioms "using 1.2", but 1.2 assumes a split simple unit and 1.3 does not; the Summary (lines 5–7) says the coefficient of the unit in `X ⊗ Xᵛ` "is its dimension over the ground field" with no hypothesis. By the Conventions a fusion category only has a simple unit.

Finite-dimensional ℂ-vector spaces, regarded as an ℝ-linear category, satisfy every convention (ℝ-bilinear tensor product, rigid, simple unit), and `dim_ℝ End(1) = 2`, while the coefficient of `[1]` in `[1]·[1]` is 1. In general the multiplicity is `dimₖ End(S) / dimₖ End(1)`. Add "with split simple unit" to 1.3 and to the Summary sentence (or state the weight as the dimension over `End(1)`), and keep this example as a Check.

## R03 (P2) — The fourth-power restriction is statable at the pins and is not in `Suggested.lean`

The Summary's first headline (a rank-two category with `[X]² = n[1]` has `n = 4ᵐ`, and `dimₖ End(X) = n`) mentions only carriers that exist at the pins, yet the file states three lemmas of Layers 0–1 and its docstring lists only scalar extension, `D_Q^±` and the classification as absent. The following elaborates in the file's namespace against the pinned libraries (with `sorry` as the only warning):

```lean
theorem rank_two_fourth_power (k : Type w) [Field k] [PerfectField k]
    {C : Type u} [Category.{v} C] [Abelian C] [Linear k C] [MonoidalCategory C]
    [MonoidalPreadditive C] [MonoidalLinear k C] [RigidCategory C] [HasFiniteBiproducts C]
    [TauCeti.IsFiniteSemisimpleCategory C] [∀ X Y : C, FiniteDimensional k (X ⟶ Y)]
    [Simple (𝟙_ C)] (h1 : IsSplitObject k (𝟙_ C)) (X : C) [Simple X]
    (hX : IsEmpty (X ≅ 𝟙_ C))
    (hrank : ∀ S : C, Simple S → Nonempty (S ≅ 𝟙_ C) ∨ Nonempty (S ≅ X))
    (n : ℕ) (e : X ⊗ X ≅ ⨁ fun _ : Fin n => 𝟙_ C) :
    (∃ m : ℕ, n = 4 ^ m) ∧ finrank k (X ⟶ X) = n := sorry
```

The same shape with `k = ℝ` or `[NumberField k]` and conclusion `n = 1 ∨ n = 4` states the necessity half of 4.3. State these, and let the docstring name only the existence and classification statements as not statable.

## R04 (P2) — 3.2 cites PivotalSpherical for an equivalence classification of `Vec^ω_G` that it does not state

The `*Needs:*` line of 3.2 (lines 213–214) names "PivotalSpherical's `Vec^ω_G` construction and its equivalence classification". PivotalSpherical §8.1 constructs the category and proves only that cohomologous cocycles give equivalent categories; the converse, which 3.2 and 3.3 use to tell `D_Q^+` from `D_Q^-` after algebraic closure, is in ConcreteFusionCategories §0.1 ("prove the converse classification"). Rewrite the item as `PivotalSpherical §8.1` for the construction and `ConcreteFusionCategories §0.1` for the classification.

## R05 (P2) — 2.1 takes finite algebra models and Deligne products over a general field from sections stated over an algebraically closed one

Section 2.1 (lines 153–158) proves compatibility of scalar extension with "finite Deligne products" and cites FiniteTensorAndExactModuleCategories §§0.1–0.4 for them. That roadmap's Conventions open "Work over an algebraically closed field `k`", and its §0.4 asserts that the simples of `C ⊠ D` are the `S_i ⊠ T_j`, which fails over ℝ (`ℂ ⊗_ℝ ℂ` is not a field, so the product of the two-dimensional real simple of `C₃` with itself is not simple). The product this roadmap needs has no owner. State here the Deligne product of finite semisimple categories over a perfect field (the Karoubi envelope of the `k`-tensor product, with the decomposition of `S ⊠ T` through `End(S) ⊗ₖ End(T)`), or remove the Deligne-product clause from 2.1, which no later section uses; cite §0.1 only for the algebra model with the remark that its construction does not use closedness, or state that model here.

## R06 (P2) — Positive bases and ordinary based rings are defined here and in BasedRingsAndFusionGradings §0.1, and only its §0.3 is delimited

Sections 0.1–0.2 (lines 56–58 and 72–73) define positive integral bases and "ordinary based rings as the weight-one specialization", and `Suggested.lean` declares `PositiveBasis` and `BasedRingData`. BasedRingsAndFusionGradings (open as pull request #6418, which this README already cites) owns the same objects for a finite basis: its §0.1 (`TauCetiRoadmap/BasedRingsAndFusionGradings/README.md`, line 20 at its head) introduces `PositiveRingData`, `BasedRingData` and `FusionRingData`, and its `Suggested.lean` (line 100) declares a `BasedRingData` with the same unit-coefficient law. The ownership paragraph of 0.2 speaks only of `DualPositiveRingData` in §0.3. Add to it one clause saying how 0.1–0.2 differ from §0.1 there (index possibly infinite, duality carried as a ring anti-isomorphism, weights), and make the finite weight-one case a comparison with that roadmap's `BasedRingData` rather than a second definition.

## R07 (P2) — 4.1 asks to prove what SemisimpleAlgebras §6.5 owns, and its needs line names an unowned "primary decomposition" instead of §6.5

Section 4.1 (lines 230–233) says "define the period … Prove that period and index have the same prime divisors", then says this "is supplied by" SemisimpleAlgebras §6.5, and its `*Needs:*` line (lines 240–241) lists §§6.1–6.3 "and primary decomposition for central simple algebras", which no cited section provides, and does not list §6.5. The theorem then has two owners and the dependency edge to §6.5 is missing. Keep in 4.1 only the deduction used here (a two-torsion class has `dimₖ Q = 4ᵐ`) and write `*Needs:* RepresentationTheory/SemisimpleAlgebras §6.5`.

## R08 (P2) — In 4.2 the Brauer class does not have order two when `m = 0`

Section 4.2 (lines 245–248) asserts a division algebra "of dimension `4ᵐ` whose Brauer class has order two" and then says "Include the cases `m = 0` and `m = 1` explicitly". For `m = 0` the algebra is `ℂ` and its class is trivial, of order one. Write "order dividing two (exactly two for `m ≥ 1`)".

## C01 — The journal data of [EG] are wrong

The References (lines 293–294) give "International Mathematics Research Notices 2012, no. 9, 2063–2088". The publisher's record (DOI 10.1093/imrn/rnr119) is volume 2012, no. 13, pp. 3040–3063. The same line was added to the references of RepresentationTheory/SemisimpleAlgebras.

## C02 — Schur's lemma for a simple object is in Mathlib

Section 1.1 asks to "prove Schur's lemma in the form that every nonzero endomorphism is invertible" and to package `End(S)` as a division algebra. Mathlib has both at the pin, in `Mathlib/CategoryTheory/Preadditive/Schur.lean`: `CategoryTheory.isIso_iff_ne_zero` and the `DivisionRing (End X)` instance for a simple object of a preadditive category with kernels. Cite them; what remains for 1.1 is the `k`-algebra structure, finite dimension and the comparison with `End(Sᵛ)`.

## C03 — For `R_n` a marking carries no information

The Conventions (lines 46–47) and 3.3 distinguish marked from unmarked categorifications. With basis `1, x` the unit class is determined, so every equivalence preserves the marking and the two classifications coincide. Say so, or drop the distinction until a ring with a nontrivial based automorphism is treated.

## C04 — The comparison with `DualPositiveRingData` exists only for a finite basis containing the unit

Section 0.2 says it "proves the comparison which forgets it to `DualPositiveRingData`". BasedRingsAndFusionGradings §0.3 requires a finite basis and a single unit basis element, while a weak based ring of 0.2 may be infinite and non-unital. State the comparison for weak fusion rings.

## C05 — Two needs lines omit a section their statement uses

Section 2.2 relates the splitting to the Wedderburn decomposition of `K ⊗[k] End(S)`, where `End(S)` need not be central; that is SemisimpleAlgebras Layer 2, not §§4.1–4.3. Section 4.3 says `R_n` is categorifiable "exactly" for `n = 1` or `n = 4` over every number field, which needs a quaternion division algebra over each number field: BorelRegulators §3.2 (`a = 2`).

## C06 — The locator of 1.2 names no proposition and points at a statement that does not give the value

"[EG] Proposition in §4.1" is Proposition 4.2 (p. 14), which says only that the coefficient is positive, by Schur's lemma. The value `dim End(X_i)` is stated in [EGNO] §4.16, p. 88. Cite both by number.

## C07 — `simpleEndWeight_rightDual` does not use that `X` is simple

`End(Xᘁ) ≃ End(X)ᵐᵒᵖ` is `k`-linear for every object of a rigid `k`-linear monoidal category, so `[Simple X]` can be dropped, or the name can say that the statement is about any object.

## N01 — Sentences that describe the state of the work rather than the mathematics

"target added with this roadmap; it is not present in the pinned Tau Ceti library and must not be cited as already implemented" (4.1), "until that proof is available" (3.1, which also leaves centrality either proved or assumed: the proof through `End(X) ⊗ k̄ ≅ M_ℓ(k̄)` settles it), "authorized publication" and the drafting credit (line 24–25), "A future nonsplit presentation theory", "a natural continuation after this roadmap".

## N02 — Several supplier items are named without a section or a declaration

"PivotalSpherical's finite semisimple and simple-class APIs" (1.2), "`SplitK0` multiplication and fusion-coefficient interfaces" (1.3), "finite Galois theory" (2.2). The first two are pinned declarations (`TauCeti.IsFiniteSemisimpleCategory`, `TauCeti.SimpleClasses`, `TauCeti.simpleMultiplicities`, `TauCeti.SplitK0`, `TauCeti.fusionCoeff`); name them. The README has no list of supplier contracts where they would otherwise be found.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 positive basis, `τ` | group ring; diagonal unit; EGNO Def. 3.1.1, (3.1) | `τ(b_i)=1` iff `b_i` in support of 1; Lean `tau` same | agrees | none |
| 0.2 weak weights, `weight_dual` | curves `uᵃ=c vᵇ` on `ℂˣ`; `(1,2,1)`; `1,x`, `x²=4` | weights `b` vs `a`: 2 vs 1; `R_4`: 1, 4 | false for infinite `ι`; true finite unital | R01 |
| 0.2 tensor product of weights | `τ((b_i⊗c_j)(b_k⊗c_l))` | `τ(b_ib_k)·τ(c_jc_l) = d_i e_j` | true | none |
| 0.1–0.2 ownership | BasedRingsAndFusionGradings §0.1, §0.3 | `PositiveRingData`, `BasedRingData` there, finite | two owners | R06, C04 |
| 1.1 split simples, `End(Sᵛ)` | `C₃` over ℝ; ℍ; Mathlib Schur | `End=ℂ`, weight 2; ℍ weight 4; `DivisionRing (End X)` at pin | true; part in Mathlib | C02, C07 |
| 1.2 multiplicity of unit | split unit; `Vec_ℂ` over ℝ | `dim End(S)/dim End(1)`: equals `dim End(S)` iff unit split | true as stated | C06 |
| 1.3 weak Grothendieck ring | `Vec_ℂ` as ℝ-linear | weight 2, coefficient of `[1]` in `[1]²` is 1 | fails without split unit | R02 |
| 2.1 scalar extension | [EG] §3.1 p. 4; supplier field | Karoubi envelope ✓; supplier assumes `k` alg. closed; `ℂ⊗_ℝℂ ≅ ℂ×ℂ` | Deligne clause unowned | R05 |
| 2.2 splitting a simple | `C₃` rotation, `K=ℂ`; [EG] p. 5 footnote | `ℂ⊗_ℝℂ = ℂ²`: orbit 2, multiplicity 1; nonperfect variant matches footnote | true | C05 |
| 2.3 Grothendieck data | `C₃`; ℍ | `2 = 1²·2`; `4 = 2²·1` (`dim End = ℓ²·|O|`) | true | none |
| 3.1 `R_n` consequences | [EG] Thm 4.3 proof; `n=1,4`; char 2 perfect | orbit single, `n=ℓ²`, `End(X)⊗k̄ = M_ℓ(k̄)` so central; char 2: `Br[2]=0`, `n=1` | true | N01 |
| 3.2 `D_Q^±` | `Q=k`; `Q=ℍ`; char 2 | `Q⊗Q ≅ M_n(k)`; `H³(C₂,k̄ˣ)=μ₂`, trivial in char 2 | true; citation wrong | R04 |
| 3.3 classification | forms via `H²(Γ,μ₂)=Br(k)[2]`; marking | bijection with `Br[2] × {±}`; marking forced | true | C03 |
| 4.1 period and index | ℍ; biquaternion; matrix algebra | 2,2; 2,4; 1,1 | true; owner §6.5 | R07 |
| 4.2 every fourth power | `m=0,1,2` | `m=0`: ℂ, order 1; `m=1`: order 2, dim 4 | false at `m=0` | R08 |
| 4.3 number fields and ℝ | ℝ, ℍ; BorelRegulators §3.1, §3.2 | period = index ⇒ degree ≤ 2; quaternion algebra exists | true | C05 |
| `isSplitObject_iff_simpleEndWeight_eq_one` | `simp`, `exact?` | not closed in one tactic | a real target | none |
| fourth-power headline | probe statement at the pins | elaborates; needs `HasFiniteBiproducts`, split unit | statable, absent | R03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.2 | BasedRingsAndFusionGradings §0.3 | yes, at the head of its open pull request | yes | §0.1 not delimited: R06 |
| 1.1 | PivotalSpherical §§3.1–3.4 | yes | partly: split objects, and algebraically closed field in §3.4 | the README says so; nonsplit part is owned here |
| 1.2 | PivotalSpherical (no section) | pinned `TauCeti.IsFiniteSemisimpleCategory`, `SimpleClasses` | yes | N02 |
| 1.3 | PivotalSpherical `SplitK0` (no section) | pinned `TauCeti.SplitK0` | partly; generalisation owned here | N02 |
| 2.1 | FiniteTensorAndExactModuleCategories §§0.1–0.4 | yes | no: algebraically closed field | R05 |
| 2.2 | SemisimpleAlgebras §§4.1–4.3, §6.2 (nested under RepresentationTheory) | yes | yes for central algebras | Layer 2 missing: C05 |
| 3.1 | SemisimpleAlgebras §§4.1–4.4 (nested under RepresentationTheory) | yes | yes | |
| 3.2 | SemisimpleAlgebras §6.1–6.2 (nested under RepresentationTheory) | yes | yes | |
| 3.2 | PivotalSpherical (Layer 8, no section) | §8.1 | construction yes, classification no | R04 |
| 3.3 | SemisimpleAlgebras §6.1 (nested under RepresentationTheory) | yes | yes (`nonempty_algEquiv_of_mk_eq_mk`) | |
| 4.1 | SemisimpleAlgebras §§6.1–6.3, §6.5 (prose) (nested under RepresentationTheory) | yes; §6.5 at this head | yes | §6.5 not on the needs line: R07 |
| 4.3 | SemisimpleAlgebras §6.4 (nested under RepresentationTheory) | yes | yes (`Br(ℝ)`) | |
| 4.3 | BorelRegulators §3.1 | yes | yes (period = index over number fields) | §3.2 missing: C05 |

- Source locators checked against the text: 14 ([EG] §3.1, Def. 4.1, Prop. 4.2, Thm 4.3(i)–(vi) and proof, Thm 4.4; [EGNO] Defs 3.1.1, 3.1.3, §3.8, §4.16, §1.8).
- Library declarations opened at the pin: `TauCeti.IsFiniteSemisimpleCategory` (`TauCeti/CategoryTheory/Semisimple/Basic.lean`), `TauCeti.bijective_algebraMap_end_of_simple` (`TauCeti/CategoryTheory/Preadditive/Schur.lean`), `TauCeti.Algebra.index` (`TauCeti/Algebra/BrauerGroup/Index.lean`), Mathlib `CategoryTheory/Preadditive/Schur.lean`.
- Cross-roadmap citations resolved: 13 (table above).
- Dependency check: `depcheck: 43 roadmaps, 146 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: `sorry` the only warning (three theorems). `#check @name` on every theorem and definition: all section binders present; nothing changed.
- One-tactic probe: none of the three theorems closes with `simp`; no padding found.
- Downstream use: fourth-power restriction ([EG] Thm 4.3(iii), Summary), 7 clauses: perfect field → Mathlib `PerfectField`; finite semisimple → `TauCeti.IsFiniteSemisimpleCategory`; rigid linear monoidal → Mathlib; split unit → `IsSplitObject`; two simple classes → Mathlib `Simple`; `[X]² = n[1]` → biproduct; `n = 4ᵐ` → 3.1 with SemisimpleAlgebras §6.5.
- Downstream use: classification of categorifications of `R_n` ([EG] Thm 4.3(i)), 4 clauses: `Q` central division two-torsion → SemisimpleAlgebras §6.1; `D_Q^±` → 3.2; equivalence → 3.3; classification of `Vec^ω_{C₂}` over `k̄` → no provider cited (R04; ConcreteFusionCategories §0.1).

Overlap check: read BasedRingsAndFusionGradings, FusionArithmeticAndLifting, TypeAFusionReconstruction, BraidedFusionAndModularData, ConcreteFusionCategories, TensorFibreFunctorsAndReconstruction; positive bases and ordinary based rings are shared with BasedRingsAndFusionGradings §0.1 (owner: that roadmap, R06); the classification of `Vec^ω_G` is ConcreteFusionCategories §0.1 (R04); FusionArithmeticAndLifting extends scalars of split coefficient models only, nothing shared.

Source independence: 9 passages compared with 2 sources, none shared; largest share EG, 10 of 18 locators; contents compared with EG (§§2–4): independent, Layers 0–1 and 4 have no counterpart section and Layer 2 precedes the material of its §4.

Research link: the headline targets are Theorem 4.3 of Etingof–Gelaki (2012) on categorifications of the weak fusion rings `R_m`, summarised in Etingof–Gelaki–Nikshych–Ostrik (2015) §4.16; they belong to the theory of forms and descent of tensor categories. Rests on both texts as read.

Scope: mainstream mathematics — Etingof–Gelaki, Int. Math. Res. Not. 2012, no. 13, 3040–3063 (publisher's DOI record) carries every headline; Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205, 2015 (DOI record; authors' final version read) defines weak based rings. No cited author matches the pull request's author.

## Not verifiable

- [CatLib] `FusionRing/PositiveBasis.lean`: the README gives no address for the repository; not opened, so the Lean structures were not compared with it.
- Brauer's theorem, Merkurjev's theorem and the class field theory input were read only as quoted in [EG] (Theorems 4.4, 4.5 and the proof of 4.3(v)), not in [GS], [M], [AT].
- The finite non-unital case of `d_i = d_{iᵛ}` (R01) was neither proved nor refuted.

Automatic checks set aside as false positives: the lead that four declarations of the Lean file lost section binders; their elaborated types carry every binder of the section.

## Source issues

- none

## For the human reviewers

- Licence: 0.1 says to "port the mathematically relevant interface of CatLib's `PositiveBasis`" (C. Shen, `FusionRing/PositiveBasis.lean`); `Suggested.lean` declares a structure of that name. The repository and its licence were not located.
