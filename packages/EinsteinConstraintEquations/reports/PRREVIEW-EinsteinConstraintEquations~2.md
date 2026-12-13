# Review of EinsteinConstraintEquations (pull request #5649 at 9250dcb)

**Verdict:** accepted

**Summary.** Accepted: the three findings of the previous review are repaired and no finding remains. §9.2 and §10.2 now ask for smallness in Corvino–Schoen's weighted Hölder norm with the weight defined, §9.3's density is stated for the weights PositiveMass §2.1 supplies, and the Brill–Lindquist mass is stated through Tau Ceti's coordinate flux. There are four small corrections and no format notes, none blocking. For the human reviewers: the most-cited source could not be read, and several statements are the roadmap's own.

## C01 — The description still lists `conformallyFlatMassFlux` among the definitions of `Suggested.lean`

"It defines `expPlus`, `expMinus`, `flatDiv`, `flatConfKilling`, `flatVectorLaplacian`, `brillLindquist`, `conformallyFlatMassFlux` and `lichnerowicz`": this head removes `conformallyFlatMassFlux`, and `tendsto_massFlux_brillLindquist` is now stated with `TauCeti.normalizedCoordinateFlux`. Drop the name from the list (seven definitions), and say that the Brill–Lindquist mass is stated through Tau Ceti's flux.

## C02 — §9.2 says Corvino–Schoen add powers of `d` on the derivatives in `H^k_ρ`; they do not

The new parenthesis in §9.2 (line 977), "Corvino–Schoen and Chruściel–Delay add powers of `d` on the derivatives", misdescribes one of the two sources, so a reader comparing §10.1's estimate with Corvino–Schoen's looks for weights that are not there. Their `H^k_ρ` takes the `L²_ρ` pairing on the covariant derivatives of orders `0, …, k` with the one weight `ρ` (§2, p. 6 of arXiv:gr-qc/0301071v1; CS06 lines 231–233), and the basic estimates (9) and (10) are in those norms (CS06 lines 614, 622): that is the README's own norm. Would read "(Chruściel–Delay add powers of a second weight on the derivatives)", as before the change.

## C03 — For the smooth conclusion Corvino–Schoen assume the difference in `C_c^∞(Ω)`; §9.2 and §10.2 assume it supported in `Ω̄`

With the norm now Corvino–Schoen's, the reader checks the statement against their Theorem 2, which gives smooth `(g, π)` when the difference is in `C_c^∞(Ω)`, the data and `∂Ω` are smooth and the weight is exponential (§4, p. 13; CS06 lines 582–587); for a difference only in `C^{k,α}_{ρ^{−1}}` it gives `C^{k+2,α}` solutions. §9.2 (line 970) and §10.2 (line 1074) take a smooth difference supported in `Ω̄`, which is more than compact support in `Ω`, and conclude smoothness. Either write "with `S − Scal_g ∈ C_c^∞(Ω)`" (in §10.2, `f − Φ(g, k) ∈ C_c^∞(Ω)`), or keep `Ω̄` and give the locator in Chruściel–Delay that yields smoothness up to the boundary for such a difference (the README cites them "for smoothness" without one).

## C04 — No statement carries a locator finer than an article or a chapter

Unchanged from the previous review: the overview still says the sources "are cited by chapter or article" (line 43). The locators read for these two reviews, in the arXiv versions: Bartnik–Isenberg, §3.2 after (43) (§1.3) and §4.1, (59) (§5.4); Corvino–Schoen, §2 (the weighted spaces, §9.2), Theorem 2 in §4 (§10.2), Theorem 3 with Lemma 4.1 in §4.1 (§10.1); Maxwell, Theorem 1, Proposition 1, Corollary 1 (§7.1–§7.2); Holst–Nagy–Tsogtgerel, Theorem 1 in §3.1; Chruściel–Delay, Theorems 5.4 and 5.9 (§10.1, §10.2); Choquet-Bruhat–Isenberg–Pollack, (4)–(5), (12)–(13), (15) and Theorems 1–2 in §4.3 (§11.1–§11.3). Adding these at the statements is the change.

## Previous findings

- R01 — repaired: §9.2 "`ρ > 0` on `Ω` is smooth and equal to `e^{−1/d}` near `∂Ω`" and "`‖·‖_ρ` is the norm of Corvino and Schoen's weighted Hölder space `C^{0,α}_{ρ^{−1}}`"; §10.2 uses `C^{0,α}_{ρ^{−1}} × C^{1,α}_{ρ^{−1}}`. Two slips beside it: C02, C03.
- R02 — repaired: "AE of order `ϑ > (n − 2)/2` (PositiveMass §0.1) … for every `δ` with `−min(ϑ, n − 2) < δ < (2 − n)/2` it is the limit in `W^{2,p}_δ`"; the route and *Needs:* follow.
- R03 — repaired: `tendsto_massFlux_brillLindquist` is stated with `TauCeti.normalizedCoordinateFlux`; `conformallyFlatMassFlux` is gone; the module is imported and the three declarations are in the contracts and in §8.2–§8.3.
- C01 — repaired: the sentence about the supplier's pull request is deleted; the description cites EllipticProblemsOnNonsmoothDomains by name and section.
- C02 — repaired: §7.2 "Maxwell (2009), with the global supersolution of Holst, Nagy and Tsogtgerel (2009), proves existence in dimension 3"; the Scope bullet follows.
- C03 — repaired: Choquet-Bruhat–Isenberg–York 2000 is cited in §5.5 and no longer in §6.2.
- C04 — not repaired: "They are cited by chapter or article" (line 43); written again as C04.
- C05 — repaired: the file imports six Tau Ceti modules, as the description says.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| `tendsto_massFlux_brillLindquist` (§8.3) | `N = 0`; `N = 1`, centre `0`; general `N`; `n = 3` | `φ = 1`: flux `0` = empty sum; `N = 1`: library theorem with `c = m/2`, limit `2c = m`; general: `−½r^{n−1}·q·c(2−n)r^{1−n} = 2c = Σmᵢ`; `finrank − 2 = n − 2 = 1` | agrees | none |
| §8.3 flux density | `g = w e` in `coordinateFluxIntegrand` | `Σ_j(∂_j w − n∂_j w)x_j/r = (1 − n)∂_r w`; normalization `(1−n)/(2(n−1)|S|)∮ = −½r^{n−1}⨍` | agrees with the library | none |
| §8.2 mass at infinity | `c = m/2` in the library theorem | `2c = m`; `(1 + (m/2)|y|^{2−n})^{4/(n−2)}` is `φ_m^q` | agrees | none |
| §9.2 norm and route | Corvino–Schoen §2 and Theorem 2 with `k = 0` | source: `‖fρ^{−1/2}‖_{k,α}`, `k ≥ 0`, difference in `C^{k,α}_{ρ^{−1}}`; remainder `h∗∇²h + ∇h∗∇h` bounded by `‖h‖²_{C^{2,α}}` | agrees | C02, C03 |
| §10.2 norm | Theorem 2, `k = 0` | source: `C^{k,α}_{ρ^{−1}} × X^{k+1,α}_{ρ^{−1}}`; README: `C^{0,α}_{ρ^{−1}} × C^{1,α}_{ρ^{−1}}` | agrees | C03 |
| §9.3 density | `δ = −q`; `ϑ ≥ n − 2`; `ϑ` just above `(n−2)/2`; tail | `(n−2)/2 < q < min(ϑ, n−2)` is PositiveMass §2.1's range with `t = ϑ`; interval nonempty; `‖O₂(r^{2−n})‖_{W^{2,p}_δ({r≥R})} ~ R^{2−n−δ} → 0`; shift `|c|r^{1−n} ≤ (|c|/R)r^{2−n}` | agrees | none |

The rows for the untouched statements stand as in the previous review, of `b2bd6d2`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.5 | PositiveMass §1.4 | yes | yes | unchanged use |
| 6.2 | PseudodifferentialOperators §6.2 | yes | yes | unchanged use |
| 7.2 | Yamabe §1.3, §1.4 | yes | yes | unchanged use |
| 7.2 | RiemannianGeometry R5c | yes | yes | unchanged use |
| 8.2 | PositiveMass §0.2, §0.4 | yes | yes | mass shift `m(g) + 2c` |
| 8.3 | PositiveMass §0.2, §0.4 | yes | yes | flux and conformal leading coefficient |
| 9.2 | PseudodifferentialOperators §6.2 | yes | yes | unchanged use |
| 9.3 | PositiveMass §0.1 | yes | yes | order of an AE end |
| 9.3 | PositiveMass §2.1 | yes | yes | `W^{2,p}_{−q}`, `(n−2)/2 < q < min(t, n−2)`, `p > n`, `Scal ≥ 0` integrable, masses converge |
| 9.3 | PositiveMass §0.4, §1.4, §8.1, §8.2 | yes | yes | unchanged use |

- Source locators checked against the text: 5, in Corvino–Schoen (CS06 lines 231–239, 570–594, 612–622): the weighted spaces, Theorem 2 and its smooth case, Theorem 3, Lemma 4.1.
- Library declarations opened at the pin, in `TauCeti/Geometry/Manifold/Riemannian/AsymptoticallyEuclidean/Flux.lean`: `TauCeti.coordinateFluxIntegrand`, `TauCeti.normalizedCoordinateFlux`, `TauCeti.coordinateFluxIntegrand_conformal`, `TauCeti.tendsto_normalizedCoordinateFlux_conformal_one_add_mul_rpow`; each says what §8.2, §8.3 and the contracts say of it.
- Cross-roadmap citations resolved: the 10 rows above, on main (ded20da); the overlap report lists no dropped id, no second copy and no other pull request changing this folder.
- Automatic checks: all passed at this head. Dependency check output: `depcheck: 35 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Elaboration: `lake env lean TauCetiRoadmap/EinsteinConstraintEquations/Suggested.lean`, 11 `sorry` warnings, nothing else; no `set_option`, no sorried data. The changed theorem carries its binders `n`, `hn`, `N`, `m`, `c` in its own signature (it stands outside the `Euclidean` section).
- One-tactic probe on a probe copy of `tendsto_massFlux_brillLindquist`: `simp`, `rfl`, `exact` and `simpa [brillLindquist] using` the library theorem all fail; it is not padding (the library theorem is the case `N = 1`, centre `0`).

Overlap check: read PositiveMass, Yamabe, LorentzianGeometry; nothing shared, as in the previous review (the change moves the Brill–Lindquist mass onto Tau Ceti's flux, PositiveMass §0.2's object, and adds no object).

Source independence: changed passages only; 3 passages compared with 1 source (Corvino–Schoen: §9.2's norm paragraph and route, §10.2's first bullet), none shared; largest share Choquet-Bruhat 2009, 5 of 30 locators, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again; the contents of Choquet-Bruhat 2009, Chapter VII, could not be read.

Research link: Layers 9–10 are the gluing theorems of Corvino (2000) and Corvino–Schoen (2006); Layer 7 the far-from-CMC theory of Holst–Nagy–Tsogtgerel (2009) and Maxwell (2009); Layer 4 Isenberg's classification (1995); Layer 11 Choquet-Bruhat–Isenberg–Pollack (2007). Rests on the README's sources and the texts of these read in the previous review.

## Not verifiable

- Chruściel–Delay 2003 (the smoothness claim of §9.2 and §10.2 for a difference supported in `Ω̄`): not read again in this round; C03 asks for its locator.
- Choquet-Bruhat 2009, Chapter VII; Lichnerowicz 1944; Isenberg 1995; Isenberg–Moncrief 1996; Brill–Lindquist 1963; Bartnik 1986; Corvino 2000; Christodoulou–Ó Murchadha 1981: as in the previous review, no legal copy read.

## Source issues

- none

## For the human reviewers

- **Not tested.** Choquet-Bruhat 2009, Chapter VII, has the largest share of the locators (5 of 30); neither its text nor its contents could be read, so wording and arrangement were not compared with it.
- **Scope.** The description says "The text has not been checked against the sources", and lists as the roadmap's own, with no refereed statement behind them, §5.2, §5.3's route, §5.6, §6.3, §7.2's constants, §8.3's inner masses and §§11.2–11.3.
