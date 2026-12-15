# Review of EffectiveClassNumbers (pull request #4629 at 161049f)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `279a23c`, whose subject is the pull request's title and description. The folder is byte-identical to the head the previous review accepted, and against `main` it still differs by one citation: the tail bound of §2.6 cites EllipticCurves §3.4 for Hasse's bound. The title and the description agree with this head except for one general sentence, which two citations of the newform F_E in this README contradict. Accepted: no finding, one small correction (on the description), two format notes, and nothing for a human to decide.

## C01 — The description says that every citation naming a single section's object now names that section, and lists no exception for this roadmap, but two of its citations of the newform F_E still cite the whole layer R29.3

A reader of the description expects this README to cite F_E by the section that defines it, and it does not. The description's opening paragraph reads "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise", and it has no entry for EffectiveClassNumbers. At this head the supplier contract for EllipticCurveModularity (line 1173) reads "the normalized rational newform F_E of weight two attached to E (R29.3)", and the standing assumptions of Layer 3 (line 649) attach the newform to the curve "by EllipticCurveModularity R29.3". This pull request divides R29.3 into five sections, and F_E is the object of one, `### R29.3.5 The newform of an elliptic curve` (EllipticCurveModularity README, line 596). The layer citations still resolve, so no statement is affected.

Either change would make the text true. In the README, cite R29.3.5 in those two places. Or add an entry to the description, for example: "EffectiveClassNumbers: no layer is divided. The tail bound of §2.6 cites EllipticCurves §3.4 for Hasse's bound, in place of Layer 3. Its citations of EllipticCurveModularity R29.3 for the newform F_E of §R29.3.5, in Layer 3's standing assumptions and in the supplier contract, stay layer citations."

## N01 — The tail bound's coefficient hypothesis is already a supplier milestone, which the sentence the pull request changes could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound (line 504) is, over ℚ, the bound that EllipticCurveModularity R29.6 proves under "Elliptic coefficient summability", from Hasse's bound and the bad-prime coefficients. Citing it beside "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider rather than a sketch.

## N02 — The supplier contract for EllipticCurves does not list the Hasse bound that §2.6 cites

The contract is headed "Layers 1, 4, 5 and 6" (line 1125) and describes those four; the tail bound of §2.6 cites §3.4, and the Dependencies of Layer 2 name "Layers 1 and 3–6". The README on `main` has the same omission with "Layer 3". One clause in the contract ("§3.4: the Hasse bound `a_p² ≤ 4p`, used in §2.6") would close it.

## Previous findings

The previous report (at `279a23c`) had no finding and no small correction, so there is no R-numbered point to account for. Its two format notes:

- N01 — not repaired: lines 649 and 1173 still read "EllipticCurveModularity R29.3" and "(R29.3)" for F_E. Read against the description, as this round does, it is written again above as C01.
- N02 — not repaired: line 504 still reads "(Hasse, EllipticCurves §3.4), multiplicativity and the Hecke recursion at good primes"; no citation of R29.6. Written again above as N01.

## Verified sound

**What changed.** Since `279a23c` the folder changed by 0 lines. Against `main` the folder differs in one line of `README.md` (the §2.6 tail-bound citation, "EllipticCurves Layer 3" → "EllipticCurves §3.4"); no heading, layer or Lean declaration is removed, added or restated, and all six layers of the README at the merge base `72435ad` stand.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6, tail bound | EllipticCurves §3.4 | yes, at this head: `#### 3.4 The Hasse bound` (README line 949) | yes: `#E(𝔽_q)` within `2√q` of `q + 1`, as the integer inequality `a_q² ≤ 4q` | realised at the pin by `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (Tau Ceti, `AlgebraicGeometry/EllipticCurve/HasseBound.lean`) |

**Adversarial table.** The diff since `279a23c` changes no statement; the rows are for the statement the pull request's one changed sentence belongs to and for the remarks.

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| §2.6 tail bound, input a_p² ≤ 4p (EllipticCurves §3.4) | E₃₇: y² + y = x³ − x, point counts at p = 2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 41, 43, 97, 101 | a_p = −2, −3, −2, −1, −5, −2, 0, 0, 2, 6, −4, −9, 2, 4, 3; a_p² ≤ 4p in all (sharpest: 4 ≤ 8, 9 ≤ 12) | holds; none |
| §2.6 tail bound, input τ(n) ≤ 2√n | n ≤ 5000 | max of τ(n)/(2√n) is 0.866, at n = 12 | holds; none |
| §2.6 tail bound, the geometric majorant | N = 5077, r = 3, B = 50, α = 2π/√N | middle sum Σ_(n>50) = 0.00751; closed bound 4·r!·e^(−α(B+1))/((α(B+1))^r(1−e^(−α))) = 0.0348 | holds; none |
| C01: F_E citations, lines 649 and 1173 | EllipticCurveModularity at this head | R29.3 has five sections, R29.3.1–R29.3.5; F_E is R29.3.5 (line 596) | citations valid; the description's sentence is not |
| N02: EllipticCurves contract, line 1125 | sections of this README citing EllipticCurves | Layers 1, 4, 5, 6 in the contract; §3.4 at line 504; "Layers 1 and 3–6" at line 643 | contract incomplete, no statement affected |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `279a23c`.

- **The pull request's text against the head:** title: this folder has no layer divided and the title does not claim one. "against `main` it changes 88 READMEs": 88 `README.md` files in the diff against the merge base, agrees. "EllipticCurves: 3 → 6": six sections 3.1–3.6 at this head, §3.4 among them. "EllipticCurveModularity: R29.1 → 4, R29.3 → 5": four and five section headings at this head. The description has no entry for this folder; its one change is of the kind the general sentence describes; no section, headline or declaration removed, no supplier added or dropped. The one contradiction is C01. The shared-folders block (generated) names #5417 for this folder; the two heads merge cleanly.
- **Source locators:** none re-read: no passage changed since `279a23c`, no seeded target lies in a changed passage, and the README flags no locator as unverified.
- **Library:** 1 declaration opened at the pin: `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card` (Tau Ceti `AlgebraicGeometry/EllipticCurve/HasseBound.lean`), `W.frobeniusTrace ^ 2 ≤ 4 * Nat.card F`.
- **Cross-roadmap citations:** 3 resolved at this head (EllipticCurves §3.4; EllipticCurveModularity R29.3 with R29.3.5; R29.6 "Elliptic coefficient summability").
- **Automatic checks:** all pass on the folder; the rerun shows only the one set aside below. Dependency check: `depcheck: 33 roadmaps, 133 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 declarations, no lost binder) stands.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. #5417 also changes this folder and merges cleanly with this head.

Source independence: 0 passages compared (changed passages only): no passage changed since the previous review, and the one sentence changed against `main` alters a cross-roadmap citation, not a source's wording. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

## Not verifiable

- The description's counts for the whole pull request ("Forty-eight layers", the `check_sections.py` figures) concern the other folders of the pull request; not recomputed here.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

Automatic checks set aside as false positives: run without the list of the pull request's own folders, the rule that a pull request changes nothing outside the roadmap folder flags the other roadmap folders this pull request changes; each is a roadmap folder of the pull request's own with a review of its own, not a stray change made for this roadmap.

## Source issues

- none

## For the human reviewers

- none
