# Review of AdicSpacesPartIII (pull request #5304 at 04ccaa5)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since the head the previous review accepted (`82c775f`), so this round read the pull request's title and description against this head. Everything they say about AdicSpacesPartIII is true of the head: the five new units, their consumers, the two partly stated contracts and the four declarations left open. Accepted with no finding; one small correction, about a sentence of the description that concerns another folder, and no format note. Nothing is left for a human to decide.

## C01 — The description's list of Lean changes omits `StableReductionPartII/Suggested.lean`

The paragraph "README files (37): …; besides these, one sentence of the module docstring of DeligneWeightsAndPurityPartII's `Suggested.lean`, and in that of HabiroCohomologyFoundations the word "conditional" …" reads as the complete list of non-README changes, and a reader concludes that no Lean statement changes. At this head three Lean files differ from `main`: the third is `TauCetiRoadmap/StableReductionPartII/Suggested.lean` (13 lines), where the two Ext-vanishing conjuncts of two statements are restated with `Subsingleton (Abelian.Ext …)` in place of `Limits.IsZero` of the values of the `Ext` functor.

This does not touch AdicSpacesPartIII. The sentence would be right with a clause added, for example: "and in StableReductionPartII's `Suggested.lean` the Ext-vanishing conclusions of two statements are restated with `Abelian.Ext`".

## Previous findings

- The previous report (of `82c775f`) made no finding, small correction or format note; the points of the review before it (R01, C01, C02, N01) were recorded there as repaired, and the passages are unchanged at this head.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| R2.14 *affine-berthelot-rig-points*, as the description cites it ("the points and completed local rings, not the components") | `A = R`; `A = R[[q]]`; `A = R/(π)` | `K` has one maximal ideal, `Sp K` one point; maximal ideals of `R[[q]][1/π]` ↔ irreducible distinguished polynomials ↔ points of the open disc; `A[1/π] = 0`, empty space | holds; (i) is the point bijection, (ii) the completed local rings; no clause on components | none |
| F0.11 *reduction-finite-ideal-type*, as the description cites it (reduction independent of the ideal of definition; the functor to pre-adic spaces not stated) | `Spf ℤ_p⟦T⟧` with `(p, T)` and `(p², T)` | both radicals `(p, T)`; reduction `Spec 𝔽_p` in both cases | holds; F0.11 states no functor to pre-adic spaces | none |

The rows of the previous review, of `82c775f`, stand for every other statement: no statement changed.

- Change since `82c775f`: 0 lines in `TauCetiRoadmap/AdicSpacesPartIII/`; no changed section, so there is no table of supplier citations of changed sections and the seeded sample falls in no changed passage.
- Pull request text against the head, for this folder: the table row "AdicSpacesPartIII | §F0.10, §F0.11, §§R2.12–R2.14" (five headings added, README lines 3040, 3095, 8154, 8200, 8230; none removed; no Lean declaration added or removed); SchemeKTheoryOperationsPartII §4.7 cites §F0.10 (its lines 733–735); ClassicalAdicEtaleCohomologyPartII cites §R2.12 (lines 290, 870) and §R2.13 (lines 228, 266) with no token; DiamondsAndVStacksPartII keeps `gap:finite-ideal-formal-schemes` with the sentence on F0.11 (line 1818); CompletedCohomologyAndLocalGlobalCompatibilityPartII is unchanged and keeps `gap:berthelot-points-components`.
- Rows of "Declarations that are not closed" naming this roadmap: AdicSpacesPartV `adic-proper-kiehl-proper` and `formal-affinoid-localization`, ClassicalAdicEtaleCohomologyPartII `valuation-formal-proper-mapping`, PadicFamiliesPartII `bounded-section-gluing` are all still declared at this head; R3.6 does take Kiehl-properness as a hypothesis ("a hypothesis that is empty for discretely valued" fields), and R2.5's Raynaud equivalence is the quasi-compact case, as the rows say.
- Counts of the description: 46 units in 17 suppliers (sum of the table), 32 + 3 = 35 closed (title), 37 READMEs changed against `main` (counted from the diff), 40 files in all, 3 of them Lean (C01).
- Notes for review, on this folder: "§R2.14 gives the points and completed local rings, not the components" and "Theorem B.9 … which AdicSpacesPartIII §R2.12 cites for its clause (i)" both agree with the head (README lines 8232–8249 and 8173).
- Merge-order block: `AdicSpacesPartIII`: this pull request → #4172 → #4355; the other open pull requests that conflict with this one do so in other folders only.
- Automatic checks: every check passed on this head. Dependency check output: `depcheck: 28 roadmaps, 125 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: 22 `sorry` warnings, no error, no other warning.
- Overlap check: read AdicSpacesPartII (this head), AdicSpacesPartIV, ClassicalAdicEtaleCohomology and AdicEtaleGeometry (main); nothing shared beyond what the previous review recorded (ClassicalAdicEtaleCohomology owns the relative-curve reduced fibre theorem and R2.12 the absolute case over algebraically closed `K`; AdicSpacesPartIV F1.5(b) owns noetherian Elkik algebraisation and R2.13 the rank-one case).
- Source independence: changed passages only; no passage changed, so none compared. As recorded for `82c775f`: 9 passages compared with 3 sources (EGA-III-1, Zavyalov-PD, deJ), none shared; largest share EGA-III-1, 4 of the 8 locators in the text this pull request adds. No layer is added, removed or reordered, so contents were not compared.
- Research link: R2.12–R2.13 are the reduced-fibre and refined Elkik inputs of Zavyalov's mod-p Poincaré duality (Zavyalov-PD, 2024, §2.7 and Appendix B); R2.14 is de Jong's (1995) Lemma 7.1.9 on Berthelot generic fibres, used for generic fibres of deformation rings. The roadmap's headlines are Raynaud's, Kiehl's and Köpf's theorems (README summary and the sources read).

## Not verifiable

- none (BL-II is settled as uncertified, and no changed passage cites it).

## Source issues

- none

## For the human reviewers

- none
