# Review of AInfCohomology (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `f740ae1`, so this round read the pull request's title and description against the folder's change, and re-resolved the folder's PadicPeriodRings citations against that roadmap as it is at this head (it changed by 116 lines since). No finding: every citation still points to the section that states what is cited, and the description's migration table agrees with every renumbering made in this folder. Three small corrections (one sentence of the supplier contract that describes Layer 1 of PadicPeriodRings as it was before this pull request, and two points of the description) and one format note carried over; none blocks. Nothing is left for a human to decide beyond the recorded decision on the new numbering, which was applied.

## C01 — The supplier contract still calls Layer 1 of PadicPeriodRings "the finite-`ℚ_p` completion" and credits the general base to "Section 2"

In the PadicPeriodRings bullet of the supplier contracts (README line 4323) the text reads "§§1.1–1.9, 3.1–3.3: the finite-`ℚ_p` completion, period DVR, Fontaine map, … Section 2's `PadicFieldCompletion`, `tateSen_H0` and `tateSen_character` apply to every complete discretely valued …". At this head PadicPeriodRings §1.1 itself constructs `PadicFieldCompletion` for every `K` of its Conventions ("No finite-residue-field or local-compactness assumption is used"), §1.9 proves `tateSen_H0` at that generality, and §2.8 says its only new assertion is the character criterion; the description says the same ("developed in this generality from the outset"). A reader of the contract is told that the general-base completion lives in Layer 2 and that Layer 1 is finite over `ℚ_p`, which is the division of main, not of the head. No stated result is affected: the hypotheses the contract lists (complete discretely valued `K`, perfect residue field) are the supplier's. The same remnant is in *Comparison with rational period rings* (line 506): "§§3.1–3.3 (including its finite-`K/ℚ_p` identification)", where the identification with Mathlib's carrier is now §2.1's, for any specified valued embedding `K → ℂ_p`.

Smallest change: "§§1.1–1.9, 3.1–3.3: the completion `C_K` for every `K` as below, period DVR, …; §2.1 compares it with Mathlib's `ℂ_p` when a valued embedding is specified; §2.8 supplies `tateSen_character`", and in line 506 "§§2.1, 3.1–3.3 (including the identification with Mathlib's carriers for a specified embedding `K → ℂ_p`)".

## C02 — The description does not say what the pull request does to this roadmap, and part of that change is not a citation migration

The description says the pull request "updates the affected roadmap and Suggested.lean citations" and that "Consumer repairs cover the reviewed Needs lists, dependency summaries, supplier tables, bare prose and backtick-qualified citations", and names no consumer. For this folder the change against main is 67 lines of the README (no heading, layer or Lean declaration changed), and it is of three kinds, of which the description states only the first:

- the renumbering of PadicPeriodRings citations; each agrees with the migration table (old §§1.5, 4.1 → §§3.1–3.3, 5.1–5.6; §3 → §§4.1–4.3; §4.2 → §§6.1–6.3; §4.3 → §§7.1–7.4; §2 → §§2.1–2.8; §1.4 → §§1.7–1.9);
- a new sentence in *Integral crystalline coefficient interface* (§AI.0:integral.2, line 470), "On `O_C`, use §PD.7's canonical identification with PadicPeriodRings §§4.1–4.3's `A_cris(O_C)` …", which makes PadicPeriodRings §§4.1–4.3 a cited input of a target that did not cite it on main;
- 35 locators into ČK, BMS1 and Beilinson changed from "§x.y" to "§§x.y" (N01), which are not PadicPeriodRings citations and correct nothing, and one page range corrected (BMS1 §4.4, "pp.33–44" → "pp.43–44").

Text that would be right, for instance after the paragraph on consumer repairs: "AInfCohomology (README only, 67 lines): PadicPeriodRings citations renumbered by the table below; §AI.0:integral.2 now names the identification of §PD.7's `A_crys` with PadicPeriodRings §§4.1–4.3's `A_cris(O_C)`; the BMS1 §4.4 page range is corrected." A list of the consumer roadmaps changed, by name, would serve the other folders in the same way. The title names PadicPeriodRings only; "and its consumers' citations" would say that 40-odd other folders change.

## C03 — "This repair changes two READMEs" does not describe the head

Under *Validation* the description says "This repair changes two READMEs". The head commit changes one (`TauCetiRoadmap/PadicHodgeTheory/README.md`); since `f740ae1`, the head the previous round of reviews read, four READMEs change (BreuilKisinModules, DerivedDeRhamCohomology, PadicHodgeTheory, PadicPeriodRings) and one docstring of `TauCetiRoadmap/BreuilKisinModules/Suggested.lean` is rewrapped. None is in this folder. Either name the commit the sentence refers to in words ("the repair that unified the period-line criteria changed two READMEs") or state the files changed since the description's previous state.

## N01 — 35 single-section locators are still written "§§"

Unchanged from the previous review: where one section of a source is cited, the pull request turned "§x.y" into "§§x.y", for instance in *B_dR⁺-cohomology in the étale topology and with non-unit coordinates* (§AI.6.6, line 3180) "§§6.3, p.61", "§§6.4, p.63", and "BMS1 (arXiv v3) … §§4.3, printed pp.41–43" (line 510); also "§§6.5", "§§8.1", "§§8.2", "§§8.3", "§§8.5", "§§9.1", "§§9.4", "§§5.2", "§§5.31", "§§1.16", "§§1.17", "§§2.18". The README at the merge base has the single sign in all 35 places. Restore it.

## Previous findings

- N01 — not repaired: the folder is unchanged since `f740ae1`; line 3180 still reads "ČK (arXiv v3), §§6.3, p.61". Written again as N01. (The previous report had no finding R01, …; its earlier points were all repaired at `f740ae1`.)

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| *Comparison with rational period rings* (§AI.0:period-comparison.1), route line 508, against PadicPeriodRings §4.1 as changed since `f740ae1` (quotient presentation embeds in `A[1/p]`, image `D(I)`) | `x=aξ`; `p=2, n=2,3`; `ξ=p` (not regular mod `p`) | `xⁿ/n!=aⁿξⁿ/n!`; `2γ₂(ξ)=ξ²`, `6γ₃(ξ)=ξ³`; for `ξ=p`: `p!·γ_p(X)=pᵖ` gives torsion `γ_p(X)−pᵖ/p!`, excluded by "regular modulo p". In `B_dR⁺/ξⁿ`, `ξʲ/j!=0` for `j≥n` | agree; hypothesis needed and present | none |
| *Integral crystalline coefficient interface* (§AI.0:integral.2), line 470: `A_crys` of §PD.7 is PadicPeriodRings §§4.1–4.3's `A_cris(O_C)` | both suppliers at head | DerivedDeRhamCohomology §PD.7 states the identification on `O_C` (`Crystalline.fontaineEnvelope_periodPDEnvelope`, same `θ_cris`); PadicPeriodRings §4.3: `D/J₀=O_C`, `D/J=O_C/p`, completion by `AdicCompletion` | resolves on both sides | none |
| Supplier contract, PadicPeriodRings bullet, lines 4323–4334 | each cited section at head | §1.1 `PadicFieldCompletion` general `K`; §1.9 `tateSen_H0`; §2.8 `tateSen_character` (finite or infinite `η(I_K)`); §3.1 Mathlib carriers and `K→B_dR⁺`; §4.1–4.3 canonical envelope; §5.5 `B_st`; §7.1 fixed fields; §7.2 regularity | all results present; "finite-`ℚ_p`" and "Section 2's" out of date | C01 |
| `B_st` of PadicPeriodRings §5.5 (cited at line 4331; §5.5 gained the tensor embedding since `f740ae1`) | first term; `e_K`; branch change | `log([p^♭]/p)=log(1+ξ/p)=Σ(−1)^(n+1)ξⁿ/(npⁿ)`, first term `+ξ/p`; `u_π=(u_p+const)/e` gives `N(u_π)=−1/e_K`; branch shift by `c∈K` | consistent with the contract's use | none |
| Description's migration table against the folder's 29 PadicPeriodRings citations | each old→new pair in the folder's diff | §§1.5,4.1→3.1–3.3,5.1–5.6; §3→4.1–4.3; §4.2–4.3→6.1–6.3,7.1–7.4; §2→2.1–2.8; §§1.4,2→1.7–1.9,2.1–2.8; §§1.1–1.5→1.1–1.9,3.1–3.3: all as the table | agree | none |

The rows for the untouched statements stand as in the previous review, of `f740ae1`.

- Source locators checked against the text: none new (no passage of the folder changed; the seeded sample falls wholly in untouched text).
- Cross-roadmap citations resolved: the folder's PadicPeriodRings citations (29 lines) against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head (8 layers, 42 numbered sections counted: 6+9+8+3+3+6+3+4), and §PD.7 of `TauCetiRoadmap/DerivedDeRhamCohomology/README.md` at this head.
- Library declarations opened: none; `Suggested.lean` is unchanged.
- Record: against the merge base the folder changes 67 README lines; no heading, layer, item or Lean declaration is removed or retitled; no statement of main is lost.
- Dependency check: `depcheck: 45 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/AInfCohomology/Suggested.lean`: six `sorry` warnings, nothing else. Automatic checks: all passed; run again by hand, the only non-zero count is the list of the pull request's other roadmap folders, which are its own.
- Changes outside the folder since `f740ae1`: BreuilKisinModules, DerivedDeRhamCohomology, PadicHodgeTheory and PadicPeriodRings, all the pull request's own folders.
- Open pull requests #4628 and #4629 conflict with this one in other folders' READMEs, not in this folder.

Overlap check: read CohomologyComparisons, CrystallineCohomology, PrismaticCohomologyPartIII, PrismaticCohomologyPartIV; `A_cris(O_C)` is shared in name: its owner is PadicPeriodRings §§4.1–4.3 (general envelopes: DerivedDeRhamCohomology §PD.7), and this roadmap and the four consume it.

Source independence: changed passages only: no passage of the folder changed since `f740ae1`, so 0 passages compared; largest share ck, about 830 of 1,250 source mentions; contents not compared (no layer added, removed or reordered).

Research link: The roadmap builds the `A_inf`-cohomology of Bhatt–Morrow–Scholze (2016) for smooth formal schemes over `O_C`, its semistable extension by Česnavičius–Koshikawa (2017), and the THH description of Bhatt–Morrow–Scholze (2018); README summary and sources bms1, ck, bms2.

## Not verifiable

- The description's counts "977 roadmaps", "2,326 parsed external PadicPeriodRings citations" and the 406-pull-request audit: not recomputed; they do not concern this folder alone.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers of PadicPeriodRings was applied: the folder's renumbered citations were checked by subject against the head, and no remark is raised on the numbering.
