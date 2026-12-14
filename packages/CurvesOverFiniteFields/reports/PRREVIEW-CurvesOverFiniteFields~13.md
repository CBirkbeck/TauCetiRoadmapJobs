# Review of CurvesOverFiniteFields (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** An incremental re-review of the change since `0c812c7`: three citations in the README and `Suggested.lean` now name EllipticCurves §3.5, §3.3 and §3.3 in place of Layer 3, which repairs the one small correction of the previous review; the remaining changed lines are the generated `STATUS.md` and `PROGRESS.md`, identical to `main`'s. The cited sections exist in EllipticCurves at this head and state what is used. There is no finding, no small correction and no format note, and nothing is left for a human to decide.

## Previous findings

The previous review (of `0c812c7`) had no finding. Its one small correction:

- C01 — repaired: the *Needs:* line of 2.4 cites "EllipticCurves §3.5"; 4.1 reads "the ordinary/supersingular dichotomy of EllipticCurves §3.3"; the docstring of `isSupersingular_iff_isSupersingular_weilPolynomial` reads "EllipticCurves §3.3's criterion". The description's sentence on single-section citations now holds for this folder.

## Verified sound

Supplier citations of the changed passages (EllipticCurves is on `main`; the cited sections are the ones this pull request adds to it, read at this head):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 2.4 *Needs:* (README line 810): the integer recursion `s_{r+2} = a s_{r+1} − q s_r`, `s_0 = 2`, `s_1 = a` | EllipticCurves §3.5 | yes, "The zeta function of `E/𝔽_q`" | yes: milestone (ii) defines the trace sequence with `t 0 = 2`, `t 1 = a_q`, `t_{n+2} = a_q·t_{n+1} − q·t_n` | the same recursion and the same initial values |
| 2.4 *Needs:* (line 810): `L_F = 1 − aT + qT²` at `g = 1` | FunctionFieldArithmetic §5.3 | yes, "Rationality, functional equation and the class number" | yes: `L ∈ ℤ[T]` of degree `2g`, `a_1 = N_1 − (q + 1)`, `a_{2g} = q^g`, `L(1) = h` | untouched by the diff |
| 4.1 (lines 957–958): `IsSupersingular E ↔ ringChar F ∣ frobeniusTrace E` | EllipticCurves §3.3 | yes, "The ordinary/supersingular dichotomy" | yes: §3.3 states exactly this criterion over a finite field, on `E[p](K̄) = O` | Tau Ceti `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`) |
| 4.1 | AlgebraicCurves Layer 10(i)–(iii) | yes: Layer 10, "model classes — elliptic, hyperelliptic, plane curves", §10.2 statements (i)–(iii) | yes: (i) genus `1` of `W.toAffine.FunctionField` for `[W.IsElliptic]`, (ii) the coordinate ring as integral closure, (iii) the dictionary `W.toAffine.Point ≃` degree-one places; §10.1 gives the Weierstrass coordinates at a rational place with no nonsingularity asserted | untouched by the diff; §10.2's Check (four points of `y² = x³ − x` over `𝔽₃`, four degree-one places) agrees with `N_1 = W.pointCount` |
| 4.1 | FunctionFieldArithmetic §5.4 (and Layer 5 for the converse direction) | yes, "Comparison with the scheme zeta function and the Jacobian"; Layer 5 "zeta functions and `L`-polynomials of function fields" | yes: `abs(N_r − q^r − 1) ≤ 2g q^(r/2)` for a function field over `𝔽_q`; at `g = 1`, `r = 1` this is `a² ≤ 4q` | untouched by the diff; §5.4's Check `N_1 = 9`, `L = 1 + 3T + 5T²` over `𝔽₅` has `a = −3`, `9 ≤ 20` |
| 4.1 | SchemeAndStackFoundations §5.11 | yes, "The Weil bound via surfaces" | yes: `abs(#C(𝔽_q) − (q + 1)) ≤ 2g√q` for smooth projective geometrically irreducible `C`, and clause (vi) records the agreement at `g = 1` with Tau Ceti's bound as `weilBound_eq_hasse` | untouched by the diff; §5.11 names `WeierstrassCurve.hasse_bound`, 4.1 names `WeierstrassCurve.frobeniusTrace_sq_le_four_mul_card`: both are in `AlgebraicGeometry/EllipticCurve/HasseBound.lean` at the pin and state the same bound |
| docstring of `isSupersingular_iff_isSupersingular_weilPolynomial` (`Suggested.lean` line 293) | EllipticCurves §3.3 | yes | yes, as the row above | docstring only; the statement is unchanged |

Adversarial table (the diff changes no statement; the rows are the statements the changed citations point at):

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 2.4 recursion against EllipticCurves §3.5(ii) | `q = 3, a = 0` (`y² = x³ − x`); `q = 2, a = 2` (`y² + y = x³ + x + 1`) | `s₂ = 0·0 − 3·2 = −6`, `N₂ = 9 + 1 + 6 = 16`, §3.5's Check gives `t₂ = −6`, `16`; `s₂ = 0`, `s₃ = −4`, `N₂ = 5`, `N₃ = 13` | both sides agree; `s₀ = 0` would give `N₂ = 10` | none |
| 2.4: `h_F = L_F(1) = N_1` | `q = 3, a = 0`; `q = 2, a = 2` | `1 − 0 + 3 = 4 = N₁`; `1 − 2 + 2 = 1 = N₁` | holds | none |
| 4.1 / `isSupersingular_iff_isSupersingular_weilPolynomial` against EllipticCurves §3.3 | `y² + y = x³`/𝔽₄; `y² + xy = x³ + 1`/𝔽₂ | `a = −4`: `2 ∣ −4` and `2·v₂(4) = 4 ≥ 2`, both true; `N = 4`, `a = −1`: `2 ∤ −1` and `2·0 < 1`, both false | the two predicates agree | none |
| 4.1, why `r ≤ 2` is assumed | `T² − 2T + 8` (`q = 8`) | `2 ∣ 2` but `2·v₂(2) = 2 < 3`; slopes `1/3, 2/3` | `p ∣ a` and the coefficient criterion differ at polynomial level for `r = 3`, as the text says | none |

The rows of the previous review for untouched statements stand as in the previous review, of `0c812c7`.

- Cross-roadmap citations resolved: the three changed ones (EllipticCurves §3.5 once, §3.3 twice) and FunctionFieldArithmetic §5.3 on the changed *Needs:* line. The three citations of EllipticCurves Layer 3 that remain (the *Needs:* line of 4.1, Layer 4's Dependencies, the supplier contract) each use several of its sections (§§3.2, 3.3, 3.5), so they are layer citations by the description's own rule.
- Library declarations opened at the Tau Ceti pin: `WeierstrassCurve.isSupersingular_iff_dvd_frobeniusTrace` (`AlgebraicGeometry/EllipticCurve/Isogeny/Frobenius/Supersingular.lean`).
- Automatic checks on this head: all passed. Dependency check output: `depcheck: 24 roadmaps, 103 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 22 `declaration uses sorry` warnings and nothing else. The only change to the file is one docstring, so the elaborated signatures are those already compared with the README.
- Record: against the merge base the folder changes 12 lines (five citations in the README, one docstring); the same 4 layers, no heading and no Lean declaration removed or restated. `STATUS.md` and `PROGRESS.md` are `main`'s generated files, brought in by the merge of `main`.
- Outside the folder: the pull request changes 92 files, 87 READMEs and five `Suggested.lean` files, all in roadmap folders that are its own; nothing outside `TauCetiRoadmap/`.
- Pull request text: no sentence of the title or description is contradicted by this folder at this head; "it changes 87 READMEs" matches. The description has no entry for this roadmap and needs none: its changes are citations that name a single section, which the general sentence covers.
- Overlaps: one other open pull request changes this roadmap and the two heads merge cleanly; no cited id is dropped by an open pull request, and this pull request drops none.
- Overlap check: read AbelianVarietiesOverFiniteFields, HyperellipticCurves, HypergeometricMotives, WeilConjectures; nothing shared that the change introduces (the changed lines are citations and own nothing).

Source independence: changed passages only; the three changed lines are citations of a sibling roadmap's sections and cite no source, so 0 passages were compared with 0 sources; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: the headline targets are Serre's bound (Serre 1983) and Ihara's bound (Ihara 1981) for curves over finite fields, in the Weil-polynomial vocabulary of the Honda–Tate classification (Tate 1966; Honda 1968; Waterhouse 1969) that the LMFDB's `av.fq` invariants use; this rests on the README's statement of purpose and references.

## Not verifiable

- The seeded sample (1.1–1.3, 1.6–1.9, 2.1, 2.3, 3.1–3.4, 4.2, 4.3) lies in text the change since `0c812c7` does not touch or affect, and was not re-checked against its sources.
- The locators the README's references call uncertified (Stichtenoth, Serre 1983, Ihara, Tate, Honda and the like) are untouched by the change and were not reopened.
- The pull request's live head has moved past `279a23c`; this report reads `279a23c` only.

## Source issues

- none

## For the human reviewers

- none
