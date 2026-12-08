# Review of BreuilKisinModules (pull request #4656 at 5ae1938)

**Verdict:** accepted

**Summary.** An incremental re-review of the 25 lines changed since `30a5c54`. The previous report had no findings; its small correction (the narrowed *Needs:* lines of 3.1 and 6.3 and the *Dependencies* of Layers 3 and 6 no longer reached the embedding `K ⊗_{K₀} B_st → B_dR`) and its format note are both repaired, and the repair introduces nothing new: the changed lines are lists of PadicPeriodRings section numbers, each of which is a heading at this head and supplies what the statement takes from it. No stated result changes, so the folder is ready for a human's approval. There are no small corrections and no format notes; one question for the author stays open, which the pull request's description already records as referred.

## Questions for the author

- *Conventions* and the supplier contract cite PadicPeriodRings §§5.4–5.5 for the embedding `K ⊗_{K₀} B_st → B_dR`. At this head §5.4 proves the injectivity of `K ⊗_{K₀} B_max⁺ → B_dR⁺` and the crystalline tensor embedding, and §5.5 the injective `B_st → B_dR` for a chosen branch; the injectivity of the map from the tensor product `K ⊗_{K₀} B_st` (the transcendence of the logarithm over the fraction field of `K ⊗ B_cris`) is still not written as a target of either section. The last paragraph of the description says this assignment is an open question; PadicPeriodRings is unchanged since `30a5c54`, so I could not settle which roadmap proves it for every `K`. Nothing in this folder needs to change until it is assigned; the citation here then follows the owner.

## Previous findings

- (The previous report had no findings R01, ….)
- C01 — repaired: 3.1 (line 461), 3.3 (line 563) and the Layer 3 *Dependencies* (line 586) now list `PadicPeriodRings §§3.1–3.3, 4.1–4.3, 5.1, 5.4–5.5, 6.1–6.2`; 6.3 (line 1058) and the Layer 6 *Dependencies* (line 1075) list `§§3.1–3.3, 4.1–4.3, 5.1, 5.4–5.5`.
- N01 — repaired: the sentence under *From Mathlib* reads "for every `K` of this roadmap’s *Conventions*, with its §2.1 comparison whenever a valued embedding `K → ℂ_p` is specified"; the rewritten lines and the docstring line are wrapped.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 3.1 (*Needs:* changed): filtration of `K ⊗_{K₀} B⁺_st` | image of `log[π♭]`; sections used | `θ([π♭]/π) = 1`, so `log([π♭]/π) ∈ Fil¹B⁺_dR`; `B_dR` §§3.1–3.3, tensor embedding §5.4, branch §5.5: all now listed | holds |
| 3.3 (*Needs:* changed) | `A_cris`, `B⁺_cris`, `log[π♭]`, `D_st`, filtered embedding | §§4.3, 5.1; §5.1; §5.5; §§6.1–6.2; §§5.4–5.5 with §§3.1–3.3: list covers each | holds |
| 6.3 (*Needs:* changed): change of uniformiser in `D_K` | `N = 0`; `N y₁ = y₀`, `π = p(1+p)`, `π′ = p`; `π′ = ζπ`, `ζ` Teichmüller | `exp = 1`, lattices agree; `y₁ ↦ y₁ + log(1+p)·y₀`, as the last Check of 3.2; `log ζ = 0`, identifications agree; branch change is §5.5, now listed | holds |
| 2.2 (*Needs:* rewrapped only) | list before and after | `§§3.1–3.3, 4.1–4.3, 5.1, 6.1, 7.3` on both sides | unchanged |
| *From Mathlib* sentence | `K = Frac W(𝔽_p(s)^perf)`; finite `K/ℚ_p` | topology §3.2 and Galois action §3.1 for every `K`; first `K` has no valued embedding in `ℂ_p`, second has: §2.1 clause rightly conditional | holds |
| Docstring of `Suggested.lean`, bullet on §1.2 | `B_st`, `D_st`, predicate | §5.5; §§6.1–6.2; §7.3; text unchanged, one line break added | holds |
| Declared gaps | both slugs | README text of both contracts untouched by the diff; FiniteFlatGroupsAndIntegralPadicHodgeTheory and PadicHodgeTheory unchanged since `30a5c54` | still declared |

The rows of the previous review, of `30a5c54`, stand for every statement the change does not touch.

- Changed passages: 8 README places (5 lists with added sections, 2 rewraps, 1 reworded supplier sentence, 1 rewrapped contract bullet) and 1 docstring line; all read at this head.
- Cross-roadmap citations resolved at this head: PadicPeriodRings §§2.1, 3.1–3.3, 4.1–4.3, 5.1, 5.4, 5.5, 6.1–6.2, 7.3 are headings; §§5.4 and 5.5 re-read in full. PadicPeriodRings and PadicHodgeTheory do not differ between `30a5c54` and this head.
- Source locators: the changed passages contain none. For the two sampled targets whose *Needs:* lines changed, 3.1 and 6.3, re-opened Liu2018 Proposition 4.2.1 (line 712) and Breuil1998 Proposition 4.1.1.2 (line 1179); both are where the README says.
- Record: 7 layers at the merge base and at the head, same headings; no layer, item or Lean declaration removed, renumbered or retitled.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 200 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BreuilKisinModules/Suggested.lean` exits 0 with no output. The file declares nothing (its docstring says what each of the six headline theorems lacks), so the `#check` comparison and the one-tactic probe have nothing to test.
- Pull request text: the last paragraph ("corrected the new BreuilKisinModules dependency lists and formatting") and the paragraph on the upstream merge agree with the diff against `main` (44 lines, citations, one supplier sentence, one docstring line; no heading or declaration changed). Every file the pull request changes lies in a roadmap folder it names as its own; since `30a5c54` the only other files changed are the READMEs of DerivedDeRhamCohomology and SelmerIwasawaCohomology, each with a review of its own.
- Overlap check: read PrismaticCohomologyPartIII, CohomologyComparisons, PrismaticCohomologyPartIV and ShortGRH/CrystallineRepresentationsAndKisinModules; nothing shared. The change adds no object; period carriers, functors and predicates stay with PadicPeriodRings, cited.

Source independence: changed passages only: 9 changed passages (8 in the README, 1 in the docstring) compared; they are lists of section numbers and one sentence on Mathlib's carriers, with no source locator and no prose from a source, none shared. Largest share DuLiu2026, 31 of about 115 source citations. Contents not compared: the diff adds, removes and reorders no layer.

Research link: Layers 5 and 7 are Liu's classification of semistable lattices by `(φ, Ĝ)`-modules (Liu 2010) in Du–Liu's prismatic form and Du–Liu's log-prismatic F-crystal equivalence (2026), the semistable analogue of Bhatt–Scholze (2023); Layer 6 is Liu's independence of the uniformiser (2018). Rests on the README Summary and its References.

## Not verifiable

- Breuil1997 and Liu2007 are recorded as uncertified and were not opened; no changed passage cites them.
- The downstream-use check belongs to a full review and was not repeated; the change alters no statement.

## Source issues

- none

## For the human reviewers

- none
