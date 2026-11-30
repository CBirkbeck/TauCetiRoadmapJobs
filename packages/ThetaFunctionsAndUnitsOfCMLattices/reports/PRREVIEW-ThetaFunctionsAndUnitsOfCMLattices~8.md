# Review of ThetaFunctionsAndUnitsOfCMLattices (pull request #3298 at ec29acc)
Folder: `TauCetiRoadmap/ShortGRH/ThetaFunctionsAndUnitsOfCMLattices/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 4 lines changed since `f49cfb2`, and a check of the pull request's title and description against this head. The one small correction of the previous review is repaired: Milne's definition of `art` is now cited at p. 76, where it is. The title and the description agree with the head (22 comparison layers, 122 sections, 243 paragraphs *In standard terms*, the suppliers Layer 6 adds), except for one section number. No finding: accepted, with one small correction to the description and no format note. The texts that could not be read are again left to the human reviewers.

## C01 — The description gives §5.4 as Kronecker's limit formula; it is §5.1

In "Three citations that were not dependencies", the description says of DivisibilityOfThetaDerivatives 4.2: "It uses the form with a unit, ThetaFunctionsAndUnitsOfCMLattices §§5.2, 5.5, which the family proves from Kronecker's limit formula (its §5.4)." A reader who opens §5.4 of this roadmap finds "The Chowla–Selberg formula as a class mean" (README line 1112); Kronecker's first limit formula is §5.1 (line 971). The route is 5.1 → 5.4 (b) → 5.5: the *Needs:* line of 5.4 names 5.1 and that of 5.5 names 5.4. The parenthesis would be right as "(its §5.1, through the class mean of its §5.4)".

## Previous findings

- C01 — repaired: "Milne's `art` is the reciprocal of `art_K` (p. 76), so that his `s` is `κ^{−1}`" (line 1450), and in the references "9.17 (5.3, 6.5); p. 76 (6.5)" (line 1647). No other passage cites the page.

## Verified sound

| Statement | Instances tried | Roadmap side | Independent side | Result | Change |
|---|---|---|---|---|---|
| 6.5 Origin (changed clause): Milne's `art` against `art_K`, with its page | finite idele with a uniformiser at `𝔭`, `1` elsewhere | `art_K` sends it to the arithmetic Frobenius; so `art_K(κ) = σ` is Milne's `art(κ⁻¹) = σ`, `s = κ⁻¹`; page 76 | MilneCM line 3197, inside page 76 (lines 3183–3216): `art = rec⁻¹`; lines 3679–3680: prime element to inverse Frobenius | holds; page right | none |
| 6.5 (a), which the changed clause cites | `σ = Frob_𝔭`, `κ` that uniformiser | route: `Λ_{C^σ} = Ω_κ·κ⁻¹𝒪_K`, class of `𝔭⁻¹` | Milne 9.17 (line 3364, p. 80) with `s = κ⁻¹`, reflex norm the identity: lattice `κ⁻¹𝔞`; classical `σ(j(𝔞)) = j(𝔭⁻¹𝔞)` | holds | none |
| Description: counts | the 22 READMEs at this head | "22 roadmaps", "122 sections", "243" paragraphs | counted: 22 layers so titled, 122 `###` sections in them, 243 paragraphs opening **In standard terms.** | agrees | none |
| Description: suppliers of this folder | roadmap citations at head against the README at `30bd232` | EllipticCurves Layers 1, 3; ComplexMultiplicationAndExplicitReciprocity §§2.2, 5.1; ShimuraVarieties §5.10; ModularCurvesPartII §§1.1, 1.2, 1.4, 1.4a; ImaginaryQuadraticClassNumber §§2.2, 3.2; AnalyticNumberTheoryPartII §§4.12, 4.15 | the same list from the *Needs:* lines of 6.1–6.6 and "Results taken from other roadmaps"; at `30bd232` that list had ArithmeticDynamics only; all six on main | agrees | none |
| Description: "§§5.2, 5.5 … from Kronecker's limit formula (its §5.4)" | headings and *Needs:* of 5.1, 5.4, 5.5 | §5.4 named as Kronecker's limit formula | 5.1 is Kronecker's formula; 5.4 the class mean (needs 5.1); 5.5 needs 5.4 | section number off | C01 |

The rows of the previous review for the untouched statements stand as in that review, of `f49cfb2`.

- Source locators checked against the text, 3: MilneCM line 3197 (p. 76), lines 3679–3680 (p. 88), Theorem 9.17 at line 3364 (p. 80).
- Seeded sample: of its fifteen targets only 6.5 falls in the changed passages (rows above); the other fourteen are untouched since `f49cfb2`.
- Description, sentences about this folder, 7 read against the head: the bullet for Layer 6 (6.1; 6.2–6.4; 6.5; 6.6) against the six headings; "Weierstrass's times `exp(−s₂z²/2)`" against 6.1 (b); the supplier paragraph; "no Lean declaration is added, removed or restated" (the folder's `Suggested.lean` is unchanged against main); the citation of §§5.2, 5.5 (C01). The title's count is right. No heading or layer of the README at `30bd232` is removed or renumbered; Layer 6 is added.
- Cross-roadmap citations: none added or changed by the diff. This README cites no section that this pull request adds to another roadmap of the family.
- Changes outside the family's folders: none (`git diff --stat` against main, the family's folders excluded, is empty).
- Automatic checks: all passed on this head; my own run of the full gate reports only the pull request's other folders of the family as outside this folder. Dependency check output: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives only the warning that the declaration at line 47 uses `sorry`. The file is unchanged since `f49cfb2`, so the signature comparison and the one-tactic probes of the previous review stand.

Overlap check: read ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties (open revision), DivisibilityOfThetaDerivatives, ImaginaryQuadraticClassNumber, SpecialFunctionsJacobiElliptic; the change touches no owned object. As before: the class-mean Chowla–Selberg formula, owner ArithmeticVolumesAndIntegralFormsOnUnitaryShimuraVarieties §8.5, cited in 5.4; Siegel functions and Weber's cubic, owner ImaginaryQuadraticClassNumber §3.2, cited; the Hurwitz zeta function, owner AnalyticNumberTheoryPartII, cited; SpecialFunctionsJacobiElliptic, nothing shared.

Source independence: changed passages only. 2 passages compared with 1 source (the clause of the 6.5 Origin and the reference line against MilneCM lines 3197 and 3679–3680); none shared: the change is a page number. Largest share [ShortProof], 23 of about 55 locators; no layer added, removed or reordered, so the arrangement was not compared again. Not readable: Shimura 1971, Selberg–Chowla 1967, Siegel 1961.

Research link: Layer 6 states the route's results in the classical theory of CM elliptic curves: Siegel units (Kubert–Lang), the main theorem of complex multiplication (Shimura 1971; Milne 2020, Thm 9.17), Lerch's formula and the Chowla–Selberg formula (Selberg–Chowla 1967), which the family's zero-free-region argument uses. Rests on the README's summary, MilneCM and NISTDLMF.

## Not verifiable

- Shimura, *Introduction to the Arithmetic Theory of Automorphic Functions* (1971), Thm 5.4 (6.5): a book with no open copy.
- Selberg and Chowla, *On Epstein's zeta-function* (1967), and Siegel, *Lectures on Advanced Analytic Number Theory*, Ch. I, Thm 1 (6.6): not in the sources cache; untouched by this change.
- Silverman, *The Arithmetic of Elliptic Curves*, IV.1–IV.2 (6.4), and Kubert–Lang, *Modular Units* (6.3): books with no open copy; untouched by this change.

Automatic checks set aside as false positives: run by hand for this folder alone, the check for changes outside the folder lists the 26 files of the pull request's other 21 roadmaps of the family, which are the pull request's own.

## Source issues

- **Misprint** in MilneCM at Remark 9.11 (a), printed page 78: the source says that the isogeny is determined by an idele whose image under `rec` is the given automorphism; it should be its image under `art_E`, as in Theorem 9.10; affects nothing.

## For the human reviewers

- Three texts cited by Layer 6 could not be read: Shimura 1971 (6.5), Selberg–Chowla 1967 and Siegel 1961 (6.6). The wording was compared only with MilneCM and NISTDLMF; the mathematics was checked by computation in the review of `f49cfb2`.
