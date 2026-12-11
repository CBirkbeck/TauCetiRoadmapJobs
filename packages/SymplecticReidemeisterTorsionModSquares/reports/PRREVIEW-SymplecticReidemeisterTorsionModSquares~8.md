# Review of SymplecticReidemeisterTorsionModSquares (pull request #5313 at 75279ac)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `8671a3a`. The folder is as the previous review read it; what moved is the supplier section it cites, KTheoryFiniteLocalFields §1.11, now stated for every prime ℓ invertible in the ring with the sign of the Hom-complex differential fixed. §8.2's Needs line, Layer 8's Dependencies and the §1.11 paragraph of the supplier contracts were read against that section: they use its case ℓ = 2, A = ℝ, i = 2, k = 3, which it covers, and the sign computation and the new ℓ = 3 Check were recomputed and agree. There is no finding. There are two small corrections and one format note, none blocking: one on the supplier gaps inherited from main, two on untouched text. Nothing is left for a human to decide.

## C01 — Thirteen supplier requests inherited from main are still declared as gaps, and the real-chern-bockstein request asks in part for what §1.11 now supplies

While the tokens stand, the sections that need them read as if their inputs were supplied. The thirteen are `gap:smooth-cell-comparison`, `gap:poincare-boundary-cone`, `gap:marked-surface-twists`, `gap:normal-torsor-gluing`, `gap:witt-sylow-lift`, `gap:real-chern-bockstein`, `gap:unstable-sl2-chern-lift`, `gap:dyadic-number-field-chern-rank`, `gap:dyadic-number-field-chern-reduction`, `gap:arithmetic-scheme-frobenius-detection`, `gap:arithmetic-scheme-nonsplit-weight`, `gap:arithmetic-scheme-residue-order-count` and `gap:symplectic-universal-cover-kernel`, with their contracts under Exact supplier contracts. The description of the pull request says why four of them are not closed here. One contract is partly out of date: the real-chern-bockstein request (line 1230) asks KTheoryFiniteLocalFields to "Provide the real c₂₂ and c₃₁ components", and §1.11 defines both, as slant components of the mod-two c₂(ρ), for every commutative ring with 2 invertible, every discrete group and every representation. What remains of the request is the identification of c₂₂ with the pullback of the metaplectic double-cover class.

The repair is the same for each: state it in the named supplier as a new section at the end of the layer its contract names and cite it, or state it in this roadmap if it is special to it. For real-chern-bockstein the contract would shrink to the metaplectic identification, the two components being cited from KTheoryFiniteLocalFields §1.11.

## C02 — Untouched text: README, throughout. Source locators end with line numbers that no published or arXiv copy carries

A reader holding AV-v1, JRV or Thom cannot use "line 233" (§8.2, line 1116), "line 230" (§8.1, line 1102), or the like on about 69 lines of the README. The arXiv text of AV-v1 has no line numbering: (1.10) stands on printed page 6, and 233 is its line in a text extraction. The theorem, equation, section and page already stand beside each number, so the repair is to delete ", line N" and ", lines N, M" from each locator and keep the rest.

## N01 — Untouched text: three wordings

"the corrected brutal-truncation exact sequence" (§1.5, line 269) does not say what was corrected; "the orthogonal circle regression family" (§3.5, line 578) uses a process word for the family of §3.4; the heading "The circle formula in odd characteristic" (§4.4, line 690) is narrower than its statement, which covers characteristic zero as well.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §8.2 c₃₁ = 0 on H₃(G;𝔽₂), via §1.11 at ℓ = 2 | {±I} ⊂ SL₂(ℝ), ρ = χ ⊕ χ, Whitney | c = (1+x²+xt)²: c₃₁ = 0, c₂₂ = x²; β_et(0) = 0, ⟨Sq¹x², z⟩ = 0 | agrees | none |
| §8.2 negative control | G = (ℤ/2)² diagonal in GL₂(ℝ) | c₃₁ = w₁w₂ = a²b+ab² ≠ 0 on z dual to a²b | Sp is needed (AV-v1 p. 6) | none |
| §1.11 at ℓ = 2, nonzero values | same G, ρ = χ_a ⊕ χ_b, z dual to a²b | LHS β_et(t) = t²; RHS ⟨ab, β_G z⟩t² = ⟨a²b+ab², z⟩t² = t² | agrees | none |
| §1.11 sign, general ℓ | cocycle x̃ of degree n = 2i, D f = d∘f − (−1)ⁿ f∘∂ | component on C_k: d x̃_k(z̃) = (+1)·x̃_(k−1)(∂z̃) = ℓ·x̃_(k−1)(w̃) | sign + as stated; other convention gives − | none |
| §1.11 Check at ℓ = 3 | A = 𝔽₇, G = ℤ/3, χ(g) = ω, η³ = ω (η ∈ 𝔽₃₄₃, 7 has order 3 mod 9) | C₂ part [gᵃ\|gᵇ] ↦ ω^carry, z = Σ_b [g\|gᵇ] gives u = ω; β_et(u): Frob ↦ v⁶ = u² = ω²; RHS on [g]: Frob ↦ η⁶ = ω² | equal, nonzero | none |
| §1.11 coefficient sequence, general ℓ | multiplication by ℓ on ℤ/ℓ² ⊗ μ_(ℓ²)^⊗i | ℓ·(ζ^⊗i) = inclusion(reduction), kernel and image of order ℓ | exact | none |
| Contract paragraph, "A with 2 invertible … mod-two class" | §1.11's hypotheses at ℓ = 2 | prime 2 invertible in A, m ∈ {2,4}, k ≥ 1, i ≥ 1 | the stated case is an instance of §1.11 | none |
| Contract: μ₄^⊗2 constant over ℝ | conjugation on ζ⊗ζ | ζ⁻¹⊗ζ⁻¹ = (−1)²(ζ⊗ζ) | true | none |
| Real Bockstein (§8.2 Check) | H*(C₂;𝔽₂) = 𝔽₂[t] | Sq¹t = t² ≠ 0, 𝔽₂ → 𝔽₂ bijective | true | none |
| §8.1 (sample), AV-v1 §1.3.3 p. 6 | text after (1.10) | c₂₂ from the topological double cover, lifts to the ℤ-cover, Bockstein zero; AV-v1 lines 244–246 | matches | none |
| §8.2 locator, AV-v1 (1.10) p. 6 | running head "6"; square c31, c22, β | "c31 is identically zero", Sp not GL; AV-v1 lines 233–248 | matches | none |
| real-chern-bockstein contract | line 1230 against §1.11 | asks for c₂₂ and c₃₁; §1.11 defines both | half supplied | C01 |
| §8.2 locator form | arXiv v1 p. 6 | no printed line numbers | not resolvable by a reader | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §8.2 | KTheoryFiniteLocalFields §1.8 | yes, on main and at this head | yes: equivariant cᵢ(ρ) with μ_m^⊗i coefficients, m invertible, so m = 2, 4 over ℝ | kept |
| §8.2 | KTheoryFiniteLocalFields §1.11 | yes, at this head, for every prime ℓ invertible in A | yes: ℓ = 2, A = ℝ, i = 2, k = 3, standard representation of discrete Sp₂ᵣ(ℝ) | replaces the gap |
| Layer 8 Dependencies | KTheoryFiniteLocalFields §§1.8, 1.11 | yes | yes, as above | |
| Layer 8 Dependencies | RepresentationTheory/LieGroups Layer 5 | yes, on main | universal covering groups; the symplectic kernel is the inherited contract | unchanged |
| Layer 8 Dependencies | MetaplecticAutomorphicForms §2.4b | yes, on main | the real metaplectic double cover | unchanged |
| KTheoryFiniteLocalFields §1.11 | SchemeKTheoryOperations §7.3a T2, T7 | yes, on main | T2 universal classes; T7 morphisms of theories, used for μ_(ℓ²)^⊗• → μ_ℓ^⊗• | |
| KTheoryFiniteLocalFields §1.11 | Mathlib `groupHomology.inhomogeneousChains` | yes, at the pin | inhomogeneous chains of a representation | |

- Source locators read at the text: 2 (§8.1 of the seeded sample and §8.2, both AV-v1 §1.3.3, p. 6). The other 14 sampled targets lie in passages the change neither touches nor affects. The README flags no locator as unverified.
- Library declarations opened at the pins: `groupHomology.inhomogeneousChains` (Mathlib/RepresentationTheory/Homological/GroupHomology/Basic.lean), `Matrix.symplecticGroup` (Mathlib/LinearAlgebra/SymplecticGroup.lean).
- Cross-roadmap citations resolved: 6, all found (table above).
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: the worker's run passed every check; the list of other changes outside the pull request's own folders is empty.
- Elaboration: one warning, `40:8: declaration uses 'sorry'`. Suggested.lean is unchanged since the merge base; its one declaration keeps its binders (elaborated signature compared), and the docstring's line on real vanishing is still true at the pins.
- Record: 0 headings removed, 9 layers kept under their titles, 0 Lean declarations changed. The description's sentences about this folder (§1.11 for every invertible prime, used at ℓ = 2 over ℝ; real-chern-bockstein and three K3BlochGroups requests not closed) agree with the head.
- Earlier remarks: the previous review had no finding; its C01, C02 and N01 are not repaired and are carried above under the same numbers.

Downstream use: §8.2, real full mod-two vanishing, 5 clauses: discrete Sp₂ᵣ(ℝ), r ≥ 1 → Mathlib `Matrix.symplecticGroup`; H₃(G;𝔽₂) and β_G → Mathlib group homology and KTheoryFiniteLocalFields §1.11; c₃₁ and c₂₂ → KTheoryFiniteLocalFields §1.8 (class) and §1.11 (slant); Bockstein identity → KTheoryFiniteLocalFields §1.11 at ℓ = 2; vanishing Bockstein of c₂₂ → §8.1, resting on the inherited contracts of C01.

Overlap check: the three closest-roadmap lists are empty; read KTheoryFiniteLocalFields (§§1.8, 1.11, downstream consumers) and SchemeKTheoryOperations (§7.3a T2, T7). The slant–Bockstein compatibility has one owner, KTheoryFiniteLocalFields §1.11; this roadmap owns only the real application, §8.2. Two tree-wide open pull requests also change this roadmap; both merge cleanly with this one.

Source independence: changed passages only: 3 passages (the §1.11 paragraph of the supplier contracts, §8.2's Needs line, Layer 8's Dependencies) compared with AV-v1 at §1.3.3, (1.10), p. 6; none shares wording beyond notation (c₃₁, c₂₂, β). Largest share AV-v1, 67 of 71 locators. Arrangement not compared: the change adds, removes or reorders no layer.

Research link: §8.2 is the vanishing of the real degree-three Chern component by which Abdurrahman–Venkatesh (2023, arXiv v1 §1.3.3) read the positivity of central values of symplectic L-functions algebraically; the roadmap formalizes the topological side of that paper. Rests on the README and on AV-v1 p. 6.

## Not verifiable

- The source's own references for the Bockstein compatibility (its [53, IV.3.1] and [63, Prop. 2.8]) were not read; §1.11 proves the identity by its own cochain argument, which was checked instead.
- The instances over ℝ use H*_et of Spec ℝ with trivial G-action as H*(G × Gal(ℂ/ℝ); 𝔽₂), as §1.11's own Check does; the supplier of that identification was not traced.

## Source issues

- none

## For the human reviewers

- none
