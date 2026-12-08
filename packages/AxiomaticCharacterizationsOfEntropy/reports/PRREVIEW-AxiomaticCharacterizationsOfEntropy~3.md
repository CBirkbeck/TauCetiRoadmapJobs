# Review of AxiomaticCharacterizationsOfEntropy (pull request #4782 at 3c8351d)

**Verdict:** accepted

**Summary.** Accepted: no finding. The earlier finding is repaired (the chain rule of Shannon entropy and the density of positive rational distributions are now the targets 2.1 and 2.2, with 1.3 added for the q-logarithm product formula, and every *Needs:* line points at them); all thirteen statements, their Checks and worked examples were recomputed and are true, and all thirteen sampled locators agree with Leinster's text. There is one small correction and one format note, neither blocking. Three points are left for the human reviewers (single source, the notice on the arXiv copy, the outside formalisations).

## C01 — The description lists "Propositions 4.4.10–4.4.12" among the items read, but 4.4.11 is a lemma

In the description's list of sources, "Propositions 4.4.10–4.4.12" sends a reader to a Proposition 4.4.11 that the book does not have: 4.4.10 and 4.4.12 are propositions ("Chain rule, version 1" and "version 2") and 4.4.11 is a lemma (Leinster2021 lines 5572, 5614, 5634). The README has it right at 4.3 and in the References. The right text: "Propositions 4.4.10 and 4.4.12, Lemma 4.4.11".

## N01 — "`Real.negMulLog` and its derivation rule" in the Dependencies of Layer 2

The phrase (line 310) means `Real.negMulLog_mul`, the product formula `negMulLog (x * y) = y * negMulLog x + x * negMulLog y`; "derivation rule" reads as a statement about derivatives, which no route of Layer 2 uses. Would write "its product formula `Real.negMulLog_mul`".

## Verified sound

Earlier findings, at this head:

- R01 (chain rule and density used but owned by no target): repaired. 2.1 `entropy_composite` and 2.2 `setOf_isDistribution_subset_closure_rat` are targets with locators and routes; "*Needs:* … 2.1" at 4.3, "*Needs:* 1.3, 2.2, 4.3" at 4.4, "Layer 1 (1.3), Layer 2 (2.1 and 2.2)" in the Dependencies of Layer 4; the scope now says "the form for composite vectors … is 2.1 here". 2.3 is stated as the equivalence.
- C01 (opening sentence on following the book): repaired; the paragraph ends "together with the functional equations they rest on."
- C02 (description: 4.3 "more general than its source"): repaired; the sentence now reads "2.1 for any real weights `w` and blocks with sum `1`; 2.4 for maps of arbitrary finite types in `Type`", both true (Proposition 2.2.8 is stated for `w ∈ Δₙ`).
- N01 (`j + k i`): repaired, "`j + k * i`". N02 (Baez–Fritz–Leinster locator): repaired, Theorem 2 with the three differences stated at 2.4.

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 measurable `f` on `(0,1]`, `f(xy)=f(x)+f(y)` | `x=y=1`; `f=log`; extension `G(a−b)` | `f(1)=0=c·log 1`; `G` well defined since `a+b′=a′+b`; `f(x)=g(−log x)=−G(1)log x` | true; Corollaries 1.1.13, 1.1.14 (lines 1061, 1095) | none |
| 1.2 Erdős–Kátai–Máté | `f=v₂`; step count for `n∈[N^ℓ,N^(ℓ+1))` | `v₂(2^k+1)−v₂(2^k)=−k`; `v₂(2)=1`, `v₂(3)=0`; `Nm ≥ N^k` when `n ≥ N^k`; `ℓ−k+1` steps | true; Theorem 1.2.2 (line 1229) | none |
| 1.3 `qLog_mul` | `q=1`; `q≠1`; `q=1,x=2,y=0` | `log(xy)=log x+x⁰log y`; `(x^t y^t−1)/t=(x^t−1)/t+x^t(y^t−1)/t`; control `0` vs `log 2` | true for `x,y>0`; equation (1.18) (line 1407) | none |
| 1.4 q-logarithm equation | `f=1−x²`; constant `f`; `a=0`, `a≠0` | `1−x²y²=(1−x²)+x²(1−y²)`; `a=a+0·a`; `1−af` multiplicative; `(1−x^t)/a=−(t/a)qLog(1−t)` | true both ways; Theorem 1.3.2 (line 1440) | none |
| 2.1 `entropy_composite` | `(1/2,1/4,1/4)`; `w=u₂`, blocks `(1/2)`, `(1)`; `n=0`; `wᵢ=0` | `(3/2)log 2 = log 2+(1/2)log 2`; control `log 2` vs `(5/4)log 2`; `0=0`; `negMulLog_mul` holds for all reals | true for real `w`; Proposition 2.2.8 (line 1966) | none |
| 2.2 density | `p=(1,0,0)`, `N=10`; empty `ι` | `a=(11,1,1)`, `S=13`, `|11/13−1|=2/13≤4/10`; `N<S≤N+m`; no point of the simplex on an empty type (proved in Lean) | true | none |
| 2.3 Faddeev iff | `(1,0,0)` two ways; `u_(n+1)`; telescoping; `n=0`, `kᵢ=0` | `2I(1,0)=I(1,0)+I(u₁)`, `I(u₁)=0`; `n·a(n)=∑ m·b′(m)`; `a(n+1)−a(n)=b(n)−a(n)/(n+1)`; hypotheses vacuous on `Fin 0` | true both ways; Theorem 2.5.1 (line 2662), Lemmas 2.5.3–2.5.7, 1.2.4 | none |
| 2.4 information loss | 4→2 map at `u₄`; bijection; `Y→Unit`; `λ=0`; (c) for `H(s)−H(fs)` | `log 4−log 2=log 2`; `0`; `entropy s`; `K(f,s)=J(Y,s)−J(X,fs)`; `H(λ,1−λ)` cancels in (c) | true; Theorem 10.2.1 (line 14936), continuity per fixed `f` (line 14882) | none |
| 3.1 relative entropy | cross entropy at `u₂`; `relEntropy p uₙ`; `k=n`; pair on `Fin 4`; `Fin 2n` | `log 2≠0`; `log n−entropy p`; `L(1)=0`; `L(α)+L(β)=L(αβ)`; `−c log α=I(p,r)−c log α−c·relEntropy` | true; Theorem 3.5.1 (line 3913), Lemmas 3.5.2–3.5.5 | none |
| 4.1 q-logarithmic entropy | `q=0,2` at `(1/2,1/4,1/4)`; `w=(1,0)`,`p=u₂`,`q=0`; `w=u₂` | `2`, `5/8`; support sum `1` vs naive `2`, `1≠0+2·1`; `2^(1−q)≠1`; `P(p)−1=(1−q)S_q(p)` | true both ways; Theorem 4.1.5 (line 4351), (4.3), (4.4) | none |
| 4.2 q-logarithmic relative entropy | `((1,0),u₂)`, `q=2`; product of `Q` | `Q=2^(q−1)`; value `1=(2−1)/(2−1)`; `Q(w⊗p)=Q(w)Q(p)`; `Q−1=(q−1)S_q(p‖p′)` | true both ways; Theorem 4.1.9 (line 4495), (4.6) | none |
| 4.3 Hill chain rule | `q=2`, `w=(3/4,1/4)`, `(u₁,u₂)`; `q=1`; `uₙ` | LHS `32/19`; RHS `8/5·20/19=32/19`; with `w`: `8/5·8/7=64/35`; `q=1`: `∏ exp(H(pⁱ))^wᵢ`; `hillNumber q uₙ=n` | true for real `q`; Propositions 4.4.10, 4.4.12, Lemma 4.4.11 (lines 5572–5634) | C01 (description) |
| 4.4 Hill number, `q>0` | `(1/2,1/4,1/4)` at `q=0,1,2`; `(1−t,t)→(1,0)` at `q=0`; `w=(kᵢ/k)`; step (b) | `3`, `2^(3/2)`, `8/3`; jump `2→1`; `θ_(j,1)=θⱼ D(pʲ)^(1−q)θ₁(pʲ)/∑θᵢD(pⁱ)^(1−q)`; `θⱼ=wⱼ^q∑θᵢwᵢ^(1−q)` | true both ways; Theorem 4.5.1 (line 5791), Lemmas 4.5.2–4.5.4, 4.2.29, 4.4.6(ii) | none |
| Conventions: `composite`, `tensorDist` | `(1,0)∘((1,0),u₁)`; position of `(i,j)` | `(1,0,0)`; `finSigmaFinEquiv`: `∑_{i′<i} k i′ + j`; `finProdFinEquiv : Fin m × Fin n ≃ Fin (m*n)`, position `j+k*i` | lexicographic as stated | none |
| `entropy`, `powerMean` copies | MeansMajorizationAndDiscreteInequalities `Suggested.lean` | bodies identical (`∑ i, Real.negMulLog (p i)`; `if r = 0 then ∏ … else (∑ …) ^ r⁻¹`); namespaces differ | verbatim | none |
| Layer 2 Dependencies | `Real.negMulLog_mul` | `negMulLog (x*y) = y*negMulLog x + x*negMulLog y`, a product formula | wording | N01 |

- Downstream use: 2.3 (Summary, first headline), 5 clauses: sequence `I` → Lean binder; distributions → `IsDistribution` (Mathlib `Convexity.StdSimplex`); continuity → `ContinuousOn`; chain rule → `composite`; conclusion → `entropy` (copy of MeansMajorizationAndDiscreteInequalities §5.4).
- Downstream use: 2.4 (Summary, second headline), 6 clauses: maps of finite types → `Fintype` binders in `Type`; pushforward → `pushforward`; (a) → `Function.Bijective`; (b) → composition; (c) → `Sum.map`, `Sum.elim`; (d) → `ContinuousOn`.
- Downstream use: 4.4 (Summary, fourth headline), 7 clauses: `q>0`; positivity; continuity; symmetry → `Equiv.Perm`; effective number → constant vector `n⁻¹`; weighting `θ` → existential per `n`; conclusion → `hillNumber`, `powerMean` (§1.1 copy), `composite`.
- Source locators checked against the text: the 13 sampled targets, 30 numbered items and 5 equations of Leinster2021 opened (statements; proofs for 1.1.14, 1.3.2, 4.4.11, 4.5.2); Theorem 2 of BFL2011 (line 147): values in `[0, ∞)`, three axioms, `c ≥ 0`, as the README says.
- Library declarations opened at the pin (name and file): `Convexity.StdSimplex`, `Convexity.StdSimplex.range_toFun_comp_weights`, `Real.negMulLog_mul`, `MeasureTheory.Measure.AddMonoidHom.continuous_of_measurable`, `AddMonoidHom.toRealLinearMap`, `Filter.Tendsto.cesaro`, `Set.EqOn.of_subset_closure`, `Real.continuousAt_rpow_const`, `Real.mul_rpow`, `Real.rpow_mul`, `Real.inv_rpow`, `Real.rpow_neg`, `Real.log_mul`, `Real.exp_log`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `mem_closure_of_tendsto`, `finSigmaFinEquiv_apply`, `finProdFinEquiv`, `ContinuousOn.congr`, `Set.domRestrict`; hypotheses as the contracts state them, all 16 cited Mathlib files exist. Tau Ceti: `relEntropy` on matrices (`TauCeti/Data/Matrix/Scaling/Basic.lean`), `TauCeti/InformationTheory/KullbackLeibler/Finite.lean`; no q-logarithm, Tsallis entropy, Hill number or Faddeev-type statement at either pin.
- Cross-roadmap citations resolved on main: MeansMajorizationAndDiscreteInequalities §1.1, §1.3 (homogeneous means are power means), §5.4; ProbabilisticAndMetricNumberTheory §5.1a; StatisticalLearningTheory 1.3 (logarithmic loss identity); EntropyAndSourceCoding; RenyiDivergenceAndPrivacy.
- Automatic checks: all passed. Dependency check: `depcheck: 47 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration: `Suggested.lean` elaborates with thirteen `sorry` warnings and nothing else; the elaborated types of all 27 declarations agree with the README statements, no binder lost. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded, `infer_instance`, `aesop`) on the thirteen theorems: none closes.
- Overlap check: read EntropyAndSourceCoding, MeansMajorizationAndDiscreteInequalities, DifferentialEntropyAndEntropyPower, RateDistortionTheory, EntropyCountingInGraphs, ChannelCoding; shared object: Shannon entropy of a real vector and the weighted power mean, owner MeansMajorizationAndDiscreteInequalities §5.4 and §1.1 (cited and copied); nothing else shared. Every open head and main searched for Tsallis, Hill number, Faddeev, q-logarithm, escort, information loss, Kátai: no other owner.
- Source independence: 12 passages compared with 2 sources, none shared beyond formulas and runs of at most five words; largest share Leinster2021, 19 of 20 locators; contents compared with Leinster2021: Layers 1–4 draw on Chapters 1–4 in order (Layer 1 on §1.1–§1.3; Layer 2 on §2.2, §2.5 and §10.2; Layer 3 on §3.5; Layer 4 on §4.1, §4.4, §4.5), each of Layers 2–4 narrower than its chapter and Layer 2 joining two chapters; 1 before 2, 3, 4 and 2 before 4 are forced by the *Needs:* lines (1.2 → 2.3, 1.1 → 3.1, 1.3 → 4.1, 2.1 → 4.3, 2.2 → 4.4); not raised as a finding, reported to the human reviewers.
- Research link: The targets are the characterization theorems of Leinster (2021), resting on Faddeev (1956), Erdős–Kátai–Máté, Baez–Fritz–Leinster (2011, Theorem 2) and Routledge (1979) as the book cites them; they are prerequisites of its Theorem 7.4.3 on Hill numbers of unknown order. Rests on Leinster2021 and BFL2011 as read.

## Not verifiable

- The outside Lean developments named under "Prior formalization" (ks-foundations-of-inference, MeTTapedia, TraceableAgency, shannon-1948-formalization, PaperLib, lean-pool): files, declaration names, commits and licences not opened; none is at the pins.
- Faddeev (1956): not read; the README cites it through Leinster only.
- The description's sentence on Tau Ceti main after the pin (`LabelEntropy.lean`, `IsCompletelyAdditive`): outside the pin.

## Source issues

- none

## For the human reviewers

- **Scope / single source.** 19 of the README's 20 locators point to one book (Leinster2021); the routes of 2.3, 3.1 and 4.4 follow its lemma sequences in the README's own words, and Layers 1–4 draw on its Chapters 1–4 in order.
- **Licence.** The arXiv copy of Leinster2021 carries on every page a notice: free to view for personal use, not for use in derivative works (Leinster2021 line 6). The README states theorems and proof ideas, no passages.
- **Licence.** The README credits six public Lean repositories (MIT and Apache-2.0 as stated there) and the description says the definitions were written independently; not checked against those repositories.
