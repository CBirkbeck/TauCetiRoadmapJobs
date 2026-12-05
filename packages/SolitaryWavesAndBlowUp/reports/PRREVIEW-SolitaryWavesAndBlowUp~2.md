# Review of SolitaryWavesAndBlowUp (pull request #3804 at 9b90a91)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 898 changed lines since `e6b04c9`. Accepted: no finding. Every identity, exponent, sign and worked example of the new Layers 9 and 10 was recomputed and agrees with the statements; the eleven new `sorry` theorems of `Suggested.lean` say what the README says and none closes in one tactic; every new supplier citation resolves on `main` and at the pins; Layers 1–8 keep their ids, subjects and items. There are two small corrections and one format note, none blocking. The humans who approve should know that none of the nine sources of the new layers could be read legally from here, so their locators, and the two source slips the README reports, were not checked against the texts.

## C01 — The description says both source slips are recorded as Checks and lists seven new definitions; the head has one slip in a citation paragraph and eight definitions

The description says "Two source slips are recorded as Checks: Shatah 1983, p. 325 … and Ohta–Todorova, p. 1916". At this head only the second is a Check (the second Check of §9.4). The first is a sentence of the citation paragraph of §9.3 (README line 1860), so a reader who looks for it among the Checks of §9.3 does not find it. The description also lists the new definitions of `Suggested.lean` as `IsKleinGordonSolution`, `charge`, `energyDistSq`, `IsRealRadial`, `genus`, `sphereMinimax` and `linearizedPairing`; the file adds an eighth, `waveStrichartzExponent` (line 348).

Text that would be right: "Two source slips are recorded: Shatah 1983, p. 325, in the citation paragraph of §9.3, and Ohta–Todorova, p. 1916, as a Check of §9.4", and `waveStrichartzExponent` added to the list.

## C02 — The multiplicity clause of §10.2 asserts that the critical set is compact; the Lean theorem asserts only its genus

The third item of §10.2 (README line 2069) says that, when `c_{i+1} = … = c_{i+p} = c₀`, the set of critical points on the sphere at the level `c₀` "is compact and has genus at least `p`". The last conjunct of `critical_sphereMinimax_of_even` (`Suggested.lean`, lines 495–496) states `(p : ℕ∞) ≤ genus {…}` and nothing about compactness, so the formal statement is weaker than the prose one by a clause. Compactness is true (a sequence of critical points at a level `c₀ > 0` has a weakly convergent subsequence, and the multipliers `ν_n` stay away from `0` because `T(u) ≠ 0`), and the route uses it for the deformation.

Either add `IsCompact {u ∈ Metric.sphere (0 : X) r | f u = c₀ ∧ ∃ ν : ℝ, gradient f u = ν • u}` to that conjunct, or say in the docstring that compactness is left to the README.

## N01 — The Conventions give `IsKleinGordonSolution` as if it were the supplier's name

In the Conventions (README line 92), "in the sense of that roadmap (§1.1, `IsKleinGordonSolution`)" reads as a name of SemilinearWaveEquations, whose declaration is `IsNLWSolution`; `IsKleinGordonSolution` is this roadmap's restatement, as the supplier contract says. Would "(its §1.1; restated here as `IsKleinGordonSolution`)" do?

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §9.1 conservation of charge (Lean) | derivative of `∫ūv`; `u ∈ C(H¹)`, `v ∈ C¹(H⁻¹)` | `‖v‖₂² − D − M + N`, real; difference quotient splits into an `H¹`–`H⁻¹` and an `L²`–`L²` pairing | charge constant, every `d ≥ 1` | none |
| §9.1 Lyapunov identity | expand `‖g − iωf‖₂²` | `‖g‖₂² − 2ω𝓠 + ω²M`; `S_c + ½‖g − iωf‖₂² = ½‖g‖₂² + S₁ − ω𝓠` | agree | none |
| §9.1 standing waves (Lean iff) | weak form with `e^{iωt}`; `ω = 0`; `c ≤ 0`; `d = 1`, `α = 2` | `∂ₜv = −ω²e^{iωt}φ`; `tX = 0` at `ω = 0`; no bound state for `c ≤ 0` (§2.2); charge `4ω(1 − ω²)^{1/2}` | iff holds; sign `Im∫f̄g` gives `+ωM` | none |
| §9.2 the function `𝔞` | general; `d = 1`, `α = 2`; `dα ≥ 4` | `𝔞 = (α/k)M(Q)c^q`, `𝔞′ = −ωM(Q_c)`, `𝔞″ = M(Q)c^{q−2}((2q−1)ω² − 1)`; `(4/3)c^{3/2}`, `ω_c² = 1/2`; `(2q−1)ω² < 1` | agree | none |
| §9.2 second variation, `ℓ`, `h` | `(iQ_c, −ωQ_c)`; `h = ∂_ωΦ_ω` | `η = 0`; `ℓ = ∫Q Im g + ω∫aQ = 2ω∫aQ + ∫Q Im η`; `B(h,h) = M − 2ω² dM/dc = −𝔞″` | agree | none |
| §9.2 coercivity | splitting of the conditions; lemma of §5.5 with `e = (χ, 0)` | translation conditions involve `(a, Im η)` only, phase condition `(b, Re η)` only; on `(Q_c, 0)` it is `‖Q‖²_{H¹} + ω²M > 0` | hypotheses of §5.5 met | none |
| §9.2 Checks (Shatah, Shatah–Strauss exponents) | `p = α + 1`, `n = d` | `(4 − (n−2)(p−1))/(2(p−1)) = q`; `2q·α/k = 1`; `4/(p−1) − n + 2 = 2q`; `(2q − 1)^{−1} = ω_c²` | agree | none |
| §9.3 stability (headline, Lean) | Lean hypothesis `α < (4−(d−1)α)ω²`, `|ω| < 1`; `d = 3`, `α = 1`; `ω = 0`; phase Check | forces `dα < 4` and `|ω| > ω_c`; `ω_c² = 1/2`; `𝔞″(0) = −M(Q)`; distance² `≥ ‖Q_{c′}‖₂²` | Lean equals README; `ℓ(h) = −𝔞″ ≠ 0` | none |
| §9.4 virial functionals | unlocalized weights `Ψ = r`, `Θ = d` | `−(d/dt)I¹ = 2D − (dα/(α+2))N = 2K`; `(κ+2)·2/(α+2) = κ + dα/(α+2)` | `𝒦` as stated | none |
| §9.4 (1.18), second form of `𝒦` | coefficients | `‖v‖²: −κ`; `𝓠: 0`; `M: κ`; `D: κ+2`; `N: −2(κ+2)/(α+2)` | agree | none |
| §9.4 ground states (headline, Lean) | `dα > 4`, `dα = 4`, `dα < 4` with `|ω| ≤ ω_c`; Lean `(4−(d−1)α)ω² ≤ α` | `S_c − (2/(dα))K = (½ − 2/(dα))D + (c/2)M`; at `dα = 4`, `S_c = cM/2 ≥ cM(Q)/2`; `K⁰ = 0 ⇒ S_c = cM/(κ+2)`; `2δ` identity both sides `2(1−(κ+1)ω²)M(Q_c)` | regions invariant; Lean covers exactly `𝔞″ ≤ 0` | none |
| §9.4 step 3, variational bound | exponents; equality at `Q_c` | `k/4 − 1 + dα/4 = α/2 > 0`; equality needs `D/M = cdα/k`, which is §2.2 | agree | none |
| §9.4 radial bound states at `±ω_c` (Lean) | `κω_c² = c`; `λ > 1` | `(κ+2)S_c(λφ) − κω²λ²M = (kN/(α(α+2)))(λ² − λ^{α+2}) < 0` | agree; Lean `dα < 4` and equality force `|ω| < 1` | none |
| §10.1 genus (Lean definition) | `∅`; `0 ∈ A`; `{±e}`; circle; `n = 0` | `0`; `∞`; `1`; `2`; empty sphere, genus `0 = finrank` | agree; `ContinuousOn` on `X → ℝⁿ` is the README's notion | none |
| §10.1 properties | balls `U_x`; neighbourhood of `∅` | `2‖x‖ ≤ ‖y−x‖ + ‖y+x‖ < 2‖x‖` impossible; with `dist(x, ∅) = ∞` the claim holds | agree | none |
| §10.1 spheres (Lean, two theorems) | `borsuk_ulam` of TopologicalCombinatorics opened | odd `h` into `ℝ^m`, `m < n`: `h(−x) = h(x)` gives `h(x) = 0`; infinite dimension by restriction | agree | none |
| §10.2 minimax theorem (Lean) | `ℓ²`, `f = Σa_iu_i²`; `ν ≠ 0`; `p = 0` | `c_j = a_j` from both sides; `|ν_n| r → ‖T(u)‖ ≠ 0`; trivial | agree; `f` bounded on the sphere, so `sSup` is not junk | C02 |
| §10.2 first Check | bounded `u_n`, `w_n`, `‖u_n − w_n‖ → 0` | both have the same weak limit along a subsequence, so `T(u_n) − T(w_n) → 0` | true | none |
| §10.3 radial bound states (headline, Lean) | scaling `φ_j = ν_j^{−1/α}u_j`; `d = 1` | `ν_j = (α+2)c_j`; `S_ω(φ_j) = (α/(2(α+2)))ν_j^{−2/α} → ∞`; `(1/4)(16/3) = 4/3` | agree | none |
| §10.4 the count | `V` of dimension `n(L₋) + 1`; ground state | `⟨L₊f, f⟩ ≤ −α∫|φ|^α f² < 0`; `0 + 1 = 1` | agree | none |
| §10.4 lemma | `−a² + b²`, `h = (1, 0)` | `B(f′, f′) = B(f, f) − B(h, f)²/B(h, h)`; with `B(h,h) = −1` form positive on `ker` | agree, hypothesis needed | none |
| §10.4 Schrödinger (headline, Lean) | linearization; `d = 1` | `∂ₜa = L₋b`, `∂ₜb = −L₊a`; `⟨L₊h, h⟩ = −½ dM/ds > 0` iff `dα > 4` | Lean signs match; `4 < dα` forces `α > 0` | none |
| §10.4 Klein–Gordon (headline, Lean) | linearization; `ω = 0`; reduction `b = −2ωλ(L₋ + λ²)^{−1}a` | `∂ₜ²a − 2ω∂ₜb + L₊a`, `∂ₜ²b + 2ω∂ₜa + L₋b`; `λ² = −μ`; pencil tends to `L₊ + 4ω²P_φ` as `λ → 0` | agree; `B(h,h) = −(M(φ)/M(Q_c))𝔞″` | none |
| `IsKleinGordonSolution` | SemilinearWaveEquations `IsNLWSolution (-1) 1 (α + 1)` opened on `main` | clause by clause identical after `1 ^ 2 = 1`, `α + 1 − 1 = α`; nonlinearity `+|u|^α u` | agree | N01 |
| Record of Layers 1–8 | README at the merge base against the head | 8 layers, 8 kept with id and title; changes are Dependencies lines and one sentence of the Layer 4 introduction | nothing removed | none |
| Sampled §9.2, §9.3, §10.4 (locators) | Shatah 1983, Shatah–Strauss, Grillakis–Shatah–Strauss, Ohta–Todorova, Grillakis | texts not readable (see below); the mathematics of the three sections is in the rows above | locators unchecked | none |

- Source locators checked against the text: 0 of the new layers' locators (nine sources, none readable); the sampled sections of Layers 1–8 are untouched and unaffected by the change.
- Library declarations opened at the pin (Mathlib `1b1ccf4`): `ContinuousMap.exists_restrict_eq`, `gradient`, `exists_hilbertBasis`, the topological group instance on `unitary R` and `isClosed_unitary`, `MeasureTheory.Measure.haarMeasure`, `LinearIsometryEquiv.measurePreserving`, `Function.IsRadial`, the two ODE uniqueness theorems: every cited file and line is right. Neither library has the genus or the Borsuk–Ulam theorem.
- Cross-roadmap citations resolved on `main`: SemilinearWaveEquations Conventions, §1.1, §2.1, §3.1; PDE §1.2, §1.4, §7.2, §8.3; DispersiveHarmonicAnalysis §1.2, §4.1, §4.3; TopologicalCombinatorics §4.1 (`borsuk_ulam`); SchrodingerOperatorsAndSpectralTypes §1.6, §4.4; VariationalMethods §1.1. All say what the README takes from them, and SemilinearWaveEquations §2.1 itself needs PDE §7.2, §8.3 and DispersiveHarmonicAnalysis for `d ≥ 7`.
- Dependency check: `depcheck: 50 roadmaps, 242 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder is changed.
- Elaboration: `Suggested.lean` elaborates with 27 `sorry` warnings and nothing else. The elaborated types of the 19 new declarations were compared with the README; the only dropped binder is `[FiniteDimensional ℝ E]` on `waveStrichartzExponent`, which uses `finrank` alone.
- One-tactic probe on a copy of the file: 11 of the 11 new theorems survive `rfl`, `simp_all`, `infer_instance`, `trivial` and `simp` with the new definitions unfolded. No padding; both new headlines (Klein–Gordon standing waves, excited states) are stated.
- Previous review (of another pull request for this folder): it had no findings, so there is nothing to repair; its one question, on §7.4, concerns untouched text. The automatic checks all passed on this head; nothing was set aside. The downstream-use check belongs to a full review and was not repeated.
- Overlap check: read SemilinearWaveEquations (on main and at its open revision), NonlinearSchrodingerEquations, CriticalDispersiveScattering, FourierRestrictionSpacesAndKdV, DispersiveHarmonicAnalysis, PDE; nothing shared. SemilinearWaveEquations owns the notion of solution, the Cauchy theory and the energy of the Klein–Gordon equation and states nothing on the charge or on standing waves; no roadmap, open or on main, states the genus, a minimax theorem on spheres, or the stability of Klein–Gordon standing waves.

Source independence: changed passages only; 0 passages compared with source texts, because none of the 9 sources of Layers 9–10 could be read; largest share of the added locators Ohta–Todorova, about 17 of 61; the arrangement was compared through the README's own locators only: all of Ohta–Todorova's Section 2 falls in the one route of §9.4, and §10.1–§10.2 follow Rabinowitz's Sections 3 and 4–5 in an order the dependency of §10.2 on §10.1 forces: independent on that evidence.

Research link: Layers 9–10 state Shatah 1983 (stability), Ohta–Todorova 2007 (strong instability), Rabinowitz 1973 and Berestycki–Lions 1983 (infinitely many bound states) and Grillakis 1988 (linear instability); the README's consumers section names the stability of Klein–Gordon–Zakharov and coupled Klein–Gordon standing waves as built on them. Rests on the README.

## Not verifiable

- Ohta–Todorova 2007 (§9.1, §9.2, §9.3, §9.4; sampled in §9.2 and §9.3): the publisher's page refuses access; no arXiv version found.
- Shatah 1983, Shatah–Strauss 1985, Strauss 1977 (§9.1–§9.4, §10.3; sampled in §9.2 and §9.3): Project Euclid answers automated requests with a bot filter; the Springer copies are paywalled.
- Rabinowitz 1973 (§10.1, §10.2): Project Euclid, same filter.
- Shatah 1985 (§9.4): the American Mathematical Society's page refuses access.
- Grillakis–Shatah–Strauss 1987 (§9.2, §9.3; sampled): paywalled host.
- Grillakis 1988 (§10.4; sampled): the publisher's page refuses access. The use made of its Theorems 1.2 and 4.2 (a real eigenvalue when `n(R) > n(L₋)`, respectively `n(L₊ + 4ω²P_φ) > n(L₋)`) was checked only for plausibility, by the pencil computation in the table.
- Berestycki–Lions 1983, part II (§10.2, §10.3): paywalled.
- The two source slips the README reports (Shatah 1983, proof of Theorem 4.1; Ohta–Todorova, p. 1916) could not be confirmed in the texts; the mathematics the README states in their place is right.

## Source issues

- none

## For the human reviewers

- Not tested: none of the nine sources of Layers 9–10 (README References: Ohta–Todorova, Shatah 1983 and 1985, Shatah–Strauss, Rabinowitz, Grillakis, Grillakis–Shatah–Strauss, Berestycki–Lions II, Strauss) could be read; locators, wording and arrangement were not compared with them.
- Not tested: §10.4 applies Grillakis's Theorems 1.2 and 4.2 with inputs the README proves itself in place of the paper's assumptions (README lines 2170–2174); whether those theorems hold under exactly these inputs needs the paper.
