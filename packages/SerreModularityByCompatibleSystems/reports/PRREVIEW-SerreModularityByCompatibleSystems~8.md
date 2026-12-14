# Review of SerreModularityByCompatibleSystems (pull request #4629 at 84083f4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 130 changed lines since `66d1f26`. The change puts 26 numbered section headings over the existing targets of Layers S1, S2, S3, S6 and S7, moves each target's *Needs:* paragraph to the end of its section and rewrites its citations as section ids; two prose pointers now name §S2.1 and §S3.1. I mapped every rewritten citation to the target it replaces, resolved every supplier id (ClassicalSerreModularity at this head, the others on `main` and at this head), and checked the seeded sample's locators and values against the sources. There is no finding. Two small corrections stand, both carried from the previous review and neither blocking: a forward citation in the *Needs:* of §S1.2 that closes a cycle in the section graph, and a remark on untouched text. Nothing is left for a human to decide.

## C01 — The *Needs:* of §S1.2 cites a Layer S5 target whose own needs run back through Layer S4 to §S1.2, so the section graph has a cycle

A goal that needs any section from §S1.2 on therefore needs all of Layers S4 and S5 too, which is what the sectioning was meant to avoid. For this roadmap it also contradicts the description's sentence "each section comes after the ones it needs, except where a layer's Dependencies record another order": the Dependencies of Layer S1 (line 120) record none.

The cycle: the *Needs:* of §S1.2 (line 75) lists `S5/globalisation-dependency-check`; that target's *Needs:* (line 347) lists `S5/qualitative-serre-theorem` and `S1/lifting-theorems-over-the-rationals`; `S5/qualitative-serre-theorem` (line 333) needs `S4/odd-characteristic-assembly`; and that target (line 309) needs `S1/lifting-theorems-over-the-rationals`, which is §S1.2. No proof rests on itself: for CC5, §S1.2 uses only that the globalisations come from potential modularity (ClassicalSerreModularity §R33.1.2) and that the remaining inputs do not assume Serre's conjecture (CompletedCohomologyAndLocalGlobalCompatibility §6.5), and both are already in the same *Needs:* line. The edge was on `main` in slug form; this change rewrote the line and kept it. The smallest repair is to drop `S5/globalisation-dependency-check` from line 75 (the prose of line 62 can keep naming it as the place where the audit is recorded), or to keep it with the words "cited for the audit only, not an input".

## C02 — Untouched text: README.md, Layer S2, §S2.2, Checks, line 170: "Definition 2.1" is Khare–Wintenberger's, not Dieulefait–Pacetti's

The Conventions (line 23) say the text cites Dieulefait–Pacetti's numbered results by their numbers, so a reader of the Check on `q = 5` ("Definition 2.1 asks for `t > 5`") looks in [DP], whose §2 has only Definition 2.2 (large image, p. 12). The good-dihedral definition with `t > max(Q(N(ρ̄)/q²), 5, p)` is [KW-I] Definition 2.1 (pp. 4–5). "Khare–Wintenberger's Definition 2.1" fixes the pointer. The line is not touched by this change.

<details><summary>What was checked</summary>

- **Previous review:** it had no finding. Its two small corrections are not repaired, since the folder is unchanged since the head it read: the forward citation at line 75 (C01 above, in a line this change rewrote) and "Definition 2.1" at line 170 (C02 above, untouched text).
- **The change:** 26 headings added, 26 *Needs:* paragraphs moved and rewritten, two prose pointers ("Layer S3" → §S3.1 at line 129, "Layer S2" → §S2.1 at line 211). Each slug maps to its section: S1.1–S1.6, S2.1–S2.4, S3.1–S3.4, S6.1–S6.5, S7.1–S7.7, and ClassicalSerreModularity §§I.1, I.3, R27.1.1–R27.1.4, R33.1.2, R33.1.3. Each target's inputs are those on `main`, except that §S2.3 adds §S2.2, whose `S`, `S₁`, `q` and congruences its statement uses.
- **The record:** 7 layers and 32 labelled targets at the merge base and at the head; no heading removed or retitled; no statement changed. The citations of the new ids from other roadmaps of this pull request (§S6.3 in AutomorphicCongruences, AdelicImagesAndModularCurves and EllipticCurveModularityPartIIGL2TypeAbelianVarieties; §§S7.6–S7.7 in ModularityAndLanglandsExtensions) land on the intended targets.
- **The description:** "S1 → 6, S2 → 4, S3 → 4, S6 → 5, S7 → 7" matches. Layers S4 (4,396 characters) and S5 (7,029) are under the stated 8,000 and stay whole. The one sentence the head does not bear out for this folder is quoted in C01.
- **Automatic checks:** all passed. The check that every supplier is earlier in the merge order and that no two roadmaps cite each other reported 29 roadmaps, 132 edges and no problem: no upward citation and no cycle. `Suggested.lean` is unchanged and elaborates with four `sorry` warnings only.
- **Not verifiable:** [KW-II], [Kh97] and the Skinner–Wiles papers were not read; the change does not touch their citations.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §S1.2 lifting theorems over `ℚ` (sample) | Theorem 1.7 at `χ₃ ⊕ 1`; `p = 3` | `χ̄₃(I₃)` has order `2`, so `χ̄₃|D₃ ≠ 1`; `χ₃ ⊕ 1` reducible, excluded by "ρ irreducible" | holds; DP Theorems 1.4–1.7 on pp. 4–5 | none |
| §S1.3 residual-weight normalization (sample) | `k = 1 + pa + b`; `p = 5` niveau two | `χ ⊕ χ²`: `1 + p + 2 = p + 3`; after `χ⁻¹`: `k = 2`; `(1,3)`: `9`; `(0,2)`: `3 ∈ [2,6]` | holds | none |
| §S1.4 Fontaine–Laffaille not bad dihedral (sample) | `p = 7, k = 5`; `(2, q > 5)` | `2k − 3 = 7`; `8/gcd(8,4) = 2`; but `p > 2k = 10` fails, so excluded; `k = 2`: `p ∈ {3, 1}` | holds; DP Lemma 1.14 p. 8 | none |
| §S1.5 solvable image ends the argument (sample) | `w > 2k ≥ 4`; `q > 5` | least `w = 5`, so `p ≥ 5` for Theorem 1.6 in both uses | holds; DP Paso 1 p. 10 | none |
| §S1.6 change to weight two (sample) | `p = 7`, `k = 8` | `w > 16`, `w = 17`; HT `{0,7}`, `7 < 16`; new lift HT `{0,1}` | holds; DP Paso 1 p. 10 | none |
| §S2.2 inserting `N` (sample) | `q = 13`, `N = 406561` | `N` prime (trial division); `N mod (8,3,5,7,11,13) = (1,1,1,1,1,12)` | holds; DP Paso 2 pp. 10–11 | none |
| §S2.3 large residual images (sample) | `q = 13`; `q = 5` | `13 ∤ 12, 24`: solvable image dihedral; `q = 5` fails `t > 5` of KW-I Definition 2.1 | holds; DP Lemma 2.1 p. 11 | C02 (pointer) |
| `S4/odd-characteristic-assembly` (sample, untouched) | level one at `p = 5` | `k − 1` odd, `[2,6]` gives `{2,4,6}`; `5 ≡ 1 (mod 4)`: not bad dihedral | holds; DP Paso 6 p. 14 | none |
| `S5/qualitative-serre-theorem` (sample, untouched) | `p = 2`: `S₄`, `A₄` | `(1 b; 0 1)² = 1` in characteristic `2`: no element of order `4` | holds; DP §3 p. 15 | none |
| `S5/globalisation-dependency-check` (sample; C01) | the *Needs:* graph | lines 75 → 347 → 333 → 309 → 75 | bookkeeping cycle, no circular proof | C01 |
| §S6.3 strong form (cited by changed *Needs:*) | `p = 2` très ramifiée; `p = 3` | `k = 4 > p² − 1 = 3`; odd bound `3² − 1 = 8` | holds | none |
| §S6.4 level-one case | `ρ̄_{Δ,11}` | `τ(11) = 534612 ≡ 1 (mod 11)`: ordinary, `k = 12` | holds; Kh Theorem 1.1 p. 2 | none |
| §S7.1 finite-flat export (sample) | `E[p]`, good reduction, `p ≥ 5` | finite with `det|I_p = χ̄_p` gives `k = 2` (Se87 Proposition 4, printed p. 189); `ε(ρ̄) = 1` | holds | none |
| §S7.2 regular systems (sample) | HT `{0,1}`, `{0,0}` | `a = 1`, `k = a + 1 = 2`; `a = 0` irregular, excluded | holds; KW-I Theorem 10.1 p. 20 | none |
| §S7.3 Artin reductions (sample) | `G = S₃`, `ℓ = 3` | `3 | 6`: lattice independence fails, as its Check says; `ℓ ∤ 6` required | holds | none |
| §S7.4 weight one mod `ℓ` (sample) | trivial inertia, eigenvalues `{1, −1}` | `k(ρ̄) = ℓ`; `a_ℓ = ±1`, `ε(ℓ) = −1`, `a_ℓ² = 1 ≠ −1` for odd `ℓ` | holds | none |
| §S7.5 weight-one reduction (sample) | weight `1` against `k ≥ 2` | sequence `0 → H⁰/ℓ → H⁰(X_{𝔽_ℓ}) → H¹[ℓ] → 0`; `H¹` finitely generated over a PID: finitely many torsion primes | holds | none |
| `serre_conjecture_weak` (Lean, unchanged) | `ρ̄_{Δ,11}`; `1 ⊕ χ̄_p` | weight `12 ≥ 2`, `N = 1`; the sum fails `IsSType` | holds | none |
| `khare_level_one`, `finite_level_one_semisimple`, `weight_one_artin_modularity` (Lean, unchanged) | `p = 2`; `S₃` of `ℚ(√−23)` | characters through pro-2 `ℤ₂^×` into odd-order groups are trivial; conductor `23 ≥ 5`, `N′ = N` | hold | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| S1.1 | GL2AutomorphicRepresentationsAndTransfer Layer R17.5 | yes | yes | automorphic induction and solvable Artin representations |
| S1.1 | AlgebraicModularFormsAndSerreWeights §5.10 | yes | yes | Deligne–Serre eigenvalue lifting |
| S1.1 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | residual modularity |
| S1.1 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | residual images and oddness |
| S1.2 | GL2ModularityLifting §§12.1–12.3, 12.5, 8.8, 9.3, 10.15 | yes | yes | transfer statements; DP 1.4, 2-adic theorem, Pan |
| S1.2 | CompletedCohomologyAndLocalGlobalCompatibility §§5.4, 5.6, 6.3, 6.5, 6.6 | yes | yes | full support, locally algebraic vectors, globalisation hypotheses, consequences |
| S1.2 | PadicLocalLanglandsForGL2Qp §§4.5, 6.1–6.2, 6.6 | yes | yes | Hypothesis (1.2.6), Breuil–Mézard, multiplicity inequality |
| S1.2 | ClassicalSerreModularity §I.1 | yes | yes | holds `I.1/residually-reducible-ordinary-lifting` |
| S1.2 | ClassicalSerreModularity §R33.1.2 | yes | yes | holds `R33.1/global-arithmetic-action` |
| S1.2 | ClassicalSerreModularity §R33.1.3 | yes | yes | holds `R33.1/twist-two-vanishing` |
| S1.2 | ClassicalSerreModularity §I.3 | yes | yes | holds `I.3/residual-links-and-modularity-transfer` |
| S1.2 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | residual images |
| S1.3 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | §4.5 invariance and renormalized twists |
| S1.3 | ArithmeticGaloisRepresentations §§1.2, 1.6–1.9 | yes | yes | twists, lattices, reduction |
| S1.3 | ModularForms Layer 9 | yes | yes | newform invariants and twists |
| S1.3 | AlgebraicModularFormsAndSerreWeights Layers 6–7 | yes | yes | attachments |
| S1.4 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | local Serre weight |
| S1.4 | AlgebraicModularFormsAndSerreWeights §4.14 | yes | yes | normalized bad-dihedral constraint |
| S1.4 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | residual images |
| S1.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.3.9 | yes | yes | tame inertia, weight dictionary |
| S1.6 | ClassicalSerreModularity §I.3 | yes | yes | prescribed lifts and compatible systems |
| S2.1 | ArithmeticGaloisRepresentations Layer 2 | yes | yes | decomposition groups, inertia |
| S2.1 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | images |
| S2.2 | ClassicalSerreModularity §R27.1.3 | yes | yes | Lemma 8.2 |
| S2.2 | ClassicalSerreModularity §I.3 | yes | yes | Theorem 5.1(4) lifts |
| S2.3 | ClassicalSerreModularity §R27.1.1 | yes | yes | good-dihedral definition |
| S2.3 | ClassicalSerreModularity §R27.1.2 | yes | yes | Lemma 6.3 |
| S2.3 | ClassicalSerreModularity §R27.1.3 | yes | yes | Lemma 8.2 congruences |
| S2.4 | ClassicalSerreModularity §I.3 | yes | yes | minimal lifts, systems |
| S3.1 | ArithmeticGaloisRepresentations Layer 2 | yes | yes | local Galois groups |
| S3.1 | ClassicalSerreModularity §I.3 | yes | yes | Theorem 5.1(4) at `(3, 2)` |
| S3.1 | LocalGaloisDeformationRings §8.8 | yes | yes | rings at finite places away from `p` |
| S3.2 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | weight criterion |
| S3.2 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.20 | yes | yes | HT `{0,1}` crystalline from `p`-divisible groups |
| S3.2 | ClassicalSerreModularity §I.3 | yes | yes | systems |
| S3.3 | ClassicalSerreModularity §I.3 | yes | yes | Theorem 5.1(1)–(2) lifts |
| S3.4 | SmallRamificationAndAbelianVarietyBaseCases §5.6 | yes | yes | level-one dihedral exception |
| S3.4 | ClassicalSerreModularity §I.3 | yes | yes | minimal crystalline lifts |
| S6.1 | AlgebraicModularFormsAndSerreWeights §7.5 | yes | yes | S-type and modularity predicates |
| S6.1 | AlgebraicModularFormsAndSerreWeights §5.10 | yes | yes | Deligne–Serre |
| S6.2 | SerreWeightAndLevelOptimisation §2.13 | yes | yes | descent to the full Serre level |
| S6.2 | SerreWeightAndLevelOptimisation §3.7 | yes | yes | Edixhoven's weight optimisation |
| S6.2 | SerreWeightAndLevelOptimisation §2.1 | yes | yes | conductor interface |
| S6.2 | SerreWeightAndLevelOptimisation §§5.2, 5.9–5.11 | yes | yes | dyadic multiplicity one, Buzzard, dihedral witness, scalar boundary |
| S6.2 | SerreWeightAndLevelOptimisation §6.5 | yes | yes | scalar dyadic restrictions |
| S6.2 | SerreWeightAndLevelOptimisation §6.12 | yes | yes | case manifest |
| S6.2 | ClassicalSerreModularity §R27.1.4 | yes | yes | Dickson, Lemma 6.1 |
| S6.2 | ClassicalSerreModularity §I.3 | yes | yes | Theorem 5.1(1) |
| S6.2 | ClassicalSerreModularity §I.2 | yes | yes | classical lifting (Theorem 4.1) |
| S6.2 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | Serre weight |
| S6.2 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | attachment |
| S6.3 | ClassicalSerreModularity §R27.1.4 | yes | yes | Lemma 6.2(i) |
| S6.3 | SerreWeightAndLevelOptimisation §2.13 | yes | yes | descent |
| S6.3 | SerreWeightAndLevelOptimisation §5.6 | yes | yes | Buzzard's mod-two lowering |
| S6.3 | SerreWeightAndLevelOptimisation Layer 6 | yes | yes | exports for Serre |
| S6.3 | ClassicalSerreModularity §I.2 | yes | yes | Theorem 4.1 |
| S6.3 | AlgebraicModularFormsAndSerreWeights Layer 4 | yes | yes | coefficient-field invariance |
| S6.3 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | determinant identity |
| S6.3 | AlgebraicModularFormsAndSerreWeights §7.5 | yes | yes | predicates |
| S6.3 | ArithmeticGaloisRepresentations Layer 4 | yes | yes | images |
| S6.4 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | attachment |
| S6.5 | AlgebraicModularFormsAndSerreWeights Layer 3 | yes | yes | weight operations |
| S6.5 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | attachment |
| S6.5 | ArithmeticGaloisRepresentations Layer 5 | yes | yes | recognition by Frobenius polynomials |
| S6.5 | ClassFieldTheory Layer 13 | yes | yes | norm theorems and class fields |
| S7.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.24a, R07.5.6a | yes | yes | finite flat models; finite-flat comparison |
| S7.1 | AlgebraicModularFormsAndSerreWeights Layer 7 | yes | yes | attachment |
| S7.1 | SerreWeightAndLevelOptimisation §4.1 | yes | yes | congruent nebentypus at fixed level |
| S7.2 | ClassicalSerreModularity §I.3 | yes | yes | compatible systems |
| S7.3 | ArithmeticGaloisRepresentations Layer 1 | yes | yes | integral models |
| S7.3 | ArithmeticGaloisRepresentations Layer 3 | yes | yes | Artin conductors |
| S7.3 | AlgebraicModularFormsAndSerreWeights §4.2 | yes | yes | tame weight table |
| S7.3 | AlgebraicModularFormsAndSerreWeights §4.10 | yes | yes | Edixhoven and classical weights |
| S7.3 | AlgebraicModularFormsAndSerreWeights §7.5 | yes | yes | predicates |
| S7.3 | Chebotarev Layer 10 | yes | yes | Dirichlet-density Chebotarev |
| S7.4 | SerreWeightAndLevelOptimisation §3.7 | yes | yes | Edixhoven |
| S7.4 | SerreWeightAndLevelOptimisation §§3.5–3.6 | yes | yes | Coleman–Voloch, companion criterion |
| S7.4 | SerreWeightAndLevelOptimisation §3.1 | yes | yes | ordinary local form |
| S7.4 | SerreWeightAndLevelOptimisation §3.2 | yes | yes | supersingular local form |
| S7.4 | AlgebraicModularFormsAndSerreWeights §4.2 | yes | yes | weight table |
| S7.4 | AlgebraicModularFormsAndSerreWeights §4.10 | yes | yes | Edixhoven weights |
| S7.4 | AlgebraicModularFormsAndSerreWeights §2.8 | yes | yes | cusp lattice and its reduction image |
| S7.4 | AlgebraicModularFormsAndSerreWeights §7.4 | yes | yes | residual modularity witness |
| S7.5 | AlgebraicModularFormsAndSerreWeights §1.2 | yes | yes | cusp forms and the cusp ideal |
| S7.5 | AlgebraicModularFormsAndSerreWeights Layer 2 | yes | yes | integral coherent Hecke theory |
| S7.5 | AlgebraicModularFormsAndSerreWeights §2.4 | yes | yes | finite section modules |
| S7.5 | AlgebraicModularFormsAndSerreWeights §2.8 | yes | yes | reduction image |
| S7.5 | AlgebraicModularFormsAndSerreWeights §2.12 | yes | yes | Hecke on torsion coherent cohomology |
| S7.5 | AlgebraicModularFormsAndSerreWeights §2.3 | yes | yes | base change |
| S7.6 | AlgebraicModularFormsAndSerreWeights §5.10 | yes | yes | Deligne–Serre lemma |
| S7.6 | AlgebraicModularFormsAndSerreWeights §2.4 | yes | yes | section modules |
| S7.6 | AlgebraicModularFormsAndSerreWeights §1.5 | yes | yes | analytic comparison |
| S7.6 | ModularForms Layers 4–5 | yes | yes | primitive associates, strong multiplicity one |
| S7.6 | AlgebraicModularFormsAndSerreWeights §6.4 | yes | yes | Artin representation of a weight-one form |
| S7.6 | ArithmeticGaloisRepresentations Layer 5 | yes | yes | Frobenius recognition |
| S7.6 | Chebotarev Layer 10 | yes | yes | density |
| S7.7 | AlgebraicModularFormsAndSerreWeights §6.4 | yes | yes | Deligne–Serre representation |

- Source locators checked against the text: DP 17 (Remark 1 p. 1; Theorems 1.3–1.7 pp. 3–5; Remark 2 p. 5; Theorem 1.9 p. 6; Theorem 1.11 and Remark 4 p. 7; Lemma 1.14 p. 8; Remark 5 p. 9; Pasos 1–6 pp. 10–14; Lemma 2.1 p. 11; Lemma 2.3 p. 12; Remark 6 p. 13); KW-I 8 (Theorem 1.2 p. 2; Definition 2.1 pp. 4–5; Theorem 4.1 p. 7; Theorem 5.1 p. 9; Lemma 6.1 p. 10; Lemma 8.2; Theorem 10.1 p. 20; Corollary 10.2 p. 21); Kh 2 (Theorem 1.1 p. 2; Corollary 1.3 with §7.1 p. 28); Se87 1 (Proposition 4, printed p. 189). All agree with the README.
- Library declarations opened: none new; `Suggested.lean` is unchanged by the diff, so the one-tactic probe and the signature comparison were not repeated.
- Cross-roadmap citations resolved: 97 rows above, all found; ClassicalSerreModularity at this head, the others on `main` and at this head.
- Record: 7 layers and 32 labelled targets at the merge base and at the head; no heading removed or retitled; 26 headings added.
- Worker's automatic checks: all passed. Dependency check: `depcheck: 29 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: four `declaration uses sorry` warnings (lines 112, 121, 130, 143) and nothing else.
- Downstream use: not repeated in this review of a change; the diff changes no statement, and the headline theorems and their Lean forms are as on `main`.

Overlap check: read ClassicalSerreModularity (this head), GL2ModularityLifting and SmallRamificationAndAbelianVarietyBaseCases (main); the open meta revision that also touches this folder merges cleanly with this head. The change adds no object: Layer I, R27.1 and R33.1 belong to ClassicalSerreModularity, the lifting theorems under named hypotheses to GL2ModularityLifting, the base cases to SmallRamificationAndAbelianVarietyBaseCases, S1–S7 to this roadmap; nothing shared.

Source independence: changed passages only. The 26 added headings repeat the roadmap's own bold titles and the 26 rewritten *Needs:* paragraphs are citation lists; compared with DP and KW-I at the places the sections cite, none shared. Largest share DP, 22 of 52 Source-line citations. The diff adds, removes and reorders no layer, so the contents were not compared again.

Research link: Layers S1–S5 are Dieulefait–Pacetti's simplified proof (2021) of Khare–Wintenberger's theorem (2009); S6 is the strong form (Khare–Wintenberger Theorem 1.2; Khare 2005 for level one); S7 gives their Theorem 10.1(i) and Corollary 10.2(ii), Artin's conjecture for odd two-dimensional representations. Rests on the README and on DP, KW-I and Kh as read.

## Not verifiable

- [KW-II], [Kh97] and the Skinner–Wiles papers: not read; the change does not touch their citations.
- The sources behind SerreWeightAndLevelOptimisation §§2.13, 3.5–3.7 and 5.2–5.11: not read; this roadmap cites the supplier's sections.

## Source issues

- none

## For the human reviewers

- none
