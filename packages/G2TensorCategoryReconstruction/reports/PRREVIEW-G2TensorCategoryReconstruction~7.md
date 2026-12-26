# Review of G2TensorCategoryReconstruction (pull request #6762 at a4d0364)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, which had no finding, and that review's one small correction, on the description's validation paragraph, is repaired. This round read the title and description against the head: they describe it correctly except in two places, an incomplete list of what the added BraidedFusionAndModularData §3.4 needs and a count of unmerged supplier references that leaves out BMWAlgebras §1.1. Two small corrections, neither blocking; two facts are left for the human reviewers.

## C01 — The description's list of what BraidedFusionAndModularData §3.4 consumes is shorter than the section's needs line

The description says that §3.4 consumes OcneanuRigidity §1.1 "together with TensorMoritaAndCentres §§1.1, 3.1, FiniteTensorAndExactModuleCategories §0.5, PivotalSpherical §11.6 and its own §2.3". At this head the needs line of §3.4 (`TauCetiRoadmap/BraidedFusionAndModularData/README.md`, line 261 and after) reads "§§0.1, 0.2, 1.2, 2.3; FiniteTensorAndExactModuleCategories §0.5; PivotalSpherical §§6.4, 11.6; TensorMoritaAndCentres §§1.1, 3.1; OcneanuRigidity §1.1". A reader of the description does not learn that the section also rests on PivotalSpherical §6.4 (the Deligne product) and on §§0.1, 0.2 and 1.2 of its own roadmap.

Would you write "PivotalSpherical §§6.4, 11.6 and its own §§0.1, 0.2, 1.2, 2.3"?

## C02 — The validation paragraph counts the unmerged supplier references as those of two pull requests, and the head has a third

The paragraph **Validation** says "the sections check retains only the existing 19 unmerged supplier references, 15 in #6759 and four in #6755". The needs line of §4.3 (README line 452) also cites BMWAlgebras §1.1, and BMWAlgebras is not on main: it is the new roadmap of the open pull request the same description lists as its third dependency. The four references to G2PolynomialRecognitionAndDeformations (§§0.1, 1.1, 1.2, 3.1, on the needs line of §5.1) agree with the count.

Would you add "and BMWAlgebras §1.1 in #7188" to that sentence, or drop "only"?

## Previous findings

The previous review, of `a4d0364`, had no finding (no R01). Its other remark:

- C01 — repaired: "Exact commit `a4d0364fab0a…` was validated directly"; "Section 4.1's F-symbol classification for X²=1+X and both rank-two interfaces are over an arbitrary field. Only the sentence asserting two distinct Galois gauge classes assumes an algebraically closed field of characteristic zero".

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §4.1 Gauss-sum relation `θ+θ⁻¹=−n d` (the description: "corrects the sign printed in Ostrik's rank-two proof") | general `n`; `n=1`, `d=φ`, `θ=exp(4πi/5)` | `(1+θd²)(1+θ⁻¹d²)=1+(θ+θ⁻¹)d²+d⁴=1+d²` gives `θ+θ⁻¹=1−d²=−n d`; `2cos(144°)=−1.618=−φ` | true | none |
| Description: "in characteristic 5 the roots coalesce at a=2" (§4.1) | `a²+a−1` and its derivative at `a=2` in 𝔽₅ | `4+2−1=5≡0`; `2a+1=5≡0` | double root; true | none |
| Description: "eighteen sections", levels −2, −1, 0, 3, 6 | headings of Layers 0–5 | `3+3+3+3+4+2=18`; §4.2 is `k=−2`, §4.4 is `−1, 0, 3, 6` | agrees | none |
| Description: three admitted statements; `Field F` only | elaboration at this head | three `sorry` warnings (lines 52, 72, 83), nothing else; signatures under `[Field F]` | agrees | none |
| Description: §3.4's needs (C01) | needs line of BraidedFusionAndModularData §3.4 | description 6 items; head 10 items (adds PivotalSpherical §6.4, own §§0.1, 0.2, 1.2) | incomplete | C01 |
| Description: unmerged supplier references (C02) | suppliers not on main cited on needs lines | CubicBraidAlgebrasAndPathRigidity, G2PolynomialRecognitionAndDeformations (4 sections), BMWAlgebras §1.1 | third supplier uncounted | C02 |

The rows of the previous review for the roadmap's statements stand as in that review, of `a4d0364`: the folder did not change.

No section changed, so no table of supplier citations of changed sections is owed.

- Folder: 0 changed lines since `a4d0364`; no file changed outside the folder since; no layer, section, source or declaration added or removed; fingerprints: no unit of this folder changes.
- Pull request text against the head: the pins (Lean `v4.37.0-rc1`, Mathlib `9a422c5`, Tau Ceti `f98bd9c`) agree with the manifest; `TauCeti.FSymbols.Model` (TauCeti/CategoryTheory/Monoidal/FSymbols/Model.lean) and `TauCeti.FusionBasis.existsUnique_fSymbols` (…/FSymbols/Extraction.lean) exist at the pin; four files changed against main, as said.
- Statements about other open pull requests, read at their heads: the pull request adding CubicBraidAlgebrasAndPathRigidity extends PivotalSpherical §6.4 with the componentwise braiding, twist and squared norms, as the description says; the BraidedFusionAndModularData revisions it names have a §4.2 on centralizer dimensions and a Layer 5 with §§5.1–5.7; BMWAlgebras §1.1 "The presentation" exists at its head.
- Source locators checked this round: none; the diff is empty and adds no locator. The description's list of sources agrees with the README's references ([G], [G3], [Gn], [P], [D], [O], [R], [T]).
- Automatic checks: all passed. Dependency check: `depcheck: 159 roadmaps, 843 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`; citations of CubicBraidAlgebrasAndPathRigidity and G2PolynomialRecognitionAndDeformations read at the heads of the pull requests that add them.
- Elaboration of `Suggested.lean` at this head: `sorry` the only warning.
- Filed text: none found.

Overlap check: read CubicBraidAlgebrasAndPathRigidity, G2PolynomialRecognitionAndDeformations, TypeAFusionReconstruction, PresentationsOfMonoidalCategories, OcneanuRigidity, QuantumGroupModularData; the change adds no object; F- and R-symbol model: PresentationsOfMonoidalCategories, cited; rank-two classification: this roadmap.

Source independence: changed passages only: 0 passages compared, since the folder did not change; largest share G with G3 (Martirosyan–Wenzl), as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 2–3 are the reconstruction theorem of Martirosyan–Wenzl (2025) for ribbon categories with G₂ fusion rules, built on their path-rigidity paper (2020); Layer 4 uses Ostrik (2003) and Tuba–Wenzl (2005); Layer 5 connects to Kuperberg's spiders (1996), Gannon (2002) and Snyder–Spencer (2026). Rests on the sources read.

Scope: mainstream mathematics — the headline reconstruction is Martirosyan–Wenzl, arXiv:2510.09922 (a preprint), counted with refereed literature stating its notions: Tuba–Wenzl, J. reine angew. Math. 581 (2005), read from its erratum; Kuperberg, Comm. Math. Phys. 180 (1996), and Rowell, J. Pure Appl. Algebra 212 (2008), from the arXiv records; no cited work is the pull request author's.

## Not verifiable

- The description's account of the author's own runs (the public build of 56,105 jobs, the blobs matching an integration commit, the importing consumer and its axiom output, the count "15" of references to the cubic supplier): not reproduced beyond the elaboration and the checks at the pins here.
- The description's statement that the finite Kac–Walton check for −2 ≤ k ≤ 30 is unchanged: the computation was not run again this round.

## Source issues

- none

## For the human reviewers

- Section 5.2's statements at `3∤k` (automorphisms at `k=1, 2, 4`, the identification `C(Q)≃C(−Q)` at `k=4`, triviality for `k≥5`) are in no source and contradict [G3] Theorem 6.9; an earlier review reproduced the computation for `−2≤k≤30` only.
- Both files carry an author line naming AI tools, the README's with an e-mail address (last line of the README, line 2 of `Suggested.lean`); whether roadmap files carry such a line is yours to decide.
