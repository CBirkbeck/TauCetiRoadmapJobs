# Review of DGAndStableInfinityCategories (pull request #7173 at c1990d8)
**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review, and the full re-review found no false statement, no unowned input and no supplier defect. There is one small correction (a step of the Barr–Beck–Lurie argument in §5.3 that names only half of its justification) and one format note, neither blocking. Two things are left to the human reviewers: the two steps of §4.4 that the roadmap itself marks as having no source, and the fact that the comparison theorem's only source is an unpublished preprint.

## C01 — In §5.3, item 2, "`G` preserves limits, hence has a left adjoint" names only half of the adjoint functor theorem

An implementer who follows the third bullet (line 704) has to prove more than it says. Between presentable ∞-categories a functor is a right adjoint when it preserves small limits and is accessible; preservation of limits alone does not give the adjoint. The bullet follows Cohn's own wording in the proof of Theorem 5.1, step (2) (Cohn line 1218), which has the same omission. Presentability of the source and target is the first bullet, so only accessibility of `G` is missing: name it as an input of the step, with the reason it holds for the forgetful functor from `Perf(Hk)^cell`-module categories.

## N01 — §4.4 needs §5.1 only for one sentence, which makes Layer 4 depend on Layer 5

The `*Needs:*` line of §4.4 lists §5.1 because item 2 ends with "is presentable, being equivalent to `Hmo_∞` (§§4.3, 5.1)". That sentence is used only by the first bullet of §5.3, item 2. Moving it there would let Layer 4 be built before Layer 5, as the guide to the layers says. No cycle arises as it stands.

## Deferred findings

- D01 — stands

## Earlier findings

- R01 — repaired: "`⊗ : Pr^L_ω × Pr^L_ω → Pr^L_ω` preserves small colimits separately in each variable (PresentableNCategories §2.2 at `κ = ω`; HA Lemma 5.3.2.11 (1), (2) and (4), pp. 901–902)" and "(PresentableNCategories §6.4 at `κ = ω`; HA Proposition 4.8.2.18, p. 722)" (§3.2, items 1 and 2). The `*Needs:*` line, the contract and Scope and ownership ("the symmetric monoidal structure transported from `Pr^L_{st,ω}`") follow; only closure under colimits, the transport and `Perf(k)` remain targets here.
- R02 — repaired: "both are presentable, as underlying ∞-categories of combinatorial model categories (DerivedInfinityCategories §3.6.1; HA Proposition 1.3.4.22, p. 118)" (§5.1), and "The criterion follows from the Barr–Beck–Lurie theorem (EnhancedDerivedSheaves §E5:abstract.5): … `θ` is restriction along the map of monads `G'F' → GF`" (§5.3). Both sections are on the `*Needs:*` lines and in the contracts, and the sentence of Scope and ownership is corrected.
- C01–C06, N01 — applied: Convention 6 now gives a dg functor (the inclusion of `k` into the full dg subcategory on `k` and `k²`); §4.3 says why spectral modules over an `Hk`-category are `Hk`-linear; presentability of `Cat^perf_∞` is proved inside Layer 3; HA Proposition 4.8.1.15 is attached to `Pr^L`; `projectiveModelStructure_monoidal` states both trivial cases; §6.2 cites RefinedTraceMethods §4.9; the reference list carries only cited locators.
- The question on the Yoneda step of §4.4, item 2 — answered in the text: the README now says the step needs the Yoneda embeddings to preserve finite colimits and tensors, and that it states this application without a source.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 projective structure (sample, headline, Lean) | `k = ℤ/4`, `d = 2`; `k = 0` | a null-homotopy gives `2h + 2h' ∈ {0, 2} ≠ 1`; zero ring: trivial structure; HA 7.1.2.8 at p. 1209 | holds | none |
| 1.2 monoidal properties (headline, Lean) | `(ℤ →2 ℤ) ⊗ ℤ/2`; Lean hypothesis `W f ∨ W g` | source `ℤ/2 →0 ℤ/2`, cohomology in two degrees; both trivial cases now in Lean; HA 7.1.2.11 p. 1212, 7.1.4.3 p. 1220 | holds | none |
| Convention 6, Morita example | `k → {k, k²}`; `M₂(k) → k`; `k → M₂(k)` | `k² = k ⊕ k` in `pretr`; `e₁₂ = [e₁₁, e₁₂] ↦ 0` so `1 ↦ 0`; restriction is `V ↦ V²`, rank 2 at a prime | holds for `k ≠ 0` | none |
| 1.4 pretriangulated (Lean) | one-object `k`; additive `A`; empty `C` | `End = k ≠ 0` against a zero object; `H^{−1} Hom(X, Y) = 0` against `End(X)`; no object represents the empty complex | holds | none |
| 1.5 Morita structure (headline, Lean) | `k = ℚ × ℚ`; `∅` | Euler characteristic `(1, 0)` against equal coordinates; `∅` not Morita fibrant | holds; Tabuada Théorème 5.1, Lemmes 5.1–5.2 located | none |
| 2.1 right Quillen (sample) | HA 1.3.1.19–1.3.1.20, Remarks 1.3.1.11–12 | p. 86 and p. 83; DerivedInfinityCategories §1.1.3 states full faithfulness | holds | none |
| 2.2 stability (sample, headline, Lean) | one-object `k`; Faonte 4.3.1, 3.3.2, 4.1.3 | no zero vertex for `k ≠ 0`; theorem is for the big nerve, Proposition 3.3.2 compares | holds | none |
| 2.3 detection (sample, Lean) | `k → k ⊕ kε`, `ε` in degree `+1` | nerves isomorphic; `H¹`: `0` against `k` | holds | none |
| 3.1 small stable categories | even-dimensional subcategory | `dim H(cone) = dim H(X) + dim H(Y) − 2 rank`; `k ⊕ k` splits outside it | holds; BGT 5.10, 5.11 read | none |
| 3.2 monoidal structure (sample) | `ℤ[i]`, conjugation; closure under colimits | `(2 + i) ≠ (2 − i)`; `Sp ⊗ colim Cᵢ ≃ colim Cᵢ`; HA 5.3.2.9 (1)–(2), 5.3.2.11 (1)–(4), 4.8.2.18, 4.2.3.7 (1) read | holds; tensor product cited | none |
| 4.2 spectral Morita theory (sample) | BGT 2.2, 2.4, 4.21–4.23; BGT2 4.1, 4.4, 4.6 | fully faithful accessible right adjoint on `N((Cat_S)^c)[W⁻¹]`; 4.1 (1) functorial, same objects | holds | none |
| 4.3 Tabuada comparison (sample) | Tabuada AGT 1.1, 3.13, 4.45, 4.46, 5.1, 6.1, 6.2, 7.25, 8.1; module step | all located; `Hk` acts through units, composition bilinear, so the two actions on `A(a, b) ∧ M(b)` agree | holds | none |
| 4.4 `Perf(Hk)`-modules | Cohn 2.30–2.33, 3.20, 3.21, 4.3, 4.4; localization lemma | Notation 3.20 restricts morphisms; lemma true for natural weak equivalences; two steps marked unsourced | holds as flagged | human |
| 5.1 `Hqe_∞`, `Hmo_∞` (sample) | Toën 4.2, 4.8, 6.1, 7.1, 7.2; HA 1.3.4.22 p. 118 | located; presentability from DerivedInfinityCategories §3.6.1 | holds | none |
| 5.2 Morita invariance (sample) | BGT 5.11; HA 1.2.4.6 p. 69 | equivalence tested on homotopy categories | holds | none |
| 5.3 comparison (sample, headline) | Cohn 5.1–5.7; HA 4.7.3.16 (1)–(5), p. 689; `k[x]/x²` | five hypotheses match; `End` in `h Perf(k)` is `∏ M_{nᵢ}(k)` against `k[x]/x²` | holds | C01 |
| 6.1 Drinfeld and Verdier (sample, headline) | `B = C`; non-flat `Hom = ℤ/2` over `ℤ` | both sides zero; naive bar complex misses `Tor₁ = ℤ/2`, so flatness (or replacement) is needed and stated | holds | none |
| 6.2 exact sequences | Keller 4.11 (ii); BGT 5.12, 5.13; RefinedTraceMethods §4.9 | three conditions agree | holds | none |
| 6.3 `Ind` and compact objects (sample) | Keller 4.11 (iii) | `D(C)` as Verdier quotient of `D(B)` | holds | none |
| 7.1–7.3 (sample) | `⊕_ℕ k`; `K^b(proj R)`; `k[x]/x²`, `R →x R` | not compact; idempotent complete; `H⁰ = k` not perfect | holds | none |

Downstream use: comparison `Hmo_∞ ≃ Cat^perf_k` (headline; Cohn Corollary 5.5), 9 clauses: small dg categories → `TauCeti.DGCategory` with `CategoryTheory.EnrichedCat.category`; Morita equivalences → `IsMoritaEquivalence`, DGAInfinity §6.3; relative localization → GeneralizedCohomology §2.11; `Cat^perf_∞` → §3.1 with StableInfinityCategories §§6.1.4, 6.2.3–6.2.4; its tensor product → §3.2 with PresentableNCategories §§2.2, 6.4; `Perf(k)` as commutative algebra → §3.2 item 4; `Mod_A` → EnhancedDerivedSheaves §E5:abstract.2; presentability of `Hmo_∞` → DerivedInfinityCategories §3.6.1; Barr–Beck–Lurie → EnhancedDerivedSheaves §E5:abstract.5. Not statable at the pins, as the docstring says.

Downstream use: `N_dg(C)` stable with `H⁰(C) ≃ h N_dg(C)` triangulated (§2.2), 6 clauses: `TauCeti.DGCategory`; `IsPretriangulated`; `TauCeti.dgNerve`; `SSet.IsStable`; triangulated `H⁰(C)` → §1.4 item 4; triangulated `h N_dg(C)` → StableInfinityCategories §1.7.1. Stability is `isStable_dgNerve`; the triangulated clause is named in the docstring as not statable.

Downstream use: detection of quasi-equivalences (§2.3), 5 clauses, all pinned declarations; stated as `isQuasiEquivalence_iff_mapDGNerve`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | DerivedInfinityCategories §1.1.3 | yes (open) | yes | fully faithful nerve of a quasi-isomorphism on Hom complexes |
| 5.1 | DerivedInfinityCategories §3.6.1 | yes (open) | yes | HA Proposition 1.3.4.22 |
| 2.2, 6.1, 7.3 | StableInfinityCategories §1.7.1 | yes (open) | yes | HA Theorem 1.1.2.14 |
| 3.1, 7.2 | StableInfinityCategories §6.1.4 | yes (open) | yes | HA Lemma 1.2.4.6 |
| 3.1 | StableInfinityCategories §§6.2.3–6.2.4 | yes (open) | yes | limits and filtered colimits of `Cat∞^Ex` |
| 3.1 | PresentableNCategories §1.2 | yes (open) | yes | `Pr^L_κ ≃ Rex_κ` for every regular κ |
| 3.2 | PresentableNCategories §2.1 | yes (open) | yes | `Pr^L_κ` compactly generated, presentable |
| 3.2 | PresentableNCategories §2.2 | yes (open) | yes | HA Lemma 5.3.2.11 (1)–(4) |
| 3.2 | PresentableNCategories §6.4 | yes (open) | yes | `Mod_{Sp}(Pr^L_κ)` is `Pr^L_{κ,st}`, unit `Sp` |
| 5.3 | EnhancedDerivedSheaves §E5:abstract.5 | yes | yes | Barr–Beck–Lurie with G-split realizations |
| 3.2, 5.3 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | module objects |
| 6.2 | RefinedTraceMethods §4.9 | yes | yes | exact sequences of `Cat^perf_∞`, with `Idem(B/A)` |
| Conv. 2, 2.2 | EnhancedDerivedSheaves §E0.6 | yes | yes | stability and signs for complexes |
| 2.3, 3.1 | EnhancedDerivedSheaves §E0.4 | yes | yes | exactness |
| Conv. 7, 9, 3.1, 3.2 | EnhancedDerivedSheaves §§E1.3, E5:abstract.4 | yes | yes | `D∞(k)`, `Idem`, monoidal structure |
| 3.1, 3.2, 6.2, 6.3, 7.1 | EnhancedDerivedSheaves §§E5:presentability.1–3 | yes | yes | compact objects, `Ind`, `PrL`, `Ind` of a quotient |
| 4.2 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | monoidal localization |
| 4.1, 7.1 | EnhancedDerivedSheaves §E5:spectra-comparison | yes | yes | `D∞(k) ≃ Mod_{Hk}` |
| Conv. 7, 2.1, 2.3, 3.1, 4.2, 4.3, 4.4, 5.1, 6.1 | GeneralizedCohomology §2.11 | yes | yes | relative localization, Joyal structure, stable quotient, `Ind_κ` |
| 4.1, 4.2 | GeneralizedCohomology §§2.2–2.4, 2.7 | yes | yes | symmetric spectra, stable structure, module structures, `HA` |
| Conv. 4, 6, 1.4, 1.5, 4.3, 5.1, 7.1 | DGAInfinity §§5.1, 5.4, 5.5, 6.3, 6.5 | yes | yes | `D(C)`, `pretr`, `Perf`, Morita equivalences, Morita bicategory |
| 6.1 | DGAInfinity §§7.1–7.2 | yes | yes | quotient, Drinfeld's comparison under flatness |
| 1.1, 1.2, 1.3, 1.5, 4.1, 4.2, 4.3 | ModelCategories §§2.2, 4.1.4 | yes | yes | Quillen equivalences, recognition theorem |
| 7.3 | GeneralAlgebraicKTheoryPartII §3.1 | yes | yes | t-structures, hearts, boundedness |

Overlap check: read LocalizationOfDGCategories, DerivedInfinityCategories, EnrichedHomotopyTheory, RealizationAndSimpleMindedCollections, MonoidalModelCategories, PresentableNCategories, StableInfinityCategories (open) and EnhancedDerivedSheaves, DGAInfinity, ModelCategories, RefinedTraceMethods (main). Projective structure, Tabuada's structure, Toën's `Hqe`: shared with LocalizationOfDGCategories, owner this roadmap (D01; its head still does not cite this roadmap). Tensor product on `Pr^L_ω` and its stable part: PresentableNCategories, cited. Presentability of underlying ∞-categories: DerivedInfinityCategories, cited. Exact sequences of `Cat^perf_∞`: RefinedTraceMethods, cited. Dwyer–Kan structure on enriched categories in general: EnrichedHomotopyTheory, which says the structure on spectral categories is not its target. Nothing else shared.

Dependency check: `depcheck: 52 roadmaps, 181 edges, 0 problem(s)`.

Section check: 13 lines `UNRESOLVED: … no roadmap has that name`, for StableInfinityCategories §§1.7.1, 6.1.4, 6.2.3, 6.2.4, DerivedInfinityCategories §§1.1.3, 3.6.1 and PresentableNCategories §§1.2, 2.1, 2.2, 6.4; no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. See the checks set aside below.

- Source locators checked against the text this round: HA 29 (statement and printed page, six statements read in full), Cohn 32 located (§5 read in full, 2.30–2.33, 3.20–3.21, 3.24–3.25, 4.3–4.4 read), BGT 11 (4.21–4.25, 5.9–5.14 read), BGT2 3, Tabuada AGT 9, *Invariants additifs* 4, Keller 3 (4.11 read), Drinfeld 4, Faonte 3, Toën 5, Shipley 5, Schwede–Shipley 1.
- Library declarations checked at the pins: every backticked Mathlib and Tau Ceti name of the README resolves (50 by elaboration, 10 in the source of modules the probe did not import); `CochainComplex.modelCategoryInjective.instModelCategory` is the scoped instance of `TauCeti/Algebra/Homology/ModelCategory/KInjective/ModelStructure.lean`. No projective model structure on complexes, no pretriangulated or Morita predicate on dg categories, and no stability theorem for the dg nerve at the pins.
- Cross-roadmap citations resolved: the 24 rows above, against main and the heads of the pull requests of StableInfinityCategories, DerivedInfinityCategories and PresentableNCategories.
- Elaboration of `Suggested.lean`: ten `sorry` warnings and nothing else. The elaborated types of all declarations were compared with the README; no binder lost.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`, `simp_all`) closes none of the ten theorems; no padding.
- The pull request's title and description agree with the head: suppliers and sections, the declarations of `Suggested.lean`, the two unsourced steps of §4.4, the overlap with LocalizationOfDGCategories. No change outside the folder.

Source independence: 14 passages compared with 6 sources (Cohn §5 and Propositions 2.33, 3.21, 4.3; BGT 4.22–4.23, 5.13; Keller 4.11; HA 4.7.3.16, 5.3.2.11; BGT2 4.1), none shared beyond forced wording (closest: the two conditions of §6.2 against Keller, Theorem 4.11 (ii), Keller line 870, about eleven consecutive words with the notation changed). Largest share Cohn, about 40 of 160 source mentions. Contents compared with Cohn §§2–5: independent (Layers 2, 6 and 7 have no counterpart; Layer 3 precedes Layer 4, the reverse of Cohn's §§3–4; the order 1 → 4 → 5 is forced by the `*Needs:*` lines of §§4.3 and 5.3).

Research link: Layer 5 is Cohn's comparison (arXiv, 2013) of Tabuada's Morita homotopy theory of dg categories (2005) with `Perf(k)`-linear idempotent-complete stable ∞-categories, the setting of Blumberg–Gepner–Tabuada (2013, 2014) and of Toën's derived Morita theory (2007). Rests on the README's sources and on Cohn §5, read.

Scope: mainstream mathematics — Faonte (Theory Appl. Categ. 32, 2017) and Blumberg–Gepner–Tabuada (Geom. Topol. 17, 2013), journal references read on arXiv's listings; Toën (Inventiones, per its arXiv comment); Keller (ICM 2006 proceedings). Cohn's comparison is an arXiv-only preprint, counted together with these refereed sources for its notions.

## Not verifiable

- Hovey, *Model categories*, Theorem 2.3.11 (§1.1): no legal open copy; HA Proposition 7.1.2.8 supports the statement.
- Bondal–Kapranov: not read; cited without a locator, and Drinfeld §2.4 gives the definition.
- The printed numbering of Schwede–Shipley (paywalled): the arXiv version has the theorem as 3.1.
- Haugseng, Theorem 5.8 and Example 5.11: not read; cited only under "Not in this roadmap".
- Journal venues of Tabuada's four papers, Shipley, Drinfeld and BGT2: not confirmed at the publishers.
- §4.4, item 3 (pointwise-cofibrant module categories have the same localization): no source states it, as the README says; not checked beyond the reduction the README gives.

Automatic checks set aside as false positives: the check that every cited section resolves reports the ten sections of StableInfinityCategories, DerivedInfinityCategories and PresentableNCategories as belonging to no roadmap, because it looks only at the main branch; all three are new roadmaps in other authors' open pull requests, which the description names as dependencies, and each cited section exists at its head and states what is used (table above).

## Source issues

- **Gap** in Cohn at Theorem 5.1, proof, step (2), p. 32: the source derives the left adjoint of the forgetful functor from preservation of limits alone; it should also give accessibility, as the adjoint functor theorem for presentable ∞-categories requires; affects the proof.
- **Gap** in Cohn at Corollary 5.3, p. 33 (with Theorem 5.1, p. 32): the source combines Theorem 5.1, stated for pointwise-cofibrant module categories, with Proposition 4.3, stated for all of them; it should prove that the inclusion of the pointwise-cofibrant ones induces an equivalence of localizations; affects the proof.
- **Misprint** in Cohn at Theorem 5.1, proof, p. 32: the source cites the Barr–Beck–Lurie comparison criterion as HA 4.7.4.16; it should be Corollary 4.7.3.16 in the version of September 2017; affects nothing.
- **Misprint** in Cohn at the reference list, entry BGT1, p. 35: the source gives Geometry and Topology 14 (2010), 1165–1242; it should be Geom. Topol. 17 (2013), 733–838; affects nothing.

## For the human reviewers

- §4.4, items 2 and 3, each contain a step that the README says it states without a source (the Yoneda embeddings as morphisms of Cohn's Notation 3.20; pointwise-cofibrant replacement compatible with the action). The comparison theorem of §5.3 depends on both.
- The comparison theorem's only source is Cohn's preprint arXiv:1308.2587v2 (dated 12 Sep 2016 on its first page, no journal reference); the previous review recorded an arXiv administrators' note of text overlap with arXiv:1001.2282.
