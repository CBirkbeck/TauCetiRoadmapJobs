# Review of EffectiveClassNumbers (pull request #4629 at a634f00)

**Verdict:** accepted

**Summary.** An incremental re-review of 6 changed lines since `ff00df2`: three citations of EllipticCurveModularity in `README.md` now carry the section ids §R29.4.3 and §R29.4.4 beside the titles, which repairs the one small correction of the previous review. Both sections exist at this head under those titles and state what is used; no statement changed, and the build, the dependency check and the section check pass. Accepted: no finding, no small correction, three format notes carried over, and nothing for a human to decide.

## N01 — The tail bound's coefficient hypothesis is already a supplier milestone, which the sentence the pull request changes could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound of §2.6 (line 504) is, over ℚ, the bound that EllipticCurveModularity R29.6 proves under "Elliptic coefficient summability". Citing it beside "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider instead of a sketch.

## N02 — Untouched text: `README.md`, the supplier contract for EllipticCurves (line 1125), does not list the Hasse bound that §2.6 cites

The contract is headed "Layers 1, 4, 5 and 6", while the tail bound of §2.6 cites §3.4 and the Dependencies of Layer 2 name "Layers 1 and 3–6". One clause ("§3.4: the Hasse bound `a_p² ≤ 4p`, used in §2.6") would close it. For a separate pull request.

## N03 — Untouched text: `README.md`, §2.6, the *Needs:* line of the central-derivative series (line 502), names F_E with no section beside it

It reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". R29.6 is right for the functional equation; F_E itself is defined in §R29.3.5, which the other two mentions cite. Adding "§R29.3.5" there would make the three agree. For a separate pull request.

## Previous findings

The previous report (at `ff00df2`) had no finding. Its small correction and format notes:

- C01 — repaired: line 1173 reads `(§R29.4.3, "The level is the conductor", and §R29.4.4, "The bad factors and all Dirichlet coefficients")`; lines 515 and 1175 read `(§R29.4.4, "The bad factors and all Dirichlet coefficients"…)`. No new problem.
- N01 — not repaired: line 504 still reads "(Hasse, EllipticCurves §3.4), multiplicativity and the Hecke recursion at good primes". Written again above as N01.
- N02 — not repaired: line 1125 still reads "From TauCetiRoadmap.EllipticCurves, Layers 1, 4, 5 and 6". Written again above as N02.
- N03 — not repaired: line 502 still reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". Written again above as N03.

## Filed text

Filed text: none found.

## Verified sound

**What changed.** Since `ff00df2` the folder changed in three lines of `README.md` (515, 1173, 1175), each replacing the layer id "R29.4" inside a parenthesis by the section id beside the title already quoted there. Against `main` (merge base `b25317f`) the folder differs in five lines of `README.md`: those three, line 504 ("EllipticCurves Layer 3" → "EllipticCurves §3.4") and line 649 ("R29.3" → "R29.3.5"). No heading, layer or Lean declaration is removed, added or restated; the six layers of the README at the merge base stand. Outside the folder, `TauCetiRoadmap/EllipticCurveModularity/README.md` changed since `ff00df2` only in citation signs and in the Dependencies paragraphs of R29.3 and R29.4; its sections R29.4.3 and R29.4.4 are as before.

**Supplier citations of the passages the change touches.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.7, coefficients from minimal reductions (line 515) | EllipticCurveModularity R29.4, §R29.4.4 | yes, at this head: `### R29.4.4 The bad factors and all Dirichlet coefficients` (README line 784) | yes: the section states `IsNewformOf.localPolynomial_eq`, the transport of `localPolynomial` from the completion at v to ℚ_ℓ with ℓ = `primesEquiv v`, and `IsNewformOf.coeff_eq` | — |
| Supplier contract (line 1173) | EllipticCurveModularity §R29.4.3 | yes: `### R29.4.3 The level is the conductor` (line 744) | yes: every attached newform has level M = N_E | — |
| Supplier contract (lines 1173, 1175) | EllipticCurveModularity §R29.4.4 | yes (line 784) | yes: equality of local polynomials at every ℓ; multiplicativity and prime-power recurrences for `coeff_eq` | — |

**Adversarial table.** The diff changes no statement; the rows are for the statements the changed text cites.

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| R29.4.4 as used at line 515: a_p = p + 1 − #Ẽ_p(𝔽_p) at good p; A_ℓ = ±1 multiplicative | E₅₀₇₇: y² + y = x³ − 7x + 6 at p = 3, 5, 7 and at 5077; 37a1: y² + y = x³ − x at 3, 5, 7, 37 | E₅₀₇₇: a_p = −3, −4, −4; at 5077 the count gives −1 (nonsplit, as §2.3 says). 37a1: −3, −2, −1; at 37: −1 | agrees with §2.3's local data and the R29.4.3 Check (a_3 = −3); none |
| First Check of R29.4.4 (11a1 at 7) | y² + y = x³ − x² − 10x − 20 over 𝔽₇ | count 10, a_7 = −2, polynomial 1 + 2T + 7T² | as stated; none |
| C01 of the previous report: titles against the supplier's headings | EllipticCurveModularity at this head | "The level is the conductor" is `### R29.4.3`; "The bad factors and all Dirichlet coefficients" is `### R29.4.4`; README lines 515, 1173, 1175 carry those ids | repaired |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `ff00df2`.

- **The pull request's text against the head:** "Citations elsewhere of a single section's title or object name that section; the rest stay layer citations" now holds of this folder: the three citations by title carry the section ids. "EllipticCurveModularity: R29.1 → 4, R29.3 → 5, R29.4 → 4": R29.4 has four section headings at this head. The description has no entry for this folder and needs none: no section, headline or declaration is removed and no supplier is added or dropped.
- **Source locators:** none re-read: the changed passages alter cross-roadmap section ids only, no seeded target lies in a changed passage, and the README flags no locator as unverified.
- **Library and supplier declarations:** `TauCetiRoadmap/EllipticCurveModularity/Suggested.lean` at this head declares `IsNewformOf.localPolynomial_eq` and `IsNewformOf.coeff_eq`, the two names lines 515 and 1175 cite.
- **Cross-roadmap citations:** 3 resolved at this head (§R29.4.3 once, §R29.4.4 three times across the three lines); the worker's resolver lists none found nowhere.
- **Changes outside the roadmap folders:** only the pull request's fingerprint-change record, `goals/fingerprint-changes/section-remaining-layers.toml`.
- **Automatic checks:** all pass. Dependency check: `depcheck: 149 roadmaps, 767 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 declarations, no lost binder) stands.
- Filed text: none found.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. Another open pull request that conflicts with this one does so in `TauCetiRoadmap/PeriodsAndSpecialValues/README.md` only, not in this folder; the ids this pull request and others both add are in AdicSpacesPartII, ReductiveGroups and SchemeAndStackFoundations, not here.

Source independence: 0 passages compared (changed passages only): the three lines changed since `ff00df2`, and the five changed against `main`, alter cross-roadmap section ids, not a source's wording. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds that `goals/fingerprint-changes/section-remaining-layers.toml` gives to this folder's sections were not checked.
- The description's counts (39 layers, 2468 sections in 86 roadmaps, 2420 editorial and 48 strengthened, 91 READMEs) and its entries for the other folders concern the rest of the pull request and were not recomputed here.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

## Source issues

- none

## For the human reviewers

- none
