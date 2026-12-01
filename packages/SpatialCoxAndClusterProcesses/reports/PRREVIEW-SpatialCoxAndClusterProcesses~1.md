# Review of SpatialCoxAndClusterProcesses (pull request #3389 at e8de485)

**Verdict:** needs changes

**Summary.** Changes are needed on one point: the ergodicity results of 3.5 (mixing of a stationary Gaussian field with decaying covariance, and mixing and ergodicity of a stationary log-Gaussian Cox process) are statable at the pins but `Suggested.lean` states neither, so nothing in the acceptance test covers them. Every stated theorem, formula and Check that I recomputed came out as written, and the Last–Penrose locators agree with the text; the other ten sources could not be read legally here. There are two small corrections and three format notes, none blocking, and four points are left for the human reviewers (the overlap with the open PointProcesses proposal, a licence, and the unread sources).

## R01 (P2) — The two results of 3.5 are statable at the pins, but `Suggested.lean` states neither and its docstring says they cannot be stated without an uncopied class

The ergodicity of a stationary log-Gaussian Cox process is the end result of Layer 3 (the Summary lists it, and it is the theorem cited from Møller–Syversveen–Waagepetersen). It does not follow from any declaration of the file: `mixing_iff_of_isCoxOnWindows` transfers mixing from the director, but the mixing of the director comes from the Gaussian-field statement and the Riemann-sum step, neither of which is stated in Lean. An implementer who proves every declaration of `Suggested.lean` has therefore proved nothing of 3.5.

The module docstring (lines 54–57) gives as the reason that the Gaussian statement is "about the mixing class of ClassicalErgodicTheory §1.3, not copied". The same file already writes that limit out by hand in `mixing_iff_of_isCoxOnWindows`, and both results of 3.5 can be written the same way. I added the two statements below to a copy of the file and elaborated it at the pins: no error, and `sorry` the only warning.

- Gaussian fields: for `1 ≤ d`, `Y : E d → Ω → ℝ` with measurable coordinates, `IsGaussianProcess Y P`, `IsStrictlyStationary Y P` and `Tendsto (fun h => cov[Y h, Y 0; P]) (cocompact (E d)) (𝓝 0)`, and measurable `A B : Set (E d → ℝ)`, the function `h ↦ P.real {ω | (fun t => Y t ω) ∈ A ∧ (fun t => Y (t + h) ω) ∈ B}` tends along `cocompact (E d)` to the product of the two probabilities.
- Log-Gaussian Cox processes: for `1 ≤ d`, `IsCoxOnWindows P Λ N`, `Measurable (uncurry Y)`, `IsGaussianProcess Y P`, `IsSecondOrderStationary Y P`, `Tendsto (stationaryCov Y P) (cocompact (E d)) (𝓝 0)` and `Λ = exp(Y) · volume` almost surely, the mixing limit for `P.map N` exactly as in `mixing_iff_of_isCoxOnWindows`, together with Mathlib's `ErgodicVAdd (E d) (PointMeasure (E d)) (P.map N)`.

The smallest change is to add these two declarations under Layer 3 (with Lean names in the two bullets of 3.5) and to drop the two clauses of the docstring that give them as not stated.

## C01 — `logGaussianCox_parameters_injective` is algebra on real variables and mentions none of the roadmap's objects

The statement (lines 556–565 of `Suggested.lean`) quantifies over reals `μ μ' σsq σsq'` and functions `r r' : E d → ℝ`, and its four-line proof is injectivity of `exp` and a cancellation. No Cox process, Gaussian field or product density appears, so as a target it asks an implementer for nothing; the substance of identifiability is `map_eq_of_logGaussianCox`, which is stated. Since it is kept on purpose, the smallest repair is to mark it in its docstring and in the bullet of 3.2 as a sanity check of the parametrisation `(μ, σ², r) ↦ (ρ, g)` rather than a headline.

## C02 — The Summary and the scope boundary describe "the PointProcesses roadmap" as an existing roadmap, but main has none of that name

"The PointProcesses roadmap states Cox processes in a joint-law form" (line 39) and "The PointProcesses roadmap states, in its layer on Cox processes, …" (line 783) are counted among the "Four other roadmaps" nearest to this one, without a link. That text is an open proposal by another author, not a roadmap on main, and the project does not cite it; a reader of the merged README looks for it and finds nothing. The boundary itself is sound and can be said by object: this roadmap owns the window form, the joint-law form with the Poisson kernel, and Poisson cluster processes with point-measure clusters, on the carriers of SpatialPointProcessFoundations, which itself lists Cox and Poisson cluster processes as outside its scope. Would you state the boundary that way in both places (three nearest roadmaps, not four) and keep the comparison with the open proposal in the pull-request description, where it already is?

## N01 — The last section header of `Suggested.lean` has no declaration under it

`/-! ## Upstream names used in the README -/` (line 851) is followed only by `#check` lines; a plain comment, or no header, would do.

## N02 — "needed for the first parameter only" in 3.2 can be read as the mean

In the identifiability bullet (line 437), the sentence means that positivity is assumed of the first variance and not of the second. "is assumed of the first variance only" says so.

## N03 — Most subsections of Layers 2–5 have no *Needs:* line

Sections 2.1–2.4, 3.1–3.5, 4.2–4.3, 5.1, 5.3 and 5.4 name their inputs only inside the routes (for example ClassicalErgodicTheory §1.3 in 3.5, SecondOrderRandomFields §§1.2 and 3.2 in 3.2, SpatialPointProcessFoundations §3.2 in 3.4). A line per subsection would let an implementer see the supplier edges without reading each route.

## Questions for the author

- The README corrects four printed formulas: the sign in CSKM (5.40), the reading of CSKM (5.8), the numerator of D (6.11), and the bound of MW §5.6.2. The corrected values are right (I recomputed 1.0000 against 0.0083 in 2.3, 1.4608 against 1.1008 in 2.2, and 0.6476 < 0.7165 in 3.2), but I could not open any of the three books to confirm what they print. Do the cited editions print them as the Checks say?

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 1.1 `IsCoxOnWindows`, joint clause | n = 0; Λ = X·Leb, X ~ Gamma(2, scale 1.5), C = {X ≤ 1}, k = 0 | n = 0: P(Λ∈C) both sides; independent copy: 0.02309 vs 0.07941 | definition excludes the independent model |
| 1.1 `exists_poissonPointKernel` | λ = 0; atom; empty S | count on ∅ has law δ₀, so each κ(λ) has mass 1; atom gives multiple point, allowed by carrier | sound |
| 1.1 Laplace functional, void probability | Gamma(2, 1.5): f = ∞·1_B and f = 0.7·1_[0,1]; Λ(B) = ∞ | 2.5⁻² = 0.16; (1 + 1.5(1 − e^−0.7))⁻² = 0.32463; `expNeg ∞ = 0` | matches Checks |
| 1.1 identifiability (LP Thm 13.7, p. 131) | equal intensity 3, different directors | Var N[0,1] = 3 vs 3 + 4.5 = 7.5 | source states the iff as written |
| 1.2 Product densities (sample) | n = 0; n = 1, 2 mixed Poisson | n = 0: dirac = pi over Fin 0, density 1; g = 13.5/9 = 1.5; LP (13.10), p. 131 | sound |
| 1.2 `pairCorrelationOf` | ρ(x) = 0 with ρ₂ = 1; ρ₂ = 0 = ρρ | 0 vs bare quotient ∞; 0·∞ = 0 in `ℝ≥0∞` | convention as stated |
| 1.3 Second moments (sample) | A = B; N(A) = ∞, N(B) = 0; u = 1, u = x | 𝔼N² = 𝔼Λ + 𝔼Λ²; ∞·0 = 0 both sides; 7.5; 1 + 1.125 = 2.125 | matches LP Prop 13.6, p. 130 |
| 1.5 stationarity, mixing, Palm (sample) | d = 0; mixed Poisson Gamma(2, 1.5) | `cocompact (E 0) = ⊥`, both sides hold; 𝔼e^−2X = 0.0625 vs 0.16² = 0.0256; 13.5/3 = 4.5 | sound; LP (13.7), p. 130 |
| 2.1 Reweighted fields (sample) | R = exp(Y − σ²/2), c = 0.45; x = y | 𝔼R(x)R(y) = 1 + cov; e^0.45 = 1.5683; `![x,y]` gives x − y | sound |
| 2.2 χ² (sample) | k = 0; m = (0.7, −0.4), σ = (1.1, 0.9), corr 0.6; μ = 0.5, σ² = 1, r = 0.4 | 0 = 0; 2c(c + 2mm′) = 0.0404; ρ₂/ρ² = 2.2825/1.5625 = 1.4608 | Isserlis identity rederived, sound |
| 2.3 Two-phase | p = 0.3, λ = (5, 1), C = p² and C = p | 4.84/4.84 = 1; 8.2/4.84 = 1.6942; minus sign gives 0.04/4.84 = 0.0083 | sound |
| 2.4 Mixed Poisson (sample) | Gamma a = 2; log-normal | 1 + 1/a = 1.5; e^σ² | sound (Jensen) |
| 3.1 LGCP densities (sample) | n = 1; n = 3 with the given matrix | e^0.7 = 2.0138; exponent 0.9 + 2.25, e^3.15 = 23.336064580943; i<j only loses e^1.2 = 3.3201 | sound |
| 3.2 Stationary form, identifiability (sample) | n = 3; r(0) ≠ 1 pair; sinc, σ² = 2, d = 3 | same 23.336…; both pairs give μ + σ²/2 and σ²r; e^−0.4344 = 0.6476 between 0.5134 and 0.7165 | sound |
| 3.2 `map_eq_of_logGaussianCox` | x = y in the second hypothesis | variances equal, then means; integrals determined by finite-dimensional laws via random sampling points | sound |
| 3.3 Stationarity iff | d = 0; Y plus a function on a null set | both sides hold on a point; Λ unchanged, mean not constant | continuity hypothesis needed and present |
| 3.4 Tilting | c = 0; one coordinate | 𝔼e^Y = e^(m + v/2), so Q has mass 1; mean shifts by c(·, t₀) | sound |
| 3.5 Ergodicity (sample; R01) | r(h) = e^−3; r ≡ 1; d = 0 | 1/4 + arcsin(0.049787)/2π = 0.25793; 1/2; trivial filter | sound; statable (elaborated, see R01) |
| 4.1 Shot-noise moments (sample) | rate 3, Exp(1) weights, σ = 0.4; n = 0; ζ not σ-finite (first moment) | 3; 9 + 3.6763 = 12.6763; three-point 65.5018; one empty `Finpartition`, 1 = 1; intensity = ζ by the infinite clause | sound; LP Prop 12.6, p. 116 at nᵢ = 1 |
| 4.2 Product densities, Laplace functional (sample) | κ = 4, α = 3, σ = 0.15 on [0,1] | void 0.009459; variance 12 + 36·0.83074 = 41.9068; mean 12 | sound |
| 4.3 Stationary case | G-measure κ = 2, τ = 1.5, α = −0.5 and 0.4; ∫γ dχ = ∞ | (1 − α)/(κτ^α) = 0.91856, 0.25508; both sides ∞·volume | sound |
| 5.1 Neyman–Scott (sample) | κ = 0; κ = 4, α = 3 | 0·(1 + ∞·c) = 0 in `ℝ≥0∞`; (ακ)² + α²κ∫kk | sound |
| 5.2 Cluster processes (sample) | one-point, double-point clusters; Bin(4, ½); Poisson(3); S empty | Λ⊗Λ; 2·1.7 + 4·1.7² = 14.96; 17.9689 (24.6149 with 𝔼S²); 0.052686; 0.030128; only measure 0 | sound; s-finite Laplace case checked on the {0, ∞} part |
| 5.3 Thomas (sample) | σ = 0 with d = 0 and d ≥ 1; d = 2, σ = 0.1, h = 0.07; κ = 0 | 1 = 1; 0 = 0; 7.0403, g = 2.4081; wrong variance 12.457; real 0·(1 + x/0) = 0 | sound |
| 5.4 Matérn, lens (sample) | R ≤ 0; r = 0; r = 2R; R = 0.5, r = 0.6; d = 0 | ∞·0 = 0 and 0/0 = 0; πR²; 0; 0.223648; density 1.366834; g(0) = 1.25465 | sound |
| C01 `logGaussianCox_parameters_injective` | read the proof | `exp` injective at h = 0, then cancel σ² | true; no roadmap object in the statement |

- Source locators checked against the text: 14, all in LP (Lemma 13.4, Definition 13.5, (13.3)–(13.5), p. 129; construction, (13.7), Proposition 13.6, (13.8), p. 130; (13.10), Theorem 13.7, (13.11), Theorem 13.8, p. 131; Theorem 13.11, p. 133; Exercises 13.4 and 13.8, pp. 134–135; Proposition 12.6, (12.15), p. 116): all agree (LP lines 5138–5148, 5752–5864, 5950, 5991, 6012–6021).
- Library declarations opened at the pin: `ProbabilityTheory.IsGaussianProcess` (Mathlib/Probability/Distributions/Gaussian/IsGaussianProcess/Def.lean), `poissonMeasure`, `withDensity_eq_iff_of_sigmaFinite`, `VAddInvariantMeasure`, `ErgodicVAdd`, `Finpartition`; the pinned Tau Ceti has no `IsPoissonRandomMeasure`, `laplaceFunctional` or `IsIntegerValued`, and neither library has Cox, shot-noise or cluster processes.
- Cross-roadmap citations resolved on main: SpatialPointProcessFoundations §§1.1, 1.2, 2.1, 2.2, 3.2, 4.1, 4.2, 5.1, 5.2, 5.3, 6.2, 6.3, 7.1, 7.4; SecondOrderRandomFields §§1.1, 1.2, 1.3, 3.2; ClassicalErgodicTheory §1.3: each exists and states what is consumed. The 20 named local copies and 8 instances were compared with the suppliers' `Suggested.lean`: identical bodies.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (35). `#check @name` for all 62 declarations on a copy: every signature keeps its hypotheses (`IsProbabilityMeasure P`, `SigmaFinite`, the standing assumptions on `S`); nothing changed. One-tactic probe by reading: no sorried theorem restates a definition or follows from one library lemma.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; the three suppliers are on main.
- Pull-request text: 50 headlines, 36 with a Lean name, 35 `sorry`, the pins and the supplier list all agree with the head; no sentence contradicted.
- Automatic checks: two flagged; one became C02 (with one hit set aside, below), the other N01.
- Overlap check: read SpatialPointProcessFoundations, SecondOrderRandomFields, PointProcesses (open), ShotNoiseAndCampbellTheorem (open), DeterminantalPointProcesses (open), FiniteGibbsPointProcesses (open); Cox processes and Poisson cluster processes are also stated by the open PointProcesses proposal (its Layers 9 and 6), which the project does not cite, so this roadmap is the owner on the carriers of SpatialPointProcessFoundations (which places both outside its scope); the shot-noise mean and covariance of ShotNoiseAndCampbellTheorem are for its own line model built from exponential gaps and it disclaims shot-noise Cox processes; nothing else shared. No declaration shares a fully qualified name with another roadmap.

Source independence: 8 passages compared with 1 source (LP), none shared (longest common run about 7 words, in the measurability route of the Poisson kernel); largest share MW, about 26 of about 105 locators; contents not compared with MW, whose text and table of contents could not be read; against LP's Chapter 13 the layers are independent (only parts of Layer 1 draw on it).

Research link: Layer 3 states the product densities, stationarity and ergodicity theorems of Møller, Syversveen and Waagepetersen (1998) for log-Gaussian Cox processes; Layers 2, 4 and 5 give the pair correlations that Møller and Waagepetersen (2007) fit by minimum contrast; Layer 1 is the Cox theory of Last and Penrose (2018), Chapter 13. Rests on the README's citations and on LP as read.

## Not verifiable

- MW (Møller–Waagepetersen 2004): no legal copy found (publisher page only); all MW locators, and the printed bound of §5.6.2, unchecked.
- MSW (Scand. J. Statist. 1998): publisher page refused access; Theorems 1 and 3 and pp. 456–460 unchecked.
- MW07 (Scand. J. Statist. 2007): publisher page refused access; (11)–(13), pp. 650–652 unchecked.
- DVJ1: no legal copy; Proposition 6.2.II, Definition 6.3.I, Proposition 6.3.III unchecked.
- DVJ2: paywalled, cited by locator alone; Example 12.1(c), Propositions 12.3.VI, 12.3.VII, 12.3.IX unchecked.
- K (Kallenberg 2017): paywalled, cited by locator alone; Theorem 6.27(iv), p. 243 unchecked.
- CSKM: no legal copy; all locators and the printed forms of (5.8) and (5.40) unchecked.
- vL: no legal copy; Theorems 4.6, 4.7, Definition 4.13, Example 4.16 unchecked.
- IPSS: publisher page refused access; (6.3.2), (6.3.6), pp. 375–377 unchecked.
- D (Diggle 2014): no legal copy; (6.3), (6.9)–(6.11) and the printed numerator of (6.11) unchecked.

Automatic checks set aside as false positives: one of the three hits on the name of a roadmap the project does not cite is a directory name inside a file path of the external lean-MSSS repository (Prior formalization), not a mention of that roadmap.

## Source issues

- none

## For the human reviewers

- Scope/ownership: the open PointProcesses proposal (#417) also states Cox processes (joint-law form, its Layer 9) and Poisson cluster processes (its Layer 6); this roadmap's 1.1 proves the two Cox forms equivalent. Which form the library treats as primary is undecided.
- Licence: `logGaussianCox_parameters_injective` is, by the README's Prior formalization section, proved again from the author's lean-MSSS repository (`MSSS/PointProcesses/Cox.lean`, commit 6826ba2); I did not read that repository's licence.
- Not tested: MW has the largest share of the locators (about 26 of about 105); its text and table of contents could not be read, so wording and arrangement were not compared with it.
- Sources: ten of the eleven cited works (all but Last–Penrose, read from an author's page) had no legal copy here; their locators, about 85% of the total, are unverified.
