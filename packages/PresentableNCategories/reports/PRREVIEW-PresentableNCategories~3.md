# Review of PresentableNCategories (pull request #5451 at 331e8ad)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 27 lines changed since `6da1302` and of the pull request's title and description. The small correction of the previous review is repaired: §6.1 now takes the tensor product of the homotopy category from the transport `C_⟨2⟩ → C` composed with an inverse of the Segal equivalence, on three Tau Ceti declarations that exist at the pin with the stated meaning. There are two small corrections, both in the description, and one format note carried over, none blocking. The questions left to the human reviewers are those of the previous review.

## C01 — The description says the Lean file states real-bodied definitions and theorems, while the file declares nothing

A reader of the description expects declarations to check and finds none. The sentence "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti; every target is in the README" stands two paragraphs below the correct one ("`Suggested.lean` states no theorem: no headline is statable at the pins"). At this head `TauCetiRoadmap/PresentableNCategories/Suggested.lean` holds a module docstring and an empty namespace. The sentence would be right as "the Lean file declares nothing, its docstring naming the carrier each headline lacks; every target is in the README".

## C02 — The description's validation line counts no path changed outside the folder, while the pull request changes EnhancedDerivedSheaves

The validation line of the description, which reports that the diff outside the roadmap folder "has 0 path(s)", reads as a contradiction of the paragraph on supplier additions above it: against the base the pull request changes `TauCetiRoadmap/EnhancedDerivedSheaves/README.md` (60 lines: §E0.9, §E5:presentability.7–.8, one sentence in Layer E0's Dependencies and one row of the supplier table, as that paragraph says). It would be right as "nothing changes outside the roadmap folder except the supplier additions to EnhancedDerivedSheaves".

## N01 — §5.4 indexes the inductive step of the change of cardinal one level low

Unchanged since the previous review. In §5.4 (lines 903–904) the functor `nPr_κ → nPr_λ` is defined "inductively `M ↦ nPr_λ ⊗_{nPr_κ} M`"; an object M with an action of `nPr_κ` lies in `(n+1)Pr_κ`. It would read correctly as "and `(n+1)Pr_κ → (n+1)Pr_λ` is `M ↦ nPr_λ ⊗_{nPr_κ} M`".

## Previous findings

- C01 — repaired: "the coCartesian transport `C_⟨2⟩ → C` from the fibre over `⟨2⟩` along the active map … composed in the homotopy category with an inverse of the Segal equivalence `C_⟨2⟩ → C × C`"; `SSet.CoCartesianTransport.piFunctor` is in *Needs:*.
- N01 — not repaired: §5.4 still reads "inductively `M ↦ nPr_λ ⊗_{nPr_κ} M`"; written again as N01 above.

The previous report had no finding (no R-numbered point) to account for.

## Verified sound

| statement | instances tried | values computed (one side / other side) | result | change |
| --- | --- | --- | --- | --- |
| §6.1 tensor product of hC (changed) | n = 0, 1, 2, 3 in `SSet.IsSegal`; C = `Ani` with × | `piFunctor`: `C_⟨n⟩ → ∏_{Fin n} C_⟨1⟩`; n = 0: target the point, fibre contractible; n = 1: an equivalence `C → C`; n = 2: source `C_⟨2⟩`, not `C × C`; `Ani`: `(X, Y) ↦ X × Y` | transport has source `C_⟨2⟩`; inverse exists in the homotopy category | none |
| §6.1 associator and symmetry "read on powers of C" (changed) | two factorizations of `⟨3⟩ → ⟨1⟩`; swap of `⟨2⟩` | both composites start at `C_⟨3⟩`, Segal map to `C³` at n = 3; swap: both transports `C_⟨2⟩ → C` over the same map | consistent with the tensor product's reading | none |
| §6.1 proof route, invertibility (changed) | `SSet.QCat.IsCategoricalEquivalence.isEquivalence_mapHomotopyCategory` | hypothesis `IsCategoricalEquivalence f` on `QCat` / conclusion `(mapHomotopyCategory f.hom).IsEquivalence`; `IsSegal.isCategoricalEquivalence_piFunctor` gives the hypothesis for every choice T | the three names compose as the route says | none |
| §6.4 through §E5:presentability.8 (supplier text changed) | D stable presentable; C = `Spaces` | `FunL(Sp(C_∗), D) ≃ FunL(C, D)` is HA Corollary 1.4.4.5; C = `Spaces`: `FunL(Sp, D) ≃ D` | added clause true; statement used by §6.4 unchanged | none |
| §§1.1, 2.4 through §E0.9 (supplier proof route changed) | HA Proposition A.7.10, Remark A.7.11 | A.7.10: G fully faithful only / A.7.11: essential image stated, proof referred elsewhere | the new route describes HA correctly; statement unchanged | none |

The rows of the previous review for untouched statements stand as in the previous review, of `6da1302`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.1 | EnhancedDerivedSheaves §E5:abstract.1 | yes | yes | the ∞-operadic data; unchanged at this head |
| §6.4 | EnhancedDerivedSheaves §E5:presentability.8 | yes (added) | yes | *spectraModules_equiv_stable* unchanged; route now cites *stabilization_stable*, *omegaInfinity*, *adjointFunctorTheorem*, all defined there |
| §§1.1, 2.1, 2.2, 2.4 | EnhancedDerivedSheaves §E0.9 | yes (added) | yes | statement unchanged; proof route and list lines changed only |

Overlap check: read EnhancedDerivedSheaves (on main and at this head), RationalAnalyticPrismatization and AnalyticStacks, as in the previous review; the change adds no object. Shared objects and owners are unchanged: `Pr^L_κ`, Gabriel–Ulmer duality, `A ↦ Mod_A(C)`, the tower and `StRing` are RationalAnalyticPrismatization §0.1 for its κ and this roadmap's for every regular κ; ambidexterity is RationalAnalyticPrismatization §0.4 for (∞, 3)-categories and §8.2 here for objects of `nPr`; the symmetric monoidal homotopy category is EnhancedDerivedSheaves §E5:abstract.4 in the stable case and §6.1 here in general. No open pull request drops an id this roadmap cites, none changes this roadmap, and main holds no second copy of it.

- Source locators checked this round: 5 (HA Remark 2.1.2.20, Remark 4.1.1.12, Proposition A.7.10, Remark A.7.11, Corollary 1.4.4.5), all as cited; `HA line 6836`, `HA line 17497`, `HA line 55234`, `HA line 5922`.
- Library declarations opened at the Tau Ceti pin: `SSet.CoCartesianTransport.piFunctor` (`AlgebraicTopology/Quasicategory/CoCartesian/Basic.lean`), `SSet.IsSegal` and `SSet.IsSegal.isCategoricalEquivalence_piFunctor`, `SSet.SymmetricMonoidal` with its field `isSegal` (`AlgebraicTopology/Quasicategory/SymmetricMonoidal.lean`), `SSet.QCat.IsCategoricalEquivalence.isEquivalence_mapHomotopyCategory` (`AlgebraicTopology/Quasicategory/CategoricalEquivalence.lean`). A probe file with `#check @` on the four names elaborated with exit 0 and the types quoted in the table.
- Cross-roadmap citations resolved: the three rows above; the names the changed supplier text adds to its *Needs:* line were found in EnhancedDerivedSheaves at this head.
- The seeded sample falls in no changed passage (the diff touches §6.1 and the list of Tau Ceti declarations only).
- Automatic checks: all passed at this head, and a re-run passed. Dependency check output: `depcheck: 34 roadmaps, 147 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/PresentableNCategories/Suggested.lean` exits 0 with no output. The file declares nothing, so there is no one-tactic probe.
- Pull request text: title and description read against the head and the change against the base; the supplier-additions paragraph matches the diff of EnhancedDerivedSheaves (three sections, one Dependencies sentence, one table row); the two sentences that do not match are C01 and C02. No other file changes outside the two folders.

Source independence: changed passages only; 2 passages (the tensor-product sentence of §6.1 and its proof-route sentence) compared with 1 source (HA Remarks 2.1.2.20 and 4.1.1.12), none shared; largest share Gest, 53 of 172 locators, as in the previous review; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 0–5 are the fixed-κ foundations of Scholze–Stefanich's Stefanich rings and Gestalten (Gest, 2026) and of Aoki's presentable n-categories (Aok25, 2025); Layer 9 proves Aoki's Theorems A and B, refuting Stefanich's limit conjecture (Ste20, 2020). Rests on the README's Summary and on Gest and Aok25 as read.

## Not verifiable

- none: every locator of the changed passages was read in its cached text.

## Source issues

- none

## For the human reviewers

- Ownership: RationalAnalyticPrismatization §§0.1, 0.4 (on main) state `Pr^L_κ`, Gabriel–Ulmer duality, `A ↦ Mod_A(C)`, the tower, `StRing` and ambidexterity for its κ; this roadmap owns them for every regular κ (README, Scope and ownership) and neither cites the other as supplier.
- Ownership: PresentableInfinityCategories §§5.3–5.5, 5.8, 6.7.1 and AccessibleInfinityCategories §§3.1.3–3.1.4, 8.4 (open pull request #2270, another author) plan `Pr^L_κ`, its duality and compactness in `Cat∞` on other carriers (README, Scope and ownership).
- Dependency: the description's `depends-on` and `merge-order` blocks hold this pull request behind #2270, named AccessibleInfinityCategories in one block and CartesianFibrations in the other; the README says "AccessibleInfinityCategories is not a supplier" (line 1496).
- Scope: the main sources Gest (lecture notes, 2026), Aok25, Ste20 and Ara26 (arXiv) are not refereed as cited; HTT is published, HA is Lurie's book manuscript.
- Scope: §§9.3–9.4 replace the ordinal λ + λ of Aok25's proof of Proposition 4.16 by the roadmap's own ordinal; the steps recompute, and no published source states this repair.
