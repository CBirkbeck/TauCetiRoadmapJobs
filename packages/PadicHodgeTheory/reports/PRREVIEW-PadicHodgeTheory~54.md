# Review of PadicHodgeTheory (pull request #4856 at 07d4593)

**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines: accepted, with no finding, no small correction and no format note. The 6 lines are not a change of this pull request: they are `main`'s text, taken in by the merge of `main` (the Dependencies paragraphs of Layers 7 and 8 no longer name RigidAnalyticGeometry beside AdicSpacesPartIII §§R3.6–R3.7, and the paragraph of Layer 8 that repeated the *Needs:* line of §8.4 is gone); the folder's own change against `main` is the same 22 inserted and 3 extended lines as before. The citation of §§8.3–8.4 that remains in ReductiveGroupsPartIII is the deferred point D01, which stands. Nothing is left for a human beyond the final approval.

## Deferred findings

- D01 — stands

## Previous findings

- The previous report raised no finding, no small correction and no format note. Its open point on `TauCetiRoadmap/ReductiveGroupsPartIII/README.md` (line 1715 at this head still cites "PadicHodgeTheory §§8.3–8.4") is deferred (D01).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Layer 7 Dependencies: AdicSpacesPartIII §R3.6 supplies coherent finiteness and strictness | closed unit disc `Spa K⟨T⟩` (not proper); a point | disc: `H⁰ = K⟨T⟩`, infinite-dimensional over `K`; point: `H⁰ = K`, dimension 1. Kiehl's theorem there assumes proper, so no contradiction | properness hypothesis carried by the supplier; consistent with its own Check | none |
| Layer 7 Dependencies: strictness (closed images) | `id − h` on `K⟨T⟩`, `h(T) = ϖT` | `h` strictly completely continuous; `(id − h)` has inverse `Σ hⁿ` (`‖h‖ ≤ ‖ϖ‖ < 1`), image all of `K⟨T⟩`, closed | agrees with the supplier's closed-image statement | none |
| Layer 8 Dependencies: AdicSpacesPartIII §R3.7 supplies de Rham GAGA | `ℙ¹_K`; `𝔸¹_K` (not proper) | `ℙ¹`: `H⁰(Ωʲ)`, `H¹(Ωʲ)` algebraic `= (K,0)`, `(0,K)` for `j = 0, 1`, the same analytically, so `H_dR` of dimensions 1, 0, 1 on both sides. `𝔸¹`: `K[T] → K{{T}}` not surjective | coherent GAGA on each `Ωʲ` gives the de Rham form for proper `X`; properness needed | none |
| §8.4 *Needs:* line (now the only list of its inputs) | the removed paragraph against the line | removed: §§2.5, 2.7, 7.3, 8.1; CR.7.3; RD.5.109–RD.5.110. *Needs:* line 1415 lists the same six items; contracts line 1652 keeps the description | nothing lost | none |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | `Suggested.lean` identical to `1fc8d0f`; one `sorry` warning at line 70, no error | unchanged | none |

The rows for untouched statements stand as in the previous review, of `1fc8d0f`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Layer 7 Dependencies | AdicSpacesPartIII §R3.6 | yes (heading "R3.6 the sheaf of continuous differentials and Kiehl's proper mapping theorem") | yes: *kiehl-proper-mapping-theorem* (`Rⁱf_*F` coherent for proper `f`), strict complete continuity and closed images | text of `main` |
| Layer 8 Dependencies | AdicSpacesPartIII §R3.7 | yes (heading "R3.7 proper GAGA") | yes: *proper-gaga*, absolute and relative comparison of coherent cohomology, and the equivalence on coherent sheaves | text of `main` |
| §8.4 (its *Needs:*, after the removal) | CrystallineCohomology §CR.7.3 | yes (heading "CR.7.3 Relative crystalline cohomology and the Gauss–Manin connection") | yes | untouched line |
| §8.4 (its *Needs:*, after the removal) | PadicDifferentialEquationsAndRigidCohomology §§RD.5.109–RD.5.110 | yes (both headings) | yes: relative convergent cohomology; higher direct images of convergent F-isocrystals | untouched line |

- Changed passages: 2 insertions and 4 deletions since `1fc8d0f`, in the Dependencies of Layers 7 and 8. They are the change `main` made to this README since then; `git diff origin/main HEAD` on the folder still has seven hunks (§8.5 with its *Needs:* line and Checks, the Layer 8 Dependencies sentence, the consumer and contract lists, the references): 22 insertions, 3 extensions. No layer, id or heading of `main` removed or retitled; the diff adds no section, target or source.
- RigidAnalyticGeometry is still a roadmap on `main` and the README still names it, with AdicSpacesPartIII, in the Conventions (§§7.4 and 8.4) and at the analytic log resolution; the two edited paragraphs contradict neither. AdicSpacesPartIII at this head is identical to `main`.
- The pull request's text: every sentence on this folder compared with this head (the citation of §8.5 by ShimuraVarietiesPartII §§0.5, 1.1, 1.4 and 1.7; the gap of HodgeClassesForJacquetLanglands declared on PadicHodgeTheory moved to HeckeStacksAndLocalShtukas §HS2.19). None contradicted; the 6 lines are `main`'s and need no mention. "51 README files and fifteen Lean files": this head has 51 and 13, the pull request's live head, two commits further (BorelRegulators and ExcursionOperatorsAndSpectralActionPartII, neither touching this folder), has 51 and 15.
- Cross-roadmap citations resolved: 4 (table above). Source locators checked against the text: 0 (the changed lines carry none).
- Automatic checks: all passed on this head. Dependency check: `depcheck: 41 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives one warning, `declaration uses sorry` (line 70).
- Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons; nothing shared beyond what the earlier reviews record. No cited id is dropped by an open pull request and this one drops none. Two other open pull requests (the division of large layers into sections; the seven Galois-representation sections) still conflict with this head in this README, as the previous review records; the description's rule (the second to merge is rebased on the first) covers both.

Source independence: changed passages only; 0 passages compared with 0 sources (the changed lines are two lists of suppliers with no source wording), none shared. Largest share of the README's locators BC (Brinon–Conrad), 34 of about 160, as in the previous review. Arrangement not compared: no layer is added, removed or reordered.

Research link: §8.5 is the theorem of Blasius and Wintenberger (Blasius 1994) that Kisin–Madapusi Pera–Shin (2022) use in Proposition 1.3.7 to define crystalline tensors at mod-`p` points of Hodge-type Shimura varieties, after Kisin's integral models. This rests on the README's reference and on the text read in the earlier reviews.

Scope: mainstream mathematics — p-adic Hodge theory: Fontaine, Astérisque 295 (2004) and Serre, Astérisque 65 (1979), read on Numdam's title pages; Bhatt–Morrow–Scholze, Publ. Math. IHÉS 128 (2018), as Kisin–Madapusi Pera–Shin's bibliography gives it; Scholze–Weinstein, Annals of Mathematics Studies (title page). No cited work is the pull request author's.

## Not verifiable

- Blasius, *A p-adic property of Hodge classes on abelian varieties* (1994): no legal copy found (as in the previous reviews); its statement was read only through Kisin–Madapusi Pera–Shin.
- The seeded-sample targets (0.4, 0.6, 2.1, 2.4, 2.5, 3.1, 3.5, 4.3, 4.5, 5.2, 5.4, 8.1, 8.3, 9.2, 9.4) lie in text unchanged since the reviews that accepted it; no changed passage contains them, so this round did not read their locators again.

## Source issues

- none

## For the human reviewers

- none
