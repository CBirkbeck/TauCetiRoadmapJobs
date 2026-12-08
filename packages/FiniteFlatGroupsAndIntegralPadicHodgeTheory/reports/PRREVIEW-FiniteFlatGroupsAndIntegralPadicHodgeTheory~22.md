# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the 45 lines changed since `18b4017`: accepted, with no finding. §R07.P5 now imports crystalline ⇒ de Rham from PadicPeriodRings §7.3 instead of proving it a second time, which settles the ownership question of the previous review, and the supplier-contract bullet uses the supplier's present numbering; every changed citation was read against PadicPeriodRings at this head. Two small corrections remain, none blocking: two pointers name the supplier's comparison section where its neighbour states the object, and the list entry for the imported implication no longer says what the implication is. Nothing is left for a human to decide.

## C01 — Three pointers into PadicPeriodRings name the section that compares an object, not the one that states it

A reader who opens the cited section finds a sentence sending them elsewhere. In the PadicPeriodRings bullet of the supplier contracts (lines 9022–9024): "Sections 1.4 and 2.2–2.4 supply `periodTraceIdeal`, `senUpperBreaks` and `senTowerEstimates`. Section 2.3 owns the separate geometric reciprocity input over algebraically closed residue fields". At this head PadicPeriodRings §1.3 (*Reciprocity and upper-break spacing*) constructs the geometric reciprocity map over algebraically closed residue fields and proves senUpperBreaks; its §2.3 opens "Use the general geometric reciprocity construction and `senUpperBreaks` of §1.3" and adds only base-change compatibility. The scope bullet of this README (line 8783) already has it right: "§§1.3–1.4, 2.2–2.4". Likewise the *Needs:* line of §R07.1.19 (line 1324) cites "§§2.1, 2.8 (`PadicFieldCompletion`, …)", while `PadicFieldCompletion` is constructed in §1.1 and §2.1 only uses it and compares it with Mathlib's `ℂ_p`.

The smallest change: "Sections 1.3–1.4 and 2.2–2.4 supply …", "Section 1.3 owns the separate geometric reciprocity input …", and "PadicPeriodRings §§1.1, 2.8" on the *Needs:* line. The Tate–Sen names are correctly placed in §2.8.

## C02 — The list entry for `crystalline_isDeRham` in §R07.P5 no longer states the implication

The list after "They are:" (lines 1106–1113) explains each of the six names in words; its last entry now reads "The general `crystalline_isDeRham` theorem supplied by PadicPeriodRings §7.3, specialized here without a second definition or proof", which explains the name by the name. The entry at the merge base said that crystalline implies de Rham. Keeping the statement beside the new attribution would restore it, for example: "Every crystalline representation is de Rham: the general theorem of PadicPeriodRings §7.3, specialized here to finite `K`, with no second proof."

## Previous findings

The previous report, of `18b4017`, had no finding; its small corrections, format notes and first question are accounted for.

- C01 (previous) — repaired: "Sections 1.4 and 2.2–2.4 supply `periodTraceIdeal` …", "Sections 4.1–4.3 supply the canonical `O_C` envelope", "Sections 3.1–3.3, 5.1–5.6, 6.1–6.3 and 7.1–7.4 supply the crystalline and semistable carriers". The supplier has since placed senUpperBreaks in §1.3 (C01 above).
- C02 (previous) — repaired: the supplier-contract bullet now uses the present numbering, so the description's sentence about corrected supplier tables holds for this folder.
- N01 (previous) — repaired: "…, 3.1–3.3; §R07.P2" at all four places.
- N02 (previous) — repaired: "PadicPeriodRings §5.5 (`B_st`)" three times; "§§2.1, 2.8 (`PadicFieldCompletion`, `tateSen_H0`, `tateSen_H1`)" (the first number is in C01 above).
- Question on the owner of crystalline ⇒ de Rham — answered: "Import `crystalline_isDeRham` from PadicPeriodRings §7.3 … this roadmap does not own or reprove the implication."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §R07.P5: `crystalline_isDeRham` imported from PadicPeriodRings §7.3 and specialized to finite `K/ℚ_p` | `V=ℚ_p(1)`, ramified `K`; `V=0`; Tate curve for the converse | `ℚ_p(1)`: `D_cris=K₀t⁻¹`, `D_dR=Kt⁻¹`, both dim 1 = dim V. `V=0`: both maps `0→0`. Tate curve: dim `D_cris`=1<2=dim `D_dR`; only ⇒ is claimed | §7.3 states it for every `K` of its Conventions and every linear `V`; finite `K` is a case | none |
| §R07.P5: predicates "defined by their comparison-map isomorphisms, with dimension equality as a theorem on finite-dimensional continuous representations" | trivial `V=ℚ̄_p`; `V=ℚ_p(1)` | `ℚ̄_p`: `α_cris` is tensor associativity, an isomorphism, though `dim_{ℚ_p}V=∞`; `ℚ_p(1)`: 1=1. §7.3 restricts the dimension criterion to finite-dimensional continuous `V` | agrees with §7.3 | none |
| §R07.P5 list entry for `crystalline_isDeRham` | merge-base wording against head | base: "Crystalline implies de Rham, through the canonical embedding"; head: names the theorem only | statement dropped from the entry | C02 |
| §R07.1.19 *Needs:* "§§2.1, 2.8 (`PadicFieldCompletion`, `tateSen_H0`, `tateSen_H1`)" | twists `j=−1, 0, 1` used by the proof sketch | §2.8: `C(i)^{G_K}=K` for `i=0`, `0` otherwise; `H¹(C(i))=0` for `i≠0`. Sketch needs `H⁰(C(−1))=0`, `H¹(C(1))=0=H⁰(C(1))`. `PadicFieldCompletion` constructed in §1.1 | Tate–Sen resolves; one number off | C01 |
| "PadicPeriodRings §5.5 (`B_st`)" in §§R07.4.1 and R07.4.28 | `N` on `u`; `e=ord_K(p)` | §5.5: `B_st=B_cris[u]`, `N_p(u)=−1`, `φ(u)=pu`, `N=eN_p`, branch-dependent `B_st→B_dR`; README takes `B_st` with `log[π̃]` | resolves | none |
| Supplier bullet: "Sections 1.4 and 2.2–2.4 supply `periodTraceIdeal`, `senUpperBreaks` and `senTowerEstimates`"; "Section 2.3 owns … geometric reciprocity" | `ℚ₂(√2)/ℚ₂`, `e=2`, `d=3`; headings of §§1.3, 2.3 | §1.4: `⌊3/2⌋=1`, `⌊4/2⌋=2`, matching `Tr(O_L)=2ℤ₂`, `Tr(𝔪_L)=4ℤ₂`. senUpperBreaks and reciprocity over closed residue fields: §1.3; §2.3 is compatibility | trace ideal and tower resolve; two numbers off | C01 |
| Supplier bullet: "§§1.1–1.2, 1.6, 1.9, 2.1, 2.8, 3.1–3.3 supply `C_p`, …, `tateSen_H0` and `tateSen_H1`" | each name against its section | action §1.1; fixed points §1.2; normalized traces, almost étale §1.6; Tate `H⁰`, `H¹` §1.9; `ℂ_p` comparison §2.1; Tate–Sen §2.8; `B_dR`, `t` §§3.1–3.3 | resolves | none |
| Scope bullet: "§§1.3–1.4, 2.2–2.4 supply the trace-ideal formula, upper-break spacing, Sen tower estimates and their base-change comparisons" | cyclotomic `ℤ₂`-tower over `ℚ₂(ζ₄)` | §1.3 Check: eventual spacing `ord_K(2)=2`, not 1; §§2.2–2.4 are the comparisons | resolves | none |

Rows for untouched statements stand as in the previous review, of `18b4017`.

- Source locators checked against the text: 0 (the diff changes no source locator; none of the 15 sampled targets lies in a changed passage or is cited by one).
- Supplier sections opened at this head: PadicPeriodRings §§1.3, 1.4, 2.1–2.4, 2.8, 4.1–4.3, 5.5, 7.3; its headings on `main` for the former numbering.
- Cross-roadmap citations resolved: all 22 added lines; every line of the README naming PadicPeriodRings re-read (54 lines); 3 pointers one section off (C01).
- Record: against the merge base no heading, layer, item id or Lean declaration is removed or renamed; §R07.P5 keeps its id and subject, and its implication is now cited from its owner.
- Other roadmaps citing §R07.P5 (SmallRamificationAndAbelianVarietyBaseCases, PeriodsAndSpecialValues, PadicFamilies) cite it for realizations and predicates, which it still supplies.
- Dependency check: `depcheck: 45 roadmaps, 204 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 7 `sorry` warnings, nothing else; the file is unchanged.
- Files changed by the pull request against its merge base: 48, all in the roadmap folders named for it.

Overlap check: read PadicPeriodRings, PadicHodgeTheory, BreuilKisinModules (PadicPeriodRings §7.3 in full at this head; the others as in the previous review); PadicPeriodRings owns the period rings, functors, rational predicates and crystalline ⇒ semistable ⇒ de Rham, and this roadmap imports their finite-`K` specializations; nothing else shared. The open pull requests listed as conflicting conflict in other folders' files only; no id this README cites is dropped by an open pull request.

Source independence: changed passages only; 22 added lines compared, all citations of another roadmap's sections with no prose from any source, none shared; largest share of locators not recounted and contents not compared, since the diff adds, removes or reorders no layer.

Research link: the README's purpose and sources place it in the theory of finite flat group schemes and p-divisible groups (Tate 1967, Raynaud 1974, Oort–Tate 1970) and integral p-adic Hodge theory (Fontaine–Laffaille 1982, Breuil 2000, Kisin 2006), used for modularity lifting and Fontaine's ramification bounds; rests on the README.

## Not verifiable

- Kisin, *Crystalline representations and F-crystals* (2006): recorded as uncertified (paywalled); no changed passage cites it.
- The 15 sampled targets' source locators: not re-read, since none lies in a passage this change touches.

## Source issues

- none

## For the human reviewers

- none
