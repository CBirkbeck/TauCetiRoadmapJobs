# Review of ArithmeticTensorPrices (pull request #7719 at f8019b2)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 46 changed lines since `c3f1592`. The two added sections, 8.6 (archimedean local prices) and 8.7 (soft maxima at large width and countable families), were recomputed law by law and Check by Check and are correct, and every added list line is true. Two findings remain, both on supply and neither on the mathematics: the roadmap is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier (no change of text closes it; it closes when that roadmap merges), and the sentence added to the Dependencies of Layer 8 cites that roadmap's sections in a form the scheduling tools misread (two characters repair it). There are one small correction and two format notes, none blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; 8.6 adds a citation of it.

A roadmap on main may consume only the pinned libraries and roadmaps on main, and a reader of main who follows the needs of 8.6 cannot open the sections it cites. The needs line of 8.6 (line 621) reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3". Main (at 5006ff2) has no folder of that name; the roadmap exists only at the head of open pull request #6836 (ccb2323), where §1.1 (grouping along maps, padding as the injective case) and §1.3 (placed tensors, grouped tensors, products) do state what 8.6 uses. The dependency check prints `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors` at README lines 293, 324, 332, 345, 366 and 374, all text main already has.

The smallest repair changes no text: this pull request merges after #6836, as the merge order in its description already says. Removing the citation from 8.6 alone would not remove the edge, since Layers 3–12 of main's README rest on that roadmap.

## R02 (P2) — The sentence added to the Dependencies of Layer 8 cites "SpectralPointsOfPlacedTensors 1.1 and 1.3", a list in which the ids carry no sign and are read as this roadmap's own 1.1 and 1.3.

This roadmap has sections 1.1 (dual groups) and 1.3 (the minimum and the smoothing parameter), and the tools that build the schedule from Dependencies paragraphs drop an id with no sign of its own, after a roadmap's name, whenever the citing README defines that id: the supplier edge of 8.6 is lost there, or a false edge from 8.6 to this roadmap's Layer 1 appears. The sentence is at line 651: "8.6 uses 8.1, 8.2, 8.4, SpectralPointsOfPlacedTensors 1.1 and 1.3, and Mathlib's absolute values." The needs line of 8.6 (line 621) has the unambiguous form, so the two lines disagree in form about the same citation.

The repair is the form of line 621: "SpectralPointsOfPlacedTensors §§1.1 and 1.3" in the added sentence. Nothing else in the paragraph is asked to change.

## C01 — ArithmeticTensorPrices §8.6 is added by this pull request and by #8262 (ArithmeticTensorProductFormulaPartIX).

At the head of #8262 the section 8.6 of this README is "Hölder's inequality for soft maxima". The second to merge renumbers its addition and its citations. The description's order for the shared folder puts this pull request before #8262, so on that order nothing changes here.

## N01 — The reference entry for OAI26lib says "For 8.6 also its folder lean/OAI/NumberTheory/HeckeWeil", but 8.7 cites two files of that folder too.

8.7 names T/Volume/Gibbs.lean and Prism/Ghz.lean of the same folder as context (line 630). "For 8.6 and 8.7 also its folder …" would cover both.

## N02 — Untouched text: the Conventions bullet "Sources" (README, line 28) does not list 8.7 among the sections that cite no published source.

The bullet lists those sections and says that elsewhere ATG or ACT locates a statement; 8.7 says of itself, correctly, that no published source is cited. Line 28 is old text that a supplier addition leaves alone: its list can take 8.7 at the roadmap's next revision, not in this pull request.

## Previous findings

- R01 of the previous review — not repaired: line 621 still reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3" and the supplier is not on main. It is R01 above.
- C01 of the previous review (the form of the Dependencies sentence) — not repaired: line 651 still reads "SpectralPointsOfPlacedTensors 1.1 and 1.3". It is R02 above, graded as a supplier citation that the tools do not read as written.
- C02 of the previous review (two adders of 8.6) — stands as C01 above; it asks for nothing.
- N01 of the previous review — stands as N02 above; it asks for nothing in this pull request.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.6, definition against ACT Theorem A.1 (2) | label D_S(q) at infinity, W(S) = 1, λ = 1, q = 3 | soft_(3/2)(0, 0, 0) = 1.5·log₂ 3 = 2.377444; ACT: (W(S) + λ/2)·log q, same in bits | holds; scalar rule, norm rule and leg move are in (2) and (4) | none |
| 8.6, laws 3 and 4 agree | U = cT, all A_s = 1; c = 0 | law 4: F(cT) ≤ F(T) + λ·log₂\|c\|; c = 0: −∞ on both sides | consistent | none |
| 8.6, wire value and the route through a wire | F(1) = 0, F(e_j) = 0 by norm-1 maps both ways | F(E_ab(q)) = soft_(W+λ/2)(0,…,0) = (W + λ/2)·log₂ q; contraction ≤ √q adds (λ/2)·log₂ q; total (W + λ)·log₂ q | as stated | none |
| 8.6, Check "ℓ² size" | (3, 4) = (3, 0) + (0, 4), λ = 1 | soft_(1/2)(log₂ 3, 2) = ½·log₂ 25 = 2.321928 = log₂ 5 | holds | none |
| 8.6, Check "width forced" | ℝ, one site, swap and Hadamard matrix | F(e₁ + e₂) = F(√2·e₁) = p + λ/2; soft_(λ/2)(p, p) = p + λ/2; width 0 gives p | holds | none |
| 8.6, Check "contraction norm" | q = 2 over ℝ and over 𝔽₂ | ℝ: identity gives 2/√2 = √2 = Cauchy–Schwarz bound; 𝔽₂: unit matrix 1/1, identity 0/√2 | holds | none |
| 8.6, Non-example | e₁, e₂ at one site, nonarchimedean | entry size of sum 0; law asks soft_(λ/2)(0, 0) = λ/2 > 0 | holds | none |
| 8.7(a) and its Check | q = (½, ½), c = (0, 2), w = 100, 1000; unweighted | 1.003466, 1.000347 → 1; unweighted ≥ w·log₂ 2 = w | holds | none |
| 8.7(b) and its Checks | c_i = −i, w = 1, {0,…,9}; I = ∅ | v = 2, log₂ v = 1; log₂(2 − 2⁻⁹) = 0.998590; empty: sup = −∞, v = 0 | holds; nonemptiness needed for the real formula | none |
| 8.1 (sampled, cited by 8.6 and 8.7) | soft₁(0, 0); soft₂(2, 0); variant without /w | 1; 2·log₂ 3 = 3.170; 2·log₂ 5 = 4.644 | holds; ACT Section A1, printed p. 6 | none |
| Dependencies sentences for 8.6, 8.7 | against the two needs lines | same items on both; form of the supplier citation differs | content agrees | R02 |
| Consumer sentence "uses 8.1–8.7 and 9.1–9.2" | README of ArithmeticTensorProductFormula | its ownership list: "§§8.1–8.7 and 9.1–9.2"; its 2.5 cites §8.6; its 7.4 cites §8.7 in nats | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | SpectralPointsOfPlacedTensors §1.1 | at its open head ccb2323; not on main | yes: grouping along a map, padding as the injective case | R01 |
| 8.6 | SpectralPointsOfPlacedTensors §1.3 | at its open head ccb2323; not on main | yes: placed tensors, one format, products, T_x padded to a finite S | R01 |

- Change read: 43 insertions and 3 deletions, all in the README: 8.6, 8.7, and five list lines (Dependencies of Layer 8, downstream consumers, Mathlib list, contract of SpectralPointsOfPlacedTensors 1.1, OAI26lib reference). No heading of main is removed or retitled; `Suggested.lean` is unchanged; no record line on the new sections.
- Locators read: ACT Section A1 and Theorem A.1 (1)–(4) (ACT lines 257–312; printed page 6 in the running head). 8.6 cites it with a locator 8.3 already gives.
- Library, opened at the pin: `convexOn_exp` (`Analysis/Convex/SpecificFunctions/Basic.lean`), `ConvexOn.map_sum_le` (`Analysis/Convex/Jensen.lean`), `Real.log_le_sub_one_of_pos` (`Analysis/SpecialFunctions/Log/Basic.lean`), `Real.abs_exp_sub_one_sub_id_le` (`Analysis/Complex/Exponential.lean`), `isLUB_hasSum` (`Topology/Algebra/InfiniteSum/Order.lean`, additive form of `isLUB_hasProd`, nonnegative terms). No limit statement for `TauCeti.softMaximum` at large width in the pinned Tau Ceti.
- Duplication: "archimedean local price" occurs in open roadmaps only in this pull request's folders and in #7833, which cites it; no other roadmap states 8.6 or 8.7.
- Fingerprint record: Layer 8 `strengthened` (gains 8.6 and 8.7); 8.1–8.5 `editorial`, their text unchanged and the layer's Dependencies paragraph gaining sentences about 8.6 and 8.7 only. Both kinds are right, and the check reads each as recorded.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and nothing else. Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#524) at README lines [293, 324, 332, 345, 366, 374]`, `depcheck: 108 roadmaps, 492 edges, 1 problem(s)` (R01). Section check: `sections: 0 finding(s) against c3f1592440b9`, citations of SpectralPointsOfPlacedTensors read at the head of #6836. No file outside the pull request's own folders and record changes.
- Pull request text: the title and description describe this head; the paragraph on supplier additions names 8.6, 8.7, the five lists and the record, and the count of four files is right.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and SpectralPointsOfPlacedTensors; nothing shared: 8.6 and 8.7 are owned here and cited by ArithmeticTensorProductFormula §§2.5 and 7.4. The id 8.6 is also added by #8262 (C01). The heads of #7833 and #8262 conflict with this one in this README, and the description states the order of the shared folder.

Source independence: changed passages only. 3 passages (the laws of 8.6, its commentary on λ and the wire, the locator sentence) compared with 1 source, ACT at Theorem A.1; longest shared run six words, a phrase the vocabulary forces ("moving a leg of dimension q"). Largest share in the changed passages: ACT, 1 of 1 locators. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026), and 8.6 is the archimedean case of ACT Theorem A.1 (2). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 8.6 is its HeckeWeil/T/Defs.lean `Price` with the archimedean flag, and 8.7 is Gibbs.lean `Prob.expansion` and Ghz.lean `ghz_hasSum`. Field: mathematics. CBirkbeck matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; no changed passage depends on them.
- The files of OAI26lib under lean/OAI/NumberTheory/HeckeWeil are not among the cached texts (the cached text is Price/Defs.lean). They were read online in the authors' repository at the commit of the cached text, through a summary and not line by line: a tariff with an archimedean flag and width W + λ/2, `Prob.expansion`, `ghz_hasSum`. The README cites them as context only.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, throughout Layers 3–12 of its README, and 8.6 adds one more citation (line 621). The description's merge order puts that supplier first; whether to hold this pull request for it is yours to decide.
