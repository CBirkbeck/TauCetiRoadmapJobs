# Review of OscillationMatricesAndSmallVibrations (pull request #3353 at ce54424)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the stiffness matrix of a beaded string called oscillatory) is repaired in both places, and the 28 changed lines introduce no false statement about any stated result. The new sentences were recomputed exactly (`K`, `D K D` and `G` for three strings) and the new citation of ClassicalErgodicTheory 8.6 was read on main. There are two small corrections and one format note, none blocking. Gantmacher's book, the source cited most, still could not be read from a legal copy; that and the archive.org link are left for a human to decide.

## C01 — With a single bead the stiffness matrix is oscillatory, so "their stiffness matrices `K` are not" needs "for two or more beads"

The Examples of Layer 1 (lines 187–188) now say that the stiffness matrices are not oscillatory, "(the entries next to the diagonal are negative)". For one bead there are no such entries: the roadmap's own Check in 4.2 gives `K = (2T)`, a positive `1 × 1` matrix, which is totally positive and so oscillatory (and `D = (1)`, `D K D = K`). The parenthesis shows which case is meant, so no reader is led to a wrong result, but the sentence as written covers `n = 1`.

Smallest change: "for two or more beads their stiffness matrices `K` are not (…)".

## C02 — The description does not mention the new citation of ClassicalErgodicTheory

Since the last head, the *Needs:* line of 2.1 and the scope section cite ClassicalErgodicTheory 8.6, item 1 (finite Perron–Frobenius for primitive matrices) as the owner of the strict Perron theorem. The description's supplier paragraph still says only that the strict part of Perron's theorem is "proved inside the routes", and its "Builds on" list does not name ClassicalErgodicTheory. A line there would be right, for example: "ClassicalErgodicTheory, on main: its finite Perron–Frobenius theorem (8.6, item 1) is cited in 2.1 and in the scope section; the argument in the route of 2.1 is an alternative."

## N01 — The Summary uses `D` and `K` before either is introduced

The repaired sentence of the Summary (line 7) speaks of "the sign change `D K D`"; `D` is defined in the Conventions and `K` in 4.2. In the overview, words would serve a reader who starts there: "and so are the stiffness matrices, their inverses, after reversing the signs of the entries in a checkerboard pattern; these are Jacobi matrices".

## Questions for the author

- (Carried over.) 1.3 and 4.1 carry "(Proved here.)" and no locator. Both are classical; is there a locator you could add next to the proofs? I could not read Gantmacher to look.
- (Carried over.) Does Theorem 1 of Pinkus 1998 cover the deletion of the first and the last index, or only `1 < k < n`? The extraction I read renders `≤` and `<` alike. Statement 2.3 is true for every `k` either way; if the source restricts `k`, the locator for the end cases would be Theorem A.

## Previous findings

- R01 — repaired: Summary: "Green's matrices of strings with beads are oscillatory, and so are their inverses after the sign change `D K D`"; Layer 1 Examples: "their stiffness matrices `K` are not … and `D K D` is, by 1.3" (see C01 for `n = 1`).
- C01 (previous) — repaired: the scope list and the *Needs:* line of 2.1 cite "ClassicalErgodicTheory 8.6, item 1", keeping the route's argument as an alternative.
- C02 (previous) — repaired: Layer 3 Examples: "oscillatory by 1.3 applied to the Green's matrix of 4.2, since `K = G⁻¹`".
- N01 (previous) — repaired: Conventions: "the letters are exchanged as well as shifted (Pinkus sums from `q` to `p`, 2.2 here from `p` to `q`)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary and Layer 1 Examples: `G` oscillatory, `K` not, `D K D` oscillatory | ends `0, 2`, beads `1/3, 1/2, 5/4`, `T = 3` | `K = ((27,−18,0),(−18,22,−4),(0,−4,8))`, `K G = 1`; least minor: `K` `−144`; `D K D` `0`, `(D K D)²` `72`; `G` `0`, `G²` `1/2985984` | holds | none |
| same | two beads at `1, 2` on `[0, 3]`, `T = 1` | `K = ((2,−1),(−1,2))`, least minor `−1`; `D K D` least minor `1` (totally positive); `G` least minor `1/3` | holds | none |
| same, degenerate | one bead at `1` on `[0, 2]`, `T = 1` | `K = (2)`, least minor `2`: totally positive, oscillatory; `D K D = K`; `G = (1/2)` | "`K` is not" fails for `n = 1` | C01 |
| Summary: `D K D` "are Jacobi matrices" | the three strings above | tridiagonal, adjacent entries `18, 4` and `1`: positive; `n = 1`: no adjacent entry | holds | none |
| Layer 3 Examples: `D K D` oscillatory by 1.3 since `K = G⁻¹` | three-bead string | `K G = 1` exactly; `D G⁻¹ D = D K D`; 1.3's conclusion matches the computed minors (`0` and `72`) | holds | none |
| 2.1 *Needs:* and scope: ClassicalErgodicTheory 8.6, item 1 covers the strict Perron theorem used | positive matrix `B`: `B¹ > 0`, so primitive | item 1 on main: primitive nonnegative `B`, spectral radius a simple eigenvalue, every other eigenvalue of smaller modulus; the route of 2.1 uses exactly these two facts | citation supports the use | none |
| Conventions: letters exchanged against Pinkus | Pinkus 1996 Theorem 5.2; statement 2.2 | source: sum from `i = q` to `p`, bounds `q − 1` and `p − 1` (Pinkus1996 lines 1511–1525); here sum over `[p, q]`, bounds `p` and `q` | holds | none |

The rows of the previous review for the untouched statements (1.1–1.3, 2.1–2.3, 3.1, 3.2, 4.1, 4.2 and the Conventions on `S⁻ = S⁺`) stand as in the previous review, of `3be3358`; the diff changes no statement and no line of `Suggested.lean`.

- Source locators checked against the text this round: 1 (Pinkus 1996 Theorem 5.2, Pinkus1996 lines 1507–1527, for the changed sentence of the Conventions); of the seeded sample only 2.1 falls in a changed passage (its *Needs:* line), and its change cites no source.
- Cross-roadmap citations resolved: 1 new (ClassicalErgodicTheory §8.6, item 1, on main, `TauCetiRoadmap/ClassicalErgodicTheory/README.md` line 2202); citations found nowhere: none.
- Library declarations: none added or changed by the diff; the two names the tools could not find (`Matrix.HasPositiveMinors`, `Matrix.HasNonnegativeMinors`) are in the "Prior formalization" paragraph and belong to an outside repository, not to the pins.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. The new supplier citation is of a roadmap on main. No change outside the folder.
- Elaboration: `Suggested.lean` (unchanged since `3be3358`) elaborates with 10 `sorry` warnings and nothing else.
- Automatic checks: run again on this head; all passed.
- Pull request text read against the head: one omission (C02); no sentence contradicted.

Overlap check: read TotalNonnegativityAndBidiagonalFactorization and FiniteJacobiMatricesAndInverseSpectralProblems (open; both name oscillatory matrices and their spectral theory as outside their scope, at their heads), SchurComplementsAndInertia (open; scope section read, nothing shared), NonintersectingPathsAndLGV, DenseEigenvalueAlgorithms and PeriodicNonnegativeMatrices (as read in the previous review; the diff touches no object they name); a search of all open heads and main for oscillatory matrices, the beaded string and its stiffness matrix found no other owner; `IsTotallyPos`, `fillSigns`, `maxSignVariations` and the factorization, Cryer and variation-diminishing theorems are owned by TotalNonnegativityAndBidiagonalFactorization and cited; the strict Perron theorem for primitive matrices is owned by ClassicalErgodicTheory §8.6 and is now cited; nothing else shared.

Source independence: changed passages only: the 5 changed passages compared with 1 source (Pinkus1996, at Theorem 5.2 and 5.3), none shared (the other four cite no source); largest share Gantmacher 1959, about 14 of 31 locators, whose text and contents could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The headline theorems are Gantmacher–Krein's spectral theory of oscillation matrices (1937, 1950), Pinkus's interlacing theorem (1998, after Friedland 1985 and Karlin–Pinkus 1974), and the characterization of oscillatory matrices that Fomin–Zelevinsky (2000) place in their double Bruhat cell parametrization; rests on Pinkus1998 §1, Pinkus1996 §5 and FominZelevinsky2000 Theorem 30.

## Not verifiable

- Gantmacher, *The Theory of Matrices*, Vol. 2, Ch. XIII §§8–9: no legal copy found (as in the previous review); the changed passages cite it nowhere new.
- Whether Theorem 1 of Pinkus 1998 includes the end indices `k` (the extraction does not distinguish `≤` from `<`).
- The descriptions of outside Lean repositories under "Prior formalization": not opened.

## Source issues

- **Misprint** in Pinkus1996 at Theorem 5.2, printed page 29: the source says the bounds hold for indices with `1 ≤ p ≤ q ≤ n` while summing from `q` to `p`; it should be `1 ≤ q ≤ p ≤ n`, as in the 1998 paper's Theorem A; affects nothing.

## For the human reviewers

- **Licence.** The References link Gantmacher Vol. 2 (Chelsea, 1959) as an "open copy" on archive.org (`TauCetiRoadmap/OscillationMatricesAndSmallVibrations/README.md`, References). It is a user upload of a commercially published translation; I could not classify the host and did not read it.
- **Not tested.** Gantmacher has the largest share of the locators (about 14 of 31); wording and arrangement were not compared with it. All its locators lie in one section (§9) and its neighbour §8.
