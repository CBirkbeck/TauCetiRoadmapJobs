# Review of ArithmeticDynamics (pull request #4811 at 27d4498)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `7d85c93`. It checked the new X₁(13) citation (EisensteinIdealAndRationalTorsion §§8.1 and 8.6 read on main; the substitution, the six cusp images and both sextic reductions of §3.77 recomputed), the reworded EffectiveDiophantineMethods gap contract against that roadmap's §§3.26–3.31 at this head, Poonen's Theorem 2 and its proof at the cited pages, the dependency check and the elaboration. Accepted: no findings; four small corrections and no format notes, none blocking. Three corrections stand from the previous review, since the folder and the description are unchanged: the reworded contract sentence misdescribes what separates §§3.30–3.31 from the supplier sections already relied on, Layer 3's Dependencies paragraph does not name the new supplier, and the description leaves that edge out. The fourth concerns untouched text. Nothing is left for a human to decide.

## C01 — The reworded opening of the EffectiveDiophantineMethods gap contract gives a reason for keeping the X₁(16) and X₁(18) gaps that the supplier and this README do not bear out

A reader is told that the two lists stay gaps because EffectiveDiophantineMethods §§3.30–3.31 need a rank datum and supplied tables "which the quadratic cycle and type reductions above do not assume" (line 10339), yet the reductions above already take equally conditioned supplier statements. At this head EffectiveDiophantineMethods §§3.26, 3.27, 3.28 and 4.23 each open "Under the explicit arithmetic-data hypotheses below", and §§3.30–3.31 call their tables explicit hypotheses "as in §3.26". Here §3.58 consumes §§3.27 and 4.23 for an unconditional headline, §3.85 calls the C₀(5) list an unconditional target, and §3.84 is stated under rank J(C₁(3₂))(ℚ) ≤ 1 and rank E11(ℚ) = 0. So "the reductions above do not assume" a rank datum is true of §§3.57 and 3.77 only. The opening clause, kept from main inside the same sentence, is also off: §§3.27–3.28 state Mordell–Weil data (J(ℚ) ≅ ℤ; torsion and a point of infinite order), and the complete lists on C₀(5) and C₁(3₂) are §§4.23–4.24.

The smallest change: "EffectiveDiophantineMethods §§3.30–3.31 state the X₁(16) and X₁(18) lists under a rank datum rank J(ℚ) ≤ 0 with supplied descent tables; §§3.57 and 3.77 are stated without such a premise and take the lists through the two gaps below", with the first clause pointing to §3.26 and §§4.23–4.24 for the lists. Alternatively the two gaps could be closed on §§3.30–3.31 in the way §3.85 treats the C₀(5) list; either is consistent, the present sentence is not.

## C02 — Layer 3's Dependencies paragraph does not name EisensteinIdealAndRationalTorsion, which §3.77 now needs

A reader looking up what Layer 3 takes from outside does not find the one supplier this change adds. The paragraph (line 5038) names AlgebraicCurves, ConformalMapping and EffectiveDiophantineMethods; the *Needs:* line of §3.77 (line 4810) now cites EisensteinIdealAndRationalTorsion §§8.1, 8.6. Add "EisensteinIdealAndRationalTorsion §§8.1, 8.6 for the rational points of X₁(13)" to the paragraph.

## C03 — The description's list of new dependencies omits ArithmeticDynamics on EisensteinIdealAndRationalTorsion

A reader of the description cannot tell that this roadmap gains a supplier it did not cite before: the README at `7d85c93` never mentions EisensteinIdealAndRationalTorsion, and this head cites its §§8.1 and 8.6 in §3.77 and in a new supplier contract. The paragraph "New dependencies between roadmaps introduced by the additions" names on the consumer side only "AnticyclotomicLocalUnits on AbelianVarietiesOverFiniteFields §4.6". Add "ArithmeticDynamics on EisensteinIdealAndRationalTorsion §§8.1, 8.6 (closing `gap:x1-13-rational-points`)". The sentence that follows still holds for it: EisensteinIdealAndRationalTorsion mentions neither §3.77 nor ArithmeticDynamics.

## C04 — Untouched text: the *Needs:* lines of §2.80 and §2.86 (README lines 3042 and 3130) cite PDE by a heading that PDE does not have

A reader following "PDE §lane-c-maximum-principles-and-potential-theory" finds nothing: the PDE README, on main and at this head, has no "lane" heading, and the subject stands there as "Layer 3: maximum principles and potential theory". This pull request did not write these lines and its repair leaves them alone; in a separate change, cite "PDE Layer 3" (with the section used, for instance §3.2 for the maximum principles).

## Previous findings

- none: the previous review of this folder listed no findings. Its three small corrections are repeated above as C01–C03 because neither the folder nor the description has changed since the head it read.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.77(1), the conic parametrisation in the changed paragraph (line 4808) | general µ; µ = 0, ±1 | ρ² − σ² = ((µ²+1)² − 4µ²)/(µ²−1)² = 1; 1/4 − ρ² = −(3µ⁴+10µ²+3)/(4(µ²−1)²); µ = 0 gives σ = 0, µ = ±1 poles | Holds; exclusions needed | none |
| §3.77(2), periods 1 and 3 give X₁(18) | expansion in τ; τ = 0, −1 | τ²(τ+1)² + (τ⁶+2τ⁵+4τ⁴+8τ³+9τ²+4τ+1) = τ⁶+2τ⁵+5τ⁴+10τ³+10τ²+4τ+1; value 1 at τ = 0, −1 | Holds | none |
| §3.77(2), periods 2 and 3 give X₁(13) | expansion in τ; τ = 0, −1 | −3τ²(τ+1)² + (τ⁶+…+1) = τ⁶+2τ⁵+τ⁴+2τ³+6τ²+4τ+1; value 1 at τ = 0, −1 | Holds; only excluded τ occur | none |
| New contract: y = 2y′ + h, h = x³+x²+1, carries the §8.1 model to C′ (line 10347) | polynomial identity | (2y′+h)² = 4(y′²+hy′) + h² = 4(x²+x) + h²; h² + 4x² + 4x = x⁶+2x⁵+x⁴+2x³+6x²+4x+1 | Holds | none |
| New contract: images of the six cusps | (0,0), (0,−1), (−1,0), (−1,−1), U, V | h(0) = h(−1) = 1, so images (0,1), (0,−1), (−1,1), (−1,−1); U (y′ ∼ 1/x): y/x³ → 1; V (y′ ∼ −x³): y/x³ → −1 | Six distinct rational points, as stated | none |
| EisensteinIdealAndRationalTorsion §8.6 as consumed | §8.6 statement and *Needs:* | "X₁(13)(ℚ) consists of its six rational cusps", from rank zero by π-descent and B(ℚ) = T₁₉; no rank or table premise | Unconditional; matches the contract | none |
| EisensteinIdealAndRationalTorsion §8.1 as consumed | model and cusp list | y² + (x³+x²+1)y = x²+x; cusps A, A′, B₀, B₀′, U, V with the coordinates the contract quotes | Matches | none |
| Reworded gap-contract sentence (line 10339) | EffectiveDiophantineMethods §§3.26–3.31, 4.23; README §§3.57, 3.58, 3.84, 3.85 | all of §§3.26–3.28, 4.23, 3.30–3.31 open "under explicit arithmetic-data hypotheses"; §3.27 gives J(ℚ) ≅ ℤ, not a point list | Misdescribes the contrast | C01 |
| gap:x1-16 and gap:x1-18 models against §§3.30–3.31 | u = ±1, 2; x = 0, −1 | f(±1) = 4, f(2) = 10; g(0) = g(−1) = 1, g monic; same six-point lists on both sides | Same curves and lists; kept as gaps, as the description explains | none |
| Locator of §3.77 (line 4812) | poonen95 (arXiv v1) | Theorem 2 on printed p. 5 (poonen95 line 186); both six-point lists in its proof on printed p. 6 (lines 204–226) | Correct | none |
| Layer 3 Dependencies (line 5038) | roadmaps named against the *Needs:* line of §3.77 | paragraph: AlgebraicCurves, ConformalMapping, EffectiveDiophantineMethods; §3.77 also needs EisensteinIdealAndRationalTorsion | Missing supplier | C02 |
| PDE citation at lines 3042, 3130 | PDE README on main and at this head | no "lane" heading; "Layer 3: maximum principles and potential theory" | Stale pointer, untouched text | C04 |

- Source locators checked against the text: 2 (poonen95, Theorem 2, printed p. 5; proof of Theorem 2, printed p. 6; arXiv v1, read from the arXiv copy).
- Roadmap sections opened: EisensteinIdealAndRationalTorsion §§8.1, 8.6 (identical on main and at this head); EffectiveDiophantineMethods §§3.26–3.31, 4.23 at this head; this README §§3.57, 3.58, 3.77, 3.84, 3.85, Layer 3 Dependencies and the two supplier contracts the diff touches.
- Cross-roadmap citations resolved: 2 added (EisensteinIdealAndRationalTorsion §8.1, §8.6, on main and earlier in the merge order); 1 gap token removed (`gap:x1-13-rational-points` occurs in no README at this head); of the six unresolved-citation leads, four are names the AlgebraicModuliForArithmeticGeometry README defines, one is a book citation (Forster), one is C04.
- Automatic checks: all pass at this head.
- Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticDynamics/Suggested.lean` exits 0 with eleven warnings, all `declaration uses sorry`. The file is unchanged since `7d85c93`, so no signature, padding or headline question is new.
- Record check: no layer, item or heading of the README at `7d85c93` is removed or retitled; one supplier-contract heading is added and the `gap:x1-13-rational-points` contract paragraph is replaced by the EisensteinIdealAndRationalTorsion contract. The other open pull requests that touch this pull request's files conflict in other folders, not in this one.

Overlap check: read EffectiveDiophantineMethods, TropicalAndBerkovichArithmetic, ArakelovGeometryAndAbelianHeightsPartII, and for the changed objects EisensteinIdealAndRationalTorsion and AdelicImagesAndModularCurves. X₁(13)(ℚ): owner EisensteinIdealAndRationalTorsion §8.6, cited here (AdelicImagesAndModularCurves consumes it too). The X₁(16) and X₁(18) point lists: owner EffectiveDiophantineMethods §§3.30–3.31, requested here through two declared gaps. Nothing has two owners.

Source independence: changed passages only; 5 changed passages compared with 1 source (poonen95, Theorem 2 and its proof, pp. 5–6) and with the two supplier sections, none shared beyond the formulas and point lists the mathematics forces; contents not compared, since the diff adds, removes or reorders no layer; locator shares not recounted (the previous report has demarco-krieger-ye-2020 largest, 96 of 799).

Research link: Layer 3's period and cycle exclusions for z² + c are Poonen's classification (1995/1998), Morton's 4-cycle theorem (1998) and Flynn–Poonen–Schaefer's 5-cycle theorem (1997); later layers state adelic equidistribution and DeMarco–Krieger–Ye uniform bounds (2020). Rests on the README Summary and poonen95 §§1–2.

## Not verifiable

- The identification in EisensteinIdealAndRationalTorsion §8.1 of its model with X₁(13), and that roadmap's sources (Mazur–Tate 1973, Sutherland's models, Bruin–Derickx–Stoll 2021), were not checked against those texts; the section is on main and is cited here as a roadmap section. Poonen's own identification (his reference [2]) agrees with the same model after the substitution in the source issue below.
- Seeded sample: none of the fifteen targets lies in, or is affected by, the 14 changed lines, so none was reopened.
- The settled locator-only sources stay outside text certification: poonen-corrected-descent-certificates, forster-riemann-surfaces, Zieve1996, stoll-1992-quadratic-iterates, silverman-moduli-book-2012, tate-1983.

## Source issues

- **Misprint** in poonen95 at proof of Theorem 2, printed p. 6 (arXiv v1): the source says setting x₃ = 1 in the quartic model of X₁(13) gives a quadratic in x₁ with the printed sextic as discriminant; it should be x₂ = 1, x₃ = −x (x₃ = 1 gives x₂⁶ − 4x₂⁵ + 6x₂⁴ − 2x₂³ + x₂² − 2x₂ + 1); affects nothing.

## For the human reviewers

- none
