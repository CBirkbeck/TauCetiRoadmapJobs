# Review of BelyiMaps (pull request #5319 at 9998ec0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `32c9f79`. The change replaces the declared supplier gap for transitive groups of degrees 6 to 11 by citations of PolynomialGaloisGroupsPartIII Layer 1.3; that section is on `main` and states what BelyiMaps uses (the in-place extension with counts `16, 7, 50, 34, 45, 8`, the labelled classification, the rows of degree at most five unchanged, and `6T6 = ⟨(0 2 4)(1 3 5), (2 5)⟩`), and the dependency check is clean. The folder is unchanged since the previous review, which had no finding; its four small corrections stand. Accepted, with four small corrections and no format notes, none blocking: two concern the changed text (degree 6 is already in the pinned Tau Ceti; the Ordering section still counts two finite suppliers) and two concern untouched text and belong in a separate pull request. Nothing is left for a human to decide.

## C01 — The new citations list degree 6 as remaining behind PolynomialGaloisGroupsPartIII Layer 1.3, but the pinned Tau Ceti already has the degree-six family, `6T6` included

An implementer of 1.6 in degree 6, or of the `6T6` group certificate of 14.6, is sent to wait for a supplier milestone although the row they need is in the library.

At the Tau Ceti commit that `lake-manifest.json` pins (`f98bd9c`, on `main` and at this head), `TauCeti.numTransitiveGroups_six` gives 16 rows and `TauCeti.referenceSubgroup 6 5` is the closure of `(2 5)` and `(0 2 4)(1 3 5)`, the `6T6` of 1.6 (`TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Basic.lean`). At revision `2fd255d997f4`, the one the README says it reads, the family stops at degree five, so nothing stated is false. The sentences are the "What remains" item (lines 82–83), the new supplier row ("degrees `6` to `11` are a prose milestone of that roadmap", line 587) and the *Tau Ceti:* line of 1.6 ("The degrees `6` to `11` remain", lines 1028–1029).

Either add one clause in those three places, for instance "degree `6` is in Tau Ceti at the present pin (`TauCeti.numTransitiveGroups_six`); degrees `7` to `11` rest on PolynomialGaloisGroupsPartIII Layer 1.3", or leave them and move the README's declared revision to the present pin in a separate revision (C03).

## C02 — The Ordering section still says Track A needs two finite-supplier roadmaps; the change makes it three

In §Ordering, Track A (lines 5681–5682) says "everything elaborates against the pin plus the two finite-supplier roadmaps", while the changed *Imports* line of section A (lines 289–291) now names three: PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII and CharacterTheory. "The three finite-supplier roadmaps", or naming them, would agree with it.

## C03 — Untouched text: `README.md`, §What Tau Ceti supplies, the paragraph after the table (lines 589–591), calls `2fd255d997f4` and `1b1ccf4b088b` the revisions `lake-manifest.json` pins on `main`; it pins Tau Ceti `f98bd9c` and Mathlib `9a422c5`

Every "at the pin" statement of the README is read against that sentence, and three fail at the actual pin: §Boundaries, Polynomial Galois groups (lines 227–228), "`numTransitiveGroups n = 0` above degree five" (the pin has `numTransitiveGroups 6 = 16`); the second Check of 1.6 (lines 1021–1022), "`numTransitiveGroups 6 = 0` at the pin" (same); and the *Tau Ceti:* line of 6.2 (line 2505), whose `TauCeti.ConnectedFiberNumberedCover.exists_permCongrHom_comp_monodromyPerm_eq` occurs nowhere in the pinned Tau Ceti. The pull request's description already notes the first.

For a separate pull request: move the declared revision to the pin and recheck the *Tau Ceti:* names, or drop the claim that `2fd255d997f4` is the manifest's pin.

## C04 — Untouched text: `README.md` line 67 and `Suggested.lean` line 18 point to a section §Exact supplier contracts that this README does not have

Both pointers send the reader there for the Tau Ceti revision; it is declared under §What Tau Ceti supplies. Name that section instead, in a separate pull request.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| Count 16 in degree 6 (lines 587, 1011) | rows counted | README 16 / supplier §1.3 table 16 rows; pinned `numTransitiveGroups_six` = 16 | agrees | none |
| Counts 7 and 8 in degrees 7, 11 | prime degree | 4 solvable + PSL(3,2), A₇, S₇ = 7; 4 + PSL(2,11), M₁₁, A₁₁, S₁₁ = 8 / supplier Checks list the same | agrees | none |
| "fourteen reference groups of degrees 1 to 5" (line 1012) | sum of rows | 1+1+2+5+5 = 14 | agrees | none |
| `6T6` = ⟨(0,2,4)(1,3,5), (2,5)⟩ (line 1013) | group generated | order 24; element orders 1:1, 2:7, 3:8, 6:8; no element of order 4, so not S₄; A₄×C₂ | agrees with supplier §1.3 | none |
| `6T6` against `6T7`, `6T8`, `6T4` | parity, centre, blocks, transitivity | 12 odd elements (`6T7` even); centre ⟨(0 3)(1 4)(2 5)⟩ (S₄ centreless); blocks {0,3},{1,4},{2,5} kept; orbit of 0 is all six points | separated | none |
| `nTj` ↔ index `j−1` (line 1000) | `6T6` | index 5 / pinned `referenceSubgroup 6 ⟨5, _⟩` = closure{c[2,5], c[0,2,4]·c[1,3,5]} | agrees | none |
| No certificate above degree 11 (14.1, 14.3, 14.5, exclusions) | n = 12 | supplier §1.3: count stays 0 for n > 11, `Fin 0` / README: parsed, no certificate | consistent | none |
| Completeness and degrees 1–5 unchanged (line 587) | supplier §1.3 read | "for 1 ≤ n ≤ 11 exactly one label, distinct labels not conjugate"; values for n ≤ 5 do not change | covered | none |
| "Twelve roadmaps supply" (line 128) | linked roadmaps of §Boundaries | head 12 / merge base 11; the added one is PolynomialGaloisGroupsPartIII | agrees | none |
| 1.6 *Tau Ceti:* "degrees 6 to 11 remain" | pin `f98bd9c` against declared `2fd255d` | pin: 16 rows in degree 6; declared revision: 0 | true at declared revision only | C01 |
| Check of 1.6, `numTransitiveGroups 6 = 0` | same | pin 16; declared revision 0 | out of date (untouched) | C03 |
| Headline 13.5 (`Suggested.lean`, unchanged) | elaborated | only warnings `sorry` at lines 113, 128 | unchanged by the diff | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope, "What remains" (lines 82–83) | PolynomialGaloisGroupsPartIII Layer 1.3 | yes, `### 1.3` on `main` | yes: rows of degree 6–11, `6T6` comparison | degree 6 at pin: C01 |
| §Boundaries, Polynomial Galois groups (lines 228–231) | PolynomialGaloisGroupsPartIII Layer 1.3 | yes | yes: in-place extension, no second family | — |
| Internal boundaries A, *Imports* (lines 289–291) | PolynomialGaloisGroups; PolynomialGaloisGroupsPartIII 1.3 | yes (Completed); yes | yes | — |
| What Tau Ceti supplies, row of line 565 | PolynomialGaloisGroups Layer 6 | yes | yes, degrees 1–5 | — |
| What Tau Ceti supplies, row of line 587 | PolynomialGaloisGroupsPartIII Layer 1.3 | yes | yes: counts, generator rows, completeness, degrees ≤ 5 kept | — |
| 1.6 text and *Prerequisites* (lines 998–1025) | PolynomialGaloisGroups Layer 6; PolynomialGaloisGroupsPartIII 1.3 | yes | yes, including `6T6` = `referenceSubgroup 6 5` | — |
| 14.1 `group` bullet (lines 5377–5379) | PolynomialGaloisGroups Layer 6; PolynomialGaloisGroupsPartIII 1.3 | yes | yes; count 0 above degree 11 | — |
| 14.3 table, `group`/`nTj` row (line 5520) | PolynomialGaloisGroupsPartIII 1.3 | yes | yes | — |
| 14.5 (lines 5591–5593) | PolynomialGaloisGroupsPartIII 1.3 | yes | yes | — |
| Scope exclusions (lines 5656–5657) | PolynomialGaloisGroupsPartIII 1.3 | yes | yes | — |

- Previous review: no finding to repair; the folder is unchanged since the head it read, so its four small corrections are not repaired and are raised again (C01–C04).
- Diff read in full (15 hunks, all in `README.md`). Against the README at the merge base: none of the 15 layers removed, retitled or renumbered, no item dropped; the removed gap contract is restated as the supplier row of line 587. No `gap:` token or "must provide" contract is left in the README. `main` has not changed BelyiMaps or PolynomialGaloisGroupsPartIII since `32c9f79`, and the head merges with `main` without conflict.
- Cross-roadmap citations resolved against `main`: 10 passages (table above). PolynomialGaloisGroupsPartIII names BelyiMaps only under its Downstream consumers.
- Declarations opened at the pinned Tau Ceti (`f98bd9c`): `numTransitiveGroups_six`, `numTransitiveGroups_eq_zero_of_six_lt`, the degree-six rows of `referenceSubgroup` and the `6T6` row lemma, in `TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Basic.lean`; a search of the pinned tree for `exists_permCongrHom_comp_monodromyPerm_eq` finds nothing.
- Computation: the group generated by `(0,2,4)(1,3,5)` and `(2,5)` enumerated (order, element orders, parity, centre, blocks, orbit).
- Automatic checks: all passed; their one note, on `import Mathlib`, is not a remark. `Suggested.lean` is unchanged by the diff and elaborates with `sorry` as the only warning.
- Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line. Both PolynomialGaloisGroups (Completed) and PolynomialGaloisGroupsPartIII are on `main`.
- Shared folder and other changes: one other open pull request changes this README and conflicts; the description states that whichever of the two merges second is rebased onto the first. The pull request's other changes lie in its nine other roadmap folders only. The description's sentences on BelyiMaps (the gap declared against the completed PolynomialGaloisGroups now cited from PolynomialGaloisGroupsPartIII Layer 1.3; the existing text at pin `2fd255d`) agree with the head.
- Downstream use: Layer 1.6 label semantics for 6 ≤ n ≤ 11, 5 clauses: index type → `TauCeti.TransitiveGroupIndex`, extended by PolynomialGaloisGroupsPartIII §1.3; reference rows → `TauCeti.referenceSubgroup` with §1.3; ambient-conjugacy validity → `TauCeti.TransitiveGroupLabel`; uniqueness of the label → §1.3, labelled classification; passport predicate → `TauCeti.PassportSpec.HasLabel`.

Overlap check: read NoncongruenceModularForms, GroupActionsOnRiemannSurfaces (both on `main`) and ProfiniteArithmetic (Completed); nothing shared: the transitive-group family through degree eleven has one owner, PolynomialGaloisGroupsPartIII §1.3, which BelyiMaps cites.

Source independence: changed passages only. 11 changed passages compared: none cites or paraphrases a source; the only text they cite is PolynomialGaloisGroupsPartIII §1.3, and the counts are standard data, none shared. Largest share of the README's locators: Girondo–González-Diez (about 20 mentions). Contents not compared, since the diff adds, removes or reorders no layer.

Research link: per the README's overview and References, Layers 10–13 are Belyi's theorem (Köck 2004's proof), the faithful Galois action on dessins, Fried's branch-cycle lemma (1977) and the outer Galois action on π₁ of the thrice-punctured line (Deligne 1989; Szamuely 2009 §4.7); Layer 14 gives the semantics of the LMFDB Belyi database (Musty–Schiavone–Sijsling–Voight 2019). Rests on the README.

## Not verifiable

- The counts 50, 34 and 45 in degrees 8 to 10 were not recomputed (an enumeration of S₈ to S₁₀ is out of reach here); they agree with PolynomialGaloisGroupsPartIII §§1.1 and 1.3, and the changed text gives them no source locator.
- None of the fifteen seeded targets lies in a changed or affected passage (they stand at README lines 157 to 5079, all outside the diff's hunks), so none was rechecked against its source in this review of the change.

## Source issues

- none

## For the human reviewers

- none
