# Review of KloostermanSheavesAndBesselIsocrystals (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `e63e000`. Accepted, with no finding: the dense-open convergence gap of §3.4 is replaced by PadicDifferentialEquationsAndRigidCohomology §RD.3.54, added by this pull request, whose hypotheses cover the use, and the Xu–Zhu and Miyatani locators of the passage agree with the texts. The one point of mathematics is a small correction: the sentence added to the formal-slope contract says §§6.3–6.4 need coefficients in an arbitrary `p`-adic field, but a unit rescaling of the coordinate puts their connection over `ℚ(π)`, where §RD.6.99 already applies. There are three small corrections (two in untouched text) and two format notes; nothing is left for a human to decide.

## C01 — The sentence added to the formal-slope contract says the connection of §§6.3–6.4 needs the comparison over an arbitrary `p`-adic field; it is a unit rescaling of a connection over `ℚ(π)`, which §RD.6.99 covers

The added sentence (lines 2550–2553) ends "this contract is for the rest: the same comparison for coefficients in an arbitrary `p`-adic field, which the connection of §§6.3–6.4 has". A reader concludes that §§6.3–6.4 still wait on a case the supplier deliberately does not assert (§RD.6.99, Hypotheses: nothing is claimed for coefficients transcendental over `ℚ`). They do not.

By §4.1 the connection is `d + (N + x(−π)^h E) dx/x` with `E` matched to `φ` by §2.2. For almost-simple `H` the `T`-invariant polynomials on `V^*` are the polynomials in the one monomial `u = ∏ φ_i^{a_i}` (the `a_i` the marks of the affine diagram, `a_0 = 1`, `Σ a_i = h`), and `P̌_h(N + x c e_{−θ})` is linear in `c`; so `E = u·E_0` with `E_0` a rational multiple of a Chevalley lowest-root vector. Genericity over `R` (§0.2) makes `u` a unit, and `y = ux` turns the connection into `d + (N + y(−π)^h E_0) dy/y`, with coefficients in `ℚ(π)` (the rescaling is Xu–Zhu (4.3.2.1), p. 47). For `SL₂` and `φ = (a, b)`: `[[0,1],[π²ab·x,0]]` becomes `[[0,1],[π²y,0]]`. Since `|u| = 1`, `x ↦ ux` maps every annulus at `∞` isometrically to itself, so the breaks are unchanged, and formal slopes do not depend on the parameter. §RD.6.99 with `F = ℚ(π)` therefore gives the bounds `1/h` of §6.3 and `1/(2n+1)` of §6.4. (The unit is needed: `d + pπ dx` has formal slope 1 and break 0.)

The smallest change: replace the end of the sentence by "…; §§6.3–6.4 reduce to §RD.6.99 by the rescaling `y = ux` of §2.2". Better, cite §RD.6.99 in §6.3 (lines 1285, 1293), §6.4 (lines 1316, 1323) and the Layer 6 Dependencies (line 1427) after one sentence on the rescaling; the contract (lines 2547–2553), the words "Baldassarri's slope comparison" among the supplier gaps of the scope bullet (line 2322) and the description's paragraph on this contract under "Contracts that stay declared" then go. The supplier's consumer line already says this roadmap uses §RD.6.99 in §§6.3–6.4, which would then be true as written.

## C02 — Untouched text: nine further supplier gaps are inherited from `main`

The README still declares `gap:relative-level-geometry` and `gap:equal-characteristic-central-sheaves` (GlobalShtukasAndFunctionFieldLanglands Layers 0–1); `gap:arithmetic-d-module-operations`, `gap:log-newton-semicontinuity`, `gap:companion-monodromy`, `gap:toric-exponential-sum-hodge-bound` and `gap:toric-exponential-sum-ordinarity` (PadicDifferentialEquationsAndRigidCohomology Layers RD.3, RD.5, RD.6); `gap:principal-sl2-subgroups` (ReductiveGroups Layer 7); `gap:critical-center-rational-forms` (AffineLieAlgebras A7–A8). Each closes as the dense-open gap does here: state it as a new section at the end of the layer its contract names and cite it, or state it in this roadmap when it is special to it. Not blocking.

## C03 — Untouched text: the first page of [Wan93] differs from the same entry in KloostermanMomentsAndPotentialAutomorphy

References (line 2678) gives Ann. of Math. 137 (1993), 247–293; KloostermanMomentsAndPotentialAutomorphy (References, entry Wan93) gives 249–293 for the same article. One is wrong; I did not open the journal's listing.

## N01 — The new contract bullet for §RD.3.54 (line 2534) stands among the gap contracts, away from the RD.3 bullet (lines 2499–2502) that lists the other RD.3 sections used

Moving it beside that bullet would let a reader find it there.

## N02 — Untouched text: in the §1.22 contract bullet (line 2450) `N` names a level, while the Conventions reserve `N` for the principal nilpotent

"Of some level" would avoid the clash.

## Questions for the author

- Does [Bal] prove the comparison as the contract states it, for coefficients transcendental over `ℚ`? §RD.6.99 records that André's proof uses algebraicity. [Bal] is settled as uncertified, so I could not read it. After C01 the answer no longer affects this roadmap.

## Verified sound

| Statement | Instances tried | Values on the README side | Values on the source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| §3.4, convergence via §RD.3.54 | `X = 𝔾_m`, `𝔛 = Spf R⟨x, x⁻¹⟩`, `U` the complement of finitely many points | Locally free module on the tube; convergent over `U` (iso with `Kl_W^rig` there); no Frobenius | §RD.3.54: `𝔛` smooth over `Spf O_K`, `U` dense, `char K = 0`, no Frobenius, any dimension | Hypotheses met; none |
| §RD.3.54 step 3 and Dwork Check | `∂^{[k]}1 = (−π)^k/k!`, `p = 3`, `k = 3`; `∇(1) = −dt` | `\|π³/6\| = 3^{−3/2}·3 = 3^{−1/2}` | `p^{−s_p(k)/(p−1)}`, `s_3(3) = 1`: `3^{−1/2}`; `\|1/k!\|λ^k` unbounded for `λ > p^{−1/(p−1)}` | Agree; none |
| §RD.3.54, density | Two components, `U` the first | Idempotent of the second: norm 1 in `R_K` | Image 0 in `R′_K`: not isometric | Hypothesis needed and present; none |
| Contract bullet §RD.3.54 (lines 2534–2538) | Curve case | Smooth curve, smooth formal lift, dense open, no Frobenius | Section in any dimension, same hypotheses | Special case of the section; none |
| §3.4 locators | Xu–Zhu §4.2.7; Miyatani, proof of Theorem 4.1.3 | Xu–Zhu (4.2.7.1)–(4.2.7.2), p. 45; Miyatani p. 30 | XZ lines 2093–2107: both displays on p. 45, convergence checked on a dense open; Miy lines 1294–1300: same criterion | Agree; none |
| §6.3 for `SL₂` | `φ = (a, b)` units, `h = 2`, `r = 1` | `[[0,1],[π²ab·x,0]]`; adjoint `Irr ≤ 3/2`, so `≤ 1` | `y = abx`: `[[0,1],[π²y,0]]` over `ℚ(π)`; §RD.6.99 gives breaks `≤ 1/2` | Bound holds via §RD.6.99; C01 |
| §6.3 for `G₂` | marks `(1, 2, 3)`, `h = 6`, `r = 2` | `Irr ≤ 14/6 < 3`, so `≤ 2` | `u = φ₀φ₁²φ₂³` up to labelling, degree `6 = h`, a unit | Rescaling applies; C01 |
| §6.4 for `SL₃` | Standard representation | Three breaks `≤ 1/3`, integer nonzero sum: Swan `= 1`; `SO₃` descent would make it even | Xu–Zhu proof of Theorem 4.5.2(b), p. 53 (XZ lines 2457–2465) | Agree; C01 |
| The unit hypothesis in C01 | `d + πu dx`, `\|u\| = 1`; `d + pπ dx` | Break 1, as for `d + π dy` | `exp(pπx)` overconverges: break 0, formal slope 1 | Rescaling needs `\|u\| = 1`; genericity over `R` gives it |
| §6.3 locator | Xu–Zhu Lemma 4.5.5, (4.5.5.1) | pp. 52–53 | XZ lines 2425–2450: lemma p. 52, proof to p. 53; cites Baldassarri with André 3.2 | Agree; none |
| §RD.6.99 hypotheses against the Bessel connection | Poles of the matrix; solvability | Poles only at `0, ∞`; Frobenius structure (§4.1) | "No pole with `\|z_0\| > 1`"; solvable at 1 on `A(ε,1)` in `u = 1/z` | Met after rescaling; C01 |
| Layer 3 Dependencies and scope bullet | Tokens at this head | Cite §RD.3.54; dense-open gap removed | Heading present; token occurs 0 times | Agree; none |
| [Wan93] pages (C03) | Two READMEs | 247–293 | 249–293 | Differ; C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.4 | PadicDifferentialEquationsAndRigidCohomology §RD.3.54 | yes, added by this pull request at the end of Layer RD.3 | yes: convergence on the tube from convergence over a dense open, no Frobenius | any dimension; used for a curve |
| §3.4 | PadicDifferentialEquationsAndRigidCohomology §RD.3.37 | yes | yes: restriction from overconvergent to convergent | unchanged citation |
| §3.4 | PadicDifferentialEquationsAndRigidCohomology §RD.4.59 | yes | yes: specialization and forget-supports square | unchanged citation |
| §3.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.102(a) | yes | yes: restriction `Isoc†(X, Y/K) → Isoc†(U, Y/K)` fully faithful | unchanged citation |
| Layer 3 Dependencies | PadicDifferentialEquationsAndRigidCohomology §§RD.3.8, RD.3.37, RD.3.54, RD.4.58, RD.4.59, RD.5.102(a) | yes, all six headings | yes | — |
| Exact supplier contracts | PadicDifferentialEquationsAndRigidCohomology §RD.3.54 | yes | yes: the bullet is the curve case | — |
| Exact supplier contracts (formal-slope contract) | PadicDifferentialEquationsAndRigidCohomology §RD.6.99 | yes, added by this pull request at the end of Layer RD.6 | states the algebraic-coefficient case, as the sentence says; that case suffices for §§6.3–6.4 | C01 |

- Downstream use: §6.3 (`Irr_∞(Ad Be_H†) ≤ r`), 4 clauses: the algebraic connection → §§2.1–2.2, 4.1; formal slope `1/h` → §2.3 (Frenkel–Gross §5); breaks bounded by the formal slope → the contract, or §RD.6.99 after the rescaling of C01; irregularity as the sum of breaks → §§RD.1.17–RD.1.19.
- Previous review (same head): no finding to repair; its C01–C03 and N01–N02 stand unrepaired and are raised again above after being rechecked.
- Source locators checked against the texts: 5 (Xu–Zhu §4.2.7 with both displays, (4.3.2.1), Lemma 4.5.5 with (4.5.5.1), proof of Theorem 4.5.2(b); Miyatani, proof of Theorem 4.1.3).
- Cross-roadmap citations resolved at this head: PadicDifferentialEquationsAndRigidCohomology §§RD.1.14, RD.1.17, RD.1.19, RD.3.8, RD.3.16, RD.3.17, RD.3.33, RD.3.37, RD.3.54, RD.4.58, RD.4.59, RD.5.102, RD.5.112, RD.6.52a, RD.6.99, and its consumer line naming this roadmap. No library declaration is involved (no Lean change).
- Merge base against head: no layer, item, heading or Lean declaration removed, retitled or added; `main` has not changed this folder since the merge base.
- Dependency check: `depcheck: 28 roadmaps, 140 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged) gives four `sorry` warnings (lines 68, 135, 147, 160) and nothing else.
- Seeded sample: none of the fifteen targets lies in changed text; §3.5, which rests on the changed §3.4, is unaffected in statement. The changed §3.4 and the affected §§6.3–6.4 were checked instead (rows above).

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomology; the two objects the change touches, dense-open detection of convergence (§RD.3.54) and the bound of breaks by formal slopes (§RD.6.99), are owned by PadicDifferentialEquationsAndRigidCohomology and cited here; nothing else shared.

Source independence: changed passages only; 3 passages compared with 2 sources (the §3.4 route sentence with Xu–Zhu §4.2.7; the §RD.3.54 contract bullet with Miyatani p. 30; the appended formal-slope sentence with Xu–Zhu, proof of Lemma 4.5.5), none shared beyond standard terms; largest share Xu–Zhu; the change adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 3–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals for the Kloosterman sheaves of Heinloth–Ngô–Yun (2013), with Zhu's (2016) identification of the Frenkel–Gross (2009) connection; the changed §3.4 is Xu–Zhu's quasi-minuscule comparison. From the README overview and Xu–Zhu §§4.2, 4.5.

## Not verifiable

- [Bal] (Baldassarri 1982): settled as uncertified; whether the contract's general case is a theorem was not checked.
- André, Proposition 3.2 (the source of §RD.6.99): not in this roadmap's manifest; C01 rests on §RD.6.99 as stated.
- [Wan93]: the journal's listing was not opened; C03 rests on the disagreement of the two READMEs.

## Source issues

- **Misprint** in XZ at the proof of Lemma 4.5.5, p. 53: the source indexes the adjoint decomposition as `S^{2ℓ_i}` with `ℓ_i + 1` the exponents; it should be `S^{2e_i}` over the exponents `e_i` (for `SL₃`: `3 + 5 = 8`, not `1 + 3`); affects nothing.

## For the human reviewers

- none
