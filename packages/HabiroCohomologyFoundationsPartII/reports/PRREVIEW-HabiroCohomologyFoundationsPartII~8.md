# Review of HabiroCohomologyFoundationsPartII (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `88b1f7a`. The three changed lines (the SolidAnalyticRings row of the scope table and two supplier-contract paragraphs) replace SolidAnalyticRings' retired gap for the interchange of κ-filtered colimits with κ-small limits by a citation of EnhancedDerivedSheaves E5:presentability.6. That unit, SolidAnalyticRings §§4.1, 4.2 and 6.4, the RefinedTraceMethods and KU citations on the changed line, the dependency check, the elaboration and the description's account of this roadmap were all checked against this head. They agree, and no finding remains. Accepted with two small corrections, neither blocking: the independent-bounds law for light abelian groups is still carried as an inherited gap whose named owner is not a roadmap, and (untouched text) the From Mathlib and From Tau Ceti paragraphs describe older pins. One question of scope, the status of the main sources, is left to the human reviewers.

## C01 — The independent-bounds law for light abelian groups is still carried as an inherited gap, and the owner named for it is no roadmap

A reader of the scope table (line 467) and the supplier contracts (lines 520 and 531) learns that the bounded-below p-complete solid comparison of SolidAnalyticRings §6.4 rests, through its §4.2, on a statement that no roadmap, no Mathlib declaration and no Tau Ceti declaration makes. Line 467 places its ownership "in the continuation of VStackSheavesAndLisseCategories VS2.1", which a reader cannot find. Layer VS2 of that roadmap has units VS2.1–VS2.4, and VS2.1 treats condensed cohomology of compact Hausdorff spaces, the Breen–Deligne resolution and solidification, with no light condensed unit. Its Part II, Layers VS6–VS11, treats six operations and traces. The pinned Mathlib gives only `CountableAB4Star` and `IsGrothendieckAbelian` for light condensed modules (`Mathlib/Condensed/Light/AB.lean`), and neither pinned library states AB6. The gap was on main and this change keeps it, so it does not block.

The repair lies with the supplier. State the law as a new unit at the end of a supplier layer and cite that unit from SolidAnalyticRings §4.2; the three mentions here would then cite the same unit. The law: for countably many light condensed abelian groups, each with a directed family of subobjects, the colimit over independent choices of the product of the chosen subobjects is the product of the unions. The unit could go at the end of VStackSheavesAndLisseCategories Layer VS2, as SolidAnalyticRings' own contract proposes, or in SolidAnalyticRings Layer 1, which defines light solid abelian groups in §1.5. Until then, line 467 would say that the owner of the law is not yet a roadmap rather than name "the continuation".

## C02 — Untouched text: README, Exact supplier contracts, From Mathlib and From Tau Ceti (lines 491, 493 and 497) describe pins older than the pinned libraries

A reader who opens the cited files at the pin lands on other lines, and the From Tau Ceti sentence no longer holds there. At this head and at the merge base, `lake-manifest.json` pins Mathlib 9a422c5 and Tau Ceti f98bd9c; line 491 names Mathlib 1b1ccf4 and Tau Ceti 2fd255d. Of the twelve line numbers on line 493, only those of `Algebra.Etale` (205) and `Algebra.Smooth` (539) still give a declaration's first line. Six fall on a blank line or on other text: `NumberField.discr` is now at line 40 of `Discriminant/Defs.lean` (README: 36), and `map_dvd` is at line 30 of `Divisibility/Hom.lean` (README: 34, where `map_dvd_iff` now stands). `Commute.isUnit_mul_iff` is at line 76 (README: 74). Every named declaration still exists. Line 497 says that Tau Ceti has no Habiro carrier, but the pin has `TauCeti.IsHabiroComplete` and `TauCeti.habiroComplete`, the Habiro-complete objects of the derived category of R[X]-modules. Line 491's "those carriers are absent" also predates `TauCeti.SymmetricSpectrum`.

A separate pull request would name each declaration with its file alone, and drop the two hashes or say "at the pins of `lake-manifest.json`". On line 497 it would either name `TauCeti.habiroComplete` or say that this roadmap takes Habiro-complete objects from HabiroCohomologyFoundations §0.1. The docstring of `Suggested.lean` is unaffected: enhanced q-Hodge pairs and spherical lifts are still absent at the pin.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| Lines 467, 531: §6.4's passage to arbitrary coproducts uses E5:presentability.6 through §4.1 | κ = ω₁, J = countable subsets of uncountable I, K = nerve of the tower ℕ; then κ = ω | ω₁: π₀ colim_S (⊕_S S)^∧_p = null families in ℤ_p^I = π₀ (⊕_I S)^∧_p. ω: only ⊕_I ℤ_p; (pⁿ)ₙ missing. | The use needs κ = ω₁ and countable K; the cited unit covers it. |
| E5:presentability.6, spaces: degenerate and negative cases | K = ∅; J a point; κ = ω, J = ℕ, K discrete ℕ, F(n,k) = ∗ iff k < n, else ∅ | K = ∅: both terminal (J nonempty). J a point: both lim_K F. Negative: colim_n ∏_k F = ∅, ∏_k colim_n F = ∗. | Holds as cited; the bound on K is needed. |
| E5:presentability.6, spectra | κ = ω, J = ℕ, K discrete ℕ, F(n,k) = S for k < n, else 0 | π₀: ⊕_ℕ ℤ against ∏_ℕ ℤ. At κ = ω₁ this K is allowed and ℕ is not ω₁-filtered. | The spectral case needs the same bound; the unit's own Check agrees. |
| Line 531: §6.4 carries gap:light-countable-ab6 through §4.2 | B_j = ℚ, B_(j,α) = (1/α!)ℤ | (1/(j+1)!)_j lies in the stage α_j = j+1; for constant α, 1/(j+1)! ∉ (1/α!)ℤ once j ≥ α. | Independent bounds are needed; §6.4 needs §4.2, §4.2 needs the gap. Accurate. |
| Line 520: the condition of KU Theorem 2.11(d) is kept; nuclear descent is KU Theorems 2.19–2.20 | KU line 670 (printed pp. 16–17); KU lines 916, 935 (p. 22) | 2.11(d): P⊗C compact for compact P, C gives Hom_R(P,R)⊗_R M ≃ Hom_R(P,M) for nuclear M. 2.19: Čech descent; 2.20: variant. | The locators support the clause as written. |
| Line 520: RefinedTraceMethods §§6.2–6.7 import; EnhancedDerivedSheaves E5:presentability.4 | The supplier's headings; the "Provide" list of E5:presentability.4 | Trace-class/nuclear 6.2, sites/evenness 6.3, descent 6.4, filtrations 6.5, circle 6.6, THH 6.7; *TraceClassData*, *IsTraceClass* provided. | Every imported item has its section. |
| §1.2 Check, line 136 (the unit of the changed contract) | p = 2, A₂ = e₂(S^∧₂) | π₀ = ℤ₂, π₁ = ℤ/2 (η); Hℤ₂ has π₁ = 0; SolidAnalyticRings §6.4 Check gives π₁A₂(∗) = ℤ/2. | Unaffected by the change; agrees with the supplier. |
| Lines 467, 520, 531: owner of the inherited gap (C01) | VStackSheavesAndLisseCategories Layer VS2 and Part II; `Mathlib/Condensed/Light/AB.lean` | VS2.1–VS2.4 have no light condensed unit; Part II: VS6–VS11; Mathlib: `CountableAB4Star`, `IsGrothendieckAbelian` only. | No owner states the law: C01. |
| Lines 491, 493, 497 (C02) | Manifest at the head and at the merge base; the twelve Mathlib files | Pins 9a422c5 / f98bd9c against README 1b1ccf4 / 2fd255d; 2 of 12 line numbers exact; `TauCeti.habiroComplete` exists. | Untouched text: C02. |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, SolidAnalyticRings row (line 467) | SolidAnalyticRings §§1–2, 6.4 | yes | yes | Import unchanged; §6.4's needs line lists §4.1 and §4.2 (SolidAnalyticRings line 603). |
| same row | EnhancedDerivedSheaves E5:presentability.6 | yes, added by this pull request (EnhancedDerivedSheaves README line 1826) | yes: Spaces and Sp, every infinite regular κ | Covers §4.1 at κ = ω₁ with countable K. |
| same row | VStackSheavesAndLisseCategories VS2.1, "the continuation" | VS2.1 yes; continuation no | no | Owner of the inherited gap; C01. |
| From RefinedTraceMethods, §§6.2–6.7 (line 520) | RefinedTraceMethods §§6.2–6.7 | yes | yes | Import unchanged. |
| same | EnhancedDerivedSheaves E5:presentability.4 | yes | yes: *TraceClassData*, *IsTraceClass* | Unchanged. |
| same | SolidAnalyticRings, gap:light-countable-ab6 | yes (§4.2's needs line) | a gap, not a statement | C01. |
| From SolidAnalyticRings (line 531) | SolidAnalyticRings §4.1 | yes | yes: its needs line cites E5:presentability.6 | — |
| same | SolidAnalyticRings §4.2 | yes | yes: its needs line carries the gap | C01. |
| same | EnhancedDerivedSheaves E5:presentability.6 | yes | yes | The parenthetical matches the unit's hypotheses. |

- Previous review of this folder (at fefa1f2): accepted with no finding, so nothing to account for. Merge-base README against this head: no layer, heading or item removed or retitled; only lines 467, 520 and 531 change.
- Source locators checked against the text: 3 on the changed line (KU Theorem 2.11(d), KU line 670; KU Theorems 2.19 and 2.20, KU lines 916 and 935). The seeded targets §§0.1–4.2 lie in untouched text that the change does not affect.
- Library declarations opened at the pin: 15 (the twelve From Mathlib names, `CountableAB4Star` and `IsGrothendieckAbelian` for light condensed modules, `TauCeti.habiroComplete`); neither pinned library states AB6.
- Cross-roadmap citations resolved: 9 at this head (table above); RefinedTraceMethods line 4148 names the same owner of the interchange.
- Dependency check: `depcheck: 30 roadmaps, 153 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: every check of this folder passes; the one inherited gap is C01. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no diagnostics. The file declares nothing and is unchanged, so no `#check` and no one-tactic probe applies.
- Pull request text: the description's paragraph on this roadmap matches the head: three inherited mentions of the retired interchange gap now cite EnhancedDerivedSheaves §E5:presentability.6, and gap:light-countable-ab6 is kept. The later head 840ca8d leaves this folder identical to bcc3230.
- Locator count: KU 73, QH 46, TC 10, Bu 5, GSWZ 4, HA 2, BS 2, BMS2 1 (143).

Overlap check: read HabiroCohomologyFoundations (on main, with its open revisions, none of which changes this roadmap), HabiroRings and RefinedTraceMethods. None of them states the κ-filtered/κ-small interchange, whose owner is EnhancedDerivedSheaves E5:presentability.6. The open InfinityCategoryTheory pull request #2270 plans the spaces case in its PresheavesAndCompletions §6.2.2, a matter for those reviews, not this roadmap's.

Source independence: 3 passages compared with 1 source (changed passages only: lines 467, 520 and 531 against KU Theorems 2.11(d), 2.19–2.20, and against the wording of EnhancedDerivedSheaves E5:presentability.6 and SolidAnalyticRings §§4.1–4.2), none shared beyond forced terms; largest share KU, 73 of 143 locators; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 1–4 make functorial, descend and compare the q-Hodge filtrations from TC⁻ over ku of Wagner (2025, KU) and Meyer–Wagner (2024, TC) with Wagner's algebraic q-Hodge pairs (2025, QH). Layer 4 realises the Habiro ring of a number field of Garoufalidis–Scholze–Wheeler–Zagier (2024) through THH over KU. Rests on the README summary and references.

## Not verifiable

- HTT Proposition 5.3.3.3, which EnhancedDerivedSheaves E5:presentability.6 cites, is not among this roadmap's sources and was not opened. It is the supplier's locator, not one of this roadmap's.

Automatic checks set aside as false positives: run by hand on this head, the check that nothing changes outside the roadmap folder fails on files in other roadmap folders. This pull request adds to or changes those folders, and each has a review of its own; the worker's run, which knows those folders, passed.

## Source issues

- none

## For the human reviewers

- **Scope.** The three most cited sources, KU, QH and TC (129 of 143 locators), are 2024–2025 arXiv preprints by Wagner and by Meyer–Wagner (arXiv:2510.06057v1, 2510.04782v2, 2410.23115v4). Whether they are refereed was not checked.
