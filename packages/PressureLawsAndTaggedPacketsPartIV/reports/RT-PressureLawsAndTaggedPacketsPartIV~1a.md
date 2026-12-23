<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44102#issuecomment-8009505425 -->
Red team round 1 pass a (claude) of c10d5f7

Verdict: accepted

**Source independence:** 16 passages compared with 2 sources (7 of OAI26RHE, 9 files of OAI26lib), none shared beyond what the mathematics forces; largest share OAI26lib, 166 of 175 locators; contents compared with OAI26lib (its folders Flow, DeskTheory, Analytic, Rectangle/Probe, Apex/Wind) and with OAI26RHE §§3.4.18–3.4.34, 3.5, 3.9: independent (Layer 3 draws on three folders, DeskTheory is split over Layers 2 and 3, and the order laws → harvest and rebates → coupons → sectors is forced by the needs lines of 3.6, 3.7, 4.9, 4.12 and 5.11).

**Research link:** The roadmap restates the instances of the pressure laws, harvest, rebates and Gaussian coupons that OpenAI (2026), the manuscript OAI26RHE and its formal library, use toward the Riemann hypothesis for elliptic L-functions; it applies the prime number theorem, simultaneous Dirichlet approximation and the multivariate t law. Rests on the README's Summary and on OAI26RHE §§3.4, 3.5, 3.9.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26RHE and OAI26lib (openai/math, unrefereed; read at commit 25d68c0, folders RankCircuits and EllipticRank/Apex/Wind, which carry every headline). Field: number theory and probability, mathematics. The author of the sources is OpenAI; no name matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and two format notes, none blocking. Every line of
`packages/PressureLawsAndTaggedPacketsPartIV/README.md` (674 lines), of `Suggested.lean` (155 lines) and of the
two supplier additions was read. No stated result was found false, no supplier citation fails, and the
filed text is carried without a departure.

Source independence: 16 passages compared with 2 sources (7 of OAI26RHE, 9 files of OAI26lib), none shared beyond what the mathematics forces; largest share OAI26lib, 166 of 175 locators; contents compared with OAI26lib (its folders Flow, DeskTheory, Analytic, Rectangle/Probe, Apex/Wind) and with OAI26RHE §§3.4.18–3.4.34, 3.5, 3.9: independent (Layer 3 draws on three folders, DeskTheory is split over Layers 2 and 3, and the order laws → harvest and rebates → coupons → sectors is forced by the needs lines of 3.6, 3.7, 4.9, 4.12 and 5.11).

Research link: The roadmap restates the instances of the pressure laws, harvest, rebates and Gaussian coupons that OpenAI (2026), the manuscript OAI26RHE and its formal library, use toward the Riemann hypothesis for elliptic L-functions; it applies the prime number theorem, simultaneous Dirichlet approximation and the multivariate t law. Rests on the README's Summary and on OAI26RHE §§3.4, 3.5, 3.9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance and fit for OAI26RHE and OAI26lib (openai/math, unrefereed; read at commit 25d68c0, folders RankCircuits and EllipticRank/Apex/Wind, which carry every headline). Field: number theory and probability, mathematics. The author of the sources is OpenAI; no name matches the pull request's author.

## Small corrections

## C01 — The supplier contracts say that two comparisons are made in 5.10 and one in 4.8, and those sections do not contain them

A reader sent to 5.10 for the comparison with the far-point limit, or to 4.8 for the comparison with
lattice-point counts, finds nothing there. In `### From TauCetiRoadmap.ArithmeticTensorProductFormula and
ArithmeticTensorProductFormulaPartII` the entry for §1.2(c) ends "is compared in 5.10" (line 644), and
`### Compared only` attaches SpectralPointsOfPlacedTensors §8.1 to 5.10 and
GeometryOfNumbersAndQuadraticArithmetic §4.1 to 4.8 (line 669). Section 5.10 (lines 462–514) never names
ArithmeticTensorProductFormula §1.2(c) or SpectralPointsOfPlacedTensors §8.1, and 4.8 (lines 368–399) never
names GeometryOfNumbersAndQuadraticArithmetic §4.1 or SieveMethodsAndPrimePatterns §0.11a; the only places
that make these comparisons are the Scope paragraph (lines 573 and 575) and the contract of
LowRankRandomizedAndTensorApproximation §3.6 (line 665). The other three comparisons are where the contracts
say (ExplicitPrimeCounting Layer 7 and AnalyticNumberTheoryPartI §0.8 in 3.4, ConvexAnalysisAndDuality §1.4
in 5.11). Smallest change: one sentence "Compared, not used" in the route of 5.10(e) and one in 4.8, as 3.4
has; or replace "(5.10)" and "(4.8)" in the two contract lines by "(Scope and ownership)".

## C02 — "Its case N = {e} is the far-point limit of ArithmeticTensorProductFormula §1.2(c)" holds as written only for sets that contain 0

The sentence stands in the Scope paragraph (line 573) and in the contract of
LowRankRandomizedAndTensorApproximation §3.6 (line 665). ArithmeticTensorProductFormula §1.2(c), second
clause, is W(S ∪ {J·e}) − J → W(S)/2 for every nonempty finite S orthogonal to the unit vector e. The case
N = {e}, U = {0}, U′ = S ∪ {0} of §3.6 gives, after the factor √(2π), W(S ∪ {0} ∪ {t·e}) − t → W(S ∪ {0})/2:
the far-point limit for S ∪ {0}, as the Check of the addition and the filed text ("for 0 ∈ S") both say. For
S without 0 one takes U = {s₀} with s₀ ∈ S and U′ = S, and needs besides
W({t·e, s₀}) = √(t² + ‖s₀‖²) = t + o(1); computed: ∫_C ⟨s₀, q⟩ dγ = 0 on the half-space C, and
∫_C h_S dγ = W(S)/(2√(2π)). So the statement is true as "follows from the case N = {e}", and is the case
itself only for 0 ∈ S. Smallest change: "Its case N = {e}, U = {0} is the far-point limit of
ArithmeticTensorProductFormula §1.2(c) for sets containing 0" in both places.

## C03 — The needs line of 2.2 does not list the sections that define the tests and contexts its definitions use

"The setup of a kit" (line 121) defines the cost "of a context c with starts s and test t", and "Labs and
kits" (line 119) uses probes and tapes of a port family: tests and reads are PressureLawsAndTaggedPackets
§1.6 and contexts its §1.7. The needs line of 2.2 (line 150) and the Layer 2 Dependencies (line 220) list
§§1.1, 1.5, 1.8, 1.9 and 2.1 only; the two sections are reached through §1.8, whose own needs line cites
§1.7. An implementer loses nothing mathematically; the edge is only implicit. Would read better as
"PressureLawsAndTaggedPackets §§1.1, 1.5, 1.6, 1.7, 1.8, 1.9 and 2.1", as the needs line of 1.1 writes it.

## Format notes

## N01 — In the unit added to LowRankRandomizedAndTensorApproximation, the needs line names `stdGaussian` without its namespace

`additions/width-increment-cone.md`, needs line: `stdGaussian` beside `ProbabilityTheory.stdGaussian_map`.
Write `ProbabilityTheory.stdGaussian`, as the README of this roadmap does.

## N02 — The comparison of 3.6 with the manuscript lost the rate of the manuscript's entropy bound

The filed text (board issue 40900, §6, "Manuscript") says that the manuscript bounds the final entropy "by
O(M^(−1/2))"; line 312 says only "bounds the final entropy by copying with a mask". It is commentary, not a
statement, and what remains is true (OAI26RHE line 10763 has the mask). The rate could be restored in the
same sentence.

## Verified sound

Counts: 12 declarations of `Suggested.lean` read and compared with their elaborated types; 3 declarations of
the additions read; 13 sections read, every clause; 17 locators into OAI26RHE verified (all of the References entry, each on
the printed page given); 60 library declarations of OAI26lib opened and compared with the clause that cites
them; 35 Checks recomputed (30 of the README, 5 of the additions); every needs-line citation of another
roadmap checked (28 rows below); 22 pinned Mathlib and Tau Ceti names opened at the pin.

### Declarations of Suggested.lean

No section `variable` is used: every binder is in the declaration's own signature. Compared with the
elaborated types: nothing lost, nothing changed.

| declaration | context and binders | README clause | values computed | result |
| --- | --- | --- | --- | --- |
| `IsPeriodSource` | `{A : Type*} (p : A → ℝ)` | 3.5(b) | A empty: second conjunct false, so no source; p_n = n on ℕ₊, δ = 0.4, t = k + 1/2: distance 1/2 > 0.4, no source | equals the library's `Source` (positivity and lateness) |
| `isPeriodSource_mul_log` | `D > 0`, `G : Set ℕ` of primes, cofinite among primes | 3.5(b) | D = 2, t = 20, δ = 0.1: 20952.2 < p ≤ 23155.8 holds 227 primes, least 20959; p ≥ 2 gives D·log p > 0 | true; the library's `Sweep.prime` |
| `exists_colour_period_cover` | `[Finite I]`, colour relation, eventually coloured, `δ > 0`; `Fin n` for the finite J | 3.5(e) | I empty: hypothesis false; one colour, p_a = 1, δ = 0.4: centres y_j in [0, 1] at spacing < 0.2, windows (f_j, f_j + 0.4) with f_j ≈ y_j − 0.2 mod 1 cover | true; the library's `Source.cover` with J = `Fin n` |
| `Mom`, `dir`, `slopeOf` | `{ι : Type*}`; `none` is ∗ | 5.10 definitions | slopeOf(dir x) = x; at p_∗ = 0 the value 0, multiplied by max(p_∗, 0) = 0 wherever used | real bodies |
| `angularConst` | `[Fintype ι]` | Conventions, 5.10 | (2π)^(−(d+1))·(1/2)·Γ((d+2)/2)·(4π)^((d+2)/2) = Γ((d+2)/2)·π^(−d/2): 1, 0.5, 0.318310 at d = 0, 1, 2 | the README's integral |
| `angular` | `[Fintype ι]` | 5.10 | ι empty: one point, density c₀/1² = 1, the unit mass | the library's `angular` (normalizer at d + 1, radius^(d+2)) |
| `cutOut` | `Finset (StrongDual ℝ (Mom ι))` | 5.10 | A = ∅ and A = {0}: all slopes; A = {p_∗}: empty | as the README |
| `lintegral_angular` | `Measurable g`, g into ℝ≥0∞ | 5.10(b) | g = 1: √(2π)·E max(p_∗, 0) = √(2π)/√(2π) = 1; bracket √(2π)·(2π)^(−(d+1)/2)·2^(d/2)·Γ((d+2)/2) = c_d | true; the library's `tilt` |
| `angular_eq_multivariateT` | `[Fintype ι] [DecidableEq ι]` | 5.10(g) | ν = 2, S = I/2: Γ((d+2)/2)/(Γ(1)·(2π)^(d/2)·2^(−d/2)) = Γ((d+2)/2)·π^(−d/2); ⟨x, S⁻¹x⟩/ν = ‖x‖²; ι empty: both sides the unit mass (the 0 × 0 matrix is positive semidefinite) | true |
| `angular_cutOut` | every finite A | 5.10(h) | A = {0}: 1 = √(2π)·∫_(q_∗>0) q_∗ dγ; A = {p_∗}: 0 = 0; A = {−p_∗}: 1 = 1; d = 1, K = [−1, 1]: 1/√2 = 0.707107 on both sides | true |

Headline theorems of the README (Summary): the pressure laws (2.12), harvest and rebates (3.6, 3.7), Gaussian
coupons (4.9), sectors (5.10, 5.11). The first three and 5.11 and 5.10(f) are not statable at the pins (no
scenes, setups, costs, arenas or interface classes in Mathlib or Tau Ceti) and the module docstring names
each with what it lacks; the statable part of the sector headline is stated (5.10(b), (g), (h)), with the
recurrence 3.5(e) on which the harvest turns. No declaration is padding: the six definitions are those the
five theorems need, and none of the five follows in one step from the library.

### Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, toll | (3, 0), (3, −1), (3, 2) | log 3 = 1.098612 twice; (log 3)/9 = 0.122068; library `toll` = p^(−max j 0)·log p | agree | none |
| Conventions, W | x = log 10 | log(2·3·5·7) = log 210 = 5.347108; W(x) = θ(e^x), so `Chebyshev.tendsto_theta_div_atTop` gives W(x) − e^x = o(e^x), the library's `PNT.Basic` | agree | none |
| 1.1(a), (b) | one desk of entropy e, s′ < s | reveals(s′) ≤ reveals(s), cost 0; the unguarded formula gives (s′ − s)·e < 0 | the hypothesis s ≤ s′ is needed and stated | none |
| 1.1(d), third clause | one desk, s = −1, u = exact(1, id), x = 2 | 2e ≤ 0 + 2e by the ready law | true beyond PressureLawsAndTaggedPacketsPartXI §0.15(b), as the README says | none |
| 1.1 Check, additivity on ℤ/3 | f the indicator of 0; pairs (1, 1), (1, 2) | (f(x), f(y)) = (0, 0) for both, f(x − y) = 1 and 0 | not additive; exact(1, id) additive | none |
| 2.2(o), horizons | A₀ = ⋃[2n, 2n + 1), A₁ its complement in [0, ∞) | exactly one in the ultrafilter; {now ∈ A} ∈ tick(atTop), not in atTop; tick(atTop) ≤ atTop; tick monotone and proper-preserving, so a minimal f below atTop with tick f ≤ f has tick f = f | true; matches the library's `exists_fixed` | none |
| 2.2(o), credits | B additive; m = 0 with B(x) > 0; m′ of the route at n = 1, y = 0 | tight forces B(x) < m(x) + ε, so m = B, and B is tight; 0 fails for ε < B(x); m′(x) ≥ m(x) + ε + m(0) > m(x), m′ ≤ B from the negated tightness, superadditive | true | none |
| 2.2 Check, potential at 0 | roll, T = 0 | cold price 0, fin prices ≤ 0, so pot(0) ≤ flux(∅) = wt·Σ_σ P_σ(0); liquid(0) = ht | true | none |
| 2.3 Checks | N = ∅, N = {H} | weight 1 and 0 (PressureLawsAndTaggedPackets §2.4: weight(∅) = 1, weight({e₁}) = 0) | agree | none |
| 3.4(a), (b) | t = log 10, (x, y) = (0, log 2); y ≤ x | 11·13·17·19 = 46189, log = 10.740497, ratio 1.074050 against 1; empty window gives 0 = max(0, y − x); (b) squeezed between n(1 − e^(−δ)) and n(e^δ − 1) | true | none |
| 3.5(a) | one period p; I empty | every t within p/2 of pℤ; t = p/2 + kp at distance p/2; Dirichlet: t = N·y, \|t − x_i p_i\| = p_i\|α_i y − x_i\| ≤ p_i/Q < ε; I empty: y ≤ Q⁰ = 1 | true | none |
| 3.5(c)–(e) | the library's `dense_fin`, `monochrome`, `cover` | R′ = (L + 1)p_b, three errors ε/3; δ/4 + δ/4 < δ/2 with open balls | same statements | none |
| 3.6(a) | j = 0, −1, 2 at p = 3; m = 0 | bounds 0 (m ≥ 1) or 1 (m = 0); 3^(−m); exp(−m·(log 3)/9); overlap e_(max(j,0)) with e_j·μ = p^(−j)·log p from PressureLawsAndTaggedPacketsPartIII 3.7 | agrees with the library's `norm_shift`, `norm_tag` | none |
| 3.6(b), steps 2–4 | n_K places per p, n_K colours | total over σ is n_K·ΣΣ coin, mean ΣΣ coin; tube margin log(1 + η) + log(1 + η²) ≤ 2η; denominator e^t(1 + η² + η/2); move: sensor law of PressureLawsAndTaggedPackets §2.5 with wt·Σr_v ≥ r and d ≤ r − (B + β)/a leaves 100e^(−β)/a per coordinate | consistent | none |
| 3.7 Checks | p = 2, N = 10 | err = 0.071773; log 1.1 = 0.095310, log(2/1.9) = 0.051293 | agree | none |
| 4.8(a) against SieveMethodsAndPrimePatterns §0.12 | ℤ, T = [0, 1), ρ = 1, B = [0, N]; T = [0, 2), ρ = 2, B = [0, 7] | N − 1 ≤ N and N ≤ N + 3; 4·2 ≤ 7 false without uniqueness | true; the unit's Checks hold | none |
| 4.8(b) | G = ℤ; G = 0 | tile [0, 1), radius 2; empty basis: det = 1, one point of volume 1, radius 1 | true | none |
| 4.8(c) | K = ℚ(i), basis (1, i) | Hartley matrix ((1, 1), (1, −1)), det −2, 4 = \|disc\| = 4; pairing: cross term changes sign under σ ↦ σ̄; (Re + Im, Re − Im) has determinant −2, so ±2^(r₂) | true; the library's `hart_det`, `box_upper`, `box_lower` have the README's hypotheses | none |
| 4.8(d) | #I = 2, r = 1; #I = 1 | 2π ≤ 2πe = 17.079468, and exp(2gv − 1) = 2π (equality at n = 1); 2 ≤ √(2πe) = 4.132731; general: n! ≤ e·n·(n/e)^n | true; the library's `rms_volume_upper`, `rms_volume_lower`, `clipped_vol` | none |
| 4.9 | the library's `gaussian_of_place`; free and gauge at s = 1, g = 0 | constant 2(rad K + p); −1/2 = −1/2, room 1; Γ′(2) = 1 − γ = 0.422784 | agree | none |
| 4.12 | each interface against its section | Laws 2.3 + 2.12 (K Galois), Harvest 3.6(c) (K Galois), Rebates 3.7(b) from 2.3(a), (b), Gaussian 4.9(b), Destruction from PressureLawsAndTaggedPackets §5.8 (WAPI, Laws, Harvest, Rebates) | every hypothesis in scope | none |
| 5.10(a) | boxes, ι empty | the point is compact with interior; cone of a rectangle read off the forms | true | none |
| 5.10(b) | d = 0, …, 8 | c_d = 1, 0.5, 0.3183, 0.2387, 0.2026, 0.1900, 0.1935, 0.2117, 0.2464: minimum 0.1900 ≥ 0.18 ≥ (1/10)^(d+2); Γ((d+2)/2) ≤ (d + 1)^(d+2) | true | none |
| 5.10(c) | n = d + 1 in ArithmeticTensorProductFormulaPartII §1.4(g) | Γ((d+2)/2)·π^(−d/2)·‖x‖^(−(d+2)) = c_d/‖x‖^(d+2); polar form: r^d·r^(−(d+2)) = r^(−2) | agree | none |
| 5.10(d)–(f) | K = [−1, 1], d = 1; U = {0}, V = {0, p_∗} | ∫(1/2)(1 + x²)^(−3/2) = 1/√2; √(2π)·∫_(\|q₂\|≤q₁) q₁ dγ = 1/√2; without √(2π): 0.282095; h_V − h_U = 1 on dir | true | none |
| 5.10(g) | the tilted law | p_∗ has density t·e^(−t²/2), V = p_∗² is χ²(2); slope = √(2/V)·(Z/√2), Z/√2 of covariance I/2 | true | none |
| 5.10(h) | A = {0}, {p_∗}, {−p_∗} | 1, 0, 1 on both sides; a nonzero form cannot vanish on {p_∗ = 1}, which spans Mom | true | none |
| 5.11 | ι empty; K = [−1, 1] on two labels | height 0, entropy log#α; (1/√2)·log 2 = 0.490129 | agree with the library's `sectorChamber`, `sectorWall`, `weight_eq_mass` | none |
| LowRankRandomizedAndTensorApproximation §3.6 (addition) | N = ∅; N = {e}; N = {0} in ℝ, U = {−1}, U′ = {−1, 1} | both sides w(U′) − w(U); t/√(2π) and w(S ∪ {0})/2; 0.398942 against 0.797885 | true; 0 ∉ N needed and stated; the Lean signature has `0 ∉ N`, `U.Nonempty`, `U ⊆ U'` | none |

### Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §§1.6, 1.7 and 1.8 | yes, head of its pull request (4300cfd) | yes | reflexivity, S ≤ S + T, pull-backs, lower depths; ent, reveals; the laws and nonnegativity |
| 1.1 | PressureLawsAndTaggedPacketsPartXI §0.15 | yes, head of its pull request (820666f) | yes | (a), (c), (d) for every flow with the flow laws; (b) is the special case the README says |
| 2.2 | PressureLawsAndTaggedPackets §§1.1, 1.5, 1.8, 1.9 and 2.1 | yes | yes | scenes, worlds, flow laws, setups, world rules and WAPI |
| 2.2 | PressureLawsAndTaggedPacketsPartII 1.2 and 1.3 | yes, board design and board package (ids and subjects equal) | yes | configurations, Mix_t, rate; costs and their laws |
| 2.2 | PressureLawsAndTaggedPacketsPartIII 1.1, 1.2 and 4.9 | yes, board design | yes | 1.1(c) compactness; arenas and Arenas for C; 4.9(d) WAPI holds |
| 2.3 | PressureLawsAndTaggedPackets §§1.8, 2.2, 2.3, 2.4 and 2.5 | yes | yes | the four classes, weight and chamber, Laws as their conjunction |
| 2.3 | PressureLawsAndTaggedPacketsPartII 1.2 and 1.3; PressureLawsAndTaggedPacketsPartIII 1.1 and 1.2 | yes | yes | diag, cert, pf; arenas |
| 2.3 | MetricUltraproductsOfNormedRings §4.3 | yes, head of its pull request (7fcc237) | yes | compactness of the profiles of a class closed under ultraproducts |
| 2.3 | ArithmeticTensorProductFormula §1.1 | yes, head of its pull request (f8019b2) | yes | w(S) = √(2π)·∫ max ⟨g, x⟩ dγ |
| 2.12 | §§2.2 and 2.3; PressureLawsAndTaggedPackets §2.5; PressureLawsAndTaggedPacketsPartIII 1.2 and 4.9 | yes | yes | |
| 3.5 | DiophantineApproximationAndTranscendence §0.4 | yes, main | yes | 0 < y ≤ Qⁿ, \|x_i − α_i y\| ≤ 1/Q; `TauCeti.simultaneous_dirichlet` at the pin |
| 3.6 | PressureLawsAndTaggedPackets §§1.5, 1.9, 2.1, 2.2, 2.3, 2.5 and 2.6 | yes | yes | Tag, rule (ix), quiet clause, image desk, sensor law with constant 100, Harvest |
| 3.6 | PressureLawsAndTaggedPacketsPartIII 3.6, 3.7, 3.8 and 4.9 | yes, board design | yes | Frobenius at v; overlaps (consequences of 3.7); PrismAPI holds; 4.9(a), (c) |
| 3.6 | IdelicReciprocityCountsAndCyclotomicClassGroups §1.1 | yes, main (nested under ShortGRH) | yes | decomposition and inertia groups, Frobenius elements |
| 3.7 | PressureLawsAndTaggedPackets §§1.5, 1.9, 1.10, 2.2 and 2.7 | yes | yes | Rebates with AddBound, overlap, tag and multi |
| 3.7 | PressureLawsAndTaggedPacketsPartIII 3.6, 3.7, 3.8 and 4.9 | yes | yes | |
| 4.8 | PressureLawsAndTaggedPackets §§1.10, 2.8 and 2.12 | yes | yes | span(g); r_F defined in §2.12 |
| 4.8 | PressureLawsAndTaggedPacketsPartXII §0.4 | yes, head of its pull request (496b84b) | yes | (b): the same box and the same two hypotheses |
| 4.8 | SieveMethodsAndPrimePatterns Layer 0 (the added §0.12) | the unit of this package; Layer 0 on main ends at 0.11a, and 0.12 is free | yes | packing and covering with x_g = e(g) |
| 4.9 | PressureLawsAndTaggedPackets §§1.10, 1.11, 2.5, 2.8 and 2.12 | yes | yes | marker clause, alphabets, feeG, edge, r_K |
| 4.9 | PressureLawsAndTaggedPacketsPartIII 3.6 | yes | yes | (b): a place with a ring map to ℤ/p, every number field |
| 4.12 | PressureLawsAndTaggedPackets §§2.11 and 5.8 | yes | yes | Destruction; §5.8 takes WAPI, Laws, Harvest, Rebates |
| 4.12 | PressureLawsAndTaggedPacketsPartII 1.13; PressureLawsAndTaggedPacketsPartIII 1.3 and 4.9 | yes | yes | modular prices; 1.3(c) costs with Arenas |
| 5.10 | PressureLawsAndTaggedPackets §§1.1, 1.2 and 2.4 | yes | yes | frames and q₁; Λ; weight and chamber |
| 5.10 | ArithmeticTensorProductFormula §1.1; ArithmeticTensorProductFormulaPartII §1.4 | yes (f8019b2; 06f62f9) | yes | width; (g) the density |
| 5.10 | StandardDistributions §§10.4 and 11.1 | yes, main | yes | chi law; multivariate t with its representation and density |
| 5.10 | LowRankRandomizedAndTensorApproximation Layer 3 (§3.1 and the added §3.6) | §3.1 on main; §3.6 the unit of this package, Layer 3 ends at 3.5 and 3.6 is free | yes | width; increment along a cone |
| 5.11 | §§2.2, 2.3 and 5.10; PressureLawsAndTaggedPackets §§1.1, 1.5 and 2.4; PressureLawsAndTaggedPacketsPartIII 4.9 | yes | yes | |

Compared-only citations opened: AnalyticNumberTheoryPartI §0.8 (the two-sided bound 1/(2 log x) for
x ≥ 319, as quoted), ExplicitPrimeCounting Layer 7, ConvexAnalysisAndDuality §1.4,
GeometryOfNumbersAndQuadraticArithmetic §4.1 (it hands its counts to SieveMethodsAndPrimePatterns §0.11a),
SpectralPointsOfPlacedTensors §8.1, ArithmeticTensorProductFormula §1.2(c).

### Supplier additions

- SieveMethodsAndPrimePatterns §0.12: belongs to Layer 0 beside 0.11a, whose form it takes; general (any
  family of points in a normed group, then lattices), not shaped by this roadmap; not stated in 0.11a
  (Henk's and Davenport's counts), in Mathlib or in Tau Ceti (searched for counts by a fundamental domain);
  no source line, and the two proof sketches derive it from the Mathlib names of its needs line, all at
  the pin; no gap, no record line. Both signatures say what the unit says (outer measure of an arbitrary B,
  `IsAddLeftInvariant`, `∃!`).
- LowRankRandomizedAndTensorApproximation §3.6: belongs to Layer 3 after 3.5, in the form of its units;
  stated on ℝⁿ where 3.1 defines the width, with the passage to other inner product spaces; route complete
  (support function max(t·h_N, h_X), domination by h_U′ − h_U, null hyperplanes); the signature has the
  three hypotheses of the statement.
- The sections check passes because the two needs lines cite the layer, the form that is read while the
  units are not on main; the ids are in the Dependencies paragraphs and the contracts.

### Checks run

    depcheck: 101 roadmaps, 446 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartXI (#8338 at 820666f); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); PressureLawsAndTaggedPacketsPartXII (#8367 at 496b84b); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
    sections: 0 finding(s) against 2d69cd00049e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE or moved line. Neither PressureLawsAndTaggedPacketsPartXI nor
PressureLawsAndTaggedPacketsPartXII has a needs line on this roadmap (they name it in prose only), so the
two citations of them make no cycle.

Ownership: searched main and the open heads for period sources, tilings and their counts, Hartley
determinants, the angular measure and slope sectors; no other owner. No declaration of `Suggested.lean` has
the fully qualified name of a declaration of a roadmap that can be read. Policy: no pull-request number, no
`lemma`, no `set_option`, no machine path; every section has locators; the pull request changes only the
package folder.

Filed text: 11 sections compared; departures: none

The scope, the notation, the two filed additions and the end goal were compared as well.

Rows that are not plain carrying, each checked: §1(c) and five clauses of §1(f) cited from
PressureLawsAndTaggedPacketsPartXI §0.15 (identical statements); the box bounds of §8(c) cited from
PressureLawsAndTaggedPacketsPartXII §0.4(b) (identical); §2(b) moved to 2.12(a); the hypothesis "Part I
§15(b)" of §§4–6 cited as Mathlib `Chebyshev.tendsto_theta_div_atTop`, the conditional forms 3.6(b) and
3.7(a) kept beside the unconditional ones; MetricUltraproductsOfNormedRings "§5" follows the compactness
statement to §4.3, where it is; the two filed additions are written as SieveMethodsAndPrimePatterns §0.12
and LowRankRandomizedAndTensorApproximation §3.6, each holding the filed statement (the lattice paragraph;
the second bullet on a general inner product space). Statuses as filed (T1 for §§1, 4, 5, 8(a)–(c), 10;
T2 for §§2, 3, 6, 7, 8(d), 9, 11).

## Not verifiable

- The T2 routes of 2.3, 3.6(b) step 7, 3.7 and 4.9: the README names the library's steps, and I compared
  the assembling theorems (`exists_laws`, `harvest`, `bloom`, `rebates`, `gaussian_of_place`,
  `analyticStep`, `exists_estate`) and the stated constants, not the intermediate files; nothing was built.
- The citations of PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartIII: neither is
  on main or an open roadmap pull request, so the sections check reads none of them. I resolved each id by
  hand in the board's accepted texts of the two parts. The earlier repair settled the bare form of these
  citations as not actionable until the two parts are pull requests; its reason still holds.
- The counts "78 files", "22 of them", "47 files", "eleven of them" of the locators of 3.7 and 4.9 (import
  closures of the library): not recounted.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean` names `Mom`, `dir` and `angular` as openai/math does (EllipticRank/Apex/Wind/Sector.lean, Angular.lean), and `lintegral_angular` states that library's `tilt` (Wind/Tilt.lean); the manifest records the repository as Apache-2.0.
- Licence: both sources are machine-written and unrefereed, read from the publisher's own repository (openai/math at 25d68c0); `sources.toml` classes them `author-page`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "c10d5f7af0ff28d649519e357bb8d2e5f5910c20", "job": "RT-PressureLawsAndTaggedPacketsPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
