# Review of SchurComplementsAndInertia (pull request #3361 at 6473d63)

**Verdict:** accepted

**Summary.** Accepted: no finding. All nine theorems were recomputed by hand on degenerate and singular instances and each route was re-derived; every Check and negative control evaluates as stated, the Lean signatures have the README's generality, and all cited library declarations exist at the pins with the stated hypotheses. There are no small corrections and one format note. The locators into Styan (five of the fourteen) and Kulkarni could not be read; that, and the status of two sources, is left to the human reviewers.

## N01 — Target 3.3 has no locator, and [Sm] and [SN] are cited without a theorem or page

In the source paragraph of 3.3 (README line 371) the interlacing is said to go back to [Sm], and in 1.3 (line 145) [SN] is named as the account [Ku] refers to, neither with a theorem number or page. A reader cannot find the classical statement that 3.3 extends. A theorem number and page from [Sm] for the invertible-pivot interlacing would do.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 rank formula | Check: `A=[[1,1],[1,1]]`, `G=E₁₁`, `B=(1,1)ᵀ`, `C=(2,2)`, `D=(5)`; control `A=E₁₁`, `G=1`, `C=(0,1)`; route with `A G A ≠ A` allowed | `C G B=2`, `S=(3)`, rank `2=1+1`; control: `C G A=0≠C`, rank `2` vs `1`; `P M Q=[[A,0],[0,D−CGB]]` using only the two identities | true | none |
| 1.2 inertia | Check with non-symmetric `G=[[0,1],[0,0]]`, `D=(0)`; control `A=(0)`, `G=B=(1)`; non-symmetric `D` in route | `Bᵀ G B=1`, charpoly `t(t²−2t−2)`, indices `(1,1)=(1,0)+(0,1)`; control `(1,1)` vs `(0,1)`; `Bᵀ G B=Bᵀ Gᵀ B` from `Aᵀ=A`, `A G B=B` | true | none |
| 1.3 nullity | `M=N=1` on `Fin 3` with `m={0,1}`, `p={0}`; `[[2,1],[1,1]]`; `m`, `p` empty; `[[1,1],[0,1]]` | ranks `1` and `0`: `1+1=0+2`; `1+1=1+1`; `|n|=|q|`; nullities `0,0` | true | none |
| 2.1 Schur, commuting | three Checks; `C=0`; route over `R[X]` | `det M=6=det(AD−CB)` (`AD−CB=[[−3,−5],[0,−2]]`); `1=1` and `det(AD−BC)=0`; control `0` vs `1`, `AC≠CA`; `[[1,0],[−C,A]]M` lower-left `AC−CA` | true | none |
| 2.2 Sylvester | `3×3` Check; singular pivot; `n` empty; `|n|=1`; `m` empty | minors `[[−3,−6],[−6,−11]]`, det `−3=1·(−3)`; `[[−1,0],[0,0]]`, `0=0`; empty: `1` vs `2`; one minor `=det M`; `borderedMinors M=M` | true | none |
| 2.3 quotient | `[[2,1,1],[1,2,1],[1,1,2]]`; `det E=0`; `det K=0` | `M/K=[[3/2,1/2],[1/2,3/2]]`, both sides `4/3`; `4` vs `5`; `5` vs `−2` | true; both unit hypotheses needed | none |
| 3.1 Albert | Check `D=(2)`; control `A=G=(0)`, `B=D=(1)`; `m` empty; non-Hermitian `G` | `S=(1)`, `M=vvᵀ+diag(0,0,1)`; control `AGB=0≠B`, `det M=−1`; `S` Hermitian since `BᴴGB=BᴴGᴴB` | true both ways | none |
| 3.2 shorted | Check of 3.1; `m` empty | `M−diag(0,0,1)=vvᵀ`; minor `1−x<0` for `x>1`; greatest of `{X ≤ D}` is `D` | true | none |
| 3.3 eigenvalues | Check of 3.1; `M=[[1,1],[1,1]]` with `rank A→0` | charpoly `t(t²−4t+2)`: `2−√2 ≤ 1 ≤ 2+√2`; control `λ₀(M)=2>0=λ₀(S)`; `rank(M−Z)=rank A` by 1.1 with `BᴴGA=Bᴴ` | true | none |
| Scope: Desnanot–Jacobi inside 2.2 | rows `i<i′`, columns `j<j′` moved last | `det` sign `(−1)^(i+i′+j+j′)`; minors signs `(−1)^(i+j)`, `(−1)^(i′+j′)`, `(−1)^(i+j′+1)`, `(−1)^(i′+j+1)`; products agree | true | none |
| Scope: `P=GᴴAG` | `A` Hermitian, `AGA=A`, `AGB=B` | `PAP=Gᴴ(AGA)GᴴAG=Gᴴ(AGᴴA)G=P`; `BᴴPB=BᴴGᴴB=BᴴGB` | true | none |

- Source locators checked against the text: 8 (BS (5) p. 771, (7)–(8) p. 772, (19) p. 776, field and invertible `E` at BS line 48–52; FGK Proposition 5.3, Theorem 6.1, Corollary 6.3, §1; Ga Theorem 4.3 p. 12).
- Library declarations opened at the pin: 33 by `#check` (all resolve), with the types of the rank, signature, eigenvalue and range lemmas read; `Matrix.signature_fromBlocks_zero`, the two Jacobi minor theorems read in source (`TauCeti/LinearAlgebra/Matrix/Signature.lean:151`, `Determinant/Jacobi.lean:54`, `Determinant/ComplementaryMinor.lean:76`); `Matrix.PosSemidef.schur_complement₁₁` at `TauCeti/LinearAlgebra/Matrix/SchurComplement.lean:83`.
- No pinned declaration states a target: no block-diagonal rank lemma, no commuting-block determinant, no bordered-minor identity, no positive-semidefinite criterion with a generalized inverse (Mathlib `PosDef.lean:651`, `:670` need a positive definite pivot).
- Cross-roadmap citations resolved: 6 (the five consumer roadmaps exist on main; PositiveDefiniteSequencesAndToeplitzForms 1.1 is Sylvester's criterion; TotalNonnegativityAndBidiagonalFactorization 1.3 states Desnanot–Jacobi as quoted).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` builds with `sorry` the only warning; elaborated types compared with the README, no binder lost. One-tactic probe (`simp`, `rfl`, `aesop`) closes none of the nine theorems.
- Pull request text read against the head: no sentence contradicted (new roadmap, 9 theorems, 2 definitions, no open pull request used).
- Overlap check: read TotalNonnegativityAndBidiagonalFactorization, OscillationMatricesAndSmallVibrations, MatrixFactorizationsAndSparseElimination, PositiveDefiniteSequencesAndToeplitzForms, IntegralLattices; the Desnanot–Jacobi identity is owned by TotalNonnegativityAndBidiagonalFactorization 1.3 and is the size-2 case of 2.2, which this roadmap owns and whose Scope says so; MatrixFactorizationsAndSparseElimination uses the quotient formula in a route and does not state it; Sylvester's criterion stays with PositiveDefiniteSequencesAndToeplitzForms 1.1. MatrixSpectralStatistics has no README on main to read.

Source independence: 8 passages compared with 3 sources (BS, FGK, Ga), none shared; largest share St, 5 of 14 locators, text and contents not readable; contents compared with BS (§§1–9): independent.

Research link: 3.1–3.2 are the matrix case of Albert's criterion and the Krein–Anderson–Trapp shorted operator that Friedrich–Günther–Klotz (2017) extend to operators on linear spaces, with the Crabtree–Haynsworth quotient formula of 2.3; Layer 2 follows Brualdi–Schneider (1983). Rests on FGK §1 and BS as read, and the README.

## Not verifiable

- [St] (1.4)–(1.6), (1.12)–(1.14), (1.43)–(1.46), (1.50)–(1.52), pp. 39–46: conference proceedings, no legal copy found; the statements 1.1, 1.2, 2.1 were checked by computation and by their routes instead.
- [Ku] Theorem 1.1, p. 98: publisher page is paywalled, no arXiv copy found; 1.3 was checked by its route and instances.
- [SN] and [Sm]: cited without locators and not read; the attribution of interlacing to [Sm] is unchecked.
- The outside Lean repositories named under Prior formalization were not opened.

## Source issues

- none

## For the human reviewers

- Not tested: [St] carries 5 of the README's 14 source locators (1.1, 1.2, 2.1) and neither its text nor its table of contents could be read; wording and arrangement were not compared with it.
- Licence: [Ga] is an unpublished note on its author's page (README line 558), one of two sources for 3.1; the other, [FGK], is an arXiv preprint.
- Licence: README lines 454–492 name four public Lean repositories with special cases and say nothing is taken from them; math-proof/lemma is listed without a licence. The Lean statements were not compared with those files.
