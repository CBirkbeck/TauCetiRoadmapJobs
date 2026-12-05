# Review of DivisibilityOfThetaDerivatives (pull request #3533 at 8ccf5b3)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 121 changed lines since `c5393aa`. Every changed passage was recomputed or checked against the declarations it cites at the pinned Tau Ceti and Mathlib or the supplier sections at this head, and none is wrong: the identification `Φ × {±1} = Gal(E/ℚ)` and the new 1.2 (f), 1.4 (c), the numbers at a prime and `σ_W` in 2.1, the frame-operator readings of 2.5 and 4.1, 4.4, 4.7, 5.5 and the new derivation and library names of 6.1; the record is kept, with no layer, section or lettered statement removed. Accepted, with one small correction (the description puts 1.2 (f) among the derivations made in comparison layers) and one format note, neither blocking; for the humans, as before, three published sources could not be read and the main reference is an unrefereed Lean repository.

## C01 — The description lists 1.2 (f) as a derivation stated in a comparison layer, but it stands in Layer 1

A reader of the description would look for the new statement in Layer 6 and would take it to depend on a comparison layer, when it is a proof-layer statement resting on Mathlib alone. The description says that "a derivation that needs an identification made only in a layer "Comparison with the standard theory" is stated there", and it ends that list with "DivisibilityOfThetaDerivatives 1.2 (f)". At this head 1.2 (f) is in 1.2 (README line 188), a section of Layer 1. Its *Needs:* line (line 192) names only 1.1, OneSidedPrimeSumBoundsAndAdmissibleData §2.2 and Mathlib `IsArithFrobAt`, and nothing of Layer 6. The derivation this roadmap does write out in its comparison layer is the new step in the method of 6.1 (a) (line 1635), which identifies `d/dz` with the invariant derivation `(∂F_y/∂Y₀)(0, Y)·d/dY`.

Two repairs would make the list accurate. Replace the entry with "DivisibilityOfThetaDerivatives 6.1 (a)". Then describe the rest of this roadmap's change elsewhere, for instance: "DivisibilityOfThetaDerivatives 1.2 (f) identifies `Fr_p` with the arithmetic Frobenius element (Mathlib `IsArithFrobAt`) in the section that introduces it; 2.5 and 4.1 read resolutions of the identity and tight frames through the Tau Ceti frame operator; 6.1 names the Tau Ceti formal-group declarations."

## N01 — The library declarations the change adds to *Needs:* lines are not listed under the supplier contracts

The change adds Mathlib `IsArithFrobAt` (1.2), Tau Ceti `TauCeti.frameOperator` (2.5, 4.1) and the four Tau Ceti formal-group names (6.1). `## Exact supplier contracts` has no `From Mathlib` or `From Tau Ceti` subsection. Adding one would collect the library interface in one place.

## Questions for the author

- The *Origin:* line of 6.1 still calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981)". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and if so, at which statement and page? No legal copy of Katz (1981) was found, so the attribution is unchecked.

## Previous findings

- The previous review (of `11fa869`) had no finding, small correction or format note. Its one question, the locator in Katz (1981), is asked again above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 2.1 numbers at a prime, table row (changed): `π_p` uniformiser of `K_𝔭`, `q_p` residue cardinality, `ρ_p` valuation of roots of `π_pX + X^{q_p}` | `p` split (e.g. `2`, as `−d ≡ 1 mod 8`); `p = 13` inert; `p = d` | split: `q=p`, `ρ=1/(p−1)`, `γ=0`; `13`: `q=169`, `ρ=1/168`, `γ=13/168=p/(p²−1)`; `d`: `e=2`, `q=d`, `ρ=γ=1/(2d−2)` | agrees; `X^{q−1} = −π` gives `v = v(π)/(q−1)` | none |
| 1.2 paragraph and Layer 1 overview (changed): `Φ × {±1}` identified with `Gal(E/ℚ)`, which is abelian | `E = ℚ(√−d, ζ)`; toy `ℚ(√−7, ζ₃)` | `[Gal(E/ℚ) : Gal(E/K)] = 2`; `c` nontrivial on `K`, central, of order `2`; toy: `C₂ × C₂ = (ℤ/3)^× × ⟨c⟩` | isomorphism holds | none |
| 1.2 (f) (new): `Fr_p(y) ≡ y^p (mod w)`, unique, Mathlib `IsArithFrobAt` over `ℤ` | toy `ℚ(√−7, ζ₃)`: `p = 5` (inert), `p = 11` (split) | `5`: `Fr = (u(−5),−1) = c`; Frobenius sends `ζ ↦ ζ̄`, `√−7 ↦ −√−7`; `11`: `Fr = (u(2),1)`, `ζ ↦ ζ²`; exponent `#(ℤ/p) = p` | agrees; unique since `p ∤ q₁d` is unramified | none |
| 1.4 (c) (reworded): the value `−1` at `w = w̄` is a consequence | IdelicReciprocity §7.2 (b) at this head | (b) states `υ(ι_w(ϖ)) = −1` for every uniformiser at `w = w̄`, for every splitting character | consequence, as stated | none |
| 2.1 (changed): `σ_W` equals `σ` only when `s₂ = 0` | `σ = σ_W·exp(−s₂z²/2)`; `ℤ[i]`; `Ω₀𝒪_K` | `exp(−s₂z²/2) ≡ 1` iff `s₂ = 0`; `ℤ[i]`: `G₂(i) = π`, `s₂ = 0`; `Ω₀𝒪_K`: `s₂ ≠ 0` (Check of 2.1) | true | none |
| 2.5 (changed): a resolution means frame operator `= id` | Tau Ceti `frameOperator_apply`: `Σ ⟪v_i, x⟫ v_i`, conjugate-linear first slot; `u = (i)` in `ℂ¹` | `u†z = ⟪u, z⟫`; `conj(i)·z·i = z` | agrees | none |
| 4.1 tight frames (changed): frame operator of `(τ(w_i))_τ` is `M·id` | general; `f = 1`, `w = 1`, `m = M` | `S(z)_σ = Σ_τ (Σ_i m_iσ(w_i)conj τ(w_i)) z_τ = M z_σ`; toy `Σ m·1 = M` | equivalent to the defining sum | none |
| 4.4 "Relation to the library" (changed) | WeilRep §3.4, §4.1 (a) at this head | §3.4 defines `v ⊗ f := ∫ v(y)·ϱ(realVec(y))f dμ_∞`; §4.1 (a) gives `θ_V(v ⊗ f)` as an integral | sentence true | none |
| 4.7 (changed): its proof does not use the Artin map | *Needs:* line of 4.7 | cites ThetaFunctions §5.3 "without the reciprocity law", not §6.5 | consistent | none |
| 5.5 *Needs:* (rearranged) | OneSided §3.2, §3.3 (a), (b), §4.1 at this head | same four items as at `c5393aa`; headings unchanged by this pull request | resolves | none |
| 6.1 method (a) (new step): `y′ = (∂F_y/∂Y₀)(0, y)`, so `d/dz` is the invariant derivation | differentiate the law in `z₀` at `0`; `F = X + Y + XY` | `y′(z₁) = ∂₀F(0, y(z₁))·y′(0)`, with `y′(0) = 1`; multiplicative: `y = e^z − 1`, `y′ = 1 + y = ∂₀F(0, y)` | agrees | none |
| 6.1 (a) Tau Ceti names (new) | `FormalGroup.invariantDerivation`, `derivative_subst_exp`, `constantCoeff_iterate_invariantDerivation`, `exp` at the pin | derivation `F_X(0,T)·d/dT`; `(G∘exp)′ = (DG)∘exp`, `[Algebra ℚ R]`; `const(Dⁿg) = n!·coeffₙ(g∘exp)`; `exp` inverts `log` | match, over `ℂ_p` | none |
| 6.1 (c) Tau Ceti `WeierstrassCurve.formalGroup` (new) | the Tau Ceti file at the pin; ThetaFunctions §6.4 at this head | chord law at infinity, coordinate `z = −x/y` (Silverman IV.1); §6.4 cites it for `Ê_C` | "as in that section" holds | none |
| Headlines 3.3, 4.10, 4.11, 5.6 (untouched) | `Suggested.lean`, unchanged; docstring reasons at the pins | no declaration; the pins have no Weil representation of a unitary pair; `ZLattice.thetaSeries` exists, as the docstring says | unchanged | none |

- Folder since `c5393aa`: 121 changed lines (72 insertions, 49 deletions), all in the README. The record is kept: 6 layers with the same ids and titles, no heading removed, and 99 lettered statements at the base all present at the head; 1.2 (f) is added.
- Library declarations opened at the pins: Tau Ceti `TauCeti.frameOperator`, `frameOperator_apply` (`Analysis/InnerProductSpace/Frame.lean`); `FormalGroup.invariantDerivation`, `FormalGroup.log`, `FormalGroup.exp`, `FormalGroup.derivative_exp` (`RingTheory/FormalGroup/Logarithm/Basic.lean`); `FormalGroup.derivative_subst_exp`, `FormalGroup.constantCoeff_iterate_invariantDerivation` (`RingTheory/FormalGroup/Exponential/Basic.lean`); `WeierstrassCurve.formalGroup` (`AlgebraicGeometry/EllipticCurve/FormalGroup/Basic.lean`); Mathlib `FormalGroup` (`RingTheory/FormalGroup/Basic.lean`) and `IsArithFrobAt` (`RingTheory/Frobenius.lean`).
- [ShortProof] at `72fead1`: `New.Parameters.map_galOfPlaceInt_eq_pow_iff_eq_frobElem_pow`, added to 1.2, exists in `New/Derivatives/Field/PrimeDecomposition`. For `n = 1` it is the congruence characterisation of `Fr_p` that the method of 1.2 (f) cites.
- Cross-roadmap citations resolved at this head: ThetaFunctionsAndUnitsOfCMLattices §§3.2, 4.3 (f), 6.2 (c), 6.4 (a), (b), (d), and §6.4 citing `WeierstrassCurve.formalGroup` (this pull request adds only 6.4 (f) and 6.5 (d) there and renames no heading); WeilRepresentationsOnBanachSpacesOfData §3.4, §4.1; IdelicReciprocityCountsAndCyclotomicClassGroups §7.2 (b); OneSidedPrimeSumBoundsAndAdmissibleData §§2.2, 3.2, 3.3, 4.1; ThetaKernelsForUnitaryDualPairs §3.45, §4.4a on main.
- Seeded sample: of the fifteen targets, 2.1, 4.4, 5.5 and 6.1 contain changed text, checked above. 4.3, 4.3a and 4.5 use the tight frames of 4.1, whose definition is unchanged and only gains an equivalent reading. 1.5, 1.7, 2.2, 2.6, 3.1, 5.1, 5.2 and 5.4 are untouched and unaffected.
- Dependency check: `depcheck: 50 roadmaps, 238 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all pass in the worker's run. Elaboration of `Suggested.lean` with `lake env lean`: no messages. It is unchanged since `c5393aa` and has no declaration, so there is no signature to compare and nothing for the one-tactic probe.
- Changes outside the folder: none outside `TauCetiRoadmap/ShortGRH/`. The 34 other changed files lie in the 24 sibling folders and the family index, which the pull request owns.

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns `Ê_C`, `Ê^y_C` and the comparison with the Weierstrass model, §6.4, cited by 6.1), WeilRepresentationsOnBanachSpacesOfData (owns the model `𝒮(V)` and the integrated action, §3.4, §4.1, cited by 4.1 and 4.4), the family index ShortGRH (nothing owned), RiemannHypothesisForDirichletLFunctions and ThetaChainsOnDefiniteUnitaryGroups, open (nothing the change touches). The objects the change newly cites have one owner each: the frame operator and the invariant derivation of a formal group belong to Tau Ceti, the arithmetic Frobenius to Mathlib, and all three are cited, not restated.

Source independence: changed passages only. I compared 12 passages (the table row, the Layer 1 overview, the 1.2 paragraph and (f), 1.4 (c), the two changed passages of 2.1, 2.5, 4.1, 4.4, 4.7, and 6.1 method (a) and statement (a)) with 2 texts: the [ShortProof] file of 1.2 and the Tau Ceti files of the cited declarations. They share no wording beyond formulas the mathematics forces. Neukirch (1999), cited by the unchanged *Origin:* line of 1.2, could not be read. The largest share of locators is [ShortProof]. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the change states the route's objects through standard notions: the arithmetic Frobenius element of the abelian extension `E/ℚ`, Parseval and tight frames as frame operators, and the invariant derivation and exponential of the formal group of a CM elliptic curve, whose divisibility is the subject of Katz (1981). Rests on the README: overview, 1.2, 6.1, References.

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy found in the previous reviews; the attribution in the *Origin:* line of 6.1 is unchecked.
- Neukirch (1999), Chapter I §9, cited by the *Origin:* line of 1.2: a commercial book with no legal copy; the line is unchanged.
- Chowla and Selberg (1967) and Shimura (1971), Theorem 5.4: not readable legally; the 4.7 passage that cites Shimura changed only in its last sentence, which does not depend on the theorem.

Automatic checks set aside as false positives: the check for changes outside the folder, when run on this folder alone, counts the 34 changed files of the 24 sibling folders and the family index, all of which the pull request owns.

## Source issues

- none

## For the human reviewers

- Not tested: the published texts the roadmap cites near the changed passages (Katz 1981; Neukirch 1999; Chowla–Selberg 1967; Shimura 1971, Theorem 5.4) could not be read legally, so their wording and locators were not compared with the text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The change adds no such target.
