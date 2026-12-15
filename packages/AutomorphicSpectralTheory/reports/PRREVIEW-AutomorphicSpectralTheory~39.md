# Review of AutomorphicSpectralTheory (pull request #4856 at 05a3627)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `bdfdddf`, with the title and description read against this head: no finding. `README.md` and `Suggested.lean` are identical to the head the previous review read and the pins are unchanged; every sentence of the description that names this roadmap agrees with the head. No small correction; two carried format notes, neither blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The scope paragraph says who owns Bernstein's admissibility theorem without naming the roadmap

Carried; the sentence is unchanged (Scope and ownership, line 3809). "… belongs to the unitary representation theory of `p`-adic groups, which consumes §7.0b here". SmoothRepresentationsOfLocalGroupsPartII §2.6, on `main`, states the theorem; naming it there, as an owner and not as a supplier, would let a reader of §0.52 find what discharges the finite-place hypothesis.

## N02 — The Layer 1 dependencies say that §1.12 uses §1.11, which the needs line of §1.12 does not list

Carried; both lines are unchanged and are `main`'s text. "The function-field section normalization of §1.12 uses the character torus of §1.11 …" (Layer 1 dependencies, line 1413), while the *Needs:* line of §1.12 (line 1054) lists §§4.11, 4.12, 1.10a and 1.10b only. Adding §1.11 to that line would make the two agree, here or in a later revision.

## Previous findings

- none: the review of `bdfdddf` had no finding.

The other remarks of that review:

- N01, N02 — not repaired; written again above (`README.md` is unchanged since `bdfdddf`).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.26, Check for `PGL₂`: `Ξ(a_n)=q^{−n/2}(1+n(q−1)/(q+1))` (cited by the description and by two consumers) | `n=0`; `n=1`; the integral | `n=0`: 1 = `Ξ(1)`. `n=1`: `2√q/(q+1)`, the normalized Hecke eigenvalue at Satake parameters `(1,1)`. `vol·Ξ²·ℓ^{−d}` ≍ `n^{2−d}`: converges iff `d>3` | agree | none |
| §2.27, Check for compact `G(k)`: inversion is Peter–Weyl with `d(π)=dim π/vol` | trivial group with mass `c`; rescaling Haar by `c` | `π(f)=c·f(e)`, `d=1/c`, product `f(e)`. Rescaling: `π(f)` times `c`, `μ` times `c⁻¹`, as the `GL₁` Check says | agree | none |
| Description: §§1.10a and 6.24 and the contracts cite AL.0.6.1 in place of AL.3.10.1; one contract sentence cites AnalyticNumberTheoryPartI §2.3a for AL.1.5.3 | occurrences at head and on `main` | Head: `§AL.0.6.1` on lines 987, 999, 3369, 3398, 3899; AL.3.10.1 on none (`main`: 3 lines); §2.3a on line 3899. Supplier's map: AL.3.10.1 → AL.0.6.1, AL.1.5.3 → §2.3a | true | none |
| Description: new units §§0.52, 2.26, 2.27, 4.21, 4.22; PseudodifferentialOperators cited for the first time | diff against the merge base `72435ad` | 5 headings added, 0 removed, 8 layers kept; 116 insertions, 10 deletions, `README.md` only; PseudodifferentialOperators: 0 mentions on `main`, §4.21 *Needs:* and one contract row at head | true | none |
| Description: the Layer 4 dependencies are the only conflict with #3027 in this README; the two PseudodifferentialOperators rows merge on either side of the AnalyticNumberTheoryPartII row | trial merge with #3027 at `bc61eb1` | 1 conflict block, under the Layer 4 `### Dependencies` heading; rows §6.1, AnalyticNumberTheoryPartII, §§5.2, 5.3, 6.2, 7.1 in that order, all present | true | none |
| Description: #4628's "§2.1b; and §4.18" and the Laplacian clause of §§4.21–4.22 both stand in the Layer 4 dependencies; `main` is merged in | head line 2634; ancestry | Both phrases on line 2634; the commit of #4628 is an ancestor of the head; trial merge with `main` at `a423ef3`: 0 conflicts | true | none |
| Description: consumers cite §§2.26–2.27 and §6.20 | the three consumer READMEs at head | QuantitativeOrbitMethod…: §2.26 and §2.27 cited (lines 621–673, 1106, 1133, 1384); GanGrossPrasadUnitaryGroups: §2.27 on 552, 1275, 1335, 0 gap tokens; LevelOne… §4.2 *Needs:* names §6.20, no `gross-volume-rationality` | true | none |

The rows for the untouched statements stand as in the previous review, of `bdfdddf`.

No changed section cites another roadmap (the folder did not change), so there is no table of supplier citations this round.

- Change since `bdfdddf`: none in the folder; `lake-manifest.json` unchanged. Files changed elsewhere since then lie in six other roadmap folders of the pull request, each with a review of its own.
- Seeded sample: no target lies in a changed passage; no source locator was re-read this round.
- Cross-roadmap citations resolved for the description's sentences: AutomorphicLFunctionsAndLocalFactors AL.0.6.1 (heading) and its map of AL.3.10.1 and AL.1.5.3; AnalyticNumberTheoryPartI §2.3a (heading); PseudodifferentialOperators §§5.2, 5.3, 6.2, 7.1 (headings on `main`).
- Description read from the live text (64,878 characters, beyond the quoted cut): every sentence naming this roadmap (the AL.0.6.1 sentence, the unit list, the sentences on consumers, the first-citation and source notes, the paragraphs on #3027 and #4628, the shared-folder line). None contradicted. It has no summary block. "51 README files and twelve Lean files": 51 and 12 against `main`. The title's count is the pull request's as a whole and was not recounted.
- Trial merges of this README: `main` (`a423ef3`) 0 conflicts; #5417 at `0cf3975` 0 conflicts; #3027 at `bc61eb1` 1 conflict.
- Changes outside the roadmap folders of the pull request, against `main`: none.
- Dependency check: `depcheck: 27 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean`: two `sorry` warnings (lines 42 and 84), nothing else.

Overlap check: read AutomorphicSpectralTheoryPartII, AutomorphicLFunctionsAndLocalFactors and EndoscopicTransferAndUnitaryTraceComparison; nothing shared. No id this README cites is dropped or defined only by an open revision, and this pull request drops none of its ids. The two ids that two open pull requests both add (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are cited nowhere in this README; the description states both renumberings.

Source independence: changed passages only; 0 passages compared with 0 sources (no line of the folder changed); largest share Yu22, as in the previous review; no layer added, removed or reordered, so contents were not compared.

Research link: the roadmap builds Langlands' spectral decomposition (Langlands 1966; Mœglin–Waldspurger 1989), Franke's theorem (Franke 1998) and Arthur's trace formula (Arthur 1980–1988), used in Yu's count of ℓ-adic local systems (Yu 2018); §§0.52, 2.26–2.27 are the Harish-Chandra inputs of Beuzart-Plessis's local trace formula (2015). Rests on the README and [BP15].

## Not verifiable

- The description's statements about the other folders of the pull request and its counts of gaps and units (154, 106, 27, 28): each folder has a review of its own; not recounted here.
- [AC89] (Chapter I, Lemma 6.5; Chapter II, Theorems A and B), cited by §7.3: no text available; the locators stand as on `main`.

Automatic checks set aside as false positives: the citation resolver reports six Lean names as found nowhere, all in untouched text: four are declared in `Suggested.lean` inside nested namespaces and two are proposed names of ArithmeticLocallySymmetricSpaces.

## Source issues

- none

## For the human reviewers

- none
