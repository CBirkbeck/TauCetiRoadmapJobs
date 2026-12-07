# Review of MordellLawrenceVenkatesh (pull request #4656 at a7a9df2)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `ffd6ddd`. The one changed sentence, the supplier contract for PadicHodgeTheory §3.3, replaces the citation of PadicPeriodRings §§4.1–4.3 by §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4; every section cited exists at this head with the content the sentence gives it, the untouched passages that cite PadicHodgeTheory still resolve, and the build and the dependency check are clean. Accepted with no finding and no small correction; three format notes, two of them on untouched text, none blocking; nothing new for a human to decide.

## N01 — The new range is wider than what PadicHodgeTheory §3.3 itself draws on for the functors

In "From other roadmaps" (line 2773) the sentence now reads "Section 3.3 supplies period functors from PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4". It is a faithful translation of the former §§4.1–4.3 (carriers, invariant functors, fixed fields with the fundamental sequence), so nothing is wrong. PadicHodgeTheory §3.3 at this head cites §§6.1–6.3, 7.1–7.3 for `D_dR`, `D_cris`, `D_st` and the admissibility criteria; §7.4 (the fundamental exact sequence) is used nowhere in this roadmap. The citation would be sharper as "§§6.1–6.3, 7.1–7.3 (on the carriers of §§3.1–3.3, 5.1–5.6)".

## N02 — Untouched text: the heading of Layer LV.7 and the title of §7.9 are the title of LV20 §6

`README.md`, lines 1759 and 1869: "Rational points on the base of an abelian-by-finite family" is word for word the title of Section 6 in the contents of LV20 (LV20 line 25). A title naming the mathematics, for example "Finiteness of rational points with few short Frobenius orbits", would be the roadmap's own. For a separate pull request.

## N03 — Untouched text: five targets have no `*Needs:*` line

`README.md`, §§0.22, 0.23, 9.10, 10.3 and 10.4 end at their locator with no line saying what they use. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Changed sentence: PadicHodgeTheory §3.3 supplies period functors from PadicPeriodRings §§3.1–3.3, 5.1–5.6, 6.1–6.3, 7.1–7.4 | each cited id at this head; old → new mapping | PadicPeriodRings headings: 3.1–3.3 de Rham rings, 5.1–5.6 crystalline/maximal/semistable, 6.1–6.3 functors, 7.1–7.4 fixed fields to fundamental sequence; all 16 present. Base §4.1/4.2/4.3 = carriers/functors/fixed fields | Holds | none (N01) |
| Same sentence, unchanged clause: character of jump `k` has `χ/χ_cyc^(−k)` finite on inertia; `χ∘Art = N^k` near 1 | `χ = χ_cyc`, `K = ℚ_p`; `χ = 1` | `g(t⁻¹⊗e) = χ⁻¹χ·t⁻¹⊗e`, fixed, in `Fil⁻¹∖Fil⁰`: jump `−1`; quotient by `χ_cyc^1` trivial; arithmetic Artin gives `u ↦ u⁻¹ = N^(−1)`. Trivial: `k = 0`, both sides 1 | Holds; agrees with PadicHodgeTheory §3.3 Check (`ℚ_p(n)`: period `t^(−n)e_n`, jump `−n`) | none |
| PadicPeriodRings §6.1 (cited): `D_dR(V) = (B_dR⊗V)^{G_K}` over `K`, `D_cris`, `D_st` over `K₀` | `V = 0`; `V = ℚ_p`, `K/K₀` ramified | `0` for all three; `D_dR = K`, `D_cris = K₀` by §7.1 (`B_dR^{G_K} = K`, `B_cris^{G_K} = K₀`), distinct when `e > 1` | Consistent with PadicHodgeTheory §3.3 Checks | none |
| `finrank_semilinearCentralizer_le` (the one headline in Lean; file unchanged) | elaborated signature read | binders `[FiniteDimensional E V]`, `hσ`, fixed-field hypothesis all present in the elaborated type | Unchanged since the merge base | none |

- Cross-roadmap citations resolved: 16 PadicPeriodRings section ids of the changed sentence at this head; PadicHodgeTheory §§3.2–3.5, 8.1–8.3 (its headings are identical at the merge base and at this head, so the untouched citations at lines 676, 693, 763, 1388, 1888, 2553 and 2771–2781 stand); PadicHodgeTheory §3.3 read in full at this head (lines 602–622), including its changed first paragraph.
- Supplier headings compared base against head for seven further folders this pull request changes and this roadmap cites (CrystallineCohomology, FiniteFlatGroupsAndIntegralPadicHodgeTheory, FaltingsFinitenessAndIsogenyTheorems, WeightsInEtaleCohomology, ArithmeticGaloisRepresentations, GaloisActionOnEtaleCohomology, NeronModelsAndSemistableAbelianVarieties): no heading changed.
- Record: README at the merge base against the head: one line differs; no layer, item or id removed, renumbered or retitled; `Suggested.lean` identical.
- Dependency check: `depcheck: 52 roadmaps, 251 edges, 0 problem(s)`; no UPWARD or CYCLE line. PadicPeriodRings and PadicHodgeTheory are on main and earlier in the merge order.
- Elaboration of `TauCetiRoadmap/MordellLawrenceVenkatesh/Suggested.lean`: one `declaration uses sorry` (59:8), nothing else. Automatic checks: all passed.
- Source locators checked: 1 (LV20 contents, title of §6, for N02). The seeded sample falls wholly in untouched, unaffected text and was not re-verified.
- Pull request text: title and description read against the head. "42 numbered sections" recounted (6+9+8+3+3+6+3+4 = 42); "updates the affected citations across the roadmaps" covers this folder's one line; all changes outside the folder lie in the folders the pull request owns. The folder on main is still the merge-base text, so no conflict.
- Previous review (of another pull request's head): no finding to check; its format notes N01 and N02 stand as N02 and N03 above.

Overlap check: read GaloisSectionsPadicPeriodMaps, MappingClassGroupsAndCanonicalRepresentations, MordellLawrenceVenkateshPartII; nothing shared (the change touches a citation only, no ownership; no open pull request changes this roadmap or drops an id it cites).

Source independence: changed passages only; 1 passage compared with 1 source (LV20), none shared (the changed text is a list of section numbers of another roadmap); largest share LV20, 111 of about 147 locators by a pattern count; no layer added, removed or reordered, so contents were not compared again.

Research link: Layers LV.2–LV.4 and LV.7 are the period-map method and Proposition 5.3 of Lawrence–Venkatesh (2020, LV20); LV.8–LV.10 prove full monodromy of the Kodaira–Parshin family, their Theorem 8.1, giving a second proof of Mordell's conjecture. Rests on the README summary and LV20 §§1, 5–8.

## Not verifiable

- GX13, BO78 and Fal83 locators: in untouched text, outside this review of the change; not re-opened.

## Source issues

- none

## For the human reviewers

- none
