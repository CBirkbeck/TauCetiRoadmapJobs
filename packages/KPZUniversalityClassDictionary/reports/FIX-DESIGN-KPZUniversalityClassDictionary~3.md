# FIX-DESIGN-KPZUniversalityClassDictionary~3: repair of the round-3 design review

The review is REV-DESIGN-KPZUniversalityClassDictionary~2. It has one finding (F01, also called R01
in its tables), four small corrections and one format note. Files changed:
`packages/KPZUniversalityClassDictionary/design/README.md`,
`packages/KPZUniversalityClassDictionary/design/plan.json` and
`packages/KPZUniversalityClassDictionary/sources.toml`. The design stage has no `Suggested.lean`,
so there was no elaboration or `#check @name` step. Nothing is disputed.

## F01 (P2) — applied differently

7.1: "existence and uniqueness (Walsh; CS18 Proposition 2.7 …)" → paragraph **Second-moment
classes**: sup E Z² < ∞ for continuous data on [0, L] (CS18 (2.11)); AKQ (19) from δ_x on the
line. 8.1 stationarity ranges over solutions in the class and requires
sup_x E e^(p h₀(x)) < ∞. 8.2, 9.1 and Scope are qualified likewise. Reasons below.

## Evidence for F01

Why the repair differs from the suggested one: the reviewer's class, sup over r ≤ T and x of
E Z(r, x)² < ∞, is empty for the δ_x data of the four-parameter field. A solution with bounded
second moments would have mean g_(κr)(0) at x, so E Z(r, x)² ≥ (2πκr)^(−1), which is unbounded as
r → 0. The AKQ Theorem 3.1 sentence therefore names AKQ's class (19) instead, which AKQ (18),
E Z² ≤ C g², implies.

Quantifying over the class also needed a condition on ρ. Without one, a law whose profiles have
E e^(2h₀(x)) = ∞ admits no solution in the class, so it would count as stationary by default.
The README now takes CS18's data condition (sup over x of E e^(p h₀(x)) < ∞ for every p > 0). It
adds this witness as the Check *The data condition is needed* (h₀ = xN², L > ¼), and the plan
test `data_condition_needed`. It also adds the 8.3 API bullet **Moments**, which shows that the
Hariya–Yor law meets the condition, so BCY Theorem 1.8 remains a statement about a law in the
domain. Other places with the same pattern: 8.2 ("a uniqueness theorem" now names the class of
AKQ (19)), 9.1 (the Chapman–Kolmogorov identity of AKQ Theorem 3.1 holds for the field in that
class) and the Scope list "Outside this roadmap". The plan mirrors 7.1, 8.1 and 8.2 (statements
and locators), and the CS2018 and AKQ2014 manifest locators now name (2.11) and (18)–(19).

Sources: CS2018 lines 512–526 (Proposition 2.7: existence for Z₀ ∈ C(I) with
sup e^(−bX) E Z₀(X)^p < ∞ for all p, uniqueness "in the class of adapted processes satisfying"
(2.11)); BCY2023 lines 3057–3058 ("subject to a finite second moment condition"); AKQ2014 lines
380–401 ((18), and uniqueness among mild solutions satisfying (19), which (18) implies for δ
data); AKQ2014 lines 512–520 (Chapman–Kolmogorov is proved from that uniqueness); BCY2023 lines
356–363 (BCY's stationarity speaks of "the solution").

## C01 (small correction) — applied

8.1: "Stationarity depends only on the law of h₀ − h₀(0)" → bullet *Recentring*: if h₀ − h₀(0)
has a stationary law ρ, the recentred solution from h₀ has the finite-dimensional laws of ρ. The
h + (κ/λ) log c bullet now admits positive c measurable at time t₀ (5.2, on {c ≤ n}). Plan api
renamed `TauCeti.IsOpenKPZStationary.recentre`.

## C02 (small correction) — applied

8.1: "the law of x ↦ h(t, x) − h(t, 0) is ρ" → "the finite-dimensional laws of
x ↦ h(t, x) − h(t, 0) are those of ρ", also in the recentring bullet and the plan. No other place
compares a possibly discontinuous field with a law on continuous functions.

## C03 (small correction) — applied

Second option, attribution through texts read. 7.1 "(Walsh; …)" → CS18 (2.11), AKQ (18)–(19),
BCY §4.1; 8.1 "Mueller's theorem" → "Mueller's positivity as AKQ Theorem 3.1(iv) records it; CS18
Proposition 2.7; BCY §4.1". The References entry for Walsh, Hariya–Yor and Mueller was removed;
5.2 (DQS §2) and 8.3 (BCY Definition 1.7) already attribute this way.

## C04 (small correction) — applied

4.1: the API bullet "The set of Airy sheet laws is invariant under the maps of condition 1" was
removed. By condition 1 the shifted sheet has the sheet's own law, so the pushforward is that same
law and the bullet asked nothing. It had no plan api entry.

## N01 (format note) — applied

Contract of StochasticCalculus §8.4: "a section this roadmap adds at the end of Layer 8" →
"the last section of Layer 8". The plan supplier text was changed the same way. The statement
and route that the contract assumes of §8.4 are unchanged.

## Checks run

Dependency check (gate), after the last edit:

    candidate: KPZUniversalityClassDictionary is not in the merge order yet; checked as if placed after HigherTeichmullerTheoryDictionary (the intake inserts it when its design is accepted)
    depcheck: 29 roadmaps, 119 edges, 0 problem(s)

There is no UPWARD or CYCLE line, and the edge count is unchanged.

- `validate_plan(plan, "KPZUniversalityClassDictionary")` returned `[]`. The plan still
  round-trips as `json.dumps(indent=1, ensure_ascii=False)` with a trailing newline.
- `roadmaps resolve` on the README gives one lead, "237: StochasticCalculus §8.4: StochasticCalculus has
  no 8.4". This is the supplier addition of gap `wiener-full-support`. On main, StochasticCalculus
  Layer 8 ends at `### 8.3`, so the id is still free.
- `sources.toml` parses with `tomllib`. The CS2018 locator now includes "with its uniqueness class
  (2.11)". The AKQ2014 locator gained "(18)-(19); Theorem 3.1, including (iv)", and its
  `cited_for` gained 8.1 and 8.2. No source was fetched, and no `needs-references.toml` was
  written.
- Needs: the extended bullet on h + (κ/λ) log c (C01) cites 5.2, so the 8.1 *Needs* line, the
  Layer 8 Dependencies ("Layer 7; 5.2 (for 8.1)") and the 8.1 plan prerequisites now list 5.2.
  It is an earlier layer, so no cycle is possible; the gate above was run after this edit.
- Line widths: no line that this round added is longer than 100 characters. A word diff of the
  reflowed Scope and 9.1 paragraphs shows only the intended insertions.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 8.3 | StochasticCalculus §1.2 | yes, on main (`### 1.2 Wiener space`) | yes | Wiener measure for B₁, B₂; Needs unchanged |
| 8.3 | StochasticCalculus Layer 8 | yes, on main | yes | Cameron–Martin, drift form; the new Moments bullet uses no supplier |
| 9.1 | StochasticCalculus §1.4 | yes, on main (`### 1.4 transformations`) | yes | bridge law at β = 0; Needs unchanged |
| contract of §8.4 | StochasticCalculus §6.1 | yes, on main (`### 6.1 restart`) | yes | restart at deterministic times |
| contract of §8.4 | StochasticCalculus §6.2 | yes, on main | yes | reflection |
| contract of §8.4 | StochasticCalculus Layer 8 | yes, on main | yes | Cameron–Martin density |
| contract | StochasticCalculus §8.4 | not on main: the unit of gap `wiener-full-support` | statement and route in the contract | next free id after `### 8.3` |

The changed 7.1, 8.1 and 8.2 cite no other roadmap, only sources (CS18, AKQ, BCY).

## Adversarial pass

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.1 class on [0, 1] = CS18 (2.11) | a > 0, X ∈ [0, 1] | e^(−aX) ∈ [e^(−a), 1], so (2.11) holds iff sup E Z² < ∞ | equivalent | F01 |
| 7.1 no bounded moments from δ_x | D = ℝ, mean bullet | E∫∫p²Z² ≤ M√(r/(πκ)) < ∞, so E Z(r, x) = g_(κr)(0) and E Z² ≥ (2πκr)^(−1) → ∞ | class empty; AKQ (19) used instead | F01 (differently) |
| 7.1 AKQ (18) in class | β = 0, Z = g_(κr)(y − x) | E Z² = g² ≤ 1 · g² | bound with C = 1 | none |
| 7.1 bounded class, β = 0 Check | μ = ν = 0, Z₀ = c dy | Z ≡ c, sup E Z² = c² | in the class | none |
| 8.1 data condition, ρ = Brownian motion | u = v = 0 (Hariya–Yor law at 𝒲 ≡ 1) | E e^(pB(x)) = e^(p²x/2) ≤ e^(p²L/2) | in the domain | none |
| 8.1 negative control | h₀ = xN², L > ¼ | E e^(2xN²) = (1 − 4x)^(−1/2) for x < ¼, ∞ for x ≥ ¼; E Z² ≥ E(P_r Z₀(x))² and Fatou give ∞ | class empty without the condition | Check added |
| 8.1 lower bound E Z² ≥ E(P_r Z₀)² | Z = P_r Z₀ + βI, E[I given 𝓕₀] = 0 | P_r Z₀ = Z − βI ∈ L², cross term 0, so E Z² = E(P_r Z₀)² + β²E I² | holds | none |
| 8.1 recentring | κ = λ = 1, c = e^(−h₀(0)) | h + log c = h − h₀(0); datum c e^(h₀) = e^(h₀ − h₀(0)) | as stated | C01 |
| 8.1 recentring, deterministic | σ = 0, μ = ν = c, h₀ = cx + a | h = cx + c²t/2 + a, recentred cx at every t | law of cx kept | none |
| 8.1 add_log with random c | c 𝓕₀-measurable, c ≤ n on Ω_n | c·Z predictable; energy c²∫∫p²Z² finite; 1_(Ω_n)·(Walsh integral of cg) = c1_(Ω_n)I by 5.2 and uniqueness | holds on every Ω_n, so a.s. | C01 |
| 8.1 fdd versus law | ρ on C([0, L]) | laws on C determined by evaluations (`ContinuousMap.borel_eq_iSup_comap_eval`) | agree when a continuous version exists | C02 |
| 8.3 Moments | u = v = 0 | bound e^(p²L), true value e^(p²x/2) | holds | bullet added |
| 8.3 Moments | u = 1, v = −1, x = L | E𝒲² = e^(4L), E𝒲 = e^(L), bound e^(p²L + L); true e^(pL + p²L/2); gap ½(p − 1)² + ½ ≥ 0 | holds | none |
| 8.3 𝒲² is a weight | parameters (2u, 2v) | A^(−2(u+v)) e^(−2v(B₁(L) − B₂(L))) | integrable by the integrability bullet | none |
| 8.2 class | Z₀ = δ₀, κ = 1 | AKQ (18) gives E z² ≤ C g², hence (19) | qualifier correct | F01 |
| 9.1 Chapman–Kolmogorov | AKQ Theorem 3.1(vii) proof | linearity plus uniqueness in (19) (AKQ2014 lines 512–520) | qualifier correct | F01 |
| 4.1 dropped bullet | μ an Airy sheet law, shift by c | pushforward of μ equals μ by condition 1 | every law passes; tests nothing | C04 |

## For the maintainer

- Plan api names that changed: `TauCeti.isOpenKPZStationary_iff` became
  `TauCeti.IsOpenKPZStationary.recentre`, and `TauCeti.hariyaYorLaw_expMoment` (8.3) is new. These
  are proposals, not backticked in the README, and no other roadmap cites them. Section ids are
  unchanged.
- The stationarity notion of 8.1 now carries a data condition (exponential moments of all orders,
  as CS18 Proposition 2.7 asks). The Hariya–Yor law meets it (8.3 **Moments**), so a later roadmap
  that states BCY Theorem 1.8 with this notion states what BCY state.
- The References entry for Walsh (1986), Hariya–Yor (2004) and Mueller (1991) was removed. Their
  work is now attributed only through DQS §2, AKQ Theorem 3.1(iv) and BCY Definition 1.7, which are
  in the manifest.
- Ownership: the second-moment classes are part of this roadmap's own 7.1. A `roadmaps grep` for
  "stochastic heat equation" or "mild solution" on main and the open heads finds only deterministic
  mild solutions (ExponentialIntegrators, HamiltonJacobiAndConservationLaws, IncompressibleFlows),
  so the stochastic heat equation has no second owner.
