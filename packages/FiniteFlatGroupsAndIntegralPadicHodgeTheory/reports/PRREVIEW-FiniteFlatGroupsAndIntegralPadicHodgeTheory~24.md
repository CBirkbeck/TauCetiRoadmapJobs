# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `30a5c54`, so this round read the pull request's title and description against the folder's change and re-read the sections of PadicPeriodRings that the README cites, several of which changed since. Accepted, with no finding: every citation still points to a section that states what is cited, and the description's sentences about this roadmap hold at this head. The two small corrections of the previous review are not yet made and are written again; neither blocks. The human reviewers' decision on the new numbering of PadicPeriodRings was applied; nothing else is left for a human to decide.

## C01 — Three pointers into PadicPeriodRings name the section that compares an object, not the one that states it

A reader who opens the cited section finds a sentence sending them elsewhere. In the PadicPeriodRings bullet of the supplier contracts (lines 9022–9024): "Sections 1.4 and 2.2–2.4 supply `periodTraceIdeal`, `senUpperBreaks` and `senTowerEstimates`. Section 2.3 owns the separate geometric reciprocity input over algebraically closed residue fields". At this head PadicPeriodRings §1.3 (*Reciprocity and upper-break spacing*) gives the geometric reciprocity construction at general `K` and proves senUpperBreaks; its §2.3 opens "Use the general geometric reciprocity construction and `senUpperBreaks` of §1.3" and adds only base-change compatibility. The scope bullet of this README (line 8783) already has it right: "§§1.3–1.4, 2.2–2.4". Likewise the *Needs:* line of §R07.1.19 (line 1324) cites "§§2.1, 2.8 (`PadicFieldCompletion`, …)", while `PadicFieldCompletion` is constructed in §1.1 and §2.1 only uses it and compares it with Mathlib's `ℂ_p`.

The smallest change: "Sections 1.3–1.4 and 2.2–2.4 supply …", "Section 1.3 owns the separate geometric reciprocity input …", and "PadicPeriodRings §§1.1, 2.8" on the *Needs:* line. The Tate–Sen names are correctly placed in §2.8. With these three numbers changed, the description's sentence that the subjects of the migrated citations were checked, not only their resolution, holds for this folder as well; its own migration table already sends the completed field to §1.1 and the ramification prerequisites to §§1.3–1.5.

## C02 — The list entry for `crystalline_isDeRham` in §R07.P5 no longer states the implication

The list after "They are:" (lines 1106–1113) explains each of the six names in words; its last entry reads "The general `crystalline_isDeRham` theorem supplied by PadicPeriodRings §7.3, specialized here without a second definition or proof", which explains the name by the name. The entry at the merge base said that crystalline implies de Rham. Keeping the statement beside the attribution would restore it, for example: "Every crystalline representation is de Rham: the general theorem of PadicPeriodRings §7.3, specialized here to finite `K`, with no second proof."

## Previous findings

The previous report, of `30a5c54`, had no finding; its two small corrections are accounted for.

- C01 (previous) — not repaired: "Sections 1.4 and 2.2–2.4 supply `periodTraceIdeal`, `senUpperBreaks` and `senTowerEstimates`. Section 2.3 owns the separate geometric reciprocity input"; "§§2.1, 2.8 (`PadicFieldCompletion`, …)". Written again as C01.
- C02 (previous) — not repaired: "The general `crystalline_isDeRham` theorem supplied by PadicPeriodRings §7.3, specialized here without a second definition or proof." Written again as C02.

## Verified sound

The folder's diff since `30a5c54` is empty, so it changes no statement; the rows are for statements whose cited supplier text changed since, and for the two corrections.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.P5: `crystalline_isDeRham` imported from PadicPeriodRings §7.3, specialized to finite `K/ℚ_p` | `V=ℚ_p(1)`, ramified `K`; `V=0`; trivial `V=ℚ̄_p`; Tate curve for the converse | `ℚ_p(1)`: `D_cris=K₀t⁻¹`, `D_dR=Kt⁻¹`, dims 1=1. `V=0`: `0→0`. `ℚ̄_p`: both maps tensor associativity. Tate curve: 1<2, only ⇒ claimed | §7.3 at this head states it for every `K` of its Conventions and every linear `V`; route now through §§5.4–5.5 embeddings and §7.2 injectivity | none |
| §R07.4.1: "`B⁺_st ⊂ B_st` (PadicPeriodRings §5.5) is taken with the element `log[π̃]`" | `π=p`, `e=1`; `π^e=p·v`, `e>1` | §5.5: `N_p(u)=−1`, `u_π↦log_dR([π^♭]/π)+ℓ_c(π)`, `N_p(u_π)=−1/e`; with `N=eN_p`, `N(u_π)=−1` for every `e`; `e=1` gives `N_p(u)=−1` again | resolves; §5.5 now also states the tensor embedding | none |
| Supplier bullet: "Sections 1.4 and 2.2–2.4 supply … `senUpperBreaks` …; Section 2.3 owns … geometric reciprocity" | headings and first sentences of §§1.3, 1.4, 2.3; cyclotomic `ℤ₂`-tower over `ℚ₂(ζ₄)` | senUpperBreaks and general reciprocity: §1.3 (its Check: spacing `ord_K(2)=2`, not 1). periodTraceIdeal, senTowerEstimates: §1.4. §2.3: compatibility only | two numbers off | C01 |
| §R07.1.19 *Needs:* "§§2.1, 2.8 (`PadicFieldCompletion`, `tateSen_H0`, `tateSen_H1`)" | twists `j=−1,0,1` of the proof sketch | §2.8: `C(i)^{G_K}=K` for `i=0`, 0 otherwise; `H¹(C(i))=0` for `i≠0`. `PadicFieldCompletion` constructed in §1.1; §2.1 "Use `PadicFieldCompletion` … of §§1.1–1.2" | Tate–Sen resolves; one number off | C01 |
| §R07.P5 list entry for `crystalline_isDeRham` | merge-base wording against head | base: "Crystalline implies de Rham, through the canonical embedding"; head names the theorem only | statement dropped from the entry | C02 |
| Description: "PadicHodgeTheory §§3.3, 3.5 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P5 import those general results; neither redefines or reproves the implication" | §R07.P5 at head | "Import `crystalline_isDeRham` from PadicPeriodRings §7.3 … this roadmap does not own or reprove the implication" | holds | none |
| Description's migration table against the 75 changed lines of this README | old §2, §3, §4.1, §4.2, §4.3, §§1–2 | §2→§§2.1–2.8; §3→§§4.1–4.3; §4.1→§§3.1–3.3, 5.1–5.6; §4.2→§§6.1–6.3; §4.3→§§7.1–7.4; §§1–2→§§0.4–0.6, 1.1–1.9, 2.1–2.8, 3.1–3.3: each as the table maps it | holds | none |

Rows for untouched statements stand as in the previous review, of `30a5c54`.

- Source locators checked against the text: 0 (the folder's diff is empty; none of the 15 sampled targets lies in a changed passage or is cited by one).
- Supplier sections opened at this head: PadicPeriodRings §§1.1, 1.3, 1.4, 2.1, 2.3, 2.8, 5.5, 7.2, 7.3, and the full diff of its README since `30a5c54` (its section numbers and headings are unchanged; §5.5 gained the semistable tensor embedding, §7.2 the stable-period-line package).
- Cross-roadmap citations resolved: every name this README attaches to a PadicPeriodRings section (`PadicFieldCompletion`, `periodTraceIdeal`, `senUpperBreaks`, `senTowerEstimates`, `tateSen_H0`, `tateSen_H1`, `generalBasePeriodRings`, `crystalline_isDeRham`) located again; 3 pointers one section off (C01). The 17 ids of this roadmap that the lines changed in PadicHodgeTheory and SelmerIwasawaCohomology cite (§§R07.P2–R07.P5a, R07.P7.1–R07.P7.3, R07.3.0, R07.3.3a, …) each head one section here.
- Record: against the merge base `e13c39f` no heading, layer, item id or Lean declaration is removed or renamed; 151 changed lines, all in the README, all citations of PadicPeriodRings or the §R07.P5 import.
- The pull request's text: title and description read against the folder's change; no sentence about this roadmap is contradicted by the head, and the change to this folder (citations brought to the new numbers; §R07.P5 imports the implication) is stated. `Suggested.lean` of this folder is unchanged, as the description says of Lean content.
- Dependency check: `depcheck: 45 roadmaps, 166 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 7 `sorry` warnings, nothing else.
- Files changed by the pull request against its merge base: 48, all in the roadmap folders named for it; 6 changed since `30a5c54`, none in this folder.

Overlap check: read PadicPeriodRings, PadicHodgeTheory, BreuilKisinModules (PadicPeriodRings §§5.5, 7.2, 7.3 in full at this head; the changed lines of the other two); PadicPeriodRings owns the period rings, functors, rational predicates, the semistable tensor embedding and crystalline ⇒ semistable ⇒ de Rham, and this roadmap imports their finite-`K` specializations; nothing else shared. The open pull requests listed as conflicting conflict in other folders' files only; no id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Source independence: changed passages only; the folder's diff since `30a5c54` is empty, so 0 passages compared; largest share of locators not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the README's purpose and sources place it in the theory of finite flat group schemes and p-divisible groups (Tate 1967, Raynaud 1974, Oort–Tate 1970) and integral p-adic Hodge theory (Fontaine–Laffaille 1982, Breuil 2000, Kisin 2006), used for modularity lifting and Fontaine's ramification bounds; rests on the README.

## Not verifiable

- Kisin, *Crystalline representations and F-crystals* (2006): recorded as uncertified (paywalled); no changed passage cites it.
- The 15 sampled targets' source locators: not re-read, since the folder did not change.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers of PadicPeriodRings was applied: this README's citations were checked by subject under the new numbering, and no finding was raised for the renumbering.
