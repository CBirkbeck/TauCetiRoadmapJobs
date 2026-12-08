# Review of ArithmeticDynamics (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `7d85c93`. It checked the new X₁(13) citation (EisensteinIdealAndRationalTorsion §§8.1 and 8.6 resolved on main, with the substitution and the six cusp images computed), the reworded EffectiveDiophantineMethods gap contract against that roadmap's §§3.26–3.31 at this head, Poonen's locator, the automatic text and form checks, the dependency check and the elaboration. Accepted: no findings, three small corrections and no format notes, none blocking; the corrections are that the reworded contract sentence misdescribes what separates §§3.30–3.31 from the supplier sections this README already relies on, that Layer 3's Dependencies paragraph does not name the new supplier, and that the description leaves that edge out. Nothing is left for a human to decide.

## C01 — The reworded opening of the EffectiveDiophantineMethods gap contract gives a reason for keeping the X₁(16) and X₁(18) gaps that neither the supplier nor this README supports

A reader is told that the X₁(16) and X₁(18) lists stay gaps because EffectiveDiophantineMethods §§3.30–3.31 rest on supplied descent tables, although this README already feeds an equally conditioned list into an unconditional headline. The sentence (line 10339) says §§3.30–3.31 state the lists "only under a rank datum rank J(ℚ) ≤ 0 with supplied descent tables, which the quadratic cycle and type reductions above do not assume". At this head, EffectiveDiophantineMethods §§3.26–3.27 are also stated "under the explicit arithmetic-data hypotheses below" (§3.27's rank bound is the x − T descent of §3.23 on supplied class-group, unit and local-image data), and §3.30 calls its tables explicit hypotheses "as in §3.26". Here, §3.58 (`noRationalFiveCycle`, line 4471) consumes §§3.27 and 4.23, and §3.85 (line 4944) calls the C₀(5) list unconditional. The reductions also do assume rank data: §3.84 (line 4928) assumes rank J(C₁(3₂))(ℚ) ≤ 1 and rank E11(ℚ) = 0, and §3.72 assumes Stoll's. The clause kept from main is wrong too: §§3.27–3.28 state Mordell–Weil data, and the C₀(5) and C₁(3₂) lists are §§4.23–4.24.

The smallest change: "EffectiveDiophantineMethods §§3.30–3.31 state the X₁(16) and X₁(18) lists under a rank datum rank J(ℚ) ≤ 0 with supplied descent tables; §§3.57 and 3.77 are stated without such a premise and take the lists through the two gaps below." Alternatively, the author could treat §§3.30–3.31 as §3.85 treats the C₀(5) list and close these two gaps, as `gap:x1-13-rational-points` was closed. Either choice is consistent; the present sentence is not.

## C02 — Layer 3's Dependencies paragraph does not name EisensteinIdealAndRationalTorsion, which §3.77 now needs

A reader looking for what Layer 3 needs from outside will not find this roadmap's only new supplier. The paragraph (line 5038) names AlgebraicCurves, ConformalMapping and EffectiveDiophantineMethods. §3.77's *Needs:* line (line 4810) now cites EisensteinIdealAndRationalTorsion §§8.1, 8.6. Add "EisensteinIdealAndRationalTorsion §§8.1, 8.6 for the rational points of X₁(13)" to that paragraph.

## C03 — The description's list of new dependencies omits ArithmeticDynamics on EisensteinIdealAndRationalTorsion

A reader of the description cannot tell that this roadmap gains a supplier it never cited before. The README at `7d85c93` has no occurrence of EisensteinIdealAndRationalTorsion, while this head cites §§8.1 and 8.6 in §3.77 and in a new supplier contract. The paragraph "New dependencies between roadmaps introduced by the additions" names, on the consumer side, only "AnticyclotomicLocalUnits on AbelianVarietiesOverFiniteFields §4.6". Add "ArithmeticDynamics on EisensteinIdealAndRationalTorsion §§8.1, 8.6 (closing `gap:x1-13-rational-points`)". The paragraph's following sentence still holds for it, since EisensteinIdealAndRationalTorsion cites neither §3.77 nor ArithmeticDynamics.

## Previous findings

- none: the previous review of this folder listed no findings.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §3.77(2), periods 2 and 3 reduce to X₁(13) (line 4808) | τ = 1,…,11; τ = 0, −1 | (−3/4 − c₃(τ))·4τ²(τ+1)² equals x⁶+2x⁵+x⁴+2x³+6x²+4x+1 at all eleven τ; τ = 0, −1 give y² = 1 | Holds; only excluded τ survive | none |
| §3.77(2), periods 1 and 3 reduce to X₁(18) (same sentence) | τ = 1,…,11; τ = 0, −1 | (1/4 − c₃(τ))·4τ²(τ+1)² equals x⁶+2x⁵+5x⁴+10x³+10x²+4x+1 at all eleven; g(0) = g(−1) = 1 | Holds | none |
| §3.77(1), the statement the changed proof text sits in | µ = 2; µ ∈ {−1, 0, 1} | ρ = −5/3, σ = 4/3: 1/4 − ρ² = −3/4 − σ² = −91/36 = −(3µ⁴+10µ²+3)/(4(µ²−1)²); µ = ±1 poles, µ = 0 gives σ = 0 | Holds; exclusions needed | none |
| New EI contract: y = 2y′ + x³ + x² + 1 carries §8.1's model to C′ (line 10347) | 13 × 13 integer grid in (x, y′) | (2y′+h)² − C′(x) = 4(y′² + hy′ − x² − x) at all 169 points; degrees 6 and 2, so a polynomial identity | Holds | none |
| New EI contract: images of the six cusps | (0,0), (0,−1), (−1,0), (−1,−1); U, V | ↦ (0,1), (0,−1), (−1,1), (−1,−1); U (y′x → 1) gives y/x³ → 1, V (y′ ∼ −x³) gives y/x³ → −1 | Six distinct rational points, as stated | none |
| EI §8.6 as consumed: X₁(13)(ℚ) is the six rational cusps | §8.6 text and its Needs §§8.1–8.5 | rank B = 0 proved by π-descent; h(ℚ(ζ₁₃)) = 1 proved in §8.5; no rank or table premise | Unconditional; matches the contract | none |
| Reworded EDM gap-contract sentence (line 10339) | EDM §§3.26–3.31, 4.23–4.24; README §§3.58, 3.84, 3.85 | §§3.26, 3.27, 4.23 and 3.30–3.31 all "under explicit arithmetic-data hypotheses"; §3.27 gives J(ℚ) ≅ ℤ, no point list | Misdescribes supplier and own reductions | C01 |
| EDM §3.30 model equals the gap:x1-16 model | u = 0, ±1, 2 | u(u²+1)(1+2u−u²) = −u⁵+2u⁴+2u²+u; f(0) = 0, f(±1) = 4, f(2) = 10 (non-square) | Same curve, same six points | none |
| EDM §3.31 model and list equal gap:x1-18 | x = 0, −1; leading coefficient | g(0) = g(−1) = 1, g monic; list {∞±, (0,±1), (−1,±1)} on both sides | Same; kept as a gap by choice | none |
| Locator of §3.77 (line 4812) | poonen95 (arXiv v1), Theorem 2 and its proof | Theorem 2(2) on printed p. 5 (§2); X₁(18) and X₁(13) six-point lists on printed p. 6 | Correct | none |
| Layer 3 Dependencies (line 5038) | external roadmaps in Layer 3 *Needs:* lines | EDM 19, AlgebraicCurves 15, ConformalMapping 3, SchemeAndStackFoundations 1, EI 1; paragraph names the first three | EI missing | C02 |

- Source locators checked against the text: 2 (poonen95, Theorem 2, printed p. 5, and proof of Theorem 2, printed p. 6, arXiv v1; page 6 also read as an image), plus the paper's entry in the author's errata list.
- Roadmap sections opened: EisensteinIdealAndRationalTorsion §§8.1, 8.3–8.6 on main (unchanged since `7d85c93`); EffectiveDiophantineMethods §§3.26–3.31, 4.23–4.24 at this head; AdelicImagesAndModularCurves §6.4 on main; this README §§3.57, 3.58, 3.72, 3.77, 3.84, 3.85, Layer 3 Dependencies and its EffectiveDiophantineMethods and EisensteinIdealAndRationalTorsion contracts.
- Cross-roadmap citations resolved: 2 added (EisensteinIdealAndRationalTorsion §8.1, §8.6, both on main, earlier in the merge order); 1 removed (`gap:x1-13-rational-points`, now absent from the folder); EffectiveDiophantineMethods §§3.30–3.31 exist at this head.
- Gate at this head: every check passes except outside-folder (set aside below); the diff outside the pull request's own folders is empty.
- Dependency check: `depcheck: 48 roadmaps, 191 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ArithmeticDynamics/Suggested.lean` exits 0 with eleven warnings, all `declaration uses sorry` (lines 68, 72, 76, 85, 100, 132, 143, 151, 159, 168, 177). The file is unchanged since `7d85c93`, so no signature, padding or headline question is new.
- Record check: no layer, item or heading id of the README at `7d85c93` is removed or retitled; the only removed paragraph is the `gap:x1-13-rational-points` contract, replaced by the EisensteinIdealAndRationalTorsion contract. The open pull requests that also carry this folder change other lines and do not conflict here.

Overlap check: read EffectiveDiophantineMethods, TropicalAndBerkovichArithmetic, ArakelovGeometryAndAbelianHeightsPartII, plus EisensteinIdealAndRationalTorsion and AdelicImagesAndModularCurves for the changed objects. X₁(13)(ℚ) is owned by EisensteinIdealAndRationalTorsion §8.6, which is cited here, and AdelicImagesAndModularCurves consumes it from there as well. The X₁(16) and X₁(18) lists are owned by EffectiveDiophantineMethods §§3.30–3.31, which this README requests through two declared gaps. Nothing has two owners.

Source independence: changed passages only. Five changed passages were compared with one source (poonen95, proof of Theorem 2, p. 6) and with the two supplier sections; nothing is shared beyond formulas and point lists the mathematics forces. The largest share of locators is demarco-krieger-ye-2020, 96 of 799 bracketed locator links. Contents were not compared, since no layer was added, removed or reordered.

Research link: Layer 3's cycle exclusions are Morton's and Flynn–Poonen–Schaefer's theorems (1997–1998), which Poonen's refined classification conjecture (1998) builds on. The later layers state small-point equidistribution, Stoll's arboreal theorem (1992), Ghioca–Tucker–Zieve orbit intersections and DeMarco–Krieger–Ye uniform torsion (2020). This rests on the README Summary and on poonen95 §1.

## Not verifiable

- The identification in EisensteinIdealAndRationalTorsion §8.1 of its model with X₁(13), and that roadmap's sources (Mazur–Tate 1973, Sutherland's models, Bruin–Derickx–Stoll 2021), were not checked against those texts. The section is on main and is cited here as a roadmap section.
- Seeded sample: none of the fifteen targets lies in, or is affected by, the 14 changed lines, so none was reopened; they rest on the earlier reports.
- The settled locator-only sources remain outside text certification: poonen-corrected-descent-certificates, forster-riemann-surfaces, Zieve1996, stoll-1992-quadratic-iterates, silverman-moduli-book-2012, tate-1983.

Automatic checks set aside as false positives: the check that a pull request changes no file outside its roadmap folder, run here without the list of folders this pull request owns, flagged 44 files. All of them lie in the other roadmap folders this pull request revises, and the diff outside those folders is empty.

## Source issues

- **Misprint** in poonen95 at proof of Theorem 2, printed p. 6 (arXiv v1): the source says setting x₃ = 1 in its quartic model of X₁(13) gives a quadratic in x₁ whose discriminant is the sextic of C′; it should be setting x₂ = 1 and x₃ = −x, which gives C′, whereas x₃ = 1 gives x₂⁶ − 4x₂⁵ + 6x₂⁴ − 2x₂³ + x₂² − 2x₂ + 1; affects nothing.
- **Misprint** in poonen95 at proof of Theorem 2, printed p. 6 (arXiv v1): the source has a stray article in the phrase introducing the dehomogenization; it should read "if we dehomogenize"; affects nothing.

## For the human reviewers

- none
