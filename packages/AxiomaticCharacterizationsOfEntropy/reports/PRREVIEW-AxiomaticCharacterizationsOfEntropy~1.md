# Review of AxiomaticCharacterizationsOfEntropy (pull request #4782 at 269542a)

**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the chain rule of Shannon entropy for composite distributions, and the density of distributions with positive rational entries, are used by 4.3 and 4.4 but are owned by no target, only by steps inside the proof route of 2.1. Every stated theorem, Check and worked example was recomputed and found true, and all ten sampled locators agree with Leinster's text. There are two small corrections and two format notes, none blocking. Three points are left for the human reviewers (single source, the notice on the arXiv copy, the unverified outside formalisations).

## R01 (P2) — The chain rule `entropy (composite w p) = entropy w + ∑ wᵢ entropy pⁱ` is used by 4.3 and 4.4 but is no target of any roadmap

An implementer of 4.3 at `q = 1`, or of 4.4, is sent to a step inside the proof of another theorem: the *Needs:* line of 4.3 (line 360) lists "the chain rule (a) of 2.1", and the Dependencies of Layer 4 (line 438) list "the chain rule (a) and the density step (h) of the route of 2.1". A route is not mandatory, so whoever proves 2.1 another way (2.1 only assumes a chain rule for `I`; nothing forces its proof to establish one for `entropy` as a named statement) leaves Layer 4 without its input. The scope section then says outright that nobody owns it: "the vector form used in step (a) of the route of 2.1 is not a target here" (line 458), while ProbabilisticAndMetricNumberTheory §5.1a states the chain rule only for labels on a probability space, which is not the statement about `composite`. The same holds for the density of distributions with positive rational entries (step (h)), which the route of 4.4 uses twice.

The statement is Leinster's Proposition 2.2.8 (Leinster2021 line 1966), which the References already list as read. It is statable at the pins with the file's own definitions; this elaborates in a copy of `Suggested.lean`:

```lean
theorem entropy_composite {n : ℕ} {k : Fin n → ℕ} (w : Fin n → ℝ)
    (p : (i : Fin n) → Fin (k i) → ℝ) (hp : ∀ i, IsDistribution (p i)) :
    entropy (composite w p) = entropy w + ∑ i, w i * entropy (p i)
```

(no hypothesis on `w` is needed: `Real.negMulLog_mul` and `∑ⱼ pⁱⱼ = 1` give it for every real `w`). The smallest change: make this a target of Layer 2 with the locator Proposition 2.2.8 and the two-line proof now in step (a), make the density statement a target (or a stated lemma of 2.1 with its hypotheses), and point the *Needs:* line of 4.3, the route of 4.4 and the Dependencies of Layer 4 at those targets; change line 458 accordingly. With the chain rule a target, 2.1 could also be stated as the equivalence that Theorem 2.5.1 is, as 1.3, 4.1, 4.2 and 4.4 already are; that is an offer, not a requirement.

## C01 — The opening paragraph says the roadmap's "statements and routes are those of Leinster's *Entropy and Diversity*"

The overview (line 7) presents the roadmap as following one book, which a roadmap does not say of itself, and a reader takes from it that each statement is the book's as printed. Two are not: 2.2 is stated on maps of finite types with a distribution on the source rather than on measure-preserving maps of finite probability spaces, and 4.4 carries positivity as a hypothesis where Theorem 4.5.1 puts it in the codomain. The locators at each target already give the credit. Would drop the clause, or end the sentence at "together with the functional equations they rest on".

## C02 — The description says 4.3 is "more general than its source", but the source states it for every real `q`

The description's sentence "Statements more general than their source: 2.2 for maps of arbitrary finite types in `Type`; 4.3 for every real `q`" is contradicted by Proposition 4.4.12 ("Chain rule, version 2", Leinster2021 line 5634), which is stated for `q ∈ ℝ` with the escort distribution defined for real `q` just before it. The right text: "Statements more general than their source: 2.2 for maps of arbitrary finite types in `Type`." (The same list of sources calls Lemma 4.4.11 a proposition; the README has it right.)

## N01 — In the Mathlib contracts, "the position of `(i, j)` is `j + k i`" reads as an application

In the bullet on `finSigmaFinEquiv` and `finProdFinEquiv` (lines 526–528), `k i′` is the function `k` applied to `i′` and, two lines later, `k i` is the product `k · i` (Mathlib: `x.2 + n * x.1`). Write `j + k * i`.

## N02 — The reference to Baez, Fritz and Leinster has no locator

The theorem of 2.2 is Theorem 2 of that paper (arXiv:1106.1791v3). If it is cited at 2.2 beside Leinster's Theorem 10.2.1, note the difference: the paper's functional takes values in `[0, ∞)`, has no separate axiom on isomorphisms and concludes `c ≥ 0`; the form with real values and vanishing on isomorphisms stated in 2.2 is Leinster's.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 measurable `f` on `(0,1]`, `f(xy)=f(x)+f(y)` | `x=y=1`; `f=log`; source Cor. 1.1.13, 1.1.14 | `f(1)=0=c·log 1`; extension `G(a−b)=g(a)−g(b)` well defined since `a+b′=a′+b` | true; matches Leinster2021 lines 1061, 1095 | none |
| 1.2 Erdős–Kátai–Máté | `f=v₂`; `f=log`; iteration count | `v₂(2^k+1)−v₂(2^k)=−k`; `v₂(2)=1`, `v₂(3)=0`; steps `ℓ−k+1`, `Nm ≥ N^k` when `n ≥ N^k`, `k ≥ 1` | true; Theorem 1.2.2 (line 1229) | none |
| 1.3 q-logarithm equation | `f=1−x²`; constant `f=a`; `a=0`, `a≠0` branches | `1−x²y² = (1−x²)+x²(1−y²)`; `−2·(x²−1)/2 = 1−x²`; `a = a + 0·a`; `(1−x^t)/a = −(t/a)·(x^t−1)/t` | true both directions; Theorem 1.3.2 (line 1440) | none |
| 2.1 Faddeev, chain-rule form | `(1,0,0)` two ways; `u_{n+1}`; `p=(1/2,1/4,1/4)`; `n=0`, `kᵢ=0` | `2I(1,0)=I(1,0)+I(u₁)`, `I(u₁)=0`; `entropy p = (3/2)log 2 = log 2 + (1/2)log 2`; no distribution on `Fin 0` | true; Theorem 2.5.1 (line 2662), Lemmas 2.5.3–2.5.7 | R01 |
| 2.2 information loss | 4→2 map with `u₄`; `f` bijective; `f : Y → Unit`; `λ=0`, `λ=1` | `log 4 − log 2 = log 2`; `0`; `entropy s`; `K(f,s)=J(Y,s)−J(X,fs)` from (b) with `!∘f=!` | true; Theorem 10.2.1 (line 14936), continuity as at line 14882 | none |
| 3.1 relative entropy | cross entropy at `p=r=u₂`; `relEntropy p uₙ`; `k=n`; `((1,0),(α,1−α))⊗` | `log 2 ≠ 0`; `log n − entropy p`; `L(1)=0`; `L(α)+L(β)=L(αβ)+I(u₁,u₁)`; `x = −c log α = I(p,r) − c log α − c·relEntropy` | true; Theorem 3.5.1 (line 3913), §3.1 properties (lines 2953–2972) | none |
| 4.1 q-logarithmic entropy | `q=0`, `q=2` at `(1/2,1/4,1/4)`; `w=(1,0)`, `p=u₂`, `q=0`; `w=u₂` | `2`, `5/8`; support sum `1` vs naive `2`, `1 ≠ 0+2·1`; `2^(1−q) ≠ 1`; `P(p)−1=(1−q)S_q(p)` | true both directions; Theorem 4.1.5 (line 4351) | none |
| 4.2 q-logarithmic relative entropy | `((1,0),u₂)`, `q=2` | `Q = 2^(q−1)`; `qLogRelEntropy 2 (1,0) u₂ = 1 = (2−1)/(2−1)`; `Q(p,p′)−1=(q−1)S_q(p‖p′)` | true; Theorem 4.1.9 (line 4495), (4.6) | none |
| 4.3 Hill chain rule | `q=2`, `w=(3/4,1/4)`, `(u₁,u₂)`; `q=0`; `q=1`; `uₙ` | LHS `32/19`; RHS `8/5 · 20/19 = 32/19`; with `w`: `64/35`; `q=0`: `∑|supp pⁱ|` both sides; `q=1`: `r=0` branch, `escort 1 w = w` | true for real `q`; Proposition 4.4.12 (line 5634), Lemma 4.4.11 | R01 (needs line), C02 |
| 4.4 Hill number of order `q>0` | `(1/2,1/4,1/4)` at `q=0,1,2`; `(1−t,t)→(1,0)` at `q=0`; `w=(kᵢ/k)` | `3`, `2^(3/2)`, `8/3`; jump `2→1`; `1/k = θⱼ kⱼ^(−q)/∑θᵢkᵢ^(1−q)` gives `θⱼ = wⱼ^q ∑θᵢwᵢ^(1−q)` | true both directions; Theorem 4.5.1 (line 5791), Lemmas 4.5.2–4.5.4, 4.2.29 (`q ∈ [0,∞)`) | R01 (density step) |
| Conventions: `composite`, `tensorDist` | `(1,0)∘((1,0),u₁)`; `finProdFinEquiv` | `(1,0,0)`; position `j + k·i` (`x.2 + n * x.1` in Mathlib) | lexicographic as stated | N01 |
| `IsDistribution` | `Fin 0`; Mathlib's set `stdSimplex` | no point of `Convexity.StdSimplex ℝ (Fin 0)`; `stdSimplex` is deprecated at the pin in favour of `Convexity.StdSimplex` | the definition is the library's current notion | none |
| `entropy`, `powerMean` copies | MeansMajorizationAndDiscreteInequalities `Suggested.lean` | bodies identical (`∑ i, Real.negMulLog (p i)`; `if r = 0 then ∏ … else (∑ …) ^ r⁻¹`) | verbatim, different namespace | none |

- Downstream use: 2.1 (from the Summary), 5 clauses: sequence `I` → Lean binder; distributions → `IsDistribution`; continuity → `ContinuousOn`; chain rule → `composite`; conclusion → `entropy` (copy of MeansMajorizationAndDiscreteInequalities §5.4).
- Downstream use: 2.2 (from the Summary), 6 clauses: maps of finite types → `Fintype` binders in `Type`; pushforward → `pushforward`; (a) → `Function.Bijective`; (b) → composition; (c) → `Sum.map`, `Sum.elim`; (d) → `ContinuousOn`.
- Downstream use: 4.4 (from the Summary), 7 clauses: `q>0`; positivity; continuity; symmetry → `Equiv.Perm`; effective number → constant vector `n⁻¹`; weighting `θ` → existential per `n`; conclusion → `hillNumber`, `powerMean` (§1.1 copy), `composite`.
- Source locators checked against the text: 10 sampled targets, 26 numbered items of Leinster2021 opened (statements and, for 1.1, 2.1 with Lemma 1.2.4, 3.1, 4.3, 4.4, the proofs); Theorem 2 of BFL2011.
- Library declarations opened at the pin: `stdSimplex` and `Convexity.StdSimplex` (`Mathlib/Analysis/Convex/StdSimplex.lean`, `Mathlib/Geometry/Convex/ConvexSpace/Defs.lean`), `finProdFinEquiv`, `finSigmaFinEquiv_apply`, `Real.negMulLog_mul`, `Real.continuous_negMulLog`, `Filter.Tendsto.cesaro`, `AddMonoidHom.continuous_of_measurable`, `Set.domRestrict`; Tau Ceti `InformationTheory/KullbackLeibler/Finite.lean`, `Matrix.relEntropy`. No q-logarithm, Tsallis entropy, Hill number or characterization of an entropy at either pin.
- Cross-roadmap citations resolved on main: MeansMajorizationAndDiscreteInequalities §1.1, §1.3, §5.4; ProbabilisticAndMetricNumberTheory §5.1a; StatisticalLearningTheory 1.3; EntropyAndSourceCoding; RenyiDivergenceAndPrivacy.
- Automatic checks: all passed. Dependency check: `depcheck: 46 roadmaps, 162 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with ten `sorry` warnings and nothing else. `#check @name` for all 24 declarations: every type agrees with its README statement, no binder lost. One-tactic probe (`rfl`, `simp`, `infer_instance`) on the ten theorems: none closes.
- Overlap check: read EntropyAndSourceCoding, MeansMajorizationAndDiscreteInequalities, InformationTheoreticCryptography, RateDistortionTheory, EntropyCountingInGraphs; shared object: Shannon entropy of a real vector, owner MeansMajorizationAndDiscreteInequalities §5.4 (cited and copied); nothing else shared. Ownership against the open pull requests was checked by searching every open head for Tsallis, Hill numbers, Faddeev, q-logarithm, escort, information loss: no other owner.
- Source independence: 17 passages compared with 2 sources, none shared beyond formulas and runs of at most four words; largest share Leinster2021, 18 of 18 locators; contents compared with Leinster2021: Layers 1–4 draw on Chapters 1–4 in order (Layer 1 on §1.1–§1.3; Layers 2, 3, 4 on §2.5 with §10.2, §3.5, and §4.1, §4.4, §4.5), each layer narrower than its chapter and Layer 2 joining two chapters; the order 1 before 2, 3, 4 and 2 before 4 is forced by the *Needs:* lines (1.2 → 2.1, 1.1 → 3.1, 1.3 → 4.1, 2.1 → 4.3, 4.4), so not raised as a finding; reported to the human reviewers.
- Research link: The targets are the characterization theorems of Leinster (2021, CUP), which rest on Faddeev (1956), Erdős–Kátai–Máté (1957, 1967), Baez–Fritz–Leinster (2011, Theorem 2) and Routledge (1979) as the book cites them; they are prerequisites of its Theorem 7.4.3 on Hill numbers of unknown order. Rests on Leinster2021 and BFL2011 as read.

## Not verifiable

- The outside Lean developments named under "Prior formalization" (ks-foundations-of-inference, MeTTapedia, TraceableAgency, shannon-1948-formalization, PaperLib): their files, declaration names, commits and licences were not opened; none is at the pins.
- Faddeev (1956): not read; the README cites it through Leinster only.
- The description's sentence on Tau Ceti main after the pin (`LabelEntropy.lean`, `IsCompletelyAdditive`): outside the pin; at the pin neither name occurs.

## Source issues

- none

## For the human reviewers

- **Scope / single source.** All 18 locators of the README point to one book (Leinster2021); the routes of 2.1, 3.1 and 4.4 follow its lemma sequences and notation (`L`, `x`, `p^♯`, `θ`) in the README's own words. Layers 1–4 draw on its Chapters 1–4 in order.
- **Licence.** The arXiv copy of Leinster2021 carries on every page a notice: free to view for personal use, not for use in derivative works (Leinster2021 line 6). The README states theorems and proof ideas, no passages.
- **Licence.** The README credits five public Lean repositories (MIT and Apache-2.0 as stated there); the description says the definitions were written independently. Not checked against those repositories.
