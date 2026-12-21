# Review of AlgebraicCobordismAndDegreeFormulas (pull request #7211 at ef89d56)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair is sound. The Chern-number item of §4.1 now names the owners of the fundamental class and of the boundary identity (AlgebraicTopology §6.3, TangentialBordism §3.4), fixes the orientation a stably complex structure defines, and carries a locator that I read. There are no small corrections and no format notes. One point stays with the humans: Levine–Morel, the most-cited source, could not be read; and `core = true` in `metadata.toml` remains a deferred point.

## Questions for the author

- §3.2 cites Levine–Morel Theorem 4.4.23 for Rost's degree formula and §3.3 cites Theorem 4.4.24 for the higher degree formula. Haesemeyer and Weibel give "Thm. 4.4.23" at both places (proof of Theorem 8.9, and the sentence before Theorem 8.12). Which number does the higher degree formula carry in the version the References describe? I could not read Levine–Morel.

## Deferred findings

- D01 — stands

## Previous findings

- R01 — repaired: §4.1 now reads "the fundamental class `[M]` (AlgebraicTopology §6.3) of the orientation its stably complex structure defines", and the route cites TangentialBordism §3.4 for `[W, ∂W] ↦ [M]`; both are on the `*Needs:*` line, in the Layer 4 Dependencies and in the supplier contracts.

The other points of the previous report: C01 is repaired (the `*Needs:*` line of §1.3 lists §2.4, and the Layer 1 Dependencies say so; §2.4 needs §§1.1, 1.2, 2.1, 2.2 only, so no cycle arises); C02 is the deferred D01; N01 is repaired (the item cites Miller, *Notes on Cobordism*, Chapter 2, §8, pp. 71–72, read at its locator); N02 is repaired (the Check of §1.1 asks for `Y ∈ Sm_k` of pure dimension with `Y → ℙ¹` smooth over `0` and `∞`).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 4.1 Chern numbers of stably complex manifolds | `M = ℂℙ¹` with the stated orientation; `d = 0`, `W` an interval; boundary of even-dimensional `M` in `W` | `c(ν) = 1 − 2h`, `⟨h,[ℂℙ¹]⟩ = 1`, image `−2b₁`; Hurewicz of `[ℙ¹] = −a₁₁` is `−2b₁`. `∂[D¹] = [+1] − [−1]`, number `1 − 1 = 0`. Outward normal past `TM` of rank `2d`: sign `(−1)^{2d} = +1` | holds; orientation of `M = ∂W` from `W` agrees with its own | none |
| 4.1, sign `s_d([M]) = −⟨s_d(ν_M),[M]⟩ = ⟨s_d(TM),[M]⟩` | `ℂℙ¹`; reversal | `s₁(T) = 2h`, `s₁(ν) = −2h`: `−(−2) = 2 = 2`; reversal sends `[M] ↦ −[M]`, both sides change sign | holds | none |
| 1.3 Corollary, now needing §2.4 | degree 1; cycle test | `ω₁ ⊗ ℚ` spanned by `[ℙ¹]`, a basis once `Ω₁(k) ≅ 𝕃₁ = ℤ`; needs of §2.4 are §§1.1, 1.2, 2.1, 2.2: §1.3 absent | holds, acyclic | none |
| 1.1 Check, quotient by `[Y_∞ → X] − [Y_0 → X]` | `X = Spec ℂ`, `E` elliptic; a component of `Y` over one point | regular values of `Y → ℙ¹` form a connected set, so `Y_0 ≅ Y_∞` smoothly and `π₀` descends; `π₀(E) = 1`, `[E] = (1 − 1)[ℙ¹] = 0`. A component lying over `0` is not smooth over `0`: excluded | holds; the literal counterexample of the earlier wording is excluded | none |

The rows for the other statements stand as in the previous review, of 912e650 (which carries those of d9015e3): the diff changes no other statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | AlgebraicTopology §6.3 | yes, on main ("Homological orientation and fundamental classes") | yes | the integral fundamental class of a compact oriented manifold; `[M,∂M]` and `∂_*[M,∂M] = [∂M]` for `m > 0`, outward-first, with the `D¹` and `D²` sign checks |
| 4.1 | TangentialBordism §§2.2, 3.1, 3.4, 5.4 | yes, on main | yes | §3.4: the boundary map sends `[W,∂W]` to `[∂W]`, whose image in the homology of `W` vanishes; §5.4: the complex instance with the comparison of stably complex tangent and complex normal structures |
| 4.1 | BordismFormalGroups §§2.1, 2.3 | yes, on main | yes | as in the previous review |
| 4.1 | CharacteristicClasses §§3.2, 7.3 | yes, on main | yes | its conventions give the real orientation `(v₁, iv₁, …, v_r, iv_r)` of a complex fibre, as the item quotes |
| 0.1 | MotivicHomotopyAndCobordismDictionary §0.1; SchemeAndStackFoundations §5.4 | yes (open head 40a30eb; main) | yes | line rewrapped only |
| 1.1 | MotivicHomotopyAndCobordismDictionary §1.1 | yes, at its open head 40a30eb | yes | line rewrapped only |
| 1.3 | ResolutionOfSingularitiesCharacteristicZero §7.5 | yes, on main | yes | unchanged citation; §2.4 added is this roadmap's own |
| 2.3 | MotivicHomotopyAndCobordismDictionary §§0.1, 0.2; SchemeAndStackFoundations §5.5; ResolutionOfSingularitiesCharacteristicZero §§5.2, 7.5 | yes | yes | line rewrapped only |

- Change since 912e650: 84 lines of the README (53 added, 31 removed); `Suggested.lean` and `metadata.toml` unchanged. Nothing changes outside the pull request's own folders (the diff against main, leaving those folders and the fingerprint record out, is empty).
- Source locators checked against the text: 1 (Miller, Chapter 2, §8, printed pp. 71–72: MillerCobordism lines 2766–2793; the U-manifold's canonical orientation, the characteristic number `⟨c(ν),[M]⟩`, its bordism invariance by the boundary map, and the Hurewicz description, whose commutativity the source leaves as Exercise 8.1 and the item proves by its own route).
- Wording: the changed item and the new reference compared with Miller at that locator, and the two new contract bullets with the supplier sections; no shared run of words beyond the formula names.
- Cross-roadmap citations resolved: the eight rows above; the sibling folders' citations of this roadmap (§§3.1, 3.2, 3.3, 4.3) still meet headings of this README.
- Dependency check: `depcheck: 55 roadmaps, 190 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`; the citations of MotivicHomotopyAndCobordismDictionary are read at its open head 40a30eb.
- Elaboration: `lake env lean` on `Suggested.lean` gives five `sorry` warnings and nothing else; the file is unchanged, so the signature comparison and the one-tactic probe of the earlier review stand. The automatic checks all passed at this head.
- Pull request text against this head: the paragraph on this roadmap agrees with the head; the dependency and merge-order blocks now both name the pull request that adds MotivicHomotopyAndCobordismDictionary as merging first.

Overlap check: read MotivicHomotopyAndCobordismDictionary, BordismFormalGroups, StringOrientation, VirtualFundamentalClassPartII. Oriented cohomology theories, their formal group laws, `CH^*`, `K₀[β, β⁻¹]` and the construction of `Ω_*`: owner MotivicHomotopyAndCobordismDictionary, cited here. The Lazard ring and height ideals: Tau Ceti and BordismFormalGroups, cited here. Fundamental classes and the orientation map of bordism: AlgebraicTopology and TangentialBordism, now cited here. Nothing else is shared.

Source independence: changed passages only: 4 passages compared with 1 source (Miller) and 2 supplier sections, none shared; largest share Levine–Morel, about 75 of about 141 locators, text and table of contents not read; no layer added, removed or reordered, so the contents were not compared again.

Research link: Layers 3–4 are the degree formulas and the fixed-point theorem that Haesemeyer–Weibel (2019, Chapter 8) use in their Theorem 10.12 and Proposition 10.14 to show that norm varieties are `ν_{n−1}`-varieties, in the proof of the norm residue theorem of Rost and Voevodsky; this rests on the opening of their Chapter 8 and on the README.

Scope: mainstream mathematics — headline targets in Levine–Morel (Springer Monographs in Mathematics, 2007), Haesemeyer–Weibel (Annals of Mathematics Studies 200, Princeton, 2019), Levine–Pandharipande (Invent. Math. 176, 2009), Merkurjev (Contemp. Math. 300, 2002), tom Dieck (Topology 9, 1970), as verified earlier; the diff adds only Miller's lecture notes, a locator for a repair.

## Not verifiable

- Levine–Morel, *Algebraic Cobordism* (Springer, 2007): paywalled, no legal copy found; its locators, including those of the sample's 0.1, 0.2, 1.2, 2.1–2.5 and 3.1–3.3, stay unchecked (none is in a changed passage).
- tom Dieck's two papers (Topology 9, 1970), Floyd (Topology 10, 1971), Quillen 1971, Milnor–Stasheff, Ravenel, Landweber 1970: not read; none is in a changed passage.

## Source issues

- none

## For the human reviewers

- Not tested: Levine–Morel, *Algebraic Cobordism* (about 75 of about 141 locators, the largest share) could not be read legally; wording and arrangement were not checked against its text or its table of contents.
