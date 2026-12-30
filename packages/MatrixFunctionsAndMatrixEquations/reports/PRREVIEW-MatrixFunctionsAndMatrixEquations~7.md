# Review of MatrixFunctionsAndMatrixEquations (pull request #10505 at 20fa5a7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 31 changed lines since `42ec43d`. The Sylvester-map replacement, affected integral and Lyapunov signatures, preserved statements, editorial fingerprints and automatic checks were checked; no blocking finding remains. There are two small corrections and one format note, none blocking. The cited book passages could not be checked against their texts; this limitation is recorded for human review.

## C01 — The import conflict with pull request #10191 needs a stated merge order

Merging either head leaves the other needing an import resolution. In `TauCetiRoadmap/MatrixFunctionsAndMatrixEquations/Suggested.lean`, lines 7–8, this head adds `TauCeti.LinearAlgebra.Matrix.SylvesterMap` immediately after `CompanionPencil`; #10191 changes the preceding import to `TauCeti.LinearAlgebra.Matrix.Companion.Pencil` (line 7). A three-way merge reproduces a conflict at those imports, and this description states no order. Name the order in the description—for example, #10505 first, then #10191 rebased on it, keeping the Sylvester import and using the companion module required by its new pin.

## C02 — Untouched text: Suggested.lean §§5.3 and 6.1 retain two targets already proved at the pin

These admitted targets no longer describe outstanding library work. The statement at line 450 is exactly `Matrix.sylvesterMap_integral`, in `TauCeti/Analysis/Matrix/Exponential/Sylvester.lean`, line 58; the statement at line 462 is the complex specialization of `Matrix.bijective_sylvesterMap_neg_conjTranspose_iff`, in `TauCeti/LinearAlgebra/Matrix/Lyapunov.lean`, line 76. Both close with one `exact` after importing those modules. This duplication predates the change: in a separate cleanup, keep the full README statements, name their implementations on `In Tau Ceti` lines, and replace the two admitted redeclarations with library citations. Keep the author's proved sanity check in §6.1.

## N01 — Untouched text: Suggested.lean line 728 checks a deprecated alias

In a separate cleanup, use `spectrum.pow_nnNorm_pow_one_div_tendsto_nhds_spectralRadius`; the existing spelling remains a valid alias at `Mathlib/Analysis/Normed/Algebra/GelfandFormula.lean`, line 130, and changes no statement.

## Verified sound

Headlines reviewed: §5.1's map, spectrum and unique solvability; the same map in §§5.2–5.3's integral formulas and §6.1's Lyapunov criterion and Hermitian sanity check. The seeded sample intersects this change in §§5.1–5.3; its other sections are unchanged. No mathematical target was added or weakened.

| Statement | Instances tried | Values computed on the two sides | Result | Change |
|---|---|---|---|---|
| §5.1 map and its application over a commutative ring | Scalars in ℤ/6, a=4, b=1, x=2 | Old map=0; library map=0; wrong plus convention=4 | Same subtraction convention, including zero divisors | None |
| §5.1 spectrum | A=[[1,1,0],[0,2,1],[0,0,3]], B=[[-1,1],[0,-2]] | I⊗A−Bᵀ⊗I has diagonal 2,3,4,3,4,5; eigenvalue differences have identical multiset | Both sets={2,3,4,5} | None |
| §5.1 unique solvability, forward case | Same A,B; C=[[1,0],[0,1],[1,1]] | det=1440; X=[[13/24,1/8],[-1/12,1/6],[1/4,1/4]]; AX−XB=[[1,0],[0,1],[1,1]]=C | Invertible map; disjoint spectra | None |
| §5.1 unique solvability, reverse control | A=diag(1,2), B=diag(2,3) | Differences −1,−2,0,−1; det=0; spectra intersect at 2; E₂₁ maps to 0 | Both sides of bijectivity iff false | None |
| §5.1 empty-index case | m empty or n empty | Matrix space has one element; operator spectrum=∅; difference set=∅; bijective=true; disjoint=true | No nonemptiness binder needed | None |
| §5.1 algebraic-closure hypothesis | Over ℝ, A=B=[[0,−1],[1,0]] | Both real spectra=∅; Sylvester(I)=0 with I≠0; bijective=false although disjoint=true | Excluded by IsAlgClosed; ℂ specialization valid | None |
| §5.2 circle formula | a=1, b=−1, c=6; centre 1, radius 1/2 | Residue=6/(1−(−1))=3; normalized integral=3; (a−b)3=6=c | Sign and 2πi normalization agree | None |
| §5.2 separation control | Same scalars; circle instead encloses b alone | Residue=−3; (a−b)(−3)=−6≠6 | Reversed separation violates hypotheses | None |
| §5.3 half-line formula; C02 | a=1, b=−1, c=6 | Integrand=6e^(−2t); integral=3; (a−b)3=6=c | Integrable and correct sign | Cite existing implementation separately |
| §6.1 bijectivity; C02 | a=−1+i; control A=diag(1,−1) | Scalar multiplier=−2≠0; control pair sums 2,0,0,−2 give determinant 0 | Both directions agree | Cite existing implementation separately |
| §6.1 Hermitian solution and changed simp proof | a=−1+i, c=4, x=−2 | ax+x·conj(a)=4=c; conj(x)=x=−2; A X−X(−Aᴴ)=A X+X Aᴴ | Same equation and Hermitian conclusion | None |
| §§6.2–6.3 downstream consistency | a=−1+i, c=4; Gramian input b=2 | ∫₀∞4e^(−2t)dt=2; ax+x·conj(a)+4=0; P=2>0; reachable space=ℂ | New map preserves downstream signs | None |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | BanachAlgebras §2.1 | Yes, README line 367 | Yes: cycles, winding numbers and holomorphic calculus | Lines 429–462 give the normalized cycle formula and polynomial agreement; no changed prerequisite |
| B.1 supplier contract | OperatorTheory (SpectralSubspacePerturbation) §B.1 | Yes, README line 380 | Yes: X↦AX−XB on bounded maps F→E | Library `ContinuousLinearMap.sylvester`, line 102; the matrix comparison is also proved in `TauCeti/Analysis/Matrix/SylvesterMap.lean`, line 37 |

Earlier review: no blocking findings were present. Its C01 quoted “they will be filed after it”; that sentence is absent from this replacement description, which describes the §5.1 revision and names the three deleted Lean declarations. The earlier correction is superseded; nothing is carried as a finding.

- Source locators: 0 external book passages verified; SS, H96 and Hb access attempted for §§5.1–5.3 and §6.1; no new external locator was introduced.
- Pinned declarations opened: `Matrix.sylvesterMap`, `Matrix.sylvesterMap_apply`, `Matrix.spectrum_sylvesterMap`, `Matrix.bijective_sylvesterMap_iff` in `TauCeti/LinearAlgebra/Matrix/SylvesterMap.lean`, lines 73, 85, 128, 148; two additional exact matches in C02; the operator and matrix comparison named in the supplier table.
- Signature check: 71 declaration types emitted with `#check @name`; the four affected types compared against their README statements; all four affected theorem types retain their mathematical hypotheses; `isHermitian_of_lyapunov` deliberately needs no `DecidableEq` instance. Three formula-comparison probes and two one-lemma probes pass.
- Record and fingerprint checks: all seven layers and every existing README line preserved; two classifications, §5.1 and the B.1 supplier entry, are editorial because the replaced map has the same formula and both removed theorems remain supplied at the pin.
- Dependency check output: `depcheck: 165 roadmaps, 1141 edges, 0 problem(s)`.
- Section check output: `sections: 0 finding(s) against 42ec43dccaf7 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: no supplier-gap or other scanner failure; targeted build and direct elaboration exit 0, with 43 admitted-proof warnings and the deprecated alias of N01; no change outside the folder except its own fingerprint record; `core = true` is present.
- Filed text: none found.

Downstream use: the half-line solution, 3 clauses: opposite open half-plane spectra → §5.3 hypotheses; entrywise integrability → §5.3 and `Matrix.sylvesterMap_integral`; AX−XB=C → the same theorem and `Matrix.sylvesterMap_apply`. The Lean statement uses the native library map with unchanged rectangular dimensions.

Overlap check: read ParametricApproximationAndModelReduction (main, #10501 and #6810), LinearSystemsAndControl (main and #9693), BackwardErrorAnalysisOfMatrixAlgorithms (main and #6810), ConditioningAndPerturbation (main and #6810), and OperatorTheory/SpectralSubspacePerturbation. General matrix Sylvester spectrum and solvability remain owned by this roadmap; self-adjoint/operator comparisons by SpectralSubspacePerturbation; real control Gramians by LinearSystemsAndControl; complex stable Gramians by this roadmap, consumed by ParametricApproximationAndModelReduction; Rice's general condition formula by this roadmap, consumed by BackwardErrorAnalysisOfMatrixAlgorithms. No new duplicate ownership; #10191's import conflict is C01, and #6810 changes no overlapping unit of this revision.

Source independence: changed passages only; two added prose passages compared with one pinned library source, with no borrowed nonmathematical expression. No external locator added; across the unchanged README, H08 is largest, 40 of 94 bracketed source-key citations. Its text was not available for comparison. Arrangement comparison is inapplicable here: no layer was added, removed or reordered.

Research link: the README connects matrix functions and their derivatives to Higham (2008) and Higham–Al-Mohy (2010), nonlinear eigenvalue principal parts to Güttel–Tisseur (2017), and Lyapunov Gramians to balanced truncation in Benner–Gugercin–Willcox (2015). This line reports the README's stated purpose and citations, not a new verification of those texts.

Scope: mainstream mathematics — correction-only revision, adding no target, source or personal mathematics. Matrix-equation background is Stewart–Sun, Academic Press (1990), and Hackbusch, Springer (2015); publication details verified through the [bibliographic catalogue](https://obnb.uk/p11007148-matrix-perturbation-theory) and [Springer](https://link.springer.com/book/10.1007/978-3-662-47324-5). The change directly cites existing pinned implementations.

## Not verifiable

- SS, Theorem V.1.3, p. 222, and Corollary V.1.4, p. 223: the legal-source service found no readable copy.
- H96, (15.1), p. 310, (15.3), p. 311, and §15.2.1, p. 316: the legal-source service found no readable copy.
- Hb, Lemma 15.1 and Remark 15.2(c), p. 370, and Lemma 15.4, p. 372: the service classified the Springer text as paywalled and uncertified.
- H08 wording and contents were unavailable in the earlier report; they were not rechecked because this revision changes no H08-derived passage or layer arrangement.

Automatic checks set aside as false positives: the targeted build — its sole reported failure was a deprecation warning on an unchanged, valid alias, not a failed build; both the targeted build and direct elaboration exit 0. The warning is retained as N01.

## Source issues

- none

## For the human reviewers

- Not tested: SS, H96 and Hb passages cited in §§5.1–5.3 and §6.1 could not be read legally. The library replacement was checked at the pin, but this review does not certify those book locators or their wording.
- Not tested: H08 supplies the largest share of existing citations; its text and contents remain unchecked. No H08-derived prose or layer arrangement changes in this pull request.
