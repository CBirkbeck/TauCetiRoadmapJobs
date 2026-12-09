# Review of EffectiveDiophantineMethods (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 78 changed lines since `7d85c93`. The folder is unchanged since the head the previous review read; the change is §§3.30–3.31 (the rational points of the genus-two models of `X₁(16)` and `X₁(18)` under a rank datum `rank J(ℚ) ≤ 0`), a Morton (1998) reference entry and one line in Downstream consumers. Every number in the two new sections was recomputed independently and is correct (discriminants, point counts, `#J(𝔽_p)`, the orders of the classes, `ℤ/2 × ℤ/10` and `ℤ/21`, the relations `13D, 9D, 3D, 19D`), and both source locators agree with the texts. No finding. Accepted with two small corrections (the new Downstream consumers line, still as in the previous review, and one sentence of the description) and one format note on untouched text; nothing is left for a human to decide.

## C01 — The new Downstream consumers line says AdelicImagesAndModularCurves uses §§3.30–3.31, but that roadmap cites neither section and keeps both gaps declared

A reader of Downstream consumers (README line 7788: "AdelicImagesAndModularCurves uses the genus-two point lists of §§3.30–3.31 with their rank data") would take the two point lists as consumed under their rank data. AdelicImagesAndModularCurves, which this pull request does not change, does not cite §3.30 or §3.31: its §6.4 takes both lists under the declared gaps `gap:x1-16-rational-points` and `gap:x1-18-rational-points`, without a rank hypothesis (its README on `main`, lines 2335–2336 and 3282–3295). ArithmeticDynamics at this head likewise keeps both gaps for its §§3.57 and 3.77 and says that §§3.30–3.31 assume a rank datum its theorems do not (its README line 10339). The description's "Gaps that stay declared" agrees with the consumers, not with this line.

Would replace line 7788 by: "AdelicImagesAndModularCurves (§6.4) and ArithmeticDynamics (§§3.57, 3.77) ask for the point lists of the curves of §§3.30–3.31 without a rank hypothesis, under their declared gaps `gap:x1-16-rational-points` and `gap:x1-18-rational-points`; §§3.30–3.31 state these lists under the rank datum `rank J(ℚ) ≤ 0`." Deleting the line would also be correct.

## C02 — The description lists only `gap:x1-16-rational-points` as staying declared in AdelicImagesAndModularCurves; that roadmap also keeps `gap:x1-18-rational-points`

Under "Gaps that stay declared" the description reads "`AdelicImagesAndModularCurves`: `gap:x1-16-rational-points`" and counts five gaps. AdelicImagesAndModularCurves on `main` declares both gaps for its §6.4 at `N = 16, 18` (its README lines 2371–2372 and 3282–3290), and §3.31 closes the second no more than §3.30 closes the first, for the same reason. The sentence would read "`AdelicImagesAndModularCurves`: `gap:x1-16-rational-points` and `gap:x1-18-rational-points`", with "Six gaps" in the sentence that introduces the list.

## N01 — Untouched text: README §1.3, proof sketch (line 833): a code span still ends inside "i.e."

The span reads "`…cC·exp(−δX), i.e`. `X < (1/δ)log(cC/μ)`". Would read "`… < cC·exp(−δX)`, i.e. `X < (1/δ)log(cC/μ)`".

## Previous findings

The previous review of this head's folder text (the folder has not changed since) had no finding. Its small correction C01 and its format note N01 are not repaired and are raised again above under the same numbers. The findings of the review made when the roadmap was first added (R01–R06) were checked as repaired by the previous review; the passages concerned are untouched since.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| §3.30 model, discriminant | `f = −u⁵ + 2u⁴ + 2u² + u` | `disc f = −2048 = −2¹¹`; `f(1) = f(−1) = 4`, `f(2) = 10` | correct; only bad prime 2 |
| §3.30 counts at 3 | `𝔽₃`, `𝔽₉` | `f mod 3` at 0,1,2: 0,1,1; `N₁ = 6`, `N₂ = 10`, `#J(𝔽₃) = (36+10)/2 − 3 = 20` | correct |
| §3.30 Check at 5, 7 | `𝔽₅, 𝔽₂₅, 𝔽₇, 𝔽₄₉` | `(N₁, N₂, #J) = (8, 26, 40)` and `(8, 30, 40)` | correct |
| §3.30 `J(ℚ) ≅ ℤ/2 × ℤ/10` | Cantor arithmetic over ℚ and over `𝔽₃` on `v² = U⁵ + 2U⁴ + 2U² − U` (`u = −U`) | orders of the five classes 2, 10, 10, 10, 10 over both; they generate 20 elements, 4 of order ≤ 2; `[(1,−2)−∞] = 9P`, `[(−1,±2)−∞] = T+3P, T+7P` | correct; reduction at 3 is onto `J(𝔽₃)` |
| §3.30 `J(ℚ)[2]` Check | factors of `f`; `f mod 3` | three irreducible factors, `2^(3−1) = 4`; mod 3 `u² + 1` and `u² + u + 2` stay irreducible (disc 2, 2 non-squares) | correct |
| §3.30 sextic for §3.23 | `w⁶·f(2 + 1/w)` | `10w⁶ − 7w⁵ − 30w⁴ − 24w³ − 8w² − w`, disc `−2¹¹`, root `w = 0` | degree 6, separable, has a rational point: meets §3.23's hypotheses |
| §3.31 model, discriminant | `g` as stated | `disc g = −2654208 = −2¹⁵·3⁴`; `g(0) = g(−1) = 1`; same equation as poonen1995 line 207 | correct |
| §3.31 counts | `p = 5, 7, 11` | `g mod 5` at 0…4: 1, 3, 2, 3, 1; `(N₁, N₂, #J) = (6, 16, 21)`, `(10, 40, 63)`, `(9, 109, 84)` | correct |
| §3.31 `ℤ/21`, relations | quintic models `x = α + 1/t` over `𝔽₁₁` (α = 1), `𝔽₄₁` (α = 4), `𝔽₄₃` (α = 11) | `ord D = 21`; `(0,1) ↦ 13D`, `(0,−1) ↦ 9D`, `(−1,1) ↦ 3D`, `(−1,−1) ↦ 19D`; orders 21, 7, 7, 21 at all three primes | correct |
| §3.31 involution Check | `P + ιP ∼ ∞₊ + ∞₋` | `13 + 9 = 3 + 19 = 22 ≡ 1 (mod 21)` | correct |
| §§3.30–3.31 proof routes | finite `J(ℚ)`, good odd prime | torsion injects at good `q ≥ 3` (§3.20 with HeightsRationalPointsAndObstructions Layer 1); `#J(𝔽₅) = 21` and `ord D = 21` in `J(𝔽₁₁)` force `ℤ/21` | routes close from named inputs |
| Locators | morton1998 printed p. 93; poonen1995 p. 6 | morton1998 lines 167–183: equation (6), Proposition 3, Theorem 4, six points credited to Washington; poonen1995 lines 203–210 | as cited |
| Downstream consumers line (C01) | AdelicImagesAndModularCurves on `main`; ArithmeticDynamics at this head | both keep `gap:x1-16-…`, `gap:x1-18-…`; neither consumes §3.30 or §3.31 | not as stated: C01 |
| Description, gaps that stay (C02) | AdelicImagesAndModularCurves on `main` | declares both gaps (lines 3282, 3290); description names one | C02 |

- Source locators checked against the text: 2 (Morton 1998, Proposition 3 and proof of Theorem 4, printed p. 93; Poonen arXiv v1, proof of Theorem 2, p. 6); both agree. The seeded sample (§§0.6, 0.8, 1.2, 2.21, 2.23, 3.1, 3.5, 3.13, 3.20, 3.24, 4.8, 5.15, 5.27, 6.1, 6.4) lies outside the changed text; of it, §3.20 is cited by the new sections and its statement on Jacobians (injectivity on all torsion at good `q ≥ 3`) was read and is what they use. The README flags no locator as unverified in the changed text.
- Library declarations opened: none; `Suggested.lean` is unchanged since the merge base, so the signature comparison and the one-tactic probe were not rerun.
- Cross-roadmap citations resolved on `main`: JacobianChallenge Layer D (relative Picard functor and Jacobian) and Layer F (Abel–Jacobi); HeightsRationalPointsAndObstructions Layer 1 (Mordell–Weil); this README's §§3.20, 3.23, 3.26. Layer 3's Dependencies already list all of them.
- Record: 78 insertions, no deletion; no layer, item or id removed, renumbered or retitled; §§3.30–3.31 are new ids at the end of Layer 3.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: twelve `declaration uses sorry` warnings and nothing else. No change outside the roadmap folders this pull request owns.
- Dependency check: `depcheck: 48 roadmaps, 186 edges, 0 problem(s)`; no UPWARD or CYCLE line. JacobianChallenge (1) and HeightsRationalPointsAndObstructions (153) precede this roadmap (190).
- Downstream-use check: not run (a review of a change); the consumers of the new sections are the subject of C01.
- Overlap check: read ComputationalNumberTheory, DiophantineApproximationAndTranscendence, ArithmeticDynamics (and AdelicImagesAndModularCurves); the point lists of the two genus-two models: owner this roadmap (§§3.30–3.31, under the rank datum), requested by ArithmeticDynamics and AdelicImagesAndModularCurves under declared gaps; no other roadmap on `main` states either model.

Source independence: changed passages only; 6 passages compared with 2 sources (statement, proof sketch and source line of §3.30 against morton1998 p. 93, of §3.31 against poonen1995 p. 6), none shared beyond the forced equations and point lists; largest share not recounted and arrangement not compared (no layer added, removed or reordered).

Research link: §§3.30–3.31 are the rational points of `X₁(16)` and `X₁(18)` that Morton (1998) uses to exclude rational 4-cycles of `z² + c` and Poonen (1995/1998) uses to classify rational preperiodic points; rests on morton1998 p. 93, poonen1995 p. 6 and the README's Downstream consumers.

## Not verifiable

- Whether the `x − T` descent of §3.23 gives the rank datum for either curve: the 2-Selmer groups were not computed. The sections state the datum as a hypothesis.
- Washington's determination of `X₁(16)(ℚ)`, cited by Morton, was not read; §3.30 cites only Morton's statement of it.

## Source issues

- none

## For the human reviewers

- none
