# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4656 at cfef960)

**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines of the README that changed since `97abea8`. Accepted, with no finding, no small correction and no format note: the four changed lines are exactly the repairs the previous review's two small corrections asked for, and each new section number of PadicPeriodRings points to the section that states what is cited. The human reviewers' decision on the new numbering of PadicPeriodRings was applied; nothing else is left for a human to decide.

## Previous findings

The previous report, of `97abea8`, had no finding; its two small corrections are accounted for.

- C01 (previous) — repaired: "Sections 1.3–1.4 and 2.2–2.4 supply `periodTraceIdeal`, `senUpperBreaks` and `senTowerEstimates`. Section 1.3 owns the separate geometric reciprocity input"; "PadicPeriodRings §§1.1, 1.9, 2.8 (`PadicFieldCompletion`, `tateSen_H0`, `tateSen_H1`)".
- C02 (previous) — repaired: "Every crystalline representation is de Rham: the general `crystalline_isDeRham` theorem of PadicPeriodRings §7.3, specialized here to finite `K` without a second definition or proof."

## Verified sound

The diff since `97abea8` changes no statement of a theorem: it rewords one list entry of §R07.P5 and changes three supplier citations of PadicPeriodRings (the *Needs:* line of §R07.1.19 and two sentences of the supplier contract). The rows are for the statements those passages state or serve.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.P5 list entry: every crystalline representation is de Rham (finite `K`), from PadicPeriodRings §7.3 | `V=ℚ_p(1)`; `V=0`; supplier's generality | `D_cris(ℚ_p(1))=K₀·t⁻¹`, dim 1; `D_dR=K·t⁻¹`, dim 1 = dim V, jump −1 as the section retains. `V=0`: both 0. §7.3 states it for every `K` of its Conventions, any linear `V` | holds; finite `K/ℚ_p` is a special case of the supplier's `K`, so "specialized" is accurate | none |
| §R07.1.19 *Needs:* "PadicPeriodRings §§1.1, 1.9, 2.8 (`PadicFieldCompletion`, `tateSen_H0`, `tateSen_H1`)" | the three names in the supplier at this head; `G=μ_{p^∞}`, `G=ℚ_p/ℤ_p` | §1.1 constructs `PadicFieldCompletion`; §1.9 proves `H⁰(C(i))=K` or 0, `H¹(C(i))=0` for `i≠0`; §2.8 lists both names. `μ_{p^∞}`: `T_p⊗C=C(1)`, `dim G=1`, `dim G^D=0`; étale: `C`, `0`, `1` | each number is the section that states the object; the proof's inputs `H⁰(C(±1))=0`, `H¹(C(1))=0` are §1.9's `i≠0` case | none |
| Supplier contract: "Sections 1.3–1.4 and 2.2–2.4 supply `periodTraceIdeal`, `senUpperBreaks` and `senTowerEstimates`. Section 1.3 owns the … geometric reciprocity input" | the headings and first sentences of PadicPeriodRings §§1.3, 1.4, 2.2–2.4 | §1.3 "Reciprocity and upper-break spacing" proves senUpperBreaks; §1.4 proves periodTraceIdeal and senTowerEstimates; §2.3 reads "Use the general geometric reciprocity construction and `senUpperBreaks` of §1.3" | the owner is §1.3, as now cited; agrees with the scope bullet's "§§1.3–1.4, 2.2–2.4" | none |

Rows for untouched statements stand as in the previous review, of `97abea8`.

- Source locators checked against the text: 0. The diff changes no source locator, and none of the 15 sampled targets lies in a changed passage.
- Supplier sections opened at this head: PadicPeriodRings §§1.1, 1.3, 1.4, 1.9, 2.1, 2.3, 2.8, 7.3, and the 4 lines of its §3.1 changed since `97abea8` (the algebraic-closure lift `K̄→B_dR⁺`, cited by no changed passage here).
- Cross-roadmap citations resolved: the 3 changed citations of PadicPeriodRings; the other 51 citations of PadicPeriodRings in this README are unchanged and their section ranges exist at this head.
- Record: the 8 changed lines remove or rename no heading, layer, item id or Lean declaration; `Suggested.lean` of this folder is unchanged.
- The pull request's text: read against this head; the sentences about this roadmap ("PadicHodgeTheory and FiniteFlatGroupsAndIntegralPadicHodgeTheory consume those results", §7.3 as owner of the implications) hold, and the description states the §3.1 lift that the new commit adds.
- Dependency check: `depcheck: 48 roadmaps, 189 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 7 `sorry` warnings, nothing else.
- Files changed outside the folder since `97abea8`: 6 READMEs, all in roadmap folders named as this pull request's own; against the merge base the pull request changes 50 files, all in those folders.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicPeriodRings (their lines changed since `97abea8`: PadicPeriodRings §3.1 and 4 lines of PadicHodgeTheory); PadicPeriodRings owns the period rings, functors, rational predicates and crystalline ⇒ semistable ⇒ de Rham, and this roadmap imports their finite-`K` specializations; nothing else shared. The open pull requests listed as conflicting conflict in other folders' files only; no id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Source independence: changed passages only; the 4 changed lines are a list entry in the roadmap's own words and three supplier citations, with no prose taken from a source, so 1 passage compared with 0 sources; largest share of locators not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the README's purpose and sources place it in the theory of finite flat group schemes and p-divisible groups (Tate 1967, Raynaud 1974, Oort–Tate 1970) and integral p-adic Hodge theory (Fontaine–Laffaille 1982, Breuil 2000, Kisin 2006), used for modularity lifting and Fontaine's ramification bounds; rests on the README.

## Not verifiable

- Kisin, *Crystalline representations and F-crystals* (2006): recorded as uncertified (paywalled); no changed passage cites it.
- The 15 sampled targets' source locators: not re-read, since no changed line contains or alters a source locator.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers of PadicPeriodRings was applied: this README's changed citations were checked by subject under the new numbering, and no finding was raised for the renumbering.
