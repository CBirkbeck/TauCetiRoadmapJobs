# Review of G2TensorCategoryReconstruction (pull request #6762 at a4d0364)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding, and that review's one small correction to the description is repaired: the description now names #9792, the other open revision that adds a section numbered 3.4 to BraidedFusionAndModularData, and says what the second to merge renumbers. The title and description as they stand now were read against the head and describe it correctly. No small correction and no format note; two facts are left for the human reviewers.

## Previous findings

The previous review, of `a4d0364`, had no finding (no R01). Its one small correction:

- C01 — repaired: the description now says "#9792 also edits that README: it adds §§1.3 and 1.4 and a different section under the same number", and that the second to merge "renumbers its section to the next free number (3.5) and updates its citations".

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Description: #9792 adds §§1.3, 1.4 and another §3.4, and [Nik19] directly after [DGNO] | headings and references of BraidedFusionAndModularData at head `de06a88` of #9792, against main | new there: 1.3, 1.4, "3.4 Modular identities over fields that split the category"; [Nik19] is the entry after [DGNO]; this head: "3.4 Nondegenerate subcategory factorization" | agrees | none |
| Description: a three-way merge of the two heads "stops with exactly these two conflicts" | in-memory merge of `a4d0364` with `de06a88` | one conflicted file, two conflict regions: the end of Layer 3 (both §3.4) and the reference list after [DGNO] | agrees | none |
| Description: what this pull request renumbers if second (heading, Checks, supplier paragraphs, [EGNO] and [DGNO] entries; needs line of §4.2 and supplier contract here) | every mention of 3.4 in the two READMEs at the head | BraidedFusionAndModularData: heading, "Checks for 3.4", supplier paragraphs, [EGNO] and [DGNO] entries; this roadmap: needs line of §4.2 and the supplier contract; its other "3.1–3.4" are QuantumGroupsAtRootsOfUnity's | agrees; complete | none |
| Description: §3.4's needs | needs line of BraidedFusionAndModularData §3.4 at the head | description: own §§0.1, 0.2, 1.2, 2.3; FiniteTensorAndExactModuleCategories §0.5; PivotalSpherical §§6.4, 11.6; TensorMoritaAndCentres §§1.1, 3.1; OcneanuRigidity §1.1; head: the same | agrees | none |
| Description: "BMWAlgebras §1.1 is on `main`"; PresentationsOfMonoidalCategories §§1.1–5.2 on main | headings on main | BMWAlgebras "### 1.1 The presentation"; PresentationsOfMonoidalCategories "### 1.1 The model" … "### 5.2 Rigidity" | agrees | none |
| Description: "eighteen sections"; three admitted interfaces; four changed files | numbered headings; elaboration; diffstat against main | 18 headings `k.n`; `sorry` warnings at three declarations only; 4 files (two READMEs, `Suggested.lean`, `metadata.toml`) | agrees | none |
| Description: only the two open suppliers are unresolved on main | section check and dependency check at this head | citations of CubicBraidAlgebrasAndPathRigidity and G2PolynomialRecognitionAndDeformations read at their open heads; 0 findings; no UPWARD or CYCLE line | agrees | none |

The rows of the earlier reviews for the roadmap's statements stand as in the previous review, of `a4d0364`: the folder did not change.

No section changed, so no table of supplier citations of changed sections is owed.

- Folder: 0 changed lines since `a4d0364`; no file changed outside the folder since; no layer, section, source or declaration added or removed; no unit of this folder changes fingerprint.
- Pull request text against the head: title and every paragraph of the description read; 7 statements checked with values (table); changes outside the two roadmap folders the pull request owns: none.
- Cross-roadmap facts resolved this round: 4 (BraidedFusionAndModularData at this head, on main and at the head of #9792; BMWAlgebras §1.1 and PresentationsOfMonoidalCategories §§1.1, 5.2 on main).
- Source locators checked this round: none; the diff is empty and adds no locator.
- Automatic checks: all passed. Dependency check: `depcheck: 168 roadmaps, 1149 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, the two open suppliers read at the heads of the pull requests that add them.
- Elaboration of `Suggested.lean` at this head: `sorry` the only warning (three).
- Two adders of one id: BraidedFusionAndModularData §3.4 is added by this pull request and by #9792; the second to merge renumbers its addition and its citations, as the description now says.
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
