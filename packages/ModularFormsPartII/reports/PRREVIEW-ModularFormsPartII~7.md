# Review of ModularFormsPartII (pull request #4811 at e2faae5)

**Verdict:** accepted

**Summary.** An incremental re-review of 13 changed lines since `2defaf5`; no finding. The changed lines replace the declared gap for the rational cusp of the twisted full-level curve by a citation of ModularCurvesPartII §8.8 in §§5.1 and 5.4, the Layer 5 Dependencies, the scope and the contract, add the Tau Ceti linear-disjointness theorem to the same *Needs:* lines and to the contracts, and extend the scope line to name DiophantineApproximationAndTranscendence §5.8; each was read against the supplier section and the pinned declaration and holds. Both small corrections of the previous review are repaired. Accepted with one small correction (the one gap the roadmap still carries from `main`) and one format note, none blocking; nothing is left for a human to decide.

## C01 — One supplier gap inherited from `main` is still declared: the all-prime cuspidal model of `X(N)`

Sections 9.1 and 9.3 (lines 908 and 937), the Layer 9 Dependencies (line 955), the Check at line 923 and the contract at line 1067 still rest on `gap:udc-all-prime-cuspidal-model-of-full-level`, a "What ModularCurvesPartII must provide" contract that no roadmap states: ModularCurvesPartII Layer 11 ends at §11.8, and its §11.4 builds regular resolutions only for `Γ₀(pⁿM)` with `p > 3`, `p ∤ M`, not the minimal regular model of `X(N)_K` at the primes dividing N with the integral `q_N`-expansion along the cusp section. The roadmap had this gap before this pull request, so it does not block; it is listed once.

The repair is the one used for the other two gaps: state it in ModularCurvesPartII as a new section at the end of Layer 11 (§11.9) and cite that section at the five places above, or state it in this roadmap, in Layer 9, if it is judged special to it.

## N01 — "the rational cusp below" in §§5.1 and 5.4 now has a section number

The proof sketches of §5.1 (line 450) and §5.4 (line 474) say "with the rational cusp below", which pointed at the gap contract; the statement is now ModularCurvesPartII §8.8, which the two *Needs:* lines already name. Writing "with §8.8 there" would save the reader the search.

## Previous findings

- none: the previous review, of `2defaf5`, raised no finding (no R item). Its two small corrections are both repaired: the description now names the order for the two meanings of DiophantineApproximationAndTranscendence §5.8 ("Whichever merges second renumbers its new Layer 5 units, there and in ModularFormsPartII"), and the scope line 988 names §5.8.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §5.1 through ModularCurvesPartII §8.8 | level `2m`, `m ≥ 2` | §8.8 asks `m ≥ 3`; used at `2m ≥ 4`; `m = 1` is routed through `ℂ(λ)` (§§2.2, 2.4), not §8.8 | hypothesis covered | none |
| §5.1 `ℂM₂m ∩ ℚ((t)) = M₂m` | `j`, `ζ_m·j` (Checks of §8.8) | `j = t^(−m) + 744 + …` rational, in `ℚ(X(V))`; `ζ_m j` non-rational coefficients, not in it; §8.8 item 3 is exactly the equality used | holds | none |
| §5.1 degree transfer by the pinned theorem | `ℚ(λ) ⊆ M₄` | `[M₄ : ℚ(λ)] = 4` and `[ℂ(X(4)) : ℂ(λ)] = [Γ(2) : ±Γ(4)] = 48/6/2 = 4` | equal | none |
| §5.4 formula | N = 1, 2, 3 | N=2: `(64/12)(3/4) = 4`, index `48/(6·2) = 4`, bound `32/π² ≈ 3.24`; N=3: `(216/12)(3/4)(8/9) = 12`, index `144/12 = 12`; N=1: formula gives 1/2, split off | holds | none |
| §5.4 use of §8.8 | N ≥ 2 | level `2N ≥ 4 ≥ 3`; N = 1 has degree 1 without §8.8 | covered | none |
| Contract line 1041 against the pinned declaration | signature read | `{Γ : Subgroup PSL(2, ℝ)} [DiscreteTopology Γ] (D : Γ.CuspDatum) (K : Subfield ℂ)`; conclusion `(coeffIntermediateField D K).LinearDisjoint ℂ`; README: discrete Γ, cusp datum, subfield K | matches | none |
| Necessity of rational coefficients in the disjointness | K = ℚ, functions 1 and `√2` | `√2·1 − 1·√2 = 0` is a ℂ-relation between ℚ-independent constants; `√2` has a non-rational expansion, so it is outside the coefficient field | hypothesis necessary | none |
| Contract §8.8 (line 1065) against the supplier's §8.8 | clause by clause | supplier: `m ≥ 3`, `V = ℤ/m × μ_m`, pairing `y^a/x^b`; ∞ ℚ-rational, `Ô ≅ ℚ[[t]]`; `t ↦ exp(2πiτ/m)` via §6.4; `ℚ(X(V))` = rational expansions | matches | none |
| Scope line 982, §8.8 clause | against the supplier's title and item 1 | "ℚ-rational split cusp of the twisted curve of `ℤ/m ⊕ μ_m`, `m ≥ 3`"; supplier item 1: rational and split with parameter t | matches | none |
| Scope line 988, §5.8 clause | against the supplier's §5.8 at this head | supplier: Galochkin's condition gives regular singular at every `ξ ∈ ℙ¹(ℂ)`, rational exponents, quasi-unipotent monodromy | matches | none |
| Sample §5.1, CDT locators | CDT25 lines 1766–1798, 1816–1830 | Lemma 4.2.3 stated on printed p.655, proved p.656 (model with `C[2N] ≃ ℤ/2N ⊕ μ_2N`, cusp `i∞` over ℚ); proof of Theorem 4.3.2 pp.656–657 uses `M₂Np ∩ R₂N = M₂N` | supports | none |
| §5.4, CDT locator | CDT25 lines 1831–1845 | (4.3.3) on printed p.657: `(1/2)[Γ(2) : Γ(2N)]`, bound `4N³/π²`, for `N > 1` | supports | none |

The rows of the previous review for untouched statements stand as in that review, of `2defaf5`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1 | ModularCurvesPartII §8.8 | yes, on `main` (Layer 8, last unit) | yes: item 3, for `m ≥ 3`, used at `2m ≥ 4` | replaces the gap token |
| §5.1 | ModularCurvesPartII §§5.14, 6.4, 6.5, 8.1 | yes | yes (unchanged citations; §8.8 itself rests on §§5.14, 6.4, 6.5) | none |
| §5.1 | FuchsianOrbifolds Layer 5 | yes | yes (unchanged) | none |
| §5.4 | ModularCurvesPartII §§5.14, 8.1, 8.8 | yes | yes: function field of `X(2N)` with rational expansions, `2N ≥ 4` | replaces the gap token |
| §5.4 | FuchsianOrbifolds Layer 5 | yes | yes (unchanged) | none |
| Layer 5 Dependencies | ModularCurvesPartII §§5.14, 6.4, 6.5, 8.1, 8.8; FuchsianOrbifolds Layer 5 | yes | the union of the Layer 5 *Needs:* lines | none |
| Scope, line 982 | ModularCurvesPartII §8.8 | yes | yes | none |
| Scope, line 988 | DiophantineApproximationAndTranscendence §5.8 | yes, at this head | yes | none |

- Source locators checked against the text: 3 (CDT Lemma 4.2.3, pp.655–656; proof of Theorem 4.3.2, pp.656–657; (4.3.3), p.657). Of the seeded sample only §5.1 lies in the changed text; §5.3 was read beside it (Theorem 4.3.2, pp.656–657, including the remark that CDT's proof picks the element at the new level: CDT25 line 1819).
- Library declarations opened at the pin: `Subgroup.CompactifiedQuotient.linearDisjoint_coeffIntermediateField` and `coeffIntermediateField` in `TauCeti/NumberTheory/ModularForms/QExpansion/LinearDisjoint.lean`, namespace `Subgroup.CompactifiedQuotient`, as the README names them.
- Cross-roadmap citations resolved: ModularCurvesPartII §§5.14, 6.4, 6.5, 8.1, 8.8 (its README at this head is identical to `main`'s), FuchsianOrbifolds Layer 5, DiophantineApproximationAndTranscendence §5.8.
- Automatic checks at this head: all pass; the one note (a bare `import Mathlib`) is not a remark. One gap inherited from `main` is C01.
- Dependency check: `depcheck: 33 roadmaps, 157 edges, 0 problem(s)`; no UPWARD or CYCLE line. ModularCurvesPartII, FuchsianOrbifolds and DiophantineApproximationAndTranscendence are on `main`.
- Elaboration of `TauCetiRoadmap/ModularFormsPartII/Suggested.lean`: 15 warnings, all `declaration uses sorry`, no error. The file is unchanged since the merge base and since `2defaf5`, so the one-tactic probe and the signature comparison were not repeated.
- The record is kept: 9 layers at the merge base and at the head, no heading or item removed or retitled. Against `main` the pull request changes five lines of this folder (the §5.8 citation in §7.9, its *Needs:* line, the Layer 7 Dependencies, the scope line and the contract), as the description says; the §8.8 and linear-disjointness lines reached this head through `main`. Nothing outside `TauCetiRoadmap/` changes, and the other changed folders are the pull request's own.
- Pull request text: the description's sentences on this roadmap (the four places citing §5.8, the extended scope line, the renumbering to §5.10 for whichever merges second) agree with this head; the eight open revisions that conflict in this README are named there with the order.

Downstream use: not repeated (incremental re-review); the clause of `degree_doubling` and §5.4 touched by the change, "`ℂM₂m` is the function field of `X(2m)` and `M₂m` its rational-expansion subfield", is now provided by ModularCurvesPartII §8.8 with the pinned linear-disjointness theorem.

Overlap check: read NoncongruenceModularForms, ModularForms and HalfIntegralWeightModularForms; nothing shared. The objects of the change have single owners: the rational cusp of the twisted curve, ModularCurvesPartII §8.8; linear disjointness of the coefficient field from `ℂ`, Tau Ceti.

Source independence: changed passages only. Five passages (the *Needs:* lines of §§5.1 and 5.4, the Layer 5 Dependencies, the scope clauses for §8.8 and §5.8, the Tau Ceti contract entry) compared with one source (CDT25, Lemma 4.2.3 and its proof, pp.655–656), none shared; largest share CDT25, 58 of 64 page locators; contents not compared, as no layer is added, removed or reordered.

Research link: §7.9 is the arithmetic step (Chudnovsky; Bombieri–André; Katz 1970) in Calegari–Dimitrov–Tang's Theorem 7.3.3 on vector-valued modular forms (CDT25, 2025); the roadmap's headline is their proof of the unbounded denominators conjecture. Rests on the README summary and CDT25 §7.3.

## Not verifiable

- Ihara1994 is not cited in the changed text and is settled as uncertified.

## Source issues

- none

## For the human reviewers

- none
