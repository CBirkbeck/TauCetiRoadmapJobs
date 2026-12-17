# Review of OperatorAlgebraDynamics (pull request #6798 at 1ceda9d)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 114 changed lines since `bca30b5`. The three new sections of D9, the rewritten `*Needs:*` line of D9.Core and the new References entry were read against Bravyi–Hastings–Michalakis (arXiv:1001.0344v1) and the pinned libraries; the sign convention, the filter and the 2×2 Check of D9.SpectralFlow were recomputed and hold. Two findings block: D9.LiebRobinson names its weighted norm and its commutator bound without stating either, and D9.SecondOrder states its one explicit estimate in a decay class the roadmap never defines. There are four small corrections and one format note; nothing is left for a human to decide.

## R01 (P2) — D9.LiebRobinson states neither its interaction norm nor its commutator bound

The section is what TopologicalQuantumOrderAndSpectralStability §§2.2 and 4.2 cite for locality, and what D9.SecondOrder and D9.SpectralFlow rest on, yet an implementer cannot tell what is to be proved: "construct the spatially weighted per-site interaction norm" gives no formula, and "prove Lieb–Robinson commutator bounds … with explicit support cardinality, distance, absolute time and velocity" (lines 3805–3812) gives no inequality, no dependence of the velocity, and no hypothesis beyond "exponentially decaying". The source has both in two lines: the per-site condition `sup_u ∑_(Z∋u) ‖Φ(Z)‖·|Z|·exp(μ·diam Z) < ∞` (equation (7.12), p. 37) and, under it, `‖[τ_t(O_A),O_B]‖ ≤ exp(−μ(dist(A,B)−v|t|))·|A|·‖O_A‖·‖O_B‖` with v depending only on μ and that norm (equation (7.13)); the same norm is what the quasi-locality clause of D9.SpectralFlow means by "spatial per-site bounds on H_s and H′_s".

The comparison "with D9's cardinality-based norm where both hypotheses hold" is likewise unstated, and no inequality holds in general. On `ℤ²` take Φ supported on full r×r boxes with `‖Φ(X)‖=exp(−2μr)`: the weighted norm is finite, while the term of `Mλ` with `|X|=r²` is at least `exp(λ(r²−1)−2μr)→∞`. Conversely, on ℤ take `Φ({x,x+n})` of norm `n⁻²`: `Mλ(Φ)=e^λ·2∑n⁻²<∞`, while the weighted sum is `2∑ 2·n⁻²·e^(μn)=∞`. Only for `ν=1` does `|X|−1≤diam X` give one direction.

The smallest repair: display the norm; state the bound as an inequality with its constant and the dependence of v, for disjoint supports (for `A=B={x}`, `t=0`, the commutator of `σ₁`, `σ₃` has norm 2 while `|A|‖O_A‖‖O_B‖=1`, so the disjointness the text already has is needed, or a prefactor); say which inequality between the two norms is meant and where (`ν=1`, or finite range). The source states (7.12)–(7.13) "for any finite dimensional system", so the statement could stand for a finite site set with a metric, the periodic cubic lattice being a case, which would match the countable L of D9.Core. The source only cites Hastings–Koma for (7.13); OpenTightBindingChain on `main` cites Nachtergaele–Sims (2006), Theorem 1, for the commutator form, a locator I did not open.

## R02 (P2) — D9.SecondOrder's estimate is stated in a decay class the roadmap does not define

"with S (K,μ,α)-decaying and O (J,μ,β)-decaying, α,β≥6, recover the (cJK²,μ/2,−1)-decaying remainder" (lines 3836–3838) is the section's only explicit statement, and `(J,μ,α)`-decaying is defined nowhere in this roadmap or its suppliers. In the source it is a property of a chosen decomposition into terms supported on r×r squares, `‖V_(r,A)‖·r^α·e^(μr)≤J` (Definition 4.2, p. 18), so the third entry −1 means growth by a factor r; a reader without the source cannot recover this, and the consumer's §2.1 cannot supply it, since a supplier section may not rest on its consumer. The same sentence group asks to "include r at the largest lattice scale" with r not introduced, and to extend "to fixed dimensions with the stated stronger polynomial summability bounds", which are stated nowhere. The source's hypothesis that the strength is small (`K≤c₁` in Lemma 6.2) appears only as "weak local strength" in D9.LiebRobinson.

With the definition supplied, the statement agrees with the source (Lemma 6.1, p. 30: α,β≥6 give `(cJK²,μ/2,−1)`). The smallest repair: define local decompositions indexed by squares (cubes) and the `(J,μ,α)` bound in D9.SecondOrder or D9.LiebRobinson, state the smallness hypothesis on K, and either give the exponents required in dimension D or drop the clause about them.

## C01 — The gap hypothesis of D9.SpectralFlow is used but never introduced

The section says "transform F̂(ω)=−1/ω outside the given gap" and "a smoothly separated spectral-band projector", but no gap is given: the hypothesis under which `P′=[A_s,P]` holds is that, for every s, each eigenvalue of H_s lies in the band `I(s)` (continuous endpoints) or at distance at least γ>0 from it, with `F̂(ω)=−1/ω` for `|ω|≥γ` (the source's Lemma 7.1, p. 35, with γ=½). One sentence stating it, with the support of χ inside `(−γ,γ)`, would fix the quantifiers; in the Check the gap is 1.

## C02 — The source is cited by labels of its TeX file, which a reader of the arXiv paper cannot find

"BHM sec:LR, lemma:QLD, HVloc and lrqad", "lemma:second_order, lemma:QLD, omega(O), Dbounds", "correct, Usdef, lemma:samespace, diff, HVloc, normbound and DlocBnd" and the References entry name labels of the source file, not anything printed in the paper. In the arXiv v1 PDF the places these sentences use are: Section 6; Lemma 6.1 (p. 30) and Lemma 6.2 (p. 30) with equations (6.20)–(6.26) (p. 33) for the collar decomposition; Section 7.1 with equations (7.2)–(7.4) (p. 34), Lemma 7.1 and equation (7.7) (p. 35); equations (7.12)–(7.13) and Lemma 7.2 with (7.16)–(7.17) (p. 37). Citing by these numbers would let a reader check them.

## C03 — The new `*Needs:*` line of D9.Core credits matrix entropy to Mathlib

"Mathlib matrix spectral analysis, positive functional calculus and entropy" (line 3780): at the pin Mathlib has no matrix entropy; `Matrix.vonNeumannEntropy` and `Matrix.relativeEntropy` are Tau Ceti's (`TauCeti/Analysis/Matrix/Entropy.lean`), as the body of the section and the line this replaces both say. Dropping "and entropy" there makes the line true; the item-by-item list of declarations that the replaced line gave was also the more useful form for an implementer and could be kept.

## C04 — The description does not say that the References gain an entry and that D9.Core's needs line loses its list of declarations

The description says of this roadmap that "its Needs paragraph is consolidated with actual CStarAlgebras heading identifiers". The head also replaces the named Tau Ceti and Mathlib declarations of that paragraph by a summary, and adds Bravyi–Hastings–Michalakis to the References. Also, "The new suppliers depend on that core or the native library" leaves out that D9.SecondOrder and D9.SpectralFlow need D9.LiebRobinson. A sentence that would be right: "The Needs paragraph of D9.Core is shortened to a summary citing CStarAlgebras §§2.1–2.2, 5.1–5.2 and 5.4; the References gain Bravyi–Hastings–Michalakis; D9.SecondOrder and D9.SpectralFlow rest on D9.LiebRobinson, which rests on D9.Core."

## N01 — The layer line "*Needs:* D9.Core; D9.LiebRobinson; D9.SecondOrder; D9.SpectralFlow" lists the layer's own sections

A layer does not need its parts; the line reads as a contents line and could say so or go. The three new sections also stand after D9's `### Examples` and `### Dependencies`, which therefore describe D9.Core only; the other layers put their named sections before those two subsections.

## Previous findings

The previous AI review of this folder read another pull request (#6303, since merged) and accepted it with no finding; its one small correction concerned that pull request's description and does not bear on this one.

## Verified sound

### Adversarial table

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | D9.SpectralFlow Check: `P′(0)=[[0,−1],[−1,0]]` | `H_s=[[0,s],[s,1]]`, low eigenvector `(1,−s)+O(s²)` | `P=[[1,−s],[−s,s²]]`, so `P′(0)=[[0,−1],[−1,0]]`; perturbation formula `H′₀₁/(E₀−E₁)=−1` | holds | none |
| 2 | Check: `A=[[0,1],[−1,0]]`, `[A,P]=P′` | `F̂(ω)=∫F e^(iωt)dt=−1/ω` | `A₀₁=F̂(−1)=1`, `A₁₀=F̂(1)=−1`; `AP=[[0,0],[−1,0]]`, `PA=[[0,1],[0,0]]`, difference `[[0,−1],[−1,0]]` | holds | none |
| 3 | Check: `D=iA`, `U′=iDU` gives the negative; D Hermitian | same A | `iD=−A`, `[−A,P]=[[0,1],[1,0]]=−P′`; `D†=−iA†=iA=D` | holds | none |
| 4 | Filter `F=i(sign/2−∫₀ᵗφ)`: odd, imaginary, `F̂=−1/ω` off the gap | φ real even, `∫φ=1`, `φ̂=χ` | `F′=i(δ−φ)`, so `−iωF̂=i(1−χ(ω))`, `F̂=−(1−χ)/ω`; `F(t)→i(½−½)=0` at +∞ with Schwartz tail | holds when supp χ ⊂ (−γ,γ) | C01 |
| 5 | `P′=[A_s,P]` for a gapped band | j in band, k out; constant path; P=1 | `[A,P]_jk=−A_jk=H′_jk/(E_j−E_k)`, the perturbation value; `H′=0` gives `A=0`, `U=1`; `P=1` gives `0=0` | holds under the gap hypothesis | C01 |
| 6 | A anti-Hermitian, `G=−iA` Hermitian, U unitary | F purely imaginary | `A†=∫F̄·e^(iHt)H′e^(−iHt)=−A`; `(U†U)′=U†(A†+A)U=0` | holds | none |
| 7 | D9.SecondOrder: `(cJK²,μ/2,−1)` for α,β≥6 | source Lemma 6.1, Definition 4.2 | source: same triple, `‖Ω_(r,A)‖≤cK²J·r·e^(−μr/2)`; class undefined in the README | agrees with source; undefined here | R02 |
| 8 | D9.LiebRobinson: weighted norm, bound, comparison with `Mλ` | r×r boxes in `ℤ²`; pairs `{x,x+n}` in ℤ; `A=B={x}`, `t=0` | boxes: weighted finite, `Mλ` term `exp(λ(r²−1)−2μr)→∞`; pairs: `Mλ=2e^λ∑n⁻²`, weighted `∑4n⁻²e^(μn)=∞`; `‖[σ₁,σ₃]‖=2>1` | not stated; no general comparison | R01 |
| 9 | D9.Core `*Needs:*` (CStarAlgebras §§2.1–2.2, 5.1–5.2, 5.4; Mathlib entropy) | headings on `main`; pins | 2.1 (C2.1), 2.2 (C2.2), 5.1 (C5.1), 5.2 (C5.2), 5.4 (C5.4) exist; no `vonNeumannEntropy` in Mathlib, defined in Tau Ceti | citations resolve; one false credit | C03 |

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D9.Core | CStarAlgebras §2.1 | yes, main | yes: state extension | same section as the former C2.1 |
| D9.Core | CStarAlgebras §2.2 | yes, main | yes: irreducible representations, pure states | former C2.2 |
| D9.Core | CStarAlgebras §5.1 | yes, main | yes: C*-norms on tensor products | former C5.1 |
| D9.Core | CStarAlgebras §5.2 | yes, main | yes: tensoring maps and functionals | former C5.2 |
| D9.Core | CStarAlgebras §5.4 | yes, main | yes: C*-inductive limits of directed systems | former C5.4 |

The three new sections cite no other roadmap.

- Source locators checked against the text: 9, in bhm (arXiv:1001.0344v1): Definitions 4.1–4.2 (lines 723–743, p. 18), Lemma 6.1 (1252, p. 30), Lemma 6.2 (1286), equations (6.20)–(6.26) (1390–1418, p. 33), (7.2)–(7.4) (1473–1491, p. 34), Lemma 7.1 with (7.7)–(7.8) (1496–1534, p. 35), (7.12)–(7.13) (1588–1602, p. 37), Lemma 7.2 (1603–1613), references [19], [20] (1774–1776).
- Seeded sample: "Check" is the Check of D9.SpectralFlow, rows 1–3; the saddle flow, D5.Fields and the concrete Cuntz families lie outside the changed passages.
- Library declarations opened at the pins: Tau Ceti `TauCeti.QuantumSpin.inclusion`, `commute_inclusion_inclusion`, `partialTrace`, `expectation` (`TauCeti/Analysis/CStarAlgebra/QuantumSpin/LocalAlgebra.lean`), `Matrix.vonNeumannEntropy`, `Matrix.relativeEntropy` (`TauCeti/Analysis/Matrix/Entropy.lean`); Mathlib `SchwartzMap.fourierTransformCLM`, `ContDiffBump`. No Lieb–Robinson bound or spectral-flow construction in either library.
- Record: against the merge base no heading, layer, item or id is removed; four headings are added; every declaration the replaced needs line named is still named in the body of D9.Core or in D9's Dependencies. `Suggested.lean` is unchanged. Nothing outside the pull request's two folders changes.
- Dependency check: `depcheck: 42 roadmaps, 155 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head. `lake env lean` on `TauCetiRoadmap/OperatorAlgebraDynamics/Suggested.lean` exits with 18 `declaration uses sorry` warnings and nothing else.
- Title and description: the paragraph on this roadmap agrees with the head except as in C04.

Overlap check: read OperatorKTheory, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras; nothing shared. Lieb–Robinson bounds are named on main only as context in OpenTightBindingChain and LatticeTransferMatrixZ2Gauge, which own no such statement; no roadmap, open or on main, states quasi-adiabatic continuation or spectral flow. The other open pull request touching this folder merges cleanly with this one.

Source independence: changed passages only; 5 passages compared with 1 source (bhm Definition 4.2, Lemmas 6.1, 6.2, 7.1, 7.2 with equations (7.2)–(7.4), (7.12)–(7.13)), none shared beyond forced formulas; largest share williams-cpcsa-draft31, about 34 of about 90 locators; contents not compared, no layer being added, removed or reordered.

Research link: the new D9 sections state the locality estimates and exact quasi-adiabatic band transport that Bravyi–Hastings–Michalakis (arXiv 2010) use for stability of topological order, resting on the Lieb–Robinson bounds of Hastings–Koma (2006) and Nachtergaele–Sims; D9.Core is Bratteli–Robinson's thermodynamic limit. Rests on the README and the text read.

## Not verifiable

- Hastings–Koma (2006) and Nachtergaele–Sims (arXiv:0712.3318), which the source cites for the Lieb–Robinson bound and quasi-locality, were not opened; no remark requires a change on their account.
- The TeX labels the README cites were not resolved against the source file; the PDF of the same arXiv version was read instead, and the places are identified by content.

## Source issues

- **Misprint** in bhm at Section 7.1, text after equation (7.3), p. 34: the source says oddness of F makes D_s anti-Hermitian; it should be Hermitian, F being odd and purely imaginary and D_s carrying a factor i, as unitarity in (7.4) needs; affects nothing.
- **Error** in bhm at Lemma 7.1, equations (7.7)–(7.8), p. 35: the source evaluates the filter integral as the transform at E_j−E_i and concludes ∂P=i[D,P]; with that transform the sign is reversed, and it should use the transform with kernel e^(−iωt) or U′=−iDU; affects the proof.

## For the human reviewers

- none
