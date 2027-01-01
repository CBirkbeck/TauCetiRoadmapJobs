# Review of ProfiniteCohomologyPartII (pull request #9165 at 9d8259e)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous accepted review of this head, and the pull request's title and description, read this round against the head, say nothing about this folder that the head contradicts and leave none of its changes unstated. There is one nonblocking small correction, carried from the previous review, on generated text inherited from main; no format note, and nothing for a human to decide.

## C01 — Untouched text: PROGRESS.md line 42 and STATUS.md line 19 omit the lower rank bound for the odd outer exponent

The generated summaries say the outer exponent of `U^2` is "`p` for odd `p`" under `n ≤ 6` alone. For `R = 𝔽₃` and `n = 1` the group `U₂(R)` is abelian, `U^2` is trivial and the outer exponent is `1`, not `3`. The theorem the summaries link, `TauCeti.UpperUnitriangularGroup.outerExponent_superdiagonalSubgroup_two_eq` in `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/UpperUnitriangular/OuterPowering.lean`, carries the hypothesis `2 ≤ n`. The odd-characteristic clause wants that bound. Both files equal their merge-base versions, so this is for a separate correction of the generated summaries; this pull request leaves them alone.

## Previous findings

- The previous report had no finding (no R-numbered point). Its one small correction, on inherited generated text, stands unrepaired and is C01 above; the text is main's, not this pull request's.

## Verified sound

The folder changed by 0 lines since the previous review, so no statement changed. One row, for the statement the pull request's description names as this folder's addition:

| Statement | Instances tried | Computed on one side | Computed on the other | Result | Change |
|---|---|---|---|---|---|
| §1.7 superdiagonal quotients over `S` with `S·S ⊆ S` | `S=2ℤ⊆ℤ`, `d=2`, `g=h=e₀₁(2)e₁₂(2)`; `S=½ℤ⊆ℚ`, same shape; `S=0`, `n=d=1` | `g₀₂=4`, `(gh)₀₂=4+4+2·2=12`; `½ℤ`: defect `g₀₁h₁₂=¼` | `12−8=4∈2ℤ`; `¼∉½ℤ`, so closure is needed; `U₂(R)→R`, kernel trivial | agrees | none |

The rows for untouched statements stand as in the previous review, of `9d8259e`.

- Filed text: none found.
- Changes: 0 lines in the folder since `9d8259e`; against the merge base `9fa96fc` the folder has the 30 README insertions already reviewed (§1.7 at the end of Layer 1, lines 467–492, and one downstream-consumer entry, lines 1936–1938); no heading, layer, item or Lean declaration removed. No path changes outside the six folders that are the pull request's own. `core = true` is present.
- Pull request text against the head (this round's check): "a new section at the end of a layer in each" holds here (§1.7 is Layer 1's last unit, before its Examples); "ProfiniteCohomologyPartII also gains one entry in its downstream consumers, naming 1.1 of this roadmap as the user of its new §1.7" holds (README lines 1936–1938); "Nothing else in those folders changes" holds for this folder (30 insertions, 0 deletions, README only). The title names the roadmap the pull request adds; the description states that it revises this folder by a supplier addition. No sentence about this folder is contradicted and no change to it is unstated.
- Cross-roadmap citations resolved (3): ResolutionInPositiveCharacteristicPartVI §1.1 cites §1.7 on its needs line (its README line 180) and uses the subring case, which §1.7's hypothesis `S·S ⊆ S` covers; its Dependencies (line 229) and supplier contracts (From TauCetiRoadmap.ProfiniteCohomologyPartII) name §1.7 with the same statement. §1.7's own needs line cites no other roadmap, so there is no supplier-citation table to give.
- Pinned declarations opened (4): `TauCeti.upperUnitriangularGroup` (`UpperUnitriangular/Basic.lean`), `superdiagonalSubgroup` (`Nilpotent.lean`), `adjacentHom` (`AdjacentQuotient.lean`), all under `TauCeti/LinearAlgebra/Matrix/GeneralLinearGroup/`; `outerExponent_superdiagonalSubgroup_two_eq` (`OuterPowering.lean`), for C01.
- Source locators: none added or changed; no target of the seeded sample lies in a changed passage.
- Automatic checks: every worker check passed (the targeted build, the dependency check, the section check and the supplier-gap check included). Rerun here: `depcheck: 160 roadmaps, 1123 edges, 0 problem(s)`; `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`; `lake env lean` on `TauCetiRoadmap/ProfiniteCohomologyPartII/Suggested.lean` exits 0 with eight `sorry` warnings and nothing else. No fingerprint of the folder changes, so no record is due.

Overlap check: read ProfiniteCohomology, ArithmeticGaloisDuality and InverseGaloisAndArithmeticFundamentalGroups on main; nothing shared: continuous cohomology, arithmetic duality and embedding problems stay with those owners and §1.7 stays here. One other open pull request changes this roadmap and merges cleanly with this one; no cited id is dropped by an open pull request and this pull request drops none. The two ids this pull request and another both add lie in AdicSpacesPartII and SchemeAndStackFoundations, which have reviews of their own.

Source independence: changed passages only; no passage changed since `9d8259e`, 0 passages to compare and 0 new locators. HW remains the source with the largest share; no layer was added, removed or reordered, so the earlier comparison of contents stands.

Research link: Layers 7–8 give the local refined lifting and local Massey vanishing that Harpaz–Wittenberg (2019; Duke 2023) use for Massey vanishing over number fields; Layer 1 is Dwyer's (1975) criterion. The added §1.7 extends to multiplicatively closed `S` the filtration HW §2 (p. 4) describes for `S = 0`. Rests on the README's Summary and References and on HW §2.

Scope: mainstream mathematics — headline targets carried by Harpaz–Wittenberg, Duke Math. J. 172 (2023), no. 1, 1–41 (verified on its arXiv record), and Dwyer, J. Pure Appl. Algebra 6 (1975), 177–190. The change adds a supporting Layer 1 lemma extending HW §2's superdiagonal filtration; no cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Dwyer, Theorem 2.4, remains settled as uncertified; its locator and use are unchanged.
- The description's sentences about the other folders of the pull request (their additions, the open suppliers of ResolutionInPositiveCharacteristicPartVI, the generated dependency and merge-order blocks) belong to those folders' reviews and were not checked here.

## Source issues

- **Error** in HW at Definition 3.2 and Lemma 4.7, printed pp. 9, 14: the source says the outer exponent is `p` throughout `2 ≤ n ≤ 6`; it should be `1` for `p = 2` under the least-divisor definition, and `p` for odd primes; affects a stated result.

## For the human reviewers

- none
