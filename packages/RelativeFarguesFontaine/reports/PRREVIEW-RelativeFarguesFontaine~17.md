# Review of RelativeFarguesFontaine (pull request #8323 at 0ab3aec)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `914ad03`, and a reading of the title and description against this head. The one change is in the Conventions: the sentence on the twisted polynomial `Q` now names the Q-Teichmüller lift of §0.12 instead of a "transported" lift, which repairs the previous small correction and is true as it stands (the lift is not multiplicative: `[1]_Q=−1` for `Q=(1+X)²−1` at `p=2`). The title and description agree with the head. Accepted, with no small correction and two format notes carried from the previous report, none blocking. Nothing is left for a human to decide.

## N01 — In the Check of §0.12 on `Q=X^q+π` (line 218), "second ghost" would be clearer as `w_2`

The same bullet names `w_1` by its index, and the two vectors first differ at `w_2` (at `w_1` both give `π`); "second" counted from `w_0` would point at `w_1`.

## N02 — The *Needs:* line of §0.12 (line 226) carries the same supplier-contract link twice

One `[supplier contract](#ramified-coefficient-inputs)` is enough.

## Previous findings

- The previous report (of `914ad03`) had no finding (no R01).
- C01 — repaired: Conventions, line 31, now reads "Its Q-Teichmüller lift (§0.12) need not be multiplicative."
- N01 — not repaired: line 218 still says "second ghost"; written again above as N01.
- N02 — not repaired: line 226 still has the link twice; written again above as N02.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| Conventions line 31: "Its Q-Teichmüller lift (§0.12) need not be multiplicative" | `p=2`, `E=ℚ₂`, `Q=(1+X)²−1`, `A=𝔽₂`, `a=b=1` | `Q_n(1)=2^(2^n)−1→−1`, so `[1]_Q=−1`; `[1·1]_Q=−1`, `[1]_Q·[1]_Q=1`; `−1≠1` in `ℤ₂` | true | none |
| same sentence against §0.12 for `Q(0)≠0` | `Q=X^q+π`, `A=O_E`, `a=0` | lift: `w_2=Q_2(0)=π^q+π`; transport of `(0,0,…)`: `w_2=π^q+π+π²`. The sentence no longer names the transport | consistent with §0.12 | none |
| same sentence against `Q=X^q` | `Q=X^q`, any `A` | `Q_n(a)=a^(q^n)`, the ghosts of the ordinary `[a]`, which is multiplicative: "need not", not "is never" | true as worded | none |
| pointer "(§0.12)" | heading at line 189 | `### 0.12 Q-Teichmuller lift` defines the lift named; no other passage of the README uses "transported Teichmüller lift" | resolves | none |

The rows for the untouched statements stand as in the previous review, of `914ad03`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions (changed sentence) | none outside the roadmap; §0.12 of this roadmap | yes, line 189 | yes: the lift by its ghost components `Q_n(a)` | the changed sentence adds no supplier citation |

- Changed passages: 1 (Conventions, line 31); it changes no statement of a section and no Lean declaration. None of the fifteen seeded-sample targets lies in it, and the README flags no locator as unverified.
- Source locators checked against the text: 0 new; the changed sentence carries none. §0.12's locator (Fargues–Fontaine, Proposition 1.2.7) stands as read in the previous review.
- Automatic checks at this head: all passed. My runs: dependency check "99 roadmaps, 426 edges, 0 problem(s)"; section check "0 finding(s) against e7f04467202c"; the signs check "0 problem(s)"; `lake env lean` on `TauCetiRoadmap/RelativeFarguesFontaine/Suggested.lean`: 14 `sorry` warnings, no error and no other warning.
- Fingerprints: 96 transitions, read against the record `goals/fingerprint-changes/RelativeFarguesFontaine-5b9c4747.toml`: §0.12 `strengthened` (it gains uniqueness among natural maps and a conditional law), correct; the other 95 `editorial`, correct, since the Conventions sentence is all that moves them and it asserts the same thing (non-multiplicativity) of the same lift. The check reads every entry as the record says; none unclassified.
- Pull request text: the title and description agree with the head: a correction to a roadmap on main; §0.12 and one Conventions sentence change; Needs gains §0.2; `Suggested.lean` untouched; no heading, layer or supplier added or removed; 96 fingerprints moved, one strengthened and 95 editorial. The folder's change against the merge base is 8 insertions and 4 deletions in the README, all in those two places. No remark.
- Overlap: the open pull request that divides this roadmap's large layers merges cleanly with this head; no cited id is dropped by an open pull request, and this one drops none.
- Filed text: none found.

Overlap check: read RelativeFarguesFontainePartII, VectorBundlesAndIsocrystals, FarguesFontaineDiamonds; the Q-Teichmüller lift is shared only with RelativeFarguesFontainePartII, which cites it; owner RelativeFarguesFontaine (characteristic zero), PartII §0.1 the equal-characteristic lift.

Source independence: 1 passage compared (changed passages only: the Conventions sentence) with 1 source, FF (2017) §1.2.2; none shared: the sentence has no counterpart there beyond the standard name of the lift. Contents not compared: the change adds, removes and reorders no layer.

Research link: §0.12 is the Q-Teichmüller lift of Fargues–Fontaine (Astérisque 406, 2018, Proposition 1.2.7), which gives their Lubin–Tate lift (Lemme 1.2.9, Corollaire 1.2.10) and so the period rings of the curve that the roadmap's later layers and Fargues–Scholze use; rests on the README Summary and FF §1.2.2.

Scope: mainstream mathematics — the change corrects §0.12 against Fargues–Fontaine, *Courbes et fibrés vectoriels en théorie de Hodge p-adique*, Astérisque 406 (SMF, 2018), Proposition 1.2.7. I verified the venue on the SMF publication page and read the statement in the authors' 2017 copy. A correction adds no target; the author's name matches no source author.

## Not verifiable

- The description's references to a library error report and its triage were not opened; nothing in this review rests on them.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
