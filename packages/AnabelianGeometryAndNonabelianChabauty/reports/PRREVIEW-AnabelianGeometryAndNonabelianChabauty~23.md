# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4656 at dbc05b1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `30a5c54`, and this round read the pull request's title and description against the head. The 17 lines of this roadmap that cite PadicPeriodRings still point, after the supplier's changes to §§5.5 and 7.2, to the sections that state what is cited, and the title and description describe this folder's change correctly (a migration of section ranges, no section, headline or supplier added or removed). No finding; one format note in untouched text, not blocking; one decision of the human reviewers was applied.

## N01 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

In `TauCetiRoadmap/AnabelianGeometryAndNonabelianChabauty/README.md` the code spans "`subgroup H¹_g(G_F,V)`", "`H¹_g at`" (§4.6) and "`subgroup H¹_g`" (the supplier contracts) include the words "subgroup" and "at". Moving those words outside the backticks fixes them. For a separate pull request.

## Previous findings

- none: the previous report, of `30a5c54`, had no finding. Its format note N01 is unchanged and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| README citations "PadicPeriodRings §§6.1–6.3, 7.1–7.4 (period tensor invariants and admissibility)" (14 lines), against §7.2 as changed since `30a5c54` | `V=ℚ_p(1)`; the line `ℚ_p·t` in `B_cris` and in `B_dR⁺` | `D_cris(ℚ_p(1))=K₀·t⁻¹⊗e`, rank 1 = dim V, so admissible; `t` a unit in `B_cris`; in `B_dR⁺`, `θ(t)=0`, not a unit: agrees with the Check of §7.2 | Citation supplied; change none |
| README citations "§§3.1–3.3, 5.1–5.6 (topological period rings and structure maps)" (8 lines), against §5.5 as changed | `B_st=B_cris[u]`, `N(u)=−1`, `φ(u)=pu`; branch `c∈K` | `Nφ(u)=N(pu)=−p`, `pφN(u)=pφ(−1)=−p`: `Nφ=pφN` holds; image of `u` is `ℓ_p+c`; the new tensor embedding stays inside §5.5 | Citation supplied; change none |
| Line 4408, "§§1.7–1.9 … continuous cohomology" | supplier headings 1.7–1.9 at this head | 1.7 cochain approximation, 1.8 correction of cocycles, 1.9 Tate cohomology (old §1.4 of main, per the description's table) | Citation supplied; change none |
| Description: "eight layers with 42 numbered sections" | count of `###` headings per layer of PadicPeriodRings | 6+9+8+3+3+6+3+4 = 42; layers 0–7, titles equal to the description's list | True |
| Description's migration table against this folder's 17 changed lines | old ranges at the merge base against new ranges at head | §4.1 → §§3.1–3.3, 5.1–5.6 (7 lines); §§4.2–4.3 → §§6.1–6.3, 7.1–7.4 (14); §1.4 → §§1.7–1.9; §1.5 → §§3.1–3.3: each as the table gives | Consistent |

The rows of the previous reviews for untouched statements stand as in the previous review, of `30a5c54`.

- Changed passages: none in the folder (0 lines since `30a5c54`); `Suggested.lean` unchanged. No target of the seeded sample has a changed statement, so no source locator was re-read (0 locators).
- Files changed outside the folder since `30a5c54`: six, in BreuilKisinModules, DerivedDeRhamCohomology, PadicHodgeTheory, PadicPeriodRings and SelmerIwasawaCohomology, all folders that are the pull request's own. Against the base: 48 files, all inside the roadmap folders the pull request owns.
- Cross-roadmap citations resolved: the 17 lines citing PadicPeriodRings re-read against the supplier's 42 headings at this head (no heading changed since `30a5c54`; the text of §§5.5 and 7.2 grew and stays on the cited subjects); SelmerIwasawaCohomology §4.9 and Layers 0 and 4 exist at this head (its four changed lines are in its own Dependencies paragraphs). This roadmap cites neither DerivedDeRhamCohomology, BreuilKisinModules nor PadicHodgeTheory.
- Dependency check: `depcheck: 45 roadmaps, 180 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed on this head. Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (61:8).
- Pull request text: the title names the reorganisation of PadicPeriodRings; the description says it "updates the affected roadmap and Suggested.lean citations", which is this folder's whole change (17 insertions, 17 deletions, section ranges only; no heading, layer or Lean declaration added or removed). The merge base it names, `e13c39f`, is the merge base. The open pull requests that also change this README (#3027, #4186, #4189, #4349, #4355, #4396, #4628, #4629) are all in its audit table with the stated order (this one first, they keep the migrated references).
- Overlaps: no id this roadmap cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap.

Overlap check: read PadicPeriodRings (this pull request's head), EffectiveDiophantineMethods, PadicDifferentialEquationsAndRigidCohomology, InverseGaloisAndArithmeticFundamentalGroups (main, closest by vocabulary; the open list repeats InverseGaloisAndArithmeticFundamentalGroups; the list by results is empty); nothing shared; the period rings and invariant functors are owned by PadicPeriodRings and only cited here.

Source independence: changed passages only: 0 passages compared with 0 sources (the folder has no changed text), none shared; largest share of locators in the whole README is kim2005 (136 of 522, as counted in the last full review); the arrangement was not compared because no layer is added, removed or reordered.

Research link: Layers 2 and 4–6 develop the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). Rests on the README's statement of purpose and its reference list.

## Not verifiable

- The description's counts of its own audit ("2,326 parsed external PadicPeriodRings citations resolve", "309 distinct complete head files") were not recomputed; they are about other folders and other pull requests.

## Source issues

- none

## For the human reviewers

- The decision of 2026-12-08 on the new numbering of PadicPeriodRings was applied: this folder's 17 changed lines only translate section ranges, and each new range states what the line cites.
