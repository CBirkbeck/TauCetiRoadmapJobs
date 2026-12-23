# Review of HartreeFockTheory (pull request #3042 at ef64bcc)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of both layers was recomputed by hand, with its Checks and its degenerate cases (`N = 0`, `N > n`, `n = 1`, empty `ι`), and every source locator was read in the four cited open texts, which support what is attributed to them. There are three small corrections (a sentence of the Conventions that needs `T` and `V` Hermitian, the page numbers of one source, and a fact of 2.0 stated for unitaries but used in 2.6 for `1 + X`) and three format notes, none blocking. Two points are left to the human reviewers: the venue of the survey cited most, and the external Lean developments the README names, which this review did not open.

## C01 — "For a Hermitian `γ` the two traces are real" needs `T` and `V` Hermitian

In the Conventions bullet on the functional (line 80) the sentence carries no hypothesis on `T` and `V`, and the same bullet then speaks of statements "without Hermiticity hypotheses", so a reader takes `T` and `V` to be arbitrary there. For `T = [[0, 1], [−1, 0]]` (the matrix of the third Check of 1.2) and the Hermitian `γ = ½[[1, i], [−i, 1]]`, `tr(Tγ) = γ₁₀ − γ₀₁ = −i`. With `T`, `V` and `γ` all Hermitian both traces are real: `(1 − Ex)(γ ⊗ₖ γ)` is Hermitian because `Ex` commutes with `γ ⊗ₖ γ`, and the trace of a product of two Hermitian matrices is real.

"For Hermitian `T`, `V` and `γ` the two traces are real" would make the sentence true; no statement depends on it.

## C02 — The page numbers given for Bach's survey are positions in the arXiv file, one more than the printed numbers

A reader who opens arXiv:2209.10189v1 at the printed page finds each item one page later. The running head of the page that carries Lemma 1 and eqs. (II.25)–(II.27) prints 11, not 12 (2.2, line 467; 2.4, line 555); Lemma 2 with (III.1)–(III.2) is on printed p. 13, not 14; Theorem 3 with (III.6) on p. 14 and the descent proof on pp. 14–15, not 15 and 15–16 (1.3, lines 269–270); Theorem 5 on p. 25 and the remark on Lieb's paper on p. 24, not 26 and 25 (2.3, lines 506–507). The lemma, theorem and equation numbers are all correct, and so are the pages given for the other three sources.

Lower each of these six page numbers by one, or cite the numbered items alone.

## C03 — The transport of determinants by a Kronecker power is stated in 2.0 for unitary `U` and used in 2.6 for `1 + X`

The bullet "Many-body unitaries" of 2.0 (lines 401–403) states `kroneckerPower (Fin N) U (slater φ) = slater (U φ)` for unitary `U`; 2.6 (line 646) applies it to `1 + X`, which is not unitary unless `X = 0`. The identity holds for every matrix, by the reason the bullet gives: `∑_y ∏ᵢ U (x i) (y i) · det [φ j (y i)] = det [(U φⱼ)(x i)]` by multilinearity in the rows. Only "is unitary" uses `Uᴴ U = 1`.

Stating the first clause of the bullet for every matrix `U`, and keeping unitarity for the last clause, covers the use in 2.6.

## N01 — The code span `(Equiv.prodComm ι ι).permMatrix ℂ` does not elaborate

In the Conventions (line 75) and in the Mathlib contracts: `Equiv.prodComm ι ι` has type `ι × ι ≃ ι × ι`, on which dot notation looks for `Equiv.permMatrix`; `Equiv.Perm.permMatrix ℂ (Equiv.prodComm ι ι)` elaborates at the pin.

## N02 — Some `*Needs:*` lines do not match what their sections use

1.0 and 2.0 have no `*Needs:*` line, although the facts of 2.0 use `Matrix.det_mul`, `Matrix.det_apply` and `Matrix.kroneckerPower_mul`. The line of 2.5 covers two statements with different needs: Brillouin's theorem needs 2.4 only, its clause "at every local minimiser of 1.2" needs 1.2, which the line and the Dependencies paragraph omit, and 1.3, 2.1, 2.2 and the spectral theorem serve Lieb's inequality alone. The line of 2.4 holds a prose item ("the Conventions on symmetrisation"), and that of 2.6 omits `Matrix.kroneckerPower`, which its second paragraph uses.

## N03 — "(no open copy read)" in the References describes the drafting

"Attributed without locators" says what a reader needs; the parenthesis could go.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| 1.0 definitions, `J`, `K`, `F`, `E`, `W` | `n = 3`, `V = Pₐ`, `T = diag(0,0,1)`; `n = 2`, `V = −Pₐ`, `γ = ½` | `J − K = tr γ − γ`; `F = diag(0,1,2)`, `diag(1,1,3)`; `W(e₀,e₁) = 1`; `E(½) = −¼` | as stated |
| 1.0 partial-trace forms | entries of `V(1 ⊗ γ)`, `V Ex (1 ⊗ γ)` at `((p,k),(r,k))` | `∑ₛ V(p,k)(r,s)γ s k`; `∑_b V(p,k)(b,r)γ b k` | equal `J`, `K` |
| 1.1 expansion and replacement | `V` with one entry `V(0,1)(0,1) = 1`, `γ = e₀e₀*`, `δ = e₁e₁*`; then add `V(1,0)(1,0)` | left `½`, right `0`; then `1` and `1`; `½ re Q(δ,δ) = −W` | Check true; symmetry needed |
| 1.2 `commute_fockOperator_iff`, HF equations | `T = [[0,1],[−1,0]]`, `V = 0`, `N = 1` | `re⟨x,Tx⟩ = 0` for all `x`; `[T, e₀e₀*] ≠ 0`; `f′(0) = 2 re(c⟨x,Fy⟩)` | Hermiticity needed, route sound |
| 1.3 Lieb's principle (both parts) | `V = −Pₐ`, `n = 2`, `N = 1`; `V = T = 0`; `n = 1` | `E(½) = −¼ < 0 = E(P)`; `½·1` minimises; `g(s) = s·re tr(FD) − s²W` | hypotheses sharp; holds |
| 1.4 gap and no unfilled shells | `V = Pₐ`, `T = diag(0,0,1)`, `N = 1, 2`; `V = −Pₐ`, `T = diag(0,1)`; `N = 0, n`; `v = 0` | `E(P) = tr(TP) + 1`, unique minimiser; `F = 0`, `W = −1`, `0 − 1 ≤ 0` | as stated |
| 2.0 `slater`, `oneRDM`, Hamiltonian | `N = 0`; `N = 2` | `slater = 1`; `Φ = (φ₀⊗φ₁ − φ₁⊗φ₀)/√2`; row permutation gives `sign σ` | consistent |
| 2.1 overlap, span, exterior power | `(n,N) = (3,0), (2,3), (0,1)` | `1 = 1`; `0 = 0` (rank ≤ 2 Gram); empty sum `0`; dimension `C(n,N)` | holds |
| 2.2 Pauli, `oneRDM_slater` | `e₀⊗e₀`, `n = N = 2`; `N = 0` | `oneRDM = 2e₀e₀*`; `γ(p,q) = ∑ⱼ φⱼ(p) conj φⱼ(q)`; `0 = 0` | convention matches `orbitalDensity` |
| 2.3 Coleman, extreme points | `N > n`; `n = N = 0`; `λ = (3/4,1/4,1,0)` | both sides false; both true; midpoint of `(1,0,1,0)`, `(½,½,1,0)` | holds |
| 2.4 Slater–Condon | `N = 2`, no symmetry of `V`; `i = 1, j = 0`; `a = b` | energy: both sides `½(⟨01|01⟩ + ⟨10|10⟩ − ⟨01|10⟩ − ⟨10|01⟩)`; double: sign consistent; `0 = 0` | holds; exchange symmetry needed for single, double |
| 2.5 Brillouin | `N = 0`, `N = n` | both sides trivially true | holds |
| 2.6 Thouless | `N = 0`; uniqueness | `X = 0`, `c = 1`; overlap matrix identity except row `i`, value `⟨a, Xφᵢ⟩` | holds |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Examples | OperatorTheory/Majorization MAJ-A27 | yes, on main | yes (Ky Fan trace inequality) | Example only |
| Layer 2 Examples | OperatorTheory/PrincipalAngles Part A | yes, on main | yes | Example only |
| Scope and ownership | QuantumFoundations §6.2, §6.4 | yes, on main | yes (fermionic sector; CAR occupation basis) | no target rests on it |
| Scope and ownership | OperatorAlgebraDynamics D8 | yes, on main | yes | no target rests on it |

- Source locators: 18 read at their place in 4 texts (Bach 2022; Bach–Lieb–Loss–Solovej; Bach–Lieb–Solovej; Cancès–Le Bris); all support the statements; 6 page numbers of the first are off by one (C02).
- Library declarations opened at the pins: 11 of Tau Ceti (among them `Matrix.det_mul_eq_sum_prod_mul_det_submatrix` in `LinearAlgebra/Matrix/Divisibility.lean`, `Matrix.kroneckerPower_apply`, `Matrix.partialTraceRight_apply`, `TauCeti.mem_convexHull_range_comp_perm_iff`) and 22 of Mathlib; all exist with the stated content.
- Cross-roadmap citations resolved on main: 5.
- Automatic checks: all passed. Dependency check: `depcheck: 91 roadmaps, 372 edges, 0 problem(s)`. The section check is unavailable in this checkout.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (20). One-tactic probe (`simp`, `rfl`, `simp` with the definitions unfolded) closes none of the 20 theorems. The elaborated types of the 37 declarations were compared with the README; the binders reported as dropped are unused `Fintype`/`DecidableEq` instances of definitions, no hypothesis.
- Headline theorems (Hartree–Fock equations, Lieb's principle, no unfilled shells, Coleman's theorem) are all stated in `Suggested.lean`; no padding.
- Duplication: no Slater determinant, one-particle density matrix or Hartree–Fock object in the pinned Mathlib or Tau Ceti, nor in another roadmap on main or open.
- Filed text: none found.

Downstream use: Lieb's variational principle (Summary; density-matrix functionals), 5 clauses: `T`, `V` arbitrary → matrices; nonnegative on antisymmetric vectors → `IsNonnegOnAntisymm`; admissible `γ` → `IsAdmissible`; rank-`N` projection → `IsRankProjection`; `E` → `hfEnergy` (1.0). Stated in Lean as `exists_isRankProjection_hfEnergy_le`.

Downstream use: Coleman's theorem (Summary), 4 clauses: fermionic state → `IsFermionicState`, `antisymmSubmodule`; one-particle density matrix → `oneRDM`; admissible → `IsAdmissible`; route → 2.2 and Tau Ceti `TauCeti.mem_convexHull_range_comp_perm_iff`. Stated in Lean.

Downstream use: Slater–Condon rules (configuration interaction), 5 clauses: orthonormal `φ` → `IsOrthonormal`; `Φ` → `slater`; `H` → `manyBodyHamiltonian`; replaced orbital → `Function.update`; `F(γ)` → `fockOperator`, `orbitalDensity`. Stated in Lean.

Overlap check: read QuadraticMajoranaHamiltonians, RelativisticQuantumFieldTheory, TraceInequalitiesAndQuantumEntropy (and QuantumFoundations §§6.2, 6.4, OperatorAlgebraDynamics D8); nothing shared.

Source independence: 8 passages compared with 4 sources (the statements and routes of 1.2, 1.3, 1.4, 2.2, 2.3, 2.5 and two docstrings), none shared; largest share Bach 2022, 7 of 18 locators; contents compared with Bach 2022 (Fock space and density matrices, then Lieb's principle, then representability and generalised theory): independent, the roadmap puts the matrix theory first.

Research link: the headlines are Lieb's variational principle (Lieb 1981), the closed-shell theorem of Bach, Lieb, Loss and Solovej (1994) and the N-representability of one-particle density matrices, the base of generalised Hartree–Fock theory (Bach, Lieb and Solovej 1994) and of self-consistent-field convergence theory (Cancès and Le Bris 2000); rests on the sources read.

Scope: mainstream mathematics — headline targets in Bach–Lieb–Loss–Solovej, Phys. Rev. Lett. 72 (1994), and Bach–Lieb–Solovej, J. Stat. Phys. 76 (1994) (journal reference and DOI on the arXiv pages), Cancès–Le Bris, M2AN 34 (2000) (Numdam copy); Bach's 2022 survey is an arXiv preprint beside them. No cited author matches the pull request's author.

## Not verifiable

- Lieb, Phys. Rev. Lett. 46 (1981), and Coleman, Rev. Mod. Phys. 35 (1963): not read (paywalled); the README attributes to them without locators, and the statements were checked against Bach 2022 and Bach–Lieb–Solovej instead.
- The attributions by name to Koopmans, Slater, Condon, Brillouin and Thouless: no text read; the statements are proved in the README and were checked there.
- The section check: unavailable in this checkout, not run.

## Source issues

- **Misprint** in Bach 2022 (arXiv:2209.10189v1) at eq. (II.24), printed p. 11: the source says the two-particle density matrix pairs two creators with the annihilator of `g₂` twice; it should be the annihilators of `g₂` and `g₁`; affects nothing.
- **Misprint** in Bach–Lieb–Loss–Solovej (arXiv:cond-mat/9307066v1) at the definition of `h_k`, p. 4: the source says the one-body term is the kinetic energy minus `U`; it should be plus `U`, as in the operator of eq. (4), p. 3; affects nothing.

## For the human reviewers

- **Scope.** The source with most locators, Bach's survey arXiv:2209.10189v1, shows no journal reference on its arXiv page; the headline theorems are also in the two refereed Bach–Lieb–(Loss–)Solovej papers.
- **Licence.** README (Scope and ownership) names LeanPool, LiebThirring, FQChem and PhysLean as having Slater determinants and says nothing is taken from them; this review did not open those repositories.
