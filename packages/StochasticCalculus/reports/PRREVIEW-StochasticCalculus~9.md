# Review of StochasticCalculus (pull request #6410 at 579fa0f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 1448 changed lines since `a253abd`. Every passage the diff adds or changes was read against the sections of GeneralTheoryOfProcesses and SemimartingaleIntegration it cites (each cited target opened at this head), against the pinned Mathlib and Tau Ceti, and `Suggested.lean` was elaborated and probed. Two sentences of the new text assert false mathematics: §2.5 says the jumps of a càdlàg adapted process are exhausted by times that are each predictable or totally inaccessible, and §2.2 states that a local martingale of class DL is a martingale with no adaptedness hypothesis. There are three small corrections and two format notes, none blocking, and two questions of ownership and licence are left to the human reviewers.

## R01 (P2) — §2.5 says the jumps of a càdlàg adapted process are exhausted by disjoint graphs of times "each predictable or totally inaccessible"; the times are accessible or totally inaccessible, and only a cover by predictable graphs exists

In the paragraph on the continuous-filtration characterization (`README.md` line 1224) the new text reads: "the jumps of a càdlàg adapted process are exhausted by stopping times with disjoint graphs, each predictable or totally inaccessible (GeneralTheoryOfProcesses §§1.10–1.11)". An implementer who takes this as the interface will look for a theorem that does not exist. The cited section says something else: GeneralTheoryOfProcesses §1.11, target 6, gives the jump set as a disjoint union of graphs of stopping times "each accessible or totally inaccessible", and separately a *cover* by graphs of predictable times and of totally inaccessible times; equality with predictable graphs is stated only for a predictable process.

The roadmap's own example refutes the sentence. In §0.5 take the two-outcome time τ = 1 on A, 2 on Aᶜ, with 0 < P(A) < 1 and `F_t` trivial (completed) for t < 1. The process `1_[τ,∞)` is càdlàg and adapted, with jump set the graph of τ. A stopping time T with graph inside it equals 1 on some A' ⊆ A. If T is predictable, the time-1 section A' of `[T,∞)` lies in `F_(1−)`, so P(A') ∈ {0,1}, hence P(A') = 0; if T is totally inaccessible, P(T = 1) = 0 because the constant 1 is predictable. So no countable family of such times covers `{1}×A`, which has probability P(A) > 0. The time τ restricted to A is accessible and not predictable.

The smallest repair is to restate the supplier's result: "the jump set of a càdlàg adapted process is the disjoint union of the graphs of countably many stopping times, each accessible or totally inaccessible, and is covered by the graphs of countably many predictable times and totally inaccessible times". The two directions of the proof that follow do not use the false form.

## R02 (P2) — The new target of §2.2 "a local martingale of class DL is a martingale" is false without adaptedness

Among the statements §2.2 now asks to be proved "in addition" (`README.md` line 933) is: "A local martingale (GeneralTheoryOfProcesses §2.6) of class DL is a martingale". The scope section and the consumers paragraph name it as a target of this roadmap, and FinancialMathematics is said to use it. As stated it cannot be proved: Mathlib's `Martingale` contains `StronglyAdapted`, while `Locally` and `TauCeti.IsClassDL` see the process only up to null sets. The route given ("the martingale identities pass to the limit") delivers the conditional-expectation identities and integrability, not adaptedness. §2.4 of the same README makes this point ("Native `Locally` alone does not assert literal adaptation") and states its two neighbouring results for a *strongly adapted* local martingale.

An instance: Ω = [0,1] with Lebesgue measure and its Borel σ-algebra, N the Cantor set, `F_t = {∅, Ω, N, Nᶜ}` for all t, N' = N ∩ [0,1/3], and `M_t = 1_{N'}`. The times τ_n = 0 on N and ∞ off N are stopping times, constant in n, and tend to ∞ almost surely, so they localize; every stage `1_{τ_n>0}M^(τ_n)` is the zero process, a càdlàg martingale. So M is a local martingale in the sense of GeneralTheoryOfProcesses §2.6. Every stopped value is `1_{N'}`, which is 0 almost surely, so M is of class DL. But `1_{N'}` is not `F_t`-measurable, so M is not a martingale.

The smallest repair is the hypothesis the neighbouring results carry: "A strongly adapted local martingale of class DL is a martingale" (or state it on a complete filtration, where adaptedness follows from GeneralTheoryOfProcesses §2.5, target 5). The Check of §2.2 that quotes the same sentence (line 980) should then say the same.

## C01 — §0.2 now says indistinguishability is Mathlib's `ProbabilityTheory.Indistinguishable`, but `Suggested.lean` still declares its own

The changed sentence of §0.2 (line 358) replaces "Define `Indistinguishable P X Y`" by "Indistinguishability is Mathlib's `ProbabilityTheory.Indistinguishable P X Y`". `Suggested.lean` line 50 still has `def Indistinguishable (P : Measure Ω) (X Y : ℝ≥0 → Ω → ℝ)` with the body of Mathlib's definition (`Mathlib/Probability/Process/Indistinguishable.lean`), and inside the roadmap's namespace every statement of the file resolves to this local copy, not to Mathlib's. Either remove the local definition (the file already opens `ProbabilityTheory`), or say in §0.2 that the Lean file keeps a real-valued copy.

## C02 — The summary's account of what `Suggested.lean` cannot state no longer matches its module docstring

The overview now ends "vector SDEs cannot be stated there and are specified in the layers" (line 71), the clause on the semimartingale Itô formula having been removed. The module docstring still lists as not statable the semimartingale Itô and Stratonovich formulas (of which §5.1's continuous form on open domains and §5.3 remain this roadmap's), the Hardy boundary representation, the diffusion generator and the independent-extension branch of Dambis–Dubins–Schwarz. The overview also gains a headline sentence, "Brownian motion is a semimartingale, and this integral is its semimartingale integral" (§3.4); it is not statable at the pins either (neither `IsSemimartingale` nor `semimartIntegral` occurs in the pinned Mathlib or Tau Ceti), and the docstring does not name it. Keeping "the semimartingale Itô formula on open domains and vector SDEs cannot be stated there" in the overview, and adding the identification of §3.4 to the docstring's list with the missing carrier, would make the two agree.

## C03 — The description does not say that this folder's `Suggested.lean` loses four declarations

The description's item on StochasticCalculus speaks only of the README. The change also removes `IsLocalMartingale`, `ElementaryIntegrand`, `ElementaryIntegrand.toProcess` and `ElementaryIntegrand.integral` from `Suggested.lean`, rewrites `IsItoIntegral` over grid data with `TauCeti.Finance.simpleHolding` and `TauCeti.Finance.simpleGains`, and spells the nine local-martingale hypotheses and conclusions as Mathlib's `Locally (fun Y => Martingale Y F P)`. A sentence such as "StochasticCalculus's `Suggested.lean` drops its local `IsLocalMartingale` and `ElementaryIntegrand` (with `toProcess`, `integral`); `IsItoIntegral` is restated on grid data through Tau Ceti's simple holdings and gains, and local martingales are written with Mathlib's `Locally`" would tell a reader of the file what changed.

## N01 — A Tau Ceti theorem is named without its namespace

In §3.2 (line 1318) `isItoIntegral_iff_exists_elementaryIntegrand_approx` is the pinned `TauCeti.Probability.isItoIntegral_iff_exists_elementaryIntegrand_approx` (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`); written bare, it reads as a declaration of this roadmap, which it is not.

## N02 — Two `*Needs:*` lines omit a section their text cites

§0.5 cites GeneralTheoryOfProcesses §1.3, targets 5–6, for the predictable interval `(η,τ]` of two stopping times; those targets list the other intervals, and `(η,τ]` is in §1.2 (Tau Ceti's predictable stochastic intervals), which the `*Needs:*` line of §0.5 lacks. §3.2 cites SemimartingaleIntegration §1.1 (target 8) twice, and its `*Needs:*` line lists only §1.2.

## Supplier citations of the changed sections

"GTP" is GeneralTheoryOfProcesses and "SI" SemimartingaleIntegration, both read at this head; "t" abbreviates "target".

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.0 | GTP §0.3 (t7) | yes | yes | `vectorMeasureIcc` restated without `DenselyOrdered` |
| 0.0 | GTP §4.1 (t2–3, 6, 8, 10) | yes | yes | interval masses, variation, linearity, bound, jump of the integral |
| 0.2 | GTP §1.2 | yes | yes | t7, left-continuous adapted processes |
| 0.2 | GTP §1.3 | yes | yes | t3 minima, maxima, suprema; t1 gives `{τ<σ}∈F_(σ−)`; t5 restrictions |
| 0.2 | GTP §1.4 | yes | yes | generation by `[τ,∞)` in the section's text; t2–4 |
| 0.2 | GTP §1.5 | yes | yes | t3; the Check for `ℝ≥0` |
| 0.2 | GTP §§1.6–1.8 | yes | yes | §1.7 t4, §1.8 t4–6: finite measure, arbitrary filtration |
| 0.2 | GTP §1.9 | yes | yes | t5 |
| 0.2 | GTP §1.10 | yes | yes | t3 |
| 0.4 | GTP §§1.1–1.4 | yes | yes | §1.1 t2, t5; §1.3 t6; §1.4 t1, t4 |
| 0.4 | GTP §1.7 (t3) | yes | yes | usual conditions |
| 0.5 | GTP §1.3 (t2, 5–6) | yes | partly | `(η,τ]` is not in t5–6 (N02) |
| 0.5 | GTP §1.5 (t3, Check) | yes | yes | |
| 0.5 | GTP §1.8 (t6) | yes | yes | |
| 0.5 | GTP §1.9 (t5) | yes | yes | |
| 0.6 | StandardDistributions Layers 1–2 | yes (main) | not re-read | citation unchanged from main, moved into a `*Needs:*` line |
| 2.1 | SI §1.1 | yes | yes | transforms of simple processes |
| 2.1 | GTP §2.1 | yes | yes | t10 |
| 2.2 | GTP §2.1 (t8, t9) | yes | yes | |
| 2.2 | GTP §2.3 (t7–9) | yes | yes | |
| 2.2 | GTP §2.4 (t2, t7–8) | yes | yes | |
| 2.2 | GTP §2.6 | yes | yes | the definition; see R02 |
| 2.2 | GTP §2.7 (t1–2) | yes | yes | |
| 2.3 | GTP §0.1 | yes | yes | t5–8 |
| 2.3 | GTP §2.1 (t1, t2, t3–5) | yes | yes | |
| 2.3 | GTP §2.3 (t8–9) | yes | yes | |
| 2.3 | GTP §1.5, §1.9 | yes | yes | |
| 2.3 | GTP §4.5 | yes | yes | t5–7 |
| 2.4 | GTP §2.5 (t1–3, t6, t8) | yes | yes | adaptation on a complete filtration is t5 |
| 2.4 | GTP §2.6 (t1, t2, t6–10) | yes | yes | |
| 2.5 | GTP §§3.1–3.4 | yes | yes | |
| 2.5 | GTP §3.3 (t1), §4.3 (t4) | yes | yes | |
| 2.5 | GTP §4.6 (t8) | yes | yes | |
| 2.5 | GTP §4.8 (t6) | yes | yes | |
| 2.5 | GTP §§1.10–1.11 | yes | no | accessible, not predictable (R01) |
| 2.5 | GTP §4.5 | yes | yes | t7–8 |
| 2.5 | GTP §1.3, §1.4 | yes | yes | |
| 2.5 | SI §2.2 | yes | yes | |
| 2.5 | SI §2.5 (t4) | yes | yes | |
| 3.1 | GTP §2.7 (t2) | yes | yes | |
| 3.1 | GTP §3.3 (t3) | yes | yes | with t2 for the value on a rectangle |
| 3.1 | GTP §4.6 (t11) | yes | yes | |
| 3.1 | SI §2.2 | yes | yes | `predQuadVariationMeasure`, t5 |
| 3.2 | GTP §1.12 | yes | yes | `ofGridSeq`, t11 |
| 3.2 | SI §1.1 (t8) | yes | yes | |
| 3.2 | SI §1.2 (t1) | yes | yes | |
| 3.3 | GTP §1.12 (t9) | yes | yes | |
| 3.3 | SI §1.2 (t4) | yes | yes | |
| 3.3 | SI §2.1 (t3) | yes | yes | |
| 3.3 | SI §2.3 (t4–5) | yes | yes | |
| 3.3 | SI §5.2 (t3) | yes | yes | |
| 3.3 | SI §5.4 (t2, t4, t7) | yes | yes | |
| 3.3 | SI §8.5 (t9) | yes | yes | |
| 3.4 | SI §2.1, §2.3, §3.1 | yes | yes | |
| 3.4 | SI §4.3 (t10), §4.5 (t1, t3), §4.6 | yes | yes | |
| 3.4 | SI §5.1 (t2), §5.3 (t2, t3) | yes | yes | |
| 3.4 | SI §5.4 (t3, t4, t7), §5.5 (t1, t2) | yes | yes | |
| 3.4 | SI §8.5 (t9) | yes | yes | |
| 3.4 | GTP §2.5, §2.6 | yes | yes | |
| 3.5 | GTP §§4.1–4.3 (§4.2 t14, §4.3 t3–4), §4.6 (t10) | yes | yes | |
| 3.5 | SI §1.1 (t7), §5.3, §5.4 (t1) | yes | yes | |
| 4.1 | SI §3.1, §8.2 (t1–3, t9) | yes | yes | |
| 4.1 | SI §5.6 (t3) | yes | yes | |
| 4.1 | SI §8.3 (t5, t9) | yes | yes | |
| 4.1 | GTP §2.6, §4.2 (t14) | yes | yes | |
| 4.2 | SI §8.2 (t2, t6) | yes | yes | |
| 4.3 | SI §8.2 (t1, t4–7) | yes | yes | |
| 4.3 | SI §8.5 (t4–5, t7–8) | yes | yes | |
| 4.3 | SI §8.3 (t1), §3.1, §3.2 (t3, t5) | yes | yes | |
| 4.3 | GTP §4.2 (t14), §4.8 | yes | yes | §4.8 t5 with bound 0 |
| 4.4 | SI §2.2 (t7), §2.3, §8.2 (t1, t3, t4), §8.3 (t1, t9), §5.3, Layer 9 | yes | yes | |
| 5.1 | SI §8.2, §8.3 (t1), §9.1, §9.2, §9.3 | yes | yes | §9.3 by its heading only |
| 5.1 | DifferentialGeometry §0.3 | yes (main) | not re-read | citation unchanged from main |
| 5.2 | SI §5.3, §8.2 (t1), §8.3 (t2, t9), §9.1 (t4) | yes | yes | |
| 5.3 | SI §3.1, §8.2 | yes | yes | |

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §2.5 exhaustion of jumps (changed) | two-outcome time of §0.5, X=`1_[τ,∞)` | predictable T in graph: P(T=1)∈{0,1}→0; totally inaccessible: P(T=1)=0; needed P(A)>0 | false; R01 |
| §2.2 local martingale of class DL (new target) | Cantor N∈F_t, M=`1_{N'}`, τ_n=0 on N | stages ≡0; stopped values 0 a.s.; `1_{N'}` not F_t-measurable | false without adaptedness; R02 |
| §0.2 `τ+c` announced by `min(τ+c(1−1/n),n)` (new) | τ=2, c=1; τ=∞ | n=1,2,4: 1, 2, 2.75 <3, limit 3; τ=∞: values n<∞→∞ | holds for n≥1 |
| §0.2 optional vs predictable modulo graphs (new) | `[τ,∞)`; complement; countable union | `[τ,∞)Δ(τ,∞)`=graph of τ; OΔP=OᶜΔPᶜ; union of subsets of graph unions | σ-algebra argument correct |
| §0.5 announcing sequence, `[τ,∞)` formula | τ≡0; τ≡1, τ_n=1−1/n | τ≡0: `{0}×Ω ∪ ⋂(0,∞)`=`[0,∞)×Ω`; τ≡1: `⋂(1−1/n,∞)`=`[1,∞)` | agrees with GTP §1.5 t3 |
| §0.5 two-outcome example under the new definition | section of `[τ,∞)` at time 1 | `{τ≤1}=A`, P(A)∉{0,1}, F_(1−) trivial | not predictable; consistent |
| §2.2 class D / DL wording | BM on [0,T]; BM at hitting times of ±n capped | `E sup_{s≤T}|B_s|<∞`; `|B_τ|=n` unbounded in L¹ | DL not D; `TauCeti.IsClassD` uses times bounded by some horizon |
| §2.4 Check, `1_(t=U)` (moved) | U uniform, F_t=σ(U) | `E X_t=0`; stopped: `E 1_(U≤t)=t∧1` | not stable; correct |
| §2.5 dictionary of usual conditions (new "each implies the other") | Mathlib `Filtration.IsComplete` at the pin | null s ⇒ `MeasurableSet[F t] s` for all t ⇔ `P.IsComplete` + null measurable sets in F 0 | equivalent |
| §2.5 continuity of ⟨M⟩ for continuous M | M=B | `Δ⟨B⟩=0`, `⟨B⟩_t=t`; SI §2.5 t4 gives no jumps directly | correct |
| §3.1 rectangle values | B, (1,3]×A, P(A)=½; N−αt, α=2 | `E[1_A(B_3−B_1)²]=1=(3−1)·½`; `2·(3−1)·½=2` | correct |
| §3.2 `IsItoIntegral` on grid data (changed, Lean) | grid 1,3, height 2; n=0 | `simpleHolding`=`2·1_(1,3]`; `simpleGains`=`2(B_(3∧t)−B_(1∧t))`; empty sums 0 | equals the base predicate with `ElementaryIntegrand` unpacked |
| §3.3 identification with `stochasticIntegralL2` (new) | H=2, T=3 | `E(2B_3)²=12=∫4 d⟨B^3⟩` | isometries agree on simple processes |
| §3.4 identification with `semimartIntegral` (new) | H=1; H=`1/√t` | `1●B=B−B_0=B` (SI §5.3 t3); `∫_0^1 dt/t=∞`, outside both domains | route sound; bounded case by SI §4.3 t10 |
| §4.1 `[M]=M²−M₀²−2∫M dM` | M=B; M=2B | `B_t²−2∫B dB=t`; `[2B]_t=4t` | agrees with SI §8.2 definition |
| §4.3 unique decomposition of continuous semimartingales | X=B+t | M=B, A=t; difference of two is continuous FV local martingale, 0 | correct |
| §4.4 `[N−αt]=N`, `⟨N−αt⟩=αt` | one jump at 1, t=3 | `Σ(ΔN)²=1=N_3`; SI §8.3 t1 for FV | correct |
| §5.1 continuous case of SI §9.2 | f=x², X=B | `B_t²=2∫B dB+t`; jump sum 0 | correct |
| §5.2 jump formula with `[X]ᶜ` | X=N (Poisson), f=x² | `N_t²=∫2N_− dN+0+Σ1`: path 0→1: 1=0+1 | equals SI §9.1 t4 after moving `½f″(ΔX)²` |
| headline theorems of `Suggested.lean` (40) | one-tactic probe `rfl`, `trivial`, `simp`, `infer_instance` | 40 of 40 remain open | no padding |

- Source locators checked against the text: 8 (Theodorakopoulos Theorems 2.3–2.5, Lemma 3.5, Theorem 3.7, Lemma 4.2, Theorem 4.4, Lemma 4.8, Theorem 4.9, at `theodorakopoulos` lines 75, 147, 183, 235, 266, 304, 318, 337, 345; `baudoin-l24` line 51 for the theorem of §4.3).
- Library declarations opened at the pin: 14 (among them `TauCeti/Probability/Finance/SimpleStrategy/Basic.lean` `simpleHolding`, `simpleGains`; `TauCeti/Probability/StochasticIntegral/Elementary.lean` `ElementaryIntegrand`; `TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`; `TauCeti/Probability/Martingale/ClassD.lean` `IsClassD`, `IsClassDL`; `TauCeti/Probability/Process/Debut.lean` `MeasurableSet.isStoppingTime_debut`; Mathlib `Filtration.IsComplete`, `Locally`, `IsLocalizingSequence`, `Martingale`, `ProbabilityTheory.Indistinguishable`); the 15 Tau Ceti modules the changed `*Needs:*` lines name all exist.
- Cross-roadmap citations resolved: 76 rows above (74 into the two new roadmaps at this head, 2 unchanged citations of roadmaps on main); the consumers paragraph checked against PointProcessLikelihood §§3.1–3.2 and the section numbers FinancialMathematics, PositiveSelfSimilarMarkovProcesses and SpectrallyPositiveLevyProcesses cite.
- Record against the merge base: no layer or section id removed, renumbered or given another subject; §§0.2, 0.5, 2.2, 2.5, 3.1 keep their statements as the time-`[0,∞)` case and replace proof routes by citations (see the human reviewers' first bullet).
- Dependency check: `depcheck: 30 roadmaps, 119 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. The two new suppliers are added by this pull request.
- Elaboration: `lake env lean` on `TauCetiRoadmap/StochasticCalculus/Suggested.lean` gives 40 `sorry` warnings and nothing else. Elaborated signatures compared for the changed declarations (`IsItoIntegral`, `exists_isItoIntegral`, `itoIntegral_localMartingale`, `IsQuadraticVariation` and the seven users of the local-martingale hypothesis): no binder lost; the one flagged binder is the instance on `stochasticExponential`, whose body does not use it.
- Previous review: it reads another pull request's head of this folder and has no findings; nothing to re-check.
- Seeded sample: of the sampled targets, 3.3, 4.1–4.4 fall in changed text; their supplier citations are in the table, their printed sources are under Not verifiable. The other sampled targets are untouched (0.6 gains only a `*Needs:*` line, whose names exist at the pin).

Overlap check: read FinancialMathematics, PositiveSelfSimilarMarkovProcesses, BanachValuedMartingales (scope sections on main) and the two sibling folders of this pull request; nothing shared beyond what this pull request hands to GeneralTheoryOfProcesses and SemimartingaleIntegration, which this README now cites. The scopes of the open LevyProcesses, LevyItoDecomposition and DysonBrownianMotion heads were not read.

Source independence: changed passages only; 5 passages compared with 2 sources (`theodorakopoulos`, `baudoin-l24`), none shared; largest share `karatzas-shreve`, 27 of 88 named locators, not readable; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 3–5 are the Brownian and continuous-martingale case of the semimartingale integral of Métivier (1982) and He–Wang–Yan (1992), as the sibling roadmaps' READMEs cite them; Layers 6–10 reach Girsanov, Cameron–Martin, Dambis–Dubins–Schwarz and Feynman–Kac as in Karatzas–Shreve (1998) and Revuz–Yor (1999). Rests on the README's references.

## Not verifiable

- Karatzas–Shreve §3.2, §3.2.B, Proposition 3.2.10, §3.2.D and §3.3 (in §§3.1–3.3, 5.1): recorded as uncertified; text not read.
- Revuz–Yor Chapter IV, §1, §2, §4 (in §§2.4, 3.3, 4.3): recorded as uncertified; text not read.
- Protter Chapter II §§6–7, Chapter III, Chapter IV §6 Theorems 64–65 (in §§2.5, 3.1, 3.5, 4.4, 5.2): recorded as uncertified; text not read.
- The statements of the open LevyProcesses, LevyItoDecomposition and DysonBrownianMotion heads were not compared for ownership.

Automatic checks set aside as false positives: the identifier check reported the theorem name of N01 as an undeclared name of this roadmap; it is a pinned Tau Ceti theorem cited by its short name. The lead that the module `TauCeti.Probability.Process.Debut` and the name `SimpleProcess.ofGridSeq` are found nowhere is also set aside: the module exists at the pin, and the second is a name GeneralTheoryOfProcesses §1.12 declares in this pull request.

## Source issues

- none

## For the human reviewers

- Scope: the change moves ownership of items of a roadmap on main (§§0.2, 0.5, 2.2, 2.5, 3.1) to two new roadmaps; the measurable and optional section theorems and the Souslin and capacity lemmas of §0.2 now appear by name and citation only.
- Scope: §§0.2 and 0.5 now use `IsPredictableTime` and `IsAnnouncingSequence` in the new roadmaps' sense; the pinned `TauCeti/Probability/Process/Predictable/StoppingTime.lean` declares both names with the older definitions, and `TauCeti.ElementaryIntegrand` is planned for deletion.
- Licence: `README.md` line 3960 points to brownian-motion at commit `3d15729500be9c7306cd6afa050b24e05d0d98f5` (Apache 2.0, some files co-authored) as the implementation behind the general sections.
- Not tested: `karatzas-shreve`, the source with the largest share of locators (27 of 88), is uncertified; wording and arrangement were not compared with it.
