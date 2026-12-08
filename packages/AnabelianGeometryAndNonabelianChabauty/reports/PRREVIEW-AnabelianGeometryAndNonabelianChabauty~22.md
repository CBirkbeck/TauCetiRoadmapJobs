# Review of AnabelianGeometryAndNonabelianChabauty (pull request #4656 at 30a5c54)

**Verdict:** accepted

**Summary.** An incremental re-review of the one line changed since `34a16fd`: the Dependencies paragraph of Layer 3 now cites PadicPeriodRings §§6.1–6.3, 7.1–7.4 for the period invariants and admissibility, which is where the supplier states them at this head, so the one finding of the previous review is repaired and no finding remains. The description now names this roadmap among the files the overlapping pull request changes. There is one format note in untouched text, not blocking; nothing is left for a human to decide.

## N01 — Untouched text: code spans in §4.6 and the supplier contracts take in prose words

Lines 6677 and 9007 of `TauCetiRoadmap/AnabelianGeometryAndNonabelianChabauty/README.md` have the code spans "`subgroup H¹_g(G_F,V)`", "`H¹_g at`" and "`subgroup H¹_g`". Moving "subgroup" and "at" outside the backticks fixes them. For a separate pull request.

## Previous findings

- R01 — repaired: line 6452 now reads "PadicPeriodRings §§3.1–3.3, 5.1–5.6 (topological period rings and structure maps) and §§6.1–6.3, 7.1–7.4 (period tensor invariants and admissibility)"; the repair changes nothing else.

The previous small correction C01 is settled: the description now says the pull request moving published theory to the general roadmaps "also changes SelmerLengthBoundsAndLocalLifting, WachLatticesOverTheCyclotomicTower, PhiGammaModulesAndIwasawaCohomology and AnabelianGeometryAndNonabelianChabauty". The previous format note N01 is unchanged and is N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Line 6452, "§§6.1–6.3, 7.1–7.4 (period tensor invariants and admissibility)" | PadicPeriodRings §§6.1, 7.1, 7.3, 7.4 at this head | §6.1: `D_cris`, `D_st`, `D_dR` as invariants of `B⊗V` and maps `α_B,V`; §7.1: fixed fields `K₀`, `K`; §7.3: predicate by `α_cris,V` an isomorphism; §7.4: fundamental sequence | Citation supplied; change none |
| Same line, "§§3.1–3.3, 5.1–5.6 (topological period rings and structure maps)" | headings of Layers 3 and 5 at this head | §§3.1–3.3: `B_dR` completion, topology, logarithmic period; §§5.1–5.6: crystalline, maximal, semistable rings, period topologies | Citation supplied; change none |
| All 17 lines citing PadicPeriodRings by section | section ranges on each line against the supplier's 42 headings | every range is among §§1.7–1.9, 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4; all exist; the wording at line 6452 now equals that of the other 14 lines with the same parenthetical | Consistent |

The rows of the previous review for untouched statements stand as in the previous review, of `34a16fd`.

- Changed passages: one line (1 insertion, 1 deletion), the section range in the Dependencies of Layer 3; `Suggested.lean` unchanged. No target of the seeded sample has a changed statement, so no source locator was re-read (0 locators).
- Cross-roadmap citations resolved: 17 lines citing PadicPeriodRings re-read against `TauCetiRoadmap/PadicPeriodRings/README.md` at this head, 17 correct. Since `34a16fd` the supplier retitled Layers 1–2, §§1.3, 1.4 and 7.3 and reordered §§2.2–2.3; no number this roadmap cites changed its subject.
- Merge base against head: 17 insertions, 17 deletions in `README.md`, all section ranges of PadicPeriodRings citations; no layer, heading or Lean declaration added, removed or renamed.
- Files changed by the pull request outside this folder: 47 files, all inside the 42 other roadmap folders that are the pull request's own; none elsewhere.
- Automatic checks: all passed on this head. Dependency check: `depcheck: 45 roadmaps, 218 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the `sorry` warning (61:8); the three elaborated types are as in the previous review, no binder lost.
- Pull request text: title and description describe the reorganisation of PadicPeriodRings with consumer citations updated, which is this folder's whole change; no section, headline or supplier of this roadmap is added or removed, and the overlapping pull requests that change this README are named with the stated order (this one first).
- Overlaps: no id this roadmap cites is dropped by an open pull request, none is defined only by an open revision, and this pull request drops no id of this roadmap.

Overlap check: read PadicPeriodRings (this pull request's head), EffectiveDiophantineMethods, PadicDifferentialEquationsAndRigidCohomology, InverseGaloisAndArithmeticFundamentalGroups (main, closest by vocabulary; the open list repeats PadicDifferentialEquationsAndRigidCohomology; the list by results is empty); nothing shared; the period rings and invariant functors are owned by PadicPeriodRings and only cited here.

Source independence: changed passages only: 1 passage compared with 0 sources (the changed text is a section range of another roadmap, with no source wording), none shared; largest share of locators in the whole README is kim2005 (136 of 522, as counted in the last full review); the arrangement was not compared because no layer is added, removed or reordered.

Research link: Layers 2 and 4–6 develop the unipotent path torsors, Selmer varieties and quadratic Chabauty equations of Kim (2005, 2009) and Balakrishnan–Dogra (2018, 2021); Layer 3 the Isom theorems of Tamagawa (1997) and Mochizuki (1996, 1999). Rests on the README's statement of purpose and its reference list.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
