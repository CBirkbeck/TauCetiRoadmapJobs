# Review of AutomorphicSpectralTheory (pull request #4856 at 8a7eb93)
**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `1fc8d0f`, made to read the pull request's title and description as they stand now: no finding. The folder is byte-identical to the one the previous review accepted, and every sentence of the description that names this roadmap agrees with the head. No small correction; two carried format notes, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged (Scope and ownership, line 3809). "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here". SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies, line 1413), while the *Needs:* line of §1.12 (line 1054) lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `1fc8d0f` had no finding.

The other remarks of that review:

- N01, N02 — not repaired; written again above (`README.md` is unchanged since `1fc8d0f`).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.26 Check (cited by the description's unit list and its sentence on Harish-Chandra's theory): `Ξ(a_n)=q^(−n/2)(1+n(q−1)/(q+1))` for `PGL₂`, and `∫Ξ²ℓ^(−d)<∞` exactly for `d>3` | `n=0`, `n=1`; the sum over `n` | `n=0`: `1`. `n=1`: `q^(−1/2)·2q/(q+1)=2√q/(q+1)`, the edge Hecke eigenvalue over the degree `q+1`. Sum: `(q+1)q^(n−1)·q^(−n)·(cn)²·n^(−d)≍n^(2−d)`, convergent iff `d>3` | agree | none |
| §4.21 Checks (the unit the description's PseudodifferentialOperators sentence is about): `μ_n=1+4π²n²`; `f=dist(·,ℤ)` gives `f̂(n)=−1/(π²n²)`, `n` odd | `Σμ_n^(−s)`; `N=1`, `d_X=1`; `‖∂_x k_nn‖_∞` | `Σ n^(−2s)` converges iff `s>1/2`; `2N=2≥1` holds, `Σμ^(−2)<∞`; `2π∣n∣·1/(π²n²)=2/(π∣n∣)`, sum divergent, while `Σ1/(π²n²)<∞` | agree | none |
| Description: "51 README files and fifteen Lean files"; 187 = 140 + 47; 140 = 107 + 33; 27 supplier roadmaps | three-dot diff against `main` at `c41578b`; the description's own figures and unit list | 66 files: 51 `README.md`, 15 `.lean`, in 51 folders, none outside `TauCetiRoadmap/`; `140+47=187`; `107+33=140`; the unit list has 27 lines | true | none |
| Description: AL.3.10.1 → AL.0.6.1 in §§1.10a, 6.24 and the contracts; AL.1.5.3 → AnalyticNumberTheoryPartI §2.3a in one contract sentence | word diff against the merge base; the supplier's former-numbering list | 3 replacements of AL.3.10.1 (lines 987, 3369, 3899), 1 of AL.1.5.3 (line 3899); the supplier lists both mappings and has `#### AL.0.6.1 Curve additive analysis` | true | none |
| Description: the Layer 4 dependencies are the only conflict with #3027 in this README; the two PseudodifferentialOperators rows merge on either side of the AnalyticNumberTheoryPartII row | three-way merge on the true merge base `05dde72` with #3027 at `5181fd7` (its head now) | 1 conflict block, directly under the Layer 4 `### Dependencies` heading; merged rows in the order PseudodifferentialOperators (§6.1), AnalyticNumberTheoryPartII, PseudodifferentialOperators (§5.2 …) | true | none |

The rows for the untouched statements stand as in the previous review, of `1fc8d0f`.

No changed section cites another roadmap (the folder did not change), so there is no table of supplier citations this round.

- Change since `1fc8d0f`: none in the folder. Against `main` the folder's diff is `README.md` alone, 116 insertions and 10 deletions, 5 headings added (§§0.52, 2.26, 2.27, 4.21, 4.22), 0 removed, 8 layers kept, no Lean declaration touched.
- Description read from the live text (66,040 characters, at head `8a7eb93`), beyond the cut of the quoted copy as well: every sentence naming this roadmap (the AL.0.6.1 sentence, the unit list, the sentences on the consumers QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups, GanGrossPrasadUnitaryGroups and LevelOneAutomorphicFormsForClassicalGroups, the note on targets resting on a cited source, the first-citation note, the paragraphs on #3027 and #4628, the shared-folder line). None contradicted.
- Cross-roadmap citations of the five added units resolved again at this head: PseudodifferentialOperators §§5.2, 5.3, 6.2, 7.1 and NoncommutativeGeometry N1 on `main`; ReductiveGroupsPartII RG2.4.4, SmoothRepresentationsOfLocalGroups SR.3.3 and AutomorphicFormsOnReductiveGroups §§0.3, 2.2, 2.4, 2.24 at this head; all are headings there. `main` has no citation of PseudodifferentialOperators in this README (0 occurrences against 4), as the first-citation note says.
- Consumers: the three consumer READMEs at this head cite §§0.52, 2.26, 2.27, 4.21, 4.22 and 6.20 as the description says, and each is a heading of this README.
- Trial merge of this head with `main` at `c41578b`: no conflict. #5417 changes only `metadata.toml` in this folder.
- Seeded sample: no target lies in a changed passage; no source locator was re-read this round.
- Dependency check: `depcheck: 42 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids. The ids that two open pull requests both add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7; IgusaVarietiesAndTorsionConcentrationPartII §§9.7, 11.10, 11.11) are cited nowhere in this README: the second to merge renumbers its addition and its citations.

Source independence: changed passages only; 0 passages compared with 0 sources (the folder did not change); largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

Scope: mainstream mathematics — headline targets are stated in Mœglin–Waldspurger (Ann. Sci. ÉNS 22, 1989), Franke (Ann. Sci. ÉNS 31, 1998) and Arthur (Compositio Math. 40, 1980; Clay Math. Proc. 4, 2005); venues read on the cached texts' title pages; no cited work is the pull request author's.

## Not verifiable

- The title's count of 187 gaps, the count of 106 new units and the description's statements about the other folders of the pull request: each folder has a review of its own; only the sums and the file counts were checked here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
