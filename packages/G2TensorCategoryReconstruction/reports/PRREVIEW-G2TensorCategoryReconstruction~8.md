# Review of G2TensorCategoryReconstruction (pull request #6762 at a4d0364)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding, and both of that review's small corrections to the description are repaired. This round read the title and description as they stand now against the head: they describe it correctly, except that the paragraph on the other open revisions of BraidedFusionAndModularData leaves out one that adds a different section under the same number 3.4. One small correction, not blocking; two facts are left for the human reviewers.

## C01 — The description does not name the open revision that also adds a §3.4 to BraidedFusionAndModularData

The paragraph **Overlap and textual conflict with the other open revisions of BraidedFusionAndModularData** names #6418, #6845, #7707 and #6759. A fifth open pull request, #9792, also revises that README, and at its head the section after §3.3 is "### 3.4 Modular identities over fields that split the category", whereas this pull request adds "### 3.4 Nondegenerate subcategory factorization". Two sections cannot keep the number: the second to merge renumbers its addition and its citations. Here those are the needs line of §4.2 (README line 412, "BraidedFusionAndModularData §§0.1, 0.2, 3.4") and the supplier contract at line 703, besides the description's own "§3.4" throughout.

Would you add a sentence such as: "#9792 also adds a section numbered 3.4 to that README (modular identities over fields that split the category); whichever of the two merges later takes the next free number and updates its citations, for this pull request the needs line of G2TensorCategoryReconstruction §4.2 and its supplier contract"?

## Previous findings

The previous review, of `a4d0364`, had no finding (no R01). Its two small corrections:

- C01 — repaired: the description now reads "PivotalSpherical §§6.4, 11.6 and its own §§0.1, 0.2, 1.2, 2.3", which is the needs line of BraidedFusionAndModularData §3.4 at this head.
- C02 — repaired: "The BMW supplier #7188 has merged, so BMWAlgebras §1.1 is on `main`"; BMWAlgebras is on main with "### 1.1 The presentation", so the 19 references to the two open suppliers are the only unmerged ones.

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description: §3.4's needs | needs line of BraidedFusionAndModularData §3.4 at the head | description: own §§0.1, 0.2, 1.2, 2.3; FTEMC §0.5; PivotalSpherical §§6.4, 11.6; TMC §§1.1, 3.1; Ocneanu §1.1; head: the same ten | agrees | none |
| Description: "BMWAlgebras §1.1 is on `main`"; only #6759 and #6755 unmerged | main at `ece7efb`; needs line of §4.3 | `TauCetiRoadmap/BMWAlgebras/README.md` has "### 1.1 The presentation"; section check reads only the cubic and polynomial suppliers at open heads | agrees | none |
| Description: "PresentationsOfMonoidalCategories §§1.1–5.2 (on `main`)" | headings on main; needs lines of §§4.1 | main has §§1.1 … 5.1, 5.2; README cites §§1.1, 1.2, 2.2, 2.3, 3.2, 4.1, 4.2, 5.1, 5.2 | agrees | none |
| Description: "eighteen sections", levels −2, −1, 0, 3, 6 | headings of Layers 0–5 | `3+3+3+3+4+2=18`; §4.2 is `k=−2`, §4.4 is `−1, 0, 3, 6` | agrees | none |
| Description: "in characteristic 5 the roots coalesce at a=2" (§4.1) | `a²+a−1` and its derivative at `a=2` in 𝔽₅ | `4+2−1=5≡0`; `2a+1=5≡0` | double root; true | none |
| Description: three admitted interfaces, four changed files | elaboration; diffstat against main | `sorry` warnings at lines 52, 72, 83 only; 4 files changed (two READMEs, `Suggested.lean`, `metadata.toml`) | agrees | none |
| Description: which open revisions touch BraidedFusionAndModularData (C01) | open heads changing that README | named: #6418, #6845, #7707, #6759; also open: #9792, whose §3.4 is "Modular identities over fields that split the category" | one unnamed, same id | C01 |
| Description: where #7707 and #6759 edit that README | line ranges of each head against main | #7707: lines 293 (PivotalSpherical paragraph), 351 ([DGNO]); #6759: 65–68 (§0.2), 303–304 (supplier paragraph); this head: 294, 297, 304, 347, 351 | agrees | none |

The rows of the earlier reviews for the roadmap's statements stand as in the previous review, of `a4d0364`: the folder did not change.

No section changed, so no table of supplier citations of changed sections is owed.

- Folder: 0 changed lines since `a4d0364`; no file changed outside the folder since; no layer, section, source or declaration added or removed; fingerprints: no unit of this folder changes.
- Pull request text against the head: title and every paragraph of the description read; 8 statements checked with values (table); changes outside the two roadmap folders the pull request owns: none.
- Cross-roadmap facts resolved this round: 5 (BMWAlgebras §1.1 and PresentationsOfMonoidalCategories §§5.1, 5.2 on main; BraidedFusionAndModularData §3.4 at this head and at the head of #9792; the edit ranges of #7707 and #6759).
- Source locators checked this round: none; the diff is empty and adds no locator.
- Automatic checks: all passed. Dependency check: `depcheck: 165 roadmaps, 1108 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`; citations of CubicBraidAlgebrasAndPathRigidity and G2PolynomialRecognitionAndDeformations read at the heads of the pull requests that add them.
- Elaboration of `Suggested.lean` at this head: `sorry` the only warning (three).
- Filed text: none found.

Overlap check: read CubicBraidAlgebrasAndPathRigidity, G2PolynomialRecognitionAndDeformations, TypeAFusionReconstruction, PresentationsOfMonoidalCategories, OcneanuRigidity, QuantumGroupModularData; the change adds no object; F- and R-symbol model: PresentationsOfMonoidalCategories, cited; rank-two classification: this roadmap.

Source independence: changed passages only: 0 passages compared, since the folder did not change; largest share G with G3 (Martirosyan–Wenzl), as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the reconstruction theorem of Martirosyan–Wenzl (2025) for ribbon categories with G₂ fusion rules, built on their path-rigidity paper (2020); Layer 4 uses Ostrik (2003) and Tuba–Wenzl (2005); Layer 5 connects to Kuperberg's spiders (1996), Gannon (2002) and Snyder–Spencer (2026). Rests on the sources read.

Scope: mainstream mathematics — the headline reconstruction is Martirosyan–Wenzl, arXiv:2510.09922 (a preprint), counted with refereed literature stating its notions: Tuba–Wenzl, J. reine angew. Math. 581 (2005), read from its erratum; Kuperberg, Comm. Math. Phys. 180 (1996), and Rowell, J. Pure Appl. Algebra 212 (2008), from the arXiv records; no cited work is the pull request author's.

## Not verifiable

- The description's account of the author's own runs (the public build of 56,105 jobs, the blobs matching an integration commit, the importing consumer and its axiom output, the topic and fingerprint runs, the counts "15" and "111" of section references): not reproduced beyond the elaboration and the checks at the pins here.
- The description's statement that the finite Kac–Walton check for −2 ≤ k ≤ 30 is unchanged: the computation was not run again this round.

## Source issues

- none

## For the human reviewers

- Section 5.2's statements at `3∤k` (automorphisms at `k=1, 2, 4`, the identification `C(Q)≃C(−Q)` at `k=4`, triviality for `k≥5`) are in no source and contradict [G3] Theorem 6.9; an earlier review reproduced the computation for `−2≤k≤30` only.
- Both files carry an author line naming AI tools, the README's with an e-mail address (last line of the README, line 2 of `Suggested.lean`); whether roadmap files carry such a line is yours to decide.
