# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4656 at 4e8b9f1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `dbc05b1`, and this round read the pull request's title and description, as they stand now, against the head. The 23 citations of PadicPeriodRings in this roadmap still point to the sections that state what is cited after the supplier's §3.1 gained the algebraic-closure lift and Colmez's density theorem, and the title and description describe this folder's change correctly. No finding; one small correction (the description states a merge order for one of the open pull requests that conflict in this README, not for #3027) and one format note in untouched text, neither blocking; two decisions of the human reviewers were applied.

## C01 — The description states an order against #4629 only, while #3027 also conflicts in this roadmap's README

A reader of the description learns that "Open PR #4629 also changes PadicPeriodRings and some of these consumers. Whichever PR lands second must be rebased on the first", and would conclude that #4629 is the only open pull request this one collides with. A trial merge of this head with the head of #3027 (`7633b39`) reports a content conflict in `TauCetiRoadmap/AnabelianGeometryAndNonabelianChabauty/README.md` (six conflicting files in all). The description names no order for it.

The smallest change is one more sentence in that paragraph, for example: "#3027 also changes AnabelianGeometryAndNonabelianChabauty and other consumers; whichever lands second is rebased on the first and keeps the migrated section references." If the other open revisions that touch this README (#4186, #4189, #4349, #4355, #4396, #4628) conflict as well, the same sentence can name them; their heads were not trial-merged in this review.

## N01 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

In `TauCetiRoadmap/AnabelianGeometryAndNonabelianChabauty/README.md` the code spans "`subgroup H¹_g(G_F,V)`", "`H¹_g at`" (§4.6) and "`subgroup H¹_g`" (the supplier contracts) include the words "subgroup" and "at". Moving those words outside the backticks fixes them. For a separate pull request.

## Previous findings

- none: the previous report, of `dbc05b1`, had no finding. Its format note N01 is unchanged and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| README citations "PadicPeriodRings §§3.1–3.3, 5.1–5.6 (topological period rings and structure maps)" (6 linked citations), against §3.1 as changed since `dbc05b1` | `K=ℚ_p`, `X²−p`; `J=ker θ_dR`; `K` against `K̄` | Two Hensel lifts of `±√p` have distinct residues `±√p`; mod `J` the image is `K̄⊂C_K`, dense; `K` is closed in `C_K`, so not dense: §3.1 still states the de Rham carrier, `θ_dR`, DVR and field | Citation supplied; change none |
| README citations "§§6.1–6.3, 7.1–7.4 (period tensor invariants and admissibility)" (14 linked citations, and one joined to the previous range), against §7.2 as reworded | `V=ℚ_p(1)`; the line `ℚ_p·t` | `D_cris(ℚ_p(1))=K₀·t⁻¹⊗e`, rank 1 = dim V; `t` a unit in `B_cris`, `θ(t)=0` in `B_dR⁺`: agrees with §7.2's stable-line criterion | Citation supplied; change none |
| "*Needs:* PadicPeriodRings §§1.7–1.9, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4" (was "§§1.4–1.5, 4.1–4.3") | supplier headings at this head; description's table | 1.7 cochain approximation, 1.8 cocycle correction, 1.9 Tate cohomology = old §1.4; old §1.5 → §§3.1–3.3; old §4.1 → §§3.1–3.3, 5.1–5.6; §§4.2–4.3 → §§6.1–6.3, 7.1–7.4 | Consistent with the table |
| Description: "eight layers and 42 numbered sections" | count of `###` section headings per layer of PadicPeriodRings | 6+9+8+3+3+6+3+4 = 42; Layers 0–7 with the eight titles the description lists | True |
| Description: "The five changed Lean files differ from current main only in comments and whitespace" | diff of every `.lean` file against the merge base | 5 files (BreuilKisinModules, PadicPeriodRings, WachLatticesOverTheCyclotomicTower, CrystallineRepresentationsAndKisinModules, PadicComparisonForFunctorCohomology); every changed line is inside a docstring or module comment | True |

The rows of the previous reviews for untouched statements stand as in the previous review, of `dbc05b1`.

- Changed passages: none in the folder (0 lines since `dbc05b1`); `Suggested.lean` unchanged. No target of the seeded sample has a changed statement, so no source locator was re-read (0 locators).
- Against the base (merge base `0898baf`): 51 files in 46 folders, every one a roadmap folder the pull request owns; this folder's share is 17 insertions and 17 deletions in the README, all section ranges of PadicPeriodRings; no heading, layer or Lean declaration added or removed.
- Cross-roadmap citations resolved: the 23 citations of PadicPeriodRings (three `*Needs:*` ranges, 20 supplier-contract links) against the supplier's 42 headings at this head. Since `dbc05b1` the supplier changed in §3.1 (lift, density, checks, sources), §5.1 (one sentence), §5.5 and §7.2 (wording) and its references; no heading moved.
- This README cites neither the algebraic-closure lift, Colmez's density theorem nor VectorBundlesAndIsocrystalsPartII (no occurrence of the name; "density" occurs only for Kim's Zariski density in Layer 5), so the move of §0.8 touches no citation here.
- Dependency check: `depcheck: 50 roadmaps, 220 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (61:8).
- Pull request text: the title names the division of PadicPeriodRings; "migrates consumer citations by mathematical subject" is this folder's whole change; the correspondence table gives each of the three old ranges this README used; the merge base it names, `0898baf`, is the merge base. One omission, C01.
- Overlaps: no id this roadmap cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap.

Overlap check: read PadicPeriodRings (this pull request's head), EffectiveDiophantineMethods, PadicDifferentialEquationsAndRigidCohomology, InverseGaloisAndArithmeticFundamentalGroups (main, closest by vocabulary; the open list repeats InverseGaloisAndArithmeticFundamentalGroups; the list by results is empty); nothing shared; the period rings and invariant functors are owned by PadicPeriodRings and only cited here.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder has no changed text), none shared; largest share of locators in the whole README is kim2005 (136 of 522, as counted in the last full review); the arrangement was not compared because no layer is added, removed or reordered.

Research link: Layers 2 and 4–6 develop the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). Rests on the README's statement of purpose and its reference list.

## Not verifiable

- The description's counts of its own audit ("All 2,359 parsed external PadicPeriodRings citations resolve", "1,001 roadmaps") were not recomputed; they are about other folders.
- Whether the heads of #4186, #4189, #4349, #4355, #4396, #4628 and #4629 conflict with this head in this README: their heads were not available for a trial merge; only #3027 was merged on trial.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new numbering of PadicPeriodRings was applied: this folder's 17 changed lines only translate section ranges, and each new range states what the line cites.
- The decision of 2026-12-08 moving VectorBundlesAndIsocrystalsPartII §0.8 to PadicPeriodRings §3.1 was applied: this roadmap cites neither the lift nor the density theorem, so no citation here needed repointing.
