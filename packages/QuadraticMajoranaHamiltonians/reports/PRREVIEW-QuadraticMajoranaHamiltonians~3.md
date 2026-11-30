# Review of QuadraticMajoranaHamiltonians (pull request #3249 at 2246249)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every identity, sign, hypothesis and worked value was recomputed and holds, the three findings of the previous review are repaired, and `Suggested.lean` elaborates with `sorry` as its only warning. There are five small corrections and three format notes, none blocking. Left for a human: the scope (mathematical physics, with a physics article as main source), where the algebraic Pfaffian should be owned, and two sources that could not be read (Haber's notes, Lieb–Schultz–Mattis).

## C01 — The bivector comparison of 3.1 can be stated at the pins; the reason given for leaving it out is not an obstacle

The supplier contracts (lines 664–667) and the module docstring of `Suggested.lean` (lines 46–49) say that `quadraticHamiltonian_eq_bivectorExterior` is not stated because, against the copied `cliffordForm`, it "needs a Lie algebra structure on `⋀² (Fin m → ℂ)` that elaboration does not find". Instance search does not find it because the pinned library supplies it by hand: `CliffordAlgebra.bivectorEquivSo` and `ι_bivectorEquivSo_mulVec` (`TauCeti/LinearAlgebra/CliffordAlgebra/StandardBivector.lean`, lines 407 and 446) are themselves stated under `letI := bivectorLieRing Q; letI := bivectorLieAlgebra Q`. On a copy of the file, with `import TauCeti.LinearAlgebra.CliffordAlgebra.StandardBivector`, the statement "for `x : ⋀[ℂ]^2 (Fin m → ℂ)` whose image under `bivectorEquivSo m ℂ` (under those two `letI`) is `A.map (algebraMap ℝ ℂ)`, `quadraticHamiltonian A = Complex.I • bivectorExterior (cliffordForm m) x`" elaborates with `sorry` as the only warning.

Either state it that way, or replace the reason by a true one (for instance that it is a comparison with the library and not a headline).

## C02 — The overview's end-mode clause omits the boundary condition that 5.3 states

The overview (lines 29–30) says a combination `Σ_j f_j c_{2j−1}` commutes with `H` up to one term at the far end "when `f` solves a three-term recurrence". By `kitaev_lie_left` the coefficient of `c_2` is `μ f_1 + (w + Δ) f_2`, which the recurrence at `j = 1` turns into `−(w − Δ) f_0`; so a solution with `f_0 ≠ 0` and `w ≠ Δ` leaves a second term, at the near end. Section 5.3 has the condition (`(w − Δ) f_0 = 0` in `kitaev_lie_left_of_recurrence`). Add it to the clause: "when `f` solves a three-term recurrence with `(w − Δ) f_0 = 0`".

## C03 — Three locators cite Kitaev for more than his text states

A reader who opens the source finds a narrower statement in three places. In 5.2, `kitaev_trivial` cites [Kit, case (a)] for both signs of `μ`; Kitaev's case (a) assumes `μ < 0` (occupation number `0`), and the parity `(−1)^N` for `μ > 0` is this roadmap's own, from `pfaffian = (−μ)^N` and 4.3. `kitaev_sweetSpot` and `kitaev_sweetSpot_groundSpace` cite (7) and (8) for every real `w`; Kitaev's case (b) is `|Δ| = w > 0`. In 5.5 the sign rule is attached to (17), which Kitaev argues from an effective Hamiltonian for closed chains of length much greater than `l₀` with a unique ground state; the exact rule for every `N₁, N₂ ≥ 1` follows from this roadmap's product formula. All three statements are true as written (recomputed below). Say in each place which part is the source's and which is derived here, as 5.3 already does for (14)–(15).

## C04 — "Downstream consumers" assigns to OperatorAlgebraDynamics D8 a comparison that D8 does not plan

Line 567–568 says an isomorphism `CAR(ℂ^N) ≃ M_(2^N)(ℂ)` supplied by D8 "can be identified with `jordanWigner N`; the comparison belongs to D8". On main, D8 plans the identification `CAR(ℂⁿ) ≃ M_(2ⁿ)(ℂ)` (`TauCetiRoadmap/OperatorAlgebraDynamics/README.md`, line 2912) and has a Jordan–Wigner Check for `h = ℂ²` (line 3232); it names no comparison with `Cl_2N` or with this representation. As written the comparison has no owner. Say that neither roadmap plans it, or drop the clause "the comparison belongs to D8".

## C05 — Two points of the pull request's description do not match the head

"No PR or merged roadmap states these targets" is contradicted by the description's own "Boundaries" and by the head: 1.1–1.2 name RandomMatrices §8.5 as owner of the Pfaffian, its congruence rule and Cayley's identity, and 2.1 names CalibratedGeometry §4.2 as owner of the real skew normal form. Text that would be right: "No PR or merged roadmap states the targets of Layers 3 to 5; the Pfaffian identities of 1.1–1.2 are RandomMatrices §8.5's and the normal form of 2.1 is CalibratedGeometry §4.2's". The description also never names CalibratedGeometry §4.2, a supplier the head cites (2.1, the Layer 2 dependencies, "Scope and ownership"); add it to "Boundaries".

## N01 — Sixteen proposed names stand in code font without a declaration

For example `pfaffian_succ_row`, `pfaffian_fromBlocks_offDiagonal`, `IsNormalForm.charpoly_transpose_mul_self`, `charpoly_kitaev_sweetSpot`, `dispersion_eq_zero_iff`. "How to read the build" now says that a bullet's name is declared only if `Suggested.lean` declares it, which tells the reader what they are; the house form would write the undeclared ones in prose.

## N02 — Two sentences describe how the text was produced rather than the mathematics

"How to read the build" says each Check was computed in the Jordan–Wigner representation for `N = 3, 4, 5`, but the Checks of Layer 1 (sizes `2` to `8`) and of 5.4 (`N = 1, …, 7`) are not of that kind. The supplier contracts carry the pin's hash and "elaboration does not find" (see C01). A reader a year on needs neither.

## N03 — The proof route of `jordanWigner_bijective` could name the pinned simplicity theorem

Injectivity of `ρ` is immediate from `CliffordAlgebra.isSimpleRing_of_even_finrank` (`TauCeti/LinearAlgebra/CliffordAlgebra/CentralSimple/Basic.lean`, line 125, at the pin), which with the dimension count gives bijectivity without the induction on `j`. Offered as an alternative `*Needs:*` entry.

## Questions for the author

- 1.3 cites [Hab, (16)] for the off-diagonal block formula with sign `(−1)^(n(n−1)/2)`. Is that the sign in Haber's notes for the block order `[[0, M], [−Mᵀ, 0]]`? The host of the URL in the References timed out on three attempts, so the locator could not be read; the formula itself is right (`n = 2` gives `−det M`).

## Verified sound

### Earlier findings (previous review, at 1661639)

- R01 (Pfaffian has an owner on main): repaired. 1.1 and 1.2 now carry "Owner: RandomMatrices §8.5"; "Scope and ownership" says §8.5 "plans the Pfaffian of a skew matrix with the two identities … and owns them" and lists what Layer 1 adds. §8.5 on main (lines 1110–1128) read again: it agrees.
- R02 (missing hypotheses at the two solved points): repaired. Overview: "so for `w ≠ 0` the ground space has dimension `2`", "the ground state is unique for `μ ≠ 0`"; 5.2: "for `N ≥ 1` the next eigenvalue is `|μ|` higher", "for `N ≥ 2` the next eigenvalue is `2|w|` higher".
- R03 (two statable headlines absent): repaired. `finrank_groundSpace_quadraticHamiltonian` and `kitaev_sweetSpot_groundSpace` are stated and elaborate.
- C01 (pin status) repaired except for the reason discussed in C01 above; C02 (CalibratedGeometry §4.2 named) repaired; C03 (description) repaired for the two sentences quoted then; C04 (`pfaffian_fin_four` marked as a sanity check) repaired; C05 (redundant skew hypotheses) repaired; N01 (single `import Mathlib`) repaired; N04 (`toLex`) repaired.

### Adversarial table

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 1.1 Definition | `Fin 4`: three matchings; empty; odd size | crossings `0, 1, 0` → `A01A23 − A02A13 + A03A12`; empty `1`; odd `0`; Kit example after (20) agrees | true | none |
| 1.1 Check | rows `1,2,3; 4,5; 6` | `6 − 10 + 12 = 8`; unsigned `28`; `det = 64 = 8²` | true | none |
| 1.2 Congruence and Cayley | `2 × 2`, `A01 = a`, general `B`; odd size | `(BABᵀ)01 = a·det B`; `det A = a²`; odd: both sides `0` | true, sign kept for `det B < 0` | none |
| 1.3 Block forms | off-diagonal `n = 1, 2`; `bipartiteSkew` `N = 1, 2`; both blocks odd | `n = 2`: `−M00M11 + M01M10 = −det M`; bipartite `N = 2`: `M00M11 − M01M10`; odd⊕odd: `0 = 0·0` | true; sorting permutation has `n(n−1)/2` inversions | none |
| 2.1 Existence | `N = 0`; `A = 0`; sign of `p_k` | empty; `W = 1`, `ε = 0`; negating `p_k` flips `ε_k` and `det W` | true; upstream normal-form statement read, matches the `*Needs:*` | none |
| 2.2 Normal form determines | block charpoly; `Pf(WAWᵀ)`; `A = bipartiteSkew M` | `X² + ε²`; `det W·Pf A = Π ε`; `charpoly(−MᵀM)² = Π(λ + ε²)²` | true | none |
| 3.1 The quadratic Hamiltonian | `[c_l c_m, c_k]`; `m = 2`; `so(3)` generator | `2δ_mk c_l − 2δ_lk c_m`; `[H_A, c_k] = −i Σ A_kl c_l`; `H_A = −(iμ/2)c1c2 = −μ(a†a − ½)`; central part of `[H_A,H_B]` is `0` by trace | true; symmetric `A` gives `(i/4) tr A` | C01 |
| 3.2 Parity | one factor; generator in / outside a factor | `(−i c1c2)² = 1`; `(−i c1c2)† = −i c1c2`; anticommutes with its own factor, commutes with others | true | none |
| 3.3 Orthogonal change of generators | reflection `c_1 ↦ −c_1`; general `W`, any real `A` | `P ↦ −P = det W·P`; `(i/4) Σ A_lm W_lk W_mn c_k c_n = H_{WᵀAW}` | true; `H_{WAWᵀ}` is the wrong side | none |
| 3.4 Fermion form | `{a_j, a_k†}`; general `h`, `D`; `N = 1` | `(1/4)(2δ + 2δ) = δ_jk`; `H_bip(M) = ½ Σ M_jk(a_j + a_j†)(a_k − a_k†)`; `h`-part `Σ h a†a − ½ tr h`; `D`-part `½ Σ D(a_j†a_k† + a_k a_j)` with `M = h − D` | true; `h + D` flips the pairing sign | none |
| 4.1 The representation | `N = 1`; string cancellation | `Y = iXZ = [[0,−i],[i,0]]`; `−iXY = Z`; `(X + iY)/2` sends occupied to empty; `−i X_jS·Y_jS = Z_j` | true; `true` ↔ `spin = −1` ↔ occupied | N03 |
| 4.2 The spectrum | `N = 0, 1`; normal form | `N = 1`: `ρH = (μ/2)Z`, eigenvalues `±|μ|/2`; `(i/2)ε c c ↦ −(ε/2)Z`; `N = 0`: eigenspace dim `1 = 2⁰` | true | none |
| 4.3 Parity of the ground state | `N = 1`, both signs of `μ`; general argument | `Pf = −μ`; `μ < 0`: `Z = 1`, parity `1 = sign Pf`; `ρ(P)U = det W·Uρ(P)`, `det W = sign Pf` | true | none |
| 5.1 The Hamiltonian | entries of `h − D`; pairing term; `N = 3`, `w = Δ = μ = 1` | `(j+1, j)`: `−(w + Δ)`; `(j, j+1)`: `Δ − w`; `Δ(a_{j+1}†a_j† + a_j a_{j+1})`; triangular, `(−1)³ = −1` | agrees with Kit (4), (6) | none |
| 5.2 The two exactly solved points | `N = 1, 2`; `w = Δ = 0` | `N = 2, w = 1`: `i c2c3`, eigenvalues `−1,−1,1,1`; `N = 1`: charpoly `X²`; multiplicities sum `2·2^(N−1) = 2^N`; trivial point `Pf = (−μ)^N` | true with the stated `w ≠ 0`, `μ ≠ 0`, `N ≥ 2` | C03 |
| 5.3 End modes | coefficient of `c_2k`, `c_{2k−1}`; `N = 1, 3`; `μ = 0` | `μf_k + (w+Δ)f_{k+1} + (w−Δ)f_{k−1}`; `j = 1` leaves `−(w−Δ)f_0`; `N = 3`: `iμx² = i/4`; singular values: squares sum `11`, pairs sum `27`, product `1` | true | C02 |
| 5.4 The closed chain | characters of `ℤ/N`; `N = 1, 2`; both directions of the iff | eigenvalue `−μ − 2w cos q ± 2iΔ sin q`, modulus `dispersion`; `N = 1`: `−μ − 2w`; `N = 2`: `μ² − 4w²`; `Δ ≠ 0`: zero iff `sin q = 0`, `μ = ∓2w`; `Δ = 0`: iff `|μ| ≤ 2|w|` | true | none |
| 5.5 Pfaffian of the closed chain and the sign | `w = Δ = 1`, six `(N, μ)`; parities of `N₁, N₂` | `−8, −35, −16, 65, −5, 5` recomputed; odd+odd `s0sπ`, odd+even `s0`, even+even `s0sπ` on both sides | true; the three `Pf ≠ 0` hypotheses give `s0, sπ ≠ 0` in each case | C03 |
| Headline: Lie homomorphism | `φ(A) = (1/4) Σ A_lm c_l c_m` | `[φ(A), c(v)] = c(Av)`, so `[H_A, H_B] = −φ([A,B]) = i H_{[A,B]}` | true, `A ↦ −iH_A` is the homomorphism | none |
| Headline: ground space `2^z`, sweet-spot ground space | Lean statements read against 4.2, 5.2 | eigenvalue `−½ Σ ε`; `E₀ = −(N−1)|w|`, `finrank = 2`, both parities | agree with README | none |
| Bivector comparison (3.1) | statability probe with `letI` | elaborates, `sorry` only | statable | C01 |

- Source locators checked against the text: 24 in Kitaev (arXiv:cond-mat/0010440v2): (1), (3), (4), (5), (6), case (a), (7), (8), (9), (11), (12), (13) and the phases after it, (14), (15), (17), (19) and its argument, (20) with its example, (21), (24), (25), (26), footnote 2 (Kit lines 76, 93, 135, 139, 146, 148, 158, 169, 213, 237, 260–268, 274–280, 285–291, 312, 356, 403–417, 420–430, 432, 449–477, 241).
- Library declarations opened at the pin: 11 in Tau Ceti (`IsPerfectMatching` line 97, `PerfectMatching` line 129, the skew-determinant square line 62, `bivector` 88, `bivector_eq_ι_mul_ι_of_isOrtho` 111, `bivectorExterior` 197, `bivector_lie_ι` 306, `bivectorEquivSo` 407, `ι_bivectorEquivSo_mulVec` 446, `bivectorEquivSo_apply_ιMulti` 464, `isSimpleRing_of_even_finrank` 125); no Pfaffian, Majorana or Jordan–Wigner declaration in the pinned Mathlib or Tau Ceti.
- The 16 names listed as "assumed of a later Tau Ceti" were read on Tau Ceti's main branch in the three files named: all present, and `cliffordForm`, `majorana`, `PerfectMatching.weight` agree with the copies.
- Cross-roadmap citations resolved on main: RandomMatrices §8.5, CalibratedGeometry §4.2, TemperleyLiebOperatorAlgebras §1.7, QuantumOptimization §1.1 and §3.1 (`spin`, `bit`, `diagHam`, `pauliX` identical), OperatorAlgebraDynamics D8, MatchingTheory, ReductiveGroups, CharacteristicClasses, AbelianSchemesAndArithmeticModuli; HartreeFockTheory at its open head.
- Dependency check: `depcheck: 42 roadmaps, 348 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` at the head, 31 `sorry` warnings and nothing else. Elaborated signatures of the 54 declarations compared with the README: they agree; `spin` and `diagHam` drop unused instance binders, as the originals in QuantumOptimization do.
- One-tactic probe (`rfl`, `simp`, `simp` with all definitions unfolded, `infer_instance`, `decide`) on all 31 theorems: none closes.
- Overlap check: read HartreeFockTheory, QuantumOptimization (the closest-roadmap lists), and RandomMatrices, CalibratedGeometry, OperatorAlgebraDynamics, TemperleyLiebOperatorAlgebras, RepresentationTheory/SpinRepresentations; the Pfaffian with congruence and Cayley is owned by RandomMatrices §8.5 and cited; the real skew normal form by CalibratedGeometry §4.2 and cited; `spin`, `bit`, `diagHam`, `pauliX` by QuantumOptimization; the CAR algebra and `CAR(ℂⁿ) ≃ M_(2ⁿ)(ℂ)` by OperatorAlgebraDynamics D8; the Clifford structure theory by SpinRepresentations; nothing shared with HartreeFockTheory. Open pull requests searched for Majorana, Kitaev chain, Jordan–Wigner, Pfaffian, Bogoliubov: no second owner.

Source independence: 11 passages compared with 1 source (Kitaev), none shared; largest share Kitaev, 24 of 34 locators; contents compared with Kitaev: independent (the paper runs operators, toy chain, special cases, canonical form, bulk spectrum, end modes, Majorana number, Pfaffian; the roadmap runs Pfaffian, normal form, Clifford identities, representation and spectrum, chain). Haber's notes and Lieb–Schultz–Mattis could not be read.

Research link: Layers 4 and 5 state for finite chains the ground-state parity formula `P(H) = sgn Pf A` and the Majorana number of Kitaev 2001, equations (19) and (26); 3.4 is the Lieb–Schultz–Mattis 1961 reduction of pairing Hamiltonians with real coefficients. Rests on the README's sources and on Kitaev's text.

## Not verifiable

- Haber, *Notes on antisymmetric matrices and the pfaffian* (locators (12), Theorems 1, 3, 4, §2, (16)): the author's page at the URL in the References timed out three times; no other legal copy known. The statements were verified by computation, the locators not.
- Lieb, Schultz and Mattis 1961 (locators (2.5), (2.8), Appendix A with (A-7), (A-8)): Annals of Physics, paywalled; cited by locator only. The statements of 3.4, 2.2 and 4.1 were verified by computation, the locators not.
- The numerical Checks on random instances: the script is not in the pull request and no numerical library was available here; every Check with explicit numbers was recomputed by hand, and each identity the random Checks test was derived.

Automatic checks set aside as false positives: of the nineteen code-font names reported as claims that `Suggested.lean` declares them, three (`majorana_mul_self`, `majorana_mul_majorana_add_swap_of_ne`, `majorana_mul_majorana_mem_even`) are declarations of a later Tau Ceti listed in the supplier contracts, not this roadmap's own; the other sixteen are the proposed names of N01.

## Source issues

- **Error** in Kit at (12), p. 7 of arXiv:cond-mat/0010440v2: the source says the rows of the real orthogonal matrix `W` are eigenvectors of `A`; it should be that pairs of rows span the invariant planes of `A`, since a real eigenvector of a real skew matrix has eigenvalue `0`; affects nothing.
- **Misprint** in Kit at (22), p. 11 of arXiv:cond-mat/0010440v2: the source says the momenta `2πk/L` are indexed by `k` from `0` to `N − 1`; it should be `k` from `0` to `L − 1`, the number of unit cells; affects nothing.
- **Misprint** in Kit at the paragraph after (2), p. 3 of arXiv:cond-mat/0010440v2: the source says a single operator `c_{2j−1}` or `c_j` cannot appear in a Hamiltonian; it should be `c_{2j−1}` or `c_{2j}`; affects nothing.

## For the human reviewers

- Scope: the subject is mathematical physics (free-fermion Hamiltonians, topic `math.MP` in `TauCetiRoadmap/QuadraticMajoranaHamiltonians/metadata.toml`); the main source is Kitaev, Physics-Uspekhi 44 (2001), a physics article; Haber's notes are unpublished lecture notes.
- Ownership: RandomMatrices §8.5 on main plans "Develop Pfaffians"; this roadmap cites it as owner and states the matching-sum definition and the two identities over a commutative ring. The README (lines 587–589) leaves to maintainers whether the algebraic Pfaffian should move here.
- Not tested: Haber's notes (6 of 34 locators, host unreachable) and Lieb–Schultz–Mattis (4 locators, paywalled) were not read; wording and arrangement were compared with Kitaev only.
- The description says the text was written and reviewed by AI agents and that no mathematician or physicist has read it; the 160 numerical checks it reports cannot be rerun from the pull request.
