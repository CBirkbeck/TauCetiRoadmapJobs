# Review of LocallyAnalyticDistributions (pull request #5289 at 39804a1)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `b9c2d6d`, so this round reads the pull request's title and description, which did change (the title now counts 55 closed declarations), against this head. The count, the table of new units, the list of files changed and every sentence that concerns this folder agree with the head. No finding; accepted, with no small correction and one format note (carried over), which does not block. Nothing is left for a human to decide.

## N01 — *Barrelled spaces* and *Banach–Steinhaus for barrelled spaces* could carry the standard locator beside "derived"

Both units still give a source sentence of the form "Source: derived from …" only (README lines 203 and 221). As the review of `82c8fb4` read them, the definition, the theorem and the Baire and inductive-limit examples are in Schneider's notes, §6 (the definition before Proposition 6.15, Proposition 6.15 and the Examples after Corollary 6.16, pp. 39–40), which §0.0 already cites; the locator could be added to each source sentence.

## Previous findings

The previous review, of `b9c2d6d`, had no finding (no R01) and no small correction; its one remark:

- N01 — not applied: "Source: derived from the lattice and seminorm descriptions of §0.0 …" (line 203) and "Source: derived from *Barrelled spaces*." (line 221). Written again as N01 above; a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Title "Close 55 declared supplier gaps" | the description's bullets of closed declarations | 35 citations + 2 (Enriques) + 4 (AdicCoefficients PartII) + 6 (Cst) + 4 (Modp) + 1 (Modularity PartII) + 2 (PadicDiffEq PartII) + 1 (AutomorphicCongruences) = 55 | Pass | none |
| "35 gap declarations become ordinary citations: 26 … and 9" | the parenthesis listing the nine | 3 (AdicCoefficients) + 1 (LocalGaloisDeformationRingsPartII) + 2 (Enriques) + 1 (SmallRamification) + 2 (PotentialAutomorphy) = 9; 26 + 9 = 35 | Pass | none |
| "35 new units in 12 supplier roadmaps" | rows of the table *New units* | 11+6+3+3+2+1+2+1+1+3+1+1 = 35, in 12 rows; this folder's row: 3 | Pass | none |
| "Files changed: 24 README files" and the `Suggested.lean` files named | the change against the merge base `66d1f26` | 30 files: 24 READMEs, 6 `Suggested.lean` (the five of the sentence and AutomorphicCongruences, named in the sentence after it); nothing outside the 24 folders | Pass | none |
| Table row for this folder: three units at the end of §0.0, consumer's tokens kept | README diff against the base; consumer at this head | 56 insertions, 1 changed line; three bold units, all before `### 0.1` (line 254); consumer unchanged here, both tokens at its lines 94, 118, 157, 214, 222, 241 | Pass | none |
| Bullet: compact-type tensor "supplied only in part" | the unit's API line | "right map is a strict surjection and … left map is a continuous injection onto the closed kernel"; no homeomorphism onto the image claimed | Pass | none |
| *Banach–Steinhaus for barrelled spaces*, second Check (cited by the description's bullet on the two kept tokens) | f_n(x)=c^(−n)x_n on finitely supported sequences, sup norm | f_n(x)=0 for n beyond the support: pointwise bounded; ‖e_n‖=1, \|f_n(e_n)\|=\|c\|^(−n)→∞: not equicontinuous | Pass | none |

The rows for the untouched statements stand as in the previous review, of `b9c2d6d`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.0 *Exactness of the compact-type completed tensor* (untouched since `b9c2d6d`) | AdicSpacesPartII §R0.18 (*banach-completed-tensor-field-exactness*) | yes, at this head (`### R0.18 supporting results`, target at its line 7022); the merge of main since `b9c2d6d` changed no line of that README that mentions the tensor | yes, as in the previous reviews | unchanged |

- Change since `b9c2d6d`: none in the folder (0 lines); against the base, 56 insertions and 1 changed line in the README; no heading, layer or Lean declaration removed, added or restated. The seeded sample falls outside any changed passage and was not re-read.
- Changes outside the folder: against the base only the 23 other roadmap folders the pull request names as its own.
- Description: read as quoted, to the point where the quotation is cut (inside the table of declarations that are not closed); what follows the cut was not read this round. This README carries no `gap:` token (0 occurrences).
- Cross-roadmap citations resolved: 1 (the row above); VectorBundlesAndIsocrystals cites §0.0 here (its lines 1612, 2094) and is not cited back.
- Dependency check: `depcheck: 29 roadmaps, 124 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else.
- Overlap check: read CompactOperators, PadicFunctionalAnalysis, RestrictedPowerSeries (main) and LocallyAnalyticRepresentationsOfLocalGroups (main); nothing shared beyond what the previous reviews record (lattice barrelledness, its Banach–Steinhaus and compact-type tensor exactness: owner LocallyAnalyticDistributions). No id this README cites is dropped by an open pull request, and this pull request drops none; the open pull request that marks the core roadmaps merges cleanly with this head. The identifier §7.10.3 that three open pull requests add to AlgebraicModuliForArithmeticGeometry is not cited here: the second to merge renumbers its addition and its citations.
- Source independence: changed passages only; no passage changed since `b9c2d6d`, so none compared; the largest share of the locators is unchanged; no layer added, removed or reordered, contents not compared.
- Research link: the roadmap supplies the distribution and Fredholm analysis behind p-adic L-functions and eigenvarieties (Colmez; Coleman 1997; Buzzard), and its §0.0 the functional analysis of locally analytic representation theory (Schneider–Teitelbaum; Emerton 2017), which the new units serve; this rests on the README's summary, its downstream consumers and its references.

## Not verifiable

- The part of the description after the cut of the quotation: not read this round.

## Source issues

- none

## For the human reviewers

- none
