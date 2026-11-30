# Review of NilmanifoldsAndNilsequences (pull request #3270 at 7eed092)

**Verdict:** accepted

**Summary.** Accepted: this is an incremental re-review of the 4 lines changed since `01de711`. The one change corrects the last sentence of the Check of 2.4, as the previous review's small correction asked, and the new sentence is true; the previous review had no finding, and none arises here. There are no small corrections and no format notes. One licence question remains for the human reviewers.

## Previous findings

- The previous review, of `01de711`, had no finding (R01–R05 of the review before it were all repaired at that head).
- C01 (previous) — repaired: "The first coordinate axis of `ψ`, `{(t, −t²)}`, is not a one-parameter subgroup." (README line 447–448).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.4 Check, last sentence (changed) | `ψ(x, y) = (x, y + x²)` on `ℝ²`; `t = s = 1`; second axis as control | `ψ = (t, 0)` gives `y = −t²`; `(1, −1) + (1, −1) = (2, −2) ≠ (2, −4)`; `(t,−t²)+(s,−s²)` on the axis iff `ts = 0`; second axis `{(0, t)}` is a subgroup | true | none |
| 2.4 Check, product polynomials (cited by the changed sentence) | same `ψ` | `ψ(g g')_2 = (t_{0,2} − t_{0,1}²) + (t_{1,2} − t_{1,1}²) + (t_{0,1} + t_{1,1})² = t_{0,2} + t_{1,2} + 2 t_{0,1} t_{1,1}`; weighted degree `2` | consistent with the new sentence | none |

The rows for the statements the change does not touch stand as in the previous review, of `01de711`.

- Source locators checked against the text: 0 (the changed passage carries no locator; the sampled section 2.4 changes only in this Check).
- Library declarations opened at the pins: none (the change touches no Lean statement and no library name).
- Cross-roadmap citations: the change adds none; every citation of the README resolves on main or at the open heads.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 23 `sorry` warnings and nothing else; the file is unchanged since `01de711`, so the `#check @` comparison and the one-tactic probes of the previous review stand.
- Automatic checks: all passed on this head; no file changed outside the folder.
- Pull request text read against the head: no sentence contradicted (pins `1b1ccf4b` and `2fd255d` agree with the manifest; the layer list and the supplier list are as at the head); the change needs no mention there.

Overlap check: read PolynomialOrbitsAndCubeGroups, NilsequenceEquidistribution, GowersInverseTheorem, GowersUniformityNorms and NilpotentLieHeightsAndFiltrations; as in the previous review, filtered groups, polynomial maps, Mal'cev presentations, metrics, characters, nilsequences and nilcharacters are owned here; the Leibman square and cube nilmanifolds by PolynomialOrbitsAndCubeGroups; Lie-algebra filtrations and heights by NilpotentLieHeightsAndFiltrations. The change moves no object; no roadmap on main shares one; no open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 1 passage compared with 1 source (GT, Appendix A), none shared: the sentence is the roadmap's own example; largest share GT, 34 of 75 locators; the change adds, removes or reorders no layer, so the contents were not compared again (previous result: independent of GT).

Research link: Layers 2–5 are the quantitative nilmanifold framework of Green–Tao (2012) and the nilsequence and nilcharacter calculus of Green–Tao–Ziegler (2012), in the form Leng–Sah–Sawhney (2024) use for the quasipolynomial inverse theorem; rests on the README's references and on the three texts read.

## Not verifiable

- Corwin–Greenleaf, Chapter 5: a book with no legal open copy; cited as background only, no statement rests on it.
- Lazard (1954) and Leibman (2002): credits without locators; their texts were not read.
- openai/math at `adc7f124`: the repository was not read, so the Lean of `Suggested.lean` was not compared with it.
- LSS was read as arXiv v3; the README cites no version.

## Source issues

- none

## For the human reviewers

- Licence: the README's Provenance section says the roadmap was extracted from a Lean development partly derived from openai/math at `adc7f124` (Apache-2.0). The declarations of `Suggested.lean` were not compared with that repository.
