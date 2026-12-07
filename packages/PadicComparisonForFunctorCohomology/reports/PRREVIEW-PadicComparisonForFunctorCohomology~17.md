# Review of PadicComparisonForFunctorCohomology (pull request #3533 at 619b15a)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 212 changed lines since `c5393aa`. The folder's text is the one the previous review read; what moved since is the supplier CrystallineRepresentationsAndKisinModules, whose comparison layer is back under its numbers, so I resolved every changed passage again against the suppliers at this head or on main and against the pinned Mathlib: the identification in 6.1 of `B_S` with `BDeRhamPlus S p` modulo the square of `ker θ_T`, the new statements 8.1 (e) and 8.3 (d), the counterexample of 7.6, the derived Nakayama paragraph of 3.2, `LC(A)` in 5.1, the route of 4.3 (c), and the citations of CrystallineRepresentationsAndKisinModules §§1.4 (f), 1.5 (e), 3.1 (a), 3.5 (c), (d), (f). Each statement holds on the instances computed and each supplier section says what is claimed of it; no layer, section or lettered statement of the README on main is lost. Accepted: no finding, no small correction, one format note that does not block; nothing is left for a human to decide.

## N01 — The identification in 6.1 does not say whether [ShortProof] proves it

In 6.1 (the paragraph beginning "Prove the identification of `B_S` with Mathlib's `BDeRhamPlus S p`") the new statement carries its own sketch, while the section's method line and its [ShortProof] pointer, which by the family's labels record how [ShortProof] proves the section's statements, mention neither it nor a declaration for it. A reader cannot tell whether the formal proof contains it. A clause such as "[ShortProof] does not state this identification", or a `*Proof route:*` label on the sketch as the family uses for derived statements, would settle it.

## Verified sound

Earlier findings: the previous review (at `67bfd4d`) had no finding and no small correction; its one format note is N01 above, not taken up (the folder is unchanged since that head).

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 6.1: `B_S ≅ BDeRhamPlus S p/(ker θ_T)²` | `S = O_C`; exponent 1; `S = V₁ × V₂` | `A_inf[1/p]/ξ²` vs `B_dR⁺/ξ²`: equal. Exponent 1: both `T`. Product: both sides split as products. `ker θ_T = (ξ)` is f.g., so `I²•⊤ = ker eval₂` applies | holds |
| 6.1: binders of `BDeRhamPlus` at the pin | non-empty family of cells; empty family | Pin: `Fact p.Prime`, `Fact ¬IsUnit (p : R)`, `IsAdicComplete (span {p}) R`. Product of cells: `p^n∏V_i = ∏p^nV_i`, complete; `p` non-unit. Empty family is excluded by 1.1 | holds |
| 8.1 (e): `Hⁿ(Y_{Ω′}, 𝔽_p)` finite, `Y` proper | `Spec R`; `ℙ¹`; a nodal cubic | `𝔽_p` in degree 0; `𝔽_p` in degrees 0, 2; `H¹ = 𝔽_p`. §8.2 (c) then §F.3 (proper over separably closed `k`, finite `Λ`, `N` invertible) | holds |
| 8.1 (e): finite generation, continuity | `Y = ℙ¹`, `n = 2` | `H²(ℤ_p) = ℤ_p`, `V² = ℚ_p(−1)`, `g ↦ χ(g)^{−1}` continuous. §3.4 (c) needs `Hⁿ(N, LC_{𝔽_p})` finite: previous row. `Ω/L` is Galois (characteristic 0) | holds |
| 8.3 (d): `Y` smooth gives `MaxAdmissible ρ` | `Y = ℙ¹_ℤ`, `n = 2`; Tate curve | `t ⊗ e` fixed and spanning (`t` a unit of `B_max`), `dim D_cris = 1 = dim V`. Tate curve: not smooth over `R`, excluded; `F` finite over `ℚ_p` since `j` is open | holds |
| 7.6: counterexample to the cycle form | `W = Y = Spec R ⊔ Spec R`, swap, `m = (1, −1)`, `a = 0`, `γ = 1` | Both push-forwards `[pt₁] + [pt₂]`, difference 0. Pointwise: `[x] − [x′] ≠ 0`. `β_i = 1`, `u₁* − u₂* = [[1,−1],[−1,1]] ≠ 0` on `ℚ_p²` | holds |
| 3.2: derived Nakayama paraphrase | DerivedModuleAlgebra §1.3; `ℤ[1/p]` over `ℤ` | §1.3: `M` complete, `M ⊗^L A/I = 0` ⇒ `M = 0`. `ℤ[1/p] ⊗^L 𝔽_p = 0` with `ℤ[1/p] ≠ 0`, not complete: completeness is needed | matches |
| Conventions, 8.1, 8.3: Crystalline §3.1 (a) | `ℚ_p(−1)`; a ramified quadratic character `η` | §3.1 (a) at this head: iff, no finiteness or continuity hypothesis. `ℚ_p(−1)`: both sides hold. `η`: `D_cris = 0`, fixed elements of `B_max ⊗ η` are 0; both fail | matches |
| 7.6 standard terms: Crystalline §3.5 (d), (f) | `D_A ≅ G_F` through `j` | (d): crystalline predicate iff `(B_max ⊗ T)^{G_K}` spans. (f): `ρ = ρ′∘j`, (c)–(e) hold with `K_Γ`, `ρ′` | matches |
| 8.3 (b) route: Crystalline §§1.4 (f), 1.5 (e), 3.5 (c) | `ι : B_cris → B_max` | 1.4 (f): injective `ι` with `φ`, Galois compatibility. 1.5 (e): `ι` injective, `φ(B_max) ⊆ ι(B_cris)`. 3.5 (c): `ι ⊗ 1 : D_cris ≅ D_max` | matches |
| 4.3 (c) route via Cohom §5.2 (c) | `d = 0` with `a` a unit; `a = 0` | Unit: `Q = 0`, good trivially. `a = 0`: the pair is (point, point°), the standing hypothesis. §5.2 (c) hypotheses (aic local domain, `ℓ` unit) are Layer 4's | consistent |
| 5.1 (ii): `LC(A) = LC_{𝔽_p}(A)` of Cohom §1.3 | `ℂ_p × ℂ_p`; a field; `S = O_C` | `𝔽_p²` pointwise; `𝔽_p`; `LC(ℂ_p) = 𝔽_p → O♭` by constants | matches |
| Headline 5.2 (primitive comparison) | `Y = Spec R`, `M = 𝔪` | Left `H⁰ = O♭ ⊗ 𝔽_p ⊗ 𝔪 = 𝔪`; right `H⁰ = 𝔪`; higher groups 0 on both sides | holds |
| Headline 5.5 (period map) | `(O_C, ℂ_p)`, `Y = Spec R` | Source `ℂ_p ⊗ V⁰ = ℂ_p`; target `ℂ_p ⊗ P(O♭) = ℂ_p`; bijective | holds |
| Headline 6.5 (weights of `λ_h`) | `Y = Spec R`, `h = 0, 1` | `h = 0`: value `1`, weight 0. `h = 1`: `H⁰(Ω¹) = 0`, `λ₁ = 0` | holds |
| Headline 7.6 | `Y = Spec R`; `u₁ = u₂ = id`, `m = (1, −1)` | `1 ⊗ 1` fixed and spans `B_max ⊗ ℚ_p`; hypothesis `[x] − [x] = 0`, conclusion `β − β = 0` | holds |

- Source locators checked against the text: Scholze2013 Theorems 1.1, 1.3, 5.1, 8.4 and Corollary 1.8 (Scholze2013 lines 39, 83, 141, 1279, 2217), cited in the origins of 5.2, 5.3, 5.5, 6.5 as what the sections adapt; the changed passages add no literature locator.
- Library declarations opened at the pin: `BDeRhamPlus`, `fontaineThetaInvertP` (Mathlib/RingTheory/Perfectoid/BDeRham.lean), `AdicCompletion.pow_smul_top_eq_ker_eval` (Mathlib/RingTheory/AdicCompletion/Completeness.lean), `AdicCompletion.surjective_evalₐ` (Mathlib/RingTheory/AdicCompletion/Algebra.lean).
- Cross-roadmap citations resolved: 20. At this head: CohomologyOfFunctorsOnTestRings §§1.3, 3.4 (c), 4.4, 5.2 (c), 8.2 (a), (c), 8.3 (a), (b); CrystallineRepresentationsAndKisinModules §§1.1, 1.4 (f), 1.5 (e), 3.1 (a), 3.5 (c), (d), (f), 3.7 (a), (c). On main: DerivedModuleAlgebra §1.3, EtaleCohomologyFoundations §§F.3, F.4.6, PadicHodgeTheory §8.1, PadicPeriodRings §4.3. The supplier's Layer 7 is present at this head; this README cites none of its sections and needs none.
- Record: the README at the merge base and at this head have the same 8 layers and the same section ids; 5.3 and 8.1 gain words in their headings with id and subject unchanged, and no roadmap links their anchors. No lettered statement is removed; the 6.1 identification, 8.1 (e) and 8.3 (d) are added.
- Dependency check: `depcheck: 51 roadmaps, 252 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean` (unchanged, no declaration, so no one-tactic probe and no `#check` comparison apply): no output, exit 0. The pull request changes nothing outside `TauCetiRoadmap/ShortGRH/`.
- Pull request text: its one sentence on this roadmap ("PadicComparison 8.1 (e), 8.3 (d)" among the derivations stated in comparison layers) agrees with the head; the title's "standard objects and imported theorems" covers the 6.1 identification and the moved citations.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII; `LC_Λ`, `Vⁿ` and the étale comparison are owned by CohomologyOfFunctorsOnTestRings (cited); `B_max`, `MaxAdmissible` and the linear Frobenius by CrystallineRepresentationsAndKisinModules (cited); nothing shared with PerfectoidQuotientsPartII. The identification of `B_S` for products of cells has no other owner on main or at the open heads searched (the other roadmaps that name `BDeRhamPlus` use it for `O_C` or as a carrier).
- Source independence: changed passages only; 9 passages compared with 1 cached source (Scholze2013) and with the supplier texts they cite (the docstring of `BDeRhamPlus`, DerivedModuleAlgebra §1.3, EtaleCohomologyFoundations §§F.3, F.4.6, PadicHodgeTheory §8.1), none shared beyond what the mathematics forces; largest share Scholze2013; contents not compared, the diff adding, removing and reordering no layer.
- Research link: Layers 5–7 prove, for the cohomology of functors on test rings, forms of the primitive comparison and period isomorphism (Scholze 2013, Theorems 1.3, 5.1, 8.4), of the crystalline comparison (Bhatt–Morrow–Scholze 2018) and of Hodge–Tate weights (Scholze 2013, Corollary 1.8), for the ShortGRH family's Galois representations of unitary eigenforms; rests on the README's summary and origins and on Scholze2013.

## Not verifiable

- The literature locators of untouched sections other than Scholze2013 (Bhatt–Morrow–Scholze 2018, Scholze 2012, Scholl 1990, Katz–Messing 1974, Berthelot–Ogus 1983, Zavyalov, Li–Reinecke–Zavyalov, SGA 4): not in the sources cache and outside the changed passages; not fetched.
- The [ShortProof] repository at its cited commit: not opened, so whether it proves the 6.1 identification is unchecked (N01 rests on the README's text alone).

## Source issues

- none

## For the human reviewers

- none
