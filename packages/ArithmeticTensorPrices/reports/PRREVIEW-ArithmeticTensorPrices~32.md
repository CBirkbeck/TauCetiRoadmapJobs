# Review of ArithmeticTensorPrices (pull request #7719 at f8019b2)
**Verdict:** needs changes

**Summary.** An incremental re-review of the 13 lines changed since `d367250`. The three small corrections and the format note of the previous review are repaired, and the repairs are correct: the locator added to 8.6 is in ACT where it says, the five Mathlib lemmas are in the files the new list entry names, and the new consumer sentence agrees with ArithmeticTensorProductFormula. One finding remains, on the direction of supply: ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier. No change of text is asked for it; it closes when that supplier merges. There are two small corrections and one format note, none blocking. The order of the merges is left to the human reviewers.

## R01 (P2) — ArithmeticTensorPrices is on main and names SpectralPointsOfPlacedTensors, which is not on main, as a supplier; 8.6 adds a citation of it.

A reader of main who follows the needs of 8.6 cannot open the sections it cites, and a roadmap on main may consume only the libraries and the roadmaps on main. The needs line of 8.6 (line 621) reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3". No folder of that name is on main (at 5006ff2) or at this head; the roadmap is only in open pull request #6836, where §1.1 (grouping, with padding) and §1.3 (placed tensors and their grouped tensors) do state what 8.6 uses. The dependency check prints the edge at README lines 293, 324, 332, 345, 366 and 374, all of them text that main already has; the README names that roadmap on 52 lines.

The smallest repair changes no text: this pull request merges after #6836, as the merge order in its description already says. Removing the citation from 8.6 alone would not remove the edge, since Layers 3–12 of main's README rest on that roadmap.

## C01 — The new Dependencies sentence for 8.6 lists the supplier's sections as "SpectralPointsOfPlacedTensors 1.1 and 1.3", a form in which the id 1.3 is read as possibly this roadmap's own 1.3 and dropped.

This roadmap has a section 1.3 (the minimum and the smoothing parameter), and the tools that build the schedule discard an id with no sign of its own, after a roadmap's name, whenever the citing README defines that id. Nothing is lost today, which is why this is not a finding: a section with a `*Needs:*` line takes its needs from that line, and the needs line of 8.6 (line 621) has the unambiguous form "SpectralPointsOfPlacedTensors §§1.1 and 1.3". In the sentence added to the Dependencies of Layer 8 (line 651), "SpectralPointsOfPlacedTensors §§1.1 and 1.3" would say the same thing in a form that cannot be misread.

## C02 — ArithmeticTensorPrices §8.6 is added by this pull request and by #8262 (ArithmeticTensorProductFormulaPartIX).

Both add a section under the id 8.6 at the end of Layer 8. The second to merge renumbers its addition and its citations. The description's order for the shared folder puts this pull request before #8262, so on that order nothing changes here.

## N01 — The Conventions sentence on sources does not list 8.7.

The bullet "Sources" (line 28) lists the sections that cite no published source and says that elsewhere ATG or ACT locates a statement. With the locator now in 8.6, 8.7 is the one section the sentence is untrue of; its own text says, correctly, that no published source is cited. Line 28 is old text that a supplier addition leaves alone: its list can take 8.7 at the roadmap's next revision, not in this pull request.

## Previous findings

- R01 — not repaired: line 621 still reads "SpectralPointsOfPlacedTensors §§1.1 and 1.3" and the supplier is not on main. It is R01 above.
- C01 — repaired: 8.6 now has "Locator: ACT Theorem A.1 (2) (p. 6), the functionals at an infinite place of a number field, with W the mean-width diversity of the plane and natural logarithms".
- C02 — repaired: the Check reads "The real expression w·log₂ v is undefined there".
- C03 — repaired: the description reads "only the supplier additions named above and their fingerprint record change (four files)", and the diff against main shows those four.
- N01 — repaired: the consumers, the Dependencies of Layer 8, the contract of SpectralPointsOfPlacedTensors 1.1, the Mathlib list and the OAI26lib reference each gained their entry; C01 above is about the form of one of them.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 8.6, locator ACT Theorem A.1 (2) | the label D_S(q) at infinity, W(S) = 1, λ = 1, q = 3 | soft_(W+λ/2) of three zeros = 1.5·log₂3 = 2.377444; ACT (2): (W(S)+λ/2)·log q, same in bits | holds; scalar value λ·log\|c\|_v and the leg move by distance·log q are in (2) too | none |
| 8.6, Check "ℓ² size" | ℝ, λ = 1, W = 0, (3, 4) as (3, 0), (0, 4) | soft_(1/2)(log₂3, log₂4) = 2.321928 = log₂5 | holds | none |
| 8.7, Check "The empty family" (changed word) | I = ∅, w = 1 | v = 0; supremum −∞; real log₂ 0 undefined; Conventions' log₂ 0 = −∞ would give −∞; Mathlib's real logarithm gives 0 | the sentence is now true | none |
| 8.7(a), Check "Large width" | q = (½, ½), c = (0, 2), w = 100, 1000 | 1.003466, 1.000347 → 1 | holds | none |
| 8.7(b), Check "Countable" | c_i = −i, w = 1, {0,…,9} | log₂(2 − 2⁻⁹) = 0.998590 < 1 = log₂ v | holds | none |
| Dependencies of Layer 8, sentences for 8.6 and 8.7 | against the two needs lines | 8.6: 8.1, 8.2, 8.4, supplier 1.1 and 1.3, absolute values, on both; 8.7: 8.1 and five lemmas, on both | agree | C01 (form) |
| Consumer sentence "uses 8.1–8.7 and 9.1–9.2" | against the README of ArithmeticTensorProductFormula | its ownership list: "§§8.1–8.7 and 9.1–9.2"; its 2.5 cites §8.6; its 7.4 cites §§8.1 and 8.7 with the factor ln 2 | agree | none |

The rows of the previous review for the untouched statements of 8.6 and 8.7 stand as in the previous review, of `d367250`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.6 | SpectralPointsOfPlacedTensors §1.1 | at its open head ccb2323; not on main | yes: grouping along a map, padding as the injective case | R01 |
| 8.6 | SpectralPointsOfPlacedTensors §1.3 | at its open head ccb2323; not on main | yes: placed tensors, one format, products, T_x padded to a finite S | R01 |

- Change read: 8 insertions and 5 deletions, all in the README, in 8.6, the empty-family Check of 8.7, the Dependencies of Layer 8, the downstream consumers, the Mathlib list, the contract of SpectralPointsOfPlacedTensors 1.1 and the OAI26lib reference. No section, target or declaration is added or removed; `Suggested.lean` is unchanged.
- Locator read: ACT Theorem A.1 (pp. 6–7; ACT lines 257–312), with the definitions of W and soft_w before it (ACT lines 259–270). The page number 6 is the one printed in the running head.
- Seeded sample: 8.7 and 8.4 where the change touches or cites them; the other sampled targets lie in text the change neither touches nor cites.
- Library, opened at the pin: `convexOn_exp` (`Analysis/Convex/SpecificFunctions/Basic.lean`), `ConvexOn.map_sum_le` (`Analysis/Convex/Jensen.lean`), `Real.log_le_sub_one_of_pos` (`Analysis/SpecialFunctions/Log/Basic.lean`), `Real.abs_exp_sub_one_sub_id_le` (`Analysis/Complex/Exponential.lean`, inside `namespace Real`), `isLUB_hasSum` (`Topology/Algebra/InfiniteSum/Order.lean`, the additive form of `isLUB_hasProd`): each is in the file the new list entry names.
- Fingerprint record: Layer 8 `strengthened` (it gains 8.6 and 8.7); 8.1–8.5 `editorial`, and the diff against main changes nothing in them but the layer's Dependencies paragraph, which gains two sentences about 8.6 and 8.7 only. Both kinds are right, and the check reads each as the record says.
- Elaboration: `Suggested.lean` gives ten `sorry` warnings and nothing else. Dependency check: `UPWARD: ArithmeticTensorPrices (on main) -> SpectralPointsOfPlacedTensors (#524) at README lines [293, 324, 332, 345, 366, 374]`, 1 problem (R01). Section check: 0 findings, with the citations of SpectralPointsOfPlacedTensors read at the head of #6836. No other automatic check failed, and no file outside the pull request's own folders and record changes.
- Pull request text: the title and description describe this head; the paragraph on supplier additions names 8.6, 8.7, the five lists and the record, and the count of four files is right.
- Filed text: none found.

Overlap check: read ArithmeticTensorPricesPartII, PlanarPricesInPositiveCharacteristic and SpectralPointsOfPlacedTensors as in the previous review; the change adds no object. Nothing shared; 8.6 and 8.7 are owned here. The id 8.6 is also added by #8262 (C02). The heads of #7833 and #8262 conflict with this one in this README, and the description states the order of the shared folder.

Source independence: changed passages only. 2 passages (the locator sentence of 8.6 and the changed sentence of the empty-family Check) compared with 1 source, ACT at Theorem A.1; none shared beyond the names of the objects. Largest share in the changed passages: ACT, 1 of 1 locators. Contents not compared: no layer is added, removed or reordered.

Research link: Layers 1–2 and 10.1 are geometry of numbers and algebra (transference after Banaszczyk 1993, the adelic Minkowski lemma, elementary divisors over valuation rings). Layers 3–12 formalise the two-error ranks and tensor prices of the OpenAI preprints ATG and ACT (2026), and 8.6 is the archimedean case of ACT Theorem A.1 (2). Rests on the README and on ACT as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests for OAI26lib (openai/math, unrefereed): the added 8.6 is its HeckeWeil/T/Defs.lean `Price` with the archimedean flag, and 8.7 is Gibbs.lean `Prob.expansion` and Ghz.lean `ghz_hasSum`. Field: mathematics. CBirkbeck matches no cited author.

## Not verifiable

- Ban93, Weil1974 and Cassels1967 are settled as uncertified; no changed passage depends on them.
- How the scheduling tools read the needs of 8.6 at this head was not printed (the run did not finish in the time allowed); C01 rests on the tools' documented rule and on the code that drops such an id, read in `.github/scripts/gen_umbrella.py`.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Merge order: ArithmeticTensorPrices on main cites SpectralPointsOfPlacedTensors, still open as #6836, on 52 lines of its README, one of them the needs line of 8.6 (line 621). The description's merge order puts that supplier first; whether to hold this pull request for it is yours to decide.
