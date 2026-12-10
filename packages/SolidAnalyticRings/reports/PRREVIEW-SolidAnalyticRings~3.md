# Review of SolidAnalyticRings (pull request #5304 at bcc3230)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `88b1f7a`. Checked: the replacement of the cardinal-interchange supplier gap by a citation of EnhancedDerivedSheaves E5:presentability.6, added by this pull request, in §4.1, the Layer 4 Dependencies, the supplier contracts and the consumer paragraphs; the revised gap count in the overview; the HTT locator; and the two findings of the previous review, both repaired. The cited section exists and states what §4.1 uses, with hypotheses that cover the use (κ = ω₁, J ω₁-filtered, K with countably many nondegenerate simplices), so there is no finding. Two small corrections and two format notes, none blocking; nothing new for a human to decide beyond the scope and licence facts already recorded.

## C01 — The RefinedTraceMethods paragraph no longer says that §6.4 still rests on the independent-bounds law

This paragraph used to tell RefinedTraceMethods what §6.4 was conditional on. With the change (line 781) it names only E5:presentability.6, so a reader can take the "full bounded-below p-complete comparison of §6.4" to be free of supplier gaps. It is not: §6.4's *Needs:* line (line 603) lists "§4.2 (independent bounds)", its route (line 601) uses "the independent-bound law of §4.2", and §4.2 rests on gap:light-countable-ab6 (line 409). The overview (line 15) and the HabiroRings paragraph (line 779) both say this. One clause would fix it, for example "; its integer null-family step still rests on the independent-bounds law used in §4.2". That wording names the law without adding a new gap token.

## C02 — Two supplier gaps inherited from `main` remain declared

gap:light-measure-site-comparison (Conventions, line 29; §7.4, lines 747–751; Layer 7 Dependencies, line 775; contract, line 839) and gap:light-countable-ab6 (§4.2, line 409; Layer 4 Dependencies, line 425; contract, line 841) were already on `main`. This change neither introduces nor alters them. The repair, for a later change: state each in VStackSheavesAndLisseCategories as a new section at the end of Layer VS2, the layer that holds VS2.1 and VS2.2, and cite that section here. Alternatively, state the law in this roadmap if it is special to it.

## N01 — The rewritten supplier paragraph keeps an extraction line number

Line 833 still cites "HTT line 18705". A reader holding HTT cannot use that. The printed locator next to it, Proposition 5.3.3.3 on p.394 of the 2017 author PDF, is enough, so the line number could be dropped.

## N02 — Untouched text: README §4.1, line 389: the Q locator gives only an extraction line

"Q line 3688" names no result. The passage is in the proof sketch of Q Lemma B.8, printed p.80, which is how Layer 5's Dependencies already cite it. The same habit of extraction line numbers runs through the untouched text. Since nothing here touched it, this is for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.1 interchange, now via E5:presentability.6 (lines 389–393) | κ = ω₁; K = N(Δ); K empty; J a point | ω₁ infinite regular; N(Δ) has countably many nondegenerate simplices, so totalizations qualify; K = ∅: both sides 0; J = ∗: both sides lim_K F | hypotheses of the supplier cover the use | none |
| §4.1 negative control vs supplier Checks | J = N(ℕ), K = discrete ℕ, F(n,k)=Hℤ for k<n | π₀: ⊕_ℕℤ vs ∏_ℕℤ; supplier's spaces case: ∅ vs ∗; ℕ has no bound for its countable subset ℕ, so not ω₁-filtered | agree with each other | none |
| E5:presentability.6 spectra clause (cited at line 833) | reduction to pointed spaces | S_* → S preserves K-limits (under-category) and filtered colimits (J weakly contractible); Ω commutes with filtered colimits (finite limit); levelwise limits in loop towers | route sound | none |
| HTT Proposition 5.3.3.3, printed p.394 (lines 389, 833) | 2017 author PDF, HTT line 18705 | running head "394 CHAPTER 5" on PDF p.412; states: κ regular, I κ-filtered iff colim_I : Fun(I,S)→S preserves κ-small limits | supports the spaces clause | none |
| Overview gap count (line 15) | gap tokens in the head | 2 remain (lines 29/751/839 and 409/841), both headed "What VStackSheavesAndLisseCategories must provide"; §5.3 → §4.2 (line 537); §6.4 Needs §4.2 (line 603) | sentence true | none |
| HabiroRings paragraph, "its one named gap" (line 779) | gap tokens in §§1–6 | only gap:light-countable-ab6 (line 409); site-comparison gap only in Conventions terminology, §7.4 and Layer 7; §1.3 route is "independent of cutoff realization" | sentence true | none |
| RefinedTraceMethods paragraph (line 781) | §6.4 inputs | Needs (line 603): §4.1 → E5:presentability.6 (true as stated); §4.2 → gap:light-countable-ab6 (not mentioned) | true but incomplete | C01 |
| Previous R01: `isLightSolid_closed_monoidal_reflection` | signature at head, Suggested.lean lines 148–155 | explicit `@` binders for m, s; no `letI` in any theorem type (`letI` only in the body of def `liftedSequence`, lines 93–95); elaborates | repaired | none |
| Previous R02: §2.1 locator (line 203) | text at head | "RC Example 4.6.4(1), p.44 … Proposition 4.6.2(2), p.43": pages as asked | repaired | none |
| §4.1 locators RC Remark 4.0.3 p.28, Q (line 389) | RC line 1411; Q line 3688 | RC: totalizations commuting with ℵ₁-filtered colimits, page-28 marker at RC line 1401; Q: proof sketch of Lemma B.8, page footer 80 | support the sectionwise claim | N02 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.1 (route, Needs) | EnhancedDerivedSheaves E5:presentability.6 | yes, added by this pull request | yes: κ-filtered/κ-small interchange in Spaces and Sp, κ infinite regular | κ = ω₁ instance |
| §4.1 (Needs) | EnhancedDerivedSheaves E0.8 | yes, on main | yes: `SSet.IsCardinalFiltered`, κ-filtered colimits | unchanged citation |
| §4.1 (Needs) | EnhancedDerivedSheaves E5:presentability.2 | yes, on main | yes: *spectra*, Sp = Sp(Spaces_∗) as loop-tower limit | unchanged citation |
| §4.1 (Needs) | EnhancedDerivedSheaves E5:abstract.2 | yes, on main | yes: *leftModuleObjects* for E₁-algebra modules | unchanged citation |
| Layer 4 Dependencies | EnhancedDerivedSheaves E0.8, E5:abstract.2, E5:presentability.2, E5:presentability.6 | yes | yes, as above | — |
| Layer 4 Dependencies | VStackSheavesAndLisseCategories VS2.1 | yes, on main | the AB6 law is the inherited gap | C02 |
| Downstream, RefinedTraceMethods | EnhancedDerivedSheaves E5:presentability.6 | yes | yes, through §4.1 | C01 |
| Downstream, HabiroRings | HabiroRings §§2.8–2.12, §2.11 | yes, on main | consumer sections | unchanged citations |
| Supplier contracts (line 833) | EnhancedDerivedSheaves E5:presentability.6, E5:presentability.2 | yes | yes | N01 |

- Source locators checked against the text: 4 (HTT Proposition 5.3.3.3 with its running head; RC Remark 4.0.3; Q proof sketch of Lemma B.8; RC Example 4.6.4(1) and Proposition 4.6.2(2) pages from the previous round). The other 14 seeded targets are in untouched text that the change does not affect.
- Library declarations opened at the pins: Tau Ceti `SSet.IsCardinalFiltered` (AlgebraicTopology/SimplicialSet/CardinalFiltered.lean), `SSet.HasCardinalFilteredColimits` (AlgebraicTopology/Quasicategory/CardinalFilteredColimit.lean); Mathlib `colimitLimitToLimitColimit_isIso` (CategoryTheory/Limits/FilteredColimitCommutesFiniteLimit.lean), Limits/Types/CardinalFiltered.lean. None proves the ∞-categorical interchange, so there is no duplication.
- Cross-roadmap citations resolved: 9 rows above. `cardinal-interchange` occurs nowhere at this head. On main it occurs in SolidAnalyticRings, RefinedTraceMethods and HabiroCohomologyFoundationsPartII, and this pull request rewrites all three.
- Dependency check: `depcheck: 30 roadmaps, 143 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SolidAnalyticRings/Suggested.lean` exits 0. The only warnings are `sorry` at lines 124, 137, 148 and 160. The file is unchanged since the merge base. Its module docstring names §4.1 as not statable, which is consistent with the change.
- Automatic checks at this head: every check passed. Notes only: a bare `import Mathlib`, and the two inherited gaps (C02).
- Record: no heading, layer, item or Lean declaration is removed or renumbered (0/0/0 against `88b1f7a`).
- Overlap check: read HabiroRings, AnalyticStacks, RefinedTraceMethods and EnhancedDerivedSheaves (#1330, #3923 heads by grep). The one object the change moves, the interchange of κ-filtered colimits with κ-small limits in spaces and spectra, is owned by EnhancedDerivedSheaves E5:presentability.6 (on main, earlier). HabiroRings (§§4.1–4.2 import, line 1220) and HabiroCohomologyFoundationsPartII consume it through this roadmap. Nothing else is shared. #4629 also edits this README (lines 593, 601, 823, 831, renaming E5:spectra-comparison to .1/.2), away from the lines changed here, and adds no E5:presentability id. The description gives the merge rule for both.
- Pull request text: the EnhancedDerivedSheaves row of the units table and the note "SolidAnalyticRings' Summary now counts two general facts taken from VStackSheavesAndLisseCategories, where it counted three from two roadmaps" agree with line 15. The text says it revises roadmaps on main. For this folder there is no removed section, no renumbering, no removed declaration and no supplier added or dropped. Nothing to correct.
- Source independence: changed passages only; 5 passages compared with 3 sources (HTT, RC, Q), none shared beyond the statement of HTT Proposition 5.3.3.3, which the mathematics forces. The largest share is RC, 37 of 99 extraction-line locators. The diff adds, removes or reorders no layer, so the arrangement was not compared.
- Research link: solid spectra over the sphere on the light condensed site extend Clausen–Scholze's solid and analytic theory (CS 2019, AG 2020, AS 2023) and Rodríguez Camargo's notes (RC 2026). The completed-sum and p-complete comparisons are inputs to Wagner's Habiro and q-de Rham work (Q 2025, W 2025) and Meyer–Wagner's refined TC− (MW 2026). This rests on the README's overview and sources.

## Not verifiable

- none
- Automatic checks set aside as false positives: the elaborated-signature listing treats a line of the module docstring of `Suggested.lean` that begins with the word "theorem" (line 22) as a declaration named `need`, and reports an elaboration error for it. The file elaborates cleanly.

## Source issues

- none

## For the human reviewers

- **Scope.** The source with the most locators, RC (Rodríguez Camargo, Notes on Solid Geometry, arXiv 2603.03012v1), is an unpublished preprint. CS and AG are lecture notes, and AS is a lecture transcript. The refereed source cited is HTT. Bosco is an arXiv preprint (2306.06100v1).
- **Licence.** MW is read from an author version dated 5 February 2026, and AS is a contributors' transcript of lectures. The licence status of neither was settled here (carried from the previous review; this change cites neither).
