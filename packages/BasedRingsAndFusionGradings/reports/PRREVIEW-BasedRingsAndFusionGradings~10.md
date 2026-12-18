# Review of BasedRingsAndFusionGradings (pull request #6418 at c55460b)

**Verdict:** accepted

**Summary.** Accepted: the 7 changed lines apply the small correction and the format note of the previous review (the Summary now names BraidedFusionAndModularData §4.7 as the consumer of §§4.1–4.2 in place of the PivotalSpherical clause, and the References match what the sections cite, with the journal data of Gelaki–Nikshych restored). No statement changed and `Suggested.lean` elaborates. There is no finding; there is one format note, not blocking, and one question for the author carried from the previous review. Three points are left for the human reviewers.

## N01 — The section list of the EGNO reference entry does not cover every EGNO locator the sections use

The entry (line 205) lists §§3.1–3.7, 4.9–4.10, 4.14 and 7.7. Section 0.2 also cites Proposition 4.5.4 and adjunction (7.5) of §7.1 (line 32), and 0.3 compares with the definition of §3.8. Adding §§3.8, 4.5 and 7.1 to the list would make it complete; nothing else depends on it.

## Questions for the author

- FusionArithmeticAndLifting §§2.2 and 2.5 list "BasedRingsAndFusionGradings §4.2" in their *Needs:* lines (lines 94 and 120 of that README) without saying what is used. If the cyclotomic character theorem was meant, the citation should be BraidedFusionAndModularData §4.7; if formal codegrees are meant, nothing changes. The two sections do not say which, so this could not be decided here.

## Previous findings

The previous review (of `3afc548`) had no finding; its small correction and format note are accounted for here.

- C01 — repaired: "BraidedFusionAndModularData §4.7 consumes §§4.1–4.2 for the categorical cyclotomic character theorem." No mention of PivotalSpherical remains in the README.
- N01 — repaired: EGNO entry "§§3.1–3.7, 4.9–4.10, 4.14 and 7.7"; [GN] "Advances in Mathematics 217 (2008), 1053–1071; numbering follows arXiv:math/0610726v2, §§4–5"; the Etingof–Nikshych–Ostrik 2005 entry is gone. (Three used sections missing: N01 above.)

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| Summary: "BraidedFusionAndModularData §4.7 consumes §§4.1–4.2 for the categorical cyclotomic character theorem" | BraidedFusionAndModularData §4.7 at this head (statement line 412, *Needs:* line 438) | §4.7 states the theorem on `TauCeti.SplitK0 C` and cites "BasedRingsAndFusionGradings §§4.1–4.2" for semisimplicity, irreducible characters and formal codegrees; 4.1–4.2 here state those | true | none |
| 4.2 formal codegrees (the statement the changed sentence cites) | `ℤ[C₂]` sign character; Fibonacci ring, both characters | `ℤ[C₂]`: `Σ χ(b)χ(b*) = 1+1 = 2`, Casimir `1·1+g·g` acts by 2; Fibonacci: `1+φ² = (5+√5)/2`, conjugate `(5−√5)/2 > 0`, product 5, sum 5: algebraic integers | true; needs only §4.1 | none |
| References: every removed entry is unused | EGNO §9.3; Etingof–Nikshych–Ostrik 2005 | occurrences of "9.3" in the README: 0; of "On fusion categories" or the Annals entry outside the removed line: 0; Ostrik codegrees still cited at 4.2 (Lemmas 2.3, 2.6) | true | none |

The rows for untouched statements stand as in the previous review, of `3afc548`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Summary | BraidedFusionAndModularData §4.7 | yes | yes | named as a consumer, not a supplier; it cites §§4.1–4.2 here; no *Needs:* line or contract of this roadmap names it |

- Source locators checked against the text: none new; the [GN] entry's journal data agree with the arXiv record read in the previous review; the numbering cited remains that of arXiv v2.
- Cross-roadmap citations resolved: the row above; inward citations of §4.2 (FusionArithmeticAndLifting §§2.2, 2.5; ModularDataClassificationCertificates) still land on a section that exists.
- Elaboration: `Suggested.lean` is unchanged since `3afc548` and elaborates with `sorry` the only warning (14 theorems); no sorry'd data, no `set_option`. The binder comparison and one-tactic probe of the earlier reviews stand.
- Dependency check: `depcheck: 42 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; none set aside. No change outside the pull request's own folders.
- Pull request text: no sentence about this folder is contradicted by the head ("16 based-ring targets": 16 sections; §4.2 supplied to ModularDataClassificationCertificates for formal-codegree integrality; §§3.5–3.6 consumed by FusionArithmeticAndLifting §0.4); the roadmap is new, so nothing is removed against the base.
- Overlap check: read PivotalSpherical, FiniteTensorAndExactModuleCategories, BraidedFusionAndModularData, FusionArithmeticAndLifting, FusionCategoriesOverArbitraryFields; categorical cyclotomic characters → BraidedFusionAndModularData §4.7; based-ring formal codegrees → this roadmap §4.2; nothing owned twice.

Source independence: changed passages only; 2 passages compared (the Summary sentence, the reference entries) with 2 sources (Gelaki–Nikshych, EGNO), none shared beyond titles and bibliographic data; largest share EGNO, 10 of 16 section source lines; no layer added, removed or reordered, so the arrangement stands as in the previous review: independent.

Research link: the ring-level theory behind Gelaki–Nikshych 2008 (universal grading, central series, Theorems 4.16 and 5.2, read) and Ostrik 2009 (formal codegrees), as collected in Etingof–Gelaki–Nikshych–Ostrik 2015, Chapter 3; BraidedFusionAndModularData §4.7 uses §§4.1–4.2 for the cyclotomic character theorem. Rests on the README's references and those texts.

Scope: mainstream mathematics — headline targets are in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Mathematical Surveys and Monographs 205, 2015 (title page read) and Gelaki–Nikshych, Advances in Mathematics 217 (2008) (arXiv record read); Ostrik's venue, Math. Res. Lett. 16 (2009), is as the README gives it. No cited work is by the pull request's author.

## Not verifiable

- The journal version of Gelaki–Nikshych was not read; the numbering checked is that of arXiv v2, which the README says it follows.
- The venue of Ostrik's paper was not confirmed from the publisher (the arXiv record carries no journal reference).

## Source issues

- none

## For the human reviewers

- Scope/licence: ten of the sixteen section source lines are to one textbook (EGNO, read from an author's page carrying the AMS notice).
- Arrangement: Layers 1–4 follow the order of EGNO §§3.2–3.7 with two merges; judged independent because the *Needs:* lines force Layers 0–3; the place of Layer 4 is not forced.
- Scope: §§0.3 and 2.3 (README lines 44 and 100) state "derived" generalisations that no cited source states (dual-positive rings; the module bound without duality). Their proofs were checked in an earlier review, but no refereed statement backs them; they are auxiliary, not headline targets.
