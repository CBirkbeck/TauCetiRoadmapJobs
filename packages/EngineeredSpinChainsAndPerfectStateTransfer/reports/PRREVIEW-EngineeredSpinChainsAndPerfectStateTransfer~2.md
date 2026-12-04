# Review of EngineeredSpinChainsAndPerfectStateTransfer (pull request #3542 at ef059fe)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired (the Example of Layer 2 now assumes persymmetry), and so are both small corrections and the format note; the repairs introduce no new problem. The 35 changed lines were recomputed, the reworded statement of 4.3 agrees with its Lean signature, and the file elaborates with `sorry` as the only warning. There are no small corrections and no format notes; the questions for the human reviewers stand as before (single-source scope, the prior formalizations, the two open suppliers).

## Previous findings

- R01 — repaired: "For a persymmetric Jacobi matrix, the largest eigenvalue `l n` has a symmetric eigenvector, and `l (n − 1)` an antisymmetric one (for `n ≥ 1`)", which is 2.2 at `k = n` and `k = n − 1`.
- C01 — repaired: the docstring of `forall_diag_eq_zero_iff` now ends "the 'if' direction is Kay, Lemma 5", as 3.4 of the README says.
- C02 — repaired: `hn : Odd n` is dropped from `le_middle_coupling_of_isPST`; 4.3 now reads "an index `i` with `2i + 1 = n` (so `n` is odd and the number of sites even)".
- N01 — repaired: the route and the `*Needs:*` line of 2.1 write `Matrix.IsHermitian.mulVec_eigenvectorBasis` and `Matrix.IsHermitian.charpoly_eq`; both resolve at the pin.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 2 Examples (changed) | `jac (0,0,0) (1,1)`; `jac (b,b) (a)`; `n = 0`; `jac (1,−1) (1)` | `√2`: `(1,√2,1)` symmetric, `0`: `(1,0,−1)` antisymmetric; `b+a`: `(1,1)`, `b−a`: `(1,−1)`; `(1)` symmetric, `l (n−1)` excluded; non-persymmetric now outside the hypothesis | true; sign `(−1)^(n−k)` is `+` at `k = n`, `−` at `k = n−1` | none |
| Layer 3 Examples, `exp(−2itJ) = γ²` (changed) | Krawtchouk `n = 1`, `n = 2` at `t = π` | `n = 1`: `cos π − i sin π σₓ = −1`, `γ = −i`, `γ² = −1`; `n = 2`: `exp(−2πi·{−1,0,1}) = 1`, `γ = −1`, `γ² = 1` | true (3.2 with `R² = 1`) | none |
| 4.3 `le_middle_coupling_of_isPST` (statement changed) | `n = 1`; `n = 3` Krawtchouk at `π`; `n = 3` gaps `(1,3,1)π/t`; `n = 0`; `n = 2` | `a ≥ π/(2t)`; `1 = 4π/(4π)`; `2J_mid = (1 + 1)π/t`, `J_mid = π/t` = bound; `Fin 0` empty; `2i + 1 = 2` impossible, vacuous | holds; `Odd n` follows from `hi` (`⟨i, hi.symm⟩` elaborates) | none |
| 3.4 docstring (changed) | `jac (1,−1) (1)`; `n = 0` | `χ = X² − 2` symmetric with nonzero diagonal, not persymmetric; `−X − b` vs `−X + b` | statement unchanged; attribution now one direction | none |
| Layer 4 Examples, spectral width (changed) | scaled Krawtchouk `n = 3`; `n = 1` | eigenvalues `(π/t)(−3/2, …, 3/2)`, width `3π/t`; gap `2a ≥ π/t` | true | none |

The rows for the untouched statements stand as in the previous review, of `2d2c3bc`.

- Source locators checked against the text: 2 touched by the change (Kay2010 Lemma 5, line 456; §2.5.1, lines 561–588), as read in the previous review; the change alters no locator.
- Library declarations opened at the pin: `Matrix.IsHermitian.mulVec_eigenvectorBasis` and `Matrix.IsHermitian.charpoly_eq` resolved with `#check` in a scratch copy.
- Cross-roadmap citations resolved again: the six copied definitions agree with the open heads of FiniteJacobiMatricesAndInverseSpectralProblems (`jac`, `IsJacobi`, `IsPersymmetric`, and its `existsUnique_isPersymmetric`) and SpectralQuantumWalks (`unitaryEvolution`, `amplitude`, `HasPSTAt`, with `unitaryEvolution_unitary` and `hasPSTAt_iff_exists_phase`).
- Dependency check output: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates, 11 `sorry` warnings and nothing else. The elaborated type of `le_middle_coupling_of_isPST` was compared with 4.3: same hypotheses (`IsJacobi J`, `0 < t`, `IsPST J t`, `2i + 1 = n`), same conclusion. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `aesop`) does not close it.
- Pull request text: title and description read against this head; no sentence is contradicted (11 theorems, 9 definitions, the same suppliers; "the middle coupling of any PST chain of even length" matches 4.3).
- Overlap check: read FiniteJacobiMatricesAndInverseSpectralProblems, SpectralQuantumWalks, KrylovMethodsAndOrthogonalPolynomials; Jacobi and persymmetric matrices and the persymmetric inverse problem are owned by FiniteJacobiMatricesAndInverseSpectralProblems, the evolution and `HasPSTAt` by SpectralQuantumWalks, `jacobiMatrix` by SpecialFunctionsOrthogonalPolynomialsGeneral, all cited and copied verbatim; nothing else shared.

Source independence: changed passages only; 5 passages compared with 1 source (the Examples of Layers 2, 3 and 4, the statement of 4.3, the docstrings of 3.4 and 4.3), none shared; largest share Kay2010, 12 of 12 locators; no layer added, removed or reordered, so the arrangement stands as compared before: independent.

Research link: The headline targets are Lemmas 2, 3 and 5, equations (4) and (6) and the coupling bound of §2.5.1 of A. Kay's review (arXiv:0903.4274v3), which attributes the bound to M.-H. Yung (2006); rests on the README's reference and on Kay2010 as read.

## Not verifiable

- The descriptions of the three public Lean developments under "Prior formalization" (Graphplay, spectral-eclipse-frontier, qatlib: file names, declaration names, licences, commits): the repositories were not opened in this review.
- The numbering of the journal version of Kay's review: only arXiv v3, the version the README cites, was read.

Automatic checks set aside as false positives: the citation resolver's two unresolved names are declarations of an external repository credited under "Prior formalization", not claims about the pinned libraries.

## Source issues

- none

## For the human reviewers

- Scope: all 12 source locators go to one text, a review article in quantum information (Kay2010, read as arXiv:0903.4274v3); the Summary says the roadmap proves "the classical description of these chains given in Kay's review".
- Licence: the README's "Prior formalization" describes three public Lean repositories and says nothing is taken from them; they were not opened in this review.
- Suppliers: two of the three supplier roadmaps (FiniteJacobiMatricesAndInverseSpectralProblems, SpectralQuantumWalks) are open pull requests adding new roadmaps; seven definitions are copied verbatim from the suppliers into `Suggested.lean`.
