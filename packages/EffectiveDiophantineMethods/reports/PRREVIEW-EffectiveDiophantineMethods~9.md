# Review of EffectiveDiophantineMethods (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 78 changed lines since `7d85c93`. The change adds §§3.30–3.31 (the rational points of the genus-two models of `X₁(16)` and `X₁(18)` under a rank datum `rank J(ℚ) ≤ 0`), a Morton (1998) reference entry and one line in Downstream consumers. Every number in the two new sections was recomputed and is correct: discriminants, point counts over `𝔽_p` and `𝔽_(p²)`, `#J(𝔽_p)`, the orders of the cuspidal classes, the structure `ℤ/2 × ℤ/10` and `ℤ/21`, and the relations `13D, 9D, 3D, 19D`. Both locators agree with the sources. No finding. Accepted with one small correction (the new Downstream consumers line names a consumer that does not use §§3.30–3.31) and one format note on untouched text. Nothing is left for a human to decide.

## C01 — The new Downstream consumers line says AdelicImagesAndModularCurves uses §§3.30–3.31, but that roadmap keeps both gaps declared and cites neither section

A reader of Downstream consumers (README line 7788: "AdelicImagesAndModularCurves uses the genus-two point lists of §§3.30–3.31 with their rank data") would take the `X₁(16)` and `X₁(18)` point lists as consumed under their rank data. AdelicImagesAndModularCurves (unchanged by this pull request) does not use them. Its §6.4 still consumes both lists under the declared gaps `gap:x1-16-rational-points` and `gap:x1-18-rational-points`. Its contract asks for the lists without any rank hypothesis and leaves the certification to this roadmap (its README lines 2335–2336 and 3282–3295). ArithmeticDynamics at this head likewise keeps both gaps for its §§3.57 and 3.77. It says explicitly that §§3.30–3.31 assume a rank datum that it does not (its README line 10339). The pull request's own description, under "Gaps that stay declared", agrees with the consumers.

Would replace line 7788 by: "AdelicImagesAndModularCurves (§6.4) and ArithmeticDynamics (§§3.57, 3.77) ask for the point lists of the curves of §§3.30–3.31 without a rank hypothesis, under their declared gaps `gap:x1-16-rational-points` and `gap:x1-18-rational-points`; §§3.30–3.31 state these lists under the rank datum `rank J(ℚ) ≤ 0`." Deleting the line would also be correct.

## N01 — Untouched text: README §1.3, proof sketch (line 833): a code span still ends inside "i.e."

The span reads "`…cC·exp(−δX), i.e`. `X < (1/δ)log(cC/μ)`". The previous review found this kind of span at five places; this is the only one left. Would read "`… < cC·exp(−δX)`, i.e. `X < (1/δ)log(cC/μ)`".

## Previous findings

These are the findings of the previous review of this folder, made when the roadmap was first added. Each was checked against this head.

- R01 (§3.7 cited as the rank datum of a Jacobian): repaired. §3.7 is now cited only for elliptic curves: §3.21, line 3378, "an algebraic descent bound: §3.7, §3.11 or §3.23", and §3.22 (i). No Layer 4–5 citation remains.
- R02 (§3.9 stated the definition of §3.8 as an equivalence): repaired. §3.9, line 2958, now states the Hensel-class criterion: "on one of the two charts of §3.8, some class `x_k + p^kℤ_p` with `k ≤ ord_p(disc g) + 1`".
- R03 (Checks written as verdicts of a procedure): repaired. "passes the complete homogeneous finite check" and the verdicts of the same kind no longer occur.
- R04 (cut code spans, dangling symbols, a damaged sentence, a repeated Check): partly repaired. The "e.g" spans, "(iv)", "`[E(ℚ)/T : L]`" and "a separate finite arithmetic conditions" are gone. One span cut at "i.e" remains in §1.3; it is N01 above.
- R05 (a §6.7 Check fails in characteristic 2): repaired. Line 6276 now reads "With `D Ω = +ω` (the 2021 convention) and `2ω ≠ 0`".
- R06 (works cited and absent from the References): repaired. References lines 8276–8302 list Bilu–Parent–Rebolledo, Bruin–Poonen–Stoll, Diamond–Shurman, Silverman (2009) and Stichtenoth.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.30 model and discriminant | `f = −u⁵ + 2u⁴ + 2u² + u`; `u ↦ −u` | expansion of `u(u²+1)(1+2u−u²)` agrees on `u = −3…3`; `disc f = −2¹¹`; `f(−u) = u(u²+1)(u²+2u−1)` | correct; good reduction at 3, 5, 7 |
| §3.30 point counts at 3 | `𝔽₃`, `𝔽₉` | `u = 0`: 1 point; `f(1) ≡ f(2) ≡ 1`: 2 + 2; `∞`: 1; `#C(𝔽₃) = 6`, `#C(𝔽₉) = 10`, `#J(𝔽₃) = (36+10)/2 − 3 = 20` | correct |
| §3.30 Check at 5 and 7 | `p = 5, 7` (also 11, 13) | `(N₁, N₂) = (8, 26), (8, 30)`, `#J = 40, 40`; at 11, 13: 100, 200 | correct |
| §3.30 `J(ℚ) ≅ ℤ/2 × ℤ/10` | Cantor's algorithm over ℚ on `U⁵ + 2U⁴ + 2U² − U` (`u = −U`); `T = [(0,0) − ∞]`, `P = [(1,2) − ∞]` | orders 2, 10, 10, 10, 10; 20 elements generated, 3 of order 2; `[(−1, ±2) − ∞] = T + 3P, T + 7P`; `[(1, −2) − ∞] = 9P` | correct |
| §3.30 reduction at 3 | the five classes in `J(𝔽₃)` | orders 2, 10, 10, 10, 10, generating all 20 elements; six listed points reduce to six distinct points of `C(𝔽₃)` | correct |
| §3.30 sextic model for §3.23 | `w⁶f(2 + 1/w)` | `10w⁶ − 7w⁵ − 30w⁴ − 24w³ − 8w² − w`, disc `−2¹¹`, rational root `w = 0`: separable sextic, §3.23(c) index 1 | valid input to §3.23 |
| §3.30 Checks on points, `J(ℚ)[2]` | `f(±1)`, `f(2)`; factors of `f` | `4, 4, 10`; irreducible factors `u`, `u² + 1`, `u² − 2u − 1` (disc 8): `2^(3−1) = 4` | correct |
| §3.31 model and discriminant | `g = x⁶ + 2x⁵ + 5x⁴ + 10x³ + 10x² + 4x + 1` | `disc g = −2¹⁵·3⁴`; `g(0) = g(−1) = 1`; equation identical to poonen1995 line 207 | correct |
| §3.31 point counts | `𝔽₅`, `𝔽₂₅`, `𝔽₇`, `𝔽₁₁` | `g mod 5` at 0…4: 1, 3, 2, 3, 1; `#C(𝔽₅) = 6`, `#C(𝔽₂₅) = 16`, `#J(𝔽₅) = 21`, `#J(𝔽₇) = 63`, `#J(𝔽₁₁) = 84` | correct |
| §3.31 `J(ℚ) ≅ ℤ/21` and relations | quintic models `x = α + 1/t` over `𝔽₁₁` (`α = 1, 5`), `𝔽₄₁`, `𝔽₄₃` | `ord D = 21`; `[(0,1)−∞₊] = 13D`, `[(0,−1)−∞₊] = 9D`, `[(−1,1)−∞₊] = 3D`, `[(−1,−1)−∞₊] = 19D`; orders 21, 7, 7, 21 | correct at all three primes |
| §3.31 involution Check | `ιP + P ∼ ∞₊ + ∞₋` | `13 + 9 = 3 + 19 = 22 ≡ 1 (mod 21)` | correct |
| §3.31 rank datum, index part | Galois-stable triples of roots | `g = N(x³ + (1 − 2√−2)x² − (2 + 2√−2)x − 1)` over `ℚ(√−2)`: §3.23(c) index 1; `J(ℚ)[2] = 0` | consistent with `ℤ/21` |
| Locators of §§3.30–3.31 | morton1998 p. 93; poonen1995 p. 6 | morton1998 lines 168–183: model (6), Prop. 3, six points credited to Washington; poonen1995 lines 204–211 | as cited |
| Downstream consumers line (C01) | AdelicImagesAndModularCurves §6.4; ArithmeticDynamics §§3.57, 3.77 | both keep `gap:x1-16-…` and `gap:x1-18-…` declared; neither cites ED §3.30 or §3.31 | false: C01 |

- Source locators checked against the text: 2 (Morton 1998, Proposition 3 and the proof of Theorem 4, printed p. 93; Poonen 1995 arXiv v1, proof of Theorem 2, p. 6); both agree. Morton's `disc((w⁴ − 1)(w² + 2w − 1)) = −2²¹` (morton1998 line 163) recomputed. The seeded sample (§§0.9, 2.1, 2.10, 2.31, 3.3, 4.5, 4.21–4.23, 5.1, 5.18, 5.23, 5.25, 6.1, 6.6) lies outside the changed and affected text.
- Library declarations: none opened; `Suggested.lean` is unchanged since the merge base.
- Cross-roadmap citations resolved on main: JacobianChallenge Layer D (relative Picard functor and Jacobian) and Layer F (Abel–Jacobi); HeightsRationalPointsAndObstructions Layer 1 (§1.7 Mordell–Weil; injectivity of reduction on torsion at good `q ≥ 3`); this README's §§3.20, 3.23, 3.26. Layer 3's Dependencies already list JacobianChallenge Layers D–F.
- Record: the diff is 78 pure insertions; no layer, item or id is removed, renumbered or retitled; §§3.30–3.31 are new ids at the end of Layer 3.
- Automatic checks: every check passed. `lake env lean` on `Suggested.lean`: twelve `declaration uses sorry` warnings, nothing else. Nothing changed outside the folders this pull request owns.
- Dependency check: `depcheck: 48 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. Suppliers JacobianChallenge (1) and HeightsRationalPointsAndObstructions (153) precede this roadmap (190); ArithmeticDynamics (371) and AdelicImagesAndModularCurves (391) follow.
- Downstream-use check: not run (review of a change); the consumers of the new sections are discussed in C01.
- Overlap check: read ComputationalNumberTheory, DiophantineApproximationAndTranscendence, ArithmeticDynamics, AdelicImagesAndModularCurves (and every open checkout for the two models). The point lists of the `X₁(16)` and `X₁(18)` models: owner this roadmap (§§3.30–3.31). ArithmeticDynamics and AdelicImagesAndModularCurves consume them under declared gaps. No other roadmap states them.

Source independence: 6 passages compared with 2 sources (§3.30 statement, proof sketch and source line; §3.31 statement, proof sketch and source line, against morton1998 p. 93 and poonen1995 p. 6), none shared beyond the forced equations and point lists (longest common run: "six rational points", 3 words, poonen1995 line 209); arrangement not compared (no layer added, removed or reordered).

Research link: §§3.30–3.31 are the rational points of `X₁(16)` and `X₁(18)` that Morton (1998) uses to exclude rational 4-cycles of `z² + c` and Poonen (1995/1998) uses to classify rational preperiodic points. AdelicImagesAndModularCurves §6.4 requests them for Mazur's torsion theorem. Based on the README's summary and Downstream consumers, morton1998 p. 93 and poonen1995 p. 6.

## Not verifiable

- Whether the `x − T` descent of §3.23 actually gives `H′ = 0` for either curve, so that the rank datum exists. The 2-Selmer groups were not computed; only the index of §3.23(c), which is 1 for both models, was checked.
- Washington's determination of `X₁(16)(ℚ)`, which Morton cites, and Elkies' identification of Poonen's curve with `X₁(18)` (a private communication) were not read. The new sections cite only Morton's and Poonen's statements of them.

## Source issues

- none

## For the human reviewers

- none
