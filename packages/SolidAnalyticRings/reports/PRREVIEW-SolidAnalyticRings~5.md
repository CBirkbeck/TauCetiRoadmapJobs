# Review of SolidAnalyticRings (pull request #5304 at a1420c3)

**Verdict:** accepted

**Summary.** An incremental re-review of the 54 lines changed since `bcc3230`: one sentence of the README (the RefinedTraceMethods paragraph of the downstream consumers) and the generated `PROGRESS.md` and `STATUS.md`, which arrive from `main` and are identical to `main`'s. The new clause is true against §6.4 and §4.2 and repairs the previous review's first correction; no statement, heading or Lean declaration changed, and there is no finding. One small correction (the two supplier gaps inherited from `main`) and two format notes remain, none blocking; the scope and licence facts for the human reviewers are unchanged.

## C01 — Two supplier gaps inherited from `main` remain declared

gap:light-measure-site-comparison (§7.4, lines 747–751; Layer 7 Dependencies, line 775; contract, line 839) and gap:light-countable-ab6 (§4.2, line 409; Layer 4 Dependencies, line 425; contract, line 841) were on `main` already; this pull request neither introduces nor alters them, and the new clause at line 781 only names the second where §6.4 uses it. The repair, for a later change: state each in VStackSheavesAndLisseCategories as a new section at the end of Layer VS2, which holds VS2.1 and VS2.2, and cite that section here; or state the law in this roadmap if it is special to it.

## N01 — The supplier paragraph on E5:presentability.6 keeps an extraction line number

Line 833 cites "HTT line 18705", which a reader holding HTT cannot use. The locator beside it, Proposition 5.3.3.3, printed p.394, suffices.

## N02 — Untouched text: §4.1, line 389, gives the Q locator as an extraction line only

"Q line 3688" names no result; the passage lies in the proof sketch of Q Lemma B.8 (printed p.80), which is how the Layer 5 Dependencies cite it. The same form ("HTT line", "RC line") recurs through the untouched text; for a separate pull request.

## Previous findings

The previous report, of `bcc3230`, had no finding (no R-numbered remark). Its other remarks:

- C01 (previous) — repaired: line 781 now reads "its integer null-family step rests on the independent-bounds law used in §4.2, the one named gap of §§1–6". The repair introduces no new problem (row 1 below).
- C02 (previous) — not repaired, and not blocking: the two inherited gaps stand as on `main`; written again as C01.
- N01 (previous) — not repaired: "HTT line 18705" is still at line 833; written again as N01.
- N02 (previous) — not repaired: "Q line 3688" is still at line 389; written again as N02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 781, "its integer null-family step rests on the independent-bounds law used in §4.2" | route and Needs of §6.4 | route (line 601): "the independent-bound law of §4.2" for the integer null-family formula; Needs (line 603): "§4.2 (independent bounds)" | clause true | none |
| Line 781, "the one named gap of §§1–6" | gap tokens by layer | light-countable-ab6: lines 409, 425 (Layer 4), named in prose at 537 (Layer 5); light-measure-site-comparison: lines 747, 751, 775 (Layer 7) only | one gap in §§1–6; clause true | none |
| §4.2 independent-bounds law (cited by the new clause) | B_j = ℚ, subgroups (1/n!)ℤ, on points | independent colimit: (x_j) with x_j ∈ (1/n_j!)ℤ for free n_j, all of ∏ℚ; diagonal colimit colim_n ∏(1/n!)ℤ omits (1/(j+1)!)_j | law is the independent form; the diagonal form would be false | none |
| Line 781, "depends on EnhancedDerivedSheaves E5:presentability.6" | κ = ω₁; the countable p-power tower; J = countable subsets of a coproduct's index set | ω₁ infinite regular; tower has countably many nondegenerate simplices < ω₁; countable unions of countable sets countable, so J is ω₁-filtered | supplier hypotheses cover the use in §6.4 via §4.1 | none |
| Headline theorems in `Suggested.lean` | elaboration at head | exit 0; `sorry` warnings at lines 124, 137, 148, 160 only; file unchanged since `bcc3230` | sound | none |

All other statements are untouched and stand as in the previous review, of `bcc3230`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Downstream consumers, RefinedTraceMethods paragraph (line 781) | EnhancedDerivedSheaves E5:presentability.6 | yes, added by this pull request (unit unchanged since `bcc3230`) | yes: κ-filtered colimits against limits over K with fewer than κ nondegenerate simplices, for Spaces and Sp | used at κ = ω₁ through §4.1 |
| Downstream consumers, RefinedTraceMethods paragraph (line 781) | RefinedTraceMethods (consumer) | yes, on main and changed by this pull request | its contract cites SolidAnalyticRings §§1.1–1.5, 2.1–2.4 and 6.4 | consumer, no return dependency |

- Changed lines since `bcc3230`: README line 781 only; `PROGRESS.md` and `STATUS.md` are generated and equal `main`'s (the folder's diff against `main` is the README alone, 7 insertions and 7 deletions, as at the previous head).
- Seeded sample: none of the fifteen sampled targets lies in a changed passage; the changed sentence cites §4.2 and §6.4, checked in rows 1–4. No source locator was added or changed.
- Library declarations opened at the pin: none new; the changed sentence names none.
- Cross-roadmap citations resolved: the 2 rows above. EnhancedDerivedSheaves changed since `bcc3230` only in E3.5, E5:presentability.5 and its lists; E5:presentability.6 is word for word as reviewed.
- Dependency check: `depcheck: 28 roadmaps, 126 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Record: 0 headings, layers or Lean declarations removed, renamed or added against the merge base; changes outside the folder are files of the pull request's own folders only.
- Automatic checks: the worker's all passed (notes only: a bare `import Mathlib`; the two inherited gaps, C01). A rerun for this folder alone reports the other roadmap folders this pull request changes; they are its own.
- Pull request text: the EnhancedDerivedSheaves row of the units table (§E5:presentability.6 for SolidAnalyticRings), the note that the Summary "now counts two general facts taken from VStackSheavesAndLisseCategories", and the merge-order line "SolidAnalyticRings: this pull request → #4629" agree with the head. The added clause changes nothing the description states.
- Overlap check: read HabiroRings, AnalyticStacks, RefinedTraceMethods; the interchange of κ-filtered colimits with κ-small limits is owned by EnhancedDerivedSheaves E5:presentability.6 and consumed here; nothing else shared. #4629 conflicts with this pull request only in other folders' READMEs, and the description states the order.
- Source independence: changed passages only; 1 passage (the added clause of line 781) compared with 0 sources, since it cites none and restates the roadmap's own §§4.2 and 6.4; largest share RC; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: solid spectra on the light condensed site extend Clausen–Scholze's solid and analytic theory (CS 2019, AG 2020, AS 2023) and Rodríguez Camargo's notes (RC 2026); the completed-sum and p-complete comparisons feed Wagner's Habiro and q-de Rham work (Q 2025, W 2025) and Meyer–Wagner (MW 2026). Rests on the README's overview and sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope.** The source with the most locators, RC (Rodríguez Camargo, Notes on Solid Geometry, 2026), is an unpublished preprint; CS and AG are lecture notes and AS a lecture transcript; HTT is the refereed source the changed passages cite.
- **Licence.** MW is read from an author version and AS is a contributors' transcript; neither licence status was settled here (this change cites neither).
