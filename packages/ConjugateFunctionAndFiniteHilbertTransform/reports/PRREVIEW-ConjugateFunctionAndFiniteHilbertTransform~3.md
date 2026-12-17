# Review of ConjugateFunctionAndFiniteHilbertTransform (pull request #7019 at 56298b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `cb36662`. The one changed line, the contract entry for HilbertTransformOnTheLine §1.3, now also records that the line truncations converge to the principal value in `Lᵖ`, `1 < p < ∞`. That section on main states this, and the route of the circle's M. Riesz theorem in 1.3 uses it. This repairs the format note of the last review, and the values computed on both sides agree. No findings, small corrections or format notes. As in earlier rounds, King, Grafakos and Pichorides could not be read legally, so no source locator was checked against its text; that is left to the human reviewers.

## Previous findings

The previous review (of `3a92878`) had no finding.

- N01 (the contract entry for HilbertTransformOnTheLine §1.3 omitted `Lᵖ` convergence): repaired. Line 565 now reads "`1 < p < ∞`, it lies in `Lᵖ` and the truncations converge to it in `Lᵖ`."
- C01 (a stale paragraph in that pull request's description): no longer applicable. It concerned the description of an earlier, merged pull request, not text in the folder.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Changed contract line ↔ HilbertTransformOnTheLine §1.3 (`Lᵖ` convergence of line truncations, `1 < p < ∞`) | `f = 1_{[0,1]}`, `p = 2`, `ε = 0.1, 0.01` | `H f − H_ε f = π⁻¹ log(dist/ε)` within `ε` of an end point, else `0`; `‖·‖₂ = √(8ε)/π = 0.2847050, 0.0900316` (midpoint rule `0.2846983, 0.0900295`) → 0 | supplier statement holds on the instance | none |
| Same, at the excluded exponents | `p = 1`, `p = ∞`, same `f` | `H f ~ 1/(πx)`: `∫_{10}^{10⁶} H f ≈ 3.698 ≈ π⁻¹ log 10⁵ = 3.665`, so `H f ∉ L¹`; at `x → 0⁺`, `π⁻¹ log x` is unbounded, so `H f ∉ L^∞` | the range `1 < p < ∞` in the contract is needed | none |
| 1.3 M. Riesz on the circle, `tendsto_eLpNorm_circleConjugateTruncated_sub` (the statement whose route uses the line) | `f = e_1`, `ε = 0.1, 0.01`; any `p` | truncation `−2i(1/2 − ε − sin(2πε)/(2π)) e_1`: `−0.6129021 i`, `−0.9600132 i`; gap from `−i e_1` is `0.3870979`, `0.0399868` in every `Lᵖ` → 0 | agrees with the 1.1 Check (`−0.6129021 i`) and with the Lean statement (`1 < p`, `p ≠ ∞`, `MemLp`) | none |
| 1.3 route clause, kernel normalisation | `cot(πt)` against the line kernel at `x − y = t` | `cot(πt) − 1/(πt)` is bounded on `0 < t ≤ 1/2` (at `t = 1/2`: `0 − 2/π = −0.6366198`; near `0`: `−πt/3 → 0`), so the circle and line truncations differ by a bounded kernel | the contract supplies what the route uses | none |

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From HilbertTransformOnTheLine (line 564–565) | HilbertTransformOnTheLine §1.3 | yes, on main | yes | third bullet: for `f ∈ Lᵖ`, `1 < p < ∞`, the truncations converge in `Lᵖ` and almost everywhere, the limit lies in `Lᵖ` |
| 1.3, M. Riesz route (line 182, untouched; relies on the entry) | HilbertTransformOnTheLine §1.3 | yes, on main | yes | same bullet; unchanged at the merge base and at this head |

- Dependency check output: `depcheck: 42 roadmaps, 149 edges, 0 problem(s)`.
- Overlap check: read StieltjesTransform, RadonTransform, MehlerFockAndOtherIndexTransforms, SpecialFunctionsBessel, ContinuousWaveletAndWeinsteinTransforms, HilbertTransformOnTheLine, TemperedDistributionsHomogeneousAndPrincipalValue, FourierTransformPositivityInversionAndClassicalPairs, and also the open new roadmap PlanePotentialFlowAndLift (Joukowski aerofoils and the Kutta–Joukowski lift by conformal mapping, not the airfoil integral equation); nothing shared. No other open pull request changes this roadmap, and none drops an id it cites.
- Record check: README at the merge base against this head: 4 layers and all items kept, no heading changed; `Suggested.lean` unchanged.
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings and no other message beyond the `#check` pins of library names. It has no `set_option` and no sorry'd data. The eight definitions that elaborate without the section's `[CompleteSpace E]` are the copied truncations and principal values. The only theorem generic in `E` (`hasCircleConjugateAt_of_holderOnWith`) keeps the binder, and every other theorem is at `ℂ` or `ℝ`.
- Automatic checks: all passed. No change outside the folders that the pull request names as its own.
- The live head of the pull request is one commit past the reviewed one; that commit changes only SolvingPolynomialEquationsByRadicals.
- Description read against the head: its row for this roadmap and its "Nothing here changes what a target states" are true of this folder.
- Source independence: changed passages only; 1 passage compared (the changed contract line). It cites no source and shares only the phrase "the truncations converge … in `Lᵖ`" with the roadmap it cites, HilbertTransformOnTheLine §1.3. 0 sources compared (King, Grafakos, Pichorides not readable). Largest share King, 49 of the README's 72 mentions of a source by name (Grafakos 14, Pichorides 6, DLMF 3). Contents not compared with King's table of contents (not read). The change adds, removes and reorders no layer.
- Research link: Layer 1 is M. Riesz's theorem on the circle with Pichorides' sharp constant (Pichorides 1972), the basis of `Lᵖ` convergence of Fourier series. Layer 4 is Tricomi's inversion of the airfoil equation (King 2009, Ch. 11), used for Cauchy-kernel singular integral equations: thin-airfoil, crack and contact problems. Rests on the README's references and its downstream-consumers section.
- Scope: mainstream mathematics — King, *Hilbert Transforms* (Cambridge University Press, 2009; DOI landing at cambridge.org seen); Grafakos, *Classical Fourier Analysis*, 3rd ed. (Springer, 2014; DOI prefix only, page not read); Pichorides, *Studia Math.* 44 (1972), 165–179 (DOI landing at the journal's impan.pl page, volume 44, seen).

## Not verifiable

- King, *Hilbert Transforms*, vols. 1–2: the seeded sample's locators in 1.1–1.3, 2.1–2.2, 3.1–3.2, 4.1–4.2. The DOI lands on cambridge.org, a host in no licence class; no open copy.
- Grafakos, *Classical Fourier Analysis*, 3rd ed.: the locators in 1.1–1.3 and 2.1. Springer DOI, paywalled, uncertified.
- Pichorides 1972, *Studia Math.* 44: the bound of 1.3. The DOI lands on impan.pl, a host in no licence class.

## Source issues

- none

## For the human reviewers

- Not tested: King's *Hilbert Transforms* carries 49 of the README's 72 mentions of a source and could not be read. Wording and arrangement were not compared with it, and no locator was checked.
- Licence: the README's "Prior formalization" section credits lean-SFIT (commit `33d8c89`) and lean-DLMF. Neither repository nor its licence was read.
