# Review of CertifiedModularFunctionComputation (pull request #6929 at 508fc0c)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines in this folder since `bc026de`, whose subject this round is the pull request's title and description read against the head. What the description says of this roadmap (an editorial restoration of the §4.7 source locators, no section, layer or Lean declaration removed, the §4.7 fingerprint change recorded as editorial) agrees with the head. There is no finding; one small correction asks for one ambiguous sentence of the description to be made exact. Nothing is left for a human to decide.

## C01 — The description's sentence that "the approved Certified folder" is unchanged does not say against what, and stands in a paragraph about the comparison base, against which the folder does change

A reader of the validation paragraph is told first that the checks ran "against the pinned comparison base df213dd…" and, in the next sentence, that "both metadata files, all Lean declaration bodies and the approved Certified folder are unchanged". Against that base this folder is not unchanged: its `README.md` differs in 15 lines (8 insertions, 7 deletions), all in three source sentences of §4.7 and two entries of "Sources and provenance", which is exactly what the description's opening paragraph reports. The sentence is true only of the last repair: the folder is identical at `bc026de`, the head the previous review accepted, and at `508fc0c`.

The smallest change is to say so: "…and the CertifiedModularFunctionComputation folder is unchanged since `bc026de`, the head its last review read; against the comparison base it differs only in the §4.7 source locators (15 lines of `README.md`)."

## Previous findings

The previous report (of `bc026de`) had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description: "22 editorial, 1 strengthened", "All 23 fingerprint transitions are classified" | the two record files at this head; the fingerprint check on the merge with `main` | this folder's record: 1 unit (4.7), `editorial`; the other folder's: 22 entries, 21 `editorial` + 1 `strengthened`; 21+1=22, 22+1=23; check: 23 transitions, 0 unclassified | agrees | none |
| §4.7 unit recorded `editorial` | README at `df213dd` and at head, §4.7 | diff: 3 source sentences and 2 bibliography entries; hypotheses `C_j≥0`, `ε_j>0`, `D_j≥0`, `u_j>0` and conclusions identical on both sides | editorial is right | none |
| Description: "removes no existing section, layer or Lean declaration" (this folder) | headings and declarations at `df213dd` and at head | headings removed 0, added 0; layers 4 and 4; `Suggested.lean` byte-identical, 3 declarations | agrees | none |
| Description: Manschot–Moore "Appendix A.1, (A.1)–(A.5), pp.41–42"; Whalen "Definition 1 / Appendix A Corollary 2 / Appendix B Theorem 8" | §4.7 and "Sources and provenance" at head | README: "Appendix A.1, equations (A.1)–(A.5), printed pp. 41–42"; "Definition 1 (p. 3) and Appendix A Corollary 2 (p. 13)"; "Appendix B Theorem 8 (p. 13)" | agrees | none |
| §4.7 linear Kloosterman hypothesis `|K_j(c,n)|≤C_j c^(1−ε_j)` against the trivial bound (the statement the restored locator qualifies) | `c=1,2,6` | trivial bound `φ(c)=1,1,2 ≤ c`, exponent 1, so `ε_j=0`: the hypothesis `ε_j>0` is not implied, as the README says | independent hypothesis, as written | none |
| `natural_coefficients_of_positive_geometric_denominator` (cited by the description's "all Lean declaration bodies … unchanged") | `A=1, B=X`; `B=1` (hypothesis fails) | `C=1/(1−X)`, coefficients all 1 ∈ ℕ; with `B=1`, `C·0=A` leaves `C` free (e.g. `C=−1`), so `constantCoeff B = 0` is needed | holds; hypothesis used | none |
| Description: "Main … contains `core = true` for both changed roadmaps; this PR has no metadata diff" | `metadata.toml` of both folders on `main` and in the diff | `main`: `core = true` in both; diff of the two metadata files against the merge base: empty | agrees | none |

The rows for untouched statements stand as in the previous review, of `bc026de`.

- Changed passages: none in this folder since `bc026de` (0 lines); no changed section cites another roadmap, so there is no row of supplier citations to add. ModularDataClassificationCertificates, the pull request's other folder, cites this roadmap's §§4.1–4.2 and 4.6–4.8 by ids that stand at this head.
- Seeded sample: none of the sampled targets falls in a changed passage; nothing to recheck.
- Record of the README on `main`: 4 layers at the merge base and at the head, no heading or item removed, retitled or renumbered.
- Dependency check: `depcheck: 77 roadmaps, 272 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against df213dda2089`.
- Elaboration of `Suggested.lean`: two `sorry` warnings and nothing else; 3 declarations, elaborated types as in the previous review.
- Outside the folder: nothing changes other than the pull request's other roadmap folder and its two fingerprint records.
- Pull request text: 9 sentences bearing on this roadmap read against the head; 8 agree, 1 is C01. The title names the other folder's subject only; the description's first paragraph states this folder's change. Hosted CI results and the tools the author ran are not checked here.
- Filed text: none found.

Overlap check: read PrincipalPartsOfVectorValuedModularForms, FiniteLinearConstraintCertificates, CertifiedFourierApproximation (on `main`) and the ownership paragraph on VertexOperatorAlgebrasAndTensorCategories; nothing shared in the changed passages. The other open pull request that changes this roadmap, the pin bump, merges cleanly with this head.

Source independence: changed passages only: none since `bc026de`, so no passage to compare; the 5 passages of the previous review (2 sources, none shared) stand; arrangement not compared, since the diff adds, removes and reorders no layer.

Research link: the README's sources: Hejhal's method as formulated by Berghaus–Monien–Radchenko (2022) for the collocation layers, with Magnusson–Raum (2022) as the algebraic alternative; the coefficient branches of §4.7 use the Rademacher expansions of Manschot–Moore (2007) and Whalen (2014). Rests on the README and on the two texts read.

Scope: mainstream mathematics — the change adds no section, target or source. Sources: Magnusson–Raum, Math. Comp. 92 (2023), 2861–2891 (journal page); Manschot–Moore, Commun. Number Theory Phys. 4 (2010), 103–159 (arXiv journal reference); Berghaus–Monien–Radchenko and Whalen read as arXiv preprints. No cited paper is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The description's statements about hosted CI runs and about the author's own validation tools: not read here; the worker's own checks at this head are reported above.

Automatic checks set aside as false positives: the scan for process words flags "catalogue" twice in §4.6 ("an exhaustive catalogue", "finite-catalogue theorem"); both are the ordinary mathematical word for a complete list, in text the change does not touch.

## Source issues

- none

## For the human reviewers

- none
