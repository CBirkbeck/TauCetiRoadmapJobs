# Review of PressureLawsAndTaggedPacketsPartV (pull request #8425 at aa68aba)
**Verdict:** accepted

**Summary.** Accepted: there are no findings, so this folder is ready for a human's final approval. The eight changed lines repair four of the previous review's small corrections (the supplier's statements named in words, the row congruence restored, the consumer line for Part VI, the description's sentence on `Suggested.lean`), and each repair is correct against the library and the cited roadmaps. Two small corrections remain, both on the description's validation paragraph, and one format note is carried; nothing is left for a human to decide.

## C01 — The description's validation paragraph says that the diff has no path outside the roadmap folder ("0 path(s)"), but the pull request changes two files of EntropyAndSourceCoding

The diff against main touches `TauCetiRoadmap/EntropyAndSourceCoding/README.md` (53 lines added) and `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean` (38 lines added), as the description's own paragraph on the supplier addition says three paragraphs earlier. A reader of the validation paragraph alone concludes that nothing outside the roadmap folder changes.

Replace the clause by: "outside the roadmap folder the diff changes only `TauCetiRoadmap/EntropyAndSourceCoding/README.md` and `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean`, where it adds §1.4 and its two Lean statements".

## C02 — The description says the build "succeeds with `sorry` as the only warning", but this roadmap's `Suggested.lean` gives no warning

The file declares nothing (the description says so itself), and it elaborates silently at this head: no `sorry`, no warning. The `sorry` warnings belong to the two theorems added to `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean`.

Write: "the targeted Lake build succeeds with no warning (the two statements added to EntropyAndSourceCoding's `Suggested.lean` elaborate with `sorry` as their only warning)".

## N01 — Carried: the added section 1.4 of EntropyAndSourceCoding cites Tao's paper and `ProbabilityTheory.IndepFun`, and neither is in that roadmap's lists

Its References has no entry for the paper, and its From Mathlib contract does not list `ProbabilityTheory.IndepFun`, which the section's Needs line and both added theorems use. One line in each list would do; that folder did not change since the previous review.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (no R01); its small corrections and format note are accounted for here.

- C01 — not repaired: deferred (D01)
- C02 — repaired: lines 122 and 515 now read "the first and second statements of EntropyAndSourceCoding §1.4" and "its first statement … its second statement", the words the added section's Route and Checks use.
- C03 — repaired: the description now reads "`Suggested.lean` states no declaration: none of the three headline theorems is statable at the pins, and its docstring names what each one lacks".
- C04 — repaired: line 425 now says the output of order m "is congruent modulo η to a^m times the output of order 0 whenever x is congruent modulo η to a·p", with congruence defined through 2.3(e).
- C05 — repaired: line 437 now ends "and 3.6(a) for the still functions of a hue"; PressureLawsAndTaggedPacketsPartVI cites §3.6(a) twice at its head 513bead.
- N01 — not repaired: EntropyAndSourceCoding's lists are unchanged; written again as N01.

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Comparison bullet on orders (line 425): row congruence | library `Row.specialize`; `Row.single` at L = 1, m = 0 and m = 1 | m = 0: a^0·out 0 = out 0, congruent to itself; m = 1: out 1 = x ≡ a·p = a^1·out 0, the hypothesis | matches OAI26lib Sharp/Gate/Crown.lean (structure Row, lines 83–86, 91–98) | none |
| Congruence modulo a hue (line 425, via 2.3(e)) | library `Like` | `Like h x y` is `h.ink.On (x − y)`: the difference lies on the hue's port; reflexive since 0 lies on it | agrees with "their difference lies on η" and with 2.3(e) "lies on a port" | none |
| EntropyAndSourceCoding §1.4, first statement, as cited at lines 122 and 515 | ℤ/2, φ = id, X = Z a fair bit, W = 0; φ = id with (Y, Z⁻¹, X) for (X, Z, W) | dependent: 2 log 2 on the left against log 2; substitution gives H(Y) + H(X·Z⁻¹) ≤ H(Y·Z⁻¹) + H(X·Y⁻¹) | the README's formula and its case φ = id equal the section's first bullet | none |
| EntropyAndSourceCoding §1.4, second statement, as cited at line 515 | ℤ/2, B = Y, X an independent fair bit | 2 log 2 against log 2 when dependent | the README's formula equals the section's second bullet | none |
| Consumer line for Part VI (line 437) | citations of this roadmap in PressureLawsAndTaggedPacketsPartVI at 513bead | 2.3 and 2.3(a)–(f), 2.4 and 2.4(a)–(c), 3.6(a) twice, 4.8 and 4.8(b) | the line names every section cited | none |

The rows for the untouched statements stand as in the previous review, of `89e6608`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | EntropyAndSourceCoding §1.4 | yes, this pull request | yes, for comparison only: two unlabelled statements, named "first" and "second" as its own Route does | renumbering: D01 |

- Changed passages: 4 lines of the README (122, 425, 437, 515), each read at this head with its context; no section, target or source added.
- Library declarations opened: OAI26lib Sharp/Gate/Crown.lean (`Row`, `Row.specialize`, `Row.single`) and Sharp/Gate/Correction.lean (`Like`), at 25d68c0.
- Cross-roadmap citations resolved: EntropyAndSourceCoding §1.4 on this branch; the citations of this roadmap by PressureLawsAndTaggedPacketsPartVI and PartIX at their open heads.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 127 roadmaps, 600 edges, 0 problem(s)`. Section check: `0 finding(s)`, the five suppliers not on main read at the heads of the pull requests that add them. `Suggested.lean` elaborates with no output.
- Pull request text: title and description read against the head; the family has twelve parts (the first and Parts II–XII), the two declaration names of the supplier addition exist in `TauCetiRoadmap/EntropyAndSourceCoding/Suggested.lean`, the five listed suppliers are the five the section check reads; departures: C01, C02.
- EntropyAndSourceCoding on main still ends Layer 1 at 1.3, so the two adders of 1.4 remain as D01 records.
- Filed text: one paragraph compared (the comparison bullet on rows, §9 of board issue 40909, now carried); departures: none.
- Fingerprints: no unit of this folder changes one; no record to read.

Overlap check: read PressureLawsAndTaggedPacketsPartVI, PartIX and PartX (lists unchanged since the previous review); nothing shared beyond what that review recorded: stages, games and digits are owned here and cited by Parts VI and IX; the route of 4.9(b) is left to PartX.

Source independence: changed passages only: 2 passages compared with 1 source (OAI26lib Sharp/Gate/Crown.lean and Correction.lean), none shared beyond the forced formula a^m; largest share and contents as in the previous review, no layer added, removed or reordered.

Research link: 4.9(b) is the library's form of the order-raising step of OAI26RHE 3.6.3–3.6.8 (OpenAI, 2026), which Parts XI and XII carry toward zeros and ranks of elliptic L-functions; 1.2(e) is the flow analogue of Ruzsa's entropy triangle inequality (Tao, 2010, Theorem 1.10). This rests on the README and the sources read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: openai/math at 25d68c0 (unrefereed) carries all three headlines (Flow/Rank.lean `ruzsa_map`, Sharp/Gate/Microscope.lean `lens`, Sharp/Gates.lean `gates`, each opened). Field: number theory. No cited author (OpenAI; Tao) matches the pull request's author.

## Not verifiable

- none in the changed passages; the two items of the previous review (six library modules of two import closures; Tao10's published form) stand.

## Source issues

- none

## For the human reviewers

- none
