# Review of NilmanifoldsAndNilsequences (pull request #3270 at 7eed092)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review at an unchanged head (0 lines changed in the folder since the previous review of `7eed092`), whose object is the pull request's title and description. Both describe the head correctly: the layer list, the suppliers and their sections, the pins and the list of unverified points all agree with the README. There is no finding, no small correction and no format note. One licence question remains for the human reviewers.

## Previous findings

- The previous review, of `7eed092`, had no finding and no open small correction or format note (its one earlier correction, the last sentence of the Check of 2.4, stands repaired: "The first coordinate axis of `ψ`, `{(t, −t²)}`, is not a one-parameter subgroup.", README lines 447–448).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.2, change of presentation is not global (the description names this bound as the roadmap's own) | `ψ°(x,y) = (x,y)`, `ψ(x,y) = (x, y+x²)` on `ℝ²`; `z = (R, −R²)`, `R ≥ 1`; `R = 3` | `ψ z = (R, 0)`, sup norm `R`; `ψ° z = (R, −R²)`, sup norm `R²`, and `d°` is the sup-norm distance (abelian, linear chart); `R = 3`: `3` against `9` | true: ratio `R` unbounded | none |
| 6.1 Check, `e(x.val²/(2N))` not `N`-periodic for odd `N` (description: Layer 6 evaluates at representatives) | `n ↦ n + N`; `N = 3`, `n = 0` | `(n+N)²/(2N) − n²/(2N) = n + N/2`; `e(n + N/2) = (−1)^N = −1` for odd `N`; `N = 3`: `e(0) = 1`, `e(9/6) = −1` | true | none |
| 2.4 Check (the repaired sentence of the previous round) | `t = s = 1` | `(1,−1) + (1,−1) = (2,−2) ≠ (2,−4)` | true | none |

The rows for the statements the change does not touch stand as in the previous review, of `7eed092`.

- Pull request text against the head, sentence by sentence: topic `math.DS` (metadata); bounds `C M^E` with `C`, `E` depending on dimension, degree and number of variables (Convention 6); layer list 0–6 against the 28 subsection headings and the scope list (composition and substitution in 0.3, fundamental domain in 2.4, rationality of every lattice in 2.6, covering in 3.3, periodicity in 4.3, tori in 4.4, expansions in 6.1, approximation in 6.3); boundaries against Scope and ownership and the six supplier-contract subsections (ScatteringDiagrams §0.4, RepresentationTheory/LieGroups §5.3, ComplexKahlerGeometry §8.2, "used in 1.1 and 2.6 only"); pins `1b1ccf4b` and `2fd255d` against the manifest; the unverified points against 3.2 (no locator on the change-of-presentation bound), 3.4 ("compare LSS, Lemma B.3") and 5.4 (LSS, Lemma B.4); the provenance sentence against the README's Provenance section. No sentence contradicted; the pull request adds the roadmap and says so; nothing removed or renumbered.
- Source locators checked against the text: 0 in this round (no passage changed; the seeded sample falls in no changed passage).
- Library declarations opened at the pins: none new (no Lean statement changed).
- Cross-roadmap citations: ScatteringDiagrams, RepresentationTheory/LieGroups and ComplexKahlerGeometry are on main; NilpotentLieHeightsAndFiltrations is an open new-roadmap pull request, named as a dependency in the description.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 23 `sorry` warnings and nothing else; the file is unchanged, so the `#check @` comparison and the one-tactic probes of the earlier reviews stand.
- Automatic checks: all passed on this head; no file changed outside the folder.

Overlap check: read PolynomialOrbitsAndCubeGroups, NilsequenceEquidistribution, GowersInverseTheorem, GowersUniformityNorms and NilpotentLieHeightsAndFiltrations as in the previous review; filtered groups, polynomial maps, Mal'cev presentations, metrics, characters, nilsequences and nilcharacters are owned here; the Leibman square and cube nilmanifolds by PolynomialOrbitsAndCubeGroups; Lie-algebra filtrations and heights by NilpotentLieHeightsAndFiltrations. Nothing moved; no roadmap on main shares an object; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 0 passages compared with 0 sources, since the folder did not change; largest share GT, 34 of 75 locators; no layer added, removed or reordered, so the contents were not compared again (previous result: independent of GT).

Research link: Layers 2–5 are the quantitative nilmanifold framework of Green–Tao (2012) and the nilsequence and nilcharacter calculus of Green–Tao–Ziegler (2012), in the form Leng–Sah–Sawhney (2024) use for the quasipolynomial inverse theorem; rests on the README's references and on the three texts read.

## Not verifiable

- Corwin–Greenleaf, Chapter 5: a book with no legal open copy; cited as background only, no statement rests on it.
- Lazard (1954) and Leibman (2002): credits without locators; their texts were not read.
- openai/math at `adc7f124`: the repository was not read, so the Lean of `Suggested.lean` was not compared with it.
- LSS was read as arXiv v3; the README cites no version.
- The description's sentence that locators were checked against GT, GTZ and LSS is the author's report of their own work; the earlier reviews checked the sampled locators independently.

## Source issues

- none

## For the human reviewers

- Licence: the README's Provenance section says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). The declarations of `Suggested.lean` were not compared with that repository.
