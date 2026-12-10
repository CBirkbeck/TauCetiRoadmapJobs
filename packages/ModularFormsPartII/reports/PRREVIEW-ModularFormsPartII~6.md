# Review of ModularFormsPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 10 changed lines since `b1afaa5`. The change replaces the declared gap for the `ℚ`-rational cusp of the twisted curve of `ℤ/m ⊕ μ_m` by a citation of the new ModularCurvesPartII §8.8 in §§5.1 and 5.4, the Layer 5 Dependencies, the scope and the supplier contracts. I read §8.8 at this head clause by clause against the contract it replaces and against its use in §§5.1 and 5.4, checked the CDT locators of those two sections, the dependency direction and the elaboration, and found nothing that blocks. Accepted with two small corrections and one format note, none blocking; nothing is left for a human to decide.

## C01 — The *Needs:* line of §5.1 does not name the pinned Tau Ceti theorem that is its linear-disjointness step

An implementer of §5.1 would reprove a step the pinned library has. The sketch (line 450) shows that `ℚ((t))` and `ℂ` are linearly disjoint over `ℚ` by comparing coefficients, and derives `[ℂL : ℂK] = [L : K]` and `ℂM₂m ∩ ℚ((t)) = M₂m` from it. At the pin, `Subgroup.CompactifiedQuotient.linearDisjoint_coeffIntermediateField` (in `TauCeti/NumberTheory/ModularForms/QExpansion/LinearDisjoint.lean`) states that the functions on the compactified quotient whose Laurent expansion at a cusp datum D has coefficients in a subfield K of `ℂ` are linearly disjoint from `ℂ` over K; with `K = ℚ` this is that step, on the field the sketch already identifies with the image of `coeffSubfield D ℚ`.

The *Needs:* line (line 452) names `Subgroup.CompactifiedQuotient.coeffSubfield`; would you add `Subgroup.CompactifiedQuotient.linearDisjoint_coeffIntermediateField` beside it?

## C02 — Untouched text: `README.md`, §§7.7 and 9.1–9.2 with their contracts (lines 710, 777, 908–955, 1066, 1088) still declare two supplier statements as owed

A reader of the supplier contracts cannot tell from them where two inputs of Layers 7 and 9 are stated: the composite Bombieri–André–Katz statement asked of DiophantineApproximationAndTranscendence, and the all-prime minimal regular model of `X(N)_K` with its cusp section asked of ModularCurvesPartII. Both are on `main` in this form and this change does not touch them. The first is replaced, at the head of open pull request #4811, by a citation of DiophantineApproximationAndTranscendence §5.8. The second is still declared at that head as it is here, and this README's own contract for ModularCurvesPartII §11.4 (line 1062) records regular resolutions only at `p > 3` for the listed levels.

In a separate change: state the all-prime cuspidal model in ModularCurvesPartII as a new section at the end of Layer 11 and cite it from §§9.1–9.2, or state it in this roadmap if it is special to it.

## N01 — The sketches of §§5.1 and 5.4 still call their input "the rational cusp below"

The phrase (lines 450 and 474) was written for the declared contract. Naming ModularCurvesPartII §8.8 there would let a reader find the input without going to the contracts.

## Verified sound

| Statement | Instances | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §5.1 *Needs:* cites ModularCurvesPartII §8.8 | consumer's full level 2m, m = 2, 3; supplier's `m ≥ 3` | levels 4, 6 ≥ 3; level 2 (m = 1) goes through §§2.2, 2.4, not §8.8 | hypothesis covered | none |
| Parameter of §8.8 (2) against §5.1's `ℚ((q^(1/(Np))))` | CDT's `q = e^{πiτ}`, level 2N | `q^(1/N) = exp(πiτ/N) = exp(2πiτ/(2N))`; §8.8 at m = 2N gives `exp(2πiτ/m)` | same parameter | none |
| §8.8 (3) as used for `ℂM₂m ∩ ℚ((t)) = M₂m` | level 4, `t = q^(1/2)`; λ and iλ | λ = 16t² − 128t⁴ + ⋯ rational, in `ℚ(X(V))`; iλ has coefficients in ℚ(i)∖ℚ, in `ℂM₄` not `M₄` | consistent | none |
| §5.4 degree formula (its *Needs:* changed) | N = 2, 3 | `|SL₂(ℤ/4)|/12 = 48/12 = 4 = (64/12)(3/4)`; `|SL₂(ℤ/6)|/12 = 144/12 = 12 = (216/12)(3/4)(8/9)`; `4N³/π²` ≈ 3.24, 10.94 | holds | none |
| Contract §8.8 (line 1064) against supplier §8.8 | clause by clause | `V = ℤ/m ⊕ μ_m`, `m ≥ 3` both; ℚ-rational split ∞ ↔ (1); parameter `exp(2πiτ/m)` via §6.4 ↔ (2); rational functions = rational expansions ↔ (3) | matches | none |
| Pairing in supplier §8.8 (1) | primitive ζ; m = 3, m = 2 | `⟨(1,1),(0,ζ)⟩ = ζ¹/1⁰ = ζ`; the map to `(0,ζ⁻¹)` gives ζ⁻¹ ≠ ζ at m = 3, = ζ at m = 2 | consistent with `m ≥ 3` | none |
| Why §5.1 passes through `ℂ` | `M₂Np/M₂N` over ℚ, p = 3 | degree `|SL₂(𝔽₃)| = 24`; pairing- and Galois-compatible automorphisms of `ℤ/3 × μ₃` are diagonal, at most 2 | not Galois over ℚ; route over ℂ needed | none |
| Layer 5 Dependencies (line 494) | union of the *Needs:* of §§5.1, 5.4 | {5.14, 6.4, 6.5, 8.1, 8.8} ∪ {5.14, 8.1, 8.8} = list at line 494 | holds | none |
| Scope clause (line 982) | supplier heading, hypothesis | "ℚ-rational split cusp of the twisted curve of `ℤ/m ⊕ μ_m`, `m ≥ 3`" against heading of §8.8 and its `m ≥ 3` | matches | none |
| CDT locators of §§5.1, 5.4 | CDT25 lines 1766–1798, 1816–1830, 1834–1846 | Lemma 4.2.3 p.655, proof p.656 (ℚ-model with rational cusp); Theorem 4.3.2 pp.656–657; (4.3.3) p.657, value `4N³/π²` | support | none |
| Linear-disjointness step of §5.1 | Tau Ceti `linearDisjoint_coeffIntermediateField` | library: `(coeffIntermediateField D K).LinearDisjoint ℂ`; README: `ℚ((t))`, `ℂ` over `ℚ`, "compare coefficients" | same step, not named | C01 |
| `boundedDenominatorSpan_eq_congruenceSpan` (§6.1, consumes Layer 5) | Lean file against merge base | 0 changed lines; 15 `sorry` warnings, 0 errors | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1 | ModularCurvesPartII §5.14 | yes, at this head | yes | twisted curve `X(ρ)/ℚ`, `m ≥ 3` |
| §5.1 | ModularCurvesPartII §6.4 | yes | yes | analytic comparison for a symplectic twist |
| §5.1 | ModularCurvesPartII §6.5 | yes | yes | geometric irreducibility of `Y(ρ)` over ℚ |
| §5.1 | ModularCurvesPartII §8.1 | yes | yes | descent of a section with K-rational expansion at a K-rational split cusp |
| §5.1 | ModularCurvesPartII §8.8 | yes, added by this pull request | yes | (1)–(3) are the three clauses of the former contract; `m ≥ 3` covers levels ≥ 4 |
| §5.1 | FuchsianOrbifolds Layer 5 | yes, on main | yes | degree theory of compact quotients |
| §5.4 | ModularCurvesPartII §§5.14, 8.1 | yes | yes | as for §5.1 |
| §5.4 | ModularCurvesPartII §8.8 | yes | yes | function field of `X(2N)`, `N > 1`, level ≥ 4 |
| §5.4 | FuchsianOrbifolds Layer 5 | yes | yes | degree of `X(2N) → X(2)` |

- Previous review (same head): no finding to repair. Its small correction and format note are C01 and N01 here, unchanged in the text; C02 is added for the two contracts inherited from `main`.
- Seeded sample: none of the fifteen sampled targets lies in changed or affected text (§5.2 cites §5.1, whose statement is unchanged). The locators of §§5.1 and 5.4 were checked instead: 3 locators against CDT25.
- Automatic checks: all pass; the one note (a bare `import Mathlib`) is not a remark. Outside this folder the pull request changes only the READMEs of the 22 other folders it owns.
- Dependency check output: `depcheck: 34 roadmaps, 163 edges, 0 problem(s)`.
- Elaboration of `TauCetiRoadmap/ModularFormsPartII/Suggested.lean`: 15 warnings, all `declaration uses sorry`, no error. The file is unchanged since the merge base, so the one-tactic probe and the `#check` comparison were not repeated.
- Library declarations opened at the pin: `Subgroup.CompactifiedQuotient.laurentQExpansion` and `Subgroup.CompactifiedQuotient.coeffSubfield` (QExpansion/FunctionField.lean), `Subgroup.CompactifiedQuotient.linearDisjoint_coeffIntermediateField` and `linearIndependent_of_mem_coeffSubfield` (QExpansion/LinearDisjoint.lean).
- Cross-roadmap citations resolved: ModularCurvesPartII §§4.8, 5.14, 6.1, 6.4, 6.5, 8.1, 8.8 at this head; FuchsianOrbifolds Layer 5 on main. The supplier's own list of consumers names "ModularFormsPartII §§5.1 and 5.4 use §8.8", which is true.
- Record kept: 9 layers at the merge base and at the head; no heading removed, added or retitled; no Lean declaration changed.
- Overlaps: no other open head conflicts in this README; #4811 edits other lines of it (the Bombieri–André–Katz citations). Of the open revisions of ModularCurvesPartII read (#4186, #4628, #4629, #4811), #4629 also carries a §8.8 with this title; the others end Layer 8 at §8.5. No id cited here is dropped by an open head.

Downstream use: `boundedDenominatorSpan_eq_congruenceSpan` (§6.1, through §§5.1, 5.3–5.5), 4 clauses touched by the change: `ℂM₂m` is the function field of `X(2m)` → ModularCurvesPartII §§5.14, 6.4 with §8.8 (2); `M₂m = ℂM₂m ∩ ℚ((t))` is the image of `coeffSubfield D ℚ` → §8.8 (3) with §5.1 and Tau Ceti `linearDisjoint_coeffIntermediateField`; `[M₂N : ℚ(λ)]` is the degree of `X(2N) → X(2)` → §5.4 with §8.8 and FuchsianOrbifolds Layer 5; the carriers → `congruenceSpan`, `lambdaField` in `Suggested.lean`.

Overlap check: read NoncongruenceModularForms, ModularForms, HalfIntegralWeightModularForms (main) and VectorValuedModularFunctions (open); nothing shared with the change. The `ℚ`-rational split cusp of the twisted curve of `ℤ/m × μ_m` has the single owner ModularCurvesPartII §8.8.

Source independence: changed passages only; 5 passages (the *Needs:* lines of §§5.1 and 5.4, the Layer 5 Dependencies, the scope clause on §8.8, the §8.8 contract paragraph) compared with 1 source (CDT25, proof of Lemma 4.2.3, p.656), none shared beyond two consecutive words; largest share CDT25, 58 of 96 page locators; contents not compared, since no layer is added, removed or reordered.

Research link: Layer 5 is the degree-doubling step of Calegari–Dimitrov–Tang's proof of the unbounded denominators conjecture (CDT25, 2025, Theorems 4.3.1–4.3.2), and §8.8 supplies the ℚ-model with rational cusp that their Lemma 4.2.3 uses; rests on the README summary and CDT25 §§4.2–4.3.

## Not verifiable

- None in the changed or affected text. Ihara1994 is settled as uncertified and is not cited there.

## Source issues

- **Misprint** in CDT25 at proof of Theorem 4.3.2, p.656: the source says the auxiliary form is taken in the level-2Np field R₂Np outside M₂N; it should be taken in R₂N outside M₂N, the input of Theorem 4.3.1; affects the proof.
- **Gap** in CDT25 at proof of Theorem 4.3.2, p.657: the source says degrees multiply in the compositum R₂N·M₂Np because R₂N ∩ M₂Np = M₂N; it should invoke linear disjointness, for instance that ℂM₂Np is Galois over ℂM₂N; affects the proof.

## For the human reviewers

- none
