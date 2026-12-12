# Review of BelyiMaps (pull request #5319 at 7352636)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `7352636`: the folder is as the previous review accepted it, and this round reads the pull request's title and description against it. The previous review's one small correction, on the description, is repaired, and every sentence of the description about BelyiMaps agrees with the head and with the pinned libraries. Accepted, with one small correction (the description does not say that open revisions conflict with this pull request in the BelyiMaps README as well) and no format note. Nothing is left for a human to decide.

## C01 — The description's note on conflicting open pull requests covers K3SurfacesAndSymplecticBoundedness only; the same revisions also conflict with this pull request in the BelyiMaps README

Whoever rebases the second of two pull requests is told where to look in one README and not in the other. Merging the BelyiMaps README of each open head with this head over `main`'s text gives these conflicts of this pull request's own:

- #4186, #4189, #4349, #4355, #4396, #4628 and #4629 carry one and the same BelyiMaps README, and each conflicts in one place, the table of §What Tau Ceti supplies: they rewrite the ConformalMapping row ("L0" becomes "Layer 0"), which stands directly above the FuchsianOrbifolds and ModularForms §10B rows that this pull request restates at Tau Ceti revision `2fd255d997f4`. Their gap tokens do not conflict: none of them changes a line that holds `gap:transitive-groups-degree-six-to-eleven`, so the merge drops the token everywhere.
- #1791 conflicts in two places: the first item of the list of what remains (it removes the ribbon-graph clause from the sentence in which this pull request replaces the gap by PolynomialGaloisGroupsPartIII Layers 1.3 and 1.4) and the first sentence of §Boundaries ("Twelve roadmaps supply material" here, "The supplier boundaries are stated once here" there).

The shared-folder list names #4355, #5417 and #1791 for BelyiMaps, with the rule that the second to merge is rebased on the first; #4186, #4189, #4349, #4396, #4628 and #4629 are not named for this folder. One sentence in the note on open pull requests would do, for example: "The same seven pull requests conflict in the BelyiMaps README, in the table of §What Tau Ceti supplies (they rename the ConformalMapping row's layer, next to the two rows restated here at `2fd255d`), and #1791 in the list of what remains and the first sentence of §Boundaries; whichever merges second keeps both edits."

## Previous findings

The previous review, of `7352636`, had no finding; its one small correction is accounted for here.

- C01 (previous) — repaired: the description reads "BelyiMaps on PolynomialGaloisGroupsPartIII Layers 1.3 and 1.4", "Layers 1.3 and 1.4 state them and their completeness", "rest on … Layers 1.3 and 1.4"; its paragraph on cycles no longer gives a pair of Needs lines as a cause. The changes to 9.1, 10.5 and 11.1 it was asked to mention are `main`'s own (the folder's diff against `main` has no hunk there), so the description owes them no sentence.

## Verified sound

| statement | instances tried | values computed (README or description / other side) | result | change |
| --- | --- | --- | --- | --- |
| Description: degrees 6 to 11 are stated by PolynomialGaloisGroupsPartIII Layers 1.3 and 1.4, on `main`, and BelyiMaps cites them | headings and counts on `main`; the head's citations | description and README `16, 7, 50, 34, 45, 8`, completeness in 1.4 / `### 1.3` gives the same six counts, `### 1.4` completeness and pairwise nonconjugacy of the rows | agrees | none |
| Description: at `f98bd9c` the library has degree 6 with its 16 groups; README: fourteen groups in degrees 1 to 5, `6T6` is index 5 | pinned `numTransitiveGroups`; `j − 1` for `j = 6` | `numTransitiveGroups 6 = 16`; `1+1+2+5+5 = 14`; `6 − 1 = 5` / pinned `numTransitiveGroups_six : numTransitiveGroups 6 = 16`, values `1, 1, 2, 5, 5` below it | agrees | none |
| Description: the repository's pin is Tau Ceti `f98bd9c`, Mathlib `9a422c5`, not the `2fd255d` / `1b1ccf4` of the record | the manifest | description `f98bd9c`, `9a422c5` / manifest `f98bd9c3c208…`, `9a422c5b432b…`; README line 594 names `2fd255d997f4`, `1b1ccf4b088b` with no claim about the manifest | agrees | none |
| Description: at the pin, 6.2's existence statement is `exists_monodromyRepresentation_eq`, and Riemann–Hurwitz, analytic Riemann–Roch and the Serre duality pairing exist | search of the pinned Tau Ceti for each name | old name: 0 files; new name in `AlgebraicTopology/UniversalCover/Classification/NumberedFiber.lean`; `riemannHurwitz` in `RiemannSurface/Genus.lean`; `finrank_divisorSheaf_euler_characteristic` in `Divisor/RiemannRoch.lean`; `serreDualityPairing` in `Differential/Residue/Duality.lean` | agrees | none |
| Description: PolynomialGaloisGroupsPartIII §1.3 cites a name the pin no longer has | each `TauCeti.*` name of §1.3 at the pin | `numTransitiveGroups_eq_zero_of_five_lt`: 0 files; the other four names of §1.3: found | agrees | none |
| Description: one docstring line of `Suggested.lean` changes; two sentences now name §What Tau Ceti supplies | the folder's diff against `main`; the README's headings | diff: 1 line of `Suggested.lean` (line 18), README line 67 / the README has `## What Tau Ceti supplies` and no `## Exact supplier contracts` | agrees | none |
| Title and counts: 15 declarations closed | the description's own arithmetic | 6 citations + 3 stated by the consumer = 9 of 13; 9 + 6 of QWittVectors = 15 / title 15 | agrees | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `7352636`.

- Diff since `7352636`: empty; the head is the commit the previous review read. No statement, section or citation changed, so the table of supplier citations of the previous review stands and none of the fifteen seeded targets lies in a changed passage.
- Folder's change against `main` read in full (39 insertions, 38 deletions; 0 headings and 0 Lean declarations removed or added) and set beside every sentence of the description on BelyiMaps: all agree. `main` has not changed BelyiMaps or PolynomialGaloisGroupsPartIII since the merge base. No `gap:` token and no "must provide" contract remains in the README.
- Library declarations opened at the pin: 7 (table above).
- Open heads merged against this head, for the BelyiMaps README: 8 (C01); #5417 merges cleanly.
- The three-dot diff against `main` outside the pull request's ten roadmap folders is empty.
- Automatic checks: all of the worker's passed; its one note, on `import Mathlib`, is not a remark. `Suggested.lean` elaborates with `sorry` as the only warning (lines 113, 128).
- Dependency check output: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Overlap check: read NoncongruenceModularForms, GroupActionsOnRiemannSurfaces (both on `main`) and ProfiniteArithmetic (Completed), as in the previous review; nothing shared. No id this README cites is dropped by an open pull request, and this pull request drops none.

Source independence: changed passages only; no passage changed since `7352636`, so 0 passages compared. Largest share of the README's locators: Girondo–González-Diez (about 20 mentions). Contents not compared, since no layer is added, removed or reordered.

Research link: per the README's overview and References, Layers 10–13 are Belyi's theorem (Köck 2004's proof), the faithful Galois action on dessins, Fried's branch-cycle lemma (1977) and the outer Galois action on π₁ of the thrice-punctured line (Deligne 1989; Szamuely 2009 §4.7); Layer 14 gives the semantics of the LMFDB Belyi database (Musty–Schiavone–Sijsling–Voight 2019). Rests on the README.

## Not verifiable

- The description's statements about the other nine roadmap folders were not checked here; each has a review of its own.
- The description's sentence that the cycle statistics are the same with and without the change was not recomputed.
- The conflicts of C01 were computed from each open head's BelyiMaps README merged over `main`'s text, not from a merge of the full branches.
- The *Tau Ceti:* names of the README were not rechecked at `2fd255d997f4` in this re-review.

## Source issues

- none

## For the human reviewers

- none
