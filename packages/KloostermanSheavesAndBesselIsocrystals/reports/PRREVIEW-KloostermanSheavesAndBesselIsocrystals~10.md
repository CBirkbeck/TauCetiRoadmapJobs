# Review of KloostermanSheavesAndBesselIsocrystals (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 29 changed lines since `e63e000`. Accepted, with no finding. The dense-open convergence gap in §3.4 is replaced by PadicDifferentialEquationsAndRigidCohomology §RD.3.54, which this pull request adds. That section's hypotheses cover the use, and the Xu–Zhu and Miyatani locators of the passage check out against the texts. The one point of substance is a small correction to the sentence added to the formal-slope contract. A unit rescaling of the coordinate puts the connection of §§6.3–6.4 over `ℚ(π)`, where §RD.6.99 already applies, so that gap can close as well. There are three small corrections (two in untouched text) and two format notes. Nothing is left for a human to decide.

## C01 — The sentence added to the formal-slope contract says §§6.3–6.4 need the comparison over an arbitrary `p`-adic field, but their connection is a unit rescaling of one over `ℚ(π)`, where §RD.6.99 already applies

The sentence (lines 2550–2553) ends "this contract is for the rest: the same comparison for coefficients in an arbitrary `p`-adic field, which the connection of §§6.3–6.4 has". A reader concludes that §§6.3–6.4 still depend on a case the supplier deliberately leaves unasserted. §RD.6.99's Hypotheses say nothing is claimed for coefficients transcendental over `ℚ`, because of a Liouville obstruction. In fact the use in §§6.3–6.4 is covered now:

- **The connection.** By §4.1 the underlying connection is `d + (N + x(−π)^h E) dx/x`, with `E` matched to `φ` by §2.2. For almost-simple `H`, the only degree-`h` `T`-invariant monomial on `V^*` is `u = ∏ φ_i^{a_i}` (with `a_0 = 1` and `Σ a_i = h`). On the other side, `P̌_h(N + x c e_{−θ})` is linear in `c`.
- **The rescaling.** It follows that `E = u·E_0`, where `E_0` is the parameter matched to the all-ones functional, a rational multiple of a Chevalley lowest-root vector. Genericity over `R` (§0.2) makes `u` a unit. Putting `y = ux` turns the connection into `d + (N + y(−π)^h E_0) dy/y`, whose coefficients lie in `ℚ(π)`; this is Xu–Zhu (4.3.2.1), p. 47. For `SL₂` and `φ = (a, b)`: `[[0,1],[π²ab·x,0]]` becomes `[[0,1],[π²y,0]]`.
- **Invariance.** Because `|u| = 1`, the map `x ↦ ux` sends each annulus near `∞` isometrically to itself, so the breaks at `∞` do not change. Formal slopes do not change under a change of parameter either (§RD.6.99, Hypotheses).

So §RD.6.99 with `F = ℚ(π)` gives the bound `1/h` used in §6.3 and the bound `1/(2n+1)` used in §6.4. The repair is to cite §RD.6.99 in §6.3 (lines 1285, 1293), §6.4 (lines 1316, 1323) and the Layer 6 Dependencies (line 1427), after one sentence on the rescaling `y = ux`. The contract at lines 2547–2553 and the mention of Baldassarri's comparison among the supplier gaps of the scope bullet (line 2322) can then go. The description's paragraph on this contract under "Contracts that stay declared" gives the same reason and would move to the closed list. If the author keeps the contract, the appended sentence should say that §§6.3–6.4 reduce to §RD.6.99 by this rescaling.

## C02 — Untouched text: nine further supplier gaps are inherited from `main`

The README still declares these gaps:
- `gap:relative-level-geometry` and `gap:equal-characteristic-central-sheaves` (GlobalShtukasAndFunctionFieldLanglands Layers 0–1);
- `gap:arithmetic-d-module-operations`, `gap:log-newton-semicontinuity`, `gap:companion-monodromy`, `gap:toric-exponential-sum-hodge-bound` and `gap:toric-exponential-sum-ordinarity` (PadicDifferentialEquationsAndRigidCohomology Layers RD.3, RD.5 and RD.6);
- `gap:principal-sl2-subgroups` (ReductiveGroups Layer 7);
- `gap:critical-center-rational-forms` (AffineLieAlgebras A7–A8).

Each closes the way `gap:dense-convergence-detection` does here. State it as a new section at the end of the layer its contract names, and cite that section. A statement special to this roadmap is instead stated in this roadmap. This does not block.

## C03 — Untouched text: the first page of [Wan93] disagrees with the same entry in KloostermanMomentsAndPotentialAutomorphy

In References (line 2678) the article is given as Ann. of Math. 137 (1993), 247–293. KloostermanMomentsAndPotentialAutomorphy (its line 3050) gives 249–293 for the same article. One of the two is wrong, and 249 is the usual first page. The previous review raised this and the head leaves it. I did not open the journal's issue listing.

## N01 — The new contract bullet for §RD.3.54 (line 2534) stands among the gap contracts, away from the RD.3 bullet (lines 2499–2502) that lists the other RD.3 sections this roadmap uses

Appending §RD.3.54 to that bullet, or moving the new bullet beside it, would let a reader find it there.

## N02 — Untouched text: in the §1.22 contract bullet (line 2450), `N` names a level, while the Conventions (line 61) reserve `N` for the principal nilpotent of the dual pinning

Writing "of some level" would avoid the clash. The previous review raised this and the head leaves it.

## Questions for the author

- Does [Bal] prove the comparison, as the contract states it, for coefficients transcendental over `ℚ`? §RD.6.99 records that André's proof uses algebraicity to exclude a Liouville obstruction. [Bal] is settled as uncertified, so I could not read it and could not tell whether the contract as written is a theorem. After C01 the question no longer affects this roadmap.

## Verified sound

| Statement | Instances tried | Values on the README side | Values on the source or supplier side | Result; change |
| --- | --- | --- | --- | --- |
| §3.4, convergence on the tube via §RD.3.54 | `X = 𝔾_m`, `𝔛 = Spf R⟨x, x⁻¹⟩`, `U = X` minus finitely many points | Locally free module on the tube; convergent over `U`; no Frobenius used | §RD.3.54: `𝔛` smooth over `Spf O_K`, `U` dense, `char K = 0`, any dimension, no Frobenius | Hypotheses met; none |
| §RD.3.54 Check, recomputed | Dwork `d − π dx`, `p = 3`, `k = 3`; `d − dx` | `|π³/3!| = 3^{−3/2}·3 = 3^{−1/2}` | `p^{−s_p(k)/(p−1)}` with `s_3(3) = 1`: `3^{−1/2}`; for `d − dx`, `|1/k!|λ^k` unbounded when `λ > 3^{−1/2}` | Agree; none |
| Contract bullet §RD.3.54 (lines 2534–2538) | Curve case against the section | Smooth curve with smooth formal lift; dense open; no Frobenius | Section: any dimension, same hypotheses | The bullet is a special case of the section; none |
| §3.4 locators | Xu–Zhu §4.2.7; Miyatani, proof of Theorem 4.1.3 | Xu–Zhu §4.2.7, (4.2.7.1)–(4.2.7.2), p. 45; Miyatani p. 30 | Xu–Zhu p. 45: convergence checked on a dense open (Ogus 2.16); Miyatani: same criterion in that proof | Agree; none |
| §6.3 for `H = SL₂` | `φ = (a, b)` units, `h = 2`, `r = 1` | `A = [[0,1],[π²ab·x,0]]`; adjoint `Irr ≤ 3·(1/2) = 3/2`, so `≤ 1` | `y = abx`: `[[0,1],[π²y,0]]` over `ℚ(π)`; §RD.6.99 gives breaks `≤ 1/2` | Bound holds via §RD.6.99; C01 |
| §6.3 for `G₂` | `θ = 3α₁ + 2α₂`, `h = 6`, `r = 2` | `Irr ≤ 14/6 < 3`, so `≤ 2 = r` | `u = φ₀φ₁³φ₂²`, of degree `6 = h`; unit for generic `φ` over `R` | Rescaling applies; C01 |
| §6.4 for `SL₃` (`n = 1`) | Standard representation | Three breaks `≤ 1/3`, integer sum, nonzero, so Swan `= 1`; an `SO₃` descent along `x ↦ x²` would make it even | Xu–Zhu Theorem 4.5.2(b), p. 53: Swan conductor 1 by Lemma 4.5.3 and Baldassarri | Agree; C01 |
| The unit hypothesis in C01 | `d + πu dx` with `|u| = 1`; `d + pπ dx` | Break 1 in the first case, the same as `d + π dy` | `exp(pπx)` converges past the unit circle: break 0, formal slope 1 | Rescaling needs `|u| = 1`, which genericity over `R` gives |
| §6.6, which uses the §6.3 bound | `SL₂` adjoint | `Irr_∞ = 1`, `dim Ad^{I₀} = 1`, `dim Ad^{I_∞} = 0`, `h¹ = 0` | Xu–Zhu Corollary 4.5.7, pp. 53–54, via (4.5.5.1); Frenkel–Gross (14.1), p. 29 prints `I₀` twice | Agree; none |
| §6.4 locators (seeded sample) | Xu–Zhu Theorem 4.5.2(i),(iii); (4.1.10.5) | pp. 51–53 | Theorem on p. 51, proof to p. 53; (4.1.10.5) is `Kl^rig(ψφ) ≅ (−1)^+ Kl^rig_{V^∨}` | Agree; none |
| §6.6 locators (seeded sample) | Xu–Zhu Corollary 4.5.7, Remark 4.5.8(ii); HNY Corollary 2.15 | pp. 53–54; HNY p. 262 | Remark 4.5.8(ii): the only nonzero break is `1/h` when `p ∤ #W`; HNY on p. 262 | Agree; none |
| §6.3 locator | Xu–Zhu Lemma 4.5.5, (4.5.5.1) | pp. 52–53 | Lemma on p. 52, proof to p. 53; `Irr ≤ (h+1)r/h < r + 1` | Agree; none |
| Layer 3 Dependencies and scope bullet | Gap tokens and headings at this head | Cite §RD.3.54; `gap:dense-convergence-detection` is gone from the gap list | §RD.3.54 heading present; the token occurs 0 times in the README | Agree; none |
| [Wan93] page range (C03) | The same entry in two READMEs | 247–293 | KloostermanMomentsAndPotentialAutomorphy: 249–293 | They differ; C03 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §3.4 | PadicDifferentialEquationsAndRigidCohomology §RD.3.54 | yes, added by this pull request at the end of Layer RD.3 | yes: convergence on the tube from convergence over a dense open, no Frobenius | stated in any dimension, used for a curve |
| §3.4 | PadicDifferentialEquationsAndRigidCohomology §RD.3.37 | yes | yes: restriction from overconvergent to convergent | unchanged citation |
| §3.4 | PadicDifferentialEquationsAndRigidCohomology §RD.4.59 | yes | yes: specialization and forget-supports square | unchanged citation |
| §3.4 | PadicDifferentialEquationsAndRigidCohomology §RD.5.102(a) | yes | yes: full faithfulness for underlying overconvergent isocrystals | unchanged citation |
| Layer 3 Dependencies | PadicDifferentialEquationsAndRigidCohomology §§RD.3.8, RD.3.37, RD.3.54, RD.4.58, RD.4.59, RD.5.102(a) | yes, all six headings | yes | — |
| Exact supplier contracts | PadicDifferentialEquationsAndRigidCohomology §RD.3.54 | yes | yes: the bullet is the curve case of the section | — |
| Exact supplier contracts (formal-slope contract) | PadicDifferentialEquationsAndRigidCohomology §RD.6.99 | yes, added by this pull request at the end of Layer RD.6 | it states the algebraic-coefficient case, as the sentence says; that case suffices for §§6.3–6.4 | C01 |

- Downstream use: §6.3 (`Irr_∞(Ad Be_H†) ≤ r`), 4 clauses: the algebraic connection → §§2.1–2.2 and 4.1; the formal slope `1/h` → Frenkel–Gross §5 via §2.3; breaks bounded by the formal slope → contract, or §RD.6.99 after the rescaling of C01; irregularity as the sum of breaks → §§RD.1.17–RD.1.19.
- Previous review: no finding. Its C01 concerned another pull request's description and does not apply. Its C02 ([Wan93]) and N01 (the letter `N`) are unrepaired in untouched text and appear as C03 and N02.
- Source locators checked against the texts: 11 (Xu–Zhu §4.2.7, Theorem 4.5.2, Lemma 4.5.5, Corollary 4.5.7, Remark 4.5.8, (4.1.10.5), (4.3.2.1), (4.3.4.1); Miyatani, proof of Theorem 4.1.3; HNY Corollary 2.15; Frenkel–Gross (14.1)).
- Cross-roadmap citations resolved at this head: PadicDifferentialEquationsAndRigidCohomology §§RD.3.8, RD.3.17, RD.3.33, RD.3.37, RD.3.54, RD.4.58, RD.4.59, RD.5.102, RD.5.112, RD.6.52a, RD.6.97, RD.6.99, and its consumer line naming this roadmap's §3.4 and §§6.3–6.4 (no citation back, so no cycle). No library declaration is involved (no Lean change).
- Merge base against head: no layer, item, heading or Lean declaration is removed, retitled or added. `main` has not changed this folder or the supplier's since the merge base. Open pull requests #4628 and #4629 change three other lines of this README (839–840, 1226, 1362), none of the changed ones.
- Dependency check: `depcheck: 30 roadmaps, 157 edges, 0 problem(s)`, with no UPWARD or CYCLE line.
- Automatic checks: all passed. `lake env lean` on `Suggested.lean` (unchanged) gives four `sorry` warnings (lines 68, 135, 147, 160) and nothing else.
- Seeded sample: 3.4 lies in changed text, and 6.4 and 6.6 in affected text; all three were checked (rows above). The other twelve targets lie in untouched, unaffected text.

Overlap check: read KloostermanMomentsAndPotentialAutomorphy, GlobalShtukasAndFunctionFieldLanglandsPartII, PadicDifferentialEquationsAndRigidCohomology (and its Part II). The two objects the change touches are both owned by PadicDifferentialEquationsAndRigidCohomology and cited here: dense-open detection of convergence (§RD.3.54) and André's bound of breaks by formal slopes (§RD.6.99). Neither appears in the other three; nothing else is shared.

Source independence: changed passages only; 3 passages compared with 2 sources (the §3.4 route sentence with Xu–Zhu §4.2.7, p. 45; the §RD.3.54 contract bullet with Miyatani p. 30; the appended formal-slope sentence with Xu–Zhu, proof of Lemma 4.5.5), with no run beyond standard terms ("dense open", "formal slope"). Largest share Xu–Zhu (101 citations by name; next Frenkel–Gross with 26). The change adds, removes and reorders no layer, so the contents were not compared.

Research link: Layers 3–7 and 11 state the main theorems of Xu–Zhu (2022) on Bessel F-isocrystals for the Kloosterman sheaves of Heinloth–Ngô–Yun (2013), with Zhu's (2016) identification of the Frenkel–Gross (2009) connection; the changed §3.4 is Xu–Zhu's quasi-minuscule comparison (§4.2.7). From the README overview and Xu–Zhu §§4.2, 4.5.

## Not verifiable

- [Bal] (Baldassarri 1982): settled as uncertified, so whether the contract's general case is a theorem was not checked (the question for the author).
- André, Proposition 3.2 (the source of §RD.6.99): not in this roadmap's manifest. The reduction in C01 rests on §RD.6.99 as stated, not on the source.
- [Wan93]: the journal's issue listing was not opened; C03 rests on the disagreement between the two READMEs.

## Source issues

- **Misprint** in FG at (14.1), p. 29 of arXiv v3: the source subtracts `dim V^{I₀}` twice; it should subtract `dim V^{I₀}` and `dim V^{I_∞}`, as the boundary sequence just before it gives; affects nothing.
- **Misprint** in XZ at the proof of Lemma 4.5.5, p. 53: the source indexes the adjoint decomposition as `S^{2ℓ_i}` with `ℓ_i + 1` the exponents; it should be `S^{2e_i}` over the exponents `e_i` (for `SL₃`: `3 + 5 = 8`, not `1 + 3`); affects nothing.

## For the human reviewers

- none
