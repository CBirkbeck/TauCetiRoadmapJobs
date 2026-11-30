# Review of BrauerOvalsAndMinimalGersgorinSets (pull request #3357 at 131cc49)

**Verdict:** accepted

**Summary.** Accepted: every one of the eleven targets, each proof route and each Check was recomputed and no false statement was found; the Lean file elaborates with `sorry` as its only warning and states all eleven headline theorems at the README's generality. There are two small corrections and two format notes, none blocking. Four locators into Varga 2001 (Theorems A, B, C and the example (2.4), printed pages 114–117) could not be read in a legal copy and are listed as not verifiable; a human should decide whether that is enough, and whether the invitation to reuse an external Lean development stays in the text.

## C01 — The second Check of 3.4 uses the theorem it is meant to test

In the second Check of 3.4 (README line 375) the exclusion of `3/2` from the minimal set is obtained "by this theorem", so the Check would pass for any statement of 3.4 and tests nothing. It can be computed independently: by 3.2 the minimal set of `A = [[1, 1, 0], [0, −1, 1], [1, 0, 0]]` is the set of eigenvalues of the matrices `B` with diagonal `(1, −1, 0)`, entries `b₀₁, b₁₂, b₂₀` of modulus at most `1` and zeros elsewhere, and `det(z − B) = (z − 1)(z + 1) z − b₀₁ b₁₂ b₂₀`. So the minimal set is exactly `{z : |z − 1| |z + 1| |z| ≤ 1}`, which equals `brualdiSet A` and excludes `3/2` (`15/8 > 1`), while `3/2` lies in the Geršgorin disc about `1`. Stating the Check that way makes it a test of 3.4 (and shows the inclusion is attained).

## C02 — The equality `brualdiSet A = brauerSet A` in the Examples of Layer 2 does not need `n ≥ 3`

The second Example of Layer 2 (README line 232) assumes `n ≥ 3`, which suggests that the equality fails for two indices. For `n = 2` with both off-diagonal entries nonzero the only cyclic permutation is the transposition, so `brualdiSet A` is the single oval `K_01(A) = brauerSet A`. The source has the same restriction (Varga2001 line 109), so either drop the hypothesis to `n ≥ 2`, or say that the case `n = 2` holds as well.

## N01 — Module docstring of `Suggested.lean`

The docstring (lines 3–10) does not say that the roadmap is the README and that the file states its headline theorems; one sentence that all eleven headline theorems are statable at the pins would also tell a reader that nothing was left out.

## N02 — Locator of the normalisation in the Examples of Layer 3

The condition `Π_i ‖A i (c i)‖ = 1` (README line 413) is (27′) of Varga 1965; (27) is the matrix (Varga1965 lines 318–322).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `brauerSet`, Brauer | `[[2,1],[1,−2]]`; `n = 1`; diagonal `A`, `n ≥ 2` | eigenvalues `±√5`, `(√5−2)(√5+2) = 1 ≤ 1`; `3`: `1·5 = 5 > 1`. `n = 1`: set `∅`, spectrum `{a}`. Diagonal: set = diagonal entries | holds; `Nontrivial n` needed and present | none |
| 1.2 Ostrowski | 3×3 Check, `α = 2`; `[[0,1],[4,0]]`, `α = 1/2`; `α ∈ {0,1}` with a zero radius; empty `n` | charpoly `z(z²−8z−4)`, `R=(4,5,5)`, `C=(2,6,6)`, radii `(8, 25/6, 25/6)`, `λ = 4+2√5 ≈ 8.47 > 8`, `2√5 ≈ 4.47 > 4.17`. Second: radii `2, 2`, eigenvalues `±2`. `0^0 = 1` gives `C_i`, `R_i`. Empty: spectrum `∅` | holds on `[0,1]`, fails at `α = 2` | none |
| 1.2 route | Hölder exponents `1/α`, `1/(1−α)`; `R_i = 0`; `x i = 0` | `(a^α)^(1/α) = a`, `(a^(1−α)|x|)^q = a|x|^q`; `d_i|x_i| > 0` forces `R_i > 0`; column sum `Σ_j C_j|x_j|^q` on both sides, strict | sound | none |
| 1.3 `≤` row radii | `n = 1`; `w = 0`; `w ≠ 0` | `n = 1`: `{a}` vs `∅`. `|s| = r_i θ`, `|t| = r_j θ`, `st = w`, `θ ≤ 1`; block determinant `(z−a_ii)(z−a_jj) − st = 0` | both inclusions hold for `n ≥ 2` | none |
| 1.4 `=` row radii | `[[0,1],[1,0]]` (`n = 2`); `z = a_ii`; generic `z`, `t ∈ [d_j/r_j, r_i/d_i]` | `n = 2`: eigenvalues `±√(st)`, modulus `1`, so `0` not attained. Rows: `(Bx)_i = zt`, `(Bx)_j = z`, others `0`; radii `d_i t + (r_i − d_i t) = r_i`, `r_ℓ/(1+t) + r_ℓ t/(1+t) = r_ℓ` | holds for `card n ≥ 3`, fails for `2` | none |
| 2.1 `IsWeaklyIrreducible`, `brualdiSet`, Brualdi | `[[1,1,0],[1,1,0],[0,0,5]]`; Newman 4×4 | eigenvalues `0,2,5`, one circuit `(0 1)`, set `|z−1|² ≤ 1`, `5` outside. 4×4: eigenvalues `0,1,1,2`, radii `(1,1,0,0)`, triple products `0` | holds; hypothesis needed | none |
| 2.1 route | `x s(i) = 0` with `x i ≠ 0`; cycle of `s` | `d_i = 0`, left product `0`; on the cycle `Π|x(c i)| = Π|x i|`, `q − p ≥ 2` | sound | none |
| 2.2 `brualdiSet ⊆ brauerSet` | 3-cycle matrix; `n ≤ 1`; zero radii | `3/2`: `(1/2)(5/2)(3/2) = 15/8 > 1`, `(1/2)(3/2) = 3/4 ≤ 1`. `n ≤ 1`: both `∅`. `(Πd)² ≤ (Πr)²`, strict if every pair exceeds | holds for every `A` | none |
| 3.1 `minimalGersgorinSet`, criterion | empty `n`, `c = 0`; `A = [0]`, `z = 5`, `c = 0`; `[[0,1],[1,0]]` | empty: right `0 ≤ 0` true, set `∅`. `P = [−5]`, `ρ = 5 ≥ 0`, set `{0}`. Row of `(c−P)x = c𝟙`: `d_i x_i − Σ = c > 0` | holds with `Nonempty` and `d_i ≤ c` | none |
| 3.2 dominated matrices | `[[0,1],[1,0]]`; empty `n`; `n = 1`; `S_i = 0`; `d_i = 0` | unit disc both sides; `∅ = ∅`; `{a} = {a}`; `t_i S_i = d_i y_i = 0`; `e_i d_i = z − a_ii = 0` | holds for every `A` | none |
| 3.3 frontier | `[[0,1],[1,0]]`; `[[1,1],[0,2]]`; singleton class; `r > c` | `e^(iθ)` eigenvalue of `[[0,e^(iθ)],[e^(iθ),0]]`, `0` not attained. `x = (1,ε)`: disc radius `ε` and point `2`, set `{1,2}`. Ball of radius `r − c` inside the class set | holds; frontier cannot be widened | none |
| 3.4 minimal ⊆ Brualdi | first matrix of 2.1; 3-cycle matrix | `5` in minimal set, outside `|z−1|² ≤ 1`. 3-cycle: `det(z−B) = (z−1)(z+1)z − b₀₁b₁₂b₂₀`, minimal set `= {|z−1||z+1||z| ≤ 1}` | holds; equality attained | C01 |
| 3.5 spectral radius on frontier | empty `n`; `A = [0]`, `r = −1`; `[[0,1],[1,0]]`; nilpotent `A` | `ρ = 0`, set `∅`. `ofReal(−1) = 0`, frontier `{0}`. `ρ = 1` on unit circle. Row: `(s−a_ii)x_i = s + Σ > Σ` | holds with `Nonempty`, `r ≥ 0` | none |
| Layer 2 Example, `n ≥ 3` | `n = 2`, both entries nonzero | one transposition, `brualdiSet = K_01 = brauerSet` | holds for `n = 2` too | C02 |
| Layer 3 Example, cyclic matrix | product of radii; determinant | `Π(|a_i,c(i)| x_c(i)/x_i) = 1`; `|Π(σ − a_ii)| = |Π b_i| = 1` | holds | N02 |

- Source locators read at the text: 17 (Ostrowski1951 lines 46–68, 105–110, 190; VargaKrautstengl1999 lines 101–117; Varga1965 lines 40, 109–117, 171–197, 222–233, 238–262, 278–281, 292–311, 318–331; Varga2001 lines 35–37, 64–66, 108–118, 420–429, 511–514).
- Library declarations opened at the pin: 12 (Mathlib `Gershgorin.lean` 30, 63, 73; `Eigenspace/Basic.lean` 463; `Charpoly/Eigs.lean` 87; `MeanInequalities.lean` 954; `Spectrum/Basic.lean` 236; `Block.lean` 363; `Irreducible/Defs.lean` 83; `Perm/Cycle/Basic.lean` 319; Tau Ceti `Eigenspace/Matrix.lean` 35; `PerronFrobenius/Nonnegative.lean` 149, `Irreducible.lean` 157, `Positive.lean` 305).
- Cross-roadmap citations resolved on main: 5 (RegularSplittingsAndMMatrices 1.3 with `spectralRadius_map_lt_one_iff` and 3.1; ConditioningAndPerturbation 3.1 and 3.3; EigenvalueAndSingularValueInequalities, Ostrowski–Taussky).
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`.
- Automatic checks: all passed; none set aside.
- Elaboration: `Suggested.lean` elaborates, 11 `sorry` warnings and nothing else; one `import Mathlib`, no `set_option`, four definitions with real bodies.
- One-tactic probe (`simp` with the definitions unfolded, `rfl`, `tauto`, `exact?`) on all 11 theorems: none closes. Signatures compared with the README, 15 of 15 agree; no binder lost.
- Duplication by object: the pinned Mathlib and Tau Ceti and the roadmaps on main and at the open heads have no oval of Cassini, Brualdi set, Ostrowski disc or minimal Geršgorin set.

Overlap check: read RegularSplittingsAndMMatrices, PeriodicNonnegativeMatrices, FiniteDifferenceStabilityAndMethodOfLines, KrylovSubspaceMethodsAndOptimalRelaxation, ConditioningAndPerturbation; nothing shared (Geršgorin's count and Bauer–Fike are owned by ConditioningAndPerturbation, Taussky's theorem and the Neumann series criterion by RegularSplittingsAndMMatrices, and this roadmap cites them).

Source independence: 11 passages compared with 4 sources, none shared; largest share Varga2001, 14 of 36 locators; contents compared with Varga2001 (sections 1, 3, 4, 5, 6, 7 read; section 2 on unread pages): independent — Layer 1 adds Ostrowski and the sharpness of Varga–Krautstengl, Layer 2 merges its sections 2 and 3 and leaves out 4, Layer 3 rests on Varga 1965, and the order is forced by 2.2 using the definition of 1.1 and 3.4 using 2.1 and 3.2.

Research link: The headline targets are the inclusion and sharpness theorems of Varga (1965), Varga and Krautstengl (1999) and Varga (2001) on Geršgorin-type eigenvalue inclusion sets, with Ostrowski (1951) and Brualdi (1982); rests on the README's sources, four of them read.

## Not verifiable

- Varga 2001, Theorem B with (1.16) (cited for 1.3): on printed pages 114–117, absent from the only legal copy read (the author's page copy has pages 113 and 118–133); the journal's own host is not classified. The statement of 1.3 was verified by computation.
- Varga 2001, Theorem C with (2.7) (cited for 2.1): same pages. Its content is confirmed indirectly, since the source restates it at Varga2001 lines 129–131.
- Varga 2001, Theorem A with (1.6) (Examples of Layer 2): same pages; confirmed indirectly at Varga2001 lines 511–514.
- Varga 2001, (2.4), the example attributed to M. Newman (Check of 2.1): same pages; the Check itself was recomputed.
- Brauer 1947 and Brualdi 1982: not read; the README cites them through Varga 2001 and gives no locator into them.
- The three external Lean repositories of the Prior formalization paragraph were not opened; ownership against the open pull requests was checked with the search tools at their heads.

## Source issues

- **Gap** in Varga1965 at Theorem 4, proof, p. 725: the source passes from the diagonal blocks of the reduced form to the full matrix in one sentence; it should show that a boundary point lies on the boundary of a block's set and that the block's matrix extends to one with the moduli of `A`; affects the proof.

## For the human reviewers

- **Not tested.** Varga 2001 has the largest share of the locators (14 of 36); its printed pages 114–117 (Theorems A, B, C, the example (2.4), its section 2) were not read. The journal is open access at its own host.
- **Licence.** README line 473 invites implementers to reuse the Geršgorin-disc API of lean-NASC, described there as Apache-2.0; the repository and its licence were not opened in this review.
