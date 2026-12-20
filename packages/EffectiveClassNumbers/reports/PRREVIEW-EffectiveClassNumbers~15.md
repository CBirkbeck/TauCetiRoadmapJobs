# Review of EffectiveClassNumbers (pull request #4629 at 7bbc75a)

**Verdict:** accepted

**Summary.** An incremental re-review of 0 changed lines since `d6ad8f0`, made to read the pull request's title and description against this head. The folder is unchanged, the description says nothing that this folder contradicts, and the three citations it changes against `main` are of the kind the description's general sentence announces. Accepted: no finding, no small correction, three format notes carried over, and nothing for a human to decide.

## N01 — The tail bound's coefficient hypothesis is already a supplier milestone, which the sentence the pull request changes could cite

The hypothesis |a_n| ≤ τ(n)√n of the tail bound of §2.6 (line 504) is, over ℚ, the bound that EllipticCurveModularity R29.6 proves under "Elliptic coefficient summability". Citing it beside "(Hasse, EllipticCurves §3.4)" would give the hypothesis a named provider instead of a sketch.

## N02 — The supplier contract for EllipticCurves does not list the Hasse bound that §2.6 cites

The contract is headed "Layers 1, 4, 5 and 6" (line 1125), while the tail bound of §2.6 cites §3.4 and the Dependencies of Layer 2 name "Layers 1 and 3–6". One clause ("§3.4: the Hasse bound `a_p² ≤ 4p`, used in §2.6") would close it.

## N03 — One mention of F_E still has no section beside it

The *Needs:* line of the central-derivative series in §2.6 (line 502) reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". R29.6 is right for the functional equation; F_E itself is defined in §R29.3.5, which the other two mentions cite. Adding "§R29.3.5" there would make the three agree.

## Previous findings

The previous report (at `d6ad8f0`) had no finding and no small correction. Its format notes:

- N01 — not repaired: line 504 still reads "(Hasse, EllipticCurves §3.4), multiplicativity and the Hecke recursion at good primes". Written again above as N01.
- N02 — not repaired: line 1125 still reads "From TauCetiRoadmap.EllipticCurves, Layers 1, 4, 5 and 6". Written again above as N02.
- N03 — not repaired: line 502 still reads "EllipticCurveModularity R29.6 (Λ(E,2 − s) = w_E Λ(E,s) and the newform F_E)". Written again above as N03.

## Verified sound

**What changed.** Since `d6ad8f0` the folder changed in no line. Against `main` (merge base `05dde72`) it differs in three lines of `README.md`: line 504 ("EllipticCurves Layer 3" → "EllipticCurves §3.4") and lines 649 and 1173 ("R29.3" → "R29.3.5"). No heading, layer or Lean declaration is removed, added or restated; the six layers of the README at the merge base stand. Outside the folder, the change since `d6ad8f0` touches `TauCetiRoadmap/DiamondsAndVStacksPartII/README.md` and the two files of `TauCetiRoadmap/EllipticCurveModularity/`; in the latter it renames three Tau Ceti file paths and one declaration in the supplier contracts, drops two commit hashes and rewords a docstring sentence, none in R29.3.5, R29.4 or R29.6 as this roadmap uses them.

**Supplier citations of the passages the pull request changes.**

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.6, tail bound (line 504) | EllipticCurves §3.4 | yes, at this head: `#### 3.4 The Hasse bound` (README line 949) | yes: the Hasse bound, used as \|a_p\| ≤ 2√p at good primes | — |
| Layer 3, standing assumptions (line 649) | EllipticCurveModularity §R29.3.5 | yes, at this head: `### R29.3.5 The newform of an elliptic curve` (README line 596) | yes: for every E/ℚ, F_E an attached normalized newform of weight two and level N_E | unchanged since `d6ad8f0` |
| Supplier contract for EllipticCurveModularity (line 1173) | EllipticCurveModularity §R29.3.5 | yes, same section | yes: F_E is that section's definition | R29.4–R29.6 are not divided |

**Adversarial table.** The diff since `d6ad8f0` changes no statement; the rows are for the statement the pull request's changed text cites and for the notes.

| Statement | Instances tried | Values computed on the two sides | Result; change |
|---|---|---|---|
| Hasse bound of EllipticCurves §3.4 as used in §2.6 | E₅₀₇₇: y² + y = x³ − 7x + 6, point counts at all 46 primes p < 200 | a_p = −2, −3, −4, −4, −6, −4, −4, −7, −6, −6 at p = 2,…,29; a_p² ≤ 4p at all 46 primes | holds; none |
| Coefficient bound \|a_n\| ≤ τ(n)√n of §2.6 from Hasse, multiplicativity and the Hecke recursion | same curve, a_n for n ≤ 199 built from the a_p (5077 ∤ n) | no n violates; the ratio \|a_n\|/(τ(n)√n) is at most 1, attained at n = 1 | holds; none |
| τ(n) ≤ 2√n in the tail bound | n = 1,…,5000 | no violation; equality-free (n = 1: 1 ≤ 2; n = 2: 2 ≤ 2.83; n = 12: 6 ≤ 6.93) | holds; none |
| N02: EllipticCurves contract | sections of this README citing EllipticCurves | contract heading: Layers 1, 4, 5, 6; §3.4 at line 504 | contract incomplete, no statement affected |
| N03: F_E at line 502 | EllipticCurveModularity at this head | R29.6 is `## Layer R29.6: The converse, modularity, and analytic continuation` (line 1011); F_E defined at R29.3.5 (line 596) | citation valid; a section could be added |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `d6ad8f0`.

- **The pull request's text against the head:** the title claims no divided layer for this folder, and none is. "merge base `05dde72`": `git merge-base` gives `05dde72`. "where `main` was last merged on 2026-12-16": the last merge commit of `main` on the branch is dated 2026-12-16. "in the 91 changed READMEs": 91 `README.md` files differ from the merge base. "EllipticCurveModularity: R29.1 → 4, R29.3 → 5": four and five section headings at this head. "EllipticCurves: 3 → 6": §3.4 among them. The description has no entry for this folder; its three changed citations fall under the general sentence ("Citations elsewhere that name a single section's title or object now name that section"), and the layer citations that remain here (EllipticCurves "Layers 1 and 3–6", "Layers 1, 4, 5 and 6"; EllipticCurveModularity R29.4–R29.6) are of layers used as wholes or not divided. No section, headline or declaration is removed and no supplier is added or dropped, so nothing a reader must know of is unstated. No contradiction found.
- **Source locators:** none re-read: no passage changed since `d6ad8f0`, no seeded target lies in a changed passage, and the README flags no locator as unverified.
- **Library and supplier declarations:** `TauCetiRoadmap/EllipticCurveModularity/Suggested.lean` at this head still declares `IsNewformOf.localPolynomial_eq` and `IsNewformOf.coeff_eq`, the two names the contract paragraph after line 1173 cites.
- **Cross-roadmap citations:** 3 resolved at this head (EllipticCurves §3.4; EllipticCurveModularity §R29.3.5, twice); the worker's resolver lists none found nowhere.
- **Automatic checks:** all pass. Dependency check: `depcheck: 53 roadmaps, 185 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 05dde72c24b2 (CYCLE, UNRESOLVED and HELD block)`.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/EffectiveClassNumbers/Suggested.lean` gives ten "declaration uses `sorry`" warnings (lines 61, 80, 127, 134, 143, 150, 166, 177, 193, 206) and nothing else. The file is unchanged, so the earlier signature comparison (17 declarations, no lost binder) stands.

Overlap check: read ImaginaryQuadraticClassNumber, AnalyticNumberTheoryPartI, EllipticCurveModularity (the vocabulary lists; the list by results is empty); nothing shared. Another open pull request that conflicts with this one does so in other folders only, not in this one.

Source independence: 0 passages compared (changed passages only): nothing in the folder changed since `d6ad8f0`, and the three lines changed against `main` alter cross-roadmap section ids, not a source's wording. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the headlines are the Goldfeld–Gross–Zagier effective lower bound for class numbers of imaginary quadratic fields in Oesterlé's explicit form (Goldfeld 1977, Gross–Zagier 1986, Oesterlé 1985) and the class-number-three list (Montgomery–Weinberger 1974), using Buhler–Gross–Zagier 1985; rests on the README's Summary and References.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Oesterlé, Astérisque 121–122 (1985); Goldfeld, Astérisque 41–42 (1977); Buhler–Gross–Zagier, Math. Comp. 44 (1985); Montgomery–Weinberger, Acta Arith. 24 (1974), venues read in the texts; Gross–Zagier, Invent. Math. 84 (1986), by citation only.

## Not verifiable

- The description's `check_sections.py --all` counts and its entries for the other folders concern the rest of the pull request and were not recomputed here. The description is longer than the part read; what follows the entry for KloostermanMomentsAndPotentialAutomorphy was not checked.
- O88 (waived) and GZ86 (uncertified) are cited by locator only; the change touches neither.

## Source issues

- none

## For the human reviewers

- none
