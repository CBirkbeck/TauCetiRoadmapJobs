# Review of TightBindingCoherenceConstant (pull request #5259 at 6682c91)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the last review, it elaborates with `sorry` as its only warning, and this round read the title and description against it. There are two small corrections and no format note, none blocking: the description's closing paragraph, and two sentences of the README, name the roadmap `OpenTightBindingChain` (the description also `StaggeredMassBipartiteLattices` and `LatticeTransferMatrixZ2Gauge`), whose pull requests were closed without merging, and the description gives the wrong number for `TightBindingAlphaModel`. The two questions for the human reviewers (scope, the Apache-2.0 reuse) stand.

## C01 — The description's closing paragraph names three roadmaps that no longer exist and a wrong pull request for `TightBindingAlphaModel`

The description says "Together with `OpenTightBindingChain`, `StaggeredMassBipartiteLattices`, `LatticeTransferMatrixZ2Gauge` and Layer 5 of `TightBindingAlphaModel` (#4861) this completes the tight-binding line". A reader who follows it finds none of the three: they are not on main, and their pull requests (#5258, #5260, #5261) were closed without merging on 2026-12-11. The number is also wrong: #4861 is a closed pull request for another folder (`TightBindingDiscreteLatticeAlphaModelDimensionlessGap`), and `TightBindingAlphaModel` is the open #4632, whose §5.3 does state the two identities the next sentence uses.

Text that would be right: "Its consumer is Layer 5 of `TightBindingAlphaModel` (#4632), which identifies `C_N(d)` with the ratio `√(Var H · Var X) / |a t cos θ_d|` of the maximal-current state (§5.3 there) …", with the three closed roadmaps left out, or named as withdrawn. Everything else in the description agrees with the head: the title, the values, both layer lists, the suppliers and the elaboration claim.

## C02 — Two sentences of the README point to `OpenTightBindingChain`, which is neither on main nor an open pull request

The Summary (line 5) says the Robertson ratio is taken "in the fundamental mode of the open tight-binding chain of `OpenTightBindingChain`", and the scope list (line 74) says `TightBindingAlphaModel` Layer 5 "uses the chain of `OpenTightBindingChain`". That roadmap's pull request was closed without merging after the last review, so the pointer leads nowhere. No target of this roadmap needs it: every statement here is a closed form in `d` or `N`, and §2.4 writes out `maxCurrent = 2 |a t| cos θ_d` itself.

The smallest change is to describe the object instead of naming a roadmap, for instance "the open tight-binding chain `-t A(P_d)`" in line 5 and "which works on the open tight-binding chain" in line 74; or leave both as they are if `OpenTightBindingChain` is opened again before this merges.

## Previous findings

- C01 — repaired: the description's Layer 2 bullet now reads "`chainSpectralGap_eq_adjSpectrum_gap` (the gap between the two largest eigenvalues of `P_N`, for `2 ≤ N`), `chainSpectralGap_pos`, …".

The previous report had no finding (R), and its one small correction is the bullet above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| description: values of `C_N(d)²` (§1.1) | `d = 0, …, 7` | `2, 0, 1, 1, 1.017029, 1.037037, 1.056223, 1.073593`; `(99−42√5)/5 = 1.017029`; `28/27 = 1.037037` | as described for `d ≥ 2` | none |
| description: increasing from `d = 3`, bound, limit (§§1.2–1.3) | `d = 3, …, 3000`; `d = 10⁶` | increasing throughout; maximum below `π²/3 − 2 = 1.289868`; `C²(10⁶) = 1.289866`; `√(π²/3−2) = 1.135724` | as described | none |
| description: `chainSpectralGap = 1` at `N = 4` (§2.1) | `N = 1, 2, 4` | `2` (no gap reading), `2`, `1.000000` | as described | none |
| description: `C_N(d) = √(Var H·Var X)/\|a t cos θ_d\|`, ratio `1/C²` (§2.4) | `d = 4` | `(2cos θ)²/(4 C² cos²θ) = 0.983256 = 1/C²(4)`; `Var H·Var X = C²(a t cos θ)²` in TightBindingAlphaModel §5.3 | consistent | none |

The rows for the untouched statements stand as in the previous review, of `6682c91`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | GraphSpectra (Tau Ceti `SimpleGraph.adjSpectrum_pathGraph`, `SimpleGraph.largestEigenvalue_pathGraph_four`) | yes, `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean` at the pin; GraphSpectra is on main | yes | unchanged |
| 2.4 | TightBindingAlphaModel §5.3 (consumer pointer, open head `258a051`) | yes | yes: `\|⟨ψ\|J\|ψ⟩\| = maxCurrent t a d` and `Var H · Var X = C_N(d)² (a t cos θ_d)²` for `2 ≤ d` | that roadmap takes `maxCurrent` from `OpenTightBindingChain`, now closed (C02) |

- The diff since the last review is empty (0 lines in the folder, nothing outside it); no statement changed.
- Description checked sentence by sentence against the head: 33 declarations and 15 headings added, none removed; one supplier (GraphSpectra, on main); the folder is new on main.
- Library declarations opened at the pin: `SimpleGraph.adjSpectrum_pathGraph`, `SimpleGraph.largestEigenvalue_pathGraph_four`; the pinned Tau Ceti has no `coherenceConstantSq`, `chainSpectralGap` or `massConstantSq`.
- Cross-roadmap citations resolved: 2 (table above). `OpenTightBindingChain`, `StaggeredMassBipartiteLattices`, `LatticeTransferMatrixZ2Gauge`: not on main, not at any open head.
- Elaboration: `Suggested.lean` elaborates, 23 `sorry` warnings and nothing else; no `set_option`, no sorried data.
- Dependency check: `depcheck: 36 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read TightBindingAlphaModel (the only close roadmap, open); `theta`, `coherenceConstantSq`, `chainSpectralGap` and the mass constant are owned here and cited there as the supplier's; nothing else shared.
- Source independence: changed passages only; none changed, so 0 passages compared; largest share physlib, 4 of 5 source lines, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again. Brouwer–Haemers could not be read.
- Research link: none found in refereed literature. The constant is the uncertainty ratio of the maximal-current state of the open tight-binding chain as formalised in physlib (Nava-Hernandez, 2026); the path spectrum is Brouwer–Haemers (2012) §1.4.4. Rests on the README's sources and the physlib files read.

## Not verifiable

- Brouwer–Haemers, *Spectra of Graphs*, §1.4.4, p. 9: paywalled, no legal copy obtained; the fact cited is the Tau Ceti theorem `SimpleGraph.adjSpectrum_pathGraph`, which was opened.
- The description's sentence that Tau Ceti pull requests #54296 and #55909 implement Layers 1–2: both exist and are open, by the same author; their content was not read, and the pinned Tau Ceti has none of these declarations.

Automatic checks set aside as false positives: the README's backticked `mandelstamTammRatio_maxCurrentState` was read as a declaration this roadmap claims, because it begins with the roadmap's own `mandelstamTammRatio`; it is a physlib lemma, cited as a source in §2.4 and the references.

## Source issues

- none

## For the human reviewers

- **Scope.** The only sources for the constant are six files of physlib's `PhyslibAlpha/` by one author (2026); no refereed text stating the results on `C_N(d)` was found. Its named consumer is the open roadmap `TightBindingAlphaModel`, by the same author.
- **Scope.** That consumer cites `OpenTightBindingChain`, `StaggeredMassBipartiteLattices` and `LatticeTransferMatrixZ2Gauge` as suppliers; their pull requests (#5258, #5260, #5261) were closed without merging on 2026-12-11.
- **Licence.** `Suggested.lean` follows physlib (Apache-2.0) lemma for lemma with other names; `coherenceConstantSq` has the same right-hand side as `uncertaintyRatio_sq_eq` (`MaxCurrentState/Variances.lean`), and `mandelstamTammRatio` shares its name with `Current/MandelstamTamm.lean`.
- **Not tested.** Brouwer–Haemers §1.4.4 was not read (paywalled); it carries one of the five source lines, so the wording and arrangement checks ran against physlib only.
