# Review of HolomorphicDiscreteSeriesOfUnitaryGroups (pull request #3298 at 6ebb936)
Folder: `TauCetiRoadmap/ShortGRH/HolomorphicDiscreteSeriesOfUnitaryGroups/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 742 changed lines since `30bd232`. I checked the new Layer 9 (9.1–9.10) and the twenty new "In standard terms" paragraphs against the definitions and results of Layers 1–8, recomputing each proof route, and found no false or unsupported statement. Every layer and item of the README on `main` is kept under its id, and every supplier section Layer 9 cites exists on `main` (or at this head) and says what is claimed. Accepted, with three small corrections and two format notes, none blocking: the exponents in the closing paragraph of 9.9 are off by `|R|` when read with the Fock datum's shifts, the module docstring of `Suggested.lean` does not mention Layer 9, and the description does not name the suppliers Layer 9 adds. Two points are left for the human reviewers: the unread sources, and the scope of the family's premise.

## C01 — In the closing paragraph of 9.9 the determinant exponents are those of WeilRepresentationsOnBanachSpacesOfData §2.4 (b), not the shifts of the Fock datum `T` in the statement; read with `T`'s shifts, the second twist and the second weight are off by `|R|`

Section 9.9 fixes an oscillator pair for a Fock datum `T = (σ, γ, γ′)` (8.1 (a)). A reader will therefore take "twisted by `det^γ` and `det^{γ′}`" (line 2484) and "`γ`, `−γ′` the weights of the two characters" (lines 2488–2489) with `T`'s `γ′`, and then match parameters (8.1 (c), `ξ′_c = λ′_c − γ′ + n/2`) with the wrong column shift. Here is the computation. On the diagonal, the column action of 8.1 (b) is `−Σ_r B_{ra}A_{ra} + γ′ = −Σ_r A_{ra}B_{ra} + γ′ − |R|`, because `B_{ra}A_{ra} = A_{ra}B_{ra} + 1` for either sign of `η_{ra}`. The derivative of `π′(g) = det(g)^{γ′}·ω_η(x ↦ xg⁻¹)` in §2.4 (b) is `−Σ_r A_{ra}B_{ra} + γ′`. With one row and one column, both of sign `+1`, the two give `γ′ − 1` and `γ′` on the vacuum. So the pair of §2.4 (b) with exponents `(γ, γ′)` is an oscillator pair for `(1, γ, γ′ + |R|)`. This agrees with this roadmap's own 8.2 (a), whose column shift is `n′ − γ′` (`n′ = |R|` there), and with the coefficient formula of WeilRepresentationsOnBanachSpacesOfData §6.2 (b).

The smallest repair is either of two:
- write "twisted by `det^γ` and `det^{γ′−|R|}`" and "`γ` and `|R| − γ′` the weights of the two characters";
- or say that `γ`, `γ′` in this paragraph are the exponents of §2.4 (b), and that the pair is then one for the datum `(1, γ, γ′ + |R|)`.

## C02 — The module docstring of `Suggested.lean` lists "the headline theorems that the overview of the README singles out" but does not mention Layer 9, which the overview now presents as the roadmap's results on the standard objects

The overview now leads with the Layer 9 statements:
- `c_λ` is the lowest-`K`-type coefficient of `π_λ` (9.3);
- `π(e_λ)` cuts out the lowest-`K`-type vectors of the `π_λ`-isotypic part (9.4);
- the formal degree and character of `π_λ` (9.5);
- the cusp condition for the coefficients of `π_λ` (9.7);
- the decomposition of the Fock space (9.9).

The docstring's list of headlines, and its paragraph on what is not statable at the pins, were written for Layers 1–8. A reader comparing the two cannot tell whether these statements were considered. One sentence would fix it: none of 9.3–9.9 is statable at the pins, since the pinned libraries have neither the discrete series `π_λ` nor `c_λ`. Since this pull request otherwise leaves `Suggested.lean` alone, the sentence could equally go in a later revision.

## C03 — The description does not name the suppliers this roadmap gains

The description says each comparison section rests "on the general roadmaps that own the standard object", but it names none of them. For this roadmap, Layer 9's *Needs:* lines add the following suppliers:
- AutomorphicFormsOnReductiveGroups §§2.1, 2.2, 2.4;
- VonNeumannAlgebras Layer 9;
- EndoscopicTransferAndUnitaryTraceComparison §2.3;
- RepresentationTheory/LieGroups §§8.3, 8.5, 8.6;
- AutomorphicBundles §§0.5, 0.8;
- DiscreteSeriesCoefficientsAndAutomorphicMetrics §§2.4a, 6.8, 8.3 (cited on `main` only in remarks, now a *Needs:* supplier).

A line per roadmap in the "Roadmaps" list, or one sentence for this one, would let reviewers of those roadmaps see their new consumers.

## N01 — The overview's list of what Layer 9 cites (line 71), and "Results taken from other roadmaps", omit DiscreteSeriesCoefficientsAndAutomorphicMetrics (§2.4a (b) for 9.3 (e), §8.3 for 9.5, §6.8 for 9.8), which Layer 9's *Needs:* lines cite. The list of results taken also omits the new WeilRepresentationsOnBanachSpacesOfData §§10.3, 10.7 (d), cited for 9.9.

## N02 — The *Needs:* line of 9.4 (line 2284) omits 5.3. Its proof route uses `e_λ(1) = deg_λ` and `c_λ(x⁻¹) = conj c_λ(x)` (5.3 (a), (c)) to write `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 9.1 Hilbert completion | `U(J)`, `J` indefinite; exponent `0` | `g⁻¹ = Jg*J` ⇒ `‖g⁻¹‖ = ‖g‖ ≥ 1`, so `f‖g‖^A` integrable ⇒ `f` integrable; `B(y,y) ≤ c‖y‖²` gives continuity in `ℋ_B` | holds |
| 9.2 (a) `m_ν = ⟨υ_ν, k·υ_ν⟩` | `n = 1`; `U(2)`, `ν = (1,0)` | `m_ν(g) = g^ν`, `V_ν = ℂ`; `m_{(1,0)} = g₁₁ = ⟨e₁, ke₁⟩` | holds |
| 9.2 (b), (c) | `U(2)`, `ν = (1,0)` | `∫|k₁₁|² = 1/2 = 1/dim`; `∫⟨yυ, kyυ⟩dy = tr k/dim`, times `dim` gives `χ_ν = tr` | holds |
| 9.3 setup: `Λ` | general `l` with a gap | `l_a + 2ρ_a ≡ 2(n−1)` ⇒ `Λ ∈ ℤ^n`; `⟨Λ, α^∨⟩ = ⟨λ, α^∨⟩ − 1 ≥ 0` on compact simple `α`; `Λ = λ + ρ_n − ρ_c` | matches AutomorphicForms §2.4 |
| 9.3 (b) infinitesimal character | Casimir on the Verma module `M(λ−ρ)` | `Ω = |μ+ρ|² − |ρ|²` at `μ = λ − ρ` gives `κ_λ`, equal to 5.2 (d) | holds |
| 9.3 (a), (c) | proof route | `R(e_λ)R(g)R(e_λ) = c_λ(g)R(e_λ)` ⇒ image `ℂυ`; `deg_λ∫‖P_νR(g)υ‖² = dim P_νℋ_λ = m·dim V_ν` | holds |
| 9.3 (d) | permuted parameter `μ = wλ` | `β = ν − ν′` in the cone, `⟨ν′, β⟩ ≥ 0`, `|ν| = |ν′|` ⇒ `β = 0` ⇒ `μ = λ` | holds |
| 9.3 (e) | `l` decreasing; positive definite `z` | `det z = 1`, `det z_{I^c} = det z_I`; `1/m_{−(λ+ρ)}(z) = ∏Δ_i^{−(λ_i−λ_{i+1}+1)}`, which is DiscreteSeriesCoefficients `Φ_λ` | holds |
| large gap ⇒ gap of (e) | `q₀ ≤ n/2` | `120n(n/2)^{3/2} ≈ 42.4n^{5/2} ≤ 500n³` | holds |
| 9.3 compact case | `p = n` | `c_λ(g) = Ξ_l(g,1) = ⟨υ, gυ⟩`, `π_λ = V_{λ−ρ}`, `Λ = λ − ρ` | consistent |
| 9.4 (a) | substitution `y = gxh` | `∫e(g)e(x⁻¹g⁻¹y) = (e(x⁻¹)/e(1))e(y)`; `e_λ(x⁻¹)/e_λ(1) = c_λ(x)`; `⟨v, π(e)v⟩ = deg∫|c|²‖v‖² = ‖v‖²` | holds |
| 9.4 (b)–(d) | `n = 1`, `G = U(1)` | `π(e_λ)` is the projection onto the `g^λ`-eigenspace; `S*T = ⟨Sυ, Tυ⟩` by Schur; contraction by `⟨w,·⟩` gives (d) | holds |
| 9.5 (a), (b) | DiscreteSeriesCoefficients §8.3 | `∏⟨ρ, α^∨⟩ = ∏_{i<n} i!`; both measures give `dim(λ)` ⇒ `μ^c` is the compact-dual normalisation | holds |
| 9.5 (c) | `Σ_σ` over `S_n` | `Σ_σ ch(x∘σ) = (−1)^{pq}·#W_K·χ_{λ−ρ}(x)`; with `q_ε = pq` this is 7.4 (b); compact case `∫e_λ(g⁻¹tg) = conj χ(t)` | holds |
| 9.6 | Casimir at `g = 1` | `c·B(ιv,ιv) = κ_λ·B(ιv,ιv)`, `B > 0` ⇒ `c = κ_λ`; exponent `0` ≤ `A` as `‖g‖ ≥ 1` | holds |
| 9.7 | `H = log‖g⁻¹A_X‖`, `ℓ = log‖g‖` | `|H(xg)−H(x)| ≤ ℓ(g)`; `H(rg) = H(g) − log c`; `500n³ > 8n²`; `N_{X₁} ⊆ N_P`; `q₀ = 0`: no isotropic `X`, vacuous | holds |
| 9.8 (a) | tangent spaces | `M₋ − JM₋*J ∈ 𝔲(J)`, remainder in `Lie B_o` ⇒ `G·B_o` open | holds |
| 9.8 (b) | `GL₂`, `u = (0,1)`, not dominant | only solution `0`; `Ψ(xp) = Ψ(x)∘p = ρ*(p)⁻¹Ψ(x)` matches AutomorphicBundles §0.8 | holds |
| 9.8 (c) | indices `+` first, positions | `2(Λ−w)_i = (n+1−2i)+(n+1−2q−2i)−2(p+1−2i) = 0`; `−` block likewise 0; `E_ij`, `i∈+`, `j∈−` span `𝔭⁻` | holds |
| 9.9 (a)–(c) | gaps | `500(n+n′)³ = 500n³ + A`, `A ≥ 1500n²n′ ≥ nn′`; polynomial vectors dense ⇒ `π(e_λ)ℋ ≅ π_{λ′}` | holds |
| 9.9 closing paragraph | one row, one column, sign `+1` | column action on vacuum `γ′ − 1`; derivative of the §2.4 (b) `π′` gives `γ′` | C01 |
| 9.10 (a) | `dim B = 0`; `f ∈ C_c` | `𝔪₀` = Lebesgue; `∫f dl ≤ C_δ → ∫f d𝔪_b`; monotone convergence gives `l(U) ≤ 𝔪_b(U)` | holds |
| 9.10 (b) | 1.3 (b) with `K·1_{Gram⁻¹S}` | `Gram(γσ(T)) = T`; `σ(J) = 1` ⇒ `𝔪_J = (vol U(r)/2^r)μ^c_J` | holds |
| In standard terms 5.3 (c) | contragredient | `Θ_λ(t⁻¹) = Θ_{−λ}(t)`: Weyl denominator sign flips with the positive system | holds |
| In standard terms 8.2 | rows `T` (`l′`), columns `S` (`−l`) | matching `ξ_r = −ξ′_c` ⇔ `ℓ′_r = ℓ_c` with column shift `n′ − γ′` | holds |
| In standard terms 2.5 | Bessel functional `ℓ` | `W(ny) = ψ_∞(σ(n))W(y)`, `W(ι(h)y) = π_K(h)W(y)`; GGP §12 p. 44, `dim W^⊥ = 2ϱ+1` odd | holds |
| In standard terms 4.4 (c) | Borel–Weil on `K_ℂ` | `F|_K = ⟨u, kυ⟩` ⇒ `∫F·conj m_w = ⟨u,υ⟩/dim = ‖m_w‖²F(1)` | holds |
| Sample 1.2 | used by 9.3 (e) | 1.2 (b) covers conjugation by permutation matrices; no locator to check | holds |
| Sample 1.6 | In standard terms vs 9.10 (b) | (a) "≤ `(vol U(r)/2^r)μ^c_J`" equals "≤ `𝔪_J`" | consistent |
| Samples 2.3, 3.2, 5.1, 8.4 | untouched, not cited by changed text | no change | outside this review |
| Samples 4.1, 7.1, 7.4, 8.2 | In standard terms | `Λ` lowest `K`-type; `dim V_{λ−ρ} = dim(λ)`; 9.5 (b), (c); 8.2 row above | holds |
| Sample 5.2 | used by 9.3 (b) | 5.2 (a) with `a = a_{g₀}`, `ψ = 1/m_{−(λ+ρ)}`, `ψ(yb) = b^{λ+ρ}ψ(y)` | holds |
| Samples 6.2, 9.4, 9.7 | see rows above | 6.2 (b) gives `(xyx⁻¹, 1+c) ∈ D` | holds |
| Headline 6.2 (a), `Suggested.lean` (unchanged) | signature vs README | idempotent kernel, `H`, `ℓ`, `D`, `f` hypotheses match 6.2 (a) | matches |

- Source locators: 1 of the sampled locators could be read and checked (Gan–Gross–Prasad, arXiv v1, §12 p. 44, Bessel models in the hermitian case). The others are under Not verifiable.
- Library declarations: Layer 9 names none. `Suggested.lean` is unchanged; `lake env lean` on it gives one warning, `declaration uses sorry` at 55:8.
- Cross-roadmap citations resolved on `main`:
  - AutomorphicFormsOnReductiveGroups §2.1, §2.2 (irreducible unitary ⇒ irreducible Harish-Chandra module), §2.4 (parameters, `W_K`, `λ+ρ_n−ρ_c`);
  - VonNeumannAlgebras Layer 9;
  - EndoscopicTransfer §2.3 (b), (c), including `(−1)^{q(G)}Σ_{W_K}`;
  - RepresentationTheory/LieGroups §8.3 (`H⁰(E_χ)`: `f(gb) = χ(b)⁻¹f(g)`, `L_μ = E_{−μ}`), §8.5, §8.6;
  - AutomorphicBundles §0.5, §0.8;
  - DiscreteSeriesCoefficientsAndAutomorphicMetrics §2.4a, §6.8, §8.3 (also kept at the head of its open revision);
  - GanGrossPrasadUnitaryGroups §1.2; ClassicalGroups §§4.2, 5.1; CompactGroups §4.1.
- Cross-roadmap citations resolved at this head: WeilRepresentationsOnBanachSpacesOfData §§2.2 (d), 2.4 (b), 6.2 (b), 10.3, 10.7 (d); AdelicUnitaryGroups §§5.1, 8.5.
- Consumers of Layer 9 at this head: AdelicUnitaryGroups 8.5 (§§9.3, 9.4), ThetaLiftChains (§9.9), SecondMoments (§9.3), WeilRepresentations (§§9.4, 9.9). All resolve.
- Record kept: 0 headings removed and 0 layer ids changed. The 41 deleted lines are reworded overview and remark lines; no statement or Check is removed. No *Needs:* line of Layers 1–8 cites Layer 9.
- Dependency check: `depcheck: 45 roadmaps, 393 edges, 0 problem(s)`.
- Automatic checks: all passed on the worker's run; my rerun differed only as set aside below.

Overlap check: I read the scope of each of the following:
- DiscreteSeriesCoefficientsAndAutomorphicMetrics (on `main` and at its open head). It owns the formula of §2.4a, §6.8 and §8.3; Layer 9 cites them and owns only the comparisons with `c_λ`.
- ThetaKernelsForUnitaryDualPairs. §3.46a owns the archimedean correspondence in Li's parametrisation; 9.9 states, for the route's oscillator pairs, a decomposition derived from 8.6, and declines to compare parameters. These are distinct statements.
- PairsOfFramesAtOnePlace, SecondMomentsOfPoincareSeries and RemainingAndMainTermsOfSecondMoments. They consume 1.1 (e); none states a fibre-measure comparison like 9.10.
- BesselPoincareSeriesAndGramBounds, ThetaLiftsForDefiniteUnitaryGroups and RowTowerAndRallisIdentities: nothing shared.

So no object has two owners.

Source independence: changed passages only. 1 passage (the In standard terms paragraph of 2.5) was compared with 1 source (GGP arXiv v1 §12, p. 44); no wording is shared. The published sources on Layer 9's Origin lines could not be read legally, so no further passages could be compared. The largest share of pointers is `[ShortProof]`, the formal proof whose files the roadmap covers (52 pointers); among published sources the largest are Siegel 1935 (13 mentions) and Flensted-Jensen 1980 (11). Arrangement: the added Layer 9 has one comparison section per object of Layers 1–8, ordered by its own *Needs:* lines (9.2 before 9.3 before 9.4–9.9); it does not follow any source's contents. Independent.

Research link: Layer 9 identifies Flensted-Jensen's `c_λ` (Flensted-Jensen 1980; Sun 2007) with the lowest-`K`-type coefficient of Harish-Chandra's discrete series of `U(p, q)` (Harish-Chandra 1965–66), with its formal degree and character, with the cusp condition (Godement 1947; Wallach 1988), and with the local theta correspondence of discrete series (Li 1990). This rests on the README's Origin lines of 5.2–5.4, 6.2, 7.4, 8.6 and 9.3–9.9.

## Not verifiable

- Flensted-Jensen, Ann. of Math. 111 (1980) (9.3 Origin): paywalled publisher; no open copy offered by the sources service.
- Sun, Compositio Math. 143 (2007), Thm 1.1 (9.3 Origin): the service found only the publisher's landing page, on a host it does not classify.
- Harish-Chandra, Acta Math. 116 (1966), Thm 16 (7.4, 9.5): the DOI resolves to a paywalled publisher.
- Knapp (1986), Thm 12.7 and Ch. VI; Wallach (1988), ch. 7; Weyl (1939); Fulton–Harris (1991): books with no legal open copy.
- Godement, C. R. Acad. Sci. 225 (1947), and Li, Duke Math. J. 61 (1990) (9.7, 9.9): no legal copy reached.
- Weil, Acta Math. 113 (1965), no. 6 (1.6, 9.10): the DOI resolves to a paywalled publisher.

Automatic checks set aside as false positives: when run by hand without the pull request's list of its own folders, the check for changes outside the folder flagged the 21 sibling ShortGRH roadmap READMEs that this pull request also revises. These are the pull request's own folders, not edits outside it.

## Source issues

- none

## For the human reviewers

- Not tested: Layer 9's published sources (Flensted-Jensen 1980, Sun 2007, Harish-Chandra 1966, Godement 1947, Li 1990, Weil 1965) could not be read legally, so the wording and arrangement checks were not run against them.
- Scope: the README's untouched opening (lines 3–6) states a route to the Riemann hypothesis for Dirichlet L-functions following `[ShortProof]`, a formal development in a GitHub repository (References). Layer 9 compares that route's objects with refereed theory.
