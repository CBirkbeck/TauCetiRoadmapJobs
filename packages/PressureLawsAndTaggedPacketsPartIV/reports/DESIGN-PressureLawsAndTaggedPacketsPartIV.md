# Design report: DESIGN-PressureLawsAndTaggedPacketsPartIV

## What the design covers

`packages/PressureLawsAndTaggedPacketsPartIV/design/README.md` and `design/plan.json` (5 layers, 50 targets, 28 tests, 2 gaps, both supplier additions). Part IV of the twelve-part family whose Part I is PressureLawsAndTaggedPackets; parent PressureLawsAndTaggedPackets.

| Layer | Sections | Subject |
| --- | --- | --- |
| 1 | 1.1 | bounded, shifted and additive tests; the order on tests (o); consequences of the flow laws (a)–(f) |
| 2 | 2.2, 2.3, 2.12 | clocks, horizon, shots, reels, prices, stocks, ready reels, stations, labs, kits, the setup of a kit, flux/pot/budget, tight credits and heights, hot labs, watching, estates, traffic; the four classes; the pressure laws for costs with arenas |
| 3 | 3.4–3.7 | primes in windows; sources of periods and the recurrence; the harvest; the rebates |
| 4 | 4.8, 4.9, 4.12 | tilings and lattice counts, Hartley tilings of O_K and box bounds, RMS volumes; the Gaussian coupons; every interface for the setup of a kit |
| 5 | 5.10, 5.11 | slope sectors, cones, faces, normals, the angular measure (a multivariate t law), mass = chamber weight; fresh sector desks |

Decisions:
- **Ids.** Minor id = filed § (1.1, 2.2–2.3, 3.4–3.7, 4.8–4.9, 5.10–5.11), with a numbering table in Conventions (the convention of Parts II and III).
- **2.12 (new section).** The filed §2(b) (Laws for the setup of the kit) uses the four classes of §3, and §3 uses the definitions of §2: a section-level cycle. Following "the part that stands on the later section becomes a new section at the end of the layer", §2(b) is 2.12(a); 2.2 keeps the definitions, (o), (a) and (c). The numbering table records "§2(b) | 2.12(a)".
- **Added clauses.** 1.1(o) (the order calculus, used by the filed route and cited by SimultaneousFeasibilityOfPrices I); 2.2(o) (existence of a horizon and of tight credits, the library's two choices, stated as existence statements); unconditional forms 2.2(c), 2.12(b), 3.6(c), 3.7(b), 5.11(b) (WAPI and PrismAPI hold by PressureLawsAndTaggedPacketsPartIII 4.9(d) and 3.8); 4.9(b) (Gaussian over every number field, through PressureLawsAndTaggedPacketsPartIII 3.6(b)); 5.10(g) (closed form of c and the identification of the angular measure with the multivariate t law); the composite section 4.12.
- **Parts II and III cited bare.** Neither is on main, in an open roadmap pull request or in the merge order (Part II: board design under review; Part III: board design `8f83a153e`, branch DESIGN-PressureLawsAndTaggedPacketsPartIII). As in the Part III design, *Needs:* lines and Dependencies paragraphs write `PressureLawsAndTaggedPacketsPartII 1.3; PressureLawsAndTaggedPacketsPartIII 4.9` (full name before each id, no sign). The ids are those of their designs: Part II 1.2, 1.3, 1.13 (configurations and rate; costs; modular prices of a scene); Part III 1.1, 1.2, 1.3, 3.6, 3.7, 3.8, 4.9.
- **Merge order.** The dependency check cannot see Parts II and III and places Part IV after ArithmeticTensorProductFormulaPartII. Part IV consumes Parts II and III: the intake should place it after both (after PressureLawsAndTaggedPacketsPartIII, itself after Part II). Once Part III has an open roadmap pull request, every Part II/III citation should be signed.
- **WAPI and estates.** In the library `Estate` and `Estate.traffic` are stated under `[WAPI]` (the hot lab needs the world rules; DT/Estate.lean line 29 of the extraction is `variable [WAPI] {k : Kit C}`), so 2.3(a) reads "every kit with traffic has Grading; under WAPI every kit with an estate has traffic". The triage's G5 sentence "no WAPI is needed for Grading" holds for `Traffic.grading` only.
- **No Suggested.lean at the design stage**: no backticked name of this roadmap's own appears in the README; every backticked name is a Mathlib or Tau Ceti declaration checked at the pins.
- **No Lean command run**: the brief gives none, so names were checked by grep at the pins (below).

## Adversarial pass

Values computed in pure Python (scratch), or by hand where stated.

| Statement | Instances tried | Values | Result | Change |
| --- | --- | --- | --- | --- |
| Conventions: toll(p, j) | p = 3, j = 0, −1, 2; p = 2, j = 1 | log 3 ≈ 1.098612 (j = 0, −1), log 3/9 ≈ 0.122068, log 2/2 ≈ 0.346574 | agrees with the prism mesh e_j·μ = p^(−j) log p at shift max(j, 0) (PL III 3.7 Check: 0.122068 at j = 2) | witness added |
| Conventions: W(x) = θ(e^x) | x = log 10 | log 210 ≈ 5.347108 = θ(10) | ok | witness |
| Conventions: c_d closed form | d = 0..11 | 1, 0.5, 0.318310, 0.238732, 0.202642, 0.189977, 0.193509, 0.211651, …, 0.530756 | integral form = Γ((d+2)/2)/π^(d/2) by `integral_rpow_mul_exp_neg_mul_rpow` (hand derivation in 5.10(g)) | 5.10(g) added |
| 1.1 additive | exact(1, id) on ℤ/3; indicator of 0 on ℤ/3 | f(1−1) = 1, f(1−2) = 0, f(1) = f(2) = 0 | id additive; indicator not | non-example Check |
| 1.1(b) | one desk, s′ < s | formula gives (s′ − s)e < 0; (a) gives 0 | hypothesis s ≤ s′ needed | Check |
| 1.1(f) | one desk; product of two | ent(id) = e; e₁ + e₂ = (b) at s = 0, d = 1 | ok | filed Check kept |
| 1.1 route, convex facts | φ convex with φ(x + a(y−x)) ≤ C + aD | φ(y) ≤ (1 − 1/a)φ(x) + C/a + D → φ(x) + D | ok | — |
| 1.1 vs library | Motion.lean, Raw.lean (Laws), TestLemmas | every clause (a)–(f) has a declaration (Q_mono … ent_triangular, e_nonneg) | matches | — |
| 2.2(o) horizon | atTop on clocks | A₀ = ⋃[2n, 2n+1), A₁ = ⋃[2n+1, 2n+2): one in slow, neither in atTop; {x : x(0) ∈ A} ∈ tick(atTop) ∖ atTop | atTop is not a horizon | Check |
| 2.2(o) credits | B additive on R | tightness ⇒ B(x) < m(x) + ε ∀ε ⇒ m = B; m = 0 fails at ε < B(x) | tightness determines m there | Check |
| 2.2 flux/pot | roll x at T = 0 | P_cold(0) = 0, P_fin(v)(0) ≤ 0 (Roll.fin_le), pot_x(0) ≤ wt Σ_σ P_σ(0) | ok; liquid(0) = ht | Check reworded |
| 2.2 vs library | Liquidity.lean liquid = ht + wt Σ up_arch; Capital.lean ht = pot 0 − cap; cap on Classes C | matches filed formula liquid = ht + wt Σ(P_σ(t_σ) − P_σ(0)) | ok | — |
| 2.2(a) generality | exists_estate signature | `[WAPI]`, `Arenas C`, any number field K (no IsGalois) | ok | — |
| 2.3(d) hypotheses | Sensors.lean | `variable [IsGalois ℚ K]` before step_reel and sensors | Galois needed | kept |
| 2.3(c) chamber | N = ∅; N = {H} | weight(∅) = 1 (entropy log#α); chamber of {H} empty, weight 0 | agrees with Grading's fresh desk and PL I 2.4 Checks | Checks |
| 2.12 cycle | filed §2(b) needs §3; §3 needs §2's definitions | section-level cycle 2.2 ↔ 2.3 | defect | §2(b) moved to 2.12(a) |
| 3.4(a) | t = log 10⁶, x = 0, y = 1 | 1.718351 vs e − 1 = 1.718282 | ok | — |
| 3.4(a) Check | t = log 10, (0, log 2) | Σ log p = log 46189 ≈ 10.740497, ratio 1.074050, limit 1 | ok | Check |
| 3.4(b) | t = log 10⁴, 10⁵, 10⁶, window (0, log 2) | 0.686632, 0.691733, 0.693293 → log 2 = 0.693147; window (0.5, 0.2): 0 | ok; y < x gives 0 = max(0, y − x) | Check |
| 3.5(a) | p = (1, √2), ε = 0.01, M = 10, N = 10, Q = 142 | first y = 14, t = 140, |140 − 99√2| ≈ 0.0071 | ok; y ≤ Q² = 20164 | — |
| 3.5(a) I empty | `TauCeti.simultaneous_dirichlet` at card ι = 0 | Q⁰ = 1 forces y = 1, t = N ≥ M | no separate case needed | route note |
| 3.5(a) Check | one period p | every t works iff ε ≥ p/2; t = p/2 fails for ε < p/2 | filed "ε ≥ p" true but weak | sharpened Check |
| 3.5(e) Check | δ > p_a | open interval of length > p_a meets every coset | ok | filed Check kept |
| 3.6(a) | m = 0; j ≤ 0 | bound 1 (true for all f); toll = log p, bound p^(−m) | ok; variant p^(−j) log p gives p log p at j = −1 | Checks |
| 3.6(a) hypotheses | Shadow.lean | `[IsGalois ℚ K]` (line 51), `[PrismAPI]`, `Unram K p`, `IsCell U` | matches filed | — |
| 3.6(b) step 3 limit | η → 0 | order·max(0, e^(−log a − 2η) − e^(−log b + 2η))/(1 + η² + η/2) → order·(1/a − 1/b) | ok | — |
| 3.7 | p = 2, N = 10 mesh | err = 0.071773; uniform cells: log lengths 0.095310 … 0.051293 | logarithmic mesh needed for equal lengths | Check |
| 3.7(a) generality | Rebate.lean | `[PrismAPI] [Flow.Laws G.flow] [Probing G]`, F any number field, K Galois inside the class | matches | — |
| 4.8(a) | packing/covering, B arbitrary set | cells disjoint measurable of vol e^v ⊆ B; covering uses outer measure | ok | cited from the addition (i) |
| 4.8(b) | G = ℤ, e = id | tile [0, 1), volume 1, radius 2; least radius 1 | ok | Check |
| 4.8(c) | ℚ(i), basis (1, i); ℚ(√2), basis (1, √2) | det −2, |det|² = 4 = |−4|; det −2√2, |det|² = 8 = disc | ok | Check |
| 4.8(d) | #I = 2, r = 1; #I = 1 | 2π ≤ 2πe ≈ 17.079468; lower exp(2gv − 1) = 2π (equality at n = 1); 2 ≤ √(2πe) ≈ 4.132731 | ok | Checks |
| 4.9 step 4 | s = 1, g = 0 | free(1) = −1/2 = gauge_0(1); 1/2 bound | ok | Check |
| 4.9 averages | n = 0, 1; x log x | 1, 1; 1 − γ ≈ 0.422784 | ok | Check |
| 4.9(b) | place for every F | PL III 3.6(b) first clause: every number field | ok | added |
| 4.12 | Destruction needs | PL I 5.8: WAPI + Laws + Harvest + Rebates | supplied by 2.12(b), 3.6(c), 3.7(b), PL III 4.9(d) | — |
| 5.10(a) | rectangle {|x_i − c_i| ≤ w_i/2} | cone {p_∗ ≥ 0, |p_i − p_∗c_i| ≤ p_∗w_i/2} (WI/Rect.lean, Sector.cone_rect) | filed "rectangles" covered | statement extended |
| 5.10(b) | ι empty; d = 1, K = [−1, 1] | mass 1; ∫(1/2)(1+x²)^(−3/2) = 0.707107 (quadrature 0.7071067812) | ok | Checks |
| 5.10(b) bounds on c | d = 0..11 and asymptotics | min c_5 = 0.189977 ≥ 0.18 > 10^(−(d+2)); c_d ≤ Γ(d/2+1) ≤ (d+1)^(d+2) | ok | route through (g) |
| 5.10(c) | d = 1 (ℝ²) | c_1/|p|³ = 1/(2|p|³) = ATPF II 1.4(g) Check on ℝ² | ok | — |
| 5.10(e) | U = {0}, V = {0, p_∗} | h_V − h_U = 1 on dir(x): limit mass(K) | ok | filed Check kept |
| 5.10(f) | K = [−1, 1] | Monte Carlo √(2π)E[q₁1{|q₂|<q₁}] = 0.70780 (2·10⁶ samples); exact 1/√2; without √(2π): 0.282095 | ok | Check |
| 5.10(g) | d = 1 t density | Γ(3/2)/(Γ(1)·√(2π)·√(1/2)) = 1/2 = c_1 | ok | Check |
| 5.11(a) | ι empty; [−1, 1] on two labels | height 0, entropy log#α (= Grading fresh desk); (1/√2) log 2 ≈ 0.490129 | ok | Checks |
| A1 (addition) | lattice case | vol(T) = covolume by `ZLattice.covolume_eq_measure_fundamentalDomain`; Σ[0,1)b_j ⊆ ball Σ‖b_j‖ | ok; generalized to families (i) | — |
| A2 (addition) | N empty; N = {e}, U = {0}, U′ = S ∪ {0}, S ⊥ e | both sides gaussianWidth(U′) − gaussianWidth(U); limit gaussianWidth(S ∪ {0})/2 (P(g_e ≤ 0) = 1/2, independence) | ok; agrees with ATPF 1.2(c) | — |

Context and generality: every T2 statement carries exactly the hypotheses of its library theorem (table G6 of the triage, re-read at the declarations): Probing and Angular under WAPI with an estate; Sensors also K Galois; exists_laws K Galois with Arenas under WAPI; harvest K Galois under PrismAPI; rebates any F under PrismAPI with the flow laws and Probing; gaussian_of_place any F with Sensors and a place.

## Notions moved down from later roadmaps

None. The definitions of bounded, shifted and additive tests are owned here (1.1); PressureLawsAndTaggedPacketsPartV's filing restates them and its design should cite 1.1. Traffic is owned here (2.2); SimultaneousArithmeticRealization II's design should cite it.

## Proposed Part IIs

None.

## Gaps (planned supplier additions)

Both are filed additions to roadmaps on main, written in general form; neither changes an existing id.
- **tiling-counts** → SieveMethodsAndPrimePatterns, new section at the end of Layer 0 (after §0.11a, the last unit of Layer 0 on main). Filed as the lattice statement; stated with a first clause for any family of points whose translates of a measurable bounded tile partition a normed group with a translation-invariant measure (the generality 4.8(a) uses), and the filed lattice clause (covolume and the basis parallelepiped). 4.8(a) cites clause (i). *Needs:* lines use the layer form "SieveMethodsAndPrimePatterns Layer 0 (its section on counting by a tiling)".
- **width-increment-cone** → LowRankRandomizedAndTensorApproximation, new section at the end of Layer 3 (after §3.5). As filed. 5.10(e) uses it. Layer form on *Needs:* lines.

## Ownership against open pull requests

Checked with `roadmaps grep` on main and the 442 open heads for: fresh sector, sector mass, angular measure, tight credit, horizon filter, primes in windows, width increment, tiling of volume / counting by a tiling, multivariate t law, estate / kit of C. Only two hits touch the subject:
- ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows §2.2 (on main) is about primes ≡ 1 modulo powers of a fixed modulus in logarithmic windows, uniformly in the modulus: a different statement; 3.4 is the qualitative corollary of the prime number theorem and stays here.
- The multivariate t law is StandardDistributions §11.1 (Tau Ceti `TauCeti.Probability.multivariateTMeasure`); 5.10(g) cites it.
The board's packages under review list is empty. Open families that cite this part (ActivationOfProjectedProducts, SimultaneousArithmeticRealization, SimultaneousFeasibilityOfPrices, RestrictionSpacesOfStations, GlobalAndLocalRegisters, ObstructionToMixing, InterpolationAtRetainedPlaces) are board targets, read through the triage; they are listed as planned consumers.

## Library names checked at the pins

Every backticked name was grepped at the pinned Mathlib (`9a422c5`) and Tau Ceti (`f98bd9c`): `Chebyshev.theta`, `Chebyshev.tendsto_theta_div_atTop` (NumberTheory/LSeries/WeakPNT.lean, namespace Chebyshev), `Ultrafilter.of` (Order/Filter/Ultrafilter/Defs.lean), `zorn_le_nonempty₀` (Order/Zorn.lean), `Filter.atTop`, `limUnder`, `ConvexOn`, `Multiset`, `orderOf_dvd_card`, `lebesgue_number_lemma_of_metric`, `AddSubgroup.relIndex` and `AddSubgroup.relIndex_mul_relIndex` (to_additive, GroupTheory/Index.lean), `ZSpan.fundamentalDomain`, `ZSpan.exist_unique_vadd_mem_fundamentalDomain`, `ZSpan.volume_fundamentalDomain`, `ZSpan.isAddFundamentalDomain` (Algebra/Module/ZLattice/Basic.lean, namespace ZSpan), `ZLattice.covolume_eq_measure_fundamentalDomain`, `NumberField.mixedEmbedding.covolume_integerLattice` (NumberTheory/NumberField/Discriminant/Basic.lean, `_root_`), `Algebra.discr`, `Algebra.trace`, `InnerProductSpace.volume_ball` (MeasureTheory/Measure/Lebesgue/VolumeOfBalls.lean), `Complex.Gamma`, `Real.Gamma_nat_eq_factorial`, `Real.eulerMascheroniConstant`, `ProbabilityTheory.stdGaussian`, `Convex.addHaar_frontier`, `integral_rpow_mul_exp_neg_mul_rpow`, `MeasureTheory.Measure.withDensity`, `MeasureTheory.lintegral_prod`, `MeasureTheory.tendsto_integral_filter_of_dominated_convergence`; Tau Ceti `TauCeti.simultaneous_dirichlet` (NumberTheory/DiophantineApproximation/Dirichlet.lean, namespace TauCeti), `TauCeti.Probability.multivariateTMeasure`, `TauCeti.Probability.hasLaw_multivariateT_of_gaussian_chiSquared`, `TauCeti.Probability.multivariateTMeasure_eq_withDensity`. `roadmaps resolve`: no cross-roadmap citation and no Lean name found nowhere (it does not check names outside TauCetiRoadmap on this host).

## Sources

- OAI26RHE and OAI26lib, the two certified entries of `sources.toml`; `cited_for` updated to the README ids; OAI26lib's locator lists the folders read. `sources check`: 0 problems. No references request was filed.
- Library files read through the sources service at commit 25d68c0 (into a scratch manifest; the job's manifest keeps its two entries): RC/Flow/{Raw, Test, TestLemmas, Motion}; DT/{Clock, Shot, Push, Roll, Behind, Ready, Chase, Capital, Budget, Credit, Liquidity, Lab, Run, Kit, Translator, Sees, Watch, Edge, Traffic, Estate, Laws, Current, Grading, Probing, Crown, Aperture, Sensors, Flank, Ray, Fresh, Ink, Spread, Plant, Prize, Rate, Factory, InverseSum, Sweep, Shadow, Bloom, Harvest, API, Hush, Sky, Palette, Pitch, Offer, Graft}; AN/{PNT, Local, Tiling, Box, Hartley, RMSVol, Gaussian, Step, Marker, Alphabet}; RC/Config/Cost.lean, RC/Spectrum/Arena.lean, RP/Rebate.lean; WI/{Sector, Faces, Chart, Angular, Mass, Radial, Gaussian, Momentum, Polar, Tilt, Width, Rect, Fresh}. Witnesses (extraction line = file line + 4): DT/Estate.lean line 29 (`variable [WAPI]`), 32 (Estate), 38 (exists_estate), 58 (Estate.traffic); DT/Laws.lean line 19 (exists_laws); DT/Grading.lean line 223 (Traffic.grading); DT/Sensors.lean line 49 (`[IsGalois ℚ K]`), 74 (sensors); DT/Bloom.lean lines 22, 32; RP/Rebate.lean lines 89, 119; AN/Gaussian.lean line 41; AN/Step.lean line 21; DT/Shadow.lean lines 51, 66, 113; DT/Credit.lean lines 29–31 (tight), 90 (exists_credit); DT/Clock.lean lines 59, 63, 83, 98; DT/Liquidity.lean line 78 (liquid); DT/Budget.lean lines 25, 55, 59; WI/Angular.lean lines 29–45; WI/Radial.lean line 62; WI/Mass.lean line 68; WI/Fresh.lean lines 24, 46–73; WI/Rect.lean lines 20, 46, 55; DT/Sweep.lean lines 48, 71, 90, 139, 155, 185.
- **Not readable:** DT/Soil.lean — the service answered "returned an unrecognised file, not a document" (as for WBase.lean and W/Digit.lean in the Part III design). It is only located (the upper bound of 3.6(b), step 7), cited by path; no text was guessed. A path RC/Spectrum/Sees.lean does not exist; the file is DT/Sees.lean, read.
- Manuscript locators checked in the OAI26RHE extraction (page markers equal printed pages, running heads at OAI26RHE lines 10223 and 14688): Theorem 3.24 p. 122 (line 6194); 3.4.18 p. 200 (10224); 3.4.24 p. 209 (10711); 3.4.30 p. 222 (11361); 3.4.31 p. 223 (11406); 3.4.34 p. 228 (11707); §3.5 p. 231 (11837); §3.9 and 3.9.2.1 and Definition 3.141 p. 288 (14691, 14711, 14721); 3.9.2.4 and Definition 3.144 p. 290 (14787, 14825); Definition 3.145 p. 291 (14838); 3.9.2.5 p. 293 (14955); 3.9.2.6 p. 295 (15064); 3.9.2.7 p. 297 (15172); 3.9.2.8 p. 300 (15282).
- The only entries of References are the manuscript and its library. The statements new with that source (the collection's own) are: the flow calculus 1.1 as a consequence of the flow laws; all of 2.2, 2.3, 2.12 (kits, estates, the classes); 3.5(b)–(e) (sources of periods and the recurrence); 3.6 and 3.7; 4.9; 5.10(e)–(f) and 5.11. Classical, and cited to the libraries or roadmaps rather than to the source: 3.4 (corollaries of the prime number theorem, Mathlib), 3.5(a) (Dirichlet, DiophantineApproximationAndTranscendence §0.4 with its E19 locators), 4.8 (counting by fundamental domains; Mathlib ZSpan), 5.10(a)–(d), (g) (polyhedral cones; change of variables; the multivariate t law of StandardDistributions §11.1).

## Dependency-check output

```
candidate: PressureLawsAndTaggedPacketsPartIV is not in the merge order yet; checked as if placed after ArithmeticTensorProductFormulaPartII (the intake inserts it when its design is accepted)
depcheck: 86 roadmaps, 348 edges, 0 problem(s)
```

The placement does not see the bare Part II/III citations; the intake should insert Part IV after PressureLawsAndTaggedPacketsPartIII (and Part II), which come after ArithmeticTensorProductFormulaPartII.

## Section-check output

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); ArithmeticTensorProductFormula (#7719 at f8019b2); MetricUltraproductsOfNormedRings (#7675 at 7fcc237); ArithmeticTensorProductFormulaPartII (#7877 at 06f62f9)
sections: 0 finding(s) against f3552d7376e1 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Doubts about the filed text

- **Filed status of the bounds on c (§10(b), "the bounds on c T2").** 5.10(g) gives c = Γ((d+2)/2)/π^(d/2) with a complete route, from which the bounds follow; the README marks them T1 through (g) and records the filed T2 beside it.
- **"MetricUltraproductsOfNormedRings §5" (§3).** At the head of its open pull request the compactness of norm profiles is §4.3 (its Layer 5 is on countably incomplete filters): a wrong section number, corrected to §4.3.
- **"ShortGRH/IdelicReciprocityCountsAndCyclotomicClassGroups §1.1" (§§6, 7).** The roadmap's name is IdelicReciprocityCountsAndCyclotomicClassGroups (its folder lies under ShortGRH on main); cited by that name.
- **"the addition to LowRankRandomizedAndTensorApproximation §3.1" (§10).** An addition is a new section at the end of a supplier layer; it is planned after §3.5, the last unit of Layer 3, and uses the notation of §3.1.
- **Filed §2(b).** Moved to 2.12(a) to break the cycle described above; the statement is unchanged.
- No filed statement was found false. The filed Check of §5 ("ε ≥ p every t works") is true; the README adds the sharp threshold ε ≥ p/2.

## Beyond the filed text

- 1.1(o), the order calculus on tests (the filed route lists these facts as "used throughout").
- 2.2: the filed outline made exact definitions (clocks, horizon, light maps, shots, bills, Adv/Push, reels, quotes, prices, pulses, Joined, rolls, stocks, behind, rails, mobile, ready, stations, queries, tapes, labs and their laws, the lab's price of a reel, kits, flux, pot, budget, credits, cap, the setup of a kit, hot labs, watching, estates, Inlet, residual, flight, traffic); 2.2(o) (existence of a horizon and of tight credits, with routes); API bullets.
- Unconditional forms 2.2(c), 2.12(b), 3.6(c), 3.7(b), 5.11(b); 4.9(b) for every number field; the composite 4.12 (all interfaces for the setup of a kit; scenes with modular prices).
- 5.10(g): the closed form of c and the identification of the angular measure with the multivariate t law (filed as background "which the Lean does not state").
- The rectangle clause of 5.10(a) made explicit with its cone (WI/Rect.lean).
- The second route of 3.4(b) through AnalyticNumberTheoryPartI §0.8.
- The general first clause of the tiling addition (families of points), which 4.8(a) cites.
- Checks beyond the filed ones (listed in the adversarial table).

## Filed text

| Filed | Where in the roadmap | Row |
| --- | --- | --- |
| Statement or topic: scope, family plan, statuses, "Owned elsewhere", notation | Summary, Conventions, Scope and ownership | reworded |
| §1 Consequences of the flow laws, (a)–(f), Check, Route | 1.1 (a)–(f) with (o) added | reworded |
| §2 Kits, estates and the theorem: construction | 2.2 definitions | reworded (made exact) |
| §2(a) | 2.2(a) | reworded |
| §2(b) | 2.12(a) | moved (cycle with §3) |
| §3(a)–(d) | 2.3(a)–(d) | reworded; (a) stated at the generality of each library theorem (flow laws for every kit; Grading for every kit with traffic; traffic from an estate under WAPI) |
| §4(a)–(b) | 3.4(a)–(b) | reworded; the PNT hypothesis "Part I §15(b)" cited: Mathlib `Chebyshev.tendsto_theta_div_atTop` (the statement is the filed one, its hypothesis being a theorem) |
| §5(a)–(e), Check | 3.5(a)–(e) | reworded; (a)'s route cited: DiophantineApproximationAndTranscendence §0.4 (Tau Ceti `TauCeti.simultaneous_dirichlet`) |
| §6(a)–(b), route (1)–(7) | 3.6(a)–(b) | reworded; (c) added |
| §7 | 3.7(a) | reworded; (b) added |
| §8(a) | 4.8(a) | cited: SieveMethodsAndPrimePatterns Layer 0, the added section on counting by a tiling, clause (i) with x_g = e(g) (the filed addition is that section's clause (ii); clause (i) is its general form) |
| §8(b)–(d) | 4.8(b)–(d) | reworded |
| §8 addition to SieveMethodsAndPrimePatterns §0.11a | Exact supplier contracts, SieveMethodsAndPrimePatterns, new section at the end of Layer 0 | reworded (with a general clause (i)) |
| §9 | 4.9(a) | reworded; (b) added; "Part I §16(d)" (the library's place for Galois F) has no section in the README of PressureLawsAndTaggedPackets and is replaced by PressureLawsAndTaggedPacketsPartIII 3.6(b) in (b) |
| §10 definitions, (a)–(f), Checks | 5.10 | reworded; (c)'s density clause cited: ArithmeticTensorProductFormulaPartII §1.4(g) (the filed "ArithmeticTensorProductFormulaPartII §1"); (g) added; bounds on c see Doubts |
| §10 addition to LowRankRandomizedAndTensorApproximation §3.1 | Exact supplier contracts, LowRankRandomizedAndTensorApproximation, new section at the end of Layer 3 | same (its comparison with ArithmeticTensorProductFormula §1.2(c) kept as the last sentence) |
| §11 statement | 5.11(a) | reworded; (b) added |
| §11 "What the Lean has in place of the sector form of Theorem 3.24" | 5.11, "Comparison with the manuscript" (the mathematical comparison); the file census below | reworded; census moved to this report |
| Why it matters: end goals | Summary, first paragraph | reworded |
| Citations of Part I §§1–7, 10, 15(b), 16 | PressureLawsAndTaggedPackets §§1.1–1.11, 2.1–2.8, 2.11, 2.12, 5.8 (map of the triage, G2, checked at #7656 head); §15(b) → Mathlib | moved to the README ids |
| Citations of Part II §§2–3 | PressureLawsAndTaggedPacketsPartII 1.2, 1.3 (bare form; board design) | moved to the design ids |
| Citations of Part III §§1(c), 2(b), 6(a), 7, 9(a), 9(c) | PressureLawsAndTaggedPacketsPartIII 1.1(c), 1.2, 3.6(a), 3.7, 4.9(a), 4.9(c) (bare form; board design); 3.6(b), 3.8, 4.9(d), 1.3(c) added for the unconditional forms | moved to the design ids |
| Citation MetricUltraproductsOfNormedRings §5 | MetricUltraproductsOfNormedRings §4.3 | corrected slip (see Doubts) |
| Comparisons: GeometryOfNumbersAndQuadraticArithmetic §4.1, ConvexAnalysisAndDuality §1.4, SpectralPointsOfPlacedTensors §8.1, StandardDistributions §§10.4, 11.1 | Scope and ownership, Exact supplier contracts; StandardDistributions on the route of 5.10(g) | same |

File census from filed §11 (moved here from the README): the sector files WI are imported directly only by files of lean/OAI/NumberTheory/EllipticRank (folders Apex, Ambient/Marina, ANG, Housing, Gate); the declarations of WI/Fresh.lean are used in ten files of EllipticRank (ANG, Gate, Ambient/Marina, Apex/Relay), where ANG (61 files) builds a sector-type calculus on a kit (ANG/{Studio, Slice, Haze, Dye}.lean, with ANG/DyeTheorem.lean taking an estate); the structures named Packets and Sector of lean/OAI/NumberTheory/BSD/RADCOM/C14 (nine files) are over the coherent categories of BSD/RADCOM/C03/Coh/Defs.lean and name no setup, desk, band or slope. These are the filer's counts; this design did not re-count them.
