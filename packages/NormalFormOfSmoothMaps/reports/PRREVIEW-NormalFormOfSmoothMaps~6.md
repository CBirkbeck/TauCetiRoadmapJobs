# Review of NormalFormOfSmoothMaps (pull request #4640 at 3cc78b9)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 109 lines changed since 5b06559: the follow-up of the library bumps (the Fredholm normal form file is now `NormalForm/Basic.lean`, `coreEquiv` uses `ContinuousLinearEquiv.ofContinuousLinearMap`, the finite-rank item is now Tau Ceti's lemma) and the new paragraphs that place 4.2 and 4.3 beside Tau Ceti's finite-dimensional submersion and constant rank theorems. Every library declaration the new text names was opened at the pins and says what the README says; the file elaborates with `sorry` as the only warning. The two small corrections and the format note of the previous review were not taken up and are repeated, with one new small correction; none blocks. The scope questions for the human reviewers are unchanged.

## C01 — `immersionEquiv_apply` and `submersionEquiv_apply` hold by unfolding the definitions

In `Suggested.lean` (Layer 2, after the two equivalences) both statements are still `sorry`, and each closes with `rfl` (tried on a copy of the file at this head): the equivalences are `ContinuousLinearEquiv.ofBijective` of exactly the maps the statements name. As targets they ask an implementer for nothing. The file already proves `coe_coreEquiv_apply` and, at this head, the three finite-rank items of 1.4 in place; would do the same for these two, so that the module docstring's "except for a few that follow in one line" covers them.

## C02 — The reason given for `ρ` being a partial diffeomorphism in the route of 5.2 is not the one the route uses

Step 2 of the route of 5.2 (line 835) still says `ρ = (ρ_W ∘ pr_W + pr_Z) ∘ ψ` is "a partial diffeomorphism because its derivative at `f x` is that of `ψ`". That reason calls for an inverse function theorem and gives `ρ` only on an unspecified smaller domain, while step 3 uses that `ρ_W` is injective on its whole source. The map `w + z ↦ ρ_W(w) + z` is the product of `ρ_W` with the identity of `Z`, a `C^n` diffeomorphism from `ρ_W.source + Z` onto `ρ_W.target + Z` with explicit inverse, and `ρ` is its composite with `ψ`. Saying so keeps the route free of a second inverse function theorem.

## C03 — The pointer under "From other roadmaps" refers to a statement the scope section no longer makes

The supplier contracts end with "For the roadmaps named under Scope and ownership whose chart statements follow from results here, see that section" (line 1020). At this head the scope section no longer says that the chart statements of LieGroupoidsPoisson G0.1, AbelianSchemesAndArithmeticModuliPartII B2.10 or AdicSpacesPartV §6.1 follow from 4.2 and 4.3: those results are now listed as already in Tau Ceti, and the "Owned elsewhere" entries say only what is not built here. What remains of that kind is the local step of the transversality theorems of AlgebraicTopology §8.13 and TangentialBordism (a case of 5.2) and the variant relation of 5.1 to LieGroupoidsPoisson G5.2. Would reword the pointer to "for the roadmaps whose results are extended, or whose local steps are cases of results here, see Scope and ownership".

## N01 — Item labels and a few book locators

As before: Proposition 3.3 and Remarks 3.6 are cited as 3.3(1), (2), (3) and 3.6(1), (2), while arXiv version 2 of [DR] labels the items (i), (ii), (iii); [La, Chapter II], [AMR, §2.5] (in 4.2), [Ch, §1.3] and [MS, Appendix A] are cited by chapter or section without a theorem number.

## Previous findings

The previous report (at 5b06559) had no finding; its remarks:

- C01 — not repaired: `immersionEquiv_apply` and `submersionEquiv_apply` are still `sorry` and still close with `rfl`. Repeated as C01.
- C02 — not repaired: step 2 of the route of 5.2 still reads "a partial diffeomorphism because its derivative at `f x` is that of `ψ`". Repeated as C02.
- N01 — not repaired: item labels `3.3(1)`, `3.6(1)` and the chapter-level book locators are unchanged. Repeated as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.3 `coreEquiv` (constructor changed) | `T = 0`; `T = 1`; argument order of `ofContinuousLinearMap` | `T = 0`: `C = ⊥`, range `⊥`, zero equivalence; `T = 1`: `c ↦ c`, inverse `pr_C(S y) = y`; first identity is on `T.range`, second on `C`, as the pin asks | true; elaborated type unchanged |
| 1.4 finite rank (`hasGeneralizedInverse_of_finiteDimensional_range`, now proved) | `T = 0`; rank one `T = φ(·)v` | `T = 0`: `S = 0`; rank one: `S y = ψ(y)x₀` with `φ(x₀) = ψ(v) = 1`, `T S T x = φ(x)ψ(v)φ(x₀)v = T x`; `ψ` needs Hahn–Banach, hence `RCLike` | true; Tau Ceti lemma's instances (`IsRCLikeNormedField`, `PolynormableSpace`, `T2Space`) found from `RCLike` and the norm |
| 1.2 route, `S T` idempotent | `T S T = T` | `(S T)(S T) = S (T S T) = S T`; the cited Tau Ceti lemma states `IsIdempotentElem (g ∘L f)` from `f ∘L g ∘L f = f` over any semiring | true |
| 2.4 refactor target | importers of `NormalForm/Basic.lean` at the pin | exactly `NormalForm/Equivariant.lean`, `NormalForm/Determinant.lean`, `SardSmale.lean`; the five named lemmas are in `Basic.lean` | true |
| 4.2 comparison with Tau Ceti | `(x, y) ↦ x` on `ℝ²` | Tau Ceti complement `Fin (2 − 1) → ℝ ≅ ker`; its three theorems assume `RCLike`, `FiniteDimensional 𝕜 E`, boundaryless source; the `_iff_surjective_` forms here keep the finite-dimensional target only | true |
| 4.3 comparison with Tau Ceti, `mfderivRank` | identity of `ℓ²`; finite-dimensional source; analytic into finite dimension | identity: `finrank` of the range `= 0`, `Module.rank ≠ 0`; Tau Ceti smooth form: `FiniteDimensional 𝕜 E`, `CompleteSpace F`, `RCLike`; analytic form: `CompleteSpace 𝕜`, `CharZero 𝕜`, `FiniteDimensional 𝕜 F`; both conclude `ψ ∘ f = Df(x) ∘ φ` | true; in both cases the range is finite-dimensional, so 4.3 covers them over `ℝ`, `ℂ` |

The rows for the statements the change does not touch stand as in the previous review, of 5b06559.

- Source locators checked against the text: 2 falling in changed passages ([DR, Lemma 2.2] for finite rank, DR line 241; [DR, §4] is the equivariant normal form, DR lines 44 and 1333). The seeded sample's other targets lie in untouched text.
- Library declarations opened at the pins: 19. Mathlib `ContinuousLinearEquiv.ofContinuousLinearMap` (`Topology/Algebra/Module/Equiv/Basic.lean`; `equivOfInverse` is deprecated there). Tau Ceti `ContinuousLinearMap.exists_comp_comp_eq_self` (`Analysis/Normed/Module/ContinuousInverse.lean`), `ContinuousLinearMap.isIdempotentElem_comp_of_comp_comp_eq_self` (`Topology/Algebra/Module/ContinuousLinearMap/IdempotentRange.lean`), `LinearMap.exists_comp_comp_eq_self`, `TauCeti.IsDiffSubmersionAt`, `TauCeti.isSubmersionAt_iff_split_mfderiv`, `TauCeti.submersion_iff_split_mfderiv`, `ContMDiffOn.isSubmersionAtOfComplement_of_surjective_mfderiv`, `ContDiffOn.isSubmersionAt_of_surjective_fderiv` (`Geometry/Manifold/Submersion/Split.lean`), the two constant rank theorems (`Geometry/Manifold/ConstantRank/Basic.lean`), `TauCeti.mfderivRank` (`Geometry/Manifold/RegularValue/Rank.lean`), `TauCeti.constantRankFiberChartedSpace`, `FredholmPackage.eventually_obstructionMap_prodMap`, `FredholmPackage.eventually_sign_det_fderiv_eq`, `HasStrictFDerivAt.exists_hasStrictFDerivAt_schurComplement`, `TauCeti.IsRegularPoint.isSubmersionAtOfComplement`, and the Fredholm normal form names of 2.4. No Banach submersion theorem, subimmersion predicate or constant rank theorem with Banach source and target at either pin.
- Cross-roadmap citations resolved on main: LieGroupoidsPoisson G0.1 (embedded local image, smooth-subbundle API, route through an invertible minor), AbelianSchemesAndArithmeticModuliPartII B2.10 (`C^k` and real-analytic coordinates, Betti fibres), AdicSpacesPartV §6.1 (analytic constant rank theorem, Schneider Proposition 9.3), HeegaardFloer F0.0. All four roadmaps are on main.
- Dependency check: `depcheck: 34 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder against the base.
- Elaboration: `Suggested.lean` elaborates with `sorry` warnings only (78; one fewer than before, the finite-rank item being proved). `#check` of `coreEquiv` and of the finite-rank theorem: types as the README states them. One-tactic probe on the copy: the two statements of C01 close with `rfl`.
- Duplication: the finite-rank item is Tau Ceti's lemma; the README says so in 1.4 and in the scope section, and the Lean statement is its one-line reading through the predicate of 1.1, proved in place, not a target.
- Pull request text read against this head: the title and description name the renamed file, the Tau Ceti theorems now cited, and the ownership as the scope section has it; nothing contradicted.
- Overlap check: read HolderMapsBetweenManifolds (the one roadmap of the closest lists; nothing shared), and LieGroupoidsPoisson, AbelianSchemesAndArithmeticModuliPartII, AdicSpacesPartV; shared objects: finite-dimensional submersion comparison and constant rank theorems, owners LieGroupoidsPoisson G0.1, AbelianSchemesAndArithmeticModuliPartII B2.10 and AdicSpacesPartV §6.1, now in Tau Ceti and cited (4.2 and 4.3 are the Banach statements); Banach split-regular-level theorem, owner LieGroupoidsPoisson G5.2 (5.1 is a kept variant with its difference stated).

Source independence: changed passages only; 6 passages compared with 1 source (DR: the route sentences of 1.2 and 1.4, the comparison paragraphs of 4.2 and 4.3, the two new scope bullets), none shared; largest share DR, 25 of 40 locators; no layer added, removed or reordered, so the contents comparison stands as in the previous review: independent. AMR, MO, La, Ch, Ku, MS, Sm were not read.

Research link: the headline is Theorem 3.5 of Diez–Rudolph (Ann. Global Anal. Geom. 2021), whose equivariant form gives Kuranishi structures on moduli spaces; the Fredholm case feeds Smale's Sard theorem (1965) and the Fredholm transversality of the HeegaardFloer roadmap. Rests on the README's scope section and DR §§1, 3.

## Not verifiable

- [AMR] Theorems 2.5.12, 2.5.14, 2.5.15, [MO] Theorem 5.1.8, [La] Chapter II, [Ch] §1.3, [Ku], [MS] Appendix A, [Sm]: not read.
- [DR] in the published version: read as arXiv version 2; whether the journal's numbering and item labels agree was not checked.
- That Tau Ceti's submersion and constant rank files "come from" LieGroupoidsPoisson G0.1 and AdicSpacesPartV §6.1: the statements match those sections and the files cite the same books, but the library files do not name the roadmaps.
- The state of the Mathlib pull requests named in the pull request's description: not read.

Automatic checks set aside as false positives: the report that `coreEquiv` chooses its datum. The equivalence is determined by its forward map, `T` restricted to `C` (`coe_coreEquiv_apply` holds by `rfl`); the chosen generalized inverse only supplies a formula for the inverse, and the two inverse laws are stated for every generalized inverse.

## Source issues

- none

## For the human reviewers

- **Scope.** 2.4 and the "Refactor" paragraph of 4.1 set as targets the re-proof of two existing Tau Ceti files (`Analysis/Fredholm/NormalForm/Basic.lean`, `Geometry/Manifold/Immersion/Differential.lean`) with statements unchanged. Whether a roadmap plans refactors of library files is yours to decide.
- **Scope.** The pull request's author states in its description that the main source [DR] is their own paper; it is a refereed article and carries 25 of 40 locators.
- **Not tested.** Wording and locators were checked against DR (arXiv version 2) and Glöckner's preprint only; the seven other references were not read.
