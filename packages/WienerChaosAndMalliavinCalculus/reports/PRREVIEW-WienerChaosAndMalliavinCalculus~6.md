# Review of WienerChaosAndMalliavinCalculus (pull request #8629 at 67bd1fc)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `2c7145c`. The change is the supplier addition §7.4 (the Clark–Ocone formula for a Brownian motion in ℝ^d), four entries in the StochasticCalculus supplier contract, and one comment line of `Suggested.lean`. Accepted: the finding of the previous review is repaired (§7.4 now states the Itô integral as *a* divergence, and as *the* divergence under the generation hypothesis), and I found no false statement in the rewritten statement, route or Checks, which I recomputed. There are four small corrections (two on untouched text) and two format notes (both on untouched text), none blocking; nothing is left for a human to decide beyond the unreadable sources.

## C01 — "Not owned here" still says the roadmap consumes only §1.3, Layer 3 and §6.1 of StochasticCalculus

The supplier contract list was repaired and now names §§3.2, 3.3, 5.4 and 6.4 for §7.4. The first bullet of "Not owned here" (README line 769) was not: "This roadmap consumes §1.3, Layer 3 and §6.1, and only in Layer 7." A reader who stops at the scope section misses the Doléans exponential (§5.4) and the vector Brownian motion (§6.4) that the *Needs:* line of §7.4 cites. The sentence would be right as "This roadmap consumes §1.3, Layer 3, §§5.4, 6.1 and 6.4, and only in Layer 7."

## C02 — The description says nothing else changes in this folder, but the head also changes the supplier contracts and one line of `Suggested.lean`

The description's paragraph on supplier additions ends "new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes." For this folder the head also adds four entries under "From other roadmaps" (StochasticCalculus §§3.2, 3.3, 5.4 and 6.4, README lines 823–827 and 830–831) and replaces the heading comment over the `#check` lines of `Suggested.lean` by a line comment. The description already says the like of QuantumFoundations; the same clause for this folder would do: "§7.4, together with four entries for StochasticCalculus in its supplier contracts and one comment line of `Suggested.lean`".

## C03 — Untouched text: the module docstring of `Suggested.lean` says the pinned libraries have no Itô integral

`Suggested.lean` lines 14–16 give "no Itô integral" at the pins as the reason why the statements of Layer 7, which now include §7.4, cannot be stated. The pinned Tau Ceti declares `TauCeti.Probability.IsItoIntegral` (`TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`) with its isometry (`IsItoIntegral.integral_sq`, `Integral/Ito/Isometry.lean`), and `IsBrownianVector` (`TauCeti/Probability/BrownianMotion/Vector/Basic.lean`). The reason is out of date. What Layer 7 still lacks at the pins is the Brownian isonormal process on `L²([0, T]; ℝ^d)` and a process-valued form of `E[D_t F | 𝓕_t]`; a separate change could say that instead (see the question below).

## C04 — Untouched text: §7.2 states the value of δ(u) without the generation hypothesis

README lines 670–671 say "δ(u) is its Itô integral" for every square-integrable adapted process. §7.4 now tells the reader to read §7.2 with the generation hypothesis of the Conventions, which is true; §7.2 itself does not say it. A separate change could use the wording of §7.4: the Itô integral is a divergence of u, and the only one when B generates the σ-algebra of Ω up to null sets.

## N01 — Untouched text: item 1 of "Completion means" still reads "every real Hilbert space"

README line 749; the summary, the Conventions and §1.1 say "real inner product space".

## N02 — Untouched text: "(on main)" in the supplier contracts

README line 818, "[StochasticCalculus](../StochasticCalculus/README.md) (on main):", describes the repository, not the mathematics. The link alone would do.

## Questions for the author

- With `IsItoIntegral` and `IsBrownianVector` at the pin (C03), is the first statement of §7.4 (the Itô integral of an adapted process is a divergence of it, with the isometry) now statable in `Suggested.lean` with a short hypothesis tying `W` to `B`, say `W(1_[0,t]·e_j) = B^j_t` almost surely? I did not write the statement out: the adapted class of `Lp H 2 P` and its coordinate processes need a representative that I could not express in a few lines, so I did not raise its absence as a defect.

## Verified sound

Previous review (head 0c36527), finding by finding:

- R01 (value of δ(u) and its isometry asserted without generation): repaired. The head reads "I(u) is a divergence of u, and E[I(u)I(v)] = E⟪u, v⟫ for two such processes; when B generates the σ-algebra of Ω up to null sets (`gaussianL2 W P = ⊤`), I(u) is the only divergence of u, so δ(u) = I(u)", and the route of the second statement takes X = F − E F − I(u).
- C01 (contracts out of date): partly. The contract list has §§3.2, 3.3, 5.4 and 6.4; the sentence at line 769 is unchanged (C01 above).
- C02 (untouched §7.2): not changed, rightly left alone; §7.4 now points at the hypothesis (C04 above).
- N01 (Check that could not fail): repaired, by the non-adapted control with second moment 2T² against T².
- N02, N03 (untouched): unchanged, repeated as N01 and N02.
- The heading comment over the `#check` lines, set aside last time, is now a line comment; the worker's checks all pass at this head.

Scope: mainstream mathematics — the Malliavin calculus of Nualart (Springer, Probability and Its Applications, 2006) and Nourdin–Peccati (Cambridge Tracts in Mathematics 192, CUP, 2012), venues verified on the publishers' listings; the added §7.4, the d-dimensional Clark–Ocone formula, goes back to Ocone (Stochastics 12, 1984, 161–185; bibliographic listing, text not read).

(The line is the previous report's, written again: the change since the head that review read adds no section, no target and no source.)

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 7.4 first: I(u) is a divergence of adapted u | d = 1, u = 1_[0,T]; test F = W(h) | E[F·B_T] = ∫₀ᵀh = ⟪DF, u⟫ = ⟪h, 1⟫ | agrees |
| same, Ω larger than σ(B) | Ω = Wiener × (ℝ, N(0,1)), u = e₁1_[0,T] | B¹_T and B¹_T + Z both divergences (E[FZ] = 0); only B¹_T is I(u); E I(u)² = T = E‖u‖² | "a divergence" true; uniqueness only with generation, as now stated |
| same, isometry E[I(u)I(v)] = E⟪u, v⟫ | d = 2, u = e₁1_[0,T], v = e₂1_[0,T] | E[B¹_T B²_T] = 0 = ⟪e₁, e₂⟫T | agrees |
| route: restriction to σ(W) | F ∈ 𝔻¹,² | F, DF limits of σ(W)-measurable cylinders; E[FG], E⟪DF, u⟫ unchanged by restricting P | step holds |
| route: trace term on elementary sums | Gᵢ1_(aᵢ,bᵢ]e_jᵢ, intervals (1,3], (2,4] | ⟪DGᵢ, g_k⟫ ≠ 0 needs a_k < aᵢ; the product needs also aᵢ < a_k; diagonal 0 | vanishes |
| route: §7.2 not coordinatewise | d = 2, u_t = B²_(t/2)e₁ | 𝓕_t-measurable, independent of σ(B¹), variance t/2 > 0 | claim true |
| 7.4 second: Clark–Ocone in ℝ^d | F = ‖B_T‖²; d = 2, F = B¹_T B²_T; F constant | 2B^j_t, E F = dT; integrands B²_t, B¹_t, E F = 0; DF = 0 | agrees with Itô's formula in each |
| route: X ⟂ I(v) | v adapted | E[F I(v)] = E⟪DF, v⟫ = E⟪u, v⟫ = E[I(u)I(v)]; E[E F·I(v)] = 0 | E[X I(v)] = 0 |
| route: Doléans exponential | d = 1, h = 1_[0,T]; general h | exp(W(h)) = e^(‖h‖²/2)𝓔_T; E∫𝓔_t²‖h(t)‖²dt = e^(‖h‖²) − 1 < ∞ | square-integrable integrand; X ⟂ exp(W(h)) |
| route: [M] for M_t = W(h1_[0,t]) | independent Gaussian increments | exp(αM − α²A/2), A_t = ∫₀ᵗ‖h‖², is a martingale, so [M] = A by StochasticCalculus §5.4 | bracket supplied by the cited section |
| 7.4 Check 1 | F = ‖B_T‖² | D^(j)_tF = 2B^j_T; conditional 2B^j_t; 2B^j_T correlated with later increments | true |
| 7.4 Check 2 | u = B¹_T e₁1_[0,T], h = e₁1_[0,T] | δ(Fh) = F W(h) − ⟪DF, h⟫ = (B¹_T)² − T; E = 3T² − 2T² + T² = 2T²; E‖u‖² = T·T; trace E⟪DF, h⟫² = T² | true, and it can fail |
| "At d = 1 … contains §7.2 … second is §7.3" | d = 1 | I(u) = ∫u dB; formula F = E F + ∫E[D_tF ❘ 𝓕_t]dB_t | agrees |
| Contract entries §§3.2, 3.3, 5.4, 6.4 | each against StochasticCalculus on main | isometry and completion; integral process; integral equation and L² criterion; `IsBrownianVector`, increment independence | each true |
| Line 769 (C01) | §7.4 *Needs:* | cites §§3.2, 3.3, 5.4, 6.4; sentence names §1.3, Layer 3, §6.1 | out of date |
| Docstring lines 14–16 (C03) | pinned Tau Ceti | `IsItoIntegral` and `IsBrownianVector` declared | reason out of date |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.4 | StochasticCalculus §3.2 | yes, "simple-process completion" (main) | yes | integral on any filtration for which B is Brownian; `itoIntegral_isometry` |
| 7.4 | StochasticCalculus §3.3 | yes, "integral process" | yes | continuity, linearity, associativity; identifies the deterministic Gaussian map with the integral |
| 7.4 | StochasticCalculus §5.4 | yes, "stochastic exponentials" | yes | integral equation of exp(M − M₀ − ½[M]); L² criterion; the exponential criterion for [M] = A |
| 7.4 | StochasticCalculus §6.4 | yes, "spatial behavior" | yes | `IsBrownianVector`; each vector increment independent of the coordinate paths up to time s |

Downstream use: Clark–Ocone at d = 3 for F = αI_T^ε (MathematicalQuantumTheoryDictionary §3.2), 5 clauses: three-dimensional Brownian motion under any P → StochasticCalculus §6.4; isonormal W on L²([0,T]; ℝ³) → setup of §7.4; F ∈ 𝔻¹,² → §4.2; F = E F + ∫ρ·dB → second statement of §7.4, with no generation hypothesis; adapted square-integrable ρ → the conditional expectation in §7.4.

Overlap check: read MalliavinSteinAndFourthMoment, OrnsteinUhlenbeckSemigroup, KPZUniversalityClassDictionary and StochasticCalculus (main), and MathematicalQuantumTheoryDictionary (this pull request); a search of every open head for the Clark–Ocone formula finds only this roadmap and its consumer. Nothing shared: the d-dimensional Clark–Ocone formula is this roadmap's; the vector Brownian predicate and the Doléans exponential are StochasticCalculus's, cited. The one other open pull request that changes this folder merges cleanly with this head.

Source independence: changed passages only; 4 passages of §7.4 (statement, route, two Checks), none carrying a source locator, so 0 compared with sources; none of the five cited books is readable. Largest share Nualart 2006, about half of the locators; contents not compared. No layer added, removed or reordered.

Research link: §7.4 is the d-dimensional Clark–Ocone formula (Ocone 1984). MathematicalQuantumTheoryDictionary §3.2 uses it at d = 3, following Bley–Thomas, to prove exponential integrability of the polaron's retarded Coulomb interaction. Layers 4–6 feed the Malliavin–Stein method of Nourdin–Peccati (2012). Rests on the README and the consumer's README.

- Source locators checked against the text: 0. §7.4 carries none; its derivation from §§1.2, 4.2, 5.1–5.3 and StochasticCalculus §§3.2, 3.3, 5.4, 6.4 was checked step by step (table). The other sampled sections (§§1.2–7.2) lie outside the change.
- Library declarations opened at the pin and the head: `IsDivergence`, `divergenceDom`, `divergence`, `IsIsonormal.mem_divergenceDom_iff`, `divergence_smul_const`, `divergence_elementary` (`Suggested.lean`, Layer 5, each with `hgen`); `TauCeti.Probability.IsItoIntegral` (`Integral/Ito/Basic.lean`), `IsBrownianVector` (`Vector/Basic.lean`).
- Cross-roadmap citations resolved: 4 (StochasticCalculus §§3.2, 3.3, 5.4, 6.4 on main; its README is unchanged since the merge base), plus the consumer's citations of §§4.2 and 7.4.
- Dependency check: `depcheck: 157 roadmaps, 814 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 2c7145c1eba5`. The check of citation signs on the *Needs:* lines: 0 problems.
- Elaboration of `Suggested.lean`: exit 0, 45 `sorry` warnings and nothing else beyond the `#check` output; no `set_option`. No declaration added, removed or restated, so no one-tactic probe was due.
- Placement of the addition: §7.4 after §7.3, the last unit of Layer 7; no id renumbered; the contract entries are list lines naming only what §7.4 uses; no record line, gap or hidden text. No layer or item of the README at the merge base is removed or retitled.
- `metadata.toml`: `topic = "math.PR"`, `core = true`; unchanged. No fingerprint of the folder changes.
- Filed text: none found.

## Not verifiable

- Nualart 2006, Nourdin–Peccati 2012, Nualart–Nualart 2018, Bogachev 1998, Da Prato 2014: no legal copy (publishers' paywalls, nothing in the sources cache). The sampled locators of the untouched sections were not checked against the texts.
- Ocone 1984 (Stochastics 12, 161–185): only the bibliographic record was read.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- Not tested: Nualart 2006 carries about half of the README's locators; neither its text nor its table of contents could be read legally, so wording and arrangement were not compared with it (the added §7.4 cites no source).
