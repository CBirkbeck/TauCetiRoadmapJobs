# Review of RenewalTheoryInInfiniteMean (pull request #6073 at 51381be)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed on degenerate cases and on the Sibuya laws of the Checks, every route was followed against the supplier sections and pinned declarations it names, and the three readable sources support the statements at the cited locators. All five remarks of the previous review are repaired. There is one small correction (the overview credits Tau Ceti with a last-epoch object it does not have) and no format note. Two points are left to the human reviewers: the licence of the prior formalization, and the classical sources that are cited without having been read.

## C01 — The overview says Tau Ceti supplies the last epoch of the renewal process

In the overview (line 25), "Tau Ceti supplies the renewal measure, the renewal process with its count, last epoch and excess" leads a reader to look for a last-renewal declaration in the library. The pinned `TauCeti/Probability/Renewal` has `arrival`, `renewalCountNat` and `renewalExcess` and no declaration for the last epoch; the Conventions define `G_t` in this roadmap as `arrival T (renewalCountNat T t ω) ω`, and every Lean statement writes it out that way. Drop "last epoch" from that sentence, or say "from which the last epoch is formed".

## Verified sound

Previous review (head 7f873f2), remark by remark:

- C01 (wrong book for (7.65), p. 246): repaired. The reference list and 1.3 now give "S. I. Resnick, *Heavy-Tail Phenomena: Probabilistic and Statistical Modeling*, Springer, 2007, (7.64)–(7.65), p. 246", the book the supplier cites.
- C02 (a bounded law said to be covered by 4.2): repaired. The Check now uses "the law of `1 + √2 X`, with `X` of the Sibuya law at `α = 3/4`"; recomputed below.
- C03 (inputs of the stable-law bullet of 1.2 not named): repaired. The bullet names `mgf_id_stableMeasure_of_ne_one`, `support_stableMeasure_one_of_lt_one` and `ext_of_forall_laplaceTransform_natCast_eq`; all are in the *Needs:* line and under "From Tau Ceti", with hypotheses that match the pin.
- N01 (ratio fact also from StableLocalLimitTheorems §1.3): repaired, "either proof serves".
- N02 (`iIndepFun_infinitePi` missing from *Needs:*): repaired in 3.1, 4.1 and 4.2.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: tail, `N_t`, `G_t`, lattice | pinned bodies of `renewalCountNat`, `renewalExcess`, `IsLatticeSpan`, `IsLattice`; path without `Sₙ → ∞` | count 0, `G = 0`, excess `T 0 − t` truncated; span: `a > 0`, a.e. in `aℕ` | agree | C01 |
| 1.1 Abelian estimate | Sibuya `α = 1/2`, `s = 1/n`; `α = 0`; Tauberian constant | 1.75079, 1.77024, 1.77223 vs `√π = 1.77245`; `α = 0`: `ρ = 1`, `c = Γ(2)/1 = 1`; `Γ(2−α)/(1−α) = Γ(1−α)` | true | none |
| 1.2 stable limit | Sibuya `α = 1/2`; `λ = 0`; stable parameters; centering control | `aₙ = n²/π`, transform `exp(−√λ)`; `0^α = 0` gives mass 1; `(sλ)^α/cos(πα/2) = Γ(1−α)λ^α`; `bₙ ∼ aₙ` | true | none |
| 1.2 ratio fact | `mₙ/n → λ`, `μ < λ^(1/α)` | `mₙ F̄(μaₙ) → λμ^(−α) > 1` against limit 1 | true | none |
| 1.3 integrated theorem | Sibuya `α = 1/2`, `n = 1, 2, 10, 1000`; `α = 0` | 0.75, 0.703125, 0.651953, 0.636779 vs `2/π = 0.636620`; `α = 0`: `ρ = 0`, limit 1 | true | none |
| 2.1 decomposition | `F = δ₁`, `t = 1/2`, `y = 1`; Sibuya sums `n = 2, 3, 10`; `n = 2` law | left 1, right 2 (control); sums 1.000; 3/8, 1/4, 3/8; Lean proof elaborates | true | none |
| 2.2 Dynkin–Lamperti | `(s, v) = (1, 0)`; `(1, 1)` at `α = 1/2`; `s = 0`; Sibuya `α = 0.6`, `t = 2000` | 1; 1/2 in both forms; 0 = 0; 0.38426/0.38409, 0.49069/0.49058, 0.28479/0.28466 | true | none |
| 2.3 arcsine law | `s < 0`, `s = 0`, `s ≥ 1`; Sibuya `α = 1/2`, `t = 1000`, `s = 1/2`; Mathlib density | 0; `U({0}) F̄(t) → 0`; 1; 0.500318 vs 0.5; `x^(α−1)(1−x)^(−α)/B(α, 1−α)` on `(0, 1)` | true | none |
| 3.1 local bound | `n = 0`; `n = 1`; arbitrary `aₙ` at small `n`; `h = 0` | `δ₀([0, h]) = 1` vs 0 (control, needs `x₀ > 0`); `F([x, ∞)) ≤ F̄(x/2) ≤ 2^(α+1) F̄(x)`; finitely many `n` absorbed in `C` | true | none |
| 3.2 small indices | exponents for `η < α − 1/2`; Potter direction; limit of the bound | `−1 < 1 − 1/(α−η) < 0`; `F̄(aₙ)/F̄(a_K) ≥ C₀⁻¹(a_K/aₙ)^(α−η)`; `x F̄(x)² K²/a_K → δ^(2α−1)` | true | none |
| 4.1 arithmetic case | Sibuya `α = 3/4`, `n = 1, 2, 100, 10⁴`; image under `k ↦ 2k`; atom at 0; constant by `E[Y^(−α)]` | 3/16, 105/512, 0.224657, 0.225075 vs 0.225079; odd terms 0; product unchanged; `α/(αΓ(α)Γ(1−α)) = sin(πα)/π` | true | none |
| 4.2 nonlattice case | span-1 law at `h = 1/2`; law of `1 + √2 X`; point count in a window | `U([n+1/4, n+3/4]) = 0`; `(1+2√2)/(1+√2) = 3 − √2`, `1/√2` irrational; count `⌊h/v⌋ +` arc indicator, mean `h/v` | true | none |
| 4.3 local arcsine | Sibuya `α = 3/4`, `n = 4000`, `k = 2000`; `σ = 1/2` | 0.450116 vs `2 sin(3π/4)/π = 0.450158`; `σ^(α−1)(1−σ)^(−α) = 2` | true | none |
| `IsRegularlyVarying` copy | InfinitelyDivisibleLawsAndTriangularArrays `Suggested.lean` | the two bodies are identical | agree | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2, 6.4 | yes | yes | Karamata for `ρ ≥ −1`; Tauberian for `ρ ≥ 0` and real `c`; integration by parts |
| 1.2 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4, 7.4 | yes | yes | continuity theorem with convergence at uncharged points; §7.4 normings in prose |
| 1.2 | StableLocalLimitTheorems §1.3 | yes | yes | the ratio of normings, for every norming under (DA) |
| 1.3 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.4, Examples of Layer 6 | yes | yes | `ρ = α ≥ 0`; the Examples cite Resnick (7.65), p. 246 |
| 2.1 | RandomWalkFluctuationTheory §2.1 (Check only) | yes | yes | last zero has law `u₂ₖ u₂ₙ₋₂ₖ`; its own Check gives 3/8, 1/4, 3/8 |
| 2.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes | yes | uniform convergence for measurable functions |
| 3.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 | yes | yes | |
| 3.1 | StableLocalLimitTheorems §4.1 | yes | yes | every `n`, every real `x`, `h > 0`; the route takes `max(h, 1)` |
| 3.2 | InfinitelyDivisibleLawsAndTriangularArrays §6.1; StableLocalLimitTheorems §1.4 | yes | yes | Potter in the two-sided `max` form, measurable function |
| 4.1 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 | yes | yes | Karamata at index `α − 1 > −1` |
| 4.1 | StableLocalLimitTheorems §§1.1, 1.4, 2.1, 4.1 | yes | yes | §2.1: integer summands with `HasMaximalSpan c d`, any centering |
| 4.2 | InfinitelyDivisibleLawsAndTriangularArrays §§6.1, 6.2 | yes | yes | |
| 4.2 | StableLocalLimitTheorems §§1.1, 1.4, 2.1, 3.1, 4.1 | yes | yes | §3.1's nonlattice means carried by no coset, as case (a) assumes |
| 4.3 | InfinitelyDivisibleLawsAndTriangularArrays §6.1 | yes | yes | |

- Source locators checked against the text: 17 (Caravenna–Doney 11, Chi 4, Basrak 2), each at the stated theorem, equation and printed page.
- Library declarations opened at the pins: 27 in Tau Ceti (renewal measure and process, excess, lattice spans, Laplace transform and its uniqueness, stable laws, `charFunDensity`, unique ergodicity, Helly–Bray) and 5 in Mathlib; all exist under the cited names and files, with the hypotheses the contracts state.
- Cross-roadmap citations resolved on main: the 14 rows above, and the scope sentences on MarkovChainsAndRenewal and StablePopulationTheory.
- Automatic checks: all passed. Dependency check: `depcheck: 33 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changes outside the folder.
- Elaboration of `Suggested.lean`: succeeds; `sorry` is the only warning (10 theorems); 2.1 is proved. The elaborated type of each of the 13 declarations was compared with its README statement: same hypotheses and generality, no binder lost.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `simp` with the two definitions) on a copy: none of the 10 sorried theorems closes; no padding.
- Downstream use: strong renewal theorem (4.1, 4.2), 5 clauses: gap law → Mathlib measure on `ℝ≥0`; tail of index `−α` → `tailFn` and §6.1's definition; greatest span or its absence → Tau Ceti `IsLatticeSpan`, `IsLattice`; renewal measure → Tau Ceti `renewalMeasure`; constant → Mathlib `Real.sin`.
- Downstream use: Dynkin–Lamperti (2.2), 5 clauses: independent identically distributed gaps → Mathlib `iIndepFun`, `IdentDistrib`; tail → as above; last renewal → Tau Ceti `arrival` at `renewalCountNat`; excess → Tau Ceti `renewalExcess`; limit → Mathlib interval integral. Integrated theorem (1.3), 3 clauses: gap law, tail, renewal measure, same providers.

Overlap check: read StableLocalLimitTheorems, MarkovChainsAndRenewal, InfinitelyDivisibleLawsAndTriangularArrays, LocalLimitTheorems, StableLevyTrees, RandomWalksConditionedToStayPositive; regular variation, Karamata and the Tauberian theorem: InfinitelyDivisibleLawsAndTriangularArrays; Potter's bounds, the stable local limit theorems and the uniform bound: StableLocalLimitTheorems; the finite-mean renewal theorems: MarkovChainsAndRenewal; nothing owned twice. StableLocalLimitTheorems lists the strong renewal theorem and the Caravenna–Doney local large deviations as not treated. No roadmap on main or among the open pull requests whose files were given states the Dynkin–Lamperti theorem, the integrated or the strong renewal theorem; the pinned Tau Ceti has only the limit 0 for windows under infinite mean (`TauCeti/Probability/Renewal/InfiniteMean.lean`).

Source independence: 8 passages compared with 3 sources (the statement and route of 3.1, the route and bullet of 3.2, 4.1 (c)–(e), 4.2 (b), the statement of 2.2, the lattice conventions), none shared; largest share Caravenna–Doney, 11 of 18 locators; contents compared with Caravenna–Doney: independent (its sections run local large deviations, the proof of that bound, then the renewal and random-walk conditions for `α ≤ 1/2`; the layers here run transforms, last renewal, local bounds, strong renewal). Resnick's text and contents were not read.

Research link: The headline targets are the `α > 1/2` strong renewal theorem of Garsia–Lamperti (1962) and Erickson (1970) and the local large deviation bound of Caravenna–Doney (2019), whose p. 3 names uses in pinning models, dynamical systems and large deviations; Chi (2015) treats the lattice nonarithmetic case. Rests on sources read.

## Not verifiable

- Garsia–Lamperti (1962), Erickson (1970) and Bingham–Goldie–Teugels (1989): cited through Caravenna–Doney and Basrak, not read.
- Resnick, (7.64)–(7.65), p. 246: the book is behind a paywall; only its citation in InfinitelyDivisibleLawsAndTriangularArrays was read.
- The licence of the prior formalization: the file at the stated commit was fetched and its declarations agree with the README's paragraph; the repository's licence file was not read.

## Source issues

- none

## For the human reviewers

- Licence: the README (Prior formalization) names google-deepmind/formal-papers, `PaperLib/Probability/Renewal/HeavyTail/Basic.lean`, as Apache-2.0; the fetched file has no licence header, and no name or statement of `Suggested.lean` coincides with its declarations.
- Not tested: Garsia–Lamperti, Erickson, Bingham–Goldie–Teugels and Resnick are cited through other texts and were not read; statements were checked against Caravenna–Doney, Chi and Basrak only.
