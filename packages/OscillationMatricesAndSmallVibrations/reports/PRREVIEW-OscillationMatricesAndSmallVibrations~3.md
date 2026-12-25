# Review of OscillationMatricesAndSmallVibrations (pull request #3353 at 0e873b5)

**Verdict:** accepted

**Summary.** Accepted: the 63 changed lines add credit to three public Lean developments (PaperLib, RealRooted, lean_dft) and the line `core = true`; no statement and no line of `Suggested.lean` changed. Every declaration the new text names was opened in its repository and states what the README says of it, and what the README calls new was not found in the files read. There are three small corrections (one new: a locator attached to the wrong class of matrices; two carried over) and two format notes, none blocking. Gantmacher's book still could not be read from a legal copy; that, the archive.org link and the relation to PaperLib are left for a human.

## C01 — Pinkus 1998, Theorem A is about totally positive matrices, not oscillatory ones

The list of what is not treated (scope section, lines 526–527) now reads "strict interlacing for deletion of the first or last row and column of an oscillatory matrix (Pinkus 1998, Theorem A; proved in PaperLib and in RealRooted …)". The words "of an oscillatory matrix" are new, and with them the locator no longer fits: Theorem A of that paper is stated for a strictly totally positive matrix, in the roadmap's terms a totally positive one (Pinkus1998 line 63, with the interlacing clause at lines 71–73). The oscillatory form is the one the two Lean developments prove (`Matrix.IsOscillatory.strict_interlacing_castSucc`, `IsTotallyNonneg.leading_charpoly_strictInterlaces`). The statement itself is true (Gantmacher–Krein); only the reader who follows the locator finds a narrower theorem.

Smallest change: "strict interlacing for deletion of the first or last row and column (Pinkus 1998, Theorem A, for totally positive matrices; proved for oscillatory matrices in PaperLib and in RealRooted, Prior formalization)".

## C02 — With a single bead the stiffness matrix is oscillatory, so "their stiffness matrices `K` are not" needs "for two or more beads"

Carried over, unchanged at this head (Examples of Layer 1, lines 188–189). For one bead there are no entries next to the diagonal: the roadmap's own Check in 4.2 gives `K = (2T)`, a positive `1 × 1` matrix, which is totally positive and so oscillatory. The parenthesis shows which case is meant, so no result is affected.

Smallest change: "for two or more beads their stiffness matrices `K` are not (…)".

## C03 — The description does not mention the citation of ClassicalErgodicTheory

Carried over. The *Needs:* line of 2.1 and the scope section cite ClassicalErgodicTheory 8.6, item 1 (finite Perron–Frobenius for primitive matrices). The description still says only that the strict part of Perron's theorem is "proved inside the routes", and its "Builds on" list does not name ClassicalErgodicTheory. A line there would be right, for example: "ClassicalErgodicTheory, on main: its finite Perron–Frobenius theorem (8.6, item 1) is cited in 2.1 and in the scope section; the argument in the route of 2.1 is an alternative." The description's account of this head's own change (the credit to the three developments, `core = true`, no Lean statement changed) agrees with the head.

## N01 — The Summary uses `D` and `K` before either is introduced

Carried over (line 7, "the sign change `D K D`"): `D` is defined in the Conventions and `K` in 4.2. Words would serve a reader who starts at the overview.

## N02 — Two declarations would make the new credits exact

The lean_dft entry rests the case `p = q = k` of 3.2 on `signVariations_eigenvector` and the nonzero end entries; these give `S⁻(u_k) = k`, and `S⁺(u_k) = k` also needs that an interior zero has neighbours of opposite signs, which the same file proves as `Matrix.IsJacobi.eigenvector_zero_interior`. The PaperLib entry derives the case `p = q = k` of 2.2 from the normalized eigenvectors by a parenthesis; the same file states it directly for any nonzero eigenvector, as `Matrix.IsOscillatory.eigenvector_boundary_sign`. Naming them would save a reader the step. (Line 527 also runs past the file's line width.)

## Questions for the author

- (Carried over.) 1.3 and 4.1 carry "(Proved here.)" and no locator. Both are classical; is there a locator you could add next to the proofs? I could not read Gantmacher to look.
- (Carried over.) Does Theorem 1 of Pinkus 1998 cover the deletion of the first and the last index, or only `1 < k < n`? The extraction I read renders `≤` and `<` alike. Statement 2.3 is true for every `k` either way.

## Previous findings

The previous report, of `ce54424`, had no finding; its two small corrections and its format note are accounted for here.

- C01 (previous) — not repaired: Layer 1 Examples still read "their stiffness matrices `K` are not (the entries next to the diagonal are negative)"; written again as C02.
- C02 (previous) — not repaired: the description's "Builds on" list and supplier paragraph still do not name ClassicalErgodicTheory; written again as C03.
- N01 (previous) — not repaired: Summary still reads "their inverses after the sign change `D K D`"; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.3, new sentence: PaperLib proves the totally nonnegative and totally positive cases; the oscillatory case is new | `M = (min(i,j)+1)`, size 3 | `M` minor rows `0,1`, cols `1,2` `= 0`: oscillatory, not totally positive; `D M⁻¹ D = ((2,1,0),(1,2,1),(0,1,1))`, corner entry `0`: PaperLib's two theorems give only total nonnegativity | holds | none |
| 2.1, new sentence: proved in PaperLib | `Matrix.IsOscillatory.exists_strictAnti_pos_charpoly` | same conclusion (`StrictAnti`, positive, `charpoly = ∏ (X − C λ_k)`), with `0 < n`; `n = 0`: both sides `1` | holds | none |
| 2.2, new sentence: case `p = q = k` and upper bound for `p = 0` | `eigenvector_signVar_and_endpoints`, `signVarMax_le_of_pluckerVec_pos`; `(1,0,1)` | PaperLib `signVarMin`, `signVarMax` on `(1,0,1)`: `0` and `2`; README `S⁻`, `S⁺`: `0` and `2`; lower bound for combinations: only a private lemma for one eigenvector | holds | none |
| Scope and Prior formalization: end deletions give 2.3 for `k = 0, m` | `V = (x_i^j)`, `x = 1,2,3` | `charpoly V = X³ − 12X² + 15X − 2`, `λ ≈ 10.603, 1.245, 0.1515`; delete last: `2.618, 0.382`; delete first: `10.424, 0.576`; strict interlacing, hence 2.3's three inequalities | holds | none |
| Scope: locator "Pinkus 1998, Theorem A" for oscillatory matrices | Pinkus1998 lines 63–73 | source hypothesis: STP (all minors positive); README sentence: oscillatory | locator narrower than sentence | C01 |
| 3.2, new sentence: lean_dft, applied to `−J`, symmetric case `p = q = k` | `J = ((2,1,0),(1,2,1),(0,1,2))`, `u_1 = (1,0,−1)` | `−J`: negative off-diagonal, eigenvalues `−2−√2 < −2 < −2+√2`; one eigenvalue below `−2`; `signVariations (1,0,−1) = 1 = k`; `S⁺ = 1` needs neighbours `1, −1` of opposite sign | holds | N02 |
| RealRooted entry: hypotheses are the right side of 1.1 | `IsTotallyNonneg.leading_charpoly_strictInterlaces` | hypotheses `IsTotallyNonneg`, `det ≠ 0`, `0 < A i.castSucc i.succ`, `0 < A i.succ i.castSucc`; conclusions: interlacing, multiplicity one, no common root, roots positive | holds | none |

The rows of the earlier reviews for the untouched statements (1.1–1.3, 2.1–2.3, 3.1, 3.2, 4.1, 4.2, the Conventions, the string examples) stand as in the previous review, of `ce54424`; the diff changes no statement and no line of `Suggested.lean`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | ClassicalErgodicTheory 8.6, item 1 | yes, on main (§8.6, item 1 "Finite Perron–Frobenius") | yes: primitive nonnegative matrix, simple dominant eigenvalue | unchanged by the diff |
| 2.2 | TotalNonnegativityAndBidiagonalFactorization 3.1 | yes, on main (§3.1) | yes: `S⁺(x) + S⁻(x̄) = n` for `x : Fin (n+1) → ℝ` | unchanged by the diff |
| 1.3 | none (own 1.1, libraries) | – | – | – |
| 3.2 | none (own 2.2, 3.1) | – | – | – |

- Outside declarations opened: 14 in PaperLib `PaperLib/Analysis/TotalPositivity/` (`Banded.lean`, `BidiagonalOscillatory.lean`, `OscillatorySpectral.lean`, `OscillatorySignVariation.lean`, `JacobiInverse.lean`, `JacobiTridiagonal.lean`, main branch of 2026-12-24), 2 in RealRooted `RealRooted/OscillatoryInterlacing.lean`, 6 in lean_dft `ForMathlib/LinearAlgebra/Matrix/Jacobi.lean`; all exist under the names the README gives, in the namespaces it gives; no `sorry` in any of the 24 files of the PaperLib directory, nor in the other two files; the three repositories report Apache-2.0.
- "New here" claims: the 24 PaperLib files were searched for an entry criterion (`IsOscillatory ↔` with adjacent entries), an exponent `n − 1`, a stated oscillatory `D A⁻¹ D` and a lower bound for combinations: none found (the criterion there is by primitivity of compounds, as the README says).
- Source locators checked this round: 1 (Pinkus 1998, Theorem A, Pinkus1998 lines 63–73); of the seeded sample, 1.3, 2.1, 2.2 and 3.2 fall in changed passages, and their changes cite no source.
- Dependency check: `depcheck: 134 roadmaps, 643 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`. No change outside the folder against the merge base.
- Elaboration: `Suggested.lean` elaborates with 10 `sorry` warnings and nothing else. Automatic checks: all passed at this head.
- `metadata.toml`: `topic = "math.SP"`, `core = true`; the roadmap builds matrix theory (linear algebra and analysis), a core area.
- Pull request text read against the head: one omission (C03); no sentence contradicted.
- Filed text: none found.

Overlap check: read TotalNonnegativityAndBidiagonalFactorization (main), FiniteJacobiMatricesAndInverseSpectralProblems (open), SchurComplementsAndInertia (main and open), RouthHurwitzAndStablePolynomials and SplineApproximationAndTotalPositivity as listed closest; the diff adds no object and no target, so ownership is as in the previous review: `IsTotallyPos`, `fillSigns`, `maxSignVariations`, the factorization, Cryer and variation-diminishing theorems are owned by TotalNonnegativityAndBidiagonalFactorization and cited; the strict Perron theorem by ClassicalErgodicTheory §8.6 and cited; nothing else shared.

Source independence: changed passages only: the 6 changed passages compared with 1 source (Pinkus1998, at Theorem A) and with the docstrings of the three Lean developments they describe, none shared; largest share Gantmacher 1959, about 14 of 31 locators, whose text and contents could not be read; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: The headline theorems are Gantmacher–Krein's spectral theory of oscillation matrices (1937, 1950), Pinkus's interlacing theorem (1998, after Friedland 1985 and Karlin–Pinkus 1974), and the characterization of oscillatory matrices that Fomin–Zelevinsky (2000) place in their double Bruhat cell parametrization; rests on Pinkus1998 §1, Pinkus1996 §5 and FominZelevinsky2000 Theorem 30.

Scope: mainstream mathematics — matrix theory (math.SP). Headlines stated in Pinkus, Linear Algebra Appl. 279 (1998), venue read from the paper's running head; Pinkus's 1996 survey (Kluwer volume, per README; author's copy read); Fomin–Zelevinsky (arXiv text read; Math. Intelligencer 2000 per README); Gantmacher (Chelsea 1959, not read). No cited repository is the pull request author's; Mathlib and Tau Ceti supply the lowest rung.

## Filed text

Filed text: none found.

## Not verifiable

- Gantmacher, *The Theory of Matrices*, Vol. 2, Ch. XIII §§8–9: no legal copy found (as in the previous reviews); the changed passages cite it nowhere new.
- "The file and the files it imports contain no `sorry`" (RealRooted entry): the file itself has none; its imports were not opened. Likewise the imports of the PaperLib and lean_dft files outside the directories read.
- The outside repositories were read at their main branches of 2026-12-24/25, not at the commits the description names (6fbdced, 06b251a, 819d295).
- The descriptions of the five repositories under "Related definitions and results" (untouched by the diff): not opened.
- Whether Theorem 1 of Pinkus 1998 includes the end indices `k`.

## Source issues

- **Misprint** in Pinkus1996 at Theorem 5.2, printed page 29: the source says the bounds hold for indices with `1 ≤ p ≤ q ≤ n` while summing from `q` to `p`; it should be `1 ≤ q ≤ p ≤ n`, as in the 1998 paper's Theorem A; affects nothing.

## For the human reviewers

- **Licence.** The References link Gantmacher Vol. 2 (Chelsea, 1959) as an "open copy" on archive.org (`TauCetiRoadmap/OscillationMatricesAndSmallVibrations/README.md`, References). It is a user upload of a commercially published translation; I could not classify the host and did not read it.
- **Not tested.** Gantmacher has the largest share of the locators (about 14 of 31); wording and arrangement were not compared with it. All its locators lie in one section (§9) and its neighbour §8.
- **Licence.** PaperLib (google-deepmind/formal-papers, Apache-2.0) proves 2.1 and parts of 2.2 and 2.3. `Suggested.lean`'s 2.1 has the same statement shape as `Matrix.IsOscillatory.exists_strictAnti_pos_charpoly`; declaration and binder names differ, and the README says nothing is taken from it.
