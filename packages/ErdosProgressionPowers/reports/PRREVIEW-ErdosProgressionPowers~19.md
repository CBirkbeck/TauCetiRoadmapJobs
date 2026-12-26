# Review of ErdosProgressionPowers (pull request #4629 at e330f9b)

**Verdict:** accepted

**Summary.** An incremental re-review of the two lines changed since `ff00df2`. The one change in this folder is the citation the previous review's small correction asked for: the contract under “From TauCetiRoadmap.EllipticCurveModularity” now names §R29.4.3 for “The level is the conductor”. That section exists at this head under that title and states the identity the contract uses; no statement and no Lean declaration changes. Accepted with no finding, no small correction and no format note. Nothing is left for a human to decide.

## Previous findings

The previous review, of this folder at `ff00df2`, had no finding. Its one small correction (C01: a citation of a single section's title that still named the layer) is repaired: line 1814 of `TauCetiRoadmap/ErdosProgressionPowers/README.md` reads "§R29.4.3's “The level is the conductor” and R29.6's modularity theorem". The repair introduced no new problem: R29.6 is one undivided layer, so its layer citation is right, and the description's sentence "Citations elsewhere of a single section's title or object name that section" now holds for this contract.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances | Values on each side | Result |
| --- | --- | --- | --- |
| EllipticCurveModularity §R29.4.3, level of an attached newform equals the conductor (cited on the changed line 1814) | E = 11a1; E = 37a1, `y²+y=x³−x`, at 3 | 11a1: level 11, conductor 11. 37a1: #E(𝔽₃) = 2+2+2+1 = 7, so a₃ = 3+1−7 = −3; the level-11 newform has c₃ = −1 | agree; a level-11 form is not attached to 37a1, as the section's Check says |
| same, primitive-form hypothesis | old eigenform at level 22 with the good traces of 11a1 | level 22 against conductor 11: the identity fails for an oldform | hypothesis "newform" needed and stated in §R29.4.3 |

The rows of the previous review for untouched statements stand as in that review, of `ff00df2`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| contract “From EllipticCurveModularity” | EllipticCurveModularity §R29.4.3 | yes, at head, heading "R29.4.3 The level is the conductor" | yes: every attached newform has `M = N_E`, proved prime by prime from the Tate comparison and local compatibility | changed from R29.4 |
| contract “From EllipticCurveModularity” | EllipticCurveModularity §R29.3.5, R29.6 | yes, at head | yes, as the previous review resolved them | unchanged |

No changed line is a *Needs:* line.

- Source locators checked against the text: none new; the locator beside the changed line (BS20 §2, Theorem 3) is unchanged and stands as the previous review checked it. Seeded sample: none of its fifteen targets lies in the changed passage.
- Cross-roadmap citations resolved: 1 changed (§R29.4.3, heading and statement read at this head), 2 beside it re-read (§R29.3.5, Layer R29.6).
- Record: the folder's change against the merge base is 6 lines of the README, all citations; layer headings are those of the merge base; `Suggested.lean` and `metadata.toml` (`topic = "math.NT"`, `core = true`) are unchanged.
- Dependency check: `depcheck: 149 roadmaps, 774 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives exactly eight `declaration uses sorry` warnings (lines 141, 155, 184, 201, 209, 215, 224, 237) and no error.
- Automatic checks: all passed; their one note, the bare `import Mathlib`, is never a finding. Changes outside the pull request's own roadmap folders: only its fingerprint-change record.
- Pull request text: title and description read against this head; for this folder they say citations of a single section's title name the section, which the head now shows; the counts "91 READMEs and 15 `Suggested.lean` files" match the diff against `main`. Overlaps: one other open pull request touches this folder and merges cleanly; no cited id is dropped; this pull request drops no id of this roadmap.

Overlap check: read EllipticLegendreCharacterInterfaces, EllipticCurveModularityPartII and AnalyticNumberTheoryPartI; nothing shared. The object of the changed line has one owner: the identity of level and conductor is EllipticCurveModularity §R29.4.3.

Source independence: 1 changed passage compared with 1 source (BS20 §2, the locator beside the changed contract line), none shared (changed passages only); largest share BS20; arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 0–6 prove Bennett–Siksek (2020), Theorem 2, under explicit prime estimates, and fixed-length finiteness through Darmon–Granville (1995) and Faltings (1983); Layer 7 proves Erdős–Selfridge (1975). This rests on the README's summary and on BS20 as read.

Scope: mainstream mathematics — number theory; the change adds no section, target or source. Headlines: Bennett–Siksek, Annals of Mathematics 191 (2020), 355–392 (verified on the journal's page); Erdős–Selfridge, Illinois J. Math. 19 (1975), and Darmon–Granville, Bull. LMS 27 (1995), as the README's references give them. No cited author matches the pull request's author.

## Not verifiable

- The fingerprint changes: the fingerprint report for this head could not be made, so the kinds the pull request's record under `goals/fingerprint-changes/` gives were not checked.
- BS20 printed page numbers (pp. 358–359 beside the changed contract line): the cache holds arXiv v1, whose pages differ from the published version. Only the section, equation and theorem numbers were checked, in the previous review.

## Source issues

- none

## For the human reviewers

- none
