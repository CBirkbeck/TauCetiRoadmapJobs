# Review of AccessibleLimits (pull request #7683 at 258dcda)
Folder: `TauCetiRoadmap/ModelCategoryTheory/AccessibleLimits/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `39f634f`, so this round read the pull request's title and description against this head. Accepted: every sentence of the description was checked against the files at this head and holds, and the one change it makes to this folder (the sentence in "Downstream consumers" naming AlgebraicWeakFactorizationSystems) is stated in it and still agrees, section by section, with that roadmap's citations. No finding, no small correction and no format note; nothing is left for a human to decide beyond the recorded decision on the Layer 5 transfer, which the head follows.

## Previous findings

The previous review, of `39f634f`, accepted the folder with no finding, small correction or format note, so there is nothing to repair.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Consumers sentence: AlgebraicWeakFactorizationSystems uses §3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.2–§7.1.4 | every `AccessibleLimits §…` citation of that README at this head (19 lines) and its supplier-contract list | cited set = {3.2.2, 5.1.2, 5.1.3, 6.1.1, 7.1.2, 7.1.3, 7.1.4}; sentence set = the same seven; contract list = the same seven | true, complete | none |
| Consumers sentence: Part WeakFactorizationSystems uses §3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.1, §7.1.2, §7.1.3 | citation counts in that README at this head, after the removal of its Layer 5 | 3.2.2×3, 5.1.2×2, 5.1.3×1, 6.1.1×5, 7.1.1×2, 7.1.2×5, 7.1.3×4; its contract list names the same seven; none drops to 0 | still exact | none |
| Description: "the consumer list of AccessibleLimits follow[s]" | the folder's diff against the merge base | 2 insertions, 1 deletion, all in "Downstream consumers"; 0 headings, 0 Lean declarations, 0 layers changed | true | none |
| Description: the nine section numbers given for AlgebraicWeakFactorizationSystems | the labelled units of its README at this head | 2.1.2 AWFS; 2.1.3 underlying system; 2.1.4 accessible; 3.1.2 double categories; 3.2.2 Beck; 6.2.3 Garner; 7.2.3 liftings; 7.4.1, 7.4.2 comparison and cloven variants | each matches | none |
| Description: its `Suggested.lean` states the three declarations, with §3.1.1 and §3.2.1 of WeakFactorizationSystems restated in its own namespace | declarations of that file at this head | `AlgebraicWFS`, `AlgebraicWFS.IsAccessible`, `isAccessibleWFS_iff_exists_algebraicWFS`; restated: `lFun`, `rFun`, `copoint`, `point` (§3.1.1), `IsAccessibleWFS` (§3.2.1); header imports Mathlib only | true | none |
| Description: "depends on WeakFactorizationSystems Layers 3 and 4 only"; metadata gains `core = true` | every `WeakFactorizationSystems §…` citation of the AWFS README; its `metadata.toml` | cited: §3.1.1, §3.1.2, §3.2.1, §3.3.1, §3.3.2, §4.2.3; no Layer 1, 2 or 5 id; `core = true` present | true | none |
| Description: WeakFactorizationSystems loses Layer 5 and lists the new consumer; the family README follows | its README headings and consumers paragraph; the family index diff | layers 1–4 only; consumers paragraph names AlgebraicWeakFactorizationSystems with §3.1.1–§4.2.3; family index entry 2 loses its AWFS clause (2 lines to 1) | true | none |
| Description: the source note of §7.2.2 separates Bourke–Garner's projective and injective constructions | AWFS README §7.2.2 at this head | note: projective statements over cocomplete bases, injective construction already assuming local presentability | true | none |

The rows of the previous review for untouched statements stand as in that review, of `39f634f`.

- Filed text: none found.
- Source locators: none added or changed since `39f634f`; the seeded sample (§§1.1, 1.2, 2.1, 3.1, 3.2, 4.1, 5.1, 5.2, 6.1, 6.2, 7.1) falls in no changed passage, so no source was reopened.
- Library declarations opened at the pin: none; no statement and no Lean declaration of the folder changed.
- Cross-roadmap citations resolved: the 7 section ids AlgebraicWeakFactorizationSystems cites and the 7 Part WeakFactorizationSystems cites are each a bold-labelled unit of this README at this head (§3.2.2, §5.1.2, §5.1.3, §6.1.1, §7.1.1–§7.1.4). No changed section has a `*Needs:*` line, so the supplier-citation table has no row.
- Record against the merge base: 7 layers at the base, 7 at the head; no heading or item removed, retitled or added.
- Dependency check: `depcheck: 99 roadmaps, 419 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against f240b5a782cc (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed. Elaboration of `Suggested.lean` at the pins: 19 `declaration uses sorry` warnings, nothing else. Changes outside the folder: only the two other roadmap folders, the family index and the fingerprint-change record, all the pull request's own. The family's `metadata.toml` has `core = true`.
- The pull request's text: the title and all four paragraphs of the description were read against this head (rows above); no sentence is contradicted, and the folder's one change is stated. The description has no generated summary block.

Overlap check: read AlgebraicWeakFactorizationSystems, WeakFactorizationSystems and the ModelCategoryTheory family index (all at this head); nothing shared: the folder gains no object, and AlgebraicWeakFactorizationSystems cites this roadmap's sections without restating them.

Source independence: changed passages only: 0 passages changed in the folder since `39f634f`, so 0 passages compared with 0 sources; none shared; largest share Pos, 20 of 31 locators, as the earlier reviews counted; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The ranked limit theorems are Positselski (2023), refining the Makkai–Paré limit theorem (1989); §3.2, Layer 5 and §7.1 feed Garner–Kędziorek–Riehl (2020) on accessible model structures and, through the consumer this change records, Bourke–Garner's algebraic weak factorisation systems (2016). Rests on the README's references and the consumer's README.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes without more. Headline sources as the README gives them: Adámek–Rosický (Cambridge University Press, 1994), Makkai–Paré (American Mathematical Society, 1989), Positselski (arXiv 2310.16773); venues not reopened this round.

## Not verifiable

- Adámek–Rosický and Makkai–Paré: no legal copy was read, as in the earlier reviews; nothing changed cites them.
- Ownership against the board's packages was not checked beyond the open pull requests listed for this review.

## Source issues

- none

## For the human reviewers

- The decision that AlgebraicWeakFactorizationSystems takes over Layer 5 of WeakFactorizationSystems was applied: in this folder the head does only what follows from it, one added sentence in "Downstream consumers" (README line 471).
