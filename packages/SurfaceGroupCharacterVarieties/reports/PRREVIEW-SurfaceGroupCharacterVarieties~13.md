# Review of SurfaceGroupCharacterVarieties (pull request #3797 at 3fc34e2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `7de803e`: the Dependencies paragraph of Layer 0 now names SchurWeyl §10.7 and §10.9 item 4, as the `*Needs:*` lines of §§0.3 and 0.5 and the supplier contract already did. The addition agrees with those three places and with SchurWeyl §§10.7 and 10.9 at that roadmap's open head; no statement changed and the file elaborates. Accepted; no finding, no small correction, no format note. Nothing is left for a human to decide.

## Previous findings

- The previous report (of `7de803e`) had no finding (no R01): it was an acceptance with one format note.
- N01 of that report (the Dependencies paragraph of Layer 0 did not name SchurWeyl §10.7 and §10.9 item 4) — repaired: line 690 now reads "§10.7 and §10.9 item 4 (the commentary of §0.5 and the characteristic-zero `GL₂` step of §0.3)". The repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Dependencies paragraph of Layer 0 (changed): §10.7 and §10.9 item 4 enter the commentary of §0.5 and the characteristic-zero `GL₂` step of §0.3 | every occurrence of §10.7 and of §10.9 item 4 in the README | §10.7: lines 237, 435 (§0.3 `*Needs:*`), 493 and 546 (§0.5), 690, 2821 (contract); §10.9 item 4: 493, 546, 690, 2821; none in another section | the paragraph, the two `*Needs:*` lines and the contract agree | none |
| §0.3, characteristic-zero `GL₂` step cited to SchurWeyl §10.7 | Sibirskii's generators at `m = 3`; `X = [[2,1],[1,1]]`; characteristic 2 | `3 + 3 + 3 + 1 = 10` generators; on `SL₂`, `tr X² = 7 = 3² − 2`, so `10 − 3 = 7` traces, as §0.3 has; in characteristic 2 the term `2 det X` vanishes | holds; "characteristic-zero" is the right scope | none |
| §0.5, sentence over a `ℚ`-algebra cited to SchurWeyl §10.9 item 4 and §10.7 | item 4 at `n = 2`; `N(2)` | item 4: rational polynomial in traces of positive words of length `≤ N(n)`; §10.7: `N(2) = 3`; so length `≤ 3`, as §0.5 says | holds | none |

The rows of the previous review, of `7de803e`, and of the reviews before it, for the statements this change does not touch stand as they are there.

- Source locators checked against the text this round: none; the changed line carries no source locator, no locator of the README is flagged as unverified, and no target of the seeded sample has a changed statement or locator (the line is the Dependencies paragraph of Layer 0).
- Cross-roadmap citations resolved at SchurWeyl's open head `062e583`: §10.7 (Nagata–Higman, `N(2) = 3`, Sibirskii's minimal generators for `n = 2`), §10.9 item 4 (over a `ℚ`-algebra, words of length at most `N(n)`); §10.9 item 5 names this roadmap's §§0.3 and 0.5 as consumers only: no cycle.
- Library declarations opened at the pin: none; the change names no library declaration.
- Automatic checks: all passed on this head. Dependency check, rerun: `depcheck: 50 roadmaps, 247 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file outside the folder changed; no layer or heading removed (the change since `7de803e` is `README.md`, 1 insertion and 1 deletion).
- Elaboration: `lake env lean` on `Suggested.lean` gives 32 warnings, all ``declaration uses `sorry` ``, no error; the file is unchanged since the previous review.
- Pull request text: unchanged and still right for this head; it names SchurWeyl Layer 10 as the open supplier that merges first, and the change adds no supplier, section or declaration it would have to state.

Overlap check: read SchurWeyl (open head; §§10.7, 10.9 and its scope), and the scope lines of GeometricTopologyPartII and TanglesLongKnotsAndSatellites as in the previous reviews; degree bounds and Sibirskii's generators in characteristic zero and the trace polynomials of words in `SL_n`: owner SchurWeyl §§10.7, 10.9, cited here; the reduction to ordered products of distinct generators and the Fricke–Klein presentation: owner this roadmap (SchurWeyl §10.9 item 5 says so). MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, AutomorphismsOfFreeGroups and SurfaceBundlesAndMappingClassGroupsOfSpheres share nothing with the changed passage.

Source independence: changed passages only. 1 passage compared; it is a dependency line citing SchurWeyl's sections and carries no wording of any source (0 sources to compare with; set beside SchurWeyl §§10.7 and 10.9, nothing shared beyond section numbers and names); largest share in Layer 0 Goldman2009, as counted earlier (10 of 21 locators); the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 0 is the `SL₂` trace calculus of Vogt 1889 and Fricke–Klein as surveyed by Goldman 2009 for trace coordinates on Fricke spaces, the rank-two case of Procesi's invariant theory of matrix tuples, now in the integral form of Donkin and Domokos–Kuzmin–Zubkov through SchurWeyl §§10.8, 10.10; §0.7 follows Macasieb–Petersen–van Luijk 2011. Rests on the README and the sources read.

## Not verifiable

- The theorems behind SchurWeyl §10.7 (Sibirskii 1968, Drensky 2007) are that roadmap's sources and are not among this roadmap's texts; the citation was checked against SchurWeyl's statements at its open head, not against those works.

## Source issues

- none

## For the human reviewers

- none
