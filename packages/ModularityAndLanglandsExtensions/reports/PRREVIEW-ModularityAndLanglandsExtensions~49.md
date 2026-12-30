# Review of ModularityAndLanglandsExtensions (pull request #4629 at 84b73bd)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 22 changed lines since `47be388`. The change is eleven citation lines of the README: ten replace a citation of AutomorphicGaloisRepresentationsPartII Layer AG2.6 by its §§AG2.6.11–AG2.6.13, one replaces SerreModularityByCompatibleSystems Layer S7 by its §§S7.6 and S7.7; each was resolved at this head and the cited section states what the line uses. No statement, Check, heading or Lean declaration changes, and the description's sentences that bear on this folder hold. There is no finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review, of `5ec944d`, had no finding. Its two small corrections:

- C01 (§1.2 cited AutomorphicFormsOnReductiveGroups §5.8 and an anchor `#anemic-eigensystems`) — repaired: the body of §1.2 (line 172) and its needs line (line 205) now read "AutomorphicFormsOnReductiveGroups §5.8a", and that README has "### 5.8a Universal anemic presentation and eigensystems"; the anchor is gone from this README.
- C02 (the needs lines of §§5.7 and 5.8 cited EnhancedDerivedSheaves "E5") — repaired: line 2754 reads "EnhancedDerivedSheaves §§E0.2, E0.4 and E5:presentability.1" and line 2796 "EnhancedDerivedSheaves §§E0.4 and E5:presentability.1".

Both repairs are in the text of `main` that the head merged; the 218 lines changed since `5ec944d` are `main`'s except the eleven lines above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Headline §4.34 `satoTate_elliptic` (unchanged; the contracts line the change edits names its carriers) | `f=1`; `f=cos` | `(2/π)∫₀^π sin²θ dθ=(2/π)(π/2)=1`; `(2/π)∫₀^π cosθ sin²θ dθ=(2/π)[sin³θ/3]₀^π=0` | a probability measure with mean of `cos θ_p` zero; elaborated type carries `[E.IsElliptic]` and `¬E.HasGeometricCM` | none |
| §5.7 ← AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | names the lines use, counted in each section's text | AG2.6.11: `relativePeriodChart` 1, `relativeFarguesFontaineCurve` 1, `relativeDegreeOneDivisor` 1, `Div¹` 1. AG2.6.12: `BunG` 15, `newtonStratum` 1, `DLisBunG` 2, `HeckeModification` 1, `HeckeFunctor` 2 | each used name is stated in the cited section | none |
| §§5.8–5.9 ← AutomorphicGaloisRepresentationsPartII §AG2.6.13 | the same | `parameterStack` 3, `geometricSpectralAction` 3, `excursionOperator` 1, `semisimpleParameter` 1, "finite-wild" 2, `π₀Z(G)` 4, "compactly supported" 1 | stated there; AG2.6.14 is the next heading, so none spills over | none |
| Boundary sentence ← SerreModularityByCompatibleSystems §§S7.6, S7.7 | headings and statements at this head | S7.6: Khare's weight-one descent from infinitely many primes, level `N′∈{N,5N}`; S7.7: odd irreducible `ρ:G_ℚ→GL₂(ℂ)` is `ρ_f`, `f` of weight one | "rational weight-one descent and odd Artin modularity" is what the two state | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §5.7 | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12 | yes | yes: relative curves, charts and degree-one divisors; bundle strata, lisse categories and the Hecke action | changed |
| §5.7 | EnhancedDerivedSheaves §§E0.2, E0.4 and E5:presentability.1 | yes | yes | clause as on `main` |
| §5.7 | SmoothRepresentationsOfLocalGroups Layer SR.0d | yes, the layer on the derived smooth category | yes: the unbounded derived category of smooth representations, its dg enhancement and compact generators | clause as on `main` |
| §5.8 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes: the parameter stack, its torsor and perfect generation | changed |
| §5.8 | EnhancedDerivedSheaves §§E0.4 and E5:presentability.1; LanglandsParameterStacks, SmoothRepresentationsOfLocalGroups, ReductiveGroupsPartII, ClassFieldTheory items | yes | as on `main` | clauses as on `main` |
| §5.8 | SchemeAndStackFoundations §1.21 | yes, the section on quotient stacks, at this head (the pull request only appends to that roadmap) | yes: quotient stacks of groupoids and of group actions with their atlas | clause as on `main` |
| §5.9 | AutomorphicGaloisRepresentationsPartII §AG2.6.13 | yes | yes: the geometric spectral action, excursion operators, semisimple parameters | changed |
| §5.9 | EnhancedDerivedSheaves E5:presentability and E5:abstract | yes, both layers | yes | clause as on `main` |
| Exact supplier contracts | AutomorphicGaloisRepresentationsPartII §§AG2.6.11, AG2.6.12, AG2.6.13; SerreModularityByCompatibleSystems §§S7.6 and S7.7 | yes | yes | changed |

- The change against the merge base: 11 lines of the README replaced by 11 (lines 2711, 2725, 2754, 2758, 2796, 2802, 2832, 2903, 2921, 2977, 3195), each a citation token only; all layers and items of the merge base are kept, and `Suggested.lean` and `metadata.toml` (`core = true`) are unchanged.
- Cross-roadmap citations resolved at this head: 5 ids of the changed lines, and the 2 suppliers of the earlier C01 and C02. AutomorphicGaloisRepresentationsPartII is unchanged by this pull request; SerreModularityByCompatibleSystems is changed by it and keeps the headings S7.6 and S7.7.
- Source locators checked against the text: none; the seeded sample (15 targets) lies outside the changed passages, and the README flags no locator as unverified.
- Library declarations opened: none; the 3 declarations of `Suggested.lean` are unchanged and their elaborated types are as in the earlier reviews.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: the `sorry` at line 65 is the only warning. Dependency check: `depcheck: 168 roadmaps, 1206 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check, run from the content repository's script against `main`: `0 CYCLE, 0 UNRESOLVED, 0 HELD, 0 NO-NEEDS, 0 UNSECTIONED, 0 SLUG; 0 errors`.
- The pull request's text against this head: the title describes the pull request as a whole; for this folder "In the other changed READMEs only citations change, or names and numbers that belong to one" is exact. "91 READMEs and 15 `Suggested.lean` files" and one classification file agree with the diff against `main`. "2470 sections … 2422 editorial and 48 strengthened" agrees with the record file as counted (85 roadmap entries totalling 2422 sections, 48 section entries); this roadmap's entry is 3 sections, editorial.
- Other open revisions of this README: one, which merges cleanly with this head. No id this README cites is dropped by an open pull request, and this change drops none.
- Filed text: none found.

Overlap check: read AutomorphicGaloisRepresentationsPartII, ModularityAndLanglandsExtensionsPartII, PotentialAutomorphyInfrastructurePartII; nothing shared. The change adds no object; the relative curves, Hecke categories, parameter stack and spectral action its lines cite are stated once, in AutomorphicGaloisRepresentationsPartII §§AG2.6.11–AG2.6.13, and this roadmap owns only the comparisons of §§5.7–5.9.

Source independence: changed passages only. The 11 changed lines swap supplier ids and add no prose, so 0 passages were compared with 0 sources. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: the headlines are Sato–Tate for non-CM elliptic curves over ℚ (Barnet-Lamb–Geraghty–Harris–Taylor, 2011), symmetric powers to rank five (Newton–Thorne, 2020–2022) and Ramanujan for Bianchi forms (Boxer–Calegari–Gee–Newton–Thorne, 2023). The changed §§5.7–5.9 compare with Fargues–Scholze's geometrization. Rests on the README summary and its sources.

Scope: mainstream mathematics — number theory. Sato–Tate: Barnet-Lamb–Geraghty–Harris–Taylor, Publ. RIMS 47 (2011), verified on the publisher's page. Symmetric powers: Newton–Thorne, Publ. IHÉS 134 (2021), and Bianchi Ramanujan: Boxer–Calegari–Gee–Newton–Thorne, arXiv "accepted version"; venues as the README gives them, not opened. No cited work is the pull request author's. The pinned library already proves a conditional form of §4.34.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made, so the kinds the pull request's record under `goals/fingerprint-changes/` gives were not checked; only its counts were compared with the description.
- The Khare–Wintenberger locators of the supplier sections S7.6 and S7.7 and the Fargues–Scholze locators of §§5.7–5.9: the texts are not in the sources cache, and the change touches no locator.
- The description's sentences about the other changed folders: each is read in that folder's own review.

## Source issues

- none

## For the human reviewers

- none
