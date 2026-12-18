# Review of GaussianModelsFromPlanarPricesPartII (pull request #7258 at 48076e1)
**Verdict:** accepted

**Summary.** Accepted, with no finding. This is an incremental re-review of the 2 lines changed since 7e633d1: the Check of 4.4 now attributes its closed form to base 9.4 together with the cancellation in the route of base 9.5 and defines Δ_r, and the formula was recomputed against both base sections and agrees. Both small corrections of the previous review are repaired. The title and description were read against this head: two small corrections, no format notes. Three facts remain for the human reviewers, unchanged.

## C01 — The description calls the source's path to existence a "separate dyadic route"; the README says the source goes through its own certificate

A reader of the description would look in the README for a dyadic construction that 11.3 avoids and find none. The description says "Existence uses the base roadmap's certificate, not the source's separate dyadic route." The README's locator line of 11.3 (line 811) says that the source file "reaches it through the source's own certificate; the route here goes through base 6.5", and the README uses "dyadic" only for the uniform dyadic samples of base 9.1, which this roadmap does use (4.3, 7.3). Text that would be right: "Existence uses the base roadmap's certificate (base 6.5), where the source uses a certificate of its own."

## C02 — The description's first paragraph ends "The construction has two strands." and never names them

The sentence promises a description that does not follow: the next paragraph is the list of files. The README's guide to the layers gives the two: Layers 4–8 (the realisation of a flat) and Layers 9–10 (ℓ-adically smoothed values and the product-formula inequality), combined in Layer 11. Either name them in one clause ("the realisation of a flat, and the product-formula inequality for smoothed values, combined in the last layer") or drop the sentence.

## Previous findings

The previous review, of 7e633d1, had no finding (no R-numbered point). Its two small corrections:

- C01 (description, prerequisites) — repaired: "GaussianModelsFromPlanarPrices, this roadmap's base and main supplier, is not yet on main or in a pull request; this pull request merges after it." Still true: not on main, no open pull request.
- C02 (Check of 4.4, attribution and Δ_r) — repaired: "by base 9.4 and the cancellation of the constants in the route of base 9.5, Σ_r ((1 + Δ_r²·w_j²)^(1/2) − 1)/2·log n_r(j) with Δ_r = ξ_(0,r) − ξ_(1,r) = 0". No new problem introduced.

## Verified sound

| statement | instances tried | values computed (README side / other side) | result | change |
| --- | --- | --- | --- | --- |
| 4.4, Check "The exact computation behind step 3" (changed) | substitution of step 3 (ξ_i = (ξ_(i,r)·e_r^(1/2))_r, ρ_r = e_r) into base 9.5; x₀ = x₁; limit j → ∞ | base Δ_r = w_j·(ξ_r − ζ_r)/e_r^(1/2) = w_j·(ξ_(0,r) − ξ_(1,r)), square w_j²·Δ_r² as written; at Δ = 0: sum 0, e_1 = 1 | holds; equals base 9.5's remaining term | none |
| 4.4 (chain), same formula against the limit of 4.2 | w_j² = 2/2^j, log n_r(j)/2^j → e_r | term ≈ Δ_r²·w_j²/4·e_r·2^j = Δ_r²·e_r/2; sum Σ_r (ξ_(0,r) − ξ_(1,r))²·e_r/2 = d_I(x₀, x₁)²/2 | holds; agrees with exp(‖ξ₀ − ξ₁‖²/2) and the Gram formula | none |
| base 9.4 as cited by the Check | s = 1, constants of base 9.5 | Φ_F = c′ + c + Σ_r (W − 1)·log n_r; W = (a_r + b_r + 2·w_j^(1/2) + 1 + (1 + Δ_r²)^(1/2))/2 | constants cancel to ((1 + Δ_r²)^(1/2) − 1)/2·log n_r, as base 9.5's route states | none |

The rows for the untouched statements stand as in the previous review, of 7e633d1.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 4.4 (Check, changed) | GaussianModelsFromPlanarPrices §9.4 | accepted design | yes | exact value Φ_F = c′ + c + Σ_r (W − s)·log n_r; read this round |
| 4.4 (Check, changed) | GaussianModelsFromPlanarPrices §9.5 | accepted design | yes | route: trapezoid W, cancellation, Δ_r = a_r − b_r; read this round |
| 4.4 (*Needs:*, unchanged) | GaussianModelsFromPlanarPrices §§7.4(a), 8.1, 8.2, 8.5(b), 9.1–9.3 | accepted design | yes | as in the review of 7e633d1; headings present, not re-read |
| 4.4 (*Needs:*, unchanged) | EntropyProfilesAndGaussianModels §§1.3, 2.1, 4.4, 5.3–5.6 | open head | yes | as in the review of 7e633d1; not re-read |

- Changed passages: 1 (one Check of 4.4, README line 335); no statement, section, target, source or supplier added or removed; no layer added, removed or reordered.
- Seeded sample: none of the 15 sampled targets lies in the changed passage or cites it; they stand as verified in the previous review.
- Cross-roadmap sections opened this round: 2 (base 9.4 and 9.5, statement, route and Checks).
- Pull request text: every sentence of the title, the summary block and the prose read against the head: 3 files in the folder, 60 Lean declarations added, no import of another roadmap (8 imports: 7 Mathlib, 1 Tau Ceti), the three consumers and the supplier sentence as in the README's Downstream consumers; two small corrections (C01, C02). The count of earlier review rounds in the description was not checkable and is not about the change.
- Automatic checks at this head: all passed, rerun. Dependency check: `depcheck: 43 roadmaps, 150 edges, 0 problem(s)`, no UPWARD and no CYCLE line. No change outside the folder.
- Elaboration: `sorry` is the only warning (4 theorems); `Suggested.lean` is unchanged since 7e633d1.

Overlap check: read EntropyProfilesAndGaussianModelsPartII, EntropyProfilesAndGaussianModels, ArithmeticGaussianGeometriesPartII, RealisationOfMatrixRankFunctionals, LatticeSystemsWithRealScalingAndPlaces, ArithmeticTensorPrices in the previous review; the change adds no object, so the result stands: binary models and the model clauses are shared with EntropyProfilesAndGaussianModelsPartII 3.1, owner this roadmap; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only: 1 passage compared with 1 source (AAC26, Lean code; the passage is prose and a formula the mathematics forces), none shared; largest share AAC26, 31 of 31 locators; the arrangement was not compared again, no layer being added, removed or reordered.

Research link: Layers 8–11 construct the binary Gaussian model that AAC26 (Alpöge–Anonymous–Claude, readable edition Sutherland, 2026, unrefereed) feeds into its existence of Gaussian geometries; here it is the first hypothesis of EntropyProfilesAndGaussianModelsPartII 4.3–11.5 and of ArithmeticGaussianGeometriesPartII 6.2(c). Rests on the README's Downstream consumers and on AAC26 as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics and importance tests: headlines 1.3, 3.2, 8.2, 10.3, 11.3 and the notions flat, certificate, binary model are in AAC26 at 91ea0fd (files read). Field: mathematics. Its authors (Alpöge, Sutherland) do not match the pull request's author.

## Not verifiable

- The description's phrase "the source's separate dyadic route" (C01): the source file of 11.3 was not re-opened this round; the correction rests on the README's own locator line, which the previous review checked against the source.
- The items listed as not opened in the previous review stand; nothing in the change bears on them.

## Source issues

- none

## For the human reviewers

- Licence: `exists_addMonoidHom_of_sandwich` states AAC26 `sumBound_47` (UL/AddSubmonoid.lean, repository AndrewVSutherland/alpoge-anon-claude, Apache-2.0 by the README's References) with the binders `w`, `hw`, `q`, `hB`; `IsEuclideanGaussianFunctional` and `IsBinaryModel` follow its structures field by field.
- Binary models and the model clauses (5.2, 11.2) are also defined in EntropyProfilesAndGaussianModelsPartII 3.1 (#7129), with identical Lean bodies. This roadmap is earlier in the merge order; a citation from here creates a cycle, so that roadmap would cite 11.2.
- The base roadmap GaussianModelsFromPlanarPrices, cited as supplier on 16 *Needs:* lines, is an accepted design with no pull request and is not on main. This pull request cannot merge before it.
