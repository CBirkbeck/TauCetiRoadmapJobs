# Review of CurvesOverFiniteFields (pull request #4629 at 233ef48)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change replaces three citations of EllipticCurves Layer 3 (Conventions item 13, 4.2, and the `ec` `a_p` row of the ownership table) with §3.3, §3.5 and §3.2. This pull request adds those sections to EllipticCurves, and each of them states what this roadmap uses: the trace criterion for supersingularity, the zeta function and its count identity, and `frobeniusTrace`. There is no finding. One small correction: three citations of the same supplier still name the layer, although the description says that such citations now name their section. Nothing is left for a human to decide.

## C01 — Three citations that each name one section of EllipticCurves Layer 3 still cite the layer, which the description says no longer happens

The description says "Citations elsewhere that name a single section's title or object now name that section". In this folder, three citations of the newly sectioned EllipticCurves Layer 3 name one section's object and still cite the whole layer:

- In 4.1, README lines 957–958, "the ordinary/supersingular dichotomy of EllipticCurves Layer 3". This is the title of EllipticCurves §3.3, and the parenthesis after it quotes §3.3's trace criterion.
- The *Needs:* line of 2.4, line 810, cites "EllipticCurves Layer 3". 2.4 uses only the trace-sequence recursion `t₀ = 2`, `t₁ = a`, `t_{n+2} = a t_{n+1} − q t_n`, which is EllipticCurves §3.5(ii).
- The docstring of `isSupersingular_iff_isSupersingular_weilPolynomial`, `Suggested.lean` line 293, cites "EllipticCurves Layer 3's criterion", which is §3.3's trace criterion.

A layer citation still resolves, so none of these is wrong. A reader who trusts the description will take them for multi-section citations, though. In 4.1 the link and "Layer 3" fall on two lines, which is probably why the conversion missed it. There are two possible repairs:

- cite §3.3, §3.5 and §3.3 at these three places;
- or add a clause to the description saying that some layer citations naming one section were left as they are.

## Verified sound

The previous review of this folder recorded no finding, so there was nothing to re-check. The previous review was of another pull request, at `6930552`.

Supplier citations of the changed passages (EllipticCurves is on `main`, and the cited sections are the ones this pull request adds to it; 4.2's other supplier citations, of FunctionFieldArithmetic and AlgebraicCurves, are unchanged and were read on `main`, which this pull request does not change for either roadmap):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions 13 (line 152): supersingularity is `p ∣ a`, not `a = 0` | EllipticCurves §3.3 | yes, "The ordinary/supersingular dichotomy" | yes: over a finite field, `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E`, and `a_q = 0` agrees with it only for `q = p ≥ 5` | Tau Ceti `isSupersingular_iff_dvd_frobeniusTrace` (`Isogeny/Frobenius/Supersingular.lean`) has the same statement |
| 4.2 (line 983): `WeierstrassCurve.zetaFunction` is §3.5's zeta function | EllipticCurves §3.5 | yes, "The zeta function of `E/𝔽_q`" | yes: `Z = exp(Σ #E(𝔽_{qⁿ}) Tⁿ/n)`, together with milestone (i) `#E(𝔽_{qⁿ}) = deg(1 − π_qⁿ)` | the Tau Ceti definition (`Isogeny/Frobenius/Zeta.lean`) is the `deg(1 − π^n)` form, as line 983 says |
| 4.2 (lines 987–988, 1008): `log Z = ∑ N_r Tʳ/r` over ℚ, and `N_r` as degree-one places of the degree-`r` constant extension | FunctionFieldArithmetic §5.1 | yes, "The zeta series, its Euler product and point counts" | yes: `zeta_logDeriv` (`r A_r = ∑ N_i A_{r−i}`, equivalently `log Z = ∑ N_r Tʳ/r` over ℚ) and `pointCount_eq` (`N_r` counts degree-one places of `F·𝔽_{qʳ}`), for `k = 𝔽_q` with exact constants | its `Suggested.lean` declares `zeta k F`, the form 4.2 writes |
| 4.2 (lines 994–995, 1008): `zetaFunction_eq_mul_inv` is rationality at `g = 1` | FunctionFieldArithmetic §5.3 | yes, "Rationality, functional equation and the class number" | yes: `Z = L/((1−T)(1−qT))` with `deg L = 2g`, `a_1 = N_1 − (q+1)`, `a_{2g} = q^g`; at `g = 1`, `L = 1 − aT + qT²`, the numerator of Tau Ceti `zetaFunction_eq_mul_inv` | `zeta_rationality` in its `Suggested.lean` |
| 4.2 (lines 989–990, 1008): the degree-`r` constant extension has exact constants `k'` and genus one | AlgebraicCurves Layer 8 | yes, "Constant-field extensions, Galois ramification, and inseparability" | yes: §8.1 item 2 (over perfect `k`, exact constants make `F/k` regular, and `F_K` has exact constants `K`) and §8.2 (`g(F_K/K) = g(F/k)`) | the genus step is also Tau Ceti `TauCeti.genus_eq_genus_of_constantCompositum_eq_top` (`FieldTheory/FunctionField/ConstantExtension/Genus/Basic.lean`: exact `k`, separable algebraic `k'/k`), the name 4.2 cites |
| ownership table `ec` `a_p` (line 1233) | EllipticCurves §3.2 | yes, "The Frobenius trace" | yes: `frobeniusTrace E = #F + 1 − pointCount`, with the point at infinity counted | Tau Ceti `WeierstrassCurve.frobeniusTrace` (`PointCount.lean`) is `card F + 1 − pointCount` |

Adversarial table (the diff changes no statement, so the rows cover the statements the changed citations point at, plus the headline theorems nearest to them):

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conv. 13 / EC §3.3: supersingular ⇔ `p ∣ a`; agrees with `a = 0` only for prime `q ≥ 5` | `y²+y=x³+x`/𝔽₂; `y²=x³−x+1`/𝔽₃; `y²+y=x³`/𝔽₄; `y²=x³+x`/𝔽₅ | `N=5, a=−2`; `N=7, a=−3` (`Δ≡1`); `N=9, a=−4`; `N=4, a=2`, `5∤2` | first three supersingular with `a≠0`; at `q=5`, `\|a\|≤4<5` forces `5∣a ⇔ a=0` | none |
| Conv. 13, `g=1` clause at `q=8` | `T²−2T+8` | `v₂(2)=1`, `2·1=2<3`: rejected although `2∣2`; slopes `1/3, 2/3`; `q=8` admits traces `±4`, not `±2` | holds | none |
| 4.2 / EC §3.5: function-field zeta = `W.zetaFunction` | `1.2.ac` (`q=2, a=2, N₁=1`) | `exp(T+5T²/2)=1+T+3T²`; `(1−2T+2T²)/((1−T)(1−2T))=1+T+3T²+…`; `deg(1−π)=1`, `deg(1−π²)=5`; `A₂=1+a₂=3` | both sides agree to order 2 | none |
| table `ec a_p` / EC §3.2: `a = q+1−N₁` | `y²=x³−x`/𝔽₃; `y²=x³+x`/𝔽₅ | `4` points, `a=0`; `4` points, `a=2` | matches §3.2's Checks and the Tau Ceti definition | none |
| `isSupersingular_iff_isSupersingular_weilPolynomial` (4.1) | `y²+y=x³`/𝔽₄; `y²+xy=x³+1`/𝔽₂ | `X²+4X+4`: `2·2≤2·2`, `2·1≤2·2`, `0≤0`, and `2∣−4`: both true; `N=4, a=−1`, `X²+X+2`: `1·1≤0` fails, and `2∤−1`: both false | holds on both sides | none |
| `serre_bound` (3.2) | `1.2.ac`; `y²+y=x³+x`/𝔽₂ | `\|1−3\|=2 ≤ 1·Nat.sqrt 8=2`; `\|5−3\|=2≤2` | holds, with equality in both | none |
| `ihara_bound` (3.3) | `g=1, q=2`; `g=0` | `3+(√25−1)/2=5 ≥ N₁=5`; bound `q+1 = N₁(ℙ¹)` | holds, with equality in both | none |
| `classNumber_bounds` (3.1) | `g=1, q=2` | `(√2−1)²≈0.17 ≤ h=N₁ ∈ {1,…,5} ≤ (√2+1)²≈5.83` | holds | none |

- Cross-roadmap citations resolved:
  - the three changed citations, EllipticCurves §§3.2, 3.3 and 3.5, at this head;
  - the seven untouched EllipticCurves Layer 3 citations, which still resolve, since Layer 3 keeps its id and subject;
  - WeilConjectures WC.1 (line 1339), which this pull request leaves in place.

  Since the merge base, `main` has not changed this folder, EllipticCurves or WeilConjectures.
- Library declarations opened at the Tau Ceti pin `f98bd9c`: `WeierstrassCurve.zetaFunction`, `zetaRatFunc`, `constantCoeff_zetaFunction`, `coeff_finrank_logOf_zetaFunction`, `zetaFunction_eq_mul_inv` (`Isogeny/Frobenius/Zeta.lean`), `isSupersingular_iff_dvd_frobeniusTrace` (`Isogeny/Frobenius/Supersingular.lean`) and `frobeniusTrace` (`PointCount.lean`).
- Automatic checks, run on this head: every check of substance is 0. The dependency check printed `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 22 `declaration uses sorry` warnings and nothing else. The file has not changed since the merge base, so its elaborated signatures are the ones the earlier reviews compared with the README.
- Removed or retitled ids: none. The README at the merge base and at this head have the same 4 layers and the same headings, and no Lean declaration was removed or restated.
- Overlaps: #5417 also changes this roadmap and merges cleanly with this head. The description's merge-order block names it. No cited id is dropped by any open pull request.
- Pull request text, read against the head: the description's count of 87 changed READMEs matches (86 sibling folders and this one). Its one sentence that bears on this folder is the subject of C01.
- Downstream use: not re-run, since this is a change review and the changed lines alter no statement.
- Overlap check: read AbelianVarietiesOverFiniteFields, HyperellipticCurves, HypergeometricMotives and WeilConjectures. WeilConjectures compares the scheme zeta function with `WeierstrassCurve.zetaFunction`, while 4.2 here compares the function-field zeta function with it. These are two different comparisons, both already on `main`, and the change does not touch them. Nothing is shared that the change introduces.
- Source independence: changed passages only. The three changed lines are citations of a sibling roadmap's sections and cite no source, so 0 passages were compared with sources. No layer was added, removed or reordered, so the arrangement was not compared again. Mentions by source in the README: Serre 20 (many of them the name of the bound), LMFDB knowls 16, Ihara 14, Stichtenoth 11.
- Research link: the headline targets are Serre's bound (Serre 1983; Serre 2020) and Ihara's bound (Ihara 1981) for curves over finite fields, read through the Weil-polynomial vocabulary of the Honda–Tate classification of isogeny classes (Waterhouse 1969; Tate 1966; Honda 1968), which the LMFDB's `av.fq` invariants use. This rests on the README's statement of purpose and its references.

## Not verifiable

- The worker's seeded sample (1.2–1.10, 2.1–2.2, 3.1–3.5, 4.3) lies entirely in untouched text that the change does not affect, so it was not re-checked against its sources in this change review.
- The locators the README's references call uncertified (Stichtenoth, Serre 1983, Ihara, Tate, Honda, the Dickson book, the `av.fq.curve_point_counts` knowl) are untouched by the change and were not reopened.

Automatic checks set aside as false positives: the check for changes outside the folder, run by hand against `main`, counts the 86 other roadmap READMEs that this pull request revises. Those folders are this pull request's own, each with a review of its own, and no file outside them changes.

## Source issues

- none

## For the human reviewers

- none
