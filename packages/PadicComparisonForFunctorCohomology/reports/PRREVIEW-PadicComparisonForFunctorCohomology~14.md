# Review of PadicComparisonForFunctorCohomology (pull request #3429 at 62d7d92)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is unchanged since `d6db00b`, and this round reads the pull request's title and description against the head. Every supplier section the folder cites was resolved again after the changes made elsewhere in the pull request (the proof of Frobenius injectivity in PadicPeriodRings §4.1, the route of CrystallineRepresentationsAndKisinModules §7.2 (e)); they still state what is used, and the folder is accepted. No finding; one small correction (the description does not say that this roadmap changes suppliers) and one format note, neither blocking. One question of scope is left for the human reviewers, as before.

## C01 — The description does not say that this roadmap exchanges three PadicHodgeTheory sections for PadicPeriodRings as its supplier, nor that 7.6 (a) is restated

A reader of the description cannot tell that this folder is changed at all, or which of its dependencies move: it is covered only by "affected consumers" and "Repair downstream conventions, citations and comments". At the merge base the README cites PadicHodgeTheory §§0.1, 0.4, 0.5 (seven citations) and never PadicPeriodRings; at this head those three sections are no longer cited, PadicHodgeTheory §8.1 alone remains, and PadicPeriodRings §§1.2, 1.4, 3, 4.1–4.3 is a new supplier (Conventions, table of symbols, 8.2, 8.3, scope list). The Conventions no longer define "crystalline" through `B_max`, and 7.6 (a), formerly "`ρ` is crystalline", now reads "`MaxAdmissible ρ` holds".

A sentence such as the following would make the text right: "PadicComparisonForFunctorCohomology (a revision, 93 lines, no section or declaration added or removed): the Conventions adopt the comparison-map predicate of PadicPeriodRings §4.3; 7.6 (a) is stated as `MaxAdmissible`, with 8.1 and 8.3 passing to crystallinity through CrystallineRepresentationsAndKisinModules §7.2 (g); the invariants of `ℂ_p(r)` and the carriers `A_cris`, `B_cris`, `A_cris → A_max` are taken from PadicPeriodRings §§1.2, 1.4, 3, 4.1–4.3 instead of PadicHodgeTheory §§0.1, 0.4, 0.5."

## N01 — The module docstring of `Suggested.lean` still places `A_max` and `B_max` in CrystallineRepresentationsAndKisinModules §1.3

At this head that section presents rings supplied by PadicPeriodRings §4.1, and the README's own scope list names both places; the docstring (lines 19–20) could say "the period rings `A_max` and `B_max` of PadicPeriodRings §4.1" to match.

## Previous findings

The previous report, of `d6db00b`, had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Computed on the README side | Computed on the supplier side | Result |
|---|---|---|---|---|
| 8.1 (d), 8.3 (a) route: `MaxAdmissible` ⇔ comparison-map crystallinity (CrystallineRepresentationsAndKisinModules §7.2 (g)) | `T = 0`; `ℚ_p(1)`; a ramified finite-order character `η` | `T = 0`: spans trivially. `ℚ_p(1)`: `t⁻¹ ⊗ e` fixed, spans. `η`: fixed set 0 since `B_max^{G_L} = L_0` carries trivial inertia; no span | `T = 0` satisfies the predicate (§4.3); `D_cris(ℚ_p(1)) = K_0·t⁻¹e`, map bijective; `η`: `D_cris = 0`, map not onto | both sides agree in all three; cited part exists and proves it |
| Converse step of §7.2 (g) used by 8.1 (d) | `1 ⊗ v = Σ b_i d_i`, `b_i ∈ B_max` | needs `φ(1 ⊗ v) = 1 ⊗ v` and `φ(B_max) ⊆ B_cris` | `φ(1) = 1`; PadicPeriodRings §4.1 states `φ(B_max) ⊆ B_cris`; injectivity of the map for every linear action in §4.3 | no surjectivity of `φ` used; holds |
| 8.3 (a): dimension equality from the predicate | `Vⁿ(Y)` finite-dimensional (5.3 (a)), `ρ` continuous (5.3 (b)) | `dim_{F_0} D_cris = dim_{ℚ_p} Vⁿ(Y)` | PadicPeriodRings §4.3 states the dimension characterisation for finite-dimensional continuous `V` only | hypotheses of the supplier are met |
| 8.2 (a) route: `ℂ_p^{G_F} = F`, `ℂ_p(r)^{G_F} = 0` for `r ≠ 0` | `r = 0`; `r = ±1` | coefficient in `F` for `a = h`, 0 otherwise | PadicPeriodRings §1.2: `ℂ_p^{G_K} = K`; §1.4: `H⁰(G_K, ℂ_p(i)) = K` for `i = 0`, 0 otherwise | citation resolves |
| Supplier passage changed since `d6db00b`: Frobenius injective on `A_max` (PadicPeriodRings §4.1), used through CrystallineRepresentationsAndKisinModules §7.2 (a) in 8.3 (b) | `x = [p♭]/p`, `π = [(p♭)^{1/p}]`, `p = 2` | 8.3 (b) needs only that the statement stands | `φ(x) = [p♭]^p/p = p^{p−1}x^p`; mod `p`, `π^p = px = 0`, so `π^{2(p−1)} = 0` (as `2(p−1) ≥ p`), whence `I^n ⊆ (x^{n−1})` mod `p` | statement unchanged; the corrected inclusion computes, also for `p = 2` |
| Description, sentence on §7.2 (f): "arbitrary `E ⊆ E′`" | `E′ = ℚ̄_p`, `E/ℚ_p` infinite | not used in this folder | §7.2 (f): "Neither field extension is required to be finite" | description agrees with the head |

The rows for untouched statements stand as in the previous review, of `d6db00b`.

- Changed passages in the folder: none (0 lines since `d6db00b`). Changes outside it since then: PadicPeriodRings §4.1 and References, CrystallineRepresentationsAndKisinModules §7.2 route (e), IdelicReciprocityCountsAndCyclotomicClassGroups; all in folders the pull request owns, nothing else outside.
- Cross-roadmap citations resolved again at this head (12): PadicPeriodRings §§1.2, 1.4, 3, 4.1, 4.2, 4.3; CrystallineRepresentationsAndKisinModules §§1.3, 3.1, 7.1 (c), (d), 7.2 (a), (b), (d), (g); PadicHodgeTheory §8.1. PadicPeriodRings is on main, so the new supplier is admissible for a roadmap on main.
- Published locators: the folder changes none; no target of the seeded sample falls in a changed passage.
- Merge base against head: 8 layers keep id and title; no heading, item or Lean declaration removed, added or restated; 93 lines changed, all in the README.
- Supplier order: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`; no upward line, no cycle.
- Automatic checks: all pass. `lake env lean` on `Suggested.lean` (a module docstring, `import Mathlib`, an empty namespace) exits 0 with no warning; no declaration to compare by `#check` or to probe for padding; each headline (5.2, 5.5 with 5.3, 6.5, 7.6) is named in the docstring as not statable.
- The pull request's title and description, read sentence by sentence against the head: none is contradicted (checked: §4.1 owns `A_max`, `B_max⁺`, `B_max`; §4.3 injectivity for every linear action; §7.2 (g) and (f); §1.3's direct proof for `log[ε]`; Brinon's Lemmas 1–3, Proposition 1, Theorem 1; the two Colmez references). What it leaves unstated for this folder is C01.
- Overlap check: read CrystallineRepresentationsAndKisinModules, CohomologyOfFunctorsOnTestRings, PerfectoidQuotientsPartII; shared: `A_max`, `B_max`, `A_cris`, `B_cris`, `D_cris` and the crystalline predicate (owner PadicPeriodRings §§3, 4.1–4.3, cited), `MaxAdmissible` and the linear Frobenius (owner CrystallineRepresentationsAndKisinModules §§3.1, 3.7, cited), `Vⁿ(Y)` and its étale comparison (owner CohomologyOfFunctorsOnTestRings Layer 8, cited). No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; the folder has none since `d6db00b`, so 0 passages were compared with published sources; largest share Scholze (2013), 6 of about 31 published-source citations (count of an earlier review; nothing alters it); the arrangement was not compared, since no layer is added, removed or reordered.

Research link: Layers 5–8 state, for the cohomology of functors and then on étale cohomology, the primitive comparison and Hodge–Tate decomposition of Scholze (2013), the crystalline comparison of Bhatt–Morrow–Scholze (2018), and a Frobenius congruence relation after Scholl (1990) and Katz–Messing (1974); rests on the README's Summary and Origin lines.

## Not verifiable

- The sampled targets (1.1, 1.2, 1.3, 3.1, 4.2, 4.3, 5.2, 5.3, 5.4, 6.3, 6.4, 7.1, 7.2, 7.4, 7.5) were not read again against their sources: none falls in a changed passage.
- Brinon's manuscript (Lemmas 1–3, Proposition 1), which PadicPeriodRings §4.1 now cites, was not opened here: it belongs to that folder's review. Only the inclusion as that section states it was recomputed.

## Source issues

- none

## For the human reviewers

- Scope: the subject (`p`-adic comparison theorems) rests on refereed sources (Scholze 2013, Bhatt–Morrow–Scholze 2018, Scholl 1990). The family it serves follows [ShortProof], a GitHub formalisation at a fixed commit, not a refereed publication (README Summary and References).
