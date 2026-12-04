# Review of EngineeredSpinChainsAndPerfectStateTransfer (pull request #3542 at 2d2c3bc)

**Verdict:** needs changes

**Summary.** Needs changes, for one sentence: the Example that closes Layer 2 asserts mirror parity of eigenvectors for every Jacobi matrix, which the roadmap's own Check of 2.2 refutes; adding "persymmetric" repairs it. Every stated theorem (1.2, 2.1, 2.2, 3.1–3.4, 4.1–4.4), every Check and every route was recomputed and holds, the Lean file elaborates with `sorry` as the only warning, and all locators into Kay's review were read and support the statements. There are two small corrections and one format note, none blocking; the human reviewers are asked about the single-source scope.

## R01 (P2) — The Example of Layer 2 claims a symmetric eigenvector for the largest eigenvalue of every Jacobi matrix, which is false without persymmetry.

The Examples of Layer 2 (line 202) say "The largest eigenvalue `l n` always has a symmetric eigenvector, and `l (n − 1)` an antisymmetric one (for `n ≥ 1`)", with no hypothesis, in a layer whose first target (2.1) is about all Jacobi matrices. A reader who takes the sentence as written gets a false statement.

The roadmap's own negative control in the Checks of 2.2 (line 197) is the counterexample: `jac (1, −1) (1)` has eigenvalues `±√2`, and the eigenvector of the largest one, `√2`, is `(1 + √2, 1)` (first row `1 + √2 + 1 = √2(1 + √2)`, second row `1 + √2 − 1 = √2`), which is not symmetric; the eigenvector of `−√2` is `(1 − √2, 1)`, not antisymmetric.

The smallest change: "For a persymmetric Jacobi matrix, the largest eigenvalue `l n` has a symmetric eigenvector, and `l (n − 1)` an antisymmetric one (for `n ≥ 1`)", and drop "always".

## C01 — The docstring of 3.4 attributes the equivalence to Kay's Lemma 5, which states one direction only.

In `Suggested.lean` the docstring of `forall_diag_eq_zero_iff` (line 144) reads "Kay, Lemma 5: a persymmetric Jacobi matrix has zero diagonal if and only if its spectrum is symmetric about `0`". Kay's Lemma 5 (§2.3) says only that a symmetric spectrum gives zero fields for the solution of the inverse problem; the README (3.4) says this correctly ("for the 'if' direction"). Write the docstring the same way, for example "the 'if' direction is Kay, Lemma 5".

## C02 — The hypothesis `hn : Odd n` of the coupling bound follows from `hi`.

In `le_middle_coupling_of_isPST` (line 166) the binder `hi : 2 * (i : ℕ) + 1 = n` already gives `Odd n`, so `hn` adds nothing and a caller must supply it twice. Either drop `hn`, or keep it and say in the docstring that it is there for readability.

## N01 — Two Mathlib names in the `*Needs:*` lines of 2.1 lack their namespace.

`mulVec_eigenvectorBasis` and `charpoly_eq` (lines 144–145 and 166) are `Matrix.IsHermitian.mulVec_eigenvectorBasis` and `Matrix.IsHermitian.charpoly_eq`, as the supplier contracts write them.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.1 `IsPST`, Checks | 2 sites `jac (b,b) (a)`; 3 sites couplings `a`; 1 site | entry `(1,0)` = `−i e^(−itb) sin(at)`; entry `(2,0)` = `(cos(√2at) − 1)/2`, `−1` at `π/(√2a)`; `e^(−itb)` modulus 1 | agree with README | none |
| 1.2 PST ⇒ persymmetric | `jac (1,−1) (1)`; walk counts `k = 1` | `J² = 2`, entry `(1,0)` = `−i sin(√2t)/√2`, modulus ≤ 0.707; `K²₀₀ = b₀² + a₁²`, `K³₀₀ = b₀³ + 2a₁²b₀ + a₁²b₁` | holds; route's induction checked for `k = 0, 1, general` | none |
| 2.1 simple spectrum, end product | `jac (0,0,0) (1,1)` at `x = √2, 0`; `n = 0`; `v = 0`; `jac (0,0) (0)` | `1·1·4 = 4 = 1·4`; `1·(−1)·(−2) = 2 = 1·2`; `v₀² = v₀²`; `0 = 0`; `χ = X²` double root | holds; adjugate sign `(−1)^n·(−1)^n a₁⋯aₙ` checked | none |
| 2.2 mirror parity | `jac (0,0,0) (1,1)`, `k = 0,1,2`; `jac (1,−1) (1)` | signs `+,−,+` = `(−1)^(2−k)`; `(1+√2, 1)` not symmetric | holds; `n − k` in ℕ safe since `k ≤ n` | none |
| Layer 2 Examples | `jac (1,−1) (1)` | largest eigenvalue `√2`, eigenvector `(1+√2, 1)` | sentence false as written | R01 |
| 3.1 criterion | `jac (0,0,0) (3/5,4/5)` at `t = π`; `jac (0,0,0) (1,1)`; `t = 0`; `n = 0`; `t < 0` | `χ = X³ − X`, entry `(2,0)` = `(12/25)(cos t − 1)`, modulus ≤ 24/25; gaps `√2`; both sides false; both true; `m` negative allowed | holds both directions | none |
| 3.2 mirror form | Krawtchouk `n = 1`, `n = 2` at `π` | `cos(π/2) − i sin(π/2)σₓ = −iR`; entry `(2,0) = −1`, `γ = e^(−iπ) = −1` | holds | none |
| 3.3 design by spectrum | `l = (−1,0,1)`, `t = π`; gaps `1, 2`; `n = 0`; `t = 0`, `n ≥ 1` | `jac (0,0,0) (1/√2,1/√2)`, `χ = X³ − X`; `2π` even, no PST; `J = (l₀)` unique; hypothesis false, vacuous | holds | none |
| 3.4 fields | `jac (1,0,1) (1,1)`; `jac (1,−1) (1)`; `n = 0` | `χ = (X−1)(X−2)(X+1)`, not symmetric; `χ = X² − 2` symmetric, diagonal nonzero; `−X − b` vs `−X + b` | holds; persymmetry needed for "if" | C01 (docstring) |
| 4.1 Krawtchouk spectrum | `n = 1, 2, 3, 4`; variant `√(k(n−k))/2` at `n = 2` | `X² − 1/4`; `X³ − X`; `X⁴ − (5/2)X² + 9/16`; `X⁵ − 5X³ + 4X`; variant couplings `1/2, 0` | holds; quotient coefficients `√((w+1)(n−w))/2` recomputed | none |
| 4.2 Krawtchouk PST | `n = 1, 2` at `π`; `t = 2π`; `n = 0` | `−i`; `−1`; `γ²·1` has entry `(n,0) = 0`; one site PST at all `t` | holds, `n ≥ 1` needed | none |
| 4.3 coupling bound | `n = 1`; `n = 3` Krawtchouk at `π`; trace identity | `a ≥ π/(2t)`; middle `√4/2 = 1 = 4π/(4π)`; `tr(RJ) = 2J_mid = Σ(l_(2j+1) − l_(2j))`, `(n+1)/2` gaps | holds | C02 |
| 4.4 sharpness | `n = 3`, `n = 2` at `t = π`; `n = 0` | couplings `√3/2, 1, √3/2`, max `1`; `√2/2 < 3/4`; entry `0 ≤ π/(4t)` and PST | holds | none |
| Copied definitions | `jacobiMatrix`, `jac`, `IsJacobi`, `IsPersymmetric`, `unitaryEvolution`, `amplitude`, `HasPSTAt` | bodies identical to main (first) and to the open heads of the two suppliers (six) | verbatim | none |

- Downstream use: the criterion `isPST_iff` (Summary, first headline), 5 clauses: Jacobi matrix → FiniteJacobiMatricesAndInverseSpectralProblems 1.1 (copied `IsJacobi`); sorted spectrum `StrictMono l`, `charpoly = ∏` → 2.1; `IsPST` → SpectralQuantumWalks Layer 2 `HasPSTAt` via 1.1; persymmetry → FiniteJacobiMatricesAndInverseSpectralProblems 3.1 (copied); gap condition → Mathlib `Real.pi`, integers.
- Downstream use: `isPST_krawtchoukChain_iff` (Summary, third headline), 3 clauses: `krawtchoukChain` → 4.1; `n ≥ 1` → stated; odd multiples of `π` → Mathlib. A scratch statement composing 2.1 and 3.1 (PST gives a sorted spectrum with persymmetry and the gap condition) elaborated with no extra binder.
- Source locators checked against the text: 12 of 12, all in Kay2010 (Lemma 2 at line 288, Lemma 3 at 339 and the mirror remark at 356, Lemma 4 at 380, (4) at 396, §2.3 at 407–413, Lemma 5 at 456, (6) at 518, the hypercube argument at 526–546, §2.5.1 at 561–588).
- Library declarations opened at the pin: 18 Mathlib names of the supplier contracts resolved with `#check` (among them `Matrix.exp_conj` and `Matrix.exp_diagonal` in `Mathlib/Analysis/Normed/Algebra/MatrixExponential.lean`, `Matrix.det_of_isUpperTriangular` in `Mathlib/LinearAlgebra/Matrix/Block.lean`, `Lagrange.eval_nodal_derivative_eval_node_eq`, `Complex.exp_eq_one_iff`); `TauCeti.krawtchouk` in `TauCeti/InformationTheory/Coding/Krawtchouk.lean`.
- Cross-roadmap citations resolved: FiniteJacobiMatricesAndInverseSpectralProblems 1.1, 3.1, 3.2 (`existsUnique_isPersymmetric`, same statement) at its open head; SpectralQuantumWalks Layers 0, 2, 6, 7 and its `unitaryEvolution_unitary`, `hasPSTAt_iff_exists_phase` at its open head; SpecialFunctionsOrthogonalPolynomialsGeneral 1.3 on main; OscillationMatricesAndSmallVibrations 3.2 at its open head; SpecialFunctionsSU2MatrixElements and DelsarteTheoryOfCodesAndDesigns on main.
- Dependency check output: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates, 11 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `simp` with all nine definitions unfolded, `infer_instance`, `aesop`) closed none of the 11 theorems. Elaborated signatures compared with the README statements: same generality, no binder lost.
- Duplication by object: FiniteJacobiMatricesAndInverseSpectralProblems proves simple eigenvalues inside the route of its 1.1 and states no such target, so 2.1 restates nothing; OscillationMatricesAndSmallVibrations 3.2 states sign-change counts, not the reversal parity of 2.2; SpectralQuantumWalks states no criterion for Jacobi chains, no Krawtchouk chain and no coupling bound. The pinned Mathlib and Tau Ceti have no perfect state transfer, persymmetric matrix or Krawtchouk chain.
- Overlap check: read FiniteJacobiMatricesAndInverseSpectralProblems, SpectralQuantumWalks, KrylovMethodsAndOrthogonalPolynomials; Jacobi and persymmetric matrices and the persymmetric inverse problem are owned by FiniteJacobiMatricesAndInverseSpectralProblems, the evolution and `HasPSTAt` by SpectralQuantumWalks, `jacobiMatrix` by SpecialFunctionsOrthogonalPolynomialsGeneral, all cited and copied verbatim; nothing else shared.

Source independence: 9 passages compared with 1 source (the routes of 1.2, 3.1, 3.4, 4.1 and 4.3, the statements of 3.3 and 4.2, the Summary and the docstrings), none shared beyond formulas; largest share Kay2010, 12 of 12 locators; contents compared with Kay2010 §2.1–§2.5: independent (Layer 1 ↔ part of §2.2, Layer 2 ↔ nothing, Layer 3 ↔ rest of §2.2 with §2.3, Layer 4 ↔ §2.4 with §2.5.1; the order is forced by the `*Needs:*` lines of 3.1, 3.3, 4.2 and 4.3).

Research link: The headline targets are Lemmas 2, 3 and 5, equations (4) and (6) and the coupling bound of §2.5.1 of A. Kay's review (arXiv:0903.4274v3), which attributes the bound to M.-H. Yung (2006); rests on the README's reference and on Kay2010 as read.

## Not verifiable

- The descriptions of the three public Lean developments under "Prior formalization" (Graphplay, spectral-eclipse-frontier, qatlib: file names, declaration names, licences, commits): the repositories were not opened in this review.
- The numbering of the journal version of Kay's review: only arXiv v3, the version the README cites, was read.

Automatic checks set aside as false positives: the citation resolver's two unresolved names are declarations of an external repository credited under "Prior formalization", not claims about the pinned libraries.

## Source issues

- **Misprint** in Kay2010 at §2.2, equation (4): the source says the integers `m_n` in the gap condition are positive; it should be non-negative, since the analytic chain of §2.4 has all gaps equal to `π/t₀`; affects nothing.
- **Misprint** in Kay2010 at §2.2, the recursion after the proof of Lemma 3: the source writes the field and the lower coupling with the eigenvalue index `n`; it should be the site index, `B_m` and `J_(m−1)`; affects nothing.
- **Misprint** in Kay2010 at §2.3, end of the proof of Lemma 5: the source says the moment of order `2m + 1` introduces `B_m` with coefficient `J₁² ⋯ J_(m−1)²`; it should be `B_(m+1)` with coefficient `J₁² ⋯ J_m²`; affects nothing.
- **Misprint** in Kay2010 at §2.4, equation (6) and the display after it: the source sums the couplings to `N` and lets `N − 1` qubits evolve to a state of `N` qubits; it should be a sum to `N − 1` and a state of `N − 1` qubits; affects nothing.
- **Misprint** in Kay2010 at §2.5.1, last display: the source gives the largest coupling of the analytic scheme as `N/(4t₀)`; it should be `Nπ/(4t₀)`, as the inequality before it shows; affects nothing.

## For the human reviewers

- Scope: all 12 source locators go to one text, a review article in quantum information (Kay2010, read as arXiv:0903.4274v3); the Summary says the roadmap proves "the classical description of these chains given in Kay's review".
- Licence: the README's "Prior formalization" describes three public Lean repositories and says nothing is taken from them; they were not opened in this review.
- Suppliers: two of the three supplier roadmaps (FiniteJacobiMatricesAndInverseSpectralProblems, SpectralQuantumWalks) are open pull requests adding new roadmaps; seven definitions are copied verbatim from the suppliers into `Suggested.lean`.
