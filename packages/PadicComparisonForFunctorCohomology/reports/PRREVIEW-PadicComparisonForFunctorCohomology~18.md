# Review of PadicComparisonForFunctorCohomology (pull request #4656 at a7a9df2)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `ffd6ddd`. The change only moves this roadmap's fourteen citations of PadicPeriodRings to that roadmap's new section numbers; I resolved each against PadicPeriodRings at this head and recomputed the statements they support (the invariants of `ℂ_p(r)`, the carriers `B_cris` and `A_max`, `D_cris`, the crystalline predicate and its dimension criterion), and every one lands on a section that states what is claimed of it. Accepted: no finding, two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The `*Needs:*` line of 8.3 keeps two section titles that PadicPeriodRings no longer has

In the `*Needs:*` line of 8.3 (lines 1390–1391) the numbers were moved but the titles in parentheses were not: "PadicPeriodRings §§3.1–3.3, 5.1–5.6 (Period carriers and their structure maps), §7.1–7.4 (Fixed fields, regularity and the fundamental period identity)". These were the titles of the former §4.1 and §4.3. At this head no section of PadicPeriodRings carries either: §5.1 is "Crystalline carriers, Frobenius and de Rham embeddings", §5.2 "Maximal period rings and comparison maps", and Layer 7 is "Fixed fields, regularity and the fundamental exact sequence". A reader who searches the supplier for the quoted titles finds nothing.

Replace the parentheses by what is consumed, for example "§§5.1–5.2 (the crystalline and maximal carriers and `A_cris → A_max`), §§7.1–7.3 (fixed fields, regularity, the crystalline predicate and its dimension criterion)", and write `§§` before the second range.

## C02 — The description does not name the other open pull request that changes this README

The description's coordination paragraph lists "#4172, #4355, #4396, #4628 and #4629" and #3027 as overlapping, and asks that this renumbering land first. Pull request #3533 also revises this README, and at its head the same lines still read "PadicPeriodRings §§3, 4.1", "§4.3" and "§§1.2, 1.4" (for instance its Conventions paragraph on `B_cris` and the route of 8.3), next to changes of its own on those lines; the two heads cannot both merge as they are. Add #3533 to the list, with the same order: this renumbering first, then #3533 rebased and its citations of PadicPeriodRings moved to §§1.2, 1.9, 5.1–5.2, 6.1 and 7.3.

## N01 — Several of the new citations are ranges where one or two sections are used

The change replaces single sections by whole runs: "`A_cris → A_max` supplied by PadicPeriodRings §§3.1–3.3, 5.1–5.6" (route of 8.3 (b), and the docstring of `Suggested.lean` for `A_max`, `B_max`) is §5.2; "PadicPeriodRings §§7.1–7.4 identifies this with the dimension equality" and "as in PadicPeriodRings §§7.1–7.4" (Conventions) are §7.3; the invariants of `ℂ_p(r)` cited as "§§1.2, 1.7–1.9" are stated in §§1.2 and 1.9. As written, the `*Needs:*` line of 8.3 makes it wait for the semistable ring (§5.5), the ramified tensor embeddings (§5.4) and the fundamental exact sequence (§7.4), none of which 8.3 uses. The standard-terms paragraph of 7.6 already cites §7.3 exactly; the others would read better the same way.

## Verified sound

Earlier findings: the previous review (of pull request #3533 at `619b15a`, another branch) had no finding and no small correction. Its one format note concerned an identification with `BDeRhamPlus` in 6.1 that the text at this head does not contain, so it does not apply here.

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.2 route: `ℂ_p^{G_F} = F`, `ℂ_p(r)^{G_F} = 0` for `r ≠ 0` (PadicPeriodRings §§1.2, 1.7–1.9) | `r = 0`; `r = 1`; `F` finite over `ℚ_p` | §1.2: `ℂ_p^{G_K} = K`, `K` finite. §1.9: `H⁰(G_K, ℂ_p(i))` is `K` for `i = 0`, `0` otherwise. `F` finite since `j(D_A)` open, so Layer 1 applies | matches |
| 8.2 (a): `w` of weight `h` iff `c_{a,s} = 0` for `a ≠ h`, `c_{h,s} ∈ F(−h)` | `a = h`; `a = h+1`; `Y = ℙ¹`, `q+h = 2`, `h = 1` | `ℂ_p(0)^{G_F} = F`; `ℂ_p(−1)^{G_F} = 0`; `ℙ¹`: only `a = 1` term, `c ∈ F(−1)`, weight 1 | holds |
| Conventions: `B_cris⁺ = A_cris[1/p]`, `B_cris = B_cris⁺[1/t]`, Frobenius (§§3.1–3.3, 4.1–4.3, 5.1–5.6) | §5.1 at head | §5.1: the same two formulas; `φ(t) = pt`, `g(t) = χ(g)t`; `A_cris` built on Layer 4's envelope, so §§4.1–4.3 belong | matches |
| Conventions, table: `D_cris(T) = (B_cris ⊗ T)^Γ` over `K_0`, `Γ` over `G_p` (§§6.1–6.3) | `Γ = G_K`; `Γ → G_{K_Γ}` | §6.1: `(B_cris ⊗ V)^{G_K}` over `K₀`; pulled-back action with `K = K_Γ`, no finiteness or continuity | matches |
| Conventions, 7.6: crystalline = comparison map an isomorphism (§7.3) | `ℚ_p(1)`; zero representation; trivial `ℚ̄_p` | `D_cris = K₀·t⁻¹`, map onto since `t` a unit. Zero: `0 → 0`. `ℚ̄_p`: `D_cris = K₀ ⊗ ℚ̄_p`, associativity isomorphism | matches |
| 8.3 (a) route: predicate iff `dim_{K₀} D_cris = dim V` (§§7.1–7.4) | `ℚ_p(1)`; ramified quadratic character `η` | §7.3 states it for finite-dimensional continuous `V`; route has both (5.3 (a), (b)). `ℚ_p(1)`: `1 = 1`. `η`: `D_cris = 0`, `0 ≠ 1`, map `0 → B_cris` not onto | matches |
| 8.3 (b) route, `Suggested.lean` docstring: `A_cris → A_max` (§§3.1–3.3, 5.1–5.6) | `γ_n(ξ)`, `n = 2`, `p = 2`; general `n` | §5.2: `γ_n(ξ) ↦ (pⁿ/n!)(ξ/p)ⁿ`, injective, `φ(B_max) ⊆ B_cris`. `2²/2! = 2`; `v_p(pⁿ/n!) ≥ n − (n−1)/(p−1) ≥ 1` | matches |

- Supplier citations resolved at this head: 14 changed citations of PadicPeriodRings (§§1.2, 1.7–1.9, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.4), every section present and on the cited subject; CrystallineRepresentationsAndKisinModules §§1.3, 3.1, 3.7, 7.1, 7.2 and PadicHodgeTheory §8.1 present at this head and consistent with them (the supplier cites the same sections of PadicPeriodRings for the same objects); EtaleCohomologyFoundations §F.2.2 present on main.
- Source locators: the change adds or alters no literature locator. Seeded sample: of its targets only 8.2 falls in the change; its changed lines are the first two rows above.
- Record: the README at the merge base and at this head have the same 8 layers and the same headings; no statement, Check or Lean declaration is removed or altered.
- Dependency check: `depcheck: 52 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean` (no declaration; one docstring line changed): no output, exit 0. No one-tactic probe or `#check` comparison applies.
- Pull request text: "updates the affected citations across the roadmaps and Suggested.lean documentation" and "four changed Lean files … no Lean declaration or proof changes" agree with this folder's change (26 README lines, one docstring line). The pull request changes nothing outside `TauCetiRoadmap/`. See C02 for the one omission.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII; nothing newly shared: the change moves citations and states no object; `B_cris`, `A_max`, `D_cris` and the crystalline predicate stay owned by PadicPeriodRings (cited), `B_max`-admissibility by CrystallineRepresentationsAndKisinModules (cited).
- Source independence: changed passages only; 14 changed passages compared with the supplier sections they cite and with no literature source (they contain section numbers and the supplier's own vocabulary only), none shared; largest share of literature locators not recounted, Scholze2013 being the one cached source; contents not compared, the diff adding, removing and reordering no layer.
- Research link: Layers 5–7 prove, for the cohomology of functors on test rings, forms of the primitive comparison and period isomorphism of Scholze (2013), the crystalline comparison of Bhatt–Morrow–Scholze (2018) and Hodge–Tate weights, for the ShortGRH family's Galois representations; rests on the README's summary, origins and references.

## Not verifiable

- The literature locators of the untouched sections (Scholze 2013 apart, none is in the sources cache): outside the change, not fetched.
- The head of pull request #3533 was read for this README only; its conflict with this head in the family's other files is taken from the computed overlap list, not re-derived.

## Source issues

- none

## For the human reviewers

- none
