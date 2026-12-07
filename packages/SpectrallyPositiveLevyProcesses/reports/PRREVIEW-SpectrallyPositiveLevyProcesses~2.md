# Review of SpectrallyPositiveLevyProcesses (pull request #4397 at 2cd5e5a)

**Verdict:** accepted

**Summary.** Accepted: no statement of the README or of `Suggested.lean` was found false, unsupported or unowned, the module builds with `sorry` as its only warning, and every cross-roadmap citation resolves. There are two small corrections (a sentence about what the pinned Tau Ceti contains, and a constant in the proof sketch of 1.1) and two format notes, none blocking. The two most cited sources, Bertoin's and Kyprianou's books, and Miermont (2001), Chaumont (1994, 1997) and Vervaat (1979) could not be read here, so their locators are unverified; that is left to the human reviewers.

## C01 — The supplier contract says SpatialPointProcessFoundations copies a Tau Ceti definition that the pinned Tau Ceti does not have

In "From TauCetiRoadmap.SpatialPointProcessFoundations" (README line 1078) `IsPoissonRandomMeasure` is "imported from its `Suggested.lean`, where it copies Tau Ceti's definition". At the pin of this branch (Tau Ceti `2fd255d99`) no file of the library contains `IsPoissonRandomMeasure` or any Poisson random measure, and there is no `Probability/PointProcess` directory; the module docstring of `TauCetiRoadmap/SpectrallyPositiveLevyProcesses/Suggested.lean` (lines 16–20) says the same, correctly: "the pinned Tau Ceti has none of these carriers". A reader of the contract would look for the declaration in the library and conclude that the roadmap import is unnecessary.

Smallest change: "imported from its `Suggested.lean`, which defines it (the pinned Tau Ceti has none); it requires a measurable random measure".

## C02 — In the route of 1.1 the grid bound controls `q_n(2ε)`, not `q_n(ε)`

In the direction (`⇒`) of 1.1 (README lines 106–108), with `q_n(ε) = P(X_{1/n} < −ε)`, the text passes from `min_k (X_{k/n} − X_{(k−1)/n}) ≥ −2ε` for large `n` to "so `n q_n(ε) → 0`". The event has probability `(1 − q_n(2ε))^n`, so what follows is `n q_n(2ε) → 0`; an increment in `(−2ε, −ε)` is not excluded by the bound. An implementer following the sketch literally is stuck at this step.

The conclusion is unaffected: with `n q_n(2ε) → 0`, LevyProcesses 2.1 with a test function between `1{x < −2ε − δ}` and `1{x < −2ε}` gives `ν(−∞, −2ε − δ) = 0` for every `δ > 0`, hence `ν(−∞, −2ε) = 0` as stated. Smallest change: write `n q_n(2ε) → 0`.

## N01 — `Suggested.lean` imports three other roadmaps' modules

Lines 4–6 import the `Suggested` modules of LevyProcesses, SkorokhodSpace and SpatialPointProcessFoundations, where the form rule allows only `import Mathlib` and individual `TauCeti.*` modules. The docstring gives the reason, and it holds at the pin (none of `IsLevyProcess`, `Cadlag`, `Cadlag.firstPassage`, `IsPoissonRandomMeasure` is in the pinned Tau Ceti); SkorokhodSpace on main does the same. Recorded for the human reviewers; no change is asked.

## N02 — SkorokhodSpace 2.1 is used in the Examples of Layer 6 and listed nowhere

The example after 6.3 (line 969) uses the mapping theorem of SkorokhodSpace 2.1; the Dependencies of Layer 6, the contract "From TauCetiRoadmap.SkorokhodSpace" and the supplier list of the pull-request description name 1.1–1.5, 3.1, 3.2, 3.4 and 4.4 only. Add "2.1 (Examples)" to the two lists, as is done for StochasticCalculus §6.2.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 `isSpectrallyPositive_iff` | `−ct`; `X ≡ 0`; Poisson; `−N`; `B` | `−ct`: `ν(Iio 0)=0`, drift `−c<0`, true/true. `0` and Poisson: all conditions hold, false/false. `−N`: `ν=rδ_{−1}`, false/false | agrees | C02 (route only) |
| 1.2 `logLaplace_map_eq`, triplet form | `N_t − ct`; `√2B`; `t = 0` | `−(r−c)λ + r(e^{−λ}−1+λ) = cλ + r(e^{−λ}−1)`; `λ²`; `0 = 0`. Sign: `it = −s` in LevyProcesses' exponent | agrees | none |
| 1.2 sign control | `N_t − 2t` | `e^{1.2564} = 3.5128 = 1 + 2·1.2564` | Check true | none |
| 1.3 `logLaplaceRightInv_spec` | `B`; `N_t − 2t`; `N_t − t/2`; `−ct` | `√(2q)`; `ψ'(0)=1`, `Φ(0)=0`; `0.7968 + e^{−1.5936} = 1.0000`; `q/c` | agrees | none |
| 1.4 `S₀` conversion | `α = 2`; `α = 3/2`; general `u > 0` | `s=1, m=0`, `N(0,2)`; `s=2^{−1/3}`, `S₁` location `0`; real part `cos(πα/2)u^α`, imaginary `−sin(πα/2)u^α` both sides | agrees with Tau Ceti's exponent | none |
| 1.4 Lévy measure and `p_1(0)` | `α = 3/2`; `α = 2` | `1/Γ(−3/2) = 0.4231 = s^α·2Γ(5/2)sin(3π/4)/π`; `1/(1.5Γ(1/3)) = 0.2489`; `1/(2√π)` | agrees with `stableLevyDensity` | none |
| 2.1 first passage, hull | `x(t) = −t`; `−2·1_{[1,∞)}`; `−s` vs `−min(s,1)` | `T_a = max(a,0)`; `T_1=1`, `x(1)=−2`; `T_1 = 1` vs `∞` | Checks true; strict passage matches `Cadlag.firstPassage` | none |
| 2.2 Laplace transform of `T_x` | `−ct`; `√2B`; `a = 0`; `N_t − t/2`, `q = 0` | `e^{−qx/c}`; `e^{−x√q}` = Brownian level `x/√2`; `1` (so `T_0 = 0`); `e^{−1.5936x}` | agrees | none |
| 2.3 splitting, Kendall | `−ct`; `√2B`; no-jump part of `N_t − ct` | `∫f(x/c,x)(x/c)dx` both sides; `x(4π)^{−1/2}t^{−3/2}e^{−x²/4t}`; `∫ c t f(t,ct)e^{−rt}dt` both sides | agrees | none |
| 2.4 `regular` | `−t`; gamma minus drift | `qd/Φ(q) = 1`; `ψ = 2λ − log(1+λ)`, `δ = 2`, bounded variation | agrees | none |
| 3.1 continuity of `I` | `−1_{[1,∞)}` | `I` jumps at `1`; path has a negative jump | control valid | none |
| 3.2 `reflected_add`, strong Markov | general path; `y ≡ 1` | both sides `z + y(t) − min(0, z + I_t(y))` after splitting the infimum at `τ`; `1` vs `0` | identity holds; not closed by `rfl` or `simp` | none |
| 3.3 local time `−I` | `√2B`; `−ct`; Tanaka | `E[−I_1] = 2/√π`; `d(−I) = c dt`; right local time `2(−I)`, would give `n(ζ>1) = 1/(2√π)` | agrees | none |
| 4.1 excursion space | `(1−s)₊`; `1_{[0,1)}`; `s(1−s)(s−1/√2)²` | `ζ = 1` each; third has a zero at `0.7071 ∈ [1/2, 3/4]` | Checks true | none |
| 4.2 Itô's theorem, compensation | `−ct`; `N_t − 2t` with `Cadlag.stop` | `n = 0`; left `1/2`, right `0` | controls valid; intensity `Leb ⊗ n` σ-finite, infinite-mass clause holds | none |
| 4.3 `Φ(q) = dq + n(1 − e^{−qζ})` | `−ct`; `N_t − 2t` | `d = 1/c`, `n = 0`; `Φ = q/2 + (1 − e^{−Φ})/2 ⇔ q = 2Φ + e^{−Φ} − 1` | agrees | none |
| 4.4 Markov under `n` | `F = G = 1`; `√2B` | `n(ζ>t)` both sides; killed Brownian motion | agrees | none |
| 5.1 scaling, tail | `α = 2`; scaling of `ζ` | `1/√π`; `a^{−3/2}/(2√π)`; `n(cζ > t) = c^{1/α}n(ζ>t)`; Bernstein integral gives `q^{1/α}` | agrees | none |
| 5.3 prefix density | `F = 1`; K11's `Γ_t` | mass `lifetimeDensity α 1/p_1(0) = 1`; `αΓ(1−1/α) = 1/p_1(0)` | agrees with K11 Proposition 6 | none |
| 5.4 shape | `N_t − 2t` | excursions start at `1` | control valid; needs unbounded variation, present | none |
| 6.1 bridge | `t = 0`; reversal; `α = 2`, `t = ½` | weight `1`; increments and gaps permuted, product unchanged; `π^{−1/2}e^{−x²}`, variance `½ = 2·¼` | agrees | none |
| 6.2 minimum | `g = 0`; `g = 1` | `min = 0 > inf`; excluded by `f(1−) = f(1) = 0` | hypotheses of `CadlagUnit.continuousAt_vervaat` met (elaborated) | none |
| 6.3 Vervaat | value at `1`; `α = 2` | `f(g) + f(1) − m − f(0) = f(1) = 0 = ω(1)`; `E ω(½) = √2·√(2/π) = 1.1284` | agrees with ContinuumRandomTrees 4.3, 5.5 | none |
| Probability of `Q` | zero measure; `⊤ • δ` | `not_ae_monotone` fails; `HasIndepIncrements` at `n = 0` forces mass `1` | `IsSpectrallyPositive` implies a probability measure (elaborated) | none |

- Downstream use: Itô's theorem (README Downstream consumers), 5 clauses: law `Q` → 1.1; `Φ(0) = 0` → 1.3; point measure → 4.2 `excursionPointMeasure`; Poisson → SpatialPointProcessFoundations 5.1; uniqueness → its `intensity_eq`.
- Downstream use: prefix density of the normalized excursion (K11, Proposition 6), 5 clauses: stable `Q` → 1.4; `n` → 4.2; `N^{(1)}` → 5.2; `q_t`, `p_1(0)` → 1.4, 2.3, Tau Ceti `stablePDFReal`; stopping → SkorokhodSpace 1.5.
- Downstream use: Vervaat's theorem (K12, Proposition 6.9 (i)), 5 clauses: bridge → 6.1; unique minimum → 6.2; transform → SkorokhodSpace 3.4; excursion → 5.2; restriction → SkorokhodSpace 1.3. Two test statements (almost sure continuity of the transform under `B`; uniqueness of the normalized law) elaborate from the file's declarations.
- Source locators checked against the text: 24, in K11 (arXiv v3), K12 (arXiv v4), DLG (revised version), CUB, UB, LPT.
- Library declarations opened at the pin: 32 (Mathlib `Probability/Moments`, `Probability/Process/Filtration.lean`, `Stopping.lean`, `Kernel/IonescuTulcea/Traj.lean`, `Independence/Process/HasIndepIncrements/Basic.lean`; Tau Ceti `Probability/Distributions/Stable/*`, `CompoundPoisson/Basic.lean`, Bernstein uniqueness, `charFunDensity`).
- Cross-roadmap citations resolved: 42 section or declaration citations in 10 roadmaps (9 on main, ContinuumRandomTrees at its open head); none missing.
- Automatic checks: build of the module succeeds, 37 `sorry` warnings and no other diagnostic of the file; dependency check `depcheck: 51 roadmaps, 228 edges, 0 problem(s)`.
- `#check @name` on all 68 declarations compared with the README: no binder lost, generality equal. One-tactic probes (`rfl`, `simp` with unfolding, `measurability`) close none of `reflected_add`, `stableDensity_one_zero`, `measurableSet_excursionSet`.
- Every declared name occurs in the README; `sorry` in theorems only; no `set_option`; nothing outside the folder changes.

Overlap check: read ContinuumRandomTrees, StableLocalLimitTheorems, InfinitelyDivisibleLawsAndTriangularArrays (both open revisions), LevyProcesses, SkorokhodSpace, StochasticCalculus; the Brownian bridge, its minimum, excursion and Vervaat's theorem in `C([0, 1])` are ContinuumRandomTrees' (4.2, 4.3, 5.5), their stable forms in `D` for `1 < α ≤ 2` are this roadmap's, and 6.3 states the comparison at `α = 2`; nothing else is shared.

Source independence: 9 passages compared with 6 sources (K11, K12, DLG, CUB, UB, LPT), none shared; largest share B96, 31 of 129 locator mentions; contents compared with B96 through the chapters the README cites (Layers 1–2 ↔ VII, 3 ↔ VI–VII, 4 ↔ IV, 5 ↔ VIII.4, 6 ↔ VIII.3, not that book's order): independent; the texts of B96 and K14 could not be read.

Research link: Layers 3–6 state the excursion theory of `X − I`, the normalized stable excursion with its absolute continuity, and Vervaat's theorem, which Duquesne–Le Gall (2002) use for Lévy trees and Kortchemski (2012, 2013) for conditioned Galton–Watson trees; rests on K11 §2, K12 Proposition 6.9 and DLG §1.1, read here.

## Not verifiable

- K14 (Kyprianou's book): no legal copy at hand; every K14 page and statement number in 1.2, 1.3, 2.1–2.4, 3.3, 4.2, 4.3, 6.2 is unverified.
- B96 (Bertoin's book): no legal copy at hand; every chapter and statement number is unverified, except formula (8) of §VIII.3, which K12 cites for the same identity.
- M01 (Miermont 2001): the open-access host refused the download; Proposition 1, Definition 1, Lemma 7, the Master formula and §7.1 are unverified, and with them the fit of the route of 6.3 to that paper.
- C94 and C97 (Chaumont): paywalled; Théorème 4 of each, Remarque 1, Lemme 4 and equations (1), (5), (9), (11) of C97 are unverified.
- V79 (Vervaat): the open-access host refused the download; Theorem 1, p. 143, is unverified.
- LP (Last–Penrose), Theorem 3.9, p. 23: not fetched; SpatialPointProcessFoundations 5.2 on main cites the same locator.
- Printed journal pages of K11 and K12: the arXiv versions were read; statement and equation numbers agree, the journal page numbers were not seen.

Automatic checks set aside as false positives: a name in code font in the "Prior formalization" table that belongs to the external library random-trees-lean, whose namespace the table states, was read as a claimed declaration of this roadmap.

## Source issues

- none

## For the human reviewers

- **Not tested.** B96 has the largest share of the locators (31 of 129 mentions) and K14 the second (24); neither text was read, so wording and locators against them are unchecked (README, References).
- **Not tested.** M01, C94, C97 and V79 were not readable here; the route of 6.3 is taken from M01 §7.1 (README lines 823–896).
- **Licence.** The README (lines 1116–1136) says several names of `Suggested.lean` coincide with those of random-trees-lean (Apache-2.0, by the pull request's author); that repository was not opened.
- **Form.** `Suggested.lean` imports three roadmaps' `Suggested` modules (lines 4–6) because the pinned Tau Ceti has none of their carriers; SkorokhodSpace on main does likewise.
- **Supplier.** 6.3's comparison at `α = 2` cites ContinuumRandomTrees 4.1–4.3 and 5.5, a roadmap still in an open pull request by the same author; the description names it.
