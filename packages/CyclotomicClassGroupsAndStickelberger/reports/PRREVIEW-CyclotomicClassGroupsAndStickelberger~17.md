# Review of CyclotomicClassGroupsAndStickelberger (pull request #4687 at 3b31ce5)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `608f067` (0 lines), and the previous review had no findings to repair. This round read the pull request's title and description against the head: the one sentence about this roadmap, that its citations of ModularCurves Layers 0B–0C add §0.10, is what the three changed README passages (the §4.4 *Needs:* line, the §4.4 paragraph on schematic closure, the ModularCurves supplier contract) show, and nothing about this folder is left unstated. No findings, no small corrections, no format notes; one question for the author on untouched text is carried over, and nothing is left for a human to decide.

## Questions for the author

- Untouched text, README §4.4, the paragraph on realising a stable lattice (line 816): "take its finite flat closure in the good-reduction abelian scheme and form the quotient abelian scheme". Which statement supplies the quotient of an abelian scheme over a discrete valuation ring by a finite flat subgroup? §4.3 constructs the quotient over a field, and ModularCurves §0.10 proves representability only for `G` affine over the base. I could not decide from the *Needs:* line, which names the finite flat quotient comparisons of the subsection. This is outside the change and does not bear on the verdict.

## Previous findings

- The review of `608f067` had no findings (R), small corrections (C) or format notes (N); its one question for the author is carried above, the text at line 816 being unchanged.

## Verified sound

| Statement | Instances tried | Values computed (one side) | Values computed (other side) | Result / change |
|---|---|---|---|---|
| ModularCurves §0.10 (head), cited by the three changed passages: fppf quotient by a closed finite locally free normal subgroup, representable for `G` affine | `𝔾_m/μ_p` over `𝔽_p`; `(ℤ/p×μ_p)/μ_p` over any R; `𝔾_a/α_p` over `𝔽_p` | `𝔽_p[t^{±1}]` free of rank p over `𝔽_p[t^{±p}]`, kernel `t^p=1`; rank `p²/p = p`; `k[x]` free of rank p over `k[x^p]` | quotients `𝔾_m`, `ℤ/p`, `𝔾_a` (Frobenius), each of the predicted degree p with the stated kernel | Holds; §4.4's groups are commutative, so every closed subgroup is normal, and finite flat implies affine, so representability applies |
| Supplier contract sentence (README line 1317): Layers 0B–0C and 0.10 supply group schemes, Cartier duality, affine finite-flat quotients, the fppf quotient | ModularCurves README at head: §0.2 (line 379), §0.3 (line 491), §0.10 (line 1149), table of former labels | 0B → 0.2, 0C → 0.3 by the table; §0.10 heading present | §0.10 states construction, exactness and representability for affine `G`; "normal" is automatic in the commutative case the README uses | Each item is where the contract says |

The rows of the previous review for untouched statements stand as in that review, of `608f067`.

- Change since `608f067`: 0 lines in the folder; outside it, one file of the pull request's own folders (`TauCetiRoadmap/FiniteFlatGroupsAndIntegralPadicHodgeTheory/README.md`, two citation lines adding ModularCurves 0.10), which has its own review. No file outside the pull request's own folders is changed.
- Against the base: 6 README lines (3 insertions, 3 deletions), 9 layers before and after with the same ids and titles, 0 headings and 0 Lean declarations removed or added.
- Source locators checked: 0 new (no passage changed); the seeded sample falls in no changed passage.
- Cross-roadmap citations resolved at this head: 4 (ModularCurves §0.10; Layers 0B, 0C and 7E PD-2 through the table of former labels, 7E → 7.1 where PD-2 stands).
- Dependency check: `depcheck: 45 roadmaps, 195 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` exits with 21 `declaration uses sorry` warnings and nothing else.
- Pull request text: the title names LFunctions and ModularCurves, whose statements change; the description's sentence on this roadmap ("citations of ModularCurves Layers 0B–0C add §0.10, where the fppf quotient now is") matches the three changed passages (lines 790, 812, 1317). It revises a roadmap on main, removes or renumbers no section, removes no declaration, adds no supplier roadmap; nothing a reader of this folder must know is unstated. The description's statements about conflicts with other open pull requests concern the LFunctions and ModularCurves folders and were not tested here; in this folder every other open pull request that touches it merges cleanly with this head.

Overlap check: read IntegralIwasawaTheory, ArithmeticKTheory, EulerSystemsCyclotomicMainConjecture; nothing shared with the changed passages. The fppf quotient has one owner, ModularCurves §0.10; schematic closure stays this roadmap's §4.4. No open pull request drops an id this README cites, none is cited that only an open revision defines, and this pull request drops no id.

Source independence: changed passages only; no passage changed since `608f067`, so 0 new passages compared; as in the previous review, 3 passages compared with 1 source (Raynaud §2.1), none shared. Largest share sharifi, about 46 of roughly 108 locators; no layer added, removed or reordered, so contents not compared.

Research link: the headline Herbrand–Ribet converse is Ribet 1976 (Inventiones 34); its local splitting at p, the §4.4 text this pull request touches, rests on Raynaud 1974 and Tate 1967; Layer 8's inverse-character vanishing serves the Eisenstein-ideal work of Mazur 1977. Rests on the README's summary and references and on raynaud §2.1, read in the previous review.

## Not verifiable

- Tate, "p-Divisible Groups", §1.4, pp.159–160, cited in the §4.4 paragraph for the finite connected–étale comparison: settled as uncertified, no text in the sources cache.
- The description's claim that three other open pull requests conflict with this one in LFunctions and ModularCurves: outside this folder, not tested.

## Source issues

- none

## For the human reviewers

- none
