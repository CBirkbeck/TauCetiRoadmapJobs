# Review of TemperedDistributionsHomogeneousAndPrincipalValue (pull request #9997 at 19045ea)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 589 changed lines since `acdc368`. Accepted: no finding. Every statement of the new §§2.4–2.7 was recomputed by hand (the three rules for the Riesz family, the finite part with its integral, truncated and dilation forms, the jump formula with its point mass, the symbol `m_Ω` with its constant, the multipliers of degree `0`), the degenerate dimensions `n = 0, 1, 2` were tried on each Lean signature, and the numerical Checks of 2.5–2.7 were reproduced by quadrature; `Suggested.lean` elaborates with 38 `sorry` warnings and nothing else. There are one small correction and two format notes, none blocking. None of the five books cited in the new sections could be read legally, so their locators, and the comparison of wording with them, are left to the human reviewers.

## C01 — The description cites a locator for 2.6 that the README does not give

The description lists for 2.6 "Mitrea, Example 4.71, Theorem 4.72, Proposition 4.73 with its proof, and Proposition 4.102". Section 2.6 of the README cites Example 4.71, Theorem 4.72, (4.5.3) and (4.5.4), and Proposition 4.102 of Mitrea; Proposition 4.73 appears nowhere in the folder. A reader who goes from the description to the README to see what Proposition 4.73 is cited for finds nothing, and cannot tell whether a target lost its locator when the earlier head was revised.

The smallest change: in the description, replace "Proposition 4.73 with its proof" by "(4.5.3) and (4.5.4)"; or, if a target of 2.6 does rest on that proposition, give the locator at that target in the README.

## N01 — In 2.7, `Ω` is called "`C^∞` off the origin" although 2.5 makes `Ω` a function on the sphere

The last bullet of 2.7 (README lines 530–531) says "there is `Ω`, `C^∞` off the origin with `∫_S Ω dσ = 0`". In 2.5 `Ω` lives on `S`, so "smooth on `S`" is what is meant; the Lean statement takes `Ω : V → ℂ` smooth on `V ∖ {0}`, of which only the values on `S` matter. One clause would say so ("`Ω` smooth on `S`, in Lean a function on `V` smooth off the origin").

## N02 — A blank line splits two bullet lists of the supplier contracts

Under *From Mathlib* (after the entry for 2.4, README line 1040) and under *From Tau Ceti* (README line 1071) the added entries are separated from the list by a blank line, which renders each list as two.

## Questions for the author

- The reference list gives Hörmander's volume I as the 1983 edition (Grundlehren 256), and the new sections cite pp. 77, 79, 80 and 168 of it. Are these the pages of the 1983 printing, or of the second edition that the 2003 reprint reproduces? Neither could be opened here, so the pages were not checked against either.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.4 `|x|² u_z = (z+n)/(2π) u_{z+2}` | constants `c_z = π^{(z+n)/2}/Γ((z+n)/2)`; `n = 0` | `c_z/c_{z+2} = ((z+n)/2)/π`; at `n = 0` both sides `0` | true | none |
| 2.4 gradient | `z = 2 − n`; `(n, z, a) = (5, 0.8, 1.3)` | `c_z = 2π c_{z−2}/(z+n−2)`; at `2 − n`: `0 = 0`; Check: `z(z+n−2)/n · π^{n/2}a^{−(z+n)/2}/Γ(n/2) = 3.7386` both sides | true | none |
| 2.4 Laplacian | via `𝓕` and directly; `(3, 1, 0.7)`, `(5, −1.4, 2)` | `−4π²·(−z)/(2π) = 2πz`; `4π²/0.7 = 56.398`; `−66.485` | true | none |
| 2.4 powers, logarithm | `n = 3, k = 2`; `n = 4, k = 2`; `n = 2`; `n ≥ 3` | `Δ²(π²|x|) = −8π³δ₀`, so `Δ²|x| = −8πδ₀`; product `(−2)(0) = 0`; `2u_{−2} = 2πδ₀`; `2Γ(n/2)/Γ(n/2−1) = n − 2` | true | none |
| 2.5 definition and integral form | divergence off `0`; polar parts | `div(x r^{−n} log r Ω) = r^{−n}Ω`; boundary terms vanish at `0`, `1`, `∞` | true | none |
| 2.5 truncated form, dilation, iff | `n = 2`, `Ω = 1/2 + cos 2θ + sin θ`, `c = (0.6, 0.3)`, `a = 3`; `n = 0` | `W = 1.8034250988`; truncated `1.78887010`, `1.80328104`; without `log ε`: `5.30792626`, `8.84139337`; dilated `2.64293334`; `n = 0`: `0 = 0` | true | none |
| 2.5 `n = 1` Checks | `Ω = sgn`; `Ω = 1`, `φ = e^{−πx²}` | `d/dx log|x|`; `4π∫ r log r e^{−πr²} dr = −(γ + log π) = −1.72195` | true | none |
| 2.5 first pole, radius | split at `|x| = 1` | pole part `σ(S)φ(0)/(z+n)`; radius `ρ` changes by `−log ρ (∫Ω) φ(0)` | true | none |
| 2.6 jump formula | `n = 1` step function; `n = 2`, `K = (x₁ + 2|x|)|x|⁻²`, `c = (0.4, −0.5)` | `(c₊ − c₋)δ₀`; `Ω = −cos 2θ − 2cos θ`, p.v. `−2.9846269479`, plus `πφ(0)`: `−2.1181528838` | true | none |
| 2.6 kernel of second derivatives | `n = 1`; general `n` | `2vw δ₀` both sides; `∫_S⟨θ,v⟩⟨θ,w⟩ = ω_n⟨v,w⟩` | true | none |
| 2.6 Newtonian kernel, projection kernel | `n = 2, 3`; trace; Gilbarg–Trudinger's sign | `∇G = −x/(nω_n|x|^n)`; point mass `−⟨v,w⟩/n`; trace `−δ₀`; `−0.03028 − 0.58·0.20788/3 = −0.07047`; `−8πe^{−π/2} = −5.2246` | true | none |
| 2.7 symbol `m_Ω` | limit of `log ε + ∫_ε^N e^{−2πirs} dr/r`; `n = 1`, `Ω = sgn, 1`; `n = 2` data of 2.5; `n = 3`, `ξ = e₃` | `−γ − log(2π|s|) − (iπ/2)sgn s`; `−iπ sgn ξ`; `−2(γ + log 2π|ξ|)`, paired `−(γ + log π)`; `W(𝓕φ) = ∫mφ = −5.2101034752 − 2.1974811585i`; `−2/3 = 1/3 − 1` | true | none |
| 2.7 smoothness off the origin | `δ₀`; `e^{2πi⟨x,a⟩}`; `n = 0` | sing supp `{0}` to `∅`; transform `δ_a`, not homogeneous; trivial at `n = 0` | true | none |
| 2.7 multipliers of degree `0` | radial Gaussian; `m = 1`; `n = 1`, `m = sgn` | `∫ m e^{−π|ξ|²} = m̄`, `W_Ω` vanishes on radial functions; `δ₀`; `Ω` a multiple of `sgn` | true | none |
| 1.1, 1.3, 2.1, 2.2, 2.3 as used by 2.4–2.7 (untouched) | conventions `u(a·)(φ) = a^{−n}u(φ(·/a))`, `(g ∗ u)(x) = u(g(x − ·))`, weight `k = 1` | dilation law and convolution limit derived with these conventions; `∫|log r|/(1+r²) dr < ∞` | consistent | none |
| Scope text: RelativisticQuantumFieldTheory §6.7, FluidMechanicsAndKineticTheoryDictionary §6.8 | `n = 1`, `Ω = 1`; `a = (|x|²I − x⊗x)|x|⁻³` | `W₁(a·) = a⁻¹(W₁ + 2 log a δ₀)`, that roadmap's law for `∂(sign x log|x|)`; `div div a = 2Δ(1/|x|) = −8πδ₀` | agrees | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4–2.7 | no other roadmap | n/a | n/a | their `*Needs:*` lines cite only §§1.1, 1.3, 2.1–2.5 of this roadmap, Mathlib and Tau Ceti |

- Downstream use: `𝓕 W_Ω = m_Ω` (2.7), 4 clauses: `Ω` integrable on `S` → `toSphere` of Mathlib; `W_Ω` → 2.5; the distribution of `m_Ω` → 2.1 with weight `n + 1`, integrability stated in the target; `𝓕` → Mathlib.
- Downstream use: jump formula (2.6), 4 clauses: `K` of class `C¹` off `0`, degree `1 − n` → hypotheses of the target; distribution of `K` → 2.1; p.v. → 2.5; point mass → Mathlib `delta`.
- Source locators checked against the text: 0 of about 29 in the new sections (none of the five books readable).
- Library declarations opened at the pins: 12 Mathlib and Tau Ceti declarations pinned by `#check` and 7 Tau Ceti files named in the `*Needs:*` lines of 2.4–2.7, all present; no statement of 2.4–2.7 found in the pinned Tau Ceti (its Newtonian-kernel files give the pointwise Hessian and `L²` multipliers, not the distribution with its point mass).
- Cross-roadmap citations resolved on main: 7 in the changed scope and consumer text (FluidMechanicsAndKineticTheoryDictionary §6.8, GeneralEllipticBoundaryProblems §3.1, RelativisticQuantumFieldTheory §§6.7, 7.1, 7.3, PDE §2.3, RealVariableHarmonicAnalysis §9.4).
- Elaboration: `Suggested.lean` gives 38 `sorry` warnings and nothing else; the elaborated types of the 16 new declarations were compared with the README (the integrability of `Ω` on the sphere is a hypothesis of each theorem that needs it); a one-tactic probe (`rfl`, `simp`, `infer_instance`) closes none of the 13 new theorems.
- Dependency check: `depcheck: 169 roadmaps, 1167 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against acdc36807fd1`.
- Merge base against head: 5 layers, none removed, retitled or renumbered; no heading removed; no Lean declaration removed or restated; nothing changed outside the folder but the pull request's own fingerprint record. Fingerprints: Layer 2 `strengthened` is right (it gains 2.4–2.7); the 20 `editorial` units have their text, hypotheses and Lean signatures unchanged.
- Filed text: none found.
- Overlap check: read FourierTransformPositivityInversionAndClassicalPairs, HilbertTransformOnTheLine, DispersiveHarmonicAnalysis, and also RelativisticQuantumFieldTheory §6.7 and GeneralEllipticBoundaryProblems §3.1. Finite parts on compactly supported tests: RelativisticQuantumFieldTheory; the tempered `W_Ω` and its transform: this roadmap. The kernel of a multiplier of degree `0` as an identity of tempered distributions: this roadmap; the Hölder bound of the operator: GeneralEllipticBoundaryProblems. Nothing owned twice.

Source independence: changed passages only; 0 passages compared with 0 sources, since none of the five books could be read; largest share Mitrea, about 15 of 29 locators in 2.4–2.7; the diff adds no layer, so contents were not compared.

Research link: 2.5–2.7 are the kernels of Calderón–Zygmund theory and of constant-coefficient elliptic regularity (Grafakos 2014, §§2.4 and 5.2; Gilbarg–Trudinger 2001, Lemma 4.2; Agmon–Douglis–Nirenberg 1964 through GeneralEllipticBoundaryProblems §3.1), and 2.6 gives the Coulomb normalization of the Landau equation; README scope and consumers.

Scope: mainstream mathematics — the added targets are textbook distribution theory: Grafakos (Springer GTM, 2014), Mitrea (Springer Universitext, 2018), Hörmander (Springer, 2003 reprint), Duistermaat–Kolk (Birkhäuser, 2010), venues read from Crossref records; integrable `Ω`, Banach values and the explicit constant extend the published statements and were recomputed here.

## Filed text

Filed text: none found.

## Not verifiable

- Grafakos, *Classical Fourier Analysis* (2014): paywalled; the sources service found no legal copy. Locators of 2.5, 2.6, 2.7 not checked.
- Mitrea, *Distributions, Partial Differential Equations, and Harmonic Analysis* (2018): paywalled; no legal copy. Locators of 2.4–2.7 not checked.
- Hörmander, *The Analysis of Linear Partial Differential Operators I*: paywalled; no legal copy. Locators of 2.4–2.7 not checked.
- Duistermaat–Kolk, *Distributions* (2010): no legal source found. Problem 14.60 not checked.
- Gilbarg–Trudinger (2001): paywalled; no legal copy. Lemma 4.2 not checked against the text (its sign convention was recomputed).
- The publisher's own pages for these books did not load; venues are from Crossref records, and Gilbarg–Trudinger's record was not read.

Automatic checks set aside as false positives: the rule that a section comment of `Suggested.lean` has a declaration under it flags the comment over the block of `#check` lines that pin library declarations; the block is what the comment announces, and the earlier reviews of this roadmap set the same line aside.

## Source issues

- none

## For the human reviewers

- Not tested: none of the five books cited in 2.4–2.7 (Mitrea has the largest share, about 15 of 29 locators) could be read legally; their locators and the wording of the new sections against them were not checked.
- Licence: *Prior formalization* in the README cites the pull request author's repository `bjbraams/lean-plasma` (Apache 2.0, commit `800389f`) for special cases of Layer 2; the new Lean declarations were not compared with its files.
