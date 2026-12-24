# Review of QueueingNetworksAndReversibility (pull request #8480 at 872a870)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 83 changed lines since `9f030c7`. The change is a supplier addition. It appends §3.5 (exchanges of independent geometric variables, stationary sweeps and the recursions of their heights) to Layer 3 and adds its two declarations to `Suggested.lean`. I recomputed the exchange lemma, both sweeps, both height recursions and the three Checks, and all are correct. Both locators into Seppäläinen's notes (Lemma 2.3, p. 11; (2.19)–(2.21), pp. 10–11) support the statement as written, and the Lean file elaborates with `sorry` as its only warning. Accepted, with one small correction (the description says nothing else in this folder changes, though `Suggested.lean` does) and one format note. Nothing is left for a human to decide.

## C01 — The description says nothing else in this folder changes, but `Suggested.lean` gains two declarations

A reader who checks the supplier folders against the description will find a change it does not mention. The supplier-additions paragraph says the three folders get "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes". But `TauCetiRoadmap/QueueingNetworksAndReversibility/Suggested.lean` also changes: `geometricExchange` and `geometricExchange_involutive_map_pi` are appended after its last `end`. The sentence would be right as "… cited from this roadmap, with the declarations of QueueingNetworksAndReversibility §3.5 appended to its `Suggested.lean`; nothing else in those folders changes".

## N01 — The References list lacks Seppäläinen's notes, which §3.5 cites at README lines 626 and 641

The supplier-addition rules allow an entry for each source a new section cites. An entry like the [Sep09] entry of ActivationOfProjectedProductsPartIII would let a reader match the numbering of Lemma 2.3 and (2.19)–(2.21): lecture notes, version of February 8, 2009, on the author's page.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.5 `geometricExchange_involutive_map_pi`, involution (sampled) | general `(a, b, c)` at distinct `i, j, k`; `(2, 0, 1)` | new minimum `min(a−μ+c, b−μ+c) = c`, second pass gives `(a, b, c)`; `(2,0,1) ↦ (3,1,0) ↦ (2,0,1)`, first step by `decide` | true; distinctness used | none |
| 3.5 law preservation (sampled, headline of the section) | mass `∝ ρ_i^(a+c) ρ_j^(b+c)` when `ρ_k = ρ_iρ_j`; `ρ = (1/2,1/2,1/4)`, control `(1/2,1/2,1/2)` | `a+c`, `b+c` kept; `3/256 = 3/256`; control `1/64 ≠ 1/128` | true; the Checks are correct | none |
| 3.5 against Sep09 Lemma 2.3 | `0 < r < p < 1`: ratios `(1−p)/(1−r)`, `1−r`, `1−p` | product of the first two is `1−p`; any `ρ_I, ρ_J ∈ (0,1)` arise with `r = 1−ρ_J < p = 1−ρ_Iρ_J` | Lemma is the 3-variable case for ratios in `(0, 1)`, as cited | none |
| 3.5 Lean `hp : p l ≠ 0` | `p i = 0` (`geometricMeasure 0 = δ₀`), `p j = p k = 1/2` | `hρ` holds (`1/2 = 1 · 1/2`); image puts `P(X_i ≥ 1) = 1/2`, the law `0` | hypothesis needed; README's `0 ≤ ρ < 1` matches | none |
| 3.5 Check 3, `ρ_i = ρ_k = 0` | any `ρ_j` | condition `0 = 0 · ρ_j`; states of positive mass `(0, b, 0)` fixed | true | none |
| 3.5 *Sweeps* | rain triples `(v_i, b_ik, h_k)`, drain `(v_i, h_k, b_ik)` | each step's condition is that triple's `ρ_k = ρ_iρ_j`; the composition of law-preserving bijections preserves the law; the `v`-marginal is a product of geometrics | true; distinct indices needed | none |
| 3.5 *Heights*, rain | `H` = value at `h_k` before cell, `a = w_k(v_i)`, `c = z(b_ik)` | `L(k+1, i) = L(k, i) + H`; new `h_k` is `min(a, c)`; `L(k+1, i+1) = L(k,i) − a + min(a,c) = min(L(k,i), L(k,i+1) + c)` | true | none |
| 3.5 *Heights*, drain | new `h_k = H − min(a, H) + c` | `L(k+1, i) = L(k, i) − H`; `L(k+1, i+1) = L(k,i) − max(a,H) − c = min(L(k+1,i), L(k,i+1)) − c`; `G = −L` is the max-plus last-passage recursion | true | none |
| 3.5 Check 2, `l = m = 1` | rain, drain | rain `P − z(v_0) + min(z(v_0), z(b_00))`; drain `P − max(z(v_0), z(h_0)) − z(b_00)` | as stated | none |
| 3.5 `L(m, l)` | definitions | `L(m, 0) = P + ε Σ_k z(h_k)`, then minus `Σ_i w_m(v_i)` | true | none |

Seeded-sample targets 1.1–3.4 lie in untouched text that the change does not affect. They are not re-checked here; their earlier rows stand.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | no roadmap: Mathlib `geometricMeasure`, `Measure.pi`, `Measure.map` | yes, at the pin | yes | no cross-roadmap citation to resolve |

- Source locators checked against the text: 2. Seppäläinen, *Lecture notes on the corner growth model*, version of February 8, 2009, on the author's page: Lemma 2.3 on printed p. 11, (2.19) on p. 10, (2.20)–(2.21) on p. 11. The printed page is the cache's page marker minus 6 (Sep09 lines 530–559).
- Library declarations opened at the pin: `ProbabilityTheory.geometricMeasure` (`Mathlib/Probability/Distributions/Geometric.lean`). Its parameter is the success probability, the mass at `n` is `(1 − p)^n p`, and `geometricMeasure 0` is `δ₀`. Elsewhere at the pins, Mathlib and Tau Ceti have nothing on Burke properties or last passage. `measurable_of_countable` makes the exchange measurable, so `Measure.map` is not the junk value (checked by elaboration).
- Elaboration: `lake env lean` on `Suggested.lean` gives 14 `sorry` warnings and nothing else. I compared the elaborated type of `geometricExchange_involutive_map_pi` with the README: `Fintype ι`, `DecidableEq ι`, `p l ≠ 0`, the three inequalities and `hρ` are all in its own signature. One-tactic probe: `simp [geometricExchange, Function.Involutive]` and `aesop` leave goals.
- Automatic checks: every check passed at this head. Dependency check: `depcheck: 118 roadmaps, 527 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9f030c76cf5e`. My own gate run gives `gaps=0`, `depcheck=0` and `section-check=0`; its `outside-folder=3` lists ActivationOfProjectedProductsPartIII's three files, which belong to this pull request. No unit's fingerprint changes. `metadata.toml` has no `core` key, which is right for a roadmap on queues.
- Downstream use: ActivationOfProjectedProductsPartIII 2.8(b)–(d), 6 clauses. Law `iid(A)` → 3.5, product of `geometricMeasure` with `ρ ∈ [0, 1)` (the consumer's `ρ(a) = max(a,0)/(max(a,0)+1)` lies there). `turn` → `geometricExchange`. "Involution stable for A" → `geometricExchange_involutive_map_pi`. Strip with disjoint images → the distinct indices of *Sweeps*. Rain and drain stability → *Sweeps*. Recursions with `L(m, 0)` and `L(m, l)` → *Heights*.
- Previous review (of the pull request that added this roadmap): it raised no finding. Its two small corrections and three format notes concern untouched text, are still unrepaired on `main`, and are not repeated.
- Filed text: none found.

Overlap check: read QueueingModels, TimeReversalOfMarkovChains and ContinuousTimeMarkovChains (main) and HeavyTrafficLimitsOfSingleServerQueues and MetzlerMatricesAndPositiveSystems (open). I also searched KPZUniversalityClassDictionary and every roadmap for last passage, corner growth, Burke and geometric exchanges. Nothing is shared: no roadmap, Mathlib or Tau Ceti states the exchange, the sweeps or the heights. QueueingModels uses `geometricMeasure` only as a limit law.

Source independence: changed passages only; 6 passages compared with 2 sources, none shared. The passages are the statement, the 3-variable sentence, the route and the Heights bullet of 3.5, and both docstrings. The sources are Sep09 Lemma 2.3 and (2.19)–(2.21), and the OAI26lib files `Apex/Burke/Turn.lean` and `Strip.lean` (docstrings and names: `turn`/`stable_turn` against `geometricExchange`/`geometricExchange_involutive_map_pi`; forms differ). Largest share: Kelly, about 27 of 30 locators. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: §3.5 is the Burke property of geometric last-passage percolation with boundary weights. Seppäläinen (2009 notes, Lemma 2.3 and Theorem 2.4) uses it to compute the limit shape of the corner growth model, and Layers 1–3 hold Kelly's (1979) reversal and output theorems. This rests on the README and on Sep09 §2.2.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection"). It meets the published, personal and fit tests for §3.5, whose exchange, sweeps and heights are OAI26lib `Burke/Turn.lean` `stable_turn` and `Burke/Strip.lean` `stable`, `rain`, `drain`, `last_top` and `last_base`. The exchange is also Lemma 2.3 of Seppäläinen's notes (author's page, not refereed). Field: probability. The roadmap's own headlines are Kelly's (Wiley 1979, confirmed by Crossref's book reviews). No cited author matches CBirkbeck.

## Not verifiable

- none

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
