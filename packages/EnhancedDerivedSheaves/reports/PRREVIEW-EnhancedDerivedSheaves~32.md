# Review of EnhancedDerivedSheaves (pull request #3923 at 5cdf5ea)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 35 changed lines since `46866d3`. It checked the new section E5:abstract.6 (five targets and four Checks), the lines that refer to it, the docstring change in `Suggested.lean` and the pull request's text, and it checked each remark of the previous review against this head. All three earlier findings and all four earlier small corrections are repaired, and no finding remains: the section's statements were recomputed on the identity, free–forgetful and projection adjunctions and in low degrees, and all thirteen Higher Algebra locators hold. There is one small correction and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — The example given for "Flatness cannot be dropped" in the fourth Check of E5:abstract.6 drops the split-unit hypothesis as well

The Check (README, line 1571) assumes flat Hom modules and a split injection `k → C(X, X)`. Its example for the necessity of flatness is `k = ℤ`, `C(∗, ∗) = ℤ/2`, where `ℤ → ℤ/2` is not injective; its second half (`cofib(ℤ → ℤ/2) ≃ ℤ[1]` against `C(∗, ∗)/ℤ·id = 0`) is a failure of the unit hypothesis, not of flatness. Every value stated is correct, but the example does not separate the two hypotheses. One that does: `C(∗, ∗) = ℤ[ε]/(2ε, ε²) = ℤ ⊕ (ℤ/2)ε`, where the unit is split and the module is not flat; for N representable, `FG(N) = N ⊗ᴸ C(∗, ∗)` has `H⁻¹ ⊇ Tor₁(ℤ/2, ℤ/2) = ℤ/2`, while `B(N, C, C)₀` sits in degree 0. Either use it, or say that the `ℤ/2` example fails both hypotheses.

## N01 — "the inclusion into `Δ_{≤n}` of the finite poset of injective maps `[m] → [n]`" (*realization_skeletalFiltration*, line 1556) is the forgetful functor from a subcategory of `(Δ_{≤n})_{/[n]}`, not an inclusion: distinct subsets of `[n]` of the same size have the same image `[m]` (HA Lemma 1.2.4.17). "The forgetful functor to `Δ_{≤n}` from …" would be exact.

## N02 — "used in Layer E5:descent" at the end of *unitCobarResolution* (line 1562) names no target, and Layer E5:descent does not cite HA Corollary 4.7.5.3; naming *moduleDescent* there would let a reader find the use.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| *realization_skeletalFiltration* | n = 0, 1; simplicial abelian group; HA 1.2.4.17, 1.2.4.3 | `L₀ = 0`, `|sk₀ X| = X₀`; abelian case `gr_n = N_n X[n] = coker(L_n → X_n)[n]`; poset of nonempty subsets of `[n]` finite; source gives `cofib(D(n−1) → D(n)) ≃ C_n[n]` | holds; matches source |
| *counitBarResolution* | identity; free–forgetful; `pr₁ : C × C → C` | extra degeneracy `η_{(GF)ⁿGD}`; identity: constant D; modules: `Bar_A(A, M)`, realization M; `pr₁`: realization `(Y₁, 0) ≠ (Y₁, Y₂)` | holds; conservativity needed |
| *counitBarResolution_layers* | n = 0, 1, 2; identity; free–forgetful | `gr₀ = FG(D)`; `L₁ = FG(D)` via `FηG`, `gr₁ = F d G(D)[1]`; n = 2: square of units in two slots, total cofibre `F d² G`; identity `d = 0` | holds; filtration now a target |
| *unitCobarResolution* | opposite adjunction; abelian shadow | `Gᵒᵖ ⊣ Fᵒᵖ` with unit `εᵒᵖ`; cofibre in `Dᵒᵖ` = `fib(ε) = e`; shift `[n]` in `Cᵒᵖ` = `[−n]`; conormalized `Nⁿ = G eⁿ F(C)` | holds |
| *dgAdjunction_barResolution* | hypothesis against E0.6 line 215; exactness | E0.6: "dg category of cochain complexes closed under zero, shifts and mapping cones", same class; adjoints between stable ∞-categories preserve finite colimits or limits, so both exact | holds; inputs provided |
| Check 1 | identity adjunction | `d = cofib(id) = 0`; `F dⁿ G = 0` for `n ≥ 1` | true |
| Check 2 | free–forgetful | `cofib(X → A ⊗ X) = cofib(1 → A) ⊗ X`; layers `A ⊗ Ā^{⊗n} ⊗ M[n]` | true |
| Check 3 | C pointed, `Y₂ ≠ 0` | `Hom((X, 0), (Y₁, Y₂)) = Hom(X, Y₁)`; `Bar_n = (Y₁, 0)` constant | true |
| Check 4 | flat Hom, split unit; `ℤ/2` over ℤ; `k[x]`, `N = k` | `(FG)²N = ⊕ N(X₀) ⊗ C(X₁, X₀) ⊗ C(−, X₁)` = `B(N, C, C)₁`; `(dN)(Y) = ⊕_{X≠Y} N(X) ⊗ C(Y, X) ⊕ N(Y) ⊗ C(Y, Y)/k`; `Tor₁(ℤ/2, ℤ/2) = ℤ/2`; `Ext¹_{k[x]}(k, k) = k ≠ 0` | true; example impure (C01) |
| Docstring: bar and cobar not statable | Mathlib and Tau Ceti pins | no stability predicate, colimit or adjunction inside a quasicategory under `AlgebraicTopology` at either pin | correct |

- Previous review, remark by remark, all repaired. R01: the fourth Check now reads "whose Hom modules are flat over k, with each `k → C(X, X), 1 ↦ id_X`, a split injection", between the enhanced derived categories, with both failures stated as negative controls. R02: *realization_skeletalFiltration* is a target of the section and the *Needs* line no longer credits E3.3. R03: the dg case is stated for "full dg subcategories of their dg categories of cochain complexes, each closed under zero, shifts and mapping cones" and constructs the map of dg nerves. C01: *leftModuleObjects* is on the *Needs* line. C02: the locator stands at "(p. 576; Example 4.7.2.7)". C03: the docstring names colimits and limits inside a quasicategory and the stability predicate. C04: the description orders #1330 after this change.
- Source locators checked in HA (page markers equal printed pages), 13: Theorem 1.2.4.1 (p. 66, HA line 2615), Remarks 1.2.4.2–1.2.4.3 (p. 67, lines 2619, 2624), Lemma 1.2.4.17 (p. 75, line 2900), Corollary 1.2.4.18 (pp. 75–76, line 2920), Construction 1.3.1.6 (p. 81, line 3119), Construction 4.4.2.7 (p. 576, line 22000), Definition 4.7.2.2 and Remark 4.7.2.3 (p. 677, lines 25822, 25827), Remark 4.7.2.4 (p. 678, line 25833), Example 4.7.2.7 (p. 678, line 25864), Proposition 4.7.3.14 and Remark 4.7.3.15 (p. 689, lines 26271, 26278), Corollary 4.7.5.3 (p. 705, line 26863).
- Library declarations opened at the pins: `TauCeti.dgNerve` (`TauCeti/AlgebraicTopology/DGNerve/Basic.lean`), `TauCeti.dgNerve.rightMappingSpaceIso` (`TauCeti/AlgebraicTopology/DGNerve/RightMappingSpace.lean`), `TauCeti.DGFunctor` (`TauCeti/CategoryTheory/DG/NaturalTransformation.lean`); no map of dg nerves along a dg functor exists at the pin, so that construction is rightly a target.
- Cross-roadmap citations resolved: the open LocalizationOfDGCategories (§6.1, its scope paragraph and its "From EnhancedDerivedSheaves" contract) cites E5:abstract.6 with the flat, split-unit hypotheses of the fourth Check as it now stands. Internal citations resolved: E0.4, E0.6 (*dgNerve_shift_cone_comparison*), E1 (*enhancedDerived*, which covers Grothendieck abelian categories), E5:abstract.2, E5:abstract.5.
- The record is kept: 7 layer ids at the merge base, all present with the same titles; E5:abstract gains §6; nothing removed or renumbered. No file changed outside the folder.
- Automatic checks: all passed. Dependency check output: `depcheck: 51 roadmaps, 254 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the head: 10 warnings, each `declaration uses sorry`, nothing else. The change touches only the module docstring; no declaration is added, so there was nothing new for the one-tactic probe or a `#check @name` comparison.
- The seeded sample (Sections 0.1–0.4) lies outside the change and was not re-verified. Ownership against open pull requests was checked for the heads listed below.

Overlap check: read QuasicoherentSheavesOnPrestacks and DerivedInfinityCategories (open), LocalizationOfDGCategories (open consumer), DerivedModuleAlgebra, AnalyticStacks and SolidAnalyticRings (main); nothing shared. This roadmap owns the counit bar and unit cobar resolutions of an adjunction and the skeletal filtration; LocalizationOfDGCategories consumes them. The draft #1330 conflicts with this head in both files; the description states that it is rebased on this change.

Source independence: changed passages only, 6 passages compared with 1 source (HA), none shared; largest share Stacks project, 67 of about 280 source mentions counted by name (HA 57, HTT 44); contents not compared, since the change adds a section and no layer.

Research link: the completion, repleteness and reconstruction layers carry out Bhatt–Scholze's pro-étale theory (2015) and the perfect h-descent of Bhatt–Scholze (2017); the new section is the monadic bar resolution of Lurie's Higher Algebra (2017, §4.7), consumed for bar resolutions of dg modules. Rests on the README's summary and consumers and on HA.

## Not verifiable

- none

## Source issues

- **Misprint** in HA at the paragraph after Example 4.7.2.7, p. 679: the source says the map `[n + 1] ∪ {−∞} → [n] ∪ {−∞}` sends 0 to ∞, into a category written `Δ_∞`; it should send 0 to −∞, into `Δ_{−∞}`; affects nothing.
- **Misprint** in HA at Remark 4.7.2.4, p. 678: the last sentence runs "it follows from" and "implies that" together around the HTT lemma; it should read as one clause, that the lemma implies V has a colimit preserved by F; affects nothing.

## For the human reviewers

- none
