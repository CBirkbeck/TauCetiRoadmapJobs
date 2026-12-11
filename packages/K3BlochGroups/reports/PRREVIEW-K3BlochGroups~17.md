# Review of K3BlochGroups (pull request #5313 at 405d8d2)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `ae7e239` (0 lines), so this round read the pull request's title and description against this head. They now agree with it: 5 gaps closed, 7 new units in 5 suppliers, 8 README files, 17 declarations left open, and the K3BlochGroups row (§5.9, for CohomologyOfGroups) is right; the previous small correction is repaired. No findings, no small corrections, no format notes; nothing is left for a human to decide.

## Previous findings

- C01 (small correction; the previous report had no finding) — repaired: the title reads "Close 5 declared supplier gaps …"; the description says "7 new units in 5 supplier roadmaps", "README files only (8)", "17 are not closed", and lists DerivedModuleAlgebra §0.26.

## Verified sound

The folder's diff since `ae7e239` is empty; against the merge base it is 23 insertions and 0 deletions in `TauCetiRoadmap/K3BlochGroups/README.md` (§5.9, one line under Downstream consumers, one under From Mathlib), with no heading, layer, item or Lean declaration removed or renumbered.

| Statement | Instances tried | Computed left side | Computed right side | Result / change |
| --- | --- | --- | --- | --- |
| §5.9 (cited by the description's table of new units), cyclic P, odd r | D₁₀, r=5; d=2,4 | abelianization ℤ/2, so H₁ 5-part 0; H₃(D₁₀,ℤ)=ℤ/10, 5-part ℤ/5 | E=N/C of order 2, d₅=4; 4∤2, 4∣4 | Agree |
| §5.9, e=1 | A₄, r=3; d=2 | N_G(C₃)=C₃, e=1; H₁(A₄,ℤ₍₃₎)=ℤ/3, order \|G\|₃=3 | d₃=2, 2∣2 | Agree; r=2 excluded (Sylow V₄ neither cyclic nor quaternion) |
| Description, "§4.22 gives it only after inverting 2 and on Fˣ-coinvariants" | §4.22 at this head, infinite field F | localDomain_sl2_k3ind: H₃(SL₂(A),ℤ[1/2])_(Aˣ) ≅ K₃^ind(A)[1/2], residue field infinite or large | description: integral surjectivity not stated | Sentence true |
| Description counts | diff of this head against `origin/main` | 7 new unit headings (0.26; 5.9; 1.11, 6.15; 5.17, 6.14; 4.5) in 5 suppliers; 8 files; 5 tokens gone from the tree | 7, 5, 8, 5; 17 rows in the table of open declarations; 5+2+17=24 | Agree |
| Description, tokens kept | tree at this head | `gap:bloch-foundations` in HabiroNumberFields; the three K3BlochGroups-directed tokens and `gap:real-chern-bockstein` in SymplecticReidemeisterTorsionModSquares | listed as not closed | Agree |
| Description, placement sentences | supplier READMEs at this head | SchemeKTheoryOperations: §5.9 then §5.17; DerivedModuleAlgebra: §0.3, §0.26, then Layer 2 with §0.4 | "§5.17 follows §5.9"; "§0.26 is the last unit of Layer 1, after §0.3" | Agree |

The rows for the untouched statements stand as in the previous review, of `ae7e239`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| (no section of this folder changed since `ae7e239`) | — | — | — | the citations of §5.9 stand as tabled in the previous review; CohomologyOfGroups §8.4 still cites §5.9 at this head |

- Source locators checked against the text: 0 (no passage changed; none of the 15 sampled targets lies in a changed passage; no locator is flagged unverified).
- Library declarations opened at the pins: 0 new (the Mathlib line for §5.9 is unchanged and was opened in the previous review).
- Cross-roadmap citations resolved at this head: CohomologyOfGroups §8.4 and its contract "From TauCetiRoadmap.K3BlochGroups" cite §5.9; `gap:least-r-period` occurs nowhere; every roadmap the description names as changed is on `main`.
- Elaboration of `TauCetiRoadmap/K3BlochGroups/Suggested.lean`: nine `sorry` warnings and nothing else. The automatic checks all passed (one note, on the bare `import Mathlib`).
- Dependency check: `depcheck: 28 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlaps: the 8 other open pull requests that change this roadmap merge cleanly with this one; no cited id dropped, none defined only by an open revision, no id added twice.
- Record: 6 layers at the merge base, 6 at the head; nothing changed outside the pull request's eight named folders.

Overlap check: read Polylogarithms, HomologicalStabilityOfGeneralLinearGroups, K2SymbolsBrauer (and CohomologyOfGroups); the only shared object is the r-period, owned by K3BlochGroups (§§5.2, 5.9) and cited by CohomologyOfGroups.

Source independence: changed passages only; 0 passages compared, as the folder has no changed passage since `ae7e239` (the previous review compared the 6 passages of §5.9 with hutchinson2013, none shared); largest share weibel; contents not compared, as no layer is added, removed or reordered.

Research link: The headline targets are Suslin's comparison of indecomposable K₃ with the Bloch group (Suslin 1991) and the Bloch–Wigner sequences over rings (Mirzaii 2008; Hutchinson 2013). §5.9 completes the finite-group period input of Hutchinson 2013 §3 (Swan's theorems). Rests on the README's summary and sources and on hutchinson2013 p. 12.

## Not verifiable

- suslin-1984, suslin-1991 and bloch are waived and mirzaii-erratum is uncertified; no changed passage cites them.
- The description's count of 24 requests in the area was checked only as the sum 5 + 2 + 17 of what it lists.

## Source issues

- none

## For the human reviewers

- none
