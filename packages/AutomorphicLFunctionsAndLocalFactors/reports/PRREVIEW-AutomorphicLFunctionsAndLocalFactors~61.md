# Review of AutomorphicLFunctionsAndLocalFactors (pull request #6318 at 695983c)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `ca49325`, and of the pull request's title and description against this head. The folder is unchanged; every sentence of the description about this folder (§AL.4.1.3 and the Mok reference as its only change, the merge order against AutomorphicSpectralTheory, the account of §AL.4.2.5 of #4856 and the clean merge with it) agrees with the head and with #4856 at its head. Accepted with no finding, no small correction and one format note carried from the previous review; nothing is left for the human reviewers.

## N01 — Downstream consumers does not name the new section's user

The Downstream consumers paragraph (README line 2326) still does not say that LanglandsParametersAndPacketsDictionary §7.2 uses §AL.4.1.3 (with §§AL.R.4, AL.3.3.8, AL.3.4.2, AL.3.6.1, AL.3.6.3, AL.3.7.2 and AL.4.1.2). One sentence at its end would record it.

## Previous findings

The previous report (at `ca49325`) had no finding; its one remark is accounted for here.

- N01 — not repaired: the Downstream consumers paragraph is unchanged and names no user of §AL.4.1.3; N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| AL.4.1.3 factorization `L^S(s,μ×μ^c)=L^S(s,μ,As^+)·L^S(s,μ,As^−)`, as the description states it | inert, `m=2`, `α=(1,−1)`; split, `m=1`, `A_w=a`, `A_w̄=b` | Inert: `As^+·As^−` inverse `(1−X²)²(1+X²)²`; Rankin–Selberg `∏(1−α_iα_jX²)=(1−X²)²(1+X²)²`. Split: both sides `(1−abX)^(−2)` | equal | none |
| Description: the unramified factor of §AL.4.2.5 (#4856) is that of §AL.4.1.3 | inert, `m=1`, unramified χ with `χ(ϖ)=α` | Tensor induction: `As⁺(χ)=χ|F^×`, Frobenius value α, factor `(1−αX)^(−1)`; `As⁻=As⁺⊗η`, `(1+αX)^(−1)`. AL.4.1.3: `(1∓αX)^(−1)` | agree, so the promised sentence is true | none |
| Description: §AL.4.2.5 defines the sign by two bilinear-form conditions, characteristic 0 | #4856 head, §AL.4.2.5 | `B(τx,sτs⁻¹y)=B(x,y)`, `B(y,x)=b·B(x,s²y)`; "Let F be a local field of characteristic zero"; As⁺ the tensor induction | as described | none |

The rows of the previous review, of `ca49325`, stand for the untouched statements, including the seeded sample (the Check for the theta-Mellin formula, AL.3.5.1), which lies outside any changed passage.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| AL.4.1.3 | ReductiveGroupsPartII §RG2.5.2 | yes, on main ("the L-group and its functoriality") | yes, as in the previous review | unchanged since `ca49325` |

- Change since `ca49325`: no line of the folder; outside it only `TauCetiRoadmap/LanglandsParametersAndPacketsDictionary/README.md` (171 insertions, 42 deletions), the pull request's own folder.
- Pull request text against the head: the live title and description are the quoted ones (8270 characters, identical). The folder's change against main is 22 inserted lines, 0 deleted: §AL.4.1.3 at the end of group AL.4.1 and the Mok entry in References, as the description says. AutomorphicLFunctionsAndLocalFactors precedes AutomorphicSpectralTheory in the merge order (lines 103 and 105), as stated. #4856 at its head has §AL.4.2.5 as described, and a trial merge of it with this head has no conflict. The title names the roadmap the pull request adds; the supplier additions are in the description. Outside the three folders the pull request changes nothing.
- Cross-roadmap citations resolved: the eight sections of this roadmap that LanglandsParametersAndPacketsDictionary cites at this head (AL.R.4, AL.3.3.8, AL.3.4.2, AL.3.6.1, AL.3.6.3, AL.3.7.2, AL.4.1.2, AL.4.1.3) all exist under those ids; ReductiveGroupsPartII §RG2.5.2 on main.
- The sentence about a second §9D.10 concerns ReductiveGroups and is left to that folder's review.
- Record: no layer or item removed or retitled against the README at the merge base `7466abf`; no Lean declaration changed.
- Dependency check: `depcheck: 37 roadmaps, 156 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the only note is the bare `import Mathlib`, about form. Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/Suggested.lean`: 14 `sorry` warnings, no error, no other warning.

Overlap check: read AutomorphicSpectralTheory, GL2AutomorphicRepresentationsAndTransfer, AutomorphicLFunctionsAndLocalFactorsPartII; the unramified Asai Euler factors and their factorization are owned by this roadmap (§AL.4.1.3), as in the previous review; nothing changed. The Asai section #4856 adds to this README is ordered against §AL.4.1.3 in the description.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared with 0 sources; the arrangement was not compared, no layer being added, removed or reordered.

Research link: the roadmap builds the local factors and completed standard and Rankin–Selberg L-functions of `GLₙ` (Godement–Jacquet; Jacquet–Piatetski-Shapiro–Shalika 1983; Cogdell's lectures, per the README's sources). The new factorization is (2.5.9) of Mok (2015), which the endoscopic classification of quasi-split unitary groups uses to define the sign of a conjugate self-dual cuspidal representation (Mok §2.5, as read).

## Not verifiable

- Mok, *Mem. Amer. Math. Soc.* 235 (2015): the published pagination was not read (paywalled); the README cites the pagination of arXiv 1206.0882v5, checked in an earlier review.

## Source issues

- none

## For the human reviewers

- none
