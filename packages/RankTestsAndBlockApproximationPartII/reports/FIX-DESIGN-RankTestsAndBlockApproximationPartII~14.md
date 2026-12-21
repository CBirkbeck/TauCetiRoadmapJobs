# FIX-DESIGN-RankTestsAndBlockApproximationPartII~14

This round answers the review `REV-DESIGN-RankTestsAndBlockApproximationPartII~13`, a review of `a0b3334`. The review has:
- one finding, F01 (P2), re-raised from round 13, where it was disputed;
- one small correction, C01;
- no format notes.

Some of its text is not a finding, and nothing was changed for it:
- the "possibly out of scope" warning on the finite-field extraction headline of §§5.3 and 6.4;
- the two items under "For the human reviewers": that scope question, and the staging conflict behind F01.

Files changed:
- `packages/RankTestsAndBlockApproximationPartII/design/README.md`: the first paragraph of the Summary (C01);
- `packages/RankTestsAndBlockApproximationPartII/design/plan.json`: the opening clause of `summary` (C01).

`sources.toml` is unchanged.

## F01 (P2) — not actionable in this package: the repair it asks for is writing additions.json and the two units under additions/, which the worker refuses from a design repair (only design/README.md, design/plan.json and sources.toml may change); whether this design is accepted with its two planned additions or a design repair may write them is a maintainer's decision

**No edit.** The finding's facts are right, and I rechecked them at content main `c1c913c`:
- DeformationAndDerivedPatchingAlgebra Layer 7 still has §7.10 (README line 1566) as its last unit, before its Examples, its Dependencies and Layer 8 (line 1597);
- ZeroDimensionalIdeals Layer 2 still has §2.4 (line 285) as its last unit, before its Examples (line 309) and Layer 3 (line 321);
- the package has no `additions.json` and no units.

The review raises no objection to the mathematics. It confirms both statements on its own instances (ℤ/9; e = (2, 2, 2) and (2, 3, 2)), and it says the repair must come from a maintainer: "If the repair lane cannot create the files, a maintainer must resolve that restriction; another unchanged repair cannot settle this finding."

### Why no edit of this package can settle it

- **The files the repair needs cannot be submitted from this lane.**
  - The review asks for `additions.json`, `additions/length-test-for-freeness.md` and `additions/monomial-ideals-of-truncated-polynomial-rings.md`.
  - This brief allows edits to `design/README.md`, `design/plan.json` and `sources.toml` and "Nothing else".
  - The worker enforces this. For a fix of a design, its list of allowed board files is the report, the manifest and the two design files. The supplier-addition paths are added only for jobs that write the package. Any other changed file stops the submission with "the agent changed files outside the job's deliverables".
- **The rest of the requested repair depends on those files.**
  - *Exact ids on the* Needs: *lines.* Round 13 tried `DeformationAndDerivedPatchingAlgebra §7.11` and `ZeroDimensionalIdeals §2.5` there. Against main the section check gave three blocking `UNRESOLVED … mentioned in the README, never defined` lines. Against a clone with the units applied it gave 0 findings. So the ids become correct only once the units are delivered.
  - *Removing the planned-addition prerequisites from `plan.json`.* Delivery would no longer be recorded, and nothing would be supplied in their place. At the package stage, the plan's `gaps` entries are what require an addition record for each statement.
- **The other routes have been tried, and each was refused.**
  - *State both statements here* (round 5). Review 5 refused this: both are general statements whose owners are active roadmaps on main, so the brief's rule calls for additions to those roadmaps.
  - *Withdraw them* (round 11). Review 11 refused this because the filed text carries both additions.
  - *Dispute* (rounds 4, 7, 8, 9, 10 and 13). Each time the next review re-raised the finding, and a disputed finding does not stop the loop. The board allows 30 rounds.
- **Nothing is left to another roadmap.** The brief says that a finding about a gap is answered with a supplier addition and is never marked not actionable. That rule is about statements that are left for another roadmap to supply. Here both statements are already written in full, in the form the design stage has for supplier additions:
  - `plan.json` has two `gaps` entries, each with its supplier, its layer, the id (§7.11, §2.5) and the complete unit text;
  - the README states both units, with routes and Checks, under `From TauCetiRoadmap.DeformationAndDerivedPatchingAlgebra` and `From TauCetiRoadmap.ZeroDimensionalIdeals`.

  What is missing is a package-stage file that this lane may not create. Whether to accept the design in this form, or to let a design repair write `additions/`, is a staging decision outside this package, and that is the brief's case for "not actionable". The worker's own check for gap findings answered "not actionable" (`additions.gap_left_unanswered`) returns no refusal for this report.
- **What follows.** If the next review re-raises F01 with `Re-raised: F01`, the board parks the roadmap for a human, as the review's own "For the human reviewers" item asks.

### The planned units are still ready to deliver

Rechecked this round:
- `roadmaps grep --fixed` finds "no match on main or in any open roadmap pull request" for `DeformationAndDerivedPatchingAlgebra §7.11` and for `ZeroDimensionalIdeals §2.5`.
- `roadmaps overlaps` (index of 2026-12-21T15:28:20Z):
  - no open pull request changes ZeroDimensionalIdeals;
  - for DeformationAndDerivedPatchingAlgebra the only one is #3027, whose Layer 7 also ends with §7.10.
- No board `additions.json` names either supplier.
- No board `plan.json` plans an addition to ZeroDimensionalIdeals, or to Layer 7 of DeformationAndDerivedPatchingAlgebra. The other entries for that supplier name R03.3, §§5.4–5.6, 5.8, 6.5, 1.10, §3.2, §4.6, 4.6, 6.7–6.8 and 8.6.

Round 13's scratch application of the two units cut from the plan (the worker's `additions.package_problems` returned `[]`, with no id remapped) therefore still holds: the suppliers' layer ends have not moved.

What the review asks to keep is kept:
- both general statements and their Checks, including ℤ/9 and the three-variable maximal ideal;
- the direct corner routes of 2.3, 2.4 and 2.5.

## Small corrections

**C01 (applied).** The Summary now opens with the end goal of the filed "Why it matters for the library". Old: it began with the definition of a corner. New: its first paragraph names the two theorems that DivisorClassesOnSurfacesOverFiniteFields states given named inputs:
- over a finite field, the line-bundle classes of a smooth projective scheme of dimension at most 2 span the Frobenius-fixed part of its ℓ-adic H²(1), for ℓ prime to p;
- over a global function field, Ш is finite and the Birch–Swinnerton-Dyer formula for the rank and the leading coefficient holds.

The paragraph also gives their conditional status, and says that the extraction theorem is the linear algebra of the manuscript's frames, part of its proof of one of those inputs, used in the formal library only to compress jets. The rest of the overview is unchanged.

The same clause opens `summary` in `plan.json`. The overview grows from about 560 to about 660 words. The headline list and the layer guide were left as they are (rule 4a).

## Adversarial pass on the changed text

No mathematical statement of this roadmap changed. The new sentences report another roadmap's statements, so the rows check them against what that roadmap and the filed text say, and against degenerate cases.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| divisor end goal, dimension range | dim 0: X = Spec k′, k′/k finite; dim 1: a smooth projective curve C with c geometric components | dim 0: H²(X_k̄, ℚ_ℓ(1)) = 0, span of classes 0 = 0. Dim 1: H² ≅ ℚ_ℓ^c, with Frobenius permuting the geometric components; the fixed part has dimension equal to the number of orbits, that is, of connected components of C; the class of a closed point on each connected component spans its orbit's line, unconditionally (DivisorClassesOnSurfacesOverFiniteFields A2) | consistent: the conditional content is dimension 2 (its A1) | none |
| divisor end goal, ℓ | ℓ = p | the ℓ-adic Kummer class needs ℓ invertible; the filed text and that roadmap's A1 take ℓ ≠ p | "ℓ prime to the characteristic" is required and stated | none |
| divisor end goal, Frobenius | geometric F versus arithmetic φ = F⁻¹ acting on H²(1) | the fixed subspaces of F and of F⁻¹ coincide | the sentence does not depend on the convention | none |
| BSD end goal | A = 0; A of dimension g ≥ 1 over K = F_q(B) | A = 0: Ш = 0 is finite, and L = 1 with rank 0 and leading coefficient 1 = the trivial BSD quotient. For g ≥ 1: that roadmap's B4(a), given SurfaceTate(p), with B2 (finite Ш) and B3 (Kato–Trihan) | consistent with "every abelian variety" | none |
| conditional status | the inputs as that roadmap's target lists them: (P′)_p and the joints J6–J8 | "The roadmap asserts none of the inputs… Their only proof is the manuscript's, which is machine-written and not refereed" (its target, Scope); the filed text: "End goals, stated given named inputs" | "given named inputs whose only proof is an unrefereed, machine-written manuscript" matches both | none |
| extraction link | the filed text's "Why it matters"; README Downstream consumers | filed: the theorem is the linear algebra of the manuscript's §11, part of the proof of the joint in that roadmap's §7, and its only consumer in the collection is the compression of jets. README: that roadmap treats J7 as a named input | "part of its proof of one of those inputs… only to compress jets" matches | none |

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary (first paragraph) | DivisorClassesOnSurfacesOverFiniteFields (by name, no section) | a board package at the design stage, not on main or in an open roadmap pull request; its `target.md` states A1–A4 and B1–B4 | not a supplier: it is the consumer that states the end goals, named as the filed text names it; no *Needs:* line cites it | the README's Downstream consumers already names it |
| 2.3, 2.5 (unchanged) | DeformationAndDerivedPatchingAlgebra Layer 7 (*Needs:*), §7.11 (routes, Dependencies, contracts) | Layer 7 on main ends with §7.10 (line 1566); §7.11 is the planned unit | yes, the planned unit (F01) | not touched this round |
| 2.4 (unchanged) | ZeroDimensionalIdeals Layer 2 (*Needs:*), §2.5 (route, Dependencies, contracts) | Layer 2 on main ends with §2.4 (line 285); §2.5 is the planned unit | yes, the planned unit (F01) | not touched this round |
| 3.4–6.5 (unchanged) | RankTestsAndBlockApproximation §§1.1–1.3 | yes, at the head of #7661 (read by the section check) | yes | not touched this round |

`roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere.

## Checks

**Dependency check** (`gate --candidate`):

```text
candidate: RankTestsAndBlockApproximationPartII is not in the merge order yet; checked as if placed after RankTestsAndBlockApproximation (the intake inserts it when its design is accepted)
depcheck: 66 roadmaps, 234 edges, 0 problem(s)
```

There is no UPWARD and no CYCLE line.

**Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankTestsAndBlockApproximation (#7661 at 1531293)
sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Plan.** The worker's `validate_plan` returns `[]`, and `plan.json` parses.

**Not run.**
- *Lean.* This is a design with no `Suggested.lean`, so nothing was elaborated and no `#check @name` comparison was made.
- *Sources.* Nothing was fetched, and no `needs-references.toml` was written. No new source is cited: the end goal is taken from the filed text and from the DivisorClassesOnSurfacesOverFiniteFields package.

**Ownership against open pull requests.** Checked for the two planned units, by their ids, the overlap lists and the board plans above. Nothing changed this round to reopen the earlier object searches.

## For the maintainer

- **F01 needs a decision; another repair round cannot settle it.** It is now marked not actionable, so a re-raise parks the roadmap instead of starting round 15. Either of two settlements ends it:
  - accept the design with its two planned additions, and the package stage writes the following from the plan's `detail`, under the same ids:
    - `additions/length-test-for-freeness.md` (DeformationAndDerivedPatchingAlgebra §7.11);
    - `additions/monomial-ideals-of-truncated-polynomial-rings.md` (ZeroDimensionalIdeals §2.5, with its theorem for that roadmap's `Suggested.lean`);
    - `additions.json`;
  - or allow a design repair to write `additions/` and `additions.json`, and rerun this round.
- **The rule conflict behind the loop.** The design stage plans an addition as a `gaps` entry, and the reviews treat an undelivered addition as a finding at every stage. Rounds 2–13 went round between planning, stating the units here, and withdrawing them (see the table in round 13's report).
- **The scope question** on the finite-field extraction headline of §§5.3 and 6.4 is unchanged and still for the maintainers.
- **Consequences for other roadmaps.** None. No section, heading or id of this roadmap changed, and no supplier file was touched.

## Filed text

None touched. The filed "Why it matters for the library" opens with the end goal: the two theorems of DivisorClassesOnSurfacesOverFiniteFields, stated given named inputs. The Summary now carries it in its own words (C01). It is not a numbered statement. The filed §2's two additions stay as round 12 carried them: planned sections DeformationAndDerivedPatchingAlgebra §7.11 and ZeroDimensionalIdeals §2.5.

## Beyond the filed text

Nothing added this round.

## Doubts about the filed text

None.
