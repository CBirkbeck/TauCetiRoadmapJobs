# Review of StructuralRamseyAndTopologicalDynamics (pull request #10880 at 65fb60b)
**Verdict:** accepted

**Summary.** This folder is ready for human approval. The PR description matches the ownership change at README lines 843–846, including the distinction between ordinary copies and the induced copies supplied by §2.4. There are no findings, small corrections or format notes. Two earlier licence questions remain for human review.

## Previous findings

- None at `0843323`. The folder is unchanged.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §2.4 gives induced Ramsey graphs after forgetting the order | Ordered edge, P₃ and K₁,₃ with both centres first, two colours | Of eight colourings, six give one monochromatic ordered induced P₃ and two give three. Forgetting order gives the same counts of vertex sets. | holds | none |
| GraphRamseyNumbers §0.1 uses ordinary containment | P₃ in a single-colour K₄ | 4 × 3 × 2 = 24 injective homomorphisms, 0 induced embeddings because the leaves become adjacent. | agrees | none |

All other rows stand as in the previous review of `0843323`.

- The title and description account for the single ownership edit against `01816cc` (+4/−1), with all five layers, suppliers and Lean declarations unchanged.
- No changed passages intersect the 15 sampled sections. No new source locators required checking.
- Three pinned Mathlib declarations checked in `Mathlib/Combinatorics/SimpleGraph/`: `Copy.lean` lines 87 and 244 and `Maps.lean` line 415.
- Three ownership references resolved. No changed `*Needs:*` citations. The corresponding entry in #6810, README line 844, retains the base wording.
- All automatic checks passed, including the targeted build and supplier-gap check. No fingerprints changed.
- `depcheck: 160 roadmaps, 1120 edges, 0 problem(s)` and `sections: 0 finding(s) against 01816cc5e2fa (CYCLE, UNRESOLVED and HELD block)`.
- `Suggested.lean` elaborated with only 24 `sorry` warnings. The 96 named signature probes passed. No missing hypothesis affects §2.4 (lines 442–469).
- Filed text: none found.

Overlap check: read RamseyNumbers (complete targets), GraphRamseyNumbers (ordinary copies of non-complete targets), ArithmeticRamseyTheory (Hales–Jewett numbers), RandomGraphs (Fraïssé limits), CountableStructureSpaces (logic action) and CountableStructureSpacesPartII (Borel reductions). This roadmap owns §2.4. No competing induced Ramsey number target surfaced.

Source independence: changed passages only, 0 passages and 0 sources since `0843323`. KPT remains the largest share at 27 of 68 locators. The earlier independent arrangement assessment stands because no layer changed.

Research link: Layers 1–3 are the correspondence of Kechris–Pestov–Todorčević (2005) between Ramsey classes, extreme amenability and universal minimal flows; Layer 4 reaches Angel–Kechris–Lyons (2014) on unique ergodicity. Nguyen Van Thé (2013) builds on it. Rests on the README and its sources.

Scope: mainstream mathematics — the change adds no section, target or source. Headlines: Kechris–Pestov–Todorčević, Geom. Funct. Anal. 15 (2005), 106–189; Angel–Kechris–Lyons, J. Eur. Math. Soc. 16 (2014), 2059–2095; both venues read from the arXiv records' journal references. No cited work is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- No new item. The earlier source access limitations concern unchanged sections.

## Source issues

- none

## For the human reviewers

- **Licence.** Henson, Pacific J. Math. 38 (1971): the publisher's host is not one the sources service classifies, so the §0.4 locators were never checked against the text (untouched by this change).
- **Licence.** §4.5 follows an arXiv preprint (2210.08937) for Oxtoby's subshift; the original papers it credits were not read (untouched by this change).
