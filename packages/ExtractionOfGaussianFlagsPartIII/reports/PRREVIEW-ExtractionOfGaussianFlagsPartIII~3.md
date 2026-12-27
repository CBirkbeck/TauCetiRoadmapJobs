# Review of ExtractionOfGaussianFlagsPartIII (pull request #9380 at 0371f12)
**Verdict:** accepted

**Summary.** Possibly out of scope: the every-object clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c) are carried by neither the collection's Lean development nor a refereed source. Apart from that, the roadmap is accepted with no finding. This round read the pull request's title and description against the head: every sentence holds, and the description now names the five HyperfiniteLengthCategories prerequisites and the two declarations appended to the CATZeroSpaces Lean file, which repairs the earlier small correction. The folder is unchanged since the previous review; its two format notes stand, neither blocking, and there is no small correction. The humans have the scope of the four clauses and one licence question to decide.

## N01 — The Dependencies of Layer 2 (line 480) list ExtractionOfGaussianFlags §2.5 (no port) for 2.11, which the run theorem does not use; what 2.11 takes from that roadmap is the constant iterCap of its Conventions (rounds ≤ iterCap), the form in which the Dependencies of Layer 1 cite it for 1.5–1.7.

## N02 — The two theorems appended to `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` stand after `end TauCetiRoadmap.CATZeroSpaces`, so `averaged_quadrilateral_of_commute` and `averaged_quadrilateral_prod_le_sum` are declared in the root namespace; writing the prefix in the name (`theorem TauCetiRoadmap.CATZeroSpaces.averaged_quadrilateral_of_commute …`) puts them in the roadmap's namespace without touching an existing line.

## Deferred findings

- D01 — stands

## Previous findings

The previous report had no finding (no R-numbered remark). Its other remarks at this head:

- C01 — repaired: the description now reads "Prerequisites not yet on main or in an open pull request: HyperfiniteLengthCategories and its Parts II, III, IV and VI", and names the two declarations appended to the CATZeroSpaces Lean file.
- C02 — not repaired: deferred (D01)
- N01 — not repaired: line 480 still lists "ExtractionOfGaussianFlags §2.5" for 2.11; raised again as N01.
- N02 — not repaired: both theorems still follow `end TauCetiRoadmap.CATZeroSpaces`; raised again as N02.

## Verified sound

Incremental re-review of 0 changed lines since 0371f12: the folder's three files are byte for byte those of the previous review; what was read anew is the pull request's title and description.

The description against the head, sentence by sentence: the raw cube constants (first β³ columns, r/10⁶, 2¹⁰⁰·r·(|S| + 1), r/β³⁷) are those of 2.17 and the Summary; the chain PartIV → PartVI → VerticalFluxReductionPartIII → the three arithmetic results is the Summary's and the Downstream consumers'; the Lean file declares exactly one theorem, `exists_sample_abs_sub_tsum_le`, and its docstring names the power law, the charge theorem, the raw cube theorem and 2.16(a) as not statable; the change outside the folder is 48 lines appended to `TauCetiRoadmap/CATZeroSpaces/README.md` (one section, §1.4, between §1.3 and `### Examples`) and 26 lines appended to its `Suggested.lean` (two theorems), no old line changed; CATZeroSpaces and ApproximateNashEquilibria are on main; SamplingFromExpandingNets (#9158), ExtractionOfGaussianFlags (#9330) and ExtractionOfGaussianFlagsPartII (#9329) are open pull requests that the merge-order block lists before this one; no HyperfiniteLengthCategories roadmap is on main or in an open pull request; #8409 adds a different §1.4 ("The averaged quadrilateral inequality", translations of a finite abelian group) and stands first in the shared-folder order. No sentence is contradicted, and no change of the pull request is left unstated.

| statement | instances tried | values computed (each side) | result | change |
| --- | --- | --- | --- | --- |
| 2.16(c) and Lean `exists_sample_abs_sub_tsum_le` (the one declaration the description names) | b = 10; I empty; one-sided sample on {0, 1} | 2nε² = 2·10⁸/200² = 5000 against log 2 + 10 ≈ 10.69; card 0 gives log 0 = 0 ≤ b and a PMF's support is nonempty; 1/2 − 1 ≤ 1/10 but 1 − 1/2 > 1/10 | true | none |
| CATZeroSpaces §1.4(ii)–(iii) (the supplier addition the description names) | unit square with the two flips; 4-cycle g = h on the square's corners; empty list | 2 + 2 ≤ 2·1 + 2·1, equality; E(g²) + E(1) = 2 + 0 ≤ 4; 0 ≤ 0 with D(x, x) = 0, and D ≡ 1 gives 1 > 0 | holds | N02 |

The rows of the other statements stand as in the previous review, of `0371f12`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | CATZeroSpaces §1.4 | yes (this head) | yes, finite form | no section changed; resolved again because the description names it; the other rows stand as in the previous review |

- Source locators checked against the text this round: 2 (OAI26lib Current/Power.lean `power_law`, line 27, carries the hypothesis `V.dim = 1`; Current/Fall.lean `Trail`, line 26, has the field `dim : V.dim = 1`), both for the `Scope:` line.
- Library declarations opened at the pin: none anew; the elaborated type of `exists_sample_abs_sub_tsum_le` equals 2.16(c), with no section binder to lose.
- Cross-roadmap citations resolved again: CATZeroSpaces §§1.3, 1.4 at this head; CATZeroSpaces on main ends Layer 1 at §1.3; #8409's head has its own §1.4 and declares `TauCetiRoadmap.CATZeroSpaces.averaged_quadrilateral_inequality`, no name shared with this pull request's two theorems.
- Automatic checks, run again at this head: every check of the full run passes; dependency check `depcheck: 168 roadmaps, 950 edges, 0 problem(s)`; section check `sections: 0 finding(s)`, with SamplingFromExpandingNets read at its open head; supplier gaps: none.
- Elaboration: `Suggested.lean` gives `sorry` as its only warning; `TauCetiRoadmap/CATZeroSpaces/Suggested.lean` elaborates with `sorry` warnings only.
- Fingerprints: the pull request adds this roadmap, so no unit of the folder changes fingerprint and there is no record to read. `metadata.toml` has `topic = "math.MG"` and `core = true`.
- Filed text: 17 sections compared (in the previous review; no passage changed since); departures: none.
- Headlines: as in the previous review; the standard form of sampling is stated, the other four statements are named in the module docstring as not statable.

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIV, SamplingFromExpandingNets and SamplingFromExpandingNetsPartII; nothing shared (as in the previous review; no other open pull request changes this folder, drops an id it cites, or defines one it cites). Outside the lists, CATZeroSpaces §1.4 has two adders (D01).

Source independence: changed passages only: none changed, so nothing new to compare; the previous comparison stands (34 passages with 2 sources, none shared; largest share OAI26lib, 17 of 23 locator lines; contents compared with OAI26lib's Current and Kayak folders: independent).

Research link: the raw cube theorem is the first two steps of the collection's proof of OAI26TSF Theorem 13.5, extraction of Gaussian flags (OpenAI, 2026, p. 350), which that manuscript uses toward finiteness of Tate–Shafarevich groups; 2.16(c) is the two-sided form of the Lipton–Young sampling theorem of ApproximateNashEquilibria §3.1. Rests on the README's Summary and Scope and on OAI26TSF §13.

Scope: POSSIBLY OUT OF SCOPE — published mathematics: the every-object clauses 1.3(f), 1.6(e), 1.7(a) and 2.10(c), among them the Summary's form of the power law, are written for this roadmap; OAI26lib proves their dim V = 1 forms only (Current/Power.lean `power_law` and Current/Fall.lean `Trail` assume `V.dim = 1`, read again this round) and no refereed source states them, so maintainers' decision 1 does not reach them. The rest meets decision 1: field mathematics; headlines carried by OAI26lib `power_law`, `charge`, `empirical`, `raw` (openai/math, unrefereed); no author matches CBirkbeck.

## Not verifiable

- That the collection's declarations have closed terms: the library was read as text at the cited commit, not built.
- The HyperfiniteLengthCategories citations: those roadmaps are neither on main nor in an open pull request, so their section ids were not resolved again this round and may still change.

## Source issues

- none

## For the human reviewers

- Scope: the every-object clauses 1.3(f), 1.6(e), 1.7(a), 2.10(c) (README Conventions, "Numbering" and "Statuses and sources") are this roadmap's own; OAI26lib Current/Power.lean `power_law` assumes `V.dim = 1`; no refereed source found. Same fact as the previous reviews reported.
- Licence: `exists_sample_abs_sub_tsum_le` (TauCetiRoadmap/ExtractionOfGaussianFlagsPartIII/Suggested.lean) has the hypotheses, the binder names `hb`, `hn`, `f` and the conclusion of OAI26lib Empirical.lean `empirical` (standard form), with `PMF` for `FProb`; repository openai/math, Apache-2.0 by the filed licence statement.
