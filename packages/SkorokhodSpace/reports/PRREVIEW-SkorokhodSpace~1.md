# Review of SkorokhodSpace (pull request #3527 at 9e2bebb)

**Verdict:** needs changes

**Summary.** Changes are needed for one finding: the mapping theorem of 2.1 is stated with a separability hypothesis on the limit law that the theorem does not need and that its cited source does not have, chosen because every use inside this roadmap happens to satisfy it. Everything else I computed held: the Checks, the degenerate cases of the Lean statements, the supplier citations and the dependency direction. There are three small corrections and four format notes, none blocking. For the human reviewers: Billingsley, Ethier–Kurtz, Skorokhod and Aldous could not be opened from a legal copy, so most page locators are unverified, and the README declares name and body overlap with two Apache-2.0 Lean libraries.

## R01 (P2) — The mapping theorem of 2.1 carries a separability hypothesis that it does not need and that Billingsley's Theorem 2.7 does not have

A library user who has `P_n → Q` weakly on a metric space and a map continuous `Q`-almost everywhere cannot apply 2.1 until they exhibit a separable measurable set carrying `Q`. The hypothesis is there because the route goes through the extended continuous mapping theorem of MathematicalStatisticsAsymptotic 2.2; the README says so itself ("Every application of 2.1 here satisfies the separability hypothesis", line 405, and "the general mapping theorem without that hypothesis is not proved here", line 1251). That is a statement narrowed to what this roadmap's own applications need, below what its cited source proves (the README, line 402: B, Theorem 2.7 "without the separability hypothesis").

The statement is true without it, with the same other hypotheses (pseudo-metric `S`, `S'`; `h` a.e.-measurable for each `P_n`; `h` continuous at `Q`-almost every point). For a closed `F ⊆ S'` and `D_h` the discontinuity set of `h`: `closure(h⁻¹F) ⊆ h⁻¹F ∪ D_h`, because a limit `x ∉ D_h` of points `x_k ∈ h⁻¹F` has `h(x) = lim h(x_k) ∈ F`. Hence `limsup_n P_n(h⁻¹F) ≤ limsup_n P_n(closure(h⁻¹F)) ≤ Q(closure(h⁻¹F)) ≤ Q(h⁻¹F ∪ D_h) = (Q.map h)(F)`, using `Q(D_h) = 0` and the a.e.-measurability of `h` under `Q` (the first part of 2.1). The two portmanteau steps are Mathlib's `MeasureTheory.ProbabilityMeasure.limsup_measure_closed_le_of_tendsto` and `MeasureTheory.tendsto_of_forall_isClosed_limsup_le`, both already listed in the supplier contracts. The statement of `tendsto_map_of_ae_continuousAt` with the line `hsep` deleted elaborates at the pins (I tried it).

The hypothesis also costs something inside the roadmap. The Examples of Layer 3 apply 2.1 on `D([0,1];ℝ)`, whose separability is OptimalTransport §8.5's Polish structure; `Suggested.lean` does not restate that structure (its docstring, lines 55–62), so the Vervaat application cannot discharge `hsep` from anything declared at the pins, and 3.3 has to build a separable subspace only to feed it.

Smallest change: delete `hsep` from `tendsto_map_of_ae_continuousAt` (`Suggested.lean`, line 379) and the words "with `Q` concentrated on a separable measurable set" from 2.1; give the closed-set route above (the relation to MathematicalStatisticsAsymptotic 2.2 can stay as a remark: for a separable limit, 2.1 is also its law-level form); and adjust the three sentences that depend on it (the paragraph at lines 405–409, the last sentences of the route of 3.3, and the scope sentences at lines 1217–1219 and 1249–1251).

## C01 — Three `Prop`-valued instances have `sorry` bodies, and later statements only elaborate through them

`Cadlag.metrizableSpace`, `Cadlag.separableSpace` and `Cadlag.polishSpace` (`Suggested.lean`, lines 172, 176, 198) are theorems written as `instance … := by sorry`. No data is admitted (all three classes are `Prop`), so nothing computes with a `sorry`; but the rule for this file is that no instance has a `sorry` body, and a reader cannot see from `tendsto_map_comp` (line 560) that its type, a `ProbabilityMeasure` on a product of two path spaces, depends on these admitted instances for second countability. Would you state the three as `theorem`s and bring them into scope where needed (`attribute [local instance]` after each, or `haveI` binders), or else say in each docstring that it is a target registered as an instance and which later statements rely on it?

## C02 — Four theorems of `Suggested.lean` hold by `rfl` and ask an implementer for nothing

`CadlagUnit.dist_eq_j1Dist` and `CadlagUnit.toTopologicalSpace_eq_generateFrom` (lines 265, 270) restate how `instMetricSpace` was built; `exponent_levyTripletCopy` and `hasLevyTriplet_levyTripletCopy_iff` (lines 710, 716) restate that one structure was copied field by field. All four are proved in the file by `rfl` or `Iff.rfl`. If they are sanity checks on the definitions, mark them as such in their docstrings (as the two `BorelSpace` instances already are: "a check, not a target") and drop them from the README's lists of things to prove (1.3, lines 249–250; 4.3, lines 1012–1016).

## C03 — The conversion `levyTripletCopy` is listed as mathematics this roadmap owns, but it exists only because two `Suggested.lean` files declare the same structure

4.3 (lines 1008–1025) and "Scope and ownership" (lines 1225–1226) make a target of converting InfinitelyDivisibleLawsAndTriangularArrays' `LevyTriplet` into the verbatim copy that LevyProcesses' `Suggested.lean` declares. In the library there is one triplet structure, owned by InfinitelyDivisibleLawsAndTriangularArrays §3.1, and LevyProcesses 1.2–1.4 are stated with it; the conversion then has nothing to convert. I checked both declarations: the copy in `TauCetiRoadmap/LevyProcesses/Suggested.lean` has the same five fields, which is why the transport is `Iff.rfl`. Say in 4.3 that the conversion is an artefact of the two signature files, keep it in `Suggested.lean` if it is needed to state `exists_isLevyProcessInLaw_map_one_eq`, and remove it from the list of what is owned. The mathematical content of that paragraph, that every infinitely divisible law is the time-one law of a Lévy process in law, stays as the target.

## N01 — `Suggested.lean` imports four other roadmaps' modules
Lines 2–5 import the `Suggested` modules of LevyProcesses, InfinitelyDivisibleLawsAndTriangularArrays, MathematicalStatisticsAsymptotic and MartingaleCentralLimitTheorem. The form for this file is `import Mathlib` and then only `TauCeti.*` modules. The alternatives are local copies of the few definitions used (as LevyProcesses does for the triplet) or a line in the module docstring saying why the imports are kept.

## N02 — "stand-in" in the README
Lines 100 and 1335 call the `[0,1]` carrier of `Suggested.lean` "a local stand-in". The README is read as a timeless specification; "`Suggested.lean` declares the carrier of §8.5 locally, since §8.5 declares no Lean name" says the same.

## N03 — One sentence of Billingsley is quoted in 1.2
Lines 196–197 quote a sentence of B, p. 124, in quotation marks. The bullet already states the fact in the roadmap's words; the locator alone is enough.

## N04 — Several declarations of `Suggested.lean` are API rather than headline statements
For example `Cadlag.concat_stop_shift`, `Cadlag.countable_setOf_jumpSize_pos`, `Cadlag.measurable_stepPath` and `CadlagUnit.dist_unitStepPath_unitPolygon_le`. None follows in one tactic (see below), so this is a matter of the file's size only; the README already carries them as targets.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 jumps, compact closure | `1_{[1,∞)}`; `Σ 2^{-k} 1_{[1-1/k,∞)}`; `t = 0` | jump 1 at 1 only; finitely many jumps > ε; `leftLim` at bottom = value, jump 0 | holds | none |
| 1.2 `j1EDist` | constants `a,b`; `λ = id`; `λ = 2t` | `min(1, ρ(a,b))`; bound ≤ `∫e^{-u}du = 1`; `logSlope = log 2` | Lean formula equals EK form as stated in Conventions | none |
| 1.2 convergence criterion | `1_{[1+1/n,∞)}`; spike `1_{[1,1+1/n)}`; general filter | converges with `λ_n(1)=1+1/n`; spike keeps value 1 at `λ⁻¹(1)`; filter version reduced to sequences by choosing `λ_i` from `d(x_i,y)` | iff holds in both directions | none |
| 1.3 Billingsley `d`, restriction | constants; `1_{[0,1-1/n)}` vs `1_{[0,1)}` on `[0,1]`; `restrictUnit 1 ∘ extendUnit` | `d(a,b)=ρ(a,b)`; distance 1 (time changes fix 1); `f(min(s,1)) = f(s)` | holds; negative control correct | none |
| 1.4 evaluations, uniqueness of laws | `J = ∅` in `measure_ext_of_eval`; `0` vs `1_{{1}}` on `[0,1]`; point mass at `⌊t⌋` | empty `J` gives equal total mass; the two paths agree for `s<1`; unit jump at every positive integer | holds | none |
| 1.5 `concat_stop_shift` | `s = 0`; `t < s`; `t ≥ s` | `y(t) = x(t)`; `x(min(t,s)) = x(t)`; `x(s+(t−s)) = x(t)` (truncated subtraction harmless) | true for every topological `E` | none |
| 2.1 mapping theorem | `δ_{1/n} → δ_0`, `h = 1_{(0,∞)}`; closed `F`, no separability | images `δ_1 ≠ δ_0`; `closure(h⁻¹F) ⊆ h⁻¹F ∪ D_h` gives the limsup bound | true, and true without `hsep` | R01 |
| 2.2 representation | `N(0,1+1/n)` on `ℝ`; `(0,2^{-k})` cells | quantiles `(1+1/n)^{1/2}Φ⁻¹(u) → Φ⁻¹(u)`; empty intersection | holds; K12 p. 25 cites B, Theorem 6.7 | none |
| 2.3 modulus `w'` | `1_{[1,∞)}`, `T=2`; `T = 0`; jumps at 1 and 3/2, `δ=3/4`, `T=3/2` | 0 for `δ<1`, 1 for `δ≥1`; `∞` (no partition); 1 (interval from 1 must pass 7/4) | Lean infimum matches the prose partition | none |
| 2.4 relative compactness | `A = ∅`; `n·1_{[1,∞)}`; `1_{[1/n,∞)}`; second jump at `3/2−1/n` | both sides true; `w'=0`, values unbounded; no limit (value 0 at 0); `w'=1` for `n≥3`, 0 at `n=2` | iff consistent with Checks | none |
| 2.5 tightness | `S = ∅`; point masses at `n`; at `e_n ∈ ℓ²` | both sides true; (ii) holds, (i) fails; (ii) holds, `x(0)` laws not tight | holds | none |
| 2.6 fdd and restrictions | spikes `1_{[1,1+1/n)}`; `1_{[t+1/n,∞)}` | fdd converge off `t=1`, no convergence; evaluation at `t` stays 0 against 1 | holds | none |
| 2.7 Aldous | path `1_{[1/2,∞)}`, `τ_n = 1/2−δ_n`; `n·1{U≤t}` | increment 1; increments vanish off probability `≤ δ_n`, `X_n(1/2)` not tight | sufficient not necessary; fixed-time tightness needed | none |
| 3.1 extrema and jumps | `1_{[1,∞)}−1_{[2,∞)}`; `1_{[1,∞)}+2·1_{[2,∞)}`, `T=3`; `1_{[1+1/n,∞)}` at `t=1` | running sup `1_{[1,∞)}`; max jump 2; sup 0 against 1 | holds | none |
| 3.2 first passage | `x=t`, `a=1`; `min(t,1)+t/n`; `≥` variant | 1; `n/(n+1) → 1` against `∞`; 1 against `∞` | hypothesis needed, strictness correct | none |
| 3.3 composition | `x=1_{[1,∞)}`, `y=1+t`, `y_n=1−1/n+t`; `y=min(t,1)` | `1_{[1/n,∞)}` (0 at 0) against constant 1; 0 against `1_{[1,∞)}` | both extra hypotheses needed | none |
| 3.4 Vervaat | `x=(−1,1,−1)`; `x=(1,−2)`; general `j`; `B=−1`; two minima | values 0,1,0,−1 = step path of `(1,−1,−1)`; `i=k`, fixed; both branches give `w_{i+j}−w_i` resp. `w_{j−k+i}+w_k−w_i`; fails; limit `(0,1,0,2,0) ≠ (0,2,0,1,0)` | identity and controls correct; formula always càdlàg | none |
| 4.1 step path and polygon | `k=0`; `s=(0,1,0)`, speed 2; `t=1` | both constant, distance 0 (needs `M≥0`); uniform distance 1 = max increment; factor 0 on `w(k+1)` | holds | none |
| 4.2 Donsker in `D` | `n=0`; `ρ=δ_0`; mean `μ≠0` | constant 0 path; zero path, `σ=0`; `√n μ t` not tight | holds | none |
| 4.3 Skorokhod | Bernoulli(`α/n`), `k_n=n`; `k_n=1`, Bernoulli(1/2); stopping-time increment | Poisson(`α`); limit not infinitely divisible; number of steps is past-measurable | holds; `k_n→∞` needed | none |
| 4.4 Lévy laws on `D`, modification | `ν=δ_b`; modified Poisson process | point mass at `bt`; modification is the Poisson process; `Y_t=lim X_q` | holds | none |
| 4.5 domain of attraction | Cauchy, `a_n=n`; centring `b_n` at `t=1/2`; `n=0` | `S_n/n` Cauchy; shift `−(n−⌊n/2⌋)m/√n → ∓∞`; `j·b_0/0 = 0` harmless | holds | none |
| 4.6 martingale FCLT | `σ=0`; mixture `η∈{1,2}`; indicator `1{⌊nτ⌋≤j<⌊n(τ+δ)⌋}` | zero limit; sums of squares `→ η²t`; indicator is `F_n(j)`-measurable; max → 0 follows from monotone sums of squares | holds; McLeish's vanishing maximum is derivable | none |

- Downstream use: Donsker in `D([0,∞);ℝ)` (README headline), 5 clauses: i.i.d. steps → Mathlib `Measure.infinitePi`; centred, finite variance → Mathlib; step path → 4.1; convergence in law on `D` → 1.2 and Mathlib `TendstoInDistribution`; `σB` → StochasticCalculus §1.2 with `Cadlag.ofContinuous`.
- Downstream use: Skorokhod's theorem as used for DLG, Theorem 2.1.1 (README 4.3, 4.5), 5 clauses: converging row sums → Mathlib `Measure.pi`; infinite divisibility → InfinitelyDivisibleLawsAndTriangularArrays §2.1; Lévy law on `D` → LevyProcesses 1.1 and 4.4; domain of attraction → InfinitelyDivisibleLawsAndTriangularArrays §7.3; convergence on `D` → 1.2.
- Downstream use: first-passage times of the rescaled walk (Examples of Layer 4), 4 clauses: functional → 3.2; continuity at Brownian paths → StochasticCalculus §6.1; mapping theorem → 2.1; limit → 4.2. Written out as a Lean statement, it elaborates at the pins. The separability clause of 2.1 has no provider at the pins on `D([0,1];ℝ)` (R01).
- Source locators checked against the text: 6 (K12 Definition 6.6 and Corollary 6.7, p. 36, Kor11 lines 2010–2030; Proposition 6.9(i) and its proof, p. 37, lines 2049–2060; the citation of B, Theorem 6.7 on p. 25, line 1383; DLG Theorem 2.1.1 and its proof, printed p. 46 of the revised version, lines 2514–2522).
- Library declarations opened at the pin: 24 Mathlib names of the supplier contracts (each found in the file the README names), `ProbabilityMeasure.map` and `Measure.map` (the push-forward by a non-a.e.-measurable map is a Dirac junk value, which no statement here relies on), `IsBrownianReal`.
- Cross-roadmap citations resolved on main: OptimalTransport §8.5; StochasticCalculus §§1.2, 1.5, 6.1; LevyProcesses 1.1–1.4, 5.1; InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 2.4, 3.1–3.3, 3.7, 5.2, 5.3, 7.3 and the Examples of Layer 4; MartingaleCentralLimitTheorem 1.1, 1.3; MathematicalStatisticsAsymptotic 1.1, 2.2; and BienaymeGaltonWatsonTrees 2.4, 2.5 at its open head. All present with the cited content.
- Dependency check: `depcheck: 22 roadmaps, 97 edges, 0 problem(s)`.
- Elaboration: the targeted build succeeds; `sorry` and the module-system notice are the only warnings. One-tactic probe: each of the 54 `sorry` bodies replaced by `rfl`, `simp` or `infer_instance`; none closed. Elaborated types of the two section-variable theorems of 2.1 compared with the README: all binders present.

Overlap check: read OptimalTransport, StochasticCalculus, LevyProcesses, InfinitelyDivisibleLawsAndTriangularArrays, MathematicalStatisticsAsymptotic, GromovHausdorffProkhorov, BienaymeGaltonWatsonTrees, KestenStigumAndCriticalBranching; `D([0,1];E)` and its Polish structure: OptimalTransport §8.5 (this roadmap owns only the metric `d` and the J1 results on it); discrete Vervaat transform: BienaymeGaltonWatsonTrees 2.5; nothing else shared.

Source independence: 6 passages compared with 2 sources (K12, DLG), none shared; largest share Billingsley, about 46 of 97 locators; contents not compared with Billingsley (text and contents page not readable); from the README's own locators, Layer 1 draws on B §§12 and 16 with EK §§5 and 7, Layer 2 on B §§2, 6, 13, 16 with EK §§6–8, in no single source's order.

Research link: 4.3 is the reduction of functional to one-dimensional convergence that Duquesne–Le Gall (2002) invoke in the proof of their Theorem 2.1.1; 2.2 and 3.4 are the representation theorem and Vervaat transform on `D` used by Kortchemski (arXiv:1110.2163) for conditioned Galton–Watson trees. Rests on both texts as read.

## Not verifiable

- Billingsley, *Convergence of Probability Measures* (all B locators in 1.1–2.7, 3.1, 4.2): publisher page refused; no legal copy found.
- Ethier–Kurtz, Chapter 3 (all EK locators in 1.1–2.7): publisher page refused; no legal copy found.
- Skorokhod 1956 and 1957 (1.1, 1.2; Theorem 2.7 in 4.3, 4.5): journal page refused; no legal copy found. The use of "Theorem 2.7 in Skorokhod" is confirmed second-hand in DLG, proof of Theorem 2.1.1.
- Aldous 1978 (2.7, 4.6): the open journal page returned no readable file.
- Kallenberg, Lemma 7.3, p. 149 (4.3, through the supplier): not fetched.

Automatic checks set aside as false positives: the declaration names of the external library random-trees-lean in the prior-formalization table were reported as found in no pinned library; they are that library's names and are labelled so.

## Source issues

- none

## For the human reviewers

- **Not tested.** Billingsley has the largest share of the locators (about 46 of 97); neither its text nor its contents page could be read, so wording and arrangement were not compared with it. Ethier–Kurtz, Skorokhod and Aldous were not readable either.
- **Licence.** `TauCetiRoadmap/SkorokhodSpace/README.md`, lines 1445–1497, states that several names and definition bodies of `Suggested.lean` coincide with random-trees-lean (the author's own, Apache-2.0, tag `v1.0.1`). I did not open that repository.
- **Licence.** The same section, lines 1499–1515, reports that `j1EDist` shares its name with a declaration of BranchingProcess (another author, Apache-2.0) for a different object. I did not open that repository.
