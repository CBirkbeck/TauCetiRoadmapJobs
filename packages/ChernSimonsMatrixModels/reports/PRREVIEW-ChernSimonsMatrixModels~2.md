# Review of ChernSimonsMatrixModels (pull request #9864 at e3c975d)
**Verdict:** accepted

**Summary.** Accepted: no finding. Both findings of the previous review are repaired (Andréief's identity and the Schur polynomials with the bialternant formula are now taken from the pinned Tau Ceti), and every formula, Check and Lean statement I recomputed at this head holds, including the signed-`q` statements, the `U(N)` closed forms, the Adams sum and the HOMFLY and Jones conventions against the library. There are five small corrections and three format notes, none blocking; the main one is that the new locators into Mariño 2005 point at sections that do not contain the statements. Two points are left for a human: the `core` key, and three headline sources that could not be read.

## C01 — The locators into Mariño 2005 point at sections that do not contain the statements, and that paper has no Wilson-loop integral

A reader who opens the paper at the cited places finds something else, and cannot tell which source carries the torus-knot integral. §1.2 (line 227) cites "Mariño (2005, §2)" for the definitions of `Z_{p,q}` and `W_{p,q}^{(n₁, …, n_d)}`, and §1.3 (line 262) cites "Mariño 2005, §3" for the canonically framed and unknot-normalized expectation values. In arXiv:hep-th/0207096v4, §2 is the general surgery formula for the partition function and §3 is perturbation theory; the integral over the Cartan subalgebra with the `2 sinh(β·α/(2p_i))` factors is equation (4.19) in §4.2, and its `U(N)` matrix-model form is (4.23) in §4.3. The paper treats partition functions of Seifert spaces only: it has no Wilson-loop insertion, no canonical framing of a torus knot and no Hopf link, so it does not support the attributions at §2.1(1) (line 312, "Morton 1995 …; Mariño 2005"), §3.3 (line 472) or the title of §4.2(2) ("Rosso–Jones / Mariño matrix-integral evaluation").

Smallest change: cite Mariño 2005 as "§4.2, eq. (4.19), and §4.3, eq. (4.23)" for the partition integral in Conventions 4 and §1.2, and remove it from §1.3, §2.1(1), §3.3 and the title of §4.2(2), where Brini–Eynard–Mariño (4.1)–(4.2) and (4.9)–(4.12), already cited, carry the Wilson-loop statements.

## C02 — "with opposite sign convention for `g_s`" is said of the integral, where the convention is the same

Conventions 5 (line 134) and §4.1 (line 522) say the `U(N)` integral follows Brini–Eynard–Mariño (4.1)–(4.2) "with opposite sign convention for `g_s`". The integrand is the same function of `g_s`: theirs is `exp(−u²/(2PQ g_s))` with framing factor `exp(g_s f ((Λ+ρ)² − ρ²)/2)` in (4.9), and the README's is `exp(−Σ y_i²/(2pq g_s))` at `θ = 0` with framing factor `exp(+pq C₂ g_s)`. What differs is only the value at integer level, `g_s = 2πi/(k + y)` in their (4.3) against `−2πi/ℓ` here, which Conventions 2 already states correctly. A reader of Conventions 5 would substitute `g_s ↦ −g_s` when comparing formulas and get the mirror. Replace the clause in both places by "whose integer-level value is `g_s = +2πi/(k + N)`, the negative of Conventions 2".

## C03 — The Lean theorem for the Melvin–Morton–Rozansky limit states the hyperbolic-sine ratio, while its name and docstring say Alexander polynomial

`su2NormalizedWilson_tendsto_inv_alexander` proves convergence to `sinh(pu/2) sinh(qu/2) / (sinh(u/2) sinh(pqu/2))`, which is §3.2(1); the identification of that ratio with `1/Δ_{T(p,q)}(e^u)` for the Alexander polynomial as a knot invariant is §3.2(2), and the pinned Tau Ceti has no Alexander polynomial to state it against (a search of the library for the name finds only the Alexander–Whitney map). The module docstring lists two connections "intentionally omitted at the pins" and this is a third. Add it to that list ("§3.2(2): the Alexander polynomial of a braid closure or diagram is not in the pinned Tau Ceti; the theorem states the explicit ratio"), and say in the theorem's docstring that the limit is the ratio which §3.2(2) identifies with `1/Δ`.

## C04 — The description still announces a self-contained Andréief proof

The description's Layer 4 bullet reads "Self-contained complex-contour Andréief evaluation of `Z_{U(N)}`". At this head §4.1 consumes `MeasureTheory.integral_det_mul_det` and `MeasureTheory.integrable_det_mul_det` from Tau Ceti and §4.2 consumes `TauCeti.diagramSchurPoly` with `TauCeti.diagramSchurPoly_mul_alternant`. Text that would be right: "Evaluation of `Z_{U(N)}` by the Weyl denominator identity and Tau Ceti's Andréief identity; general Schur-polynomial Wilson loops on Tau Ceti's Schur polynomials and bialternant formula via finite Adams operations …".

## C05 — The parenthesis in §3.2(1) on why dominated convergence of the integral fails does not say which integral it means

§3.2(1) (lines 439–440) says the limit is proved from §2.1 "rather than naive integral dominated convergence (whose shifted Gaussian creates a non-integrable `y = 0` pole and diverges at `p = 1`)". The integrand of `W_{p,q}^{(n)}` is entire in `y` (`χ_n` is a finite sum of exponentials), so the pole can only belong to some rewriting, such as `χ_n(y) = sinh(ny)/sinh(y)` split into two exponentials with a shifted contour; and at `p = 1` the quantity itself is identically `1` (the Check below it), so "diverges" cannot be about `Ŵ`. As written an implementer cannot tell what is excluded. Either name the rewriting that has the pole, or shorten the sentence to "Prove this from §2.1".

## N01 — Page numbers of Brini–Eynard–Mariño are those of arXiv v1, and the reference gives the journal

Pages 19–21 for (4.1)–(4.13) are the printed pages of arXiv:1105.2012v1; the journal article runs over pp. 1873–1910. Write "arXiv v1, p. 19" at the locators or drop the pages and keep the equation numbers. In §4.2(1), (2.37) and (2.43) are both on p. 8 of that version, not "pp. 8–9".

## N02 — `torusMarkovBraid` transports a braid along `p − 1 + 1 = p`

The definition carries `(Nat.sub_add_cancel hp).symm ▸ …` in the data of the `MarkovBraid`, so every later statement about it has to rewrite under that cast. Taking the number of strands as `n + 1` (`⟨n, torusStepBraid (n + 1) ^ q⟩`) would avoid it; the three theorems that use it would then quantify over `n`.

## N03 — The HOMFLY bridge has a tactic proof inside its statement

`uNWilsonFundCan_div_qDim_eq_reducedHomfly` builds the unit `z = e^{g_s/2} − e^{−g_s/2}` with an eight-line `by` block in the `let`. A statement whose type depends on a `simpa` is fragile under library changes; a short proved helper (that `e^{g_s} ≠ 1` gives `z ≠ 0`) used by name inside the `let` would keep the signature stable.

## Earlier findings

- R01 (Andréief planned again): repaired. §4.1 now reads "Consume Andréief's integration identity directly from pinned Tau Ceti (`MeasureTheory.integral_det_mul_det` and `MeasureTheory.integrable_det_mul_det` …)", both are on its *Needs:* line and under "From Tau Ceti", and the Scope bullet says they are "taken directly from pinned Tau Ceti rather than re-proved here".
- R02 (Schur polynomial defined again): repaired. Conventions 5 says `s_λ` "is Tau Ceti's Schur polynomial `TauCeti.diagramSchurPoly N ℂ λ`" and the bialternant identity "is Tau Ceti's theorem"; `Suggested.lean` inserts `TauCeti.diagramSchurPoly` and no longer defines a quotient of determinants.
- C01 (Mathlib's Gaussian theorems as targets): repaired; §1.1 says "consume absolute Lebesgue integrability (`integrable_cexp_quadratic`) and exact evaluation (`integral_cexp_quadratic` …)".
- C02 (no locators at the claims): partly. The sections now cite at their claims; the Brini–Eynard–Mariño and Lin–Zheng locators are right, the Mariño 2005 ones are not (C01 above).
- N01 (TeX), N02 (import of another roadmap's Lean file), N03 ("the mirror knot"): repaired; the README is in Unicode, the header imports Mathlib and Tau Ceti modules only, and Conventions 6 reads "`T(p, q)`, the mirror of `T(p, |q|)`".
- The earlier question on the `λ = (1)` comparison: answered in the text; §4.3(2) and the Scope section give it to DAHAQuantumInvariants §2.3 and consume it.

## Citations of other roadmaps

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.1 | GeometricTopology §4.11 | yes, on main | yes | closed Jones formula `(1−t²)V = t^g(1−t^{p+1}−t^{q+1}+t^{p+q})` for coprime `p, q ≥ 1` on the closure of `(σ₁⋯σ_{p−1})^q` with positive generators |
| 3.2 | GeometricTopology §4.6 | yes, on main | yes | `a = 1`, `z = t^{1/2} − t^{−1/2}` is the Conway-normalised Alexander polynomial |
| 3.2 | GeometricTopology §4.11 | yes, on main | yes | Alexander polynomial `(t^{pq}−1)(t−1)/((t^p−1)(t^q−1))` up to normalization for `p, q ≥ 2`; `p = 1` or `q = 1` is its unknot statement |
| 3.3 | QuantumGroupModularData §4.3 | yes, on main | yes | `S_{ab}`, `sMat_{ab} = √(2/ℓ) sin((a+1)(b+1)π/ℓ)`, `T_{aa} = θ_a⁻¹`, `θ_a = exp(πi a(a+2)/(2ℓ))`; the names `Labels`, `normalizedS`, `inverseTwist` are in its Lean file |
| 4.3 | DAHAQuantumInvariants §2.3 | yes, on main | yes | closed formula for `RT_red`, `N ≥ 2`, coprime `r, s > 0`, `ℓ(λ) ≤ N−1`; equal to §4.2(2) divided by `s_λ` at `Q^{1/2} = v`. The `λ = (1)` comparison is one clause there, resting on its comparison with the native Jimbo generator |
| 4.3 | GeometricTopology §4.6 | yes, on main | yes | convention `a P(L₊) − a⁻¹ P(L₋) = z P(L₀)`, native substitution `a = q^N`, `z = q − q⁻¹`, joint injectivity |

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 rotation invariance, Checks | `θ ↦ θ+π` at `(2,3)`, `g = 0.7+0.4i`; Stokes rays | `Z = 4.8847+7.9279i` and `−4.8847−7.9279i`; `Re = ℓ/(2π)` on both rays | true | none |
| 1.2 `Z_{p,q}` closed form (Lean `su2PartitionIntegral_eq`) | quadrature at `(2,3)`, `(3,−2)`, `(2,5)`, `(1,1)` level 3 | `4.8847+7.9279i`, `−1.8216+2.3442i`, `−15.152−5.690i`, `−4.6140−0.7308i` on both sides | true, also `q < 0` | none |
| 1.2 `Z ≠ 0 ⇔ e^{g_s} ≠ 1` | `g = 2πi`, `θ = π/4` | quadrature `≈ 10⁻¹⁴`; closed form factor `e^{g/2} − e^{−g/2} = 0` | true | none |
| 1.3 unknot `(1,q)`, `(p,1)` (Lean `su2WilsonCan_unknot_left`) | `(1,5,n=3)`, `(4,1,n=4)`; by hand, terms `k, −k` cancel | `3.25525` and `[3]_v = 3.25525`; `4.2012+0.1541i` both | true | none |
| 1.3 mirror; Checks | `(2,−3)`, `n = 2, 3`; `k = 3`; `k = 0` | `12.1605−15.9880i` three ways; `−0.8090−1.3143i = t⁻¹+t⁻³−t⁻⁴`; `⟨W₂⟩ ≈ 10⁻¹⁵`, `Z = −8.886+8.886i` | true | none |
| 2.1(1) Morton sum (Lean, positive and mirror) | `(2,3,2)`, `(2,3,3)`, `(3,4,2)`, `(2,2,2)` | `1.0831−0.4421i`, `1.5421−0.6585i`, `1.0549−0.3195i`, `1.81845` on both sides | true | C01 |
| 2.1(2) universal Laurent polynomiality, symmetry | `(2,2,3)`, `(4,6,3)`, `(3,3,3)`, `(2,4,2)`, `(6,10,6)` | exact division by `v − v⁻¹` integral in all; `M_{p,q} = M_{q,p}` in all | true | none |
| 2.1(3) coprime division by `[n]_v`, even powers | `(2,3,6)`, `(3,4,4)`, `(4,9,6)`, `(3,5,6)`, `(6,35,6)`, `(10,21,12)` | exact, integral, even exponents in all six | true | none |
| 2.1(4) and Checks | `M̂_{2,3}^{(3)}`; Rosso–Jones expression; `T(2,2)`, `T(3,3)` | `t²+t⁵−t⁷+t⁸−t⁹−t¹⁰+t¹¹` both ways; `1+v²+v⁴−v⁶` not divisible by `[2]`; `t²(1+t²−t⁴)` | true | none |
| 2.2 Jones formula (Lean, incl. ℕ-subtraction exponent) | `(2,3)`, `(2,5)`, `(3,4)`, `(5,7)`, `(1,6)` | `t+t³−t⁴`; `t²+t⁴−t⁵+t⁶−t⁷`; `t³+t⁵−t⁸`; `t¹²+t¹⁴+t¹⁶−t²⁰−t²²`; `1` | true; `(p−1)(q−1)` even | none |
| 3.1 sign and handedness against `jonesTrace` | library `jonesTrace_sigma_pow_three` at `a = e^{g/4}`; `p = 1`; `q < 0` | `δ(a⁻⁴+a⁻¹²−a⁻¹⁶) = −[2]_v(t+t³−t⁴)`; `δ = −[2]_v`; inverse braid gives `a ↦ a⁻¹` | minus sign, `t = a⁻⁴` correct | N02 |
| 3.2 limit (Lean `…tendsto_inv_alexander`) | `(2,3)`, `u = 1+0.7i`, `n = 50, 400, 3000`; `(3,5)`; `(1,4)` | `0.3410−0.3652i`, `0.3299−0.3654i`, `0.3285−0.3654i` → `0.3283−0.3654i`; `−0.0793−0.0818i` → `−0.0794−0.0816i`; `1` | true; bound `k(n−1−k)/n ≥ (k−1)/2` holds | C03, C05 |
| 3.3 Hopf evaluation | `(a,b) = (1,1), (2,1), (0,3)` | `4.5262+0.5365i`, `6.3922+1.0936i`, `4.1199+0.3051i` on both sides | true | C01 |
| 3.3 modular normalisations (two Lean theorems) | `k = 3`, `(a,b) = (0,0), (1,2), (3,3)`; `k = 0` | `−4.6140∓0.7308i` on both sides in all three; `−4π e^{−πi/4}` | true | none |
| 3.3 note on `σ₀²` | by hand from `σ ↦ A + A⁻¹E` | `jonesTrace = [2]_v(v+v⁵) = v³⟨H_{1,1}⟩`; `V = −v−v⁵` | true | none |
| 4.1 `Z_{U(N)}` closed form (Lean) | `N = 1, 2, 3, 4`; `q < 0` at `N = 2, 3` | reduced values `1`; `0.3247+0.2743i`; `−0.1110+0.1440i`; `−0.00513−0.00158i`; `0.0103+0.0485i` both sides | true, sign of the product correct for `q < 0` | none |
| 4.2(1) `p ∣ κ_μ`, Adams coefficients | `λ=(2), p=2, N=3`; `(1,1), p=3`; `(2,1), p=2` | `κ = 12, 4, 0`, coefficients `1, −1, 1`; `κ = 6, 0, −6`; `κ = 10, 6, 6, −6` | true | none |
| 4.2(2) Adams sum (Lean, signed `q`) | `(N,p,q,λ)`: `(3,2,3,(2))`, `(3,3,2,(1,1))`, `(3,2,−3,(2,1))`, `(3,2,3,(2,2,1))`, `(1,2,3,(3))` | `3.6844−1.3723i`, `2.4969−0.3853i`, `4.3765−7.4829i`, `2.9028−0.3221i`, `1` on both sides | true | C01, C02 |
| 4.2(3) `U(2) → SU(2)` (Lean) | `n = 1, 2, 3` at `(2,3)`; `n = 4` at `(3,4)`; `(2,−3)`, `n = 3` | `1`; `1.7190−0.2978i`; `1.9160−0.8113i`; `−1.6026−2.8445i`; `−5.1604−10.5326i` equal to Morton | true | none |
| 4.2(4) Weyl-ratio form (Lean), unknot | `N = 2…5`, `(2,3)`, `(2,5)`, `(2,7)`, `(3,2)`, `(4,−3)`; `(3,1,4,(2,1))` | `2.0318−0.7614i` at `N=3`; all equal; unknot `8.2818+0.7378i = s_λ(e^{ρg})` | true | none |
| 4.3 HOMFLY at `a = e^{Ng/2}`, `z = e^{g/2} − e^{−g/2}` (Lean) | skein recursion on `σ^n`, `N = 2, 3, 4`; mirror `T(2,−3)` | `0.6554−0.2757i = t²+t⁴−t⁶` at `N = 3`; `0.4939−0.4945i` at `(4,2,7)`; mirror `1.7993−2.5472i` | true; library skein has `σ_i` as `L₊` | N03 |
| 4.3(1) column shift | `N = 2`, `(2)` against `(3,1)` | `1.9160−0.8113i` both | true | none |

- Source locators checked against the text: 9 (Brini–Eynard–Mariño (2.37), (2.43), (4.1)–(4.3), (4.6)–(4.9), (4.10)–(4.12), (4.13); Lin–Zheng Theorem 5.1; Mariño 2005 §2 and §3, both wrong).
- Library declarations opened at the pin: 24, among them `integral_cexp_quadratic`, `integrable_cexp_quadratic`, `tendsto_tsum_of_dominated_convergence`, `jonesDelta`, `MarkovBraid.jonesTrace`, `jonesTrace_sigma_pow_three`, `jonesTrace_toBraid_eq_eval₂_jonesPolynomial`, `homfly_skein`, `reducedHomfly`, `jonesDelta_mul_eval₂_reducedHomfly_jones`, `homflySpecialization`, `integral_det_mul_det`, `diagramSchurPoly`, `quantumInteger`.
- Cross-roadmap citations resolved: 6 of 6 on main (table above); RandomMatrices §8.2, named in the Scope section, states Andréief's identity.
- Dependency check: `depcheck: 170 roadmaps, 1170 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `0 finding(s)`. All automatic checks passed at this head.
- Elaboration: exit 0 with 22 `sorry` warnings and nothing else. The file has no `variable` block; each signature was compared with its README statement by reading.
- One-tactic probe on a copy: none of the 22 theorems closes by `rfl` or `simp` (the quantum-integer bridge leaves the geometric sum).
- Downstream use: `Ŵ^{(2)}_{p,q}` is the Jones polynomial of the torus braid closure, 5 clauses: integral → §1.2; framing, unknot quotient → §1.3; Morton sum → §2.1; `n = 2` → §2.2; `jonesTrace`, `jonesDelta` → Tau Ceti with GeometricTopology §4.11. Melvin–Morton–Rozansky limit, 3 clauses: `Ŵ^{(n)}` → §1.3; finite sum → §2.1; Alexander polynomial → GeometricTopology §§4.6, 4.11 (not in Tau Ceti, C03).
- Downstream use: fundamental `U(N)` loop is `reducedHomfly`, 4 clauses: integral → §4.1 with Tau Ceti's Andréief identity; Schur insertion and Adams sum → §4.2; `RT_red` → DAHAQuantumInvariants §2.3; `reducedHomfly` → Tau Ceti with GeometricTopology §4.6. Filed text: none found.

Overlap check: read DAHAQuantumInvariants, EquivariantGlNLinkHomology, GeometricTopology; the colored torus-knot Reshetikhin–Turaev formula is owned by DAHAQuantumInvariants §2.3 and the torus-knot Jones and Alexander polynomials by GeometricTopology §4.11, both cited; nothing shared with EquivariantGlNLinkHomology.

Source independence: 8 passages compared with 3 sources (Brini–Eynard–Mariño, Lin–Zheng, Mariño 2005), none shared beyond formulas; largest share Brini–Eynard–Mariño, 8 of 18 locators; contents compared with Brini–Eynard–Mariño: independent. Morton 1995, Jones 1987 and Rosso–Jones 1993 could not be read.

Research link: The integrals are those of Lawrence–Rozansky (1999) and Mariño (2005); the evaluations are Rosso–Jones (1993), Morton (1995), Lin–Zheng (2010) and Brini–Eynard–Mariño (2012), who build the torus-knot spectral curve on them. Rests on Brini–Eynard–Mariño §§2 and 4 and Lin–Zheng §5, as read, and the README's references.

Scope: mainstream mathematics — Morton, Math. Proc. Cambridge Philos. Soc. 117 (1995); Rosso–Jones, J. Knot Theory Ramifications 2 (1993); Jones, Ann. of Math. 126 (1987); Brini–Eynard–Mariño, Ann. Henri Poincaré 13 (2012); each verified in the Crossref record of its DOI. No cited author matches the pull request's author.

## Not verifiable

- Morton 1995, Theorem 1 and Equation 2: no open copy; §2.1 and §3.2 were checked by deriving the sum from the integral and by computation.
- Jones 1987, Proposition 11.9 and Equation 12.1: the journal copy is not open; the formula of §2.2 was derived from §2.1 and compared with GeometricTopology §4.11.
- Rosso–Jones 1993, Lawrence–Rozansky 1999 and the other references cited without a locator: not opened.
- The description's statement that 17 of the 22 theorems were proved in a local prototype: no such file is in the pull request.

## Source issues

- none

## For the human reviewers

- **Scope.** `metadata.toml` has `core = true` with topic `math.QA`. The title names a model of mathematical physics; the targets are integral evaluations and their equality with knot and quantum-group invariants. Whether that is a core area is a maintainer's call.
- **Not tested.** Morton 1995 and Jones 1987 carry seven of the README's eighteen locators and could not be read; wording was compared with Brini–Eynard–Mariño, Lin–Zheng and Mariño 2005 only.
