# Review of DivisibilityOfThetaDerivatives (pull request #3298 at 7660caf)
Folder: `TauCetiRoadmap/ShortGRH/DivisibilityOfThetaDerivatives/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 270 changed lines since `30bd232`. I checked that this head repairs the one finding, the two small corrections and the format note of the previous review, and reviewed the passages that the repair wrote: 6.1 (a) and (c) with their method and *Needs:* lines, the new paragraph *In standard terms* of 5.5, the ownership bullets, the References and the display of `D_p(κ)` in 3.1. All four remarks are repaired and the new text is correct against ThetaFunctionsAndUnitsOfCMLattices §§6.2, 6.4 at this head and against the formal proof's definition of the least valuations. Accepted: no finding, no small correction and no format note. One question to the author stays open (the locator in Katz 1981), and the human reviewers have the same two points as before: three published texts could not be read, and the status of [ShortProof].

## Questions for the author

- The *Origin:* line of 6.1 calls the divisibility of invariant derivatives on a formal group "the subject of Katz (1981)". At an inert prime, is the rate `γ_p = p/(p² − 1)` the height-two case of a rate stated in that paper, and if so at which statement and page? No legal copy of Katz (1981) could be found, so the attribution is unchecked.

## Verified sound

Earlier remarks, against this head:

- R01 (the group law of `y` had two owners): repaired. 6.1 (a) now reads "Let `F_y ∈ 𝒪[[Y₀, Y₁]]` be the formal group law `Ê^y_C` of ThetaFunctionsAndUnitsOfCMLattices §6.4 read through `ι_p`"; the bullet under "Owned here" claims only the exponential, `dz`, `d/dz` and the rate; "Not owned here" gives the ring `𝒪[[y]]`, "its group law and its formal parameter" to that roadmap's Layer 6. The supplier's §6.4 at this head defines `Ê^y_C := 𝔶_C(Ê_C(𝔶_C^{−1}(Z₀), 𝔶_C^{−1}(Z₁)))` over `ℤ[a₁]` and its (b) states the law for `y` and the integrality at `ι`.
- C01 (References): repaired. Katz now lists "5.2, 6.1"; the Shimura entry distinguishes the section from its paragraph *In standard terms*.
- C02 (5.5 without a paragraph): repaired. 5.5 has the paragraph, and the Layer 6 introduction lists 5.5 among the sections that have one.
- N01 (the letter `g` in 6.1): repaired. 6.1 writes `h` throughout; no `g` remains in the section.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 6.1 (a), as restated | supplier §6.4 definition and (b); `y = z + O(z²)` | `Ê^y_C` is a conjugate of `Ê_C` by `𝔶_C = ξ + ξ⁵ + …`, so a group law over `ℤ[a₁]`; uniqueness and commutativity by the compositional inverse of `y` | holds; one owner | none |
| 6.1 (b), unchanged apart from `h` | `p = 7` inert, `n = 7`; `n = 0, 1` | `γ = 7/48`, `ρ = 1/48`; `v(7!c₇) ≥ 1 − 7/48 = 0.854`; stated lower `max(0, 1.02 − 2) = 0`, upper `1.02`; `n = 0, 1`: lower `0` | holds | none |
| 6.1 (c), as restated | supplier §6.2 (c), §6.4 (a), (b), (d) | `ξ(φ_C(z)) = x/(y + a₁x) = z + O(z²)`; `dx/(2y + a₁x) ↦ dz`; `𝒪[[ξ̂]] = 𝒪[[y]]`; height one split, two otherwise | each clause found where cited | none |
| 5.5 *In standard terms*: the Gaussian | one form `μ = z`, `c = 1`; forms `z₁ ± z₂`, `c = (1, 1)` | `θ(z) = σ_{W,t}(z)e^{−s₂z²/2}`; exponent `−(s₂/2)(2z₁² + 2z₂²) = −(s₂/2)Σc_iμ_i(z)²` | holds | none |
| 5.5 *In standard terms*: reading of the bound | definition of `val_n` in 5.1 and in the formal proof | `val₁₂(l) ≤ r` is `Σ_c v(coeff_{α_c}(H_cΘ)) ≤ r`, `Σα_c = l`, i.e. `p^{−r} ≤ ∏‖coeff‖`; with `r = S_p + 2Σv(B_τ) − Σv(l_τ!)` | paragraph says exactly this | none |
| 5.5 statement (sample; untouched) | [ShortProof] `Sharpness/Cases` | `IsNearWeights`: `κ(τ) ≤ l_τ ≤ κ(τ) + x^{42}` (line 300); `leastValLE_twelve` at line 672, for every prime | locator and hypotheses agree | none |
| 3.1 display of `D_p(κ)` | old and new text; empty diagram | formula identical term by term, only set as a block; `κ = ∅`: `D_p = 0 = γ_p·0 − 0` | unchanged mathematics | none |
| 5.2, 4.10 (cited by the changed text) | 5.5's paragraph against 4.10's | same identity `θ = σ_{W,t}·Gaussian` with `m_i` for `c_i`; `γ_p` of 5.2 (c) is the rate used at `p ≤ k` not split | consistent | none |
| Headlines (1)–(3) | statements against the base | unchanged; not statable at the pins, as the docstring of `Suggested.lean` says | consistent | none |

- Source locators checked against the text: 2 ([ShortProof] `New/Derivatives/Sharpness/Cases` and `LeastValuation`, for 5.5 and 5.1); no published source could be read.
- Cross-roadmap citations resolved in the changed passages: ThetaFunctionsAndUnitsOfCMLattices §6.2 (a), (c) and §6.4 with (a), (b), (d), all at this head; the 22 sections resolved in the previous round are untouched.
- Library declarations opened: none needed; the change adds no Lean name and `Suggested.lean` is unchanged.
- Record: the five layers of the README at `30bd232` keep their ids and titles, no item is removed, Layer 6 is new.
- Suppliers: the change adds none; every roadmap the new text names was already cited at the merge base and is on main.
- Dependency check: `depcheck: 43 roadmaps, 362 edges, 0 problem(s)`; no upward or cyclic line.
- Automatic checks: all pass. Elaboration of `Suggested.lean`: no messages (it states nothing and names the three headlines as not statable).
- Changes outside the roadmap folders of this pull request: none. The description's sentence on the paragraphs *In standard terms* now agrees with the head.

Overlap check: read ThetaFunctionsAndUnitsOfCMLattices (owns the formal group law of `y`, the ring `𝒪[[y]]` and the comparisons of `σ`, `θ`, complex multiplication and Chowla–Selberg; all cited here, none restated), WeilRepresentationsOnBanachSpacesOfData (owns the comparison with the Schrödinger model and the theta distribution; cited), DeterminantsOfThetaLiftChains (nothing shared), RiemannHypothesisForDirichletLFunctions, open revision (its TaylorBoundsAndDepthsOnHeightTwoFormalGroups owns Legendre's bound, cited; nothing else shared).

Source independence: changed passages only; 6 passages written since the previous review (6.1 (a), 6.1 (c), the method of 6.1, 5.5's paragraph, two ownership bullets) compared with ThetaFunctionsAndUnitsOfCMLattices §§6.2, 6.4 (project text) and [ShortProof] `Sharpness/Cases`; no source wording found. Katz 1981, Chowla–Selberg 1967 and Shimura 1971 could not be read. Largest share of locators: [ShortProof]; no layer was added, removed or reordered since the previous comparison, which found the arrangement independent.

Research link: the change reads the route's objects on the classical theory of CM elliptic curves: Weierstrass's σ at a half-period, the formal group and the divisibility of its invariant derivatives (Katz 1981), Shimura's main theorem (1971), Chowla–Selberg (1967); the bounds sit beside Bannai–Kobayashi (2010). Rests on the README: overview, 5.2, 6.1, References.

## Not verifiable

- Katz (1981), *Divisibilities, congruences, and Cartier duality*: no legal copy found; the attribution in the *Origin:* line of 6.1 is unchecked.
- Chowla and Selberg (1967) and Shimura (1971), Theorem 5.4: not readable legally; the passages that cite them are unchanged since the previous review, which checked them against ThetaFunctionsAndUnitsOfCMLattices §§6.5, 6.6 and a computation for `d = 7`.

## Source issues

- none

## For the human reviewers

- Not tested: the three published texts that the changed passages cite (Katz 1981; Chowla–Selberg 1967; Shimura 1971, Theorem 5.4) could not be read legally, so their wording and locators were not compared with the new text.
- Scope: every target "particular to this proof" takes [ShortProof] as its reference (README, References). It is a public Lean repository described as a formalisation of GRH, not a refereed publication. The change adds no such target.
