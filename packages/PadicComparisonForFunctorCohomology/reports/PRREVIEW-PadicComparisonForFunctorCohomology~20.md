# Review of PadicComparisonForFunctorCohomology (pull request #4656 at 30a5c54)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 22 lines changed since `a7a9df2`: the change narrows this roadmap's citations of PadicPeriodRings to the sections actually used and replaces two stale section titles. I resolved each narrowed citation against PadicPeriodRings at this head and recomputed what it supports (the invariants of `ℂ_p(r)`, `A_cris → A_max`, the crystalline predicate and its dimension criterion); each section states what is claimed of it, and the previous review's two small corrections and its format note are repaired. Accepted: no finding, no small correction, one format note, not blocking; nothing is left for a human to decide.

## N01 — The Conventions still cite the wide ranges that the supplier contract now narrows

The supplier contract now gives the carriers as PadicPeriodRings §§5.1–5.2 and the invariant functor as §6.1 (lines 1494–1496), while the Conventions paragraph on `A_cris`, `B_cris` (line 127) and the notation table row for `B_cris, D_cris` (line 162) keep "§§3.1–3.3, 4.1–4.3, 5.1–5.6" and "6.1–6.3". Both are correct (§5.1 builds on Layers 3 and 4), but a reader sees two different lists for the same objects; "§5.1" and "§§5.1, 6.1" there would match the contract. Likewise the `*Needs:*` line of 8.3 could name §6.1, where `D_cris` of its statement is defined.

## Previous findings

The previous review (of `a7a9df2`) had no finding; its small corrections and format note are accounted for here.

- C01 — repaired: the `*Needs:*` line of 8.3 now reads "PadicPeriodRings §§5.1–5.2 (the crystalline and maximal carriers and `A_cris → A_max`), §§7.1–7.3 (fixed fields, regularity, the crystalline predicate and its dimension criterion)".
- C02 — repaired: the description's coordination paragraph now says "#3533 changes the ShortGRH consumers", under the same order (this reorganisation first, the overlapping pull requests rebased).
- N01 — repaired: the route of 8.3 cites §7.3 and §5.2, the Conventions "as in PadicPeriodRings §7.3", 8.2 cites §§1.2, 1.9, and the docstring of `Suggested.lean` cites §5.2. The two remaining wide ranges are this report's N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.2 origin, route, `*Needs:*`: `ℂ_p^{G_F} = F`, `ℂ_p(r)^{G_F} = 0` for `r ≠ 0` (PadicPeriodRings §§1.2, 1.9) | `r = 0`; `r = 1`; `r = −1` | §1.2: `C_K^{G_K} = K`. §1.9: `H⁰(G_K, C_K(i))` is `K` for `i = 0`, `0` for `i ≠ 0`; so `F`, `0`, `0`. §§1.7–1.8 are only inputs of §1.9 | matches; narrowing loses nothing |
| 8.2 (a): `w` of weight `h` iff `c_{a,s} = 0` for `a ≠ h`, `c_{h,s} ∈ F(−h)` | `Y = ℙ¹`, `q + h = 2`, `h = 1`; `a = h + 1` | `ℙ¹`: only `a = 1` occurs, `ℂ_p(0)^{G_F} = F`, weight 1. `a = h+1`: `ℂ_p(−1)^{G_F} = 0`, so `c = 0` | holds |
| Conventions and 7.6: crystalline means `α_cris` is an isomorphism, "as in PadicPeriodRings §7.3 with the pulled-back period action" | `ℚ_p(1)`; zero representation; trivial `ℚ̄_p` | §7.3 defines it so, for `Γ`-invariants of §6.1 too. `D_cris(ℚ_p(1)) = K₀·t⁻¹`, `t` a unit: onto. Zero: `0 → 0`. `ℚ̄_p`: associativity isomorphism | matches |
| 8.3 (a) route: "PadicPeriodRings §7.3 identifies this with the dimension equality" | `ℚ_p(1)`; ramified quadratic character `η` | §7.3: for finite-dimensional continuous `V`, predicate iff `dim_{K₀} D_cris = dim V`; route has both hypotheses (5.3 (a), (b)). `1 = 1`; `η`: `D_cris = 0`, `0 ≠ 1` | matches |
| 8.3 (b) route and `Suggested.lean` docstring: `A_cris → A_max`, `A_max`, `B_max` (PadicPeriodRings §5.2) | `γ_n(ξ)` for `n = 2, p = 2`; `n = 3, p = 3` | §5.2 defines `A_max`, `B_max`, the injective `A_cris → A_max`, `γ_n(ξ) ↦ (pⁿ/n!)(ξ/p)ⁿ`: `4/2 = 2`; `27/6 = 9/2`, `v₃ = 2 ≥ 0` | matches |
| Supplier contract: carriers §§5.1–5.2; invariant functor and predicate §§6.1, 7.2–7.3 | each section opened | §5.1: `B_cris⁺ = A_cris[1/p]`, `B_cris = B_cris⁺[1/t]`, `φ(t) = pt`. §6.1: `D_cris(V) = (B_cris ⊗ V)^{G_K}` over `K₀`, pulled-back `Γ`. §7.2: injectivity, dimension bounds | matches |

The rows of the previous review for untouched statements stand as in that review, of `a7a9df2`.

- Supplier citations resolved at this head: the 10 changed citations of PadicPeriodRings (§§1.2, 1.9, 5.1, 5.2, 6.1, 7.1, 7.2, 7.3), every section present and on the cited subject; the sibling CrystallineRepresentationsAndKisinModules cites §7.3 and §5.2 for the same predicate and carriers.
- Source locators: the change adds or alters no literature locator. Seeded sample: of its targets only 8.2 falls in the change (first two rows).
- Record: the change removes or renames no layer, heading, statement, Check or Lean declaration (one docstring line of `Suggested.lean`).
- Dependency check: `depcheck: 45 roadmaps, 196 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: no output, exit 0 (the file declares nothing, so no one-tactic probe or `#check` comparison applies).
- Pull request text: 42 numbered sections in eight layers counted in PadicPeriodRings at this head (6+9+8+3+3+6+3+4); "References are narrowed where the consumed input is clear" and "Suggested.lean edits change documentation only" agree with this folder's change; nothing changes outside `TauCetiRoadmap/`, and every changed folder is one the pull request owns.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII; nothing newly shared: the change moves citations and states no object; `B_cris`, `A_max`, `D_cris` and the crystalline predicate stay owned by PadicPeriodRings (cited), `B_max`-admissibility by CrystallineRepresentationsAndKisinModules (cited).
- Source independence: changed passages only; 10 changed passages compared with the supplier sections they cite and with no literature source (they hold section numbers and the supplier's vocabulary only), none shared; largest share of literature locators not recounted, Scholze2013 being the one cached source; contents not compared, the diff adding, removing and reordering no layer.
- Research link: Layers 5–7 prove, for the cohomology of functors on test rings, forms of the primitive comparison and period isomorphism of Scholze (2013), the crystalline comparison of Bhatt–Morrow–Scholze (2018) and Hodge–Tate weights, for the ShortGRH family's Galois representations; rests on the README's summary, origins and references.

## Not verifiable

- The literature locators of the untouched sections (Scholze 2013 apart, none is in the sources cache): outside the change, not fetched.
- The conflict of this head with pull request #3533 in the family's files is taken from the computed overlap list, not re-derived.

## Source issues

- none

## For the human reviewers

- none
