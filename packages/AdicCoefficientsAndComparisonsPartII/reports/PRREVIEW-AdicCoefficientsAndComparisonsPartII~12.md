# Review of AdicCoefficientsAndComparisonsPartII (pull request #5289 at faf2a9e)

**Verdict:** accepted

**Summary.** Accepted with no findings. The one line changed since the last reviewed head deletes the stale pointer to the removed finite-type factorization contract from the Dependencies of Layer PA.0, which now agree with the *Needs:* lines of the layer. The title and the sentences of the description about this roadmap were read against the head and are true of it. No small correction; one format note carried over and one question about the description, neither blocking; nothing is left for a human to decide.

## N01 — The proviso on strict localizations is always met

The contract on LefschetzPencilsAndVanishingCycles §0.16 restricts the strict-localization instance to quasi-excellent strict local rings (line 1724), while the route of §PA.4.4 (line 949) lists strict localizations without proviso. For the X of §PA.4.4 the proviso always holds, since quasi-excellence is stable under strict henselization (ilo14, Exposé I, §8); a clause saying so would remove the apparent mismatch.

## Questions for the author

- About half of this folder's change against main (some 60 places in the README) replaces locators into a text extraction, of the form "temkin17 line 970" or "ilo14 line 7288", by the sources' own section and printed-page numbers, or drops them where the printed locator already stood. The part of the description I could read (it was cut before its end) does not mention this for AdicCoefficientsAndComparisonsPartII. Does the remainder say so? If not, one sentence would: "In AdicCoefficientsAndComparisonsPartII the source locators are given by section and printed page only."

## Previous findings

- none: the previous report (of `4afc439`) had no findings. Its small correction and format note:
- C01 (Layer PA.0 Dependencies name the deleted factorization contract) — repaired: line 349 now lists for SchemeAndStackFoundations only "§§0.9, 0.16–0.21", "§§4.11–4.20" and "§0.9, noetherian approximation and finite-presentation descent"; no "factorization contract" remains in the README.
- N01 (strict localizations) — not repaired: the route of §PA.4.4 is unchanged (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Layer PA.0 Dependencies (line 349) against the layer's *Needs:* lines | Every cross-roadmap item of the *Needs:* lines above line 349 | *Needs:* cite SchemeAndStackFoundations §§0.9, 0.16–0.21 (6 lines), §§4.11–4.20 (8), §0.9 approximation (1), StableReduction Layers 2 (4) and 4 (3); Dependencies list the same five | Agree; deleted item cited by no *Needs:* line | None |
| §PA.0.6 (flattening by U-admissible blow-up), the statement the changed line serves | *Needs:* line 209; route line 203 | Route uses Stacks 0815 and the proof of 081R on affine pieces in opens of `A^n_S`; no factorization through a closed immersion appears in route or *Needs:* | Dependencies now match | None |
| Description: "4 more declarations are settled in their consumer"; title "Close 54" | Bullets of the description | 35 + 2 + 4 + 6 + 4 + 1 + 2 = 54; head has no `gap:` token and no "must provide" in this README | True | None |
| Description: §PA.4.1, "every unit of `O_X` is among them" | Line 853 | README: sections of `M_{(X,Z)}` invertible in O_X are exactly O_X^×, since a unit of O_X is a unit on U | True of the head | None |
| Description: normality and function field "from Mathlib's normalization API … and Tau Ceti's `AlgebraicGeometry.Scheme.Hom.isNormalScheme_normalization`" | Line 1661; the two declarations at the pins | Tau Ceti instance in `TauCeti/AlgebraicGeometry/Normalization/Normal.lean`, namespace `AlgebraicGeometry.Scheme.Hom`, needs affine f, locally noetherian normal source; Mathlib `integralClosure.isFractionRing_of_finite_extension` in `Mathlib/RingTheory/Localization/Integral.lean` | Both exist; hypotheses met by Spec L → X | None |
| Description: citations of LocalFieldsRamificationPartII §0.4, LefschetzPencilsAndVanishingCycles §§0.13, 0.16 | Lines 660, 949, 955, 1648, 1724, 1726 | All three cited at the head in *Needs:* lines and in the supplier contracts | True | None |

The rows for untouched statements stand as in the previous review, of `4afc439`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer PA.0 Dependencies | SchemeAndStackFoundations §§0.9, 0.16–0.21; §§4.11–4.20; §0.9, noetherian approximation and finite-presentation descent | yes, on main (§0.9 "Limits of schemes, Noetherian approximation and spreading out") | yes, as in the previous review | item deleted only; no citation added |
| Layer PA.0 Dependencies | StableReduction Layer 2; Layer 4 | yes, on main | yes, as in the previous review | unchanged |

- Incremental re-review of 2 changed lines since `4afc439` (1 insertion, 1 deletion, README only): one item deleted from the Dependencies paragraph of Layer PA.0. Layers: 7 at the merge base, 7 at the head; no heading and no Lean declaration added, removed or restated.
- Source locators checked against the text: none; the changed line carries no locator. Seeded sample: the sampled targets of Layer PA.0 (0.1, 0.8, 0.9, 0.10) lie in the layer of the changed line but their text and *Needs:* lines are unchanged; no sampled target falls in the changed passage.
- Library declarations opened: 2 (the Tau Ceti normalization instance and the Mathlib fraction-ring theorem named in the description and at line 1661).
- Cross-roadmap citations resolved: the 5 of the changed paragraph (table above).
- Pull request text: the title and the two bullets on this roadmap read against the head and against the folder's change from main (270 lines, README only); every sentence about this roadmap holds. It revises a roadmap on main; no section, headline or declaration is removed, no supplier added or dropped.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisonsPartII/Suggested.lean` exits 0; the only warnings are two `sorry` (lines 127, 137); 6 declarations, unchanged.
- Automatic checks: all passed on this head. Dependency check output: `depcheck: 35 roadmaps, 152 edges, 0 problem(s)`; no UPWARD or CYCLE line. Files changed outside the folder since `4afc439` lie in CohomologyComparisonsPartII and EnriquesSurfacesAndIntegralNonexistence, folders of this pull request with reviews of their own. AlgebraicModuliForArithmeticGeometry §7.10.3, added by three pull requests (the second to merge renumbers its addition and its citations), is not cited by this roadmap.

Overlap check: read LocalUniformization (main), ToroidalSemistableReduction (main), LogicAndDefinabilityInNumberTheoryPartII (main); nothing shared with the change, which deletes one item of a dependency list; the owners recorded in the earlier reviews stand.

Source independence: changed passages only; 1 changed passage (a list of dependencies, no prose from a source) compared with 0 sources, none shared; largest share ilo14, as in the previous review; no layer added, removed or reordered, so contents not compared.

Research link: Layers PA.2–PA.6 lead to desingularization by char(X)-alterations (Temkin 2017) and Gabber's prime-to-ℓ alteration theorem (Illusie–Laszlo–Orgogozo 2014), used by Jannsen (2016) and Dittmann–Pop (2023); rests on the README's summary and temkin17 §§2–3.

## Not verifiable

- The end of the pull request's description, which was cut in the copy read; the check of the text covers the title and the part before the cut.

Automatic checks set aside as false positives: the citation lookup reported the generic-étaleness predicate on alterations named in the SchemeAndStackFoundations contract as found nowhere; it is declared in that roadmap's own `Suggested.lean`, which the lookup does not search.

## Source issues

- none

## For the human reviewers

- none
