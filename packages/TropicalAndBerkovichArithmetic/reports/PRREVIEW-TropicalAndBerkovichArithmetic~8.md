# Review of TropicalAndBerkovichArithmetic (pull request #9165 at c5961f4)
**Verdict:** accepted

**Summary.** Accepted: the folder and library pins are unchanged since `9d8259e`, and the current pull-request description accurately identifies this folder's addition and supplier-contract changes. No blocking finding remains; the earlier small correction on untouched text and notation note remain, giving one small correction and one format note. No additional decision is left for human reviewers beyond final approval.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by …”) meets the published, personal and fit tests for the added §0.33: submultiplicativity, (a) and (b) are openai/math `Analysis/Nonarchimedean/Tensor/Seminorm.lean` and `Tensor/Pushout.lean` at 25d68c0; (c) over a field base is `AR/BranchDistance.lean`, for ultrametric Banach rings Kedlaya–Liu Lemma 2.3.13. Field: mathematics; no cited author matches CBirkbeck.

## C01 — Untouched text: `TauCetiRoadmap/TropicalAndBerkovichArithmetic/README.md`, supplier contracts (line 2475), and `Suggested.lean` describe earlier library pins

A reader is directed to obsolete pins and asked to implement results already available. The supplier-contract opening still names Mathlib `1b1ccf4b…` and Tau Ceti `2fd255d9…`; `lake-manifest.json` pins `3b556f81…` and `cfcbe3fb…`. At these pins, `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean` supplies `TauCeti.Spectrum`, `instCompactSpace` (line 272) and `completionHomeomorph` (line 365); `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.lean` supplies `instNonempty` (line 152). These realise the corresponding native spectrum results that `Suggested.lean` restates, and its docstring still attributes the complete core to AdicSpacesPartIII.

In a separate pull request, update the pin sentence, name the implementations beside the retained README statements, and replace the redundant Lean presentation with imports of the native API. This pull request does not change these passages; its repair leaves them alone.

## N01 — In §0.33 the same letters name maps and elements

At README lines 764–777, the maps `a`, `b` share letters with tensor elements, while `i` names both a coprojection and an index. Letters such as `φ`, `ψ` for the maps would make the displayed estimate easier to read.

## Previous findings

- The review of `9d8259e` had no P1 or P2 findings.
- C01 — not repaired: the pin sentence at README line 2475 and the spectrum signatures are unchanged; carried as C01 on text outside this pull request's changes.
- N01 — not repaired: §0.33 still uses `a`, `b` for maps and `i` for both an index and a coprojection; carried as N01.

## Verified sound

| Statement named by the current PR description | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §0.33 product seminorm and clause (c) | A = B = C = ℤ, ordinary absolute value; tensors 2, 3 and 6 | P(2)=P(3)=P(6)=1; P(6)=P(2)P(3). Ordinary absolute value gives 2 at 2, exceeding P(2)=1. | Nonzero integer presentations cost at least 1; sums of unit tensors attain 1. The ultrametric restriction excludes the ordinary absolute value. |

The rows for untouched statements stand as in the previous review, of `9d8259e`.

- Change verified: 0 folder lines since `9d8259e`; library pins and AdicSpacesPartII unchanged. Against the merge base: 65 insertions, 1 deletion, §0.33 added, no existing layer or Lean declaration removed.
- PR title and description checked against that diff: new section at the end of Layer 0, two library-contract entries and the appended §R0.5 sentence; no contradiction or omitted change concerning this folder.
- Cross-roadmap checks: AdicSpacesPartII §R0.5 reopened on main and at this head; product-seminorm ownership unchanged. The sole intervening edit, in ResolutionInPositiveCharacteristicPartVI, identifies DerivedDeRhamCohomology §0.27 already on main and changes no use of this folder.
- Library evidence reopened: `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum.lean`, lines 97, 220, 272, 365, 372; `TauCeti/Analysis/Normed/Ring/BerkovichSpectrum/SpectralFormula.lean`, lines 91 and 152. All nine supplied elaborated signatures remain unchanged; no new binder issue.
- Automatic checks: all worker checks passed, including the supplier-gap check; no false positives set aside. Core metadata is present; no fingerprint transition; no diff outside the six folders owned by this pull request.
- Dependency check rerun: `depcheck: 160 roadmaps, 1130 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check rerun: `sections: 0 finding(s) against 9fa96fc40f19 (CYCLE, UNRESOLVED and HELD block)`.
- Lean verification: direct elaboration passed with six `sorry` warnings only. The targeted Lake build passed; it also replayed a module-system advisory about the existing broad Mathlib import. The 15 seeded targets are unchanged and unaffected; no source locator required a new sample check.
- Filed text: none found.

Overlap check: the previous comparisons with ArakelovGeometryAndAbelianHeightsPartII, AdicSpacesPartV, ArithmeticDynamics and NormalizedLinksAndModelFunctions stand; no changed object or ownership to reassess. AdicSpacesPartII §R0.5 remains the cited owner of the Banach-module product seminorm. No dropped cited id is reported; the other PR touching this folder merges cleanly. The PR description already states the renumbering rule for the two colliding supplier additions.

Source independence: changed passages only; 0 roadmap passages changed and 0 source comparisons required. No layer was added, removed or reordered since `9d8259e`, so the previous arrangement comparison stands.

Research link: §0.33 is the ultrametric counterpart of §0.16 (Scholze, Berkovich Motives, 2025, Propositions 2.4 and 3.2). Kedlaya–Liu (2015), Definition 2.1.10 and Lemma 2.3.13, give the product-seminorm tensor product and the surjectivity of its spectrum, and ResolutionInPositiveCharacteristicPartVI 3.2 uses §0.33 for continuity of branch distances. Rests on the README and kedlaya-liu §§2.1–2.3.

## Filed text

Filed text: none found.

## Not verifiable

- No new obstacle. Source venues and the formal developments on the Scope line were not reopened: that line is carried from the previous review because no section, target or source changed.

## Source issues

- none

## For the human reviewers

- none
