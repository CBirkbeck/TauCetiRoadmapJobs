# Review of AbelianSurfacesModularity (pull request #4856 at ec19fa8)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `dcd4f41`, so this round checks the pull request's title and description against this head, the citations the earlier change rests on, the supplier order and the build. The title and description now agree with the head: 53 gap declarations are gone from 26 consumer READMEs, this roadmap's among them, and the note on the gap closed by a deduction describes §0.3 as it stands. Accepted; no finding, no small correction, one format note on untouched text (line-number locators), not blocking. One scope fact is left for the human reviewers.

## N01 — Untouched text: README, source parentheses throughout and the Mathlib contract, line-number locators

83 lines cite a source by a line of a text extraction (for example "BCGP25 Theorem A, §1.1, pp. 2–3, line 100"), which a reader holding the arXiv version cannot resolve, and the Mathlib contract gives library line numbers after declaration names. Dropping the line numbers and keeping the theorem, page, declaration and file fixes both.

## Previous findings

The previous report has no finding (R); its two remarks are accounted for here.

- C01 (title and description count 53 closed gaps while the head closed 54) — repaired: at this head 53 gap declarations of the merge base are gone, in 26 consumer READMEs, none added; title "Close 53 declared supplier gaps" and "Citations in 26 consumer roadmaps" agree.
- N01 (line-number locators) — not repaired: untouched text, written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.3 route: weight two is the case `k_v = l_v = 2` of ModularityAndLanglandsExtensions §3.28 | (k,l) = (2,2), (3,2) | (2,2): parameter `φ_(2;1,0)`, `2 ≡ 2` mod 2, `2 ≥ 2 ≥ 2` holds; (3,2): parity fails, outside §3.28 | true | none |
| §0.3 route: transfer `Π⊗|det|⁻¹` of `π⊗|ν|⁻¹` has trivial central character | central character `|·|²`, `ν(z) = z²` on the centre | `|z|²·|z²|⁻¹ = 1`; §3.9 at this head gives the cuspidal transfer with parameters matched at every place | true | none |
| §0.3 route: nongeneral type ⇒ `ρ_(π,p)` reducible, by ArithmeticGaloisRepresentations §5.3 | 4-dimensional `ρ_(π,p)` semisimple; reducible system of §3.28 | equal Frobenius polynomials on a density-one set, dense in `G_ℚ`; §5.3 gives equal semisimplifications; reducible against absolutely irreducible `ρ_(A,p)` | true | none |
| Description, "A gap closed by a deduction", against the head | README searched for the slug and for "forward singular" | 0 occurrences; 13 gap contracts remain, each once; Needs line of §0.3 names §§3.9, 3.26, 3.28 and §5.3 | description agrees with the head | none |

The rows for statements this round does not touch stand as in the previous review, of `dcd4f41`. The seeded sample falls in no changed passage (there is none), so it was not re-read.

- Change since the previous review: 0 lines in the folder. Against the merge base `6efc72c`: 14 lines of the README (6 insertions, 8 deletions), no heading or layer removed, retitled or added, no Lean declaration changed.
- Pull request text checked against the head: title count (53 declarations gone, computed per README from the gap tokens at the merge base and at this head); "26 consumer roadmaps" (26 READMEs lose a token); "README files only (37)" (37 files, all `README.md` of roadmap folders); the three closures by sections of `main` the opening names plus this roadmap's make the stated 4; the note on this roadmap's gap, clause by clause. The split "49 of the new units" was not recounted unit by unit: it concerns the other folders. The description is cut in the quoted copy; what follows the cut was not checked.
- Cross-roadmap citations resolved at this head: ModularityAndLanglandsExtensions §§3.9, 3.26, 3.28; ArithmeticGaloisRepresentations §5.3; GSp4NonregularModularityLifting §§2.5–2.6. All three READMEs are identical on `main` and at this head; merge-order positions 270, 63 and 309 against 437 for this roadmap, and EndoscopicTransferAndUnitaryTraceComparison (161) precedes ModularityAndLanglandsExtensions, as the description says.
- Source locators checked against the text this round: none (no changed passage). Library declarations opened at the pin: none (`Suggested.lean` has no declaration).
- Supplier order: `depcheck: 36 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. Against `main` the revision adds no supplier roadmap and drops none.
- Automatic checks: all pass for this folder; the only note is the bare `import Mathlib`, which is form and not raised.
- Elaboration of `Suggested.lean`: exit 0, no output; no declarations and no `set_option`, so no signature comparison and no one-tactic probe applies. Its module docstring names each headline as not statable.
- Overlaps: the three other open pull requests that conflict with this one do so in other folders, not in this README; no id this README cites is dropped by an open pull request, and this pull request drops none of this roadmap's ids.

Overlap check: read OrdinaryAutomorphicFormsAndModularityLiftingPartII, GSp4NonregularModularityLifting and ModularityAndLanglandsExtensionsPartII (the third list is empty); nothing shared. The exclusion of nongeneral types is owned by ModularityAndLanglandsExtensions §§3.26 and 3.28 and is cited, not planned here.

Source independence: changed passages only; the folder has no changed passage since `dcd4f41`, so 0 passages were compared this round (previous result: 3 passages against BCGP21 and BCGP25, none shared). Largest share: BCGP25, 171 of 202 source-key mentions. No layer added, removed or reordered, so the contents were not compared again (previous result: independent).

Research link: Layer 6 states Theorems A and B and Theorems 9.5.1–9.5.5 of Boxer–Calegari–Gee–Pilloni (2025), Layer 7 their Theorem 10.2.1 with the Galois types of Fité–Kedlaya–Rotger–Sutherland (2012), and Layer 9 their Theorem 10.3.9; the roadmap builds on their 2021 potential modularity paper. This rests on the README and the sources read.

## Not verifiable

- KIS99, THORNE17 and FC90: settled as uncertified, no text. None lies in a changed or affected passage.

Automatic checks set aside as false positives: run by hand on the whole pull request, the check for changes outside the folder lists the 36 other roadmap READMEs this pull request itself changes; they are the pull request's own folders, each with its own review, and the diff contains no file outside those folders.

## Source issues

- **Misprint** in BCGP25 at §1.8.22, p. 15: the source says the Galois representations of a non-general-type π are reducible for regular algebraic π; it should be for weights `k_v ≥ l_v ≥ 2`, which the cited BCGP21 Lemma 2.9.1 covers and the paper's weight-two use needs; affects nothing.

## For the human reviewers

- Scope: BCGP25, the source with 171 of 202 source-key mentions, is cited as arXiv v1 (2025), a preprint; the README's References give no journal publication for it.
