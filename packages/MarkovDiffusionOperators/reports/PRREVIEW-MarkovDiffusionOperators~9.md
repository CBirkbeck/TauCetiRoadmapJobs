# Review of MarkovDiffusionOperators (pull request #5275 at 9e7230b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 7 changed lines since `ac3b443`. Accepted: the change adds three source locators and one reference to the README and alters no statement; the statements the new locators stand on were recomputed on instances and agree with the text, and the description agrees with the head. There are two small corrections, both about untouched text and for a separate pull request, and one format note; none blocks. None of the three newly cited texts could be read legally, so the locators themselves are unverified, which is left to the human reviewers.

## C01 — Untouched text: `MeasureTheory/Integral/Entropy.lean` (README, "From Tau Ceti", lines 331 and 337) is not a file of Tau Ceti

A reader who opens that path finds nothing. At the pinned Tau Ceti the entropy functional `MeasureTheory.Measure.entropy` is defined in `TauCeti/MeasureTheory/Integral/Entropy/Basic.lean`; `Entropy` is a directory. Writing `MeasureTheory/Integral/Entropy/Basic.lean` in both places makes the pointer right. This was raised on the text before it reached `main`; the present change does not touch it.

## C02 — Untouched text: the sentence that seven Tau Ceti files are "consumed from Tau Ceti after the pinned commit" (README, "From Tau Ceti", line 331) is out of date

The pinned Tau Ceti now contains them: `Analysis/Semigroups/Generation/Form.lean`, `Probability/Distributions/Gaussian/IsoperimetricProfile.lean` and the four files under `Probability/Concentration/Poincare/` exist at the pin as written, and the entropy file under the path of C01. The sentence would be right as "are consumed from Tau Ceti".

## N01 — The new sentence of Layer 11 names the Witten Laplacian without saying which operator of the item it is

Line 253 speaks of "the Witten Laplacian behind this formula" before `𝐀 = M − L⃗` is introduced. A clause saying that `𝐀` is the Witten Laplacian on 1-forms, in the ground-state representation, would tie the remark to the item.

## Previous findings

The previous review, of the text before it reached `main`, had no finding.

- C01 (path of the entropy file) — not repaired: "`MeasureTheory.Measure.entropy` (`MeasureTheory/Integral/Entropy.lean`)"; untouched text, C01 above.
- N01 ([HelfferSjostrand] without a locator) — repaired: "[Helffer2002, §2.6, (2.6.14); BGL, Lemma 4.9.2, (4.9.2)]", with the article kept as the origin of the formula.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.3 sub-Markov property and its Checks (citation changed) | circle, `u = cos(kx)`; `u = 1` | `P_t cos(kx) = e^{−k²t} cos(kx)`; `ℰ = ∫ k² sin²(kx) dμ = k²/2`; `P_t 1 = 1 ≤ 1` | consistent | none |
| Helffer–Sjöstrand representation `Cov(f, g) = ⟨𝐀⁻¹∇f, ∇g⟩`, `𝐀 = M − L⃗` (citation changed) | `V = x²/2`, `d = 1`: `f = g = x`; `f = g = x² − 1` | `𝐀 1 = 1`, right side `1 = Var(x)`; `𝐀(2x) = 4x`, `𝐀⁻¹(2x) = x`, `⟨x, 2x⟩ = 2 = Var(x²)` | sign and normalisation of `𝐀` right | none |
| Operator monotonicity (Lemma 4.9.2 as restated) | scalars `A₁ = 1`, `A₂ = 2`, `u = 1` | `1/2 ≤ 1` | direction right | none |
| Quantitative Prékopa bound (citation changed to [BrascampLieb, Theorem 4.2]) | `W = x²/2 + btx + at²/2`; `b = 0`; `a = b²`; `a < b²` | `Λ = (a − b²)t²/2 − log √(2π)`, `Λ'' = a − b²`; right side `a − b·1·b`; equality. `a = b²`: `0`. `a < b²`: `W` not jointly convex, `Λ'' < 0` | bound sharp on quadratics; joint convexity needed | none |
| Brascamp–Lieb inequality (cited by the Prékopa route) | Gaussian `N(0, Σ)`, `f = ⟨a, x⟩` | `Var = ⟨Σa, a⟩`; right side `⟨Σa, a⟩` | equality, as the Check says | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 2 (§2.3) | UnboundedOperators UO-D06 | `TauCetiRoadmap/OperatorTheory/UnboundedOperators/README.md`, §4.7 | yes: closed forms and the Friedrichs extension | unchanged by the diff |
| Layer 11 | UnboundedOperators UO-D06 | same | yes: Friedrichs extension of the symmetric nonnegative `M − L⃗` | unchanged by the diff |
| Layer 11 | PDE §5.1 (E20) | `TauCetiRoadmap/PDE/README.md`, §5.1 | yes: smooth coefficients and data give a smooth solution (interior regularity) | unchanged by the diff |

- Source locators checked against the text: 0 of the 5 the change adds ([Davies, Theorems 1.3.2–1.3.3]; [Helffer2002, §2.6, (2.6.14)] and §2.7; [BrascampLieb, Theorem 4.2]); none readable. Of the seeded sample only 2.3 lies in changed text; its locators ([BGL], [FOT], [Davies]) are unreadable.
- Library declarations opened at the pin: `TauCeti.LogConcave.lintegral_prod_right` and `TauCeti.hasPrekopaLeindler_volume` (`TauCeti/MeasureTheory/Integral/PrekopaLeindler/Basic.lean`); `MeasureTheory.Measure.entropy` (`TauCeti/MeasureTheory/Integral/Entropy/Basic.lean`); the six other files of README line 331 exist.
- Cross-roadmap citations resolved: 2 (UnboundedOperators UO-D06, PDE §5.1), on `main`.
- Record: the README at the merge base and the head have the same 11 layers and the same headings; no item removed; `Suggested.lean` unchanged.
- Automatic checks: all passed. Dependency check: `depcheck: 30 roadmaps, 141 edges, 0 problem(s)`; no upward or cyclic line. Nothing changed outside the folder.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: ten `sorry` warnings, nothing else; no `set_option`, no sorried data. No signature changed, so the one-tactic probe and the `#check` comparison were not repeated.
- The title and description agree with the head: three locators, one reference added, [CorderoErausquin2005, p. 402] kept in the Hörmander item, README only.
- Open pull request #5290 also changes this roadmap (it adds to `Suggested.lean`); a trial merge of the two heads is clean, so no order is needed.

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters; the change adds no object and moves no ownership. Shared objects and owners stand as the README states: Gibbs Poincaré and logarithmic Sobolev inequalities (LogConcaveFunctionalInequalities), the Ornstein–Uhlenbeck kernel semigroup (OrnsteinUhlenbeckSemigroup), the Gaussian profile and isoperimetry (GaussianIsoperimetryAndClusters); Prékopa's theorem is Tau Ceti's and is cited, not restated.

Source independence: changed passages only; 4 changed passages read, 0 compared with a source, since none of the 3 sources they cite ([Davies], [Helffer2002], [BrascampLieb]) could be read; the one new sentence is a remark of attribution in the README's own words; largest share BGL, unread; no layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 6–8 and 10 are the `Γ₂` results of Bakry–Émery theory as in Bakry, Gentil and Ledoux (2014); Layer 11 is the Brascamp–Lieb inequality (Brascamp and Lieb, 1976) by Hörmander's method, the Helffer–Sjöstrand covariance representation (1994; Helffer, 2002) and the second-order form of Prékopa's theorem. Rests on the README's references, none read.

## Not verifiable

- [Davies, §1.3, Theorems 1.3.2–1.3.3]: the book resolves only to the publisher's page; no legal copy.
- [Helffer2002, §2.6, (2.6.14)] and the remark attributed to its §2.7: publisher's page refused; no legal copy.
- [BrascampLieb, Theorem 4.2] and its hypothesis of locally uniform convergence: paywalled publisher; no legal copy.
- [BGL] and [FOT, Theorem 1.4.1] at 2.3: paywalled, as in the earlier reviews.
- The Zbl number of [Helffer2002]: the zbMATH pages refused automated reading.

## Source issues

- none

## For the human reviewers

- **Not tested.** The three locators the change adds ([Davies, Theorems 1.3.2–1.3.3], [Helffer2002, §2.6, (2.6.14)] and §2.7, [BrascampLieb, Theorem 4.2]) were not read: no legal copy. The description says the author read them.
- **Not tested.** [BGL] carries most of the README's citations; its text and contents remain unread, so wording and arrangement were not compared with it.
