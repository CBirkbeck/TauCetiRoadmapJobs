# Review of MarkovDiffusionOperators (pull request #3148 at 153a31e)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of the 6 lines changed since `e8ab424` finds no blocking point. Two of the three format notes of the previous review are repaired correctly (the supplier range of Layer 9, and the statement that seven cited Tau Ceti files are newer than the pinned commit). There is one small correction (one of those seven file paths is not the path Tau Ceti has) and one format note, neither blocking. The book [BGL] still could not be read legally; that, a licence question, the library pin and the future-roadmaps subsection are left for the human reviewers.

## C01 — `MeasureTheory/Integral/Entropy.lean` is not a file of Tau Ceti, at the pinned commit or after it

The sentence that opens "From Tau Ceti" (README line 331) now says the declarations of `MeasureTheory/Integral/Entropy.lean` are consumed "from Tau Ceti after the pinned commit", and the bullet for `MeasureTheory.Measure.entropy` (line 337) gives the same path. A reader who opens that path finds nothing: the pinned commit has no such file, and the current Tau Ceti has a directory `TauCeti/MeasureTheory/Integral/Entropy/` with `Basic.lean` and `Product.lean`, where `MeasureTheory.Measure.entropy` is defined in `Basic.lean` (line 34, namespace `MeasureTheory.Measure`). The other six paths of the sentence (`Analysis/Semigroups/Generation/Form.lean`, the profile file, and the four files under `Probability/Concentration/Poincare/`) exist there as written. Writing `MeasureTheory/Integral/Entropy/Basic.lean` in both places makes the pointer right; the declaration name needs no change.

## N01 — [HelfferSjostrand] is still cited without a locator

Layer 11, README line 253, cites the article as a whole; the other references of the layer carry a theorem or a page.

## Questions for the author

- Carried from the earlier reviews, still open: Layer 6 says that [BGL, Theorem 3.3.23] states the finiteness of `μ` without ergodicity, and Layer 10 that [BGL, Theorem 8.5.3] is stated for `f ∈ A₀`. Does a standing convention of the book at these theorems supply ergodicity, or the constants? The book could not be read.

## Previous findings

The previous review had no finding (R) and no small correction; its format notes are accounted for here.

- N01 — not repaired: "[HelfferSjostrand; BGL, Lemma 4.9.2, (4.9.2)]" (N01 above).
- N02 — repaired: "*Needs:* Layers 5–8; OrnsteinUhlenbeckSemigroup §§1.1, 1.3 and 2.1 (the kernel semigroup)"; it agrees with the Ornstein–Uhlenbeck item of Layer 9, the supplier contract and the pull request's description.
- N03 — repaired: "are consumed from Tau Ceti after the pinned commit;" and, in `Suggested.lean`, "implemented in Tau Ceti, after the pinned commit, as"; one of the paths the sentence names is C01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `gaussianIsoperimetricProfile` (definition; docstring changed) | `v = 1/2`, `v = 0`, `v = 1`, `v = 2`; comparison with the Tau Ceti definition named | `v = 1/2`: quantile `0`, value `φ(0) = 1/√(2π) ≈ 0.3989`; `v ∈ {0, 1, 2}`: `0`. Tau Ceti's body (`IsoperimetricProfile.lean:70`) is the same `if 0 < u ∧ u < 1` expression | "same formula" true; absent at the pin, present after it | none |
| Layer 9 `*Needs:*`, OrnsteinUhlenbeckSemigroup sections | which sections the layer's item and the contract consume | item (line 210) and contract (line 351): semigroup law, Mehler form, `L²(γ)` contraction from §1.1; reversibility §1.3; backward equation §2.1; §1.2 not used | range now agrees | none |
| "From Tau Ceti" sentence: seven files after the pinned commit | each path at the pin and in the current Tau Ceti | pin: none of the seven exists; current: six exist as written, `MeasureTheory/Integral/Entropy.lean` is `Entropy/Basic.lean` | six pointers right, one wrong | C01 |

The rows for the statements the change does not touch stand as in the previous review, of `e8ab424`.

- Source locators checked against the text: none; the changed passages carry no locator, and the seeded sample (1.1, 1.2, 2.1, 2.2, 2.3, 4.1, 4.2) falls outside them (all its locators are into [BGL], unreadable).
- Library declarations opened: at the pin, `TauCeti/Analysis/Calculus/Morse/Linearization.lean` exists; `TauCeti/Analysis/Semigroups/Generation/` has no `Form.lean`; no `MeasureTheory/Integral/Entropy*`, no `Probability/Concentration/`, no `gaussianIsoperimetricProfile`. In the current Tau Ceti: `Generation/Form.lean`, `Probability/Distributions/Gaussian/IsoperimetricProfile.lean` (definition at line 70), `Probability/Concentration/Poincare/{LogSobolev, CompactSupport, Gaussian/Basic, Gaussian/LogSobolevSharpness}.lean`, `MeasureTheory/Integral/Entropy/Basic.lean` (`entropy` at line 34).
- Cross-roadmap citations resolved: OrnsteinUhlenbeckSemigroup §§1.1, 1.3, 2.1 as in the previous review; the changed line cites nothing new.
- Automatic checks: all passed. Dependency check: `depcheck: 45 roadmaps, 387 edges, 0 problem(s)`; no upward or cyclic line. The pull request changes nothing outside the folder.
- Elaboration of `TauCetiRoadmap/MarkovDiffusionOperators/Suggested.lean`: ten `sorry` warnings, nothing else; no `set_option`, no sorried data. The change touches one docstring; no signature changed.
- The pull request's title and description agree with this head (ten `sorry`s, three imports, "§§1.1, 1.3 and 2.1" of the open supplier OrnsteinUhlenbeckSemigroup).

Overlap check: read LogConcaveFunctionalInequalities, OrnsteinUhlenbeckSemigroup, GaussianIsoperimetryAndClusters; shared, with owners as the README states and unchanged by this diff: the Gibbs Poincaré and logarithmic Sobolev inequalities (LogConcaveFunctionalInequalities §§2.3–2.4, second proof here), the Ornstein–Uhlenbeck kernel semigroup, Mehler's formula and Hermite eigenfunctions (OrnsteinUhlenbeckSemigroup, consumed in Layer 9), the Gaussian profile and Gaussian isoperimetry (GaussianIsoperimetryAndClusters §1.1, Layer 8).

Source independence: changed passages only; 3 changed passages read, none cites a source or could be compared with one; largest share BGL, as in the previous reviews; no layer was added, removed or reordered, so the arrangement was not compared again, and the contents of [BGL] remain unread.

Research link: Layers 6–8 and 10 are the `Γ₂` results of Bakry–Émery theory in the form of Bakry, Gentil and Ledoux (2014), with the semigroup proof of Gaussian isoperimetry; Layer 11 is the Brascamp–Lieb inequality (1976) by Hörmander's method and the Helffer–Sjöstrand representation (1994). Rests on the README's references; of these only the errata was read.

## Not verifiable

- Every [BGL] locator, including the seeded sample's: the book resolves only to a paywalled page.
- [FOT, Theorem 1.4.1], [Davies, §1.3], [Hörmander, Theorem 2.2.1], [CorderoErausquin2005, p. 402], [BrascampLieb, Theorem 4.1], [HelfferSjostrand]: paywalled or no legal copy found.
- Whether the Lean statements resemble the external formalisation named in the Provenance section: not compared.

## Source issues

- none

## For the human reviewers

- **Not tested.** [BGL] carries most of the README's bracketed citations; neither its text nor its table of contents could be read, so wording and arrangement were not compared with it, including the six subjects of README lines 308–313.
- **Licence.** The Provenance section (README line 359) names an Apache-2.0 repository by the pull request's author that formalises [BGL]; `Suggested.lean` was not compared with it.
- **Library pin.** Layer 2 builds the semigroup with `IsCoercive.formSemigroup`, and Layers 7–10 use `PoincareInequality`, `LogSobolevInequality`, `entropy` and the profile; none is at the pinned Tau Ceti commit, as README line 331 now states.
- **Scope.** README lines 305–315 describe six future roadmaps and say "Contributors should not work from it"; whether a roadmap should carry such a plan is not decided here.
