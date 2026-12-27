# Review of ExtractionOfGaussianFlags (pull request #9330 at 33b19a5)
**Verdict:** accepted

**Summary.** Accepted: the one sentence the folder changed since 3e066a8, the mesh sentence of 3.10(d), now carries the hypothesis its construction needs, and the description's paragraph on dependencies now names the five HyperfiniteLengthCategories suppliers as prerequisites that are not yet in the repository. There is no finding. One small correction remains on the description (its Validation paragraph says the diff touches no path outside the roadmap folder, while the supplier additions change three files there) and one format note is carried; neither blocks. Two points are left for a human: the merge order relative to the HyperfiniteLengthCategories family, and a licence question on the two Lean definitions.

## C01 — The description's Validation paragraph says the diff has no path outside the roadmap folder, but the supplier additions change three files there

The Validation paragraph of the description ends by saying that the diff outside the folder has 0 paths. Against the base the pull request changes three files outside `TauCetiRoadmap/ExtractionOfGaussianFlags/`: `TauCetiRoadmap/StandardDistributions/README.md` (47 lines added, §1.13), `TauCetiRoadmap/StochasticOrders/README.md` (35 lines added, §4.6) and `TauCetiRoadmap/StochasticOrders/Suggested.lean` (11 lines added, the theorem `eq_of_integral_max_sub_pow_eq`). The paragraph "Supplier additions" two lines above says so correctly, so the description contradicts itself for a reader who checks the count.

A clause that would be right: "outside the roadmap's folder the diff changes only the supplier additions named above (three files: the READMEs of StandardDistributions and StochasticOrders and the `Suggested.lean` of StochasticOrders)".

## N01 — The *Needs:* lines give the HyperfiniteLengthCategories roadmaps by name only and point to the layer's Dependencies for the sections

Carried from the previous review, unchanged at this head: the section-level edges to those five roadmaps are written, signed, only in the three Dependencies paragraphs. Once the family has text in the repository, the signed sections can stand on each *Needs:* line, as StandardDistributions §1.13 and StochasticOrders §4.6 already do in 1.2 and 2.6.

## Previous findings

The previous report (of 3e066a8) had no finding; its two small corrections and its format note are accounted for here.

- C01 — repaired: the description now reads "HyperfiniteLengthCategories and its Parts II, III, IV and VI, which every section but 2.8 cites, are not yet in the roadmap repository and must reach it before this pull request merges".
- C02 — repaired: 3.10(d), line 351, now reads "For G-moderate a ≤ b and d > 0 with 1/d G-moderate, mesh(a, b, d) = uniform(a, b, max(⌈(b − a)/d⌉, 1)) has mesh (a, b, min(b − a, d/2), d)". The repair introduced no new problem: the Checks of 3.10 and the Examples of Layer 3 use mesh only at a ≤ b.
- N01 — not repaired: the *Needs:* lines of all 14 sections still name the family in a closing clause; written again above as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 3.10(d) mesh(a, b, d), as changed | (0, 1, 3/10); (0, 1/5, 3/10); a = b = 0, d = 1; (1, 0, 1), now excluded | x = 10/3, n = 4, width 1/4 ∈ [3/20, 3/10], 5 ≤ 16/3 points; n = 1, width 1/5 ∈ [3/20, 3/10]; n = 1, grain {0}, no cell, 1 ≤ 2 points; a > b gave lo = 0 ≠ 1 | true under a ≤ b | none |
| 3.10(d) hypothesis "G-moderate a ≤ b" against the supplier and the route | grain = set of G-moderate hyperreals; n = max(⌈(b − a)/d⌉, 1) | a, b G-moderate make the points a + k(b − a)/n G-moderate; 1/d and b − a G-moderate make n G-moderate, as uniform requires; ⌈x⌉ ≤ 1 gives 0 ≤ b − a ≤ d | consistent with uniform and the route of (d) | none |
| 3.11(a) grid, which the changed text feeds | line(−certRadius, step, 2·halfGrid) | hi = −certRadius + 2·Q_508000000·Q_508500000/Q_508500000 = certRadius, since certRadius = Q_508000000 (Conventions); built by line, not mesh, so the new hypothesis does not touch it | unaffected | none |

The rows of the previous review for the untouched statements stand as in the previous review, of 3e066a8.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.10 | HyperfiniteLengthCategories (§§2.4, 2.5, 3.7, 3.8, 4.9, 4.12) | board design only | headings exist | the family has no text in the repository |
| 3.10 | HyperfiniteLengthCategoriesPartII (§§1.2, 2.6, 2.7, 3.8, 4.12) | board design only | headings exist | as above |
| 3.10 | HyperfiniteLengthCategoriesPartIII (§3.9) | board design only | heading exists | as above |
| 3.10 | HyperfiniteLengthCategoriesPartIV (§§1.1–1.4, 2.5, 2.6) | board design only | §1.1 read: yes | a grain is a nonempty internal finite set of G-moderate hyperreals with lo, hi, ceil: the changed sentence's "G-moderate a ≤ b" is what it requires |

- Changed passage: one sentence of 3.10(d) (2 lines of the diff); no section, target, source or Lean statement added or changed; no file changed outside the folder since 3e066a8.
- Source locators: none new. The previous review compared 3.10(d) with `mesh` and `mesh_spec` of the collection (RC/Flags/Mesh.lean), which take a ≤ b; the head now agrees with them.
- Cross-roadmap citations resolved for the changed section: the four rows above; HyperfiniteLengthCategoriesPartIV §1.1 opened in its accepted design.
- Automatic checks: every check passed at this head. My reruns: "depcheck: 168 roadmaps, 951 edges, 0 problem(s)"; "sections: 0 finding(s)", with GlobalAndLocalRegisters and SamplingFromExpandingNets read at their open heads; the whole gate with every count 0 and no supplier gap.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ExtractionOfGaussianFlags/Suggested.lean` gives six `sorry` warnings and nothing else; the file is unchanged since 3e066a8.
- The pull request's text: title and description read against the head and the diff against the base (6 files, 801 insertions). Checked and true: a new roadmap of three files; the three end goals and the chain through VerticalFluxReduction and RestrictionToSynchronizedIntervals as the README's Summary gives them; StandardDistributions §1.13 and StochasticOrders §4.6 with its Lean signature, at the end of Layers 1 and 4, with no other line of those folders changed; the one statable headline and the docstring's reason for the other two; the five family suppliers neither on main nor in an open pull request. One sentence is false: C01.
- Filed text: one paragraph compared (§10(d) of the filed text, board issue 42163); departures: none. The filed sentence defines mesh(a, b, d) through uniform, which the filed text gives only for G-moderate a ≤ b; the head writes that hypothesis out, and without it the sentence fails at (a, b, d) = (1, 0, 1).
- Overlap: no open pull request changes this folder, drops an id it cites or adds §1.13 or §4.6 to the two suppliers.

Overlap check: read ExtractionOfGaussianFlagsPartVI (its scope and ownership) and searched ExtractionOfGaussianFlagsPartII and SamplingFromExpandingNets for the object the change touches, mesh(a, b, d): none of the three states or owns it, so 3.10(d) is its only owner; the ownership of the other objects stands as the previous review recorded it.

Source independence: changed passages only; 1 passage compared with 1 source (the mesh sentence against the filed route and the collection's `mesh_spec` as the previous review recorded it), none shared; largest share OAI26lib, 18 of 34 source mentions; arrangement not compared again, no layer added, removed or reordered.
Research link: 2.8 reformulates OAI26TSF Theorem 13.5 (extraction of Gaussian flags, p. 350), and 2.9(e) is compared with its Theorem 13.17 (p. 383); OpenAI (2026) use both toward finiteness of Ш and the results on elliptic curves over ℚ (OAI26TSF, OAI26BSD; unrefereed). Rests on the README and on OAI26TSF, which I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests. Both headlines are in openai/math at 25d68c0 (`Solver`/`solver`; `SheetMusic`/`sheet_music`), the hinge moments are `owe` and `tail` of RC/Leaf/Normal, and OAI26TSF builds on arithmetic tensor geometry. Field: mathematics. No cited author matches CBirkbeck.

## Not verifiable

- The HyperfiniteLengthCategories family can be read only in its accepted board designs, not in the roadmap repository: the headings 3.10 cites exist there and HyperfiniteLengthCategoriesPartIV §1.1 was read; the others were checked for their headings only.
- The generated blocks of the description (the list of open suppliers and the merge-order paragraph) are outside the check of the text; they were not compared with the open pull requests.

## Source issues

- none

## For the human reviewers

- Merge order: HyperfiniteLengthCategories and its Parts II, III, IV and VI are cited by every section but 2.8 and stand earlier in the merge order, but are neither on main nor in an open pull request (accepted board designs only); the description now says so, and its generated merge-order paragraph lists none of them.
- Licence: in `TauCetiRoadmap/ExtractionOfGaussianFlags/Suggested.lean`, the bodies of `gaussOwe` and `gaussTail` equal `owe` and `tail` of openai/math, lean/OAI/NumberTheory/RankCircuits/Leaf/Normal.lean (Apache-2.0); four theorems match `tail_le`, `tail_lip`/`owe_lip`, `tail_scale`/`owe_scale`, `tail_exp` in statement, not in name.
