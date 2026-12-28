# Review of AdelicImagesAndModularCurves (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `ff00df2`; `README.md`, `Suggested.lean` and `metadata.toml` of the folder are those of `ff00df2`, and this round read the pull request's title and description against the head. The description's paragraph on this roadmap agrees with the head. No finding; one small correction, to two counts in the description that the classification file at this head no longer bears out; no format note; nothing is left for a human to decide.

## C01 — The description's counts of changed fingerprints are one short of what the classification file at this head records

A reader who checks the description against `goals/fingerprint-changes/section-remaining-layers.toml` finds another total. The description says: "The change alters the fingerprint of 2468 sections in 86 roadmaps … 2420 editorial and 48 strengthened." At this head the file has 85 roadmap entries, all editorial, whose `sections` counts sum to 2421, and 48 section entries, all strengthened: 2469 in all, in 86 roadmaps (the 85, and ModularIwasawaMainConjecturesPartII, which has a section entry only). The difference is the entry of EffectiveClassNumbers, whose count went from 9 to 10 since `ff00df2`.

The text that would be right: "alters the fingerprint of 2469 sections in 86 roadmaps" and "2421 editorial and 48 strengthened". The split of the 48 (37 and eleven) is unaffected. This concerns the pull request's text only, not this roadmap's folder.

## Previous findings

The previous report, of `ff00df2`, has no finding, small correction or format note to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 7.4, class 5 step, which the description's paragraph cites: `χ² = χ̄_ℓ` on tame inertia has no solution `χ` with digits in `{0, 1}` (no statement changed) | level `n = 1`, `ℓ = 5`; level `n = 2`, `ℓ = 5` | `n = 1`: `χ = θ^a`, `a ∈ {0, 1}`, `2a ∈ {0, 2}`, `χ̄_ℓ = θ¹`, mod 4: no match. `n = 2`: `2a ∈ {0, 2, 10, 12}`, `χ̄_ℓ` exponent `6`, mod 24: no match | no solution, as 7.4 says | none |

The rows for the untouched statements stand as in the previous review, of `ff00df2`.

No section of the README changed since `ff00df2`, so no supplier citation of a changed section is to be tabulated. The sections the description's paragraph on this roadmap names, and those of two supplier READMEs the pull request changed since `ff00df2`, were resolved again at this head:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.4 | EffectiveDiophantineMethods §§3.30–3.31 | yes | yes | headings "Rational points of the genus-two model of `X₁(16)`" and "… `X₁(18)`" |
| 6.4 | KatoEulerSystems §7.9 | yes | yes | "Finiteness of Selmer groups over abelian fields" |
| 6.4 | EllipticCurveModularityPartII §§5.0b, 6.0d | yes | yes | that README changed since `ff00df2`; both headings stand |
| 3.4 | SerreModularityByCompatibleSystems §S6.3 | yes, at this head | yes | that README changed since `ff00df2`; "Serre's modularity conjecture, strong form" stands |
| 7.4 | FaltingsFinitenessAndIsogenyTheorems R28.1.4, R28.6.7 | yes | yes | unchanged |
| 7.4 | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.1.32 | yes | yes | unchanged |
| 7.4 | AbelianSchemesAndArithmeticModuli §A3.2 | yes | yes | unchanged |
| 7.4 | NeronModelsAndSemistableAbelianVarieties §§1.9, 5.0a | yes | yes | unchanged |

- The change since `ff00df2`: none in the folder (0 lines). The folder's change against the merge base `b25317f` is `README.md` and `Suggested.lean` (97 insertions, 86 deletions), as at `ff00df2`.
- Pull request text. Title "Divide the remaining large layers into sections". The paragraph "AdelicImagesAndModularCurves: all four. …" against this head: no `gap:` token, no "must provide" and no `### Supplier gaps` heading in the README or the Lean docstrings; 6.4 cites EffectiveDiophantineMethods §§3.30–3.31 with the rank data as hypotheses, and KatoEulerSystems §7.9 at level 25; `### 7.4` opens by saying it belongs to ArithmeticGaloisRepresentations Layer 7. The three citations of SerreModularityByCompatibleSystems narrowed from Layer S6 to §S6.3 fall under the description's sentence on citations of a single section. No section, headline or declaration of this roadmap is removed. The closing count holds: against `main` 91 `README.md` files, 15 `Suggested.lean` files and the classification file. The fingerprint counts are C01.
- Changes outside the folder: every changed file is a `README.md` or a `Suggested.lean` in a folder that is the pull request's own, or its fingerprint-change record.
- Record: 8 layers at the merge base and 8 at the head; none removed, retitled or added; one heading removed (`### Supplier gaps`, a list of gaps, not a layer item) and `### 7.4` added.
- Source locators checked: 0 new; no sampled target lies in a changed passage, and the README flags no locator as unverified.
- Library declarations opened: none new.
- Dependency check: `depcheck: 170 roadmaps, 1027 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: every check passed on this head; the bare `import Mathlib` note is about form. `lake env lean` on `TauCetiRoadmap/AdelicImagesAndModularCurves/Suggested.lean`: exit 0, 25 `declaration uses sorry` warnings, no other warning, no error.
- Filed text: none found.

Overlap check: read CanonicalModelsAndGonality, NoncongruenceModularForms, ArithmeticGaloisRepresentations; owners as in the previous review (gonality and models of `X_H` — CanonicalModelsAndGonality; Tate modules and open-image predicates — ArithmeticGaloisRepresentations §§6.1, 6.4; the large residual image of abelian surfaces with `End = ℤ` — this roadmap's 7.4, which says where it belongs). Nothing new is shared. One other open pull request changes this folder and the two heads merge cleanly; no id this README cites is dropped by an open pull request, and this pull request drops no id of this roadmap that another cites. The ids that this and other open pull requests both add (AdicSpacesPartII §R0.23; ReductiveGroups §3A.8; SchemeAndStackFoundations §§0.32–0.34) are in other folders; this README cites none of them, and the description says that the second to merge renumbers.

Source independence: changed passages only; no passage of the README or of `Suggested.lean` changed, so 0 passages compared. Contents not compared, since no layer is added, removed or reordered; locator shares not recounted.

Research link: the roadmap is the group theory and arithmetic behind Serre's open image theorem (Serre 1972), its analogue for abelian surfaces (Serre 1986; Dieulefait 2002), the image classifications over `ℚ` of Rouse–Sutherland–Zureick-Brown (2022) and Zywina (2022), and Mazur's torsion theorem (1977). Rests on the README Summary and References.

Scope: mainstream mathematics — Serre, Invent. Math. 15 (1972) and Mazur, Publ. Math. IHÉS 47 (1977), venues read in the journal scans; Rouse–Sutherland–Zureick-Brown, Forum Math. Sigma 10 (2022) and Dieulefait, Experiment. Math. 11 (2002), venues as the README gives them, arXiv texts read. No cited author is the pull request author.

## Filed text

Filed text: none found.

## Not verifiable

- The kinds the pull request's fingerprint-change record gives: the fingerprint report could not be made for this head, so whether each entry is rightly editorial or strengthened was not checked. C01 compares the description with the counts the record itself gives, nothing more.
- Bray–Holt–Roney-Dougal 2013, Table 8.12 (cited by 7.3, untouched): not in the sources at hand, as in the previous review.
- The venues of Rouse–Sutherland–Zureick-Brown and of Dieulefait were not read on the publishers' pages; the texts at hand are their arXiv versions.
- The part of the description after its merge-order block, and the generated merge-order block itself, are outside the check of the text.

Automatic checks set aside as false positives: the listing of names found nowhere reports eighteen dotted names such as `ec.complex_multiplication` as Lean names, which are identifiers of LMFDB knowls and columns quoted in code font, and `GL2Subgroup.dickson_projectiveImage`, which is a target of ArithmeticGaloisRepresentations cited as such, not a library declaration. The listing of elaborated signatures reports one definition as having lost a section binder; it is `adelicTateModule`, whose type mentions neither hypothesis, and the theorem about it carries both.

## Source issues

- none

## For the human reviewers

- none
