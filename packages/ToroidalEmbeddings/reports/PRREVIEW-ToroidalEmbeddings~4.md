# Review of ToroidalEmbeddings (pull request #4801 at 567071b)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 6 lines changed since cff639b, together with the title and description as they now stand: the scope sentence now names CrystallineCohomology CR.5:log-algebra.8, .9, .10 and .7 as the owners of the four log-regularity statements, which is what that roadmap states at this head, and the description now sets out the revision of CrystallineCohomology accurately. There is one small correction (a clause of the description's summary that drops the projectivity hypothesis on the subdivision) and no format note. One fact is left for the human reviewers.

## C01 — The description's summary says that regular subdivisions give projective resolutions; the roadmap proves this for regular subdivisions that are projective over Σ_X

A reader of the summary alone takes projectivity of the resolution to follow from regularity of the subdivision. The opening block of the description says the top layers prove "that regular subdivisions give projective resolutions with strict normal crossings boundary". Section 6.4 of the README (line 1108) asks for "a regular subdivision Σ′ of Σ_X, projective over Σ_X and containing every regular cell", and 5.4 identifies the toroidal blow-ups with the modifications of projective subdivisions; a regular subdivision of a three-dimensional cone that is not projective gives a proper modification that is regular but not projective, so the hypothesis cannot be dropped.

Text that would be right: "and that regular subdivisions projective over Σ_X give projective resolutions with strict normal crossings boundary".

## Previous findings

The previous report (of cff639b) had no finding; its two small corrections are accounted for here.

- C01 of the previous report — repaired: "are CrystallineCohomology CR.5:log-algebra.8, .9 and .10; the cancellation property of log étale morphisms is CR.5:log-algebra.7" (Scope and ownership, lines 1583–1586).
- C02 of the previous report — repaired: the title names CR.5:log-algebra.7–10, the description has a paragraph on the revision of CrystallineCohomology, and the validation sentence reads "the diff outside the two roadmap folders has 0 path(s)".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| Scope sentence: structure theorem, generization, Tor-independence "are CR.5:log-algebra.8, .9 and .10"; cancellation "is .7" | the four named items in the CrystallineCohomology README at this head | .8 *Kato's structure theorem* (and *at a point*); .9 *Generization of log regularity*; .10 *Kato's Tor-independence*; .7 *Log étale cancellation* | each result is stated in the section named; order of the list matches |
| CR.5:log-algebra.7 as cited (4.4 and the scope sentence) | `h : 𝔸¹ → Spec k`, g the origin; `h : Spec k ⊔ Spec k → Spec k`, g one component | first: `h∘g = id` étale, g a closed immersion of codimension 1, not flat, h only smooth; second: h étale, g an open immersion, étale | hypothesis "h log étale" is needed and is carried by the citation |
| CR.5:log-algebra.10 as cited (5.3 and the scope sentence) | `A = k[x]`, `P = ℕ`, `I = 1 + ℕ`; `A = k[x]/(x²)`, `1 ↦ x` | `Tor₁^{ℤ[t]}(A, ℤ) = ker(x·)`: 0 on `k[x]`; `xA ≠ 0` on `k[x]/(x²)`, where dim 0 ≠ 0 + rank 1, so not log regular | holds; log regularity is the hypothesis that excludes the second |
| Description, CrystallineCohomology paragraph | the diff of that README against the merge base | 353 lines changed, 3 deleted: the pin heading (`a91d3aa` → `f98bd9c`, the manifest's Tau Ceti rev) and two lines carrying three module names, each now `….Basic`; four `###` sections .7–.10 added; four references added | description agrees with the change |
| Description, "used in" clauses | README Needs lines and routes | .7: 4.4 (lines 772, 786); .8: 9.1 (1339, 1348) and 9.2 (1375, 1403); .9: 9.1 (1339, 1358); .10: 5.3 (948, 958, 1010); §0.12 in .8 (at a point) and .9 | agree |
| Description, summary block against the README's headline theorems | 6.4, 5.4, 7.2–7.3, Layer 8 | dictionary, toroidal ideals, morphisms and self-intersection clauses match; resolution clause lacks "projective over Σ_X" | C01 |

The rows of the previous reviews for the untouched statements stand as in the previous review, of `cff639b`; the diff changes no statement of this roadmap and no line of `Suggested.lean`.

- Source locators checked against the text in the changed passage: 0 (the changed sentence carries none; the supplier-contract bullets it summarises, lines 1653–1669, are unchanged and were checked for cff639b).
- Cross-roadmap citations resolved: CrystallineCohomology CR.5:log-algebra.7, .8, .9, .10 and CR.5.1 at this head in `TauCetiRoadmap/CrystallineCohomology/README.md`; the statements of .7–.10 are unchanged since cff639b (that README's change since then is in its supplier contracts only).
- Library facts opened: the manifest pins Tau Ceti at `f98bd9c3c208db35fc8f57a4d28b8c152fb83008`, the commit the description names.
- Sampled targets: none of the fifteen falls in the changed passage, which is in "Scope and ownership".
- Automatic checks: the worker's all passed on this head. Dependency check output: `depcheck: 29 roadmaps, 140 edges, 0 problem(s)`. The only change outside the folder is `TauCetiRoadmap/CrystallineCohomology/README.md`, the pull request's own second folder.
- Elaboration: `Suggested.lean` elaborates with the two `sorry` warnings only (lines 96 and 112); the file is unchanged since cff639b.
- Declared gaps: none.

Overlap check: read ConeComplexesAndSubdivisions, ToricWeakFactorization, NormalizedLinksAndModelFunctions, ToroidalSemistableReduction, WeakFactorizationOfBirationalMaps (open), AdicCoefficientsAndComparisonsPartII, AnalyticToricGeometry, GroebnerGeometry (main), as in the previous review; the change moves no ownership: the four log-regularity statements stay with CrystallineCohomology CR.5:log-algebra.7–10, and the other shared objects and owners are as recorded for cff639b.

Source independence: changed passages only; 1 passage compared (the scope sentence, which names three results and four section ids and has no counterpart sentence in abramovich-temkin2017 or niziol2006), none shared; largest share niziol2006, 36 of about 180 locators; no layer added, removed or reordered, so the comparison of contents with niziol2006 stands: independent.

Research link: Layers 4–6 are the toroidal dictionary, blow-ups and resolution used by Abramovich–Karu–Matsuki–Włodarczyk (2002) and Abramovich–Temkin (2019) for weak factorization; Layer 7 states the cone criteria of Abramovich–Karu (2000) for weak semistable reduction; 1.3 and 5.3 are the saturation thresholds of Abramovich–Temkin (2017). Rests on those sources, read, and the README's consumers.

## Not verifiable

- Nothing in the changed passage. kato1994 remains uncertified for the locators (3.2), (6.1), (7.1) in the unchanged supplier contracts, as in the previous review.

Automatic checks set aside as false positives: a run of the checks without the second folder named reports the change to the CrystallineCohomology README as a change outside the roadmap folder; that folder is this pull request's own.

## Source issues

- none

## For the human reviewers

- Scope of the merge: this roadmap cites CrystallineCohomology CR.5:log-algebra.7–10, which exist only in this pull request's revision of that roadmap (on main); the board's plan still lists them as four gaps against CR.5:log-algebra.3–4.
