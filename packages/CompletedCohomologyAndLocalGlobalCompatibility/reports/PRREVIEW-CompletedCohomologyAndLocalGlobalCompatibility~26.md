# Review of CompletedCohomologyAndLocalGlobalCompatibility (pull request #5277 at 17a0a45)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `d686040` (0 lines), so this round read the title and the description, as they stand now, against this head. They describe the folder's change as it is: three new units §§5.13–5.15, three corrected sentences of §5.1, ArithmeticGaloisDuality §D7.5 as the supplier of §5.15, and the counts of the pull request (37 declarations, 35 units in 16 suppliers, 24 READMEs and four Lean files) agree with the diff. No finding and no small correction; one carried format note, not blocking. Nothing is left for a human to decide.

## N01 — EP 2.16 is a definition, not a lemma

In §5.13 (the statement, line 2437, and the source line, line 2446), "the rationality Lemmas 2.14–2.17" and "2.14–2.17" include EP Definition 2.16. "Lemmas 2.14, 2.15 and 2.17, with Definition 2.16" would be exact.

## Previous findings

The previous review (of `d686040`) had no finding and no small correction. Its one remark:

- N01 — not repaired: "the rationality Lemmas 2.14–2.17" stands in §5.13, and its source line reads "EP, Lemmas 2.3, 2.5, 2.6, 2.8 with its proof, 2.9 and 2.14–2.17"; it is N01 above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| Title: "Close 37 declared supplier gaps" | the description's own breakdown | 25 (new units) + 4 (sections on main) + 1 (pinned Tau Ceti) + 7 (stated in a consumer) = 37 | agree | none |
| Description: "35 new units in 16 supplier roadmaps" | the rows of its table of new units | 1+3+3+2+4+2+1+1+1+6+1+1+1+1+6+1 = 35; 16 rows | agree | none |
| Description: "README files (24) and four Lean files" | diffstat against the base | 28 files: 24 `README.md`, 4 `Suggested.lean` (EllipticCurveModularityPartII, IntegralIwasawaTheory, ModpRepresentationsOfGL2OverLocalFields, NoncommutativeAndEquivariantIwasawa); none outside `TauCetiRoadmap/` | agree | none |
| Description: "Nine existing sentences of suppliers are corrected" | its own list | 6 (IntegralIwasawaTheory 1, Polylogarithms 1, SelmerIwasawaCohomology 1, §5.1 here 3) + 1 (KatoEulerSystems) + 2 (DeformationAndDerivedPatchingAlgebra) = 9 | agree; the three of §5.1 are the three changed old lines of this folder's diff | none |
| Description: thirteen declarations of the Part II closed | its bullets | 10 cited (§5.13 twice, §5.14, §5.15; 2+1+1+1+1 in five other suppliers) + 3 stated in the consumer = 13 | agree | none |
| Description: "These 14 stay declared" | rows of its table | 14 rows | agree | none |
| Description: this folder's row "§§5.13–5.15" | folder diff against the base: 70 insertions, 5 deletions | headings added: §§5.13, 5.14, 5.15 and two supplier-contract subsections; no heading or Lean declaration removed; 7 layers at base and head | agree | none |
| §5.14, first Check (the description's note on §5.14 rests on it) | `n = 1`, `F = ℚ_5`, `x_Z(5) = [2]` | `2·3 = 6 ≡ 1 (mod 5)`, so `[2][3] = [1] = 1` and `[2]⁻¹ = [3]`; group element 5 acts by `[3]` on the specialisation, `[2]` on the dual; the untransposed reading gives `[2] ≠ [3]` | Check true and separates the two conventions | none |
| §5.14, second Check | `(g·f)(m) = f(g⁻¹m)`, c acting on M by `x_Z(c)⁻¹` | `c⁻¹` acts on M by `x_Z(c)`; `(c·f)(m) = f(x_Z(c)m) = x_Z(c)f(m)` | Check true; agrees with §5.14(1) and the corrected sentences of §5.1 | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `d686040`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.15 | ArithmeticGaloisDuality §D7.5 (*Local duality over finite and local coefficient fields*) | yes, on main, as a labelled statement inside §D7.5; this pull request does not change that folder | yes: for K finite over `ℚ_p` and κ a finite extension of `ℚ_p`, the pairing `Hⁱ(G_K, V) × H^{2−i}(G_K, V^∨(1)) → κ` is perfect | reread this round |
| §5.15 | LocalGaloisDeformationRings §1.18 | yes, at this head | yes: completed local ring at a closed point, power series ring when `H² = 0` | heading present; unchanged |
| §5.15 | LocalGaloisDeformationRings §3.4 | yes, at this head | yes: deformation ring of fixed type | heading present; unchanged |

- Source locators checked against the text: none new this round. Of the fifteen sampled targets none lies in a changed passage, since the folder did not change; the two Checks of §5.14 were recomputed because the description's note rests on that section. The README flags no locator as unverified.
- Library declarations opened: none; `Suggested.lean` is unchanged and declares no theorem (its docstring says why).
- Cross-roadmap citations resolved: 3 supplier units (above) and the Part II citations of §§5.13, 5.14 and 5.15 (5, 4 and 3 occurrences at this head).
- Record: 7 layers at the merge base and at the head; no layer or heading removed or retitled.
- Changes outside the folder: 27 files in the 23 other folders the pull request names as its own; none elsewhere. Since `d686040`: three READMEs (ArithmeticKTheoryPartII, EllipticCurveModularityTotallyReal, GL2ModularityLifting); this README cites none of the changed sections.
- Dependency check: `depcheck: 36 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: exit 0, no output.
- Pull request text: title and the description's prose read in full on the live text (the quoted copy is cut inside the note on §5.14), with its table of new units. Its paragraph on other open pull requests names #4628, #4629 and #5337, which edit this folder's README, with the rule "whichever merges second is rebased on the first"; none conflicts with this head in this folder. The generated shared-folders line for this folder lists #4628, #5417 and #5337 and not #4629; the stated rule covers it.

Overlap check: the scopes of GL2ModularityLifting, CompletedCohomologyPartII, CompletedCohomologyAndLocalGlobalCompatibilityPartII, PadicLocalLanglandsForGL2Qp and HilbertModularVarietiesAndShimuraCurvesPartII were read in the earlier reviews and the folder has not changed since; nothing shared. Local Tate duality over a finite extension of `ℚ_p` is owned by ArithmeticGaloisDuality and cited. The second §SR.5.4, of #4856, concerns SmoothRepresentationsOfLocalGroups, and the description names it: the second to merge renumbers its addition and its citations.

Source independence: changed passages only: none in the folder since `d686040`, so no passage was compared this round and no new source locator gives a share to report; arrangement not compared (no layer added, removed or reordered).

Research link: Layers 4–6 are Emerton's local–global compatibility (2011) and the patched-module support theorems of Caraiani–Emerton–Gee–Geraghty–Paškūnas–Shin (2016) and Emerton–Paškūnas (2020); §§5.14–5.15 are inputs of Böckle–Iyengar–Paškūnas's density of crystalline points (2023). Rests on the README's summary and on EP §§1–2, BIPD §§3–4.

## Not verifiable

- The description's claims about folders other than this one (that the four Lean files build, the conflicts it reports in other READMEs, the hypotheses of GL2ModularityLifting §§5.19–5.22) were not checked here; each folder has its own review.
- EP, CEGGPS, BIP, IYE, NAK14 and GABRIEL62 were not reopened this round: the sampled targets lie in text the earlier reviews read against them and that has not changed.

## Source issues

- **Misprint** in CEGGPS at §4.22, the paragraph before Corollary 4.26, p. 70: the source says Z acts by `ξ⁻¹` on the smooth category and by ξ on the compact one; it should be ξ on the smooth side and `ξ⁻¹` on the compact side for the group action, as its p. 67 implies; affects nothing.
- **Misprint** in EP at Lemmas 2.6 and 2.9, pp. 343–344: the source says that tensoring a capturing family with any finite-dimensional W preserves capture; it should require W ≠ 0, since the zero family captures no nonzero module; affects nothing.

## For the human reviewers

- none
