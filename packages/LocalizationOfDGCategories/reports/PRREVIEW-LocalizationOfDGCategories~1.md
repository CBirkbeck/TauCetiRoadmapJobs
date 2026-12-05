# Review of LocalizationOfDGCategories (pull request #3788 at 2cf7cb8)

**Verdict:** needs changes

**Summary.** Changes are needed for four findings. The P1 finding is in `Suggested.lean`: its two graded-Ore declarations are `sorry`'d data, and because the graded-ring instance has dropped out of their signatures, one of them asserts an Ore structure that does not exist. The three P2 findings are in the README: §2.5 attributes to Braun–Chuang–Lazarev an "exactly when" that their Theorem 5.1 proves for a different object; the bigraded Check of §5.4 is impossible under Convention 7; and the flatness clause of the non-Ore Check in §0.1 is false for the algebra it names. There are also nine small corrections and three format notes, none of them blocking. Two questions are left for the human reviewers: the sourcing of the Layer 5 fraction theorem, and the Layer 5 source that could not be read.

## R01 (P1) — The two graded-Ore declarations of `Suggested.lean` are sorry'd data, and without the graded-ring hypothesis they assert structures that need not exist

`oreSetOfIsGradedCentral` (lines 64–67) has type `OreSet S` and `gradedRingOreLocalization` (lines 78–81) has type `GradedRing (oreLocalizationGrading 𝒜 S)`, both with body `sorry`. Both classes carry data: `OreSet` has the fields `oreNum` and `oreDenom`, and `GradedRing` has the field `decompose'`. The acceptance test therefore contains sorry'd data. There is also a second problem. Both are `def`s, so they keep only the section variables their types mention, and `[GradedRing 𝒜]` has dropped out. I checked this with `#check @oreSetOfIsGradedCentral` at the pin, and its type has no graded-ring argument.

Without that argument the first declaration is false. Take `A = k⟨x, y⟩`, let `𝒜 0` be the image of `k[x]` and `𝒜 m = 0` for `m ≠ 0`, and let `S` be the powers of `x`. Then `hS` holds, because each `xⁿ` lies in `𝒜 0` and commutes with `k[x]`. But Mathlib's Ore condition at `r = y`, `s = x` asks for `xᵐ y = v x`, and that has no solution, which is exactly the README's own Check in §2.5. The grading declaration fails in the same way: with `𝒜 0 = ℤ·1 ⊂ ℚ[x]` and `S = {1}`, the closure subgroups do not decompose `ℚ[x]`.

The fix is to state both as propositions with the instance written out explicitly. Both of the following elaborate at the pin:

```lean
theorem nonempty_oreSet_of_isGradedCentral [GradedRing 𝒜] (S : Submonoid A)
    (hS : ∀ s ∈ S, ∃ n : ℤ, IsGradedCentral 𝒜 n s) : Nonempty (OreSet S) := sorry
theorem isInternal_oreLocalizationGrading [GradedRing 𝒜] (S : Submonoid A) [OreSet S]
    (hS : ∀ s ∈ S, ∃ p : ℤ, (s : A) ∈ 𝒜 p) :
    DirectSum.IsInternal (oreLocalizationGrading 𝒜 S) ∧
      SetLike.GradedMonoid (oreLocalizationGrading 𝒜 S) := sorry
```

## R02 (P2) — §2.5 states as an equivalence for `H(L_S A)` what BCL Theorem 5.1 proves only for `L_S(H(A))`

The target reads "`H(L_S A) ≅ H(A)[S⁻¹]` exactly when `H(A) → H(A)[S⁻¹]` is a homological epimorphism (BCL, Theorem 5.1)" (line 371). BCL Theorem 5.1 (p. 26) proves something different. It says that `H(A)[S⁻¹] ≃ L_S(H(A))` holds if and only if `H(A) → H(A)[S⁻¹]` is a homological epimorphism (stably flat), and that in that case `H(L_S A) ≅ H(A)[S⁻¹]`. For `H(L_S A)` the source therefore gives only the "if" direction. An implementer asked to prove the converse would have no source and no route: the spectral sequence of BCL Theorem 3.22 runs from `H(L_S(H(A)))` to `H(L_S A)` and can have differentials, as Example 5.6 shows. The smallest change is to state it as BCL do: "`L_S(H(A)) ≃ H(A)[S⁻¹]` exactly when `H(A) → H(A)[S⁻¹]` is a homological epimorphism, and then `H(L_S A) ≅ H(A)[S⁻¹]`."

## R03 (P2) — The Check of §5.4 uses a one-object category, where Convention 7 forces the bigraded cohomology to be independent of the internal degree

Convention 7 (lines 102–108) makes `Γ` act by DG automorphisms `X ↦ X⟨γ⟩` and sets `H^{n,γ}(X, Y) = H^n Hom_C(X, Y⟨γ⟩)`. On a category with one object every DG automorphism fixes that object, so `X⟨γ⟩ = X`, and `H^{n,γ}(X, X) = H^n End(X)` for every `γ`. The Check at lines 658–662 then fails in two ways:
- no element of `k[t]` can have bidegree `(−2, 2)` alone;
- `H^{0,1} End_{C_S} = H^0 End_{C_S} = k ≠ 0`, which contradicts "all other bidegrees vanish".

Worked example 4 (lines 761–763) inherits the same problem. As written, the Check would make a correct bigraded fraction theorem look wrong.

The repair is to take `C` with objects `X⟨γ⟩` for `γ ∈ ℤ` and `Hom(X⟨γ⟩, X⟨δ⟩)` equal to the internal-degree-`(δ − γ)` part of `k[t]`, with the shift action; the stated values then hold. Alternatively, Convention 7 could allow a `Γ`-graded endomorphism algebra.

## R04 (P2) — The flatness clause of the second Check of §0.1 is false for the algebra it names

Lines 162–164 say of `B = k⟨s, t⟩/(st − 1)` and `S = {sⁿ}` that "the resulting `B S⁻¹` is not flat". BCL Example 5.18 (p. 32), the source cited for this Check, computes the opposite for `B`. There `S' = {tⁿ}` is a right Ore set and `B[S⁻¹] ≅ B[S'⁻¹] ≅ k[s, s⁻¹]`. Its ring of right fractions is a filtered colimit of free left `B`-modules (proof of BCL Proposition 5.14), hence flat as a left `B`-module. The anti-automorphism of `B` exchanging `s` and `t` gives flatness on the right as well.

The non-flat example in BCL is the second one in the same Example: `A = B ∗ k⟨y⟩ = k⟨s, t, y⟩/(st − 1)`, where `A[S⁻¹] = k⟨s, s⁻¹, y⟩` is flat on neither side. The fix is to put the flatness clause on that `A` (the cancellation failure `s(1 − ts) = 0` is the same there), or to drop the clause.

## C01 — Several `Suggested.lean` statements are short corollaries of the pinned Tau Ceti lemmas or restate a README Check

`exists_map_app_comp_eq_map` and the forward half of `map_eq_zero_iff` are Tau Ceti's `CategoryTheory.ObjectProperty.TrWLocalization.exists_map_comp_eq_map` and `…exists_comp_eq_zero_of_map_eq_zero`, applied with the family `δ = (s.app X)_{s ∈ S}`. I proved both at the pin in three lines each, using `isTriangulated_torsion` and naturality of `s`. `isIso_map_app` follows from `mul_app_eq_zero_of_distTriang`, and `mul_self_eq_zero_of_isGradedCentral` (lines 83–87) is the §0.2 Check, with a six-line proof. As acceptance tests these ask for nothing beyond `isTriangulated_torsion`, `mul_app_eq_zero_of_distTriang` and `triangEnvelope_cones_eq_torsion`. The smallest repair would be to mark them in their docstrings as corollaries or sanity checks.

## C02 — The second statement of §6.4 holds for every DG functor

The isomorphism `(M ⊗^L_C D) ⊗^L_D (D ⊗^L_C N) ≃ M ⊗^L_C D ⊗^L_C N` (lines 735–736) follows from associativity and `D ⊗^L_D D ≃ D`, so it does not use the homological-epimorphism hypothesis. If the intended statement has `⊗^L_C` in the middle, it is the first statement of §6.4 applied to `M ⊗^L_C D` and `D ⊗^L_C N`.

## C03 — Two handedness slips

§0.1 (line 144) asks to grade `OreLocalization S M` for graded *right* modules. Mathlib's `OreLocalization S M` needs a left action of `A` on `M`, and the next sentence correctly uses left modules. §5.3 (line 636) applies Künneth with `N = C_S(−, X)`, a right module. Evaluating `M ⊗^L_C C_S` at `X` needs the left module `C_S(X, −)`, together with the flat module `S⁻¹ H^* C(X, −)`.

## C04 — §4.1 misdescribes Drinfeld's `K`

Line 494 describes `K` as generated by "an arrow, its two homotopy inverses and the higher homotopies". In Drinfeld 3.7.1 (p. 12), `K` is generated by `f`, a single inverse `g`, the homotopies `α₁, α₂` of degree `−1` and `u` of degree `−2`.

## C05 — Locators of §§4.2, 4.5 and 6.3

§4.2 and §4.5 cite no source for their statements. In §6.3 (lines 725–726), the Pauksztello statement is Theorem 3.9. Nicolás–Saorín, §4 (the Lemma that opens the section and the definition after it), already treats DG categories, so "for DG algebras; the same argument for DG categories" understates that source and could cite it directly.

## C06 — The Layer 4 example names the wrong simple module

In the README's right-module convention, `h_1 = C(−, 1)` is itself the simple projective at vertex 1. The cone of `h_a : h_1 → h_2` is the simple module at vertex 2, the target of `a`, not "the simple module at the source of that map" (line 554).

## C07 — Worked example 3 needs `2` invertible for its second clause

The claim that "for any DG category with `t` acting centrally in odd degree, `C_t` has zero Hom cohomology" (lines 759–760) fails over `𝔽₂`. For the one-object category with `End = 𝔽₂[t]`, `|t| = 1`, the graded-central `t` gives `H^* End_{C_t} = 𝔽₂[t, t⁻¹]`. The fix is to say "over a ring in which `2` is invertible", as the overview does.

## C08 — §1.1 misdescribes Mathlib's injective model structure

§1.1 says to build the structure "on a type synonym, as Mathlib's injective structure on bounded-below complexes does" (line 233). Mathlib's is a scoped instance on the full subcategory `CochainComplex.Plus C`, in the namespace `CochainComplex.Plus.modelCategoryQuillen`.

## C09 — No target constructs the graded cohomology category `H*(C)`

`H*(C)` is a carrier of the Layer 5 headline and of §0.3, but it appears only in passing in Convention 5. DGAInfinity §1.2 supplies `H⁰` and the underlying graded category, not the graded cohomology category. One sentence in §0.3 would close this: construct `H*(C)`, with `H^n Hom_C(X, Y)` and the induced composition.

## N01 — `Suggested.lean` imports nine Mathlib submodules (lines 1–9) instead of the single line `import Mathlib`.

## N02 — The README cites roadmaps by pull-request number (lines 51, 53, 803, 805, 869, 877). Name the roadmap and its Part instead.

## N03 — None of the thirteen declarations of `Suggested.lean` is named in the README. Naming each in the section it formalises (§§0.1–0.2, 5.1) would let a reader match statement to formal statement.

## Questions for the author

- In §6.4, over a commutative ring that is not a field, is `S ⊗ 1` central in `H*(C ⊗^L D)`? Centrality in `H*(C)` makes pre- and post-composition by `s` agree on cohomology, but not necessarily up to homotopy, and the `Tor` part of Künneth might see the difference. I found no counterexample, and I did not prove the claim.
- In §5.2, which source states the universal property of `C → C_S` in `Hqe` for denominators of nonzero degree? I checked the route through Toën's `L_{S'}` of the shift closure by hand but found no published statement.

## Verified sound

| Statement | Instances tried | Values computed (README / check) | Result | Change |
|---|---|---|---|---|
| §0.1 grading, Check 1 | `k[t]`, `|t|=2`, `S={tⁿ}` | degree `2j`: `k·tʲ`; degree 0: `k` / same | holds | none |
| §0.1 Check 2 | `B=k⟨s,t⟩/(st−1)` | `s(1−ts)=0`, `(1−ts)sᵐe_m=e_0≠0` / non-Ore holds; `B[S⁻¹]=k[s,s⁻¹]` flat | flatness clause false | R04 |
| `oreSetOfIsGradedCentral` | `k⟨x,y⟩`, `𝒜0=k[x]`, no `GradedRing` | `hS` true / `xᵐy=vx` unsolvable | false as typed | R01 |
| `gradedRingOreLocalization` | `ℚ[x]`, `𝒜0=ℤ·1`, `S={1}` | grading subgroups `ℤ`, `0` / do not decompose `ℚ[x]` | false as typed | R01 |
| `mul_self_eq_zero_of_isGradedCentral` | `Λ(t)` over `ℚ`; `n` odd | `s²=−s²` ⇒ `2s²=0` / six-line proof elaborates | holds | C01 |
| §0.2 Checks | `Λ(t)`, `ℚ[t]` with `|t|=1` | `S∋0`, `S⁻¹A=0` / `t²≠−t²`, `ℚ[t,t⁻¹]` | holds | none |
| §1.2 locators | SS Thm 4.1(3) (arXiv Thm 3.1(3)); BCL 2.1, 2.5, 2.6, 2.12, 2.13, 2.14 | monoids transferred; flat ⇒ left proper / as stated | holds | none |
| §1.2 Check | `ℤ/2 ∗^L_ℤ ℤ/2` | strict `ℤ/2` / model `ℤ/2⟨e,…⟩`, `de=0`: `H^{−1}∋e≠0` | holds | none |
| §1.3 locators | Toën Def 2.1(4), Prop 2.3; Drinfeld 13.5, 3.5 | fibrations, all fibrant, same-object cofibrant replacement / as stated | holds | none |
| §2.2 locators | BCL §3.3, Prop 3.20, Rem 3.11 | `Q` on `s,t,h_{nm}`; flat `A`: replace `k⟨S,S⁻¹⟩` only / as stated | holds | none |
| §2.4 locators | BCL Prop 3.17, Prop 4.3 | homotopy epi via `L∗^L_A L≃L`; inverting ⇔ local / as stated | holds | none |
| §2.5 Thm 5.1 | BCL Thm 5.1 | README iff on `H(L_S A)` / source iff on `L_S(H(A))`, `H(L_S A)` only "if" | unsupported | R02 |
| §2.5 Checks | `k⟨x,y⟩`, `S={x}`; `k[x]` | `yx⁻¹y∉x⁻ⁿA`; `xᵐy=vx` unsolvable / `k[x,x⁻¹]` flat | holds | none |
| §3.4 locators | BCL Prop 5.14(2), 5.15 | hocolim along right mult (left modules) ↔ left mult (right) / Conv 2 | holds | none |
| §4.2 | `S`-local ⇔ `RHom(cone h_f,M)=0` | `M(f)` quasi-iso ⇔ / Drinfeld 4.6(ii) form | holds, no locator | C05 |
| §4.5 | `End(L_S(BA))` | `loc(h)(∗)=A⊗^L_A L_S A=L_S A` / BCL Thm 4.26 | holds, no locator | C05 |
| §4.1 Check, Drinfeld `K` | `I_k`, `S` its arrow | `L_S I_k≃k` / Drinfeld 3.7.1: `f,g,α₁,α₂,u` | holds; description off | C04 |
| Layer 4 example | quiver `1→2`, right modules | `h_1=S_1`; coker `h_a` = value `k` at vertex 2 / README "source" | wrong label | C06 |
| §5.1 Lean `triangEnvelope_cones_eq_torsion` | `Perf(ℤ)`, `S=⟨6⟩` | non-thick closure misses `ℤ/2` (`K₀`: `e₂∉ℤ(e₂+e₃)`) / Mathlib envelope closed under retracts | holds | none |
| §5.1 `mul_app_eq_zero_of_distTriang` | cone `Z` of `s_X` | `h∘s_Z=0` ⇒ `s_Z=g∘u`, `s_Z²=g∘s_X∘u=0` / needs `hS` | holds | none |
| §5.1 approximation statements | Tau Ceti `TrWLocalization` | 3-line proofs elaborate / given `isTriangulated_torsion` | holds | C01 |
| §5.1 Check | `Perf(ℤ)`, `S=ℤ∖pℤ`; all `n≠0` | `ℤ_(p)`, `ℤ/p`, `Ext¹=ℤ/p` / `ℚ`, `ℤ/p≅0` | holds | none |
| §5.2 Check | `End=k[t]`, `|t|=−2` | `H^{2j}=k`, odd 0 / Ore, flat | holds | none |
| §5.4 Check | one object, strict `ℤ`-action | README `H^{0,1}=0` / Conv 7: `H^{0,1}=H^0=k` | false | R03 |
| §5.5 | BCL Thm 5.3 | central `S`: `H(A)⊗_{k[S]}k[S,S⁻¹]` / graded-central via §0.2 + Cor 5.2 | holds | none |
| Worked ex. 3 | `𝔽₂`, `End=𝔽₂[t]`, `|t|=1` | README `0` / `𝔽₂[t,t⁻¹]` | needs `2` invertible | C07 |
| §6.1 Check | `ℤ[ε]/(ε²)`, `M=N=ℤ` | `Tor_n=ℤ ∀n` / bar cohomology `ℤ` in degrees `≤0` | holds | none |
| §6.2 locators | Drinfeld 1.3.1, 1.3.2, 3.6(i) | cone formula; bimodule iso if h-flat / as stated | holds | none |
| §6.3 locators | Pauksztello Thm 3.9; N–S §4 Lemma; Drinfeld 4.6(ii) | DGA iff full embedding; DG categories in N–S / README "for DG algebras" | holds; attribution | C05 |
| §6.4 statement 2, Check | any `F`; `k[x]→k[x,x⁻¹]`, `M=N=k` | associativity gives it for all `F` / `Tor(k,k)=k` in `−1,0` | trivially true | C02 |
| Headline BCL | BCL Def 3.3, Thm 3.10, §1.1 | `k` any commutative ring / as stated | holds | none |
| Headline Toën–Drinfeld | Toën Cor 8.7, 8.8, §8.2 | homotopy pushout along `I_k→1`; `C/⟨X_i⟩` / as stated | holds | none |

- Source locators checked against the text: 70 (BCL 46, Drinfeld 12, Toën 8, Schwede–Shipley 1, Pauksztello 1, Nicolás–Saorín 1, Benson–Iyengar–Krause 1).
- Library declarations opened at the pin: Mathlib `CategoryTheory/Triangulated/Generators.lean` (`triangEnvelope`, closed under retracts), `Algebra/Homology/ModelCategory/Injective.lean`, `GroupTheory/OreLocalization/Basic.lean`; `#print` of `OreSet`, `GradedRing`, `ObjectProperty.IsTriangulated`, `ObjectProperty.trW`. All 31 Mathlib names of the README resolve.
- Tau Ceti: built 23 modules and `#check`ed all 33 Tau Ceti declaration names of the README; all resolve. I read `TauCeti/CategoryTheory/Triangulated/VerdierLocalization.lean` in full.
- Cross-roadmap citations resolved: DGAInfinity on main (Conventions 3–8, §§1.2, 1.3, 2.4, 5.1, 5.2, 5.4, 5.5, 6.3, 6.4, 7.1, 7.2, Layer 8); ModelCategories at its open head (§§1.4, 3.3, 3.4, 3.5, 4.1, 6.1, 6.4); AdjunctionsAndLocalizations §2.4; StableInfinityCategories §6.3; DerivedInfinityCategories (dg nerve).
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pin: only the nine `sorry` warnings. I ran `#check @` on all 13 declarations and compared each with the README; the two graded-Ore `def`s lost `[GradedRing 𝒜]` (R01) and the others keep their binders. The repaired statements of R01 elaborate.
- One-tactic probes: `simp` fails on `mul_self_eq_zero_of_isGradedCentral` and `mul_app_eq_zero_of_distTriang`, and `infer_instance` fails on `isTriangulated_torsion`; the short proofs behind C01 elaborate.
- Overlap check: read DGAInfinity, StablePeriodicCurved, RationalHomotopyModels (main), DGAInfinity's open revision, DerivedInfinityCategories, EnrichedLocalization, SimplicialCategories and RealizationAndSimpleMindedCollections (open), plus HopfologicalAlgebra and NoncommutativeAndEquivariantIwasawa (main) found by searching for the objects. Shared objects and owners: DG quotients, pretriangulated envelopes and derived categories belong to DGAInfinity and are cited. Perfect localization at an Ore set of a ring belongs to NoncommutativeAndEquivariantIwasawa §2.8; it is the ring case of this roadmap's §3.3, which generalises it to DG algebras and arbitrary `S`. Nothing else is shared.

Downstream use: derived localization `L_S A`, 7 clauses: DG algebra → `TauCeti.IsDGAlgebra`; classes `S ⊆ H(A)` → `TauCeti.IsDGAlgebra.Cohomology`; derived under-category → §1.2 with ModelCategories §3.3; `S`-inverting → §2.1; units of `H(B)` → Mathlib `IsUnit`; derived free product → §1.2 with ModelCategories §3.5; initiality and `H(L_S A) ≅ S⁻¹H(A)` (Ore case) → §§2.1, 2.5 with §0.1.

Downstream use: fraction theorem `H* Hom_{C_S}(X,Y) ≅ S⁻¹ H* Hom_C(X,Y)`, 8 clauses: small DG category → `TauCeti.DGCategory`; `H*(C)` → Convention 5 only (C09); `Z*(H*(C))` → §0.3; denominator set → Convention 6, §0.2; `pretr C` and cones → DGAInfinity §5.4, `TauCeti.DGTwistedObject`; Drinfeld quotient → DGAInfinity §7.1; full subcategory → `TauCeti.DGFullSubcategory`; the isomorphism → §5.2 from §5.1 and DGAInfinity §7.2.

Downstream use: Toën's `L_S C` versus Drinfeld's quotient, 5 clauses: `L_S C` → §4.1 (with §1.3 and ModelCategories §3.5); `pretr C` → DGAInfinity §5.4; quotient → DGAInfinity §7.1; quasi-equivalence → `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence`; cones of `S` → `TauCeti.DGTwistedObject` cones. None of the three is statable at the pins (there is no bundled category of DG algebras or derived under-category, no Drinfeld quotient, and no graded centre), as the module docstring says.

Source independence: 16 passages compared with 7 sources (BCL Definitions 2.1, 3.1, 4.2, 4.4, Theorem 5.3; Toën Definition 2.1(4), §8.2 quotient, Corollary 8.7 proof; Drinfeld 1.3.1, 3.7.1; Pauksztello Theorem 3.9; Nicolás–Saorín §4; Benson–Iyengar–Krause §4; three `Suggested.lean` docstrings). Shared wording is limited to forced phrases: the longest is about ten words ("homotopy category of the under category of a cofibrant replacement", BCL line 246, a definition that can be stated in essentially one way). Largest share: BCL, about 41 of 84 locators. Contents compared with BCL's table of contents: independent. Layer 2 draws on BCL §§3, 3.3, 3.1, 4.18, 5, 6, 9 in a different order, Layer 3 on §§4, 5.2, 7, and Layers 0, 4, 5 and 6 come from other sources.

Research link: Layers 2–3 formalize Braun–Chuang–Lazarev's derived localisation (Adv. Math. 2018), Layer 4 Toën's localization of dg-categories (Invent. Math. 2007, §8.2) compared with Drinfeld's DG quotients (J. Algebra 2004), and Layer 5 adapts Balmer's central localization (AGT 2010, Theorem 3.6) to DG categories. This rests on the README's References and on BCL, Toën and Drinfeld, which I read.

## Not verifiable

- Balmer, *Spectra, spectra, spectra* (Theorem 3.6, Proposition 3.7, Lemma 3.8, Construction 3.5): the DOI resolves to an msp.org landing page on a host in no licence class, and I found no legal open copy. It is cited in §§0.4 and 5.1, outside the sample.
- Stenström, *Rings of quotients*, Chapter II, and Năstăsescu–Van Oystaeyen, Chapter A (layer note of §0.1): Springer books behind a paywall.
- Hovey, *Model categories*, Theorem 2.3.11 and Lemma 2.3.8 (§1.1): AMS book; Theorem 2.3.11 is confirmed only through BCL's own citation of it.
- Tabuada, C. R. Acad. Sci. 2005: not fetched; the model structure is confirmed through Toën §2, which cites it.
- Neeman 1992, Theorem 2.1 (§3.3): not read; BCL's proof of Theorem 7.3 cites it for the same statement.
- Schwede–Shipley: read in arXiv v1, where the result is Theorem 3.1(3); the published Theorem 4.1(3) numbering is confirmed only through BCL's citation. Pauksztello and Nicolás–Saorín were read in arXiv v1; their published numbering was not checked.

Automatic checks set aside as false positives: the two TeX-syntax hits (README lines 94 and 497) are inside code spans that wrap onto the next line, so they are not bare TeX.

## Source issues

- **Misprint** in Toen at §2.1, definition of the category `[C]`, p. 9 (arXiv v7): the source says the domain of composition is `H⁰(C(x,y)) × H⁰(C(x,y))`; it should be `H⁰(C(x,y)) × H⁰(C(y,z))`; affects nothing.
- **Misprint** in BCL at Example 5.18, p. 32 (arXiv v3): the source says `t` becomes invertible in `L_S(A)`, before `A` is introduced; it should be `L_S(B)`; affects nothing.

## For the human reviewers

- No cited source states the Layer 5 fraction theorem for DG categories, with central denominators of nonzero degree or bidegree. The README assembles it from Balmer 2010, Theorem 3.6 (tensor triangulated categories), and Drinfeld's quotients (README lines 563–566, §5.2).
- Balmer 2010, the main source of Layer 5, could not be read legally, so the wording and arrangement checks were not run against it.
- The pull request description states that the roadmap was drafted with Claude Opus 5.5 and has not yet been reviewed by a human.
