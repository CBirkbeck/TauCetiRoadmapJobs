# Review of ArithmeticStatisticsPartII (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** Accepted: since the head of the previous review the folder changed only in its two generated progress files, which a merge of main brought in and which equal main's; the README and `Suggested.lean` are unchanged, so §1.6's variable-change naturality and its use in §1.7 stand as reviewed, and the pull request's description still describes the folder's change. There are no findings, small corrections or format notes. The fingerprint classifications were not verified; final approval remains human.

## Previous findings

- The previous review, of `5ec944d`, had no findings, small corrections or format notes; there is nothing to account for.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.6 variable-change naturality (the pull request's added statement; cited by §1.7's proof and *Needs:*) | W: y²=x³−x, u=1/6, r=0; C•W: y²=x³−1296x; P′=(36,0) ↦ P=(1,0) | f_C = X³ − u⁻⁴X, u⁻⁴=1296. C•W: (f′(36), 36−0, 36+36) = (2592, 36, 72); W: (2, 1, 2); ratios (36², 36, 36) = (u⁻⁴, u⁻², u⁻²); classes (2,1,2) both | Agrees with the stated formula and first Check | None |
| §1.6 negative control (u not in K) | y²=x³−4x, u⁴=1/4, u²=1/2; P′=(2,0) ↦ (1,0) | (f′(2), 2, 4) = (8, 2, 4), classes (2,2,1); W gives (2,1,2); ratio at the middle root is 2, a non-square | Classes differ, as the second Check says; hypothesis u ∈ K is needed | None |

The rows for untouched statements stand as in the previous review, of `5ec944d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.7 | ArithmeticStatisticsPartI §0.4 | yes, "0.4 Elliptic invariant families" at this head | yes: `(I(E), J(E)) = (−3A, −27B)` and the height family | unchanged since `5ec944d` |

- Change since `5ec944d` in the folder: `PROGRESS.md` (+9) and `STATUS.md` (+22/−21) only, both generated and byte-identical to main's; `README.md` and `Suggested.lean` unchanged, so no section, target, source or statement was added. Source locators checked this round: 0 (no changed passage meets the seeded sample).
- Pull request's own change to the folder against the merge base `47be388`: README +21/−7, no heading or Lean declaration removed or added, one layer at both ends with the same id and title.
- Library declaration opened at the pin: `WeierstrassCurve.Affine.Point.addEquivVariableChange`, `TauCeti/AlgebraicGeometry/EllipticCurve/Affine/Point/VariableChange.lean:208`, of type `(C • W).toAffine.Point ≃+ W.toAffine.Point`, the direction §1.6 uses.
- Cross-roadmap citations resolved in the pull request's passages: ArithmeticStatisticsPartI §0.4 and EllipticCurves §8.1, both present at this head.
- Pull request text against this head: 107 files changed against main = 91 READMEs + 15 `Suggested.lean` + the classification file, as the description says; its ArithmeticStatisticsPartII bullet names §1.6's new statement and the ownership change. All changed files lie in the pull request's roadmap folders or are its fingerprint record. `metadata.toml` has `core = true` (number theory).
- Automatic checks at this head all passed, including the targeted build and the supplier-gap check. Independent elaboration of `Suggested.lean`: exit 0, ten `sorry` warnings, nothing else; no `set_option`.
- Dependency output: `depcheck: 169 roadmaps, 1175 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- Overlaps: one other open pull request changes this roadmap and merges cleanly with this one; no cited id is dropped by an open pull request and this pull request drops none. The two ids this pull request and another both add (AdicSpacesPartII R0.23, ReductiveGroups 3A.8) lie in other folders and are stated in the description.
- Filed text: none found.

Overlap check: read ArithmeticStatisticsPartI, ArithmeticStatisticsPartIII, GenusOneCurvesAndJacobians (scope lines as they bear on the pull request's passages; otherwise unchanged since the review of `5ec944d`); Part I owns the invariant conventions and the elliptic family, Part III the counts, GenusOneCurvesAndJacobians the genus-one models and covariants, this roadmap the integral orbit dictionary and the naturality of the explicit two-descent; nothing shared.

Source independence: changed passages only; 0 changed roadmap passages since `5ec944d`, 0 new source comparisons; no layer added, removed or reordered, so wording, reuse and arrangement stand as previously reviewed (largest share [6], about 19 of 136 locators).

Research link: §§1.6–1.7 are the Birch–Swinnerton-Dyer correspondence between 2-Selmer elements and locally soluble integral binary quartics, which Bhargava–Shankar (2010, [1] Theorem 3.5) use to bound the average size of 2-Selmer groups and the average rank of elliptic curves over ℚ; rests on the README's statement of purpose and ref-1.

Scope: mainstream mathematics — number theory; headlines stated in Bhargava–Shankar, Annals of Mathematics 181 (2015), 191–242, and Bhargava, Annals of Mathematics 159 (2004), 1329–1360 and 167 (2008), 53–94, each verified on the journal's own article page; no cited work is by the pull request's author; the revision adds one statement, the transport that [1] Theorem 3.5 uses.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classifications: the fingerprint report for this head could not be made; the kinds in the pull request's record under `goals/fingerprint-changes/` were not checked and none were inferred.

## Source issues

- none

## For the human reviewers

- none
