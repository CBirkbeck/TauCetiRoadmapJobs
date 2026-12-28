# Review of ModularityAndLanglandsExtensions (pull request #4629 at 5ec944d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `ff00df2`, so this round read the pull request's title and description against this head and re-resolved the citations of the pull request's own eleven lines. Those lines (AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13 and SerreModularityByCompatibleSystems §§S7.6–S7.7) still resolve and state what is used, and every sentence of the description that bears on this folder holds. There is no finding. Two small corrections are carried from the previous review, neither blocking; nothing is left for a human to decide.

## C01 — Untouched text: §1.2 cites AutomorphicFormsOnReductiveGroups §5.8 and an anchor `#anemic-eigensystems` for the shared eigensystems, which are that roadmap's §5.8a

A reader who follows the link in the body of §1.2 (README line 172) or the needs item "AutomorphicFormsOnReductiveGroups §5.8/anemic-eigensystems" (line 205) reaches §5.8, "Residual and torsion Hecke eigenclasses", or no anchor at all: that README has no `anemic-eigensystems` anchor at this head, and the anemic eigensystems with their agreement relation are defined in §5.8a, "Universal anemic presentation and eigensystems", with the Galois eigensystems in §5.8b. The smallest change is to cite §§5.8a–5.8b and link the heading of §5.8a. The pull request does not change this text, which is `main`'s; it is for a separate pull request.

## C02 — The needs lines of §§5.7 and 5.8 cite EnhancedDerivedSheaves "E5" for stable categories and Ind-completion, which that roadmap states in §E0.4 and Layer E5:presentability

EnhancedDerivedSheaves has no layer called E5 alone: at this head its layers are E5:abstract, E5:presentability, E5:descent, E5:spectra-comparison and E5:animation. Compact generation and Ind-completion are its §E5:presentability.1 and stability is its §E0.4; the needs line of §5.9 already cites "E5:presentability and E5:abstract". The pull request rewrites the first citation of these two lines and leaves this clause as `main` has it. The smallest change is "EnhancedDerivedSheaves E0 and E5:presentability" in the needs line of §5.7 (line 2719) and "EnhancedDerivedSheaves §E0.4 and E5:presentability" in that of §5.8 (line 2761).

## Previous findings

The previous review, of `ff00df2`, had no finding (no R item). Its small corrections:

- C01 — not repaired: "AutomorphicFormsOnReductiveGroups §5.8/anemic-eigensystems" still stands at lines 172 and 205; untouched text, carried as C01.
- C02 — not repaired: "EnhancedDerivedSheaves E0 and E5" (line 2719) and "EnhancedDerivedSheaves E5, stable categories and Ind-completion" (line 2761) still stand; carried as C02.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Headline §4.34 `satoTate_elliptic` (unchanged; the contracts line the pull request edits names its carriers) | `f=1`; `f=cos` | `(2/π)∫₀^π sin²θ dθ=(2/π)(π/2)=1`; `(2/π)∫₀^π cosθ sin²θ dθ=(2/π)[sin³θ/3]₀^π=0` | probability measure with mean of `cos θ_p` zero; elaborates with `[E.IsElliptic]` and the non-CM hypothesis | none |
| §§5.7–5.9, contracts ← AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13 (the pull request's lines) | headings at this head | AG2.6.11 "Relative Fargues–Fontaine curves and degree-one divisors", AG2.6.12 "Bundle strata, lisse categories and the geometric Hecke action", AG2.6.13 "The parameter stack and geometric spectral action": the three titles the lines quote | resolve | none |
| Boundary sentence ← SerreModularityByCompatibleSystems §§S7.6, S7.7 (the pull request's line) | headings at this head | S7.6 "Khare's weight-one descent"; S7.7 "Odd Artin representations come from weight one" | resolve; the one line that folder changed since `ff00df2` is a needs line of another section | none |
| §1.2 ← AutomorphicFormsOnReductiveGroups §5.8 | headings and anchors at this head | §5.8 is torsion eigenclasses; eigensystems are §5.8a; no `anemic-eigensystems` anchor | wrong pointer (untouched) | C01 |
| §§5.7, 5.8 ← EnhancedDerivedSheaves "E5" | layer headings at this head | five layers `E5:…`, none `E5` alone; Ind-completion is §E5:presentability.1, stability §E0.4 | imprecise pointer | C02 |

The rows of the previous reviews for untouched statements stand as in the previous review, of `ff00df2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.7 | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes: relative curves and degree-one divisors; bundle strata, lisse categories and the Hecke action | the pull request's |
| §5.7 | EnhancedDerivedSheaves E0 and E5 | E0 yes; no layer "E5" alone | Ind-completion is §E5:presentability.1 | C02 |
| §5.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes: the parameter stack | the pull request's |
| §5.8 | EnhancedDerivedSheaves E5 | as above | C02 | clause as on `main` |
| §5.8 | LanglandsParameterStacks, SmoothRepresentationsOfLocalGroups, SchemeAndStackFoundations, ReductiveGroupsPartII, ClassFieldTheory items | yes | as in the previous review | clauses as on `main` |
| §5.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes: the geometric spectral action and excursion operators | the pull request's |
| §5.9 | EnhancedDerivedSheaves E5:presentability and E5:abstract | yes, both layers | yes | clause as on `main` |
| Exact supplier contracts | AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13; SerreModularityByCompatibleSystems §§S7.6, S7.7 | yes | yes | the pull request's |

- Change since `ff00df2`: 0 lines in the folder. Against the merge base the pull request changes 22 lines of the README (eleven citation lines), no heading, statement, Check or Lean declaration; all 6 layers of the merge base are kept.
- Cross-roadmap citations resolved at this head: the 5 ids of the pull request's lines, and the two suppliers of C01 and C02. Of the folders changed outside since `ff00df2`, AutomorphicFormsOnReductiveGroups and SerreModularityByCompatibleSystems are suppliers here; their changes (needs lines of other sections) move no id this README cites, and no changed line elsewhere cites this roadmap.
- Source locators checked against the text: none; the seeded sample (15 targets) lies outside the changed passages, and the README flags no locator as unverified.
- Library declarations opened: none; `Suggested.lean` is unchanged (3 declarations, elaborated types as in the previous review).
- Automatic checks: all passed. Elaboration of `Suggested.lean`: the `sorry` at line 65 is the only warning. Dependency check: `depcheck: 160 roadmaps, 1148 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against b25317fa05fd (CYCLE, UNRESOLVED and HELD block)`.
- The pull request's text against this head: the title describes the pull request as a whole; for this folder the sentence of **Citations** ("In the other changed READMEs only citations change, or names and numbers that belong to one") is exact. "91 READMEs and 15 `Suggested.lean` files" and the classification file agree with the diff against `main` (91, 15, one record file). "2469 sections in 86 roadmaps … 2421 editorial and 48 strengthened" agrees with the record file as counted (85 roadmap entries totalling 2421 sections, 48 section entries, 86 roadmaps named); this roadmap's entry there is 3 sections. `metadata.toml` has `core = true`.
- Other open revisions of this README: one, which merges cleanly with this head.
- Filed text: none found.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII (scope sections as in the previous reviews; the folder adds no object); nothing shared. The relative curves, Hecke categories, parameter stack and spectral action that the pull request's lines cite are stated once, in AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13, and this roadmap owns only the comparisons of §§5.7–5.9.

Source independence: changed passages only. The folder has no changed passage since `ff00df2`, and the pull request's 11 lines swap supplier ids and add no prose, so 0 passages were compared. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the headlines are Sato–Tate for non-CM elliptic curves over ℚ (Barnet-Lamb–Geraghty–Harris–Taylor, 2011), symmetric powers to rank five (Newton–Thorne, 2020–2022) and Ramanujan for Bianchi forms (Boxer–Calegari–Gee–Newton–Thorne, 2023). The changed §§5.7–5.9 compare with Fargues–Scholze's geometrization. Rests on the README summary and its sources.

Scope: mainstream mathematics — number theory. Sato–Tate: Barnet-Lamb–Geraghty–Harris–Taylor, Publ. RIMS 47 (2011), verified on the publisher's page. Symmetric powers: Newton–Thorne, Publ. IHÉS 134 (2021), and Bianchi Ramanujan: Boxer–Calegari–Gee–Newton–Thorne, arXiv "accepted version"; venues as the README gives them, not opened. No cited work is the pull request author's. The pinned library already proves a conditional form of §4.34.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the head conflicts with the branch it merges into, so there is no merge to check), so the kinds given in the pull request's record under `goals/fingerprint-changes/` were not checked; only its counts were compared with the description.
- The Khare–Wintenberger locator under "Field and weight boundaries" and the Fargues–Scholze locators of §§5.7–5.9: the texts are not in the sources cache, and the change does not touch these locators.
- The journal of Newton–Thorne II and of Boxer–Calegari–Gee–Newton–Thorne: the arXiv pages say "accepted version" without naming the journal.
- The description's sentences about the other changed folders: each is read in that folder's own review.

## Source issues

- none

## For the human reviewers

- none
