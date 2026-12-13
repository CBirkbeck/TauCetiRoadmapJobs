# Review of SerreModularityByCompatibleSystems (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 130 changed lines since `66d1f26`. The change puts 26 numbered section headings over existing targets of Layers S1, S2, S3, S6 and S7. It moves each target's *Needs:* paragraph to the end of its section and rewrites the citations as section ids. Two prose pointers now name §S2.1 and §S3.1. I checked every rewritten citation against the target it replaces, every ClassicalSerreModularity id against that roadmap at this head, the other supplier ids against `main`, and the seeded sample's locators against the sources. All are correct. No layer, target or statement is lost, and nothing else changed. There is no finding. There are two small corrections, neither blocking: one pre-existing forward citation in §S1.2 closes a cycle in the new section graph, and one is a remark on untouched text. Nothing is left for a human to decide.

## C01 — The *Needs:* of §S1.2 cites a Layer S5 target whose own needs run back through Layer S4 to §S1.2, so the section graph has a cycle

The forward citation makes a goal that needs any section from §S1.2 on need all of Layers S4 and S5 as well, which defeats the sectioning. It also means that for this roadmap the description's sentence "each section comes after the ones it needs, except where a layer's Dependencies record another order" does not hold: the S1 Dependencies (line 120) record no such order.

Here is the cycle:
- the *Needs:* of §S1.2 (line 75) lists `S5/globalisation-dependency-check`;
- that target's *Needs:* (line 347) lists `S5/qualitative-serre-theorem` and `S1/lifting-theorems-over-the-rationals`;
- `S5/qualitative-serre-theorem` (line 333) needs `S4/odd-characteristic-assembly`;
- that target (line 309) needs `S1/lifting-theorems-over-the-rationals`, which is §S1.2.

No proof rests on itself. For CC5, §S1.2 uses only that the globalisations come from potential modularity, which is ClassicalSerreModularity §R33.1.2, and that the other inputs are free of Serre's conjecture, which is CompletedCohomologyAndLocalGlobalCompatibility §6.5. Both are already in the same *Needs:* line. The edge was on `main` in the old slug form, and this change rewrote the line. The smallest repair is to drop `S5/globalisation-dependency-check` from line 75. The prose of line 62 can keep naming it as the place where the check is recorded. Alternatively, keep it with a note that it is cited for the audit, not as an input.

## C02 — Untouched text: README.md, Layer S2, §S2.2, Checks, line 170: "Definition 2.1" is Khare–Wintenberger's, not Dieulefait–Pacetti's

The Conventions say that Dieulefait–Pacetti's numbered results are cited by their numbers. A reader of the Check on `q = 5` ("Definition 2.1 asks for `t > 5`") therefore looks in [DP], whose §2 has only Definition 2.2, "large image" (p. 11). The good-dihedral definition with `t > max(Q(N(ρ̄)/q²), 5, p)` is [KW-I] Definition 2.1 (pp. 4–5). Writing "Khare–Wintenberger's Definition 2.1" fixes the pointer. This was raised as a format note in the previous review and has not been repaired. The line is untouched by this change.

<details><summary>What was checked</summary>

- **Previous review:** it had no finding. Its one format note, on "Definition 2.1" in an S2 Check, has not been repaired: line 170 is unchanged. It lies in untouched text and is carried as C02.
- **The change:** 26 headings added and 26 *Needs:* paragraphs moved and rewritten. Every slug was mapped to its new id: S1.1–S1.6, S2.1–S2.4, S3.1–S3.4, S6.1–S6.5 and S7.1–S7.7, plus ClassicalSerreModularity §§I.1, I.3, R27.1.1–R27.1.4, R33.1.2 and R33.1.3. Each target's set of inputs is the same as on `main`, except that §S2.3 adds §S2.2, whose `S`, `S₁`, `q`, `N` and congruences it uses.
- **The record:** all 7 layers kept, 32 labelled targets before and after, no heading removed or retitled, no anchor lost. The citations of the new ids in other roadmaps of this pull request (§S6.3; §§S7.6–S7.7) resolve to the intended targets.
- **The description:** the counts "S1 → 6, S2 → 4, S3 → 4, S6 → 5, S7 → 7" match. Every new section closes on its *Needs:*. Layers S4 (4,396 characters) and S5 (7,029) are under the stated 8,000 and are left whole. The only exception is the sentence C01 quotes.
- **Automatic checks:** all passed. The check that every supplier comes earlier in the merge order and that no two roadmaps cite each other read 156 citations among 35 roadmaps and found none upward and no cycle. `Suggested.lean` is unchanged and elaborates with four `sorry` warnings only.
- **Not verifiable:** [KW-II], [Kh97] and the Skinner–Wiles papers were not read. The change does not touch their citations.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §S1.2 lifting theorems over `ℚ` (sample) | `p = 3`, `p = 5`; Theorem 1.7 at `χ₃ ⊕ 1` | `ℚ(√−3) = ℚ(ζ₃)`; `[ℚ(ζ₅):ℚ(√5)] = 2`; `χ̄₃(I₃)` has order `2 = |𝔽₃^×|`, so `≠ 1`; `χ₃ ⊕ 1` reducible, excluded | holds; DP pp. 4–5 match | none |
| §S1.3 residual-weight normalization (sample) | Serre's `k = 1 + pa + b`; `p = 5` niveau two | `χ ⊕ χ²`: `k = p + 3`; twist by `χ⁻¹`: `1 ⊕ χ`, `k = 2`; `(1,3)`: `k = 9`; `(0,2)`: `k = 3 ∈ [2,6]` | holds | none |
| §S1.4 Fontaine–Laffaille not bad dihedral (sample) | `p > 2k` against `p ∈ {2k−1, 2k−3}`; `p = 7, k = 5`; `(2, q > 5)` | both excluded by `p > 2k`; `2k − 3 = 7`, `gcd(8,4) = 4`, `8/4 = 2`; excluded primes `3, 1` | holds; DP Lemma 1.14 pp. 8–9 | none |
| §S1.6 change to weight two (sample) | `p = 7`, `k = p + 1 = 8` | `w > 16`, `w = 17`; HT `{0,7}`, `7 < w − 1` (Fontaine–Laffaille); new lift HT `{0,1}` by Theorem 1.9(4) | holds; DP Paso 1 p. 10 | none |
| §S2.3 large residual images (sample) | `q = 13`, `N = 406561` | `N` prime; `N mod 13 = 12`; `N ≡ 1` mod `8, 3, 5, 7, 11`; `13 ∤ 12, 24`, so solvable image is dihedral | holds; DP Lemma 2.1 pp. 11–12 | none |
| §S2.4 killing the odd level (sample) | `p_i = 7`; unramified lift | `χ ⊕ χ²`: weight `10 = p + 3`, twist gives `2`; unramified has HT `{0,0}`, not `{0,k−1}`, `k ≥ 2` | holds; DP Paso 3 p. 12 | none |
| `S4/level-one-system-at-five` (sample, untouched) | level one, `p = 5` | `det(c) = −1 = (−1)^{k−1}`, so `k` even; `[2,6]` gives `{2,4,6}`; `5 ≢ 3 (mod 4)`: not bad dihedral | holds; DP Paso 6 p. 14 | none |
| `S4/odd-characteristic-assembly` (sample, untouched) | terminal cases | `k = 2, 4` via the 3-adic member and Theorem 1.7; `k = 6` via Schoof at `ℓ = 5` (DP Theorem 1.2 lists 5) | holds; DP §2 pp. 10–15 | none |
| `S5/characteristic-two-closure` (sample, untouched) | `S₄`, `A₄` in `PGL₂(𝔽̄₂)` | `(1 b; 0 1)² = 1`: no order-4 unipotent; commuting unipotents of `V₄ ◁ A₄` fix a line: Borel | holds; DP §3 p. 15 | none |
| `S5/globalisation-dependency-check` (sample; C01) | the *Needs:* graph | lines 75 → 347 → 333 → 309 → 75 form a cycle; CC5's inputs, CSM §R33.1.2 and CC §6.5, are already at line 75 | bookkeeping cycle, no circular proof | C01 |
| §S6.2 weight and level (sample) | `p = 2`, scalar `ρ̄|D₂` | inertia image `ℤ₂^×` is pro-2, values in `𝔽_{2ⁿ}^×` (odd order), so unramified, `k = 2`; `S₄`, `A₄` excluded: non-solvable | holds; KW-I pp. 2, 7, 9, 10–11 | none |
| §S6.4 level-one case (sample) | `ρ̄_{Δ,11}`; `p = 2, 3` | `τ(11) = 534612 ≡ 1 (mod 11)`, ordinary; `S₂(SL₂(ℤ)) = 0` forces `k(ρ̄) = 12`; none for `p = 2, 3` | holds; Kh Theorem 1.1 p. 2 | none |
| §S7.1 finite-flat export (sample) | `E[p]`, good reduction, `p ≥ 5`; très ramifiée | `det = χ̄_p` and finite flat give `k = 2` (Se87 Prop. 4, p. 189), `ε = 1`; très ramifiée has `k = p + 1` | holds | none |
| §S7.2 regular systems (sample) | HT `{0,1}`, `{0,0}` | `a = 1`, `k = a + 1 = 2`; `a = 0` irregular, excluded | holds; KW-I Thm 10.1(i) p. 20 | none |
| §S7.4 weight one mod `ℓ` (sample) | `ρ̄|I_ℓ = 1`, eigenvalues `{1, −1}` | `k(ρ̄) = ℓ`; `a_ℓ = ±1`, `ε(ℓ) = −1`, `a_ℓ² = 1 ≠ −1` for odd `ℓ` | holds | none |
| §S6.3 strong form (headline; cited by the changed *Needs:* of S6.4–S7.7) | `p = 2` très ramifiée; `p = 3` | `k = 4 > p² − 1 = 3`; odd-`p` bound `p² − 1 = 8` | holds | none |
| `serre_conjecture_weak` (Lean) | `ρ̄_{Δ,11}`; `1 ⊕ χ̄_p` | weight `12 ≥ 2`, `N = 1`; reducible sum fails `IsSType` | holds; unchanged | none |
| `khare_level_one` (Lean) | `p = 2, 3`; `p = 11` | no `ρ̄` (Tate–Serre); `ρ̄_{Δ,11}` with `k = 12` | holds; unchanged | none |
| `finite_level_one_semisimple` (Lean) | `p = 2`; `p = 3` | characters through pro-2 `ℤ₂^×` are trivial: one class; for `p = 3` only `1 ⊕ χ̄₃` is odd | holds; unchanged | none |
| `weight_one_artin_modularity` (Lean) | `Ind` of an order-3 class character of `ℚ(√−23)` | image `S₃`, `det = (−23/·)` odd, conductor `23 ≥ 5`, so `N′ = N`; `η(z)η(23z)` | holds; unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| S1.1 | GL2AutomorphicRepresentationsAndTransfer Layer R17.5 | yes | yes | solvable lifting R17.5.13, Artin automorphy R17.5.1–R17.5.9 |
| S1.1 | AlgebraicModularFormsAndSerreWeights §5.10 | yes | yes | Deligne–Serre eigenvalue lifting |
| S1.1 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | modularity predicates |
| S1.1 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | residual images, Dickson |
| S1.2 | GL2ModularityLifting §§12.1–12.3, 12.5, 8.8, 9.3, 10.15 | yes | yes | transfer statements and lifting theorems |
| S1.2 | CompletedCohomologyAndLocalGlobalCompatibility §§5.4, 5.6, 6.3, 6.5, 6.6 | yes | yes | LL1, LL3, CC1–CC5 inputs |
| S1.2 | PadicLocalLanglandsForGL2Qp §§4.5, 6.1–6.2, 6.6 | yes | yes | LL1–LL3 |
| S1.2 | ClassicalSerreModularity §I.1 | yes | yes | holds `I.1/residually-reducible-ordinary-lifting` (line 333) |
| S1.2 | ClassicalSerreModularity §R33.1.2 | yes | yes | holds `R33.1/global-arithmetic-action` (line 620) |
| S1.2 | ClassicalSerreModularity §R33.1.3 | yes | yes | holds `R33.1/twist-two-vanishing` (line 632) |
| S1.2 | ClassicalSerreModularity §I.3 | yes | yes | holds `I.3/residual-links-and-modularity-transfer` (line 466) |
| S1.2 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | residual images |
| S1.3 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | §4.5 renormalized twists |
| S1.3 | ArithmeticGaloisRepresentations §§1.2, 1.6–1.9 | yes | yes | twists, lattices, reduction |
| S1.3 | ModularForms Layer 9 | yes | yes | newform twists |
| S1.3 | AlgebraicModularFormsAndSerreWeights Layers 6–7 | yes | yes | attachment comparisons |
| S1.4 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | Serre weight |
| S1.4 | AlgebraicModularFormsAndSerreWeights §4.14 | yes | yes | normalized bad-dihedral constraint |
| S1.4 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | residual images |
| S1.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.9 | yes | yes | tame inertia, weight dictionary |
| S1.6 | ClassicalSerreModularity §I.3 | yes | yes | prescribed lifts, systems |
| S2.1 | ArithmeticGaloisRepresentations Layer 2 | yes | yes | local Galois groups |
| S2.1 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | images |
| S2.2 | ClassicalSerreModularity §R27.1.3 | yes | yes | Lemma 8.2 (line 563) |
| S2.2 | ClassicalSerreModularity §I.3 | yes | yes | Theorem 5.1(4) lifts |
| S2.3 | ClassicalSerreModularity §R27.1.1 | yes | yes | good-dihedral definition (line 524) |
| S2.3 | ClassicalSerreModularity §R27.1.2 | yes | yes | Lemma 6.3 (line 554) |
| S2.3 | ClassicalSerreModularity §R27.1.3 | yes | yes | Lemma 8.2 congruences |
| S2.4 | ClassicalSerreModularity §I.3 | yes | yes | minimal lifts, systems |
| S3.1 | ArithmeticGaloisRepresentations Layer 2 | yes | yes | local Galois groups |
| S3.1 | ClassicalSerreModularity §I.3 | yes | yes | Theorem 5.1(4) at `(3, 2)` |
| S3.1 | LocalGaloisDeformationRings §8.8 | yes | yes | inertia-rigid conditions away from `p` |
| S3.2 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | weight criterion |
| S3.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.20 | yes | yes | HT `{0,1}` from `p`-divisible groups |
| S3.2 | ClassicalSerreModularity §I.3 | yes | yes | systems |
| S3.3 | ClassicalSerreModularity §I.3 | yes | yes | Theorem 5.1(1)–(2) lifts |
| S3.4 | SmallRamificationAndAbelianVarietyBaseCases §5.6 | yes | yes | level-one dihedral exception |
| S3.4 | ClassicalSerreModularity §I.3 | yes | yes | minimal crystalline lifts |
| S6.1 | AlgebraicModularFormsAndSerreWeights §7.5 | yes | yes | S-type and modularity predicates |
| S6.1 | AlgebraicModularFormsAndSerreWeights §5.10 | yes | yes | Deligne–Serre |
| S6.2 | SerreWeightAndLevelOptimisation §2.13 | yes | yes | descent to Serre level |
| S6.2 | SerreWeightAndLevelOptimisation §3.7 | yes | yes | Edixhoven optimisation |
| S6.2 | SerreWeightAndLevelOptimisation §2.1 | yes | yes | conductor interface |
| S6.2 | SerreWeightAndLevelOptimisation §§5.2, 5.9–5.11 | yes | yes | dyadic multiplicity one, Buzzard, scalar boundary |
| S6.2 | SerreWeightAndLevelOptimisation §6.5 | yes | yes | scalar dyadic restrictions |
| S6.2 | SerreWeightAndLevelOptimisation §6.12 | yes | yes | case manifest |
| S6.2 | ClassicalSerreModularity §R27.1.4 | yes | yes | Dickson, Lemma 6.1 (line 583) |
| S6.2 | ClassicalSerreModularity §I.3 | yes | yes | Theorem 5.1(1) |
| S6.2 | ClassicalSerreModularity §I.2 | yes | yes | Theorem 4.1 (line 406) |
| S6.2 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | Serre weight |
| S6.2 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | attachment |
| S6.3 | ClassicalSerreModularity §R27.1.4 | yes | yes | Lemma 6.2(i) |
| S6.3 | SerreWeightAndLevelOptimisation §2.13 | yes | yes | descent |
| S6.3 | SerreWeightAndLevelOptimisation §5.6 | yes | yes | Buzzard's mod-two lowering |
| S6.3 | SerreWeightAndLevelOptimisation Layer 6 | yes | yes | exports |
| S6.3 | ClassicalSerreModularity §I.2 | yes | yes | Theorem 4.1 |
| S6.3 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | coefficient-field invariance |
| S6.3 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | determinant identity |
| S6.3 | AlgebraicModularFormsAndSerreWeights §7.5 | yes | yes | predicates |
| S6.3 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | images |
| S6.4 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | attachment |
| S6.5 | AlgebraicModularFormsAndSerreWeights Layer 3 | yes | yes | weight operations |
| S6.5 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | attachment |
| S6.5 | ArithmeticGaloisRepresentations Layer 5 | yes | yes | Frobenius recognition |
| S6.5 | ClassFieldTheory Layer 13 | yes | yes | class fields, Kronecker–Weber |
| S7.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.24a, R07.5.6a | yes | yes | finite-flat models and predicate |
| S7.1 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | attachment |
| S7.1 | SerreWeightAndLevelOptimisation §4.1 | yes | yes | Carayol's nebentypus change |
| S7.2 | ClassicalSerreModularity §I.3 | yes | yes | compatible systems |
| S7.3 | ArithmeticGaloisRepresentations Layer 1 | yes | yes | integral models |
| S7.3 | ArithmeticGaloisRepresentations Layer 3 | yes | yes | Artin conductors |
| S7.3 | AlgebraicModularFormsAndSerreWeights §4.2 | yes | yes | tame weight table |
| S7.3 | AlgebraicModularFormsAndSerreWeights §4.10 | yes | yes | Edixhoven weights |
| S7.3 | AlgebraicModularFormsAndSerreWeights §7.5 | yes | yes | predicates |
| S7.3 | Chebotarev Layer 10 | yes | yes | Dirichlet-density Chebotarev |
| S7.4 | SerreWeightAndLevelOptimisation §3.7 | yes | yes | Edixhoven |
| S7.4 | SerreWeightAndLevelOptimisation §§3.5–3.6 | yes | yes | Coleman–Voloch, companion criterion |
| S7.4 | SerreWeightAndLevelOptimisation §3.1 | yes | yes | ordinary local form |
| S7.4 | SerreWeightAndLevelOptimisation §3.2 | yes | yes | supersingular local form |
| S7.4 | AlgebraicModularFormsAndSerreWeights §4.2 | yes | yes | weight table |
| S7.4 | AlgebraicModularFormsAndSerreWeights §4.10 | yes | yes | Edixhoven weights |
| S7.4 | AlgebraicModularFormsAndSerreWeights §2.8 | yes | yes | cusp lattice reduction |
| S7.4 | AlgebraicModularFormsAndSerreWeights §7.4 | yes | yes | residual modularity witness |
| S7.5 | AlgebraicModularFormsAndSerreWeights §1.2 | yes | yes | cusp forms |
| S7.5 | AlgebraicModularFormsAndSerreWeights Layer 2 | yes | yes | integral coherent theory |
| S7.5 | AlgebraicModularFormsAndSerreWeights §2.4 | yes | yes | section modules |
| S7.5 | AlgebraicModularFormsAndSerreWeights §2.8 | yes | yes | reduction image |
| S7.5 | AlgebraicModularFormsAndSerreWeights §2.12 | yes | yes | torsion coherent cohomology |
| S7.5 | AlgebraicModularFormsAndSerreWeights §2.3 | yes | yes | base change |
| S7.6 | AlgebraicModularFormsAndSerreWeights §5.10 | yes | yes | Deligne–Serre lemma |
| S7.6 | AlgebraicModularFormsAndSerreWeights §2.4 | yes | yes | section modules |
| S7.6 | AlgebraicModularFormsAndSerreWeights §1.5 | yes | yes | analytic comparison |
| S7.6 | ModularForms Layers 4–5 | yes | yes | primitive associates, strong multiplicity one |
| S7.6 | AlgebraicModularFormsAndSerreWeights §6.4 | yes | yes | weight-one Artin representation |
| S7.6 | ArithmeticGaloisRepresentations Layer 5 | yes | yes | Frobenius recognition |
| S7.6 | Chebotarev Layer 10 | yes | yes | density |
| S7.7 | AlgebraicModularFormsAndSerreWeights §6.4 | yes | yes | Deligne–Serre representation |

- Source locators checked against the text: DP 20 (Remark 1 p. 1; Theorems 1.3–1.7 pp. 3–5; Remark 2 p. 5; Theorem 1.9 p. 6; Theorem 1.11 and Remark 4 p. 7; Lemma 1.14 pp. 8–9; Remark 5 p. 9; Pasos 1–6 pp. 10–14; Lemma 2.1 pp. 11–12; §3 p. 15). KW-I 9 (§1, §1.1, Theorem 1.2 p. 2; Definition 2.1 pp. 4–5; Theorem 4.1 p. 7; Theorem 5.1 p. 9; Lemma 6.1 pp. 10–11; Theorem 10.1 p. 20; Corollary 10.2 p. 21). Kh 3 (Theorem 1.1 and §1.1 p. 2; Corollary 1.3 with §7.1 p. 28). Se87 3 (§2.6 p. 188; §§2.7–2.9 pp. 188–191; Proposition 4 p. 189). KiFM Corollary (2.2.17) p. 685; HT Theorem 6.3; TuA Theorem 4.7; Paš16 Theorem 1.1; TuB Theorem A; Pan Theorem 1.0.2. All are correct.
- Library declarations opened: none new. `Suggested.lean` is unchanged by the diff, so the one-tactic probe and the signature comparison were not repeated.
- Cross-roadmap citations resolved: 97 rows above, all found. The ClassicalSerreModularity ids were read at this head, the others on `main`, where those suppliers are unchanged by this pull request.
- Record: the merge-base README has 7 layers and 32 labelled targets, and the head keeps all of them with their statements. No heading is removed or retitled, and 26 headings are added.
- Worker's automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 156 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings (lines 112, 121, 130, 143) and nothing else.
- Downstream use: not repeated in this review of a change. The diff changes no statement, and the headline theorems and their Lean forms are as on `main`.

Overlap check: read ClassicalSerreModularity (this head), GL2ModularityLifting and SmallRamificationAndAbelianVarietyBaseCases (main), and the open meta revision touching this folder, which merges cleanly with this head. The change adds no object. Layer I, R26.1, R27.1 and R33.1 belong to ClassicalSerreModularity; the lifting theorems under named hypotheses to GL2ModularityLifting; the base cases to SmallRamificationAndAbelianVarietyBaseCases; S1–S7 to this roadmap. Nothing shared.

Source independence: changed passages only. The 26 added headings repeat the roadmap's own bold titles, and the 26 rewritten *Needs:* paragraphs are citation lists; compared with DP and KW-I at the sections they cite, none shared. Largest share DP, 22 of 52 Source-line citations. The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers S1–S5 are Dieulefait–Pacetti's simplified proof (2022) of Khare–Wintenberger's theorem (2009). S6 is the strong form (Khare–Wintenberger Theorem 1.2; Khare 2006, level one). S7 gives Theorem 10.1(i) and Corollary 10.2(ii), Artin's conjecture for odd two-dimensional representations. Rests on the README and on DP, KW-I and Kh as read.

## Not verifiable

- [KW-II], [Kh97] and the Skinner–Wiles papers: not read; the change does not touch their citations.
- The sources behind SerreWeightAndLevelOptimisation §§2.13, 3.5–3.7 and 5.2–5.11 (Wiese, Diamond, Buzzard, Coleman–Voloch): not read; this roadmap cites the supplier's sections.

## Source issues

- **Error** in DP at Paso 2, p. 11: the source says the lift `ρ^{(2)}_q` has dihedral image of order `2q` at `N`; it should say only its projective image at `N` is dihedral of order `2q`, since `det ρ^{(2)}_q(Frob_N) = ψ(N)N` is no root of unity; affects nothing.
- **Misprint** in DP at Paso 3, p. 12: the source says the new lift at `p_i` is unramified at `p_i`; it should say crystalline at `p_i` (unramified Weil–Deligne parameter), as Theorem 1.9(3) gives Hodge–Tate weights `{0, k−1}`, `k ≥ 2`; affects nothing.

## For the human reviewers

- none
