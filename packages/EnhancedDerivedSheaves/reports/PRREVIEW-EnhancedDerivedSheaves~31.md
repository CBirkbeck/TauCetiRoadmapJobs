# Review of EnhancedDerivedSheaves (pull request #3923 at 753f75b)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 34 changed lines since `46866d3`. It checked the new section E5:abstract.6, the lines that refer to it and the docstring change in `Suggested.lean`. It needs changes, for three findings, all in E5:abstract.6. The fourth Check, about the bar resolution of dg modules, is false over a general commutative ring. The stable-layers theorem is stated in terms of a skeletal filtration that no target or supplier provides; the cited E3.3 does not contain it. The dg case relies on a stability target that covers only dg categories of cochain complexes. The bar and cobar statements themselves are correct, and all nine Higher Algebra locators hold at their theorem numbers and pages. There are four small corrections and no format notes, and nothing is left for a human to decide.

## R01 (P2) — The fourth Check of E5:abstract.6 is false over a general commutative ring k

The open roadmap LocalizationOfDGCategories (§6.1 and its supplier contract) cites this section for the bar resolution `B(C, C, N) → N` over an arbitrary commutative ring. An implementer would therefore try to prove an identification that fails without flatness. The Check (README, line 1569) says that the restriction functor is conservative and that "its bar resolution is the two-sided bar resolution `B(C, C, N) → N`, and the layers `F dⁿ G(N)[n]` are the summands of its normalized form, with the reduced Hom complexes `C(X, X)/k·id` in the inner slots". Neither reading of "right C-modules" makes this true for every k:

- **The derived ∞-category of modules.** Under this reading restriction is conservative, but the left adjoint is `N ↦ ⊕_X N(X) ⊗ᴸ_k C(−, X)`. Take k = ℤ, C with one object ∗ and `C(∗, ∗) = ℤ/2` in degree 0, and N the representable module. Then `FG(N) = ℤ/2 ⊗ᴸ ℤ/2` has `H⁻¹ = ℤ/2`, whereas the degree-0 term of `B(C, C, N)` is `ℤ/2 ⊗ ℤ/2 = ℤ/2`. Moreover `cofib(ℤ·id → C(∗, ∗)) = cofib(ℤ → ℤ/2) ≃ ℤ[1]`, whereas `C(∗, ∗)/ℤ·id = 0`. So the layer `F d G(N)[1] = (ℤ/2[1] ⊗ᴸ ℤ/2)[1]` is nonzero, while the normalized `B(C, C, N)` vanishes in simplicial degree 1.
- **The dg nerve of all right dg modules.** Under this reading the strict `B(C, C, N)` is the bar construction, but restriction is not conservative. Take k a field, `C = k[x]` in degree 0 and `N = k[x]/(x)`. The augmentation `B(C, C, N) → N` is a k-linear homotopy equivalence objectwise. It is not a homotopy equivalence of modules: `B(C, C, N)` is semi-free, so that would force `Ext¹_{k[x]}(k, k) = k` to equal `H¹ Hom_{k[x]}(k, k) = 0`.

Over a field, with the derived reading, the Check is right. For example `d` then has `(dM)_Y = ⊕_{X≠Y} M_X ⊗ C(Y, X) ⊕ M_Y ⊗ C(Y, Y)/k·id`, and summands through a zero object vanish after F. The smallest change would be one of these:

- state the Check for a dg category C over a field k, with right C-modules the derived ∞-category (the dg nerve of h-projective modules) and families in `∏_X D(k)`;
- keep a commutative ring and add that the Hom complexes are homotopically flat over k and that `k·id_X` is a direct summand of `C(X, X)` with flat complement.

## R02 (P2) — No target or supplier provides the skeletal filtration of a realization, which both the statement and the route of *counitBarResolution_layers* use

The theorem (README, line 1558) is stated about "the skeletal filtration of `|Bar_•(D)|`". Its route takes `gr_n = cofib(L_n → Bar_n)[n]`, with `L_n` the latching object, from HA Remark 1.2.4.3. As written, an implementer must first build the stable Dold–Kan correspondence, which nobody plans. The *Needs* line (line 1571) credits "E3.3 (stable colimits and the skeletal filtration of a realization)". But E3.3 states only *exact_preservesColimits_iff_coproducts* and *rightAdjoint_preservesCoproducts_iff*: skeleta appear only inside the first one's proof route, and the word "latching" occurs nowhere else in the README. No roadmap on main supplies it either. BordismFormalGroups F6.5 has no Dold–Kan, latching or skeletal-realization target. SpectralSequencesAndConvergence has skeletal filtrations only of complexes of sheaves and of CW complexes. This roadmap is on main, so it cannot take the result from an open roadmap.

The smallest change would be one new target, in E3.3 or at the head of E5:abstract.6. For a simplicial object X of a stable ∞-category, the realizations `|sk_n X|` of its restrictions to `Δᵒᵖ_{≤n}` form a filtration whose colimit is `|X|` whenever `|X|` exists, and `cofib(|sk_{n−1} X| → |sk_n X|) ≃ cofib(L_n X → X_n)[n]` (HA Theorem 1.2.4.1 and Remarks 1.2.4.2–1.2.4.3, pp. 66–67). The *Needs* line would then cite that target instead of E3.3.

## R03 (P2) — The dg case covers all pretriangulated dg categories, but its stability input covers only dg categories of cochain complexes, and "pretriangulated dg category" is defined nowhere

*dgAdjunction_barResolution* (line 1562) is stated "between pretriangulated dg categories over a commutative ring". It takes stability and exactness from *dgNerve_shift_cone_comparison*, which E0.6 (line 215) states only for "a dg category of cochain complexes closed under zero, shifts and mapping cones". That target is HA Proposition 1.3.2.10 (p. 89) with the paragraph after its proof (p. 92). Stability of the dg nerve of an arbitrary pretriangulated dg category is a different theorem, and no target or supplier gives it. It is needed, for instance, for the right C-modules of the fourth Check, which are not cochain complexes in an additive category.

At the Tau Ceti pin there is `TauCeti.DGFunctor` (`TauCeti/CategoryTheory/DG/NaturalTransformation.lean`) and a pretriangulated structure on the homotopy category of twisted objects (`TauCeti.DGTwistedObject.pretriangulated`). There is no predicate for a pretriangulated dg category, and no map of `TauCeti.dgNerve` induced by a dg functor, which the target also uses. The target carries no locator. The smallest change would be one of these:

- state the dg case for full dg subcategories of cochain complexes closed under zero, shifts and cones, the hypothesis of *dgNerve_shift_cone_comparison* (the fourth Check then needs a setting of that kind);
- add targets, each with a locator, that define pretriangulated dg categories, prove that their dg nerves are stable with suspension the shift and cofibres the cones, and construct the map of dg nerves induced by a dg functor.

The second keeps the module example that LocalizationOfDGCategories consumes.

## C01 — The *Needs* line of E5:abstract.6 omits E5:abstract.2, which the second Check uses

The second Check (line 1567) uses `LMod_A(C)`, its free–forgetful adjunction and the relative bar construction `Bar_A(A, M)`, all from *leftModuleObjects* (E5:abstract.2). E5:abstract.5, which the line does list, needs only *operadicAlgebras*. Add *leftModuleObjects* to the *Needs* line, marked as used by the Check only.

## C02 — The locator at the end of the second Check supports its first clause, not the normalized form it is attached to

"(Example 4.7.2.7)" follows "the normalized bar resolution with the reduced algebra `Ā`". HA Example 4.7.2.7 (pp. 678–679) identifies the resolution with `Bar_A(A, M)_•` and shows that it is split, but it does not discuss the normalized form or `Ā`. Moving the locator after the first clause would fix this.

## C03 — The `Suggested.lean` docstring gives the wrong missing carriers for the bar and cobar resolutions

The edited bullet (`Suggested.lean`, line 72) says that the bar and cobar resolutions "lack the supplied operadic/module categories, higher Ind and presentable-category tensor products". They need none of these. What the pins lack for them is colimits and limits inside a quasicategory (geometric realizations and totalizations) and the stability predicate; E0.4 takes both from BordismFormalGroups F6.5. Neither Mathlib nor Tau Ceti at the pins has a colimit notion inside a quasicategory. Name those carriers for the bar and cobar resolutions.

## C04 — The description states no order with #1330, which also changes this roadmap and conflicts with it

The draft #1330 (E1.6: consume the §0.3 regularity criterion) changes `TauCetiRoadmap/EnhancedDerivedSheaves/README.md` and `Suggested.lean`, and its head conflicts with this one in both files. Its `Suggested.lean` is written against a much older text. A sentence such as "#1330 is to be rebased on this change before either merges" (or the reverse) would settle the order.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| *counitBarResolution* (split after G; equivalence) | identity; `C ⇄ LMod_A(C)`; `pr₁ : C × C → C` | identity: `Bar_n = D`, realization D. Modules: `Bar_A(A, M)`, realization M (HA Ex. 4.7.2.7). `pr₁`: realization `(Y₁, 0) ≠ (Y₁, Y₂)` | holds; conservativity needed |
| *counitBarResolution_layers* | n = 0, 1; identity; free–forgetful | `L₀ = 0`, `gr₀ = FG(D)`; `L₁ = FG(D)` via `FηG`, `gr₁ = F d G(D)[1]`; identity `d = 0`; modules `A ⊗ Ā^{⊗n} ⊗ M[n]` | holds; filtration unowned (R02) |
| *unitCobarResolution* | opposite adjunction; identity | `Hom_{Dᵒᵖ}(Y, FX) = Hom_C(X, GY) = Hom_{Cᵒᵖ}(GY, X)`, so `Gᵒᵖ ⊣ Fᵒᵖ`; cofibre in `Dᵒᵖ` is `fib(ε) = e`; `[n]` in `Cᵒᵖ` is `[−n]` | holds |
| *dgAdjunction_barResolution* | `Ch(A)`, A additive; right modules over `k[x]` | `Ch(A)`: stable (HA Prop. 1.3.2.10, p. 89). Modules over a dg category: not complexes in an additive category; no stability provider | unprovided input (R03) |
| Check 1 | identity adjunction | `d = cofib(id) = 0`; `gr_n = 0` for `n ≥ 1`, `gr₀ = D` | true |
| Check 2 | free–forgetful, tensor exact | `cofib(X → A ⊗ X) = cofib(1 → A) ⊗ X`; layers `A ⊗ Ā^{⊗n} ⊗ M[n]` | true; locator placement (C02) |
| Check 3 | C stable, `Y₂ ≠ 0` | `Hom((X, 0), (Y₁, Y₂)) = Hom(X, Y₁)`; `Bar_n = (Y₁, 0)` constant | true |
| Check 4 | k = ℤ, `End(∗) = ℤ/2`; k a field, `k[x]`, `N = k` | ℤ: `H⁻¹ FG(N) = ℤ/2` vs `B₀ = ℤ/2`; `cofib(ℤ → ℤ/2) ≃ ℤ[1]` vs quotient 0. `k[x]`: `Ext¹ = k` vs `H¹ Hom = 0` | false in general (R01); true over a field |
| *barrBeckLurie* (cited, untouched) | HA Thm. 4.7.3.5, p. 685 | G conservative; G-split realizations exist and G preserves them; matches line 1542 | consistent |
| Docstring: bar/cobar not statable | Mathlib and Tau Ceti pins | no colimit inside a quasicategory at either pin | not statable; reason misnamed (C03) |

- Source locators checked in HA (Lurie's author PDF of 18 September 2017; page markers equal printed pages): all 9 of the new section. They are Definition 4.7.2.2 (p. 677, HA line 25822), Remark 4.7.2.3 (p. 677, line 25827), Remark 4.7.2.4 (p. 678, line 25833), Example 4.7.2.7 (pp. 678–679, line 25864), Proposition 4.7.3.14 and Remark 4.7.3.15 (p. 689, lines 26271 and 26278), Remark 1.2.4.3 (p. 67, line 2624), Construction 4.4.2.7 (p. 576, line 22000) and Corollary 4.7.5.3 (p. 705, line 26863). For the witnesses: Theorem 4.7.3.5 (p. 685, line 26118), Proposition 1.3.2.10 (p. 89, line 3410) and the paragraph on p. 92 (line 3505).
- Library declarations opened at the pins: `TauCeti.dgNerve.rightMappingSpaceIso` (`TauCeti/AlgebraicTopology/DGNerve/RightMappingSpace.lean`), `TauCeti.DGFunctor` (`TauCeti/CategoryTheory/DG/NaturalTransformation.lean`), `TauCeti.DGTwistedObject.pretriangulated` (`TauCeti/CategoryTheory/DG/Twisted/Pretriangulated.lean`) and Mathlib `CategoryTheory.Functor.ReflectsIsomorphisms` (`Mathlib/CategoryTheory/Functor/ReflectsIso/Basic.lean`). Both pins were searched for a dg-nerve map along dg functors and for colimits inside quasicategories; neither exists.
- Cross-roadmap citations resolved: BordismFormalGroups F6.5 and SpectralSequencesAndConvergence on main, searched for the stable skeletal filtration (absent); LocalizationOfDGCategories §6.1 and its "From EnhancedDerivedSheaves" contract at its open head; DGAInfinity's Check on the two-sided bar resolution of DG algebras (main).
- The record is kept: the README at the merge base has 7 layer ids, all present at the head with the same titles. E5:abstract gains §6, and no section, item or Check is removed or renumbered.
- Automatic checks: all passed. Dependency check output: `depcheck: 51 roadmaps, 254 edges, 0 problem(s)`. No file changed outside the folder.
- Elaboration of `Suggested.lean` at the head: 10 warnings, each `declaration uses sorry`. Only the module docstring changed, so no `#check @name` comparison was needed.
- The seeded sample (Sections 0.1–0.4) lies outside the change and was not re-verified.
- Downstream use: LocalizationOfDGCategories §6.1, "`B(C, C, N) → N` is the dg case of E5:abstract.6", 4 clauses: dg category over k → `TauCeti.DGCategory`; restriction adjunction on dg nerves → *dgAdjunction_barResolution* (stability unprovided, R03); identification with `B(C, C, N)` and its normalized layers → Check 4 (false over a ring, R01); skeletal layers → *counitBarResolution_layers* (filtration unprovided, R02).

Overlap check: read QuasicoherentSheavesOnPrestacks (open) and LocalizationOfDGCategories (open consumer), and DerivedModuleAlgebra, AnalyticStacks, SolidAnalyticRings and DGAInfinity (main). Every open head and main were also searched for bar or cobar resolutions of an adjunction, G-split and split simplicial objects; this included the open InfinityCategoryTheory parts DerivedInfinityCategories, PresheavesAndCompletions, PresentableInfinityCategories and StableInfinityCategories. Nothing is shared: this roadmap owns the counit bar and unit cobar resolutions and their stable layers, LocalizationOfDGCategories consumes them, and DGAInfinity's two-sided bar resolution of DG algebras is a Check there, not a competing target.

Source independence: changed passages only, 7 passages compared with 1 source (HA), none shared. The largest share of the README's locators is the Stacks project, about 67 of roughly 300 source mentions counted by source name. The arrangement was not compared, since the change adds a section, not a layer.

Research link: the derived-completion, repleteness and reconstruction layers (E2, E4) carry out Bhatt–Scholze's pro-étale theory (2015), and E2.8 the perfect h-descent of Bhatt–Scholze (2017). DiamondSixOperations and AdicCoefficientsAndComparisons consume them, and the new section is HA §4.7 (Lurie 2017). This rests on the README summary and consumers and on HA.

## Not verifiable

- none

## Source issues

- **Misprint** in HA at the paragraph after Example 4.7.2.7, p. 679: the source says the map `[n + 1] ∪ {−∞} → [n] ∪ {−∞}` sends 0 to ∞, into a category written `Δ_∞`; it should send 0 to −∞, into `Δ_{−∞}`; affects nothing.
- **Misprint** in HA at Remark 4.7.2.4, p. 678: the last sentence runs "it follows from" and "implies that" together around the HTT lemma; it should read as one clause, that the lemma implies V has a colimit preserved by F; affects nothing.

## For the human reviewers

- none
