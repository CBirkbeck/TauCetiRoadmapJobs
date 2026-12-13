# Review of LocallyAnalyticDistributions (pull request #5289 at b9c2d6d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `82c8fb4`, so this round reads the pull request's title and description, which did change, against this head. Everything they say about this folder agrees with it, and the quotation the previous review corrected is repaired. No finding; accepted, with no small correction and one format note (carried over), which does not block. Nothing is left for a human to decide.

## N01 — *Barrelled spaces* and *Banach–Steinhaus for barrelled spaces* could carry the standard locator beside "derived"

Both units still give a source sentence of the form "Source: derived from …" only (README lines 201 and 221). The definition, the theorem and the Baire and inductive-limit examples are in Schneider's notes, §6 (the definition before Proposition 6.15, Proposition 6.15 and the Examples after Corollary 6.16, pp. 39–40), which §0.0 already cites; the locator could be added to each source sentence.

## Previous findings

The previous review, of `82c8fb4`, had no finding (no R01); its two remarks:

- C01 — repaired: the note is now headed "A contract whose uses need a false equivalence" and reads "asks for the comparison of lattice barrelledness with Mathlib's `BarrelledSpace`, and its uses need the two to be equivalent", with no quoted "if and only if".
- N01 — not applied: "Source: derived from *Barrelled spaces*." (line 221) and the like sentence of line 201. Written again as N01 above; a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Title "52" | the description's bullets of closed declarations | 35 citations + 2 stated in consumer + 4 (AdicCoefficientsAndComparisonsPartII) + 6 (CstConjectureForDaggerVarieties) + 4 (ModpRepresentationsOfGL2OverLocalFields) + 1 (ModularityAndLanglandsExtensionsPartII) = 52 | Pass | none |
| "35 new units in 12 supplier roadmaps" | rows of the table *New units* | 11+6+3+3+2+1+2+1+1+3+1+1 = 35, in 12 rows; this folder's row: 3 | Pass | none |
| "Files changed: 24 README files" and five `Suggested.lean` | the change against the base | 29 files: 24 READMEs, 5 `Suggested.lean` (BreuilKisinModules, CstConjectureForDaggerVarieties, EnriquesSurfacesAndIntegralNonexistence, ModpRepresentationsOfGL2OverLocalFields, ProetaleCohomologyOfPAdicCurvesAndTowers), the five the sentence names | Pass | none |
| Table row for this folder: three units at the end of §0.0, consumer's tokens kept | README headings; consumer on main | units at lines 201, 221, 236, the last before `### 0.1` (line 254); consumer not changed here, carries both tokens (lines 94, 118, 157, 214, 222) | Pass | none |
| Note: K^(I), I uncountable, lattice-barrelled, Σ\|x_i\| lower semicontinuous and not continuous | p=Σ\|x_i\|; lattice L∋c_ie_i | on x+{\|y_i\|<\|x_i\| on supp x}: p≥p(x). Some N has infinitely many \|c_i\|≥1/N; N+1 of them give p≥(N+1)/N>1 inside L | Pass | none |
| Note: "its second Check shows that barrelledness of the source cannot be dropped" | f_n(x)=c^(−n)x_n on finitely supported sequences, sup norm | f_n(x)=0 beyond the support: pointwise bounded; ‖e_n‖=1, \|f_n(e_n)\|=\|c\|^(−n)→∞: not equicontinuous | Pass | none |
| Note: consumer applies Mathlib's theorem "in five places" | consumer's uses of `PolynormableSpace.banach_steinhaus` with the token | §0.2 statement (line 87) and *Needs:* (94), §0.3 (118), §0.5 (157), Layer 0 Dependencies (241): 5 | Pass | none |
| Bullet: compact-type tensor "supplied only in part" | the unit's statement (b) | right map continuous open surjection; left map "a continuous injection onto that closed kernel"; "No assertion … homeomorphism onto its image" | Pass | none |
| Note: §RD.5.40(a) of PadicDifferentialEquationsAndRigidCohomology is over a narrower class of fields | the two standing hypotheses | §RD.5.40: K spherically complete, discretely valued; §0.0 here: K complete, nontrivially valued, ultrametric. This README cites no section of that roadmap | Pass | none |
| Note: VectorBundlesAndIsocrystals cites §§0.0 and 0.2 here for the first time, not cited back | both READMEs at this head, that README on main | head: its lines 1612 and 2094 cite §§0.0, 0.2; on main 0 mentions of this roadmap; this README names VectorBundlesAndIsocrystals nowhere | Pass | none |
| "`strict-countable-derived-limits` against LocallyAnalyticDistributions" stays declared, no unit | CstConjectureForDaggerVarieties at this head; this README's change against the base | contract at its line 1034, uses at 379, 719, 733, 747; the three units added here are not about derived limits | Pass | none |

The rows for the untouched statements stand as in the previous review, of `82c8fb4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.0 *Exactness of the compact-type completed tensor* (untouched since `82c8fb4`) | AdicSpacesPartII §R0.18 (*banach-completed-tensor-field-exactness*) | yes, on main; this pull request does not change that folder | yes, as in the previous reviews | unchanged |

- Change since `82c8fb4`: none in the folder (0 lines); against the base, 56 insertions and 1 changed line in the README (three units at the end of §0.0, one sentence in the downstream consumers, one sentence appended to the AdicSpacesPartII entry of the supplier contracts); no heading, layer or Lean declaration removed, added or restated. The seeded sample falls outside any changed passage and was not re-read.
- Changes outside the folder: against the base only the 23 other roadmap folders the pull request names as its own; since `82c8fb4`, eleven files in nine of them, none of which this README cites for a changed statement.
- Description read in full as it stands on the pull request (title, bullets, tables, notes for review, merge-order list): every sentence that concerns this folder is in the table above; the merge-order list names this pull request and the open pull request that marks the core roadmaps for this folder, which merges cleanly with this head.
- Dependency check: `depcheck: 36 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: four `sorry` warnings, nothing else.
- Overlap check: read CompactOperators, PadicFunctionalAnalysis, RestrictedPowerSeries (main) and LocallyAnalyticRepresentationsOfLocalGroups (main); nothing shared beyond what the previous reviews record (lattice barrelledness, its Banach–Steinhaus and compact-type tensor exactness: owner LocallyAnalyticDistributions). No id this README cites is dropped by an open pull request, and this pull request drops none. The identifier §7.10.3 that three open pull requests add to AlgebraicModuliForArithmeticGeometry is not cited here, and the description states the renumbering.
- Source independence: changed passages only; no passage changed since `82c8fb4`, so none compared; the largest share of the locators is unchanged; no layer added, removed or reordered, contents not compared.
- Research link: the roadmap supplies the distribution and Fredholm analysis behind p-adic L-functions and eigenvarieties (Colmez; Coleman 1997; Buzzard), and its §0.0 the functional analysis of locally analytic representation theory (Schneider–Teitelbaum; Emerton 2017), which the new units serve; this rests on the README's summary, its downstream consumers and its references.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
