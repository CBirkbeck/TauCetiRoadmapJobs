# Review of ArithmeticTensorPrices (pull request #7719 at ad5954d)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 46 changed lines since `c3f1592`. The two added sections, 8.6 (archimedean local prices) and 8.7 (soft maxima at large width and over countable families), were recomputed with their Checks, read against ACT Theorem A.1 (2) and against the five Mathlib declarations they name, and are correct; the five added list lines are true. Two findings remain, neither about that mathematics: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier (8.6 adds one more citation of it; it closes when that roadmap merges), and the sentence added to the Dependencies of Layer 8 cites that roadmap's sections without a sign. One small correction and two format notes, none blocking; the order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; 8.6 adds a citation of it.

A roadmap on main may consume only the pinned libraries and roadmaps on main, and a reader of main who follows the needs of 8.6 cannot open the sections it cites. The needs line of 8.6 (line 621) reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3". Main (at c27207d) has no folder of that name; the roadmap exists only at the head of the open pull request #6836 (f09cf97), where §1.1 (grouping along a map, padding as the injective case) and §1.3 (placed tensors, one format, products, the grouped tensor padded to a finite set of sites) state what 8.6 uses. The dependency check prints `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors` at README lines 293, 324, 332, 345, 366 and 374, all of them text main already has.

The smallest repair changes no text: this pull request merges after #6836, as the merge order in its description already says. Removing the citation from 8.6 alone would not remove the edge, since Layers 3–12 of main's README rest on that roadmap.

## R02 (P2) — The sentence added to the Dependencies of Layer 8 cites "SpectralPointsOfPlacedTensors 1.1 and 1.3", a list whose ids carry no sign and can be read as this roadmap's own 1.1 and 1.3.

This roadmap has sections 1.1 (dual groups) and 1.3 (sup-norm and ellipsoid forms), and the tools that build the schedule from Dependencies paragraphs drop an id with no sign of its own, after a roadmap's name, whenever the citing README defines that id: the supplier edge of 8.6 is lost there, or a false edge from 8.6 to this roadmap's Layer 1 appears. The sentence is at line 651: "8.6 uses 8.1, 8.2, 8.4, SpectralPointsOfPlacedTensors 1.1 and 1.3, and Mathlib's absolute values." The needs line of 8.6 (line 621) has the unambiguous form, so the two lines disagree in form about one citation.

The repair is the form of line 621: "SpectralPointsOfPlacedTensors §§1.1 and 1.3" in the added sentence. Nothing else in the paragraph is asked to change.

## C01 — The id 8.6 of this roadmap is added by this pull request and by #8262 (ArithmeticTensorProductFormulaPartIX), for different statements.

At the head of #8262 the section 8.6 of this README is "Hölder's inequality for soft maxima". The second to merge renumbers its addition and its citations. The description's order for the shared folder puts this pull request before #8262, so on that order nothing changes here.

## N01 — The reference entry for OAI26lib says "For 8.6 also its folder lean/OAI/NumberTheory/HeckeWeil", but 8.7 names files of that folder as context too.

"For 8.6 and 8.7 also its folder …" (line 1041) would cover both.

## N02 — Untouched text: the Conventions bullet "Sources" (README, line 28) does not list 8.7 among the sections that cite no published source.

8.7 says of itself, correctly, that no published source is cited. Line 28 is old text that a supplier addition leaves alone; its list can take 8.7 at the roadmap's next revision, not in this pull request.

## Previous findings

- R01 — not repaired: line 621 still reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3" and the supplier is not on main (c27207d). It is R01 above.
- R02 — not repaired: line 651 still reads "8.6 uses 8.1, 8.2, 8.4, SpectralPointsOfPlacedTensors 1.1 and 1.3, and Mathlib's absolute values." It is R02 above.
- C01, N01 and N02 of the previous review stand as C01, N01 and N02 above; none blocks.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.6 definition against ACT Theorem A.1 (2), p. 6 | law by law | source: additive, λ·log of a scalar, norm ≤ 1 maps, soft at W(S)+λ/2 at infinity, leg move ≤ distance·log q; README: same six laws | agrees; README general in field, sites, W | none |
| 8.6 Check, ℓ² size, direct sum | (3, 4) = (3, 0) + (0, 4), λ = 1 | soft_(1/2)(log₂ 3, 2) = ½·log₂ 25 = 2.321928; log₂ 5 = 2.321928 | holds | none |
| 8.6 Check, width forced | ℝ, e₁ + e₂ = H·(√2·e₁), H orthogonal; λ = 1.7, p = 0.3 | F(e₁ + e₂) = p + λ/2 = 1.15; soft_(λ/2)(p, p) = 1.15; at width 0: 0.3 | holds; width 0 excluded | none |
| 8.6, value of E_ab(q) and the wire route | F(e_j ⊗ e_j) = 0 by norm-1 maps from the scalar 1 | soft_(W+λ/2)(0, …, 0) = (W + λ/2)·log₂ q; plus λ·log₂ √q gives (W + λ)·log₂ q | as stated | none |
| 8.6 Check, contraction norm | q = 2; ℝ usual; 𝔽₂ trivial | ℝ: identity gives 2/√2 = √2; 𝔽₂: E₀₀ gives 1/1, identity gives 0, all values ≤ 1 ≤ ‖x‖₂ | √2 and 1 | none |
| 8.6 Non-example, entry size | block family e₁, e₂ at one site | entry size of sum 0; soft_(λ/2)(0, 0) = λ/2 | not an archimedean local price | none |
| 8.6 degenerate cases | T = 0; c = 0; empty block family; a = b | −∞ on both sides; −∞; soft of empty family −∞ = F(0); bound 0 | consistent | none |
| 8.7 (a) | q = (½, ½), c = (0, 2) | w = 100: 1.003466; w = 1000: 1.000347; limit 1; unweighted ≥ w | holds | none |
| 8.7 (a) route | t = y·ln 2 | lower: Jensen; upper: (w/ln 2)(e^t − 1) = c(w) + O(c(w)²/w) | both bounds tend to Σ q_i·c_i | none |
| 8.7 (b) | c_i = −i, w = 1; I = ∅ | v = 2, log₂ v = 1; ten terms: log₂(2 − 2⁻⁹) = 0.998590; empty: −∞, Mathlib log₂ 0 = 0 | holds; nonempty needed | none |
| 8.1 (cited by 8.7) | soft_w(c, c) | w·log₂(2·2^(c/w)) = c + w | holds; ACT Section A1, p. 6 has soft₀ = max | none |
| Dependencies sentence for 8.6 (line 651) against line 621 | item by item | same items; line 621 has "§§", line 651 none | content agrees, form differs | R02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | SpectralPointsOfPlacedTensors §1.1 | at its open head f09cf97; not on main | yes: grouping along a map, padding as the injective case, `pad` for S ⊆ S′ | R01 |
| 8.6 | SpectralPointsOfPlacedTensors §1.3 | at its open head f09cf97; not on main | yes: placed tensors, one format, products, T_x padded to a finite S ⊇ x(I) | R01 |

- Source locators checked against the text: 2 (ACT Theorem A.1 (2), ACT line 283–296, printed p. 6; ACT Section A1, ACT line 268, p. 6).
- Library declarations opened at the pin: `convexOn_exp` (Analysis/Convex/SpecificFunctions/Basic.lean), `ConvexOn.map_sum_le` (Analysis/Convex/Jensen.lean), `Real.log_le_sub_one_of_pos` (Analysis/SpecialFunctions/Log/Basic.lean), `Real.abs_exp_sub_one_sub_id_le` (Analysis/Complex/Exponential.lean, |x| ≤ 1 gives ≤ x²), `isLUB_hasSum` (Topology/Algebra/InfiniteSum/Order.lean, the additive form of `isLUB_hasProd`, terms ≥ 0); the files the added Mathlib line names are right. Tau Ceti's soft maximum file has neither statement of 8.7.
- Added list lines: 5 read; each names only what 8.6 or 8.7 needs or cites, or the consumer; ArithmeticTensorProductFormula cites §8.6 in its 2.5 and §8.7 in its 7.4, as line 927 says.
- Fingerprint record: Layer 8 `strengthened`, 8.1–8.5 `editorial` (their text unchanged; only the layer's Dependencies paragraph gains sentences); both kinds right, and the check reads each as recorded.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and nothing else; the change adds no declaration. Record of main kept: 12 layers, none removed or retitled.
- Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#533) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 126 roadmaps, 601 edges, 1 problem(s)` (R01). Section check: `sections: 0 finding(s) against c3f1592440b9`, citations of SpectralPointsOfPlacedTensors read at the head of #6836 (f09cf97).
- Outside the pull request's own folders and its record: no change. Pull request text: the title and description describe this head; the supplier-additions paragraph names 8.6, 8.7, the five lists and the record, and the merge order names #6836 first.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and SpectralPointsOfPlacedTensors; nothing shared: 8.6 and 8.7 are owned here and cited by ArithmeticTensorProductFormula §§2.5 and 7.4. The id 8.6 is also added by #8262 (C01). The heads of #7833 and #8262 conflict with this one in this README, and the description states the order of the shared folder.

Source independence: changed passages only; 3 passages (the laws of 8.6, its remark on the scale and the wire route, the routes of 8.7) compared with 1 source, ACT at Theorem A.1 and Section A1, none shared; largest share not recounted and contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026), and 8.6 is the archimedean case of ACT Theorem A.1 (2). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 8.6 is its HeckeWeil/T/Defs.lean `Price` with the archimedean flag, and 8.7 is Gibbs.lean `Prob.expansion` and Ghz.lean `ghz_hasSum`. Field: mathematics. CBirkbeck matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; no changed passage depends on them.
- The files of OAI26lib under lean/OAI/NumberTheory/HeckeWeil are not among the cached texts; the README cites them as context only.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, throughout Layers 3–12 of its README, and 8.6 adds one more citation (line 621). The description's merge order puts that supplier first; whether to hold this pull request for it is yours to decide.
