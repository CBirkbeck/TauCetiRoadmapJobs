# Review of PadicComparisonForFunctorCohomology (pull request #3429 at e5bfa10)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `059d4e2`. The two changed passages, part (a) of 7.6 and the paragraph *In standard terms* after it, were checked against CrystallineRepresentationsAndKisinModules §§3.1 and 7.2 as this pull request leaves them and against PadicPeriodRings §4.3 on `main`; both are correct, and the folder is accepted. No finding; two small corrections (the README's own convention for the word "crystalline" still points at the supplier's old wording, and the description speaks of changes this head does not contain) and one format note on untouched text, none blocking. One question of scope is left for the human reviewers.

## C01 — The convention for "crystalline" names a notion that the supplier section no longer calls crystalline

The Conventions say (line 132) "*crystalline* without qualification is the notion of CrystallineRepresentationsAndKisinModules §3.1, through `B_max`". This pull request rewrites that §3.1: there "crystalline" is now the predicate imported from PadicPeriodRings §4.3 (defined with `B_cris`), and the spanning condition over `B_max` is called `MaxAdmissible`. Part (a) of 7.6 was changed to say `MaxAdmissible ρ`, but the unqualified word, with the citation of §3.1, remains in 8.1 (d) (line 1289, "is crystalline (CrystallineRepresentationsAndKisinModules §3.1)"), in the Summary (line 23, "crystallinity, defined here with the ring `B_max`"), and in the glosses of the *Needs:* lines of 7.6, 8.1 and 8.3 (lines 1231, 1294, 1383) and of the scope list (line 1474). A reader who follows the citation from 8.1 (d) now finds two notions in §3.1 and, by that section's own wording, takes the `B_cris` one; 8.1 (d) would then say the same as 8.3 (a), which is proved after it and from it.

Nothing stated becomes false: 8.1 (d) holds in the `B_max` reading by 7.6 (a) carried along `ι_Y`, and in the `B_cris` reading by 8.3 (a). The smallest change is in the Conventions sentence: "*crystalline* without qualification means that `MaxAdmissible` of CrystallineRepresentationsAndKisinModules §3.1 holds (the spanning condition over `B_max`)", and "satisfies `MaxAdmissible`" in 8.1 (d). The other occurrences then read correctly as they stand.

## C02 — The description states changes to the period rings that this head does not contain

The title ends "and period rings in ShortGRH", and the description says "Put A_max, B_max⁺ and B_max, their structure maps and basic comparison embeddings in PadicPeriodRings §4.1. Update PadicHodgeTheory §0.5 to consume those carriers" and "Use Mathlib BDeRhamPlus and BDeRham directly in ShortGRH". At this head the pull request changes seven files, all in the ShortGRH family; PadicPeriodRings and PadicHodgeTheory are as on `main` (PadicPeriodRings §4.1 has no `A_max` or `B_max`), Layer 1 of CrystallineRepresentationsAndKisinModules still builds `A_max`, `B_max`, `B_dR⁺` and `B_dR`, and this roadmap still takes `A_max` and `B_max` from CrystallineRepresentationsAndKisinModules §1.3 (lines 91, 142, 1349). What the head does is the description's first bullet: the crystalline predicate is imported from PadicPeriodRings §4.3 and the `B_max` condition is kept as `MaxAdmissible`.

For this head the text that would be right is the first bullet alone, with the title "Reuse the canonical crystalline predicate in ShortGRH", and, for this roadmap, "7.6 (a) and its paragraph *In standard terms* are restated with `MaxAdmissible`; no section, statement or supplier of PadicComparisonForFunctorCohomology is added or removed." If the period-ring changes are to come in the same pull request, the description is right once they are in the head.

## N01 — Untouched text: README, 8.1, 8.3 and 6.5: symbols reused

Carried from the previous review, unchanged by this pull request: `ι` names `ι_S` of 6.1, `ι_Y` of 8.1 (whose route says "carried along `ι`", line 1259) and `B_cris → B_max` in the route of 8.3 (lines 1348–1356); line 954 writes the Hodge–Tate decomposition with `Vⁱ` where étale cohomology is meant. A matter for a separate pull request.

## Previous findings

The previous report (of an earlier pull request's head) had no finding and no small correction. Its format note N01 (reused symbols) lies in text this change does not touch or affect: not repaired, carried above as N01.

## Verified sound

| Statement | Instances tried | Computed on the README side | Computed on the supplier side | Result |
|---|---|---|---|---|
| 7.6 (a), changed: `MaxAdmissible ρ` | `(Γ, j) = (D_A, j)`, `T = Vⁿ(Y)`; `T = 0`; `T = ℚ_p(1)` | elements of `B_max ⊗ Vⁿ(Y)` fixed by `j(g) ⊗ ρ(g)` for all `g ∈ D_A` span it; `T = 0`: empty span is `0`; `ℚ_p(1)`: `t⁻¹ ⊗ e` fixed, spans | §3.1 at this head: `MaxAdmissibleAlong F` with `F = {Γ}`, `Fix_F(B_max ⊗ T)` spans; same condition, no continuity assumed | true; same object |
| 7.6 *In standard terms*, changed sentence | `Γ = G_K`, `K/ℚ_p` finite; `D_A` with `j` an open embedding onto `G_F` | `MaxAdmissible` identified with the imported predicate by §7.2 (b), (d) for continuous representations | §7.2 (b): predicate of PadicPeriodRings §4.3 iff `(B_max ⊗ T)^{G_K}` spans; (d): `ρ = ρ′∘j`; §4.3: predicate is `dim_{K₀} D_cris(V) = dim V` | true; agrees with the Conventions' "crystalline in Fontaine's sense" |
| 7.6 (b), untouched, depends on (a) | `β_i` on `B_max ⊗ Vⁿ(Y)` | linear Frobenius agreeing with `φ^{a_i} j(γ_i) ⊗ ρ(γ_i)` on elements fixed by an open subgroup; needs `PotentiallyMaxAdmissible`, implied by (a) | §3.7 heading and §3.1 present at this head; `F = {Γ}` fixed implies fixed near `1` | consistent |
| 8.1 (d), affected: "crystalline (… §3.1)" | `B_max` reading; `B_cris` reading | `B_max`: 7.6 (a) carried by the equivariant isomorphism `1 ⊗ ι_Y`; `B_cris`: 8.3 (a) | §3.1 now has both notions; "crystalline" there is the `B_cris` one | true in both readings; ambiguous citation, C01 |
| 8.3 (a) and its route, affected | `ρ∘j⁻¹` on `G_F`, `T = Vⁿ(Y)` finite-dimensional, continuous by 5.3 (b) | "crystalline for `B_max`" turned into `dim_{F₀} D_cris = dim` by §7.2 (b), (d) | §7.2 (b) at this head is that equivalence, for `T = V` or a lattice | true |
| Conventions, line 132, affected | the notion "through `B_max`" of §3.1 | names the spanning condition | §3.1 calls it `MaxAdmissible`; "crystalline" there is another predicate | not false; out of date, C01 |

- Changed passages reviewed: 2 (7.6 (a); the first sentences of *In standard terms* of 7.6). Affected untouched passages read: Summary lines 23 and 54, Conventions lines 128–135, the Origin, route and *Needs:* of 7.6, 8.1 (d), 8.3 in full, the scope list lines 1474–1481.
- Cross-roadmap citations resolved (6): CrystallineRepresentationsAndKisinModules §§1.3, 2.4, 3.1, 3.7, 7.2 (b), (d) at this head (README lines 205, 498, 559–616, 829, 1663–1742); PadicPeriodRings §4.3 on `main` (README lines 457–461), with §4.2 for `D_cris` (line 438).
- Published locators read against the text: 0; the change adds or alters none.
- Merge base against head: 8 layers keep id and title; no heading, item or Lean declaration removed, added or restated.
- Supplier order: `depcheck: 42 roadmaps, 350 edges, 0 problem(s)`; no upward line and no cycle. PadicPeriodRings, named in the changed paragraph, is on `main` and earlier in the merge order.
- Automatic checks: all pass. `lake env lean` on `Suggested.lean` (unchanged; 41 lines, a module docstring and `import Mathlib`, no declaration) exits 0 with no warning; nothing to compare by `#check` and nothing to probe for padding. Every headline is named in the docstring as not statable (7.6 for want of `B_max`).
- Changes outside the folder: none outside the ShortGRH family (four sibling folders and the family's index, the pull request's own).
- Overlap check: read CrystallineRepresentationsAndKisinModules, CohomologyOfFunctorsOnTestRings, PerfectoidQuotientsPartII; shared: `MaxAdmissible` and the comparison with the `B_cris` predicate (owner CrystallineRepresentationsAndKisinModules §§3.1, 7.2, cited by 7.6 and 8.3); the crystalline predicate itself (owner PadicPeriodRings §4.3, cited); the other two share nothing with the changed text. No other open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 2 passages (7.6 (a) and the paragraph *In standard terms* of 7.6) compared with 0 published sources, since they cite roadmap sections only, and with the wording of CrystallineRepresentationsAndKisinModules §§3.1 and 7.2, none shared beyond the defining condition; largest share Scholze (2013), 6 of about 31 published-source citations (count of the previous review; the change alters none); the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Layers 5–8 state, for the cohomology of functors and then on étale cohomology, the primitive comparison and Hodge–Tate decomposition of Scholze (2013), the crystalline comparison of Bhatt–Morrow–Scholze (2018), and a Frobenius congruence relation after Scholl (1990) and Katz–Messing (1974); rests on the README's Summary and Origin lines.

## Not verifiable

- The published locators of the Origin line of 7.6 (Scholl (1990), §4.2.3; Katz and Messing (1974), Theorem 2(2); Berthelot and Ogus (1983)) were not read: the line is untouched, the change does not affect it, and the texts are not among those held for this roadmap.
- The other targets of the sample (1.1, 3.1, 4.1–4.3, 5.4, 5.5, 6.1, 6.2, 6.5, 7.1, 7.3, 7.4) lie outside the changed and affected passages and were not read again; of 8.3 only the citations of the changed supplier sections were checked.
- Whether a later head of this pull request carries the period-ring changes its description names was not examined: this review reads `e5bfa10`.

## Source issues

- none

## For the human reviewers

- Scope: the subject (`p`-adic comparison theorems) rests on refereed sources (Scholze 2013, Bhatt–Morrow–Scholze 2018, Scholl 1990). The family it serves follows [ShortProof], a GitHub formalisation at a fixed commit, not a refereed publication (README Summary and References).
