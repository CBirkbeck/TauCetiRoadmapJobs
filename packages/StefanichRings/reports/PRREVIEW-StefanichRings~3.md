# Review of StefanichRings (pull request #5481 at a0c7a72)
**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 73 lines changed since 0b329ad finds no finding. §1.8 now defines the classifying anima `B(G)` and `B^j(G)` by bar constructions and proves their connectivity, loop identifications and κ-smallness with locators into Higher Algebra and Higher Topos Theory, each of which was read and supports the statement; the interchange step of §1.8 (ii) and the two wordings are repaired, and the description now matches the Lean file. There are no small corrections and no format notes. One scope fact about the main source is left to the human reviewers.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §1.8 opens "the classifying anima `B(G)` is its bar construction … put `B^0(G) = G` and let `B^k(G)` … be its k-fold bar construction", proves `ΩB^{j+1}(G) ≃ B^j(G)` and κ-smallness; §5.5 cites §1.8.
- C01 — repaired: the description now reads "`Suggested.lean` states nothing: no headline theorem is statable at the pins" and "the targeted Lake build succeeds with no warnings".
- C02 — repaired: the route of §1.8 (ii) now says "mapping out of a κ-compact object c of V turns both sides into the interchange for the anima `Map(c, −)`", with PresentableNCategories §0.1 for detection of equivalences.
- N01 — repaired: §5.3 reads "the initial ring 𝟙 = O(Gest(Ani))" and §1.8 (iv) reads "If G is nontrivial and R is nonzero".

## Verified sound

| Statement | Instances tried | README side | Computed / source side | Result |
| --- | --- | --- | --- | --- |
| §1.8 definition of `B(G)`, `B^k(G)` | G trivial; G = ℤ/2; G = S₃ (k = 1 only); k = 1 against the E_1 case | `B^j(∗) = ∗`; `B(G)` realization of `[m] ↦ G^m`; `B^1(G) = B(G)` | HA Example 5.2.6.13: `Bar^(1)` is the realization, pointed by `G_0`; Example 5.2.6.14: the usual BG; Theorem 5.2.6.10 (3): k-fold bar inverse on k-connective pointed spaces | holds |
| §1.8 `ΩB(G) ≃ G`, `ΩB^{j+1}(G) ≃ B^j(G)` | j = 0, 1, 2 for G = ℤ/2; wrong model `ΩB^{j+1} ≃ B^{j+1}` | `π_j B^j(G) = G`, other groups trivial | Remark 5.2.6.12: cobar is `Ω^k`; Remark 5.2.6.17 with k = 1, k′ = j: `ΩB^{j+1}` j-connective; proof of 5.2.6.15 with a = 1, b = j; `π_i(ΩX) = π_{i+1}(X)` excludes the wrong model | holds |
| §1.8 κ-smallness | G = ℤ, κ = ℵ₁; G = ℤ, κ = ℵ₀; G = ℝ discrete, κ = ℵ₁ | κ-small; excluded (κ uncountable); excluded (G countable) | HTT Corollary 5.4.1.5 (1) ⇒ (3), κ uncountable regular: homotopy sets ℤ or trivial, countable; `B(ℤ) = S¹` not a finite Kan complex; `π_1 = ℝ` of cardinality ≥ ℵ₁ | holds |
| §1.8 (ii), interchange in V | V = D(R); V = Ani; κ = ℵ₁, `ΩK = ℤ/2` | `lim_{ΩK}` commutes with κ-filtered colimits in V | `Map(c, −)`, c κ-compact, commutes with both sides; in Ani the interchange is EnhancedDerivedSheaves §E5:presentability.6 for every infinite regular κ; κ-compact objects generate (PresentableNCategories §0.1), so jointly conservative | holds |
| §1.8 (iv) | G = ℤ/2, R = ℚ; G = S₃, R = ℚ; G trivial; G = ℤ/2, R = 𝔽₂ | section `\|G\|⁻¹Σg`; `R[G]` not constant for G nontrivial; excluded cases | `ε(s(1)) = 1`; g ≠ 1 moves the basis element 1; for G trivial `R[G] = R` is constant, so "nontrivial" is needed; over 𝔽₂ invariants are spanned by 1 + g, augmentation 0 | holds |
| Headline: classifying anima (§5.5) | G = ℤ/2, R = ℚ, n = 0, 1; fibres of the diagonals | 0-proper, not n-affine; fibres `B^j(G)`, 0 ≤ j ≤ n + 1 | fibre of `Δ` of `B^{n+1}(G) → ∗` is `ΩB^{n+1}(G) ≃ B^n(G)` by §1.8; each `B^j(G)`, j ≥ 1, connected, pointed, κ-small as §1.8 requires of K | holds |

The rows for the statements the diff does not touch stand as in the previous review, of 0b329ad.

- Source locators checked against the text: 7, all those the diff adds. HA Theorem 5.2.6.10 (p. 873, HA line 33012), Remark 5.2.6.12 and Examples 5.2.6.13–5.2.6.14 (p. 874, HA lines 33037–33049), Theorem 5.2.6.15 with its proof and Remark 5.2.6.17 (p. 875, HA lines 33057–33086); HTT Corollary 5.4.1.5 (printed pp. 421–422, HTT lines 19908–19922). Printed pages read from the running heads. None of the seeded sample's sections is changed by the diff; the README flags no locator as unverified.
- Library declarations opened at the pins: none new; the pinned Tau Ceti and Mathlib have no classifying anima or Eilenberg–MacLane object of the ∞-category of spaces (the Tau Ceti files matching these names are topological), so the definition of §1.8 duplicates nothing.
- Cross-roadmap citations resolved: those of the changed sections, in the table below; no other roadmap, open or on main, defines classifying anima by bar constructions (AnalyticStacks names classifying anima of locally profinite groups in one example line and defines none).
- Automatic checks: all passed; none set aside.
- Elaboration: `lake env lean` on `TauCetiRoadmap/StefanichRings/Suggested.lean` exits 0 with no output. The file declares nothing, so the `#check @name` comparison and the one-tactic probe had nothing to test.
- Dependency check output: `depcheck: 34 roadmaps, 147 edges, 0 problem(s)`. No file changed outside the two folders, and none outside `TauCetiRoadmap/StefanichRings/README.md` since 0b329ad.
- Pull request text: title and description read against this head; nothing contradicted, and the supplier addition and the conflict with the open revision of EnhancedDerivedSheaves are stated.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.8 | PresentableNCategories §0.1 | yes (open head) | yes | generation under small colimits by κ-compact objects; `C^κ` closed under retracts |
| §1.8 | PresentableNCategories §1.3 | yes (open head) | yes | unchanged use: κ-small limits in `Pr^L_κ` |
| §1.8 | GeneralizedCohomology §2.11 | yes (main) | yes | unchanged use: pointwise Kan extension formulas |
| §1.8 | EnhancedDerivedSheaves §E5:abstract.5 | yes (main) | yes | unchanged use: *barrBeckLurie* |
| §1.8 | EnhancedDerivedSheaves §E5:presentability.6 | yes (main) | yes | now used for `Spaces` only, as stated there, for every infinite regular κ |
| §1.8 | EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes (main) | yes | `D(R)` and its tensor product |
| §5.3 | PresentableNCategories §7.4 | yes (open head) | yes | unchanged use, for (d): a 1-cell of `h₂^κ(Mod_V(1Pr))` has a right adjoint iff the underlying right adjoint preserves colimits and κ-compact objects and is strictly V-linear |
| §5.5 | PresentableNCategories §3.1 (Checks), Layer 0 (Examples) | yes (open head) | yes | unchanged; `B^j(G)` now from §1.8 of this roadmap |
| §5.5 | EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes (main) | yes | unchanged |
| Scope and ownership | AlgebraicTopology §§8.8c–8.8d | yes (main) | yes (compared, not consumed) | topological models; §1.8 defines the anima by bar constructions |

Overlap check: read PresentableNCategories (open), RationalAnalyticPrismatization (main), AnalyticStacks (main), EnhancedDerivedSheaves (main) and QuasicoherentSheavesOnPrestacks (open) in the previous review, whose owners stand since the diff changes no shared object; this round searched every open and main roadmap for the one object the diff adds, the classifying anima `B(G)` and `B^j(G)` with their loop anima: it is owned by §1.8 here and by no other roadmap. Two pull requests add an EnhancedDerivedSheaves §E5:abstract.6: the second to merge renumbers its addition and its citations (D01).

Source independence: changed passages only; 7 passages compared with 2 sources (HA §5.2.6, HTT §5.4.1), none shared. Largest share Gest, 67 of about 88 locators; the diff adds, removes or reorders no layer, so the comparison of contents stands as in the previous review: independent.

Research link: the roadmap states the algebra of Scholze–Stefanich Gestalten (Gest, lectures on joint work with Stefanich, 2026, Lectures VI–VIII), which RationalAnalyticPrismatization uses for transmutation; §6.2 identifies its classes with the two-level classes of Rodríguez Camargo's Cartier duality for gerbes of vector bundles (RC26a §2.5, 2025). Rests on the README and on Gest.

## Not verifiable

- none: every locator the diff adds was read in the cached texts of HA and HTT.

## Source issues

- none

## For the human reviewers

- Scope: the main source, Gest (67 of about 88 locators), is Scholze's unpublished lecture notes on joint work with Stefanich (author copy, February 2026, on the author's page). The README's other sources that take it up: RC26a (arXiv:2512.24967, §2.5).
