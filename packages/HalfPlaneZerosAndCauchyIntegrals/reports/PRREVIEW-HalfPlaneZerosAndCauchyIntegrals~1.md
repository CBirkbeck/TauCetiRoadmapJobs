# Review of HalfPlaneZerosAndCauchyIntegrals (pull request #9847 at 229a39f)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was instantiated and recomputed, all numerical Checks reproduce, the five supplier citations resolve to sections that state what is used, and `Suggested.lean` elaborates with `sorry` as the only warning. There are two small corrections (the Summary's count "at each level" drops the hypothesis of §5.2; the route of §4.4 uses an unstated comparison of two indices) and three format notes, none blocking. Six of the seven cited sources could not be read legally, so their locators are unverified; that, and the relation of the Lean file to the author's own repository, are left to the human reviewers.

## C01 — The Summary states the count of §5.2 "at each level", without the hypothesis under which §5.2 proves it

A reader of the opening takes the formula to hold at every level `κ > 0` for every `F` with finitely many critical points. The Summary says "the number of solutions at each level is a number of minima minus a number of maxima" (README line 19), and the pull request's description repeats it ("Also the number of solutions at each level"). §5.2 (lines 629–637) proves the count only when `κ` differs from `P(w)` at every zero of `F'`, or when each critical point with `P(w) = κ` has `F''(w) ≠ 0`. At a level equal to `P(w)` at a degenerate critical point nothing is stated: there §4.4 gives solutions on one side only, and the local model `iz³` of its own Check (two solutions for `κ < 0`, none in the open half-plane at `κ = 0`, one for `κ > 0`) shows that the count at the level itself need not be the value on either side.

The smallest change: in the Summary, "at each level that is not a value of this integral at a critical point" (and, if wanted, "and at the remaining levels when the critical points there are nondegenerate"); the same words in the description.

## C02 — The route of §4.4 equates the index of §2.1 with the index of ConformalMapping §5.4, and no target states that they agree

An implementer of §4.4 computes the index of the boundary loop of the half-disc by §3.1, which is about `HasLineIndex` (a loop read on the line, with its base point at infinity), and then reads that index as a number of solutions by ConformalMapping §5.7, which is about the index of ConformalMapping §5.4 (a loop on an interval `[a, b]`). §2.1 compares `HasLineIndex` only with Tau Ceti's `ContinuousMap.windingNumber` on `UnitAddCircle`, and ConformalMapping §§5.4–5.5 compare their index only with `TauCeti.Contour.windingNumber` for piecewise `C¹` loops; the loop here is merely continuous. Both indices are increments of a continuous logarithm, so the comparison is short, but it is a step the route takes and nothing provides.

The smallest change: one more prose bullet under the Rules of §2.1, that a closed loop on `[a, b]` without zeros, read on the line through an increasing homeomorphism of `(a, b)` onto `ℝ`, has as its index the index of ConformalMapping §5.4 about `0`; then `ConformalMapping §5.4` on the *Needs:* line of §2.1 is the only other edit (it is already a supplier).

## N01 — The docstrings of the theorems in `Suggested.lean` are section numbers only

Each of the 34 theorems has a docstring of the form `/-- §2.2 -/`. A docstring that states the mathematics in a sentence (as those of the definitions do) lets the file be read without the README open.

## N02 — A sentence of §4.5 describes what is to be done with a proof

"(`Suggested.lean` has the proof, to be moved as it stands)" at line 530 is about the handling of the file, not about the target. "(proved in `Suggested.lean`)" says what a reader needs.

## N03 — The criterion named after Penrose has no reference to Penrose

§5.3 cites Nicholson and Mouhot–Villani. Mouhot–Villani's own reference for the condition (their [72]) is O. Penrose, *Electrostatic instabilities of a uniform non-Maxwellian plasma*, Phys. Fluids 3 (1960), 258–265; an entry in the References would give the primary source for the form with minima.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 limit in a cone | `g = 1/(1+t²)`, `x = 1/2`; `1_{[0,1]}` at `0.3` and at the jump `0` | `iπ(0.8+0.4i) = −1.2566+2.5133i = −π/(1/2+i)`; `log(7/3)+iπ`; moduli `4.8625`, `9.3433` | true; cone bound `|t−z| ≥ |t−x|/√(1+a²)` rederived | none |
| 1.1 from below, jump | same `g` | limits `p.v. ± iπg`, difference `2πi g`, sum `−2πHg` | true | none |
| 1.2 continuity, limit at infinity | `1/(1+t²)`; bumps at `2ⁿ` of width `1` and of width `2·4⁻ⁿ`; `log(e²/s)⁻²` | `∫ds/(s log²) = ∫_3^∞ dL/L² = 1/3`; concave since `L ≥ 3`; `Σ4⁻ⁿ = 1/3`; `Im = π` at `2ⁿ` | true; `Lᵖ`, `p<∞`, gives `g/(1+|t|) ∈ L¹` | none |
| 1.3 derivative, Hölder bound | `1/(1+t²)` at `0`; triangle `max(0,1−|t|)` | `π/(z+i)² = −π = ∫−2/(1+t²)²`; quotient `2 log h − 2`: `−11.21`, `−20.42` | true; `∫|s|^α/(s²+y²) = C_α y^{α−1}` needs `α<1` | none |
| 1.4 Fourier form | `e^{−πt²}` at `0.3`, `0.3+0.2i`; `1/(1+t²)` | right side `−1.5667817+2.3678599i`, `−0.9233942+1.8160721i`; left side at `0.3+0.2i` equal to 12 digits; `2π²i/(2π−2πiz) = −π/(z+i)` | true | none |
| 2.1 index | `(x−i)/(x+i)`, `(x+i)/(x+2i)`, `e^{ix}` | index `1` (through `−1` at `x=0`, `Im>0` for `x<0`); `0`; no limit of `l` | true | none |
| 2.2 argument principle | `(z−i)(z−2i)/(z+i)²`; `(z−i)/(z+i)²`; `e^{iz}−2/e` | 2 zeros, index 2; `|φ|→0`, no index; zeros `(1−log 2)i+2πk` | true | none |
| 2.3 poles, Nyquist | `(z−i)/(z−2i)`; `(z+i)/(z−i)` | `1−1=0`; `0−1=−1` | true | none |
| 2.4 growth, integral form | `z−i`, `z+i`, `z³−i`; `(z−i)/(z+i)` | `π = 2π−π`; `−π`; zeros `e^{iπ/6}, e^{5iπ/6}, −i`, `π = 4π−3π`; `∫2i/(1+x²) = 2πi` | true | none |
| 2.5 Rouché | `(z−i)/(z+i)` against `(z−2i)/(z+i)`, `1`, `−1` | `|f−h| = 1/√(1+x²) < 2`; `2<2` fails at `0`; `|L−M| = 2 = |L|+|M|`, counts 1, 0 | true; both hypotheses needed | none |
| 3.1 crossings | `(x−i)/(x+i)`; `1+(−2+ix²)/(1+x⁴)`; `−(x−i)/(x+i)` | `l−r = 2`, `n=1`; `l=r=1`, `n=0`; `S=∅` but index 1 (limit `−1`) | true; signs near `x∈S` are `±1` since `φ(x)<0` | none |
| 3.2 real level | `i/(z+i)`, `−i/(z+i)`, `1/(z+i)²` | `r−l = 2`, `N=1`, root `i(1/κ−1)`; roots `−i−i/κ`; `−i±κ^{−1/2}` | true; `κ−L ∉ (−∞,0]` iff `L ∉ [κ,∞)` | none |
| 3.3 real zeros | `z(z−i)/(z+i)²`; Blaschke zeros `i2⁻ᵏ` | `h = (z−i)/(z+i)`, `2π+π = 3π`; `Σ Im z_k < ∞`, `B→1`, no limit of `B/z^{m−1}` at `0` | true | none |
| 4.1 local constancy | `i/(z+i)`; `(tz−i)/(z+i)` | `|f−1/2| = 1/2` on the line; `sup|f_t−f_0| ≤ t`, zero `i/t`, limit of `f_0` is `0` | true | none |
| 4.2 entrance and exit | `(z−(1+i)t)/(z+i)`; `(z−t∓it²)/(z+i)` | `c=−i`, `d=−1+i`, `d/c=−1−i`, count 1 for `t>0`; `d/c=−1`, counts 1 and 0 | true; half-disc Rouché bound `c₁(|z−x|+|t−t₀|)` rederived | none |
| 4.3 every real level | `i/(z+i)` | `W={0}`, `P=1`, `c=i`; `N=1` for `κ<1`, `0` for `κ≥1`; `Im(−1/c)=Im c/|c|²` | true; both sides of `κ₀` agree with §4.2 | none |
| 4.4 crossing | `iz`, `iz³`, `z` | root `−iκ`; 2 roots for `κ<0`, 1 for `κ>0`; `Im φ` has sign of `(a−b)Im γ` | true | C02 |
| 4.5 Newton step, displacement | `z+z²−i/100`, `r=0.0103`; `x'=10⁻³` with `η=10⁻⁹` | `0.01 ≤ 0.010088`; zero `≈10⁻⁴+0.01i`, bound `2.1·10⁻⁴`; step `0.998·10⁻⁹`, bound `≈2·10⁻⁶` | true; `−iη/a` parts match signs | none |
| 4.6 asymptotic displacement | `z−t+z²−ie^{−1/t}`; `z−i`, `r=1/2` | `x_t = t−t²+…`, `Im z_t ∼ e^{−1/t}`; zero `i` outside disc | true; Cauchy bound `|f''| ≤ 2M/R²` | none |
| 5.1 real values | one and two Lorentzians; `v⁴e^{−v²}` | `Z(a) = −1/γ²`; `P(0) = (a²−γ²)/(a²+γ²)² = 3/25`; `√π/2` | true; boundary terms `≤ 2ω(ε)` | none |
| 5.2 number of solutions | two Lorentzians `a=2, γ=1`, with and without the bump `0.005` | maxima `±1.986019`, `P=−0.473607`; index `1`, `0` at `0.119`, `0.121`; minima `±0.199479` `P=0.103701`, max `P=0.064444`; indices `1, 2, 0` | true (indices by numerical winding) | C01 |
| 5.3 Penrose's criterion, range of levels | `a=0.8`; `v⁴e^{−v²}`; `max(0,1−v²)²` | `P(0)=−0.13385`; index `1`, `0` at `0.88`, `0.89`; `P(2)=0.299972`, `P(1)=8/3` | true; a maximum cannot attain `M₁` by §4.4 | none |
| 5.4 unimodal, marginals | Lorentzian; shell `1_{[1,4]}`, `n=2` and `n=1` | `Re = ∫g(v)(v−w₀)/|v−z|² ≤ 0`; `3π`, `π(4−v²)`; `2`, `2.1409`, `3.4641` | true; `n=1` fails | none |
| 5.5 Gaussian root | `d = 0.1, 0.07, 0.2` | `Z(u) = −(1+i√π z w)` rederived; `Im ζ = −2.6120778·10⁻²⁰`, ratios `0.96855`, `0.98496`; coefficients `6.26`, `6.12`; series gives `1+3d²+6d⁴` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HilbertTransformOnTheLine §1.1 | yes, on main | yes | the three definitions; the copies in `Suggested.lean` agree character for character |
| 1.4 | HilbertTransformAndLittlewoodPaleyTheory §2.2 | yes, on main | yes | principal value on inverse transforms of `L¹`, symbol `−i sgn ξ`; same sign convention |
| 4.2 | ConformalMapping §§5.4, 5.5, 5.7 | yes, completed roadmap on main | yes | index of a continuous loop, proximity criterion, argument principle on a Jordan domain |
| 4.4 | ConformalMapping §§5.4–5.7 | yes | yes | as above with the orientation of §5.6; see C02 for the comparison with §2.1 |
| 5.5 | SpecialFunctionsEiLiErfIncompleteGamma §§12.1, 13.1 | yes, on main | yes | DLMF 7.7.2 for `Im z > 0`; both expansions of `erfc` in `|ph z| ≤ 3π/4 − δ` |

- Downstream use: Penrose's criterion (`exists_cauchyDeriv_eq_iff`), 6 clauses: `F` with integrable Dini derivative → `HasDiniDeriv`; finitely many zeros of `F'` → hypothesis; `Z` → `cauchyUpper`, §1.2; `P(w)` → §5.1; local minimum → Mathlib `IsLocalMin`; solutions in the open half-plane → §§2.2, 3.2, 4.4, 5.2.
- Downstream use: the argument principle (`hasLineIndex_zeroCount`), 4 clauses: half-plane function → `IsHalfPlaneFunction`; count → `zeroCount`, Mathlib `analyticOrderNatAt`; index → `HasLineIndex`, §2.1, Tau Ceti `ContinuousMap.windingNumber`; transport to the disc → Tau Ceti `Analysis/Complex/UpperHalfPlane/Cayley` and `TauCeti.Contour.windingNumber_comp_circleMap_eq_card_zeroMultiset`.
- Source locators checked against the text: 2 (Mouhot–Villani, Remark 2.2, p. 16, and (2.11), p. 17, of arXiv v5: MV lines 643–659 and 685–692); both support the README's use.
- Library declarations opened at the pin: 9 of Tau Ceti (`Analysis/Fourier/Winding`, `Analysis/Complex/Conformal/ArgumentPrinciple`, `Analysis/Complex/Conformal/Rouche`, `Analysis/SpecialFunctions/Erf/Complex`) and the 16 that the file pins with `#check`; the Tau Ceti modules the Scope names as close (`UpperHalfPlane/Hardy/Cauchy`, `UpperHalfPlane/Poisson/Boundary/Value`, `UnitDisc/CauchyIntegralHolder`, `BoundaryHolder`, `Hyperfunction/Plemelj`, `Calculus/ApproximatesLinearOn/Basic`) hold no statement of this roadmap.
- Cross-roadmap citations resolved: 5 on *Needs:* lines (table above) and 12 in the Scope, all to existing sections.
- Automatic checks: all passed. Dependency check: `depcheck: 167 roadmaps, 1145 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. Nothing outside the folder is changed.
- Elaboration: `lake env lean` on `Suggested.lean`, 33 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`) on the 33 sorried theorems: none closes. Elaborated types compared with the README statements; the four dropped binders are `[CompleteSpace E]` and `[NormedSpace ℂ E]` on definitions whose bodies do not need them, and every theorem of Layer 1 carries both.
- Description counts: 34 theorems, 33 `sorry`, 19 prose bullets, Lean 4.37.0-rc1, Mathlib `9a422c5`, Tau Ceti `f98bd9c`: all as stated.
- Filed text: none found.

Overlap check: read HilbertTransformOnTheLine, ConjugateFunctionAndFiniteHilbertTransform, ConformalMapping, StieltjesTransform; nothing shared (StieltjesTransform §§3.1–3.2 have the jump and the mean of the boundary values at Lebesgue points for densities on the half-line; HilbertTransformOnTheLine §1.1 owns the principal value, cited).

Source independence: 6 passages compared with 1 source (Mouhot–Villani), none shared; largest share Nicholson, 11 of 28 locators, text and contents not readable; by the README's own locators its (6.42)–(6.53) serve §§4.5 and 5.5 and its §6.9 serves §§2.2, 2.4, 5.1–5.3, which is not the source's order.

Research link: Layer 5 is Penrose's stability criterion and the Landau damping rate; Mouhot and Villani (2011) use the condition as (2.8) and (2.11) of their Proposition 2.1 for linear and nonlinear Landau damping (source read), and the README's downstream consumers name linear stability of Vlasov equilibria and Nyquist's criterion for feedback systems.

Scope: mainstream mathematics — complex analysis: argument principle (Conway, Springer 1978; Ablowitz–Fokas, CUP 2003), boundary values of Cauchy integrals (King, CUP 2009; Garnett, Springer 2007), Penrose's criterion (Mouhot–Villani, Acta Math. 207, 2011, arXiv v5 read; Nicholson, Wiley 1983). CUP and Springer confirmed by DOI resolution; Acta, Wiley, AIP as the README gives them.

## Filed text

Filed text: none found.

## Not verifiable

- Ablowitz–Fokas, Lemma 7.2.1, p. 518, (7.2.10), p. 520, and Theorem 4.4.1, p. 259: the publisher's page is the only copy found, not readable.
- King, (3.164), p. 111, §3.4.1, p. 98, and §6.16, pp. 316–317: the same.
- Conway, Theorems V.3.4, p. 123, and V.3.8, pp. 125–126; Garnett, Ch. III, Theorem 1.3, Corollary 1.4 and pp. 101–103: paywalled.
- Nicholson, (6.42)–(6.43), (6.49), (6.51), (6.53), (6.119), (6.125)–(6.132), §6.9 and the exercise on p. 104; Stix, §8-11, (65), pp. 193–196: no legal copy found.
- The statements these locators are attached to were all rederived or recomputed; only the locators are unverified.
- The "Related Tau Ceti work after the pin" of the description: not at the pin, not checked.

## Source issues

- none

## For the human reviewers

- Not tested: Nicholson, *Introduction to Plasma Theory*, has the largest share of the locators (11 of 28) and could not be read; wording and arrangement were compared with Mouhot–Villani only.
- Licence: the README's "Prior formalization" names `lean-plasma` (B. Braams, Apache 2.0, the pull request's author) as proving forms of §§1.4, 4.3, 4.5, 5.2, 5.3 and 5.5; the repository was not opened, so `Suggested.lean` was not compared with it.
