# Review of NonlinearSchrodingerEquations (pull request #3582 at c8fb8c4)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 900 changed lines since `f53fe07`. The three new layers (11–13), the revised Summary, Conventions, scope and supplier contracts, and the twelve new Lean declarations were read in full and their formulas recomputed; the mathematics of the layers is sound, but two things need changing: the Summary states the blow-up theorem with a potential without two hypotheses it needs (the roadmap's own §12.3 gives a counterexample), and two headline theorems that can be stated with the file's own definitions are absent from `Suggested.lean`, whose docstring gives no reason. There are two small corrections and two format notes, none blocking. Cazenave's book, which carries almost every new locator, could not be read legally, and the change widens the scope that `main` excluded: both are left to the human reviewers.

## R01 (P2) — The Summary states blow-up with a potential without the condition on `f` and without finite variance, and is false as written

The Summary's sixth headline says: "negative energy forces blow-up under sign conditions on `V + ½x · ∇V` and `W + ½x · ∇W`" (README, line 38). A reader who stops at the Summary takes away a theorem the layers do not make and that fails. Take `V = W = 0` and the focusing power `f(u) = |u|^α u` with `0 < α < 4/d`: both sign conditions hold with equality, `E(λφ) = ½λ²‖∇φ‖₂² − λ^{α+2}‖φ‖_{α+2}^{α+2}/(α + 2) < 0` for large `λ`, and the first item of §12.3 (with `ν = α < 4/d`) makes every solution global. §12.3 itself has the missing hypotheses: `|x|u₀ ∈ L²`, `f` independent of `x`, and `2(d + 2)F(s) ≤ dsf(s)`, which for the power is `μ(dα − 4) ≤ 0` and fails here.

The smallest change is in that sentence: "and for data with `|x|u₀ ∈ L²` and `f = f(u)` with `2(d + 2)F(s) ≤ dsf(s)`, negative energy forces blow-up when `V + ½x · ∇V ≤ 0` and `W + ½x · ∇W ≤ 0`."

## R02 (P2) — Two headline theorems of the new layers can be stated with the file's own definitions and are absent from `Suggested.lean`

The module docstring says that the one-dimensional theory (§11.4), global existence with a potential (§12.3) and five other groups "are planned in the README only", with no missing carrier named. The Summary lists both among its headlines ("for local nonlinearities on every `Ω` in dimension one"; "solutions are global under mass-subcritical bounds on `F` and `W⁺`"), and an acceptance test that omits them does not test them. Both elaborate at the pins, with `sorry` the only warning, on a copy of the file. The first is the plane theorem with the dimension changed and no bound on `α`:

```lean
theorem eqOn_of_isDomainSolution_of_finrank_eq_one (hE : finrank ℝ E = 1) {Ω : Set E}
    (hΩ : IsOpen Ω) {μ α T : ℝ} (hα : 0 < α) {u v : ℝ → Lp ℂ 2 (volume : Measure E)}
    (hu : IsDomainSolution Ω (fun w x ↦ -powerNonlinearity μ α (w x)) T u)
    (hv : IsDomainSolution Ω (fun w x ↦ -powerNonlinearity μ α (w x)) T v) (h0 : u 0 = v 0) :
    EqOn u v (Ico 0 T) := by
  sorry
```

The second takes the hypotheses of `exists_maximal_isDomainSolution_univ_of_potential`, adds `0 ≤ μ ∨ (finrank ℝ E : ℝ) * α < 4` and `fun x ↦ max (W x) 0` in `L^σ + L^∞` with §12.3's conditions on `σ`, and concludes a `u` with `∀ T, IsDomainSolution univ (potentialNonlinearity V W μ α) T u` and bounded kinetic energy.

The change: state these two (the one-dimensional global statement for `μ ≥ 0` or `α < 4` goes with the first), and for each of the other groups the docstring lists either state it or say which carrier it lacks at the pins (for instance, for §11.5 the space `H²(Ω) ∩ H¹₀(Ω)` of a bounded `C²` domain; for §12.5–§12.6 the form domain of `Δ − U` and of `(∇ + ia)²`).

## C01 — The exponent range of the resolvent hypothesis in §12.4 is not defined for `d ≤ 2`

In the abstract theorem of §12.4 (line 1352) the resolvents are to be bounded on `Lᵖ` "for `2d/(d + 2) ≤ p ≤ 2d/(d − 2)`". For `d = 1` this reads `2/3 ≤ p ≤ −2`, and for `d = 2` the upper end divides by zero; the Conventions give a meaning for `d ≤ 2` only to `2*` and to `4/(d − 2)`. §12.5 applies the theorem in every dimension, and the Gross–Pitaevskii example in `d ≤ 3`, so the low-dimensional reading is used. Say what the range is for `d = 1` and `d = 2` (as the source's hypothesis reads there; with the contractions of §12.5–§12.6, `1 ≤ p ≤ ∞` is available).

## C02 — §11.4 attaches the name of the power-case theorem to the statement for general `f`

In the dimension-two item of §11.4 (line 1176) the name `eqOn_of_isDomainSolution_of_finrank_eq_two` follows the uniqueness statement for every `f` with `L(K) ≤ C(1 + K^α)`, `α ≤ 2`; the Lean theorem is the case `f(x, s) = −μs^{α+1}`, `0 < α ≤ 2`. The other new pointers say so ("for a power `f`", "with `V = 0`"). Add "for the power nonlinearity" before the name.

## N01 — Untouched text: `README.md`, §8.2, second Check

"At and below `2/d` nothing scatters: for `α ≤ 2/d` (for `α ≤ 1` when `d = 1`)": the lead clause covers `1 < α ≤ 2` for `d = 1`, which the parenthesis excludes. The previous review's format note stands; it is for a separate pull request.

## N02 — Three continuation lines start at the margin inside a bullet

Lines 1335 (§12.3, first Check) and 1522–1523 (§13.2, the uniqueness step) are not indented with the bullet they continue.

## Questions for the author

- §12.5 says that Cazenave cites "Oh, proposition 2.2" for Lemma 9.2.4 and that Oh's 1988 paper in *Comm. Partial Differential Equations* has no such proposition. Is the book's citation to that paper, or to Oh's *Cauchy problem and Ehrenfest's law of nonlinear Schrödinger equations with potentials*, J. Differential Equations 81 (1989), the paper the README says the 1988 one refers to at p. 1518 for its Cauchy problem? If it is the latter, the reason given for restricting the dispersive estimate to harmonic potentials falls, and the sentence about Oh's paper should go. What stopped me: neither the book nor either paper could be read legally.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary, blow-up with a potential | `V = W = 0`, `f = \|u\|^α u`, `α < 4/d` | sign conditions `0 ≤ 0`; `E(λφ) < 0` for large `λ`; §12.3 item 1 gives global solutions | false as written | R01 |
| §11.1 Check, `Ω = (0, π)` | `sin(kx)` | `Δ sin(kx) = −k² sin(kx)`; `S_Ω(t)` multiplies by `e^{−ik²t}`, sup norm constant | true | none |
| §11.1 Duhamel sign | `u_t = iΔu + ig(u)` | `u(t) = S_Ω(t)u₀ + i∫S_Ω(t − s)g(u(s))ds`; pairing in `IsDomainSolution` has `+i(⟪Δφ,u⟫ + ∫conj(φ)g)` | agree | none |
| `MemH10` | `Ω = ∅`; `Ω = E`; bounded sequence not norm convergent | `∅`: only `0`; `E`: all of `H¹`; weak `H¹` limits stay in the weakly closed `H¹₀(Ω)` | is `H¹₀(Ω)` | none |
| §11.2 potential exponent | `r = 2p/(p − 1)` | `1/r′ = 1/p + 1/r`; `r < 2*` iff `p > d/2`; `p = 1` gives `r = ∞`, needs `d = 1` | true | none |
| §11.2 Check 3, split of `−μ(s + s^{α+1})` | derivative on `[0,1]` | `1 + (α+1)s^α ≤ α + 2`; `f₁(1) = −2μ`; `f₂ = 0` on `[0,1]` | true | none |
| §11.3 `g_m = J_m g(J_m ·)` | integrated gauge condition | `Im⟨J_m g(J_m u), u⟩ = Im⟨g(J_m u), J_m u⟩ = 0`; `G_m = G ∘ J_m` | true | none |
| §11.4 uniqueness in `d = 2` | `y′ ≤ Cp·y^{1 − 2/p}`, `y(0) = 0` | `y ≤ (2Ct)^{p/2} → 0` as `p → ∞` for `t < 1/(2C)` | true | none |
| §11.4 Trudinger on any open set | `v = (\|φ\| − 1)⁺` | `\|{\|φ\| > 1/2}\| ≤ 4‖φ‖₂²`; `\|φ\| ≤ 2v` where `\|φ\| ≥ 2`, so `e^{γφ²} ≤ e^{4γv²}`; `(e^{γs²} − 1) ≤ Cs²` on `s ≤ 2` | true | none |
| §11.5 threshold and sign | `μ = −1`; conjugation | `E ≥ ½‖∇u‖₂²(1 − ‖u₀‖₂²/4)`; conjugate of `iu_t − Δu + k\|u\|²u = 0` is `iv_t + Δv = k\|v\|²v` | `‖u₀‖₂² < 4`, `μ = k` | none |
| `exists_eLpNorm_top_le_of_finrank_eq_two` | `f = 0`; `‖f‖_{H²} < 1`; split at `R = ‖f‖_{H²}` | low part `≤ C(log(1 + R))^{1/2}`; high part `≤ C‖f‖_{H²}/R = C` if `R ≥ 1`, `≤ C‖f‖_{H²} ≤ C` if `R < 1` | true; not closed by `simp`, `rfl` | none |
| §12.1 Hartree exponent | `r = 4p/(2p − 1)` | Young then Hölder: `2 − 1/p = 4/r`; `r < 2*` iff `p > d/4`; odd `W` gives `G = 0` | true | none |
| §12.3 virial, power case | `V = W = 0`, `F = −μs^{α+2}/(α+2)` | `I₁ = μ(4d(α+2) − 8(d+2))/(α+2) = 4μ(dα − 4)/(α+2)`, §9.1's term | agrees with §9.1 | none |
| §12.3 virial, `V` and `W` terms | `V = c\|x\|^{−a}`; `W = c\|x\|^{−2}` | `8‖∇u‖² + 4∫x·∇V\|u\|² = 16E + 8∫(V + ½x·∇V)\|u\|²`; `(1 − a/2)c\|x\|^{−a}`; `0` | true | none |
| §12.5 Mehler kernel | scaling from `½(−∂² + x²)`; `ω → 0`; `ωt = π` | `x′ = x(ω/2)^{1/2}`, `τ = ωt` give `(ω/(4πi sin ωt))^{1/2}`, phase `iω(…)/(4 sin ωt)`; limit `(4πit)^{−1/2}e^{i(x−y)²/4t}` | true; agrees with QuantumHarmonicOscillator §4.1 | none |
| §12.6 magnetic operator | `a = (b/2)(−x₂, x₁, 0)` | `curl a = (0,0,b)`, `div a = 0`, `2ia·∇ = ibR`, `\|a\|² = b²\|x′\|²/4`; bound `(4π\|t\|)^{−1/2}·\|b\|/(4π\|sin bt\|) → (4π\|t\|)^{−3/2}` | true | none |
| §12.4 resolvent range | `d = 1, 2, 3` | `[2/3, −2]`; `[1, 4/0]`; `[6/5, 6]` | undefined for `d ≤ 2` | C01 |
| §13.1 `A` at `s = e^{−3}` | value, first and second derivative | `6e^{−6}` both sides; `10e^{−3}` both; `6` both; `A″ ≥ 0` iff `s ≤ e^{−3/2}` | `C²`, convex | none |
| §13.1 Check 3 | `(1 + \|x\|)^{−d/2}/log(2 + \|x\|)` | `∫dr/(r log²r) < ∞`; `∫A(\|u\|) ≈ d∫dr/(r log r) = ∞` | in `L²`, not in `X` | none |
| §13.2 Gausson and scaling | `φ = ce^{−\|x\|²/2}`; `u ↦ ku` | `Δφ = (\|x\|² − d)φ`, `φ log φ² = (log c² − \|x\|²)φ`, `ω = log c² − d`; `V ↦ V − log k²` | true | none |
| §13.2 Lemma 9.3.5 constant | Cazenave–Haraux Lemme 1.1.1 | constant `1` for `z Log\|z\|` is `2` for `z log\|z\|²`; `d/dt‖w‖₂² ≤ 2·4‖w‖₂²` | `4` valid, `8` in Grönwall | none |
| `existsUnique_global_isDomainSolution_log` | `d = 0`; `Ω = ∅`; uniqueness class | ODE `u′ = iu log\|u\|²`, `\|u\|` constant; only `0`; class is `L^∞(W)`, where the `W`–`W*` pairing is defined | true; not closed by one tactic | none |
| `exists_global_isDomainSolution_of_defocusing` | `α = 6`, `d = 3`; integrability of `conj(φ)\|u\|^α u` | `α + 2 = 8 > 2* = 6`; `\|u\|^{α+1} ∈ L^{(α+2)/(α+1)}` for every `t` by weak continuity into `V` | true; not closed by one tactic | none |
| `eqOn_…_finrank_eq_two`, `exists_global_…_finrank_eq_two` | `μ = 0`; `μ < 0`, `α = 2` | linear case trivial; `μ < 0`, `α = 2` excluded by `0 ≤ μ ∨ α < 2`, as mass-critical | agree with §11.4 for the power case | C02 |
| `exists_maximal_isDomainSolution_univ_of_potential` | `T ≤ 0`; `T > Tmax` in the uniqueness clause; `d = 1`, `p = 1` | `ofReal T = 0 ≤ Tmax`; contradiction with blow-up of kinetic energy; `p > 1/2` holds | agrees with §12.2 | none |
| Absent headlines | trial statements of §11.4 (`d = 1`) and §12.3 (global) | both elaborate, `sorry` the only warning | statable | R02 |

- Source locators checked against the text: 2 (Cazenave–Haraux, Lemme 1.1.1 at printed p. 24, cazenaveharaux1980 line 97; Théorème 2.1 at pp. 28–29, lines 170–174; `N ≥ 3` at line 66). The seeded targets in changed text, §11.1 and §13.3, cite only Cazenave's book, which could not be read; the other seeded targets lie in untouched text.
- Library declarations opened at the pins: 8, each at the file and line the README gives (Stone's theorem, Trudinger's inequality, `TauCeti.W1p0`, `TauCeti.fenchelConjugate`, the Eberlein–Šmulian theorem, Grönwall's inequality, `MeasureTheory.convolution`, `ContinuousLinearMap.lsmul`).
- Cross-roadmap citations resolved on `main`: SchrodingerOperatorsAndSpectralTypes §3.4; IncompressibleFluids §2.1; BanachSpaceTheory §2.1, §2.3; PDE §1.4, §1.6, §4.2, §5.1, §6.1.
- Record: the 10 layers of the README at the merge base are all present with their titles; the 19 removed lines are in the Summary, the scope, the supplier contracts and the references, and no layer item is removed. The previous review had no finding; its one format note is N01.
- Dependency check: `depcheck: 22 roadmaps, 97 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 21 `sorry` warnings and nothing else; the elaborated types of the 12 new declarations were compared with the README (the only binders dropped are the instances `logNonlinearity` does not use); none of the six new theorems closes with `simp`, `rfl` or `infer_instance`.
- Automatic checks: all passed on this head; no file changed outside the folder. Pull request text: the title and description agree with this head.
- Overlap check: read SemilinearWaveEquations, SolitaryWavesAndBlowUp, FourierRestrictionSpacesAndKdV, CriticalDispersiveScattering, PDE; nothing shared with them. Outside the three lists, the open QuantumHarmonicOscillator §4.1 also plans Mehler's kernel of the harmonic unitary group (one dimension, `ω` normalised); this roadmap is on `main` and is the owner, the open roadmap cites it, and the two normalisations agree.

Source independence: changed passages only; 6 passages compared with 1 source (Cazenave–Haraux 1980), none shared; largest share Cazenave 2003, about 80 of the 96 page locators of Layers 11–13; its text and contents page could not be read; by the section numbers of the README's own locators, Layer 11 draws on its Chapter 3 with Brezis–Gallouët added, Layer 12 on parts of Chapters 2–6 and 9 in another order, Layer 13 on §9.3–§9.4: no one-to-one run.

Research link: README sources: Layer 11 states the energy method and the theorems of Vladimirov and Brezis–Gallouët (1980) on domains; Layer 12 the Cauchy theory with potentials, Hartree terms and a magnetic field (Cazenave–Esteban, Oh 1988); Layer 13 Cazenave–Haraux (1980, read) and Strauss's weak solutions. Downstream: Gross–Pitaevskii and solitary waves with potentials.

## Not verifiable

- Cazenave, *Semilinear Schrödinger Equations* (2003): no legal copy (the publisher's page refuses the request); none of its new locators, nor the slips the README attributes to it, was checked.
- Brezis–Gallouët (1980), Cazenave (1983), Oh (1988): paywalled; cited by locator only.
- Avron–Herbst–Simon (1978): no open copy found at the journal's page; (3.5), p. 860, not checked.
- Cazenave–Haraux, Théorème 2.1: the hypotheses on `V⁺` and `V⁻` are lost in the extraction of the scan; only `k > 0`, `V` real, `N ≥ 3` and the conclusion were read.

## Source issues

- none

## For the human reviewers

- **Scope.** `main` says potentials, magnetic fields, quadratic confinement, bounded domains and the logarithmic and Hartree equations "are not part of this roadmap" (README at the merge base, Scope). This change adds them as Layers 11–13 of the same roadmap, not as a Part II.
- **Not tested.** Cazenave 2003 carries about 80 of the 96 page locators of Layers 11–13 and could not be read: wording and arrangement were compared only through its section numbers.
- **Licence.** The pull request's description says the layers follow Cazenave's Chapters 3, 4, 6 and 9; the README does not say so, and its arrangement differs (see the source-independence line in the board report).
- **Coordination.** The open roadmap QuantumHarmonicOscillator (§4.1) plans the same Mehler kernel as §12.5 here; whichever merges second should cite the other.
