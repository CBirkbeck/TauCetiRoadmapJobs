# Review of PadicComparisonForFunctorCohomology (pull request #4656 at cfef960)
Folder: `TauCetiRoadmap/ShortGRH/PadicComparisonForFunctorCohomology/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `97abea8`: three citations of PadicPeriodRings in the README were narrowed or completed (the Conventions and the notation table now cite §5.1 and §§5.1, 6.1; the `*Needs:*` line of 8.3 now also names §6.1). I opened §§5.1, 5.2 and 6.1 of PadicPeriodRings at this head and each states what is cited of it; the three places now agree with the supplier contract. Accepted: no finding, no small correction, no format note; one decision of the human reviewers was applied and nothing else is left for a human to decide.

## Previous findings

The previous review (of `97abea8`) had no finding and no small correction.

- N01 — repaired: line 129 reads "are those of PadicPeriodRings §5.1", line 164 "Conventions; PadicPeriodRings §§5.1, 6.1", and the `*Needs:*` line of 8.3 (line 1456) "PadicPeriodRings §§5.1–5.2, 6.1 (… and `D_cris`)", matching the contract (lines 1564–1566). No new problem introduced.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Conventions (line 129): `A_cris`, `B_cris⁺ = A_cris[1/p]`, `B_cris = B_cris⁺[1/t]`, `t`, `φ` are those of PadicPeriodRings §5.1 | `t = log[ε]`; a second basis `ε^a`, `a ∈ ℤ_pˣ`; `φ` on `t` | §5.1: `B_cris⁺ = A_cris[1/p]`; `BCris ≃ BCrisPlus[1/t]` for every basis; other period `a·t`, `a` a unit: same localization; `φ(t) = pt` | matches |
| Notation table (line 164): `B_cris`, `D_cris` in PadicPeriodRings §§5.1, 6.1 | `ℚ_p(1)`; zero representation; `Γ` over `G_p` | §6.1: `D_cris(V) = (B_cris ⊗ V)^{G_K}` over `K₀`, also for `Γ ↠ G_K` with `K = K_Γ`. `D_cris(ℚ_p(1)) = K₀·t⁻¹`, dimension 1; zero: 0 | matches |
| 8.3 `*Needs:*` (line 1456): carriers and comparison maps §§5.1–5.2, `D_cris` §6.1 | `γ_n(ξ)`, `n = 2, p = 2`; `n = 3, p = 3` | §5.2: injective `A_cris → A_max`, `γ_n(ξ) ↦ (pⁿ/n!)(ξ/p)ⁿ`: `4/2 = 2`; `27/6 = 9/2`, `v₃ = 2 ≥ 0`. §6.1 defines the `D_cris` of 8.3's statement | matches |

The rows of the untouched statements stand as in the previous review, of `97abea8`.

- Supplier citations resolved at this head: the 3 changed citations (§§5.1; 5.1, 6.1; 5.1–5.2, 6.1) and the 12 unchanged ones of PadicPeriodRings in the folder (§§1.2, 1.9, 5.2, 6.1, 7.1–7.3); every section is present under that number and on the cited subject. The Conventions no longer cite §§3.1–3.3, 4.1–4.3, 5.2–5.6, 6.2–6.3; nothing they state needs those sections directly (§5.1 itself builds on Layers 3 and 4 and names them in its own needs).
- Source locators: the change adds or alters no literature locator; the README flags none as unverified; no target of the seeded sample falls in the changed passages (Conventions, notation table, the `*Needs:*` line of 8.3).
- Record: no layer, heading, statement, Check or Lean declaration removed, renamed or added (8 layers at the merge base, 8 at the head); `Suggested.lean` is unchanged since `97abea8`.
- Dependency check: `depcheck: 48 roadmaps, 181 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Elaboration of `Suggested.lean`: no output, exit 0 (the file declares nothing, so no one-tactic probe and no `#check` comparison applies).
- Pull request text against this head: 42 sections counted in PadicPeriodRings (6+9+8+3+3+6+3+4); eight layers with the listed titles; five Lean files changed; all 50 changed files lie in roadmap folders the pull request owns; the algebraic-closure lift the last commit moves to PadicPeriodRings §3.1 is stated in the description. No sentence contradicted, no change to this folder left unstated.
- Overlap check: read CohomologyOfFunctorsOnTestRings, CrystallineRepresentationsAndKisinModules, PerfectoidQuotientsPartII; nothing shared: the change states no object; `A_cris`, `B_cris`, `D_cris` are PadicPeriodRings' (cited). No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 3 changed passages compared with the supplier sections they cite and with no literature source (they hold section numbers and the supplier's vocabulary), none shared; largest share of literature locators not recounted, Scholze2013 being the one cached source; contents not compared, the diff adding, removing and reordering no layer.

Research link: Layers 5–7 prove, for the cohomology of functors on test rings, forms of the primitive comparison and period isomorphism of Scholze (2013), the crystalline comparison of Bhatt–Morrow–Scholze (2018) and Hodge–Tate weights, for the ShortGRH family's Galois representations; rests on the README's summary, origins and references.

## Not verifiable

- The literature locators of the untouched sections: outside the change, not re-read.

## Source issues

- none

## For the human reviewers

- The decision on the new numbering of PadicPeriodRings was applied: this folder's 15 citations were checked against the new sections by subject, and no remark is raised for a number of `main` that changed.
