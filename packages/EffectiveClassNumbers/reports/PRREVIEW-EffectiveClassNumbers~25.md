# Review of EffectiveClassNumbers (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** An incremental re-review of 56 changed lines since `5ec944d`: all of them came in with a merge of `main` (two citation passages of `README.md` on AutomorphicLFunctionsAndLocalFactors, and the generated `PROGRESS.md` and `STATUS.md`); the pull request's own change to this folder is still the five citation lines of `README.md` that name sections of EllipticCurves and EllipticCurveModularity. Those sections exist at this head and state what is used, the merged passages cite sections that exist, and the build, the dependency check and the section check pass. Accepted: no finding, one small correction on untouched text, three format notes carried over, and nothing for a human to decide.

## C01 — Untouched text: `README.md`, §3.1, the *Needs:* line of "Continuation and the simple zero" (line 680) lists two sections of another roadmap with no section sign

The line reads "AutomorphicLFunctionsAndLocalFactors AL.3.6.1, AL.3.6.3". A list after a bare roadmap name is the form in which the repository's tools can lose the second id as a supplier edge; the proof sentence of the same paragraph, which `main` has just rewritten, already has the exact form. Writing "AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1 and AL.3.6.3" on the *Needs:* line would make the two agree. The pull request did not write this line: for a separate pull request.

## N01 — The tail bound's coefficient hypothesis is already a supplier milestone, which the sentence the pull request changes could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound of §2.6 (line 504) is, over ℚ, the bound that EllipticCurveModularity R29.6 proves under "Elliptic coefficient summability". Citing it beside "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider instead of a sketch.

## N02 — Untouched text: `README.md`, the supplier contract for EllipticCurves (line 1125), does not list the Hasse bound that §2.6 cites

The contract is headed "Layers 1, 4, 5 and 6", while the tail bound of §2.6 cites §3.4 and the Dependencies of Layer 2 name "Layers 1 and 3–6". One clause ("§3.4: the Hasse bound `a_p² ≤ 4p`, used in §2.6") would close it. For a separate pull request.

## N03 — Untouched text: `README.md`, §2.6, the *Needs:* line of the central-derivative series (line 502), names F_E with no section beside it

It reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". R29.6 is right for the functional equation; F_E itself is defined in §R29.3.5, which the other two mentions cite. Adding "§R29.3.5" there would make the three agree. For a separate pull request.

## Previous findings

The previous report (at `5ec944d`) had no finding and no small correction. Its format notes:

- N01 — not repaired: line 504 still reads "(Hasse, EllipticCurves §3.4), multiplicativity and the Hecke recursion at good primes". Written again above as N01.
- N02 — not repaired: line 1125 still reads "From TauCetiRoadmap.EllipticCurves, Layers 1, 4, 5 and 6". Written again above as N02.
- N03 — not repaired: line 502 still reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". Written again above as N03.

## Filed text

Filed text: none found.

## Verified sound

**What changed.** Since `5ec944d` the folder changed in three files, all through the merge of `main` into the branch: `README.md` line 680 (the proof sentence of "Continuation and the simple zero" now cites §§AL.3.6.1 and AL.3.6.3 in place of "AL.3"), the heading of the supplier contract for AutomorphicLFunctionsAndLocalFactors (line 1163, a list of ten sections in place of "AL.3–AL.5") with one added sentence on §AL.3.3.3 (line 1165), and the generated `PROGRESS.md` and `STATUS.md`. None of these lines is in the pull request's diff against its merge base `47be388`, which is unchanged: five lines of `README.md` (504, 515, 649, 1173, 1175). No heading, layer or Lean declaration is removed, added or restated; the six layers of the README at the merge base stand. The READMEs of EllipticCurves and EllipticCurveModularity, the two suppliers the five lines cite, are unchanged since `5ec944d`.

**Supplier citations of the pull request's five lines, and of the merged passages.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6, tail bound (line 504) | EllipticCurves §3.4 | yes: `#### 3.4 The Hasse bound` (README line 949) | yes: `a_q² ≤ 4q` for the Frobenius trace | prose citation, not on the *Needs:* line |
| §2.7, coefficients from minimal reductions (line 515) | EllipticCurveModularity R29.4, §R29.4.4 | yes: `### R29.4.4 The bad factors and all Dirichlet coefficients` (line 784) | yes: local polynomials at every ℓ, the transport to ℚ_ℓ, `IsNewformOf.coeff_eq` | — |
| Layer 3 standing assumptions (line 649) | EllipticCurveModularity R29.3.5 | yes: `### R29.3.5 The newform of an elliptic curve` (line 591) | yes: the newform attached to E/ℚ | — |
| Supplier contract (lines 1173, 1175) | EllipticCurveModularity §§R29.4.3, R29.4.4, R29.3.5 | yes (lines 744, 784, 591) | yes: level equals conductor; bad factors and coefficients | — |
| §3.1, continuation and the simple zero (line 680; `main`'s text) | AutomorphicLFunctionsAndLocalFactors §§AL.3.6.1, AL.3.6.3 | yes (lines 1729, 1758) | yes: simple poles of the self-pair at 0 and 1 only; no zeros of the finite partial function on the closed boundary half-plane | C01 on the *Needs:* line's form |
| 3.1 | AnalyticNumberTheoryPartI §§0.23a, 0.33 | yes: the bold label `§0.23a Higher derivatives of the Gamma remainder` (line 547) and `### 0.33 Zero-free zeta strip and logarithmic bounds` (line 754) | yes: the slit-plane log Γ with the Stieltjes integral for its Stirling remainder and sector bounds on the derivatives; 1/ζ extended analytically with a logarithmic bound on a region containing Re s ≥ 1 | lines 672 and 680, `main`'s text, untouched by the pull request |
| 3.1 | EllipticCurveModularity R29.4 | yes: `## Layer R29.4: Tate modules, exact conductor and every Euler factor` (line 657) | yes: the comparison with the Tate module at every place with the bad-place monodromy kept, and the Euler factor at every prime, as the local factors of Ψ_f and the symmetric-square comparison use | lines 655 and 670, `main`'s text, untouched; a whole layer is cited |
| 3.1 | GL2AutomorphicRepresentationsAndTransfer R16.0.1 | yes: `### R16.0.1 The finite-place local Langlands interface` (line 66) | partly: it proves the character-twisted standard factors and GL₂×GL₃ pair-factor compatibility by name; the GL₂×GL₂ case that 3.1 uses is covered only by its API sentence that standard and pair factors equal the Weil–Deligne factors | line 670, `main`'s text, untouched by the pull request: for a separate pull request, not a remark of this re-review |
| Supplier contract (lines 1163–1165; `main`'s text) | AutomorphicLFunctionsAndLocalFactors §§AL.3.2.3, AL.3.3.3, AL.3.6.1–AL.3.6.3, AL.3.9.4, AL.4.2.1, AL.5.3.2, AL.5.4.2 | yes: all ten headings (lines 1422, 1473, 1729, 1746, 1758, 1904, 2382, 2573, 2625; AL.3.9.3 at 1894) | AL.3.3.3 read: holomorphic multiples h·L bounded on strips after clearing poles, as the growth adapter uses | the others by heading only |

**Adversarial table.** The diff changes no statement; the rows are for statements the changed lines cite.

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| EllipticCurves §3.4 as used at line 504: `a_p² ≤ 4p` | y² + y = x³ − x (conductor 37) at p = 2, 3, 5, 7, 11, 13 | counts 5, 7, 8, 9, 17, 16; a_p = −2, −3, −2, −1, −5, −2; squares 4, 9, 4, 1, 25, 4 against 8, 12, 20, 28, 44, 52 | holds; none |
| Line 504: τ(n) ≤ 2√n | all n < 3000 | largest ratio τ(n)/(2√n) is 0.866, at n = 12 | holds; none |
| Line 680: ζ(2s − 1) ∼ 1/(2(s − 1)) at s = 1, hence Ψ_f′(1) carries the factor 2 | u = 2s − 1, ζ(u) ∼ 1/(u − 1) | u − 1 = 2(s − 1), so 1/ζ(2s − 1) ∼ 2(s − 1); derivative 2 at s = 1 | agrees with the stated 2·L(Sym² f, 2)/∏R_p(1); none |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `5ec944d`.

- **The pull request's text against the head:** nothing in it describes this folder beyond "Citations elsewhere of a single section's title or object name that section" and "In the other changed READMEs only citations change", both true of the five lines. "EllipticCurves: 3 → 6" and "EllipticCurveModularity: … R29.3 → 5, R29.4 → 4" agree with the sections 3.4, R29.3.5, R29.4.3 and R29.4.4 found. Recounted: 91 READMEs, 15 `Suggested.lean` files and the one classification file changed against `main`; the record has 48 strengthened section entries and 85 editorial roadmap entries covering 2422 sections, 2470 in all, as the description says. This roadmap's entry is editorial, 10 sections.
- **Source locators:** none re-read: no changed passage carries a source locator, none of the seeded sample's targets lies in a changed passage, and the README flags no locator as unverified.
- **Cross-roadmap citations:** 6 of the pull request's own resolved at this head (EllipticCurves §3.4; EllipticCurveModularity R29.3.5 twice, §R29.4.3 once, §R29.4.4 three times, counted by line), and the ten AutomorphicLFunctionsAndLocalFactors headings of the merged passages; the resolver lists none found nowhere.
- **Changes outside the roadmap folders:** only the pull request's fingerprint-change record, `goals/fingerprint-changes/section-remaining-layers.toml`.
- **Automatic checks:** all pass. Dependency check: `depcheck: 161 roadmaps, 1110 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 47be388ce256 (CYCLE, UNRESOLVED and HELD block)`.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 declarations, no lost binder) stands.
- Filed text: none found.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. The one other open pull request that changes this roadmap merges cleanly with this head; the ids this pull request and others both add are in AdicSpacesPartII and ReductiveGroups, not here, and the description states both.

Source independence: 0 passages compared (changed passages only): the lines changed since `5ec944d` and the five lines changed against `main` alter cross-roadmap section ids, not a source's wording. Arrangement not compared: the change adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kind that `goals/fingerprint-changes/section-remaining-layers.toml` gives to this folder's ten sections (editorial) was not checked.
- The description's count of 39 layers divided and of 86 roadmaps, and its entries for the other folders, concern the rest of the pull request and were not recomputed here.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

## Source issues

- none

## For the human reviewers

- none
