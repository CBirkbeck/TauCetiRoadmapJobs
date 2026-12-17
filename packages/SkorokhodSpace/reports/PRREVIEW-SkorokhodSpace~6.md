# Review of SkorokhodSpace (pull request #6683 at d59ab1d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 290 changed lines since `36dba3e`. The four new sections (2.8 Kurtz's criterion, 2.9 test functions and the one-point compactification, 2.10 martingale approximations, 3.5 continuous limits), their nine Lean declarations and the edited overview, conventions, dependency and scope lines were checked statement by statement, with every Check recomputed; no statement was found false or unsupported, so the folder is accepted. There are two small corrections and three format notes, none blocking. Ethier–Kurtz could not be read legally, so its new locators (§§8–10 of Chapter 3) are unverified against the text and the wording was not compared with it: that is left to the human reviewers.

## C01 — 3.5 does not say what it assumes of `E`, and the Lean form of Theorem 10.2(a) assumes more than the statement uses

The Conventions now say that composition and continuous limits "give their assumptions on `E` in 3.3 and 3.5" (line 93), but 3.5 (line 1017) gives none: it reads as a statement for every metric space `E`. `Cadlag.ae_continuous_iff_tendstoInDistribution_jumpFunctional` in `Suggested.lean` carries `[CompleteSpace E] [SecondCountableTopology E]`, so an implementer cannot tell which generality is the target.

Neither hypothesis is used by the route of 3.5: `J` is continuous on `D([0,∞);E)` for every metric `E` (the file's own `Cadlag.continuous_jumpFunctional` assumes only `[MetricSpace E]`), `J(x) = 0` iff `x` is continuous, and the equivalence then follows from Mathlib's `MeasureTheory.TendstoInDistribution.continuous_comp` and uniqueness of limits in law on `ℝ`. Either add one sentence to 3.5 ("`E` is any metric space") and drop the two instance arguments from the Lean statement, or state in 3.5 that `E` is complete and separable; the first matches the route.

## C02 — The References entry for Ethier–Kurtz still records only §§5–8 as read

The entry (line 1688) says "Chapter 3 … §§5–8, pp. 116–139, and the notes, p. 154, read", and "How to read the build" defines `EK` as Chapter 3. The new sections cite Corollary 3.2 (p. 108), §9 (Theorems 9.1 and 9.4, Corollary 9.3, Remark 9.5, pp. 142–147), §10 (Lemma 10.1, Theorem 10.2, pp. 147–148) and three Problems, one of them (Problem 2.25, in 2.8) from Chapter 2. A reader takes the entry as the list of what was checked against the text. Extend it to the places now cited (§3, §§9–10 and the Problems, with their pages), and say there that Problem 2.25 is in Chapter 2.

## N01 — Five names in code font are declared nowhere, and four declared names are not in the README

`Cadlag.continuous_map`, `Cadlag.isEmbedding_mapOnePoint`, `Cadlag.isTightMeasureSet_onePoint_of_comp` (2.9), `Cadlag.limsup_dist_le_jump` and `Cadlag.tendstoInDistribution_of_continuous_limit` (3.5) are not in `Suggested.lean`; the last is the README's name for Theorem 10.2, whose part (a) the Lean file states as `ae_continuous_iff_tendstoInDistribution_jumpFunctional`. Conversely `Cadlag.truncDist`, `Cadlag.map`, `Cadlag.IsMartingaleApproximable` and `Cadlag.jumpFunctional` are not named in 2.8–2.10 and 3.5. Write the undeclared ones in prose (or declare them), use one name for Theorem 10.2(a), and name the four definitions where the README introduces `q`, `f ∘ x`, the set `D` and `J`.

## N02 — The Mathlib contract does not list what the new sections consume

`MeasureTheory.condExp` (2.8), `OnePoint`, `ZeroAtInftyContinuousMap`, `BoundedContinuousFunction`, `Topology.IsEmbedding`, `MeasurableSet.image_of_continuousOn_injOn` (2.9), `MeasureTheory.Martingale`, `MeasureTheory.IsProgressive`, `MeasureTheory.eLpNorm` (2.10) appear in the *Needs:* lines and routes only; a line for them under "From Mathlib" would keep that list complete.

## N03 — Untouched text: `TauCetiRoadmap/SkorokhodSpace/Suggested.lean`, lines 1–5, imports all of Mathlib and four other roadmaps' `Suggested.lean` modules

The header is as on `main`; the house rule is Mathlib modules and individual `TauCeti.*` modules only. For a separate pull request.

## Questions for the author

- 2.8, 2.9 and 2.10 cite "EK, Problem 2.25", "Problem 3.13" and "Problem 3.23", while every other EK locator is section.number inside Chapter 3 ("Theorem 8.6" is §8). Are these Problems 25 of Chapter 2 and 13 and 23 of Chapter 3? If so, "Problem 13 of Chapter 3" would not be mistaken for §3. The book could not be read, so this was not checked.
- In the route of 2.9 the functions `q(·, z_i)` are said to lie in the closure of `H`, "so that 2.5 applied to `q(·, z_i) ∘ X_α`" controls `w'`. Tightness is assumed only for `f ∈ H`; the passage to the closure needs compact containment (approximate on `Γ`, off an event of probability `η`). Is that the step meant? One clause would say so.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.8 Kurtz's criterion, two-sided hypothesis | `x_n = 1_{[1+1/n,∞)}` (tight); spikes `1_{[1,1+1/n)}` (not tight) | first: product `q·q = 0` for all `t,u,v` (one jump cannot lie in both `(t−v,t]` and `(t,t+u]`), `γ = 0`; spikes: `t=1,u=v=1/n` gives `1·1 = 1`, `sup_n E γ_n(δ) ≥ 1` | consistent with 2.5 | none |
| 2.8 one-sided form (Remark 8.7(a)) | Poisson rate `λ`; `t = 0, u = δ` | `E[q(N(t+u),N(t))∣F_t] = 1 − e^{−λu} ≤ λδ`; at `t=0`: `E q^β(X(δ),X(0)) ≤ E γ(δ) → 0`; `q ≤ 1` gives two-sided | follows | none |
| 2.8 larger filtration | `F ⊆ G`, `A` the product | `E[A∣G_t] ≤ E[γ∣G_t]` ⇒ `E[A∣F_t] ≤ E[γ∣F_t]` by the tower property | stronger hypothesis, as stated | none |
| 2.8 converse inequality | partition gaps `> 2δ`, window `[t−v,t+u]` of length `≤ 2δ` | at most one partition point in the window, so one of the two increments is `≤ w'(X,2δ,T+δ)`; product `≤` minimum since `q ≤ 1` | holds | none |
| 2.8 Lean `isTightMeasureSet_of_kurtz` | `T = 0`; `δ ≥ 1`; `v ≤ min δ t` in `ℝ≥0`; non-measurable `X n` | `T=0` implied by `T=1`; `γ` free for `δ ≥ 1`, limit is at `0⁺`; `t − v` never truncates; adaptedness + separable `E` make `X n` measurable | matches README (b) ⇒ (a) | none |
| 2.9 `x ↦ f ∘ x` continuous | `f` continuous, not uniformly; `x_n → x` | closure of `x([0,T])` compact, `f` uniformly continuous near it; `sup_{t≤T} ρ'(f x_n(t), f x(λ_n t)) → 0` | true | none |
| 2.9 Theorem 9.1 | constant paths `x_n = n` in `ℝ`; `S = ∅` | `f ∘ x_n` constants in `[−‖f‖,‖f‖]`: tight; `δ_{x_n}` not tight; compact containment fails. `S = ∅`: both sides true | hypothesis needed, as the Check says | none |
| 2.9 Lean `isTightMeasureSet_iff_map` | `hH` against density in the compact-open topology; `Cadlag.map h` for continuous `h` | `∀ f K ε ∃ h ∈ H, sup_K∣h−f∣ < ε` is that density; `h ∘ x` càdlàg, junk branch of `ofFun` not taken | matches | none |
| 2.9 embedding in `D([0,∞);E^Δ)`, Corollary 9.3 | `x_n = n` in `ℝ^Δ`; `E` compact | `x_n →` constant `Δ ∉ D(ℝ)`; `f − f(Δ)∣_E ∈ C₀(E)` for `f ∈ C(E^Δ)`; compact `E`: `Δ` isolated, still metrizable | true; limit in `E` needed for part 2 | none |
| 2.10 Theorem 9.4, `p > 1` | two-state chain, rates `1` and `n`; walk `±1/n` at rate `n²/2` | `P(X_n(t)=1) = (1−e^{−(n+1)t})/(n+1)`; `E∣A_n f(X_n(t))∣ = ∣Δf∣(1+(n−1)P_1) ≤ 2∣Δf∣`; `E‖Z_n‖_{p,T} ≍ n^{1−1/p}`; walk: `∣A_n f∣ ≤ ½‖f''‖` | `p = 1` bounded yet not tight; `p = ∞` applies | none |
| 2.10 constants and `Subalgebra` | `f ∈ D`, `c ∈ ℝ` | `(Y + c, Z) ∈ Â`, same bounds, so `D + ℝ ⊆ D` and the closure of `D` contains `C_a + ℝ` | unital assumption harmless | none |
| 2.10 Lean `IsMartingaleApproximable` and theorem | quantifier order; `≤ ε` against `< ε`; non-separable `E` | `p, C` chosen before `∀ n` (uniform); `≤ ε` for all `ε` ⇔ `< ε`; law taken of `ω ↦ f ∘ X n ω` in `D(ℝ)`, measurable from adaptedness | matches README for sequences | none |
| 3.5 `J`, Lemma 10.1 | `x = 1_{[1,∞)}`; `x_n = 1_{[1±1/n,∞)}`, `u < 1`, `u = 1` | `J(x) = ∫_1^∞ e^{−u} du = e^{−1}`; `u<1`: `limsup = 0 = J(x,u)`; `u=1`: `limsup = 1 = J(x,1)` | holds at every `u` | none |
| 3.5 Theorem 10.2(a), (b) | Donsker step paths; `f(x) = x(1) ∧ 1`, `1_{[1+1/n,∞)} → 1_{[1,∞)}` | `J(X_n) ≤ n^{−1/2} max_{k≤nT}∣ξ_k∣ + e^{−T}`; `f(x_n) = 0 ↛ 1 = f(x)` with discontinuous limit | consistent | C01 (assumptions on `E`) |
| 3.5 Lean `jumpFunctional` | real `⨆` over `Iic u.toNNReal` | index set nonempty; jumps on `[0,u]` bounded (càdlàg image bounded), so no junk value `0` of an unbounded `sSup` | is `J` | none |
| Summary sentences added (lines 20–25) | against 2.8–2.10, 3.5 | each clause is a statement of those sections with its hypotheses abbreviated, none stronger | agree | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Scope and ownership (line 1435) | MarkovProcesses (added by this pull request), as a consumer of 2.8–2.10 and 3.5 | yes | yes | its §§4.2, 6.5, 7.6, 8.3, 8.4 and 10.1 cite SkorokhodSpace §§2.8, 2.9, 2.10, 3.5; no supplier citation in the changed sections |

- Source locators checked against the text: 0 of the 31 new EK locators (book not readable); each statement was instead recomputed as in the table.
- Library declarations opened at the pin: `MeasurableSet.image_of_continuousOn_injOn`, `MeasureTheory.IsProgressive` (`Mathlib/Probability/Process/Adapted.lean`), `MeasureTheory.Martingale`, `MeasureTheory.eLpNorm`, `OnePoint`, `ZeroAtInftyContinuousMap`, `Topology.IsEmbedding` (7, all present).
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (60); `#check @name` run for the nine new declarations and each elaborated type compared with its README statement: no binder lost, nothing changed.
- One-tactic probe: `continuous_jumpFunctional` not closed by `fun_prop`, `simp` or `continuity`; the other four new theorems have hypotheses no single library lemma discharges (read). No padding among the new declarations.
- Record: merge base against head, 4 layers, 0 removed or retitled; 2.1–2.7 and 3.1–3.4 unchanged; new units appended at the end of Layers 2 and 3 with the next free ids.
- Dependency check: `depcheck: 40 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read SpectrallyPositiveLevyProcesses, LevyProcesses, LevyItoDecomposition, ContinuumRandomTrees, StableSupremumLadder, StableLevyTrees (and StochasticCalculus, MarkovProcesses of this pull request); nothing shared: no other roadmap, open or on main, states Kurtz's criterion, EK Theorems 9.1, 9.4 or 10.2; the other open pull request touching this folder merges cleanly.
- Downstream use (change review): MarkovProcesses' convergence theorems need tightness from generators: compact containment → 2.9; martingale pairs `(f(X), A f(X))` → 2.10; conditional increment bounds → 2.8; identification → 2.6; continuous limits → 3.5. Every clause has a provider.

Source independence: changed passages only; 0 passages compared with 1 source (Ethier–Kurtz not readable); largest share EK, 31 of 31 new locators; contents not compared (no layer added, removed or reordered).

Research link: 2.8–2.10 and 3.5 are the tightness and continuity criteria of Ethier and Kurtz (1986), Chapter 3, used there and in MarkovProcesses for convergence of Markov processes through generators and martingale problems; rests on the README's citations and scope section, not on the source text.

## Not verifiable

- Ethier–Kurtz, Chapter 3: Theorem 8.6 and Remark 8.7 (pp. 137–139), Theorem 9.1 (p. 142), Corollary 9.3 (p. 144), Theorem 9.4 and Remark 9.5 (pp. 145–147), Lemma 10.1 and Theorem 10.2 (pp. 147–148), Corollary 3.2 (p. 108), equations (8.31)–(8.32), (9.3)–(9.4), (9.16), (9.25)–(9.26), (10.1)–(10.2), (10.5)–(10.6), Problems 2.25, 3.13, 3.23: the publisher's page refuses access and no legal copy was found; numbers, pages and hypotheses were not checked against the text.
- The seeded sample targets in untouched sections (1.1, 1.4, 2.1–2.7, 3.1, 3.2, 3.4, 4.1, 4.3) fall outside the change; of the sample only 3.5 lies in it, and its source is the unreadable one above.

Automatic checks set aside as false positives: the TeX-syntax hit in the first Check of 2.8 (`e^{−λu}`) lies inside a code span that continues over a line break.

## Source issues

- none

## For the human reviewers

- **Not tested.** Ethier–Kurtz (Wiley, 1986) is paywalled; all 31 locators of the new sections point to it, and neither their numbers nor the wording of 2.8–2.10 and 3.5 was compared with the book.
- **Scope/arrangement.** The new units pair with the book's sections in order: 2.8 ↔ §8 (Theorem 8.6), 2.9 ↔ §9 (Theorem 9.1, Corollary 9.3), 2.10 ↔ §9 (Theorem 9.4), 3.5 ↔ §10; each route says "EK's proof". The existing layers are unchanged.
