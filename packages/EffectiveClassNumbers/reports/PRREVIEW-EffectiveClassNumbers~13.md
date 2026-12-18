# Review of EffectiveClassNumbers (pull request #4629 at d6ad8f0)

**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `161049f`, with the pull request's title and description read against this head. The two changed lines repair the previous small correction: the newform F_E is now cited as EllipticCurveModularity §R29.3.5, which exists at this head and defines it, so the description's general sentence on single-section citations holds for this folder. Accepted: no finding, no small correction, three format notes (two carried over), and nothing for a human to decide.

## N01 — The tail bound's coefficient hypothesis is already a supplier milestone, which the sentence the pull request changes could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound of §2.6 (line 504) is, over ℚ, the bound that EllipticCurveModularity R29.6 proves under "Elliptic coefficient summability". Citing it beside "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider instead of a sketch.

## N02 — The supplier contract for EllipticCurves does not list the Hasse bound that §2.6 cites

The contract is headed "Layers 1, 4, 5 and 6" (line 1125), while the tail bound of §2.6 cites §3.4 and the Dependencies of Layer 2 name "Layers 1 and 3–6". One clause ("§3.4: the Hasse bound `a_p² ≤ 4p`, used in §2.6") would close it.

## N03 — One mention of F_E still has no section beside it

The *Needs:* line of the central-derivative series in §2.6 (line 502) reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". The citation of R29.6 is right for the functional equation; F_E itself is defined in §R29.3.5, which the other two mentions now cite. Adding "§R29.3.5" there would make the three agree.

## Previous findings

The previous report (at `161049f`) had no finding. Its small correction and format notes:

- C01 — repaired: line 649 reads "attached to an elliptic curve over ℚ by EllipticCurveModularity R29.3.5" and line 1173 "the normalized rational newform F_E of weight two attached to E (R29.3.5)". No new problem: the heading "From TauCetiRoadmap.EllipticCurveModularity, R29.3–R29.6" still covers it.
- N01 — not repaired: line 504 still reads "(Hasse, EllipticCurves §3.4), multiplicativity and the Hecke recursion at good primes". Written again above as N01.
- N02 — not repaired: line 1125 still reads "From TauCetiRoadmap.EllipticCurves, Layers 1, 4, 5 and 6". Written again above as N02.

## Verified sound

**What changed.** Since `161049f` the folder changed in two lines of `README.md` (lines 649 and 1173, "R29.3" → "R29.3.5"). Against `main` (merge base `05dde72`) it differs in three lines: those two and the §2.6 tail-bound citation ("EllipticCurves Layer 3" → "EllipticCurves §3.4"). No heading, layer or Lean declaration is removed, added or restated; all six layers of the README at the merge base stand. `Suggested.lean` is unchanged.

**Supplier citations of the changed sections.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 3, standing assumptions (line 649) | EllipticCurveModularity §R29.3.5 | yes, at this head: `### R29.3.5 The newform of an elliptic curve` (README line 596) | yes: for every E/ℚ, F_E an attached normalized newform of weight two and level N_E, with integral coefficients and uniqueness across levels | Layer 3 uses a rational weight-two newform attached to a curve; covered |
| Supplier contract for EllipticCurveModularity (line 1173) | EllipticCurveModularity §R29.3.5 | yes, same section | yes: "the normalized rational newform F_E of weight two attached to E" is the section's definition | R29.4–R29.6 citations in the same sentence untouched; those layers are not divided |

**Adversarial table.** The diff changes no statement; the rows are for the statement the changed text cites and for the remarks.

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| R29.3.5 as used by Layer 3: F_E has level N_E and A_ℓ(F_E) = a_ℓ(E) at good ℓ | E₃₇: y² + y = x³ − x; point counts at ℓ = 2, 3, 5, 7, 11, 13 | Δ = 37 (prime, so N_E = 37); a_ℓ = −2, −3, −2, −1, −5, −2; newform 37a (standard tables, recalled, not recomputed): q − 2q² − 3q³ − 2q⁵ − q⁷ − 5q¹¹ − 2q¹³ | agree; none |
| Same, for the curve of §2.2 | E₅₀₇₇: y² + y = x³ − 7x + 6; ℓ = 2, 3, 5, 7, 11, 13 | Δ = 5077 (prime); a_ℓ = −2, −3, −4, −4, −6, −4 (integers); a_ℓ² ≤ 4ℓ for ℓ ≤ 23 | consistent with integrality and Hasse; none |
| C01 (previous): F_E citations | lines 649, 1173 at this head; EllipticCurveModularity at this head | both read R29.3.5; R29.3 has sections R29.3.1–R29.3.5, F_E is R29.3.5 | repaired |
| N02: EllipticCurves contract | sections of this README citing EllipticCurves | contract: Layers 1, 4, 5, 6; §3.4 at line 504; "Layers 1 and 3–6" at line 643 | contract incomplete, no statement affected |
| N03: F_E at line 502 | R29.6 at this head | R29.6 has "Continuation and the functional equation" (line 1332); F_E defined at R29.3.5 (line 596) | citation valid; a section could be added |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `161049f`.

- **The pull request's text against the head:** title: this folder has no layer divided and the title claims none for it. "in the 91 changed READMEs": 91 `README.md` files differ from the merge base, agrees. "merge base `05dde72`": agrees. "EllipticCurveModularity: R29.1 → 4, R29.3 → 5": four and five section headings at this head. "EllipticCurves: 3 → 6": §3.4 among them. The description has no entry for this folder; its three changed citations are of the kind the general sentence describes ("Citations elsewhere that name a single section's title or object now name that section"), and after the repair no citation of a divided layer here names a single section's object under the layer id. No section, headline or declaration removed, no supplier added or dropped. No contradiction found.
- **Source locators:** none re-read: no changed passage carries a source locator, no seeded target lies in a changed passage, and the README flags no locator as unverified. Venues read from the source texts for the scope line: O85 line 8, BGZ85 line 7, MW74 lines 7 and 442, G77 line 9.
- **Library:** `Suggested.lean` of EllipticCurveModularity at this head still declares `IsNewformOf.localPolynomial_eq` and `IsNewformOf.coeff_eq`, the two names the contract paragraph after the changed line cites.
- **Cross-roadmap citations:** 2 resolved at this head (EllipticCurveModularity §R29.3.5, twice); the worker's resolver lists none found nowhere.
- **Automatic checks:** all pass. Dependency check: `depcheck: 42 roadmaps, 141 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 declarations, no lost binder) stands.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. #5417 also changes this folder and merges cleanly with this head.

Source independence: 0 passages compared (changed passages only): the two changed lines alter a cross-roadmap section id, not a source's wording. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Not verifiable

- The description's `check_sections.py` counts and its entries for the other folders concern the rest of the pull request; not recomputed here. The description is longer than the part read; what follows the entry for KloostermanMomentsAndPotentialAutomorphy was not checked.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

## Source issues

- none

## For the human reviewers

- none
