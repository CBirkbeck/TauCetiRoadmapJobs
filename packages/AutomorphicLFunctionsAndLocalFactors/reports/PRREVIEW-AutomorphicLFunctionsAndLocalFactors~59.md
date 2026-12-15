# Review of AutomorphicLFunctionsAndLocalFactors (pull request #6318 at ca49325)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `cf3b7d7`, and of the pull request's title and description against this head. The *Needs:* line of §AL.4.1.3 now cites §AL.3.2.3 and §AL.3.3.8; both sections state what the line says they supply, the bound was recomputed at split and inert places, and no cycle arises. The description's sentences about this folder agree with the head. Accepted with no finding, no small correction and one format note; nothing is left for the human reviewers.

## N01 — Downstream consumers does not name the new section's user

The Downstream consumers paragraph (README line 2326) still does not say that LanglandsParametersAndPacketsDictionary §7.2 uses §AL.4.1.3. One sentence at its end would record it.

## Previous findings

The previous report (at `cf3b7d7`) had no finding; its other remarks are accounted for here.

- C01 — repaired: the *Needs:* line now adds "The Rankin–Selberg local L-factor (AL.3.2.3), for the unramified factors of `L^S(s,μ×μ^c)`; The Jacquet–Shalika Satake bound (AL.3.3.8), for the eigenvalue bound that AL.4.1.2 assumes".
- C02 — repaired, in the description: it now names #4856 and its §AL.4.2.5 and says that whichever of the two merges second adds the sentence identifying the two unramified factors. The README needs no change before then.
- N01 — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.4.1.3 *Needs:*, AL.3.3.8 gives the bound AL.4.1.2 assumes | μ unitary cuspidal; inert `q_w=q_v²`; split `v=ww̄` | AL.3.3.8: `|α_i|<q_w^(1/2)`. Inert: `|±α_i|<q_v`, `|α_iα_j|^(1/2)<q_v`. Split: `|a_ib_j|<q_v^(1/2)·q_v^(1/2)=q_v`. So `a=1`, convergence on `Re(s)>2` | the citation supplies the bound | none |
| AL.4.1.3 *Needs:*, AL.3.2.3 gives the unramified factors of `L^S(s,μ×μ^c)` | `m=2`, `α=(2,3)`, inert, `β=α`, `q_w^(−s)=X²` | AL.3.2.3 bullet: `∏_(i,j)(1−α_iβ_jq^(−s))^(−1)` gives `(1−4X²)(1−6X²)²(1−9X²)` inverted; Asai product: `(1−2X)(1+2X)(1−3X)(1+3X)(1−6X²)²`, the same | equal | none |
| Build order of the new edges | *Needs:* of AL.3.2.3 and AL.3.3.8 | AL.3.3.8 needs AL.3.3.6, AL.3.2.2, ArithmeticLocallySymmetricSpaces ALS.F.6; neither needs anything in AL.4 | no cycle, no new roadmap edge | none |

The rows of the previous review, of `cf3b7d7`, stand for the untouched statements, including the seeded sample (the Check for the theta-Mellin formula, AL.3.5.1), which lies outside the changed passage.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 | yes, on main ("the L-group and its functoriality") | yes: the L-group in its Weil form; the instance for `Res_(E/F)GL_m` is written out in AL.4.1.3 | unchanged by this diff |
| AL.4.1.3 | this roadmap, AL.3.2.3 | yes | yes: the API bullet for two unramified inputs | added by this diff |
| AL.4.1.3 | this roadmap, AL.3.3.8 | yes | yes: `q^(−1/2)<|α_i|<q^(1/2)` for unitary generic unramified, hence at unramified places of a unitary cusp form | added by this diff |
| AL.4.1.3 | this roadmap, AL.4.1.1, AL.4.1.2 | yes | yes, as in the previous review | unchanged |

- Citations resolved: the four rows above; the consumer's citations of §AL.4.1.3 (LanglandsParametersAndPacketsDictionary §7.2 and its supplier contract) still describe the section, whose statement did not change.
- Pull request text against the head: the change to this folder is 22 inserted lines, 0 deleted, namely §AL.4.1.3 at the end of group AL.4.1 and the Mok entry in References, as the description says ("each is a new section at the end of a layer … nothing else in those folders changes except a reference entry for Mok"). Its account of the section (unramified factors and the factorization; continuation, nonvanishing and the pole dichotomy in the consumer's §7.2) matches. #4856 at its head has "AL.4.2.5 Conjugate-dual parameters and signed Asai factors", resting on tensor induction, and merges cleanly with this head, as stated. AutomorphicSpectralTheory is after this roadmap in the merge order, as stated. The title names the roadmap the pull request adds; the supplier additions are in the description.
- Record: no layer or item removed or retitled against the README at the merge base `7466abf`; no Lean declaration changed.
- Dependency check: `depcheck: 29 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line. Outside the folder only LanglandsParametersAndPacketsDictionary and ReductiveGroups change, both the pull request's own.
- Automatic checks: all passed; the only note is the bare `import Mathlib`, about form. Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/Suggested.lean`, which the change does not touch: 14 `sorry` warnings, no error, no other warning.

Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII; the unramified Asai Euler factors and their factorization are owned by this roadmap (§AL.4.1.3), as in the previous review; the change adds no object. The Asai section #4856 adds to this README is now ordered against §AL.4.1.3 in the description.

Source independence: changed passages only; the one changed line is a *Needs:* line citing two sections of this roadmap, with no source locator and no prose taken from a source, so 0 passages were compared with 0 sources; the arrangement was not compared, no layer being added, removed or reordered.

Research link: the roadmap builds the local factors and completed standard and Rankin–Selberg L-functions of `GLₙ` (Godement–Jacquet; Jacquet–Piatetski-Shapiro–Shalika 1983; Cogdell's lectures, per the README's sources). The new factorization is (2.5.9) of Mok (2015), which the endoscopic classification of quasi-split unitary groups uses to define the sign of a conjugate self-dual cuspidal representation (Mok §2.5, as read).

## Not verifiable

- Mok, *Mem. Amer. Math. Soc.* 235 (2015): the published pagination was not read (paywalled); the README cites the pagination of arXiv 1206.0882v5, checked in the previous review.

## Source issues

- none

## For the human reviewers

- none
