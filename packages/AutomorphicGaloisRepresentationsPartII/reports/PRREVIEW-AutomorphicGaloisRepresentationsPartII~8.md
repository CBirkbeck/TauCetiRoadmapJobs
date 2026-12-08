# Review of AutomorphicGaloisRepresentationsPartII (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `a7a9df2`, while its supplier PadicPeriodRings and the pull request's description changed. The four citations of PadicPeriodRings were read again against that roadmap at this head and each id still carries the object the sentence names; the Hodge–Tate sign convention was recomputed on the Tate line. There is no finding; three small corrections (one carried on untouched text, two on the description) and three format notes do not block. Two facts are left for the humans.

## C01 — Untouched text: the AHTW page numbers in the sources of "P-ordinary arithmetic block comparison" and "Bounded boundary comparison and degree shifting" are one more than the numbers printed on the pages

A reader who opens the preprint at the pages given lands one page late. In arXiv:2607.11763v1 the running heads give: Assumption 5.2.6 on p.73, Lemma 5.2.7 on p.74, Proposition 5.2.8 on p.75, Theorem 5.2.9 on p.76 and Remark 5.2.10 on p.77 (the README, line 2907, has pp.74–78); Lemma 5.4.12 on p.96 with its proof on p.97 (line 2865 has p.97); Theorem 5.4.13(1)–(4) on pp.97–98 (lines 2865 and 2944 have pp.98–99); Lemma 5.4.18 with its proof on pp.103–106 (lines 2866, 2907 and 2944 have pp.104–107); Remark 3.3.14 and Theorem 3.3.17 on pp.38–39 (line 2778 has pp.39–40). The lines are untouched by this pull request and may be repaired separately.

## C02 — The description does not say which roadmaps on main it revises, and for this one how much

The title names PadicPeriodRings only, and the description says that the pull request "updates the affected roadmap and Suggested.lean citations" without naming them; AutomorphicGaloisRepresentationsPartII appears only in the table of other open pull requests. A reader of this roadmap cannot tell from the text that it is revised. What the head shows: four lines of its README change (lines 112, 119, 172 and 3990), each replacing `PadicPeriodRings §§4.1–4.3` (once `§§4.2–4.3`) by `§§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4` (once `§§6.1–6.3, 7.1–7.4`); no heading, statement, source locator or Lean declaration changes. A sentence that lists the consumer roadmaps revised, with "citations of PadicPeriodRings only" where that is all, would be right.

## C03 — "This repair changes two READMEs" describes an earlier head

Under Validation the description says "This repair changes two READMEs". The commit at this head changes one file, `TauCetiRoadmap/PadicHodgeTheory/README.md` (6 lines); the commit before it is the one that changes two (PadicHodgeTheory and PadicPeriodRings). Either name the commits the sentence covers or write what the last repair changes.

## N01 — Untouched text: after "Throughout this target," the next word is lowercased even when it is a name

Lines 963 ("mantovan’s"), 1064 ("shin"), 1375 and 1900 ("cH"), 1469 and 1479 ("hLTT") and 1973 ("aG2.1a") should read Mantovan’s, Shin, CH, HLTT and AG2.1a.

## N02 — Untouched text: "LanglandsParameterStacks LP1.7–LP1.8 and LP4.1–LP4.3" (lines 2390, 2460, 4025) uses a prefix that roadmap's headings do not carry

On main its headings are `### 1.7`, `### 1.8` and `### 4.1`–`### 4.3`. Writing `LanglandsParameterStacks §§1.7–1.8 and 4.1–4.3` would let the citation resolve.

## N03 — "dimension predicates of PadicPeriodRings §§6.1–6.3, 7.1–7.4" (line 119) uses a name the supplier no longer gives its predicates

PadicPeriodRings §7.3 at this head defines the crystalline, semistable and de Rham predicates by bijectivity of the comparison maps and proves dimension equality as a criterion for finite-dimensional continuous `V`. On the domain of line 119 (`K` and `E` finite, `V` finite-dimensional and continuous) the two agree, so nothing is false; "comparison-isomorphism predicates and their dimension criteria" would match the supplier's words.

## Previous findings

- none: the previous report (of `a7a9df2`) had no finding. Its small correction C01 and its format notes N01 and N02, all on text this pull request does not touch, are not repaired and are carried above under the same numbers.

<details><summary>What was checked</summary>

- The folder has 0 changed lines since `a7a9df2`; against the merge base `e13c39f` the change is still the four citation lines of `README.md`. The pull request changes no file outside the roadmap folders it owns.
- Between `a7a9df2` and this head the suppliers changed: PadicPeriodRings (README, 288 lines), PadicHodgeTheory (26), FiniteFlatGroupsAndIntegralPadicHodgeTheory, CrystallineCohomology, PhiGammaModulesAndIwasawaCohomology and WeightsInEtaleCohomology. Every section of them that this README's changed passages and their *Needs:* lines cite was found again by its heading at this head, and PadicPeriodRings §§3.1–3.3, 5.1, 5.5, 5.6, 6.1–6.3 and 7.1–7.4 were read in full.
- The automatic checks all pass on this head. The dependency check reports no upward or cyclic supplier. `Suggested.lean` is unchanged and elaborates with `sorry` as its only warning.
- The title and description were read against the head: the count of eight layers and 42 sections, the layer titles, the section-number table (old §4.1 → §§3.1–3.3 and 5.1–5.6, §4.2 → §§6.1–6.3, §4.3 → §§7.1–7.4), the merge base `e13c39f`, and the statement that the Lean changes of the pull request are confined to comments were each compared with the head and hold; C02 and C03 are what does not.
- The seeded sample lies outside the changed passages; its AHTW locators were read in the previous review and were not reread.

</details>

## Verified sound

| Statement (head line) | Instance tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| *Needs:* PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 (112, 172) | each id against the supplier's headings at this head | 3.1 `B_dR⁺`, `B_dR`; 5.1 `B_cris`; 5.5 `B_st`; 5.6 topologies; 6.1–6.3 functors; 7.1 fixed fields; 7.2 regularity; 7.3 predicates; 7.4 exact sequence; 16 of 16 headings exist | resolves |
| "invariant functors and dimension predicates of §§6.1–6.3, 7.1–7.4, carrying the commuting `E`-action" (119) | `K`, `E` finite over `ℚ_ℓ`, `V` finite-dimensional continuous | 6.1 defines `D_cris, D_st, D_dR`; 6.2 keeps the action of any `ℚ_p`-algebra `E`; 7.3 predicate = `α` bijective, equivalent to dimension equality on this domain | resolves; wording N03 |
| Supplier contract: "supply `B_cris, B_st, B_dR` and their actual invariant functors and admissibility predicates" (3990) | three rings, three predicates | rings at 5.1, 5.5, 3.1; functors 6.1; crystalline, semistable, de Rham predicates all in 7.3 | resolves |
| Convention `HT(ε)=−1`, label `h` counts `gr^h D_dR` (121–123; Check 163) | Tate line `ℚ_p(1)` | supplier §7.3 Check: period `t⁻¹`, `φ=p⁻¹σ`, jump −1; §7.4: `ℚ_p(n)` jump `−n`; here label −1, Frobenius `ℓ⁻¹`, `N=0` | agree |
| Check: Tate-curve extension semistable with `N≠0`, not crystalline (165) | rank 2 | `dim D_st=2`; §6.2: `D_cris=D_st^{N_p=0}`, dimension 1; §7.3 criterion: 1 ≠ 2, so not crystalline | consistent |
| Check: trivial `E`-line gives `D_dR=K⊗E`, jump 0 (161) | `V=E` trivial | §7.4 Check: trivial representation has `D_dR=K`; `E` over `ℚ_ℓ` gives `K⊗_{ℚ_ℓ}E`; period `t⁰`, jump 0 | agree |
| "PadicHodgeTheory §§3.3–3.5's exact, strict filtered tensor/dual comparisons" (120) | §§3.3–3.5 at this head | §3.3: de Rham functor exact, strict, preserves tensors and duals; §3.5 now imports crystalline ⇒ semistable ⇒ de Rham from PadicPeriodRings §7.3 | still supplied |

The rows of the previous review for untouched statements (the two sampled targets, the corrected condition at `v∉S`, the two declarations of `Suggested.lean`) stand as in the previous review, of `a7a9df2`.

- Source locators checked against the text: 0 this round (no locator changed); C01 is carried from the previous review's reading of AHTW.
- Library declarations opened: 0 (no Lean line changed).
- Cross-roadmap citations resolved: the 4 changed citations (16 section ids of PadicPeriodRings at this head); headings of PadicHodgeTheory §§3.2–3.5, 4.3, 5.1, FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.3.0–R07.3.3, CrystallineCohomology CR.6, PhiGammaModulesAndIwasawaCohomology §§1.1–1.2, WeightsInEtaleCohomology §3.10, NeronModelsAndSemistableAbelianVarieties §5.3 found at this head.
- Record: no heading, layer or item of this README changed; all 10 layers of the merge base remain.
- Automatic checks: all pass. Dependency check output: `depcheck: 45 roadmaps, 192 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AutomorphicGaloisRepresentationsPartII/Suggested.lean` gives `sorry` warnings at lines 42 and 89 and nothing else.
- Open pull requests that change this roadmap: #3925 merges cleanly with this one; the others (#4172, #4186, #4189, #4349, #4355, #4396, #4628, #4629) conflict in other folders' files only. No id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap.
- Overlap check: read ModularityAndLanglandsExtensions, IgusaVarietiesAndTorsionConcentration, PotentialAutomorphyInfrastructurePartII, PotentialAutomorphyInfrastructure; nothing shared. The change adds no object; the period rings, functors and predicates it cites are owned by PadicPeriodRings.

Source independence: changed passages only. 4 passages compared (the four rewritten citation lines, which are lists of section ids) with 0 sources, none shared; largest share ACC+, 28 of 151 source parentheticals; no layer added, removed or reordered, so contents not compared.

Research link: the roadmap constructs the Galois representations of regular algebraic cuspidal `GL_n` representations over CM and totally real fields and their local–global compatibility: Harris–Lan–Taylor–Thorne, Chenevier–Harris, Shin, Caraiani, Varma, ACC+ (2023), AHTW (2026). Rests on the README's summary and bibliography and on AHTW §§1.2, 5.2, 5.4.

## Not verifiable

- Hevesi's Corollary 4.25, Theorem 4.27, Lemma 4.28 and Remark 4.29, and ACC+ Theorems 2.3.3, 2.3.5 and 2.3.7 with their journal pages: not opened in this round (the sample lies outside the changed passages).
- The description's statements about its own validation runs and its audit of the open pull requests (the 406-pull-request snapshot, the 2,326 resolved citations): not rerun here.

## Source issues

- **Misprint** in AHTW at Proposition 5.2.8, condition 1, printed p.75 (repeated in Theorem 5.4.13, printed p.97): the source says that for `v∉S` of residue characteristic `l`, `l` is unramified in `F` and `S` contains an `l`-adic place, or `l` splits in an imaginary quadratic subfield; it should be that `S` contains no `l`-adic place; affects a stated result.

## For the human reviewers

- **Decision applied.** The renumbering of PadicPeriodRings stands by the human reviewers' decision of 2026-12-08; this folder's four citations were checked against the new numbers by subject and do nothing beyond following them.
- **Merge order.** #3925 also changes this roadmap's README and merges cleanly with this head; its four citation lines carry the old ids, so whichever merges second brings them to the new numbers (the description says this pull request does not edit other branches).
- **Scope.** The comparisons at the coefficient prime in Layer AG2.6 rest on AHTW, arXiv:2607.11763v1 (July 2026), which the README's bibliography calls an unrefereed preprint.
