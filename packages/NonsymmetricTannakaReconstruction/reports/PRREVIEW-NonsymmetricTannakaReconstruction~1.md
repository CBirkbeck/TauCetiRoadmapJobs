# Review of NonsymmetricTannakaReconstruction (pull request #3786 at 37f6c52)

**Verdict:** needs changes

**Summary.** Changes are needed. `graded_bialgebra_reconstruction` in `Suggested.lean` is false as written because it drops k-linearity of the fiber functor. Four other Lean statements leave out compatibility clauses that the README states, although those clauses can be stated at the pins. Two claims need right duals and do not assume them: the bi-Galois claim of §7.1 and the summary's group scheme of tensor automorphisms. A Check of §4.2 fails over ℝ. Layer 0, §1.1 and §7.1 restate results that Tau Ceti, Mathlib or MotivesAndAlgebraicCycles §6.6 already provide, and one headline that can be stated at the pins is missing from `Suggested.lean` (braidings ↔ coquasitriangular structures). There are also nine small corrections and three format notes. Nothing is left for a human to decide.

## R01 (P1) — `graded_bialgebra_reconstruction` is false as stated: it drops the k-linearity that the README requires of a fiber functor

The acceptance test for §5.1 cannot be proved as written. The README requires the underlying functor ω̄ to be a fiber functor, and the Conventions (lines 74–75) define a fiber functor to be k-linear. In `TauCetiRoadmap/NonsymmetricTannakaReconstruction/Suggested.lean`, lines 189–192 assume only that `ω ⋙ forget₂ _ (ModuleCat k)` is additive, faithful and exact. By contrast, `bialgebra_reconstruction` (line 122) does carry `[ω.Linear k]`.

Counterexample. Take k = ℚ(t), let σ : k → k be the field endomorphism t ↦ t², take C = `FGModuleCat k`, and let ω be base change V ↦ k ⊗_{σ,k} V followed by the trivial grading. This ω is strong monoidal, additive, faithful and exact, and it satisfies every hypothesis of the statement. Suppose E : C ≌ `FGComoduleCat k H` and `E.functor ⋙ corestrict π ≅ ω`. Corestriction does not change underlying spaces, so applying the forgetful functor gives `E.functor ⋙ forget ≅ ω̄`. Look at End_C(k) = k. The functor ω̄ sends λ to σ(λ), acting on a line. On the other side, E.functor is full, and the forgetful functor is faithful and k-linear into the endomorphisms of a line. So the image of End_C(k) must be all of k, but σ(k) = ℚ(t²) ≠ k. The repair is to add `[(ω ⋙ forget₂ _ (ModuleCat k)).Linear k]` to the signature.

## R02 (P2) — Four `Suggested.lean` statements drop the compatibility clause the README states, and the reason the docstring gives for this is wrong

**What is lost.** As written, these acceptance tests do not pin down the reconstructed object.
- `bialgebra_reconstruction` (lines 124–126) and `bialgebra_reconstruction_commutative_of_braided` (lines 171–173) allow any monoidal structure on `E.functor` and compare the fibers only by a plain isomorphism of underlying functors.
  - Take C = Rep(G) = `FGComoduleCat k Fun(G,k)` with the twisted fiber functor of the second Check of §4.3, whose Coend(ω) is noncommutative. The conclusion of `bialgebra_reconstruction` already holds with H = Fun(G,k), E = 𝟭 and the identity comparison. So the statement does not identify Coend(ω).
  - Likewise, the braided version does not say that Coend(ω) is commutative.
- `nonempty_ind_equivalence_comoduleCat` (lines 103–107) drops "extending the inclusion" from §1.4.
- `graded_bialgebra_reconstruction` (line 195) uses a plain isomorphism where §5.1 asks for a monoidal one.

**Why the stated reason is wrong.** The docstring (lines 37–40) says there is no monoidal forgetful functor at the pins. In fact `forget₂ (FGComoduleCat k H) (SemimoduleCat k)` gets its monoidal structure by instance search, from Mathlib's `Monoidal.fromInducedMonoidal`: Tau Ceti builds its tensor product with `Monoidal.induced` along that same functor. MotivesAndAlgebraicCycles' `neutralTannakian_recognition` already states its fiber comparison this way. The following statement elaborates with `sorry` as the only warning:

```lean
theorem bialgebra_reconstruction' (k : Type u) [Field k] (C : Type v) [Category.{u} C]
    [EssentiallySmall.{u} C] [Abelian C] [Linear k C] [MonoidalCategory C]
    [MonoidalPreadditive C] [MonoidalLinear k C]
    (ω : C ⥤ FGModuleCat k) [ω.Monoidal] [ω.Additive] [ω.Linear k] [ω.Faithful]
    [PreservesFiniteLimits ω] [PreservesFiniteColimits ω] :
    ∃ (H : Type u) (_ : Ring H) (_ : Bialgebra k H)
      (E : C ≌ TauCeti.FGComoduleCat.{u, u, u} k H) (_ : E.functor.Monoidal),
      ∃ α : E.functor ⋙ forget₂ _ (SemimoduleCat k) ≅
        (ω ⋙ forget₂ _ (ModuleCat k)) ⋙ (ModuleCat.equivalenceSemimoduleCat (R := k)).functor,
        NatTrans.IsMonoidal α.hom := by
  sorry
```

**Repair.**
- State the comparison in this form in both reconstruction theorems.
- For the Ind statement, one option is to add an isomorphism `Ind.yoneda ⋙ E.functor ≅ TauCeti.FGComoduleCat.incl`.
- For the graded statement, either compare monoidally after forgetting to `SemimoduleCat`, or say in the docstring that the monoidal comparison needs the monoidal corestriction of §0.1.
- Delete docstring lines 37–40.

## R03 (P2) — Two statements need right duals and do not assume them; both fail for the monoid example `Vec_M` of §2.1

These two statements are false for categories without duals, and the README's own examples show it:
- §7.1 (lines 858–859) says Coend(ω₁, ω₂) is a bi-Galois object for arbitrary monoidal fiber functors.
- The summary (lines 26–29) says that "the group scheme of tensor automorphisms of `ω` is the spectrum of the largest commutative quotient of `Coend(ω)`".

Take M = {1, 0} and C = `Vec_M` = `FGComoduleCat k k[M]` with ω₁ = ω₂ = forget.
- **§7.1.** By the third Check of §7.1, Coend(ω, ω) = k[M] with Δ. Its Galois map a ⊗ b ↦ a b₀ ⊗ b₁ sends both 1 ⊗ 0 and 0 ⊗ 0 to 0 ⊗ 0, so it is not injective. In general a bialgebra is Galois over itself only when it has an antipode.
- **Summary.** k[M] is commutative. Spec k[M] is the monoid scheme M, and its points over A are the idempotents of A. Tensor automorphisms of ω over A, on the other hand, are the convolution-invertible algebra maps k[M] → A. Such a map sends 0 to an idempotent that is also a unit, hence to 1, so the group of tensor automorphisms is trivial and Spec k[M] is not it.

The repair is to add "when every object of `C` has a right dual" in both places. §2.5 already carries this hypothesis.

## R04 (P2) — The first Check of §4.2 is false over fields such as ℝ or ℚ

Lines 589–592 say: "For `Γ = (ℤ/2)²` and `α` cohomologically nontrivial, `r_σ` is nontrivial: non-isomorphic fiber functors on `Vec_Γ` … give the same Hopf algebra and different cotriangular structures." The Conventions allow any field, but this needs more.

Over k = ℝ, let β ∈ Z²(ℤ/2, ℝˣ) have β(1,1) = −1. It is not a coboundary, because coboundaries take square values there. Let α be β pulled back along the first projection (ℤ/2)² → ℤ/2.
- α restricts to β on the first factor, so it is cohomologically nontrivial.
- α is symmetric, so r_σ(γ, δ) = α(δ, γ) α(γ, δ)⁻¹ = 1.

So two non-isomorphic fiber functors give the same cotriangular structure. The source cited, EGNO Remark 5.14.5, works over an algebraically closed field. The repair is to add "k algebraically closed of characteristic not two", as the second Check of §7.1 does. Alternatively, replace "cohomologically nontrivial" by "with nontrivial alternating form α(δ,γ)α(γ,δ)⁻¹".

## R05 (P2) — §1.1 and §7.1 re-plan the coefficient presentation that MotivesAndAlgebraicCycles §6.6 owns, without citing it

Material that a roadmap on main owns is planned here a second time. MotivesAndAlgebraicCycles §6.6 on main covers two representations T₁, T₂ of one diagram:
- It defines their coefficient module, with commuting left and right coactions.
- It defines the formal presentation with the edge relation `[v′, T₁(f)v, λ] = [v, v, T₂(f)^∨λ]`, and proves that over a field this presentation is the coefficient algebra.
- Its §6.8 proves that, for two neutral fibers, `Spec A₁₂` represents tensor isomorphisms.

Apply this to the full underlying diagram of C, as its §5.2 does. The result is:
- the presentation `(⊕ ω₂(X)^∨ ⊗ ω₁(X))/E` with its two coactions (§7.1, lines 855–857);
- its identification with that roadmap's coalgebra (§1.1, lines 238–240);
- the symmetric comparison in the last sentence of §7.1 (lines 864–866).

§7.1 cites §§6.5 and 6.8 there but not §6.6, and §1.1 cites only §5.2.

The repair:
- Cite MotivesAndAlgebraicCycles §6.6 for the presentation, the coactions and the comparison over a field, taking T₁ = T₂ = ω (or ω₁, ω₂) on the full underlying diagram.
- Keep here what is new: the multiplication coming from J (or J₁, J₂) for nonsymmetric C, the Galois property, and the comparison with Mathlib's `coend`.
- State the last sentence of §7.1 as a consequence of §§6.6 and 6.8.

## R06 (P2) — Layer 0 restates results that the pinned libraries already prove

Several of these targets would have an implementer re-prove facts that are already in the library.

**§0.1 (lines 153–159).**
- It asks for the monoidal structure on the forgetful functor to `SemimoduleCat`. That is Mathlib's `Monoidal.fromInducedMonoidal` applied to Tau Ceti's inducing data, and instance search finds it at the pin (see R02).
- It asks to prove that the forgetful functor is exact. Tau Ceti `Algebra/Coalgebra/Comodule/Finite/Abelian` already has `PreservesFiniteLimits` and `PreservesFiniteColimits` instances for `forget₂ (FGComoduleCat R C) (ModuleCat R)`. The introduction to Layer 0 (line 141) says so itself.

**§0.3 (lines 197–203).**

| Fact in §0.3 | Tau Ceti declaration |
| --- | --- |
| Coeff(M ⊕ N) = Coeff(M) + Coeff(N) | `TauCeti.Comodule.matrixCoefficientSubmodule_prod` |
| Coefficients of quotients | `TauCeti.Comodule.matrixCoefficientSubmodule_le_of_surjective` |
| Coeff(Mᘁ) = S(Coeff(M)) | `TauCeti.Comodule.matrixCoefficientSet_dual` |
| Coeff(M) · Coeff(N) ⊆ Coeff(M ⊗ N) | `TauCeti.Comodule.matrixCoefficientSubmodule_mul_le` |
| B₀ ⊆ Coeff(B₀) | follows from `Subcomodule.toSubmodule_le_matrixCoefficientSubmodule` (`MatrixCoefficient/Regular`) |

The repair is to name these declarations in §§0.1 and 0.3 and in the Tau Ceti supplier contract. The targets would then keep only what is new:
- monoidality of the forgetful functor to `ModuleCat` and of corestriction;
- reflection of isomorphisms;
- the reverse inclusion for ⊗, and subobjects;
- the statements about subcategories and ⟨M⟩.

## R07 (P2) — A headline that can be stated at the pins is missing from `Suggested.lean`, and the docstring names no headline as unstatable

**The missing headline.** The summary (lines 24–25) gives as a headline that a braiding on C "is the same thing as a coquasitriangular structure (universal `r`-form) on `Coend(ω)`". In its comodule form (§§3.1–3.2, braidings on `FGComoduleCat k H` ↔ coquasitriangular structures on H), every carrier exists at the pins:
- Mathlib's `BraidedCategory`;
- Tau Ceti's monoidal `FGComoduleCat`;
- Mathlib's convolution algebra `WithConv (H ⊗[k] H →ₗ[k] k)`, which expresses invertibility of r.

One structure definition with the three axioms of the Conventions is enough to state it.

**Headlines neither stated nor named.** The following are not in the file, and the module docstring does not say why: Radford's projection theorem; Ulbrich's theorem and the bi-Galois classification of monoidal equivalences; the twisting results of §4.2; and the closed-subgroup theorem of §6.3.

**Repair.**
- State the braided correspondence.
- State any of the others that can be stated, as the closed-subgroup theorem can be in the same form as R02.
- Name the rest in the docstring with what each lacks, for instance Yetter–Drinfeld modules and bosonization for Radford's theorem, and the cotensor product for Ulbrich's.

## C01 — The Conventions attribute to EGNO Definition 1.8.3 a stronger notion of surjective functor than EGNO's

Lines 133–134 cite EGNO Definition 1.8.3 for "surjective if `Im F = D`". EGNO calls F surjective when every *simple* object of D is a subquotient of some F(X).

With EGNO's notion the claim of §6.1 fails. Let B be the dual-numbers coalgebra (one group-like g, and an x with Δx = g ⊗ x + x ⊗ g), and let f : k → B include the group-like. The only simple B-comodule lies in the image of corestriction, yet f is not surjective. The README's own definition is the one under which §6.1 holds; it is also the form Deligne–Milne use in Proposition 2.21(b). Would say that the definition is the roadmap's and differs from EGNO's.

## C02 — Four EGNO locators support only a special case or an ingredient of the claim they are attached to

| Where | Claim | What the EGNO locator gives |
| --- | --- | --- |
| §1.2 | Equivalence with all exact functors and all coalgebra maps | Remark 5.2.4: finite bialgebras, with isomorphisms and equivalences as morphisms |
| §1.1 | Coend(forget) ≅ B for an arbitrary coalgebra | Example 5.4.4(i): affine group schemes |
| §1.4 and the docstring of `nonempty_ind_equivalence_comoduleCat` | The Ind equivalence | Exercise 1.9.4: an ingredient |
| Docstring of `exists_coalgEquiv_of_equivalence` | That statement | Theorem 1.10.1: an ingredient |

Would say "generalizing" or "using", or cite where the statement itself is proved.

## C03 — The docstring of `exists_coalgEquiv_of_equivalence` claims uniqueness that the statement neither asserts nor has without α

Lines 55–56 say the equivalence is "induced by a unique coalgebra isomorphism". The statement asserts existence only, and α does not appear in its conclusion. Without α the isomorphism is not unique. Take B = B′ = Fun(G, k) with G nonabelian and E = 𝟭: both e = id and e = conjugation by a noncentral g satisfy `E.functor ≅ corestrict e`. This is the second Check of §1.2. Drop "unique", or state uniqueness relative to α.

## C04 — The second Check of §0.2 quotes the coevaluation's identity as the evaluation's

Suppose the coaction is given by Σ φ₀(m) φ₁ = T(c(φ, m)). Then the evaluation m ⊗ φ ↦ φ(m) is colinear exactly when a₂ T(a₁) = ε(a). The identity quoted at line 192, S⁻¹(a₂) a₁ = ε(a), is the condition for the coevaluation.

The Check's conclusion still stands: at a = x in H₄ with T = S, the two identities give −2gx and 2x, so both fail. Correct the identity.

## C05 — The third Check of §3.1 calls a valid cotriangular structure a "non-example"

At line 508, r(γ, δ) = χ(δ, γ)⁻¹ χ(γ, δ) is a bicharacter with r(γ, δ) r(δ, γ) = 1, so it is an example. The non-example is the constant r = 2.

## C06 — The parenthetical of §5.3 can be read as saying that one-dimensional comodules over a bialgebra are invertible

Lines 690–691 read: "(for a Hopf algebra, or a bialgebra with the object one-dimensional)". Over k[M] from §2.1, the weight-0 line is one-dimensional but not invertible. Would say: over a bialgebra, invertible objects are one-dimensional, and a one-dimensional comodule is invertible exactly when its group-like is a unit.

## C07 — The Movshev statement of §4.3 needs a splitting hypothesis

The idempotents e_χ of k[A], used at lines 604–608, exist only when char k does not divide |A| and k contains the roots of unity of order exp(A). State this; the second Check of §4.3 already assumes it.

## C08 — Several key results are cited by the work only, with no theorem or section number

- Saavedra Rivano 1972 (§2.5)
- Ulbrich 1989 and Schauenburg 1996 (§§7.1–7.2)
- Doi 1993 (§§3.1, 4.2)
- Movshev 1993 (§4.3)
- Takeuchi 1971 (§2.4)
- Joyal–Street 1991 and Schauenburg 1992 (§3.2)

Add the theorem or section numbers.

## C09 — The description's list of what the roadmap builds on is incomplete

"It builds on …" omits PivotalSpherical §8.1, PresentationsOfMonoidalCategories §3.4 and MotivesAndAlgebraicCycles §§6.5 and 6.8. The README cites all of them in the supplier contracts, and the last two are cited in §7.1. Add them to that sentence.

## N01 — The header of `Suggested.lean` uses `module`, ten `public import Mathlib.<submodule>` lines and `public section`; use the single line `import Mathlib` followed by the `TauCeti.*` modules.

## N02 — The module docstring calls the file "not exhaustive", says that discharging it "finishes neither a layer nor the roadmap", and uses "until it exists"; the file is the acceptance test and its docstring should be timeless.

## N03 — §6.5 uses "locally finite" (line 844 and the layer title) for a notion different from EGNO's Definition 1.8.1, which §1.1 uses (line 241); Rep(𝔾_m) is locally finite in the first sense and not in the second. Another name would avoid the clash.

## Questions for the author

- §7.2 states Schauenburg's monoidal Morita theorem, and §7.1 Ulbrich's theorem, for all Hopf algebras over a field. Do the sources assume bijective antipodes, or other hypotheses that the README omits? No legal copy of either paper was available.

## Verified sound

| Statement | Instances tried | Values computed, each side | Result |
| --- | --- | --- | --- |
| 0.1 monoidal forgetful functor | k[Γ], weight lines γ, δ | single γ · single δ = single γδ; probe: the monoidal instance on the forgetful functor to SemimoduleCat is found at the pin | true; duplicates the library (R06) |
| 0.3 coefficient subcoalgebras | k[t], two-dimensional comodule e₂ ↦ e₁⊗t + e₂⊗1 | coefficients 1, t, 0, 1 span {1, t}; diagonal coefficients only give k·1 | true; partly in Tau Ceti (R06) |
| 2.1 bialgebra on the coend | Vec_M, M = {1, 0} | Coend = k[M]; 0 group-like, not a unit, so no antipode; EGNO Thm 5.2.1 and Ex 5.2.6(ii) match | true |
| 2.4 bijective antipode | H₄: S(x) = −gx, S(gx) = x | colinearity of evaluation a₂T(a₁) at a = x: T = S gives −2gx, T = S⁻¹ gives 0; EGNO Cor 5.3.7(ii), Rem 5.3.8, Prop 5.3.15, Rem 5.4.3 | true (C04 on wording) |
| 2.5 tensor automorphisms | O_q(SL₂), q² ≠ 1; k[G] | ab = qba and ab = ba give ab = 0; bc = 0, ad = 1, b = c = 0, so H_ab = k[a^{±1}]; at q = −1, a = d = 0, bc = 1 survives | true with q² ≠ 1; k[G]_ab = k[G_ab] |
| 2.5 Lean target new | `fgPointTensorIsoEquiv` | requires `CommRing H` (Tannaka/Equivalence); `fgPointTensorIsoHom` is defined for a ring H | not a duplicate |
| 3.3 braided fiber gives commutative | ω braided | r on coefficients of v, w is λ(v)μ(w) = ε⊗ε; third axiom then gives xy = yx; sVect: Koszul braiding ≠ trivial one | true |
| 4.1 neutral comparison | Rep(𝔾_m) | degree-one character 1 ↦ 1⊗t, coefficient t, not t⁻¹; DM Thm 2.11 (a)(b), Prop 2.21 (a)(b) at locator | true |
| 4.4 CQG comparison | Rep(C₂) | Fun(C₂, ℂ), dimension 2 on both sides; QuantumGroups §6.1 assumes finite sums, subobjects, simple unit | true |
| 5.1 graded reconstruction (Lean) | k = ℚ(t), σ: t ↦ t², ω = σ-base change | End_C(k) maps onto σ(k) = ℚ(t²), but full faithfulness forces all of k | false (R01) |
| 5.1 README Check | λ(t) = t² on 𝔾_m | character of weight one lies in degree two | true |
| 5.3 invertible objects | Hopf H; bialgebra k[M] | g⁻¹ = S(g) (EGNO Ex 5.3.14); weight-0 line over k[M] is one-dimensional, not invertible | true for Hopf; wording (C06) |
| 5.4 Radford | H₄, ι = k[g], π(x) = 0 | R = span{1, x}; gx ∉ R; Δ_R(x) = x⊗1 + 1⊗x; grading of x is g; g·x = −x | Check true; Theorem 3 not readable |
| 6.2 tensor subcategories | polynomial reps of GL_n | coefficients O(M_n), det⁻¹ missing, not S-stable; Coeff(Mᘁ) = S(Coeff M) | true |
| 6.4 finite generation | k[t^{±1}] | degree-one character tensor-generates k[t]; with S, t⁻¹; EGNO Thm 5.2.3 and 5.3.12 at locator | true |
| 7.1 bi-Galois | Vec_M; (ℤ/2)² over ℂ | k[M]: Galois map sends 1⊗0 and 0⊗0 to 0⊗0; k_α ≅ M₂(ℂ) has no map to a commutative algebra | false without duals (R03); Check true |
| 7.2 monoidal Morita | k[Γ], α | (id, α⁻¹) ≅ id exactly when α = δβ | true; source not readable |
| `exists_coalgEquiv_of_equivalence` | Fun(G,k), G nonabelian, E = 𝟭 | e = id and e = conjugation by g both work; M₂(k)^∨ vs k shows α is needed | true; "unique" wrong (C03) |
| `bijective_of_corestrict_isEquivalence` | B = 0; kg → kg⊕kh | FGComod(0) = {0} forces B′ = 0; inclusion is not essentially surjective | true |
| `injective_iff_full_and_subobject_closed` | O(SL₂) → O(Borel); kg⊕kh → k | full, line ke₁ not an image, not injective; not full, not injective | true both ways |
| `surjective_iff_forall_subquotient` | B = 0, B′ ≠ 0; dual numbers | nonzero Y not a subquotient of 0; with EGNO's simple-object notion it fails | true as stated (C01) |
| `nonempty_ind_equivalence_comoduleCat` | k[t] | regular comodule is the union of span{1..tⁿ} in char 0; char p adds span{1, t^p} | true; weaker than README (R02) |
| `bialgebra_reconstruction` | Rep(G), ω twisted (§4.3) | conclusion met by H = Fun(G,k), E = 𝟭, but Coend(ω) is noncommutative | true but does not pin Coend (R02) |
| `exists_antipode_of_rightRigid` | O(M₂) | a right dual needs T·C = I, so det must be a unit, which fails in k[a,b,c,d] | consistent |
| `antipode_bijective_iff_hasLeftDual` | Fun(G,k); Takeuchi | S² = id, both duals; S injective but not surjective, left duals missing | consistent |
| `fgPointTensorIsoHom_bijective` | H noncommutative, A commutative | (f*g)(xy) = f(x₁)g(x₂)f(y₁)g(y₂): an algebra map | well posed |
| `bialgebra_reconstruction_commutative_of_braided` | sVect, parity-forgetting | ω not braided for Koszul, hypothesis fails; conclusion does not assert Coend(ω) commutative | weak (R02) |
| 4.2 first Check | ℝ, (ℤ/2)², α = pr₁*β with β(1,1) = −1 | class nontrivial (−1 not a square); α symmetric, so r_σ = 1 | false (R04) |
| Summary, tensor automorphisms | Vec_M | Spec k[M](A) = idempotents of A; automorphism group trivial | false without duals (R03) |
| Conventions, coquasitriangular | c(m⊗n) = r(m₁,n₁)n₀⊗m₀ | colinearity ⇔ third axiom; two hexagons ⇔ first two; c∘c = id ⇔ cotriangular | true |
| Conventions, cocycle twist | product from J^σ | gives σ(x₁,y₁)x₂y₂σ⁻¹(x₃,y₃); r_σ = σ(y₁,x₁)r(x₂,y₂)σ⁻¹(x₃,y₃) recomputed | true |
| 4.3 second Check | ℤ/3 × S₃, ζ, char ≠ 3 | action (χ₁, −χ₂) inverts ζ^{χ₁ψ₂−χ₂ψ₁}; ζ ≠ ζ⁻¹, so noncommutative | true |
| 1.2 second Check | Fun(G,k), v = ev_g | v⁻¹ = ev_{g⁻¹}; induced map f ↦ f(g⁻¹·g) | true |
| §1.1, §7.1 vs MotivesAndAlgebraicCycles §6.6 | full underlying diagram | edge relation of §6.6 = E; coactions A₁₂ → A₂⊗A₁₂, A₁₂ → A₁₂⊗A₁ | duplicated (R05) |

Downstream use:
- `bialgebra_reconstruction` (§2.2; EGNO Thm 5.4.1(1)), 8 clauses:
  - field → Mathlib `Field`
  - small abelian k-linear C → `EssentiallySmall`, `Abelian`, `Linear`
  - bilinear ⊗ → `MonoidalCategory`, `MonoidalPreadditive`, `MonoidalLinear`
  - strong monoidal ω → `Functor.Monoidal`
  - exact faithful k-linear → `PreservesFiniteLimits` / `PreservesFiniteColimits`, `Faithful`, `Functor.Linear`
  - bialgebra Coend(ω) → §§1.1, 2.1 (∃ H in Lean)
  - monoidal equivalence → §2.2, `E.functor.Monoidal`
  - monoidal comparison → `Monoidal.fromInducedMonoidal` on Tau Ceti `FGComoduleCat` with `NatTrans.IsMonoidal`; present at the pin but unused (R02)
- `antipode_bijective_iff_hasLeftDual` (§2.4; EGNO Thm 5.4.1(3)), 4 clauses:
  - Hopf algebra → Mathlib `HopfAlgebra`
  - monoidal finite comodules → Tau Ceti `FGComoduleCat` (`Finite/Monoidal`)
  - left dual → Mathlib `HasLeftDual`
  - bijectivity → `HopfAlgebra.antipode`, `Function.Bijective`
- Injective and surjective criteria (§6.1; DM Prop 2.21 without commutativity), 5 clauses:
  - coalgebra map → Mathlib `→ₗc`
  - corestriction → Tau Ceti `FGComoduleCat.corestrict`
  - full → `Functor.Full`
  - strong subobject closure → `Mono` with an isomorphism over the target (Lean lines 80–85)
  - subquotient → `Mono` / `Epi` (lines 94–98)

Counts:
- Source locators checked against the text:
  - 28 in EGNO, author's final version on Etingof's page: Def 1.8.1, 1.8.3, 1.8.6; Prop 1.8.17; Def 1.8.18; Ex 1.9.4, 1.9.6; Thm 1.10.1 and (1.9); Def 5.1.1; Ex 5.1.3; Thm 5.2.1, 5.2.3; Rem 5.2.4; Ex 5.2.6; Prop 5.3.1; Cor 5.3.7; Rem 5.3.8; Thm 5.3.12; Ex 5.3.14; Prop 5.3.15; Thm 5.4.1; Rem 5.4.2, 5.4.3; Ex 5.4.4(i), (vi); Prop 5.14.4; Rem 5.14.5.
  - 3 in Deligne–Milne, Milne's 2018 text with numbering unchanged: Thm 2.11, Prop 2.14, Prop 2.21.
- Library declarations opened at the pins:
  - Tau Ceti: `FGComoduleCat.instMonoidalCategory` (`Finite/Monoidal`), the exactness instances (`Finite/Abelian`), `corestrict`, `incl`, `fgPointTensorIsoHom`, `fgPointTensorIsoEquiv`, `HopfIdeal`, `Subalgebra.IsHopfSubalgebra`, and the coefficient lemmas named in R06.
  - Mathlib: `Monoidal.induced` / `fromInducedMonoidal`, `Ideal.IsHopfIdeal` with the quotient Hopf algebra, `ObjectProperty.IsMonoidal`, `IsClosedUnderSubobjects` / `IsClosedUnderQuotients`, `IsGrothendieckAbelian`, `rigidCategoryOfRightRigidCategory`, `GroupLike`, `coend`, `Ind`, `equivalenceSemimoduleCat` (braided), and the `EssentiallySmall` instance on `FGModuleCat`.
- Cross-roadmap citations resolved on main:
  - MotivesAndAlgebraicCycles §§5.2, 6.1–6.8 and its `coalgebra_reconstruction`, `neutralTannakian_recognition`, `exists_antipode_of_rigid_finite_comodules`
  - QuantumGroups §§0.1, 6.1–6.3
  - HopfologicalAlgebra §7.3
  - PivotalSpherical §8.1
  - PresentationsOfMonoidalCategories §3.4
  - ReductiveGroups Layers 0, 1, 3
- Dependency check output: `depcheck: 22 roadmaps, 98 edges, 0 problem(s)`. In the full run of the automatic checks, only the import-form rules failed, plus a merge-order placement message.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning. Two probe statements of the monoidal comparison elaborate with `sorry` as the only warning: one relies on the instance, the other on an explicit `Monoidal.fromInducedMonoidal` definition.
- Elaborated types of all 11 declarations were compared with the README. No section binder is lost; the only missing hypothesis is the one in R01.
- One-tactic probe, decided by reading: none of the 11 declarations restates a definition or follows in one step, so there is no padding.
- Ownership against the 14 open sibling pull requests given with files: none shares an object.

Overlap check: read PresentationsOfMonoidalCategories, CohomologyOfGroupSchemesAndCurrentAlgebras, TemperleyLieb, ReductiveGroups, QuantumGroupsAtRootsOfUnity, HopfologicalAlgebra, OcneanuRigidity, QuantumGroups. Shared objects and their owners:
- Yetter–Drinfeld modules and bosonization: HopfologicalAlgebra §7.3 owns the diagonal ambient and §5.4 here the projection theorem; the README states this split.
- Compact-quantum-group reconstruction: QuantumGroups §6.1 owns it; §4.4 here only compares.
- Hopf ideals and closed subgroups: ReductiveGroups Layer 3.
- The two-fiber coefficient presentation: MotivesAndAlgebraicCycles §6.6 (R05).

Source independence: 37 passages compared with 2 sources (EGNO, Deligne–Milne); nothing shared beyond forced formulas such as the coend relation (1.9) and the inverse-limit topology. Largest share: EGNO, 54 of about 110 source mentions. Contents compared with EGNO's table of contents: independent. Layers 0, 4, 5 and 7 have no EGNO chapter, and the order of Layers 1–3 is forced by the *Needs:* lines of §§2.1 and 3.2.

Research link: Layers 1–3 are the nonsymmetric reconstruction theorems of EGNO §§1.10, 5.4 (Etingof–Gelaki–Nikshych–Ostrik 2015), read here, and of Schauenburg 1992. Layer 7 is Ulbrich 1989 and Schauenburg 1996's bi-Galois theory. Layer 4 compares with Deligne–Milne 1982. This rests on the README's sources and on EGNO and Deligne–Milne, both read.

## Not verifiable

- Radford 1985, Theorem 3 (§5.4): Journal of Algebra; no legal copy reachable (the publisher's page is paywalled).
- Takeuchi 1971 (§2.4 Check): the Project Euclid landing page offers no PDF.
- Schauenburg 1996 (§§7.1–7.2): the publisher's page refused access; no legal copy found.
- Ulbrich 1989 (§7.1): Springer, paywalled.
- Saavedra Rivano 1972 (§2.5) and Klimyk–Schmüdgen §4.1 (§2.5 Check): books behind a paywall, not fetched. The O_q(SL₂) abelianization was recomputed instead.
- Doi 1993, Movshev 1993, Joyal–Street 1991, Schauenburg 1992, Kassel, Majid, Bien–Borel 1992: outside the sample; not fetched.

Automatic checks set aside as false positives: the full run reported that the roadmap is not yet placed in its merge order. The candidate order lists it after all its suppliers, and the dependency check against that order reports no problem.

## Source issues

- **Misprint** in EGNO at Remark 5.4.3, p. 98: the source says the non-invertibility example contradicts "Corollary 5.3.15" in infinite dimension; it should be Proposition 5.3.15; affects nothing.
- **Error** in EGNO at Exercise 1.9.6, p. 13: the source says pushforward along a coalgebra map is surjective (Definition 1.8.3, simple objects only) exactly when the map is; it should require every object to be a subquotient, since the group-like inclusion into the dual-numbers coalgebra fails; affects a stated result.

## For the human reviewers

- none
