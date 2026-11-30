# Review of FractionalFourierTransform (pull request #3283 at 403475a)

**Verdict:** accepted

**Summary.** Accepted: every statement of the three layers was recomputed (conventions, ladder and rotation relations, the branch of the kernel on `(0, π)`, `(π, 2π)` and negative angles, the covariance phase, the Wigner values) and none is false; all eleven source locators, the three QuantumHarmonicOscillator sections and every cited library name resolve, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (the cited source prints the rotation relations of 2.3 with the operators on the other side) and one format note, neither blocking. One licence question is left for the human reviewers.

## C01 — Bultheel–Martínez §5 prints the rotation relations with `F_α` on the other side, so the locator of 2.3 does not show the relations as stated here

A reader who opens the locator of 2.3 (README line 267, "Bultheel–Martínez §5, p. 207, state the relations in the angular convention") finds `F_a U = U_a F_a`, `F_a D = D_a F_a` with `U_a = U cos α + D sin α`. That is not the README's `Q U = U(Q cos α + P sin α)`, and as printed it is false: at `a = 1` it reads `F U = D F`, whereas `F(x f) = i (F f)′ = −D F f`, and it contradicts the source's own preceding sentence `U F = F D`. The README's order is the correct one: it gives `Q 𝓕 = 𝓕 P` and `P 𝓕 = −𝓕 Q` at `α = π/2`, and `F_α* Q F_α = Q cos α + P sin α` follows from `[N, Q] = −iP`, `[N, P] = iQ`.

The smallest change is a clause at the locator, for example: "state the relations in the angular convention, with `F_a` printed on the other side of each product; the order here is the one that reduces to `U F = F D` at `a = 1`".

## N01 — Two Mathlib names are written without their namespace

`Lp.compMeasurePreserving` and `Measure.measurePreserving_neg` (1.1, 3.2 and the Mathlib contracts) are `MeasureTheory.Lp.compMeasurePreserving` and `MeasureTheory.Measure.measurePreserving_neg`; the other Mathlib names are given in full, so a reader searching for these two finds them only after guessing the namespace.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Conventions: `Φ₀`, `PQ − QP`, `𝓕P = Q𝓕`, `𝓕Q = −P𝓕` | `Φ₀`; a Schwartz `ψ` | `(2π)^{1/4}π^{−1/4}e^{−πx²} = 2^{1/4}e^{−πx²}`; `[P,Q]ψ = −(i/2π)ψ`; `𝓕(ψ′) = 2πiξ𝓕ψ` gives `ξ𝓕ψ`; `𝓕(xψ) = (i/2π)(𝓕ψ)′` | true | none |
| Conventions: ladder and `N` | `Φ₀`, wrong constant `(2π)⁻¹` | `aΦ₀ = √π(x − x)Φ₀ = 0`; `√(2π)x − (2π)^{−1/2}d/dx = √2 a†`; `NΦ₀ = (−πx²+½+πx²−½)Φ₀ = 0`; variant gives `(½ − πx²)Φ₀` | true | none |
| 1.1 group, `F_{π/2} = 𝓕`, `F_π` = parity | `Φ₁`, multiplier `e^{+iαn}`, `α ∉ 2πℤ` | `e^{−iπ/2} = −i = (−i)¹`; variant gives `iΦ₁`; `e^{−iπn} = (−1)ⁿ`; some `nα ∈ [π/2, 3π/2]`, so `‖F_α − 1‖ ≥ √2` | true | none |
| 1.2 spectrum and eigenspaces | `α = π/2, 2π/3, 1, 0`; `c = 2` | `{1,−i,−1,i}`; cube roots; `e^{−in} = e^{−i}` only at `n = 1`; `α = 0`: spectrum `{1}`, eigenspace everything; `c = 2`: empty index set, span `0` | true | none |
| 1.3 `P_k = ¼Σ iᵏʲ𝓕ʲ` | `Φₙ`, variant `(−i)ᵏʲ` | multiplier `¼Σ(i^{k−n})ʲ = [n ≡ k mod 4]`; variant selects `n ≡ −k`, kills `Φ₁` at `k = 1` | true | none |
| 2.1 Schwartz invariance | route constants | `∫(1+x²)⁻²dx = π/2`; `p_{k,m}(Φₙ) = (2π)^{1/4+(m−k)/2}p_{k,m}(hₙ)` | true | none |
| 2.2 generator | `ψ = Φₙ`; dilation | `d/dβ e^{−iβn} = −in e^{−iαn}`; `|(e^{−itn}−1)/t + in| ≤ 2n`; `D⁻¹ND = ½(Q₁²+P₁²) − ½` | true | none |
| 2.3 rotation ⇔ `cF_α` | `α = π/2`; `U = 0`, `2F_α`, `1`; `k = 0` with `−sin α·P` | `(Q+iP)U = e^{−iα}U(Q+iP)`, `(Q−iP)U = e^{iα}U(Q−iP)`; wrong sign: right side `e^{−2iα}` × left; `U = 1` at `π/2` needs `QΦ₀ = PΦ₀`, false | true | none |
| 3.1 kernel, principal root | `α → 0⁺`, `π/2`, `(π,2π)`, `(−π,0)`, `sin α = 0` | `1 − i cot α = e^{i(α−π/2)}/sin α`; `e^{iα/2}√(2π)·e^{−iπ/4}(2π sin α)^{−1/2}` is its principal root; `K_{α−π}(x,−y) = K_α(x,y)`; `π/2`: `e^{−2πixy}`; junk kernel `1` | true | none |
| 3.2 covariance phase | `α = π/2`, `π`; `x = ξ = ½` | `𝓕(M_ξT_xf)(η) = e^{2πixξ}e^{−2πixη}𝓕f(η−ξ)` on both sides; `d₀ = e^{iπxξ−π(x²+ξ²)/2}`; `e^{−iα}√π(x+iξ) = √π(x′+iξ′)`; phase `i` | true | none |
| 3.3 Wigner rotation | `Φ₀`, `Φ₁`, `Φ₀+Φ₁`, `α = π/2` | `WΦ₀ = 2e^{−2πr²}`; `WΦ₁ = 2(4πr²−1)e^{−2πr²}`; cross term `2Re 4√π(x−iξ) = 8√πx`; `∫WΦ₀dξ = √2e^{−2πx²}`; `W(𝓕f)(ξ,−x) = Wf(x,ξ)` | true | none |
| Supplier dictionary (QuantumHarmonicOscillator 4.1, 4.2) | conjugation by `D` | `D⁻¹QD = Q₁/√(2π)`, `D⁻¹PD = P₁/√(2π)`; `U₀hₙ = e^{−iα(n+½)}hₙ`; exponents agree after `y = √(2π)v` | true | none |
| SpecialFunctionsGroupModels §2.5 dictionary | `g = (−x, 2πξ, 0)` | `e^{iyu}f(u+g.x) = e^{2πiξt}f(t−x)`; dictionary gives `e^{i(−2πxη+2πxξ)}𝓕f(η−ξ)`, equal to 3.2 at `π/2` | true | none |
| C01: the source's relation at §5 | `a = 1` | source display: `FU = DF`; computed `F(xf) = −D Ff`; README order gives `Q𝓕 = 𝓕P` | README true, source display false | clause at the locator |

- Source locators checked against the text: 11 of 11 (Bultheel–Martínez 6, Neyt–Toft 4, Toft–Bhimani–Manna 1), plus the constant `C_α` of Theorem 3.1 against the second Check of 3.1.
- Library declarations opened at the pins: 20 of Tau Ceti (Hermite `Fourier/Basic.lean` 48, 53, 72, 172; `Fourier/HilbertBasis.lean` 211, 233, 250, 276, 309, 336, 360, 398; `Function/Basic.lean` 36, 134; `Oscillator.lean` 96; `Lp/Diagonal/Basic.lean` 38, 46, 99, 105; `Diagonal/Spectrum.lean` 138) and 27 Mathlib names located. The pinned libraries have no fractional Fourier transform, Wigner distribution or time-frequency shift, and the pinned Tau Ceti does not have the seminorm bound of QuantumHarmonicOscillator 4.0.
- Cross-roadmap citations resolved: QuantumHarmonicOscillator 4.0, 4.1, 4.2 (statements and Lean signatures at its open head), SpecialFunctionsGroupModels §2.5, MetaplecticAutomorphicForms §§0.18, 1.3, 1.4, SpecialFunctionsAffineHeisenbergGroups §3.4 and 4.1.
- Dependency check output: `depcheck: 45 roadmaps, 386 edges, 0 problem(s)`; no UPWARD or CYCLE line. QuantumHarmonicOscillator is an open pull request that adds a new folder, named in the description's depends-on block.
- Elaboration: `Suggested.lean` elaborates with 9 `sorry` warnings and nothing else; a single `import Mathlib` plus two existing `TauCeti.*` modules; no `set_option`, no sorry'd data. The 18 elaborated signatures were compared with the README statements: no binder lost, generality equal.
- One-tactic probe (`first | rfl | simp | infer_instance` on a copy): 0 of 9 theorems close. All nine README targets are stated; none is padding.
- The automatic checks all passed; nothing outside the roadmap folder is changed; the description agrees with the head (9 theorems, 9 definitions, the supplier list).
- Overlap check: read QuantumHarmonicOscillator, SegalBargmannSpaceAndCoherentStates, SpecialFunctionsAffineHeisenbergGroups, HeisenbergImprimitivity, QuantumFoundations (§9.2); nothing shared. The Schrödinger family of the Heisenberg group is owned by SpecialFunctionsGroupModels §2.5 (and, for general phase spaces, by the supplier of HeisenbergImprimitivity 1.1); `timeFrequencyShift` is its formula at one point, kept to state 3.2, and the README says so. The coherent-state expansion inside the route of 3.2 is a target of SegalBargmannSpaceAndCoherentStates 3.2 in the `hₙ` normalisation; here it is a route step, not a target.

Source independence: 16 passages compared with 3 sources, none shared; largest share Bultheel–Martínez, 6 of 11 locators; contents compared with Bultheel–Martínez (1.1, 1.3, 2.2 ↔ §3.1; 3.1 ↔ §3.2; 2.3, 3.3 ↔ §5): independent, the layers are not in the source's order and no layer matches one of its sections.

Research link: The kernel and the Schwartz statements are what Toft–Bhimani–Manna (2023) use to identify harmonic-oscillator propagators with fractional Fourier transforms for Strichartz estimates, and what Neyt–Toft (2026) extend to symplectic fractional transforms; rests on the README's references and both texts as read.

## Not verifiable

- Condon (1937), Namias (1980), Almeida (1994): not read; the README cites them for attribution only and no statement or locator rests on them.

## Source issues

- **Error** in Bultheel–Martínez at §5, first display, printed page 207: the source says the transform applied after multiplication or differentiation equals the rotated operator applied after the transform; it should be the opposite order of composition, as its own classical case shows; affects nothing.
- **Misprint** in Bultheel–Martínez at §3.1, printed page 203: the source says the normalised Hermite–Gauss functions with the Gaussian of exponent minus half the square carry the constant two to the power one quarter; it should be pi to the power minus one quarter; affects nothing.

## For the human reviewers

- Licence: Bultheel–Martínez (Cubo 7 (2005), 6 of 11 locators) was read at the journal's own article page, which shows a CC BY-NC 4.0 badge; the sources service does not classify that host, so the manifest has no entry for it.
