# Review of CartesianDoubleCategories (pull request #3573 at fb66198)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 21 lines changed since f18aaa2, which had no finding, found none. The three changed passages (the list of names in the Conventions, the comparison with Lambert's monicity condition in 2.4, and the sentence on the source's proof in 3.3) were each checked against `Suggested.lean`, against the sources at their locators and by computation in spans, and are correct. There are one small correction and two format notes, none blocking; two points remain for the human reviewers.

## C01 — The description still presents Equipments as an open supplier that must merge first

A reader of the description would hold this pull request back for a supplier that is already in place. "It builds on the Equipments roadmap (#3572) and inherits its conventions by reference; #3572 merges first", and the merge order "#3572, #3573, …" after it, were written when Equipments was open; the Equipments roadmap is now on the main branch (`TauCetiRoadmap/Equipments/README.md`, with the sections 0.1, 2.1–2.4, 3.1–3.6 that this README cites, and the identification of the comparison cell in its 3.4). The right text would be: "It builds on the Equipments roadmap, which is on main", with the family's order starting at this pull request; "those links resolve once the three pull requests land" then concerns the two consumers only.

## N01 — The new list of names maps `isPullback_of_tabulator` to "item 2 of the theorem of 3.2", but the Lean statement is its first half

The Lean theorem states that a tabulator of `f_! ⊙ g^*` is a pullback; item 2 also has the converse (every pullback carries a unique tabulator cell). The entry for `mono_of_isInclusion` already says "the first half of item 1"; the same wording would fit here (Conventions, line 81).

## N02 — The sentence added to the API of 2.4 uses 0.1, 1.1 and 1.2, which the *Needs:* line of 2.4 reaches only through 2.1 and 2.3

The equivalence with Lambert's condition rests on `U_{a × b} ≅ U_a × U_b` (0.1), on products of cartesian cells being cartesian (1.1) and on the formula for `∧` (1.2), besides the theorem. Listing them, or writing "by the theorem and 1.1, 1.2", would say so.

## Previous findings

- none — the previous report, of f18aaa2, had no finding (R). Its small correction and format notes at this head:
- C01 (previous) — repaired: "The source asserts the statement in one sentence, without the identification." (3.3, line 721); read against the proof of [La26, Lemma 7.1].
- N01 (previous) — repaired: the Names paragraph now lists all 26 declarations of `Suggested.lean`, the six theorems each with its README statement (lines 71–82); see N01 above for one entry.
- N02 (previous) — repaired: "Lambert [La22, Definition 4.8] states the condition on the legs … as `(l_! ⊙ l^*) ∧ (r_! ⊙ r^*) ≅ U_T`" (2.4, lines 571–574).

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 2.4 API, new sentence: Lambert's condition says `⟨l, r⟩` is an inclusion; equivalent to joint monicity | `SpanDbl (Type u)`, tabulator = apex `s`; `s` two points, `a = b = 1` | `l_!⊙l^*` apex `s ×_a s`; `∧` apex `s ×_{a×b} s`; two-point case: 4 elements against 2, legs not jointly monic; both fail together | true |
| Same sentence, types and the general argument | types in diagrammatic order; restriction of `U_{a×b}` | `l_! : T ⇸ a`, `l^* : a ⇸ T`, composite `T ⇸ T`; `(⟨l,r⟩,⟨l,r⟩)^* U_{a×b} ≅ (Δ,Δ)^*((l,l)^*U_a × (r,r)^*U_b)` | true; N02 |
| Same sentence, "≅" against "the unit is invertible" | unit-pure `D`, abstract iso `φ : K ≅ U_T` | `η ≫ φ : U_T ⟶ U_T` globular, so identity by unit-purity; hence `η = φ⁻¹` | agree under the stated hypothesis |
| Same sentence against the source | La22 lines 676–683 (Definition 4.8), 630–644 (Lemma 4.6), 646–675 (Proposition 4.7) | source: `R ≅ l^* ⊗ r_!` and `l_! ⊗ l^* ∧ r_! ⊗ r^* ≅ y`, same order of composition; "jointly monic" follows by Lemma 4.6 | supported |
| 3.3, changed sentence on the source's proof | La26 lines 918–932 | external condition disposed of in one sentence ("a matter of the definition of the construction … and the assumed internal Beck–Chevalley"); the only citation is for the last clause | accurate |
| Names: `Tabulator.strongCell`, `Tabulator.IsStrong`, `beckChevalleyCell`, `slide`, `Globular.IsInvertible` | Lean lines 190, 355, 366, 388, 407 | types `Globular (l^*⊙r_!) m`; `Globular (p^*⊙q_!) (f_!⊙g^*)`; `Globular (m⊙g_!) (f_!⊙n)`; ∃ two-sided inverse | match 2.2, 3.1, 4.1 |
| Names: the six theorems against their README statements | Lean lines 429–474; README 1.2, 1.3, 2.4 (1), 3.2 (2), (3), 4.1 | conclusions `L.loose = Δ_!⊙P⊙Δ^*`; `∇^*⊙P⊙∇_!`; `Mono f`; `IsPullback T.fst T.snd f g` (forward half only); `bc` invertible; `IsCommuter α` | match; N01 |

The rows of the previous review for the untouched statements stand as in the previous review, of f18aaa2; `Suggested.lean` did not change.

- Source locators read at the text this round: 4 (La22 Lemma 4.6, Proposition 4.7, Definition 4.8; La26 Lemma 7.1 with its proof); all resolve. Of the seeded sample only 2.4 falls in a changed passage; its [La22] locators were read, its [HN] locators stand as in the previous review.
- Library declarations: the pinned Mathlib and Tau Ceti still have no double category (grep for `DoubleCategory` and "double categor": only the mates files of Mathlib); so the sentence "that file cannot import the implementation of Equipments" holds.
- Cross-roadmap citations resolved: Equipments is on main; its 0.1, 2.1, 3.3, 3.4 (the identification, "the loose composite of the comparison cell …") and 3.6 exist there.
- Dependency check: `depcheck: 51 roadmaps, 227 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: six `sorry` warnings (lines 429, 437, 446, 452, 460, 469), nothing else. No statement changed, so the one-tactic probe and the `#check` comparison stand as in the previous review.
- No file outside the folder is changed by the pull request.
- Overlap check: read Equipments, DoubleCategoriesOfRelations, DoubleCategoricalQuantification as in the previous review; the change adds no object; nothing shared (functional completeness in Lambert's form is recorded by DoubleCategoriesOfRelations 2.1, and 2.4 here only compares the two conditions).
- Source independence: changed passages only: 3 passages compared with 2 sources (La22, La26), none shared; largest share Al, 16 of 63 citation brackets, as in the previous review; no layer added, removed or reordered, so the contents were not compared again.
- Research link: Layers 0–3 are the cartesian-equipment framework of Aleiferi 2018 that Lambert 2022 and Hoshino–Nasu 2025 use to characterise double categories of relations and Lambert–Patterson 2024 use for cartesian double theories; Layer 4 is the commuter calculus of Patterson 2026. Rests on the README's references and the texts read.

## Not verifiable

- [GP99, §5.3], cited in 2.1: untouched by the change and not read, as in the previous review.
- The description's statement that `PseudoDoubleCategory` was checked to be inhabited: the check is not in the folder.

Automatic checks set aside as false positives: the report that 24 declarations of the Lean file lost a section binder (the six theorems keep the category instance, the double category class and, where stated, unit-purity, as the previous review computed and the file is unchanged); the report that `Tabulator.IsStrong` and `Tabulator.strongCell` are found nowhere (both are declared in this roadmap's `Suggested.lean`, which is what the README says of them).

## Source issues

- **Error** in Al at Lemma 4.3.11, printed p. 92: the source says the middle projection cell of the triple product is op-cartesian in every cartesian, fibrant, unit-pure double category; it should also assume flatness, since for spans of sets the extension has apex `A × S × X`; affects a stated result.
- **Gap** in La22 at Lemma 7.2: the source says an equipment with strong tabulators has Beck–Chevalley pullbacks, proved by reference to Aleiferi's Proposition 5.2.3; it should carry the unit-purity hypothesis which that proposition assumes; affects a stated result.

## For the human reviewers

- Scope: [La26] (arXiv:2608.00913v2) is an unpublished preprint and [Al] a PhD thesis; they carry 26 of the 63 source citations. [Pa2] is cited by its arXiv number only. The other sources are refereed.
- Form: `TauCetiRoadmap/CartesianDoubleCategories/Suggested.lean` lines 67–223 carry a copy of the pseudo double category, companions and conjoints that the Lean file of Equipments (now on main) also declares, in another namespace; whether an acceptance test may carry a carrier of this length is yours to decide.
