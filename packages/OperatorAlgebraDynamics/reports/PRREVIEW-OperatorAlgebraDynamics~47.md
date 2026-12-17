# Review of OperatorAlgebraDynamics (pull request #6798 at 9684c7a)

**Verdict:** needs changes

**Summary.** An incremental re-review: the roadmap folder is unchanged since `1ceda9d` (the one commit since then touches only the pull request's other roadmap). Both findings of the previous review therefore stand as they were: D9.LiebRobinson names its weighted norm and its commutator bound without stating either, and D9.SecondOrder states its one explicit estimate in a decay class the roadmap never defines. The four small corrections and the one format note also stand; none of them blocks. Nothing is left for a human to decide.

## R01 (P2) — D9.LiebRobinson states neither its interaction norm nor its commutator bound

The section is what TopologicalQuantumOrderAndSpectralStability cites for locality and what D9.SecondOrder and D9.SpectralFlow rest on, yet an implementer cannot tell what is to be proved: "construct the spatially weighted per-site interaction norm" gives no formula, and "prove Lieb–Robinson commutator bounds … with explicit support cardinality, distance, absolute time and velocity" (lines 3805–3812) gives no inequality, no dependence of the velocity, and no hypothesis beyond "exponentially decaying". The source has both in two lines (arXiv:1001.0344v1, p. 37): the per-site condition `sup_u ∑_(Z∋u) ‖Φ(Z)‖·|Z|·exp(μ·diam Z) < ∞` (equation (7.12)) and, under it, `‖[τ_t(O_A),O_B]‖ ≤ exp(−μ(dist(A,B)−v|t|))·|A|·‖O_A‖·‖O_B‖` with v depending only on μ and that norm (equation (7.13)). The same norm is what "spatial per-site bounds on H_s and H′_s" in D9.SpectralFlow refers to.

The comparison "with D9's cardinality-based norm where both hypotheses hold" is likewise unstated, and no inequality holds in general. On `ℤ²` take Φ supported on the full r×r boxes with `‖Φ(X)‖=exp(−3μr)`: the weighted sum at a site is at most `∑_r r⁴·exp(−μr)<∞` (diameter at most 2r in any of the usual metrics), while the term of `Mλ` with `|X|=r²` is at least `exp(λ(r²−1)−3μr)→∞`. Conversely, on ℤ take `Φ({x,x+n})` of norm `n⁻²`: `Mλ(Φ)=e^λ·2∑n⁻²=e^λπ²/3`, while the weighted sum is `2∑_n 2·n⁻²·e^(μn)=∞`. Only for `ν=1` and intervals does `|X|−1≤diam X` give one direction.

The smallest repair: display the norm; state the bound as an inequality with its constant and the dependence of v, for disjoint supports (for `A=B={x}`, `t=0`, `‖[σ₁,σ₃]‖=2` while `|A|‖O_A‖‖O_B‖=1`, so the disjointness the text already has is needed, or a prefactor); say which inequality between the two norms is meant and where. The source states (7.12)–(7.13) for any finite-dimensional system, so the statement could stand for a finite site set with a metric, the periodic cubic lattice being a case; that would match the countable L of D9.Core.

## R02 (P2) — D9.SecondOrder's estimate is stated in a decay class the roadmap does not define

"with S (K,μ,α)-decaying and O (J,μ,β)-decaying, α,β≥6, recover the (cJK²,μ/2,−1)-decaying remainder" (lines 3836–3838) is the section's only explicit statement, and `(J,μ,α)`-decaying is defined nowhere in this roadmap or its suppliers. In the source it is a property of a chosen decomposition into terms supported on r×r squares, `‖V_(r,A)‖·r^α·e^(μr)≤J` for all r and A (Definition 4.2, p. 18), so the third entry −1 means growth by a factor r; a reader without the source cannot recover this, and the consuming roadmap cannot supply it, since a supplier section may not rest on its consumer. The same passage asks to "include r at the largest lattice scale" with r not introduced, and to extend "to fixed dimensions with the stated stronger polynomial summability bounds", which are stated nowhere. The source's smallness hypothesis (`K≤c₁` in Lemma 6.2, p. 30) appears only as "weak local strength" in D9.LiebRobinson.

With the definition supplied, the statement agrees with the source (Lemma 6.1, p. 30: α,β≥6 give `(cJK²,μ/2,−1)`, that is, terms of size `cJK²·r·e^(−μr/2)`). The smallest repair: define local decompositions indexed by squares (cubes) and the `(J,μ,α)` bound in D9.SecondOrder or D9.LiebRobinson, state the smallness hypothesis on K, and either give the exponents required in dimension D or drop the clause about them.

## C01 — The gap hypothesis of D9.SpectralFlow is used but never introduced

The section says "transform F̂(ω)=−1/ω outside the given gap" and "a smoothly separated spectral-band projector", but no gap is given. The hypothesis under which `P′=[A_s,P]` holds is that, for every s, each eigenvalue of H_s lies in the band `I(s)` (continuous endpoints) or at distance at least γ>0 from it, with `F̂(ω)=−1/ω` for `|ω|≥γ` (the source's Lemma 7.1, p. 35, with γ=½). One sentence stating it, with the support of χ inside `(−γ,γ)`, would fix the quantifiers; in the Check the gap is 1.

## C02 — The source is cited by labels of its TeX file, which a reader of the arXiv paper cannot find

"BHM sec:LR, lemma:QLD, HVloc and lrqad", "lemma:second_order, lemma:QLD, omega(O), Dbounds", "correct, Usdef, lemma:samespace, diff, HVloc, normbound and DlocBnd" and the References entry name labels of the source file, not anything printed in the paper. In the arXiv v1 PDF the places these sentences use are: Definitions 4.1–4.2 (p. 18); Lemmas 6.1 and 6.2 (p. 30) with equations (6.20)–(6.26) (p. 33); Section 7.1 with equations (7.2)–(7.4) (p. 34), Lemma 7.1 and equation (7.7) (p. 35); equations (7.12)–(7.13) and Lemma 7.2 with (7.16)–(7.17) (p. 37). Citing by these numbers would let a reader check them.

## C03 — The `*Needs:*` line of D9.Core credits matrix entropy to Mathlib

"Mathlib matrix spectral analysis, positive functional calculus and entropy" (line 3780): the pinned Mathlib has no `vonNeumannEntropy`; `Matrix.vonNeumannEntropy` and `Matrix.relativeEntropy` are Tau Ceti's (`TauCeti/Analysis/Matrix/Entropy.lean`), as the body of the section says. Dropping "and entropy" there makes the line true.

## C04 — The description does not say that the References gain an entry and that D9.Core's needs line loses its list of declarations

The description says of this roadmap that "its Needs paragraph is consolidated with actual CStarAlgebras heading identifiers". The head also replaces the named Tau Ceti and Mathlib declarations of that paragraph by a summary, and adds Bravyi–Hastings–Michalakis to the References. "The new suppliers depend on that core or the native library" leaves out that D9.SecondOrder and D9.SpectralFlow need D9.LiebRobinson. A sentence that would be right: "The Needs paragraph of D9.Core is shortened to a summary citing CStarAlgebras §§2.1–2.2, 5.1–5.2 and 5.4; the References gain Bravyi–Hastings–Michalakis; D9.SecondOrder and D9.SpectralFlow rest on D9.LiebRobinson, which rests on D9.Core."

## N01 — The layer line "*Needs:* D9.Core; D9.LiebRobinson; D9.SecondOrder; D9.SpectralFlow" lists the layer's own sections

A layer does not need its parts; the line reads as a contents line and could say so or go. The three new sections also stand after D9's `### Examples` and `### Dependencies`, which therefore describe D9.Core only.

## Previous findings

- R01 — not repaired: "construct the spatially weighted per-site interaction norm and compare it with D9's cardinality-based norm where both hypotheses hold … prove Lieb–Robinson commutator bounds … with explicit support cardinality, distance, absolute time and velocity" (unchanged). Written again as R01.
- R02 — not repaired: "with S (K,μ,α)-decaying and O (J,μ,β)-decaying, α,β≥6, recover the (cJK²,μ/2,−1)-decaying remainder" (unchanged, class still undefined). Written again as R02.

The earlier small corrections C01–C04 and format note N01 are likewise unaddressed, the folder being unchanged, and are written again above.

## Verified sound

### Adversarial table

| # | Statement | Instances | Values computed | Result | Change |
|---|---|---|---|---|---|
| 1 | D9.LiebRobinson: weighted norm against `Mλ` | r×r boxes in `ℤ²`, `‖Φ‖=e^(−3μr)`; pairs `{x,x+n}` in ℤ, `‖Φ‖=n⁻²` | boxes: weighted ≤ `∑r⁴e^(−μr)<∞`, `Mλ` term ≥ `exp(λ(r²−1)−3μr)→∞`; pairs: `Mλ=e^λπ²/3`, weighted `∑4n⁻²e^(μn)=∞` | no general comparison; none stated | R01 |
| 2 | D9.LiebRobinson: commutator bound | source (7.13); `A=B={x}`, `t=0`, `O_A=σ₁`, `O_B=σ₃` | source right side `e^(−μ(dist−v t))·|A|·‖O_A‖‖O_B‖`; `[σ₁,σ₃]=−2iσ₂`, norm 2 > 1 at dist 0 | bound not stated; disjointness needed | R01 |
| 3 | D9.SecondOrder: `(cJK²,μ/2,−1)` for α,β≥6 | source Definition 4.2, Lemma 6.1 | source: same triple; with α=−1 the bound reads `‖Ω_(r,A)‖≤cJK²·r·e^(−μr/2)`; class undefined in the README | agrees with source; undefined here | R02 |
| 4 | D9.SpectralFlow Check (the sampled "Check"; cited by the unchanged text) | `H_s=[[0,s],[s,1]]`, `P₀=diag(1,0)`, `A=[[0,1],[−1,0]]` | `AP₀=[[0,0],[−1,0]]`, `P₀A=[[0,1],[0,0]]`, commutator `[[0,−1],[−1,0]]`; first-order perturbation `H′₀₁/(E₀−E₁)=−1` | holds | none |

The rows for the untouched statements stand as in the previous review, of `1ceda9d`.

### Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| D9.Core | CStarAlgebras §2.1 | yes, main | yes: state extension | heading "2.1 … (C2.1)" |
| D9.Core | CStarAlgebras §2.2 | yes, main | yes: irreducible representations | heading "2.2 … (C2.2)" |
| D9.Core | CStarAlgebras §5.1 | yes, main | yes: C*-norms on tensor products | heading "5.1 … (C5.1)" |
| D9.Core | CStarAlgebras §5.2 | yes, main | yes: tensoring maps and functionals | heading "5.2 … (C5.2)" |
| D9.Core | CStarAlgebras §5.4 | yes, main | yes: inductive limits | heading "5.4 … (C5.4)" |

No section changed since `1ceda9d`; the rows are for the section the pull request changed against main. The three new sections cite no other roadmap.

- Change since `1ceda9d`: 0 lines in this folder; one commit, adding `open scoped ComplexOrder` (three lines) to `TauCetiRoadmap/TopologicalQuantumOrderAndSpectralStability/Suggested.lean`, the pull request's other roadmap, which has its own review.
- Source locators checked against the text this round: 6, in Bravyi–Hastings–Michalakis, arXiv:1001.0344v1 (bhm lines 723–743 Definitions 4.1–4.2; 1252–1254 Lemma 6.1; 1286–1289 Lemma 6.2; 1496–1499 Lemma 7.1; 1588–1602 equations (7.12)–(7.13); 1603–1613 Lemma 7.2).
- Library checked at the pins: no `vonNeumannEntropy` in Mathlib; defined in Tau Ceti `TauCeti/Analysis/Matrix/Entropy.lean`.
- Cross-roadmap citations resolved: 5 (CStarAlgebras headings 2.1, 2.2, 5.1, 5.2, 5.4 on main).
- Dependency check: `depcheck: 40 roadmaps, 135 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed at this head as the worker ran them. `lake env lean` on `TauCetiRoadmap/OperatorAlgebraDynamics/Suggested.lean`: 18 `declaration uses sorry` warnings, nothing else.
- Title and description: unchanged; the paragraph on this roadmap agrees with the head except as in C04.
- Seeded sample: "Check" is row 4; the saddle flow, D5.Fields and the concrete Cuntz families lie in passages the pull request does not change.

Overlap check: read OperatorKTheory, VonNeumannAlgebras, AmenableTracesOnCStarAlgebras; nothing shared. The other open pull request that touches this folder merges cleanly with this one.

Source independence: changed passages only; no passage changed since `1ceda9d`; the 5 passages of the new D9 sections compared again with 1 source (bhm Definition 4.2, Lemmas 6.1, 6.2, 7.1, equations (7.12)–(7.13)), none shared beyond forced formulas; largest share williams-cpcsa-draft31, about 34 of about 90 locators; contents not compared, no layer being added, removed or reordered.

Research link: the new D9 sections state the locality estimates and exact quasi-adiabatic band transport that Bravyi–Hastings–Michalakis (2010) use for stability of topological order, resting on the Lieb–Robinson bounds of Hastings–Koma (2006) and Nachtergaele–Sims; D9.Core is Bratteli–Robinson's thermodynamic limit. Rests on the README and the text read.

Scope: mainstream mathematics — the three sections the pull request adds are stated in Bravyi–Hastings–Michalakis, J. Math. Phys. 51, 093512 (2010), venue read from the arXiv record's journal reference; mathematical physics with theorems; no cited author matches the pull request's author; lowest rung is Tau Ceti's QuantumSpin API at the pin.

## Not verifiable

- Hastings–Koma (2006) and Nachtergaele–Sims, which the source cites for the Lieb–Robinson bound, were not opened; no remark requires a change on their account.
- The TeX labels the README cites were not resolved against the source file; the PDF text of the same arXiv version was read and the places identified by content.

Automatic checks set aside as false positives: when the checks are run on this folder alone, the three files of the pull request's other roadmap folder are reported as changes outside the folder; that folder is the pull request's own new roadmap.

## Source issues

- **Misprint** in bhm at Section 7.1, text after equation (7.3), p. 34: the source says oddness of F makes D_s anti-Hermitian; it should be Hermitian, F being odd and purely imaginary and D_s carrying a factor i; affects nothing.
- **Error** in bhm at Lemma 7.1, equations (7.7)–(7.8), p. 35: the source evaluates the filter integral as the transform at E_j−E_i and concludes ∂P=i[D,P]; with that transform the sign is reversed, and it should use the kernel e^(−iωt) or U′=−iDU; affects the proof.

## For the human reviewers

- none
