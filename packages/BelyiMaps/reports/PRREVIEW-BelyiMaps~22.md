# Review of BelyiMaps (pull request #5319 at 7550235)

**Verdict:** accepted

**Summary.** An incremental re-review of the 17 lines changed since `adeab3b`, together with the pull request's title and description. Both small corrections of the previous review are repaired: the README no longer says that `lake-manifest.json` pins `2fd255d997f4` and `1b1ccf4b088b`, the three sentences on the transitive-group count above degree five now name the revision they are true of, and the two pointers to a missing section now name §What Tau Ceti supplies. Each changed sentence was checked against Tau Ceti at `2fd255d997f4` and at the repository's pin; the title and description agree with this head. Accepted, with one small correction on untouched text that the description already leaves to a separate revision, and no format note. Nothing is left for a human to decide.

## C01 — Untouched text: the FuchsianOrbifolds row of §What Tau Ceti supplies (line 581) still says Riemann–Hurwitz has "no Tau Ceti declaration at the pin", which is true of `2fd255d997f4` and false of the revision `lake-manifest.json` pins

With the sentence that identified the two revisions gone, "the pin" in this README can only mean the manifest's revision (the overview at line 75 and the paragraphs at lines 539 and 612 use it so), and there `TauCeti.RiemannSurface.riemannHurwitz` exists (`TauCeti/Analysis/Complex/RiemannSurface/Genus.lean`). At `2fd255d997f4` no declaration of that name exists under `TauCeti/Analysis/Complex`, so the row is right for the revision the table declares; only its wording points at the other one.

The description lists this row among the text left to a revision of BelyiMaps. Until then the smallest repair is the one made in this round for the transitive-group count: write "at Tau Ceti revision `2fd255d997f4`" in place of "at the pin" in that row.

## Previous findings

The previous review, of `adeab3b`, had no finding; its two small corrections are accounted for here.

- C01 (previous) — repaired: "declarations that exist at Tau Ceti revision `2fd255d997f4`, with Mathlib revision `1b1ccf4b088b`." (lines 593–594); §Boundaries, the PolynomialGaloisGroups row and the second Check of 1.6 now say "at Tau Ceti revision `2fd255d997f4`". The same wording survives in one other row: C01 above.
- C02 (previous) — repaired: "at the Tau Ceti revision §What Tau Ceti supplies names" (README line 67) and "the revision README §What Tau Ceti supplies declares" (`Suggested.lean` line 18); the heading is at line 559.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| `numTransitiveGroups n = 0` above degree five at `2fd255d997f4` (lines 230–231, 568) | `n = 6`, `n > 6`, at both revisions | README 0 at `2fd255d` / `numTransitiveGroups_eq_zero_of_five_lt` there; manifest pin: `numTransitiveGroups_six = 16`, zero only for `n > 6` | agrees for the revision named | none |
| Check of 1.6: the index type is empty in degree 6 at `2fd255d997f4` (lines 1024–1026) | `n = 6` at both revisions | README `Fin 0` at `2fd255d` / count 0 there, so `TransitiveGroupIndex 6 = Fin 0`; `Fin 16` at the manifest pin, as the *Tau Ceti:* line of 1.6 says | agrees; the two sentences no longer conflict | none |
| `2fd255d997f4` goes with Mathlib `1b1ccf4b088b` (lines 593–594) | Tau Ceti's own manifest at that revision | README `1b1ccf4b088b` / mathlib rev `1b1ccf4b088b32fa…` there; this repository pins `f98bd9c3c208…` and `9a422c5b432b…`, no longer claimed equal | agrees | none |
| *Tau Ceti:* names exist at the declared revision: the 6.2 existence statement (line 2512) | the name at both revisions | README `exists_permCongrHom_comp_monodromyPerm_eq` / a theorem of `…/Classification/NumberedFiber.lean` at `2fd255d`; renamed `exists_monodromyRepresentation_eq` at the manifest pin | agrees for the revision named | none |
| §What Tau Ceti supplies is where the revision is declared (line 67; `Suggested.lean` line 18) | heading and paragraph | pointer to §What Tau Ceti supplies / heading at line 559, revision declared at lines 592–594 | agrees | none |
| Riemann–Hurwitz row: "no Tau Ceti declaration at the pin" (line 581) | both revisions | README none / none at `2fd255d`; `TauCeti.RiemannSurface.riemannHurwitz` at the manifest pin | true of the declared revision only (untouched) | C01 |

The rows of the previous reviews for untouched statements stand as in the previous review, of `adeab3b`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Boundaries, Polynomial Galois groups (lines 224–234) | PolynomialGaloisGroups Layers 0 and 6 | yes, `Completed/PolynomialGaloisGroups` on `main` | yes: sole owner of the five objects, count defined for `1 ≤ n ≤ 5` and `0` beyond | — |
| Boundaries, Polynomial Galois groups (lines 232–234) | PolynomialGaloisGroupsPartIII Layer 1.3 | yes, `### 1.3` on `main` | yes: counts `16, 7, 50, 34, 45, 8`, extension in place, labelled classification | — |
| What Tau Ceti supplies, row of line 568 | PolynomialGaloisGroups Layer 6 | yes | yes: reference family and label predicate in degrees 1 to 5 | — |
| 1.6, second Check and Prerequisites (lines 1024–1029) | PolynomialGaloisGroups Layer 6; PolynomialGaloisGroupsPartIII Layer 1.3 | yes; yes | yes, as above | — |

- Diff since `adeab3b` read in full: 5 hunks in `README.md` (8 insertions, 7 deletions) and one docstring line of `Suggested.lean`. No layer, heading, statement or declaration added, removed or reordered; no gap token or contract in the README.
- Declarations opened: at Tau Ceti `2fd255d997f4`, `numTransitiveGroups_eq_zero_of_five_lt` (`TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Basic.lean`) and `ConnectedFiberNumberedCover.exists_permCongrHom_comp_monodromyPerm_eq` (`TauCeti/AlgebraicTopology/UniversalCover/Classification/NumberedFiber.lean`), and that revision's manifest; at the pinned `f98bd9c`, `numTransitiveGroups_six`, `numTransitiveGroups_eq_zero_of_six_lt`, `riemannHurwitz` and `exists_monodromyRepresentation_eq`.
- Cross-roadmap citations resolved against `main` (`4c97ae3`): 4 (table above).
- Title and description read against the head: the sentences on BelyiMaps (the claim about `lake-manifest.json` dropped; three passages now say "at `2fd255d`"; two pointers now name §What Tau Ceti supplies; one docstring line of `Suggested.lean`; the 6.2 name and the Riemann–Hurwitz row left to a revision) each agree with the folder at this head. The pull request changes ten README files and two `Suggested.lean` files, as it says. No correction.
- Automatic checks: all of the worker's passed; their one note, on `import Mathlib`, is not a remark. `Suggested.lean` elaborates with `sorry` as the only warning (lines 113, 128).
- Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- The pull request changes nothing outside its ten roadmap folders (the three-dot diff against `main` outside them is empty). One other open pull request conflicts in this README; the description's shared-folders paragraph names it.
- Seeded sample: none of the fifteen targets lies in a changed passage or is cited by one.

Overlap check: read NoncongruenceModularForms, GroupActionsOnRiemannSurfaces (both on `main`) and ProfiniteArithmetic (Completed); nothing shared: the transitive-group family has one owner in degrees 1 to 5, PolynomialGaloisGroups, and one through degree eleven, PolynomialGaloisGroupsPartIII §1.3, and BelyiMaps cites both.

Source independence: changed passages only. 6 changed passages compared: none cites or paraphrases a source; they name library revisions, library declarations and a section of this README only, none shared. Largest share of the README's locators: Girondo–González-Diez (about 20 mentions). Contents not compared, since the diff adds, removes or reorders no layer.

Research link: per the README's overview and References, Layers 10–13 are Belyi's theorem (Köck 2004's proof), the faithful Galois action on dessins, Fried's branch-cycle lemma (1977) and the outer Galois action on π₁ of the thrice-punctured line (Deligne 1989; Szamuely 2009 §4.7); Layer 14 gives the semantics of the LMFDB Belyi database (Musty–Schiavone–Sijsling–Voight 2019). Rests on the README.

## Not verifiable

- The other *Tau Ceti:* names of the README were not rechecked one by one at `2fd255d997f4` in this re-review; the two the changed passages bear on were.
- The ModularForms §10B row (line 582) uses the same words "at the pin"; whether the pinned Tau Ceti now has any of its analytic-cohomology statements was not checked.
- None of the fifteen seeded targets lies in a changed or affected passage, so none was rechecked against its source.

Automatic checks set aside as false positives: a hand run of the checks reports the pull request's own other roadmap folders (DGAInfinity, DirectSummandsAndBigCohenMacaulay, K3SurfacesAndSymplecticBoundedness, ProfiniteCohomologyPartII, QWittVectors, SporadicOrders) as changes outside this folder; they are the pull request's own folders, each with a review of its own.

## Source issues

- none

## For the human reviewers

- none
