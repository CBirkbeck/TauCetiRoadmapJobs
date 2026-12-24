# Review of CATZeroSpaces (pull request #8409 at 9254d53)
**Verdict:** accepted

**Summary.** An incremental re-review of the four lines added since `4cd753f`: one sentence in the Dependencies of each of Layers 1 and 5 and two entries under "From Mathlib", which name what the added sections 1.4 and 5.3 need. Each is true and agrees with the *Needs:* lines of those sections, no statement changed, and the description now says what the pull request adds to this roadmap. Accepted with no finding; three small corrections and one format note, all on text this pull request did not write and all for a separate pull request. One licence fact is left for the human reviewers.

## C01 — Untouched text: README 1.3, 2.1 and 2.2 and `Suggested.lean` lines 62, 79 and 85 state as open what the pinned Tau Ceti proves

At the pin, `TauCeti.IsCATZeroSpace.dist_sq_add_dist_sq_le` (`TauCeti/Topology/MetricSpace/CATZero.lean`), `TauCeti.IsGeodesicSegment.dist_le_of_isCATZeroSpace` (`TauCeti/Topology/MetricSpace/CATZero/Geodesic.lean`) and the instance `TauCeti.IsCATZeroSpace.contractibleSpace` (`TauCeti/Topology/MetricSpace/CATZero/Contractible.lean`) are these statements. By the rule for a roadmap as a record the items stay, each gains an *In Tau Ceti:* line naming its declaration, and the three restatements leave `Suggested.lean`; the Berg–Nikolaev statement of 1.3 stays open. This is for a separate pull request.

## C02 — Untouched text: 4.1 (line 492) says Tau Ceti has no existence theorem for Chebyshev centres

At the pin, `TauCeti.exists_isFrechetBarycenter` (`TauCeti/MeasureTheory/Measure/FrechetMean/Basic.lean`) gives a barycentre for a probability measure on a proper space and every `p` with `1 ≤ p`, so for `p = ⊤`, and `TauCeti.isFrechetBarycenter_top_iff_isChebyshevCenter` in the same file identifies it with a Chebyshev centre. A true sentence: Tau Ceti proves existence of Chebyshev centres on proper spaces and has no uniqueness theorem; 4.1 gives existence without properness, and uniqueness. This is for a separate pull request.

## C03 — Untouched text: the Mathlib contracts (lines 857–858) give two files for `cauchySeq_tendsto_of_complete`

At the pin the declaration is in `Mathlib/Topology/UniformSpace/Cauchy.lean`; the name does not occur in `Mathlib/Topology/MetricSpace/Cauchy.lean`. Drop the second file, in a separate pull request.

## N01 — Untouched text: some Checks and one reference say how they were tested

"checked exactly on the grid of sixteenths" (line 374), "checked for `n ≤ 30`" (377), "checked exactly on 300 rational families" (462), "checked for integers" (613) and "not consulted" (946) record the drafting, not the mathematics. For a separate pull request.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- none: the previous report, of `4cd753f`, had no finding (R). Of its small corrections, C02 is repaired (lines 247, 691, 878–879), C04 is repaired (the description names §1.4, §5.3, the three declarations and the list lines), C01 and C03 are deferred (D01, D02), and C05, C06, C07 and N01 are C01, C02, C03 and N01 here.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 1 Dependencies, line 247 (cites 1.4, 5.3) | *Needs:* of 1.4 (line 230) and of 5.3 (lines 680–682) | 1.4: "1.3; Mathlib `Finset.expect`"; 5.3 route uses (H3) = quadrilateral inequality of 1.3 | sentence true | none |
| Layer 5 Dependencies, line 691 | *Needs:* of 5.3 | own sections named there: 1.3 and 2.1, no other | sentence true | none |
| "From Mathlib", lines 878–879 | uses in the text and the Lean | `Finset.univ.expect` at `Suggested.lean` 256–259; `ProperSpace`, `IsCompact.exists_isMinOn` in the route of 5.3 (lines 656–657) | entries true | none |
| 1.4 (cited by line 247), smallest groups | trivial group; `ℤ/2` with `D(0,1) = c`, `D(x,x) = 0` | trivial: quadrilateral gives `2D ≤ 4D`, so `D ≥ 0`, claim `2E(0) ≤ 4E(0)`; `ℤ/2`: `c ≥ 0`, `E = 0, c`; `a = b = 1`: `0 ≤ 4c`; `a = 1, b = 0`: `2c ≤ 2c` | holds | none |

The rows for the untouched statements stand as in the previous review, of `4cd753f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Dependencies of Layers 1 and 5 (changed lines) | no other roadmap | — | — | they name own sections 1.3, 2.1 and Mathlib declarations only |

- Changed passages: 4 added lines, 0 removed; no statement, Check, heading or Lean declaration changed since `4cd753f`. From the merge base `2d69cd0`: 143 insertions, 0 deletions; no layer or item removed, renumbered or retitled.
- Fingerprint record: seven units (Layer 1, 1.1–1.3, Layer 5, 5.1, 5.2) are recorded `editorial`; each changed only through the Dependencies sentence of its layer, which adds no requirement to it, so the kind is right. The roadmap-level unit, changed by the two added sections, is the subject of D02 and is still read as unclassified.
- Library declarations opened at the pin: `Finset.expect`, `ProperSpace`, `IsCompact.exists_isMinOn` (Mathlib); for the carried corrections `IsCATZeroSpace.dist_sq_add_dist_sq_le`, `IsGeodesicSegment.dist_le_of_isCATZeroSpace`, `IsCATZeroSpace.contractibleSpace`, `exists_isFrechetBarycenter`, `isFrechetBarycenter_top_iff_isChebyshevCenter` (Tau Ceti) and `cauchySeq_tendsto_of_complete` (Mathlib).
- Cross-roadmap citations: the changed lines make none; ArithmeticTensorProductFormulaPartV's citations of `CATZeroSpaces §1.4` and `§5.3` (its README lines 304, 342, 357, 365, 431) still point at the sections of those ids.
- Dependency check: `depcheck: 121 roadmaps, 563 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD block)`. Every automatic check passed at this head. Elaboration: 23 `sorry` warnings and nothing else.
- Title and description read against the head: the supplier-addition paragraph matches the change (two sections, three declarations, two Dependencies lines, two Mathlib entries, nothing else in the folder); the diff outside the pull request's two folders and its record file is empty. #8408 at its head still adds a second §5.3 (D01).
- Overlap check: read CATZeroSpacesPartII, ContinuousRankLatticesAndFiltrationsPartII, MetricPoincareInequalities; nothing shared (as in the previous review; the change adds no object).
- Sources: the change cites no source; no sampled target falls in the changed lines. Filed text: none found.

Source independence: changed passages only. 4 added lines (three list sentences) cite no source and reproduce none; compared with 0 sources. Largest share of locators: Sturm, as on `main`; no layer added, removed or reordered, so contents not compared.

Research link: Layers 1, 3 and 4 are Sturm (2003), Berg–Nikolaev and Sato (2008/2009) and the Bruhat–Tits fixed point theorem (1972), which ReductiveGroupsPartII uses for buildings; the added 1.4 and 5.3 serve the gain and parallel-flat steps (4.1, 3.1) of ArithmeticTensorProductFormulaPartV. Rests on the README and that roadmap's README.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …") meets published and personal mathematics for the added 1.4 and 5.3: openai/math at 25d68c0 (read) has `Square.subadd`, 1.4 at exponent 2, and `drift_eq`, `closest`, `cross`, 5.3 for price pseudometrics; the roadmap generalises both. Field: metric geometry. No cited author is CBirkbeck. Fit: ArithmeticTensorProductFormulaPartV 3.1 and 4.1.

## Not verifiable

- Whether a refereed text states 5.3 for flats of dimension above one: Bridson–Haefliger is listed in the references as not consulted and was not opened here.
- openai/math was not reopened in this round: the `Scope:` line is the previous review's, written again as the rule for a change that adds no section, target or source asks.

## Filed text

Filed text: none found.

## Source issues

- none

## For the human reviewers

- An earlier review of this folder reports that the conclusions of `flat_strip_of_flats_of_inequalities` (`Suggested.lean` line 268) match openai/math `HeckeWeil/Flats/Euc/Parallel.lean` (`drift_eq`, `closest`, `cross`) in form, under an Apache 2.0 licence with no copyright line; not reopened here.
