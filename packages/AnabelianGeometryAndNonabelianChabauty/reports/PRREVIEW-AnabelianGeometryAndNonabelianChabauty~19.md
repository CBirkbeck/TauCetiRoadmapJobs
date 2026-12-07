# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4656 at a7a9df2)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 34 changed lines since `ffd6ddd`. The change re-points this roadmap's citations of PadicPeriodRings to that roadmap's new section numbers; all 17 changed lines were read against PadicPeriodRings at the merge base and at this head, and the dependency check and the elaboration of `Suggested.lean` were run. Sixteen lines are correct; one, the Dependencies paragraph of Layer 3, was updated only in its first half and now cites the divided-power-envelope sections for the period functors (one finding, a twelve-character repair). There is one format note in untouched text, one question for the author, and nothing for a human to decide.

## R01 (P2) — The Dependencies paragraph of Layer 3 still cites PadicPeriodRings §§4.2–4.3 for the period functors, which at this head are the sections on the divided-power envelope

A reader who follows the citation lands on the wrong mathematics, and the layer's stated dependencies omit the sections it does use. In the Dependencies of Layer 3 (`README.md` line 6452) the head reads "PadicPeriodRings §§3.1–3.3, 5.1–5.6 (topological period rings and structure maps) and §§4.2–4.3 (period tensor invariants and admissibility)". The first half was renumbered and the second was not. In `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, §4.2 is "The universal property and independence of presentation" and §4.3 "Completion and the integral logarithmic period", both of Layer 4, the principal Fontaine divided-power envelope; the invariant functors and the admissibility criteria that were §§4.2–4.3 at the merge base are now §§6.1–6.3 and §§7.1–7.4. The other sixteen changed lines make exactly this replacement, including the `Use` line of §3.7 in the same layer (line 5901).

Replace "§§4.2–4.3" by "§§6.1–6.3, 7.1–7.4" in that sentence. The description's sentence that consumer citations "all resolve to the new sections or layers" is then true of this folder; as the head stands, this one resolves to a section of another subject.

## N01 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

Lines 6677 and 9007 of `README.md` have the code spans "`subgroup H¹_g(G_F,V)`", "`H¹_g at`" and "`subgroup H¹_g`". Moving "subgroup" and "at" outside the backticks fixes them. For a separate pull request; a repair of this review leaves it alone.

## Questions for the author

- The description names four open pull requests that overlap consumer files and says their changes are not included. Does the open pull request that adds §2.0a to this roadmap (the move of published theory to the general roadmaps) also conflict with this one in this README, and if so which of the two is rebased on the other? Its head was not available to me, so I could not compare the two.

## Previous findings

The previous report (of another pull request's head, `7633b39`) had no findings and no small corrections. Its format note N01 (code spans) lies in untouched text and is not repaired; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Old PadicPeriodRings §1.4 → new §§1.7–1.9 (line 4408, §2.0) | the three items of §1.4 at the merge base | Base §1.4: finite-cochain control, cocycle limit, Tate's `H⁰`,`H¹`. Head: §1.7, §1.8, §1.9 hold the same three items, same finite `K/ℚ_p` | Agree |
| Old §1.5 → new §§3.1–3.3 (lines 4408, 4468, 9019) | headings and items | Base §1.5: one item, the de Rham period rings. Head Layer 3: completion and action, topology, logarithmic period and graded | Agree |
| Old §4.1 → new §§3.1–3.3, 5.1–5.6 (9 lines) | items of base §4.1 | Base: general-base period rings, maximal periods, ramified maximal periods. Head: §5.1, §5.2, §5.4 carry these items; general-base `B_dR` is Layer 3 | Agree |
| Old §§4.2–4.3 → new §§6.1–6.3, 7.1–7.4 (16 lines) | items of base §§4.2–4.3 | Base: period functors; period identities, crystallinity by comparison map, coefficient independence. Head: §6.1; §7.1, §7.3, §7.3 | Agree, except line 6452 (R01) |
| Line 6452, "§§4.2–4.3 (period tensor invariants and admissibility)" | PadicPeriodRings §§4.2, 4.3 at head | Head §4.2: universal property of the PD envelope; §4.3: its completion and integral `log`. No invariant functor there | Wrong: R01 |
| §2.0 Check, `V=ℚ_p(1)`: only Hodge–Tate piece and de Rham jump in degree −1 (cited text of line 4408) | `V=ℚ_p(1)`, `ℚ_p(−1)`, `ℚ_p`, `V=0`; `p=2` | Degree i is `ℂ_p(i+1)^{G_K}`: `K` for `i=−1`, else 0 by §1.9. `t⁻¹⊗e` invariant, in `Fil⁻¹`, not `Fil⁰`. Dual: `i=+1`. Trivial: `i=0` | Holds; matches supplier convention "jump −1" |

- Changed passages: 17 lines, all `*Needs:*`, `Use`, Dependencies or supplier-contract citations of PadicPeriodRings; no statement, Check, locator or Lean declaration changed. No target of the seeded sample has a changed statement; the sample's sections contain none of the 17 lines.
- Cross-roadmap citations resolved: 17 lines (23 renumbered citations and the one left at its old number) against `TauCetiRoadmap/PadicPeriodRings/README.md` at the merge base and at the head; 23 correct, 1 wrong (R01). No other citation of PadicPeriodRings by an old number remains in the README; `Suggested.lean` cites none.
- Other suppliers named in the changed lines (FiniteFlatGroupsAndIntegralPadicHodgeTheory R07.P2–P5, R07.P7.1, R07.3.0–R07.3.3; CrystallineCohomology CR.5.4; SelmerIwasawaCohomology §§2.7, 4.9): the pull request removes or renames no heading in those READMEs; the ids are present at the head.
- Merge base against head: 17 insertions, 17 deletions, all in `README.md`; all 8 layers present with their titles; no heading added, removed or renamed; `Suggested.lean` unchanged.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 51 roadmaps, 254 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (61:8). The three elaborated types are unchanged from the previous review; no binder lost.
- Pull request text: the title and description describe a reorganisation of PadicPeriodRings with consumer citations updated, which is what this folder's change is; no section, headline or supplier of this roadmap is added or removed. The one sentence the head does not bear out is quoted in R01.
- Ownership against open pull requests: the change names no new object, so no new ownership question arises; the supplier's scope section at this head keeps the rings and functors in PadicPeriodRings Layers 3–7.

Overlap check: read PadicPeriodRings (this pull request's head), EffectiveDiophantineMethods, PadicDifferentialEquationsAndRigidCohomology, InverseGaloisAndArithmeticFundamentalGroups (main, closest by vocabulary; the open list repeats PadicDifferentialEquationsAndRigidCohomology; the list by results is empty); nothing shared; the period rings and invariant functors are owned by PadicPeriodRings and only cited here.

Source independence: changed passages only: 17 citation lines compared with 0 sources (they contain section numbers of another roadmap and no source wording), none shared; largest share of locators in the whole README is kim2005 (136 of 522, as counted in the last full review); the arrangement was not compared because no layer is added, removed or reordered.

Research link: Layers 2 and 4–6 develop the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). Rests on the README's statement of purpose and its reference list.

## Not verifiable

- Whether the open pull request that adds §2.0a to this roadmap conflicts with this head in `README.md`: its head was not among the checkouts available, so the reported conflict was not confirmed (asked as a question).

## Source issues

- none

## For the human reviewers

- none
