# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `3bbfe1e`. The seven changed lines each replace "the seesaw identity" (or "the seesaw constant") by "the chain identity" (or "the constant of the chain identity"). Each agrees with ThetaLiftChainsAndTheSeesawIdentity §3.20 at this head, whose heading changed and whose statement did not, and with the formal declarations that 5.2 and 5.3 cite. No statement, locator, section number or Lean declaration of this folder changes, and the description's account of this folder is accurate. Accepted with no finding and no small correction. There are five format notes, none blocking: one on the changed text and four carried over on untouched text. Two points are left to the human reviewers.

## N01 — The symbol `c_ss` keeps the abbreviation of the name the change retires

The notation table (line 128) and 5.2 (line 1005) now call `c_ss` "the constant of the chain identity", so nothing in the README explains the subscript any more. It comes from [ShortProof], whose `New.Data.seesawConst` is written `c_ss` in its docstrings. You could add "(written `c_ss` after [ShortProof]'s `New.Data.seesawConst`)" to the table entry. Alternatively, rename the symbol: it is used seven times, all in this README.

## N02 — Untouched text: README 7.4 (e), line 1518, reuses `C_q` for an arbitrary constant

(c) and (d) introduce `C_q` as the constant that those items produce. The hypothesis of (e), `|R_q(y)| ≤ C_q·y^{β−1}`, holds for any constant, and its echo in 0.2 (line 217) is the same. "For some constant `C`" would say so.

## N03 — Untouched text: the module docstring of `Suggested.lean` does not mention Layer 7

The docstring lists what the file does not state, layer by layer, and stops at Layer 6. One line saying that the comparisons of Layer 7 are not stated there, and why, would complete the list.

## N04 — Untouched text: README 3.7, line 797, gives the letter `m` two meanings within three lines

The modulus `q₀d` is "written `m` there". The next sentence then uses `24m log b` and `m ≤ 2^s` with `m` the rank of the data. Writing "its modulus" for the first `m` would remove the clash.

## N05 — Untouched text: the *Needs:* line of 6.2, line 1153, keeps a citation for a step that the method takes from 0.2

The line ends with RiemannHypothesisStatementsAndConsequences §8.4a, cited "for the value of the constant". The method obtains `F(1) = G_q(1) = c_q` from the transform stated in 0.2, whose own *Needs:* line already names §8.4a.

## Previous findings

The previous review of this folder (pull request #3298 at `11fa869`) accepted it with no finding and no small correction. Its four format notes are all in text that this change does not touch, and none is repaired:

- `C_q` in 7.4 (e): not repaired. The passage is unchanged; it is N02 here.
- The docstring and Layer 7: not repaired. `Suggested.lean` is unchanged; it is N03 here.
- The two meanings of `m` in 3.7: not repaired. The passage is unchanged; it is N04 here.
- §8.4a on the *Needs:* line of 6.2: not repaired. The line is unchanged; it is N05 here.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 5.2, `c_ss` bullet (renamed) against ThetaLiftChainsAndTheSeesawIdentity §3.20 at head | quantifier order; trivial twist | Supplier: `∃ c ∈ ℂ^×, ∀ϑ ∃Ψ (2.12), Θ_ϑ(𝒫_{g,t}φ) = c·comp_ϑ(Ψ)φ`, for all `φ ∈ 𝒮_X^{ram}`. README: the same, with `c` fixed before `ξ`. | agree; heading now "3.20 The chain identity" (line 1761) |
| 5.2, `c_ss` against the formal locator | `New.Data.seesawConst` (ShortAndEnough line 170), `seesaw_identity` (SeesawIdentity line 624) | `seesawConst : ℂˣ`, chosen from `seesaw_identity besselForm besselPoint`; its type is `∃ c : ℂˣ, ∀ ϑ, ∃ Ψ, IsChainDatum ϑ Ψ ∧ ∀ φ, …` | matches `c_ss ∈ ℂ^×` for the fixed `(g, t)` |
| 5.2 Fact (a): `|c_B|_ℓ = ℓ^{g_ℓ}`; `g_ℓ = 0` off `S∪{N}` | `g_ℓ = 2`; `ℓ ∉ S∪{N}` | `|ℓ^{−2}|_ℓ = ℓ²`. Off `S∪{N}`, `χ_K(ℓ) = 1` or `ℓ ≥ x₁`, so `gain_ℓ = 0`, `err_ℓ = 0` and `g_ℓ = ⌊0⌋ = 0`. | holds |
| 5.2 Fact (c): `log c_B ≤ −Σ_S gain_ℓ log ℓ + u_E + b` | the `N`-term; `N ∈ S` or not | `log c_B = −Σ g_ℓ log ℓ ≤ −Σ(gain−err−1)log ℓ`. If `N ∉ S`, then `gain_N = 0`. The error terms sum to at most `u_E`, the logarithms to at most `b` (Fact (b)). | holds |
| 5.3 method (renamed): "the chain identity writes `ι_1(c_ss^{−1}𝒫φ)` as a composite lift" | `ξ = 1` | §3.20 gives `Θ_1(𝒫φ) = c_ss·B_1(Ψ)φ`; since `c_ss ≠ 0`, linearity gives `Θ_1(c_ss^{−1}𝒫φ) = B_1(Ψ)φ`. (a) agrees with `span_short_integralRamified_eq_top` (line 254): bound `exp(main − m·rem + f·a·log⁴b)`. | holds |
| Description: "changes names only", this folder's row of the table | the 7 changed lines (49, 128, 1005, 1017, 1033, 1052, 1587) | Each is a swap of "seesaw identity" or "seesaw constant" for the new name. No formula, locator, section number or heading changed. | as described |
| Record against the merge base | layers and headings | 8 layers at both; 0 headings removed, retitled or added | kept |
| Headlines 0.2, 6.2 (c), 6.3 conditional (Lean, unchanged) | elaboration | three `declaration uses sorry` warnings (lines 83, 97, 106), nothing else; 0 diff lines in `Suggested.lean` | stated |

The rows of earlier reviews for the untouched statements stand as they are there.

- Seeded sample: only 5.2 falls in changed text. Its 12 [ShortProof] declarations were checked at `72fead1` (`New/Reduction/ShortAndEnough.lean`, lines 41–386), as were the 5 of 5.3 and `New.Data.seesaw_identity` (`New/UpperBound/Seesaw/SeesawIdentity.lean` line 624). The other sampled targets are untouched and unaffected.
- Cross-roadmap citations in or affected by the change were resolved at this head:
  - ThetaLiftChainsAndTheSeesawIdentity §3.20 (retitled; statement and *Needs:* unchanged) and §§2.5, 2.7, 2.8, 2.12, 2.19 (not changed);
  - CompositeThetaLiftsAndShortForms §§2.1, 2.4, 2.11, 4.9, 5.4, 5.5, 5.7 (the pull request changes only its overview and its scope);
  - DeterminantsOfThetaLiftChains §§4.3, 6.3 (it changes only §5.9), IdelicReciprocityCountsAndCyclotomicClassGroups §7.1 and CongruencesOfTwistedThetaLifts §1.5 (not touched).
- Retitled headings of the pull request: 15, as the description says. This README cites none of them by title except §3.20, and that citation follows.
- Remaining "seesaw" in this README: the supplier's roadmap name (15 times) and `New.Data.seesawConst` in the locator list of 5.2. There is no other use.
- Overlap check: read ThetaLiftChainsAndTheSeesawIdentity (head), CompositeThetaLiftsAndShortForms (head), the ShortGRH index (head) and ZeroFreeRegionsAndPrimesInShortWindows (main), and the scopes of GeneralizedRiemannHypothesisFromWindowBounds and RiemannHypothesisStatementsAndConsequences (open) as in earlier reviews. The one object that the change touches, the identity of §3.20 and its constant, is owned by ThetaLiftChainsAndTheSeesawIdentity. This README's "Not owned here" (lines 1587–1588) says so. Nothing else is shared. "The chain identity" in RowTowerAndRallisIdentities (open, line 2054) names another roadmap's §5.6 and is not an overlap.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. Elaboration of `Suggested.lean`: `sorry` the only warning.
- Source independence: changed passages only. The 7 changed lines were compared with [ShortProof] at their locators (the docstrings of `seesawConst`, `seesaw_identity` and the module docstring of `ShortAndEnough`). They share only terms the mathematics forces ("chain datum", "every twist"). [ShortProof] has the largest share of the locators, as in earlier reviews. No layer was added, removed or reordered, so the arrangement was not compared again.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, reached by the route of [ShortProof] with Landau's theorem (Landau 1905). Layer 7 ties the route's objects to the explicit formula for Riesz remainders, to Arakelov degrees and to Weil heights. This rests on the README's overview and References.

## Not verifiable

- None in the changed text. The negative statements about [ShortProof] in untouched text (the Origins of 7.1–7.4) were not checked in this round.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], a Lean formalization in a GitHub repository (folder `grh` of lsernau/grh-lean at `72fead1`, Apache-2.0 licence). No refereed publication is cited for the route.
- The description leaves to the reviewers whether to rename the folder ThetaLiftChainsAndTheSeesawIdentity. This README names it 15 times, and line 48 now reads "`ThetaLiftChainsAndTheSeesawIdentity` (… the chain identity)". 16 files in the repository name it.
