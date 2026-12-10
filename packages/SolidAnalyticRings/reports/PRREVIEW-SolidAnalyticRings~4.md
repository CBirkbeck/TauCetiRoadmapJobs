# Review of SolidAnalyticRings (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `88b1f7a`. Checked: the replacement of the cardinal-interchange supplier gap by a citation of EnhancedDerivedSheaves E5:presentability.6 (a section this pull request adds) in §4.1, the Layer 4 Dependencies, the supplier contracts and the two consumer paragraphs; the revised count of required facts in the overview; the HTT and RC locators of §4.1; the description; and the previous review's remarks, at the same head. The cited section exists and states the interchange with hypotheses that cover the use in §4.1 (κ = ω₁, J ω₁-filtered, K with countably many nondegenerate simplices), so there is no finding. Two small corrections and two format notes, none blocking; the scope and licence facts for the human reviewers are unchanged.

## C01 — The RefinedTraceMethods paragraph no longer says that §6.4 still rests on the independent-bounds law

Before the change this paragraph told RefinedTraceMethods what §6.4 was conditional on. It now names only E5:presentability.6 (line 781), so a reader can take "the full bounded-below p-complete comparison of §6.4" to be free of supplier gaps. It is not: the *Needs:* line of §6.4 (line 603) lists "§4.2 (independent bounds)", its route (line 601) uses "the independent-bound law of §4.2", and §4.2 rests on gap:light-countable-ab6 (line 409). The overview (line 15) and the HabiroRings paragraph (line 779) both say so. One clause repairs it, for example "; its integer null-family step still rests on the independent-bounds law used in §4.2".

## C02 — Two supplier gaps inherited from `main` remain declared

gap:light-measure-site-comparison (§7.4, lines 747–751; Layer 7 Dependencies, line 775; contract, line 839) and gap:light-countable-ab6 (§4.2, line 409; Layer 4 Dependencies, line 425; contract, line 841) were on `main` already; this change neither introduces nor alters them. The repair, for a later change: state each in VStackSheavesAndLisseCategories as a new section at the end of Layer VS2, which holds VS2.1 and VS2.2, and cite that section here; or state the law in this roadmap if it is special to it.

## N01 — The rewritten supplier paragraph keeps an extraction line number

Line 833 cites "HTT line 18705", which a reader holding HTT cannot use. The locator beside it, Proposition 5.3.3.3, printed p.394, suffices; the line number could go.

## N02 — Untouched text: README §4.1, line 389: the Q locator is an extraction line only

"Q line 3688" names no result; the passage lies in the proof sketch of Q Lemma B.8 (printed p.80), which is how the Layer 5 Dependencies cite it. The same form of locator ("HTT line", "RC line") recurs through the untouched text; for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.1 interchange via E5:presentability.6 (lines 389–393) | κ = ω₁; K = N(Δ); K = ∅; J = ∗ | ω₁ infinite regular; countably many nondegenerate simplices < ω₁; K = ∅: 0 → 0; J = ∗: lim_K F on both sides | supplier hypotheses cover the use | none |
| §4.1 negative control | J = N(ℕ), K = discrete ℕ, F(n,k) = Hℤ for k<n, else 0 | π₀ left ⊕_ℕ ℤ, right ∏_ℕ ℤ; ℕ is ω-filtered, not ω₁-filtered (countable subset ℕ unbounded) | interchange fails exactly outside the hypothesis | none |
| E5:presentability.6, spectra clause (cited line 833) | levelwise reduction in loop towers | Ω is a finite limit, commutes with ω-filtered colimits; J ω-filtered by `SSet.IsCardinalFiltered.of_le`; limits levelwise | "stabilization consequence" sound | none |
| HTT Proposition 5.3.3.3, printed p.394 (lines 389, 833) | HTT line 18705 | κ regular; I κ-filtered iff colim_I : Fun(I,S) → S preserves κ-small limits | supports the spaces clause | N01 |
| RC Remark 4.0.3, p.28 (line 389) | RC line 1411, page head "28" at RC line 1402 | presentable C in which totalizations commute with ℵ₁-filtered colimits | supports the sectionwise claim | none |
| Overview, "Two general facts … of VStackSheavesAndLisseCategories" (line 15) | gap tokens at head | 2 slugs: light-measure-site-comparison, light-countable-ab6; both contracts name VStackSheavesAndLisseCategories; §5.3 Needs §4.2 (line 503), §6.4 Needs §4.2 (line 603) | sentence true | none |
| HabiroRings paragraph, "its one named gap" (line 779) | gap tokens used in §§1–6 | light-countable-ab6 only (lines 409, 425); the other is used in §7.4 and Layer 7 | sentence true | none |
| RefinedTraceMethods paragraph (line 781) | inputs of §6.4 | §4.1 → E5:presentability.6 (stated); §4.2 → gap:light-countable-ab6 (not stated) | true, incomplete | C01 |
| Headline theorems in `Suggested.lean` | elaboration at head | exit 0; `sorry` warnings at lines 124, 137, 148, 160 only; file unchanged since `88b1f7a` | sound | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.1 (route, Needs) | EnhancedDerivedSheaves E5:presentability.6 | yes, added by this pull request | yes: κ-filtered colimits against limits over K with fewer than κ nondegenerate simplices, in Spaces and Sp, κ infinite regular | used at κ = ω₁ |
| §4.1 (Needs) | EnhancedDerivedSheaves E0.8 | yes, on main | yes: filtered diagrams, cardinal filteredness | unchanged citation |
| §4.1 (Needs) | EnhancedDerivedSheaves E5:presentability.2 | yes, on main | yes: Sp = Sp(Spaces_∗) as loop towers | unchanged citation |
| §4.1 (Needs) | EnhancedDerivedSheaves E5:abstract.2 | yes, on main | yes: left module objects over an E₁-algebra | unchanged citation |
| Layer 4 Dependencies | EnhancedDerivedSheaves E0.8, E5:abstract.2, E5:presentability.2, E5:presentability.6 | yes | yes, as above | — |
| Layer 4 Dependencies | VStackSheavesAndLisseCategories VS2.1 | yes, on main | the AB6 law is the inherited gap | C02 |
| Downstream, RefinedTraceMethods | EnhancedDerivedSheaves E5:presentability.6 | yes | yes, through §4.1 | C01 |
| Downstream, HabiroRings | HabiroRings §§2.8–2.12, §2.11 | yes, on main | consumer sections | unchanged citations |
| Supplier contracts (line 833) | EnhancedDerivedSheaves E5:presentability.6, E5:presentability.2 | yes | yes | N01 |

- Previous review's remarks: it had no finding at this same head; its two corrections and two format notes are untouched by any change and are carried above after re-verification.
- Source locators checked against the text: 2 (HTT Proposition 5.3.3.3; RC Remark 4.0.3). The seeded targets other than §4.1 lie in untouched text the change does not affect.
- Library declarations opened at the pin: Tau Ceti `SSet.IsCardinalFiltered` and `SSet.IsCardinalFiltered.of_le` (AlgebraicTopology/SimplicialSet/CardinalFiltered.lean); no pinned declaration proves the ∞-categorical interchange, so nothing is duplicated.
- Cross-roadmap citations resolved: the 9 rows above. The slug `cardinal-interchange` occurs nowhere under `TauCetiRoadmap/` at this head; E5:presentability.6 is cited from SolidAnalyticRings, HabiroCohomologyFoundationsPartII and listed in the supplier's consumer list for §4.1.
- Dependency check: `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Record: 0 headings, layers or Lean declarations removed, renamed or added against `88b1f7a`; changes outside the folder are README files of the pull request's own folders only.
- Automatic checks: all passed; notes only (a bare `import Mathlib`; the two inherited gaps, C02).
- Pull request text: the EnhancedDerivedSheaves row of the units table, the note that the Summary "now counts two general facts taken from VStackSheavesAndLisseCategories", and the paragraph naming #4629 with the rule that the second to merge takes `main` in, agree with the head. Nothing to correct.
- Overlap check: read HabiroRings, AnalyticStacks, RefinedTraceMethods; the interchange of κ-filtered colimits with κ-small limits is owned by EnhancedDerivedSheaves E5:presentability.6 and consumed here; nothing else shared. #4629 conflicts with this pull request only in other folders' READMEs, and the description states the order.
- Source independence: changed passages only; 5 passages compared with 2 sources (HTT, RC), none shared beyond the statement of HTT Proposition 5.3.3.3, which the mathematics forces; largest share RC; no layer added, removed or reordered, so the arrangement was not compared.
- Research link: solid spectra on the light condensed site extend Clausen–Scholze's solid and analytic theory (CS 2019, AG 2020, AS 2023) and Rodríguez Camargo's notes (RC 2026); the completed-sum and p-complete comparisons feed Wagner's Habiro and q-de Rham work (Q 2025, W 2025) and Meyer–Wagner (MW 2026). Rests on the README's overview and sources.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- **Scope.** The source with the most locators, RC (Rodríguez Camargo, Notes on Solid Geometry, 2026), is an unpublished preprint; CS and AG are lecture notes and AS a lecture transcript; HTT is the refereed source the changed passages cite.
- **Licence.** MW is read from an author version and AS is a contributors' transcript; neither licence status was settled here (this change cites neither).
