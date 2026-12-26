# Review of QueueingNetworksAndReversibility (pull request #8480 at 872a870)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 83 changed lines since `9f030c7`. The change is a supplier addition: §3.5 (exchanges of independent geometric variables, stationary sweeps and the recursions of their heights) at the end of Layer 3, with its two declarations appended to `Suggested.lean`. I recomputed the exchange lemma, both sweeps, both height recursions and the three Checks, read both locators into Seppäläinen's notes, and elaborated the Lean file; all hold. The head is the one the previous review read, and the description now states the `Suggested.lean` change that review asked it to mention. Accepted, with no small correction and one format note; nothing is left for a human to decide.

## N01 — The References list lacks Seppäläinen's notes, which §3.5 cites at README lines 626 and 641

Not repaired since the previous review, and still not blocking. An entry like the [Sep09] entry of ActivationOfProjectedProductsPartIII (lecture notes, version of February 8, 2009, on the author's page) would let a reader match the numbering of Lemma 2.3 and (2.19)–(2.21).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.5 `geometricExchange_involutive_map_pi`, involution (sampled) | all `(a, b, c) ∈ {0..5}³` at distinct `i, j, k`; `(2, 0, 1)` | applying twice returns `(a, b, c)` in all 216 cases; `(2,0,1) ↦ (3,1,0)`, also by `decide` on `Fin 3` | true; distinctness used | none |
| 3.5 law preservation | `ρ = (1/3, 2/5, 2/15)` on the 216 states; `ρ = (1/2, 1/2, 1/4)`; control `(1/2, 1/2, 1/2)` | masses equal on all 216; `3/256 = 3/256`; control `1/64 ≠ 1/128` | true; Check 1 correct and it separates the rate condition | none |
| 3.5 zero ratios (Check 3, and `0^0`) | `ρ_i = ρ_k = 0`, any `ρ_j` | `ρ_k^c = ρ_i^c ρ_j^c` holds with `0^0 = 1`; states of positive mass are `(0, b, 0)`, fixed | true | none |
| 3.5 against Sep09 Lemma 2.3 | `0 < r < p < 1`, `q = 1 − p` | ratios `q/(1−r)`, `1−r`, `q`: product of the first two is `q`; map `((I−J)⁺+Y, (J−I)⁺+Y, I∧J)` is the exchange | the 3-variable case for ratios in `(0, 1)`, as cited | none |
| 3.5 Lean `hp : p l ≠ 0` against README `0 ≤ ρ_l < 1` | `p i = 0` | `geometricMeasure 0` is the point mass at `0` at the pin, not a geometric law with `ρ = 1`; `hρ` could then hold with the law not preserved | hypothesis needed; README and Lean agree | none |
| 3.5 *Sweeps* | triples `(v_i, b_ik, h_k)` and `(v_i, h_k, b_ik)` | the hypothesis of each sweep is `ρ_k = ρ_i ρ_j` for every triple it uses; compositions of law-preserving bijections; marginal at the `v_i` is a product | true | none |
| 3.5 *Heights*, first sweep | 3000 random states, `l, m ≤ 3`, entries `0..4`, `P ∈ [−5, 5]` | `L(k+1, i+1) = min(L(k, i), L(k, i+1) + z(b_ik))` in every cell; 0 failures | true | none |
| 3.5 *Heights*, second sweep | the same 3000 states | `L(k+1, i+1) = min(L(k+1, i), L(k, i+1)) − z(b_ik)` in every cell; 0 failures; `G = −L` gives the max-plus recursion | true | none |
| 3.5 `L(m, l)` and Check 2 | the same states; `l = m = 1` | `L(m, l) = P + ε Σ z(h_k) − Σ w_m(v_i)`; `P − z(v_0) + min(z(v_0), z(b_00))` and `P − max(z(v_0), z(h_0)) − z(b_00)`; 0 failures | as stated | none |

Seeded-sample targets 1.1–3.4 lie in untouched text the change does not affect; they are not re-checked here.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.5 | no roadmap: Mathlib `geometricMeasure`, `Measure.pi`, `Measure.map` | yes, at the pin | yes | no cross-roadmap citation to resolve |

- Earlier findings: the previous review had none. Its C01 (the description omitted the `Suggested.lean` change) is repaired: the description now reads "with the two declarations of QueueingNetworksAndReversibility §3.5 in its `Suggested.lean`". Its N01 is not repaired and is N01 above.
- Source locators checked against the text: 2. Seppäläinen, *Lecture notes on the corner growth model*, version of February 8, 2009, author's page: Lemma 2.3 on printed p. 11 (Sep09 line 555), (2.19) on p. 10 (line 530), (2.20)–(2.21) on p. 11 (lines 542–551); the running heads give the printed pages. The consumer's README gives the same locators, as the rule on a new section's sources requires.
- Library declarations opened at the pin: `ProbabilityTheory.geometricMeasure` and `geometricMeasure_singleton` (`Mathlib/Probability/Distributions/Geometric.lean`): success-probability parameter, mass `(1 − p)^n p`, point mass at `0` for `p = 0`. No file of the pinned Mathlib or Tau Ceti states an exchange of geometric variables, a Burke property or last passage.
- Elaboration: `lake env lean` on `Suggested.lean` gives `sorry` warnings only. `#check @geometricExchange_involutive_map_pi` shows `Fintype ι`, `DecidableEq ι`, `p l ≠ 0`, the three inequalities and the rate condition in its own signature. One-tactic probe: `simp` with the definition unfolded leaves goals; the theorem is not padding.
- Automatic checks: all passed at this head; my own run agrees. Dependency check: `depcheck: 149 roadmaps, 762 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 9f030c76cf5e (CYCLE, UNRESOLVED and HELD block)`. The only files changed outside this folder are those of ActivationOfProjectedProductsPartIII, CompactOperators and PadicFunctionalAnalysis, the pull request's own. No unit's fingerprint changes; the old text stands line for line; `metadata.toml` is unchanged and rightly has no `core` key (queueing).
- Record against the merge base: 3 layers, none removed, retitled or renumbered; 1 heading added (3.5), 2 declarations added, none removed.
- Downstream use: ActivationOfProjectedProductsPartIII 2.8(b)–(d), 6 clauses: product geometric law with `ρ ∈ [0, 1)` → 3.5 statement; the turn → `geometricExchange`; involution preserving the law → `geometricExchange_involutive_map_pi`; strips with distinct indices → *Sweeps*; rain and drain stability → *Sweeps*; recursions and end values → *Heights*.
- Filed text: none found.

Overlap check: read QueueingModels, TimeReversalOfMarkovChains and ContinuousTimeMarkovChains (main), and searched every roadmap on main and at the open heads for last passage, corner growth, Burke and geometric exchanges; nothing shared. QueueingModels puts Burke's output theorem outside its scope and uses `geometricMeasure` only as a limit law; KPZUniversalityClassDictionary §3.2 owns last passage across continuous functions, a different object.

Source independence: changed passages only; 6 passages compared with 1 source (Sep09 Lemma 2.3 and (2.19)–(2.21) against the statement, the three-variable sentence, the Heights bullet, the route and both docstrings), none shared. Largest share of the README's locators: Kelly. No layer was added, removed or reordered, so the arrangement was not compared.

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
