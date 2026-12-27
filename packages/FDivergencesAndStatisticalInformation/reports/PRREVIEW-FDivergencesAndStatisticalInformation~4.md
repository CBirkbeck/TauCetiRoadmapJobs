# Review of FDivergencesAndStatisticalInformation (pull request #9623 at 151dbbc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 49 changed lines since `6e43f96`. Every changed passage was read against the merge base and recomputed (the route of §2.8, the route of §3.3, the Check of §5.2, the citation of §5.7 target 2 against van Erven–Harremoës Theorem 32, the infimum formula of §6.2, target 3 and the Checks of §6.3, the supplier list and the provenance sentence), the ten fingerprint entries were read against both texts, and `Suggested.lean` elaborates with only `sorry` warnings. The earlier finding (§6.3 target 3 stated for every `f`) is repaired, and no finding remains: accepted, with three format notes, two of them about untouched text, none blocking. Nothing new is left for a human to decide beyond the licence statements about Statlib, which this change does not touch.

## N01 — Untouched text: Mathlib pull-request numbers in §5.1 and in "Exact supplier contracts"

`README.md`, §5.1 (line 797) and the paragraph before "From Tau Ceti" (line 1181) name Mathlib draft pull requests by number; a reader a year from now cannot tell what they became. Naming the notions they define would do. For a separate pull request.

## N02 — Untouched text: `Suggested.lean` imports another roadmap's module

Line 3 imports `TauCetiRoadmap.RenyiDivergenceAndPrivacy.Suggested` for `renyiDiv` and `hellingerIntegral`; the house rule is Mathlib and Tau Ceti modules only. The file elaborates as it is. For a separate pull request.

## N03 — The sentence that says which code-font names are Statlib's stands at the end of the README

The new sentence in "Implementation provenance: Statlib" (line 1363) tells the reader that names such as `fDiv_map_le` (§2.3) or `condFDiv_measure_compProd` (§2.6) are not declared in `Suggested.lean`; thirteen such names appear from §1.1 on, more than a thousand lines earlier. The same sentence in the Conventions would reach the reader where the names first occur.

## Earlier findings

Those of the previous review of this folder, read at the head where the text was identical to the merge base.

- R01 (§6.3 target 3 for an arbitrary `f`): repaired. The target now reads "*Kullback–Leibler, for a bit.* … the right information for `klDivFun` is `jensenShannon π{false} (κ false) (κ true)`, and the left information for `klDivFun` is `π{true} · renyiDiv π{false} (κ false) (κ true)`", and a Check gives the counterexample for `|1 − x|`.
- C01 (Tau Ceti names not at the pin): repaired. "The version of Tau Ceti that `Suggested.lean` is compiled against does not have `erealIntegral`, `chiSqDiv` and `convexOn_log_toReal_hellingerIntegral`." All three are in Tau Ceti's `main` at the places the list gives, the last with the hypotheses the list states.
- C02 (Chernoff's formula attributed without locator): repaired. "Van Erven–Harremoës, Theorem 32 with (56), is the case of probability measures with `klDiv μ ν ≠ ∞` for which the Rényi measure of some order in `(0, 1)` has the same divergence to `μ` and to `ν`; the general case is by the route below."
- C03 (§6.2 infimum formula): repaired. "Hence, for probability measures `μ` and `ν`,".
- C04 (`deGrootInfo_comp_le` follows from Mathlib): repaired by marking it, in the route ("it checks the definition, and gives the inequality a name") and in the docstring.
- C05 (description of another pull request): does not apply to this pull request.
- N01, N03 (pull-request numbers; the import): not changed, untouched text; N01 and N02 above.
- N02 (names in code font declared nowhere): partly; N03 above.
- N04 (notation in §5.2 and §2.8): repaired. "`1 + (a − 1) hellingerDiv a μ ν`" and "`D_f = ε f(t) + (1 − ε) f(1 − ε(t − 1)/(1 − ε)) ≥ ε f(t)`".

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.8 route, exact `D_f` | `f = |1−x|`, `t = 2`, `ε = 0.1`: `μ = (0.2, 0.8)`, `ν = (0.1, 0.9)` | direct `0.1 + 0.9·(1/9) = 0.2`; formula `ε f(t) = 0.1`, second term `0.9 · f(8/9) = 0.1` | true; `(1−tε)/(1−ε) = 1 − ε(t−1)/(1−ε)` | none |
| §3.3 route and docstring | Mathlib `riskIncrease_comp_le` at the pin | `Probability/Decision/Risk/RiskIncrease.lean`, for any kernel `P`; `boolKernel μ ν` is one | true | none |
| §5.2 Check on the argument of the logarithm | `Ber ½, Ber ¼`, `a = ½`; `a > 1` with `hellingerDiv ≥ 0` | argument `0.96593 ∈ [0,1]`, `R = 0.06934`; `1 + (a−1)·h ≥ 1` | true for probability measures, the section's hypothesis | none |
| §5.7 target 2, statement | `Ber ¼, Ber ½` | `r = 0.36907`, `klBin r ¼ = klBin r ½ = 0.034688`; `sup (1−a) D_a = 0.034688` at `a = 0.488` | true | none |
| §5.7 target 2, citation | van Erven–Harremoës Theorem 32 read | assumes `D(P‖Q) < ∞`; (56) under an order `α* ∈ (0,1)` with equal divergences of `P_α*` | README describes it exactly | none |
| §6.2 target 2, infimum | `μ = ν = 2δ₀`, `ξ = δ₀`; probability measures | `JS = 0` against `2 log 2 − 1 = 0.386`; for probabilities the infimum is at the mixture | hypothesis needed and now stated | none |
| §6.3 target 3 | `klDivFun`, uniform prior, `Ber ½, Ber ¼`; `|1−x|`, `δ₀, δ₁` | right `0.03382`, left `½ · 0.06934 = 0.03467`; `½(1−x)+½(1−x)+½x+½x = 1` for every `ξ`, `JS = log 2 = 0.693` | true; Check true | none |
| Supplier list, three names | pinned Tau Ceti; Tau Ceti `main`; `Suggested.lean` | 0 files at the pin for each; all three on `main`; `erealIntegral` defined in the file, other two unused | true | none |
| `convexOn_log_toReal_hellingerIntegral` | its statement on Tau Ceti `main` | `[SigmaFinite P] [SigmaFinite Q]`, `¬P ⟂ₘ Q`, on the orders with finite integral | as the list says | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 5.2 | RenyiDivergenceAndPrivacy §§1.1–1.3, §3.2 | yes, at this head | yes | definition with normalization, positivity, finite products on `Fin n` |
| 5.2 | MathematicalStatisticsNonparametric §1.4 | yes | yes | comparison inequalities |
| 5.7 | RenyiDivergenceAndPrivacy §§2.1–2.2, §3.2 | yes, at this head | yes | limit at order `1`, monotonicity, additivity for `α ≥ 0` |

- Source locators checked against the text: 1 (van Erven–Harremoës, Theorem 32 and (56), `vanErvenHarremoes2014` lines 2314–2349), the only locator the change adds. Of the seeded sample, §§3.3, 6.2 and 6.3 fall in changed sections: §6.2 has no locator; DeGroot (1962) and Csiszár (1972) are cited in unchanged sentences and could not be read.
- Library declarations opened: Mathlib `riskIncrease_comp_le` (`Probability/Decision/Risk/RiskIncrease.lean`); pinned Tau Ceti `renyiDiv` (`InformationTheory/RenyiDivergence/Basic.lean`, the bare formula); the three names of the supplier list searched over the pinned Tau Ceti (absent) and found on Tau Ceti `main`.
- Dependency check: `depcheck: 179 roadmaps, 1067 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 6e43f9625d4d`. Elaboration of `Suggested.lean`: exit 0, `sorry` warnings only; no declaration added, removed or restated.
- Record against the merge base: 6 layers, none removed, retitled or added; no heading removed; no item removed.
- Fingerprints: 10 units of this folder (2.8, 3.3, 3.3.4, 5.2, 5.7, 5.7.2, 6.2, 6.2.2, 6.3, 6.3.3), all recorded `editorial` and read so. Routes, a Check and a citation change nothing to prove; 6.2.2 repeats the section's hypothesis; 6.3.3 names the one function for which the target was ever true, so nothing more is required and a completion carries over.
- Pull request's text: each sentence about this folder read against the head (§6.3, §5.7, §6.2, §§2.8, 3.3, 5.2, supplier list, "20 sections change: 16 … editorial"); none contradicted. No change outside the two roadmap folders and the fingerprint record.
- Overlap check: read RenyiDivergenceAndPrivacy (at this head), HypothesisTestingExponents, EValues; the Chernoff information of the open HypothesisTestingExponents is the number `chernoffDiv 1` of §5.7, owner this roadmap, on `main`, unchanged by this pull request; nothing else shared.
- Filed text: none found.

Source independence: 1 passage compared with 1 source (changed passages only: the citation of §5.7 target 2 against van Erven–Harremoës Theorem 32; the other changed passages cite no source), none shared; largest share van Erven–Harremoës, 5 of about 18 locators; arrangement not compared, since the change adds, removes or reorders no layer.

Research link: The integral representation is Liese–Vajda (2006); the variational formula, countable additivity and Chernoff information are van Erven–Harremoës (2014); the Bayes-risk bounds are those of Chen–Guntuboyina–Zhang (2016) and Gerchinovitz–Ménard–Stoltz (2020), used for minimax lower bounds (Tsybakov 2009). Rests on the README's sources; van Erven–Harremoës read.

Scope: mainstream mathematics — Liese–Vajda, IEEE Trans. Inform. Theory 52 (2006) (DOI resolves to IEEE Xplore); van Erven–Harremoës, same journal 2014, and Sason–Verdú, 2016 (arXiv texts read); Chen–Guntuboyina–Zhang, JMLR 2016, and Gerchinovitz–Ménard–Stoltz, Statist. Sci. 2020 (venues as the README gives them); Cheng–Hirche–Rouzé, arXiv, short version ISIT 2024.

## Filed text

Filed text: none found.

## Not verifiable

- DeGroot (1962), cited in §3.3, and Csiszár (1972), cited in §6.3: not readable from a legal place; both citations are in sentences the change leaves as they were.
- That the thirteen undeclared names are Statlib's, as the new provenance sentence says: the Statlib repository was not opened.

Automatic checks set aside as false positives: the scan for `sorry` inside definitions flagged nine definitions; in each the `sorry` proves a proposition (convexity, continuity, monotonicity, right-continuity, the side conditions of the outer measure and the measure, the hypotheses passed to `ofReal`) while the data are written out, and none of them is changed by this pull request.

## Source issues

- none

## For the human reviewers

- Licence: the README says the targets follow Statlib (Apache 2.0), whose authors include the pull request's author, and that its other authors agree to copying. Neither was checked; this change adds one sentence there (`README.md` line 1363) and alters none.
