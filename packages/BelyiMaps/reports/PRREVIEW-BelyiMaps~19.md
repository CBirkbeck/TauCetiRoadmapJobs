# Review of BelyiMaps (pull request #5319 at f451ded)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 50 changed lines since `32c9f79`. The change replaces the declared supplier gap for transitive groups of degrees 6 to 11 with citations of PolynomialGaloisGroupsPartIII Layer 1.3. That section is on `main` and states what BelyiMaps uses: the in-place extension with counts `16, 7, 50, 34, 45, 8`, the labelled classification, rows of degree at most five unchanged, and `6T6 = ⟨(0 2 4)(1 3 5), (2 5)⟩`. The dependency check is clean. Accepted, with four small corrections and no format notes, none blocking. Two of the corrections concern the changed text: degree 6 is already in the pinned Tau Ceti, and the Ordering section still counts two finite suppliers. The other two concern untouched text and belong in a separate pull request. Nothing is left for a human to decide.

## C01 — The new citations put degree 6 behind PolynomialGaloisGroupsPartIII Layer 1.3 and list it as remaining, but the pinned Tau Ceti already has the degree-six family, `6T6` included

These sentences send anyone implementing 1.6 in degree 6, or the `6T6` group certificate of 14.6, to wait for a supplier milestone. That milestone's own text says its statements cannot be expressed at the pin, yet the row they need is already there.

At the Tau Ceti commit pinned by `lake-manifest.json` (on `main` and at this head):
- `TauCeti.numTransitiveGroups_six` gives 16 rows.
- `TauCeti.referenceSubgroup 6 5` is the closure of `(2 5)` and `(0 2 4)(1 3 5)`, the exact `6T6` of 1.6 (`TauCeti/GroupTheory/Perm/TransitiveGroupLabel/Basic.lean`).
- `TauCeti/Combinatorics/PermutationTriple/LMFDB/PassportRecord/EllipticPrimitivization.lean` certifies the label `6T6` and the primitivization to `3T1`. It does so for a representative triple of the passport `6T6-6_6_3.3`, not yet for the frozen record's literal triple.

At revision `2fd255d997f4`, the one the README says it reads, the family stops at degree five, so nothing stated is false. The sentences concerned are:
- the "What remains" list (lines 82–83);
- the new supplier row ("degrees `6` to `11` are a prose milestone of that roadmap", line 587);
- the *Tau Ceti:* line of 1.6 ("The degrees `6` to `11` remain", lines 1028–1029).

Two repairs would fit:
- Add one clause in those three places, for instance "degree `6` is in Tau Ceti at the present pin (`TauCeti.numTransitiveGroups_six`); degrees `7` to `11` rest on PolynomialGaloisGroupsPartIII Layer 1.3".
- Leave the sentences as they are and move the README's declared revision to the present pin in a separate revision (see C03).

## C02 — The Ordering section still says Track A needs two finite-supplier roadmaps; the change makes it three

In §Ordering, Track A (lines 5681–5682) says "everything elaborates against the pin plus the two finite-supplier roadmaps". The change's own *Imports* line for section A (lines 289–291) now names three: PolynomialGaloisGroups, PolynomialGaloisGroupsPartIII and CharacterTheory. Degrees 7 to 11 of 1.6 wait for the third. Would "the three finite-supplier roadmaps" do, or naming the three?

## C03 — Untouched text: §What Tau Ceti supplies, the paragraph after the table (lines 589–591), calls revisions `2fd255d997f4` and `1b1ccf4b088b` the ones `lake-manifest.json` pins on `main`; it pins Tau Ceti `f98bd9c` and Mathlib `9a422c5`

Every "at the pin" statement in the README is read against that sentence, and three of them fail at the actual pin:
- §Boundaries, Polynomial Galois groups (lines 227–228): "`numTransitiveGroups n = 0` above degree five". The pin has `numTransitiveGroups 6 = 16`.
- The second Check of 1.6 (lines 1021–1022): "`numTransitiveGroups 6 = 0` at the pin". The pin has `numTransitiveGroups 6 = 16`, so `TransitiveGroupIndex 6` is `Fin 16`.
- The *Tau Ceti:* line of 6.2 (line 2505) names `TauCeti.ConnectedFiberNumberedCover.exists_permCongrHom_comp_monodromyPerm_eq`. It exists at `2fd255d997f4` (`TauCeti/AlgebraicTopology/ThricePuncturedSphere/Classification.lean`) and does not exist at the pin.

For a separate pull request: either move the declared revision to the pin and recheck the *Tau Ceti:* names, or drop the claim that `2fd255d997f4` is the manifest's pin.

## C04 — Untouched text: two pointers name a section §Exact supplier contracts that this README does not have

The README overview (line 67) and the module docstring of `Suggested.lean` (line 18) both point to "§Exact supplier contracts" for the Tau Ceti revision. The revision is declared under §What Tau Ceti supplies, so a reader looking for the first name finds nothing. Name that section instead, in a separate pull request.

## Verified sound

| statement | instances tried | values computed (README / other side) | result | change |
| --- | --- | --- | --- | --- |
| Counts `16, 7, 50, 34, 45, 8` in degrees 6–11 (line 587, line 1011) | degree 6 by enumeration; degrees 7 and 11 by prime degree | S₆: 1455 subgroups, 279 transitive, **16** classes. Degree 7: 4 solvable + PSL(3,2), A₇, S₇ = 7. Degree 11: 4 + PSL(2,11), M₁₁, A₁₁, S₁₁ = 8 | agrees with PolynomialGaloisGroupsPartIII 1.1/1.3 | none |
| Degree-6 class orders | same enumeration | 6,6,12,12,18,24,24,24,36,36,48,60,72,120,360,720 / PolynomialGaloisGroupsPartIII §1.3 table: same | agrees | none |
| "fourteen reference groups of degrees 1 to 5" (line 1012) | sum of rows | 1+1+2+5+5 = 14 / pinned rows 14 | agrees | none |
| `6T6` = ⟨(0,2,4)(1,3,5), (2,5)⟩ (line 1013) | computed the group | order 24; element orders 1:1, 2:7, 3:8, 6:8 (= A₄×C₂); none of order 4 (S₄ has 6) | agrees, A₄×C₂ | none |
| `6T6` against `6T7`, `6T8` | parity, centre, blocks | 12 odd elements (`6T7` is even); centre ⟨(0 3)(1 4)(2 5)⟩; blocks {0,3},{1,4},{2,5} kept | separated | none |
| `nTj` ↔ index `j−1` (line 1000) | `6T6` | index 5 / pinned `referenceSubgroup 6 5` = closure{c[2,5], c[0,2,4]·c[1,3,5]} | agrees | none |
| No label above degree 11 (14.1, 14.5) | n = 12 | PolynomialGaloisGroupsPartIII: count 0 for n > 11, so `Fin 0` / README: parsed, no certificate (degree 12 has 301 groups) | consistent | none |
| Degenerate degree 0 | n = 0 | pin: `numTransitiveGroups 0 = 0`; PolynomialGaloisGroupsPartIII 1.1: one class at n = 0 / labels start at degree 1 | consistent | none |
| Completeness up to conjugacy (line 587) | read PolynomialGaloisGroupsPartIII §1.3 | "for 1 ≤ n ≤ 11 exactly one label; distinct labels not conjugate" / row asks for completeness | covered | none |
| Degrees 1–5 unchanged (line 587) | PolynomialGaloisGroupsPartIII §1.3, second bullet | rows ≤ 5 and their theorems unchanged; column theorems restricted to n ≤ 5, none cited in BelyiMaps | covered | none |
| "Twelve roadmaps supply" (line 128) | counted §Boundaries | 9 + ProfiniteProPGroups + ProfiniteArithmetic + PolynomialGaloisGroupsPartIII = 12 (merge base: 11) | agrees | none |
| 1.6 *Tau Ceti:* "degrees 6 to 11 remain" | `f98bd9c` against `2fd255d` | `f98bd9c`: 16 rows in degree 6, `6T6` certified for a representative triple; `2fd255d`: none | true at declared revision only | C01 |
| Check of 1.6, `numTransitiveGroups 6 = 0` | same | `f98bd9c`: 16; `2fd255d`: 0 | stale (untouched) | C03 |
| Headline 13.5 (`Suggested.lean`, unchanged) | elaborated | `FaithfulSMul Gal(AlgebraicClosure ℚ/ℚ) (TauCeti.AlgebraicBelyiPair.IsoClass (AlgebraicClosure ℚ))`; only warning is `sorry` | unchanged by diff | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope, "What remains" (lines 82–83) | PolynomialGaloisGroupsPartIII Layer 1.3 | yes, `### 1.3` | yes: rows of degree 6–11, `6T6` comparison | degree 6 at pin: C01 |
| §Boundaries, Polynomial Galois groups (lines 228–231) | PolynomialGaloisGroupsPartIII Layer 1.3 | yes | yes: in-place extension, no second family | — |
| Internal boundaries A, *Imports* (lines 289–291) | PolynomialGaloisGroups Layers 0, 6; PolynomialGaloisGroupsPartIII 1.3 | yes (Completed, Layers 0 and 6); yes | yes | — |
| What Tau Ceti supplies, row of line 565 | PolynomialGaloisGroups Layer 6 | yes | yes, degrees 1–5 | — |
| What Tau Ceti supplies, row of line 587 | PolynomialGaloisGroupsPartIII Layer 1.3 | yes | yes: counts, generator rows, completeness, degrees ≤ 5 kept | — |
| 1.6 text and *Prerequisites* (lines 998–1025) | PolynomialGaloisGroups Layer 6; PolynomialGaloisGroupsPartIII 1.3 | yes | yes, including `6T6` = `referenceSubgroup 6 5` | — |
| 14.1 `group` bullet (lines 5377–5379) | PolynomialGaloisGroups Layer 6; PolynomialGaloisGroupsPartIII 1.3 | yes | yes; count 0 above degree 11 | — |
| 14.3 table, `group`/`nTj` row (line 5520) | PolynomialGaloisGroupsPartIII 1.3 | yes | yes | — |
| 14.5 (lines 5591–5593) | PolynomialGaloisGroupsPartIII 1.3 | yes | yes | — |
| Scope exclusions (lines 5656–5657) | PolynomialGaloisGroupsPartIII 1.3 | yes | yes | — |

- Diff read in full (11 hunks). The README at the merge base was compared layer by layer: none of its 15 layers is removed, retitled or renumbered, and no item is dropped. The removed gap contract is restated as the new supplier row. `main` has not changed BelyiMaps or PolynomialGaloisGroupsPartIII since `32c9f79`.
- Cross-roadmap citations resolved: 10 passages, against `main` (table above). PolynomialGaloisGroupsPartIII is on `main` and names BelyiMaps 1.6 only as a downstream consumer (its §Downstream consumers).
- Declarations opened at the pinned Tau Ceti:
  - `numTransitiveGroups`, `numTransitiveGroups_six`, `numTransitiveGroups_eq_zero_of_six_lt`, `TransitiveGroupIndex`, `referenceSubgroup` (degree-six rows) and `TransitiveGroupLabel`, in `TransitiveGroupLabel/Basic.lean`;
  - `natCard_transitiveSubgroupClass_fin` (degrees 1–5), in `Classes.lean`;
  - `PassportLabel`, `PassportSpec.HasLabel` and `hasLabel_conjugate_iff`, in `Passport/Label.lean`;
  - `EllipticPrimitivization.lean`.
  At `2fd255d997f4`, `numTransitiveGroups` stops at degree 5 and `numTransitiveGroups_eq_zero_of_five_lt` exists.
- Computation: every subgroup of S₆ enumerated (1455, of which 279 are transitive, in 16 conjugacy classes). The `6T6` group was computed separately.
- Automatic checks: all passed; their one note, about `import Mathlib`, is not a remark. `Suggested.lean` is unchanged by the diff. Elaborated against the pins, its only warnings are `sorry`, at lines 113 and 128.
- Dependency check output: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`. There is no UPWARD or CYCLE line, and both roadmaps are on `main`.
- Shared folder: one other open pull request changes this README and conflicts. It is an older branch that still carries the gap and the "Eleven roadmaps" line. The description says whichever of the two merges second is rebased onto the first. Nothing changes outside the pull request's ten folders.
- Downstream use: Layer 1.6 label semantics for 6 ≤ n ≤ 11, 5 clauses:
  - index type → `TauCeti.TransitiveGroupIndex`, extended by PolynomialGaloisGroupsPartIII §1.3;
  - reference rows → `TauCeti.referenceSubgroup` with §1.3;
  - ambient-conjugacy validity → `TauCeti.TransitiveGroupLabel`;
  - uniqueness of the label → §1.3, labelled classification;
  - passport predicate → `TauCeti.PassportSpec.HasLabel`.

Overlap check: read NoncongruenceModularForms, GroupActionsOnRiemannSurfaces (both on `main`) and ProfiniteArithmetic (Completed). None of them owns the transitive-group family; each consumes BelyiMaps. A search of `main` and the open heads for the family through degree eleven finds one owner, PolynomialGaloisGroupsPartIII §1.3, which BelyiMaps cites. Nothing is shared otherwise.

Source independence: changed passages only. 11 changed passages compared: none cites or paraphrases a source; the only text they cite is PolynomialGaloisGroupsPartIII §1.3, and the counts are standard data. The largest share of the README's locators is Girondo–González-Diez (about 20 mentions; Köck next, 12). Contents were not compared, because no layer is added, removed or reordered.

Research link: per the README's overview and References, Layers 10–13 are Belyi's theorem (Köck 2004's proof), the faithful Galois action on dessins, Fried's branch-cycle lemma (1977) and the outer Galois action on π₁ of the thrice-punctured line (Deligne 1989; Szamuely 2009 §4.7). Layer 14 gives the semantics of the LMFDB Belyi database (Musty–Schiavone–Sijsling–Voight 2019). This rests on the README.

## Not verifiable

- The counts 50, 34 and 45 in degrees 8 to 10 were not recomputed. Enumerating S₈ to S₁₀ is out of reach here. They agree with PolynomialGaloisGroupsPartIII §1.1 and with Butler–McKay, and the changed text gives them no locator.
- None of the fifteen seeded targets lies in a changed or affected passage. Each was located (README lines 198–5442), all outside the diff's hunks, so none was rechecked in this review of the change.

## Source issues

- none

## For the human reviewers

- none
