# Review of EffectiveClassNumbers (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence, in the tail bound of §2.6, now cites Hasse's bound as EllipticCurves §3.4 instead of EllipticCurves Layer 3. This pull request creates §3.4, and it states the bound in a form that covers the use; the tail bound, the BGZ85 locators of §§2.5–2.6, the build, the dependency check and the pull request's text all agree with the head. Accepted: no finding, no small correction, two format notes on citation precision, and nothing for a human to decide.

## N01 — Two citations of the newform F_E of an elliptic curve still cite all of EllipticCurveModularity R29.3, which this pull request divides so that F_E is defined in R29.3.5

The standing assumptions of Layer 3 (line 649) and the EllipticCurveModularity supplier contract (line 1173) cite "R29.3" for F_E. At this head, F_E is defined in R29.3.5, "The newform of an elliptic curve", which needs R29.3.2–R29.3.4. The layer citation still resolves. However, the description says that citations naming a single section's object "now name that section". You could cite R29.3.5 in both places, or keep the layer citation and narrow that sentence of the description.

## N02 — The tail bound's coefficient hypothesis is already a supplier milestone, which the changed sentence could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound (line 504) is EllipticCurveModularity R29.6's rational coefficient bound |a_n(E)| ≤ d(n)√n under "Elliptic coefficient summability". That milestone rests on EllipticCurves §3.4 itself. Citing it next to "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider instead of only a sketch.

## Verified sound

**Previous findings.** The previous report on this roadmap folder had no finding, so there is nothing to account for.

**Supplier citations of the changed section.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6, tail bound (line 504) | EllipticCurves §3.4, the Hasse bound | yes, at this head: `#### 3.4 The Hasse bound` (EllipticCurves README line 949). On main and at 66d1f26, Layer 3 has no numbered sections. | yes: a_q² ≤ 4q for elliptic E over 𝔽_q, applied to the reduction at a good p; Tau Ceti `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (HasseBound.lean) holds even without ellipticity | The id and this citation arrive in the same pull request. EllipticCurves and EllipticCurveModularity use §3.4 for the same bound. |

**The pull request's text against the head.** The changed citation is covered by the description's sentence on citations that name one section's object. The description says that the pull request revises READMEs on main ("against `main` it changes 87 READMEs"). For this folder it removes no section, headline or declaration, and it adds or drops no supplier: EllipticCurves was already one. The merge-order block lists this folder with #5417, as the overlap computation does. The only partial exception is the one recorded in N01.

**Adversarial table.**

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| §2.6 tail bound, closed form (changed line) | N = 5077 (α = 0.088181): r = 1, B = 400; r = 3, B = 600 | 5.89·10⁻¹⁶ (§2.7 needs < 10⁻¹⁵); 1.84·10⁻²⁶ | holds; none |
| §2.6 tail bound, the two forms | N = 5077, r = 0, B = 0; r = 1, B = 50 | closed 43.39 ≥ first form 23.59; closed 0.1174 ≥ first form 0.0331 | holds; none |
| τ(n) ≤ 2√n, used in the second inequality | n = 1, 2, 12 | 1 ≤ 2; 2 ≤ 2.828 (equality at the edge of the bound); 6 ≤ 6.928 | holds; none |
| Coefficient bound \|a_n\| ≤ τ(n)√n (changed sentence) | E₅₀₇₇, BGZ85 Table 2 | a₆ = 6 ≤ 9.80; a₁₀ = 8 ≤ 12.65; a₁₀₀ = 22 ≤ 90; a₂₅₀ = 48 ≤ 126.5 | holds; none |
| EllipticCurves §3.4, a_p² ≤ 4p (cited) | E₅₀₇₇ point counts, p = 2, 3, 5, 7, 11, 13 | a_p = −2, −3, −4, −4, −6, −4 (matching Table 2); 4 ≤ 8, 9 ≤ 12, 16 ≤ 20, 16 ≤ 28, 36 ≤ 44, 16 ≤ 52 | holds; none |
| §3.4 at the edge | y² + y = x³ + x + 1 over 𝔽₂ | 1 point, trace 2, 4 ≤ 8 | holds; none |
| §2.5 kernel bound G_r(x) ≤ e^(−x)/x^r (cited) | (r, x) = (1, 1), (3, 2), (2, 0.5) | 0.2194 ≤ 0.3679; 0.003544 ≤ 0.01692; 0.3583 ≤ 2.426 | holds; none |
| §2.6 Check against BGZ85 Table 2 | α = 2π/√5077 | G₁(α) = 1.93742, G₁(2α) = 1.32688, against Table 2's 1.93741992 and 1.32687953; partial sum 3.8748 − 2.6538 = 1.2211 | holds; none |
| §0.7 `integral_nonaxialCount_le` | forms (1,0,1), (1,1,1), (2,1,3); A = 200, and A = 2 for (2,1,3) | 29517 ≤ 31415.1; 34386 ≤ 36275.3; 11771 ≤ 13099.5; 0 ≤ 0 | holds; none |
| §1.8 `oesterleTechnical` | d = 3, 4; d = 7 | 3 and 4 excluded by discr K < −4; d = 7 gives an empty product, min = 1, log 7 = 1.946 ≤ C·1 | consistent; none |
| §§2.12–2.13 curves | discriminants | Δ(curve5077) = 5077; Δ(curve139) = 37·139⁶; Δ of (0,1,1,−3,1) is 37; 37·139² = 714877 | consistent with §§2.1–2.3; none |
| §§3.6–3.7 `global_7000`, `coprime_55` | d = 907, 3, 20308 = 4·5077 (h = 22) | 6.8101 ≤ 165; 1.0986 ≤ 55; θ = 1/3 gives 3.3063 ≤ 7000·22 | holds; none |
| §§4.6–4.7 `effectiveKappa`, bound | q = 1/2; q = ε = 1, d = 3 | κ = 2^(−302); κ = 1/2, (log 3)⁰ = 1, 1/2 < 1 ≤ h | holds; none |
| §4.8 `effective_cutoff` | H = 3, d = 907 | 907 < exp(9·2^604), and 907 < 2^(9·2^605) | holds; none |
| §5.4 `montgomeryWeinberger` | the sixteen of §5.8 | all are ≤ 907 < 10¹², so none falls in the excluded range | consistent; none |
| §5.8 `classThree_enumeration` | every fundamental D with \|D\| ≤ 20000 | h = 3 (primitive reduced forms) exactly for the sixteen listed; the largest is 907 | holds; none |
| N01: F_E citations, lines 649 and 1173 | EllipticCurveModularity at this head | R29.3.5 defines F_E for every E/ℚ; its *Needs:* line lists R29.3.2–R29.3.4; R29.3 contains it | valid; precision note |
| N02: coefficient hypothesis | EllipticCurveModularity R29.6 | "Elliptic coefficient summability" states \|a_n(E)\| ≤ d(n)√n from EllipticCurves §3.4 | exact match; citation note |

- **Source locators:** BGZ85 §4, formulas (10)–(14), pp. 478–479, and Table 2, p. 480 (BGZ85 lines 216–301): these are the locators of §§2.5–2.6, including "the formula before (10)" and the remark on p. 479 using |a_n| ≤ d(n)√n. The other sampled targets lie in text that the change neither touches nor affects, and were not re-read. The README flags no locator as unverified.
- **Library:** Tau Ceti `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (AlgebraicGeometry/EllipticCurve/HasseBound.lean, stated with `omit [W.IsElliptic]`) and `WeierstrassCurve.frobeniusTrace` (PointCount.lean), opened at the pin.
- **Cross-roadmap citations:** the following were resolved at this head, all in suppliers that this pull request also changes: EllipticCurves §3.4 and Layers 1 and 3–6; EllipticCurveModularity R29.3 (now R29.3.1–R29.3.5), R29.4, R29.5 and R29.6; IntegralLattices B1, B2 and B5, which are now headings with the same ids. This folder and EllipticCurves are identical at 66d1f26 and on main.
- **Record:** against 66d1f26, the head removes or retitles none of the 6 layers, changes no heading and no Lean declaration, and leaves `Suggested.lean` unchanged.
- **Automatic checks:** the worker's checks pass. In my run of the gate, every check passes except the one described at the end of "Not verifiable". The dependency check (the brief's order, `--movable`) prints `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`, with no UPWARD or CYCLE line. Outside the folders the brief names as this pull request's own, the diff is empty.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` prints ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 `#check`s, no dropped binder) and the padding probe stand. The downstream-use check belongs to full reviews and was not run.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI and EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. ImaginaryQuadraticClassNumber hands the Goldfeld-type effective bounds to this roadmap (its README lines 1059 and 1132). AnalyticNumberTheoryPartI owns the c₀ of §0.9. #5417's copy of this README predates the change and leaves line 504 as it is on main; the two pull requests merge cleanly.

Source independence: 1 passage compared (changed passages only) with 1 source (BGZ85 p. 479, on the coefficient bound and the tail); no wording shared beyond the formulas. The arrangement was not compared, since the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for h(K) in Oesterlé's explicit form (Oesterlé 1985, 1988) and the class-number-three enumeration (Montgomery–Weinberger 1974). They rest on Gross–Zagier 1986 and Buhler–Gross–Zagier 1985. This rests on the README's Summary and References.

## Not verifiable

- EllipticCurves §3.4 cites Silverman, AEC V.1.1, which is not in the sources cache. The bound was checked against the pinned Tau Ceti declaration instead.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder (other than a supplier addition) flags the 86 other roadmap folders this pull request changes, but each of them is a roadmap folder the pull request owns and that receives a review of its own, so none is a stray change made on behalf of this roadmap.

## Source issues

- none

## For the human reviewers

- none
