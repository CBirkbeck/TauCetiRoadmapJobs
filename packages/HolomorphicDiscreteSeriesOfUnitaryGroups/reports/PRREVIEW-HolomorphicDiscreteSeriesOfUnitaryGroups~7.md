# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #3298 at 7660caf)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 742 changed lines since `30bd232`. I recomputed every statement and proof route of the new Layer 9 (9.1–9.10) and of the "In standard terms" paragraphs against the definitions of Layers 1–8, resolved every supplier section they cite, and found no false or unsupported statement; every layer and item of the README on `main` is kept under its id. The folder has not changed since the previous review, which had no findings, so its three small corrections and two format notes stand and are repeated below, with one new small correction, none blocking: the determinant exponents in the closing paragraph of 9.9, the module docstring of `Suggested.lean`, the suppliers the description does not name, and a general theorem on `main` of which 9.4 (a), (b) is a case and which it does not cite. Two points are left for the human reviewers: the published sources that could not be read, and the scope of the family's premise.

## C01 — In the closing paragraph of 9.9, `γ`, `γ′` are the exponents of WeilRepresentationsOnBanachSpacesOfData §2.4 (b), not the shifts of the Fock datum `T` of the section; read with `T`'s shifts, the second twist and the second weight are off by `|R|`

Section 9.9 is stated for an oscillator pair for a Fock datum `T = (σ, γ, γ′)` (8.1 (a)), so a reader takes "twisted by `det^γ` and `det^{γ′}`" (line 2484) and "`γ`, `−γ′` the weights of the two characters" (lines 2488–2489) with `T`'s `γ′`, and then matches parameters through `ξ′_c = λ′_c − γ′ + n/2` (8.1 (c)) with the wrong column shift.

The computation: on the diagonal the column action of 8.1 (b) is `−Σ_r B_{ra}A_{ra} + γ′`, and `B_{ra}A_{ra} = A_{ra}B_{ra} + 1` for either sign of `η_{ra}` (`∂z = z∂ + 1`; and `z·(−∂) = (−∂)·z + 1`), so it equals `−Σ_r A_{ra}B_{ra} + γ′ − |R|`. The derivative of `π′(g) = det(g)^{γ′}·ω_η(x ↦ xg⁻¹)` in §2.4 (b) is `−Σ_r A_{(r,a)}B_{(r,a)} + γ′`. So the pair of §2.4 (b) with exponents `(γ, γ′)` is an oscillator pair for the datum `(1, γ, γ′ + |R|)`; this agrees with the column shift `n′ − γ′` of this roadmap's own 8.2 (a). With §6.2 (b) of that roadmap, whose exponents are `γ_w` and `−γ′_w`, the weight of the second character is `|R| − γ′` in terms of `T`'s `γ′`.

The smallest repair is either: write "twisted by `det^γ` and `det^{γ′−|R|}`" and "`γ` and `|R| − γ′` the weights of the two characters"; or say that in this paragraph `γ`, `γ′` are the exponents of §2.4 (b), and that the pair is then one for the datum `(1, γ, γ′ + |R|)`.

## C02 — The module docstring of `Suggested.lean` lists "the headline theorems that the overview of the README singles out" without Layer 9, whose statements the overview now presents first

The overview now leads with the results on the standard objects: `c_λ` as the lowest-`K`-type coefficient of `π_λ` (9.3), `π(e_λ)` and the `π_λ`-isotypic part (9.4), the formal degree and character (9.5), the cusp condition (9.7), the decomposition of the completed Fock space (9.9). The docstring's list and its paragraph on what is not statable were written for Layers 1–8, so a reader comparing the two cannot tell whether these statements were considered. None of them is statable at the pins: the pinned libraries have neither `U(J)` for an indefinite `J`, nor `c_λ`, nor the discrete series `π_λ`. One sentence saying so would close the gap; since the pull request otherwise leaves `Suggested.lean` alone, it could equally go in a later revision.

## C03 — The description does not name the suppliers this roadmap gains

The description lists the new suppliers of several roadmaps of the family but none for this one, and says only that each comparison section rests "on the general roadmaps that own the standard object". Layer 9's *Needs:* lines add, all on `main`: AutomorphicFormsOnReductiveGroups §§2.1, 2.2, 2.4; VonNeumannAlgebras Layer 9; EndoscopicTransferAndUnitaryTraceComparison §2.3; RepresentationTheory/LieGroups §§8.3, 8.5, 8.6; AutomorphicBundles §§0.5, 0.8; and DiscreteSeriesCoefficientsAndAutomorphicMetrics §§2.4a (b), 6.8, 8.3, which the README on `main` cites only in remarks and Origin lines. Within the pull request it also needs WeilRepresentationsOnBanachSpacesOfData §§10.3, 10.7 (d). A sentence in the description like those for the other roadmaps would be right.

## C04 — 9.4 (a), (b) is the case `σ = π_λ`, `w = υ_λ` of RowTowerAndRallisIdentities §5.2a (Projectors of integrable discrete series), which is on `main` and is not cited

Layer 9 says it relates the route's objects to "the standard objects owned by the general roadmaps of the library". For the operator `π(e_λ)` that owner exists: RowTowerAndRallisIdentities §5.2a states, for a unimodular second countable locally compact group, an irreducible unitary `σ` with a square-integrable coefficient, a unit vector `w` and `e_σ = d(σ)·conj⟨w, σ(g)w⟩` integrable, that `ρ(e_σ)` is the orthogonal projection onto the closure of `{T(w) : T ∈ Hom(σ, ρ)}` in every unitary representation `ρ`. By 9.3 (d) and 9.5 (a), `e_λ = d(π_λ)·conj⟨υ_λ, π_λ(g)υ_λ⟩`, and `e_λ` is integrable (5.4 (c)), so this is the first clause of 9.4 (a) together with the surjectivity in 9.4 (b). A reader of 9.4 is not told that the general statement is in the library's plan, and a reader of §5.2a not that 9.4 reaches the same projection by another route (the kernel identity of 6.1 (a), without Godement's theorem).

Nothing in 9.4 is false, and it states more (`π(e_λ)π(g)π(e_λ) = c_λ(g)·π(e_λ)`, the description of the image by coefficients, (c) and (d)). A sentence after (d) would do: "(a) and (b) are the case `σ = π_λ`, `w = υ_λ` of RowTowerAndRallisIdentities §5.2a, proved here from 6.1 (a)".

## N01 — The overview's list of what Layer 9 cites (lines 71–73) and the section "Results taken from other roadmaps" omit DiscreteSeriesCoefficientsAndAutomorphicMetrics (§2.4a (b) for 9.3 (e), §8.3 for 9.5, §6.8 for 9.8), which Layer 9's *Needs:* lines name; the second list also omits WeilRepresentationsOnBanachSpacesOfData §§10.3, 10.7 (d), needed by 9.9.

## N02 — The *Needs:* line of 9.4 (line 2284) omits 5.3: its proof route writes `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`, which uses `c_λ(1) = 1` and `c_λ(x⁻¹) = conj c_λ(x)` (5.3 (a), (c)).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 9.1 Hilbert completion | `U(J)` indefinite; exponent `0` | `g⁻¹ = Jg*J` ⇒ `‖g‖ ≥ 1`, so `f‖g‖^A` integrable ⇒ `f` integrable; `B(y,y) ≤ c‖y‖²` carries limits to `ℋ_B` | holds |
| 9.2 (a) (sample) | `U(2)`, `ν = (1,0)`, `l₁ > l₂`; `l₁ < l₂` | `m_ν = g₁₁ = ⟨e₁, ge₁⟩`, `E₁₂e₁ = 0`; reversed order forces `ν = (0,1)`, `m = g₂₂` | holds |
| 9.2 route: weight of `u` | torus `t` | `⟨t⁻¹u, kυ⟩ = t^ν⟨u, kυ⟩` ⇒ `tu = t^νu`; `m_ν(1) = 1` ⇒ `u = υ_ν` | holds |
| 9.2 (b), (c) | `U(2)`, `ν = (1,0)` | `∫|k₁₁|² = 1/2`; `dim·∫⟨yυ, kyυ⟩dy = tr k` | holds |
| 9.3 set-up: `Λ` dominant (sample) | compact root, `k` entries between, `k_c` of the same sign | `Λ_a − Λ_b = (λ_a−λ_b) + k − 2k_c − 1 ≥ 2(k − k_c) ≥ 0` | holds |
| 9.3 (a) | `P = R(e_λ)` | `PR(g)P = c_λ(g)P`; `w ∈ Pℋ`, `w ⊥ υ` ⇒ `w ⊥ R(g)υ` ⇒ `w = 0`; `Qυ ∈ {0, υ}` for invariant `Q` | holds |
| 9.3 (b) | `ψ = 1/m_{−(λ+ρ)}`, 4.3 (c) with `o = l` | weight `λ+ρ`, killed by `E_ab`, `l_a < l_b`; half-sum `−ρ`; character `ϑ_{(λ+ρ)−ρ} = ϑ_λ` | holds |
| 9.3 (c) | 7.2 (a) integrand | `c_λ(g⁻¹kg) = ⟨R(g)υ, R(k)R(g)υ⟩`; integral `= ‖P_νR(g)υ‖²/dim V_ν`; `deg∫ = dim P_νℋ` | holds |
| 9.3 (d) | `μ = λ∘s` | `o = −(l+2ρ)` admissible ⇒ `⟨ν′,β⟩ ≥ 0`; `|ν| = |ν′|` ⇒ `β = 0`; `λ+ρ` regular ⇒ `s = 1` | holds |
| 9.3 (e) | `l` decreasing, `z` positive definite in `G`; `U(1,1)`; `n = 1` | `det z = 1`, trailing minor `= Δ_i`; `1/m_{−(λ+ρ)} = ∏Δ_i^{−(λ_i−λ_{i+1}+1)} = Φ_λ`; `cosh^{−(h+1)}`; `g^λ` | holds |
| large gap ⇒ gap of (e) | `q₀ ≤ n/2` | `120n(n/2)^{3/2} ≈ 42.4n^{2.5} ≤ 500n³` | holds |
| 9.4 (a) | `y = gxh`; conjugate-linear first slot | kernel identity gives `(e(x⁻¹)/e(1))e(y)`; `⟨v, π(e)v⟩ = deg∫|c|²‖v‖² = ‖v‖²`; `‖v − π(e)v‖² = 0` | holds |
| 9.4 (b)–(d) | Schur; 6.1 (a) bump | `S*T = ⟨Sυ, Tυ⟩`; `π(e) = π(α̌)π(e)` ⇒ image smooth; highest vectors of `V_Λ ⊗ M` are `υ ⊗ M` | holds |
| 9.5 (c), 7.4 (b) (sample) | sum over `S_n` | `Σ_σ ch(x∘σ) = (−1)^{pq}·#W_K·χ_{λ−ρ}(x)`; `q_ε = pq` | equivalent |
| 9.5 (a), (b) | DiscreteSeriesCoefficients §8.3 | `∏⟨ρ,α^∨⟩ = ∏_{i<n} i!`; both give `dim(λ)` | holds |
| 9.6 | Casimir on coefficient | `c·B(ιv,ιv) = κ_λ·B(ιv,ιv)`, `B > 0` | holds |
| 9.7 (sample) | `H = log‖g⁻¹A_X‖`; `(r,1) ∈ D`; `q₀ = 0` | `H(rg) = H(g) − log c`; `rv − v ∈ (X^⊥)^⊥ = X`; `500n³ > 8n²`; no isotropic `X`: vacuous | holds |
| 9.7 flags | `X₁ ⊂ ⋯ ⊂ X_k` | `P_flag ⊆ P_{X₁}` ⇒ `𝖭_{X₁} ⊆ N_{flag}`, normalised by it | holds |
| 9.8 (a) (sample) | tangent at `1` | `X = M₋ − JM₋*J`, `−JX*J = X`; `M − X` has no entry with `o_b < o_a` | holds |
| 9.8 (b) | sections of `E_{−u}`; `F′(xb)` | LieGroups §8.3: `f(gb) = χ(b)⁻¹f(g)`, `χ = −u` gives `b^u`; `Ψ(xb)(υ) = b^uΨ(x)(υ)` | holds |
| 9.8 (c), 6.3 (d) (sample) | `+` indices `i ≤ p`, `−` indices `j > p` | `2ρ_i = p−q+1−2i`, `2ρ_{c,i} = p+1−2i` ⇒ `Λ_i = w_i`; `Λ_j = w_j`; `l_j − l_i ≥ 2γ − 2(n−1) > 0` | holds |
| 9.9 (a)–(c) | gaps; `f = e_{λ′}` | `500(n+n′)³ − 500n³ ≥ 1500n²n′ ≥ nn′`; kernel identity at `x = 1` gives `e ∗ e = e` | holds |
| 9.9 closing paragraph | diagonal column action | 8.1 (b): `−ΣAB + γ′ − |R|`; Weil §2.4 (b): `−ΣAB + γ′` | C01 |
| 9.10 (a) | `C = 0`, `C = ∞`; `f ∈ C_c` | `∫K d𝔪_t ≤ C` a.e. ⇒ `∫f d𝔪_b ≤ C`; converse `∫f dl ≤ C_δ → ∫f d𝔪_b` | holds |
| 9.10 (b) | 1.3 (b) with `K·1_{Gram⁻¹S}` | `Gram(γσ(T)) = T`, `σ(J) = 1` ⇒ `𝔪_J = (vol U(r)/2^r)μ^c_J`; agrees with 1.6 (a) | holds |
| 3.7, 1.6, 2.7 In standard terms (sample 3.7) | 9.10 (a) | "below the fibre measure" ⇔ "≤ `𝔪_b`" where the family is continuous | consistent |
| 5.3 In standard terms (sample) | (d) with multiplicity one | `∫conj m_Λ(k)π(k)dk = υ⟨υ,·⟩/dim` ⇒ `‖m_Λ‖²c(x)c(b)` | holds |
| 6.1 In standard terms (sample) | (c), (d) | `π(e)π(y)ιv = 0` ⇒ span ⊥ image; `Re B(ιv, π(e)ιv) > 0` ⇒ `π(e) ≠ 0` | holds |
| 4.4 (c) In standard terms | Borel–Weil on `K_ℂ` | `∫⟨u,kυ⟩conj⟨υ,kυ⟩ = ⟨u,υ⟩/dim = ‖m_w‖²F(1)` | holds |
| Samples 2.1, 2.6, 3.3, 7.3 | untouched, not cited by changed text | not re-reviewed | outside this review |
| Samples 2.8, 4.3 | used by 9.4 (a), 9.2, 9.3 (b) | kernel identity and 4.3 (c) applied as stated (rows above) | consistent |
| 9.4 (a), (b) against RowTowerAndRallisIdentities §5.2a | `σ = π_λ`, `w = υ_λ` | `e_σ = d·conj⟨υ, π_λ(g)υ⟩ = deg_λ·conj c_λ = e_λ`; `e_λ ∈ L¹` (5.4 (c)); same projection | C04 |
| Headline 6.2 (a), `Suggested.lean` (unchanged) | trivial group; compact `G` | hypotheses force `H` unbounded along `r^k`: empty for compact `G`; conclusion not among hypotheses | matches 6.2 (a) |

- Source locators checked against the text: 1 (Gan–Gross–Prasad, arXiv v1, §12, p. 44, lines 1565–1610 of the extraction: the Bessel subgroup `N ⋊ G(W)` and its character, as used in the paragraph of 2.5 and in GanGrossPrasadUnitaryGroups §1.2). The others are under Not verifiable.
- Library declarations: the changed text names none; `Suggested.lean` is unchanged, and `lake env lean` on it gives one warning, `declaration uses sorry` at 55:8. Its one theorem was not probed with tactics again: it is unchanged, and its hypotheses do not contain its conclusion.
- Cross-roadmap citations resolved on `main` (14 sections): AutomorphicFormsOnReductiveGroups §§2.1, 2.2, 2.4; VonNeumannAlgebras Layer 9; EndoscopicTransferAndUnitaryTraceComparison §2.3 (b), (c); RepresentationTheory/LieGroups §§8.3, 8.5, 8.6; AutomorphicBundles §§0.5, 0.8; DiscreteSeriesCoefficientsAndAutomorphicMetrics §§2.4a, 6.8, 8.3 and its conventions for sign vectors; GanGrossPrasadUnitaryGroups §1.2.
- Cross-roadmap citations resolved at this head (8 sections): WeilRepresentationsOnBanachSpacesOfData §§2.2 (d), 2.4 (b), 6.2 (b), 10.3, 10.7 (d); AdelicUnitaryGroupsAndAlgebraicModularForms §§5.1, 5.2–5.4, 8.5 (changed since the previous review; still as cited).
- Consumers of Layer 9 at this head (AdelicUnitaryGroups 8.5, ThetaLiftChains, SecondMoments, WeilRepresentations §§10.8 on) all resolve; no section of WeilRepresentations that 9.9 needs cites Layer 9, so there is no cycle between sections.
- Record kept: 0 headings removed, 0 layer ids changed; the 41 deleted lines are reworded overview, Origin and remark lines, and no statement or Check is removed. No *Needs:* line of Layers 1–8 cites Layer 9.
- Dependency check: `depcheck: 44 roadmaps, 369 edges, 0 problem(s)`.
- Automatic checks: all passed on this head.

Overlap check: read DiscreteSeriesCoefficientsAndAutomorphicMetrics, ThetaKernelsForUnitaryDualPairs, BesselPoincareSeriesAndGramBounds, ThetaLiftsForDefiniteUnitaryGroups, RowTowerAndRallisIdentities, PairsOfFramesAtOnePlace, SecondMomentsOfPoincareSeries, RemainingAndMainTermsOfSecondMoments. DiscreteSeriesCoefficients owns the formula of §2.4a, the lowest-weight description of §6.8 and the formal degree of §8.3; Layer 9 cites them and owns only the comparisons with `c_λ`. ThetaKernels §3.46a owns the archimedean correspondence for Li's data in the standard Fock model; 9.9 states, for the route's oscillator pairs and matching parameters, a decomposition derived from 8.6 and declines to compare the parametrisations: distinct statements, one owner each. RowTowerAndRallisIdentities §5.2a owns the projector of an integrable discrete series in general; 9.4 (a), (b) is its case for `π_λ`, proved independently, and should cite it (C04). BesselPoincareSeriesAndGramBounds §5.15a (relative Schur orthogonality) and ThetaLiftsForDefiniteUnitaryGroups share nothing with Layer 9. The three ShortGRH roadmaps consume 1.1 (e) and Layer 5 and state no comparison of the kind of 9.10 or 9.3. No object has two owners.

Source independence: changed passages only; 1 passage (the In standard terms paragraph of 2.5) compared with 1 source (Gan–Gross–Prasad, arXiv v1, §12), none shared. The published sources on Layer 9's Origin lines could not be read, so no further passage could be compared. Largest share of pointers: `[ShortProof]`, 46 pointer lines, all in Layers 1–8; among published sources Siegel 1935 and Flensted-Jensen 1980 are named most. Contents: the added Layer 9 has one comparison section per object of Layers 1–8, ordered by its own *Needs:* lines (9.2 before 9.3 before 9.4–9.9), and follows no source's table of contents: independent.

Research link: Layer 9 identifies Flensted-Jensen's `c_λ` (Flensted-Jensen 1980; Sun 2007) with the lowest-`K`-type coefficient of Harish-Chandra's discrete series of `U(p, q)`, with its formal degree and character (Harish-Chandra 1966), the cusp condition (Godement 1947; Wallach 1988) and the theta correspondence of discrete series (Li 1990); it rests on the README's Origin lines.

## Not verifiable

- Flensted-Jensen, Ann. of Math. 111 (1980) (9.3 Origin): paywalled publisher; no open copy through the sources service.
- Sun, Compositio Math. 143 (2007), Thm 1.1 (9.3 Origin): the service found only the publisher's landing page, on a host it does not classify.
- Harish-Chandra, Acta Math. 116 (1966), Thm 16 (7.4, 9.5): the DOI is a paywalled publisher's; the open-archive page refused the request.
- Weil, Acta Math. 113 (1965), no. 6 (1.6, 3.7, 9.10): the DOI resolves to a paywalled publisher.
- Knapp (1986), Thm 12.7, Ch. VI and ch. IX; Wallach (1988), ch. 7: books with no legal open copy.
- Godement, C. R. Acad. Sci. Paris 225 (1947), and Li, Duke Math. J. 61 (1990) (9.7, 9.9): no legal copy reached.

## Source issues

- none

## For the human reviewers

- Not tested: the published sources of Layer 9's Origin lines (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Godement 1947, Li 1990, Weil 1965) could not be read legally, so wording and arrangement were not compared with them.
- Scope: the README's untouched opening (lines 3–6) states a route to the Riemann hypothesis for Dirichlet L-functions following `[ShortProof]`, a formal development in a GitHub repository (References). Layer 9 compares that route's objects with refereed theory.
