# Review of EllipticCurveModularityPartIIGL2TypeAbelianVarieties (pull request #4629 at a634f00)

**Verdict:** accepted

**Summary.** An incremental re-review of 5 changed lines since `279a23c`. Four of them are two sentences of §4.5 of the README, where “The level is the conductor” is now cited as EllipticCurveModularity §R29.4.3 instead of the layer R29.4; that section was opened at this head and proves what §4.5 uses (every attached newform has level `N_E`). The fifth line, `core = true` in `metadata.toml`, arrived by merging `main` and is right for a number-theory roadmap. No statement, layer or `Suggested.lean` declaration changes. Accepted, with no small correction and one format note on text the pull request does not touch; nothing is left for the human reviewers.

## N01 — Untouched text: `README.md`, `## Scope and ownership`, line 1473, says the imports are at the layers “specified below”

The sentence ends “imported at the layers specified below”, but `## Scope and ownership` stands after Layers 1–6: “above”. The pull request does not change this passage; it is for a separate pull request.

## Previous findings

The previous review had no finding (no R-numbered remark) and no small correction. Its one format note:

- N01 — not repaired: line 1473 still ends “imported at the layers specified below”. The passage is not the pull request's own text; it is N01 above, for a separate pull request.

**Automatic checks.** All passed at this head. The check of the direction of supply (a roadmap may cite only roadmaps on `main` or earlier in the merge order), run again for this review, reports 152 roadmaps, 799 edges and 0 problems, with no UPWARD or CYCLE line. `Suggested.lean` elaborates with `declaration uses sorry` three times and nothing else. Against `main`, the pull request changes in this folder only the README (8 insertions, 8 deletions, all citation ids), and outside the roadmap folders it lists as its own only its fingerprint-change record.

**The pull request's text.** The title and description were read against this head. The description has no entry for this folder; its general sentence (“Citations elsewhere of a single section's title or object name that section”) describes the folder's whole change, the eight citation lines, including the two of this round. Nothing in it is contradicted here.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.5 statement and step 2 (level of the dimension-one newform), citing EllipticCurveModularity §R29.4.3 | 11a1; 37a1 against level 11; the old form at level 22 | 11a1: `N_E = 11`, level 11, `a₃ = −1`. 37a1: `a₃ = −3`, conductor 37 ≠ 11, so no level-11 newform is attached. Level 22 old form excluded by primitivity | §R29.4.3 proves `M = N_E` for every attached newform, prime by prime, from §§R29.4.1–R29.4.2: exactly the level statement §4.5 uses | none |
| §4.5, second paragraph (layer citation R29.4 for the conductor identification, unchanged) | `y² = x³ − x` | conductor 32, bad-prime product 2: additive at 2, so the squarefree product is the conductor only for semistable curves, as the paragraph says | the layer citation still resolves (Layer R29.4, with §R29.4.2 the conductor and its semistable comparison) | none |

The rows of the previous reviews for untouched statements (the headlines `ribetTheorem21`, `totallyRealOrCm`, `ribetTheorem61`, §1.4, §3.4, §4.3 step 1, the supplier table) stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §4.5 (statement, step 2) | EllipticCurveModularity §R29.4.3 | yes, at this head (heading “R29.4.3 The level is the conductor”) | yes: every attached newform has `M = N_E`; its Needs are §§R29.4.1–R29.4.2, AutomorphicGaloisRepresentations §6.4, ArithmeticGaloisRepresentations §§6.1–6.3 | the changed citation |
| §4.5 (statement, step 2) | EllipticCurveModularity §R29.3.5 | yes | yes, as in the previous review | unchanged |
| §4.5 (*Needs:*) | EllipticCurveModularity R29.3–R29.6 | yes: Layers R29.3, R29.4, R29.5, R29.6 stand at this head | yes; the range covers §R29.3.5 and §R29.4.3 | unchanged |
| §4.5 (*Needs:*) | EllipticCurves Layers 3–4 and 4.5a | yes | yes, as in the previous review | unchanged |

- Source locators checked against the text: none; no changed line carries a source locator, and no target of the seeded sample lies in §4.5.
- Library declarations opened: none; `Suggested.lean` is unchanged (0 declarations added, removed or restated).
- Cross-roadmap citations resolved: the 2 changed citations (one section, §R29.4.3) and the other citations of §4.5; the search for citations found nowhere lists none.
- Merge base against head: 0 headings removed, added or retitled; no layer id changed; the folder's change against `main` is 8 citation lines of the README.
- `metadata.toml`: `topic = "math.NT"`, `core = true`; the same as on `main`.
- Automatic checks: all passed; direction of supply 152 roadmaps, 799 edges, 0 problems. Elaboration: three `declaration uses sorry` warnings (lines 77, 92, 101), nothing else.
- Downstream use: not repeated (incremental); the change alters no clause, only the id of one provider: the level of the attached newform → §R29.4.3.
- Overlap check: read EllipticCurveModularity (it hands GL₂-type modularity to this roadmap, which cites its R29 for dimension one), EllipticCurveModularityTotallyReal, ClassicalSerreModularity; nothing shared, and the change adds no object. The other open pull request that changes this README merges cleanly with this one. The ids that two open pull requests add to one supplier are additions to other folders of this pull request, not to this one.
- Filed text: none found.

Source independence: changed passages only; 2 passages compared with 0 sources (each cites a supplier section only, and no wording other than a section id changed), none shared; largest share Ribet92, 54 of 84 locators; no layer added, removed or reordered, so the contents were not compared.

Research link: the headline targets are Ribet's 1992 theorems on GL₂-type abelian varieties and ℚ-curves, unconditional by Khare–Wintenberger 2009; Freitas–Le Hung–Siksek 2015 and Caraiani–Newton 2023 use modularity of ℚ-curves over quadratic fields. Rests on the README's statement of purpose and its sources Ribet92, KW-I, FLHS15, CN23.

Scope: mainstream mathematics — number theory. Ribet, Progress in Mathematics 224 (Birkhäuser, 2004), 241–261; Khare–Wintenberger, Inventiones mathematicae 178 (2009), 485–504; Freitas–Le Hung–Siksek, Inventiones 201 (2015), 159–206 (Crossref records of the three DOIs); Carayol, Ann. Sci. ENS (4) 19 (1986), 409–468 (Numdam page). No cited author matches the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The check of the needs of sections did not finish within its time limit when run again for this review, so its output is not reproduced; the worker's own run of it at this head passed.
- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked.
- The Springer pages of the three DOIs returned an error; the venues of Ribet92, KW-I and FLHS15 were read from their Crossref records instead. CN23 is an arXiv preprint and carries no headline target alone.

## Source issues

- none

## For the human reviewers

- none
