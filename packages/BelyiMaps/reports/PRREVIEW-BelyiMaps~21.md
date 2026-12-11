# Review of BelyiMaps (pull request #5319 at adeab3b)

**Verdict:** accepted

**Summary.** An incremental re-review of the 16 lines changed since `9998ec0`, together with the pull request's title and description. The four changed passages are correct against the pinned Tau Ceti (`f98bd9c`): it has the sixteen degree-six rows, `6T6` is `TauCeti.referenceSubgroup 6 5`, and its classification up to conjugacy stops at degree five, as the new text says; the Ordering section now counts three finite suppliers. The title and description agree with this head. Accepted, with two small corrections and no format notes, none blocking; both concern untouched text that the description already leaves to a separate revision. Nothing is left for a human to decide.

## C01 — Untouched text: the paragraph after the table of §What Tau Ceti supplies (lines 592–594) calls `2fd255d997f4` and `1b1ccf4b088b` the revisions `lake-manifest.json` pins on `main`; it pins Tau Ceti `f98bd9c` and Mathlib `9a422c5`

The README now names both revisions, so a reader of 1.6 meets, a few lines apart, the second Check ("`numTransitiveGroups 6 = 0` at the pin", lines 1024–1025) and the new *Tau Ceti:* sentence (`numTransitiveGroups 6 = 16` at `f98bd9c3c208`, lines 1032–1035). Each is true of the revision it means, but "the pin" in the Check, in §Boundaries ("at the Tau Ceti pin `numTransitiveGroups n = 0` above degree five", lines 229–230) and in the paragraph above is not the manifest's pin. The *Tau Ceti:* line of 6.2 also names `TauCeti.ConnectedFiberNumberedCover.exists_permCongrHom_comp_monodromyPerm_eq`, which the pinned tree does not contain.

The description says these sentences are left to a revision of BelyiMaps. In that revision: move the declared revision to the manifest's pin and recheck the *Tau Ceti:* names, or write "at revision `2fd255d997f4`" where the text says "at the pin" and drop the claim that this is the manifest's pin.

## C02 — Untouched text: `README.md` line 67 and `Suggested.lean` line 18 point to a section §Exact supplier contracts that this README does not have

Both send the reader there for the Tau Ceti revision; it is declared under §What Tau Ceti supplies. Name that section instead, in the same separate revision.

## Previous findings

The previous review, of `9998ec0`, had no finding; its four small corrections are accounted for here.

- C01 (previous) — repaired: "Tau Ceti revision `f98bd9c3c208` has the sixteen degree-`6` rows, `TauCeti.numTransitiveGroups_six`, with `6T6` the row `TauCeti.referenceSubgroup 6 5`" (lines 83–86), and the same in the supplier row and in 1.6.
- C02 (previous) — repaired: "everything elaborates against the pin plus the three finite-supplier roadmaps" (lines 5687–5688).
- C03 (previous) — not repaired (untouched text): "the revisions pinned by `lake-manifest.json` on this repository's main branch" still follows `2fd255d997f4`. Raised again as C01.
- C04 (previous) — not repaired (untouched text): "at the Tau Ceti revision §Exact supplier contracts names" (line 67). Raised again as C02.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| `f98bd9c3c208` is a Tau Ceti revision with sixteen degree-6 rows (lines 83–84, 590, 1033) | manifest pin; `numTransitiveGroups 6` | README 16 at `f98bd9c3c208` / manifest rev `f98bd9c3c208db…`; `TauCeti.numTransitiveGroups_six : numTransitiveGroups 6 = 16` | agrees | none |
| `6T6` is the row `TauCeti.referenceSubgroup 6 5` (line 85) | index `j−1` for `j = 6`; generators | README index 5, generators `(0,2,4)(1,3,5)`, `(2,5)` / `referenceSubgroup_six_five`: closure `{c[2,5], c[0,2,4]*c[1,3,5]}` | agrees | none |
| Pin lacks the classification up to conjugacy in degree 6 (lines 86, 590, 1034) | degree bounds of the pinned classification | README: not at the pin / `TransitiveSubgroupClass.reference_bijective` and `natCard_transitiveSubgroupClass_fin` require `n ≤ 5`; no degree-6 uniqueness theorem found | agrees | none |
| "the same declarations apply in degree 6" (1.6 *Tau Ceti:*) | `n = 6` | `PassportLabel (n : ℕ)`, `PassportSpec.HasLabel`, `hasLabel_conjugate_iff` are stated for every `n`; index type `Fin 16` nonempty at `n = 6` | agrees | none |
| Degrees 7 to 11 still rest on the supplier (lines 85–86, 1034–1035) | `n = 7` | pinned `numTransitiveGroups_eq_zero_of_six_lt`: 0 for `n > 6` / supplier §1.3 counts 7, 50, 34, 45, 8 | agrees | none |
| "three finite-supplier roadmaps" (line 5687) | suppliers of the *Imports* line of section A | PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII, CharacterTheory = 3 | agrees | none |
| Check of 1.6, `numTransitiveGroups 6 = 0` "at the pin" | manifest pin against declared revision | manifest pin 16; declared `2fd255d997f4` 0 | true of the declared revision only (untouched) | C01 |

The rows of the previous review for untouched statements stand as in the previous review, of `9998ec0`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope, "What remains" (lines 82–86) | PolynomialGaloisGroupsPartIII Layer 1.3 | yes, `### 1.3` on `main` | yes: rows of degrees 6–11 and the labelled classification | — |
| What Tau Ceti supplies, row of line 590 | PolynomialGaloisGroupsPartIII Layer 1.3 | yes | yes: counts, generator rows, completeness up to conjugacy | — |
| 1.6 *Tau Ceti:* (lines 1030–1035) | PolynomialGaloisGroupsPartIII Layer 1.3 | yes | yes: classification in degree 6 and degrees 7–11 | — |

- Diff since `9998ec0` read in full: 4 hunks, all in `README.md` (11 insertions, 5 deletions); `Suggested.lean` unchanged. No layer added, removed or reordered; no heading or declaration changed; no gap token or contract in the README.
- Declarations opened at the pinned Tau Ceti (`f98bd9c`): `numTransitiveGroups_six`, `numTransitiveGroups_eq_zero_of_six_lt`, `referenceSubgroup_six_five` (`TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Basic.lean`); `TransitiveSubgroupClass.reference_bijective`, `natCard_transitiveSubgroupClass_fin` (`…/TransitiveGroupLabel/Classes.lean`); `PassportLabel`, `PassportSpec.HasLabel`, `hasLabel_conjugate_iff` (`TauCeti/Combinatorics/PermutationTriple/Passport/Label.lean`).
- Cross-roadmap citations resolved against `main`: 3 (table above).
- Title and description read against the head: the sentences on BelyiMaps (one gap declaration becomes a citation of PolynomialGaloisGroupsPartIII Layer 1.3, a section `main` already had; three passages now state what `f98bd9c` has in degree 6; the other pin sentences left to a revision) agree with the folder's change (one file, no heading or declaration removed, no supplier beyond PolynomialGaloisGroupsPartIII added). No correction.
- Automatic checks: all passed; their one note, on `import Mathlib`, is not a remark. `Suggested.lean` elaborates with `sorry` as the only warning (lines 113, 128).
- Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Other changes of the pull request lie only in its nine other roadmap folders. One other open pull request changes this README and conflicts; the description's shared-folders paragraph states the order.
- Seeded sample: none of the fifteen targets lies in a changed passage or is cited by one.

Overlap check: read NoncongruenceModularForms, GroupActionsOnRiemannSurfaces (both on `main`) and ProfiniteArithmetic (Completed); nothing shared: the transitive-group family through degree eleven has one owner, PolynomialGaloisGroupsPartIII §1.3, which BelyiMaps cites.

Source independence: changed passages only. 4 changed passages compared: none cites or paraphrases a source; they name library declarations and PolynomialGaloisGroupsPartIII §1.3 only, none shared. Largest share of the README's locators: Girondo–González-Diez (about 20 mentions). Contents not compared, since the diff adds, removes or reorders no layer.

Research link: per the README's overview and References, Layers 10–13 are Belyi's theorem (Köck 2004's proof), the faithful Galois action on dessins, Fried's branch-cycle lemma (1977) and the outer Galois action on π₁ of the thrice-punctured line (Deligne 1989; Szamuely 2009 §4.7); Layer 14 gives the semantics of the LMFDB Belyi database (Musty–Schiavone–Sijsling–Voight 2019). Rests on the README.

## Not verifiable

- The counts 50, 34 and 45 in degrees 8 to 10 (untouched in this change) were not recomputed; they agree with PolynomialGaloisGroupsPartIII §§1.1 and 1.3.
- None of the fifteen seeded targets lies in a changed or affected passage, so none was rechecked against its source in this re-review.

## Source issues

- none

## For the human reviewers

- none
