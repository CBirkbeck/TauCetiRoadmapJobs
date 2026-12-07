# Review of DivisibilityOfThetaDerivatives (pull request #3533 at a182f34)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 121 changed lines since `c5393aa`. The folder is the same text the previous review read; every changed passage was recomputed again (the numbers at a prime of 2.1, `Fr_p` as the arithmetic Frobenius in 1.2 (f), the frame-operator readings of 2.5 and 4.1, the invariant derivation of 6.1), the library declarations it names were opened at the pins, and the sibling sections it cites were resolved at this head, where twelve sibling files have moved. Nothing is wrong and the record is kept, so the folder is accepted, with one small correction (the description still places 1.2 (f) in a comparison layer) and one format note, neither blocking. For the humans, as before: four published sources could not be read, and the main reference is an unrefereed Lean repository.

## C01 — The description lists 1.2 (f) as a derivation stated in a comparison layer, but it stands in Layer 1

A reader of the description would look for the new statement in Layer 6 and take it to depend on a comparison layer, when it is a proof-layer statement resting on Mathlib alone. The description says that "a derivation that needs an identification made only in a layer "Comparison with the standard theory" is stated there", and its list ends with "DivisibilityOfThetaDerivatives 1.2 (f)". At this head 1.2 (f) is in 1.2 (README line 188), a section of Layer 1, and the *Needs:* line of 1.2 (line 192) names only 1.1, OneSidedPrimeSumBoundsAndAdmissibleData §2.2 and Mathlib `IsArithFrobAt`. The derivation this roadmap does write out in its comparison layer is the new step in the method of 6.1 (a) (line 1635).

The description is unchanged in this respect since the previous review. Two changes would make it accurate: replace the entry by "DivisibilityOfThetaDerivatives 6.1 (a)", and add a sentence such as "DivisibilityOfThetaDerivatives 1.2 (f) identifies `Fr_p` with the arithmetic Frobenius element (Mathlib `IsArithFrobAt`) in the section that introduces it; 2.5 and 4.1 read resolutions of the identity and tight frames through the Tau Ceti frame operator; 6.1 names the Tau Ceti formal-group declarations."

## N01 — The library declarations the change adds to *Needs:* lines are not listed under the supplier contracts

The change adds Mathlib `IsArithFrobAt` (1.2), Tau Ceti `TauCeti.frameOperator` (2.5, 4.1) and four Tau Ceti formal-group names (6.1). `## Exact supplier contracts` has the subsections "From OneSidedPrimeSumBoundsAndAdmissibleData" and "From other roadmaps" only; a `From Mathlib` and a `From Tau Ceti` subsection would collect the library interface in one place.

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981)". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and at which statement and page? No legal copy of Katz (1981) could be read, so the attribution is unchecked.

## Previous findings

- The previous review (of `8ccf5b3`) had no finding. Its small correction C01 (the description's list) is not repaired: the description still ends the list with "DivisibilityOfThetaDerivatives 1.2 (f)"; raised again as C01. Its format note N01 is not taken up (the folder is unchanged); kept as N01. Its question on Katz (1981) is asked again.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 numbers at a prime and the table row (changed) | `p` split; `p = 13` inert; `p = d` | split: `ρ = 1/(p−1)`, `γ = 0`; `13`: `q = 169`, `ρ = 1/168`, `γ = 1/12 − 1/168 = 13/168 = p/(p²−1)`; `d`: `ρ = γ = 1/(2d−2)` | agrees; roots of `πX + X^q` have `v = v(π)/(q−1)` | none |
| 2.1 `γ_p = v(π_p)·Σ_{e∈I_p} p^{−e}`; non-split primes `≥ 13` (reflowed) | inert; `p = d`; `d ≡ q₀/2 − 1 (mod q₀)`, `18480 ∣ q₀` | inert: `p^{−1}/(1 − p^{−2}) = p/(p²−1)`; `d`: `½·1/(p−1)`; `−d ≡ 1` mod `8, 3, 5, 7, 11`, so `2, …, 11` split | true | none |
| 1.2 paragraph (changed): `Φ × {±1} = Gal(E/ℚ)`, abelian | OneSided §2.2 at this head: `Φ ≅ Gal(E/K) ≅ (ℤ/q₁)^×` | `Gal(E/K)` of index `2`; `c` central of order `2`, nontrivial on `K`; product is direct | holds | none |
| 1.2 (f) (new): `Fr_p(y) ≡ y^p (mod w)`, unique | split `p`: `(u(p), 1)`; inert `p`: `(u(−p), −1)` | split: `ζ ↦ ζ^p`, `√−d` fixed, `(√−d)^p ≡ χ_K(p)√−d = √−d`; inert: `ζ ↦ conj(ζ^{−p}) = ζ^p`, `√−d ↦ −√−d`; `#(ℤ/p) = p` | agrees; unique since `p ∤ q₁d` is unramified (zero inertia) | none |
| 1.4 (c) (reworded): value `−1` at `w = w̄` is a consequence | IdelicReciprocity §7.2 (b) at this head (file changed since the last head, §7.2 not) | (b): `υ(ι_w(ϖ)) = −1` for every uniformiser at finite `w = w̄`, every splitting character | consequence, as stated | none |
| 2.1 (changed): `σ_W = σ` only when `s₂ = 0` | `σ = σ_W·exp(−s₂z²/2)` | factor is `1` identically iff `s₂ = 0`; log-derivative differs by `−s₂` | true | none |
| 2.5 (changed): resolution ⇔ frame operator is the identity | Tau Ceti `frameOperator_apply`: `Σ ⟪v_i, x⟫ v_i`; `u = (i)` in `ℂ¹`, `m = 1` | `u†z = Σ conj(τ(u_c)) z = ⟪u, z⟫`; `conj(i)·z·i = z` | agrees | none |
| 4.1 tight frames (changed): frame operator `= M·id` | general; one place, `w = 1`, `m = M` | `S(z)_σ = Σ_τ (Σ_i m_iσ(w_i)conj τ(w_i)) z_τ = M z_σ`; toy: `M·z` | equivalent to the defining sum | none |
| 4.4 "Relation to the library" (changed) | ThetaKernels §3.45, §4.4a on main; WeilRepresentations §3.4, §4.1 at this head | all four headings present; §3.4 is the Banach space of data with `v ⊗ f` | sentence true | none |
| 4.7 (changed): the proof does not use the Artin map | *Needs:* line of 4.7; ThetaFunctions §5.3, §6.5 at this head | cites §5.3 "without the reciprocity law"; §6.5 only in the remark | consistent | none |
| 5.5 *Needs:* (rearranged) | OneSided §3.2, §3.3, §4.1 at this head | same items as at `c5393aa`; three headings present | resolves | none |
| 6.1 method (a) (new step): `y′(z₁) = (∂F_y/∂Y₀)(0, y(z₁))` | differentiate `y(z₀+z₁) = F_y(y(z₀), y(z₁))` in `z₀` at `0`; `F = X + Y + XY` | `y′(0) = 1`; multiplicative: `y = e^z − 1`, `y′ = 1 + y = ∂₀F(0, y)` | agrees | none |
| 6.1 (a) Tau Ceti names (new) | `FormalGroup.invariantDerivation`, `derivative_subst_exp`, `constantCoeff_iterate_invariantDerivation` at the pin | `F_X(0,T)·d/dT`; `(g∘exp)′ = (Dg)∘exp` under `[Algebra ℚ R]`; `const(Dⁿg) = n!·coeffₙ(g∘exp)` | match; `ℂ_p` is a `ℚ`-algebra | none |
| 6.1 (b) Legendre's bound as used (context) | `n = 0, 1, p, p² − 1` | `v(n!) = (n − s_p(n))/(p−1)`, `s_p(n) ≤ (p−1)(⌊log_p n⌋ + 1)`; `n = 0`: `0 ≥ −1` | true | none |
| 6.1 (c) Tau Ceti `WeierstrassCurve.formalGroup` (new) | the declaration at the pin; ThetaFunctions §6.4 at this head | a `FormalGroup R` from the chord addition series; §6.4 cites the same declaration | "as in that section" holds | none |
| Headlines 3.3, 4.10, 4.11, 5.6 (untouched) | `Suggested.lean`, unchanged since `c5393aa` | no declaration; docstring names what each lacks | unchanged | none |

- Folder since `c5393aa`: 121 changed lines (72 insertions, 49 deletions), all in the README; identical to the folder at `8ccf5b3`. Record: all headings identical to the merge base; the 100 lettered statements of the base are all present; 1.2 (f) is added.
- Library declarations opened at the pins (9): Tau Ceti `TauCeti.frameOperator`, `frameOperator_apply` (`Analysis/InnerProductSpace/Frame.lean`); `FormalGroup.invariantDerivation`, `FormalGroup.exp` (`RingTheory/FormalGroup/Logarithm/Basic.lean`); `FormalGroup.derivative_subst_exp`, `FormalGroup.constantCoeff_iterate_invariantDerivation` (`RingTheory/FormalGroup/Exponential/Basic.lean`); `WeierstrassCurve.formalGroup` (`AlgebraicGeometry/EllipticCurve/FormalGroup/Basic.lean`); Mathlib `FormalGroup` (`RingTheory/FormalGroup/Basic.lean`), `IsArithFrobAt` (`RingTheory/Frobenius.lean`).
- Source locators checked: [ShortProof] at `72fead1`, `New.Parameters.map_galOfPlaceInt_eq_pow_iff_eq_frobElem_pow` in `New/Derivatives/Field/PrimeDecomposition` (the one name the change adds).
- Cross-roadmap citations resolved (16 sections): at this head ThetaFunctionsAndUnitsOfCMLattices §§3.2, 4.3, 5.3, 6.2, 6.4, 6.5; WeilRepresentationsOnBanachSpacesOfData §§3.4, 4.1; IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 (b); OneSidedPrimeSumBoundsAndAdmissibleData §§2.2, 3.2, 3.3, 4.1; on main ThetaKernelsForUnitaryDualPairs §§3.45, 4.4a and TaylorBoundsAndDepthsOnHeightTwoFormalGroups §4.1 (Legendre's bound).
- Seeded sample: of the fifteen targets, 2.1, 4.1, 4.7, 5.5 and 6.1 contain changed text, checked above; 4.3 uses the tight frames of 4.1, whose definition only gains an equivalent reading; 1.1, 1.7, 2.2, 2.3, 3.2, 4.2, 4.10, 4.11 and 5.6 are untouched and unaffected.
- Dependency check: `depcheck: 51 roadmaps, 245 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all pass. Elaboration of `Suggested.lean` with `lake env lean`: no message. It has the single import `Mathlib` and no declaration, so there is no signature to compare and nothing for the one-tactic probe.
- Changes outside the folder: none outside `TauCetiRoadmap/ShortGRH/`; the other changed files are in the 24 sibling folders and the family index, which the pull request owns.

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns `Ê_C`, `Ê^y_C` and the comparison with the Weierstrass model, §6.4, cited by 6.1), WeilRepresentationsOnBanachSpacesOfData (owns the Banach space of data and the integrated action, §3.4, §4.1, cited by 4.1 and 4.4), the family index ShortGRH (owns nothing). The objects the change newly names have one owner each and are cited, not restated: the frame operator and the invariant derivation of a formal group (Tau Ceti), the arithmetic Frobenius (Mathlib).

Source independence: changed passages only. 12 passages compared (the table row, the Layer 1 overview, the 1.2 paragraph and (f), 1.4 (c), two passages of 2.1, 2.5, 4.1, 4.4, 4.7, the method and statement (a) of 6.1) with 2 texts, the [ShortProof] file of 1.2 and the Tau Ceti files of the cited declarations: none shared beyond formulas the mathematics forces. Largest share of locators: [ShortProof]. No layer was added, removed or reordered, so the arrangement was not compared. Neukirch (1999) and Katz (1981) could not be read.

Research link: the change states the route's objects through standard notions: the Frobenius element of the abelian extension `E/ℚ`, tight frames as frame operators, and the invariant derivation and exponential of the formal group of a CM elliptic curve, whose divisibility the README attributes to Katz (1981). Rests on the README (overview, 1.2, 6.1, References).

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy; the attribution in the *Origin:* line of 6.1 is unchecked.
- Neukirch (1999), Chapter I §9, cited by the unchanged *Origin:* line of 1.2: a commercial book with no legal copy.
- Shimura (1971), Theorem 5.4, and Chowla and Selberg (1967): not readable legally; the 4.7 passage citing Shimura changed only in a sentence that does not depend on the theorem.

## Source issues

- none

## For the human reviewers

- Not tested: the published texts cited near the changed passages (Katz 1981; Neukirch 1999; Shimura 1971, Theorem 5.4; Chowla–Selberg 1967) could not be read legally, so their wording and locators were not compared with the text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The change adds no such target.
