# Review of TimeHarmonicScattering (pull request #7134 at 78f175a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `5cf9e1b`. Accepted: the change removes the two passages that name ScalarDiffractionAndFourierOptics, a roadmap that is neither on main nor in an open pull request, and replaces the comparison after 1.2 by one sentence naming the Helmholtz–Kirchhoff formula, which is true as written (computed below). No target, layer, *Needs:* line or Lean declaration changes, and the Lean file elaborates. Two small corrections, both in untouched text and neither blocking, and no format note; two facts are left for the human reviewers (the main source could not be read; a named prior formalization was not opened).

## C01 — Untouched text (README, the routes of Layers 3 to 11, from 3.1 on): book results are cited by chapter only, or with no locator

A reader holding the books cannot find the statements. Colton–Kress (2019) is cited by chapter at six places ("Chapter 2" for Rellich's lemma in 3.1, line 555; "Chapter 3" twice in 8.2, lines 1243 and 1264; "Chapter 6" in 9.2 and 9.3, lines 1377 and 1460; "Chapter 8" in 7.1, line 1071), Colton–Kress (1983), Monk (2003) and Nédélec (2001) by chapter only, and Kirsch–Hettlich (2015) with no locator (line 1614). This pull request did not write these lines; a separate pull request would give the theorem or equation number at each result, read from the book.

## C02 — Untouched text (README, "Prior formalization", line 1865): a PaperLib theorem is written with the prefix `TauCeti.`

A reader takes `TauCeti.eq_zero_of_exteriorHelmholtz_sommerfeld` for a declaration of the pinned Tau Ceti, and it is not one: the name occurs in no file of the pinned library. The sentence attributes it to PaperLib, whose other theorem in the same sentence carries no prefix. A separate pull request would write the name as that repository has it, or say in words which theorem is meant.

## Questions for the author

- The Conventions attribute the class of functions with a normal derivative "in the sense of uniform convergence" to Colton–Kress (2019), §3.1, and 1.3 and 2.3 cite its Theorems 2.5 and 2.15 (lines 296 and 478). Are these the section and the numbers of the fourth edition? The publisher's page for the book redirects to a sign-in page, and no other legal copy was found. (Untouched text.)

## Previous findings

The previous review, of an earlier pull request that revised this folder, was an acceptance with no finding. Its one small correction (book results cited by chapter) lies in untouched text that this change does not affect and is written again as C01; its question on the `TauCeti.` prefix is now verified against the pinned library and is C02.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| After 1.2: for `d = 3` the interior representation is the Helmholtz–Kirchhoff formula | `u = sin(k r)/r` on `B_R`, `x = 0`, `Φ_k = e^(ikr)/(4πr)` (Check of 1.1, `d = 3`) | left `u(0) = k`; right `(e^(ikR)/R)(kR cos kR − sin kR − ikR sin kR + sin kR) = k e^(ikR) e^(−ikR) = k` | agree | none |
| The same, sign against Kirchhoff's classical form | inner normal `n = −ν` | classical `(1/4π)∫(u ∂_n(e^(iks)/s) − (e^(iks)/s) ∂_n u)`; with `ν`: `∫(g Φ_k − f ∂_ν Φ_k)`, the formula of 1.2 | agree | none |
| 1.2 interior representation, exterior value (statement the sentence cites) | `k = 0`, `d = 3`, `u = 1` on `B_R`, `Φ_0 = 1/(4π|x − y|)` | `g = 0`; `−∫_(S_R) ∂_ν (1/(4π|x − y|)) ds = 0` for `x` outside (Gauss), `1` inside | agree with "right side is `0` for `x ∉ closure D`" | none |
| 1.1 low dimensions (`helmholtzKernel_eq_of_finrank_two`), named by the removed bullet | declared in the Lean file; README line 158 | still stated and declared; the removal leaves no dangling name | consistent | none |

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | BoundaryIntegralEquationsAndBoundaryElements §1.4 | on main | yes | the normal on a Lipschitz domain and the divergence theorem's normal; line unchanged |
| 1.2 | BoundaryIntegralEquationsAndBoundaryElements §2.1 | on main | yes | `C²` domains and the normal estimates; line unchanged |
| 1.2 | GeometricMeasureTheory §6.2 | on main | yes | divergence theorem on Lipschitz and `C¹` domains; line unchanged |

- Record kept: the README at the merge base and at the head have the same 11 layers and the same headings; the 19 removed lines are a comparison sentence after 1.2 and one bullet of "Other roadmaps" in the scope section, neither a layer nor an item.
- Removed roadmap name: ScalarDiffractionAndFourierOptics is in no folder on main and in none of the open roadmap pull requests' folders; after the change the name occurs nowhere in this folder's README or Lean file.
- Source locators checked against the text: 0 (the change adds none; the seeded sample's 1.2 has no source locator in the changed sentence); the book locators stay unreadable.
- Library declarations opened at the pin: 0 new; the name of C02 searched in the pinned Tau Ceti, not found.
- Cross-roadmap citations resolved: 3 rows above, read on main.
- Automatic checks: all passed at this head, the targeted build included. Dependency check: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: exit 0, 102 `sorry` warnings and no other warning or error; the file is unchanged by this pull request, so no elaborated type changed.
- The pull request's text against this head: its row for this roadmap (the sentence after 1.2 replaced, the neighbour bullet removed), "none was a supplier, a *Needs:* entry or a Lean declaration" and "No Lean file changes" all agree with the diff. The files changed outside the folder are the nine other roadmap folders the pull request owns, and no other.

Overlap check: read BoundaryIntegralEquationsAndBoundaryElements, SpecialFunctionsSpheroidal, NewtonianPotentialAndKelvinTransform; the Laplace layer potentials and Green's representation for harmonic functions are BoundaryIntegralEquationsAndBoundaryElements' and cited, the Newtonian kernel is cited; nothing else shared. The one other open pull request that changes this folder (a pin bump) merges cleanly with this head.

Source independence: changed passages only: 1 added sentence compared with 0 sources (it carries no locator and is eleven words naming a standard formula); largest share Colton–Kress (2019), 11 of 20 locators; contents not compared (no layer added, removed or reordered), and its text and contents page could not be read.

Research link: Layers 3, 5, 8 and 11 are the uniqueness, existence and far-field-operator theorems on which inverse scattering (sampling and factorization methods) is built, as in Colton–Kress (2019); Layer 10 is the compactness theory of Weber (1980) and Picard (1984). This rests on the README's out-of-scope list and References, not on a source read.

Scope: mainstream mathematics — the change adds no section, target or source. Headline targets are carried by Colton–Kress (Springer, Applied Mathematical Sciences 93, 2019), Monk (Oxford University Press, 2003), Rellich (Jahresber. DMV 53, 1943), Weber (Math. Methods Appl. Sci. 2, 1980); venues as the bibliography gives them, publisher pages not readable this round.

## Not verifiable

- Colton–Kress (2019), all locators (§2.4, §3.1, Theorems 2.5 and 2.15, Chapters 2, 3, 6, 8): the publisher's page redirects to a sign-in page, and no other legal copy was found.
- Colton–Kress (1983), Monk (2003), Nédélec (2001), Kirsch–Hettlich (2015): publisher pages empty or behind a paywall.
- The statements about PaperLib, PDEAtlas and atlas-lean under "Prior formalization": external repositories, not opened.
- That the pull requests of the removed roadmap are closed, as the description says: only its absence from main and from the open pull requests' folders was checked.

## Source issues

- none

## For the human reviewers

- Not tested: Colton–Kress (2019) has the largest share of the locators (11 of 20), and neither its text nor its table of contents could be read; wording and arrangement were not compared with it. The change adds no passage from it.
- Licence: the README says nothing is taken from PaperLib (google-deepmind/formal-papers, Apache-2.0); that repository was not opened, so the Lean signatures, unchanged here, were not compared with it.
