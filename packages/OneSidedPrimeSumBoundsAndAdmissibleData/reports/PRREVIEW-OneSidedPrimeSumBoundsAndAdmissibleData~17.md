# Review of OneSidedPrimeSumBoundsAndAdmissibleData (pull request #3415 at 06d5fff)
Folder: `TauCetiRoadmap/ShortGRH/OneSidedPrimeSumBoundsAndAdmissibleData/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `3bbfe1e`. The seven changed lines of the README each replace "the seesaw identity" (once "the seesaw constant") by "the chain identity" ("the constant of the chain identity"); each was read against ThetaLiftChainsAndTheSeesawIdentity §3.20 at this head, whose heading is retitled and whose statement is unchanged, and against the formal declarations that 5.2 and 5.3 cite. No statement, locator, section number, heading or Lean declaration of this folder changes, and the description's account of this folder is accurate. Accepted with no finding and no small correction; five format notes, none blocking (one on the changed text, four on untouched text); two points are left to the human reviewers.

## N01 — The symbol `c_ss` keeps the abbreviation of the name the change retires

The notation table (line 128) and 5.2 (line 1005) now call `c_ss` "the constant of the chain identity", so nothing in the README explains the subscript. It is [ShortProof]'s notation: the docstring of `New.Data.seesawConst` writes `c_ss`. You could add "(written `c_ss` as in [ShortProof], `New.Data.seesawConst`)" to the table entry, or rename the symbol; it occurs only in this README (lines 128, 989, 1005–1009, 1034).

## N02 — Untouched text: README 7.4 (e), line 1518, reuses `C_q` for an arbitrary constant

In (d) `C_q` is the constant that the item produces. The hypothesis of (e), `|R_q(y)| ≤ C_q·y^{β−1}` for all large `y`, is meant for any constant; "for some constant `C`" would say so.

## N03 — Untouched text: the module docstring of `Suggested.lean` does not mention Layer 7

The docstring lists, layer by layer, what the file does not state (Layers 1–4, Theorems A and B, 6.1, 6.2 (a), (b), the end theorems) and is silent on the comparisons of Layer 7. One line for Layer 7 would complete the list.

## N04 — Untouched text: README 3.7, line 797, gives the letter `m` two meanings within three lines

The modulus `q₀d` is "written `m` there"; the next sentence uses `24m log b` and `m ≤ 2^s` with `m` the rank of the data. "Its modulus" for the first `m` would remove the clash.

## N05 — Untouched text: the *Needs:* line of 6.2, line 1153, cites a supplier section for a step the method takes from 0.2

It ends with RiemannHypothesisStatementsAndConsequences §8.4a "for the value of the constant". The method (line 1128) obtains `F(1) = G_q(1) = c_q` from the transform of 0.2, whose own *Needs:* line (223) already names §8.4a.

## Previous findings

The previous review of this folder read this same head and accepted it with no finding and no small correction; there is nothing to repair. Its five format notes stand in unchanged text and are N01–N05 here, each read again at its line.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| 5.2, `c_ss` bullet (renamed), against ThetaLiftChainsAndTheSeesawIdentity §3.20 at head (line 1761) | quantifier order; who the constant depends on | Supplier: `∀ t, g ∃ c ∈ ℂ^× ∀ ϑ ∃ Ψ: Θ_ϑ(𝒫_{g,t}φ) = c·comp_ϑ(Ψ)φ`, `φ ∈ 𝒮_X^{ram}`. README: `c_ss` fixed for `(g,t)`, then `∀ ξ ∃ Ψ`, same identity. | agree; the diff of §3.20 changes its heading and one attribution sentence, not the statement |
| 5.2, `c_ss` against the formal locator | `New.Data.seesaw_identity` (SeesawIdentity.lean line 624); `New.Data.seesawConst` (ShortAndEnough.lean line 170), both at `72fead1` | Theorem: `∃ c : ℂˣ, ∀ ϑ, ∃ Ψ, IsChainDatum ϑ Ψ ∧ ∀ φ, lowerChain ϑ (poincareAt g t φ) = c • compositeLift ϑ Ψ φ`. Constant: its `.choose` at `besselForm`, `besselPoint`. | matches `c_ss ∈ ℂ^×` for the fixed pair |
| 5.2 Fact (a): `|c_B|_ℓ = ℓ^{g_ℓ}`; `g_ℓ = 0` off `S ∪ {N}` | `g_ℓ = 2`; `g_ℓ = −1`; `ℓ ∉ S ∪ {N}` | `|ℓ^{−2}|_ℓ = ℓ²`, `|ℓ|_ℓ = ℓ^{−1}`. Off the set: `gain_ℓ = 0`, `err_ℓ = 0`, `⌊0⌋ = 0`. Formal: `invGainFactor = ∏ l^(−gainExponent l)` (line 93). | holds |
| 5.2 Fact (c): `log c_B ≤ −Σ_S gain_ℓ log ℓ + u_E + b` | `N ∈ S` and `N ∉ S` | `−g_ℓ ≤ −gain_ℓ + err_ℓ + 1`; summed: `−Σ gain·log + u_E + Σ log ℓ`, last `≤ b` by (b); if `N ∉ S`, `gain_N = 0`. | holds |
| 5.3 method (renamed): "the chain identity writes `ι_1(c_ss^{−1}𝒫φ)` as a composite lift" | `ξ = 1` | §3.20: `Θ_1(𝒫φ) = c_ss·B_1(Ψ)φ`; `c_ss ≠ 0` and linearity give `Θ_1(c_ss^{−1}𝒫φ) = B_1(Ψ)φ`. Formal: `exists_lowerChain_poincare_eq 1` with `scaledInclusion = c_ss⁻¹ • subtype` (lines 174, 265). | holds |
| 5.3 (a) bound (untouched; cited by the changed method) | exponent | README: `exp(h_main − m·rem + f·a·(log b)⁴)`. Formal (line 254): `exp(mainAmount − m·totalRemainder + f·a·logB^4)`, for all `s`, `σ`. | agree |
| Lines 49, 1587 (overview, "Not owned here") | owner of the renamed object | Supplier's scope (lines 2057, 2076) owns "the chain identity (3.20)"; the family index (line 277) says the same. | consistent |
| Description, this folder's row | the 7 changed lines (49, 128, 1005, 1017, 1033, 1052, 1587) | each a swap of the name only; 0 headings, 0 formulas, 0 locators, 0 Lean lines changed | as described |
| Record against the merge base | layers | 8 layers (0–7) at both; none removed, retitled or added | kept |
| Headlines 0.2, 6.2 (c), 6.3 conditional (`Suggested.lean`, unchanged) | elaboration at this head | three `declaration uses sorry` warnings (lines 83, 97, 106), nothing else | stated |

- Seeded sample: none of the fifteen sampled targets lies in changed or affected text (the changed lines are in the overview, the notation table, 5.2, 5.3 and the scope); the changed passages were checked in full instead.
- Source locators checked against the text: 3 declarations of [ShortProof] at `72fead1` (`seesaw_identity`, `seesawConst`, `span_short_integralRamified_eq_top`) and 3 definitions beside them (`gainExponent`, `invGainFactor`, `normalizedPoincare`).
- Cross-roadmap citations resolved at this head: ThetaLiftChainsAndTheSeesawIdentity §3.20 (retitled, statement and *Needs:* unchanged), its Layer 3 heading and scope lines; CompositeThetaLiftsAndShortForms (lines 8, 1649, the same name); the family index (lines 275–277).
- Remaining "seesaw" in this README: the supplier's roadmap name and `New.Data.seesawConst` in the locator list of 5.2; no other use.
- Overlap check: read ThetaLiftChainsAndTheSeesawIdentity (head), CompositeThetaLiftsAndShortForms (head) and the ShortGRH index (head); the one object the change touches, the identity of §3.20 with its constant, is owned by ThetaLiftChainsAndTheSeesawIdentity, as "Not owned here" (lines 1587–1588) says; nothing else shared. The open roadmaps closest in vocabulary (GeneralizedRiemannHypothesisFromWindowBounds, RiemannHypothesisStatementsAndConsequences) do not meet the changed text. No other open pull request changes this roadmap; it drops no id and cites none that an open pull request drops.
- Dependency check: `depcheck: 42 roadmaps, 347 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: all passed. No file changes outside the ShortGRH family's folders and index.
- Source independence: changed passages only; 7 passages compared with 1 source ([ShortProof], at the docstrings of `seesawConst`, `seesaw_identity` and `normalizedPoincare`), none shared beyond forced terms ("chain datum", "twist"); largest share of the locators [ShortProof], as in the earlier full reviews (not recounted); no layer added, removed or reordered, so the arrangement was not compared.
- Research link: the end theorems 6.3–6.4 are the Riemann hypothesis for Dirichlet L-functions and for `ζ`, reached by the route of [ShortProof] with Landau's theorem (Landau 1905); Layer 7 ties the route's remainders to the explicit formula for Riesz sums, Arakelov degrees and Weil heights. Rests on the README's overview and References.

## Not verifiable

- None in the changed text. The untouched sampled targets and the negative statements about [ShortProof] in Layer 7 were not read again in this round.

## Source issues

- none

## For the human reviewers

- Scope: the route follows [ShortProof], a Lean formalization in a public repository (folder `grh` of lsernau/grh-lean at `72fead1`); the README cites no refereed publication for the route itself.
- The description leaves to the reviewers whether to rename the folder ThetaLiftChainsAndTheSeesawIdentity; this README line 48–49 now reads "`ThetaLiftChainsAndTheSeesawIdentity` (… the chain identity)".
