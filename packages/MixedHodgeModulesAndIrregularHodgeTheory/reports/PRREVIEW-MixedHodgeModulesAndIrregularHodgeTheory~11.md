# Review of MixedHodgeModulesAndIrregularHodgeTheory (pull request #6898 at 5bc8f57)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `ff443dc`: one sentence of 1.6, the adjunction between `Rf_!` and `f^!`, rewritten as the previous review's C01 asked. The new sentence is true in both of its cases (recomputed below on three maps) and its supplier citations hold; the pull request's title and description agree with this head for this folder. No finding. Two small corrections and one format note are carried from the previous review, all on untouched text and none blocking; nothing is left for a human to decide.

## C01 — Untouched text: five supplier gaps inherited from `main` are still declared (1.5 and 5.1, 3.1, 4.2, 10.5, 10.7, and the supplier contracts)

They are `gap:regular-holonomic-stability`, `gap:rational-complex-local-system-dictionary`, `gap:holonomic-specializability`, `gap:normal-semigroup-cohen-macaulay` and `gap:toric-rounded-vanishing`. In a separate change, state each in its supplier as a new section at the end of the layer the gap names (SpringerResolutionAndCharacteristicCycles Layer H for the two holonomic ones, ComplexComparisonPartII Layer C6, GroebnerGeometry's layer of §G2, AnalyticToricGeometryPartII Layer 0) and cite that section; a statement special to this roadmap would be stated here instead. This does not block.

## C02 — Untouched text: 1.1 of `README.md` relies on StratifiedSpacesAndTameTopology §§7.2–7.3, which is not a roadmap

It is cited in 1.1 (line 75), the Layer 1 Dependencies (line 190), Scope and ownership (line 1143) and the supplier contracts (line 1213). No roadmap of that name is on `main`, in the merge order or in an open pull request, so the Whitney stratifications with Nash strata that 1.1 takes from it have no supplier. In a separate change, cite an owner on `main`, or state that input in 1.1 with a locator.

## N01 — Untouched text: 23 lines of `README.md` give source locators as line numbers of a text extraction

For example "Sai90 lines 3249–3251" in Conventions (line 58), "FSY lines 2773–2779" (line 216) and "AS lines 569–573" (line 1055). A reader holding the published text cannot resolve them, and each has its theorem, equation or printed page beside it. Delete the "<key> lines N" parts.

## Previous findings

The previous review (of `ff443dc`) had no finding; its corrections and note:

- C01 (adjunction sentence of 1.6: categories and cases unstated) — repaired: "whenever `f` is proper or `X` and `Y` are paracompact and locally contractible: for `F` in `D^b_c(X, Λ)^an` and `G` in `D^b_c(Y, Λ)^an` there is an isomorphism `Hom(Rf_! F, G) ≅ Hom(F, f^! G)`, natural in `F` and `G`". The repair introduced no new problem.
- C02 (five inherited supplier gaps) — not repaired: untouched; carried as C01.
- C03 (StratifiedSpacesAndTameTopology is not a roadmap) — not repaired: untouched; carried as C02.
- N01 (extraction line numbers as locators) — not repaired: untouched, 23 lines; carried as N01.

## Verified sound

| Statement | Instances tried | Values on one side | Values on the other side | Result / change |
|---|---|---|---|---|
| 1.6 adjunction, proper case (line 151) | `i : {0} → ℂ`, `F = Λ`, `G = Λ_ℂ` | `Hom(i_*Λ, Λ_ℂ[k]) = H^k_{{0}}(ℂ, Λ) = Λ` at `k = 2`, else `0` | `i^!G = D i^* D Λ_ℂ = D(Λ[2]) = Λ[−2]`; `Hom(Λ, Λ[k−2]) = Λ` at `k = 2` | Agree |
| 1.6 adjunction, paracompact case, `f` not proper | `a : ℂ → pt`, `F = Λ_ℂ`, `G = Λ` | `RΓ_c(ℂ, Λ) = Λ[−2]`; `Hom(Λ[−2], Λ[k]) = Λ` at `k = −2` | `a^!Λ = ω_ℂ = Λ_ℂ[2]`; `H^{k+2}(ℂ, Λ) = Λ` at `k = −2` | Agree |
| 1.6 adjunction, open immersion | `j : Δ ∖ {0} → Δ`, `F = Λ`, `G = Λ_Δ` | `Hom(j_!Λ, Λ_Δ) = Hom(Λ, j^*Λ_Δ) = Λ` | `j^!G = D j^* D Λ_Δ = D(Λ[2]) = Λ`; `Hom(Λ, Λ) = Λ` | Agree; `f^! = f^*` for open `j` |
| 1.6 adjunction from the stated ingredients, `f` proper | `F`, `G` constructible | `Hom(F, RHom(f^*D_Y G, a_X^!Λ)) = Hom(RΓ_c(X, F ⊗ f^*D_Y G), Λ)` | `RΓ_c(X, −) = RΓ_c(Y, Rf_* −)`, projection formula: `Hom(Rf_*F ⊗ D_Y G, a_Y^!Λ) = Hom(Rf_*F, D_Y D_Y G)` | Holds by biduality on `G`; no paracompactness used |
| 1.6 "left side taken in the derived category of sheaves on `Y`" | `j : Δ ∖ ({0} ∪ {1/n}) → Δ` (the section's third Check) | `Rj_*Λ` has infinite-dimensional `H¹` at `0`: direct images can leave `D^b_c` | `f^! G = D_X f^* D_Y G` uses only constructible `G` | The clause is needed and true |

The rows of the previous review for untouched statements stand as in that review, of `ff443dc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | EnhancedDerivedSheaves §§0.1–0.4, E1.4 | yes, on `main` | yes: derived categories of module sheaves, replacements, tensor, internal Hom, pullback, pushforward | |
| 1.6 | ComplexComparisonPartII §C-1.1 | yes, on `main` | yes: analytic local models and scheme analytification | |
| 1.6 | ComplexComparisonPartII §C6.1 | yes, on `main` | yes: `RΓ_c` by c-soft resolutions with no paracompactness; `Rf_!` for locally proper separated maps between paracompact, locally contractible spaces | the new sentence's second case is exactly this domain |
| 1.6 | Tau Ceti `TauCeti.ComplexAnalyticSpace` | yes, `TauCeti/Geometry/ComplexAnalyticSpace/Basic.lean` at the pin | yes | |

- Source locators checked against the text: 1. BBDJS15 §2.6, p. 17 (BBDJS15 lines 723–762): difference (a), that `Rf_*`, `Rf_!` need not preserve analytic constructibility without an assumption such as properness, supports the new clause on the left side. Seeded sample: 1.6 lies in the change and was checked; the other sampled targets lie in untouched text.
- Cross-roadmap citations resolved: the 4 rows above, and the consumer's citations of this roadmap at this head (DonaldsonThomasTheoryDictionary cites §§1.2–1.4, §1.6 for Layer 3 and §1.7 for 4.5 and 11.3), which match the consumer line 1108.
- Pull request text: the title and the paragraph on this folder (two new sections 1.6 and 1.7; entries in Layer 1 dependencies, supplier contracts, references and downstream consumers; nothing else in the folder changed; no path changed outside the four named folders) agree with the diff against the base: 2 headings added, 0 removed, 0 Lean declarations changed, 10 layers kept.
- Automatic checks: all passed; five inherited gaps (C01). Dependency check output: `depcheck: 45 roadmaps, 162 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MixedHodgeModulesAndIrregularHodgeTheory/Suggested.lean`: one warning (`declaration uses sorry`), no error; the file is unchanged since the merge base.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, LefschetzPencilsAndVanishingCycles, EtaleDualityAndPerverseSheaves; nothing shared. The other open pull request that changes this folder, the marking of core roadmaps, merges cleanly with this one.

Source independence: changed passages only. 1 passage (the adjunction sentence of 1.6) compared with 1 source (BBDJS15 §2.6), none shared; largest share of the README's locators FSY; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Saito's theorems on Hodge modules (1988, 1990), Esnault–Sabbah–Yu's `E₁`-degeneration (2017) and Fresán–Sabbah–Yu's Kloosterman results; the added 1.6 is the setting in which Brav–Bussi–Dupont–Joyce–Szendrői (2015, §2.6) build perverse sheaves of vanishing cycles. Rests on the README's summary and BBDJS15 §2.6 as read.

Scope: mainstream mathematics — the added sections state results of Brav–Bussi–Dupont–Joyce–Szendrői, J. Singul. 11 (2015) (venue from its DOI, 10.5427/jsing.2015.11e; text read from arXiv:1211.3259v4) and Verdier, Astérisque 36–37 (1976), pp. 101–151 (title page read on Numdam); no author is the pull request's; the sections serve DonaldsonThomasTheoryDictionary.

## Not verifiable

- The journal pagination of BBDJS15 (J. Singul. 11, 85–151): only the arXiv version was read; the README says it uses the arXiv pagination.

## Source issues

- none

## For the human reviewers

- none
