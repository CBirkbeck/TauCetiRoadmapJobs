# Review of CurvesOverFiniteFields (pull request #4629 at 0c812c7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `66d1f26`. The change replaces three citations of EllipticCurves Layer 3 (Conventions item 13, 4.2, and the `ec` `a_p` row of the ownership table) with §3.3, §3.5 and §3.2; those sections exist in EllipticCurves at this head and each states what this roadmap uses. There is no finding. One small correction, carried over from the previous review and not yet repaired: three citations that name one section of EllipticCurves Layer 3 still cite the layer, which the description says no longer happens. Nothing is left for a human to decide.

## C01 — Three citations that each name one section of EllipticCurves Layer 3 still cite the layer, which the description says no longer happens

The description says "Citations elsewhere that name a single section's title or object now name that section, except where an entry below says otherwise". No entry of the description mentions this roadmap, and three of its citations of the newly sectioned EllipticCurves Layer 3 name one section's object and still cite the whole layer:

- In 4.1, README lines 957–958, "the ordinary/supersingular dichotomy of EllipticCurves Layer 3". This is the title of EllipticCurves §3.3, and the parenthesis after it quotes §3.3's trace criterion.
- The *Needs:* line of 2.4, line 810, cites "EllipticCurves Layer 3". 2.4 uses only the trace-sequence recursion `t₀ = 2`, `t₁ = a`, `t_{n+2} = a t_{n+1} − q t_n`, which is EllipticCurves §3.5(ii).
- The docstring of `isSupersingular_iff_isSupersingular_weilPolynomial`, `Suggested.lean` line 293, cites "EllipticCurves Layer 3's criterion", which is §3.3's trace criterion.

A layer citation still resolves, so none of these is wrong; a reader who trusts the description will take them for multi-section citations. Either cite §3.3, §3.5 and §3.3 at these three places, or add an entry for this roadmap to the description saying that these layer citations were left as they are.

## Verified sound

Previous review (at `233ef48`; the folder has not changed since): it had no finding. Its small correction C01 is not repaired: lines 810 and 957–958 of the README and line 293 of `Suggested.lean` read as before, and the description gained no entry for this roadmap. It is C01 above.

Supplier citations of the changed passages (EllipticCurves is on `main`; the cited sections are the ones this pull request adds to it, read at this head):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions 13 (line 152): supersingularity is `p ∣ a`, not `a = 0` | EllipticCurves §3.3 | yes, "The ordinary/supersingular dichotomy" | yes: over a finite field `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E`; `a_q = 0` agrees with it only for `q = p ≥ 5` | Tau Ceti `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`Isogeny/Frobenius/Supersingular.lean`) is the same statement |
| 4.2 (line 983): `WeierstrassCurve.zetaFunction` is §3.5's zeta function | EllipticCurves §3.5 | yes, "The zeta function of `E/𝔽_q`" | yes: `Z = exp(Σ #E(𝔽_{qⁿ}) Tⁿ/n)` with milestone (i) `#E(𝔽_{qⁿ}) = deg(1 − π_qⁿ)` and (iii) rationality | the Tau Ceti definition (`Isogeny/Frobenius/Zeta.lean`) is the `deg(1 − π^n)` form, as line 983 says |
| 4.2 (lines 987–989, *Needs:* line 1008): `log Z = Σ N_r T^r / r` and `N_r` as degree-one places of the constant extension | FunctionFieldArithmetic §5.1 | yes, "The zeta series, its Euler product and point counts" | yes: `zeta_logDeriv` gives `r·A_r = Σ N_i A_{r−i}` and, over `ℚ`, `log Z = Σ_{r≥1} N_r T^r / r`; `pointCount_eq` makes `N_r` the number of degree-one places of `F·𝔽_{q^r}` | untouched by the diff; the zeta series there is in `ℤ[[T]]`, hence the cast to `ℚ` in 4.2 |
| 4.2 (lines 994–995, *Needs:* line 1008): rationality at `g = 1` | FunctionFieldArithmetic §5.3 | yes, "Rationality, functional equation and the class number" | yes: `Z = L/((1 − T)(1 − qT))` with `L ∈ ℤ[T]` of degree `2g`, `a_0 = 1`, `a_1 = N_1 − (q + 1)`, `a_{2g} = q^g`; at `g = 1`, `L = 1 − aT + qT²` | untouched by the diff |
| 4.2 (lines 989–990, *Needs:* line 1008): the degree-`r` constant extension has exact constants `k'` and genus one | AlgebraicCurves Layer 8 | yes, "Layer 8: constant-field extensions, Galois ramification, and inseparability" (§§8.1, 8.5) | yes: §8.5 states that the genus is preserved under separable `k′/k` over exact `k`; finite fields are perfect, so the hypothesis holds | untouched by the diff; Tau Ceti `genus_eq_genus_of_constantCompositum_eq_top` (`FieldTheory/FunctionField/ConstantExtension/Genus/Basic.lean`) is the declaration named |
| ownership table, `ec` `a_p` (line 1233) | EllipticCurves §3.2 | yes, "The Frobenius trace" | yes: `frobeniusTrace E = #F + 1 − pointCount`, point at infinity counted | Tau Ceti `WeierstrassCurve.frobeniusTrace` (`PointCount.lean`) |

Adversarial table (the diff changes no statement; the rows are the statements the changed citations point at and the headline nearest to them):

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Conv. 13 / EC §3.3: supersingular ⇔ `p ∣ a`; equals `a = 0` only for prime `q ≥ 5` | `y²+y=x³+x`/𝔽₂; `y²=x³−x+1`/𝔽₃; `y²+y=x³`/𝔽₄; `y²=x³+x`/𝔽₅ | `N=5, a=−2`; `N=7, a=−3`; `N=9, a=−4`; `N=4, a=2`, `5∤2` | first three have `p∣a`, `a≠0`; for prime `q≥5`, `\|a\|≤2√q<q` forces `p∣a ⇔ a=0` | none |
| Conv. 13, `g=1` clause at `q=8` | `T²−2T+8` | `v₂(2)=1`, `2·1=2<3`: fails `2v_p(a)≥r` though `2∣2`; Newton slopes `1/3, 2/3` | as the text says | none |
| 4.2 / EC §3.5: function-field zeta = `W.zetaFunction` | `q=2, a=2` (`y²+y=x³+x+1`, `N₁=1`) | trace sequence gives `N_n=1,5,13,25`; `exp(ΣN_nTⁿ/n)=1+T+3T²+7T³+15T⁴`; `(1−2T+2T²)/((1−T)(1−2T))` has the same coefficients | agree to order 4 | none |
| table `ec a_p` / EC §3.2: `a = q+1−N₁` | `y²=x³−x`/𝔽₃; `y²=x³+x`/𝔽₅; `y²+y=x³+x+1`/𝔽₂ | `N=4, a=0`; `N=4, a=2`; `N=1, a=2` | match §3.2's Checks and the Tau Ceti definition | none |
| `isSupersingular_iff_isSupersingular_weilPolynomial` (4.1, C01) | `y²+y=x³`/𝔽₄; `y²+xy=x³+1`/𝔽₂ | `a=−4`: `2∣−4` and `2·v₂(4)=4≥2`, both true; `N=4, a=−1`: `2∤−1` and `v₂(1)=0<1/2`, both false | holds on both sides | none |

- Cross-roadmap citations resolved: the three changed ones (EllipticCurves §§3.2, 3.3, 3.5, headings at this head), and the three other citations of the changed section 4.2 (FunctionFieldArithmetic §§5.1, 5.3 and AlgebraicCurves Layer 8, read on `main`); the untouched EllipticCurves Layer 3 citations (lines 810, 957, 978, 1033, 1366) still resolve, since Layer 3 keeps its id and subject. `main` has not changed this folder, EllipticCurves, FunctionFieldArithmetic or AlgebraicCurves since the merge base.
- Library declarations opened at the Tau Ceti pin `f98bd9c`: `WeierstrassCurve.frobeniusTrace`, `pointCount` (`AlgebraicGeometry/EllipticCurve/PointCount.lean`), `isSupersingular_iff_dvd_frobeniusTrace` (`Isogeny/Frobenius/Supersingular.lean`), `zetaFunction`, `coeff_finrank_logOf_zetaFunction`, `zetaFunction_eq_mul_inv` (`Isogeny/Frobenius/Zeta.lean`).
- Automatic checks on this head: all passed. Dependency check output: `depcheck: 35 roadmaps, 148 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 22 `declaration uses sorry` warnings and nothing else. The file is unchanged since the merge base, so its elaborated signatures are those already compared with the README.
- Record: the README at the merge base and at this head have the same 4 layers and the same headings; no Lean declaration removed or restated. The pull request changes 87 files, all roadmap READMEs of its own folders.
- Overlaps: #5417 also changes this roadmap and a trial merge of the two heads is clean; no cited id is dropped by an open pull request. Pull request text: the count "87 READMEs" matches; the one sentence bearing on this folder is C01.
- Downstream use: not re-run (a change review; the changed lines alter no statement).
- Overlap check: read AbelianVarietiesOverFiniteFields, HyperellipticCurves, HypergeometricMotives, WeilConjectures; nothing shared that the change introduces (the three changed lines are citations and own nothing).

Source independence: changed passages only; the three changed lines are citations of a sibling roadmap's sections and cite no source, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Serre's bound (Serre 1983) and Ihara's bound (Ihara 1981) for curves over finite fields, in the Weil-polynomial vocabulary of the Honda–Tate classification (Tate 1966; Honda 1968; Waterhouse 1969) that the LMFDB's `av.fq` invariants use; this rests on the README's statement of purpose and references.

## Not verifiable

- The seeded sample (1.3–1.8, 1.10–1.11, 2.1–2.4, 3.1, 3.5) lies in untouched text the change does not affect and was not re-checked against its sources; of the sample only 4.2 is changed, and its changed citation is in the table above.
- The locators the README's references call uncertified (Stichtenoth, Serre 1983, Ihara, Tate, Honda and the like) are untouched by the change and were not reopened.

## Source issues

- none

## For the human reviewers

- none
