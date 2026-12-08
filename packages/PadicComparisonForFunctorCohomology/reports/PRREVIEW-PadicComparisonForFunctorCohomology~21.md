# Review of PadicComparisonForFunctorCohomology (pull request #4656 at 97abea8)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 30 changed lines since `0898baf`. Every changed line moves a citation of PadicPeriodRings to its new section number (14 citations in the README, one in the docstring of `Suggested.lean`); I opened each cited section of PadicPeriodRings at this head and recomputed what is claimed of it (the invariants of `ℂ_p(r)`, `A_cris → A_max`, the invariant functor, the crystalline predicate and its dimension criterion), and each section states what is cited. Accepted: no finding, no small correction, one format note, not blocking; one decision of the human reviewers was applied and nothing else is left for a human to decide.

## N01 — The Conventions cite wider ranges of PadicPeriodRings than the supplier contract does for the same objects

The supplier contract gives the crystalline and maximal carriers as PadicPeriodRings §§5.1–5.2 and the invariant functor as §6.1 (lines 1564–1566), while the Conventions paragraph on `A_cris`, `B_cris` (line 129) and the notation-table row for `B_cris, D_cris` (line 164) give "§§3.1–3.3, 4.1–4.3, 5.1–5.6" and "6.1–6.3". Both are correct (§5.1 is built on Layers 3 and 4), but a reader sees two lists for the same objects; "§5.1" and "§§5.1, 6.1" there would match the contract. The `*Needs:*` line of 8.3 could likewise name §6.1, where the `D_cris` of its statement is defined.

## Previous findings

The previous review (of `30a5c54`) had no finding and no small correction.

- N01 — not repaired: the Conventions (line 129) and the notation table (line 164) keep the wide ranges; it is this report's N01, a format note that does not block.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.2 origin, route, `*Needs:*`, contract: `ℂ_p^{G_F} = F`, `ℂ_p(r)^{G_F} = 0` for `r ≠ 0` (PadicPeriodRings §§1.2, 1.9) | `r = 0, 1, −1`; `F` finite over `ℚ_p` | §1.2: `C_K^{G_K} = K`. §1.9: `H⁰(G_K, C_K(i))` is `K` for `i = 0`, `0` otherwise: `F`, `0`, `0` | matches |
| 8.2 (a): `w` has weight `h` iff `c_{a,s} = 0` for `a ≠ h` and `c_{h,s} ∈ F(−h)` | `Y = ℙ¹`, `q + h = 2`, `h = 1`; `a = h + 1` | `ℙ¹`: only `a = 1`, `ℂ_p(0)^{G_F} = F`, weight 1. `a = h + 1`: `ℂ_p(−1)^{G_F} = 0`, so `c = 0` | holds |
| Conventions, 7.6 *In standard terms*, 8.3 (d): crystalline means `α_cris` is an isomorphism, "as in PadicPeriodRings §7.3 with the pulled-back period action" | `ℚ_p(1)`; zero representation; trivial `ℚ̄_p` | §7.3 defines it so, also for `Γ`-invariants of §6.1. `D_cris(ℚ_p(1)) = K₀·t⁻¹`, `t` a unit: bijective. Zero: `0 → 0`. `ℚ̄_p`: associativity isomorphism | matches |
| 8.3 (a) route: "PadicPeriodRings §7.3 identifies this with the dimension equality" | `ℚ_p(1)`; a ramified quadratic character `η` | §7.3: for finite-dimensional continuous `V`, predicate iff `dim_{K₀} D_cris = dim V`; route supplies both (5.3 (a), (b)). `1 = 1`; `η`: `0 ≠ 1`, not crystalline | matches |
| 8.3 (b) route and docstring of `Suggested.lean`: `A_cris → A_max`, `A_max`, `B_max` (PadicPeriodRings §5.2) | `γ_n(ξ)`, `n = 2, p = 2`; `n = 3, p = 3` | §5.2 defines `A_max`, `B_max`, the injective `A_cris → A_max`, `γ_n(ξ) ↦ (pⁿ/n!)(ξ/p)ⁿ`: coefficients `4/2 = 2`; `27/6 = 9/2`, `v₃ = 2 ≥ 0` | matches |
| Conventions and notation table: `A_cris`, `B_cris⁺`, `B_cris`, `t`, `φ`, `D_cris` (§§3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3) | each range opened | §4.3 completed envelope; §5.1: `B_cris⁺ = A_cris[1/p]`, `B_cris = B_cris⁺[1/t]`, `φ(t) = pt`; §6.1: `D_cris(V) = (B_cris ⊗ V)^{G_K}` over `K₀` | contains what is cited (wide: N01) |
| 8.3 `*Needs:*` and contract: carriers §§5.1–5.2; fixed fields, regularity, predicate §§7.1–7.3; functor §6.1, §§7.2–7.3 | each section opened | §7.1: `B_cris^{G_K} = K₀`; §7.2: `α` injective for every `V`, dimension bounds for finite-dimensional continuous `V`; §7.3: predicate and dimension criterion | matches |

- Supplier citations resolved at this head: all 15 citations of PadicPeriodRings in the folder (§§1.2, 1.9, 3.1–3.3, 4.1–4.3, 5.1–5.6, 6.1–6.3, 7.1–7.3), every section present and on the cited subject; none keeps a number of `main`. Against the correspondence of `main`'s numbers: old §§1.2, 1.4 → §§1.2, 1.9; old §3 → §§4.1–4.3; old §4.1 → §§3.1–3.3, 5.1–5.6; old §4.2 → §§6.1–6.3; old §4.3 → §§7.1–7.3; nothing cited on `main` is lost.
- Other suppliers named in the changed passages, opened at this head: CrystallineRepresentationsAndKisinModules §§1.3, 1.4, 1.5, 3.1, 3.5, 3.7 and PadicHodgeTheory §8.1 keep their headings (the pull request changes no heading in them).
- Source locators: the change adds or alters no literature locator; the README flags none as unverified. Seeded sample: only 8.2 falls in the change (first two rows); the other targets are untouched and unaffected.
- Record: no layer, heading, statement, Check or Lean declaration removed, renamed or added (8 layers at the merge base, 8 at the head); `Suggested.lean` changes one docstring line.
- Library at the pin: no `AMax` or `BMax` in the pinned Tau Ceti, so the docstring's "Neither has … `A_max` and `B_max`" holds.
- Dependency check: `depcheck: 47 roadmaps, 177 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: no output, exit 0 (the file declares nothing, so no one-tactic probe and no `#check` comparison applies). Pull request text: 42 sections counted in PadicPeriodRings (6+9+8+3+3+6+3+4); five Lean files changed, this one in a comment only; all 50 changed files lie in roadmap folders the pull request owns, none in the family's index.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII; nothing shared: the change states no object; `A_cris`, `A_max`, `B_cris`, `D_cris` and the crystalline predicate are PadicPeriodRings' (cited), `B_max`-admissibility is CrystallineRepresentationsAndKisinModules' (cited).

Source independence: changed passages only; 15 changed passages compared with the supplier sections they cite and with no literature source (they hold section numbers and the supplier's vocabulary), none shared; largest share of literature locators not recounted, Scholze2013 being the one cached source; contents not compared, the diff adding, removing and reordering no layer.

Research link: Layers 5–7 prove, for the cohomology of functors on test rings, forms of the primitive comparison and period isomorphism of Scholze (2013), the crystalline comparison of Bhatt–Morrow–Scholze (2018) and Hodge–Tate weights, for the ShortGRH family's Galois representations; rests on the README's summary, origins and references.

## Not verifiable

- The literature locators of the untouched sections: outside the change, not re-read.

## Source issues

- none

## For the human reviewers

- The decision on the new numbering of PadicPeriodRings was applied: this folder's 15 citations were checked against the new sections by subject, and no remark is raised for a number of `main` that changed.
