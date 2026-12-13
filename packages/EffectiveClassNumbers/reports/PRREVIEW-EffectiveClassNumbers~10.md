# Review of EffectiveClassNumbers (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `66d1f26`. The one changed sentence, in the tail bound of §2.6, cites Hasse's bound as EllipticCurves §3.4 instead of EllipticCurves Layer 3; §3.4 exists at this head (this pull request creates it) and states the bound in a form that covers the use. The tail bound was recomputed, the folder is unchanged since the head the previous review read, and the build, the dependency check and the pull request's text agree with the head. Accepted: no finding, no small correction, two format notes on citation precision (carried over, unchanged), and nothing for a human to decide.

## N01 — Two citations of the newform F_E still cite all of EllipticCurveModularity R29.3, which this pull request divides so that F_E is defined in R29.3.5

The standing assumptions of Layer 3 (line 649) and the EllipticCurveModularity supplier contract (line 1173) cite "R29.3" for F_E. At this head F_E is defined in R29.3.5, "The newform of an elliptic curve". The layer citation still resolves, but the description says that citations naming a single section's object "now name that section". You could cite R29.3.5 in both places, or leave them and narrow that sentence of the description.

## N02 — The tail bound's coefficient hypothesis is already a supplier milestone, which the changed sentence could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound (line 504) is, over ℚ, the bound |b_𝔞| ≤ d_K(𝔞)√(N𝔞) that EllipticCurveModularity R29.6 proves under "Elliptic coefficient summability", from Hasse's bound and the bad-prime coefficients. Citing it beside "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider rather than a sketch.

## Verified sound

**Previous findings.** The previous report on this folder (at 233ef48) had no finding and no small correction; its two format notes are N01 and N02 above, in text this head leaves as it was (the folder is byte-identical between 233ef48 and this head; the two commits since change AdicCoefficientsAndComparisons and EllipticCurveModularityTotallyReal only).

**Supplier citations of the changed section.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6, tail bound (line 504) | EllipticCurves §3.4, the Hasse bound | yes, at this head: `#### 3.4 The Hasse bound` (EllipticCurves README line 949); on main Layer 3 has no numbered sections | yes: a_q² ≤ 4q for E over 𝔽_q, hence \|a_p\| ≤ 2√p at a good prime; Tau Ceti `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` named there | the id and the citation arrive in the same pull request |
| §2.6, central-derivative series (line 502, untouched) | EllipticCurveModularity R29.6, Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E | yes, on main and at this head: `## Layer R29.6: The converse, modularity, and analytic continuation`, subsection «Continuation and the functional equation» (EllipticCurveModularity README line 1325 at this head) | yes: for E over ℚ an entire continuation of the completed function and a sign w_E ∈ {1, −1} with Λ(E,s) = w_E Λ(E,2 − s) for all s, through the Mellin transform and Fricke equation of the selected newform F_E | the layer id is unchanged by this pull request; inside that subsection it changes one internal citation (R29.3 to §R29.3.5), no statement |
| §2.6, central-derivative series (line 502, untouched) | EllipticCurveModularity R29.4, the coefficients | yes, on main and at this head: `## Layer R29.4: Tate modules, exact conductor and every Euler factor`, subsection «The bad factors and all Dirichlet coefficients» (line 770 at this head) | yes: A_ℓ(F) = a_ℓ(E) at every prime, with ±1 at multiplicative and 0 at additive primes, so the a_n of the series are the coefficients of F_E; this also gives the \|a_p\| ≤ 1 at bad primes used by the tail bound | this pull request changes no line of that subsection |

**The pull request's text against the head.** The description's sentence "Citations elsewhere that name a single section's title or object now name that section" covers the changed citation; "EllipticCurves: 3 → 6" agrees with §3.4 existing; "against `main` it changes 87 READMEs" agrees with 86 other folders plus this one. For this folder the change removes no section, headline or declaration and adds or drops no supplier (EllipticCurves was one already). The one loose end is N01.

**Adversarial table.**

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| §2.6 tail bound, closed form (changed line) | N = 5077, α = 0.0881813: (r, B) = (1, 400), (3, 600) | 5.891·10⁻¹⁶; 1.840·10⁻²⁶ | finite, small; none |
| §2.6 tail bound, first form ≤ closed form | N = 5077: (r, B) = (0, 0), (1, 50), (2, 10) | 23.588 ≤ 43.391; 0.03311 ≤ 0.11739; 7.802 ≤ 38.187 | holds; none |
| τ(n) ≤ 2√n (second inequality) | every n ≤ 3000 | max of τ(n)/(2√n) is 0.8660, at n = 12 (6 ≤ 6.928) | holds; none |
| EllipticCurves §3.4, a_p² ≤ 4p (cited) | y² + y = x³ − 7x + 6, p = 2, 3, 5, 7, 11, 13, 101 by point count | a_p = −2, −3, −4, −4, −6, −4, 4; squares 4, 9, 16, 16, 36, 16, 16 against 8, 12, 20, 28, 44, 52, 404 | holds; none |
| §2.5 kernel bound G₁(x) ≤ e^(−x)/x (cited) | x = 0.5, 1, 2 | 0.5598 ≤ 1.2131; 0.2194 ≤ 0.3679; 0.0489 ≤ 0.0677 | holds; none |
| §2.6 Check against BGZ85 Table 2 | α = 2π/√5077 | G₁(α) = 1.93741992, G₁(2α) = 1.32687953 | agrees to 8 places; none |
| N01: F_E citations, lines 649 and 1173 | EllipticCurveModularity at this head | `### R29.3.5 The newform of an elliptic curve` at line 591; "the selected attached newform of §R29.3.5" at lines 917, 1327 | valid; precision note |
| N02: coefficient hypothesis | EllipticCurveModularity R29.6, "Elliptic coefficient summability" | states \|b_(𝔭^m)\| ≤ (m+1)q^(m/2), bad primes ±1 or 0, hence \|b_𝔞\| ≤ d_K(𝔞)√(N𝔞) | matches at K = ℚ; citation note |

- **Source locators:** 1 checked against the text: BGZ85 p. 479, the remark after formula (14) that the tail is estimated with (12), the bound on G₃ and |a_n| ≤ d(n)√n (BGZ85 lines 279–281; printed page from the running head at line 251). The sampled targets other than §§2.5–2.6 lie in text the change neither touches nor affects and were not re-read; the README flags no locator as unverified.
- **Library:** `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` opened at the pin (Tau Ceti `AlgebraicGeometry/EllipticCurve/HasseBound.lean`): `W.frobeniusTrace ^ 2 ≤ 4 * Nat.card F` for a Weierstrass curve over a finite field, stated without ellipticity.
- **Cross-roadmap citations:** 4 resolved at this head (EllipticCurves §3.4; EllipticCurveModularity R29.3 with R29.3.5; R29.4; R29.6).
- **Record:** against `66d1f26` the head keeps all six layers and all 90 headings, and leaves `Suggested.lean` unchanged.
- **Automatic checks:** all pass except the one set aside below. Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`, no UPWARD or CYCLE line. Outside `TauCetiRoadmap/` the pull request changes nothing.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 declarations, no lost binder) stands; the downstream-use check belongs to full reviews and was not run.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. #5417 also changes this folder and merges cleanly with this head; the description's shared-folders block names it.

Source independence: 1 passage compared (changed passages only) with 1 source (BGZ85 p. 479); nothing shared beyond the formulas. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

## Not verifiable

- EllipticCurves §3.4 cites Silverman, AEC V.1.1, which is not among the texts held for this roadmap; the bound was checked against the pinned Tau Ceti declaration and by point counts instead.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside the roadmap folder flags the 86 other roadmap folders this pull request changes; each is a roadmap folder of the pull request's own with a review of its own, not a stray change made for this roadmap.

## Source issues

- none

## For the human reviewers

- none
