# Design report: DESIGN-TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions

## Outcome

The design is in `packages/TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions/design/README.md` and
`design/plan.json`; the manifest `sources.toml` is updated (section ids in `cited_for`). The plan
validator reads: 6 layers, 22 targets, 55 tests, 1 gap (1 for a supplier), no problems.

Layers, named by their mathematics and ordered by their dependencies:

1. Frobenius power sums and the logarithmic derivative (1.1–1.3), over every number field.
2. Completions of the elliptic L-function and the statement on zeros (2.1–2.2).
3. Tent sums of Dirichlet series and a zero criterion (3.1–3.4), general analysis with no elliptic input.
4. Zeros of elliptic L-functions from bounded tent sums (4.1–4.3).
5. The explicit formula for tent sums and the converse (5.1–5.7), on Tau Ceti's L-function records.
6. Symmetric powers (6.1–6.3).

Mathlib pin 9a422c5b, Tau Ceti pin f98bd9c3; content main ccf55c1 (the `roadmaps` tools read later
mains, fc6416b and d1df11c, with the same results for every id cited here).

## Design decisions that depart from the triage

- **The Euler product is not owned here.** EllipticCurvePeriodsAndModularParametrizations §3.2 already
  states the Euler product of `W.LSeries` over every number field and its nonvanishing on
  `Re s > 3/2`. T1(b) is therefore cited, and Layer 1 owns only the power sums, the logarithmic
  derivative and the `ℚ_p` reading.
- **Modularity is a supplier theorem, not a hypothesis.** EllipticCurveModularity Layer R29.6's
  `exists_entire_completed_LSeries` is unconditional (its `Suggested.lean`, lines 152–160), so the
  triage's "given (M)" becomes a citation; the statements over `ℚ` hold for every `E`.
- **The general converse (G4) lives on Tau Ceti's records.** Tau Ceti has
  `TauCeti.LFunctions.AnalyticLFunctionData` with `continuedL`, `entireCompletion`,
  `orderLE_poleClearedContinuedL`, `GeneralizedRiemannHypothesis` and
  `HasFunctionalEquation.generalizedRiemannHypothesis_iff_zeroFreeRightOf_continuedL_of_shifts`, and
  Hadamard at order one (`TauCeti.hadamard_of_orderLE_one`, `TauCeti.OrderLE.logDeriv_eq_add_tsum`). The
  explicit formula for tent sums (5.2) is stated over the divisor of `continuedL` and needs no
  functional equation; the equivalence (5.3) is the triage's T7(d) for every record with an Euler sum
  (Suzuki's condition (S5′)); the elliptic case is the record `d_E` (5.4), and the symmetric powers are
  the records `d_m` (6.2).
- **The joint (T5) is a definition, and the manuscript's claim is recorded, not planned.** 4.1 defines
  the tent hypothesis and 6.3 its symmetric-power form; Scope and ownership records the manuscript's
  assertion of both with its inputs and locators. By 5.5 the tent hypothesis is equivalent to the
  conclusion, and the Summary says so.
- **`RiemannHypothesis` is imported.** GeneralizedRiemannHypothesisFromWindowBounds §5.2 (on main) states
  `RiemannHypothesis` as a target, so 6.3's statement on the full `Λ(Sym^m E, s)` cites it instead of
  assuming it. The symmetric-power continuation `(CFE_m)` stays a hypothesis (below).
- **The one-sided Check uses `ζ`.** The triage's Check through PositivityOfDirichletSeriesWithKernels
  §6.4(c) is replaced by a computed one: `a(n) = −Λ(n)/√n` has `T ≤ 0` everywhere, and
  `F = 1/ζ(z + 1/2)` has a zero at `1/2` (3.4).
- **Laplace uniqueness is assembled, not planned.** Tau Ceti has `MeasureTheory.Integrable.ae_eq_of_fourier_eq`
  and `TauCeti.HasLaplace.fourierIntegral_probChar_eq`, which give uniqueness of a transform on a vertical
  line; no gap is needed.

## Map from the triage's targets to the design

| Triage | Design | Note |
| --- | --- | --- |
| T1(a) | 1.1 | power sums via `−XP′/P`, bounds, recurrences, point counts |
| T1(b) | EllipticCurvePeriodsAndModularParametrizations §3.2 | cited; analyticity used in 1.2 |
| T1(c) | 1.2 | logarithmic derivative over every number field |
| T1(d) | 1.3 | `ℚ_p` factors, `HasProd` over `Nat.Primes`, `2 cos(jθ_p)` |
| T2(a)–(d), (i)–(iv) | 2.1, 2.2 | completion, uniqueness, existence, statement on zeros |
| T3(a)–(b) | 2.1 (existence), 2.2 | P(E) is 2.2's second bullet |
| T3(c) | 5.4 | bridge to the record's Riemann hypothesis |
| T4 | 3.1–3.4 | general Dirichlet series, complex coefficients, subexponential growth |
| T5 | 4.1, 6.3 (definitions); Scope (the manuscript's claim) | |
| T6(a)–(b) | 4.2 | |
| T6(c) | 4.3 | |
| T7(a) | 5.4 with the ZerosOfLFunctions Layer 3 addition | finite order |
| T7(b) | 5.6 (general), 5.7 (elliptic) | weighted count |
| T7(c)–(d) | 5.2, 5.3 (general), 5.5 (elliptic) | |
| T8 | 6.1–6.3 | |

For the consumer target RankAndOrderOfVanishingForRationalEllipticCurves (its triage cites the filed
§§1(a)–(c), 2(a)–(c), 2(i), 3(a)–(b)): filed §1(a)–(c) are 1.2 and 1.3 here, with the Euler product at
EllipticCurvePeriodsAndModularParametrizations §3.2; filed §2(a)–(c) and 2(i) are 2.1 and 2.2; filed
§3(a)–(b) are 2.1 (existence) and 2.2. The design does not keep the filed numbering as ids.

## Gap and planned supplier addition

- **finite-order-cusp-form-completion** (needed by 5.4, 5.5, 5.7). For an arithmetic subgroup `Γ`, a cusp
  form `f` of weight `k` on `Γ` and `N ≥ 1`, `CuspForm.frickeCompletedL f N` has order at most one.
  Supplier ZerosOfLFunctions, a new section at the end of its Layer 3 ("convexity in vertical strips",
  after §3.5, beside §3.1 for the Dedekind and Hecke families). Searches: Tau Ceti has
  `CuspForm.frickeCompletedL`, `CuspForm.differentiable_frickeCompletedL` and the functional equations
  (`NumberTheory/ModularForms/LFunction/FunctionalEquation.lean`) and no growth bound; no roadmap on main
  or at an open head states one (`roadmaps grep` for `frickeCompletedL` with order or growth: only
  carrier mentions in RankOneConverse and CMRankZeroConverse). The README cites it as
  "ZerosOfLFunctions Layer 3 (the finite-order theorem … that this roadmap adds there)", which resolves
  in the section check; the package picks the section id (ZerosOfLFunctions §3.6 is free at main and at
  the head of the open revision that changes that roadmap).

## Notions moved down, Part IIs, statements left as hypotheses

- Moved down from later roadmaps: none. Every supplier is on main and earlier in the merge order.
- `(CFE_m)` (6.2) is a hypothesis: for `m = 1` it is 2.1 (from EllipticCurveModularity Layer R29.6); for
  `E` without complex multiplication and `m ≥ 2` it follows from ModularityAndLanglandsExtensionsPartII
  §§13.13 (functional equation at `F = ℚ`) and 14.6 (entireness) through ModularityAndLanglandsExtensions
  §4.17; for `E` with complex multiplication, ModularityAndLanglandsExtensions §4.13 decomposes `Sym^m`
  into induced characters, but no roadmap assembles the continuation of `Λ(Sym^m E, s)/Λ_0^(e_m)`. A
  proposed addition for that roadmap (or a Part II of it): "the completed symmetric power L-function of
  an elliptic curve with complex multiplication, divided by `Λ_0^(e_m)`, is entire with a functional
  equation".
- The derivation of the tent hypothesis is not planned anywhere (Scope and ownership).

## Ownership and overlaps

Searched by object on main (TauCetiRoadmap/ and Completed/, including nested roadmaps), at the heads of
the open roadmap pull requests through `roadmaps grep`, and in the pinned Mathlib and Tau Ceti:

| Object | Result |
| --- | --- |
| Euler product of `W.LSeries` over a number field | EllipticCurvePeriodsAndModularParametrizations §3.2 (cited) |
| logarithmic derivative / von Mangoldt coefficients of an elliptic L-series | none; Tau Ceti's `vonMangoldtTransform` is for degree-one weights only (`MultiplicativeIdealWeight`) |
| tent / triangular-weight sums, ramp sums in `log n` | none (hits of "tent" are "content"; `TauCeti.rieszSum` uses the weight `y/n − 1`, RiemannHypothesisStatementsAndConsequences §8.4a) |
| two-sided Laplace zero criterion | none; one-sided: PositivityOfDirichletSeriesWithKernels Layer 6, GeneralizedRiemannHypothesisFromWindowBounds Layers 1–3 |
| explicit formula for records | none; ZerosOfLFunctions §8.4 is Weil's formula for Dedekind zeta, §8.4a of RiemannHypothesisStatementsAndConsequences is for characters |
| Hadamard at order one, `OrderLE`, records, GRH of a record, Laplace API | Tau Ceti (cited) |
| finite order of a newform's completed L-function | none (the gap) |
| zeros of `Λ(Sym^m E, s)` | none; ModularityAndLanglandsExtensions §4.17 defines it, PartII §14.6 entireness |

Open pull requests that change a cited supplier, and the cited ids at their heads (`roadmaps show --pr`):

- #7171 changes EllipticCurvePeriodsAndModularParametrizations: §§3.2, 3.3, 3.4 present.
- #4629 and #7218 change EllipticCurveModularity: Layers R29.3, R29.4, R29.6 present.
- #4629 changes EllipticCurves: Layers 3, 4, 7 present.
- #3027 changes RiemannHypothesisStatementsAndConsequences (§§9.2, 9.3 present),
  GeneralizedRiemannHypothesisFromWindowBounds (§5.2 present) and ZerosOfLFunctions (§2.4 and Layer 3
  with §§3.1–3.5 present).
- #4629 and #7284 change ModularityAndLanglandsExtensions: §4.17 present.
- LFunctions: no open pull request changes it.

No cited id is dropped and none is defined only by an open revision. `scratch/overlaps.md` was not
provided; `roadmaps overlaps` on this design's name answers for roadmaps only, so it was run on each
supplier.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 power sums `−XP′/P` | 11a1 at 2; at 11; additive `P = 1`; 11a1 over ℚ(√5) at the inert prime | `(a_j) = (−2, 0, 4, −8)`; `c = (1, −2, 2, 0, −4)` by Newton; `a_j = 1`; `a_j = 0`; `q = 4`, `a_2 = −8`, `b_2 = −2` | agree with factorisation `−1 ± i` | normalisation by `N𝔭` pinned by a Check (`−4` otherwise) |
| 1.1 point counts | 11a1 over `𝔽_2…𝔽_16` | `5, 5, 5, 25` | divisible by `5` (rational 5-torsion) | Check added |
| 1.1 recurrence | `a_0 = 2` convention | `a_2 = a² − 2q = 4 − 4 = 0` for 11a1 at 2 | consistent | statement lists `a_2` explicitly |
| 1.2 bound `2[K:ℚ]Λ(n)√n` | 11a1 over ℚ(√17), `n = 2` | `abs(Λ_W(2)) = 4 log 2 ≤ 4√2 log 2`; without `[K:ℚ]`: `2√2 log 2 < 4 log 2` | degree factor needed | kept, Check |
| 1.2 base change | 11a1 over ℚ(√5) | `Λ_W(2) = 0 = −2 log 2 + 2 log 2`; `Λ_W(16) = −16 log 2 = 2·(−8 log 2)` | matches `L(E)L(E⊗χ)` | Check |
| 1.2 `n = 1`, `n = 0` | junk index | `Λ_W(1) = 0`; `n = 0` never read by `LSeries` | fine | — |
| 1.3 Frobenius angle | 11a1 at 2 | `cos θ_2 = −1/√2`, `θ_2 = 3π/4`, `2cos(3jπ/4) = −√2, 0, √2, −2` | agrees with 1.1 | — |
| 1.3 bad prime | 37a1 at 37 | `P = 1 + X`, `b = (−1)^j 37^(−j/2)` | | — |
| 2.1 relation domain | relation on all of ℂ | `Γ(0) = 0` (Mathlib `Complex.Gamma_zero`) forces `Λ(0) = 0`, but `Λ(0) = wN(2π)^(−2)L(E,2) ≠ 0` | no completion would exist | relation kept on `Re s > 0`; Check |
| 2.1 uniqueness | `N = 11`, `N′ = 44` | `4^(s−1)`: `1` at `s = 1`, `4` at `s = 2` | not constant, so `N′ = N` | route recomputed: `w′(N′/N)^(s/2)Λ = w(N′/N)^(1−s/2)Λ` |
| 2.1 existence | ECM `exists_entire_completed_LSeries` on `Re s > 3/2`, extended to `Re s > 0` | `1/Γ` entire, `Γ` zero- and pole-free on `Re s > 0` | holds | (M) is a citation, not a hypothesis |
| 2.1 trivial zeros | `s = −n` | `1/Γ(−n) = 0`, `Λ(−n) = wΛ(2 + n) ≠ 0` | simple zeros of `L` | 2.2 Check: the statement must read `Λ` |
| 2.2 equivalences | zero at `1.1 + it` | reflects to `0.9 − it` | threshold `1` correct; `3/2` insufficient | — |
| 2.2 record bridge | depended on 5.4 (later) | — | forward dependency | moved to 5.4 |
| 2.2 isogeny invariance | owner | EllipticCurves Layer 7 (`LFunction_eq_of_isogeny`), not ECM R29.4 | citation corrected | — |
| 3.1 kernel | `z = 0`; zeros | `K_h(0) = h² = ∫τ_h`; zeros `2πik/h`, `k ≠ 0` | on `Re z = 0` | — |
| 3.1 support | `h = log 2`, `a = δ_2`; `h = 1` | `T(0) = 0`; `T(0) = 1 − log 2 > 0` | `h ≤ log 2` needed | Check |
| 3.2 transform | `a = δ_2`; `a = δ_1` | `K_h(z)2^(−z)`; one-sided `h²/2 ≠ h²` | `a(1) = 0` needed | hypothesis `a(1) = 0`; Fubini bound restated as `K_h(Re z) Σ abs(a(n)) n^(−Re z)` |
| 3.2 elliptic instance | `a = Λ_E(n)/n` | `LSeries a z = −L′/L(E, 1 + z)` | manuscript (1.3) | — |
| 3.3 holomorphy | `a = 0`; `a = Λ(n)/√n` | `T = 0`; `T ≈ K_h(1/2)e^(d/2)`, so `σ₁ = 1/2` exactly | consistent with the pole at `1/2` | — |
| 3.4 criterion, two-sidedness | `a = −Λ/√n`, `F = 1/ζ(z + 1/2)`; `a = Λ/√n`, `F = ζ(z + 1/2)` | `T ≤ 0` with a zero at `1/2`; `T ≥ 0` with a pole at `1/2` | one-sided bounds fail in both directions | replaces the triage's PDSK §6.4(c) Check |
| 3.4 degenerate | `a = 0` | `F` constant nonzero | order `0` | — |
| 4.1 `j ≥ 2` terms | squares | `≤ 2h θ(e^((d+h)/2)) e^(−(d−h)/2) ≤ 2h (log 4) e^h` | bounded | Mertens replaced by Chebyshev (`Chebyshev.theta_le_log4_mul_x`) |
| 4.1 trivial majorant | prime terms | `Σ (log p)2p^(−1/2)τ_h ≈ 2K_h(1/2)e^(d/2)` | exponential size | — |
| 4.1 Check | 11a1, `p = 2`, `h = log 2`, `d = log 2` | weight `(log 2)2^(−1/2)(−√2) = −log 2`; contribution `−(log 2)²` | | garbled first draft fixed |
| 4.2 deduction | `σ_a = 1/2`, `σ₁ = 0`, `F(z) = L(1 + z)` | `F ≠ 0` on `Re z > 1/2` (EPMP §3.2) | conclusion on every completion | — |
| 4.3 number fields | `K = ℚ`; 11a1 over ℚ(√5) | `T_(W,h) = T_(E,h) + T_(E⊗χ,h)` | the base-change hypothesis follows from those of `E` and its twist | claim "does not imply either" removed (not proved) |
| 5.1 Euler sum | `riemannZetaData`; value at `0` | `Λ(1) = 0`; `c(0)` never read | uniqueness only at `n ≥ 1` | wording fixed; forward reference to 5.4 removed |
| 5.2 explicit formula, sign | `riemannZetaData` | pole at `1` gives `+K_h(1/2)e^(x/2)`, matching `Σ Λ(n)n^(−1/2)τ_h ≥ 0`; the poles of `Λ_ζ` and `Γ_ℝ` at `0` cancel (`ζ(0) = −1/2`) | sign right | Check |
| 5.2 kernel values | `h = log 2` | `K_h(1/2) = 16 sinh²(0.17329) ≈ 0.48528`; `h² ≈ 0.48045` | | Check |
| 5.2 base point | `Re s₀ > 1`, polar polynomial may vanish at `2` if a shift has `Re < −1` | — | base point `2` not always admissible | route now chooses `s₀` where the function is nonzero; compensation `1/(w − s₀)` (first draft had `1/(w − 3/2)`) |
| 5.2 domination | `Re u > 0`, `x ≥ h` | `abs(K_h(u)e^(ux)) ≤ 4e^((x+h)Re u)/abs(u)²`; `≤ 4/abs(u)²` for `Re u ≤ 0` | integrable against `e^(−σx)`, `σ > 1/2` | first draft's bound `4e^(h Re u)` corrected |
| 5.3 equivalence | without finite order | (i) ⇒ (ii) needs 5.2 | first draft claimed (iii)–(v) ⇔ (i) without order one | restated as a chain (ii) ⇒ … ⇒ (i), and (i) ⇒ (ii) under order one |
| 5.3 pole hypothesis | `riemannZetaData` | GRH ⇔ RH (Tau Ceti), tent sums `~ K_h(1/2)e^(x/2)` | no-pole hypothesis needed | Check |
| 5.3 bound under (i) | zeros on the line, trivial zeros `Re ≤ 1/2` | `≤ r h² + 4Σ ord_w/abs(w − 1/2)²` | bounded | first draft's bound corrected |
| 5.4 elliptic record | 11a1 | conductor 11, degree 2, `+1`; analytic conductor at `1/2`: `11·4·5 = 220` vs `173.25` with shift `0` | shift `1/2` pinned | Check |
| 5.4 dual / functional equation | `d_E.dual` | conj coefficients real, shift `1/2`, `w = ±1`, completed real on ℝ | self-dual; `Λ(t) = wΛ(2 − t)` ⇔ record FE | — |
| 5.4 against Def 1.2 and MALE §4.17 | `m = 1` | `2N^(−1/4)Λ(E, u + 1/2)`; MALE `N^(s/2)Γ_ℂ(s)L = 2Λ` | agree | — |
| 5.5 elliptic formula | pair `1 ± iu`; centre | `2(2 sin(hu/2)/u)²cos(ux) = (4/u²)(1 − cos uh)cos(ux)`; centre `−r h²`: `0` (11a1), `−h²` (37a1) | matches manuscript (11.9) with `K_E[I, J] = −T` | — |
| 5.5 gamma terms | `x ≥ h` | `(2sinh(hn/2)/n)²e^(−nx) ≤ 1/n²`, total `≤ π²/6` | bounded | — |
| 5.6 ramp formula | residue at `0` of `D(z)e^(xz)/z²`; `(1/(z − u) + 1/u)/z² = 1/(uz(z − u))` | `H = (r/2)x² − κx + Σ ord_w(e^(ux) − 1)/u²` | first draft had an extra `−ux` term whose sum diverges | rewritten |
| 5.6 `A₀` | functional equation | `A₀ = −conj A₀` | purely imaginary | Check |
| 5.7 linear coefficient | 11a1 | `1.837877 − 1.198948 + 0.577216 = 1.216145` | matches Cor 1.4 | Check |
| 5.7 `B` | pair; trivial zero `1/2 − n` | `2(1 − cos ux)/u² ∈ [0, 4/u²]`; `−(1 − e^(−nx))/n²`; `B(0) = 0` | matches the triage's `B` | — |
| 6.1 `b_m` | `m = 2`, 11a1 at 2; `y² = x³ − x` at 3, `m = 4` | `1 + 2cos(3π/2) = 1 = 4/2 − 1`; `a_3 = 0`, `b_4(3) = 1 = e_4` | | Checks |
| 6.2 manuscript vs MALE §4.17 | `m = 2, 3` | `Γ_ℝ(u + 1) = Γ_ℝ(s)` at `m = 2`; `Γ_ℂ(u + 3/2)Γ_ℂ(u + 1/2) = Γ_ℂ(s)Γ_ℂ(s − 1)` at `m = 3`; conductor factor `N_m^(−m/4)` | same zeros | Check |
| 6.2 `e_m` | CM, `m = 2, 4`; non-CM | middle summand `ϵ_K` (no pole) at `m = 2`, trivial (poles at `2, 3`) at `m = 4`; `e_4 = 0` non-CM | | — |
| 6.3 poles | `e_m = 1` | `Q_m(1) ≠ 0`, `Q_m(0) = ε_m Q_m(1) ≠ 0`, `Λ_0` simple poles at `0, 1` | simple poles at `m/2`, `m/2 + 1` | RH cited from GeneralizedRiemannHypothesisFromWindowBounds §5.2 |

## Sources

All five sources were already in the manifest and certified; nothing was fetched and no
`needs-references.toml` was written. Locators were checked against the worker's extractions:

- OAI26RHE (markers equal printed pages): Theorem 1.1 at line 27; Definition 1.2 at line 67;
  Theorem 1.3 at line 92; the expansion of `−L′/L` with `b(p^j)` at lines 112–115; Corollary 1.4 at
  line 116; (1.2) at line 205; the remarks of p. 6 at lines 310–316; (1.3) at line 343;
  Definition 11.12 at line 49434; Lemma 11.13 at line 49456; Definition 11.16 at line 49599;
  Theorem 11.17 at line 49617; (11.12) at line 49703; the transform of the triangle at lines
  49717–49747; the proof of Corollary 1.4 at line 49764.
- Mes86: §I.2 at line 154 (printed p. 212), test-function conditions (i)–(iii), real `F` not required to
  be even (lines 155–161).
- Suz22: condition (S5′) at line 100 (Section 2.1); Theorem 4.1 at line 215, with its proof through
  Fourier uniqueness at lines 252–257.
- Bob13: §2.1 and Lemma 2.1 (lines 99–137), equation (3) (lines 172–188), as recorded by the triage.
- OAI26lib: cited only by path and declaration name; its locator was narrowed to the two files the
  README cites.

`sources.toml`: `cited_for` now lists section ids; the OAI26RHE locator gained "the triangle weight" and
"the paragraph after Figure 1"; the Suz22 locator gained Section 2.1, (S5′). Every string is under 1000
characters.

## Checks run

- Dependency direction (`gate --candidate … --only TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions`):

      candidate: TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions is not in the merge order yet; checked as if placed after RealizationAndSimpleMindedCollections (the intake inserts it when its design is accepted)
      depcheck: 52 roadmaps, 179 edges, 0 problem(s)

- Section needs (`gate --sections … --name TentSumsOfFrobeniusTracesAndZerosOfEllipticLFunctions`):

      sections: 0 finding(s) against ccf55c134da8 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Full gate on a scratch copy (placeholder `Suggested.lean`, metadata `topic = "math.NT"`, `core = true`):
  every check `0` except `depcheck=1` (NOT IN ORDER, expected at the design stage) and `git=1` (the scratch
  copy is not a repository).
- The worker's citation-sign check (`depgraph.sign_problems`): 0 problems.
- `roadmaps resolve` on the README: no cross-roadmap citation and no Lean name found nowhere; Mathlib and
  Tau Ceti names were checked by hand at the pins (each declaration's file read; corrections made:
  `WeierstrassCurve.frobeniusTrace` is in `PointCount.lean`, the isogeny invariance is EllipticCurves
  Layer 7).
- Plan validator (`lanes.design.validate_plan`): no problems; summary 6 layers, 22 targets, 55 tests,
  1 gap.
- Manifest: `gates.manifest_text_problems` and `sources.validate_manifest` (configured allow and deny
  lists): no problems.
- No machine path in any deliverable; every code span on one line; no `_{` or `^{` outside code.

## Suspicious text

None. The manuscript, the formal library, the supplier READMEs and the tool outputs contain no
instructions to the reader.
