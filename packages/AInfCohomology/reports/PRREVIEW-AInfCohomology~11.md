# Review of AInfCohomology (pull request #4656 at 4e8b9f1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `dbc05b1`, so this round read the pull request's title and description against the folder's change, and re-resolved the folder's PadicPeriodRings citations against that roadmap as it is at this head (its §3.1 gained the algebraic-closure lift and Colmez's density theorem since). No finding: every citation still points to the section that states what is cited. Three small corrections (one sentence of the supplier contract that still describes Layer 1 of PadicPeriodRings as it is on main, and two points of the description) and one format note, none blocking. Nothing is left for a human to decide beyond the two recorded decisions, which were applied.

## C01 — The supplier contract still calls Layer 1 of PadicPeriodRings "the finite-`ℚ_p` completion" and credits the general base to "Section 2"

Unchanged from the previous review. In the PadicPeriodRings bullet of the supplier contracts (README line 4323) the text reads "§§1.1–1.9, 3.1–3.3: the finite-`ℚ_p` completion, period DVR, Fontaine map, … Section 2's `PadicFieldCompletion`, `tateSen_H0` and `tateSen_character` apply to every complete discretely valued …". At this head PadicPeriodRings §1.1 itself constructs `PadicFieldCompletion` for every `K` of its Conventions ("No finite-residue-field or local-compactness assumption is used"), §1.9 proves `tateSen_H0` at that generality, and §2.8 holds the character criterion; the description's table says the same ("General base now throughout Layer 1"). A reader of the contract is told that the general-base completion lives in Layer 2 and that Layer 1 is finite over `ℚ_p`, which is the division of main, not of the head. No stated result is affected: the hypotheses the contract lists are the supplier's. The same remnant is in *Comparison with rational period rings* (line 506): "§§3.1–3.3 (including its finite-`K/ℚ_p` identification)", where the identification with Mathlib's carrier is §2.1's, for any specified valued embedding `K → ℂ_p`.

Smallest change: "§§1.1–1.9, 3.1–3.3: the completion `C_K` for every `K` as below, period DVR, …; §2.1 compares it with Mathlib's `ℂ_p` when a valued embedding is specified; §2.8 supplies `tateSen_character`", and in line 506 "§§2.1, 3.1–3.3 (including the identification with Mathlib's carriers for a specified embedding `K → ℂ_p`)".

## C02 — The description does not say what the pull request does to this roadmap, and part of that change is not a citation migration

The description now names three consumers (ShortGRH, LocalAnabelianGeometry, RationalAnalyticPrismatization) and otherwise says "as well as the existing consumers"; the pull request changes 46 roadmap folders. For this folder the change against main is 67 lines of the README (no heading, layer or Lean declaration changed), of three kinds, of which the description states only the first:

- the renumbering of PadicPeriodRings citations; each agrees with the correspondence table (old §§1.5, 4.1 → §§3.1–3.3, 5.1–5.6; §3 → §§4.1–4.3; §4.2 → §§6.1–6.3; §4.3 → §§7.1–7.4; §2 → §§2.1–2.8; §§1.4, 2 → §§1.7–1.9, 2.1–2.8);
- a new sentence in *Integral crystalline coefficient interface* (§AI.0:integral.2, line 470), "On `O_C`, use §PD.7's canonical identification with PadicPeriodRings §§4.1–4.3's `A_cris(O_C)` …", which makes PadicPeriodRings §§4.1–4.3 a cited input of a target that did not cite it on main;
- source locators into ČK, BMS1 and Beilinson changed from "§x.y" to "§§x.y" (N01), which are not PadicPeriodRings citations, and one page range corrected (BMS1 §4.4, "pp.33–44" → "pp.43–44").

Text that would be right, for instance after the paragraph on consumer repairs: "AInfCohomology (README only, 67 lines): PadicPeriodRings citations renumbered by the table below; §AI.0:integral.2 now names the identification of §PD.7's `A_crys` with PadicPeriodRings §§4.1–4.3's `A_cris(O_C)`; the BMS1 §4.4 page range is corrected." A list by name of the consumer folders changed would serve the other folders in the same way. The title names PadicPeriodRings only; "and its consumers' citations" would say that 45 other folders change.

## C03 — The description states an order against one of the two open pull requests whose heads conflict with this one

The description says "Open PR #4629 also changes PadicPeriodRings and some of these consumers. Whichever PR lands second must be rebased on the first …". The open pull request #4628 ("cite sections by the ids their headings carry, tree-wide") also changes this folder and PadicPeriodRings, and its head does not merge with this one either (conflicts in the READMEs of PadicPeriodRings, DerivedDeRhamCohomology, PadicHodgeRegulators, PrismaticCohomologyPartIII, WeightsInEtaleCohomology and AnabelianGeometryAndNonabelianChabauty; none in this folder). Text that would be right: "Open PRs #4628 and #4629 also change PadicPeriodRings and some of these consumers. Whichever lands later is rebased on the earlier …".

## N01 — Single-section source locators are still written "§§"

Unchanged from the previous review: where one section of a source is cited, the pull request turned "§x.y" into "§§x.y", for instance in *B_dR⁺-cohomology in the étale topology and with non-unit coordinates* (§AI.6.6, line 3180) "§§6.3, p.61", "§§6.4, p.63", and "BMS1 (arXiv v3) … §§4.3, printed pp.41–43" (line 510). The README at the merge base has the single sign in these places. Restore it.

## Previous findings

The previous report had no finding (R01, …); its remarks were three small corrections and one format note.

- C01 — not repaired: the folder is unchanged; line 4323 still reads "§§1.1–1.9, 3.1–3.3: the finite-`ℚ_p` completion, period DVR, Fontaine map". Written again as C01.
- C02 — partly repaired: the description now names ShortGRH, LocalAnabelianGeometry and RationalAnalyticPrismatization and "the existing consumers"; this folder and its new §AI.0:integral.2 citation are still unstated. Written again as C02.
- C03 — repaired: the sentence "This repair changes two READMEs" is no longer in the description. (This report's C03 is a new point.)
- N01 — not repaired: line 3180 still reads "ČK (arXiv v3), §§6.3, p.61". Written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| *Finite de Rham coefficient quotients and flatness* (line 512–518): unique lift of a finite extension of `W(k)[1/p]` into `B_dR⁺`; "§§3.1–3.3, 7.1–7.4 (canonical algebraic constants, fixed embedding)" against PadicPeriodRings §3.1 as changed since `dbc05b1` | `K=ℚ_p`, `X²−p`, `p=2` and odd; `K` in place of `K̄` | `f'(x)=2x`, residue `2√p≠0` in `C` (char 0, also `p=2`), so Hensel gives one lift per residue root: two lifts `±`, told apart by residue; §3.1 states the same lift, its uniqueness as `K₀`-algebra map and equivariance; §7.1 proves it fixed | resolves; README's lift is the restriction of §3.1's to a finite extension | none |
| Supplier contract, PadicPeriodRings bullet, lines 4323–4334 | each cited section at head | §1.1 `PadicFieldCompletion` general `K`; §1.9 `tateSen_H0`; §2.8 `tateSen_character`; §3.1 Mathlib carriers, `K→B_dR⁺` (now also `K̄→B_dR⁺`); §§4.1–4.3 envelope; §5.5 `B_st`; §7.1 fixed fields; §7.2 regularity | all present; "finite-`ℚ_p`" and "Section 2's" describe main | C01 |
| Description: "eight layers and 42 numbered sections" | headings of PadicPeriodRings at head | Layers 0–7; sections 6+9+8+3+3+6+3+4 = 42 | agree | none |
| Description's correspondence table against the folder's 29 PadicPeriodRings citation lines | each old→new pair in the folder's diff | §§1.5,4.1→3.1–3.3,5.1–5.6; §3→4.1–4.3; §4.2–4.3→6.1–6.3,7.1–7.4; §2→2.1–2.8; §§1.4,2→1.7–1.9,2.1–2.8 | agree | none |
| Description: "five changed Lean files differ … only in comments and whitespace"; "includes current upstream `main` at `0898baf`" | diff against the merge base | 5 `.lean` files changed (none in this folder), changed lines are docstring and comment text; merge base is `0898baf`; no file outside `TauCetiRoadmap/` changed | agree | none |

The rows for the untouched statements stand as in the previous review, of `dbc05b1`.

- Source locators checked against the text: none new (no passage of the folder changed; the seeded sample falls wholly in untouched text).
- Cross-roadmap citations resolved: the folder's PadicPeriodRings citations (29 lines) against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head (changed by 30 lines since `dbc05b1`: §3.1's lift, density and Checks; §5.1, §5.5, §7.2 wording; three references); DerivedDeRhamCohomology is unchanged since `dbc05b1`.
- Library declarations opened: none; `Suggested.lean` is unchanged.
- Record: against the merge base the folder changes 67 README lines; no heading, layer, item or Lean declaration is removed or retitled.
- Dependency check: `depcheck: 50 roadmaps, 202 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed.
- Changes outside the folder against the merge base: 45 other roadmap folders, all the pull request's own; nothing outside `TauCetiRoadmap/`.
- The folder cites neither the lift `K̄→B_dR⁺` under its old owner nor the density theorem, nor VectorBundlesAndIsocrystalsPartII §0.8.

Overlap check: read CohomologyComparisons, CrystallineCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; `A_cris(O_C)` is shared in name: its owner is PadicPeriodRings §§4.1–4.3 (general envelopes: DerivedDeRhamCohomology §PD.7), and this roadmap and the four consume it.

Source independence: changed passages only: no passage of the folder changed since `dbc05b1`, so 0 passages compared; largest share ck, about 830 of 1,250 source mentions; contents not compared (no layer added, removed or reordered).

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) for smooth formal schemes over `O_C`, its semistable extension by Česnavičius–Koshikawa (2017), and the THH description of Bhatt–Morrow–Scholze (2018); README summary and sources bms1, ck, bms2.

## Not verifiable

- The description's counts "1,001 roadmaps" and "2,359 parsed external PadicPeriodRings citations": not recomputed; they do not concern this folder alone.
- That the heads of #4628 and #4629 conflict with this one was taken from the computed overlap of the open heads; only that both change this folder was confirmed here.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers of PadicPeriodRings was applied: the folder's renumbered citations were checked by subject against the head, and no remark is raised on the numbering.
- The decision of 2026-12-08 moving the algebraic-closure lift and Colmez's density theorem to PadicPeriodRings §3.1 was applied: this folder cites the constants and the fixed embedding at §§3.1, 7.1 and cites neither item elsewhere.
