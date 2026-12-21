# Review of TimeHarmonicScattering (pull request #7134 at 4279a1f)

**Verdict:** accepted

**Summary.** An incremental re-review of 1 changed line since `78f175a`. Accepted: the one line the folder gained is `core = true` in `metadata.toml`, which is right for a `math.AP` roadmap in analysis and is the line `main` has; the pull request also now records its change to section 1.2 as `editorial`, which is correct, since the replaced sentence is a remark after the statement and no hypothesis or conclusion moved. No finding; two small corrections, both carried from the previous review, in text this pull request did not write, and neither blocking; no format note. Two facts stay with the human reviewers (the main source could not be read; a named prior formalization was not opened).

## C01 — Untouched text (README, the routes of Layers 3 to 11, from 3.1 on): book results are cited by chapter only, or with no locator

A reader holding the books cannot find the statements. Colton–Kress (2019) is cited by chapter at six places ("Chapter 2" for Rellich's lemma in 3.1, line 555; "Chapter 3" twice in 8.2, lines 1243 and 1264; "Chapter 6" in 9.2 and 9.3, lines 1377 and 1460; "Chapter 8" in 7.1, line 1071), Colton–Kress (1983), Monk (2003) and Nédélec (2001) by chapter only, and Kirsch–Hettlich (2015) with no locator (line 1614). This pull request did not write these lines; a separate pull request would give the theorem or equation number at each result, read from the book.

## C02 — Untouched text (README, "Prior formalization", line 1865): a PaperLib theorem is written with the prefix `TauCeti.`

A reader takes `TauCeti.eq_zero_of_exteriorHelmholtz_sommerfeld` for a declaration of the pinned Tau Ceti, and it is not one: the name occurs in no file of the pinned Mathlib or Tau Ceti. The sentence attributes it to PaperLib, whose other theorem in the same sentence carries no prefix. A separate pull request would write the name as that repository has it, or say in words which theorem is meant.

## Questions for the author

- The Conventions attribute the class of functions with a normal derivative "in the sense of uniform convergence" to Colton–Kress (2019), §3.1, and 1.3 and 2.3 cite its Theorems 2.5 and 2.15. Are these the section and the numbers of the fourth edition? No legal copy of the book could be read. (Untouched text.)

## Previous findings

The previous review, of `78f175a`, was an acceptance with no finding, so there is none to account for. Its two small corrections lie in untouched text that this head leaves as it was (lines 555 to 1614, and line 1865); they are written again as C01 and C02, and its question is asked again.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| After 1.2 (the unit the fingerprint record classifies): for `d = 3` the interior representation is the Helmholtz–Kirchhoff formula | `u = sin(k r)/r` on `B_R`, `x = 0`, `Φ_k = e^(ikR)/(4πR)`, `∂_ν Φ_k = e^(ikR)(ikR − 1)/(4πR²)` | left `u(0) = k`; right `e^(ikR)[(kR cos kR − sin kR)/R − sin kR (ikR − 1)/R] = k e^(ikR) e^(−ikR) = k` | agree | none |
| The record's kind for 1.2, `editorial` | 1.2 at the merge base against this head | 1 sentence replaced, a remark after the route; statement, hypotheses (`C²` domain, `u ∈ C²(D) ∩ C¹(closure D)`) and *Needs:* line identical | editorial is right | none |
| `metadata.toml`: `core = true` | topic `math.AP`; the roadmap builds exterior Helmholtz and Maxwell boundary value problems | analysis, a core area; `main` has the same two lines | correct | none |

The rows of the previous review for the untouched statements stand as in that review, of `78f175a`.

Supplier citations of section 1.2 (the one section this pull request changes; its *Needs:* line is unchanged):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | BoundaryIntegralEquationsAndBoundaryElements §1.4 | on main, "The normal and the weak conormal derivative" | yes | the normal used in Green's formulas |
| 1.2 | BoundaryIntegralEquationsAndBoundaryElements §2.1 | on main, "Twice continuously differentiable domains and the normal" | yes | `C²` domains |
| 1.2 | GeometricMeasureTheory §6.2 | on main, "Lipschitz and `C¹` domains" | yes | the divergence theorem |

- The change since `78f175a`: one line in `metadata.toml` (`core = true`), brought in by the merge of `main`; the README and `Suggested.lean` are byte for byte as the previous review read them. Against `main` the folder's change is still the 20 lines of the README (1 inserted, 19 removed), and nothing outside the pull request's ten folders and its record file.
- Fingerprint changes: 1 unit of this folder, `TimeHarmonicScattering.1.2`, recorded `editorial` and read so by the check; confirmed by reading both versions.
- Source locators checked against the text: 0 (the change adds none).
- Library declarations opened at the pin: 0 new; the name of C02 searched again in the pinned libraries, not found.
- Cross-roadmap citations resolved: the 3 rows above, headings read on main.
- Automatic checks: all passed at this head, the targeted build included. Dependency check: `depcheck: 55 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`.
- Elaboration of `Suggested.lean`: exit 0, 102 `sorry` warnings, no other warning and no error.
- The pull request's text against this head: its row for this roadmap, "none was a supplier, a *Needs:* entry or a Lean declaration" and "No Lean file changes" agree with the diff; the name ScalarDiffractionAndFourierOptics occurs nowhere in the folder.

Overlap check: read BoundaryIntegralEquationsAndBoundaryElements, SpecialFunctionsSpheroidal, NewtonianPotentialAndKelvinTransform; the Laplace layer potentials and Green's representation for harmonic functions are BoundaryIntegralEquationsAndBoundaryElements' and cited, the Newtonian kernel is cited; nothing else shared. The one other open pull request that changes this folder (a pin bump) merges cleanly with this head.

Source independence: changed passages only: 0 passages compared with 0 sources (the change since the previous review is one metadata line); largest share Colton–Kress (2019), 11 of 20 locators; contents not compared (no layer added, removed or reordered), and its text and contents page could not be read.

Research link: Layers 3, 5, 8 and 11 are the uniqueness, existence and far-field-operator theorems on which inverse scattering (sampling and factorization methods) is built, as in Colton–Kress (2019); Layer 10 is the compactness theory of Weber (1980) and Picard (1984). This rests on the README's out-of-scope list and References, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are carried by Colton–Kress (Springer, Applied Mathematical Sciences 93, 2019), Monk (Oxford University Press, 2003), Rellich (Jahresber. DMV 53, 1943), Weber (Math. Methods Appl. Sci. 2, 1980); venues as the bibliography gives them, publisher pages not readable this round.

## Not verifiable

- Colton–Kress (2019), all locators (§2.4, §3.1, Theorems 2.5 and 2.15, Chapters 2, 3, 6, 8): no legal copy could be read.
- Colton–Kress (1983), Monk (2003), Nédélec (2001), Kirsch–Hettlich (2015): publisher pages empty or behind a paywall.
- The statements about PaperLib, PDEAtlas and atlas-lean under "Prior formalization": external repositories, not opened.
- That the pull requests of the removed roadmap are closed, as the description says: only its absence from main and from the open pull requests' folders was checked.

## Source issues

- none

## For the human reviewers

- Not tested: Colton–Kress (2019) has the largest share of the locators (11 of 20), and neither its text nor its table of contents could be read; wording and arrangement were not compared with it. The change adds no passage from it.
- Licence: the README says nothing is taken from PaperLib (google-deepmind/formal-papers, Apache-2.0); that repository was not opened, so the Lean signatures, unchanged here, were not compared with it.
