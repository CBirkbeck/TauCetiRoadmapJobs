# Review of ChordalSchrammLoewnerEvolution (pull request #10360 at 6988790)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of `Suggested.lean` was recomputed against its README section (the exponent identities, the drift of the two-mark ratio, the scale function, the degenerate cases `κ = 0`, `t = 0`, `z = W_0`), every source locator was read in Rohde–Schramm and in the Berestycki–Norris notes, and every cited supplier section and pinned declaration exists and states what is used. There are two small corrections and four format notes, none blocking. One question for the author concerns refereed locators for the two results cited only to lecture notes; the human reviewers have two licence facts to read.

## C01 — `reverse_end` holds by unfolding the definitions, so as a target it asks an implementer for nothing

In §4.1 the README lists the end value `Z_t = F_t(z) − W_0` among the things to prove, and `Suggested.lean` proves it in two lines (`simp` after unfolding `reverseFlow`, `centered`, `invMap`; `Suggested.lean` line 208). The second conjunct of `reverse_equation` (equality of the two spatial derivatives, line 204) then follows from it on the open half-plane. A reader counting proof obligations in §4.1 sees two where there is one, the integral equation.

The file already marks `margin` and `continuous_trace` as checks in their docstrings. Marking `reverse_end` the same way ("check of the centring convention for arbitrary `W_0`") would be enough; the statement itself is a useful sanity check and should stay.

## C02 — The reference entry for Rohde–Schramm describes §§4.1–4.2 by the step that §4.2 says it replaces

The References entry (line 659) says that Sections 4.1–4.2 "give a fixed-time moment and interpolation route to the radial limit", while §4.2 (line 426) says its argument "replaces the interpolation in RS §3 by a finer mesh and a disk integral". A reader comparing with RS Theorem 3.6 cannot tell from the entry which of the two the roadmap does. The text of §4.2 is the accurate one (mesh `h^(2+ε)`, mean value on `B(w, h/4)`, composition with the short map); the entry would read correctly as "a fixed-time moment and a mesh-and-disk-average route".

## N01 — Mathematics is written in TeX throughout the README

Every formula uses `$…$` or `$$…$$` with TeX macros (`\mathbb H`, `\frac`, `\sqrt`, from the Summary on). The house style is Unicode with code spans (`g_t(z) = z + 2t/z + O(|z|⁻²)`), and display formulas as indented code blocks.

## N02 — `Suggested.lean`: the sorried theorems carry no docstring, and the module docstring does not list the headlines

The 28 targets with `sorry` (from `survives` to `simple`) have no docstring; the definitions do. The file has no `/-! ## Layer k -/` comments, and its module docstring does not say which headline theorems are stated (all of them are statable; the trace at `κ = 8` is outside the scope and could be named there as such).

## N03 — Three sections give no source locator at the claim

§1.2 (normalisation and expansion at infinity), §2.2 (scaling, reflection and restart in law) and §2.1 have none. For the first two the texts already cited have them: RS §2.1, equations (2.2)–(2.3), for the hydrodynamic normalisation, and RS Proposition 2.1 for scale invariance and restart at a fixed time (the stopping-time form is the roadmap's own strengthening). §2.1 is the roadmap's own argument, as the References say; a clause saying so in the section would do.

## N04 — Three library names are written without their namespace

In the supplier contracts, `IsBrownianReal.stoppedValue_shift_natural` and `IsBrownianReal.indep_stoppedValue_shift_natural` are `ProbabilityTheory.IsBrownianReal.…` (Tau Ceti, `Probability/BrownianMotion/StrongMarkov.lean`), and `betaMeasure` is `ProbabilityTheory.betaMeasure`.

## Questions for the author

- The characterization (§2.3) and the two-mark law (§3.2) are cited only to the Berestycki–Norris lecture notes, which are not refereed. Is there a refereed locator for each (Schramm, Israel J. Math. 118 (2000), for the characterization; a monograph or article for the beta law with exponents `−4/κ`)? I could not open Schramm's article or Lawler's monograph legally, so I do not propose locators.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `life`, `survives`, `collision`, `open_survival` | `z = W_0`; `W ≡ 0`, `z = x > 0`; `z = iy`, `t = y²/4` | `(0, W_0) ∉ regular`: interval empty, sup 0; `g² = x²+4t ≠ 0`, life ⊤; `g → 0 = W` at `y²/4` | true | none |
| 1.1 rectangle bound | `Im z > 2√t`; `Re z > max W` | `(Y²)' ≥ −4` gives `Y² ≥ Im z² − 4t > 0`; real part increases, gap ≥ `Re z − max W` | true | none |
| 1.2 `conformal`, `at_infinity` | `t = 0`; `W ≡ 0` | `g_0 = id`, domain = ℍ; `√(z²+4t) = z + 2t/z − 2t²/z³…`, error `O(z⁻³)` ≤ `C/|z|²` | true | none |
| 1.3 `increment`, `compose_centered`, `dilate`, `vertical_slit` | `W ≡ 0`, `s, t`; `a = 2` | `√(z²+4s)` sends `(2i√s, 2i√(s+t)]` to `(0, 2i√t]`; `g̃_t(z) = g_{a²t}(az)/a` solves the equation for `W(a²t)/a` | true | none |
| 1.4 `real_closure` | `W ≡ 0`: `x = 0`, `x = 1`; `t = 0` | life 0 ≤ t, `0 ∈ closure`; life ⊤, `1 ∉ closure`; at `t = 0` closure ∅, life 0: `0 < t` needed | true; BN Props 8.3–8.4 | none |
| 2.1 `inverse_time`, `recover` | sign check; `s = 0` | `z − W = −2f′/∂_t f`, so `W = z + 2f′/∂_t f`; history at 0 is the identity: `W 0 = 0` assumed | true | none |
| 2.1 Check (tent drivers) | `W^n = (1 − n|t−1|)_+` | `∫W^n = 1/n`; Grönwall gives `2η⁻² e^{2T/η²}/n`; sup distance of drivers 1 | true | none |
| 2.2 `symmetries`, `chain_symmetries`, `strong_restart` | `κ = 0`; `z ∉ ℍ` | future constant, law Dirac = `(sle 0).map invMap`; both sides 0 off ℍ (`−star z`, `a z` stay off ℍ) | true | none |
| 2.3 `schramm` | `sle κ`; drift `bt`; mixture of two `κ`; `κ < 0` | four fields hold; drift becomes `abt`, so `b = 0`; covariance Var(κ) > 0; `sle κ = sle 0`, excluded by `0 ≤ κ` | true; BN Thm 9.1 | none |
| 3.1 `gap_exit`, `mark_lifetime` | generator on `S`; `κ = 4`, `κ < 4`, `κ > 4`; `κ = 0` | `(κ/2)S″ + (2/u)S′ = 0` for `S′ = u^(−4/κ)`; `d(X²) = (4+κ)dt + mart`; `a ↓ 0`: ratio → 1, 1, `(x/c)^(1−4/κ)` | true; RS Lemma 6.2 same `F` | none |
| 3.2 `which_side` | drift of `U = Y/L`; `x = y`; `x → 0`; `κ = 6` | `dU = 2(1−2U)/(L²U(1−U))dt + √κ dB/L`; `h′ ∝ [u(1−u)]^(−4/κ)`; values 1/2, → 1; shapes 1/3 | true; BN Prop 10.2, (28) with `a = 2/κ` | none |
| 4.1 `reverse_equation`, `reverse_end` | substitution `v = t − u`; `W ≡ c`, `t = 0` | `Z_s = z + W_t − W_{t−s} − ∫₀ˢ 2/Z_v`; `Z_0 = z`, `F_0(z) − W_0 = z` | true | C01 |
| 4.1 `margin`, `derivative_moment` | general `κ`; `κ = 8`; `κ > 8` | both drift coefficients 0 at `r = b/2`; `λ+ζ−2 = (κ−8)²/(16κ)`; `ζ = b(8−κ)/16`; `λ = (8+κ)(8+3κ)/(32κ)`; agrees with RS (3.6) | true | none |
| 4.2 `derivative_bound` | counting at level `h` | `T h^(−2−ε)` points × `h^(αp+m)` = `h^(αp+m−2−ε)`, summable; `B(c,h)`: `Im ∈ (h/2, 5h/2)`, `|x| ≤ 2 Im`; shift `≤ 2h^(1+ε) + o(h)` | true for `κ ≠ 8` | none |
| 4.3 `measurable_tip` | `κ = 0` | `F_t(iy) = i√(y²+4t) → 2i√t` uniformly on bounded `t` | true; RS Thm 3.6 | none |
| 5.1 `short_semicircles`, `generation` | constants; `t = 0` | pinned lemma `2π·area < c·log(R/r)` at `R = ε`, `r = ε²`, `c = (d/2)²` is the README's threshold; `γ(0) = W_0`, ℍ unchanged | true; RS Thm 4.1 (weaker hypothesis there) | none |
| 5.2 `trace_symmetries`, `simple` | `κ = 0`; `t = 0` | centred map of rescaled driver is `a⁻¹F_{a²t}(az)`, limit `a⁻¹γ(a²t)`; `γ = 2i√t` injective, hull `(0, 2i√t] = γ(Ioc 0 t)`; `Ioc 0 0 = ∅` | true; RS Lemma 6.2, Thm 6.1 | none |
| scope remark on Bessel dimension | `X/√κ` | drift `(2/κ)/(X/√κ)`, so `(d−1)/2 = 2/κ`, `d = 1 + 4/κ` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 | LevyProcesses §§1.1–1.3, 2.2 | yes, on main | yes | definition; `charFun_map`; `map_path_eq`; continuity iff `ν = 0`, Brownian for `σ² > 0` |
| 2.3 | InfinitelyDivisibleLawsAndTriangularArrays §§3.1–3.2 | yes, on main | yes | triplet with cutoff at one; `IsInfinitelyDivisible.exists_hasLevyTriplet` |
| 3.1 | StochasticCalculus §§0.2–0.4, 1.3, 3.3–3.4, 4.1, 4.3, 5.1 | yes, on main | yes | closed-set hitting times, filtered Brownian motion, stopped integrals, brackets, open-domain C²/C¹ Itô formula |
| 4.1 | StableSupremumLadder §1.1 | yes, on main | yes | `map_reverseAt` for every Lévy process on `D`; Brownian motion is one (`IsLevyProcess.of_isBrownianReal`) |
| 4.1 | StochasticCalculus §§0.2–0.4, 1.3, 3.3–3.4, 4.1, 5.1 | yes, on main | yes | as for 3.1, one noise coordinate |

- Downstream use: `schramm`, 5 clauses: probability on drivers → Mathlib; chain map `invMap` → §1.2; scaling and restart → §1.3; history and recovery → §2.1; `sle κ` → §2.2 over Tau Ceti `wienerMeasure`.
- Downstream use: `continuous_trace` and `simple`, 5 clauses: `sle κ` → §2.2; `IsTip` → §1.2; measurable trace → §4.3; `Generates` → §5.1; hull and half-plane → §1.1. Both elaborate at the pins.
- Downstream use: `which_side`, 3 clauses: lifetimes of real marks → §1.1; `sle κ` → §2.2; beta mass of a lower half-line → Mathlib `ProbabilityTheory.betaMeasure` with Tau Ceti `measureReal_Iic_betaMeasure`.
- Source locators read at the text: 16 (BN Props 8.1, 8.2, 8.3, 8.4, Thm 9.1, Prop 10.1, Prop 10.2 with (28), Prop 11.3; RS Prop 2.1, Lemma 3.1, Thms 3.2, 3.6, 4.1, 5.1, Lemma 6.2, Thm 6.1); all support the statements as written.
- Library declarations opened at the pin: 25 (the 20 Tau Ceti and 5 Mathlib names of the supplier contracts; statements read for the maximal ODE, strong Markov, Wiener symmetries, beta cdf, length–area, ball mean, disc-automorphism uniqueness, arc complement). Cross-roadmap citations resolved: 19 sections in 5 roadmaps, all on main.
- Elaboration of `Suggested.lean` with `lake env lean`: 28 `sorry` warnings and nothing else. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) on a scratch copy: none of the 28 closes. The 59 elaborated signatures were compared with the README; no binder lost, generality equal. Dependency check: `169 roadmaps, 1164 edges, 0 problem(s)`. Section check: `0 finding(s)`.
- Duplication: no Loewner, SLE, hull or half-plane-capacity object in the pinned Mathlib or Tau Ceti, in a roadmap on main, or in the open heads searched. `metadata.toml` has `core = true` (probability). The pull request's text agrees with the head (28 targets, 14 sections, suppliers on main).
- Overlap check: read PositiveSelfSimilarMarkovProcesses, PlanarGaussianFreeField, PlanarBrownianLoopSoup, LevyFluctuationTheory, BrownianSnakeExcursions; nothing shared (the first excludes random conformal interfaces, the second cluster boundaries and loop ensembles; BrownianRayKnightTheorems owns global squared Bessel laws, not the stopped gaps here).
- Filed text: none found.
- Scope tests: field probability and complex analysis; headline sources as in the `Scope:` line; no cited author or repository owner matches the pull request's author; lowest rung is the pinned maximal ODE and Wiener measure, used directly by Layers 1–2.

Source independence: 16 locators and 6 further passages compared with 2 sources, none shared (§1.4 and §5.1 take routes other than BN Prop 8.3 and RS Thm 4.1); largest share RS, 8 of 15 locators; contents compared with RS: independent (Layers 4–5 follow RS §§3, 4, 6 only where the needs 4.1 → 4.2 → 4.3 → 5.2 and 5.1 → 5.2 force it; Layers 1–3 have no counterpart in its order).

Research link: The trace, its simplicity for `κ ≤ 4` and the real-mark phases are Rohde–Schramm (2005); the characterization is Schramm (2000). Lawler–Schramm–Werner use them for `κ = 8` and lattice limits. Rests on RS's text (abstract, §§5–6 and its updates).

Scope: mainstream mathematics — Rohde–Schramm, Annals of Math. 161 (2005) 883–924 (read on the journal's page) carries the trace, simplicity and gap results; Schramm, Israel J. Math. 118 (2000) (RS's bibliography) the characterization; the Berestycki–Norris notes (unrefereed, 2014) count only together with these.

## Filed text

Filed text: none found.

## Not verifiable

- Schramm (2000) and Lawler's monograph were not opened (no legal copy looked for beyond the two cited texts), so no refereed locator is proposed for §§2.3 and 3.2.
- Of the four declarations of the linked public formalisation, only `gen_no_path` was compared with this file; the other three were not opened.
- The docstring search of the library near-match service returned server errors; duplication against the pins rests on the search by object above.

## Source issues

- **Misprint** in BN at the proof of Proposition 11.6, printed page 44: the source says the hitting probability follows from Lemma 10.1; it should be Proposition 10.1 (there is no Lemma 10.1); affects nothing.

## For the human reviewers

- Licence: BN is an unpublished set of lecture notes read from the page of one of its authors (`sle.pdf`, dated 25 August 2014); the roadmap takes only locators from it.
- Licence: the README links a public Lean formalisation (leobon12/lean-formalizations, revision bd7b80b) for comparison. `gen_no_path` there differs in names and shape from `generation` here; its file shows no licence header.
