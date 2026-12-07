# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4656 at 34a16fd)

**Verdict:** needs changes

**Summary.** An incremental re-review: this roadmap's folder is unchanged since `a7a9df2`, so the one finding of the previous review stands as it was. The Dependencies paragraph of Layer 3 still cites PadicPeriodRings §§4.2–4.3 for the period functors, and at this head those sections are the divided-power envelope (one finding, a twelve-character repair). The supplier sections this roadmap cites were re-read after the pull request's later edits to PadicPeriodRings and still supply what is cited. There is one small correction to the description and one format note in untouched text, neither blocking; nothing is left for a human to decide.

## R01 (P2) — The Dependencies paragraph of Layer 3 still cites PadicPeriodRings §§4.2–4.3 for the period functors, which at this head are the sections on the divided-power envelope

A reader who follows the citation lands on the wrong mathematics, and the layer's stated dependencies omit the sections it does use. In the Dependencies of Layer 3 (`TauCetiRoadmap/AnabelianGeometryAndNonabelianChabauty/README.md` line 6452) the head still reads "PadicPeriodRings §§3.1–3.3, 5.1–5.6 (topological period rings and structure maps) and §§4.2–4.3 (period tensor invariants and admissibility)". In `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, §4.2 is "The universal property and independence of presentation" and §4.3 "Completion and the integral logarithmic period", both of Layer 4, the principal Fontaine divided-power envelope; the commits since the previous review rewrote those two sections around the kernel ideal, and they still contain no invariant functor and no admissibility criterion. Those are §§6.1–6.3 (Layer 6, period functors) and §§7.1–7.4 (Layer 7). Every other citation of this kind in the README (fifteen lines, among them the `Use` line of §3.7 in the same layer, line 5901) already reads "§§6.1–6.3, 7.1–7.4 (period tensor invariants and admissibility)".

Replace "§§4.2–4.3" by "§§6.1–6.3, 7.1–7.4" in that sentence. The description's statement that every consumer citation was checked "against the subjects of the new sections" is then true of this folder.

## C01 — The description does not say that the pull request moving published theory to the general roadmaps also changes this README

The description says that pull request "also changes SelmerLengthBoundsAndLocalLifting, WachLatticesOverTheCyclotomicTower and PhiGammaModulesAndIwasawaCohomology". It changes `TauCetiRoadmap/AnabelianGeometryAndNonabelianChabauty/README.md` as well: a trial merge of this head with that pull request at its commit `7633b39` reports a content conflict in this README, beside the three files named. The stated order (this renumbering first, the overlapping pull requests rebased afterwards and keeping these section numbers) already covers it; the text that would be right adds AnabelianGeometryAndNonabelianChabauty to the list of files in that sentence.

## N01 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

Lines 6677 and 9007 of `README.md` have the code spans "`subgroup H¹_g(G_F,V)`", "`H¹_g at`" and "`subgroup H¹_g`". Moving "subgroup" and "at" outside the backticks fixes them. For a separate pull request; a repair of this review leaves it alone.

## Previous findings

- R01 — not repaired: line 6452 still reads "…and §§4.2–4.3 (period tensor invariants and admissibility)"; the folder has no changed line since `a7a9df2`. Written again as R01 above.

The previous format note N01 is unchanged and is N01 above. The previous question to the author (whether the pull request that adds §2.0a to this roadmap conflicts here) is answered by the trial merge and is now C01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Line 6452, "§§4.2–4.3 (period tensor invariants and admissibility)" | PadicPeriodRings §§4.2, 4.3, 6.1, 7.1 at this head | §4.2: universal property of `D(I)`; §4.3: `ACris` as completion, `log[ε]`. Invariant modules: §6.1; fixed fields, criteria: §§7.1–7.4 | Wrong: R01 |
| Lines 4408, 5123, 5901, 6691, 9019: "§§3.1–3.3, 5.1–5.6 (topological period rings and structure maps)" after the supplier's rewrite of §§5.1–5.2 | headings and items of §§5.1–5.6 at head; `B_cris` by period-line localisation against `B_cris⁺[1/t]` | Nonzero elements of `ℚ_p·t` are `a·t`, `a∈ℚ_pˣ`, so inverting the line inverts exactly `t`: same ring; Frobenius, Galois, filtration, topology still stated in §§5.1, 5.6 | Citation still supplied |
| §2.0 Check, `V=ℚ_p(1)`: Hodge–Tate piece and de Rham jump in degree −1 only (cites line 4408) | `ℚ_p(1)`, `ℚ_p(−1)`, `ℚ_p`; canonical `B_cris` | `D_cris(ℚ_p(1))=K₀·(t⁻¹⊗e)`, rank 1, for either presentation of `B_cris`; degree i gives `ℂ_p(i+1)^{G_K}`: `K` at `i=−1`, else 0. Dual: `i=+1` | Holds, unchanged by the supplier edit |

The rows of the previous review for untouched statements stand as in that review, of `a7a9df2`.

- Changed passages: none in this folder (0 lines since `a7a9df2`); `Suggested.lean` unchanged. No target of the seeded sample has a changed statement, so no source locator was re-read (0 locators).
- Cross-roadmap citations resolved: all 17 lines citing PadicPeriodRings re-read against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head; its headings §§0.1–7.4 are unchanged since `a7a9df2` (the supplier's diff since then changes the bodies of §§4.1–4.3, 5.1, 5.2 only); 16 lines correct, 1 wrong (R01).
- Files changed outside the folder since `a7a9df2`: seven, all in roadmap folders that are the pull request's own (AdmissiblePairsAndPadicHodgeStructures, CohomologyComparisonsPartII, GaloisActionOnEtaleCohomology, PadicHodgeTheory, PadicPeriodRings, ShortGRH/CrystallineRepresentationsAndKisinModules); only PadicPeriodRings is cited by the changed-against-main lines of this roadmap.
- Merge base against head: 17 insertions, 17 deletions in `README.md`; all 8 layers present with their titles; no heading or Lean declaration added, removed or renamed.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 53 roadmaps, 260 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (61:8); the three elaborated types are as in the previous review, no binder lost.
- Pull request text: title and description describe the reorganisation of PadicPeriodRings with consumer citations updated, which is this folder's change; no section, headline or supplier of this roadmap is added or removed. The two sentences the head does not bear out are in R01 and C01.
- Overlaps: no id this roadmap cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap. Five open pull requests conflict in this README; the description states the order for all of them (this one first).

Overlap check: read PadicPeriodRings (this pull request's head), EffectiveDiophantineMethods, PadicDifferentialEquationsAndRigidCohomology, InverseGaloisAndArithmeticFundamentalGroups (main, closest by vocabulary; the open list repeats PadicDifferentialEquationsAndRigidCohomology; the list by results is empty); nothing shared; the period rings and invariant functors are owned by PadicPeriodRings and only cited here.

Source independence: changed passages only: 0 passages compared with 0 sources (no line of the folder changed since the previous review), none shared; largest share of locators in the whole README is kim2005 (136 of 522, as counted in the last full review); the arrangement was not compared because no layer is added, removed or reordered.

Research link: Layers 2 and 4–6 develop the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). Rests on the README's statement of purpose and its reference list.

## Not verifiable

- Whether the conflict of C01 persists at the current head of the other pull request: the trial merge used its commit `7633b39`, the copy available here.

## Source issues

- none

## For the human reviewers

- none
