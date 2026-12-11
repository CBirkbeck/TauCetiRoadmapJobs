# Review of HabiroCohomologyFoundationsPartII (pull request #5304 at 840ca8d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `88b1f7a`. The three changed lines (the SolidAnalyticRings row of the scope table and two supplier-contract paragraphs) replace SolidAnalyticRings' retired gap for the interchange of κ-filtered colimits with κ-small limits by a citation of EnhancedDerivedSheaves E5:presentability.6. That unit, SolidAnalyticRings §§4.1, 4.2 and 6.4 as they stand at this head, the RefinedTraceMethods and KU citations on the changed line, the dependency check, the elaboration and the description's sentence on this roadmap were checked again at this head; they agree, and no finding remains. Accepted with two small corrections and one format note, none blocking: the independent-bounds law for light abelian groups is still carried as an inherited gap whose named owner is not a roadmap, and (untouched text) the From Mathlib and From Tau Ceti paragraphs describe older pins. One question of scope, the status of the main sources, is left to the human reviewers.

## C01 — The independent-bounds law for light abelian groups is still carried as an inherited gap, and the owner named for it is no roadmap

A reader of the scope table (line 467) and the supplier contracts (lines 520 and 531) learns that the bounded-below p-complete solid comparison of SolidAnalyticRings §6.4 rests, through its §4.2, on a statement that no roadmap, no Mathlib declaration and no Tau Ceti declaration makes. Line 467 places its ownership "in the continuation of VStackSheavesAndLisseCategories VS2.1", which a reader cannot find: Layer VS2 of that roadmap has units VS2.1–VS2.4, VS2.1 treats condensed cohomology, the Breen resolution and solidification with no light condensed unit, and its Part II (Layers VS6–VS11) treats six operations and traces. The pinned Mathlib gives only `CategoryTheory.CountableAB4Star` and `CategoryTheory.IsGrothendieckAbelian` for light condensed modules (`Mathlib/Condensed/Light/AB.lean`); neither pinned library states the law. The gap was on main and this change keeps it, so it does not block.

The repair lies with the supplier: state the law as a new unit at the end of a supplier layer (for countably many light condensed abelian groups B_j, each with a directed family of subobjects, the colimit over independent choices of the product of the chosen subobjects is the product of the unions) and cite that unit from SolidAnalyticRings §4.2; the three mentions here would then cite the same unit. It could go at the end of VStackSheavesAndLisseCategories Layer VS2, as SolidAnalyticRings' own contract proposes, or in SolidAnalyticRings Layer 1, whose §1.5 defines light solid abelian groups. Until then, line 467 would say that the owner of the law is not yet a roadmap rather than name "the continuation".

## C02 — Untouched text: README, Exact supplier contracts, From Mathlib and From Tau Ceti (lines 491, 493 and 497) describe pins older than the pinned libraries

A reader who opens the cited files at the pin lands on other lines, and the From Tau Ceti sentence no longer holds there. `lake-manifest.json` pins Mathlib 9a422c5 and Tau Ceti f98bd9c; line 491 names Mathlib 1b1ccf4 and Tau Ceti 2fd255d. Of the line numbers on line 493, `NumberField.discr` is now at line 40 of `Discriminant/Defs.lean` (README: 36, a blank line) and `map_dvd` at line 30 of `Divisibility/Hom.lean` (README: 34, where `map_dvd_iff` stands); `Algebra.Etale` is still at 205. Every named declaration still exists. Line 497 says that Tau Ceti has no Habiro carrier, but the pin has `TauCeti.IsHabiroComplete` and `TauCeti.habiroComplete` (`TauCeti/RingTheory/Polynomial/Cyclotomic/HabiroComplete.lean`), and line 491's "those carriers are absent" predates `TauCeti.SymmetricSpectrum`.

A separate pull request would name each declaration with its file alone, drop the two hashes or say "at the pins of `lake-manifest.json`", and on line 497 either name `TauCeti.habiroComplete` or say that this roadmap takes Habiro-complete objects from HabiroCohomologyFoundations §0.1. The docstring of `Suggested.lean` is unaffected: enhanced q-Hodge pairs and spherical lifts are still absent at the pin.

## N01 — Untouched text: README, From PrismaticCohomologyPartIII (line 560), three names in code font are declared in no Lean file

`Prismatic.Trace.gradedTCMinus`, `Prismatic.Trace.gradedTP` and `Prismatic.Trace.gradedTC` occur only in READMEs (PrismaticCohomologyPartIII, RefinedTraceMethods and here), in no `Suggested.lean` and in neither pinned library, so a reader who searches for them cannot tell a proposed name from a declaration. Saying "the graded pieces PrismaticCohomologyPartIII §7.0 calls …" in prose would settle it.

## Verified sound

| Statement | Instances | Values computed on each side | Result |
| --- | --- | --- | --- |
| Lines 467, 531: §6.4's arbitrary-coproduct passage uses E5:presentability.6 through §4.1 | κ = ω₁ with K countable (hypercover refinements); κ = ω, J = ℕ, K = discrete ℕ | ω₁: K is ω₁-small, ℕ is not ω₁-filtered, so the unit applies only to ω₁-filtered J. ω: comparison fails (next rows). | The use needs κ = ω₁, countable K; the cited unit covers every infinite regular κ. |
| E5:presentability.6, spaces | κ = ω, J = ℕ, K = discrete ℕ, F(n,k) = ∗ iff k < n, else ∅; K = point | colim_n ∏_k F(n,k) = colim ∅ = ∅; ∏_k colim_n F(n,k) = ∏ ∗ = ∗. K a point: identity. | Bound on K needed; the unit's Check agrees. |
| E5:presentability.6, spectra | F(n,k) = S for k < n, else 0 | π₀ colim_n ∏_{k<n} S = ⊕_ℕ ℤ; π₀ ∏_ℕ S = ∏_ℕ ℤ. | Same bound needed in Sp; matches SolidAnalyticRings §4.1's negative control. |
| Line 531: §6.4 carries gap:light-countable-ab6 through §4.2; exact countable products do not give the law | B_j = ℚ, B_(j,α) = (1/α!)ℤ | (1/(j+1)!)_j lies in ∏_j B_(j,j+1); for constant α, 1/(j+1)! ∉ (1/α!)ℤ once j ≥ α. | Independent bounds needed; §6.4's needs line lists §4.2, §4.2's lists the gap. Accurate. |
| Line 520: condition of KU Theorem 2.11(d) kept; nuclear descent is KU Theorems 2.19–2.20 | KU line 670 (2.11); KU lines 916, 935 (printed p. 22) | 2.11: C compactly generated, unit compact; 2.19: Čech descent for nuclear solid homologically even M up to completion; 2.20: variant over R₀. | Locators support the clause. |
| Line 520: RefinedTraceMethods §§6.2–6.7; EnhancedDerivedSheaves E5:presentability.4 | Supplier headings at this head | §§6.2–6.7 present; E5:presentability.4 at EnhancedDerivedSheaves line 1729 provides *TraceClassData*, *IsTraceClass*. | Import unchanged and resolved. |
| Lines 467, 520, 531: owner of the inherited gap (C01) | VStackSheavesAndLisseCategories VS2; `Mathlib/Condensed/Light/AB.lean` | VS2.1–VS2.4, no light condensed unit; Mathlib: `CountableAB4Star`, `IsGrothendieckAbelian` only. | No owner states the law: C01. |
| Lines 491, 493, 497 (C02) | Manifest; Mathlib files at the pin | Pins 9a422c5 / f98bd9c against README 1b1ccf4 / 2fd255d; `discr` at 40 not 36; `map_dvd` at 30 not 34; `TauCeti.habiroComplete` exists. | Untouched text: C02. |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership, SolidAnalyticRings row (line 467) | SolidAnalyticRings §§1–2, 6.4 | yes | yes | §6.4's needs line lists §4.1 and §4.2 (SolidAnalyticRings line 603). |
| same row | EnhancedDerivedSheaves E5:presentability.6 | yes, added by this pull request (EnhancedDerivedSheaves line 1826) | yes: Spaces and Sp, every infinite regular κ | Covers §4.1 at κ = ω₁, countable K. |
| same row | VStackSheavesAndLisseCategories VS2.1, "the continuation" | VS2.1 yes; continuation no | no | Owner of the inherited gap; C01. |
| From RefinedTraceMethods, §§6.2–6.7 (line 520) | RefinedTraceMethods §§6.2–6.7 | yes | yes | Unchanged import. |
| same | EnhancedDerivedSheaves E5:presentability.4 | yes | yes | Unchanged. |
| same | SolidAnalyticRings, gap:light-countable-ab6 | yes (§4.2's needs line, SolidAnalyticRings line 409) | a gap, not a statement | C01. |
| From SolidAnalyticRings (line 531) | SolidAnalyticRings §4.1 | yes (line 387) | yes: its needs line cites E5:presentability.6 | — |
| same | SolidAnalyticRings §4.2 | yes (line 403) | yes: its needs line carries the gap | C01. |
| same | EnhancedDerivedSheaves E5:presentability.6 | yes | yes | The parenthetical matches the unit's hypotheses. |

- Previous review of this folder (at bcc3230): accepted with no finding, so nothing to account for; its two small corrections stand as C01 and C02. The folder is identical at bcc3230 and at this head; since then SolidAnalyticRings' consumer paragraph gained a clause naming the §4.2 dependence, which agrees with line 531 here.
- Merge-base README against this head: no layer, heading or item removed or retitled; only lines 467, 520 and 531 change.
- Source locators checked against the text: 3 on the changed line (KU Theorem 2.11, KU line 670; KU Theorems 2.19 and 2.20, KU lines 916 and 935). The seeded targets §§0.1–4.2 lie in untouched text the change does not affect.
- Library declarations opened at the pin: 7 (`NumberField.discr`, `map_dvd`, `map_dvd_iff`, `Algebra.Etale`, the two light condensed instances, `TauCeti.habiroComplete`).
- Cross-roadmap citations resolved: 9 at this head (table above).
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: every check passes; the one inherited gap is C01. Elaboration of `Suggested.lean` with `lake env lean`: exit 0, no diagnostics. The file declares nothing (its docstring names nine headlines as not statable) and is unchanged, so no `#check` comparison and no one-tactic probe applies.
- Pull request text: the description's sentence on this roadmap (three inherited mentions of the retired interchange gap now cite EnhancedDerivedSheaves §E5:presentability.6; gap:light-countable-ab6 is kept) matches the head. The pull request's branch has moved past 840ca8d; this review reads 840ca8d.

Overlap check: read HabiroCohomologyFoundations (on main, with its open revisions, none of which changes this roadmap), HabiroRings and RefinedTraceMethods; nothing shared. The κ-filtered/κ-small interchange is owned by EnhancedDerivedSheaves E5:presentability.6 and cited here.

Source independence: 3 passages compared with 1 source (changed passages only: lines 467, 520 and 531 against KU Theorems 2.11, 2.19–2.20 and against the wording of EnhancedDerivedSheaves E5:presentability.6 and SolidAnalyticRings §§4.1–4.2), none shared beyond forced terms; largest share KU, 73 of 143 locators; contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 1–4 make functorial, descend and compare the q-Hodge filtrations from TC⁻ over ku of Wagner (2025, KU) and Meyer–Wagner (2024, TC) with Wagner's algebraic q-Hodge pairs (2025, QH); Layer 4 realises the Habiro ring of a number field of Garoufalidis–Scholze–Wheeler–Zagier (2024) through THH over KU. Rests on the README summary and references.

## Not verifiable

- HTT Proposition 5.3.3.3, which EnhancedDerivedSheaves E5:presentability.6 cites, is not among this roadmap's sources and was not opened; it is the supplier's locator.

## Source issues

- none

## For the human reviewers

- **Scope.** The three most cited sources, KU, QH and TC (129 of 143 locators), are 2024–2025 arXiv preprints by Wagner and by Meyer–Wagner. Whether they are refereed was not checked.
