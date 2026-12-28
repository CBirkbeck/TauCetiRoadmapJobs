# Review of EffectiveClassNumbers (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `a634f00`: the folder is unchanged, and this round read the pull request's title and description against the head. Nothing in them contradicts this folder's change, which is five citation lines of `README.md` that now name sections of EllipticCurves and EllipticCurveModularity; all the cited sections exist at this head and state what is used, and the build, the dependency check and the section check pass. Accepted: no finding, no small correction, three format notes carried over, and nothing for a human to decide.

## N01 — The tail bound's coefficient hypothesis is already a supplier milestone, which the sentence the pull request changes could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound of §2.6 (line 504) is, over ℚ, the bound that EllipticCurveModularity R29.6 proves under "Elliptic coefficient summability". Citing it beside "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider instead of a sketch.

## N02 — Untouched text: `README.md`, the supplier contract for EllipticCurves (line 1125), does not list the Hasse bound that §2.6 cites

The contract is headed "Layers 1, 4, 5 and 6", while the tail bound of §2.6 cites §3.4 and the Dependencies of Layer 2 name "Layers 1 and 3–6". One clause ("§3.4: the Hasse bound `a_p² ≤ 4p`, used in §2.6") would close it. For a separate pull request.

## N03 — Untouched text: `README.md`, §2.6, the *Needs:* line of the central-derivative series (line 502), names F_E with no section beside it

It reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". R29.6 is right for the functional equation; F_E itself is defined in §R29.3.5, which the other two mentions cite. Adding "§R29.3.5" there would make the three agree. For a separate pull request.

## Previous findings

The previous report (at `a634f00`) had no finding and no small correction. Its format notes:

- N01 — not repaired: line 504 still reads "(Hasse, EllipticCurves §3.4), multiplicativity and the Hecke recursion at good primes". Written again above as N01.
- N02 — not repaired: line 1125 still reads "From TauCetiRoadmap.EllipticCurves, Layers 1, 4, 5 and 6". Written again above as N02.
- N03 — not repaired: line 502 still reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". Written again above as N03.

## Filed text

Filed text: none found.

## Verified sound

**What changed.** Since `a634f00` the folder did not change. Against `main` (merge base `b25317f`) it differs in five lines of `README.md` (504, 515, 649, 1173, 1175), each replacing a layer id of EllipticCurves or EllipticCurveModularity by a section id. No heading, layer or Lean declaration is removed, added or restated; the six layers of the README at the merge base stand. Outside the folder, the commit since `a634f00` changes fourteen READMEs of other roadmaps of this pull request and its fingerprint-change record; `TauCetiRoadmap/EllipticCurves/` and `TauCetiRoadmap/EllipticCurveModularity/`, the two suppliers the five lines cite, are unchanged since `a634f00`.

**Supplier citations of the pull request's five lines.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6, tail bound (line 504) | EllipticCurves §3.4 | yes: `#### 3.4 The Hasse bound` (README line 949) | yes: `a_q² ≤ 4q` for the Frobenius trace, the real bound following | prose citation, not on the *Needs:* line |
| §2.7, coefficients from minimal reductions (line 515) | EllipticCurveModularity R29.4, §R29.4.4 | yes: `### R29.4.4 The bad factors and all Dirichlet coefficients` (line 784) | yes: local polynomials at every ℓ, the transport to ℚ_ℓ, `IsNewformOf.coeff_eq` | — |
| Layer 3 standing assumptions (line 649) | EllipticCurveModularity R29.3.5 | yes: `### R29.3.5 The newform of an elliptic curve` (line 591) | yes: the newform attached to E/ℚ | — |
| Supplier contract (lines 1173, 1175) | EllipticCurveModularity §§R29.4.3, R29.4.4, R29.3.5 | yes (lines 744, 784, 591) | yes: level equals conductor; bad factors and coefficients | — |

**Adversarial table.** The folder did not change; the rows are for statements the pull request's lines cite.

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| EllipticCurves §3.4 as used at line 504: `a_p² ≤ 4p` | E₅₀₇₇: y² + y = x³ − 7x + 6 at p = 3, 5, 7, 11, 13 | a_p = −3, −4, −4, −6, −4; squares 9, 16, 16, 36, 16 against 12, 20, 28, 44, 52 | holds; none |
| Line 504: τ(n) ≤ 2√n | all n < 5000 | largest ratio τ(n)/(2√n) is 0.866, at n = 12 (τ = 6, 2√12 ≈ 6.93) | holds; none |
| R29.4.4 as used at line 515: a_p = p + 1 − #Ẽ_p(𝔽_p) | same curve, p = 3, 5 | counts 7 and 10, as the torsion Check of §2.4 states; a_3 = −3, a_5 = −4 | agrees; none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `a634f00`.

- **The pull request's text against the head:** the title describes the pull request as a whole. "Citations elsewhere of a single section's title or object name that section" holds of this folder's five lines. "EllipticCurves: 3 → 6" and "EllipticCurveModularity: … R29.3 → 5, R29.4 → 4": Layer 3 of EllipticCurves has sections 3.1–3.6 at this head, R29.3.5 is the fifth section of R29.3, and R29.4 has R29.4.1–R29.4.4. "In the other changed READMEs only citations change" holds here. "Against `main` this pull request changes 91 READMEs and 15 `Suggested.lean` files and adds the classification file": counted, 91, 15 and one file. "48 strengthened": the record has 48 entries of that kind; its entry for this roadmap is editorial. The description needs no entry for this folder: no section, headline or declaration is removed and no supplier is added or dropped.
- **Source locators:** none re-read: nothing in the folder changed since `a634f00`, the pull request's five lines alter cross-roadmap section ids only, and the README flags no locator as unverified.
- **Cross-roadmap citations:** 6 resolved at this head (EllipticCurves §3.4; EllipticCurveModularity R29.3.5 twice, §R29.4.3 once, §R29.4.4 three times, counted by line); the worker's resolver lists none found nowhere.
- **Changes outside the roadmap folders:** only the pull request's fingerprint-change record, `goals/fingerprint-changes/section-remaining-layers.toml`.
- **Automatic checks:** all pass. Dependency check: `depcheck: 161 roadmaps, 1028 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 declarations, no lost binder) stands.
- Filed text: none found.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. The one open pull request whose head conflicts with this one does so in `TauCetiRoadmap/PeriodsAndSpecialValues/README.md` only, not in this folder, and the description states the order (whichever merges second is rebased); the ids this pull request and others both add are in AdicSpacesPartII, ReductiveGroups and SchemeAndStackFoundations, not here.

Source independence: 0 passages compared (changed passages only): the folder did not change since `a634f00`, and the five lines changed against `main` alter cross-roadmap section ids, not a source's wording. Arrangement not compared: the pull request adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into), so the kind that `goals/fingerprint-changes/section-remaining-layers.toml` gives to this folder's ten sections (editorial) was not checked.
- The description's counts of 39 layers, 2469 sections in 86 roadmaps and 2421 editorial, and its entries for the other folders, concern the rest of the pull request and were not recomputed here.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

## Source issues

- none

## For the human reviewers

- none
