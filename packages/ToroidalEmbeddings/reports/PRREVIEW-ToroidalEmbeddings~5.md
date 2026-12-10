# Review of ToroidalEmbeddings (pull request #4801 at 2c21dcb)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review: the roadmap folder has not changed since 567071b (0 lines), and the title and description as they now stand were read against this head. The one small correction of the previous review is repaired (the summary now says that regular projective subdivisions give projective resolutions), and the description's account of the revision of CrystallineCohomology agrees with that file's change against the base, hunk by hunk. There are no small corrections and no format notes; one fact is left for the human reviewers.

## Previous findings

The previous report (of 567071b) had no finding; its one small correction is accounted for here.

- C01 of the previous report — repaired: the description's summary now reads "regular projective subdivisions give projective resolutions with strict normal crossings boundary", which is 6.4 of the README (a regular subdivision projective over Σ_X).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| CrystallineCohomology CR.5:log-algebra.7 as cited in 4.4 and in the scope sentence (the only cited section the change since 567071b touches: a locator was appended) | `h : 𝔸¹ → Spec k`, g the origin; `h : Spec k ⊔ Spec k → Spec k`, g one component | first: `h∘g = id` étale, g a closed point of codimension 1, not flat, h smooth and not étale; second: h étale, g an open immersion | statement unchanged; "h log étale" is needed and is carried by the citation |
| Description, summary: "regular projective subdivisions give projective resolutions" against 6.4 and 5.4 | a regular non-projective subdivision of a 3-dimensional cone | gives a proper regular modification that is not a blow-up; with "projective" the clause is 6.4 with 5.4 | agrees with the README |
| Description, "existing text of CrystallineCohomology changes in three places" besides the layer's opening paragraph | every hunk of that README against the merge base that deletes a line (13 deleted lines) | pin heading `a91d3aa` → `f98bd9c` with three module names now `….Basic` (3 lines); PadicPeriodRings §2.1 → §1.1 in five places and "Layers 5–7" → "Layers 3 and 5–7" (6 lines); two Stacks citations (3 lines); opening paragraph (1 line) | 13 = 3 + 6 + 3 + 1; nothing else is deleted; no heading removed |
| Description, "adds four sections", "§0.12 to its supplier contracts and to the layer's dependencies", "ToroidalEmbeddings to its downstream consumers", "four references" | added headings and bullets of the same diff | `### CR.5:log-algebra.7`, `.8`, `.9`, `.10`; a SchemeAndStackFoundations §0.12 bullet in the contracts and a line in the layer's dependencies; a ToroidalEmbeddings consumer bullet; Kato, Abramovich–Temkin, Illusie VI, Illusie–Temkin VIII | agree |
| Description, "§1.1, which constructs it" | PadicPeriodRings README on main | §1.1 opens "Construct `PadicFieldCompletion`, the valued completion `C_K`" | agrees |
| Description, `Suggested.lean` sentence | the file's declarations and module docstring | two definitions, two theorems (integral closure of the Rees algebra of a monomial ideal; saturation threshold); the docstring lists the other headlines and names log structures, cone complexes and the toric scheme of a fan over ℤ as missing | agrees |
| Description, suppliers and consumers named in prose | README supplier contracts and Downstream consumers | CrystallineCohomology, AdicCoefficientsAndComparisonsPartII, ConeComplexesAndSubdivisions, WeilConjectures §6.2, GroebnerGeometry §§2.3–2.5 each have a contract; weak factorization, semistable reduction, weighted blow-ups, Berkovich skeleta are the four consumer bullets | agrees; the six further contracts are covered by the dependency paragraph |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `567071b`; the change since then touches no line of this roadmap's README or `Suggested.lean`.

- Source locators checked against the text in the changed passages: 0 (the folder has no changed passage; none of the fifteen sampled targets falls in one).
- Cross-roadmap citations resolved at this head: CrystallineCohomology CR.5:log-algebra.7 (*Log étale cancellation*), .8 (*Kato's structure theorem*, and *at a point*), .9 (*Generization of log regularity*), .10 (*Kato's Tor-independence*), all present under their ids in `TauCetiRoadmap/CrystallineCohomology/README.md`; PadicPeriodRings §1.1 on main.
- The change since 567071b outside the folder: `TauCetiRoadmap/CrystallineCohomology/README.md`, 24 insertions and 18 deletions, in its supplier contracts (PadicPeriodRings section numbers, the wording of the strict henselization declarations), two Stacks citations, the opening paragraph of Layer CR.5:log-algebra and a locator appended to .7; the statements of .7–.10 are unchanged. That file has its own review.
- Automatic checks: the worker's all passed on this head. Dependency check output: `depcheck: 27 roadmaps, 123 edges, 0 problem(s)`. `git diff --stat` against the base outside the two roadmap folders is empty, as the description's validation sentence says.
- Elaboration: `Suggested.lean` elaborates with the two `sorry` warnings only (lines 96 and 112).
- Declared gaps: none.

Overlap check: read ConeComplexesAndSubdivisions, ToricWeakFactorization, NormalizedLinksAndModelFunctions, ToroidalSemistableReduction, WeakFactorizationOfBirationalMaps (open), AdicCoefficientsAndComparisonsPartII, AnalyticToricGeometry, GroebnerGeometry (main), as in the previous review; nothing in this roadmap changed, so the shared objects and their owners are as recorded for 567071b, and the four log-regularity statements stay with CrystallineCohomology CR.5:log-algebra.7–10. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources, because the folder has no changed passage; largest share niziol2006, 36 of about 180 locators; no layer added, removed or reordered, so the comparison of contents with niziol2006 stands: independent.

Research link: Layers 4–6 are the toroidal dictionary, blow-ups and resolution used by Abramovich–Karu–Matsuki–Włodarczyk (2002) and Abramovich–Temkin (2019) for weak factorization; Layer 7 states the cone criteria of Abramovich–Karu (2000) for weak semistable reduction; 1.3 and 5.3 are the saturation thresholds of Abramovich–Temkin (2017). Rests on those sources, read, and the README's consumers.

## Not verifiable

- The locator appended to CrystallineCohomology CR.5:log-algebra.7 (Illusie's overview of logarithmic étale cohomology, §1.5, p. 274) was not opened: it is in the other folder of this pull request, which has its own review, and this roadmap cites the section, not the source.
- kato1994 remains uncertified for the locators (3.2), (6.1), (7.1) in the unchanged supplier contracts, as in the previous review.

Automatic checks set aside as false positives: a run of the checks without the second folder named reports the change to the CrystallineCohomology README as a change outside the roadmap folder; that folder is this pull request's own.

## Source issues

- none

## For the human reviewers

- Scope of the merge: this roadmap cites CrystallineCohomology CR.5:log-algebra.7–10, which exist only in this pull request's revision of that roadmap (on main); the board's plan still lists them as four gaps against CR.5:log-algebra.3–4.
