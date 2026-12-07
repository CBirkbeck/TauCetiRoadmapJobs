# Review of ConvexityToric (pull request #4352 at 2279c5e)
Folder: `TauCetiRoadmap/SymplecticGeometry/ConvexityToric/`
**Verdict:** accepted

**Summary.** An incremental re-review of the 8 lines changed since `cdf5b6b`: the title of Lerman's paper is restored to its published wording, and the three headings the rename reworded now each carry a line with their former link anchor. Both remarks of the previous review are settled, the change touches no statement, locator, Lean declaration, layer id or supplier, the file elaborates with `sorry` as its only warning, and the dependency check reports no problem. Accepted, with no finding, no small correction and no format note. Two points remain for the human reviewers: the choice of terminology and the host of one source.

## Previous findings

The previous review had no finding (R); its two non-blocking remarks are accounted for here.

- C01 — repaired: the References (line 1144) read "Lerman, *Gradient flow of the norm squared of a moment map*, Enseign. Math. 51 (2005), 117–127", the paper's own title; the description's "Cited paper titles" unchanged now holds for this folder.
- N01 — repaired: lines `<a id="layer-2-morsebott-and-moment-map-topology"></a>`, `<a id="21-moment-components-and-equivariant-perfection"></a>` and `<a id="33-the-word121-bottsamelson-moment-polygon"></a>` stand before the Layer 2, 2.1 and 3.3 headings.

## Verified sound

| Statement (cited by the changed passage) | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Kept anchors before Layer 2, 2.1, 3.3 (lines 324, 328, 519) | anchors of the merge-base headings "Layer 2: Morse–Bott and moment-map topology", "2.1 Moment components…", "3.3 The word121 Bott–Samelson moment polygon" | lower-case, punctuation and en dash dropped, spaces to hyphens: `layer-2-morsebott-and-moment-map-topology`, `21-moment-components-and-equivariant-perfection`, `33-the-word121-bottsamelson-moment-polygon`; equal to the three lines | correct | none |
| 3.3 fixed-point table and trace (heading after the new anchor, lines 584–595) | rows (e₁,12,e₁), (e₁,13,e₃), (e₂,23,e₃); count of fixed flags | a(1,0,0)+b(1,1,0)+c(1,0,0)=(a+b+c,b,0); a(1,0,0)+b(1,0,1)+c(0,0,1)=(a+b,0,b+c); a(0,1,0)+b(0,1,1)+c(0,0,1)=(0,a+b,b+c); each sums to a+2b+c; 2 lines L₁ × 2 planes × 2 lines L = 8 | true | none |
| 3.3 Check at (e₁,12,e₂), weights (1,1,1) (line 554) | (1,0,0)+(1,1,0)+(0,1,0) | (2,2,0), trace 4 = a+2b+c | true | none |
| 2.1 even index of momentum components (heading after the new anchor) | CP¹ with height function | critical points the two poles, indices 0 and 2, coindices 2 and 0 | consistent | none |
| References, Lerman 2005 (line 1144) | title on the paper's first page (arXiv:math/0410568v2), as read in the previous review | paper and head both: "…of a moment map" | agrees | none |

The rows for the untouched statements stand as in the previous review, of `cdf5b6b`.

- Change read line by line: 7 insertions (3 anchor lines with their blank lines) and 1 changed line (the Lerman title); `Suggested.lean` unchanged since `cdf5b6b`.
- Record kept: the 5 layers of the README at the merge base are at the head with their ids and subjects; Layer 2's title differs by the renamed word only; 0 Lean declarations removed, added or restated.
- Links to the three former anchors: searched main and the heads of the open roadmap pull requests, none found; the two citations of the Layer 2 title by name (BordismFormalGroups, lines 138 and 3680) agree with this head.
- Changes outside the pull request's own roadmap folders against main: none (the earlier one-word edit to the completed AnalyticToricGeometry roadmap is gone; the files listed as changed since `cdf5b6b` are main merged into the branch).
- Elaboration of `Suggested.lean` at the pins: exit 0, five `sorry` warnings, nothing else. Dependency check output: `depcheck: 52 roadmaps, 231 edges, 0 problem(s)`.
- Pull request text against the head: "The completed roadmaps are left alone", "Every renamed heading keeps its old link anchor", "Cited paper titles" unchanged, "Lean identifiers and file paths" unchanged and "Only comments change in the Suggested.lean files" all hold for this folder; nothing to correct.
- Overlap facts: no cited id dropped by an open pull request, none defined only by an open revision, none of this roadmap's ids dropped; the four other open pull requests reported as conflicting do so in GaugeQuiltFieldTheory and GeometricQuantization, not in this folder, and the description states the order (they go first, the rename is reapplied).

Overlap check: read HamiltonianReduction, GeometricQuantization, SymplecticGeometry (family index); nothing shared: the change moves no ownership and the ids they cite are unchanged.

Source independence: changed passages only; 1 passage (the restored reference title) compared with 1 source (Lerman), a title and nothing else shared; largest share Cannas da Silva, 13 of about 63 locators, as in the previous review; arrangement not compared (the change adds, removes and reorders no layer).

Research link: the headline targets are the convexity theorems of Atiyah (1982), Guillemin–Sternberg (1982) and Kirwan (1984), the Duistermaat–Heckman theorem (1982), and the classifications of Delzant (1988) and Lerman–Tolman (1997); from the README's references and overview.

## Not verifiable

- The Hilgert–Neeb–Plank and Kirwan locators stand in sentences the change does not touch and were not opened.

Automatic checks set aside as false positives: the scan for leftover HTML anchor lines flagged the three `<a id="…"></a>` lines; each stands directly before a heading the rename reworded and holds that heading's former anchor, which is the form a kept anchor takes, although no other roadmap links to them today.

## Source issues

- none

## For the human reviewers

- **Terminology.** The pull request replaces the term "moment map" by "momentum map" across the symplectic roadmaps while Tau Ceti's declarations keep `MomentMap` in their names; README prose and library names then differ. Whether to adopt the term is yours.
- **Licence.** Cannas da Silva's notes were read (in the previous review) from the ETH page the README links (`~acannas`); the sources service accepted it as an author's page only after the account name was supplied as a name variant. Please confirm the host.
