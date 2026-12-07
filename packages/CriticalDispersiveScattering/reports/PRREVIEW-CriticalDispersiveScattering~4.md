# Review of CriticalDispersiveScattering (pull request #4273 at d6f5de4)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 481 changed lines since `4e52c0e`. Accepted: the new Layer 11 (§11.1–§11.4), the revised summary, scope and contracts, and the new Lean theorem were recomputed statement by statement and every locator into Dodson's paper was read in arXiv:0910.2260v2; no statement is false or unsupported, and the places where the routes depart from the source (the square sum `Y_c` in place of Dodson's (2.5), the `L^∞`/`L³` split in the sextic term, the bilinear estimate with forcing) are correct. There are two small corrections and one format note, none blocking. For the human reviewers: the sources manifest has no entry for Dodson's paper yet.

## C01 — Dodson's (4.2) does not have the bound on the big interval as its hypothesis, and Dodson has that bound by continuity

In the Sources paragraph of §11.3 (Dodson2013 line 3800), "The proof bounds `E(Iu) ≤ 1` on a big interval "crudely, by (4.2)", whose hypothesis is that bound" misdescribes the source in two ways, and a reader who opens it will not find the circle described. The hypothesis of Theorem 4.1 is `E(Iu(a)) ≤ 1` at the left end of one little interval (p. 8), not the bound on the big interval; and on p. 21, before the big intervals are introduced, Dodson already takes `E(Iu_λ(t)) ≤ 1` on `[0, T + δ]` from the continuity of `E(Iu(t))`, which is the same step as the `T′` of §11.4.

The statement of §11.3 and step 2 of §11.4 are right as they stand. The sentence would be true as: "Dodson has `E(Iu_λ) ≤ 1` on `[0, T + δ]` by continuity (p. 21); the appeal to (4.2) on p. 22 is not needed, and (4.2) needs `E(Iu(a_m)) ≤ 1` at each little interval. The statement here assumes the bound, and §11.4 provides it by the same continuity." The pull request's description repeats the sentence ("whose hypothesis is that bound") and would change with it.

## C02 — In the sextic term of §11.1 the nonlinear factor cannot take the place of `ΔIφ` when it is not at one of the two largest frequencies

The last sentence of the sextic route (Dodson2013 line 3623), "The case analysis of the quartic term, with this factor in place of `ΔIφ`", leaves an implementer stuck in one configuration. The route has the factor `P_MI(|φ|²φ)` only in `L²(J × E)`. When it sits at one of the two largest frequencies the quartic exponents carry over (`1/2 + 1/6 + 1/6 + 1/6 = 1` in space, `1/2 + 1/2` in time). When the two largest frequencies are both on factors `Iφ` and `M` is lower, the quartic scheme puts those two in `L²(J; L⁶)` and `ΔIφ` in `L^∞(J; L²)`; with the nonlinear factor in `L²` in time the time exponents are `1/2 + 1/2 + 1/2 > 1`.

What works, and what Dodson does in Case 4(a) (p. 16): Bernstein's inequality takes the factor to `L²(J; L⁶)` at the cost `M`, giving `C(1 + M/N)Z_I(J)³`, with the two largest factors in `L⁴(J; L³)` and the lowest in `L^∞(J; L⁶)` (`1/6 + 1/3 + 1/3 + 1/6 = 1`, `1/2 + 1/4 + 1/4 = 1`). With the symbol bound of §10.3, which keeps `m_N` at the frequency `M`, the sum over the top frequency `K` has terms `N^{−2}(K/N)^{1−2s}` up to logarithms and converges for `s > ½`, so the claimed `N^{−2+δ}` holds; with Dodson's cruder bound `1/(m m m)` the terms are `N^{−2}(K/N)^{2−3s}`, which needs `s > 2/3`. One sentence naming these exponents would close the route.

## N01 — One more slip in the source, on the display §11.4 cites

The display after (6.2) on p. 21, which the Sources paragraph of §11.4 cites for the scaling, prints the powers `λ^{2s−1}` and `λ^{4s−2}`; (6.1)–(6.2) give `λ^{1−2s}` and `λ^{2−4s}`, which is what step 1 uses. It could be recorded with the other slips.

## Previous findings

- The previous review (of the head that merged) had no finding. Its format note on line numbers after library declarations is repaired: the contracts now read "`SchwartzMap` (`Mathlib/Analysis/Distribution/SchwartzSpace/Basic.lean`) with `SchwartzMap.toLp`", names and files only, in all 29 places.

## Verified sound

| Statement | Instances tried | Values on each side | Result |
|---|---|---|---|
| §11.1 refined increment | Hölder for main and lowest pieces; quartic Case 4 sum | `1/6+1/6+1/2+1/6 = 1`, `1/2+1/2`; `3·(1/3) = 1`, `4·(1/4)`; `Σ_{K<N⁻²}K^{3/4} ≈ N^{−3/2}`; top-frequency terms `N^{−1}(K/N)^{1−2s}` | true for `½ < s < 1`; Dodson Thm 4.1 (Dodson2013 line 217) with `Y_c` for the norm |
| §11.1 Check: `Σ_K‖P_Kf‖₆² ≤ C‖f‖₆²` fails | `f = Σ_{k≤n}2^{3k/2}η(2^{3k}·)` | each term `‖η‖₆`, blocks `2^{3k−1}, 2^{3k}, 2^{3k+1}` disjoint across `k`: left `≥ n‖η‖₆²/3`; `‖f‖₆⁶ ≈ ∫|x|^{−3} ≈ n`, right `≈ n^{1/3}` | counterexample valid; (2.5) false for `p = 6` |
| §11.1 sextic bounds | `P_{>N}φ` in `L²`, `L³`; `P_{≤N}φ` in `L^∞`; two/three high | `N^{−1}`; `N^{s−1}ΣK^{½−s} ≈ N^{−1/2}`; `Σ_{K<2N}K^{1/2} ≈ N^{1/2}`; `N^{1/2}·N^{−1/2} = 1`; `1/6+2/3 = 1/6+1/2+1/6 = 5/6`, `5/6 − 1/3 = 1/2` | `C(M^{−1} + N^{−1})Z³` holds; case of C02 recomputed |
| §11.2 bilinear estimate with forcing | scaling; `M = K`; Minkowski expansion | both sides `λ^{−5}`; at `M = K` Strichartz and Bernstein give `K^{1/4}·K^{1/4}`, far blocks `K(ΣK′^{−1})^{1/2} = K^{1/2}`; four products of free solutions | true; DispersiveHarmonicAnalysis §9.1 on main states the free estimate for `|ξ| ≤ M`, `|ξ| ≥ N`, `M ≤ N` |
| §11.2 low frequencies | blocks below and above `N`; `P_{≤1}` | `K^{−1/2}`, `K^{½−s}N^{s−1}`, both summable for `s > ½`; `1/2 = 1/6+1/3`, `1 = 1/2+1/4+1/4`; `P_K∇ = P_K∇I` for `4K ≤ N` | true; Dodson Lemma 5.1 (Dodson2013 line 579) |
| §11.2 smoothing | supports; one high factor; `L²` pairing | `3cN/8 < cN`, `cN/2 + cN/4 < cN`; `P_{>cN/4}P_{>cN/16} = P_{>cN/4}`; block bound `(4K₁/K₃^{1/2})K₁^{−1} = 4K₃^{−1/2}`, `≈ 3log₂N` blocks, `Σd² ≤ C`: `N^{−1/2}log N`; pairing `N^{−1}(log N)²` | true; Dodson Thm 5.2 (Dodson2013 line 606) |
| §11.3 big intervals | `L = 1`; `L = N^{1−2δ}` | free part `≤ C√2`; `L·N^{−1+δ} = N^{−δ}`; `L·N^{−1+2δ} = 1`; `L·N^{−2+δ} = N^{−1−δ}` | true; (6.9) corrected to the right endpoint as the README says |
| §11.4 step 1 | `s = 3/4`, `s < 3/4`, both sides of `2N` | kinetic `κ^{1−2s}A²`; `N^{3/4−s}λ^{½−s} = κ^{½−s}N^{−1/4}`, fourth power `κ^{2−4s}N^{−1}A⁴`; ratio above `2N` is `(2π)^{3/4−s}(N/|ξ|)^{1/4} ≤ (2π)^{3/4−s}2^{−1/4}` | true |
| §11.4 step 2 and threshold | `s = 5/7`, `3/4`, `18/25`, `4/5` | `3(1−s)/(2s−1) = 2`, `3/2`, `21/11`, `1`; `B ≤ 1 + 2L/N^{1−2δ}`; `BN^{−1+δ} ≤ N^{−1+δ} + 2N^{−2+3δ} + Cκ^{3/2}N^{3(1−s)/(2s−1)−2+3δ}` | closes exactly for `s > 5/7` |
| §11.4 step 4, `s < 3/4` | pair `(8/3, 4)`; Lean integrability | `3/4 + 3/4 = 3/2`; `strichartzExponent = 16/6 = 8/3`, space exponent `4` | matches `IsNLSSolutionOn 1 2` |
| Lean `exists_isNLSSolutionOn_scattersInSobolev_of_five_div_seven_lt` | `u₀ = 0`; `s = 5/7`; binders | `u ≡ 0`, `g = 0` satisfy the conclusion; strict `5/7 < s` as in §11.4 and Dodson Thm 1.2 (Dodson2013 line 58); five instance binders in the elaborated type | README and Lean agree; not closed by `rfl`, `simp`, `infer_instance` |
| Examples of Layer 11 | `𝓕f = (1+|ξ|²)^{−9/8}`; `s = 18/25` | `2s − 9/2 < −3` iff `s < 3/4`; `5/7 < 18/25 < 4/5` | true |
| §11.2 source remark on (5.11) | `v(τ) = ∫_τ^T e^{i(τ−t)Δ}f` | `∂_τv = −f + iΔv`, so `i∂_τv + Δv = −if` | README's correction right |
| §11.3 source remark (C01) | Dodson pp. 8, 21, 22 | Thm 4.1 assumes `E(Iu(a)) ≤ 1`; `E ≤ 1` on `[0, T+δ]` by continuity (Dodson2013 line 715) | sentence inaccurate; statement unaffected |

Downstream use: scattering for the defocusing cubic equation in `H^s(ℝ³)`, `5/7 < s < 1`, 6 clauses: datum in `H^s` → `sobolevNormSq`; global solution → `IsNLSSolutionOn 1 2 univ` (NonlinearSchrodingerEquations §6.1, §11.4 step 4); stays in `H^s`, continuous norm → §11.4; scattering both directions → `ScattersInSobolev` (§10.4 step 5); a priori bound → §11.1–§11.3 with §10.1; wave operators → §10.4 step 6.

- Source locators checked against the text: 24 into Dodson (arXiv:0910.2260v2), all at the stated numbers and printed pages; the sampled target in the change is §11.2.
- Library and file checks: `IsNLSSolutionOn`, `sobolevNormSq`, `ScattersInSobolev` read in `TauCetiRoadmap/CriticalDispersiveScattering/Suggested.lean`; no library declaration is newly cited.
- Cross-roadmap citations resolved on main: DispersiveHarmonicAnalysis §9.1 and §9.2; PDE §1.4, §2.3, §7.1 (`χ`, `ψ` with support `1 ≤ |ξ| ≤ 4`), §7.2, §8.2 (endpoint `(2, 6)` included); NonlinearSchrodingerEquations §1.2, §6.1, §6.3.
- Record: the 10 layers of the README at the merge base are all present with their titles; 0 headings and 0 Lean declarations removed; Layer 11 is a new id.
- Elaboration of `Suggested.lean`: 14 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. Signatures: the new theorem's elaborated type compared with §11.4, nothing changed. The §10.4 theorem now follows from the new one; it stays as Layer 10's record.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; no upward or cyclic line. No file changed outside the folder.
- Duplication: no other roadmap, open or on main, states Dodson's theorem, the linear–nonlinear decomposition or an I-method for the Schrödinger equation; the bilinear estimate with forcing in `L¹(J; L²)` is not in DispersiveHarmonicAnalysis (§9.1 has the free form and a form with `Ḣ` norms and room `δ`, §9.2 the `L^{10/7}` form).
- Overlap check: read NonlinearSchrodingerEquations, SemilinearWaveEquations, SolitaryWavesAndBlowUp, FourierRestrictionSpacesAndKdV, DispersiveHarmonicAnalysis, PDE; nothing shared (FourierRestrictionSpacesAndKdV owns the I-method for KdV, another operator and equation; NonlinearSchrodingerEquations lists Morawetz estimates and large-data scattering as outside it).

Source independence: changed passages only; 8 passages compared with 1 source (Dodson), none shared beyond attributed phrases of under ten words; largest share KenigMerle2008, 62 of about 262 locators (Dodson 24); contents compared with Dodson for the new layer: independent (§11.1–§11.4 against his §4, §2 with §5, and §6 split in two, his §3 lying in §10.3; the order is forced by the dependency lines §11.2 → §11.1, §11.3 → §11.1 and §11.2, §11.4 → §11.3).

Research link: Layer 11 is Dodson's 2013 theorem (global well-posedness and scattering for the defocusing cubic equation on `ℝ³` in `H^s`, `s > 5/7`), which refines Colliander–Keel–Staffilani–Takaoka–Tao 2004 (Layer 10) by the linear–nonlinear decomposition of Roy 2009. Rests on the README's references and on Dodson's text.

## Not verifiable

- The journal data of Dodson's paper (Discrete Contin. Dyn. Syst. 33 (2013), 1905–1926) and its published numbering: only the arXiv version v2, which the README cites by its own numbering, was read.
- The description's remark that arXiv v1 proves `s > 3/4`: v1 was not read.
- The works Dodson's Lemma 2.1 refers to for the bilinear estimate: not read; the README derives its form from DispersiveHarmonicAnalysis §9.1 instead.

Automatic checks set aside as false positives: the scan for TeX-only syntax reported the display of Killip–Visan's (3.51) in §4.2, which stands in an indented code block inside a list item, in text this change does not touch.

## Source issues

- **Error** in Dodson2013 at (2.5), printed p. 4: the source says the squared `L^p` norm is comparable to the sum of the squared norms of the dyadic pieces for all `1 < p < ∞`; it should be for `p = 2` only (one inequality for `p ≥ 2`, the other for `p ≤ 2`); affects the proof.
- **Gap** in Dodson2013 at (4.12), printed p. 13: the source says both low factors go in `L^∞L⁶`, which covers the derivative on the high factor only; it should be supplemented by an `L^∞` bound on the low part against an `L³` bound on the high part; affects the proof.
- **Misprint** in Dodson2013 at (5.11), printed p. 20: the source says the dual function solves `iv_τ − Δv = −f`; it should be `iv_τ + Δv = −if`; affects nothing.
- **Misprint** in Dodson2013 at (2.20)–(2.21), (5.4) and (6.17), printed pp. 6, 18, 24: the source says the Duhamel integral enters with coefficient `1`; it should be `−i` for the equation `iu_t + Δu = F`; affects nothing.
- **Misprint** in Dodson2013 at (6.9), printed p. 22: the source says the nonlinear piece of the `m`-th little interval is evaluated at its left end, where it vanishes; it should be at the right end, as in (6.7); affects nothing.
- **Misprint** in Dodson2013 at Lemma 2.1, printed p. 6: the source says "for any `δ > 0`" before (2.22); it should be omitted, as no `δ` occurs in the estimate; affects nothing.
- **Misprint** in Dodson2013 at the display after (6.2), printed p. 21: the source says the rescaled kinetic and potential bounds carry `λ^{2s−1}` and `λ^{4s−2}`; it should be `λ^{1−2s}` and `λ^{2−4s}`, by (6.1)–(6.2); affects nothing.
- **Gap** in Dodson2013 at Theorem 5.2, printed p. 18, against (6.9), p. 22: the source says the smoothing bound holds for `P_{>N}` and then uses it for `P_{>cN}`; it should be stated for `P_{>cN}`, with the low part cut at a multiple of `cN`; affects the proof.

## For the human reviewers

- **Licence.** The roadmap's sources manifest has no entry for Dodson's paper, cited 24 times in Layer 11; it was read from arXiv (0910.2260v2, an open repository). This review edits no manifest.
