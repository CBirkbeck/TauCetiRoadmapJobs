# Review of ConjugateFunctionAndFiniteHilbertTransform (pull request #7019 at 635f4b1)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `cb36662`. The folder is identical to the one the last review read: the one changed line, the contract entry for HilbertTransformOnTheLine §1.3, records that the line truncations converge to the principal value in `Lᵖ`, `1 < p < ∞`. That section on main states this, the route of the circle's M. Riesz theorem in 1.3 uses it, and the values recomputed on both sides agree. No findings, small corrections or format notes. King, Grafakos and Pichorides could not be read legally, so no source locator was checked against its text; that is left to the human reviewers.

## Previous findings

The previous review (of `56298b1`) had no finding, small correction or format note. The commit between that head and this one changes only SolvingPolynomialEquationsByRadicals; this folder's two files are unchanged since.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Changed contract line ↔ HilbertTransformOnTheLine §1.3 (`Lᵖ` convergence of the line truncations, `1 < p < ∞`) | `f = 1_{[0,1]}`, `p = 2`, `ε = 0.1, 0.01` | `H f − H_ε f = π⁻¹ log(dist/ε)` within `ε` of an end point, else `0`; `‖·‖₂² = 8ε/π²`, so `‖·‖₂ = 0.28471, 0.090032` → 0 | the supplier's statement holds on the instance | none |
| Same, at the excluded exponents | `p = 1`, `p = ∞`, same `f` | `H f(x) = π⁻¹ log|x/(x−1)| ~ 1/(πx)` at infinity, not integrable; unbounded like `π⁻¹ log x` at `0⁺` | the range `1 < p < ∞` of the entry is needed | none |
| 1.3 M. Riesz on the circle, `tendsto_eLpNorm_circleConjugateTruncated_sub` (the statement whose route uses the entry) | `f = e_1`, `ε = 0.1, 0.01`, any `p` | truncation `−2i(1/2 − ε − sin(2πε)/(2π)) e_1`: `−0.612902 i`, `−0.960013 i`; distance to `−i e_1`: `0.387098`, `0.039987` in every `Lᵖ` → 0 | agrees with the convention `ẽ_1 = −i e_1` and the Lean hypotheses (`1 < p`, `p ≠ ∞`) | none |
| 1.3 route clause, circle kernel against line kernel | `cot(πt) − 1/(πt)` on `0 < t ≤ 1/2` | at `t = 1/2`: `0 − 2/π = −0.63662`; near `0`: `−πt/3 → 0`; bounded | the difference kernel is bounded, so the entry supplies what the route uses | none |

Supplier citations of the changed section:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Exact supplier contracts, From HilbertTransformOnTheLine (the §1.3 entry) | HilbertTransformOnTheLine §1.3 | yes, on main | yes | its item on `Lᵖ`, `1 < p < ∞`: the truncations converge in `Lᵖ` and almost everywhere, and the limit lies in `Lᵖ` |
| 1.3, M. Riesz route (untouched; relies on the entry) | HilbertTransformOnTheLine §1.3 | yes, on main | yes | same item |

- Dependency check output: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read StieltjesTransform, RadonTransform, MehlerFockAndOtherIndexTransforms, HilbertTransformOnTheLine, TemperedDistributionsHomogeneousAndPrincipalValue, FourierTransformPositivityInversionAndClassicalPairs (SpecialFunctionsBessel searched by object only); nothing shared. The line Hilbert transform is owned by HilbertTransformOnTheLine and cited, not restated, by this roadmap, StieltjesTransform and RadonTransform; none of them states the circle conjugate function, the finite Hilbert transform or the airfoil equation. No other open pull request changes this roadmap, and none drops an id it cites.
- Record check: README at the merge base against this head: 4 layers and all items kept, no heading changed; `Suggested.lean` unchanged.
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings and no error; no `set_option`, no sorry'd data. Signatures were not rechecked with `#check` this round since the file is byte-identical to the one checked last round.
- Automatic checks: all passed at this head. No change outside the folders the pull request names as its own.
- Description read against the head: its row for this roadmap and "Nothing here changes what a target states" are true of this folder. Its sentences on SolvingPolynomialEquationsByRadicals (left out) and PolynomialsOverFiniteFields (a row of the table) describe the branch's live tip `4f5790e`, two commits past this head; those commits do not touch this folder, so no correction is raised.
- Source independence: changed passages only; 1 passage compared (the changed contract line), which cites no source and shares only the mathematical phrase "the truncations converge … in `Lᵖ`" with HilbertTransformOnTheLine §1.3; 0 sources compared (King, Grafakos, Pichorides not readable); largest share King, as counted last round 49 of 72 mentions of a source; contents not compared (King's table of contents not read; the change adds, removes and reorders no layer).
- Research link: Layer 1 is M. Riesz's theorem on the circle with Pichorides' sharp constant (Pichorides 1972), the basis of `Lᵖ` convergence of Fourier series; Layer 4 is Tricomi's inversion of the airfoil equation (King 2009), used for Cauchy-kernel singular integral equations. Rests on the README's references and downstream-consumers section.
- Scope: mainstream mathematics — King, *Hilbert Transforms* (Cambridge University Press, 2009); Grafakos, *Classical Fourier Analysis*, 3rd ed. (Springer, 2014); Pichorides, *Studia Math.* 44 (1972), 165–179; venues as verified by the previous review (publisher and journal landing pages), repeated since the change adds no section, target or source.

## Not verifiable

- King, *Hilbert Transforms*, vols. 1–2: the seeded sample's locators in 1.1–1.3, 2.1–2.2, 3.1–3.2, 4.1–4.2. Paywalled at the publisher; no open copy.
- Grafakos, *Classical Fourier Analysis*, 3rd ed.: the locators in 1.1–1.3 and 2.1. Paywalled at the publisher.
- Pichorides 1972, *Studia Math.* 44: the bound of 1.3. The journal's host is in no licence class the sources service reads.

## Source issues

- none

## For the human reviewers

- Not tested: King's *Hilbert Transforms* carries most of the README's source locators and could not be read. Wording and arrangement were not compared with it, and no locator was checked.
- Licence: the README's "Prior formalization" section credits lean-SFIT and lean-DLMF. Neither repository nor its licence was read.
