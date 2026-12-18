# Review of EllipticCurveModularityTotallyReal (pull request #7218 at 6898535)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 54 changed lines since `f50dae0`. I checked every changed passage (the overview sentence on `K = ℚ`, §2.1 and its remark, the Layer 2 Dependencies, the §4.3 citation, the Check of §4.4, the consumer bullet, the scope paragraph, the Silverman94 and BCDT01 entries) against LeHung26, OpenAI26 and BCDT01, against Layer R29.7 of EllipticCurveModularity at this head, and against the supplier sections on main. The finding of the previous review and its three small corrections and format note are all repaired, and no new finding arises: accepted, with no small correction and no format note. One question for the author remains, about a book I could not read; nothing is left for a human to decide.

## Questions for the author

- Silverman94, Chapter II, §10: as I remember it, Deuring's theorem is stated there for curves with complex multiplication by the full ring of integers of the CM field, while §4.3 treats every CM curve (any order). If so, would the reference entry say so, or mention the isogeny to a curve with CM by the maximal order? The book is behind the publisher's paywall and I did not read it, so this is not verified. The proof route of §4.3 does not rest on it: it goes through ComplexMultiplicationAndExplicitReciprocity §§1.4 and 4.1.

## Verified sound

Previous findings, at this head:

- R01 (overview, "finitely many curves"): repaired. Lines 39–45 now read "every curve whose j-invariant is not one of seven explicit values … complex multiplication for j-invariant 0 and … Skinner and Wiles … for the other six", which is what EllipticCurveModularity §§R29.7.6–R29.7.7 state.
- C01 (Layer 2 Dependencies): repaired. "No statement or proof of this layer uses Layer 1; the Check of §2.1 on labels uses the isomorphism `W_ψ ≅ W_{ψ⁻¹}` of §1.3."
- C02 ("by that route"): repaired. "along the three cases of BCDT01 (Introduction, p.3), with §§2.4 and 2.5 for the two irreducible cases and §4.3 among the inputs for the third".
- C03 (description, "Nothing is stated twice"): repaired. The description now says modularity over ℚ "is therefore stated in both", with different proofs.
- N01 (Deuring without locator): repaired. §4.3 and the references cite Silverman94, Chapter II, §10 (§§9–10 in the entry).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Overview sentence on `K = ℚ` | count of values; `(j,p) = (−25/2, 3)`, `(11³/2³, 5)` | `1+2+4 = 7`; `y²=x³−x²−8x+112` mod 3: 5 points, `a₃ = −1`; `y²+xy=x³+x+1` mod 5: 3 points, `a₅ = 3`; both ordinary | agrees with R29.7.6–R29.7.7 | none |
| Overview: j-values | arithmetic of R29.7.6 | `11³/2³−1728 = −13·31²/2³`; `−25/2−1728 = −59²/2`; `25·241³ = 349938025`; `5·211³ = 46969655`; `5·29³ = 121945` | consistent | none |
| §2.1 statement (clause on `W_θ` moved to a remark) | 11a1 at 3; semisimplicity control | `X²+X+3`, `t₃=−1, s₃=1`; `1⊕ε⁻¹` vs nonsplit extension: same polynomials, not isomorphic | general rank-two statement, no Layer 1 object | none |
| §2.1 remark (applied in §3.3 through §1.4) | *Needs:* of §3.3; p = 5 labels | §3.3 lists §§1.4, 2.1; `ζ₅+ζ₅⁻¹ = 0.618…`, `ζ₅²+ζ₅⁻² = −1.618…` | supply intact | none |
| Layer 2 Dependencies sentence | *Needs:* of §§2.1–2.5; Checks of §2.1 | no §1.x in any *Needs:*; one Check cites §1.3, now recorded | true | none |
| §4.3 (citation added) | `y²=x³−x` over ℚ | `a₃ = 0` (4 points), `a₅ = −2 = (−1+2i)+(−1−2i)`, norm 5 | consistent with the case `T ⊄ K`; LeHung26 §5 p.9, OpenAI26 §9.4 pp.27–28 | question |
| §4.4 Check (`K = ℚ`) | BCDT01 Introduction, three cases; R29.7.8 *Needs:* | BCDT01 line 133–137, printed p.3: irreducible at 5, at 3, else isogenous to `j ∈ {0,(11/2)³,−5·29³/2⁵}`; R29.7.8 needs §§2.4, 2.5; R29.7.7 needs §4.3 | true; uniqueness by §4.2 item 1 | none |
| §4.4 headline (unchanged, cited by the Check) | K = ℚ | LeHung26 Theorem 1.1 p.2; BCDT01 Theorem A p.1 | unchanged | none |
| Consumer bullet (EllipticCurveModularity) | every citation of this roadmap there | §2.1 (R29.7.1), §§2.4–2.5 (R29.7.8), §4.3 (R29.7.7), §4.2 (R29.3); "does not use §4.4" stated in its contracts | true | none |
| Scope paragraph | R29.1, R29.7.4, R29.7.5 | levels 15, 45 (`X₀(45)/w₉`), 75 (`X₀(75)/w₂₅`); §§2.3–2.5, 4.3 cited there, not restated | true | none |
| `three_five_switch` (unchanged) | elaborated type vs §2.3 | binders `[Field K] [NumberField K] [DecidableEq (AlgebraicClosure K)]`, `[W.IsElliptic]` | matches | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | AutomorphicGaloisRepresentations §§3.10, 3.14 | yes (main) | yes: Hilbert constructor; determinant, oddness, irreducibility | |
| §2.1 | ArithmeticGaloisRepresentations §5.3 `GaloisRep.iso_of_frobenius_charpoly_eq` | yes; declared in its `Suggested.lean` | yes: recognition on a dense set, semisimple | |
| §2.1 | PotentialModularityAndCompatibleSystems §§1.1, 1.6 | yes | yes: weakly compatible families; automorphy | |
| §2.1 | SmallRamificationAndAbelianVarietyBaseCases §5.0d | yes | yes: compatible families carrier | |
| §4.3 | ComplexMultiplicationAndExplicitReciprocity §§1.4, 4.1 | yes | yes: field of definition; attached character and components | |
| §4.3 | ShimuraVarieties §5.3; EllipticCurves Layer 0.5 | yes | yes | |
| §4.3 | AbelianSchemesAndArithmeticModuli A6.2, A6.22 | yes | yes | |
| §4.3 | AutomorphicGaloisRepresentations §§3.10, 3.13; AutomorphicGaloisRepresentationsPartII AG2.0 | yes | yes | |
| §4.3 | GL2AutomorphicRepresentationsAndTransfer R16.2.13, R17.4.16 | yes | yes: archimedean cases; quadratic automorphic induction | |
| §4.3 | ArithmeticGaloisRepresentations §5.3 | yes | yes | |

- Source locators checked against the text: LeHung26 §2.4 p.5, §5 p.9; OpenAI26 §9.4 pp.27–28; BCDT01 Theorem A p.1 and the three cases, Introduction, printed p.3 (5 locators; the seeded sample falls in the changed text at §§2.1, 4.3 and 4.4).
- Cross-roadmap citations resolved: 16 supplier sections on main (table above); EllipticCurveModularity at this head: Layer R29.7 intro, R29.7.1, R29.7.6–R29.7.8, its supplier contracts.
- Elaboration: `lake env lean` on `Suggested.lean`: one warning, `declaration uses sorry`; the file is unchanged by this pull request.
- Automatic checks: all passed; the note on the bare `import Mathlib` is about form and raises no remark.
- Dependency check: `depcheck: 42 roadmaps, 154 edges, 0 problem(s)`; no UPWARD or CYCLE line. EllipticCurveModularity, the consumer, is after this roadmap in the merge order.
- Record: no layer, heading or Lean declaration removed, retitled or renumbered; the consequence of §2.1 for `W_θ` is kept as a remark in §2.1.
- Changes outside the folder: only `TauCetiRoadmap/EllipticCurveModularity/`, the pull request's own.
- Overlap check: read EllipticCurveModularityImaginaryQuadratic, EllipticCurveModularityImaginaryQuadraticPartII, EllipticCurveModularityPartIIGL2TypeAbelianVarieties; nothing shared by the change. Modularity over ℚ: this roadmap owns the general theorem §4.4; EllipticCurveModularity §R29.7.8 proves the case `K = ℚ` by another route, cross-referenced both ways. Of the open pull requests that change this roadmap, two merge cleanly and the third conflicts only outside this folder.

Source independence: 8 passages compared with 3 sources (LeHung26, OpenAI26, BCDT01), changed passages only, none shared; largest share LeHung26, about 18 of 55 locators; contents not compared (no layer added, removed or reordered); Silverman94 not read.

Research link: §4.4 is the totally real modularity theorem of Le Hung (2026, Theorem 1.1), extending Freitas–Le Hung–Siksek (2015, real quadratic fields) and Breuil–Conrad–Diamond–Taylor (2001, ℚ); §§2.4–2.5 are FLHS15 Theorem 3, which EllipticCurveModularity uses over ℚ; rests on the README overview and LeHung26 p.2.

Scope: mainstream mathematics — the change adds no section or target; its new citations are Silverman94 (Springer GTM 151, 1994, not opened) and BCDT01 (J. Amer. Math. Soc., per the running head of the author version). The headline rests on LeHung26, a 2026 draft, with refereed FLHS15 (Invent. Math. 201, 2015) and Kisin09 (Ann. of Math. 170, 2009).

## Not verifiable

- Silverman94, Chapter II, §§9–10: a published book behind the publisher's paywall, settled as cited by locator alone; not read.

## Source issues

- none

## For the human reviewers

- none
