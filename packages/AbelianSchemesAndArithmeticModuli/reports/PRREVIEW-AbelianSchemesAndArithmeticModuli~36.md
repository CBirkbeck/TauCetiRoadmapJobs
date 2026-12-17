# Review of AbelianSchemesAndArithmeticModuli (pull request #6797 at aa9b833)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `bca30b5`. Both changes are to needs lines: A2.10 now cites AlgebraicModuliForArithmeticGeometry §7.6.1 for the relative Picard sheaf instead of the whole of Layer 7, and A4.3 no longer cites that Layer 7. I checked that §7.6.1 defines the sheaf A2.10 uses and that nothing in A4.3's statement or route comes from Layer 7; both hold, so the folder is accepted with no finding and no small correction. There is one format note on untouched text and one question for the author; nothing is left for a human to decide.

## N01 — Untouched text: in A6.40 of `TauCetiRoadmap/AbelianSchemesAndArithmeticModuli/README.md`, the needs line omits A1.8, and "it is integral" has an unclear subject

A6.40 spreads a homomorphism of generic fibres over a dense open "as in A1.8", but its needs line (line 3765) lists only A3.2, A3.4 and A6.25. In "if `S` is moreover normal, it is integral" (line 3758) the pronoun reads as the cokernel of the previous clause, where the base `S` is meant. Both would be for a separate pull request: add A1.8 to the needs line, and write "`S` is integral".

## Questions for the author

- The description says the narrower citations "remove that GAGA dependency". The layer-level Dependencies paragraphs of A1, A2, A4 and A6 (lines 762, 1102, 2254 and 3794) still name AlgebraicModuliForArithmeticGeometry Layer 7 as a whole, correctly, since A0.3, A2.2 and A4.8 use §§7.2, 7.6.1, 7.6.1a and 7.8. Does the goal computation read only the per-section needs lines? I could not check how the goal is computed from the README, so I cannot tell whether these four paragraphs still pull §7.4 in.

## Previous findings

The previous report read another pull request (#6719, at e7aaa7a), not this one.

- R01 (that pull request's folder change was already on `main`): does not apply here. This head's change is not on `main` (main's A2.10 and A4.3 still carry the two layer-wide citations) and a trial merge of this head into `main` is clean.
- C01 (`m ≥ 1` in the last Check of A6.39a), N01 (`ω_G` locator in A4.CR.7.2, "for every `n ≥ N`") and N04 (A6.39a index convention): the passages are not in this head's README, which was cut before A6.39a and the revised A4.CR.7.2 reached `main`; the change does not touch them.
- The two notes on A6.40: not repaired, in untouched text the change does not affect; carried as N01 above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| A2.10 AbelianNS, needs AlgebraicModuliForArithmeticGeometry §7.6.1 `relativePicardSheaf` | `A = Spec K`; elliptic `E` over `K = K̄`; `X = B`, `f = id` | `Pic_{A/K} = 0`, `NS = 0`, `ρ = 0`; `Pic(E) ≅ E(K) × ℤ`, `NS = ℤ`, `O(0) ↦ 1`; §7.6.1 Check gives sheaf `0` | consistent with A2.10 Checks | none |
| A2.10: does it use more of Layer 7 than §7.6.1? | every Layer 7 unit name searched in A2.10 | only `relativePicardSheaf` (defined §7.6.1, supplier line 9243); `Pic⁰` and `φ_L` come from A2.3 | narrowing loses nothing | none |
| A4.3 AbelianH1dR, AlgebraicModuliForArithmeticGeometry Layer 7 dropped | dimension 0; elliptic curve | rank `2g = 0`, sequence `0 → 0 → 0 → 0`; rank 2 = 1 (`ω_E`) + 1 (`Lie E^∨`) | Hodge sequence ranks add up | none |
| A4.3: is any input of its statement or route in Layer 7? | Layer 7 of the supplier (lines 8640–9477) searched for de Rham, Gauss–Manin, Hodge sequence | 0 occurrences; route inputs are A4.2 (comparison `ω_{E(A)} ≅ H¹_dR`), A2.2 (dual), A1.3, filtration of absolute forms | dropped citation supplied nothing | none |
| Other Layer 7 uses in the folder after the change | all 41 citations of the supplier in the README | A0.3 §§7.2, 7.6.1–7.6.1a; A2.2 §7.6.1; A4.8 §7.8; four layer Dependencies paragraphs name Layer 7 | still true; untouched | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| A2.10 | AlgebraicModuliForArithmeticGeometry §7.6.1 (`relativePicardSheaf`) | yes, on main and at this head, line 9239; definition line 9243 | yes: the fppf sheafification of `T ↦ Pic(X_T)` for `f : X → B` of algebraic spaces, with group law and pullback; covers `A → Spec K` | changed citation |
| A2.10 | JacobianChallenge Layer E | yes, line 900 (E.3 dual and Picard functor, E.4 duality, E.5 polarizations, E.7 multiplication) | yes: `A^∨` and `φ_L` for the Mumford map, `[n]` | unchanged part of the line |
| A4.3 | SchemeAndStackFoundations Layer 3 | yes, line 6555; §3.8 `invariant_differentials` | yes: `Ω¹_{G/S} ≅ f^* e^* Ω¹_{G/S}` for a group scheme, used for `ω_A` | unchanged part of the line |

- Source locators checked against the text: 0. The change adds or alters no source locator; none of the seeded-sample targets lies in or is affected by the two changed needs lines, and the README flags no locator as unverified.
- Library declarations opened at the pins: 0; the change names no library declaration.
- Cross-roadmap citations resolved: 3, as in the table, each on main and at this head.
- Dependency check: `depcheck: 41 roadmaps, 153 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is a note about form only. Elaboration was not re-run: the change touches no Lean line and the worker's targeted build passed on this head.
- Record: 0 headings removed or added, 0 Lean declarations changed, the 7 layers of the merge base kept; no file changed outside the folder.
- Pull-request text: the title and the two bullets of the description match the diff; no sentence is contradicted by the head. Trial merge of the head into `main` is clean (main's lines 1175 and 1788 are the two it changes).
- Downstream use: not applicable to a review of a change that alters no statement.

Overlap check: read JacobianChallengePartII, NeronModelsAndSemistableAbelianVarieties, FiniteFlatGroupsAndIntegralPadicHodgeTheory (scope and ownership); nothing shared. The change adds or moves no object; JacobianChallengePartII consumes §7.6.1 `relativePicardSheaf` from the same owner.

Source independence: changed passages only; 2 passages compared with 0 sources (both are needs lines citing roadmaps, with no source wording); no layer added, removed or reordered, so the arrangement was not compared.

Research link: the roadmap builds abelian schemes, polarizations, Néron–Severi groups, de Rham and crystalline realizations and Serre–Tate and Grothendieck–Messing deformation theory (Faltings–Chai, *Degeneration of Abelian Varieties*, 1990; Katz, *Serre–Tate local moduli*, 1981), used by moduli of polarized abelian varieties and Shimura varieties. Rests on the README's summary and references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
