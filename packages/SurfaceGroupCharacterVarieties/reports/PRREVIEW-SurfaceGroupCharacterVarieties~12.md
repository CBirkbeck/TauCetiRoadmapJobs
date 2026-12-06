# Review of SurfaceGroupCharacterVarieties (pull request #3797 at 7de803e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 6 lines changed since `b46e5b5`: the `*Needs:*` lines of §§0.3 and 0.5 and the SchurWeyl supplier contract now name SchurWeyl §10.7 and §10.9 item 4, which the text of those sections already cited. The three additions agree with SchurWeyl §§10.7 and 10.9 as they stand at that roadmap's open head, no statement changed, and the file elaborates. Accepted; no finding, no small correction, one format note, not blocking. Nothing is left for a human to decide.

## N01 — The Dependencies paragraph of Layer 0 does not yet name SchurWeyl §10.7 and §10.9 item 4

The two `*Needs:*` lines and the supplier contract now list them, but the layer's Dependencies paragraph (line 690) still reads "SchurWeyl §10.8 items 2 and 4 and §10.10 (§0.3), §10.9 item 3 (§0.5) and §10.11 (§§0.6, 0.8)". Adding "§10.7 and §10.9 item 4 (commentary of §0.5 and the characteristic-zero `GL₂` step of §0.3)" there would make the three places agree.

## Previous findings

- The previous report (of `b46e5b5`) had no finding (no R01): it was an acceptance with one format note.
- N01 of that report (SchurWeyl §10.7 and §10.9 item 4 cited in §§0.3 and 0.5 but in no `*Needs:*` line nor the contract) — repaired: line 435 adds "§10.7 (the characteristic-zero `GL₂` step)", line 546 "item 4 and §10.7 for the commentary over a `ℚ`-algebra only", and the contract (line 2821) names both. The layer's Dependencies paragraph is the one place left: N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §0.3 `GL₂` step in characteristic zero, cited to SchurWeyl §10.7 (changed `*Needs:*` line) | Sibirskii's generators at `m = 3`; `X = diag(1, 2)`; characteristic 2 | generators `tr X_i` (3), `tr X_i²` (3), `tr X_iX_j` (3), `tr X_1X_2X_3` (1): ten; `tr X² = 5 = 3² − 2·2`; in characteristic 2, `2 det X = 0`, so the conversion is characteristic-zero only | holds; cited correctly, scope "characteristic-zero" right | none |
| §0.5 sentence over a `ℚ`-algebra, cited to SchurWeyl §10.9 item 4 and §10.7 (changed `*Needs:*` line) | SchurWeyl §10.9 item 4 at `n = 2`; `N(2)` | item 4: rational polynomial in traces of positive words of length `≤ N(n)`; §10.7 states `N(2) = 3`: length `≤ 3`, as §0.5 says; rational, not integral, coefficients agree with item 3 of §0.5 (a power of 2) | holds; cited correctly | none |
| Supplier contract sentence (changed) | every occurrence of §10.7 and §10.9 item 4 in the README | §10.7: lines 237 (overview of SchurWeyl's layer), 383 (as "Sibirskii's generators"), 435, 493, 546; item 4: lines 493, 546; none outside §§0.3 and 0.5 | "enter only" is true | N01 |

The rows of the previous review, of `b46e5b5`, for the statements this change does not touch stand as they are there.

- Source locators checked against the text this round: none; the changed lines carry no source locator and no locator of the README is flagged as unverified. Of the seeded sample only §0.3 lies in a changed passage (its `*Needs:*` line); its locators (Goldman2009 (5.1.1), (5.1.2)) were checked in the previous review and are untouched.
- Cross-roadmap citations resolved at SchurWeyl's open head `062e583`: §10.7 (Nagata–Higman; `N(2) = 3`; Sibirskii's minimal generators for `n = 2`), §10.9 item 4 (characteristic zero, words of length at most `N(n)`), §10.9 item 5 and §10.6, which name this roadmap's §§0.3 and 0.5 as consumers only: no cycle.
- Library declarations opened at the pin: none new; the change names no library declaration.
- Automatic checks: all passed on this head. Dependency check, rerun: `depcheck: 46 roadmaps, 226 edges, 0 problem(s)`, no UPWARD or CYCLE line. No file outside the folder changed (the change since `b46e5b5` is `README.md`, 3 insertions and 3 deletions); no layer or heading removed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 32 warnings, all ``declaration uses `sorry` ``, no error; the file is unchanged since the previous review.
- Pull request text: unchanged and still right for this head; it names SchurWeyl Layer 10 as the open supplier that merges first, and the change adds no supplier, section or declaration it would have to state.

Overlap check: read SchurWeyl (open head; §§10.6–10.11 and its scope), and the scope lines of GeometricTopologyPartII and TanglesLongKnotsAndSatellites as in the previous review; degree bounds and Sibirskii's generators in characteristic zero and the trace polynomials of words in `SL_n`: owner SchurWeyl §§10.7, 10.9, cited here; the reduction to ordered products of distinct generators and the Fricke–Klein presentation: owner this roadmap (SchurWeyl §10.9 item 5 says so). MappingClassGroupsAndCanonicalRepresentations, TeichmullerGeometry, MordellLawrenceVenkatesh and SurfaceBundlesAndMappingClassGroupsOfSpheres share nothing with the changed passages.

Source independence: changed passages only. 3 passages compared; they are dependency lines citing SchurWeyl's sections and carry no wording of any source (0 sources to compare with; set beside SchurWeyl §§10.7 and 10.9, nothing shared beyond section numbers and names); largest share in Layer 0 Goldman2009, as counted earlier (10 of 21 locators); the change adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: Layer 0 is the `SL₂` trace calculus of Vogt 1889 and Fricke–Klein as surveyed by Goldman 2009 for trace coordinates on Fricke spaces, the rank-two case of Procesi's invariant theory of matrix tuples, now in the integral form of Donkin and Domokos–Kuzmin–Zubkov through SchurWeyl §§10.8, 10.10; §0.7 follows Macasieb–Petersen–van Luijk 2011. Rests on the README and the sources read.

## Not verifiable

- The theorems behind SchurWeyl §10.7 (Sibirskii 1968, Drensky 2007) are that roadmap's sources and are not among this roadmap's texts; the citations were checked against SchurWeyl's statements at its open head, not against those works.

## Source issues

- none

## For the human reviewers

- none
