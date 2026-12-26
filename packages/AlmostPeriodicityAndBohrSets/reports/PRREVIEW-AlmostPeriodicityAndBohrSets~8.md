# Review of AlmostPeriodicityAndBohrSets (pull request #8013 at 3c9d4af)
**Verdict:** accepted

**Summary.** An incremental re-review: the folder is byte-identical to the head the previous review read (`65875e2`), so this round checked the pull request's title and description against the head and reran the checks. Accepted with no finding. The description says of this folder exactly what the head shows: one new section, §5.6 at the end of Layer 5 (`2 ^ #Δ ≤ #F` for a finite dissociated set whose subset products lie in a finite set `F`), and nothing else changed. One small correction, on untouched text, and one format note are carried from the previous review; neither blocks, and nothing is left for a human to decide.

## C01 — Untouched text: README, Conventions (line 100) and Exact supplier contracts, From Tau Ceti (line 1458): two Tau Ceti declarations named there are absent at the pinned Tau Ceti

A reader who looks up `TauCeti.isMulLeftInvariant_haarProb` (Conventions, "Measured groups") or `TauCeti.eq_haarProb_of_isHaarMeasure_of_isProbabilityMeasure` (From Tau Ceti) finds nothing: neither name occurs anywhere in the library at the Tau Ceti commit of the lake manifest (`f98bd9c`), searched again this round. The contracts are dated "At Tau Ceti `2fd255d`", an older pin. Left invariance now comes from `isHaarMeasure_haarProb`, and uniqueness from Mathlib's `MeasureTheory.Measure.isHaarMeasure_eq_of_isProbabilityMeasure`. A separate pull request would name those two and bring the commit labels up to the pins; this pull request did not write these lines and a repair of this review leaves them alone. `Suggested.lean` uses neither name and elaborates.

## N01 — In §5.6 (line 693) the finite commutative group is called `A`, which throughout Layer 5 is the set of positive measure; the next clause calls the same kind of group `G`

A possible wording: "In particular a dissociated subset `Δ` of a finite commutative group `G` has `2 ^ #Δ ≤ #G`, in multiplicative or additive notation (`MulDissociated`, `AddDissociated`)."

## Previous findings

The previous review (at `65875e2`) had no finding. Its small correction C01 and format note N01 concern text that is unchanged at this head and are written again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.6 (the statement the description cites): `Δ` finite dissociated, subset products in finite `F` ⇒ `2 ^ #Δ ≤ #F` | `(ℤ/2)²`, `Δ = {(1,0),(0,1)}`; `ℤ/3`, `Δ = {1}` and `{1,2}` | sums `(0,0),(1,0),(0,1),(1,1)` distinct, `4 ≤ 4`; `{1}`: sums `0,1`, `2 ≤ 3`; `{1,2}`: `1+2 = 0` = empty sum, not dissociated | true; bound attained in `(ℤ/2)²` | none |
| Description's sentence on this folder against the diff from the merge base | the folder's diff | 23 insertions, 0 deletions, one heading added (`### 5.6 The size of a dissociated set`), `Suggested.lean` and `metadata.toml` untouched | description agrees | none |
| Consumer citation: NoPatchRuleByDiagonalizationPartVI §3.1 Needs "AlmostPeriodicityAndBohrSets §5.6" | §5.6 at this head | additive finite-group form `2 ^ #Δ ≤ #G` stated in §5.6; §3.1(a) uses `2^#u ≤ #G` | supplied as cited | none |

The rows for the other statements stand as in the previous review, of `65875e2`: no statement of the folder changed.

Overlap check: read FourierAnalyticAdditiveCombinatorics, GowersUniformityNorms, CompactGroups; nothing shared. The one other open pull request that changes this roadmap merges cleanly with this one.

Source independence: changed passages only; none changed since `65875e2`, so 0 passages compared this round (the 6 passages of §5.6 were compared with 2 sources in the previous round, none shared); largest share of locators Sanders2012, as before; no layer added, removed or reordered, so contents not compared again.

Research link: §5.6 is the subset-sum count used inside Chang-type covering arguments (Chang 2002; Sanders 2013, proof of Lemma 5.2), beside the Croot–Sisask lemma (2010) and Sanders' Bogolyubov–Ruzsa bound (2012) that the roadmap's headlines state; rests on the README's References and Sanders 2013 as read in an earlier round.

Scope: mainstream mathematics — §5.6 is the counting step of Sanders, Bull. Amer. Math. Soc. 50 (2013) 93–127, proof of Lemma 5.2 (with `S = {0}`); the roadmap's headlines rest on Sanders, Anal. PDE 5 (2012) 627–655. Venues read from the arXiv journal references; no cited author matches the pull request's author.

- Filed text: none found.
- Change since `65875e2`: 0 lines in the folder (`git diff` of the folder between the two heads is empty); the diff adds no section, target or source, so the `Scope:` line is the previous report's.
- Pull request text: the title names the roadmap the pull request adds; the description lists this folder as receiving §5.6 as a new section at the end of a layer, states the bound as the README does, names 3.1 of the new roadmap as its user, and says nothing else in the folder changes. All four agree with the head. The summary block describes the new roadmap, not this folder.
- Library declarations checked at the pins: 2 names searched in the whole pinned Tau Ceti (C01), both absent.
- Cross-roadmap citations resolved: 1 (the consumer's citation of §5.6); the README cites no roadmap found nowhere.
- Automatic checks, rerun: dependency check `depcheck: 138 roadmaps, 690 edges, 0 problem(s)`, no UPWARD or CYCLE line; section check `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` gives 20 `sorry` warnings and no other message.
- Fingerprints: no unit of this folder changes fingerprint; no record is needed for it. `metadata.toml` has `core = true`.

## Filed text

Filed text: none found.

## Not verifiable

- Sanders 2013, Lemma 5.2: not reopened this round; §5.6 is unchanged since the round that read it and carries no source line.
- That the two names of C01 exist at Tau Ceti `2fd255d`: that commit was not opened.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders reported the edits to the README and `Suggested.lean` of SymbolicMethodAndCombinatorialClasses as not being a supplier addition; that folder is one of the pull request's own, the description names those edits, and it has a review of its own, so it is no change outside this folder for this review.

## Source issues

- none

## For the human reviewers

- none
