# Review of MatrixFunctionsAndMatrixEquations (pull request #10505 at 20fa5a7)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review at an unchanged head, whose subject is the pull request's title and description. Both describe the change correctly, and the description now states the merge order with #10191, which settles the one correction of the previous review that concerned this pull request's own text. One small correction and one format note remain, both on text this pull request did not write and neither blocking. The book locators of §§5.1–5.3 and 6.1 could not be read and are left to the human reviewers.

## C01 — Untouched text: `Suggested.lean` §§5.3 and 6.1 keep two admitted targets that the pinned library proves

An implementer who takes `sylvesterMap_integral` (line 450) or `bijective_sylvesterMap_neg_conjTranspose_iff` (line 462) as outstanding work finds nothing to do: the pinned Tau Ceti has `Matrix.sylvesterMap_integral` in `TauCeti/Analysis/Matrix/Exponential/Sylvester.lean` and `Matrix.bijective_sylvesterMap_neg_conjTranspose_iff` in `TauCeti/LinearAlgebra/Matrix/Lyapunov.lean` (over a general field `K`, of which line 462 is the complex case). This predates the pull request and is for a separate one, in the manner of §5.1 here: the README statements stay, each gains an `In Tau Ceti` line, and the two admitted redeclarations give way to `#check` lines. The proved sanity check of §6.1 stays.

## N01 — Untouched text: `Suggested.lean` line 728 pins a deprecated alias

`spectrum.pow_nnnorm_pow_one_div_tendsto_nhds_spectralRadius` is deprecated at the pin in favour of `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius`; the alias still resolves and no statement changes. For a separate cleanup.

## Previous findings

The previous report had no finding (R); its two small corrections and one format note are accounted for here.

- C01 (merge order with #10191) — repaired: the description now says “The order does not matter: whichever lands second is rebased and keeps both imports. If that is this pull request, I will do it.”
- C02 (two targets already proved at the pin) — not repaired, untouched text: carried as C01 above.
- N01 (deprecated alias) — not repaired, untouched text: carried as N01 above.

## Verified sound

The pull request's text against this head, sentence by sentence:

| Sentence of the description | What the head shows | Result |
|---|---|---|
| The pinned Tau Ceti proves all of §5.1, at the linked file and commit | The manifest pins `9843f4fa`; `Matrix.sylvesterMap`, `sylvesterMap_apply`, `spectrum_sylvesterMap`, `bijective_sylvesterMap_iff` stand in that file within the linked lines; §5.1 has exactly these three items | True |
| The statements stay; §5.1 gains an `In Tau Ceti` line | README diff against the base: 5 lines added, 0 removed, lines 500–503 | True |
| `sylvesterMap`, `spectrum_sylvesterMap`, `bijective_sylvesterMap_iff` removed from the Lean file; `#check` lines added; §§5.2, 5.3, 6.1 use the library map | 3 declarations removed; `#check` at lines 712–715; lines 442, 454, 463, 471 resolve `sylvesterMap` to `Matrix.sylvesterMap` through `open Matrix` | True |
| #10191 changes the neighbouring import; either order works after a rebase | #10191's head has `TauCeti.LinearAlgebra.Matrix.Companion.Pencil` on line 7; this head adds line 8; both imports can be kept | True |
| The build and the section and fingerprint checks pass | Elaboration exits 0; section check 0 findings; the fingerprint record classifies both changed units | True here (the linked run was not opened) |

Adversarial table (the diff since `20fa5a7` changes no statement; one statement the pull request's text cites):

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| §5.1 unique solvability, as `Matrix.bijective_sylvesterMap_iff` | 1×1: a=3, b=1, c=4; then a=b=1; then m empty | a−b=2, x=2, 3·2−2·1=4=c, spectra {3},{1} disjoint; a=b: map is 0, not injective, spectra meet at 1; empty: bijective and disjoint both true | Both sides agree in all three | None |
| §5.1 spectrum, as `Matrix.spectrum_sylvesterMap` | A=diag(1,2), B=diag(2,3) | Map acts on E_ij by λ_i−μ_j: −1,−2,0,−1; image2 gives {−2,−1,0} on both sides | Equal | None |

The rows for the untouched statements stand as in the previous review, of `20fa5a7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 | no other roadmap on its needs line (Tau Ceti `ContinuousLinearMap.sylvester` only) | declaration present in `TauCeti/Analysis/InnerProductSpace/Sylvester/Basic.lean` | Yes: X ↦ AX − XB on bounded maps | — |
| B.1 supplier contract | OperatorTheory (SpectralSubspacePerturbation) §B.1 | Yes | Yes: the map X ↦ AX − XB as `ContinuousLinearMap.sylvester` | unchanged by the pull request apart from the Lean name it resolves to |

- Source locators: 0 checked against the text this round; none added or changed since `20fa5a7`.
- Library declarations opened at the pin: 4 in `TauCeti/LinearAlgebra/Matrix/SylvesterMap.lean`, 2 for C01, `ContinuousLinearMap.sylvester`.
- Cross-roadmap citations resolved: 1 (§B.1 of SpectralSubspacePerturbation, on main).
- Dependency check: `depcheck: 157 roadmaps, 1083 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 42ec43dccaf7 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: exit 0, 43 `sorry` warnings and the one deprecation warning of N01; no `set_option`; no supplier gap reported.
- Record: no layer or item removed (0 headings removed, README lines only added); the two fingerprint changes (§5.1 and the B.1 entry) are editorial, since the library map has the same formula and both removed theorems are proved at the pin; nothing changed outside the folder besides the pull request's own record; `core = true` present.
- Filed text: none found.

Overlap check: read ParametricApproximationAndModelReduction, LinearSystemsAndControl, BackwardErrorAnalysisOfMatrixAlgorithms (and ConditioningAndPerturbation) as the previous review recorded them; nothing changed at this head, nothing newly shared. #10191 conflicts in the import lines, with the order now stated in the description; #6810 merges cleanly.

Source independence: changed passages only; no passage changed since `20fa5a7`, none compared this round. Largest share H08, 40 of 94 locators, as the previous report counted; its text was not available. Arrangement not compared again: no layer added, removed or reordered.

Research link: the README connects matrix functions and their derivatives to Higham (2008) and Higham–Al-Mohy (2010), nonlinear eigenvalue principal parts to Güttel–Tisseur (2017), and Lyapunov Gramians to balanced truncation in Benner–Gugercin–Willcox (2015). This line reports the README's stated purpose and citations, not a new verification of those texts.

Scope: mainstream mathematics — correction-only revision, adding no target, source or personal mathematics. Matrix-equation background is Stewart–Sun, Academic Press (1990), and Hackbusch, Springer (2015); publication details verified through the [bibliographic catalogue](https://obnb.uk/p11007148-matrix-perturbation-theory) and [Springer](https://link.springer.com/book/10.1007/978-3-662-47324-5). The change directly cites existing pinned implementations.

## Filed text

Filed text: none found.

## Not verifiable

- SS, Theorem V.1.3, p. 222, and Corollary V.1.4, p. 223; H96, (15.1), p. 310, (15.3), p. 311, and §15.2.1, p. 316; Hb, Lemma 15.1 and Remark 15.2(c), p. 370, and Lemma 15.4, p. 372: no legally readable copy, as the previous review recorded; not looked for again, since no locator changed.
- The check run linked from the description was not opened; the build and the section check were run here instead.

Automatic checks set aside as false positives: the targeted build — its one reported hit is a deprecation warning on an unchanged `#check` of a valid alias, not a failed build; the build and the direct elaboration both exit 0. The warning is N01.

## Source issues

- none

## For the human reviewers

- Not tested: the SS, H96 and Hb passages cited in §§5.1–5.3 and §6.1 could not be read legally. The library replacement was checked at the pin; the book locators and their wording are not certified.
- Not tested: H08 supplies the largest share of the citations (40 of 94); its text and contents remain unchecked. No H08-derived prose or layer arrangement changes in this pull request.
