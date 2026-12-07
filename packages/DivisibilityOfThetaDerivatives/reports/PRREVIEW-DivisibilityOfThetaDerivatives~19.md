# Review of DivisibilityOfThetaDerivatives (pull request #3533 at 803f4cc)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `a182f34`, and this round reads the pull request's title and description against the folder's change from `main`. The description now places the written-out derivation at 6.1 (a) and describes 1.2 (f), 2.5, 4.1 and 6.1 as the head has them, so the one small correction of the previous review is repaired; the statements it names were recomputed and the library declarations opened at the pins. There is no finding and no small correction; two format notes, neither blocking. For the humans, as before: four published sources could not be read, and the main reference is an unrefereed Lean repository.

## N01 — The library declarations named on *Needs:* lines are not listed under the supplier contracts

1.2 names Mathlib `IsArithFrobAt`, 2.5 and 4.1 name Tau Ceti `TauCeti.frameOperator`, and 6.1 names four Tau Ceti formal-group declarations. `## Exact supplier contracts` has the subsections "From OneSidedPrimeSumBoundsAndAdmissibleData" and "From other roadmaps" only; a `From Mathlib` and a `From Tau Ceti` subsection would collect the library interface in one place. (Carried from the previous review; the folder is unchanged.)

## N02 — The description and the README name the Frobenius predicate differently

The description writes "Mathlib `AlgHom.IsArithFrobAt`"; 1.2 (f) and its *Needs:* line (README lines 189 and 193) write `IsArithFrobAt`. Both exist in Mathlib's `RingTheory/Frobenius.lean`: the root-namespace `IsArithFrobAt` is the form for an element of a group acting on the ring, an abbreviation of `AlgHom.IsArithFrobAt` of the algebra map it induces, and it is the one that fits "an element of `Gal(E/ℚ)`". One name in both places would spare a reader the comparison.

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981)". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and at which statement and page? No legal copy of Katz (1981) could be read, so the attribution is unchecked.

## Previous findings

- The previous review (of `a182f34`) had no finding. Its small correction C01 — repaired: the description's list of comparison-layer derivations now ends "DivisibilityOfThetaDerivatives 6.1 (a)", and a paragraph states 1.2 (f), the frame-operator readings of 2.5 and 4.1 and the Tau Ceti names of 6.1.
- Its format note N01 is not taken up (the folder is unchanged); kept as N01. Its question on Katz (1981) is asked again.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 1.2 (f), as the description states it: `Fr_p` is the arithmetic Frobenius of `p` in `E/ℚ` | `p` split: `(u(p), 1)`; `p` inert: `(u(−p), −1)` | split: `ζ ↦ ζ^p`, `(√−d)^p ≡ (−d/p)√−d = √−d`, fixed; inert: `ζ ↦ conj(ζ^{−p}) = ζ^p`, `√−d ↦ −√−d ≡ (√−d)^p` | agrees with `y ↦ y^p (mod w)`; `#(ℤ/p) = p` in Mathlib's definition | none |
| 2.5: resolution of the identity ⇔ frame operator is the identity | `E` imaginary quadratic, `n = 1`: `u = 1`, `m = 1`; `u = 1 + i`, `m = 1` | Tau Ceti `frameOperator_apply`: `Σ ⟪v_i, x⟫ v_i`; `u = 1`: `z`; `u = 1 + i`: `conj(u)·z·u = 2z ≠ z` on both readings | the two readings agree, positive and negative instance | none |
| 4.1: tight frame of length `M` ⇔ frame operator `= M·id` | one place, `w = 1 + i`, `m = 1` | defining sum `σ(w)conj σ(w) = 2`; frame operator `2·id`; so `M = 2` on both | agrees | none |
| 6.1 (a): invariant derivation `(∂F_y/∂Y₀)(0, Y)·d/dY` is `d/dz`; `h^{(n)}(0) = n!·coeff_n(h)` | `F = X + Y`; `F = X + Y + XY`, `g = Y`, `n = 2` | additive: `D = d/dY`, `exp = z`; multiplicative: `D = (1 + Y)d/dY`, `D²Y = 1 + Y`, constant `1 = 2!·coeff₂(e^z − 1) = 2·½` | matches `constantCoeff_iterate_invariantDerivation` (under `[Algebra ℚ R]`; `ℂ_p` qualifies) | none |
| Description: "6.1 (a)" is a derivation in the comparison layer; 1.2 (f) stands "in the section that introduces it" | README headings and line numbers | 6.1 under "Layer 6: Comparison with the standard theory" (lines 1604, 1623); (f) at line 188 inside 1.2, Layer 1; *Needs:* of 1.2 names 1.1, OneSided §2.2, Mathlib only | description true | none |
| Description: no section, lettered statement or Lean declaration removed | folder diff against the merge base | 72 insertions, 49 deletions, README only; headings 0 removed, 0 added; `Suggested.lean` identical to the base | description true for this folder | none |

The rows of the previous review for the other statements stand as in the previous review, of `a182f34`.

- Folder since `a182f34`: 0 changed lines (`git diff --stat` empty). Against the merge base: 121 lines, README only, no heading and no layer removed, retitled or added; the supplier changes are the library declarations of N01, all stated in the description; no sibling roadmap is added or dropped as a supplier.
- Library declarations opened at the pins (7): Mathlib `AlgHom.IsArithFrobAt`, `IsArithFrobAt` (`RingTheory/Frobenius.lean`); Tau Ceti `TauCeti.frameOperator`, `frameOperator_apply` (`Analysis/InnerProductSpace/Frame.lean`); `FormalGroup.derivative_subst_exp`, `FormalGroup.constantCoeff_iterate_invariantDerivation` (`RingTheory/FormalGroup/Exponential/Basic.lean`); `WeierstrassCurve.formalGroup` (`AlgebraicGeometry/EllipticCurve/FormalGroup/Basic.lean`).
- Cross-roadmap citations resolved at this head (10 sections): ThetaFunctionsAndUnitsOfCMLattices §§3.2, 4.3, 6.2, 6.4; OneSidedPrimeSumBoundsAndAdmissibleData §§2.2, 3.2, 3.3, 4.1; WeilRepresentationsOnBanachSpacesOfData §§3.4, 4.1; IdelicReciprocityCountsAndCyclotomicClassGroups §7.2. Four of these files changed since `a182f34`; none of the changed passages is in a cited section except one sentence of WeilRepresentations §3.4, which narrows a remark and leaves the Banach space of data as cited.
- Source locators checked: none new (no changed passage); the seeded sample falls wholly in untouched text.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all pass. Elaboration of `Suggested.lean` with `lake env lean`: no message. It has the single import `Mathlib` and no declaration, so there is no signature to compare and nothing for the one-tactic probe.
- Changes outside the folder: none outside `TauCetiRoadmap/ShortGRH/`; the other changed files are in the 24 sibling folders and the family index, which the pull request owns.
- The description as quoted is cut after "Dependencies and the target list"; what follows the cut was not read.

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns `Ê_C`, `Ê^y_C` and the comparison with the Weierstrass model, §6.4, cited by 6.1), WeilRepresentationsOnBanachSpacesOfData (owns the Banach space of data and the integrated action, §3.4, §4.1, cited by 4.1 and 4.4), the family index ShortGRH (owns nothing); nothing shared. The frame operator and the invariant derivation of a formal group (Tau Ceti) and the arithmetic Frobenius (Mathlib) are cited, not restated. No open pull request other than this one changes the roadmap or drops an id it cites.

Source independence: changed passages only; the folder has no changed passage since `a182f34`, so 0 passages were compared this round and the previous comparison stands (12 passages with 2 texts, none shared). Largest share of locators: [ShortProof]. No layer was added, removed or reordered, so the arrangement was not compared. Neukirch (1999) and Katz (1981) could not be read.

Research link: the change states the route's objects through standard notions: the Frobenius element of the abelian extension `E/ℚ`, tight frames as frame operators, and the invariant derivation and exponential of the formal group of a CM elliptic curve, whose divisibility the README attributes to Katz (1981). Rests on the README (overview, 1.2, 6.1, References).

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy; the attribution in the *Origin:* line of 6.1 is unchecked.
- Neukirch (1999), Chapter I §9, cited by the *Origin:* line of 1.2: a commercial book with no legal copy.
- Shimura (1971), Theorem 5.4, and Chowla and Selberg (1967): not readable legally.

## Source issues

- none

## For the human reviewers

- Not tested: the published texts cited near the passages this revision changes (Katz 1981; Neukirch 1999; Shimura 1971, Theorem 5.4; Chowla–Selberg 1967) could not be read legally, so their wording and locators were not compared with the text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The revision adds no such target.
