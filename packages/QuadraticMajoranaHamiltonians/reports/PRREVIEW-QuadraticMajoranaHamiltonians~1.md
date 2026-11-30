# Review of QuadraticMajoranaHamiltonians (pull request #3249 at 1661639)

**Verdict:** needs changes

**Summary.** Changes are needed, for three reasons, none of which is a false formula: every identity, sign and worked value I recomputed is correct. The Pfaffian, with its congruence rule and Cayley's identity, already has an owner on main (RandomMatrices §8.5), which the README misdescribes; three statements about the two exactly solved points of the chain drop a hypothesis (`μ ≠ 0`, `w ≠ 0`, `N ≥ 2`); and two headline theorems that can be stated at the pins are missing from `Suggested.lean`. There are five small corrections and four format notes, and four points for the human reviewers (scope, an unreachable source, a paywalled source, where the Pfaffian should live).

## R01 (P2) — The Pfaffian, its congruence rule and Cayley's identity are already planned by RandomMatrices §8.5 on main, so two roadmaps own them

A reader of the two roadmaps finds the same object developed twice, and an implementer does not know which statement to build. The README's "Scope and ownership" says (line 560) "No merged roadmap owns it. RandomMatrices §8.5 lists Pfaffian point processes as a subject and names no Pfaffian declaration", and the overview (line 45) says RandomMatrices "can take them from Layer 1". On main, `TauCetiRoadmap/RandomMatrices/README.md` §8.5 (line 1112) opens "Develop Pfaffians, de Bruijn integration, skew-orthogonal Hermite kernels and Fredholm Pfaffians", and its Checks (lines 1125–1128) state the `2 × 2` and `4 × 4` values with `Pf² = det` and the rule `Pf(BABᵀ) = det B · Pf A` with a worked instance. Those are 1.1's `pfaffian_fin_four`, 1.2's `pfaffian_mul_mul_transpose` and `det_eq_pfaffian_sq`. A roadmap on main is earlier than an open one, so the citation runs from here to §8.5, not the reverse.

Smallest change: in "Scope and ownership", replace the two sentences about RandomMatrices by a correct one (§8.5 plans the Pfaffian of a skew matrix with these two identities), cite RandomMatrices §8.5 as the owner in 1.1–1.2 and in the supplier contracts, and say in one clause what Layer 1 adds to it (the matching-sum definition over a commutative ring and a finite linear order, the row expansion, the block forms and `pfaffian_bipartiteSkew`). Drop "can take them from Layer 1" from the overview and the RandomMatrices entry of "Downstream consumers". If the author would rather have the algebra owned here, that is a revision of RandomMatrices §8.5 and a decision for the maintainers (see the last section); this text cannot assert it.

## R02 (P2) — Three statements about the two exactly solved points fail when `H = 0` or `N = 1`

The overview (lines 26–28) says "at `μ = 0`, `Δ = w` the two end generators `c_1` and `c_2N` drop out of `H`, so the ground space has dimension `2` … at `w = Δ = 0` the ground state is unique". At `w = 0` in the first case and at `μ = 0` in the second, `H = 0` and the ground space is the whole space, of dimension `2^N`. Section 5.2 has the hypotheses (`w ≠ 0` in `kitaev_sweetSpot_groundSpace`, `μ ≠ 0` in `kitaev_trivial`); the overview drops them.

In 5.2 itself, `kitaev_sweetSpot_groundSpace` (line 426) is stated "for `N ≥ 1`, `w ≠ 0`" and ends "the next eigenvalue is `2|w|` higher". For `N = 1` the Hamiltonian is `0` (the sum in `kitaev_sweetSpot` is empty, and 5.2's own characteristic polynomial is `X²`), so there is no next eigenvalue. The same clause of `kitaev_trivial` ("the next eigenvalue is `|μ|` higher") has no stated bound on `N` and fails for `N = 0`.

Smallest change: add "for `w ≠ 0`" and "for `μ ≠ 0`" to the two overview clauses; state the gap clause of `kitaev_sweetSpot_groundSpace` for `N ≥ 2`, and that of `kitaev_trivial` for `N ≥ 1`.

## R03 (P2) — Two headline theorems that are statable at the pins are absent from `Suggested.lean`

`Suggested.lean` is what the finished roadmap is tested against, and its module docstring names only the adjoint and bivector targets as left out. The overview's second headline ends (line 18) "The least is `−½ Σ_k ε_k`, and it is attained on a space of dimension `2^z`", which is 4.2's `finrank_groundSpace_quadraticHamiltonian`; the first Kitaev headline is that at `μ = 0`, `Δ = w` the ground space has dimension `2` and contains one state of each parity, which is 5.2's `kitaev_sweetSpot_groundSpace`. Neither is in the file: it has the characteristic polynomial of `ρ H_A` and the formula `kitaev_sweetSpot` for `H`, and stops there.

Both are statable with what the file already declares. I elaborated, on a copy, the statement that `Module.finrank ℂ` of `Module.End.eigenspace (Matrix.toLin' (ρ (quadraticHamiltonian A))) (−½ Σ ε_k)` equals `2 ^` the number of `k` with `ε k = 0`, under the hypotheses of `charpoly_jordanWigner_quadraticHamiltonian`: it elaborates with `sorry` as the only warning. The sweet-spot statement is the same eigenspace with `A = kitaevMatrix N w 0 w`, `finrank = 2`, plus the two eigenvalues of `ρ (parityElement N)` on it. Smallest change: state these two, or say in the module docstring why each is not stated.

## C01 — Several Tau Ceti declarations that the README and the module docstring say are "not at the pin" are at the pin

"Exact supplier contracts" (line 613) says "All of the following are in Tau Ceti's main branch and none is at the roadmap's pin", and the module docstring gives this as the reason for unfolding the perfect-matching predicate and for omitting the bivector comparison. At the pinned Tau Ceti (`2fd255d`): `TauCeti.IsPerfectMatching` and `TauCeti.PerfectMatching` are in `TauCeti/Combinatorics/Enumerative/PerfectMatching.lean` (lines 97, 129); `Matrix.isSquare_det_of_transpose_eq_neg_of_diag_eq_zero` in `TauCeti/LinearAlgebra/Matrix/Determinant/Skew.lean` (line 62); `CliffordAlgebra.bivector`, `bivector_eq_ι_mul_ι_of_isOrtho` and `bivectorExterior` in `TauCeti/LinearAlgebra/CliffordAlgebra/Bivector/Basic.lean` (lines 88, 111, 197); `CliffordAlgebra.bivectorEquivSo` and `ι_bivectorEquivSo_mulVec` in `TauCeti/LinearAlgebra/CliffordAlgebra/StandardBivector.lean` (lines 407, 446). Not at the pin, and present on Tau Ceti's main branch: the `TemperleyLieb/EvenClifford` file (`cliffordForm`, `majorana`, `cliffordAdjoint`), `PerfectMatching.weight` with its row expansion, `exists_orthonormal_apply_eq_smul_of_skew`, `BrauerDiagram.skewArcProd`.

Say which are at the pin and which are not. `pfaffian` can then sum over `TauCeti.PerfectMatching α` (with `import TauCeti.Combinatorics.Enumerative.PerfectMatching`, which I built and imported on a copy). For `quadraticHamiltonian_eq_bivectorExterior` the stated reason is wrong; if it stays out, give the true one. My own attempt to state it against the copied `cliffordForm` did not find the Lie algebra instance on `⋀² (Fin m → ℂ)`, so it may be that the copy, not the pin, is the obstacle. The identity itself is right: with `bivector a b = ½(ab − ba)` and `bivectorEquivSo` sending `e_l ∧ e_k` to `2(E_lk − E_kl)`, the right side is `(i/4) Σ A_lk c_l c_k`.

## C02 — The real skew normal form has a roadmap owner on main that Layer 2 does not name

"Scope and ownership" says the normal form of commuting skew-adjoint operators "is in Tau Ceti; 2.1 is its matrix form for one operator", and names no roadmap. On main, CalibratedGeometry §4.2 (`TauCetiRoadmap/CalibratedGeometry/README.md`, line 608) says "Construct the real skew normal form and its Pfaffian/volume comparison here". Name CalibratedGeometry §4.2 beside the Tau Ceti theorem, in the scope paragraph and in the `*Needs:*` line of 2.1, so that 2.1 and `IsNormalForm.pfaffian_eq` read as the matrix form of a result owned there.

## C03 — Two sentences of the pull request's description are contradicted by main and by the pin

"The Pfaffian is owned here. I found no merged roadmap that owns it: RandomMatrices §8.5 lists Pfaffian point processes and names no declaration" is contradicted by §8.5 on main (R01). "`majorana`, `cliffordAdjoint`, `PerfectMatching`, the skew normal form and `bivectorEquivSo` are in Tau Ceti's main branch and are not at the roadmap's Tau Ceti pin" is wrong for `PerfectMatching` and `bivectorEquivSo` (C01). Text that would be right: "RandomMatrices §8.5 plans Pfaffians with `Pf(BABᵀ) = det B · Pf A` and `Pf² = det`; Layer 1 cites it and adds …", and "`majorana`, `cliffordAdjoint`, `PerfectMatching.weight` and the skew normal form are not at the pin; `PerfectMatching` and `bivectorEquivSo` are". The description also says a run with `import Mathlib` was not attempted: I made one, and the file elaborates with 29 `sorry` warnings and nothing else.

## C04 — `pfaffian_fin_four` computes a small value

It expands the definition on four indices, which is the formula already given in the Conventions. As a target it asks an implementer for little, but it does fix the sign of the crossing term. If that is its purpose, say in its docstring that it is a sanity check of the sign convention against Kitaev's example after (20); otherwise it can live in the README alone.

## C05 — `orthogonalMap_quadraticHamiltonian` carries a skew hypothesis that 3.3 does not state and the identity does not need

README 3.3 states `α_W(H_A) = H_{Wᵀ A W}` with no condition on `A`; the Lean statement assumes `Aᵀ = −A`. Expanding, `α(H_A) = (i/4) Σ A_lm W_lk W_mn c_k c_n` for any real `A` and any `α` with the stated values on generators, so the hypothesis can go. In `charpoly_jordanWigner_quadraticHamiltonian` and `groundState_parity` the hypothesis `Aᵀ = −A` follows from `IsNormalForm A W ε` (the right side is skew and `W` is invertible), so it is redundant there too.

## N01 — `Suggested.lean` imports eight `Mathlib.<submodule>` lines

The file form is the single line `import Mathlib` (then individual `TauCeti.*` modules). With that one line in place of the eight the file elaborates unchanged.

## N02 — Twenty names in code font are declared nowhere

For example `pfaffian_succ_row`, `pfaffian_submatrix_perm`, `pfaffian_fromBlocks_offDiagonal`, `IsNormalForm.charpoly_transpose_mul_self`, `quadraticHamiltonian_injective`, `dispersion_eq_zero_iff`, `charpoly_kitaev_sweetSpot`. A reader who searches for them finds nothing and cannot tell a proposed name from a declared one. Say once that bullets of the form `name : statement` carry proposed names unless `Suggested.lean` declares them, or write the undeclared ones in prose.

## N03 — Some sentences describe the state of the libraries and of other pull requests at the time of writing

"are in Tau Ceti's main branch and none is at the roadmap's pin", "roadmap targets, not yet in Tau Ceti", "The open roadmap HartreeFockTheory", "No merged roadmap owns it", "once `CAR(ℂ^N) ≃ M_(2^N)(ℂ)` is in Tau Ceti". These go out of date; state the supplier and what is assumed of it instead.

## N04 — In 1.3 the block matrices are said to live on `α ⊕ₗ β`, but `Matrix.fromBlocks` is indexed by `α ⊕ β`

Say that the matrix is reindexed along `toLex`, so that the order used by `pfaffian` is the lexicographic one.

## Questions for the author

- 3.4 cites [LSM, (2.8)] for the anticommutation relations and [LSM, Appendix A, (A-7)] for the pairing identity; 2.2 cites [LSM, (A-8)]; 4.1 cites [LSM, (2.5)]. Are these the equation numbers of the Annals of Physics article? I could not read it (paywalled), and the description says (A-10)–(A-12) were garbled in the copy used. Which copy was read?
- 1.1–1.3 and 2.1 cite Haber's notes for (12), Theorems 1, 3, 4, §2 and (16). The host of the URL in the References did not answer on two attempts. Is the off-diagonal block formula there stated with the sign `(−1)^(n(n−1)/2)` for the block order used in 1.3?

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Definition (`pfaffian`, crossings) | `Fin 4`, three matchings; empty type; odd size | crossings 0, 1, 0 → `A01A23 − A02A13 + A03A12`; empty: 1; odd: no matching, 0 | agrees with Conventions and Kit (20) example | C04 |
| 1.1 Check | rows `1,2,3; 4,5; 6` | `1·6 − 2·5 + 3·4 = 8`; unsigned 28; `8² = 64` | true | none |
| 1.2 Congruence | `2 × 2`, `A01 = a`, any `B` | `(BABᵀ)01 = a(B00B11 − B01B10) = a·det B` | true; sign kept for `det B < 0` | R01 (owner) |
| 1.2 Cayley, `pfaffian_submatrix_perm` | `2 × 2`; permutation matrix | `det = a²`; `det P = sign σ` | true | R01 |
| 1.3 Block forms | `n = 1, 2` off-diagonal; `N = 1, 2` bipartite | `n = 2`: `−M00M11 + M01M10 = −det M`; bipartite `N = 2`: `M00M11 − M01M10 = det M` | true; sorting permutation has `n(n−1)/2` inversions | N04 |
| 2.1 `exists_isNormalForm` | `N = 0`; `A = 0`; sign of `ε` | empty; `W = 1, ε = 0`; negating `p_k` flips `ε_k` and `det W` | true | C02 |
| 2.2 What the normal form determines | `Pf(WAWᵀ) = det W·Pf A = Π ε`; `A = bipartiteSkew M` | `Pf A = det W·Π ε` (`det W = ±1`); `charpoly(−A²) = charpoly(MMᵀ)·charpoly(MᵀM) = Π(X − ε²)²` | true; `IsNormalForm` forces `A` skew | C05 |
| 3.1 The quadratic Hamiltonian | `[c_l c_m, c_k] = 2δ_mk c_l − 2δ_lk c_m`; `m = 2` | `[H_A, c_k] = −i Σ A_kl c_l`, so `[H_A, c(v)] = i c(Av)`; `[H_A, H_B] = i H_{AB−BA}`; `m = 2`: `−(iμ/2)c1c2 = −μ(a†a − ½)` | true; symmetric `A` gives `(i/4) tr A` | none |
| 3.1 bivector comparison | pinned `bivector`, `bivectorEquivSo` normalisations | `symm A = Σ_{l<k} (A_lk/2) e_l∧e_k ↦ (1/4) Σ A_lk c_l c_k` | true | C01 |
| 3.2 Parity | one factor; `N = 0` | `(−i c1c2)² = 1`; `(−i c1c2)† = −i c1c2`; factor containing `l` anticommutes, others commute | true | none |
| 3.3 Change of generators | reflection `c_1 ↦ −c_1`; general `W` | `P ↦ −P = det W·P`; `α(H_A) = H_{WᵀAW}` for every real `A` | true | C05 |
| 3.4 Fermion form | general `h`, `D`; `N = 1` | `H_{bipartiteSkew M} = (i/2) Σ M_jk c_{2j−1}c_{2k}` `= Σ h a†a − ½ tr h + ½ Σ D_jk(a_j†a_k† + a_k a_j)`; `N = 1`: `−μ(a†a − ½)` | true; `h + D` gives the opposite pairing sign | none |
| 4.1 The representation | `N = 1`; squares and anticommutators | `−i X·(iXZ) = Z`; `(X + iY)/2 = X(1 − Z)/2` sends occupied to empty; `(iXZ S)² = 1` | true; `true` = occupied matches `spin = −1` | none |
| 4.2 The spectrum | `N = 1`, `A = [[0,−μ],[μ,0]]`; normal form | `ρH = (μ/2)Z`, eigenvalues `±|μ|/2`; `(i/2)ε c c ↦ −(ε/2)Z` | true | R03 |
| 4.3 The parity of the ground state | `N = 1`, both signs of `μ` | `Pf = −μ`; `μ < 0`: `Z = 1`, parity `1`; `μ > 0`: parity `−1`; general: parity `det W = sign Pf` | true | none |
| 5.1 The Hamiltonian | `h − D` entries; `Δ = w`; `N = 3`, `w = Δ = μ = 1` | `(j+1, j)`: `−(w+Δ)`; `(j, j+1)`: `Δ − w`; pairing term `Δ(a_{j+1}†a_j† + a_j a_{j+1})`; triangular, `(−μ)^N`; `−1` | agrees with Kit (4), (6) | none |
| 5.2 The two exactly solved points | `N = 1, 2`; `w = 0`; `μ = 0` | `N = 2, w = 1`: `i c2c3`, eigenvalues `−1,−1,1,1`; `N = 1`: `H = 0`, charpoly `X²`, no gap; `w = 0` or `μ = 0`: ground space `2^N` | formulas true; three clauses lack a hypothesis | R02 |
| 5.3 End modes | coefficient of `c_2j`; `N = 3`, `w = Δ = μ = 1`; `N = 1` | `(Av)_{2j} = μf_j + (w+Δ)f_{j+1} + (w−Δ)f_{j−1}`; `x = −½`, `−i·2·x³ = (i/4)`; singular values `0.1939·1.9032·2.7093 = 0.9998`, squares sum `11.000` | true | none |
| 5.4 The closed chain | characters of `ℤ/N`; `N = 1, 2`; `Δ ≠ 0` iff | eigenvalue `−μ − 2w cos q ± 2iΔ sin q`, modulus = dispersion; `N = 1`: `−μ − 2w`; `N = 2`: `det = μ² − 4w²`; zero iff `sin q = 0` and `μ = ∓2w` | true in both directions | none |
| 5.5 Pfaffian of the closed chain and the sign | `w = Δ = 1`, six `(N, μ)`; parity cases of `N₁, N₂` | `−8, −35, −16, 65, −5, 5` all recomputed; odd+odd: `s0·sπ` both sides; odd+even: `s0`; even+even: `s0·sπ` | true; hypothesis `Pf ≠ 0` excludes `μ = 2w` | none |
| Headline: ground-space dimension `2^z` | statability probe | elaborates with `sorry` only | statable, absent | R03 |
| Pfaffian ownership | RandomMatrices §8.5 on main, lines 1110–1128 | "Develop Pfaffians"; Checks with `Pf² = det`, `Pf(BABᵀ) = det B·Pf A` | second owner | R01 |

- Source locators checked against the text: 22 in Kitaev (arXiv:cond-mat/0010440v2): (1), (3), (4), (5), (6), (7), (8), (9), (11), (12), (13), (14), (15), (17), (19), (20) with its example, (21), (24), (25), (26), case (a), footnote 2; all support the statements as written. Haber and Lieb–Schultz–Mattis: none (below).
- Library declarations opened at the pin: 9 in Tau Ceti (files and lines in C01), 8 in Mathlib (`QuadraticMap.weightedSumSquares`, `CliffordAlgebra.ι_sq_scalar`, `CliffordAlgebra.map`, `CliffordAlgebra.even`, `Matrix.orthogonalGroup`, `LieAlgebra.Orthogonal.so`, `Module.End.eigenspace`, `Matrix.IsHermitian`); no Pfaffian, Majorana or Jordan–Wigner declaration in the pinned Mathlib.
- Tau Ceti main (newer than the pin) read for the 4 files the README cites that the pin lacks: every cited name is there with the stated meaning; `cliffordForm` and `majorana` in `Suggested.lean` are identical to the originals.
- Cross-roadmap citations resolved on main: TemperleyLiebOperatorAlgebras §1.7, QuantumOptimization §1.1 and §3.1 (`spin`, `diagHam`, `pauliX` copies identical), OperatorAlgebraDynamics D8, RandomMatrices §8.5, MatchingTheory, VariationalMethods §4.4; HartreeFockTheory at its open head.
- Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` at the head, 29 `sorry` warnings and nothing else; the same with the single line `import Mathlib`. `#check`-level comparison of the 52 signatures with the README: only the difference of C05; `spin` and `diagHam` drop unused instance binders, harmlessly.
- One-tactic probe (`rfl`, `simp`, `decide`, `simp` with the definitions unfolded) on all 29 theorems: none closes.
- Overlap check: read HartreeFockTheory, QuantumOptimization (the closest-roadmap lists), and RandomMatrices, CalibratedGeometry, OperatorAlgebraDynamics; the Pfaffian with congruence and Cayley is owned by RandomMatrices §8.5 (R01); the real skew normal form by CalibratedGeometry §4.2 (C02); `spin`, `bit`, `diagHam`, `pauliX` by QuantumOptimization; the CAR algebra and `CAR(ℂⁿ) ≃ M_(2ⁿ)(ℂ)` by OperatorAlgebraDynamics D8; nothing shared with HartreeFockTheory.

Source independence: 9 passages compared with 1 source (Kitaev), none shared; largest share Kitaev, 24 of 34 locators; contents compared with Kitaev: independent (the paper runs operators, chain, special cases, canonical form, spectrum, end modes, Majorana number, Pfaffian; the roadmap runs Pfaffian, normal form, Clifford identities, representation, chain). Haber's notes and Lieb–Schultz–Mattis could not be read.

Research link: Layers 4 and 5 state, for finite chains, the ground-state parity formula `P(H) = sgn Pf A` and the Majorana number of Kitaev 2001 (equations (19), (26)); Layer 3.4 is the Lieb–Schultz–Mattis 1961 reduction of pairing Hamiltonians. Rests on the README's sources and on Kitaev's text.

## Not verifiable

- Haber, *Notes on antisymmetric matrices and the pfaffian* (locators (12), Theorems 1, 3, 4, §2, (16)): the author's page at the URL in the References timed out twice; no cached copy. The statements were verified by computation, the locators not.
- Lieb, Schultz and Mattis 1961 (locators (2.5), (2.8), Appendix A, (A-7), (A-8)): Annals of Physics, paywalled; no legal copy found. The statements of 3.4 and 2.2 were verified by computation, the locators not.
- The numerical Checks ("to `10⁻¹³`", random instances for `N = 3, 4, 5`): the script is not in the pull request; I recomputed by hand every Check with explicit numbers and derived each identity the random Checks test.

## Source issues

- **Error** in Kit at (12), p. 7 of arXiv:cond-mat/0010440v2: the source says the rows of the real orthogonal matrix `W` are eigenvectors of `A`; it should be that pairs of rows span the invariant planes of `A` (real and imaginary parts of eigenvectors for `±iε`), since a real eigenvector of a real skew matrix has eigenvalue `0`; affects nothing.

## For the human reviewers

- Scope: the subject is mathematical physics (free-fermion Hamiltonians, topic `math.MP`); the main source is Kitaev, Physics-Uspekhi 44 (2001), a physics article; Haber's notes are unpublished lecture notes. Whether this is in scope is yours to decide.
- Ownership: RandomMatrices §8.5 on main plans "Develop Pfaffians"; this roadmap states the algebra in full. Whether the algebraic Pfaffian should move here by a revision of §8.5, or to a linear-algebra roadmap, is a maintainers' decision (R01).
- Not tested: Haber's notes (6 of 34 locators, host unreachable) and Lieb–Schultz–Mattis (4 locators, paywalled) were not read; wording and arrangement were compared with Kitaev only.
- The description says the text was written and reviewed by AI agents and that no mathematician or physicist has read it; the 160 numerical checks it reports cannot be rerun from the pull request.
