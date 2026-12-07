# Review of MordellLawrenceVenkatesh (pull request #4656 at 18b4017)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `a7a9df2`. The one changed sentence, the supplier contract for PadicHodgeTheory §3.3, now cites PadicPeriodRings §§6.1–6.3, 7.1–7.3 for the period functors and §§3.1–3.3, 5.1–5.6 for their carriers, which is exactly what PadicHodgeTheory §3.3 and PadicPeriodRings §§6.1, 7.1 say at this head; it takes up the previous format note. Accepted with no finding and no small correction; two format notes carried over on untouched text, neither blocking; nothing for a human to decide.

## N01 — Untouched text: the heading of Layer LV.7 and the title of §7.9 are the title of LV20 §6

`README.md`, lines 1759 and 1869: "Rational points on the base of an abelian-by-finite family" is word for word the title of Section 6 in the contents of LV20 (LV20 line 25). A title naming the mathematics, for example "Finiteness of rational points with few short Frobenius orbits", would be the roadmap's own. For a separate pull request.

## N02 — Untouched text: five targets have no `*Needs:*` line

`README.md`, §§0.22, 0.23, 9.10, 10.3 and 10.4 end at their locator with no line saying what they use. For a separate pull request.

## Previous findings

- The previous report (of `a7a9df2`) had no finding (no R01).
- Its format note N01 — repaired: "Section 3.3 supplies period functors from PadicPeriodRings §§6.1–6.3, 7.1–7.3 on the carriers of §§3.1–3.3, 5.1–5.6" (line 2773); §7.4 is no longer cited.
- Its format notes N02 and N03 — not repaired (untouched text): written again as N01 and N02 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence: PadicHodgeTheory §3.3 supplies period functors from PadicPeriodRings §§6.1–6.3, 7.1–7.3 on carriers of §§3.1–3.3, 5.1–5.6 | each cited id at this head; the consumer's own citation; the supplier's `*Needs:*` | PadicHodgeTheory §3.3 opens "PadicPeriodRings §§6.1–6.3, 7.1–7.3's `D_dR,D_cris,D_st`": same range. PadicPeriodRings §6.1 needs §§3.1–3.3, 5.1, 5.5; §7.1 needs §§3.1–3.3, 5.1–5.6. All 15 headings present | Holds | none |
| PadicPeriodRings §§6.1, 7.1 (cited): `D_dR` over `K`, `D_cris`, `D_st` over `K₀` | `V = 0`; `V = ℚ_p` with `K/K₀` ramified | `0` for all three (§6.3 Check); `D_dR = K`, `D_cris = K₀` by §7.1 fixed fields, distinct when `e > 1`; matches PadicHodgeTheory §3.3 Checks 1 and 3 | Consistent | none |
| Same sentence, unchanged clause: character of jump `k`, quotient by `χ_cyc^(−k)` finite on inertia | `χ = χ_cyc`; `χ = 1` | PadicHodgeTheory §3.3 Check: `ℚ_p(n)` has period `t^(−n)e_n`, jump `−n`; so `χ_cyc` has `k = −1`, quotient by `χ_cyc^1` trivial; trivial character: `k = 0`, quotient 1 | Holds | none |

The rows of the previous review for untouched statements stand as in the previous review, of `a7a9df2`.

- Cross-roadmap citations resolved: 15 PadicPeriodRings section ids of the changed sentence at this head (headings 3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.3 all present); PadicHodgeTheory §3.3 read in full at this head.
- Suppliers changed outside the folder since `a7a9df2` and cited by the changed sentence: PadicHodgeTheory (two added passages, in §§0.4 and 2.5; §3.3 and all headings unchanged) and PadicPeriodRings (§§4.1–4.3, 5.1–5.2 reworded to ideal-based carriers; no heading renumbered). Neither bears on the changed sentence.
- Record: against the merge base the folder differs in one README line; no layer, item or id removed or renumbered; `Suggested.lean` identical.
- Dependency check: `depcheck: 50 roadmaps, 241 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/MordellLawrenceVenkatesh/Suggested.lean`: one `declaration uses sorry` (59:8), nothing else. Automatic checks: all passed.
- Source locators checked: 0 new (the changed sentence cites roadmap sections only); the seeded sample lies wholly in untouched text and was not re-verified.
- Pull request text read against the head: "eight layers with 42 numbered sections" recounted on PadicPeriodRings (6+9+8+3+3+6+3+4 = 42); "updates the affected citations across the roadmaps" covers this folder's one line; no sentence contradicted.

Overlap check: read GaloisSectionsPadicPeriodMaps, MappingClassGroupsAndCanonicalRepresentations, MordellLawrenceVenkateshPartII; nothing shared (the change touches a citation only, no ownership; no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; 1 passage compared with 1 source (LV20), none shared (the changed text is a list of section numbers of another roadmap); largest share LV20, 111 of about 147 locators by a pattern count; no layer added, removed or reordered, so contents were not compared again.

Research link: Layers LV.2–LV.4 and LV.7 are the period-map method and Proposition 5.3 of Lawrence–Venkatesh (2020, LV20); LV.8–LV.10 prove full monodromy of the Kodaira–Parshin family, their Theorem 8.1, giving a second proof of Mordell's conjecture. Rests on the README summary and LV20 §§1, 5–8.

## Not verifiable

- GX13, BO78 and Fal83 locators: in untouched text, outside this incremental re-review; not re-opened.

## Source issues

- none

## For the human reviewers

- none
