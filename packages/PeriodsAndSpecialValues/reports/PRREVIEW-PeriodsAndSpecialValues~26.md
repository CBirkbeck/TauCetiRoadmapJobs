# Review of PeriodsAndSpecialValues (pull request #4629 at 70f8b4d)

**Verdict:** accepted

**Summary.** An incremental re-review of the 38 lines changed since `279a23c`: nineteen citations of MotivesAndAlgebraicCycles in *Needs:* paragraphs, layer Dependencies and one supplier line now name §§2.1–2.8 of that roadmap in place of its Layer MC.2. Eighteen of them are main's own text, brought in by the merge of main; the nineteenth, in the *Needs:* paragraph of PS.1.9, follows them. The eight sections exist at this head and state what each citing section uses, and none of the citing sections uses the crystalline realization that the range leaves out. The verdict is accepted: no findings, no small corrections and two format notes carried from the previous review, none blocking; nothing is left for a human to decide.

## N01 — "the motives h¹ of abelian varieties with complex multiplication and of finite étale F-schemes"

Unchanged from the previous review: in the first paragraph of PS.1.9 (line 458) the phrase reads as h¹ of a finite étale scheme, which is zero; the Artin motives h⁰ are meant, as the route (line 460, "an Artin motive twisted by a Tate motive") and the Check on ℚ(i) show. "the motives h¹ of abelian varieties with complex multiplication and h⁰ of finite étale F-schemes" would say it.

## N02 — Untouched text: code-font names that the cited supplier does not declare

As in the previous reviews: in PS.1.1 (line 216) and in the supplier contract for PotentialModularityAndCompatibleSystems (line 2534), `rankZeroSystem`, `partialLFunction`, `lFunction`, `partialLFunction_converges`, `partialLFunction_eq_of_lambda` and `completedLFunction` are attributed to §§1.7 and 1.15 of that roadmap, whose README and `Suggested.lean` do not contain them. Prose ("the rank-zero family of §1.7") would suit, in a separate pull request.

## Previous findings

The previous report (at `279a23c`) had no findings and no small corrections; its two format notes are accounted for here.

- N01 — not repaired: the phrase stands at line 458; written again above as N01.
- N02 — not repaired (untouched text, lines 216 and 2534); written again above as N02.

## Verified sound

The diff changes no statement; the rows are for statements the changed citations rest on.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| PS.0.1 Check on H¹(𝔾_m), against MotivesAndAlgebraicCycles §2.6 | dz/z on the positive loop | §2.6: period of dlog z is 2πi, T_B = (2πi)ℚ; PS.0.1: integration matrix [2πi], matrix of I [(2πi)⁻¹]; PS.0.5: ℚ(−1) has I-period (2πi)⁻¹ | agree | none |
| PS.1.9 "M(N_F) is the Tate motive ℚ(−1)", against §2.7 and §2.6 | h²(ℙ¹) over ℚ at p | §2.6: both realizations of h(ℙ¹) in degree two are 𝟙(−1); §2.7 Kummer Tate line: arithmetic Frobenius p on ℚ_ℓ(1), so geometric Frobenius p on ℚ_ℓ(−1); PS.1.9: geometric Frobenius acts by N(v) = p | agree | none |
| PS.3.3a ℓ-adic realization of h⁰(Spec F), against §2.6–§2.7 | F = ℚ(i) | §2.6 Check: Betti of a finite étale K/k has one coordinate per embedding (2 here), H⁰_dR = K of dimension 2; PS.3.3a: permutation module on Hom(F, ℚ̄), rank 2 | agree | none |
| The range §§2.1–2.8 covers what the eleven citing sections use | each citing section's stated use | Betti, de Rham: §2.6; ℓ-adic: §2.7; projector images, comparison on images: §§2.3, 2.5, 2.8; crystalline realization (§2.9): used by none of them (PS.6.1 takes it from FiniteFlatGroupsAndIntegralPadicHodgeTheory and SelmerIwasawaCohomology, PS.8 from CrystallineCohomology) | covered | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `279a23c`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| PS.0.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes, Layer 2 (MC.2), eight headings 2.1–2.8 | yes: Betti and de Rham realizations (§2.6), realization of motives and projector images (§2.3), comparisons (§2.5) | the comparison itself is ComplexComparisonPartII C5, as the line says |
| PS.0.2 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: classical Weil cohomology realizations (§§2.2, 2.6) | |
| PS.1.5 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: realizations and comparison of the Artin summand (§§2.5–2.7) | |
| PS.1.6 | MotivesAndAlgebraicCycles Layer 1 and §§2.1–2.8 | yes | yes: Chow projectors (Layer 1), realization on projector images (§§2.3, 2.8) | was "Layers 1–2" |
| PS.1.8 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: comparison compatible with Poincaré pairing and trace (§2.5) | |
| PS.1.9 | MotivesAndAlgebraicCycles Layer 1, §6.10 and §§2.1–2.8 | yes | yes: Betti, de Rham (§2.6) and λ-adic (§2.7) realizations | this pull request's own line |
| PS.3.2a | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: realizations of h⁰(Spec F)(j) (§§2.3, 2.6) | |
| PS.3.3a | MotivesAndAlgebraicCycles §§2.1–2.8 and §6.10 | yes | yes: ℓ-adic realization (§2.7), Artin motive (§6.10) | |
| PS.6.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: Betti, de Rham and ℓ-adic realizations with comparisons | the p-adic comparison is cited to other suppliers on the same line |
| PS.8.1 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: classical realizations of the smooth fibres | |
| PS.8.12 | MotivesAndAlgebraicCycles §§2.1–2.8 | yes | yes: realizations and cup pairing (§§2.2, 2.6) | |
| PS.0.1 | ComplexComparisonPartII C5 | yes, Layer C5 (C5.1–C5.4) | yes: C5.1 the ordinary de Rham–Betti comparison, C5.4 integration over cycles | untouched item |
| PS.0.1 | PadicMeasuresIwasawaAlgebras §5.1 | yes, "Determinant lines of perfect complexes" | yes: graded invertible determinant lines over a commutative ring | untouched item |
| PS.0.2 | ComplexComparisonPartII C5 | yes | yes: C5.1 comparison, C5.3 Hodge decomposition for the real structure | untouched item |
| PS.1.5 | DirichletPadicLFunctions Layer 0 | yes, "complex special values, common algebraic data and the Iwasawa logarithm" | yes: normalized complex special values | untouched item |
| PS.1.5 | MotivesAndAlgebraicCycles Layer 1 and §6.10 | yes, Layer 1 "pure motives, twists, and duality"; §6.10 "Artin and pure Tate acceptance cases" | yes: projectors; Artin motives as rational Galois representations | untouched item |
| PS.1.5 | AutomorphicLFunctionsAndLocalFactors AL.1 and AL.5 | yes, Layers AL.1 and AL.5 | yes: local factors of Hecke L-functions; AL.5.1.1 finite Euler corrections and leading terms | untouched item |
| PS.1.6 | EllipticIntegrals Milestones 1 and 3 | yes, "the Legendre integrals"; "the logarithmic singularity and Legendre's relation" | yes | untouched item |
| PS.1.6 | ModularSymbolsPadicLFunctions §§1.1–1.2 | yes, "Period lines and integral periods"; "The twisted Mellin formula and algebraicity of critical values" | yes | untouched item |
| PS.1.6 | AutomorphicLFunctionsAndLocalFactors AL.5 | yes | yes: AL.5.1 imprimitive functions and leading terms | untouched item |
| PS.1.6 | ModularCurvesPartII §§14.1–14.4a and §§16.1–16.4 | yes, 14.1 "Geometric weight coefficient systems" to 14.4a; 16.1 to 16.4 "Differentials on A_f" | yes: parabolic coefficient realization; the quotient A_f | untouched item |
| PS.1.6 | AlgebraicModularFormsAndSerreWeights §6.1 | yes, "The classical rank-two cohomological summand" | yes: the primitive summand over the coefficient field K_f | untouched item |
| PS.1.6 | WeightsInEtaleCohomology §§5.2, 5.5 | yes, "Classical Kuga–Sato and Hilbert projector comparisons"; "The classical compactification" | yes | untouched item |
| PS.1.6 | ModularForms Layer 8 | yes, "weight-one arithmetic and Galois stability" | yes: §8.2 Galois conjugates and rational Hecke algebras; that README's layer table lists modular symbols, the period map and coefficient fields under Layer 8 | untouched item |
| PS.1.8 | NeronModelsAndSemistableAbelianVarieties §6.10 | yes, "The compatible system of an abelian variety" | yes: H^i = Λ^i H¹ strictly compatible, 0 ≤ i ≤ 2 dim A | untouched item |
| PS.1.8 | WeilConjectures WC.1 | yes, Layer WC.1 | yes: §1.4 "The cohomological determinant comparison" | untouched item |
| PS.1.8 | EtaleDualityAndPerverseSheaves Layer 0, §§0.5–0.6 | yes, "Global duality and torsion pairings"; "Integral duality and extreme degrees" | yes | untouched item |
| PS.1.9 | GlobalNumberFields Layers 9–10 | yes (completed roadmap), "Hecke and ray class characters"; "archimedean characters, infinity types, and cyclotomic arithmetic" | yes | this pull request's section |
| PS.1.9 | ComplexMultiplicationAndExplicitReciprocity §4.1 | yes, "Attached character, coefficient components and Frobenius" | yes | this pull request's section |
| PS.1.9 | ShimuraVarieties §§5.3, 5.5, 5.8, 5.10, 7.0b, 7.0i | yes, all six headings | yes: CM abelian varieties, number-field models, Shimura–Taniyama, main theorem of CM, Taniyama extension, absolute Hodge tensors | this pull request's section |
| PS.1.9 | AutomorphicGaloisRepresentationsPartII §AG2.0.4 | yes, the ℓ-adic character of an algebraic Hecke character | yes | this pull request's section |
| PS.3.2a | ArithmeticKTheory §§3.3–3.4 | yes, "Finite-S defects and the actual rational equivalence"; "Ranks, finite even groups and infinite field groups" | yes | untouched item |
| PS.3.2a | BorelRegulators §§2.1–2.3 and 6.0a–6.3 | yes, 2.1–2.3 and 6.0a, 6.0b, 6.1, 6.2, 6.3 | yes: the regulator on Quillen groups, real isomorphism; point model, universal comparison, Adams weight | untouched item |
| PS.3.2a | NumberFieldArithmetic | yes (completed roadmap) | yes: embeddings and the unit rank | cited as a whole, by link |
| PS.3.3a | BorelRegulators §§5.3–5.4 and §§6.1–6.2 | yes, "The integral image and its positive covolume"; "The zeta covolume and every rational basis"; 6.1, 6.2 | yes | untouched item |
| PS.3.3a | ArithmeticKTheory §3.4 | yes | yes: ranks of K-groups of number fields | untouched item |
| PS.3.3a | NumberFieldArithmetic | yes (completed roadmap) | yes: the degree-one boundary (units) | cited as a whole, by link |
| PS.6.1 | SelmerIwasawaCohomology §2.9 and §§4.7, 4.9 | yes, "Compact and rational Galois Selmer groups"; "Small-weight crystalline realization and extension exactness"; "The Bloch–Kato local condition on T and W" | yes | untouched item |
| PS.6.1 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.P3, R07.P5 | yes, "Fundamental period sequences with continuous sections"; "Crystalline and de Rham realization data" | yes | untouched item |
| PS.8.1 | SchemeAndStackFoundations §§1.17, 1.23 and 4.11 | yes, "Categorical and geometric quotients"; "Moduli functors, fine and coarse moduli spaces, Keel–Mori, tame stacks"; "Modifications and strict transforms" | yes: the quotient by the finite group and its resolution | untouched item |
| PS.8.1 | StableReduction Layer 4 | yes, "blowups and intersection theory on arithmetic surfaces" | yes: blowups | untouched item |

- Source locators checked against the text: none; the change adds or alters no source locator.
- Seeded sample ("Fixed-fibre projective map", "Residue coordinates and the small prime"): both in PS.8.13 and after, outside the changed passages; they stand as checked in the earlier full review.
- Cross-roadmap citations resolved at this head: 19 occurrences of MotivesAndAlgebraicCycles §§2.1–2.8 (11 *Needs:* paragraphs, 5 layer Dependencies, 3 lines of Scope and the supplier contracts), against the nine headings 2.1–2.9 of its Layer 2 (MC.2); the thirteen prose citations of "MC.2" remain valid layer citations.
- Record check: against main the folder differs in the README only (50 insertions, 7 deletions; 0 headings removed, 5 added), as at the previous head; 18 of the 19 changed citations are identical to main's lines.
- Library: `Suggested.lean` unchanged; elaboration exit 0, 13 warnings, all `declaration uses sorry`; the change touches no Lean statement.
- Automatic checks: the worker's run passed every check on this head; one note about the bare `import Mathlib`, form only.
- Dependency check: `depcheck: 38 roadmaps, 179 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull request text: its paragraph on PS.1.9 describes the section, the Dependencies sentence and the supplier contracts as this head has them; it does not describe the *Needs:* item for MotivesAndAlgebraicCycles, so the change contradicts nothing it states.

Overlap check: read BorelRegulators, KatoEulerSystems, NoncommutativeAndEquivariantIwasawa; nothing shared with the changed passages. Of the two other open pull requests that change this roadmap, one merges cleanly with this head and the other conflicts only in three other roadmaps' READMEs, not in this folder.

Source independence: changed passages only; the 19 changed passages are citations of another roadmap's section numbers, with no prose and no source locator, so 0 passages were compared with 0 sources, none shared; largest share and contents not compared again (no layer added, removed or reordered).

Research link: The roadmap states Deligne's critical-value conjecture (Deligne, 1979), the Bloch–Kato conjecture (1990) and the Burns–Flach equivariant Tamagawa number conjecture (2001), and plans Brown's theorem on mixed Tate motives over ℤ (2011); PS.1.1 supplies the motivic Euler products they use. Rests on the README's summary and references.

## Not verifiable

- Whether Deligne's text states the motive of an algebraic Hecke character in the form of PS.1.9: the manifest records it as cited by locator only, so it was not read; the section cites Kufner, which was read in the previous review.

## Source issues

- none

## For the human reviewers

- none
