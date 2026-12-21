# Review of TableauEnumeration (pull request #6060 at b831d87)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and the repairs introduce no new problem. The transposition rule for descents is now cited from SymmetricFunctions §2.6, and the expansion `s_μ p_α = Σ_λ χ^(λ/μ)(α) s_λ` is stated in `Suggested.lean`; I recomputed it in 0 to 4 variables and it holds. The three small corrections and the format note are repaired as well; one new format note, not blocking. The humans are still asked to note that the source cited most (Stanley, EC2) could not be read, and that §3.3 follows a construction of the Axiom formalization.

## N01 — §2.2 item 1 is stated in Λ, its Lean form in finitely many variables, and the library statements it uses are not named

`schurPoly_mul_prod_psum` is the image of item 1 in `MvPolynomial σ R` for every finite σ, which is equivalent to the statement in Λ, but the README says so nowhere, and neither the needs line of §2.2 nor the Tau Ceti list of the supplier contracts names `TauCeti.schurPoly`, `MvPolynomial.psum` or `TauCeti.psum_mul_schurPoly` (the one-strip case at the pin, which the statement iterates). A clause in item 1 ("in finitely many variables this is the iteration of `TauCeti.psum_mul_schurPoly`") and the three names in the contracts would let a reader match the two.

## Previous findings

- R01 — repaired: §1.1 now reads "The descent set of the transpose `Tᵗ` of a standard tableau is the complement of `Des(T)` in `{0, …, n − 2}` by SymmetricFunctions §2.6"; the Scope gives it to SymmetricFunctions; `skewDescents_transpose` is gone from this folder's Lean file.
- R02 — repaired: `schurPoly_mul_prod_psum` is stated with the positivity hypothesis on the list, and the docstring now says "items 2 and 4 of §2.2 need skew Schur functions in `Λ_R`".
- C01 — repaired: "Pak–Vallejo 2005, which relates the hexagonal form of Berenstein–Zelevinsky triangles, a nonnegative labelling different from the patterns here, to Littlewood–Richardson triangles and hives"; this is what Pak–Vallejo §5 does.
- C02 — repaired: "the same for every i from 1 to n − 1, the entries being numbered 1, …, n here".
- C03 — repaired: the docstring of `descents` cites SymmetricFunctions §2.6.
- N01 — repaired: no remark about unchecked locators is left in the README; the Macdonald and Sagan locators are coarsened to "I.3 and I.7" and "Chapter 4", and the *Handbook* pages of Adin–Roichman are dropped.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| §2.2 item 1, `schurPoly_mul_prod_psum` | N = 0…4 variables; (μ, a) = ((1),[2]), ((2,1),[2,1]), ((2,1),[1,2]), ((1,1),[3]), ((2),[2,2]), ((2,2),[3,1]) | (1)·p₂ = s₃ − s₁₁₁; (2)·p₂² has χ = 1, 2, −2, −1, 2, −1, 1; both sides equal as polynomials for every N | holds | none |
| same, degenerate | a = [] ; μ = ∅, a = []; N = 0 with μ = (1), a = [1] | χ^(λ/μ)([]) = [λ = μ], so s_μ = s_μ; 1 = 1; 0·0 = 0 | holds | none |
| same, hypothesis `0 < x` | a = [0], μ = ∅, N = 2 | left p₀ = 2; right: no chain, since a rim hook is nonempty, 0. Excluded by `ha` | hypothesis needed, present | none |
| same, order of a | (2,1) with [2,1] and [1,2] | identical coefficients 1, 1, 1, −1, −1, −1 on (5,1), (4,2), (4,1,1), (3,1,1,1), (2,2,1,1), (2,1,1,1,1) | agrees with `skewCharacter_perm` | none |
| §1.1 transposition, cited from SymmetricFunctions §2.6 | T = 0 1 / 2, n = 3 | Des T = {1}; Des Tᵗ = {0} = {0, 1} \ {1} | holds; agrees with the Check of §1.1 | none |
| Summary, descents on a skew shape | (2,1), entries 1…3 | descent at 1: one tableau; at 2: one tableau | holds, i from 1 to n − 1 | none |

The rows of the previous review for the statements this change does not touch stand as in that review, of `4610b53`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.1 | SymmetricFunctions §2.6 | yes | yes | bullet *Transposition*, with `skewDescents_transpose` in that roadmap's Lean file |
| §1.1 | WordAndPermutationStatistics §1.1 | yes | yes | unchanged |
| §1.1 | TableauAlgorithms §1.3 | yes | yes | unchanged |
| §2.2 | SymmetricFunctions §§1.2, 2.2 | yes | yes | §2.2 has `s_μ p_r = Σ_λ (−1)^(ht(λ/μ)) s_λ` for `r ≥ 1`, which item 1 iterates |
| §2.2 | TableauAlgorithms §2.2 | yes | yes | unchanged |
| §2.2 | SchurWeyl §§7.5, 7.10 | yes | yes | unchanged |
| §3.3 | SchurWeyl §7.2 | yes | yes | unchanged |

- Source locators checked against the text: 1 (Pak–Vallejo §5: the hexagon relations, the definition as nonnegative labellings, Theorem 5.2 and Corollary 5.3, at PakVallejo lines 313–329 and 365–370; the footnote that Stanley's triangles differ, line 74).
- Library declarations opened at the pin: 4 (`TauCeti.psum_mul_schurPoly`, `TauCeti.schurPoly`, `TauCeti.psumPart_eq_sum_spechtCharValue_smul_schurPoly`, `MvPolynomial.psum`); the first holds for every finite alphabet and `0 < r`, so the new statement follows from it by induction on the list and is not one of its instances.
- Duplication: no border-strip tableau, skew character or iterated product `s_μ p_α` in the pinned Tau Ceti or in another roadmap, on main or open.
- Dependency check: `depcheck: 66 roadmaps, 233 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (20 theorems); `simp` in place of the `sorry` of `schurPoly_mul_prod_psum` makes no progress, and `rfl` does not close it.
- Pull request text: the row for this roadmap, the paragraph on SymmetricFunctions (§2.6) and the Sources paragraph agree with this head; nothing outside the pull request's own roadmap folders and its record file changes.
- Fingerprints: no unit of this folder changes fingerprint. `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read SymmetricFunctions, SchurWeyl, NonintersectingPathsAndLGV, DifferentialPosets; the transposition rule for descents is SymmetricFunctions §2.6's and is cited here; nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (Pak–Vallejo), none shared; largest share EC2, about 30 of 60 locators, text not readable; no layer added, removed or reordered.

Research link: Layer 3 states the Littlewood–Richardson coefficient in the forms of Berenstein–Zelevinsky (1992) and Zelevinsky (1981), which Pak–Vallejo (2005) and van Leeuwen (2001) build on; Layer 1 is Gessel (1984) and Garsia–Gessel (1979), surveyed by Adin–Roichman (2015). Rests on the README's references and the three texts read.

Scope: mainstream mathematics — Stanley, EC2 (Cambridge University Press, 1999) and Berenstein–Zelevinsky (J. Algebraic Combin. 1, 1992) as listed in Pak–Vallejo's references; van Leeuwen (MSJ Memoirs 11, 2001) and Adin–Roichman (Handbook of Enumerative Combinatorics, CRC, 2015; arXiv text read). No cited manuscript or repository is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- Stanley, EC2 (both editions): every locator, including the series number and year of the second edition and the second-edition pages; no legal copy was found.
- Macdonald I.3 and I.7, Sagan Chapter 4: books not readable legally.
- The page ranges in the References (Gessel, Fomin–Greene, van Leeuwen's printed version, Pak–Vallejo's journal version) and Propp, *Handbook* p. 564: only the arXiv text of Pak–Vallejo was read.

## Source issues

- none

## For the human reviewers

- Not tested: EC2 carries about half of the locators and its text could not be read; the pull request's description says EC2 was not read and that its numbers rest on the Axiom labels and a colleague's locators.
- Licence: the explicit bijection of §3.3 (the array `Ã`, the entry formula, the inverse by row counts) follows `YoungTableau/LittlewoodRichardson/BZPattern.lean` of AxiomMath/EnumerativeCombinatorics (Apache-2.0, copyright Colin Defant), which the README cites.
