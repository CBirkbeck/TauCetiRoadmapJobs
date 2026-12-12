# Review of EnhancedDerivedSheaves (pull request #3923 at 02a8f0e)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `5cdf5ea`, together with the pull request's title and description read against this head. The one changed passage, the flatness counterexample in the fourth Check of E5:abstract.6, now keeps the unit split and drops only flatness; its values were recomputed and hold, so the previous small correction is repaired. The title and description agree with the head. No finding; two format notes carried from the previous review, neither blocking; nothing is left for a human to decide.

## N01 — "the inclusion into `Δ_{≤n}` of the finite poset of injective maps `[m] → [n]`" (*realization_skeletalFiltration*, README line 1556) is the forgetful functor from a subcategory of `(Δ_{≤n})_{/[n]}`, not an inclusion: distinct subsets of `[n]` of the same size have the same image `[m]` (HA Lemma 1.2.4.17). "The forgetful functor to `Δ_{≤n}` from …" would be exact.

## N02 — "used in Layer E5:descent" at the end of *unitCobarResolution* (README line 1562) names no target, and Layer E5:descent does not cite HA Corollary 4.7.5.3; naming *moduleDescent* there would let a reader find the use.

## Previous findings

The previous review, of `5cdf5ea`, had no finding (no R01); its small correction and format notes are accounted for here.

- C01 — repaired: "Flatness cannot be dropped, even with a split unit: for `k = ℤ`, … `C(∗, ∗) = ℤ[ε]/(2ε, ε²) = ℤ ⊕ (ℤ/2)ε` (unit split, not flat over ℤ)".
- N01 — not repaired: "the inclusion into `Δ_{≤n}` of the finite poset of injective maps `[m] → [n]` is right cofinal". Written again as N01.
- N02 — not repaired: "HA Corollary 4.7.5.3 (p. 705), used in Layer E5:descent." Written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| Check 4 of E5:abstract.6, negative control for flatness (the changed passage) | `k = ℤ`, `R = C(∗, ∗) = ℤ[ε]/(2ε, ε²)`, N representable | `R ≅ ℤ ⊕ ℤ/2` as a ℤ-module; `1 ↦ (1, 0)` split injective; torsion, so not flat; `G(N) = R`; `H⁻¹(R ⊗ᴸ R) = Tor₁(ℤ ⊕ ℤ/2, ℤ ⊕ ℤ/2) = Tor₁(ℤ/2, ℤ/2) = ℤ/2`; `B(N, C, C)₀ = R ⊗ R`, a module in degree 0 | true; isolates flatness (unit hypothesis holds) |
| Check 4, positive part and the `k[x]` control (unchanged, cited by the consumer) | split unit, flat Hom; `k[x]`, `N = k` | text identical to `5cdf5ea`; LocalizationOfDGCategories §6.1 cites "`k`-flat Hom modules and the unit `k → C(X, X)` split", the same hypotheses | stands |
| *counitBarResolution* (cited by the changed Check) | the instance of the Check | with `⊗ᴸ` the derived left adjoint, `Bar₀ = FG(N)` has `H⁻¹ = ℤ/2 ≠ 0`, so `Bar_•` is not the underived `B(N, C, C)`; the target's statement is not contradicted (it is about the derived adjunction) | consistent |

The rows for the statements the diff does not touch stand as in the previous review, of `5cdf5ea`.

- Changed passages: 1 (README line 1571, one sentence replaced; the removed second half about `cofib(ℤ → ℤ/2)` is no longer asserted). No statement, heading, locator, *Needs* line or Lean declaration changed.
- Pull request's title and description against the head: the summary block and the prose name the new section E5:abstract.6, its five targets, the Checks (free–forgetful, flat linear categories, the three counterexamples), the docstring change (the bar and cobar resolutions named as not statable, `Suggested.lean` docstring), no headline removed (10 theorems, as at the merge base), and the order with the conflicting draft #1330 (rebased on this change). No sentence is contradicted by the head; no change of the folder is left unstated (35 changed lines against the base, 1 heading added, 0 removed, 0 Lean declarations added or removed).
- Source locators: the changed sentence carries none; the seeded sample (Sections 0.1–0.4) lies outside the change and was not re-verified.
- Cross-roadmap citations resolved: 1, the open LocalizationOfDGCategories (§6.1 and its supplier contract) cites E5:abstract.6 and its fourth Check; the hypotheses it quotes are those of the Check's unchanged positive part.
- Record: 7 layer ids at the merge base, all present with the same titles; nothing removed or renumbered. No file changed outside the folder.
- Automatic checks at this head: all passed (every count 0). Dependency check output: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` at the head: 10 warnings, each `declaration uses sorry`, nothing else. The file is unchanged since `5cdf5ea`, so there was nothing new for the one-tactic probe or the `#check @name` comparison.

Overlap check: read QuasicoherentSheavesOnPrestacks and DerivedInfinityCategories (open), LocalizationOfDGCategories (open consumer), DerivedModuleAlgebra, AnalyticStacks and RefinedTraceMethods (main), as in the previous review; nothing shared. The change adds no object. The draft #1330 conflicts with this head in both files; the description states that it is rebased on this change. No cited id is dropped by an open pull request and this pull request drops none.

Source independence: changed passages only, 1 passage compared with 1 source (HA §§4.4.2, 4.7.2–4.7.3, which contain no such example), none shared; largest share Stacks project, 67 of about 280 source mentions counted by name (HA 57, HTT 44); contents not compared, since the change adds no layer.

Research link: the completion, repleteness and reconstruction layers carry out Bhatt–Scholze's pro-étale theory (2015) and the perfect h-descent of Bhatt–Scholze (2017); the new section is the monadic bar resolution of Lurie's Higher Algebra (2017, §4.7), consumed for bar resolutions of dg modules. Rests on the README's summary and consumers and on HA.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
