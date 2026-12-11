# Review of RandomMatrices (pull request #5426 at ee1666b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 28 changed lines since `d2ef351`. The change corrects three passages of the README: the joint-count generating function of §8.3 (now the Fredholm determinant on the union of the windows, with a two-window Check), the hypothesis under which factorial moments determine the joint count law in §8.1, and the rank of the imaginary-mean matrix in §4.3. I recomputed each corrected statement and the new Check, read Soshnikov's Theorem 2 with (1.28) and Bai's proof of Theorem 2.1 at their locators, checked the passages and the other roadmap that rely on §8.3, and reran the dependency check and the elaboration. There is no finding: the folder is accepted, with one format note, not blocking, and nothing is left for a human to decide.

## N01 — One line of §4.3 is left unwrapped

In §4.3 (line 572) the rewrapped passage ends in a line of 143 characters ("entries and the operator-norm bound for the rest. The centred case with a diagonal of finite second moment is T Theorem 2.4.2. No fourth moment"); the README wraps at 100. Breaking it after "for the rest." restores the wrap.

## Previous findings

- The previous review of this folder read another pull request (the Ginibre density of §5.4 and the §9.4 paragraph) and raised no finding. Its two small corrections and its format note concern text that pull request adds; none of it is in this head, and nothing of it is raised here.

## Verified sound

| Statement | Instances | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 4.3 spectrum of `iS`, zero eigenvalue for odd `n` | `n = 2, 3` | `n = 2`: `[[0,i],[-i,0]]` has `±1 = cot(π/4), cot(3π/4)`; `n = 3`: `0, ±√3 = cot(π/2), cot(π/6), cot(5π/6)` | true; the base's "full rank" fails at `n = 3` (rank 2) | none |
| 4.3 "at most `4|c| n^{3/4}` exceed `n^{-1/4}`" | `c = 0`; general `c`, with `t = n^{1/4}/|c|`, `x = n/(πt)` | count `≤ 2x + 1`, and nonzero only if `x > 1/2`, so `≤ 4x = 4|c|n^{3/4}/π`; `c = 0`: `0 ≤ 0` | true; the base's "fewer than" fails at `c = 0` | none |
| 8.1 determination under `E exp(η ∑ N(Bⱼ)) < ∞` | `G(z) = E ∏ zⱼ^{N(Bⱼ)}` | `G` analytic on `|zⱼ| < e^η`; the factorial-moment series converges for `|zⱼ - 1| < e^η - 1`; the polydisc is connected and contains `|zⱼ| ≤ 1` | true; "entire" (base) needs every `η` | none |
| 8.3 joint generating function `det(I + K_W M_g)` | `m = 1`; `z = (1,…,1)`; `z = 0`; rank one | `m = 1`: `det(I-(1-z)K_B)`, the one-set item; `z = 1`: `g = 0`, value 1; `z = 0`: `det(I-K_W)`; rank one: `1 + ∫g|φ|²` | agrees with the one-set item, the mass Check and the void probability | none |
| 8.3 new Check, two windows | `K = φ⊗φ`, mass ½ on each | `1 + (z₁-1)/2 + (z₂-1)/2 = (z₁+z₂)/2`; diagonal blocks only: `(1+(z₁-1)/2)(1+(z₂-1)/2) = (1+z₁)(1+z₂)/4` | true; at `z = 0` the two give `0` and `1/4`, so it separates the base's formula | none |
| 8.3 finite ensembles and convergence criterion (affected) | bound of the expansion | `E(1+t)^N = ∑ t^k α_k/k! ≤ exp(t·tr K_W)` for every `t`, so §8.1's hypothesis holds for every `η`; `|g| ≤ 2` in the Fredholm series | consistent with the changed §8.1 and §8.3 | none |
| DeterminantalPointProcesses, route of its existence statement (affected) | the rank-one process above | its counts have generating function `(z₁+z₂)/2` | a joint count law in the corrected sense; not in the base's | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 8.3 | OperatorIdeals OI-B01–OI-B19, OI-B23, OI-B29, OI-B30, Part C | yes, on main (`TauCetiRoadmap/OperatorTheory/OperatorIdeals/README.md`) | yes: the ideal-family interface, the nuclear gauge, the trace-class family and its completeness, the Hilbert–Schmidt column model | untouched needs line; the change adds no need |
| 8.3 | Tau Ceti `Matrix.det_gram_le_prod_norm_sq` | yes, at the pin (used in `TauCeti/Analysis/Matrix/DeterminantBound/Examples.lean`) | yes: Hadamard's bound for Gram matrices | untouched |

- Source locators checked against the text: 2. Soshnikov 2000, Theorem 2 with (1.28) (`Soshnikov line 445`–`457`, arXiv v4): the determinant is taken on the union of the sets with the factor `∑ (zⱼ-1) K χ_{Bⱼ}`, as the README now writes it. Bai 1999, proof of Theorem 2.1 with Lemmas 2.2–2.3 (`Bai line 197`–`206`): the cotangent spectrum, the threshold `n^{-1/4}`, the count `4n^{3/4}|c|`, the rank inequality then the difference inequality.
- Seeded sample: of the fifteen sampled sections only §4.3 and §8.3 are changed or affected; their changed locators are the two above. The README flags no locator as unverified.
- Library declarations: none added or changed; `TauCetiRoadmap/RandomMatrices/Suggested.lean` is unchanged and states nothing about joint count laws.
- Cross-roadmap: DeterminantalPointProcesses, DimerModelsAndLozengeTilings, BayesianInverseProblemsAndGaussianPriors, PainleveEquations (§8.3) and DysonBrownianMotion (§4.3) cite the changed sections for Mercer's theorem, the Fredholm determinant, kernel ownership, the joint count law and the semicircle law; none restates the old formula and no cited id changes.
- README at the merge base against the head: 11 layers, none removed, retitled or added; no item removed; three passages corrected and one Check added.
- Automatic checks at this head: all pass. Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/RandomMatrices/Suggested.lean`: 18 `declaration uses sorry` warnings and nothing else; the file is unchanged, so the signatures and the one-tactic probe were not repeated.
- Pull request text: the title and the three bullets agree with the head (§8.3 union determinant and Check, §8.1 hypothesis, §4.3 rank); nothing changes outside the folder.

Overlap check: read FreeProbability, DysonBrownianMotion, MatrixSpectralStatistics; nothing shared with the changed passages. The four other open pull requests that change this README merge cleanly with this head.

Source independence: changed passages only; 3 passages compared with 2 sources (Bai 1999, Soshnikov 2000), none shared beyond the formulas; largest share AGZ, about 47 of the README's locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: Layers 4–10 state the semicircle, Marchenko–Pastur, Tracy–Widom and circular laws as in Anderson–Guionnet–Zeitouni (2010) and Bai (1999); the changed §8.3 is the generating-function characterisation of determinantal point fields of Soshnikov (2000), used for the sine and Airy limits. Rests on the README's sources and the two texts read.

## Not verifiable

- Soshnikov 2000 in its published form (Russian Math. Surveys 55): read as arXiv math/0002099v4 only; that the journal numbers the theorem and the equation as Theorem 2 and (1.28) was not confirmed.

## Source issues

- **Error** in Bai 1999 at the proof of Theorem 2.1 (outline following Lemma 2.3): the source says the number of eigenvalues of the imaginary-mean matrix above the threshold is strictly less than `4n^{3/4}|E Im w₁₂|`; it should be at most that, since both are zero when the mean is real; affects nothing.

## For the human reviewers

- none
