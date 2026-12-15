# Review of MehlerFockAndOtherIndexTransforms (pull request #6148 at 02a6f5c)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review (the Summary's claim of Mehler's cosine integral at every complex order) is repaired, and so are its four small corrections and its format note; the repairs introduce no new problem. The changed passages were recomputed (the Weber–Macdonald integral against DLMF 10.43.26, Euler's transformation, the inner integral of 2.2) and agree; the Lean file elaborates with 18 `sorry` warnings. One format note, not blocking. The four books (Lebedev, Sneddon, Yakubovich, Yakubovich–Luchko) still could not be read, which a human should note.

## N01 — The supplier contract for SpecialFunctionsLegendre §1.1 does not name 5.1

The `*Needs:*` line of 5.1 now cites SpecialFunctionsLegendre §1.1 (for the definition of `P^{−μ}_ν` in the conical form), while the entry for §1.1 under "From SpecialFunctionsLegendre" gives only "(Conventions)". It would read "(Conventions, 5.1)".

## Questions for the author

- The Conventions cite Sneddon (7-6-1), p. 390, for the transform of order `0` in the variable `x = cosh α`, and 4.1 now cites "the display before (7-6-1)" for the transform with `P^m`. Are both locators as intended (the order-`m` transform displayed first, (7-6-1) the order-`0` one)? I could not read Sneddon.

## Previous findings

- R01 — repaired: the Summary reads "Mehler's cosine integral at every complex degree and every complex order `−μ` with `Re μ > −1/2`", the hypothesis of 1.1 and of its Lean form.
- C01 — repaired: the route of 1.1 cites "DLMF 15.8.1, its §5.1"; the `*Needs:*` lines of 1.1 and 4.1 and the supplier contract cite SpecialFunctionsHypergeometric §5.1, which states 15.8.1; no citation of its §4.1 remains.
- C02 — repaired: 5.1 and its docstring cite DLMF 10.43.26 with `λ = 1 − α`, `a = 1`, `b = x`; "Not owned here" says SpecialFunctionsBessel leaves it out and 5.1 owns the case `K_{iτ}`, "the general order is not claimed here".
- C03 — repaired: the description has the sentence of R01 with `Re μ > −1/2`, lists SpecialFunctionsHypergeometric §§1.2, 1.4, 5.1, 7.1, and states the ownership of the case of DLMF 10.43.26.
- C04 — repaired: the `*Needs:*` line of 5.1 opens with 4.1 and lists SpecialFunctionsLegendre §1.1 (the contract entry lags: N01).
- N01 — repaired: the route of 2.2 applies DLMF 5.12.7 "at `a = 1/2`"; the route of 5.1 uses `c` as its own summation parameter, defined in the sentence.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 5.1 Weber–Macdonald integral (docstring and locator changed) | `(α, μ, x, τ) = (0.9, 0.4, 1.3, 0.7)`; `(0.5, −0.3, 0.6, 2.0)`; DLMF 10.43.26 at `λ = 0.1`, `a = 1`, `b = 1.3` | quadrature `0.51350221982962202` vs right side `0.51350221982962199`; `0.0506806` both (6 digits, singular integrand); DLMF form `0.51350221982962196` | holds; the stated substitution is right; `Re(ν+1−λ) > |Re μ_K|` becomes `Re(α+μ) > 0` | none |
| 5.1 conical form (new `*Needs:*` item) | `z = 2x² + 1`, `ν = −1/2 + iτ/2` in DLMF 14.3.6 | `(z−1)/(z+1) = x²/(x²+1)`, `ν+1 = (1+iτ)/2`, `−ν = (1−iτ)/2`, so `𝐅 = x^{−μ}(x²+1)^{μ/2} P^{−μ}_ν` | uses SpecialFunctionsLegendre §1.1 as now listed | none |
| 1.1 Euler's transformation (citation changed) | `(a, b, c, z) = (0.3+0.2i, 1.1, 0.7, −0.8)` | `0.7560569002832565 − 0.1392115129430562i` vs `0.7560569002832563 − 0.1392115129430561i` | DLMF 15.8.1, in SpecialFunctionsHypergeometric §5.1 | none |
| 2.2 inner integral (parameter name changed) | `(β, s) = (1.1, 0.7)`; 5.12.7 at `a = 1/2`, `b = (β+is)/(2π)` | `0.52978426697000534` both sides; `∫ cosh(2bt)/cosh t = 1.6643663611 + 0.3432482661i = B(1/2+b, 1/2−b)/2` | holds; the parameter is `a` | none |
| Summary, order restriction (R01) | `μ = −1/2`, `(ν, a) = (1.4, 0.8)` | `P^{1/2}_ν(cosh a) = 2.0281409575 ≠ 0` while `Γ(μ+1/2)⁻¹ = 0` | restriction necessary, now stated | none |

The rows for the untouched statements stand as in the previous review, of `8776424`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | SpecialFunctionsLegendre §§1.1–1.2, 8.3, 11.2 | main | yes | unchanged; headings present |
| 1.1 | SpecialFunctionsRankOneSymmetricSpaces §§0.1, 1.3 | main | yes | unchanged |
| 1.1 | SpecialFunctionsHypergeometric §§1.4, 7.1 | main | yes | 15.8.18 in §7.1 |
| 1.1 | SpecialFunctionsHypergeometric §5.1 | main | yes | 15.8.1, `regularizedGaussHypergeometric_euler` (changed) |
| 2.2 | KontorovichLebedevTransform §1.1 | open pull request | yes | cosine form |
| 2.2 | FractionalIntegralsAndAbelIntegralEquations §4.2 | open pull request | yes | unchanged |
| 2.2 | SpecialFunctionsLegendre §8.3 | main | yes | unchanged |
| 2.2 | SpecialFunctionsHypergeometric §1.4 | main | yes | unchanged |
| 2.2 | SpecialFunctionsGamma §2.1 | main | yes | 5.12.7, `Complex.integral_cosh_div_cosh_cpow` |
| 4.1 | SpecialFunctionsHypergeometric §§5.1, 7.1 | main | yes | §5.1 changed |
| 4.1 | SpecialFunctionsRankOneSymmetricSpaces §§0.1, 1.2 | main | yes | unchanged |
| 4.1 | FractionalIntegralsAndAbelIntegralEquations §§4.1–4.2 | open pull request | yes | unchanged |
| 4.1 | KontorovichLebedevTransform §1.1 | open pull request | yes | unchanged |
| 5.1 | KontorovichLebedevTransform §§1.1–1.2, 2.1 | open pull request | yes | cosine form; `|K_{iτ}| ≤ K_0` (case `δ = 0`); `kontorovichLebedev` |
| 5.1 | FourierCosineSineAndHankelTransforms §2.1 | open pull request | yes | `hankelTransform` |
| 5.1 | SpecialFunctionsLegendre §1.1 | main | yes | DLMF 14.3.6 with `𝐅` (new) |
| 5.1 | SpecialFunctionsBessel §11.2 | main | yes | 10.22.49 on `Re(μ + ν) > 0` |
| 5.1 | SpecialFunctionsGamma §2.1 | main | yes | 5.12.7 |
| 5.1 | SpecialFunctionsHypergeometric §1.4 | main | yes | unchanged |

- Source locators checked this round: DLMF 10.43.26 (its form recomputed numerically against the stated substitution; read against the text in the previous review) and DLMF 15.8.1 and 5.12.7 through the supplier sections that state them. SpecialFunctionsBessel's "Beyond" and "Not owned" lists were opened: both leave 10.43.26 out, as the new scope line says.
- Cross-roadmap citations resolved: 19 rows above, all state what is used.
- Dependency check: `depcheck: 30 roadmaps, 120 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Elaboration of `Suggested.lean`: 18 `sorry` warnings, no error, no other warning. The diff changes one docstring and no statement, so the elaborated signatures stand.
- The pull request changes nothing outside the folder (3 files, 1277 insertions).
- Automatic checks: all pass except the section-comment check below; a bare `import Mathlib` is noted and is no remark.

Overlap check: read SpecialFunctionsSU11MatrixElements, SpecialFunctionsRankOneSymmetricSpaces, SpecialFunctionsLegendre (main), KontorovichLebedevTransform, FourierCosineSineAndHankelTransforms, FractionalIntegralsAndAbelIntegralEquations (open); owners as in the previous review; DLMF 10.43.26: SpecialFunctionsBessel leaves it out, and this roadmap now owns the case `K_{iτ}` with real `τ` explicitly.

Source independence: changed passages only; 3 passages compared with 1 source (DLMF 10.43.26, 15.8.1, 5.12.7), none shared; largest share DLMF, 33 of about 71 locators; arrangement not compared again (no layer added, removed or reordered). Sneddon, Yakubovich, Lebedev and Yakubovich–Luchko could not be read.

Research link: Layer 3 is Lebedev's inversion theorem (Lebedev 1965, (8.9.2)); Layers 4–6 state the generalized Mehler–Fock transformation of DLMF §14.20(vi) and the compositions and inversion of Yakubovich (1996, Ch. 3) and Yakubovich–Luchko (1994, Ch. 7), read as Jacobi transforms; rests on the README's Summary and References and on DLMF §14.20.

## Not verifiable

- Sneddon, "the display before (7-6-1)", p. 390 (the changed locator of 4.1), and every other locator into Sneddon, Lebedev, Yakubovich (including (1.101), p. 15, beside the new DLMF locator) and Yakubovich–Luchko: no legal copy, as in the previous review.
- The comparison of `Suggested.lean` with lean-SFIT and lean-DLMF was not made.

Automatic checks set aside as false positives: a section comment of the Lean file was reported as having no declaration under it; it is followed by the `#check` lines that pin the library declarations the README names, which is what that section is for.

## Source issues

- none

## For the human reviewers

- **Not tested.** Lebedev, Sneddon, Yakubovich and Yakubovich–Luchko (38 of about 71 locators, `README.md` References) could not be read legally; wording and arrangement were compared with DLMF only.
- **Licence.** `README.md`, "Prior formalization", says the targets are stated in lean-SFIT (Apache 2.0, the author's repository) and partly proved there and in lean-DLMF; `Suggested.lean` was not compared with those files.
