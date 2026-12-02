# Review of PadicComparisonForFunctorCohomology (pull request #3429 at d6db00b)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 14 lines changed since `85c96fe`: seven citations, in the Conventions, the table of symbols, 8.2 (Origin, route, *Needs:*) and the scope list, now point to PadicPeriodRings §§1.2, 1.4, 3, 4.1–4.2 instead of PadicHodgeTheory §§0.1, 0.4. Each was resolved against PadicPeriodRings as this pull request leaves it and names the section that states what is used; the small correction of the previous review is repaired and the folder is accepted. No finding, no small correction, no format note. One question of scope is left for the human reviewers, as before.

## Previous findings

The previous report had no finding (no R01). Its one remark:

- C01 — repaired: 8.2 cites "PadicPeriodRings §§1.2, 1.4" in its Origin, route and *Needs:* line, the scope list says §§1.2, 1.4, and the Conventions and table of symbols cite PadicPeriodRings §§3, 4.1 (–4.2). The scope list and the sections agree.

## Verified sound

| Statement | Instances tried | Computed on the README side | Computed on the supplier side | Result |
|---|---|---|---|---|
| 8.2 (a) route, changed citation: `ℂ_p^{G_F} = F`, `ℂ_p(r)^{G_F} = 0` for `r ≠ 0` | `a = h` (`r = 0`); `a = h ± 1` (`r = ∓1`); `F` finite over `ℚ_p` | `c = c'ζ^{−a}`, weight `h` forces `g(c') = χ^{a−h}c'`: `c' ∈ F` for `a = h`, `c' = 0` otherwise | PadicPeriodRings §1.2: `ℂ_p^{G_K} = K`, `K/ℚ_p` finite; §1.4: `H⁰(G_K, ℂ_p(i)) = K` for `i = 0`, 0 for `i ≠ 0` | citation resolves; proves (a) |
| Conventions, changed citation: `A_cris`, `B_cris⁺ = A_cris[1/p]`, `B_cris = B_cris⁺[1/t]`, `φ` | `φ(t) = pt`; `γ_n(ξ)` in `A_cris` | same three rings and Frobenius | §3: `A_cris` the completed principal envelope, `t = log[ε]`; §4.1: `B_cris⁺ = A_cris[1/p]`, `B_cris = B_cris⁺[1/t]`, Frobenius with `φ(t) = pt` | citation resolves |
| Table of symbols, changed citation: `B_cris, D_cris` | `T = 0`: `D_cris = 0`; `ℚ_p(1)`: spanned by `t⁻¹ ⊗ e` | `D_cris(T) = (B_cris ⊗ T)^Γ` over `K_0` | §4.2: `D_cris(V) = (B_cris ⊗ V)^{G_K}` over `K₀`, for groups `Γ` over `G_K` with `K = K_Γ`; its Check gives `t⁻¹` | citation resolves |
| Scope list, changed: invariants of `ℂ_p(r)` at §§1.2, 1.4 | `r = 0`; `r ≠ 0` | values `F` and 0, used in 8.2 only | as in the first row; §1.1 (the action alone) no longer cited | agrees with 8.2 |

The rows for untouched statements stand as in the previous review, of `85c96fe`.

- Changed passages reviewed: 6 hunks, 7 lines (Conventions line 127; table of symbols line 162; 8.2 lines 1307, 1318, 1341–1343; scope list line 1494). Text depending on them read: 8.2 in full, the Conventions paragraph on `D_cris`, the scope-list entries on PadicPeriodRings and PadicHodgeTheory.
- Cross-roadmap citations resolved at this head (6): PadicPeriodRings §§1.2, 1.4, 3, 4.1, 4.2; PadicHodgeTheory §8.1. No citation of PadicHodgeTheory §0.1 or §0.4 remains in the folder.
- Published locators: the diff changes none; of the seeded sample no target falls in the changed lines.
- Changes outside the folder since `85c96fe` (PadicPeriodRings, CrystallineRepresentationsAndKisinModules, AbelianSchemesWithThetaStructuresAndTheirCohomology) are in folders the pull request owns; the PadicPeriodRings change (algebraic regularity in §4.3, a Caruso locator in §4.1) leaves §§1.2, 1.4, 3, 4.1–4.3 stating what this roadmap consumes. Nothing changes outside those folders and the family's index.
- Merge base against head: 8 layers keep id and title; no heading, item or Lean declaration removed, added or restated.
- Supplier order: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no upward line, no cycle.
- Automatic checks: all pass. `lake env lean` on `Suggested.lean` (unchanged: a module docstring, `import Mathlib`, an empty namespace) exits 0 with no warning; nothing to compare by `#check` or to probe for padding; every headline is named in the docstring as not statable.
- The pull request's title and description: no sentence is contradicted by this folder at this head; the change since `85c96fe` is covered by "Repair downstream conventions, citations and comments".
- Overlap check: read CrystallineRepresentationsAndKisinModules, CohomologyOfFunctorsOnTestRings, PerfectoidQuotientsPartII; shared with the changed text: the Galois invariants of `ℂ_p(r)` (owner PadicPeriodRings §§1.2, 1.4, cited) and the carriers `A_cris`, `B_cris`, `D_cris` (owner PadicPeriodRings §§3, 4.1–4.2, cited); the three read share nothing else with it. No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 7 changed lines compared with the wording of PadicPeriodRings §§1.2, 1.4, 3, 4.1, 4.2 in the same pull request and with no published source (the diff changes section citations only), none shared; largest share Scholze (2013), 6 of about 31 published-source citations (count of an earlier review; the change alters none); the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 5–8 state, for the cohomology of functors and then on étale cohomology, the primitive comparison and Hodge–Tate decomposition of Scholze (2013), the crystalline comparison of Bhatt–Morrow–Scholze (2018), and a Frobenius congruence relation after Scholl (1990) and Katz–Messing (1974); rests on the README's Summary and Origin lines.

## Not verifiable

- The sampled targets (1.1, 1.2, 1.3, 2.1, 4.1, 4.2, 4.3, 5.3, 5.5, 6.2, 6.3, 6.4, 7.3, 7.6, 8.4) were not read again: none falls in the changed lines.
- The published locators that PadicPeriodRings §§1.2, 1.4, 3, 4.1–4.2 give (Brinon–Conrad, Fontaine–Ouyang, Fontaine, Tate) were not read here: they belong to that folder's review.

## Source issues

- none

## For the human reviewers

- Scope: the subject (`p`-adic comparison theorems) rests on refereed sources (Scholze 2013, Bhatt–Morrow–Scholze 2018, Scholl 1990). The family it serves follows [ShortProof], a GitHub formalisation at a fixed commit, not a refereed publication (README Summary and References).
