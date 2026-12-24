# Review of EffectiveClassNumbers (pull request #4629 at ff00df2)

**Verdict:** accepted

**Summary.** An incremental re-review of 1 changed line since `7bbc75a`: `metadata.toml` gained `core = true`, which is `main`'s line brought in by a merge and is right for a number-theory roadmap. The README and `Suggested.lean` are unchanged, the three citations the pull request changes still resolve, and the build, the dependency check and the section check pass. Accepted: no finding, one small correction (the supplier contract still cites two sections of EllipticCurveModularity by title, which this pull request now numbers), three format notes carried over, and nothing for a human to decide.

## C01 — The contract for EllipticCurveModularity cites by title two sections that this pull request now numbers, against the description's own rule

The description says "Citations elsewhere of a single section's title or object name that section; the rest stay layer citations", and its entry for EllipticCurveModularity says "R29.4 → 4". At this head that layer has the headings `### R29.4.3 The level is the conductor` and `### R29.4.4 The bad factors and all Dirichlet coefficients`, but the contract paragraph that the pull request edits (line 1173) still reads `(R29.4, "The level is the conductor" and "The bad factors and all Dirichlet coefficients")`, and the paragraph after it (line 1175) `(R29.4, "The bad factors and all Dirichlet coefficients": …)`. A reader who trusts the description expects section ids there; the citations are still valid, since the layer citation reaches both sections and the titles are unchanged.

The smallest change is in the README: write "§R29.4.3" and "§R29.4.4" beside the two titles at line 1173 and "§R29.4.4" at line 1175. The layer citations of R29.4 elsewhere in the README (for instance on the *Needs:* lines of §§2.3, 2.7 and 3.1) use the layer as a whole or several of its sections and can stay.

## N01 — The tail bound's coefficient hypothesis is already a supplier milestone, which the sentence the pull request changes could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound of §2.6 (line 504) is, over ℚ, the bound that EllipticCurveModularity R29.6 proves under "Elliptic coefficient summability". Citing it beside "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider instead of a sketch.

## N02 — Untouched text: `README.md`, the supplier contract for EllipticCurves (line 1125), does not list the Hasse bound that §2.6 cites

The contract is headed "Layers 1, 4, 5 and 6", while the tail bound of §2.6 cites §3.4 and the Dependencies of Layer 2 name "Layers 1 and 3–6". One clause ("§3.4: the Hasse bound `a_p² ≤ 4p`, used in §2.6") would close it. For a separate pull request.

## N03 — Untouched text: `README.md`, §2.6, the *Needs:* line of the central-derivative series (line 502), names F_E with no section beside it

It reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". R29.6 is right for the functional equation; F_E itself is defined in §R29.3.5, which the other two mentions cite. Adding "§R29.3.5" there would make the three agree. For a separate pull request.

## Previous findings

The previous report (at `7bbc75a`) had no finding and no small correction. Its format notes:

- N01 — not repaired: line 504 still reads "(Hasse, EllipticCurves §3.4), multiplicativity and the Hecke recursion at good primes". Written again above as N01.
- N02 — not repaired: line 1125 still reads "From TauCetiRoadmap.EllipticCurves, Layers 1, 4, 5 and 6". Written again above as N02.
- N03 — not repaired: line 502 still reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". Written again above as N03.

## Filed text

Filed text: none found.

## Verified sound

**What changed.** Since `7bbc75a` the folder changed in one line: `TauCetiRoadmap/EffectiveClassNumbers/metadata.toml` now has `core = true` after `topic = "math.NT"`. `main` has the same two lines, so the line came with the merge of `main` and is not the pull request's own; it is correct for a number-theory roadmap. Against `main` (merge base `b25317f`) the folder still differs in three lines of `README.md` only: line 504 ("EllipticCurves Layer 3" → "EllipticCurves §3.4") and lines 649 and 1173 ("R29.3" → "R29.3.5"). No heading, layer or Lean declaration is removed, added or restated; the six layers of the README at the merge base stand. Outside the folder, the change since `7bbc75a` divides Layer R29.4 of `TauCetiRoadmap/EllipticCurveModularity/README.md` into R29.4.1–R29.4.4 and moves the 37a1 Check into R29.4.3; R29.3.5 and R29.6 are as before.

**Supplier citations of the passages the pull request changes.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6, tail bound (line 504) | EllipticCurves §3.4 | yes, at this head: `#### 3.4 The Hasse bound` (README line 949) | yes: `a_q² ≤ 4q`, used as \|a_p\| ≤ 2√p at good primes | — |
| Layer 3, standing assumptions (line 649) | EllipticCurveModularity §R29.3.5 | yes, at this head: `### R29.3.5 The newform of an elliptic curve` (README line 591) | yes: for every E/ℚ, F_E an attached normalized newform of weight two and level N_E | — |
| Supplier contract for EllipticCurveModularity (line 1173) | EllipticCurveModularity §R29.3.5; R29.4 by two titles; R29.5; R29.6 | yes: R29.3.5 (line 591); R29.4.3 and R29.4.4 carry the two titles (lines 743, 783); layers R29.5 and R29.6 (lines 888, 1021) | yes | C01: the two titles are now numbered sections |

**Adversarial table.** The diff since `7bbc75a` changes no statement; the rows are for the statements the pull request's changed text cites and for the remarks.

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| Hasse bound of EllipticCurves §3.4 as used in §2.6 | E₅₀₇₇: y² + y = x³ − 7x + 6, point counts at all 62 primes p < 300 | a_p² ≤ 4p at all 62; largest ratio a_p²/(4p) = 0.872 at p = 241, a_241 = −29 (841 ≤ 964) | holds; none |
| Check now in EllipticCurveModularity R29.4.3 (level 11 against 37a1), in the section C01 names | y² + y = x³ − x and y² + y = x³ − x² − 10x − 20, p = 2,…,13 | 37a1: a_p = −2, −3, −2, −1, −5, −2; 11a: −2, −1, 1, −2, 1, 4; at 3: −3 against −1 | as the Check says; none |
| C01: titles at line 1173 against the supplier's headings | EllipticCurveModularity at this head | "The level is the conductor" is `### R29.4.3`; "The bad factors and all Dirichlet coefficients" is `### R29.4.4` | citation valid, ids missing |
| N02: EllipticCurves contract | sections of this README citing EllipticCurves | contract heading: Layers 1, 4, 5, 6; §3.4 at line 504 | contract incomplete, no statement affected |
| N03: F_E at line 502 | EllipticCurveModularity at this head | R29.6 is the layer at line 1021; F_E defined at R29.3.5 (line 591) | citation valid; a section could be added |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `7bbc75a`.

- **The pull request's text against the head:** the title claims no divided layer for this folder, and none is. "EllipticCurveModularity: R29.1 → 4, R29.3 → 5, R29.4 → 4": R29.4 has four section headings at this head. "EllipticCurves: 3 → 6": §3.4 among them. "In the other changed READMEs only citations change": true of this folder (three citations). The description has no entry for this folder and needs none: no section, headline or declaration is removed and no supplier is added or dropped. The one sentence the head does not bear out is the subject of C01.
- **Source locators:** none re-read: no passage of the README changed since `7bbc75a`, no seeded target lies in a changed passage, and the README flags no locator as unverified.
- **Library and supplier declarations:** `TauCetiRoadmap/EllipticCurveModularity/Suggested.lean` at this head still declares `IsNewformOf.localPolynomial_eq` and `IsNewformOf.coeff_eq`, the two names the contract paragraph after line 1173 cites.
- **Cross-roadmap citations:** 3 resolved at this head (EllipticCurves §3.4; EllipticCurveModularity §R29.3.5, twice) and the two titles of R29.4; the worker's resolver lists none found nowhere.
- **Changes outside the roadmap folders:** only the pull request's fingerprint-change record, `goals/fingerprint-changes/section-remaining-layers.toml`.
- **Automatic checks:** all pass. Dependency check: `depcheck: 111 roadmaps, 510 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 declarations, no lost binder) stands.
- Filed text: none found.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. Another open pull request that conflicts with this one does so in `TauCetiRoadmap/PeriodsAndSpecialValues/README.md` only, not in this folder; the ids this pull request and others both add are in ReductiveGroups and SchemeAndStackFoundations, not here.

Source independence: 0 passages compared (changed passages only): the one line changed since `7bbc75a` is a metadata key, and the three lines changed against `main` alter cross-roadmap section ids, not a source's wording. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds that `goals/fingerprint-changes/section-remaining-layers.toml` gives to this folder's sections were not checked.
- The description's counts (39 layers, 2468 sections in 86 roadmaps, 2420 editorial and 48 strengthened) and its entries for the other folders concern the rest of the pull request and were not recomputed here.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

## Source issues

- none

## For the human reviewers

- none
