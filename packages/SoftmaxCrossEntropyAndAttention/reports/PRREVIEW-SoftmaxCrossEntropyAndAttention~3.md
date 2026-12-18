# Review of SoftmaxCrossEntropyAndAttention (pull request #7134 at 78f175a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 3 changed lines since `5cf9e1b`. Accepted: the change removes one clause of a Scope bullet, the remark on ReinforcementLearningConvergence (a roadmap that is neither on main nor an open pull request), and the sentence that remains was read against HopfieldNetworks and EquivariantLayersAndConvolutionalNetworks on main and holds. No statement, `*Needs:*` line, citation of a source or Lean declaration changes; the pull request's title and its row for this roadmap describe the change correctly. No finding, no small correction, no format note, and nothing for a human to decide.

## Previous findings

- The previous review of this folder read another pull request (at 14c5051) and had no finding. Its one small correction, C01, was about that pull request's description (the Boundaries paragraph), not about the folder's text; it does not bear on this pull request, whose description was read on its own below.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Scope, changed bullet: "self-attention [commutes] with permuting the tokens" (the sentence the changed text runs into) | `N = 2`, `d = 1`, `A = B = 1`, `X = (0, 1)` and its swap `(1, 0)` | `X = (0,1)`: rows of weights `(1/2, 1/2)`, `(1/(1+e), e/(1+e))`, output `(0.5, 0.731)`; swap: output `(0.731, 0.5)` | holds: the output is swapped with the tokens | none |
| Scope, changed bullet: "attention commutes with permuting the queries" | `softmax_row(QKᵀ/√d) V`, two queries exchanged | row `i` of the output depends on `Q` through row `i` of `Q` only, so exchanging rows of `Q` exchanges the same rows of the output | holds | none |
| Scope, changed bullet: HopfieldNetworks "puts attention layers out of its scope" | HopfieldNetworks on main, its "Outside the scope" paragraph | the list there ends "... attention layers and every algorithm, program and running time" | holds | none |
| Scope, changed bullet: EquivariantLayersAndConvolutionalNetworks "treats permutation-equivariant linear layers and functions of sets, not attention" | its README on main: ownership paragraph and Layer 2 heading; search for "attention" | owns "the pattern basis and the dimension of the permutation-equivariant linear maps", Layer 2 "continuous functions of sets"; the word "attention" occurs 0 times | holds | none |
| Removed clause: ReinforcementLearningConvergence "uses bounds on the first two derivatives of softmax policy rows" | the tree at this head, `main`, the list of open roadmap pull requests | folder absent at the head and on main; no open pull request carries it; 0 remaining mentions in the folder | the removal leaves no dangling reference | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (changed bullet) | HopfieldNetworks (no section; a boundary remark) | on main | yes: modern Hopfield energy with a softmax-weighted update; attention layers listed outside its scope | not a supplier citation |
| Scope and ownership (changed bullet) | EquivariantLayersAndConvolutionalNetworks (no section; a boundary remark) | on main | yes: permutation-equivariant linear maps and continuous functions of sets; no attention | not a supplier citation |

- Source locators checked against the text: 0 (the diff adds or changes no locator; none of the seeded sample's targets 1.1–2.5 lies in a changed or affected passage, and the README flags no locator as unverified).
- Library declarations opened at the pin: 0 (the changed passage names none).
- Cross-roadmap citations resolved: 2 in the changed bullet (table above); the removed name was searched for and occurs nowhere in the folder.
- Record of the roadmap: 2 layers at the merge base, 2 at the head, same ids and titles; no heading and no Lean declaration removed, added or restated.
- Elaboration: `Suggested.lean` (unchanged) elaborates, `sorry` the only warning (12 declarations).
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 44 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folders the pull request names as its own.
- Pull-request text: the title and the description's row "the clause on ReinforcementLearningConvergence's softmax policy bounds is removed" agree with the diff; "none was a supplier, a `*Needs:*` entry or a Lean declaration" holds for this folder. The sibling folder ConvolutionLayersAdjointsAndSpectra, in the same pull request, now says this roadmap "treats softmax and attention layers and shares no object" with it, which agrees with this README.
- Downstream use: not repeated (a review of a change that alters no statement).

Overlap check: read StructuredBlockOperators (open, its Layer 5), ConvolutionLayersAdjointsAndSpectra, PolicyGradientMethods, HopfieldNetworks, DifferentialEntropyAndEntropyPower; the softmax map, its Jacobian and Lipschitz constants: this roadmap (StructuredBlockOperators keeps block structure and its bounded-logit stability bound, as the untouched Scope bullet says); tabular softmax policy: PolicyGradientMethods 3.1 (cited in Conventions); nothing else shared. The other open pull request that touches this folder (a pin bump) merges cleanly with this head.

Source independence: changed passages only; 1 changed passage (the Scope bullet, a deletion of a clause) compared with 2 texts (HopfieldNetworks and EquivariantLayersAndConvolutionalNetworks on main), none shared beyond the roadmaps' names; no source passage is added or changed; largest share Kim–Papamakarios–Mnih, as in the review of the text on main; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: 2.3–2.5 are Theorems 3.1 and 3.2 of Kim–Papamakarios–Mnih (2021), used there for invertible self-attention; 1.3 sharpens Gao–Pavel (2018), Proposition 4, by Nair (2025), Theorem 1; scaled dot-product attention is Vaswani et al. (2017), equation (1). Rests on the README's References.

Scope: mainstream mathematics — the change adds no section, target or source (one boundary clause is removed), so it passes without more. Layer 2 of the text on main is carried by Kim–Papamakarios–Mnih, Proceedings of the 38th ICML, PMLR 139 (2021), pp. 5562–5571, verified on the proceedings' page; the other venues were not re-verified.

## Not verifiable

- Nothing in the changed passage. The source locators of the untouched layers were not opened in this review of the change.

## Source issues

- none

## For the human reviewers

- none
