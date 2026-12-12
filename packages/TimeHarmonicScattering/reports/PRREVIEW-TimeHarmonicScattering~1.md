# Review of TimeHarmonicScattering (pull request #5482 at 5ebda6b)

**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons. Section 9.1 defines the weak divergence and `H(div)` and claims them as owned here, although the main branch already has an owner for both and the pinned Tau Ceti has the predicate; and the exterior Dirichlet uniqueness statement of 3.3 omits the connected exterior, without which the README's own shell example refutes it. Every formula, constant and Check I recomputed agrees, and the Lean file elaborates. There are four small corrections and two format notes, none blocking, and two facts are left for the human reviewers (the main source could not be read; a named prior formalization was not opened).

## R01 (P2) — The weak divergence and `H(div)` of 9.1 already have an owner on main and a declaration at the pin, and 9.1 states them again as owned here

Two definitions of one space would reach the library, and the identification of `H(div)` with the forms of degree `n − 1` would be proved twice. In 9.1 (lines 1282–1296) the weak divergence, the space `H(div, Ω)` and the statement "`F ∈ H(div, Ω)` if and only if the `2`-form `⋆F♭` lies in `HΛ²(Ω)`" are introduced as this roadmap's, the list "Owned here" (line 1783) names "the vector proxies `H(curl)` and `H(div)`", and the paragraph on SobolevDifferentialForms (lines 1804–1806) says that 9.1 is the dictionary that roadmap leaves out.

On main, IncompressibleFluids §1.1 defines the weak divergence of a locally integrable field on an open set, and MixedAndNonconformingFiniteElements §6.1 defines `H(div)` from it as the square-integrable fields with square-integrable weak divergence, and states that through the duality of `(d − 1)`-forms and vector fields it is the space `HΛ^{d−1}` of SobolevDifferentialForms §3.6; its scope paragraph says that `H(div)` is owned there because SobolevDifferentialForms excludes the proxies. The pinned Tau Ceti has the predicate as `TauCeti.HasWeakDivergenceOn` (`TauCeti/Analysis/Sobolev/WeakDeriv/Divergence/Basic.lean`). Neither roadmap is cited anywhere in this README. `Suggested.lean` declares `HasWeakDiv` and `IsHdiv` afresh (lines 1385–1409).

The smallest change: in 9.1 take the weak divergence from IncompressibleFluids §1.1 and `H(div, Ω)` from MixedAndNonconformingFiniteElements §6.1, applied to the real and imaginary parts of a field in the coordinates of `b`; cite §6.1 for the degree-two half of the dictionary instead of stating it as a target; add both to the *Needs:* line of 9.1 and to the supplier contracts, with the pinned declaration under "From Tau Ceti"; and remove `H(div)` from "Owned here" and from the sentence on SobolevDifferentialForms. `H(curl)`, `H₀(curl)`, the zero normal trace `H₀(div)` and the degree-one dictionary have no other owner that I found and stay. In `Suggested.lean`, either define `HasWeakDiv` through `TauCeti.HasWeakDivergenceOn`, or keep the coordinate form and say in its docstring which library predicate it is.

## R02 (P2) — Exterior Dirichlet uniqueness in 3.3 is stated for every bounded `C²` domain, and it is false when the exterior is not connected

The second item of 3.3 (lines 608–609) reads "a radiating solution in `(closure D)ᶜ`, continuous on its closure and `0` on `∂D`, is `0`", with `D` "a bounded `C²` domain" from the item before it. For the shell `D = {1 < |x| < 2}` in `ℝ³` and `k = π`, the function equal to `sin(π|x|)/(π|x|)` in `B_1` and `0` for `|x| > 2` is a radiating solution in `(closure D)ᶜ`, continuous on its closure, `0` on `∂D` and not `0`. This is the README's own negative control in 6.2. The route needs the hypothesis too, since step 5 applies 3.2, which is stated for an obstacle.

`Suggested.lean` has it: `eq_zero_of_exterior_dirichlet` assumes `IsConnected (closure D)ᶜ`. So the prose and the Lean statement differ, and the prose is the false one. The smallest change: begin the item with "for an obstacle `D` with a `C²` boundary" (or "if the exterior is connected"), as 3.2 and 9.3 do.

## C01 — Most results carry a chapter, or no source at all, where a theorem number is expected

A reader holding the books cannot find the statements. The README has twenty citations of books and of the DLMF; eleven are to Colton–Kress (2019), and seven of those are chapters ("Chapter 2" for Rellich's lemma at line 552, "Chapter 3" for the Burton–Miller equation, reciprocity and the identity `F − F* = (ik/(2π)) F*F` at lines 893, 1237 and 1258, "Chapter 6" twice, "Chapter 8"). Colton–Kress (1983), Monk (2003) and Nédélec (2001) are cited by chapter only, and Kirsch–Hettlich (2015) with no locator (line 1601). Sections 1.1, 1.2, 6.1, 8.1, 9.1 and 11.2 cite no source for their statements; where the statement is the roadmap's own generalisation that is right, but the three-dimensional case of each is in the books cited elsewhere.

The description says the numbers "have not been checked against the sources themselves", and I could not check them either (see the questions and the section on what could not be verified). The two DLMF equations, 10.14.4 and 10.49.6, I read, and they say what 2.2 and 2.3 use. Would the author give the theorem or equation number at each result that a book states, read from the book?

## C02 — Three declarations of the pinned Tau Ceti are used or reproved without being named

An implementer would restate what the library has. All three are at the pinned revision.

- `Complex.besselY` (`TauCeti/Analysis/SpecialFunctions/Bessel/Y.lean`) is the function that `Suggested.lean` declares again at line 79 with the same expression. The Conventions (line 142) and the module docstring call the local `besselY` a copy of SpecialFunctionsBessel's definition. Importing that module and writing `hankelH1` with `Complex.besselY` leaves one local copy, of `hankelH1`, which the pin indeed lacks.
- `TauCeti.toSphere_volume_eq_comap_euclideanHausdorffMeasure` (`TauCeti/Geometry/Euclidean/Volume/Sphere.lean`) says that Mathlib's surface measure of the unit sphere is the Hausdorff measure of dimension `d − 1`. It is the case `R = 1` of the first item of 1.2, and the general radius is a dilation. The route of 1.2 goes instead through the uniqueness of the invariant measure and the divergence theorem, and its *Needs:* line lists SpecialFunctionsHigherSpheres §1.2 for this item alone.
- `laplacian_cylindricalWave` (`TauCeti/Analysis/SpecialFunctions/Bessel/CylindricalWave.lean`) proves that `J_n(R|x|) ((x₀ + i x₁)/|x|)ⁿ` solves the Helmholtz equation on `ℝ²`: the planar case of the regular waves of 2.1, on `EuclideanSpace ℝ (Fin 2)`.

"From Tau Ceti" in the supplier contracts (lines 1902–1912) lists none of them. Name them there, and in 1.2 and 2.1.

## C03 — The unique continuation theorem of 7.1 has a neighbour on main that the scope section does not mention

CriticalDispersiveScattering §8.7, on main, proves unique continuation for a real `z ∈ H²(Ω)` with `−Δz = g(z)` and `|g(s)| ≤ C|s|`, by a Carleman estimate for the Laplacian. Section 7.1 states the theorem for systems with first-order coupling and coefficients depending on the point, for `C¹` functions with bounded distributional Laplacian, which the other statement does not cover (its right side is a function of `z` alone); neither contains the other. A reader of the scope section cannot tell that the two exist, nor that both prove a Carleman estimate for `Δ`. One clause under "Other roadmaps" saying how 7.1 differs would settle it, and the route of 7.1 could say whether its estimate is taken from §8.7 or proved with the radial weight.

## C04 — The paragraph on ScalarDiffractionAndFourierOptics leaves the kernel in `ℝ³` with two owners

Lines 1814–1822 say that for `d = 3` and real `k > 0` the kernel of 1.1 with its equation off the origin, and the interior representation of 1.2 for `u` of class `C²` near `closure D`, are §§1.1–1.2 of that roadmap "on another carrier", and that "each roadmap proves its own form and consumes nothing from the other". That roadmap is an open pull request, not on main, and its `Suggested.lean` also declares a `helmholtzKernel` with the theorem `helmholtzKernel_helmholtz`. If both merge as they are, the library gets two outgoing kernels on `ℝ³` and two proofs of the same equation. The statements are of different generality (every dimension and real `k` here; complex `k`, domains with a divergence theorem there), so both may stay; what is missing is the direction. Would the author say which one derives its `d = 3` case from the other once both are on main, for instance that `helmholtzKernel_eq_of_finrank_two` is the comparison through which this roadmap's kernel is the other's after a linear isometry?

## N01 — A later library revision is named in the text

"which Tau Ceti realises as `Complex.hankelH1` from revision `a233799e56c` on" (line 1911, and the module docstring of `Suggested.lean`) dates the README: the revision is later than the pin (I checked that it contains the definition and descends from the pin). "Not at the pinned revision" says what a reader needs.

## N02 — Lax–Milgram is named in words in 6.2

Step 2 of the route of 6.2 (line 1014) uses "Lax–Milgram for the coercive part" for a complex form. Mathlib's `IsCoercive.continuousLinearEquivOfBilin` (`Mathlib/Analysis/InnerProductSpace/LaxMilgram.lean`) is the real form; name it and say that it is applied to the real part of the form.

## Questions for the author

- The Conventions attribute the class of functions with a normal derivative "in the sense of uniform convergence" to Colton–Kress (2019), §3.1 (line 89). I expected it where Green's theorem is stated, in Chapter 2. Which section defines it? I could not read the book: its publisher's pages are behind a paywall and no other legal copy was found.
- Are "Theorem 2.5" (the exterior Green formula, line 296) and "Theorem 2.15" (the rearrangement behind the Atkinson–Wilcox expansion, line 476) the numbers of the fourth edition? Same obstacle.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1 fundamental solution (sampled) | `d = 3`; `d = 4`; `d = 1` (not excluded in Lean) | `d = 3`: `(1/4)(1/(πr)) e^(ikr)` both; `d = 4`: `Γ(1)/(4π²) = 1/(2·2π²)`; `d = 1`: `(i/(2k)) e^(ik\|x\|)`, Newton `−\|x\|/2` | agree | none |
| 1.1 comparison with the Newtonian kernel | `d = 2, 3, 5`, `j ≤ 3` | `d = 3`: `D³\|x\| ~ r^(−2)` vs `r^(4−3−3)`; `d = 5`: `e^(ikr)(1 − ikr) = 1 + k²r²/2 + …`, difference `~ r^(−1) = r^(4−5)` | agree | none |
| 1.1 Newton constant and `laplaceKernel` | `d = 3`, `x = 0` | `Γ(1/2)/(4π^(3/2)) = 1/(4π)`; at `0` both `0` (real power and inverse junk values) | agree | none |
| 1.2 representation (sampled) | unit ball, `u = sin(kr)/(kr)`, `x = 0` | right side `e^(ik)(cos k − sin k/k) − (ik − 1)e^(ik) sin k/k = 1`; `u(0) = 1`; Lean sign `+f·fderiv Φ(x−y)(ν) = −f ∂_ν(y)Φ` | agree | none |
| 1.2 spheres | masses; pin at `R = 1` | `d·vol(B_R)/R = R^(d−1)·d·vol(B_1)`; pin: surface measure = Hausdorff measure on the unit sphere | agree | C02 |
| 1.3 mean square identity | expansion; incoming kernel | `\|a − iku\|² = \|a\|² + k²\|u\|² − 2k Im(ū a)`; incoming limit `−2ik γ̄_d e^(−ikr) ≠ 0` | agree | none |
| 1.4 constant `γ_d` | `d = 2, 3, 4`, `k = 1` | closed form minus Hankel product: `4e−17`, `5e−18`, `5e−18`; `γ_3 = 1/(4π)`, `γ_2 = e^(iπ/4)/√(8πk)` | agree | none |
| 2.1 far field of outgoing waves | `d = 3`, degree `n` | `(2/(πk))^(1/2) i^(−n−1)/(2k/π)^(1/2) = i^(−n−1)/k` | agree | none |
| 2.2 uniform bound | large order | `(v/2)^μ/Γ(μ+1)` (DLMF 10.14.4, read) times `CΓ(μ)(2/u₀)^μ` is `≤ C(v₀/u₀)^μ/μ` | agree | none |
| 2.3 Atkinson–Wilcox (headline) | componentwise; `h⁽¹⁾_1 x̂₁` | `2ikm c_m = (m(m−1) − n(n+1)) c_(m−1)`; `m = 1`: `2x̂₁/k` both; `m = 2`: `0` both; DLMF 10.49.6 read | agree | none |
| 2.4 Karp (headline) | derivation; `H_0`, `H_1 e^(iθ)`, `H_2 e^(2iθ)` | (I), (II) rederived from `a′ = −kb`, `b′ = ka − b/r`; `G_1 = (2/k)e^(2iθ)`, `F_2 = 0`; `F_0 = 1` | agree | none |
| 3.1 Rellich's lemma (sampled, headline) | `sin(kr)/r`; `k = 0`, `d = 4`; `d = 1` | `4π sin²(kr)` does not tend to `0`; `2π²/r → 0` with `u ≠ 0`; `d = 1`: both exponentials forced to `0` | agree | none |
| 3.2 uniqueness (headline) | impedance; `h⁽¹⁾_0` on the unit sphere | `Im ∫ f̄ g = −∫ λ\|f\|²`; example `λ = −k − i`, `Im = +k\|f\|²` | agree | none |
| 3.3 exterior Dirichlet uniqueness (sampled) | shell `1 < \|x\| < 2`, `k = π` | `sin(π\|x\|)/(π\|x\|)` in `B_1`, `0` outside: radiating, `0` on `∂D`, not `0`; Lean assumes connected exterior | README false, Lean true | R02 |
| 4.2 jump relations | unit sphere, `Y_n` | inside minus outside normal derivative `ik²(h j′ − j h′) = ik²(−i/k²) = 1` | agree | none |
| 4.3 hypersingular operator (sampled) | unit sphere, `k → 0` | `ik³ j_n′ h_n′ → −n(n+1)/(2n+1)`; Calderón: `T_0/(2n+1) = 1/(4(2n+1)²) − 1/4` gives the same | agree | none |
| 4.4 interior eigenvalues (sampled) | unit ball `n = 0`; `D = ∅` | `(K′ − 1/2)Y_n = ik² j_n h_n′`, root `π`; `(1/2 + K)Y_n = ik² h_n j_n′`, root `4.493409`; `∅`: both sides false | agree | none |
| 5.1 Brakhage–Werner (sampled, headline) | injectivity; unit sphere; `η = 0` | interior data `−φ`, `−iηφ`; Green gives `iη∫\|φ\|²` real; multiplier `ik h_n(k j_n′ − iη j_n) ≠ 0`; `η = 0` vanishes at `4.4934` | agree | none |
| 5.2 Burton–Miller (headline) | injectivity; unit sphere; circle; ellipse | Green gives `iη‖Rψ‖²`; multiplier `ik² h_n′(j_n + iηk j_n′/(2n+1)²)`; `T_0 S_0 = K′² − 1/4` rederived; `c_D = −0.0645318` | agree | none |
| 6.1 Dirichlet-to-Neumann map (sampled) | `d = 3`, `l = 0` | `z_0 = −1/(2R) + k(−1/(2kR) + i) = ik − 1/R`; `Im`: `2/(πR·2/(πkR)) = k` | agree | none |
| 6.2 Lipschitz problems (headline) | sign of the weak form; `Im a(u, u)` | outward normal of the exterior is `−ν`: `−∫ gφ`; `Im a = −R^(d−1) Σ Im z_l ‖u_l‖²` | agree | none |
| 7.1 unique continuation (headline) | `e^(−1/x₁)`; main's scalar statement | `Δu/(\|u\| + \|∇u\|) ~ x₁^(−2)` unbounded; main: `−Δz = g(z)`, `z ∈ H²`, neither contains the other | agree | C03 |
| 7.2 Lippmann–Schwinger (headline) | ball, constant index; `k = 1` | determinant `k(j_0 y_0′ − j_0′ y_0) = 1/k`; root `1.7792684 − 0.5455364i`, square `2.8681861 − 1.9413113i`, residual `2e−16` | agree | none |
| 8.1 Herglotz functions (sampled) | `d = 3`, `d = 2` | `Γ(ν)(2/k)^ν ν \|S\| = (2π)^(ν+1) k^(−ν)`; `d = 3`: `(2π)^(3/2) k^(−1/2) (2k/π)^(1/2) = 4π`; `d = 2`: `2π` | agree | none |
| 8.2 far-field operator (sampled, headline) | `S*S`; unit ball; absorbing index; `D = ∅` | cross terms cancel; `λ_l − λ̄_l = (8πi/k) j²/\|h\|² = (ik/2π)\|λ_l\|²`; `‖Sg‖² = ‖g‖² − 4k³\|γ\|²∫ Im n \|u\|²`; `∅`: `F = 0` | agree | none |
| 9.1 vector proxies (sampled) | cube Green formula; `F = (1,0,0)`; ownership | left `−1`, right `−1`; with `φ = (0,0,x₂)`: `−1 ≠ 0`; `H(div)` and weak divergence on main and at the pin | formulas agree | R01 |
| 9.2 Stratton–Chu (sampled, headline) | plane wave; converse; signs | `curl E = ik d×p`, `curl H = −ik p`; `(ik)⁻¹k²E + ikE = 0`; exterior formula is minus the interior one | agree | none |
| 9.3 electromagnetic Rellich lemma (headline) | `e_θ`; `Y_1^0`; energy flux | `curl e_θ = e_φ/r = x̂×e_θ/r`; `∫\|Grad Y_1^0\|² = (3/4π)(8π/3) = 2`; `div(E×H̄) = ik(\|H\|² − \|E\|²)` | agree | none |
| 10.1 compactness (headline) | cube field | `‖u‖² = π³/4`, `‖curl u‖² = π³/2`; supplier states weighted and dual forms | agree | none |
| 10.2 Maxwell eigenvalues (sampled, headline) | cube; orthogonality | eigenvalue `2`, modes `(1,1,0)`, `(1,0,1)`, `(0,1,1)`; `(l₂ − l₁)(εE₁, E₂) = 0` from the two weak identities alone | agree | none |
| 10.3 perfect conductor (sampled, headline) | shell with `j_1(k) = 0` | tangential part of `curl(x j_1 Y_1^0)` vanishes on `S_1`: nonzero solution, exterior not connected; Lean assumes connected | agree | none |
| 11.1 electromagnetic media (headline) | derivation; far field; absorption | `ΔE + k²E = k²mE − ∇q`; `Δψ + k²nψ = 0`; tangential part `(k²/4π) x̂×(x̂×A)`; `Re div = −k Im n \|E\|²` | agree | none |
| 11.2 electromagnetic far-field operator (sampled) | pairing; `g = 1` | `0 = 2⟨Fg,Fh⟩ − (4πi/k)⟨g,Fh⟩ + (4πi/k)⟨Fg,h⟩` gives `F − F* = (ik/2π)F*F`; `4π sin(kR)/(kR)` both | agree | none |
| Lean copies of supplier definitions | 15 of BoundaryIntegralEquationsAndBoundaryElements, `IsKernelOperator`, `besselY`, `hankelH1` | bodies identical to the suppliers' at this head; `extendBoundary` generalised as stated; `besselY` also at the pin | agree | C02 |
| Lean binders against the README | all 172 elaborated types | only instance binders on predicates are absent (`FiniteDimensional`, `MeasurableSpace`, `BorelSpace` on `IsRadiating` and the like); no hypothesis lost | agree | none |

Supplier citations of the sections (all sections are new):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SpecialFunctionsBessel §§1.1, 1.7, 2.1, 2.2 | on main | yes | 10.13.4 with the lower sign is the radial equation; 10.7 and 10.8 give the origin |
| 1.1 | BoundaryIntegralEquationsAndBoundaryElements §§2.2, 2.3 | on main | yes | `laplaceKernel`; weak singularity `α − d` with `0 < α ≤ d` |
| 1.1 | PDE §3.4 | on main | yes | Newtonian kernel |
| 1.1 | GeometricMeasureTheory §6.2 | on main | yes | divergence theorem on Lipschitz and `C¹` domains |
| 1.2 | BoundaryIntegralEquationsAndBoundaryElements §§1.4, 2.1 | on main | yes | divergence theorem with `outerUnitNormal`; normal estimates |
| 1.2 | GeometricMeasureTheory §6.2 | on main | yes | verified |
| 1.2 | SpecialFunctionsHigherSpheres §1.2 | on main | yes | unique invariant probability measure, `n ≥ 2`; see C02 |
| 1.2 | ScalarDiffractionAndFourierOptics §1.2 | open pull request only | yes | a comparison in prose, not a need; see C04 |
| 1.3 | SpecialFunctionsBessel §6.1 | on main | yes | Hankel's expansion with derivatives |
| 1.4 | SpecialFunctionsBessel §6.1 | on main | yes | verified |
| 2.1 | SpecialFunctionsBessel §§1.7, 6.1 | on main | yes | verified |
| 2.1 | SpecialFunctionsHigherSpheres §2.2 | on main | yes | the spaces `H_l`, real; complexified here |
| 2.2 | SpecialFunctionsBessel §§1.5, 4.2, 4.3, 6.1, 6.5, 9.2 | on main | yes | Gegenbauer for `H⁽¹⁾` needs `ν ∉ {0, −1, …}`: `d ≥ 3`; monotonicity is a target of §6.5 |
| 2.2 | SpecialFunctionsHigherSpheres §§2.2, 3.1, 3.2, 4.1 | on main | yes | Gegenbauer form, derivative, reproducing kernel, bound `≤ 1` |
| 2.3 | SpecialFunctionsBessel §3.2 | on main | yes | 10.49.6 |
| 2.4 | SpecialFunctionsBessel §1.5 | on main | yes | recurrences |
| 3.1 | SpecialFunctionsBessel §§1.4, 6.2 | on main | yes | Wronskian; real asymptotics of `J`, `Y` |
| 3.1 | SpecialFunctionsHigherSpheres §2.2 | on main | yes | orthogonal Hilbert sum |
| 3.3 | PDE §§1.4, 1.6, 3.1, 3.2, 5.7 | on main | yes | §5.7: `W^{2,p}` Dirichlet problem on bounded `C^{1,1}` domains |
| 3.3 | BoundaryIntegralEquationsAndBoundaryElements §2.1 | on main | yes | verified |
| 4.1 | BoundaryIntegralEquationsAndBoundaryElements §§2.1, 2.2 | on main | yes | verified |
| 4.2 | BoundaryIntegralEquationsAndBoundaryElements §§2.1, 2.3, 2.4, 2.5 | §2.5 at this head, the rest on main | yes | §2.5 is added by this pull request |
| 4.2 | SecondKindIntegralEquations §1.2 | on main | yes | `IsKernelOperator` |
| 4.3 | BoundaryIntegralEquationsAndBoundaryElements §§2.1, 2.3, 2.5, 2.6 | §§2.5–2.6 at this head | yes | hypersingular operator for `C^{1,α}` densities |
| 4.4 | SecondKindIntegralEquations §2.1 | on main | yes | first Fredholm theorem |
| 5.2 | BoundaryIntegralEquationsAndBoundaryElements §§2.4, 2.5, 2.6, 3.2 | §§2.5–2.6 at this head | yes | Calderón's identity for Hölder densities; natural charge, value `−0.0645318` |
| 6.1 | SpecialFunctionsBessel §§1.4, 1.5, 9.2 | on main | yes | 10.19.2 at fixed argument |
| 6.1 | SpecialFunctionsHigherSpheres §2.2 | on main | yes | verified |
| 6.2 | PDE §§1.6, 1.8, 4.1, 4.3, 5.1 | on main | yes | real forms; the complex case is the route's |
| 6.2 | BoundaryIntegralEquationsAndBoundaryElements §4.1 | on main | yes | `exteriorOpens` |
| 7.1 | GeometricMeasureTheory §6.2 | on main | yes | verified |
| 7.2 | PDE §§1.4, 1.6, 3.4, 5.1 | on main | yes | `Φ * f ∈ W^{2,p}_loc` for `1 < p < ∞` |
| 7.2 | GeometricMeasureTheory §6.2 | on main | yes | verified |
| 8.1 | SpecialFunctionsBessel §§4.1, 4.3 | on main | yes | 10.23.9, 10.12 |
| 8.1 | SpecialFunctionsHigherSpheres §§2.2, 4.1 | on main | yes | verified |
| 9.1 | SobolevDifferentialForms §§3.1, 3.2, 3.4, 3.6, 5.1, 5.2, 5.3 | on main | yes | real forms on `EuclideanSpace`; see R01 for `H(div)` |
| 9.2 | BoundaryIntegralEquationsAndBoundaryElements §§1.4, 2.1 | on main | yes | verified |
| 9.2 | PDE §5.1 | on main | yes | interior regularity |
| 9.3 | SpecialFunctionsBessel §3.1 | on main | yes | spherical Bessel functions |
| 9.3 | SpecialFunctionsLegendre §§3.1, 3.2, 3.3 | on main | yes | orthonormality and completeness of `Y_n^m` |
| 9.3 | GeometricMeasureTheory §6.2 | on main | yes | verified |
| 10.1 | SobolevDifferentialForms §§6.1, 6.2, 7.3, 7.4 | on main | yes | weighted and dual-boundary compactness are in §7.4 |
| 10.1 | PDE §1.5 | on main | yes | Poincaré on `W^{1,p}_0` |
| 10.2 | PDE §4.2 | on main | yes | coercive case |
| 11.1 | PDE §§1.4, 3.4, 5.1 | on main | yes | verified |
| 11.1 | SecondKindIntegralEquations §1.3 | on main | yes | compact subsets of `ℝᵐ` with Lebesgue measure |

- Downstream use: exterior Dirichlet problem at every `k > 0` (Summary, 5.1), 9 clauses: `C²` domain → BoundaryIntegralEquationsAndBoundaryElements §2.1; bounded, connected exterior → hypotheses; `d ∈ {2, 3}` → hypothesis; `k > 0`; `f ∈ C(∂D, ℂ)` → Mathlib; Helmholtz solution → `IsHelmholtzOn` (Mathlib Laplacian); radiating → 1.3; continuous extension with values `f` → 4.2; uniqueness → 3.3. Stated as `existsUnique_exterior_dirichlet`; elaborates.
- Downstream use: Rellich's lemma (Summary, 3.1; Downstream consumers), 4 clauses: `C²` solution outside a ball → `IsHelmholtzOn`; sphere integrals → `boundaryMeasure` of a ball, 1.2; limit `0`; conclusion on `{|x| > R₀}`. Stated as `eq_zero_of_tendsto_integral_sphere`; elaborates.
- Downstream use: unitarity of `S = I + 2ik γ̄_d F` (Summary, 8.2; Downstream consumers), 6 clauses: scatterer → `IsUnitaryScatterer` (5.1 or 7.2 with `Im n = 0`); far field → 1.4; kernel operator → `farFieldOperator`; bounded `F` on `L²(σ)` → `exists_farFieldOperator`; `γ_d` → `farFieldConst`; unitary → Mathlib. Stated as `unitary_scatteringOperator`; elaborates.

- Source locators checked against the text: 2 (DLMF 10.14.4 and 10.49.6); 17 book locators not readable.
- Library declarations opened at the pin: 14 (Mathlib: `Complex.besselJ_def`, `IsCompactOperator.hasEigenvalue_or_mem_resolventSet`, the two spectral-theorem lemmas, `IsCoercive.continuousLinearEquivOfBilin`; Tau Ceti: `Set.IsLipschitzDomainWith`, `normalCylinder`, `W1p.mem_w1p0Submodule_iff_frontierTrace_eq_zero`, `newtonianKernel`, `planarNewtonianKernel`, `Complex.besselY`, `HasWeakDivergenceOn`, `toSphere_volume_eq_comap_euclideanHausdorffMeasure`, `laplacian_cylindricalWave`).
- Cross-roadmap citations resolved: 46 rows above (45 supplier citations and one comparison), 8 suppliers, all on main (two sections of one supplier are added by this pull request); 0 missing.
- Supplier definitions compared with their copies: 18, identical.
- Automatic checks: all passed at this head, the targeted build included. Dependency check: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- One-tactic probe on a copy of the file (`rfl`, `trivial`, `simp`): 0 of 102 theorems close; 101 keep the `sorry` warning and on one `simp` fails. No `set_option`, no `lemma`, no sorried definition.
- Numerical values recomputed: 9 (the constants `γ_d`, the root of `κ cot κ = i`, the root of `tan k = k`, `c_D` of the ellipse).
- Duplication by object: no Helmholtz kernel, radiation condition, far field, Stratton–Chu formula or `H(curl)` in the pinned Mathlib and Tau Ceti, nor in the roadmaps on main, apart from R01, C02, C03.

Overlap check: read ScalarDiffractionAndFourierOptics, BoundaryIntegralEquationsAndBoundaryElements, SobolevDifferentialForms, SecondKindIntegralEquations (and, found by object, MixedAndNonconformingFiniteElements, IncompressibleFluids, CriticalDispersiveScattering); the outgoing kernel on `ℝ³` and the Helmholtz–Kirchhoff formula are shared with ScalarDiffractionAndFourierOptics, at different generality, direction not stated (C04); `H(div)` and the weak divergence are owned by MixedAndNonconformingFiniteElements §6.1 and IncompressibleFluids §1.1 (R01); the Laplace potentials are BoundaryIntegralEquationsAndBoundaryElements', cited; nothing else shared.

Source independence: 2 passages compared with 1 source (DLMF 10.14.4 and 10.49.6: formulas only, nothing shared beyond what the mathematics forces); the books could not be read, so no prose of the README was put beside them; largest share Colton–Kress (2019), 11 of 20 locators; contents not compared with Colton–Kress (2019): neither its text nor its contents page could be read.

Research link: Layers 3, 5, 8 and 11 are the uniqueness, existence and far-field-operator theorems on which inverse scattering (sampling and factorization methods) is built, as in Colton–Kress (2019); Layer 10 is the Weber (1980) and Picard (1984) compactness theory for Maxwell's equations. This rests on the README's Downstream consumers and References, not on a source read.

## Not verifiable

- Colton–Kress (2019), all eleven locators (§2.4, §3.1, Theorems 2.5 and 2.15, Chapters 2, 3, 6, 8): the publisher's pages are behind a paywall, and no other legal copy was found.
- Colton–Kress (1983), Chapters 2 and 3; Monk (2003), Chapters 3, 4 and 10; Nédélec (2001), Chapter 5; Kirsch–Hettlich (2015): publisher pages refused or behind a paywall; the author's page for Kirsch–Hettlich is on a host that could not be classified.
- Brakhage–Werner (1965), Stratton–Chu (1939), Wilcox (1956): the publishers' pages refused the request or are behind a paywall. The other papers are cited for attribution only and were not fetched.
- The statements about PaperLib, PDEAtlas and atlas-lean under "Prior formalization": external repositories, not opened.

## Source issues

- none

## For the human reviewers

- Not tested: Colton–Kress (2019) has the largest share of the locators (11 of 20), and neither its text nor its table of contents could be read, so the wording and the arrangement of the layers were not compared with it.
- Licence: the README says nothing is taken from PaperLib (google-deepmind/formal-papers, Apache-2.0), which proves Rellich's lemma and exterior uniqueness in `ℝ³`. That repository was not opened, so the Lean signatures were not compared with it.
