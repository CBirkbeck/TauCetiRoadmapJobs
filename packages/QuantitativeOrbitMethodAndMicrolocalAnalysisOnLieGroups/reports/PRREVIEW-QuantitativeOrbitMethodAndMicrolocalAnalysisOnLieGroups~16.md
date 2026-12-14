# Review of QuantitativeOrbitMethodAndMicrolocalAnalysisOnLieGroups (pull request #4856 at bdfdddf)

**Verdict:** accepted

**Summary.** An incremental re-review of the 118 lines changed since `a3c0f35`: accepted, with no findings. The change closes seven of the seventeen supplier contracts the roadmap had on `main`: four by citing AutomorphicSpectralTheory §§2.26–2.27 and four Tau Ceti theorems at the pin, three by routes of its own in §§7.7, 8.7 and 9.2; each new citation was opened and each new route was computed on an example, and all hold. Two small corrections (ten inherited contracts remain; another open pull request rewrites the same scope paragraph with no order stated) and one format note remain, none blocking. The human reviewers have one point: the published text of the main source could not be read, only its arXiv version.

## C01 — Ten supplier contracts inherited from `main` still ask other roadmaps for statements they do not state

This revision adds no such contract and closes seven, but ten remain: Vogan's minimal K-type estimate (AutomorphicFormsOnReductiveGroups), the Hilbert–Mumford criterion and the free stable quotient bundle (AlgebraicModuliForArithmeticGeometry), and seven on GanGrossPrasadUnitaryGroups (orthogonal Ξ-integrability and its polynomially weighted form, the orthogonal local period form and period factorization, multiplicity one and semicontinuity for induced representations of orthogonal pairs, positivity of the relative character). A reader of §§2.4, 4.5, 5.2, 5.3, 6.1, 7.5, 7.7 and 9.1 finds inputs that no roadmap states. Each can be settled as the seven were: state it in its supplier as a new section at the end of the layer the contract names and cite that section, or state it in this roadmap where it is special to it.

## C02 — The scope paragraph is rewritten by this pull request and by #4352, and neither says which goes first

In Scope and ownership (line 1382) this pull request changes the sentences on the almost-orthogonality lemma and on the spinor images; #4352 ("momentum map" for "moment map") changes "moment maps" in the same paragraph, which is one line of the file, so the second of the two to merge meets a conflict there. Its other five hunks in this README (lines 809, 831, 964, 1001, 1449 at this head) touch lines this pull request leaves as on `main`. A sentence in the description saying that the later of the two is rebased on the other, keeping both changes of that paragraph, would settle it.

## N01 — Supplier sections are still cited under two numberings

Carried from the previous review. Untouched lines keep the former labels M0, T4, N1.1, N2, N2.1, N2.3 and G2 (lines 460, 611, 883, 940, 1199, 1274, 1382, 1431, 1461, 1471), while the Needs lines cite "NoncompactQuantumSymmetry Layer 3", "ConvexityToric Layer 4", "NilpotentOrbits §1.1" and "GeometricMeasureTheory Layer 2". Both resolve; one numbering throughout would read more easily.

## Previous findings

- The previous review, of `a3c0f35`, had no findings (no R-numbered remark). Its two small corrections and its format note:
- C01 (gap:polynomial-eigenvalue-count derivable) — repaired: §9.2 now counts "with the eigenvalue count of AutomorphicSpectralTheory §4.21 … by §2.4(i) Δ has an eigenvalue at most `C(1 + |λ_σ|²)` on it" (line 1306); the contract is gone.
- C02 (seventeen inherited supplier contracts) — partly repaired: seven are closed (almost orthogonality, local Plancherel, its p-adic density, tempered Ξ bounds, local and global spinor images, the eigenvalue count); ten remain; written again as C01 above.
- N01 (two numberings of supplier sections) — not repaired: lines 460, 611, 883, 940, 1199, 1274, 1382 keep M0, T4, N1.1, N2, G2; written again as N01 above.

## Verified sound

Supplier citations of the changed sections, each opened at this head (AutomorphicSpectralTheory §§2.26, 2.27, 4.21 and 4.22 are sections this pull request adds to that roadmap, which is on `main`):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §1.9 | Tau Ceti `TauCeti.exists_hasSum_apply_of_almost_orthogonal` | yes, `TauCeti/Analysis/InnerProductSpace/CotlarStein.lean` | yes: `∃ S, ‖S‖ ≤ A ∧ ∀ x, HasSum (fun i ↦ T i x) (S x)` under the two square-root row-sum bounds over finite sets | any index type; also takes `0 ≤ A` |
| §4.1 | AutomorphicSpectralTheory §2.26 | yes, "2.26 Harish-Chandra's `Ξ` function and tempered matrix coefficients" | yes: at an infinite place n and C independent of tempered π with `≤ CΞ_G(g)‖Δ_K^n e‖‖Δ_K^n e′‖` | connected reductive, characteristic zero |
| §4.1 | AutomorphicFormsOnReductiveGroups §§2.2–2.3 | yes, "2.2 Infinitesimal characters and Harish-Chandra finiteness", "2.3 Normalized real induction and the embedding theorem" | yes: for irreducible V the embedding and the compact picture give `dim Hom_K(σ, V) ≤ dim σ / dim W ≤ dim σ` | unchanged citation in a changed line; §2.3's own Checks show irreducibility is needed |
| §4.1 | CompactGroups Layers 5–6 | yes, on main under RepresentationTheory: "Layer 5: the Peter-Weyl theorem" (5.5 isotypic decomposition), "Layer 6: characters of compact groups" (6.4 isotypic projectors) | yes: the decomposition into K-types and their projectors, on which κ acts by the scalars `κ_τ` | unchanged citation in a changed line |
| §4.1 | LieHighestWeight Layers 5–6 | yes, on main under RepresentationTheory: "Layer 5: opposition and invariant forms", "Layer 6: the Weyl character, dimension, and Kostant formulas" | yes: Layer 6 has the Weyl dimension formula and the Casimir scalar of a highest-weight module | unchanged citation in a changed line; the value `⟨λ+ρ,λ+ρ⟩−⟨ρ,ρ⟩` is written out in Layer 7 |
| §4.2 | AutomorphicSpectralTheory §2.27 | yes, "2.27 Harish-Chandra's Plancherel formula" | yes: inversion `f(g) = ∫ tr(π(g)⁻¹π(f)) μ(π)dπ` on the Schwartz algebra, at g = 1 | the measure sits on full inductions; the contract here says how it is carried to constituents |
| §4.2 | SmoothRepresentationsOfLocalGroups SR.1.1 | yes, "SR.1.1 Functions, measures and convolution" | yes | unchanged citation in a changed line |
| §4.3 | AutomorphicSpectralTheory §2.26 | yes | yes: at a finite place, for each compact open K′, C independent of π for K′-fixed vectors | — |
| §4.3 | AutomorphicSpectralTheory §0.14 | yes, "0.14 Vector-valued Schwartz spaces" | yes | unchanged citation in a changed line |
| §4.4 | AutomorphicSpectralTheory §2.27 | yes | yes | VonNeumannAlgebras V4.Core unchanged, found |
| §5.10 | AutomorphicSpectralTheory §2.27 | yes | yes: k = ℂ is a local field of characteristic zero there | — |
| §7.7 | AutomorphicSpectralTheory §2.27 | yes | yes: the measure is `μ(π)dπ`, `μ(π) = d(σ)μ_M(σ)`, dπ Haar on the torus of unramified twists over the stabilizer index | only a density is used, not its continuity |
| §7.7 | SmoothRepresentationsOfLocalGroups SR.0.4, SR.3.1–SR.3.3 | yes: "SR.0.4 Admissibility, characters, duals, coefficients and the centre", "SR.3.1 Cuspidal support and finite length", "SR.3.2 The Bernstein decomposition and centre", "SR.3.3 Tempered representations and the conditional Langlands classification" | yes: the smooth contragredient (SR.0.4), cuspidal supports (SR.3.1), the Bernstein variety with `Z_s ≅ ℂ[D_s]^{W_s}` (SR.3.2), temperedness (SR.3.3) | unchanged citation in a changed line; complex coefficients, G reductive over F |
| §8.7 | Tau Ceti `CliffordAlgebra.range_spinorNorm_of_equivalent_binary` | yes, `…/Spin/SpinorNorm/Binary.lean` | yes: range = image of `quadraticNormSubgroup (−ab)` | field, 2 invertible |
| §8.7 | Tau Ceti `CliffordAlgebra.index_range_spinorNorm_of_finrank_eq_two_of_anisotropic` | yes, `…/LocalField/QuadraticForm/SpinorNorm/Basic.lean` | yes: index 2 | `IsNonarchimedeanLocalField K`, `Invertible (2 : K)` |
| §8.7 | Tau Ceti `TauCeti.QuadraticMap.spinorNorm_surjective_of_three_le_finrank` | yes, `…/SpinorNorm/HigherRank.lean` | yes: surjective for `3 ≤ finrank`, nondegenerate | same standing hypotheses; no isotropy assumed |
| §8.7 | AdelicAlgebraicGroups §4.2; OrthogonalSpinGroups Layers 1–3 | yes: "4.2 Strong approximation and arithmetic closures"; items 2F, 3C of the completed roadmap | yes | unchanged citations in a changed line |
| §9.2 | AutomorphicSpectralTheory §4.21 | yes, "4.21 Smooth kernels on compact quotients" | yes: eigenbasis `e_a`, each in one summand, `#{a : μ_a ≤ Λ} ≤ CΛ^{2N}` for `2N ≥ d_X`, finite disjoint unions included | — |
| §9.2 | AutomorphicSpectralTheory §4.7, §4.22 | yes | yes | unchanged citations in a changed line |
| Layers 1, 4, 5, 7, 8, 9 Dependencies | the same sections and declarations | yes | yes | each names what its sections' Needs lines name |

Adversarial table, one row per statement the diff changes:

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.9 strong convergence from the Tau Ceti lemma | rank-one projections `P_i` onto `e_i` in ℓ² | `‖P_i*P_j‖ = δ_ij`, both row sums 1 = A; partial sums → identity strongly, norm 1 ≤ A; every tail has norm 1 | strong, not norm, as stated | none |
| §4.1 `\|⟨π(g)u,v⟩\| ≤ cΞ_G(g)‖u‖_s‖v‖_s` via §2.26 and §0.2 | G compact; SU(2), K = G | compact: Ξ = 1, n = 0, Cauchy–Schwarz. SU(2): `Δ_K = Δ`, `‖Δ_K^n u‖ = ‖u‖_{2n}`, C′ = 1, s = 2n | holds | none |
| §4.2 `∫ dim π^U dμ = vol(U)^{−1}` with the measure of §2.27 | G = ℤ/2 counting measure, U = 1 | `μ(π) = dim π/vol(G) = 1/2` twice; sum 1 = `vol(U)^{−1}` | holds | none |
| §4.3 absolute convergence at finite places | PGL₂, U = K, spherical u = v, `f = 1_{Ka_nK}` | coefficient ≤ Ξ (C = 1); integral ≤ `(q+1)q^{n−1}·q^{−n/2}(1 + n(q−1)/(q+1))`, finite | holds | none |
| §7.7 Plancherel integral of f² → 0 | PGL₂ unramified component, `f_n = (α^{−n} + α^{−n+2} + … + α^n)/n` | Haar: `∫f_n² = (n+1)/n²`, `\|f_n\| ≤ (n+1)/n ≤ 2`; density ≤ `4(1 − q^{−1})^{−2}`. In general `∫f²ρ ≤ 4∫_{ρ>M}ρ + Mε` | holds with an L¹ density | none |
| §7.7 total mass ≤ `vol(J)^{−1}` | `e_J = vol(J)^{−1}1_J` in §4.2 | `e_J(1) = vol(J)^{−1} = ∫ dim π^J dμ ≥ μ(Θ₀)` when every member has `π^J ≠ 0` | holds | none |
| §8.7 surjectivity for dim V_H ≥ 3 without a global spinor theorem | F = ℚ, `V_H = x²+y²+z²`, `V = V_H ⊥ ⟨−1⟩` | at ∞: θ(H) = 1, θ(G) = {±1}; `x = e₁`, `y = e₄`: `Q(x)Q(y) = −1`. Finite p: θ(H) all classes (dim 3) | cokernel killed by `τ_xτ_y`; H alone is not locally surjective | none |
| §8.7 binary H | `⟨a,b⟩` anisotropic over ℚ_p | values `a·N(x + y√(−b/a))`; products of two lie in the norm group of `K(√(−ab))`, index 2 | agrees with the two Tau Ceti theorems | none |
| §9.2 count of summands | H = U(1), `[H]` = ℝ/ℤ | `μ_n = 1 + (2πn)²`, `\|λ\| = 2π\|n\|`; `#{\|λ\| ≤ x} = 2⌊x/2π⌋ + 1 = #{μ ≤ 1 + x²} ≤ C(1 + x²)`, 2N = 2 ≥ 1 | holds | none |
| Overview sentence, line 15 | contracts | AutomorphicSpectralTheory now supplies §§4.7, 4.21, 4.22 and §2.27 | sentence true | none |

The rows for untouched statements stand as in the previous review, of `a3c0f35`.

- Source locators checked against the text (nv21, arXiv v3): §A.5 with (A.5) and (A.6) for §4.3 (nv21-arXiv lines 4745–4769), the one seeded target in a changed passage; §29.2 with (29.2) for §9.2 (lines 6522–6528: the count follows from the Weyl law on `[H]` and §9.8); §24.5.3 for §7.7 (lines 5680–5701); §27.2 for §8.7 (lines 6233–6238). Content agrees at all four. The other 14 seeded targets lie in untouched text.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): 4, in `CotlarStein.lean`, `Spin/SpinorNorm/Binary.lean`, `LocalField/QuadraticForm/SpinorNorm/Basic.lean` and `HigherRank.lean`; statements and standing hypotheses agree with the contract lines 1414–1415.
- Cross-roadmap citations resolved at this head: 12 sections of 5 roadmaps (table above).
- Folder change since `a3c0f35`: README 74 lines; the progress and status files changed by the merge of `main` only. Against the merge base: 108 lines, README only, 0 headings removed, 0 layers removed or retitled; `Suggested.lean` unchanged.
- Dependency check: `depcheck: 24 roadmaps, 115 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration with `lake env lean`: seven `declaration uses sorry` warnings, nothing else; no `set_option`. Probes not rerun: the Lean file is unchanged and the elaborated signatures show 0 lost binders.
- Pull request text: "Seven more of its contracts are closed: four cite AutomorphicSpectralTheory §§2.26–2.27 and Tau Ceti theorems at the pin, and §§7.7, 8.7 and 9.2 settle three by their own routes" agrees with the head (4 + 3 = 7; 17 − 7 = 10 remain).

Overlap check: read AutomorphicSpectralTheory, AutomorphicSpectralTheoryPartII and AutomorphicFormsOnReductiveGroups (the closest lists), and OrthogonalSpinGroups and AdelicAlgebraicGroups for the cited ids; nothing shared: Ξ, the tempered bounds and the Plancherel formula are owned by AutomorphicSpectralTheory §§2.26–2.27 and cited; the Cotlar–Stein lemma and the local spinor images are Tau Ceti's and cited. No open pull request drops an id this README cites. #4352 conflicts with this pull request in this README (C02); #5417 merges cleanly. The two ids that two pull requests add to one supplier (AutomorphicLFunctionsAndLocalFactors §AL.3.9.7, SmoothRepresentationsOfLocalGroups §SR.5.4) are not cited by this README; the second to merge renumbers its addition and its citations.

Source independence: changed passages only. 11 changed passages compared with 1 external source (nv21, arXiv v3, at 4 locators) and with the supplier text of AutomorphicSpectralTheory §§2.26, 2.27 and 4.21; none shared beyond formulas. Largest share: nv21, 127 of the parenthesised locators. Arrangement not compared: the diff adds, removes or reorders no layer. The published nv21 text and its table of contents could not be read.

Research link: the roadmap plans the microlocal calculus on unitary representations of Nelson and Venkatesh and their asymptotic formula for smoothly weighted Gan–Gross–Prasad periods (Acta Math. 226, 2021), resting on Rossmann's character formula (1978) and Ratner's theorems; from the README's summary and references and from nv21 §§9, 19 and 20 as read.

## Not verifiable

- nv21, published version: the cached publisher PDF yields no text. The arXiv version numbers its lemmas within subsections, so the lemma numbers (Lemmas 24.6, 24.8–24.10, 27.3–27.4, A.1–A.3) and the printed pages of the four passages read were not checked; their content and equation numbers were.
- Seeded sample: 14 of its 15 targets lie outside the changed passages and were not checked this round.

## Source issues

- **Error** in nv21 at §27.2, the orthogonal case of the surjectivity of `G(F)H(𝔸) → G(𝔸)/G(𝔸)^+` (arXiv v3; printed pp. 181–182 as the README cites it): the source says the spinor norm is surjective on the smaller special orthogonal group at every place; it should be: trivial at real places where that form is definite, and of index 2 for binary anisotropic forms, with rational products of two reflections supplying the missing signs; affects the proof.

## For the human reviewers

- **Not tested.** nv21 holds the largest share of the README's locators (127). Its published text could not be read; arXiv v3 was read at nine places over three rounds, so lemma numbers, printed pages and the table of contents were not compared.
