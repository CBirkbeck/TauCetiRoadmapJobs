# Review of MotivicSteenrodOperations (pull request #7211 at 839970f)
**Verdict:** accepted

**Summary.** Accepted: no finding remains. This is an incremental re-review of the 29 lines changed since `fd86bec`; the new step of §6.6, which derives the faithful action of the classical Steenrod algebra on `H^*((Bℤ/ℓ)^{2d})` from Milnor's theorem on the dual, is correct and rests only on what BordismFormalGroups §2.2 states, and the supplier contract now says what that section supplies. There are no small corrections and no format notes; the two deferred points (the second definition of `ν_i`-varieties in NormVarietiesAndRostVarieties, and `core = true` in `metadata.toml`) stand on the board's record and nothing is left for a human to decide.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- R01 — not repaired: deferred (D01)
- R02 — repaired: "Faithfulness of the classical action… define `ξ_i` and `τ_i` in the dual of `A_ℓ` through the action on `H^*(Bℤ/ℓ, ℤ/ℓ)`… so `θ` pairs to zero with a basis of the dual in degree `d`"; the contract line names Milnor's theorem and the `ℓ = 2` freeness.
- C01 — repaired: the description's bullet now reads "the Milnor operations with their Margolis sequences, `νᵢ`-varieties and the motivic degree theorem (§4.5)".
- C02 — not repaired: deferred (D02)

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 6.6 faithfulness, odd `ℓ`: `θ(x_1⋯x_d y_{d+1}⋯y_{2d}) = 0 ⇒ θ = 0` | `d = 0`; `θ = β`, `d = 1`; `θ = P¹`, `d = 2(ℓ−1)` | `θ(1) = θ`; `β(x_1y_2) = y_1y_2`, `ω = τ_0`; `P¹` gives `x_1⋯x_d Σ_j y_j^ℓ ∏_{m≠j} y_m ≠ 0`, `ω = ξ_1` | holds | none |
| 6.6 faithfulness, count of factors | basis monomial `τ_{i_1}⋯τ_{i_a} ξ_{j_1}⋯ξ_{j_b}` of degree `d` | `a ≤ d` since `|τ_i| = 2ℓ^i − 1 ≥ 1`; `b ≤ d/4` since `|ξ_j| = 2(ℓ^j − 1) ≥ 4` for `ℓ ≥ 3`, `j ≥ 1`; `d` slots of each kind suffice | every basis monomial occurs as an `ω` | none |
| 6.6 faithfulness, Cartan step | iterated coproduct on `2d` factors | coefficient of a chosen product is `±⟨∏ generators, θ⟩` (product in the dual is dual to the coproduct; `x_j` contributes `ξ_0 = 1`); a choice is read off its monomial factor by factor, so the monomials are independent | holds | none |
| 6.6 faithfulness, `ℓ = 2` | `θ = Sq¹`, `d = 1`; supplier's wording | `Sq¹x_1 = x_1² ≠ 0`; BordismFormalGroups §2.2: action on the product of the degree-one classes of `(Bℤ/2)^n` "free through degree n" | holds, as cited | none |
| 6.6 degrees of the generators | `θ(x)`, `θ(y)` | `x ↦ y^{ℓ^i}`: degree `2ℓ^i − 1 = |τ_i|`; `y ↦ y^{ℓ^i}`: `2ℓ^i − 2 = |ξ_i|`; agree with §2.2's `|τ_i|`, `|ξ_i|` and its coproduct in Milnor's form | consistent | none |
| 6.6 remark `β(y_1⋯y_N) = 0` | `N = 1, 2` | `βy = ββx = 0`; derivation on even classes | holds | none |
| 6.6 comparison over `ℂ` | difference `θ` of the two realized operations, homogeneous of degree `d` | vanishes on `H^*((Bℤ/ℓ)^N)` for all `N`, in particular `N = 2d`; `θ = 0` by the step above | holds | none |

The rows for the statements the change does not touch stand as in the previous review, of `fd86bec`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.6 | BordismFormalGroups §2.2 | yes | yes | Milnor's theorem on the dual with `|ξ_i| = 2(p^i−1)`, `|τ_i| = 2p^i−1`; at `p = 2` the action on the product of degree-one classes of `(Bℤ/2)^n` free through degree `n`; Cartan formula |
| 6.6 | UnstableMotivicHomotopyTheory §5.3 | yes | yes | unchanged since the previous review |

- Source locators checked against the text: none new; the changed passage cites no source, only BordismFormalGroups §2.2, read on main (its statement of the operations, the admissible basis and Milnor's theorem). Of the seeded sample only §6.6 falls in the changed text.
- Cross-roadmap citations resolved: 2 (the table above); the contract line "From TauCetiRoadmap.BordismFormalGroups" was compared with §2.2 clause by clause.
- Dependency check: `depcheck: 53 roadmaps, 181 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`.
- Elaboration: `lake env lean` on `Suggested.lean` gives two `sorry` warnings (lines 64 and 68) and nothing else; the file is unchanged since `fd86bec`.
- Automatic checks: all passed at this head.
- Pull request text: the bullet for this roadmap agrees with the head; the change since `fd86bec` adds no section, target, supplier or declaration that it would have to state.
- Deferred points checked at this head: NormVarietiesAndRostVarieties §0.2 still defines `ν_i`-varieties and calls itself the one definition; `metadata.toml` still has only the topic line.
- Overlap check: read MotivicHomotopyAndCobordismDictionary, MotivesAndAlgebraicCycles, StableHomotopyKTheoryPartII, BordismFormalGroups; the classical Steenrod algebra, its admissible basis and Milnor's dual are shared with BordismFormalGroups, which owns them (§2.2) and is cited; the faithfulness step is derived here from them and is stated nowhere else. `ν_i`-varieties: D01.

Source independence: changed passages only: 2 passages compared (the faithfulness step and the contract line) with BordismFormalGroups §2.2, the only text they cite, none shared; largest share HW, about 145 of about 225 locators; no layer added, removed or reordered, so the contents comparison stands as in the previous review: independent.

Research link: Layers 4 and 6 are the Margolis exactness, the motivic degree theorem and the uniqueness of `βPⁿ` that Voevodsky (*On motivic cohomology with ℤ/ℓ-coefficients*, 2011) and Haesemeyer–Weibel (2019) use to prove the norm residue theorem; this rests on the README's overview and on HW §§6.7, 13.6–13.7 and 15.8, which I read.

Scope: mainstream mathematics — headline targets are stated in Voevodsky, Publ. Math. IHÉS 98 (2003), and Haesemeyer–Weibel, Annals of Mathematics Studies 200, Princeton University Press 2019; venues verified in the earlier round (Numdam; DOI 10.23943/princeton/9780691191041). No cited author is the pull request's author.

## Not verifiable

- Milnor 1958, Miller and Ravenel (Theorem 3.1.1), for the convention by which BordismFormalGroups §2.2 names `ξ_i` and `τ_i`: not opened. The new step needs only that monomials in the classes it defines through the action form a basis of the dual, which holds for Milnor's generators and for their conjugates alike.

## Source issues

- none

## For the human reviewers

- none
