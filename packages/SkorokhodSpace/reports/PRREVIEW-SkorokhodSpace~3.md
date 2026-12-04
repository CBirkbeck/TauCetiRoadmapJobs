# Review of SkorokhodSpace (pull request #3527 at 85734ec)

**Verdict:** accepted

**Summary.** Accepted: this head repairs the one finding of the previous review (the mapping theorem of 2.1 is now stated without the separability hypothesis, with the closed-set portmanteau route), and a full re-read found no false or unsupported statement: every Check and degenerate case I recomputed holds, the Lean statements say what the README says, and all supplier citations resolve on main in the right direction. There are two small corrections and three format notes, none blocking. For the human reviewers: Billingsley, Ethier–Kurtz, Skorokhod, Aldous and Kallenberg could not be read from a legal copy, so most page locators remain unverified, and the README declares name and body overlap with two Apache-2.0 Lean libraries.

## C01 — Three `Prop`-valued instances of `Suggested.lean` still have `sorry` bodies

`Cadlag.metrizableSpace`, `Cadlag.separableSpace` and `Cadlag.polishSpace` (`TauCetiRoadmap/SkorokhodSpace/Suggested.lean`, lines 173, 179, 203) are targets written as `instance … := by sorry`. Their docstrings now say so and name the statements that rely on them, which is one of the two repairs offered last time, and no data is admitted (the three classes are propositions). But the rule for this file is that no `instance` has a `sorry` body, and the repository's automatic check of that rule keeps failing on these three lines, so the point will come back at every round.

The other repair removes it for good: state each as a `theorem` with the same signature and follow it with `attribute [local instance]` (the later statements, for example `Cadlag.tendsto_map_comp` and `exists_tendsto_ae_of_tendsto` on `Cadlag E`, then elaborate unchanged). The sentence of the description "gives every definition a real body" would then also be literally true of every `instance`.

## C02 — The infinitesimality of i.i.d. rows, the first input of the route of 4.3, is a target nowhere

Step 1 of the route of 4.3 (README line 1014) takes "the rows are infinitesimal" from the Examples of Layer 4 of InfinitelyDivisibleLawsAndTriangularArrays. On main that passage mentions the fact in a subordinate clause of an example about Kallenberg's Corollary 7.9 ("for which infinitesimality follows from tightness of the row sums"); it is not a target there and the supplier's `Suggested.lean` has no declaration for it (only `IsInfinitesimalArray` and its characteristic-function form, §5.1). An implementer of 4.3 therefore has to prove it without any roadmap asking for it.

The smallest change is one bullet in 4.3: for laws `ρ_n` and `k_n → ∞` such that the sums of `k_n` independent draws from `ρ_n` converge in law, `ρ_n → δ_0`, that is, the array of i.i.d. rows is infinitesimal in the sense of that roadmap's §5.1 (Kallenberg, Lemma 7.3, p. 149; the README's supplier contract already gives this locator and the counterexample for bounded `k_n`).

## N01 — `Suggested.lean` imports four other roadmaps' modules
Lines 2–5 import the `Suggested` modules of LevyProcesses, InfinitelyDivisibleLawsAndTriangularArrays, MathematicalStatisticsAsymptotic and MartingaleCentralLimitTheorem. The form for this file is `import Mathlib` followed only by `TauCeti.*` modules. The alternative is local copies of the few definitions used (`IsLevyProcessInLaw`, `IsLevyProcess`, `IsInfinitelyDivisible`, `LevyTriplet`, `TendstoInProbability`, `IsMartingaleDiffArray`), as LevyProcesses does for the triplet; `levyTripletCopy` and its two `rfl` checks then disappear.

## N02 — "In the prototype" in the supplier contracts
README line 1348 says "In the prototype, `levyTripletCopy` converts between the two types". The README is timeless; "In `Suggested.lean`" says what is meant.

## N03 — "Kolmogorov's inequality" in the route of 4.2 names no declaration
Step (b) of the route of 4.2 (line 963) bounds `max_{j≤nt} |S_j|` by Kolmogorov's inequality, which Mathlib does not have under that name at the pin. Doob's maximal inequality for nonnegative submartingales, `MeasureTheory.maximal_ineq` (`Mathlib/Probability/Martingale/OptionalStopping.lean`), applied to `S_j²`, gives the same bound; naming it in the route and in the *Needs:* line of 4.2 would say where the input comes from.

## Verified sound

Earlier findings, checked against this head. R01 (separability hypothesis in 2.1): repaired; `tendsto_map_of_ae_continuousAt` has no `hsep`, 2.1 gives the route `closure(h⁻¹F) ⊆ h⁻¹F ∪ D_h` and keeps the relation to MathematicalStatisticsAsymptotic 2.2 as a remark. C01 (sorry-bodied instances): partly; the docstrings now say "This target is registered as an instance", the bodies are unchanged (C01 above). C02 (four `rfl` theorems): repaired; each docstring says "a check, not a target" and 1.3 and 4.3 no longer list them as things to prove. C03 (`levyTripletCopy` as owned mathematics): repaired; 4.3 and the scope section call it "an artefact of the two supplier signature files". N01 (imports): unchanged (N01 above). N02 ("stand-in"): repaired, apart from "prototype" (N02 above). N03 (quoted sentence of Billingsley): repaired. N04 (API-sized declarations): unchanged, the author's choice.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 jumps, `ofFun` | `1_{[1,∞)}`; `Σ 1_{[1−1/k,1)}`; `t = 0` | jump 1 at 1; no left limit at 1, `f(0) = 0` so junk value is constant 0; `leftLim` at bottom is the value | holds | none |
| 1.2 J1 metric and convergence | constants `a,b`; `1_{[1+1/n,∞)}`; spike `1_{[1,1+1/n)}`; arbitrary filter | `min(1, ρ(a,b))` at `λ = id`; converges; value 1 at `λ⁻¹(1) ≤ 2`; filter form reduces to sequences via a gauge of `x` alone | holds both directions | none |
| 1.3 unit interval, restrictions | `1_{[0,1−1/n)}` vs `1_{[0,1)}` on `[0,1]`; constants; `1_{[1−1/n,1]}` under `extendUnit` | distance 1 on `[1−1/n,1)`; `d = ρ(a,b)`; images converge on the half-line, preimages do not: no embedding, so Polishness of `[0,1]` is not derivable from 1.2 | holds; dependence on OptimalTransport §8.5 is real | none |
| 1.4 evaluations, Borel σ-algebra | `0` vs `1_{{1}}`; `J = ∅`; point mass at `⌊t⌋`; `S ∪ (1,∞)` | agree for `s < 1`; equal total mass; unit jump at every positive integer; dense in `ℝ≥0`, giving generation on `[0,1]` through `extendUnit` | holds | none |
| 1.5 `concat_stop_shift` | `t < s`; `t ≥ s`; `s = 0` | `x(min(t,s)) = x(t)`; `x(s + (t − s)) = x(t)`; `y = x`; all three formulas càdlàg, no junk branch | true for every topological `E` | none |
| 2.1 mapping theorem | `δ_{1/n} → δ_0`, `h = 1_{(0,∞)}`; closed `F` | images `δ_1` vs `δ_0`; `limsup P_n(h⁻¹F) ≤ Q(closure) ≤ Q(h⁻¹F ∪ D_h) = (Q.map h)(F)` | true without separability | none (R01 repaired) |
| 2.2 representation | `N(0, 1+1/n)`; cells `(0, 2^{−k})` | `(1+1/n)^{1/2} Φ⁻¹(u) → Φ⁻¹(u)`; empty intersection | holds; K12 p. 25 cites B, Theorem 6.7 | none |
| 2.3 modulus `w'` | `1_{[1,∞)}`, `T=2`; spike `1_{[1,1+h)}`; jumps at 1, 3/2 with `δ=3/4`, `T=3/2`; `T=0`; `δ=0`; `E=(0,1]` | 0 for `δ<1`, 1 for `δ≥1`; 0 for `δ<h`, 1 for `δ≥h`; 1 (interval from 1 passes 7/4); `∞`; 0; `w' → 0` with no left limit at 1 | Lean infimum matches the prose | none |
| 2.4 relative compactness | `A = ∅`; `n·1_{[1,∞)}`; `1_{[1/n,∞)}`; second jump at `3/2 − 1/n` | both sides true; `w' = 0`, values unbounded; no limit; `w' = 1` for `n ≥ 3`, 0 at `n = 2` | holds | none |
| 2.5 tightness | `S = ∅`; point masses at `n`; at `e_n ∈ ℓ²` | both sides true; (ii) holds, (i) fails; `x(0)` laws not tight | holds; `K` itself (not a neighbourhood) is right by 2.4 | none |
| 2.6 fdd and restrictions | spikes; `1_{[t+1/n,∞)}`; `1_{{1}}` on `[0,1]` | fdd converge off `t=1`, no convergence; evaluation 0 against 1; `f(1)` continuous | holds | none |
| 2.7 Aldous | `1_{[1/2,∞)}`, `τ_n = 1/2 − δ_n`; `n·1{U≤t}`; Poisson with `F_0 ∋ J` | increment 1; increments vanish off probability `≤ δ_n`, `X_n(1/2)` not tight; increment `≥ 1` with probability `→ 1 − e^{−λ}` | sufficient not necessary; both controls correct | none |
| 3.1 extrema and jumps | `1_{[1,∞)} − 1_{[2,∞)}`; `1_{[1,∞)} + 2·1_{[2,∞)}`, `T=3`; `1_{[1+1/n,∞)}`, `t=1` | running sup `1_{[1,∞)}`; 2; sup 0 against 1 | holds | none |
| 3.2 first passage | `x=t`, `a=1`; `min(t,1) + t/n`; jump down at 1 then up at 3; `x(0) ≥ a` | 1; `n/(n+1) → 1` against `∞`; hypothesis fails at `s = 2` (sup 1 not `< a`); passage 0, continuous | hypothesis needed and sufficient in the cases tried | none |
| 3.3 composition | `x=1_{[1,∞)}`, `y=1+t`, `y_n = 1−1/n+t`; `y=min(t,1)`; `1+(1−t)sin(1/(1−t))`; bounded strictly increasing `y` | `1_{[1/n,∞)}` against constant 1; 0 against `1_{[1,∞)}`; clock `≥ t ≥ 0`, no left limit at 1; crossing time `→ ∞`, harmless | both hypotheses needed; `D_↑` closed | none |
| 3.4 Vervaat | `(−1,1,−1)`; `(1,−2)`; general `i, j`; `B=−1`; two minima; `f(0) ≠ 0` at the junction | 0,1,0,−1; `i=k`, fixed; `w_{i+j} − w_i` and `w_j + w_k − w_i`; `g₁ = 0`, fails; `0,2,0,1,0` vs limit `0,1,0,2,0`; both branches give `f(1) − m` | identity and controls correct | none |
| 4.1 step path and polygon | `k=0`; `(0,1,0)` at speed 2; `t=1`; rows `n=0` | both constant, distance 0; uniform distance 1 = largest increment; `w_k` on both; empty supremum 0 | holds | none |
| 4.2 Donsker in `D` | `n=0`; `ρ=δ_0`; mean `μ≠0`; largest jump, `n=1`, `T=1/2` | zero path; `σ=0`; `√n μ t`; no index, 0 | holds | N03 |
| 4.3 Skorokhod | Bernoulli(`α/n`); `k_n=1`, Bernoulli(1/2); `j_n/k_n → 0` | Poisson(`α`); limit not infinitely divisible; sums of `j_n` draws `→ 0` | holds; `k_n → ∞` needed | C02 |
| 4.4 Lévy laws on `D`, modification | `ν=δ_b`; modified Poisson process; row `n=0` | point mass at `bt`; modification is the Poisson process; `ρ_0 = δ_0` harmless | holds | none |
| 4.5 domain of attraction | Cauchy, `a_n=n`; centring at `t=1/2`; `n=0` | `S_n/n` Cauchy; shift `−(n−⌊n/2⌋)m/√n`; `j·b_0/0 = 0` | holds | none |
| 4.6 martingale FCLT | `η∈{1,2}` mixture; vanishing maximum; stopped indicator array | sums of squares `→ η²t`; monotone `V_n → σ²t` uniformly, so `max X² → 0`; `F_n(j)`-measurable, sums of squares `→ 0` | holds; McLeish's vanishing maximum is derivable | none |

- Downstream use: Donsker in `D([0,∞);ℝ)` (README headline), 5 clauses: i.i.d. steps → Mathlib `Measure.infinitePi`; centred, finite variance → Mathlib `MemLp`, `variance`; step path → 4.1; convergence in law on `D` → 1.2 with Mathlib `TendstoInDistribution`; `σB` → StochasticCalculus §1.2 with `Cadlag.ofContinuous`.
- Downstream use: Skorokhod's theorem as used for DLG, Theorem 2.1.1 (4.3, 4.5), 5 clauses: converging row sums → Mathlib `Measure.pi`; infinite divisibility → InfinitelyDivisibleLawsAndTriangularArrays §2.1; Lévy law on `D` → LevyProcesses 1.1 and 4.4; domain of attraction → that roadmap's §7.3; convergence on `D` → 1.2.
- Downstream use: first-passage times of the rescaled walk (Examples of Layer 4), 4 clauses: functional → 3.2; hypothesis at Brownian paths → StochasticCalculus §6.1; mapping theorem → 2.1; limit → 4.2. Written as a Lean statement against the file, it elaborates at the pins with no extra hypothesis.
- Source locators checked against the text: 6 (K12 Definition 6.6 and Corollary 6.7, p. 36, Kor11 lines 2010–2030; Proposition 6.9(i) and its proof, p. 37, lines 2049–2060; the citation of B, Theorem 6.7, p. 25, line 1383; DLG Theorem 2.1.1 and its proof, p. 46 of the revised version, lines 2514–2522).
- Library declarations opened at the pin: 23 Mathlib names of the supplier contracts, each in the file the README names (among them `MeasureTheory.Measure.exists_measurable_map_eq`, `MetricSpace.ofDistTopology`, `isCompact_closure_of_isTightMeasureSet` for T2 Borel spaces, `isTightMeasureSet_of_isCompact_closure` for complete pseudo-metric spaces); `ProbabilityMeasure.map` takes a bare function at the pin; no Skorokhod space, J1 metric, a.e.-continuous mapping theorem or representation theorem in Mathlib or Tau Ceti.
- Cross-roadmap citations resolved on main: OptimalTransport §8.5; StochasticCalculus §§0.1, 1.2, 1.5, 6.1, 6.6; LevyProcesses 1.1–1.4, 5.1; InfinitelyDivisibleLawsAndTriangularArrays §§2.1, 2.4, 3.1–3.3, 5.2, 5.3, 7.3 and the Examples of Layer 4; MartingaleCentralLimitTheorem 1.1, 1.3; MathematicalStatisticsAsymptotic 1.1, 2.2; and BienaymeGaltonWatsonTrees 2.4, 2.5 with `lukasiewiczPath` and `vervaatIndex` at its open head. All present with the cited content.
- Dependency check: `depcheck: 22 roadmaps, 97 edges, 0 problem(s)`. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (54 declarations). The statements are those of the head the previous review probed except for 2.1, so its one-tactic probe stands; re-tried here: `concat_stop_shift` by `rfl`/`simp` and `measurable_firstPassage` by `measurability`/`fun_prop`, both stay open. Elaborated types of the two section-variable theorems of 2.1 and of `tendsto_map_comp`, `measure_ext_of_eval` and `isTightMeasureSet_of_aldous` compared with the README: all binders present, both `BorelSpace` instances included.

Overlap check: read OptimalTransport, StochasticCalculus, LevyProcesses, InfinitelyDivisibleLawsAndTriangularArrays, MathematicalStatisticsAsymptotic, MartingaleCentralLimitTheorem, GromovHausdorffProkhorov, BienaymeGaltonWatsonTrees, KestenStigumAndCriticalBranching; `D([0,1];E)` and its Polish structure: OptimalTransport §8.5 (this roadmap owns only the metric `d` and the J1 results on it); discrete Vervaat transform: BienaymeGaltonWatsonTrees 2.5; extended continuous mapping theorem for separable limits: MathematicalStatisticsAsymptotic 2.2 (2.1 here is the classical law-level theorem, a different statement); nothing else shared.

Source independence: 6 passages compared with 2 sources (K12, DLG), none shared; largest share Billingsley, about 54 of 128 locators; contents not compared with Billingsley (text and contents page not readable); by the README's own locators, Layer 1 draws on B §§12, 16 with EK §§5, 7, Layer 2 on B §§2, 6, 13, 16 with EK §§6–8, in no single source's order.

Research link: 4.3 is the reduction of functional to one-dimensional convergence that Duquesne–Le Gall (2002) invoke in the proof of their Theorem 2.1.1; 2.2 and 3.4 are the representation theorem and Vervaat transform on `D` used by Kortchemski (arXiv:1110.2163) for conditioned Galton–Watson trees. Rests on both texts as read.

## Not verifiable

- Billingsley, *Convergence of Probability Measures* (all B locators of the sampled items 1.2–2.7, 3.1, 4.2): the publisher's page gives no open text; no legal copy found.
- Ethier–Kurtz, Chapter 3 (all EK locators of 1.2, 1.4, 2.3–2.7): the publisher's page gives no open text; no legal copy found.
- Skorokhod 1956 and 1957 (1.2; Theorem 2.7 in 4.3, 4.5): the journal page gives no open text. The use of "Theorem 2.7 in Skorokhod" is confirmed second-hand in DLG, proof of Theorem 2.1.1.
- Aldous 1978 (2.7, Examples of Layer 2, 4.6): the journal's landing page offered no file, and no copy was found on the author's page.
- Kallenberg, Lemma 7.3, p. 149 (4.3, through the supplier): paywalled.

Automatic checks set aside as false positives: none. (The declaration names of the external library random-trees-lean in the prior-formalization table are found in no pinned library; they are that library's names and are labelled so.)

## Source issues

- none

## For the human reviewers

- **Not tested.** Billingsley has the largest share of the locators (about 54 of 128); neither its text nor its contents page could be read, so wording and arrangement were not compared with it. Ethier–Kurtz, Skorokhod, Aldous and Kallenberg were not readable either.
- **Licence.** `TauCetiRoadmap/SkorokhodSpace/README.md`, lines 1392–1475, states that several names and definition bodies of `Suggested.lean` coincide with random-trees-lean (the author's own, Apache-2.0, tag `v1.0.1`). I did not open that repository.
- **Licence.** The same section, lines 1477–1493, reports that `j1EDist` shares its name with a declaration of BranchingProcess (another author, Apache-2.0) for a different object. I did not open that repository.
