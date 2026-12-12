# Review of ArithmeticLocallySymmetricSpacesPartII (pull request #5277 at 21ea728)

**Verdict:** accepted

**Summary.** An incremental re-review of the one sentence changed since `4d3c1d3` (the route of §2.7), together with the pull request's title and description read against this head. There is no finding, no small correction and no format note: accepted. The previous review's one small correction is repaired exactly as proposed, and the description's statements about this folder agree with the head. Nothing is left for a human to decide.

## Previous findings

- none: the previous report had no finding. Its small correction C01 (the detour of the route of §2.7 through the kernel modulo p²) is repaired: line 290 reads "Use NoncommutativeAndEquivariantIwasawa §0.19, sourced at aw13 Lemma 10.13, for the finite-dimensional criterion."

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §2.7 route: criterion taken from §0.19 for G itself | G = first congruence kernel of SL₂(ℤ_p)^m, p = 3, m = 1 | L_G = p·sl₂(ℤ_p), so §10.12 holds with exponent 0; p ∤ 2 very good for A₁; §0.19 step 5 takes H = G | the sentence now agrees with the supplier's proof | none |
| §0.19 as consumed by §2.7: δ_A(M) = 0 ⇔ dim M < ∞ | m = 1: trivial ℚ_p, W_k, A | δ_A = 0, 0, 3; dimensions 1, k+1, ∞ | agree in both directions | none |
| §2.7 Hom ≤ length ≤ dim | M = W_(1,2); M = W₀ ⊕ W_(1,2) | 1 ≤ 1 ≤ 6; per weight 1 ≤ 2 ≤ 7 | holds | none |

The rows for the statements the change does not touch stand as in the previous review, of `4d3c1d3`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.7 | LocallyAnalyticDistributionsPartII §5.2 | yes (main) | yes | unchanged since the previous review: W_k absolutely irreducible, p odd |
| §2.7 | NoncommutativeAndEquivariantIwasawa §0.19 | yes, added by this pull request | yes | named case is this G and A; nonzero finitely generated left modules; step 5 of its proof applies Lemma 10.13 to G directly |

- Source locators checked against the text: 1. aw13 Lemma 10.13 (aw13 lines 3617–3625): canonical dimension zero exactly for finite-dimensional modules, as the changed sentence cites it. Of the seeded sample, no target falls in the changed sentence; the README flags no locator as unverified.
- Supplier sections read at this head: NoncommutativeAndEquivariantIwasawa §0.19 (definition, theorem, source line, proof steps 1–5, needs), its §1.15 (definition and the five properties), and its consumer line, which names §§1.3, 2.1, 3.4 for §1.15 and §2.7 for §0.19; these are the sections of this README that cite them.
- Revision record: from the merge base to this head no heading, layer or Lean declaration is removed, added or retitled; the folder's change is the replacement of the two gap declarations by citations of §§1.15 and 0.19, and no gap token or supplier contract remains in the README.
- Dependency check: `depcheck: 37 roadmaps, 170 edges, 0 problem(s)`; no UPWARD or CYCLE line. The worker's automatic checks all passed at this head.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings only (lines 75 and 94); the file is unchanged since the merge base.
- Pull-request text against this head: the title's 30 closed declarations (23 + 2 + 1 + 4); "31 new units in 15 supplier roadmaps" (the table has 15 rows summing to 31); "Citations in 8 consumer roadmaps" and "README files (23) and three Lean files" (the diff has 23 READMEs, 15 suppliers and 8 consumers, and 3 Lean files); the table row giving §§0.19 and 1.15 to this roadmap; the notes that §0.19 holds for split semisimple Lie algebra with p very good, for left modules, with this roadmap's G as its named case, that its uniform subgroup and Lemma 10.13 rest on Ardakov–Wadsley, and that §1.15 is for finitely generated left modules over a left noetherian domain. All hold; no sentence names a section or declaration of this folder that the head lacks. The quoted description is cut in its last note, on other open pull requests; what follows the cut was not read.
- Changes outside this folder lie only in the other folders the pull request owns.

Overlap check: read CompletedCohomologyPartII, LocallyAnalyticDistributionsPartII and AutomorphyLiftingBeyondTaylorWiles as in the previous review; the changed sentence adds no object. Canonical-dimension criterion: owner NoncommutativeAndEquivariantIwasawa §0.19; skew rank: owner NoncommutativeAndEquivariantIwasawa §1.15. One other open pull request changes this folder (the marking of core roadmaps) and merges cleanly with this one; none drops an id cited here. The section id that two open pull requests both add to SmoothRepresentationsOfLocalGroups is not cited by this folder. Nothing else shared.

Source independence: changed passages only; 1 passage compared with 1 source (the restored sentence of §2.7 against aw13 Lemma 10.13), none shared; largest share fu24; the diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers 0–3 prove Weibo Fu's sharp weight-aspect multiplicity bound for SL₂ over number fields with a complex place (fu24, 2024), using Ardakov–Wadsley's theory of Iwasawa modules (aw13, aw14); Layer 5 gives sharpness for Bianchi groups from the base-change count of Finis–Grunewald–Tirao (fgt10). Rests on the README's summary and fu24 §1.

## Not verifiable

- The end of the pull request's description, after the point where the quoted text is cut (inside its note on other open pull requests): not read.

## Source issues

- none

## For the human reviewers

- none
