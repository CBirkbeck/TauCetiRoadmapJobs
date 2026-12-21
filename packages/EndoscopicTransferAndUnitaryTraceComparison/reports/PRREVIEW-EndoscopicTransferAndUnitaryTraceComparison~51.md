# Review of EndoscopicTransferAndUnitaryTraceComparison (pull request #7284 at 7ae4c71)
**Verdict:** accepted

**Summary.** Accepted: the Layer 10 dependency summary now agrees with its sections, and its GL₂ newvector label is corrected. One earlier small correction to prose citations remains; there are no blocking findings or format notes. The fingerprint comparison is unavailable because the head conflicts with the destination branch; no additional question is left for human reviewers.

## C01 — The prose still locates generic newforms in AL.2

In TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/README.md, §10.16, lines 4065 and 4071, “AutomorphicLFunctionsAndLocalFactors AL.2, **Generic finite-place newforms**” points readers to the wrong layer. The named result is §AL.3.3.5 in TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactors/README.md, line 1483; §10.16’s own needs line already cites it correctly. Replace those two prose citations with §AL.3.3.5.

The supplier entry at line 5830 still cites whole layers AL.1, AL.2 and AL.4. The description says “Replace whole-layer and multi-layer citations across `AL.0`–`AL.5` with the specific results each roadmap uses.” Qualify that sentence to say that whole-layer citations remain in this folder’s supplier prose, or narrow that entry too. This is the previous C02, unchanged and nonblocking.

## Previous findings

- R01 — repaired: the earlier repair remains: §11.6 separately names AL.4.2.5 and uses §§ for AL.3.6.1, AL.3.7.1 and AL.3.7.2; Layer 10 retains signed section lists.
- R02 — repaired: §11.6 still explicitly cites AL.3.7.2 for isobaric strong multiplicity one.
- C01 — repaired: line 4440 adds AL.3.3.1, AL.3.3.5 and AL.3.6.2, drops AL.3.6.1, and labels the last group “Godement–Jacquet standard functions and `GL₂` newvectors”.
- C02 — not repaired: §10.16 retains both AL.2 generic-newform citations, and line 5830 retains AL.1, AL.2 and AL.4. Carried as C01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Layer 10 dependency summary | AL.3 section sets in summary and needs lines | Both: {AL.3.2.3, AL.3.3.1, AL.3.3.2, AL.3.3.5, AL.3.6.2, AL.3.7.1}; symmetric difference ∅ | agree | previous C01 repaired |
| Newvector theorem cited by changed label | GL₂ generic representation, conductor c=2; levels 1,2,3 | max(0,n−c+1)=0,1,2; minimal fixed-space dimension 1 at n=2 | GL₂ newvector label fits | none |
| §10.16 generic-newform input (C01) | ramified GL₁ character of conductor 1 | At levels 0 and 1: invariant dimensions 0 and 1; AL.3.3.5 gives the same | mathematics agrees; prose id wrong | correct citation only |

The rows of untouched statements stand as in the previous review, of `c72263e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 10 Dependencies; §10.29 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.1 | yes | yes | Generic irreducible normalized-induction factors; §10.29 separately owns the nongeneric extension |
| Layer 10 Dependencies; §10.16 | AutomorphicLFunctionsAndLocalFactors §AL.3.3.5 | yes | yes | Generic minimal newform line and epsilon conductor |
| Layer 10 Dependencies; §10.27 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.2 | yes | yes | Number-field global pair functional equation |
| Layer 10 Dependencies; §10.16 | AutomorphicLFunctionsAndLocalFactors §AL.2.2.4 | yes | yes | Casselman’s GL₂ dimension theorem, now labelled accurately |

- Source locators checked: 0; no locator or source changes, and none of the fifteen seeded targets lies in the changed passage. The change is one replaced Dependencies line, counted as two changed lines.
- Supplier statements opened: four, at main and this head; AL.3.3.1, AL.3.3.5 and AL.3.6.2 are identical; AL.2.2.4 has the same statement with a narrowed needs citation at head. All four uses are covered on main.
- Library declarations opened: 0; no changed library citation, Lean declaration or signature. No one-tactic probe or binder check applies to the declaration-free Suggested.lean.
- Automatic checks: the worker reports every check passed, including the targeted build and supplier-gap check. Independent dependency check: `depcheck: 66 roadmaps, 259 edges, 0 problem(s)`. Independent section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on TauCetiRoadmap/EndoscopicTransferAndUnitaryTraceComparison/Suggested.lean exited 0 without output.
- Scope of edits: no section, target, source or Lean change; all changed files outside this folder belong to the explicitly listed PR folders or fingerprint record. Metadata retains `core = true`; the worktree remains unmodified.
- Filed text: none found.

Overlap check: the prior scope readings of IgusaVarietiesAndTorsionConcentration, IgusaVarietiesAndTorsionConcentrationPartII and AutomorphicGaloisRepresentationsPartII stand; this change adds no owned object or dropped id. The description retains the order before #3027 and #4629.

Source independence: changed passages only; one replaced citation line compared with four supplier sections, no source prose or reused material added. No layer was added, removed or reordered, so the prior arrangement assessment stands; no source-locator share changes.

Research link: the roadmap states the fundamental lemma by Ngô's method (Ngô 2010; Laumon–Ngô 2008), smooth transfer (Waldspurger 2006), stable trace formulas for unitary groups and Igusa varieties (Shin 2010, 2011) and unitary packets (Kaletha–Mínguez–Shin–White 2014); from the README's summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's reference list gives them, not opened again here: Ngô, Publ. Math. IHÉS 111 (2010); Laumon–Ngô, Ann. of Math. 168 (2008); Shin, Ann. of Math. 173 (2011); Arthur–Clozel, Princeton University Press 1989.

## Not verifiable

- The fingerprint report could not be made because the head conflicts with the branch it merges into; no fingerprint kinds are inferred from the record.
- The conflict with #3027 was not independently retested by a trial merge; the description states the merge order.

## Source issues

- none

## For the human reviewers

- none
