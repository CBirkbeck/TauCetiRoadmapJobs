# Review of VertexOperatorAlgebrasAndTensorCategories (pull request #6434 at ea6a33e)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `1b1c0e9`. The small correction and the two format notes of the previous review are repaired, and the repairs introduce nothing new: the 1.2a paragraph now names the truncation each side of the Jacobi identity uses, the phrase about an earlier name is gone, and every pointer into the fork is a full path that exists at `72b113f`. No finding, no small correction and no format note; one licence question is left for a human, as before.

## Previous findings

- C01 — repaired: "use pointwise truncation on M for the commutator side and truncation of the state products a_(ℓ+i)b in A for the iterate side. Truncation on M alone does not bound the iterate family".
- N01 — repaired: "identify its complete record with P_A(M), and specialise Φ_A to this instance"; Φ_A is defined in 1.2a ("Call its forward map Φ_A").
- N02 — repaired: `VOA.Classification.COne.ABDWeakAdmissible.iSup_homogeneousDegreeSpan_eq_top`, "in `VOA/Maintained/Modules/Classification/COne/ABDWeakAdmissibleEigenCyclic.lean`"; the 1.4 paragraphs now give every path from `VOA/Maintained/`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.2a, finite support of the commutator side | terms `a_(ℓ+m−i) b_(n+i) x` and `b_(ℓ+n−i) a_(m+i) x`, i≥0 | `b_(n+i)x=0` and `a_(m+i)x=0` for i large, by truncation on M; first factor then acts on 0 | finite, as the text says | none |
| 1.2a, finite support of the iterate side | m=−1: `b(−1,i)=(−1)^i≠0` for all i≥0; term `(a_(ℓ+i)b)_(n−1−i)x` | mode index → −∞, state varies: M-truncation gives no bound; `a_(ℓ+i)b=0` in A for i large gives 0 | finite by A's truncation only, as the text says | none |
| 1.2a, iterate side with m≥0 | m=2 | `b(2,i)=0` for i≥3: three terms, finite without any truncation | consistent with the text (A's truncation suffices in all cases) | none |
| Appendix 1.2a bullet, "specialise Φ_A to this instance" | Φ_A in 1.2a | defined as the forward map from P_A(M) to the native weak module; the fork's record is identified with P_A(M) first | reference resolves | none |
| Appendix 1.4, the excluded theorem | fork file at `72b113f` | file opens `namespace VOA.Classification.COne.ABDWeakAdmissible`; theorem takes `hC2 : C2Cofinite W`, its proof calls `weak_cyclic_spanning hC2` | name, path and "assumes C₂" all true | none |
| Appendix 1.4, the seven file paths | tree of the fork at `72b113f` | each of the nine paths the changed lines give (seven for 1.4, two for 1.2a) occurs exactly once in the tree | all exist | none |

The rows of the previous review for untouched statements stand as in that review, of `1b1c0e9`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2a and the source appendix (changed passages) | no other roadmap | — | — | the changed lines cite only the fork and the roadmap's own 1.2a and 1.4 |

- Source locators checked against the text: none due; the changed passages carry no literature locator, the README flags none as unverified, and the seeded sample targets (in 1.6, 4.3 and their provenance paragraphs) lie in untouched text.
- Fork checked at `72b113f`: the file tree (nine paths) and one file opened (`ABDWeakAdmissibleEigenCyclic.lean`).
- Library declarations opened at the pins: none new; the changed lines name no library declaration.
- Record comparison: 11 layers at the merge base, none removed, retitled or added; no heading or declaration removed; nothing changed outside the folder.
- Dependency check: `depcheck: 34 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. `Suggested.lean` elaborates with no message (exit 0); it declares nothing, so no signature comparison or one-tactic probe applied.
- Overlap check: read TensorGroupActionsAndEquivariantization, PrincipalPartsOfVectorValuedModularForms, CertifiedModularFunctionComputation; nothing shared. The other open pull request touching this folder merges cleanly with this one.
- Pull request text: read against this head; its paragraph on this revision (module truncation for the commutator, state-product truncation for the iterate, the removed name, the corrected paths and namespace) describes the change; no sentence contradicted.

Source independence: changed passages only; 3 passages compared with 1 source (the fork's file and tree above), none shared beyond declaration names and file paths; the changed passages carry no literature locator, so no largest-share source; contents not compared (no layer added, removed or reordered).

Research link: the roadmap plans Zhu's modularity of characters, the Huang–Lepowsky–Zhang logarithmic tensor category theory and Huang's rigidity and modular tensor category theorem for rational C₂-cofinite vertex operator algebras; this change serves the foundations (Layers 0–1) those theorems rest on. Rests on the README's statement of purpose and its sources Hua95, Hua95TensorIV.

## Not verifiable

- The definition bodies of `cbz` and `gBinom` in the fork: their defining file was not located (untouched text, as in the previous review).
- The description's author-side verification reports (times, axiom reports, module counts): nothing in the pull request lets a reader check them.

## Source issues

- none

## For the human reviewers

- Licence: the README's source appendix names declarations and files of `jcguu95/Lean_VOA` (Apache-2.0 per the README, lines 3193 and 3220), and the description says comparison proofs adapt that material; whether naming and adapting them fits the project's licence is yours to read.
