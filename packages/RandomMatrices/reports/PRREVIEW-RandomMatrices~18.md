# Review of RandomMatrices (pull request #5420 at ea59dc2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 73 lines changed since `27a7651`. All of them arrive with the merge of main into the branch: the pull request's own change to this folder is line for line what the previous review read, and the README passages that changed (§4.3 on the imaginary part of the mean, §8.1 on the generating function, §8.3 on the joint count law with its new Check) are main's corrections. I recomputed each of them and read their locators in Bai, Soshnikov and Anderson–Guionnet–Zeitouni; they are correct and consistent with the rest of §8. There is no finding: the folder is accepted, with one small correction carried from the previous review (the pull request's description), not blocking, and nothing is left for a human to decide.

## C01 — The description does not say that `Suggested.lean` gains a declaration, and its "second commit" sentence is out of date

The RandomMatrices bullet of the description names the §5.4 statement, the §9.4 paragraph and the Downstream bullet; at this head the folder also adds the theorem `ginibreComplex_eigenvalue_density` to `TauCetiRoadmap/RandomMatrices/Suggested.lean` (with the import of `TauCeti.Probability.RandomMatrices.Ginibre.Basic`) and a reference entry for Khoruzhenko–Sommers. A reader of the description alone does not learn that the acceptance file changed. Appending to the bullet "`Suggested.lean` states it as `ginibreComplex_eigenvalue_density`, with the locator Khoruzhenko–Sommers (18.2.3)" would do.

The sentence "please review only the second commit" does not describe the branch, which now has several commits of its own and merges of main; the RandomMatrices change does not lie in one "second commit". Dropping the sentence, or "review the commits after the first RieszPotentialTheory commit", would be right.

## Previous findings

The previous review (of `27a7651`) raised no finding; its one small correction is accounted for here.

- C01 — not repaired: the description is unchanged; its RandomMatrices bullet still omits the `Suggested.lean` theorem and it still says "please review only the second commit". Written again above as C01.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §4.3: eigenvalues of `ic S/√n` are `c cot((2k-1)π/2n)/√n`, with a zero when `n` is odd | `n = 2, 3, 7, 50, 401`, eigenvectors `(ω^j)`, `ω = e^{i(2k-1)π/n}` | residual of `iS v = ±cot·v` is 0 to nine places; `n = 2`: `±1`; `n = 3`: `0, ±√3`; zero eigenvalues: 0 for even `n`, 1 for odd | true; the former "full rank" failed for odd `n` | none |
| §4.3: at most `4|c| n^{3/4}` eigenvalues exceed `n^{-1/4}` | `c = 0.01, 0.3, 1, 5`, same `n`; general bound | counts 0–214 against bounds 0.07–1792; by `cot θ ≤ 1/θ` the count is at most `4|c|n^{3/4}/π` | true | none |
| §8.1: exponential moment ⇒ correlation functions determine the joint count law | Poisson(`λ`) count; one window | generating function analytic on `|zⱼ| < e^η`, a connected domain containing `1` and the closed unit polydisc; Poisson: `e^{λ(z-1)} = ∑ (z-1)^k λ^k/k!` | true; "entire" (former text) needs all exponential moments | none |
| §8.3: generating function `det(I + K_W M_g)`, `g = ∑ (zⱼ-1)1_{Bⱼ}` | `K = φ⊗φ`, two windows of mass `1/2`; `m = 1`; `z = 0`; `z = 1` | `1 + ⟨φ, gφ⟩ = (z₁+z₂)/2`; `m = 1`: `det(I-(1-z)K_B)`; `z = 0`: `det(I-K_W)`; `z = 1`: `1` | agrees with the void-probability and factorial-moment clauses of §8.3 | none |
| §8.3 new Check (cross-window blocks) | same rank-one kernel | true law: one point, `P(1,0) = P(0,1) = 1/2`, so `(z₁+z₂)/2`; diagonal blocks only: `(1+(z₁-1)/2)(1+(z₂-1)/2) = (1+z₁)(1+z₂)/4`, which gives `P(0,0) = 1/4 ≠ 0` | Check true and separates the two formulas | none |
| §8.3 convergence paragraph (depends on the changed formula) | Fredholm expansion of `det(I + K_W M_g)` | `∑ (1/k!) ∫_{W^k} ∏ g(xᵢ) det[K(xᵢ,xⱼ)]`, `|g| ≤ 2` on the closed polydisc, so Hadamard's bound still dominates | still consistent | none |
| §5.4 / `ginibreComplex_eigenvalue_density` (the pull request's own change) | diff of the folder against main, at `27a7651` and at this head | the two diffs agree line for line (README 27 lines, `Suggested.lean` 21) | unchanged since the previous review | none |

The rows for the untouched statements stand as in the previous review, of `27a7651`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.3 | OperatorIdeals OI-B01–OI-B19, OI-B23, OI-B29, OI-B30, Part C | yes, `TauCetiRoadmap/OperatorTheory/OperatorIdeals/README.md` (B1, B2, Part C) | yes: operator-ideal families, nuclear gauge, trace-class family and its completeness, Hilbert–Schmidt operators | untouched citation; the changed sentence adds no need |
| 8.3 | Tau Ceti `Matrix.det_gram_le_prod_norm_sq` | yes, `TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean` | yes (Hadamard's bound for Gram determinants) | library declaration |

- Source locators checked against the text: 3. Bai 1999, proof of Theorem 2.1 with Lemmas 2.2–2.3 (its text, lines 140–205: the cotangent eigenvalues, the count "less than `4n^{3/4}|E Im w₁₂|`", rank inequality then difference inequality); Soshnikov 2000, Theorem 2, (1.28) (arXiv v4, lines 445–457: `det(Id + χ_B ∑(zⱼ-1) K χ_{Bⱼ})` with `B = ⋃Bⱼ`, the README's `det(I + K_W M_g)`); AGZ Definition 4.2.3 and Lemma 4.2.5(b) (lines 10898–10919: factorial moments on mutually disjoint sets).
- Seeded sample: of the fifteen sampled sections the change touches §8.1 only; its locator was read as above. §4.3 and §8.3 are outside the sample and were checked because they changed.
- Library declarations opened at the pin: `det_gram_le_prod_norm_sq` (`TauCeti/Analysis/InnerProductSpace/Gram/Hadamard.lean`). The change touches no Lean statement.
- README at the merge base against the head: 11 layers, none removed, retitled or added; no heading removed or added; one Lean declaration added (as in the previous review), none removed.
- Overlap facts: no cited id is dropped by an open pull request, none is defined only by an open revision, this pull request drops none. Of the three other open pull requests that change this roadmap two merge cleanly; the third is reported in conflict only in two folders this pull request does not change.
- Automatic checks at this head: the worker's all pass. Dependency check: `depcheck: 36 roadmaps, 148 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/RandomMatrices/Suggested.lean`: exit 0, 19 `declaration uses sorry` warnings and nothing else, as at `27a7651`.
- Pull request text: the title and the RandomMatrices bullet agree with the head except as in C01; nothing changes outside the pull request's own eight folders.

Overlap check: read FreeProbability, DysonBrownianMotion, MathematicalStatisticsHighDimensional; nothing shared with the changed passages. With CoulombAndRieszGases (same pull request): RandomMatrices owns the Ginibre eigenvalue density (§5.4); CoulombAndRieszGases cites it.

Source independence: changed passages only; 4 passages (the §4.3 sentences, the §8.1 sentence, the §8.3 definition, the new Check) compared with 3 sources (Bai 1999, Soshnikov 2000, AGZ), none shared beyond the formulas themselves; largest share AGZ, about 47 of the README's locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 4–10 state the semicircle, Marchenko–Pastur, Tracy–Widom, large-deviation and circular laws as in Anderson–Guionnet–Zeitouni (2010), Bai (1999), Rudelson–Vershynin (2008) and Tao–Vu (2008, 2010); the changed §5.4 density is Ginibre's (1965), used by Serfaty's Coulomb-gas theory. Rests on the README's sources and the two texts read.

## Not verifiable

- The printed Oxford Handbook chapter: not opened (paywalled); (18.2.3) was read in arXiv:0911.5645v1, which the reference entry names and whose equations carry the chapter's numbering.
- Ginibre (1965), the original source of the density: not opened; the formula was computed and read in Khoruzhenko–Sommers.
- Soshnikov 2000 as printed in Russian Math. Surveys: not opened; Theorem 2 and (1.28) were read in arXiv:math/0002099v4.

Automatic checks set aside as false positives: a hand run of the checks on this folder alone reports the pull request's own seven other roadmap folders as changes outside the folder; they are named as the pull request's own and each has its review.

## Source issues

- none

## For the human reviewers

- none
