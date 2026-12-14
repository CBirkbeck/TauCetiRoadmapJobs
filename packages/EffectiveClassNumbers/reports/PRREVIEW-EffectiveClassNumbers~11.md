# Review of EffectiveClassNumbers (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the 43 lines changed since `0c812c7`. All of them are in the two generated files `STATUS.md` and `PROGRESS.md`, which arrive with the merge of `main` into the branch and are identical to `main`'s; `README.md` and `Suggested.lean` are byte-identical to the head the previous review read, so against `main` the folder still differs by the one citation in the tail bound of §2.6 (EllipticCurves §3.4 for Hasse's bound). The mathematics the regenerated status text states for §5.1 and Layer 0 was recomputed and agrees with the README. Accepted: no finding, no small correction, two format notes on citation precision (carried over, unchanged), and nothing for a human to decide.

## N01 — Two citations of the newform F_E still cite all of EllipticCurveModularity R29.3, which this pull request divides so that F_E is defined in R29.3.5

The standing assumptions of Layer 3 (line 649) and the EllipticCurveModularity supplier contract (line 1173) cite "R29.3" for F_E. At this head F_E is defined in R29.3.5, "The newform of an elliptic curve". The layer citation still resolves, but the description says that citations naming a single section's object "now name that section". You could cite R29.3.5 in both places, or leave them and narrow that sentence of the description.

## N02 — The tail bound's coefficient hypothesis is already a supplier milestone, which the sentence the pull request changes could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound (line 504) is, over ℚ, the bound |b_𝔞| ≤ d_K(𝔞)√(N𝔞) that EllipticCurveModularity R29.6 proves under "Elliptic coefficient summability", from Hasse's bound and the bad-prime coefficients. Citing it beside "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider rather than a sketch.

## Previous findings

The previous report (at `0c812c7`) had no finding and no small correction, so there is no R-numbered point to account for. Its two format notes:

- N01 — not repaired: lines 649 and 1173 still read "EllipticCurveModularity R29.3" and "(R29.3)" for F_E; `### R29.3.5 The newform of an elliptic curve` is at EllipticCurveModularity README line 594. Written again above as N01.
- N02 — not repaired: line 504 still reads "(Hasse, EllipticCurves §3.4), multiplicativity and the Hecke recursion at good primes"; no citation of R29.6 for the coefficient bound. Written again above as N02.

## Verified sound

**What changed.** `git diff 0c812c7 279a23c` on the folder touches `PROGRESS.md` (7 lines added) and `STATUS.md` (18 lines replaced) only; `git diff origin/main 279a23c` on the folder shows one line, the §2.6 tail-bound citation the previous review passed. The two generated files are therefore `main`'s own text. They state library facts at Tau Ceti `51781f9`, later than the pin `f98bd9c` (the file `NumberTheory/Multiquadratic/Quadratic/OddClassNumber.lean` they link is not at the pin), so no README item owes an *In Tau Ceti:* line for them at this head.

**Supplier citations of the changed sections.** The changed passages are the generated status and progress blocks; they contain no *Needs:* clause and cite no other roadmap. For the README section they describe (§5.1, untouched) the one cross-roadmap citation was resolved again:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.1, reduction to prime discriminants (untouched) | ImaginaryQuadraticClassNumber §1.3, the unweighted reduced-form count | yes, on main and at this head: `### 1.3 Primitive forms and ideal classes` (README line 248) | yes: h(K) = number of primitive reduced forms of discriminant disc K, for every negative order discriminant | used for h(−4) = h(−8) = 1 |

**Adversarial table.** The diff changes no statement; the rows are for the statements the changed status text cites.

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| §5.1 as the status text states it: h = 3 ⇒ disc = −p, p prime, p ≡ 3 mod 8 or p ∈ {23, 31} | every fundamental −d with d < 20000, h by counting primitive reduced forms | 16 fields with h = 3: d = 23, 31, 59, 83, 107, 139, 211, 283, 307, 331, 379, 499, 547, 643, 883, 907; all prime; the only d ≢ 3 mod 8 are 23, 31 (≡ 7) | holds, agrees with README §5.1 and its second Check; none |
| §5.1 route: p ≡ 7 mod 8 and h = 3 ⇒ p ≤ 4·2³ (§0.4 with the split prime 2) | p = 7, 23, 31 (the primes ≡ 7 mod 8 below 32) | h = 1, 3, 3; 23 ≤ 32, 31 ≤ 32; no h = 3 prime ≡ 7 mod 8 above 32 below 20000 | holds; none |
| Status text: odd h gives disc ∈ {−4, −8, −p with p ≡ 3 mod 4}; odd h ≠ 1 leaves −p | every fundamental −d, d < 5000 with h odd | exceptions to "p prime ≡ 3 mod 4": d = 4, 8 only; h(−4) = h(−8) = 1 | holds, agrees with §0.1 and §5.1; none |
| §0.5 as the status text states it: χ_D(n) = λ(n) for (n, d) = 1 and 4n^h < d | d = 163 (h = 1): n ≤ 40; d = 907 (h = 3): n ≤ 6 | agreement on the whole range in both; first disagreement at n = 41 (163) and n = 13 (907), outside the range | holds; none |
| §0.4: a split prime p has d ≤ 4p^h | d = 23, 31 with p = 2, h = 3; d = 163, h = 1, smallest split prime 41 | 23, 31 ≤ 32; 163 ≤ 164 | holds (sharp at 163); none |
| N01: F_E citations, lines 649 and 1173 | EllipticCurveModularity at this head | `### R29.3.5 The newform of an elliptic curve` at line 594 | valid; precision note |
| N02: tail-bound sentence, line 504 | EllipticCurves at this head | `#### 3.4 The Hasse bound` at line 949 | citation resolves; citation note |

The rows of the previous review, of `0c812c7`, for the untouched statements (the §2.6 tail bound, τ(n) ≤ 2√n, the point counts for a_p² ≤ 4p, the §2.5 kernel bound, the Check against BGZ85 Table 2) stand as recorded there.

- **Source locators:** none re-read: the changed passages cite no source, and none of the seeded targets lies in them (`README.md` is unchanged since `0c812c7`); the README flags no locator as unverified.
- **Library:** the pinned Tau Ceti (`f98bd9c`) searched for `exists_prime_discr_eq_neg_of_classNumber_eq_three` and `exists_prime_discr_eq_neg_of_odd_classNumber_of_ne_one`: not present at the pin (they are in the later commit the status text describes).
- **Cross-roadmap citations:** 3 resolved at this head (ImaginaryQuadraticClassNumber §1.3; EllipticCurves §3.4; EllipticCurveModularity R29.3 with R29.3.5).
- **Record:** against the merge base `72435ad` the head keeps all six layers (Layer 0 to Layer 5, the ids the regenerated coverage block uses) and every heading; `Suggested.lean` is unchanged.
- **The pull request's text against the head:** "`main` is merged into this branch, and against `main` it changes 87 READMEs" agrees (87 `README.md` files in the diff against `main`, nothing outside `TauCetiRoadmap/`); "EllipticCurves: 3 → 6" agrees with §3.4 existing; the shared-folders block names #5417 for this folder. For this folder the change removes no section, headline or declaration and adds or drops no supplier. The loose end is N01.
- **Automatic checks:** all pass except the one set aside below. Dependency check: `depcheck: 24 roadmaps, 106 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 declarations, no lost binder) stands.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. #5417 also changes this folder and merges cleanly with this head.

Source independence: 0 passages compared (changed passages only): the changed passages are generated status and progress text that cites no source, and the README and the Lean file are unchanged since the previous review. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

## Not verifiable

- The library declarations the regenerated status text links (class number three forces a prime discriminant; odd class number other than one) are in a Tau Ceti commit later than the pin; their statements were checked by computation, not opened in Lean.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

Automatic checks set aside as false positives: run without the list of the pull request's own folders, the rule that a pull request changes nothing outside the roadmap folder flags the other roadmap folders this pull request changes; each is a roadmap folder of the pull request's own with a review of its own, not a stray change made for this roadmap.

## Source issues

- none

## For the human reviewers

- none
