# Review of FiniteFlatGroupsAndIntegralPadicHodgeTheory (pull request #4656 at 97abea8)

**Verdict:** accepted

**Summary.** An incremental re-review of the 39 lines of the README that changed since `dbc05b1`. Accepted, with no finding: every changed line replaces "ModularCurves Layer 0C" by "Layers 0C and 0.10" (or adds that citation to a *Needs:* line), it is the text of main arriving through the merge, and both labels resolve in ModularCurves to the sections that state the finite quotients cited. The two small corrections of the previous review are not yet made and are written again; neither blocks. The human reviewers' decision on the new numbering of PadicPeriodRings was applied; nothing else is left for a human to decide.

## C01 — Three pointers into PadicPeriodRings name the section that compares an object, not the one that states it

A reader who opens the cited section finds a sentence sending them elsewhere. In the PadicPeriodRings bullet of the supplier contracts (lines 9023–9024): "Sections 1.4 and 2.2–2.4 supply `periodTraceIdeal`, `senUpperBreaks` and `senTowerEstimates`. Section 2.3 owns the separate geometric reciprocity input over algebraically closed residue fields". At this head PadicPeriodRings §1.3 (*Reciprocity and upper-break spacing*) gives the geometric reciprocity construction at general `K` and proves senUpperBreaks; its §2.3 uses that construction and adds only base-change compatibility. The scope bullet of this README already has "§§1.3–1.4, 2.2–2.4". Likewise the *Needs:* line of §R07.1.19 (line 1324) cites "§§2.1, 2.8 (`PadicFieldCompletion`, …)", while `PadicFieldCompletion` is constructed in §1.1 and §2.1 only uses it and compares it with Mathlib's `ℂ_p`.

The smallest change: "Sections 1.3–1.4 and 2.2–2.4 supply …", "Section 1.3 owns the separate geometric reciprocity input …", and "PadicPeriodRings §§1.1, 2.8" on the *Needs:* line. The Tate–Sen names are correctly placed in §2.8. With these three numbers changed, the description's sentence that the migrated citations were checked by subject holds for this folder as well.

## C02 — The list entry for `crystalline_isDeRham` in §R07.P5 no longer states the implication

The list after "They are:" explains each of the six names in words; its last entry (line 1113) reads "The general `crystalline_isDeRham` theorem supplied by PadicPeriodRings §7.3, specialized here without a second definition or proof", which explains the name by the name. The entry at the merge base said that crystalline implies de Rham. Keeping the statement beside the attribution would restore it, for example: "Every crystalline representation is de Rham: the general theorem of PadicPeriodRings §7.3, specialized here to finite `K`, with no second proof."

## Previous findings

The previous report, of `dbc05b1`, had no finding; its two small corrections are accounted for.

- C01 (previous) — not repaired: "Sections 1.4 and 2.2–2.4 supply `periodTraceIdeal`, `senUpperBreaks` and `senTowerEstimates`. Section 2.3 owns the separate geometric reciprocity input"; "§§2.1, 2.8 (`PadicFieldCompletion`, …)". Written again as C01.
- C02 (previous) — not repaired: "The general `crystalline_isDeRham` theorem supplied by PadicPeriodRings §7.3, specialized here without a second definition or proof." Written again as C02.

## Verified sound

The diff since `dbc05b1` changes no statement: it changes 19 supplier citations of ModularCurves (in §§R07.1.5, R07.1.9, R07.1.10, R07.1.20, R07.1.20a, R07.G1, R07.G8, R07.6.7, three *Dependencies* paragraphs, the scope bullet and the supplier contract). The rows are for the statements those citations serve.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| "ModularCurves Layers 0C and 0.10 (fppf quotients by finite locally free subgroups)", scope bullet and 18 other places | label table and §0.10 of ModularCurves at this head; `𝔾_m/μ_p` over `𝔽_p` | "Layer 0C → Layer 0.3" (finite quotients and torsors, equivalence-relation quotient); §0.10: quotient of `G` by closed finite locally free `C`, representable for `G` affine. Its Check: `t↦t^p`, degree `p`, kernel `μ_p` | both labels resolve to the section that states what is cited | none |
| §R07.1.20a: `Q[p^n] = P_n/H`, `P_n=[p^n]⁻¹(H) ⊆ G[p^{n+N}]`, "of rank `p^{nh}`" | `G=μ_{p^∞}`, `H=μ_p`, `N=1`; `H=0`; general `|H|=p^m` | `rank P_n = p^{nh}·p^m`, quotient `p^{nh}`. `μ`: `P_n=μ_{p^{n+1}}`, `P_n/μ_p ≅ μ_{p^n}` by `t↦t^p`, rank `p^n`, `h=1`. `H=0`: `Q=G` | holds; `P_n`, `H` finite locally free, so §0.10 applies | none |
| §R07.1.5 (ii): `G_{v+t}/G_v → G_t` a monomorphism of equal rank | `v=t=1`, `h=1` (`μ_{p²}/μ_p→μ_p`); `v=0` | quotient rank `p^{(v+t)h}/p^{vh}=p^{th}`; target `p^{th}`. `μ_{p²}/μ_p`: rank `p`, map `t↦t^p` onto `μ_p`. `v=0`: identity | holds; quotient by the finite locally free `G_v` is §0.10's | none |
| §R07.1.20: `𝒢/ℋ` for the closure `ℋ` of `H ⊆ 𝒢_K` over a DVR | `H=0`; `H=𝒢_K`; `𝒢=μ_p×ℤ/p` over `ℤ_p`, `H=μ_{p,K}` | `H=0`: `ℋ` the unit section, quotient `𝒢`. `H=𝒢_K`: `ℋ=𝒢`, quotient trivial. Product: `ℋ=μ_p`, quotient `ℤ/p`, ranks `p·p=p²` | holds; `ℋ` finite flat over a DVR is finite locally free, as §0.10 requires | none |
| §R07.6.7 *Needs:* gains "ModularCurves Layers 0C and 0.10" | the model-closure bullets of the section | surjective image: "quotient by the closure of the generic kernel"; the section's source line already cites the same layers for "closure and finite flat quotients" | the *Needs:* line now lists what the route uses | none |

Rows for untouched statements stand as in the previous review, of `dbc05b1`.

- Source locators checked against the text: 0. The diff changes no source locator; of the 15 sampled targets only "Admissible global models" (§R07.G1) lies in a section the diff touches, and there only its *Needs:* line changed.
- Supplier sections opened at this head: ModularCurves §§0.3, 0.10 and its table *Labels used by other roadmaps*; the 5 lines of PadicPeriodRings §7.2 changed since `dbc05b1` (a proof route, cited by no changed passage here).
- Cross-roadmap citations resolved: the 19 changed citations of ModularCurves; no citation "Layer 0C" for a finite quotient is left without "0.10". ModularCurves, PadicPeriodRings and this folder are the same on the content repository's main as at the merge base `0898baf`, apart from this pull request's own changes.
- Record: against the merge base `0898baf` the folder differs by 151 lines of the README (75 insertions, 76 deletions), none of them among the 39 lines of this round, which are main's text; no heading, layer, item id or Lean declaration is removed or renamed.
- The pull request's text: read against this head; "The branch includes current upstream `main` at `0898baf`" holds, and no sentence about this roadmap is contradicted. `Suggested.lean` of this folder is unchanged.
- Dependency check: `depcheck: 47 roadmaps, 185 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 7 `sorry` warnings, nothing else.
- Files changed by the pull request against its merge base: 50, all in the roadmap folders named for it.

Overlap check: read PadicHodgeTheory, BreuilKisinModules, PadicPeriodRings (their lines changed since `dbc05b1`: only PadicPeriodRings §7.2, a proof route); PadicPeriodRings owns the period rings, functors, rational predicates and crystalline ⇒ semistable ⇒ de Rham, and this roadmap imports their finite-`K` specializations; ModularCurves owns the finite quotients cited in the changed lines; nothing else shared. The open pull requests listed as conflicting conflict in other folders' files only; no id this README cites is dropped by an open pull request, and none is defined only by an open revision.

Source independence: changed passages only; the 39 changed lines are supplier citations with no prose taken from a source, so 0 passages compared with 0 sources; largest share of locators not recounted and contents not compared, since no layer is added, removed or reordered.

Research link: the README's purpose and sources place it in the theory of finite flat group schemes and p-divisible groups (Tate 1967, Raynaud 1974, Oort–Tate 1970) and integral p-adic Hodge theory (Fontaine–Laffaille 1982, Breuil 2000, Kisin 2006), used for modularity lifting and Fontaine's ramification bounds; rests on the README.

## Not verifiable

- Kisin, *Crystalline representations and F-crystals* (2006): recorded as uncertified (paywalled); no changed passage cites it.
- The 15 sampled targets' source locators: not re-read, since no changed line contains or alters a source locator.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new layer and section numbers of PadicPeriodRings was applied: this README's citations were checked by subject under the new numbering, and no finding was raised for the renumbering.
