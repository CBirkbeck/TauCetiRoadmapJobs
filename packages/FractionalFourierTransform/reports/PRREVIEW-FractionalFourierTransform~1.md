# Review of FractionalFourierTransform (pull request #3283 at 403475a)
**Verdict:** needs changes

**Summary.** Changes are needed for one reason of ownership, not of mathematics: the time-frequency shifts `M_ξ T_x` and the Wigner distribution on `L²(ℝ)` that Layer 3 defines are, with the same formulas, TimeFrequencyAnalysis §1.1 and §2.2 on main, and the roadmap neither cites nor mentions that roadmap. Every statement was recomputed (group, spectrum, projections, generator, rotation relations, kernel with its branch, covariance phase, Wigner rotation) and none was found false; the file elaborates with `sorry` as its only warning and no theorem closes in one tactic. There are four small corrections and two format notes, none blocking; one licence point is left to the human reviewers.

## R01 (P2) — The time-frequency shifts and the Wigner distribution of Layer 3 are owned by TimeFrequencyAnalysis on main, and are defined here a second time without a citation

An implementer of 3.2 and 3.3 would build a second shift operator and a second Wigner distribution on `L²(ℝ)`, with their own integrability and representative-independence lemmas, beside the ones main already plans (and Tau Ceti partly has), and a later reader would have two owners for one object.

TimeFrequencyAnalysis (on main; `TauCetiRoadmap/TimeFrequencyAnalysis/README.md`) defines in §1.1 `shift`, `π(x, ω) f(t) = e(t·ω) f(t − x)` with `e(s) = exp(2πis)`, on `L²(E)` for a finite-dimensional real inner-product space `E`, and in §2.2 `wigner`, `W(f,g)(q,p) = ∫ f(q + t/2) conj(g(q − t/2)) e(−t·p) dt`, with absolute integrability for each point, independence of representatives, the identity `W(f,g)(q,p) = 2^d e(2q·p) V_(Pg) f(2q, 2p)` and the covariance `W(π(z)f, π(z)g)(w) = W(f,g)(w − z)`. At `E = ℝ`, `g = f` these are exactly this roadmap's `timeFrequencyShift` (Conventions, lines 77–79; 3.2, line 370) and `wignerDistribution` (line 79; 3.3, line 403); the Conventions sentence on integrability and representatives (lines 80–82), the Grossmann–Royer form in the route of 3.3 (lines 408–410) and the Example of Layer 3 (lines 431–432) restate §2.2's items. The Scope section's list of related roadmaps on main (lines 460–467) names SpecialFunctionsGroupModels, MetaplecticAutomorphicForms and SpecialFunctionsAffineHeisenbergGroups, and not this one. (TimeFrequencyAnalysis reached main after this branch was cut, so the survey could not have seen it.)

The smallest change: say in the Conventions bullet and in 3.2 and 3.3 that `M_ξ T_x` is TimeFrequencyAnalysis §1.1's `π(x, ξ)` and `W f` is its §2.2 `W(f, f)`, both at `E = ℝ`; cite §2.2 for the integrability, the independence of representatives, the midpoint (Grossmann–Royer) identity and the covariance instead of deriving them; add `TimeFrequencyAnalysis §1.1` to the *Needs:* of 3.2 and `TimeFrequencyAnalysis §§1.1 and 2.2` to that of 3.3, a `### From TauCetiRoadmap.TimeFrequencyAnalysis` entry to the supplier contracts, and the roadmap to the Scope section. The two definitions of `Suggested.lean` can stay as the simple pointwise definitions its headlines need (TimeFrequencyAnalysis's Lean carriers rest on Tau Ceti's Schrödinger representation modules, which the pin of this branch does not have), with docstrings saying whose objects they are. The statements 3.2 and 3.3 themselves (covariance under `F_α`, rotation of `W`) are not in TimeFrequencyAnalysis and remain this roadmap's.

## C01 — The seminorm bound cited as "QuantumHarmonicOscillator 4.0 `exists_seminorm_hermiteSchwartzMap_le`" is not that roadmap's declaration: its 4.0 cites Tau Ceti for it

A reader who looks for `exists_seminorm_hermiteSchwartzMap_le` in QuantumHarmonicOscillator finds no such declaration: at the head of its pull request, §4.0 says the polynomial growth "is in Tau Ceti … and is cited here, not restated", as `TauCeti.exists_seminorm_hermiteSchwartzMap_le` (`TauCeti/Analysis/SpecialFunctions/Hermite/Function/Schwartz/Seminorm.lean`), and its `Suggested.lean` declares for 4.0 only `hasSum_hermiteSchwartzMap_expansion`. The places are the route of 2.1 (ii) (lines 214–215), its *Needs:* (line 231), "Stated by QuantumHarmonicOscillator … (4.0)" in the Scope section (lines 453–454) and the contract entry for 4.0 (lines 513–515). The Tau Ceti declaration is at the pin of main but not at the pin of this branch (which has no `Hermite/Function/Schwartz/` directory).

Would cite the Tau Ceti declaration by its full name in 2.1 and in `### From Tau Ceti` once the branch is on main's pin (2.1 then needs nothing from an unmerged roadmap), or, until then, write "QuantumHarmonicOscillator §4.0, which cites Tau Ceti's `TauCeti.exists_seminorm_hermiteSchwartzMap_le`", and change "Stated by" accordingly.

## C02 — The rotation relations as printed in Bultheel–Martínez §5 are not the relations of 2.3

2.3 says the source "state[s] the relations in the angular convention" (lines 267–268). The display on p. 207 has `F^a` on the left of `U`, `D` and the rotated pair on its left side of `F^a`, that is `F^a U = (U cos α + D sin α) F^a`; at `α = π/2` this reads `F U = D F`, whereas the sentence just above it in the source has `U F = F D`, and the correct angular relation is `F U = −D F`. The README's relation `Q F_α = F_α(Q cos α + P sin α)` is the right one (at `π/2`: `Q 𝓕 = 𝓕 P`, which is `Real.fourier_deriv`). Would say so in the parenthesis, for example "state the rotation of `U`, `D` in the angular convention, with the operators composed in the opposite order in the display; the form consistent with their `UF = FD` is proved here".

## C03 — `metadata.toml` has no `core = true`

The roadmap is analysis (`topic = "math.CA"`), which the repository's filing rules class as core; without the key, workers that choose core roadmaps pass it over. Add the line `core = true` after the topic.

## C04 — The description predates two facts of the head's surroundings

"4.0 `exists_seminorm_hermiteSchwartzMap_le` (2.1)" under **Builds on** names a declaration QuantumHarmonicOscillator does not have (C01); and the survey sentence "the roadmaps on main (… the Wigner and time-frequency vocabulary)" was true before TimeFrequencyAnalysis reached main and now leaves out the owner of two of Layer 3's objects (R01). After the repair, the text that would be right lists TimeFrequencyAnalysis §§1.1 and 2.2 under **Builds on**, and gives the seminorm bound as Tau Ceti's.

## N01 — Supplier sections on the *Needs:* lines carry no section sign

`QuantumHarmonicOscillator 4.0`, `4.1`, `4.2` on the *Needs:* lines of 2.1, 2.3 and 3.1 and in the Dependencies of Layer 3 would be `QuantumHarmonicOscillator §4.0` and so on, the form the repository's tools read reliably. Layer 2's Dependencies line does not mention that 2.1 and 2.3 need QuantumHarmonicOscillator; and the *Needs:* of 3.3 carries a remark ("for the unitarity pattern") on `MeasureTheory.Lp.inner_fourier_eq`, which the route does not use.

## N02 — 1.2 and 3.2 give no locator, and the uniqueness in 2.3 has one available

1.2 and 3.2 say only "Proved here". For 2.3 and the "rotation by `−α`" of the Summary, Toft–Bhimani–Manna, Remark 1.10, p. 16 (already in the references' range §1.7, pp. 15–16) states that conjugating the observables by the rotation of angle `−ϱπ/2` determines `F_ϱ`; for 3.2, MetaplecticAutomorphicForms §1.3 is the same covariance in Weyl form.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Conventions: `Q`, `P`, `N` | `Φ₀`; commutator; `𝓕` rules | `PQ − QP = −i/2π`; `𝓕P = Q𝓕`, `𝓕Q = −P𝓕`; `a†a = π(Q²+P²) − ½`; `NΦ₀ = (½−πx²+πx²−½)Φ₀ = 0` | holds | none |
| Conventions: ladder vs Tau Ceti | `mul_sub_invScale_deriv_twoPiHermiteFunction` | `a† = (√π/s)(s x − s⁻¹ d)`, `s = √(2π)`: `(1/√2)√(2(n+1)) = √(n+1)` | holds | none |
| Conventions: dilation `D` | `Q`, `P` under `D` | `D⁻¹QD = Q₁/√(2π)`, `D⁻¹PD = P₁/√(2π)`; `e^{iα/2} D U D⁻¹ Φₙ = e^{−iαn} Φₙ` | holds | none |
| 1.1 group, special angles | `α = π/2, π`; norm continuity | `e^{−iπn/2} = (−i)ⁿ`; `e^{−iπn} = (−1)ⁿ`; step `≤ π` lands in `[π/2, 3π/2]`, so `‖F_α − 1‖ ≥ √2` | holds | none |
| 1.2 spectrum, eigenspaces | `α = π/2, 2π/3, 1`; `c = 2`; empty index set | `{1,−i,−1,i}`; cube roots; `n = 1` only; `span ∅` closure `= ⊥`, `2 ∉` closure of circle points | holds | none |
| 1.3 projections | `k, n < 8`; variant `(−i)^{kj}` | `¼Σ(iᵏ(−i)ⁿ)ʲ = [n ≡ k mod 4]`; variant selects `n + k ≡ 0`, kills `Φ₁` at `k = 1` | holds | none |
| 2.1 Schwartz invariance | seminorm scaling; `L²` bound; wrong constant | `p_{k,m}(Φₙ) = (2π)^{1/4+(m−k)/2} p_{k,m}(hₙ)`; `∫(1+x²)⁻² = π/2`; `(2π)⁻¹` gives `(½ − πx²)Φ₀` | holds | C01 |
| 2.2 generator | `ψ = Φₙ`; bound | `d/dβ e^{−iβn} = −in e^{−iαn}`; `|(e^{−itn}−1)/t + in| ≤ 2n`; `D⁻¹ND = H − ½` | holds | none |
| 2.3 characterisation | `α = π/2`; `Φ₀` with wrong sign; `U = 0`, `2F_α`, `1` | `Q𝓕 = 𝓕P`, `P𝓕 = −𝓕Q`; wrong sign gives `e^{−2iα}` factor; `aU = e^{−iα}Ua`; `c = 0` allowed | holds | C02, N02 |
| 3.1 kernel | `Φ₀`, `Φ₁` all `sin α ≠ 0`; `α = π/2`; `(π,2π)`; `sin α = 0` | Gaussian integral gives `Φ₀`, `e^{−iα}Φ₁`; `K = e^{−2πixy}`; `K_{α−π}(x,−y) = K_α(x,y)`; junk kernel `1` | holds | none |
| 3.1 branch | `α ∈ (0,π)`, `(−π,0)` | `1 − i cot α = e^{i(α−π/2)}/sin α`, arg in `(−π/2, π/2)`; equals `√(2π) C_α` of Bultheel–Martínez p. 206 | holds | none |
| 3.2 covariance phase | relations for `V`; coherent state; `α = π/2, π`; `x = ξ = ½` | `ag = √π(x+iξ)g`; `d₀ = e^{iπxξ − π(x²+ξ²)/2}`; phase `e^{2πixξ}` matches direct `𝓕` computation; `1` at `π`; `i` | holds | R01, N02 |
| 3.3 Wigner rotation | `α = π/2`; `Φ₀`, `Φ₁`, `Φ₀+Φ₁`; marginal | `W(𝓕f)(ξ,−x) = Wf(x,ξ)`; `2e^{−2πr²}`; `2(4πr²−1)e^{−2πr²}`; `8(πr²+√π x)e^{−2πr²}`; `√2 e^{−2πx²}` | holds | R01 |
| 3.3 Grossmann–Royer | `s = x − t/2`; `Π = T R T⁻¹` | `Wf = 2⟪f, Πf⟫`, `Πf(s) = e^{4πiξ(s−x)} f(2x−s)` both ways | holds | R01 |
| Relations to other roadmaps | SpecialFunctionsGroupModels §2.5 at `(−x, 2πξ, 0)`; Fock rotation | `fourier_schrodinger` gives `e^{2πixξ} e^{−2πixη} 𝓕f(η−ξ)`; `ζⁿ ↦ e^{−iαn}ζⁿ` is `R(−α)` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | QuantumHarmonicOscillator 4.0 | yes, at the head of its open pull request | yes, as a cited Tau Ceti fact, not as its own declaration | C01 |
| 2.3 | QuantumHarmonicOscillator 4.2 | yes, same head | yes: `heisenberg_rotation`, real `t`, `Q = x`, `P = −i d/dx`, same sign | unmerged supplier, named in the description |
| 3.1 | QuantumHarmonicOscillator 4.1 | yes, same head | yes: `propagator_eq_mehlerPropagatorKernel`, `0 < t < π`, integrable `f ∈ L²`, the kernel quoted | unmerged supplier, named in the description |

- Source locators checked against the text: 13 (Bultheel–Martínez §3.1 pp. 203–204, (2), Theorem 3.1 pp. 205–206 with `C_α`, §5 p. 207, Theorem 5.1 p. 208 and its reference to Almeida; TBM (0.3)–(0.5) pp. 2–3, §1.7 pp. 15–16; NeytToft (1.11)–(1.14) p. 5, (2.2) p. 14, Proposition 2.1 p. 15, Proposition 4.1 p. 26).
- Library declarations opened at the pin: 24 (Tau Ceti `Hermite/Function/Fourier/Basic.lean`, `Fourier/HilbertBasis.lean`, `Function/Basic.lean`, `Function/Oscillator.lean`, `Normed/Lp/Diagonal/Basic.lean`, `Diagonal/Spectrum.lean`; Mathlib `Fourier/LpSpace.lean`, `FourierTransformDeriv.lean`, `AddCircle/DenseSubgroup.lean`, `SchwartzSpace/Basic.lean`, Gaussian integral, measure lemmas); all exist with the statements used.
- Cross-roadmap citations resolved: 3 supplier citations (table above) and 5 relation citations on main (SpecialFunctionsGroupModels §2.5, SpecialFunctionsAffineHeisenbergGroups §§3.4 and 4.1, MetaplecticAutomorphicForms §§0.18, 1.3, 1.4).
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 91 roadmaps, 372 edges, 0 problem(s)`. The section check is unavailable in this checkout.
- Elaboration: `Suggested.lean` elaborates, 9 `sorry` warnings and no other; `#check @name` for all 18 declarations compared with the README, nothing dropped. One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 9 theorems: none closes.
- Downstream use: kernel theorem (3.1), 5 clauses: `F_α` → 1.1; `sin α ≠ 0`, principal root → Conventions and `fractionalFourierKernel`; `f ∈ L¹ ∩ L²` → Mathlib `Integrable`, `Lp`; angles in `(0, π)` → QuantumHarmonicOscillator 4.1; other angles → 1.1 (parity, period).
- Downstream use: rotation of the Wigner distribution (3.3), 4 clauses: `F_α` → 1.1; `W` → TimeFrequencyAnalysis §2.2 (R01; here `wignerDistribution`); covariance → 3.2; `R = F_π` → 1.1. Characterisation (2.3), 4 clauses: `Q`, `P` → 2.2; Schwartz invariance → 2.1; converse → QuantumHarmonicOscillator 4.2; ladder identities → Tau Ceti.
- Filed text: none found.

Overlap check: read QuantumHarmonicOscillator, SegalBargmannSpaceAndCoherentStates, TimeFrequencyAnalysis, SpecialFunctionsAffineHeisenbergGroups; time-frequency shifts and the Wigner distribution: owner TimeFrequencyAnalysis §§1.1, 2.2 (R01); `e^{−itH}`, its Mehler kernel and Heisenberg rotation: owner QuantumHarmonicOscillator Layer 4 (cited); the Fock-space rotation: owner SpecialFunctionsAffineHeisenbergGroups §4.1 (cited for the relation); nothing shared with SegalBargmannSpaceAndCoherentStates.

Source independence: 9 passages compared with 3 sources (the definition of 1.1, the generator of 2.2, the relations of 2.3, the kernel statement and its Checks, 3.3, 2.1, two docstrings), none shared beyond formulas; largest share Bultheel–Martínez, 6 of 11 locators; contents compared with Bultheel–Martínez (§§1–9): independent (its §3.2 kernel precedes its §5 rotation and Wigner section; here the kernel follows the rotation, and Layers 1–2 have no counterpart sections).

Research link: the README's sources: the kernel and mapping properties are the starting point of Toft–Bhimani–Manna (arXiv 2021/2023) on harmonic oscillator propagators on modulation spaces and of Neyt–Toft (arXiv 2026) on fractional symplectic Fourier transforms; 2.3 and 3.2 are the rotation subgroup of the metaplectic representation (MetaplecticAutomorphicForms §1.3).

Scope: mainstream mathematics — headline targets (spectral definition, kernel, Wigner rotation) are in Bultheel–Martínez, Cubo 7 (2005) no. 2, 201–221, venue read from the article's first page and the journal's site; kernel also in two arXiv preprints of Toft and coauthors; no cited manuscript or repository is the pull request author's.

## Filed text

Filed text: none found.

## Not verifiable

- The section check: unavailable in this checkout, not run.
- Condon (1937), Namias (1980) and Almeida (1994): not read; the README cites them for attribution only and no locator rests on them.
- QuantumHarmonicOscillator 4.0–4.2 were read at the head of that roadmap's open pull request; they are not on main, so the three citations hold only once it merges.
- Bultheel–Martínez was read at the journal's own site; the sources service does not classify that host, so the text is not in the sources cache.

## Source issues

- **Error** in Bultheel–Martínez at §5, first display, printed page 207: the source says `F^a` applied after `U`, `D` equals the rotated pair `U cos α + D sin α`, `−U sin α + D cos α` applied after `F^a`; it should be `U`, `D` applied after `F^a` equal to `F^a` applied after the rotated pair (as its own `UF = FD` requires); affects nothing.

## For the human reviewers

- Licence: Bultheel–Martínez (Cubo 7 (2005)) was read at the journal's site, which shows a CC BY-NC 4.0 badge; the sources service does not classify the host, and the folder has no `sources.toml`.
