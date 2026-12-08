# Review of HodgeClassesForJacquetLanglands (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `18b4017`, whose subject this round is the pull request's title and description. The folder's whole change against main is five citations of Tate's calculation of `H¹(G_K, ℂ_p)`, moved from PadicPeriodRings §1.4 to §1.9; the description's migration table gives exactly that move, and §1.9 at this head states the calculation at a generality that contains the finite `K/ℚ_ℓ` of §9.3. No finding, no small correction, no format note; the human reviewers' decision on the new PadicPeriodRings numbering was applied, and nothing else is left for a human beyond the final approval.

## Previous findings

- The previous report (of `18b4017`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / supplier side | Result |
| --- | --- | --- | --- | --- |
| §9.3, `v ∣ ℓ`: the extension by `c` is de Rham iff `c` is unramified (cites PadicPeriodRings §1.9) | `[K:ℚ_ℓ] = n`; `n = 1`; `c = log χ`; `c = (Frob ↦ 1)` | kernel of `Hom(G_K, ℚ_ℓ) → H¹(G_K, ℂ_ℓ)` is the unramified line | `dim Hom(K^×, ℚ_ℓ) = n + 1`; image `K·log χ` has `ℚ_ℓ`-dimension `n`; kernel `(n+1) − n = 1`; `n = 1`: `2 − 1 = 1` | agrees |
| Citation "PadicPeriodRings §1.9 (`H¹(G_K, ℂ_p)` is spanned by `log χ`)" | `i = 0`, `i ≠ 0`; `K` finite over `ℚ_ℓ` versus general perfect residue field | one-dimensional over `K` on `log χ` | §1.9 at this head: `H¹(G_K, C_K(i))` is `K·log χ` for `i = 0`, `0` otherwise, for every complete discretely valued `K` with perfect residue field; finite `K/ℚ_ℓ` is a case, `C_K = ℂ_ℓ` | agrees |
| Description's migration row "§1.4 Tate H⁰/H¹ and cyclotomic Banach calculation → §1.9" | the five changed lines of this folder | README lines 2227, 2237, 2289, 2702, 3104: §1.4 → §1.9 | main at the merge base: §1.4 is headed "Tate cohomology and the cyclotomic Banach calculation"; head: §1.9 carries the same heading | agrees |

The rows of the earlier reviews stand for the untouched statements, as in the previous review, of `18b4017`.

- Changed passages: none in the folder since `18b4017` (0 insertions, 0 deletions); against the merge base `e13c39f` the folder differs by the five citation lines above, with no heading, layer or Lean declaration removed, added or restated.
- Pull request text against this folder: the title names PadicPeriodRings; the description says the pull request "updates the affected roadmap and Suggested.lean citations" and gives the §1.4 → §1.9 row, which is this folder's whole change. No sentence of the description is contradicted by this folder at the head, and it leaves no change of this folder unstated (no section, headline or declaration removed; no supplier added or dropped: PadicPeriodRings was already a supplier on main).
- Cross-roadmap citations resolved at this head: PadicPeriodRings §1.9 (its *Needs:* lists §§0.1–0.2, 0.4, 0.6, 1.1–1.2, 1.6, 1.8); PadicHodgeTheory §§3.1 (admissible representations, subobjects and quotients), 3.3, 3.6, 4.4, 7.2; SelmerIwasawaCohomology §§2.7, 4.9; AnabelianGeometryAndNonabelianChabauty §4.6. The changes to those three READMEs since `18b4017` leave the headings and the cited statements as they were.
- Source locators: none reread; no seeded-sample target lies in or depends on a changed passage (there is none). Library declarations opened: none; no Lean and no library citation changed.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 46 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/HodgeClassesForJacquetLanglands/Suggested.lean` gives three `sorry` warnings (lines 76, 87, 101) and nothing else; the file equals main's, so the one-tactic probe was not rerun.
- Changes outside the folder: every file the pull request changes against main lies in one of the roadmap folders the pull request owns; none outside `TauCetiRoadmap/`.
- Unresolved-name leads (eight backticked names): unchanged; `IsExteriorStar.map_similitude` is declared in `Suggested.lean`, the other seven are names of ShimuraVarieties sections in untouched text.

Overlap check: read MetaplecticAutomorphicForms, ExceptionalThetaCorrespondencesForG2, AutomorphicLFunctionsAndLocalFactorsPartII (lists unchanged; the list by results is empty) and PadicPeriodRings at this head; nothing shared: Tate's calculation is owned by PadicPeriodRings §1.9 and cited here. The two open pull requests that conflict with this one do so in other roadmaps' files, not in this folder.

Source independence: changed passages only; the folder has no changed passage since `18b4017`, so 0 passages compared; largest share IP23, about 120 of the README's locators; no layer added, removed or reordered, so the contents were not compared again.

Research link: the roadmap builds toward Ichino–Prasanna (2023), Hodge classes and the Jacquet–Langlands correspondence, whose main theorem produces a Hodge class realising the correspondence on products of quaternionic Shimura varieties; §9.3 is the local step of its Remark 11.10. Rests on the README's summary and IP23.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new PadicPeriodRings numbering was applied: this folder's five citations now point to §1.9, which states Tate's calculation; the folder changes nothing beyond that.
