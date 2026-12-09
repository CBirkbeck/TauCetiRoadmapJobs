# Review of ModularFormsPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `b1afaa5`. The change replaces the declared gap for the `ℚ`-rational cusp of the twisted curve of `ℤ/m ⊕ μ_m` with a citation of the new ModularCurvesPartII §8.8, in §§5.1 and 5.4, the Layer 5 Dependencies, the scope and the supplier contracts. I read that section at this head clause by clause against the contract it replaces and against the use in §§5.1 and 5.4. It states exactly what the contract asked for, under the same hypothesis `m ≥ 3`, and every level the consumer uses is at least 4. I also checked the CDT locators of §§5.1 and 5.4, the dependency direction and the elaboration, and raise no finding. The review is accepted with one small correction and one format note, neither blocking, and nothing is left for a human to decide.

## C01 — The *Needs:* line of §5.1 does not name the pinned Tau Ceti theorem that realises its linear-disjointness step

An implementer of §5.1 would reprove a step that the pinned library already has. The sketch (line 450) proves that "`ℚ((t))` and `ℂ` are linearly disjoint over `ℚ`" by comparing coefficients, and from this derives `[ℂL : ℂK] = [L : K]` and `ℂM₂m ∩ ℚ((t)) = M₂m`. At the pin, Tau Ceti has `Subgroup.CompactifiedQuotient.linearDisjoint_coeffIntermediateField` (in `TauCeti/NumberTheory/ModularForms/QExpansion/LinearDisjoint.lean`). For a discrete subgroup of `PSL₂(ℝ)`, a cusp datum D and a subfield K of `ℂ`, it says that the functions whose Laurent expansion at D has coefficients in K are linearly disjoint from `ℂ` over K inside the function field of the compactified quotient. The same file has `Subgroup.CompactifiedQuotient.linearIndependent_of_mem_coeffSubfield` as a corollary. With `K = ℚ` this is the step the sketch proves, read on the field that the sketch already identifies with the image of `coeffSubfield D ℚ`.

The *Needs:* line (line 452) already names `Subgroup.CompactifiedQuotient.coeffSubfield`. Would you add `Subgroup.CompactifiedQuotient.linearDisjoint_coeffIntermediateField` beside it, and perhaps "(Tau Ceti `…linearDisjoint_coeffIntermediateField`)" after "compare coefficients" in the sketch?

## N01 — The sketches of §§5.1 and 5.4 still call their input "the rational cusp below"

That phrase was written for the declared gap. Now that the input is ModularCurvesPartII §8.8, naming §8.8 in place of "with the rational cusp below" (line 450 in §5.1, line 474 in §5.4) would let a reader find it without going to the contracts.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §5.1 *Needs:* now cites ModularCurvesPartII §8.8 | consumer's full level 2m with m = 2, 3; supplier's m ≥ 3 | consumer uses levels 4, 6, …; 4 ≥ 3 and 6 ≥ 3; level 2 (m = 1) is handled by §§2.2, 2.4 instead | hypothesis met | none |
| §8.8 (3) as used for `ℂM₂m ∩ ℚ((t)) = M₂m` | level 4, t = q^(1/2); λ and iλ | λ = 16t² − 128t⁴ + ⋯ has rational coefficients, so it lies in ℚ(X(V)); iλ has coefficients in ℚ(i)∖ℚ, so it lies in ℂM₄ but not in M₄ | consistent | none |
| §5.4 degree formula (Needs changed) | N = 2, 3 | \|SL₂(ℤ/4)\|/12 = 48/12 = 4 = (64/12)(3/4); \|SL₂(ℤ/6)\|/12 = 144/12 = 12 = (216/12)(3/4)(8/9); 4N³/π² ≈ 3.24, 10.94 | holds | none |
| Contract §8.8 (line 1064) against supplier §8.8 at this head | clause by clause | V = ℤ/m ⊕ μ_m, m ≥ 3; ℚ-rational split ∞ ↔ (1); parameter exp(2πiτ/m) through §6.4 (and §6.1) ↔ (2); rational functions = rational expansions ↔ (3) | matches | none |
| Pairing in §8.8 (1) | ζ primitive; m = 3 and m = 2 | ⟨(1,1),(0,ζ)⟩ = ζ¹/1⁰ = ζ; the wrong map gives ζ⁻¹, which differs from ζ at m = 3 but coincides with it (both −1) at m = 2 | consistent with m ≥ 3 | none |
| Expansion of j at the split cusp | Q = exp(2πiτ) = t^m | j = Q⁻¹ + 744 + 196884Q = t^(−m) + 744 + 196884t^m, rational; ζ_m·j is not rational for m ≥ 3, since φ(3) = φ(4) = 2 | holds | none |
| Why §5.1 passes to ℂ | M₂Np/M₂N over ℚ, p ≥ 3 | Galois-equivariant det-1 automorphisms of ℤ/p × μ_p are diagonal, at most p − 1; degree \|SL₂(𝔽_p)\| = p(p² − 1) | not Galois over ℚ; route via ℂ needed | none |
| Layer 5 Dependencies (line 494) | union of the *Needs:* lines of §§5.1–5.5 | ModularCurvesPartII: {5.14, 6.4, 6.5, 8.1, 8.8} ∪ {5.14, 8.1, 8.8} equals the Dependencies list | holds | none |
| Scope clause (line 982) | supplier heading and hypothesis | "ℚ-rational split cusp … ℤ/m ⊕ μ_m, m ≥ 3" against "rational cusp of the twisted curve of ℤ/m×μ_m", m ≥ 3 | matches | none |
| CDT locators of §§5.1, 5.4 | CDT25 lines 1766–1798, 1816–1830, 1834–1846 | Lemma 4.2.3 on p.655, proof on p.656 (ℚ-model, i∞ rational); Theorem 4.3.2 on pp.656–657; (4.3.3) on p.657 | support | none |
| Linear-disjointness step of §5.1 | Tau Ceti `linearDisjoint_coeffIntermediateField` | Tau Ceti: coeffSubfield D K disjoint from ℂ over K in M(X); README: ℚ((t)) and ℂ over ℚ, "compare coefficients" | same step, not named | C01 |
| `boundedDenominatorSpan_eq_congruenceSpan` (§6.1, consumes Layer 5) | Lean file against the merge base | unchanged; elaborates with 15 `sorry` warnings and no error | holds | none |

- Previous review (of the head of another pull request that edits this README): it had no findings. Its two small corrections concern that pull request's citation of DiophantineApproximationAndTranscendence §5.8, which this head does not contain: lines 708, 710, 777 and 1088 here still declare gap:udc-bombieri-andre-katz. That pull request's head now also names §5.8 in the scope line. There is nothing to repair here.
- Seeded sample: §5.1 lies in the affected text (its *Needs:* line changed) and its locators were checked. The other fourteen sampled targets lie in untouched, unaffected text.
- Automatic checks: all pass. The one note, a bare `import Mathlib`, is not a remark. Nothing outside the 23 folders the pull request owns changes, and all 23 files changed are READMEs.
- Dependency check output: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`. ModularCurvesPartII is on main and earlier in the merge order.
- Elaboration of `TauCetiRoadmap/ModularFormsPartII/Suggested.lean`: 15 warnings, all `declaration uses sorry`, and no error. The file is unchanged since the merge base, so the one-tactic probe and the `#check` comparison were not repeated.
- Library declarations opened at the pin: `Subgroup.CompactifiedQuotient.laurentQExpansion` (QExpansion/FunctionField.lean line 125), `Subgroup.CompactifiedQuotient.coeffSubfield` (same file, line 228), `Subgroup.CompactifiedQuotient.linearDisjoint_coeffIntermediateField` (QExpansion/LinearDisjoint.lean line 122), and `TauCeti.UpperHalfPlane.laurentQExpansion` (QExpansion/Laurent.lean line 158).
- Cross-roadmap citations resolved: ModularCurvesPartII §§4.1, 4.8, 5.8, 5.13, 5.14, 6.1, 6.4, 6.5, 8.1 and 8.8 at this head. The seven open revisions of ModularCurvesPartII have no §8.8 (their Layer 8 ends at §8.5). Eight open revisions of this README change only line 988, and the other gap-closing pull request changes lines 708, 710, 777, 988 and 1088, none of the five lines changed here.
- Record kept: 9 layers at the merge base and at the head, with no heading removed, added or retitled. The board's plan still lists gap:udc-rational-cusp-of-twisted-full-level, which this change closes through §8.8.

Downstream use: `boundedDenominatorSpan_eq_congruenceSpan` (§6.1, through §§5.1, 5.3–5.5). Four clauses are touched by the change:
- `ℂM₂m` is the function field of `X(2m)`: provided by ModularCurvesPartII §§5.14 and 6.4 with §8.8 (2).
- `M₂m` is the image of `coeffSubfield D ℚ` and equals `ℂM₂m ∩ ℚ((t))`: provided by §8.8 (3) with §5.1's linear disjointness (Tau Ceti `linearDisjoint_coeffIntermediateField`).
- `[M₂N : ℚ(λ)]` is the degree of `X(2N) → X(2)`: provided by §5.4 through §8.8 and FuchsianOrbifolds Layer 5.
- The carriers: `congruenceSpan` and `lambdaField` in `Suggested.lean`.

Overlap check: read NoncongruenceModularForms, ModularForms and HalfIntegralWeightModularForms (on main) and VectorValuedModularFunctions (open); none of them shares the object of the change. The `ℚ`-rational split cusp of the twisted curve of `ℤ/m × μ_m` has the single owner ModularCurvesPartII §8.8. A search of main for the `ℤ/N × μ_N` model finds only the Checks of ModularCurvesPartII §5.14 and this README. Ownership was also checked against the open pull requests through the index of their heads.

Source independence: changed passages only. Five passages were compared with one source: the *Needs:* lines of §§5.1 and 5.4, the Layer 5 Dependencies, the scope clause on §8.8 and the §8.8 contract paragraph, against CDT25's description of the ℚ-model of Y(2N) with ℚ-rational cusp, in the proof of Lemma 4.2.3, p.656. They share at most two consecutive words. The largest share of locators is CDT25's, 58 of 96 page locators. Contents were not compared, since no layer is added, removed or reordered.

Research link: Layer 5 is the degree-doubling step of Calegari–Dimitrov–Tang's proof of the unbounded denominators conjecture (CDT25, 2025, Theorems 4.3.1–4.3.2 and Proposition 4.3.5), and §8.8 supplies the ℚ-model with rational cusp that their Lemma 4.2.3 uses. This rests on the README summary and CDT25 §§4.2–4.3.

## Not verifiable

- None in the changed or affected text. Ihara1994 is settled as uncertified and is not cited in the changed text.

## Source issues

- **Misprint** in CDT25 at proof of Theorem 4.3.2, p.656: the source picks the auxiliary form in the level-2Np field R₂Np outside M₂N; it should pick it in R₂N outside M₂N, which is what Theorem 4.3.1 takes as input; affects the proof.
- **Gap** in CDT25 at proof of Theorem 4.3.2, p.657: the source infers that degrees multiply in the compositum R₂N·M₂Np from R₂N ∩ M₂Np = M₂N alone; it needs linear disjointness, for example because ℂM₂Np is Galois over ℂM₂N (M₂Np/M₂N is not Galois over ℚ); affects the proof.

## For the human reviewers

- none
