# Review of ThetaKernelsForUnitaryDualPairs (pull request #7284 at 26b4db1)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/ThetaKernelsForUnitaryDualPairs/`
**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of an unchanged folder. The title and description accurately describe its citation changes against main. There are no small corrections and one carried format note; the previous source question remains unresolved, with no question for the human reviewers.

## N01 — Untouched text: README §3.46a, lines 484–485, does not name the third declaration in its range

The range from `ArchimedeanRallisFirst` to `ArchimedeanRallisFifth` hides `ArchimedeanRallisUpDownLine`, which the README names at line 1136. Naming it alongside the range would make the reference searchable. This is unchanged from main and belongs in a separate change.

## Questions for the author

- Untouched text, §3.47 (carried): does Kudla–Sweet (1997) identify the theta quotients with the indicated induction at split places? HKS96, Introduction, pp. 941 and 947, discusses a quadratic field extension. KS97 remains uncertified, so the split case could not be checked in that source.

## Previous findings

The review of `7ae4c71` had no finding (R).

- N01 — not repaired: §3.46a, lines 484–485, still gives the range from `ArchimedeanRallisFirst` to `ArchimedeanRallisFifth`; carried as N01 on untouched text.

## Verified sound

| Statement | Instances tried | Values computed (this side / other side) | Result | Change |
|---|---|---|---|---|
| §3.47 ramified determinant-character factor product, underlying the described citation narrowing | Rank 3, residue cardinality 9; ramified character; trivial-character control at s=2 | Ramified: L(3,ν)L(2,ν)L(1,ν)=1·1·1=1 / claimed 1. Control: (729/728)(81/80)(9/8)=531441/465920≠1. | Matches; ramification matters | None |

The rows for untouched statements stand as in the previous review, of `7ae4c71`.

- Incremental diff: 0 changed lines; base diff: 7 insertions and 6 deletions, no heading, layer or Lean declaration removed or added; all other PR changes lie in its named folders or its fingerprint record.
- Title and description: the first bullet covers the narrowed supplier citations; no supplier added or dropped, and no target removed. The merge-order paragraph requires the second of #3027 and #7284 to rebase and preserve both edits.
- Supplier statements reopened: AutomorphicLFunctionsAndLocalFactors §§AL.1.2.3 and AL.2.1.2–AL.2.1.4; ramified L=1 and the Laurent-polynomial conclusion remain available.
- Automatic checks: every worker check passed, including the targeted build, dependency, section and supplier-gap checks; none set aside.
- Dependency rerun: `depcheck: 169 roadmaps, 962 edges, 0 problem(s)`. Section rerun: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `Suggested.lean` exited 0 without diagnostics; the unchanged file contains 0 declarations, so there are no theorem tactics or elaborated signatures to probe.
- Source verification: 0 new target locators; HKS96 Introduction reread for the carried question. No seeded-sample target changed; no new library declaration or signature probe was required.
- Filed text: none found.

Overlap check: ThetaLiftsForDefiniteUnitaryGroups, MetaplecticAutomorphicForms and RowTowerAndRallisIdentities retain the ownership assessment read in the previous review; no changed object requires a new audit. The description addresses the #3027 overlap by requiring the second merger to rebase; no dropped supplier id is reported.

Source independence: changed passages only; 0 changed roadmap passages, 0 new source comparisons. No layer was added, removed or reordered, so the previous arrangement assessment stands; the largest-share source remains the formal proof's Lean files as recorded in that review.

Research link: Layers 5–6 state, for unitary dual pairs, Weil's convergence criterion and the Siegel–Weil and Rallis inner product formulas in the convergent range (Weil 1965; Kudla–Rallis 1988; Ichino 2007; Gan–Qiu–Takeda 2014), inputs of the formal proof of the Riemann hypothesis for Dirichlet L-functions announced by Alpöge (2026). Rests on the README's References.

Scope: mainstream mathematics — the revision adds no section, target or source (five citation lines). Field: automorphic forms. Headlines: Harris–Kudla–Sweet, J. Amer. Math. Soc. 9 (1996); Rallis, Compositio Math. 51 (1984); Mínguez, Ann. Sci. ÉNS 41 (2008); Kudla–Rallis, J. reine angew. Math. 391 (1988), read on first pages; Gan–Qiu–Takeda as arXiv:1207.4709v3. No cited author is the pull request's.

## Filed text

Filed text: none found.

## Not verifiable

- The worker's fingerprint report could not be made; the kinds in the pull request's fingerprint record were not checked.
- GJ72 remains uncertified; the induced-representation factor formula was not reread in its source.
- KS97 remains uncertified; the split-place identification in the carried question could not be verified.

## Source issues

- none

## For the human reviewers

- none
