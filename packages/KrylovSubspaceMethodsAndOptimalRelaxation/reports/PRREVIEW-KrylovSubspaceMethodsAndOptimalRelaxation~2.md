# Review of KrylovSubspaceMethodsAndOptimalRelaxation (pull request #3320 at 8dc7208)

**Verdict:** accepted

**Summary.** Accepted: the 78 changed lines repair all four small corrections and both format notes of the previous review, and each repaired formula, value and locator was recomputed or read again in the source; the changes introduce no new problem. There are no findings, no small corrections and no format notes. For the humans, the three points of the previous review stand: most of the cited books could not be read legally, among them the one cited most, and the author's own earlier formalization is named as a source.

## Previous findings

- C01 — repaired: the negative control of §4.3 now reads "`9 − 4√5 = 0.0557`, at `ω = 4√5 − 8 = 0.9443`"; recomputed as 0.055728 at 0.944272.
- C02 — repaired: §4.2 has `det(λ D + ω λ L + ω U − (1 − ω) D) = 0`; §1.3 has `Q_mᴴ p(A) b = ‖b‖ p(H_m) e₀` for `deg p ≤ m`, with `χ(H_m) = 0`.
- C03 — repaired: the `*Needs:*` line of §4.2 cites IterativeMethodsForLinearSystems §2.1; the build paragraph gives §2.1 to §4.2 and §2.3 to §4.4, as the layers do.
- C04 — repaired: SaI is the SIAM 2003 edition, cited as Proposition 6.5 and (6.6)–(6.7), p. 161; Theorem 1.33, p. 31; Theorem 5.10, p. 145; Proposition 6.32, p. 216; §9.2.1 and Algorithms 9.1–9.2, pp. 276–278.
- N01 — repaired: `g_j = √(f_j² − f_{j+1}²)` and `f_n = 0` are in code spans in the route of §5.4.
- N02 — repaired: the Conventions say "§§5.2–5.4 are stated for complex matrices; §5.1 and Layer 6 work over `𝕜`", and the headlines of §§5.2–5.3 and their docstrings say "a complex matrix".

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| 4.3 negative control, `A = [[1, 1/2], [−1/2, 1]]` | `ω = 4√5 − 8`, `ω ∓ 10⁻³`, grid of step 10⁻⁴ on (0, 2) | `ρ(L_ω)` = 0.0557281 at 0.9442719; 0.0567281 below, 0.0727683 above; `9 − 4√5` = 0.0557281; grid minimum 0.0558 | true |
| 4.2 route, determinant | `λ(D + ωL) − ((1 − ω)D − ωU)` against `sorMatrix` as copied from the supplier | `(D + ωL)⁻¹((1 − ω)D − ωU)`; `D + ωL` invertible for nonzero diagonal, so `λ ∈ spec` iff `det(λD + ωλL + ωU − (1 − ω)D) = 0` | true |
| 1.3 route, `Q_mᴴ p(A) b = ‖b‖ p(H_m) e₀` | `deg p ≤ m − 1`; `p = Xᵐ`; `m = 1`, `b = e₀` of the Check | `A^j b = ‖b‖ Q_m H_m^j e₀` for `j < m`; `A^m b = ‖b‖ (Q_m H_m + h q_m e_{m−1}ᵀ) H_m^{m−1} e₀`, `Q_mᴴ q_m = 0` | true under `dim K_m = m` |
| 5.2, 5.3 headlines (docstrings and prose changed) | signatures in `Suggested.lean` against the new prose | both over `Matrix ι ι ℂ`; 5.3 concludes `Nonempty ι → ν ≤ ‖A‖`, prose "when the order is positive"; 5.2 has `IsUnit V` | agree |
| Conventions, field of each layer | sections of `Suggested.lean` | 5.1 and Layer 6 under `[RCLike 𝕜]`; 5.2–5.4 over `ℂ` (5.4 on `Fin n`) | agree |
| 6.1 preconditioned operator, locator | SaI §9.2.1 | self-adjointness of `M⁻¹A` in the `M`-inner product on p. 277; change of variables and identical iterates pp. 278–279 | supports |

The rows for the untouched statements stand as in the previous review, of `a328cb9`.

- Source locators checked against the text: 8, all in SaI, SIAM 2003 (Proposition 6.5 with (6.6)–(6.8), p. 161, SaI line 7295; Theorem 1.33, p. 31, line 1823; Theorem 5.10, p. 145, line 6715; Proposition 6.32, p. 216, line 9805; §9.2.1, p. 276, line 12276; the `M`-inner product, p. 277, line 12285; Algorithm 9.1, p. 277, line 12302; Algorithm 9.2, p. 278, line 12345).
- Seeded sample: of its 15 targets the diff touches §§1.3, 4.2, 4.3, 5.3 and 6.1; each is a row above or a locator in the previous bullet (Theorem 5.10 is for a real positive definite matrix, as the README says).
- Library declarations: none changed; the definitions `sorMatrix` and `jacobiMatrix` of `Suggested.lean` were read again for the route of §4.2.
- Cross-roadmap citations resolved: IterativeMethodsForLinearSystems §2.1 (splittings and iteration matrices, with `jacobiMatrix` and `sorMatrix`) and §2.3 (Kahan's bound) on main.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no file changed outside the roadmap folder.
- Elaboration of `Suggested.lean`: no error, `sorry` the only warning (28). The diff changes two docstrings and no signature, so the elaborated types stand as compared in the previous review.
- Automatic checks: all passed at this head.
- Pull-request text: the diff adds or removes no section, declaration or supplier; the title and description describe this head.

Overlap check: read the scope sections of DenseEigenvalueAlgorithms, KrylovMethodsAndOrthogonalPolynomials, RegularSplittingsAndMMatrices, MatrixFactorizationsAndSparseElimination and IterativeMethodsForLinearSystems in the previous review; the change touches no ownership statement and no open pull request changes this roadmap or drops an id it cites; nothing shared.

Source independence: changed passages only; 6 passages compared with 1 source (SaI), none shared beyond formulas the mathematics forces; largest share TB, 13 of 48 locators; no layer added, removed or reordered, so the arrangement was not compared again; the texts and contents pages of TB, V, Ha, SB, G, LS, P and QSS could not be read.

Research link: the README's sources place Layer 5 at the Greenbaum–Pták–Strakoš theorem and the field-of-values bound for GMRES (Liesen and Strakoš 2013; Greenbaum 1997), Layer 4 at Young's theory of SOR (Varga 2000; Hackbusch 2016) and §1.5 at the Kaniel–Paige–Saad bounds (Parlett 1998; Saad 2011); it rests on the README and on SaE.

## Not verifiable

- TB (Trefethen and Bau): no legal copy found; the locators of §§1.1–1.4, 2.1, 5.1, 5.2 into it were not checked.
- V (Varga) and Ha (Hackbusch): paywalled; the locators of §§3.1, 3.2, 4.1–4.4, 6.1–6.3 into them were not checked.
- SB (Stoer and Bulirsch): no legal copy found; the locators of §§2.1–2.2 were not checked.
- G (Greenbaum) and LS (Liesen and Strakoš): no legal copy found; the locators of §§5.2–5.4 into them were not checked.
- P (Parlett) and QSS (Quarteroni, Sacco, Saleri): no legal copy found; the locators of §1.5 into them were not checked.

Automatic checks set aside as false positives: four dotted theorem names of the README reported as found nowhere are declared in `Suggested.lean` under the roadmap's namespace; six section binders reported as dropped are unused instance arguments (`DecidableEq`, `Fintype`) of copied definitions, and no hypothesis is lost.

## Source issues

- none

## For the human reviewers

- **Licence.** The README's "Prior formalization" section names the author's own lean-NASC repository (Apache-2.0, commit 609a366) and seven of its declarations as counterparts of targets here; the repository was not opened in this review.
- **Not tested.** TB has the largest share of the locators (13 of 48) and neither its text nor its contents page could be read legally; the wording and arrangement checks were made against SaE and SaI only.
- **Not tested.** Eight of the ten references are paywalled books; their theorem numbers and pages stand on the author's word.
