# Review of OscillationMatricesAndSmallVibrations (pull request #3353 at 3be3358)

**Verdict:** needs changes

**Summary.** Needs changes, for one reason: the README says twice that the stiffness matrix of a beaded string is oscillatory, which is false (it has negative entries next to the diagonal); the sign-reversed matrix `D K D` is the oscillatory one. The ten stated theorems survived the adversarial pass (exact recomputation of every Check, exhaustive small cases for 1.1–1.3, 3.1 and 4.1, and the Pinkus and Fomin–Zelevinsky locators read at the text), and `Suggested.lean` elaborates with `sorry` as its only warning. There are two small corrections and one format note, none blocking. Gantmacher's book, the source cited most, could not be read from a legal copy, and the link to it is left for a human to decide.

## R01 (P2) — The stiffness matrix of a beaded string is not oscillatory; its sign-reversed form `D K D` is

The Summary (lines 6–7) says "Green's matrices of strings with beads and the Jacobi matrices of their stiffness are oscillatory", and the Examples of Layer 1 (line 186) say "Green's matrices of strings and their stiffness matrices (Layer 4) are oscillatory". A reader who takes either sentence at its word will try to apply 2.1 and 2.2 to `K` directly and get the sign-change count backwards (the lowest mode would have `n − 1` changes).

By the definition in 4.2 the entries of `K` between neighbouring beads are `−T/(x_{i+1} − x_i) < 0`, so `K` has a negative `1 × 1` minor and is not totally nonnegative. The roadmap's own Check in 4.2 shows it: `K = ((2, −1), (−1, 2))`. It also fails the criterion 3.1, which asks for positive adjacent entries. What is true is that `D K D` is oscillatory: `K = G⁻¹`, so `D K D = D G⁻¹ D`, oscillatory by 1.3 applied to the Green's matrix (for the Check, `D K D = ((2, 1), (1, 2))`, leading minors `2, 3`). The Examples of Layer 3 already name the right object ("conjugated by `D`").

Smallest change: in both sentences replace the stiffness matrix by its sign-reversed form, for example "Green's matrices of strings with beads are oscillatory, and so are their inverses after the sign change `D K D`, which are Jacobi matrices".

## C01 — The strict Perron theorem proved inside the route of 2.1 is stated by ClassicalErgodicTheory on main, which is not cited

The scope section says the strict part of Perron's theorem is "not in the pinned libraries; the routes of 1.1 and 2.1 prove them". That is true of the libraries, but the list "Stated by other roadmaps on main and not restated" omits the roadmap that states it: ClassicalErgodicTheory §8.6, item 1 (finite Perron–Frobenius), asks for a primitive nonnegative matrix that the spectral radius is a simple eigenvalue and every other eigenvalue has smaller modulus; a matrix with positive entries is primitive. PeriodicNonnegativeMatrices (2.2 and its scope) already defers the primitive case to that item.

Adding the citation to the scope list and to the *Needs:* line of 2.1 would give the fact one owner; the five-line argument in the route can stay as an alternative.

## C02 — The Layer 3 example points to a route that does not contain it

The Examples of Layer 3 give "The stiffness matrix of the beaded string, conjugated by `D` (4.2's route)". The route of 4.2 works with the Green's matrix `G` and `G M` only and never forms `D K D`, so the pointer leads nowhere. The fact itself is right; a pointer that works is "oscillatory by 1.3 applied to the Green's matrix of 4.2, since `K = G⁻¹`" (or by 3.1 directly).

## N01 — The index convention changes the letters as well as the offset

In Conventions (lines 52–54) the sources' `q − 1 ≤ S⁻ ≤ S⁺ ≤ p − 1` becomes `p ≤ S⁻ ≤ S⁺ ≤ q`: the roles of `p` and `q` are exchanged without a word (Pinkus sums from `q` to `p`; 2.2 here sums from `p` to `q`). A clause saying so would spare a reader the comparison.

## Questions for the author

- 1.3 and 4.1 carry "(Proved here.)" and no locator. Both are classical (the oscillation criterion for single-pair matrices is Gantmacher–Krein's, and I believe Gantmacher §9 states the sign-reversed inverse). Is there a locator you could add next to the proofs? I could not read Gantmacher to look.
- Does Theorem 1 of Pinkus 1998 cover the deletion of the first and the last index, or only `1 < k < n`? The extraction I read renders `≤` and `<` alike. The statement 2.3 is true for every `k` either way (the end indices follow from Theorem A of the same paper, and the route given does not use that `k` is interior); if the source restricts `k`, the locator for the end cases would be Theorem A.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 criterion | all 2210 TN `3×3` and 56 TN `2×2` matrices with entries in `{0,1,2}`; `n = 0, 1`; the three Checks | oscillatory ⇔ (det ≠ 0 and adjacent > 0): 0 mismatches; `[0]`: both false; `diag(1,2)`: both false; all-ones: det 0 | holds | none |
| 1.1 route, chain of step 3 | `γ=(0,3) → β=(1,2)`; bound by induction on `g_k = γ_k − k` | one round gives `δ=(0,2)`, `η=(1,2)`; index `k` done after `≤ (n−p)+k ≤ n−1` rounds | holds | none |
| 1.1 Check 4 | `A = ((1,1,1),(1,2,2),(0,1,2))` | product of the four factors equals `A`; minor rows `0,1` cols `1,2` = `0`; det `1`; `A²` TP | holds | none |
| 1.2 exponent | same 2210 + 56 matrices; `M = (min(i,j)+1)`, `n = 2..5` | oscillatory ⇒ `A^(n−1)` TP: 0 failures; `M^(n−1)` TP, `M^(n−2)` not TP for `n = 3,4,5` | holds, sharp | none |
| 1.3 inverse | all oscillatory among the 2210; `M` of size 3 | `D A⁻¹ D` TN with TP square: 0 failures; `D M⁻¹ D = ((2,1,0),(1,2,1),(0,1,1))`, `M⁻¹[0,1] = −1` | holds | none |
| 2.1 spectrum | `((2,1,0),(1,2,1),(0,1,2))`; `n = 0, 1`; `diag(1,1)` | charpoly `(X−2)(X²−4X+2)`, roots `2±√2, 2`; `n=0`: `1 = 1`; `diag(1,1)` double root, not oscillatory | holds | none |
| 2.2 sign changes | eigenvectors `(1,√2,1)`, `(1,0,−1)`, `(1,−√2,1)`; `u_0+u_2`; `u_1+u_2`; `p > q` | `S⁻=S⁺=0,1,2`; `(2,0,2)`: `0, 2`; `(2,−√2,0)`: `1, 2`; `p > q` forces `c = 0`, excluded | holds | none |
| 2.3 interlacing | 180 deletions from `(x_i^y_j)`, `4×4`, exact root isolation; `m = 0` | all three inequalities: 0 violations (end and middle indices); `m = 0` vacuous | holds | none |
| 3.1 Jacobi criterion | all 32405 tridiagonal matrices of sizes 1–3 in the Check's ranges; `((2,1,0),(1,1,1),(0,1,2))` | both sides agree: 0 mismatches; leading minors `2,1,0`, TN, singular | holds | none |
| 3.2 discrete Sturm | `((0,1),(1,0))`; `((0,−1),(−1,0))`; shift `J + t` | `(1,1)`: 0 changes, `(1,−1)`: 1; negative entry: top eigenvector `(1,−1)`; leading minors of `J+t` monic in `t` | holds | none |
| 4.1 single-pair | all 819 pairs `ψ, χ ∈ {1,2,3}^n`, `n = 1..3` | oscillatory ⇔ `ψ/χ` strictly increasing: 0 mismatches; `n=2` det `= ψ_0χ_1(ψ_1χ_0 − ψ_0χ_1)` | holds | none |
| 4.2 beaded string | ends `0, 2`, beads `1/3, 1/2, 5/4`, `T = 3`; one bead; two beads | `K G = 1` exactly, `G` oscillatory; `K = (2T)`; `K = ((2,−1),(−1,2))`, `ν = 1, 3`, modes `(1,1)`, `(1,−1)` | holds | none |
| R01: "stiffness matrices are oscillatory" | `K = ((2,−1),(−1,2))` | entry `−1 < 0`: not TN; `D K D = ((2,1),(1,2))`, minors `2, 3`: oscillatory | sentence false | R01 |
| Conventions: `S⁻ = S⁺` criterion | `(0)`, `(0,1)`, `(1,0,1)`, `(1,0,−1)`, `(1,0,0,−1)`, zero vector | `0=0` (hence `n ≥ 2`); `0≠1`; `0≠2`; `1=1`; `1≠3`; `0≠n−1` | holds | none |
| 1.3 route, Jacobi sign | parity of `ΣJᶜ + ΣIᶜ` | `= 2·Σ all − ΣI − ΣJ ≡ ΣI + ΣJ` | holds | none |

- Source locators checked against the text: 9 (Fomin–Zelevinsky Theorem 30 at FominZelevinsky2000 line 1422; Pinkus 1996 Proposition 5.1, Theorems 5.2, 5.3, 5.4 and the first paragraph of the proof of 5.2 at Pinkus1996 lines 1492, 1507, 1530, 1578, 1609; Pinkus 1998 Theorem 1, Theorems A and B, §2 at Pinkus1998 lines 45, 63, 80, 83–161).
- Library declarations opened at the pin: 8 of Tau Ceti (`TauCeti/LinearAlgebra/Matrix/PerronFrobenius/Positive.lean` lines 159, 232, 268; `.../PerronFrobenius/Irreducible.lean` lines 212, 245; `TauCeti/LinearAlgebra/ExteriorPower/Basis.lean` line 226; `TauCeti/LinearAlgebra/Matrix/Divisibility.lean` line 183; `TauCeti/LinearAlgebra/Matrix/Determinant/Jacobi.lean` line 54) and 10 of Mathlib by `#check`; each matches its contract.
- Not in the pinned libraries, as the README says: products of totally nonnegative matrices (`Mathlib/LinearAlgebra/Matrix/Determinant/TotallyNonneg.lean` has no product lemma; Tau Ceti has no use of `IsTotallyNonneg`), a strict modulus bound in the Perron–Frobenius files, eigenvalues of compounds.
- Cross-roadmap citations resolved: TotalNonnegativityAndBidiagonalFactorization 1.1, 1.2, 2.4, 3.1, 3.2 at its open head (statements and the three copied definitions agree character for character); SpecialFunctionsOrthogonalPolynomialsGeneral 1.3, 5.1, 5.4, 7.1; SpecialFunctionsHeun 4.2; SpecialFunctionsMathieu 3.1; SpecialFunctionsBessel 10.1; RandomMatrices Layer 1, all on main.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The only roadmap supplier is an open pull request adding a new roadmap; no change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 10 `sorry` warnings and nothing else; no `set_option`, no sorry'd data, single `import Mathlib`. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: none of the 10 theorems closes. Signatures read against the README: generality agrees, no binder lost.
- Headline theorems (criterion, exponent, spectrum, sign changes, interlacing, discrete Sturm, beaded string): all stated; no padding found.
- Automatic checks: all passed at this head.

Overlap check: read TotalNonnegativityAndBidiagonalFactorization, FiniteJacobiMatricesAndInverseSpectralProblems, NonintersectingPathsAndLGV, DenseEigenvalueAlgorithms (open) and PeriodicNonnegativeMatrices (main); `IsTotallyPos`, `fillSigns`, `maxSignVariations` and the factorization, Cryer and variation-diminishing theorems are owned by TotalNonnegativityAndBidiagonalFactorization and cited; the strict Perron theorem for primitive matrices is owned by ClassicalErgodicTheory §8.6 (C01); the two open neighbours both exclude oscillation theory from their scope; nothing else shared.

Source independence: 10 passages compared with 3 sources (FominZelevinsky2000, Pinkus1996, Pinkus1998), none shared beyond formulas and standard definitions; largest share Gantmacher 1959, about 14 of 31 locators, whose text and contents could not be read; contents compared with Pinkus1996 §5 (criterion, main theorem, Perron, Kronecker): independent, the layers do not follow it.

Research link: The headline theorems are Gantmacher–Krein's spectral theory of oscillation matrices (1937, 1950), Pinkus's interlacing theorem (1998, after Friedland 1985 and Karlin–Pinkus 1974), and the characterization of oscillatory matrices that Fomin–Zelevinsky (2000) place in their double Bruhat cell parametrization; rests on Pinkus1998 §1, Pinkus1996 §5 and FominZelevinsky2000 Theorem 30.

## Not verifiable

- Gantmacher, *The Theory of Matrices*, Vol. 2, Ch. XIII §§8–9 (pp. 100–111, Theorem 13, the Jacobi example, formulas (114)–(115), (133)–(143), item 3): no legal copy found; the linked archive.org item is a third party's upload, and a search by citation found none. The statements it is cited for were checked against Pinkus 1996 and by computation instead; the page numbers and the route of the lower bound in 2.2 were not.
- Whether Theorem 1 of Pinkus 1998 includes the end indices `k` (the extraction does not distinguish `≤` from `<`).
- The descriptions of outside Lean repositories under "Prior formalization" (file names, declaration names, commits): not opened.

## Source issues

- **Misprint** in Pinkus1996 at Theorem 5.2, printed page 29: the source says the bounds hold for indices with `1 ≤ p ≤ q ≤ n` while summing from `q` to `p`; it should be `1 ≤ q ≤ p ≤ n`, as in the 1998 paper's Theorem A; affects nothing.
- **Misprint** in Pinkus1996 at the proof of Theorem 5.3, printed page 29: the source says "any other eigenvector" where the following line treats it as a scalar; it should be "any other eigenvalue"; affects nothing.

## For the human reviewers

- **Licence.** The References link Gantmacher Vol. 2 (Chelsea, 1959) as an "open copy" on archive.org (`TauCetiRoadmap/OscillationMatricesAndSmallVibrations/README.md`, line 627). It is a user upload of a commercially published translation; I could not classify the host and did not read it.
- **Not tested.** Gantmacher has the largest share of the locators (about 14 of 31); wording and arrangement were not compared with it. All its locators lie in one section (§9) and its neighbour §8.
