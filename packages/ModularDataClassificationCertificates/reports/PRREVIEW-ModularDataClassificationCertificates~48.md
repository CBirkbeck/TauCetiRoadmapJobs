# Review of ModularDataClassificationCertificates (pull request #6418 at 831061e)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `840b998`, so this round read the pull request's title and description against this head. No sentence of them is contradicted by the folder, and the one change they must state for this roadmap (BasedRingsAndFusionGradings §4.2 added as the supplier of formal-codegree integrality for §3.3.5, merging together with it) is stated. There are no findings, no small corrections and no format notes; two points remain for the human reviewers.

## Previous findings

- none: the review of `840b998` made no finding, small correction or format note; its two earlier remarks (C01, N01) were already repaired at that head and the passages are unchanged.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §3.3.5, which the description names: `f_m = Σ_i χ_m(i)χ_m(i*) = δ/d_m²` is the formal codegree of BasedRingsAndFusionGradings §4.2, an algebraic integer | Fibonacci data, r=2: d=(1,φ), S=[[1,φ],[φ,−1]], δ=φ+2 | χ_0=(1,φ): f_0=1+φ²=φ+2; χ_1=(1,−φ⁻¹): f_1=1+φ⁻²=3−φ; δ/d_1²=(φ+2)/(φ+1)=3−φ | agree; f_0, f_1 are the roots of x²−5x+5 | none |
| §3.3.5: `x_m = d_m²/δ` sum to 1 and are units away from the support of δ | Fibonacci | x=(1/(φ+2), (φ+1)/(φ+2)), sum 1; x_m·f_m=1; N(δ)=5, so units away from the prime over 5 | holds | none |

The rows of the previous review for untouched statements stand as in that review, of `840b998`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §3.3.5 (*Needs:*) and the closing ownership paragraph | BasedRingsAndFusionGradings §4.2 (added by this pull request) | yes, now titled "4.2 Formal codegrees" | yes: defines `z_E = Σ_i Tr_E(b_i) b_(i*)`, its scalar f_E, and lists positivity and algebraic integrality among what is proved | that folder changed since `840b998`; its scope paragraph still leaves the numerical eigencharacter/codegree and ideal-support adapters to §3.3 here |

- The pull request's text: title and every paragraph of the description read against the change of this folder from the merge base (12 README lines, 9 insertions and 3 deletions; no heading, layer or Lean declaration removed, added or renamed). The sentence about this folder ("supplies BasedRingsAndFusionGradings §4.2 to ModularDataClassificationCertificates §3.3.5 for formal-codegree integrality. The numerical adapter and its supplier are part of the same change") is what the diff shows.
- Source locators checked against a text this round: 0; no line of the folder changed, and the targets of the seeded sample (1.1–1.3, 2.1–2.2, 3.1–3.3) are untouched.
- Venues verified from the arXiv records and Crossref: 4 (Alekseyev–Bruns–Palcoux–Petrov; Bruillard–Ng–Rowell–Wang; Ng–Wang–Wilson; Ng–Rowell–Wen, which has no journal reference).
- Cross-roadmap citations resolved: 1 (the row above).
- Dependency check: `depcheck: 46 roadmaps, 151 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head; the one note of form (a bare `import Mathlib`) is not a remark.
- Elaboration of `Suggested.lean`: nine `sorry` warnings (lines 69, 96, 112, 123, 145, 155, 169, 178, 190), nothing else. The one definition whose elaborated type does not carry `[NeZero r]` does not mention the index 0 and needs none.
- No file is changed outside the pull request's own ten roadmap folders; the head merges with `main` without conflict; the other open pull request that changes this folder (#6929) merges cleanly with this head.

Overlap check: read QuantumGroupModularData, ModularCategoryCongruenceAndGalois and BraidedFusionAndModularData (main, the last also as revised by this pull request), HopfBraidingAndDoubles (open) and BasedRingsAndFusionGradings (this pull request); the third list is empty. Abstract integrality of formal codegrees: BasedRingsAndFusionGradings §4.2; the numerical eigencharacter/codegree comparison and ideal-support transport: §3.3.5 here; trace S-matrix, Verlinde formula and SL₂(ℤ) presentation: BraidedFusionAndModularData, cited here. Nothing is owned twice.

Source independence: changed passages only: 0 passages compared with 0 sources, since no line of the folder changed; largest share Ng–Rowell–Wen v2 (not recounted, its text not read); no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layer 3 states the rank ≤ 12 lists of Ng–Rowell–Wen (2023); 2.2 the integral reductions of Alekseyev–Bruns–Palcoux–Petrov (2023); 3.3.5 reduces a fusion bound to Evertse's S-unit theorem (1984), after the rank-finiteness of Bruillard–Ng–Rowell–Wang (arXiv:1310.7050). Rests on the README.

Scope: mainstream mathematics — the change adds no target (one supplier citation). Alekseyev–Bruns–Palcoux–Petrov, J. Math. Phys. 67 (2026); Bruillard–Ng–Rowell–Wang, J. Amer. Math. Soc. 29 (2016); Ng–Wang–Wilson, Proc. Amer. Math. Soc. 151 (2023): arXiv and Crossref records. Ng–Rowell–Wen arXiv:2308.09670 is an unpublished preprint, counted with these.

## Not verifiable

- Ostrik's Lemmas 2.3 and 2.6, the source BasedRingsAndFusionGradings §4.2 gives for integrality of formal codegrees: not read here; that folder has its own review. The integrality used in §3.3.5 was recomputed on an instance, as in the table.
- The description's sentences on the other nine folders and on its validation runs: each folder has its own review; the runs were not reproduced beyond the elaboration and the dependency check reported above.

## Source issues

- none

## For the human reviewers

- `TauCetiRoadmap/ModularDataClassificationCertificates/README.md` §3.3.5 (on `main`) now names as a supplier BasedRingsAndFusionGradings, which is not on `main` but is added by this same pull request; the two can only merge together.
- Not tested: Ng–Rowell–Wen v2 (arXiv:2308.09670), the source with the largest share of the locators, was not read; no locator into it changed. Its arXiv record gives no journal reference.
