# Review of FubiniStudyMeasure (pull request #10205 at 12dfbfb)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new problem. The four added statements (the two Gaussian descriptions, the mean of the projector and the second moments) agree with the README and with the values computed below, and the two quotient definitions now carry real well-definedness proofs. There are no small corrections and two format notes, neither blocking. Nothing new is left for a human to decide.

## N01 — One name in code font in §0.1 is declared nowhere.

In the second bullet of §0.1 (`TauCetiRoadmap/FubiniStudyMeasure/README.md`, line 32) the measurability criterion carries the name `measurable_iff_measurable_comp_mk`, which neither `TauCetiRoadmap/FubiniStudyMeasure/Suggested.lean` nor the pinned libraries declare, so a reader who searches for it finds nothing. Would you say it is a proposed name, in prose, or drop the code font?

## N02 — `instBorelSpace` has no docstring.

`TauCetiRoadmap/FubiniStudyMeasure/Suggested.lean`, line 32: every other declaration of the file has one.

## Previous findings

- R01 — repaired: `map_ofVector_properComplexGaussianMeasure`, `map_ofVector_stdGaussian`, `integral_hermitianProjector_fubiniStudyMeasure` and `integral_fidelity_mul_fidelity_fubiniStudyMeasure` are stated, with `ofVector` defined through `sphereDirection` at `e₀`; all elaborate and none closes by `simp`.
- R02 — repaired: `momentMap` and `fidelity` pass `fun c x ↦ by ext i; simp` and `fun c x ↦ by simp` to `ComplexProjectiveSpace.lift`; no `sorry` remains inside a definition.
- C01 — repaired: `measurable_mk`, `isProbabilityMeasure_fubiniStudyMeasure`, `momentMap_mk` and `fidelity_mk` left the Lean file; the README keeps the four facts in prose in §§0.1, 1.1, 2.1 and 3.1.
- N01 — repaired: the declarations are in `namespace TauCetiRoadmap.FubiniStudyMeasure`, and the README's Conventions say so and name them without the namespace.

## Verified sound

Here `N = n + 1` and `Φ` is the squared-moduli map.

| statement | instances tried | left side computed | right side computed | result | change |
|---|---|---|---|---|---|
| §0.1 `ofVector` (new definition) | v = 0; v = 2e₁, n = 1 | [e₀] (closed by `simp` in a scratch copy); [e₁] | `basePoint n` = [e₀]; `mk` of e₁ | agrees with README line 35 | none |
| §1.3 `map_ofVector_properComplexGaussianMeasure` | n = 0; n = 1 | Dirac mass on the point; E[X/(X+Y)] = 1/2 for independent rate-one exponentials | Dirac mass; μ_FS coordinate mean 1/2 | agrees | none |
| §1.3 `map_ofVector_stdGaussian` | n = 1, real dimension 4 | (g₁²+g₂²)/χ²₄ is Beta(1,1), mean 1/2 | 1/2 | agrees; the real structure found is `PiLp.innerProductSpace`, the real part of the Hermitian form | none |
| §1.2 Haar orbit law (name added in README) | n = 0; n = 1, p = [e₀], [e₁] | mass 1 on the point; column mean square 1/2 for both | 1; 1/2 | agrees; the pinned orbit theorem gives independence of p | none |
| §2.1 `momentMap` (proof argument replaced) | x = (1,1)/√2, c = i | Φ of c·x = (1/2,1/2) | Φ of x = (1/2,1/2) | invariant; proof elaborates | none |
| §3.1 `fidelity` for a general vector (wording changed) | ψ = e₀, x = e₀, c = i; ψ = 2e₀, n = 1 | 1 at c·x and at x; law uniform on [0,4] | 1; Beta(1,1) is uniform on [0,1] | definition invariant; unit hypothesis needed and present (`hψ`) | none |
| §3.1 n = 0, unit ψ | ψ = e^{iθ} in ℂ | fidelity 1 everywhere | stated value 1 | agrees | none |
| §3.2 `integral_hermitianProjector_fubiniStudyMeasure` | n = 0; n = 1 | 1×1 matrix (1); diag(1/2,1/2), off-diagonal 0 | 1⁻¹·1; 2⁻¹·1 | agrees; trace 1 both sides | none |
| §3.2 `integral_fidelity_mul_fidelity_fubiniStudyMeasure` | n = 0, φ = 2, ψ = 3; n = 1, (e₀,e₁), (e₀,e₀), φ = 0 | 36; ∫t(1−t)dt = 1/6; ∫t²dt = 1/3; 0 | 72/2 = 36; 1/6; 2/6; 0 | agrees | none |
| §3.2 *Needs:* gains §3.1 | dependency order | §3.2 integrates `fidelity`, defined in §3.1 | §3.1 needs §§1.1, 2.2 only | no cycle | none |

The rows of the previous review for untouched statements stand as in the previous review, of `16a20c1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | StandardDistributions §12.1 | yes, main | yes | Uniform sphere law and its invariance under real isometries. |
| 1.2 | RepresentationTheory/CompactGroups §0.1 | yes, main | yes | Haar probability on a compact group. |
| 1.3 | StandardDistributions §11.3 | yes, main | yes | Proper complex Gaussian, affine images, density. |
| 1.3 | StandardDistributions §12.1 | yes, main | yes | Direction of a standard Gaussian is uniform. |
| 3.1 | StandardDistributions §1.7 | yes, main | yes | Beta law. |
| 3.2 | StandardDistributions §5.6 | yes, main | yes | Dirichlet moments. |

- Previous findings: 4 of 4 points repaired (2 findings, 1 small correction, 1 format note).
- Library declarations opened at the pin: `TauCeti/Topology/ComplexProjectiveSpace/Basic.lean` (`lift`, `lift_mk`), `Homogeneous.lean` (`basePoint`), `HermitianProjector.lean` (`hermitianProjector`, valued in the self-adjoint submodule and coerced to matrices), `TauCeti/Analysis/Normed/Module/Normalize.lean` (`sphereDirection`), `TauCeti/MeasureTheory/Group/Action.lean` (`MeasureTheory.map_smul_const_eq_of_isPretransitive`, `MeasureTheory.eq_measure_univ_smul_map_smul_const`), `TauCeti/Probability/Distributions/Gaussian/ProperComplex/Basic.lean` (`properComplexGaussianMeasure`).
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else. In a scratch copy, `ofVector n 0 = basePoint n` closes by `simp`, the evaluation of `fidelity` at `mk n x` by `rfl`, and five one-tactic probes (the four added theorems and the Haar orbit law) all fail: no padding among the additions.
- Elaborated signatures: all 17 compared with the README; none lost a binder; the README's generality (all n, arbitrary φ and ψ in the second moment, unit ψ and n ≥ 1 in the fidelity law) equals the Lean's.
- Automatic checks: every check passed at this head, the targeted build included. Dependency check: `depcheck: 166 roadmaps, 1155 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 95d44bdaa37f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. No supplier gap; no change outside the folder; `core = true` is set; no fingerprint of an existing unit changes.
- Pull request text: title and description read against this head; the pins they name (Tau Ceti 9843f4f, Mathlib 9a422c5b) are the manifest's, and no sentence is contradicted.
- Filed text: none found.

Overlap check: read StandardDistributions, ConjugatePriorsAndPosteriorUpdates and CircularDataInference on main, and the open StandardDistributions revisions and MeanWidthAndCauchyFormulas; the sphere, Gaussian, Dirichlet and Beta laws belong to StandardDistributions and the pinned library; nothing else is shared, and a search of the open roadmaps for the Fubini–Study measure finds no second owner.

Source independence: changed passages only; 6 changed prose passages (the Conventions line, the wording of §§1.2 and 3.1, three docstrings) compared with the 2 sources they sit beside (Knapp 2002, Życzkowski–Sommers 2001), none shared; no layer added, removed or reordered, so the arrangement was not compared again; largest share as in the previous review, Kuperberg 2006 and Życzkowski–Sommers 2001 with 4 of 20 citation groups each.

Research link: random projective probability and its moments are the inputs to induced random density matrices in Życzkowski–Sommers (2001), §§I–II and Appendix A, and to complex projective designs in Scott (2006), §II. Kuperberg (2006), §2, uses the same pushforward for cubature. These links come from the texts, independently of the roadmap's proposed consumers.

Scope: mainstream mathematics — geometric probability. Verified venues: Knapp2002 (Birkhäuser); Życzkowski1999 (PRA 60); Życzkowski–Sommers2001 (JPhysA 34); Kuperberg2006 (SIAMJNA 44); Scott2006 (JPhysA 39); Renes2004 (JMP 45); Bäcker–Haque–Khaymovich2019 (PRE 100); Aerts2005 (IJTP acceptance). Verification used arXiv journal records and Knapp's author/publisher page; Aerts's volume metadata was unavailable.

## Filed text

Filed text: none found.

## Not verifiable

- Knapp2017, Theorem 6.18: the reworded sentence of §1.2 now cites it for locally compact groups and regular Borel measures; the text was not read in the previous review (the author-hosted copy was unavailable) and was not obtained in this one.
- The other items of the previous review (Sommerville1929, Möbius1827, Bengtsson–Życzkowski2017, Kuś–Mostowski–Haake1988, Duistermaat–Heckman1982, the publisher data of Aerts2005) are untouched by the change and stand as listed there.

## Source issues

- none

## For the human reviewers

- none
