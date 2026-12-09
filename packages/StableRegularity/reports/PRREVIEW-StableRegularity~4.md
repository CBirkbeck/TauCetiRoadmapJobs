# Review of StableRegularity (pull request #4820 at f2c9c06)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 93 lines changed since `e57f114`; the previous review had no finding, and its three small corrections and its format note are all repaired. The splitting lemma without `η + γ < 1/2` was recomputed and holds for every real `η` and every `γ > 0`; the new citations of Claim 5.6, Claim 5.17(1)–(2) and the Notes' Corollary 1.16 agree with the texts, and the three statements about the public repository `regularity-lemmata` agree with its files at the cited commit. One small correction, not blocking. Three points are left for the human reviewers, one of them new (the cited repository).

## C01 — The convention now frees `η` and `γ` for §4.2 only, but §4.2 at that generality applies §4.1 at the same generality

In Conventions (README line 39) the tolerances `ε, δ, η, γ, u` lie in `(0, 1/2)`, and the new sentence says "For the goodness splitting lemma in §4.2, `η` may be any real and `γ` any positive real". The route of §4.2 applies the sampling estimate of §4.1 to each exceptional set with the same `η` and `γ`, so a reader who takes the convention literally has §4.1 only for `η, γ ∈ (0, 1/2)` and cannot run the route for, say, `γ = 1`. Nothing is false: the Lean statement `card_powersetCard_filter_le` already has `η` real and only `0 < γ`, and the estimate holds at that generality (for `η ≤ 0` its hypothesis `#E < η n` is empty).

Writing "in §§4.1–4.2" in that sentence would make the README's generality the Lean file's.

## Previous findings

The previous report had no finding (no R item). Its small corrections and format note, at this head:

- C01 — repaired: the module docstring names the auxiliary steps and the two sanity checks, and each such declaration's docstring opens "Auxiliary" or "sanity check of the definitions"; the statements stay.
- C02 — repaired: §2.1 cites "Claim 5.6 with its two tolerances equal"; §6.1 cites "Claim 5.17(1)–(2), applied with both uniformity tolerances equal to `u` and the large-subset threshold `ξ = ε`"; the References table and the docstrings agree.
- C03 — repaired: `hηγ` is gone from `exists_isEquipartition_isGood`; §4.2 reads "Fix `k`, `r ≥ 1`, `η` and `γ > 0`" and gives the one-vote-per-trace argument. Its side effect on Conventions is C01 above.
- N01 — repaired: the six declarations have docstrings; every declaration of the file now has one.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §4.2 splitting lemma, `η` real, `γ > 0` (`exists_isEquipartition_isGood`) | `η ≤ 0`; `η ≥ 1/2`; `η = 5, γ = 1`; `W` empty; `r = 1` | `η ≤ 0`: goodness needs `0 ≤ #dis < η#P ≤ 0`, false unless `W` empty, then `N ≥ 1` makes it vacuous. `η ≥ 1/2`: one chosen vote per trace, `≤ Σ C(n,i)` sets; bad choices `≤ r·#traces·(n+1)·exp(−2γ²n/r²)·C(n,s) < C(n,s)` for large `n`. `η + γ ≥ 1`: `#dis ≤ #B < (η+γ)#B` once `N ≥ r` | true without `η + γ < 1/2` | none |
| §4.1 sampling estimate as §4.2 now uses it (`card_powersetCard_filter_le`) | `η ≤ 0`; `γ ≥ 1/2`; `r = 1` | `η ≤ 0`: hypothesis `#E < ηn` false. `γ` large: Lean has only `0 < γ`; bound `(n+1)e^(−2γ²n/r²)C(n,s)` only shrinks. `r = 1`: `S = P`, `#E < ηn < (η+γ)n`, count `0` | true; README convention narrower than Lean | C01 |
| §4.2 Check: the Notes' Corollary 1.16 (p. 421) and "no half-graph of size `8`" | twin blow-up by `m`; half-graph `aᵢ ~ bⱼ ⟺ i < j`, `k = 8` | Types: `a₁,a₂,a₃`, isolated, `b₁,b₂,b₃` = 7. A half-graph of length 8 needs `a₁..a₈` with traces `{j > i}`, 8 distinct neighbourhoods `> 7`. Minority `3m ≥ (2/5)·7m = 2.8m` | true; Corollary 1.16 asks `ζ > ε > 0`, `k`-edge stable, `r ∣ #A`, as the README says | none |
| §2.1 `IsUniformPair`, cited as Claim 5.6 with equal tolerances (p. 1576) | `ε = ζ` in the source's `(ε, ζ)`-uniform | Source: all but `< ε#A` of `A` have `t(a,B) = t(A,B)`, where `t(a,B)` is at tolerance `ζ`; at `ζ = ε` this is the filter of the Lean definition | agrees | none |
| §6.1 `IsUniformPair.isUniform`, cited as Claim 5.17(1)–(2) with tolerances `u`, `ξ = ε` (p. 1581) | `ε = ζ = u ≤ ε²/2`, `ξ = ε`; vote `0` | (1): `#Z/(#A#B) < 2u ≤ ε²`. (2): `#Z′/(#A′#B′) < 2u/ε ≤ ε`; the source's side condition `(ε+ζ)/ξ < 1/2` reads `2u/ε ≤ ε < 1/2`. Both densities in `[0, ε)`, difference `< ε` | supports both conclusions | none |

The rows for the statements the change does not touch stand as in the previous review, of `e57f114`.

- Source locators checked against the text: 4 (Claim 5.6 and Claim 5.17 of MalliarisShelah2014, lines 1086–1090 and 1294–1300; Corollary 1.16 with Definitions 1.3–1.4 and the definition of `k`-edge stability in MalliarisShelahNotes2021, lines 309–315, 124–125, 148–149, 83–85; the printed page of Corollary 1.16 is 421, read from the running heads).
- External declarations opened at commit `8e24d2db` of `regularity-lemmata`: `RegularityLemmata.card_setFamily_le_sum_choose_of_subset` in `RegularityLemmata/Finite/VCTrace.lean` (binders `{α : Type*} [DecidableEq α]`, no `Fintype`; bound `Σ_{k ≤ vcDim} C(#s, k)`, as the README says); `RegularityLemmata.exists_equiv_forall_blocks_window` in `RegularityLemmata/Partition/SimultaneousSampling.lean` (one equivalence controlling every set of a finite family on all `m` blocks when `m ·` the violation count is below `C(n, s)`); `RegularityLemmata/Partition/HypergeometricTail.lean` (binomial-moment counting bounds in `ℕ`, no exponential bound, as the README says).
- Cross-roadmap citations: none to resolve; the change adds no supplier and no roadmap citation. Nothing changed outside the folder.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed at this head. Elaboration: `Suggested.lean` elaborates with ten `declaration uses sorry` warnings and nothing else; no `set_option`, no sorried data. The one changed signature, `exists_isEquipartition_isGood`, lost only `hηγ`; a statement made stronger by dropping a hypothesis is not closed by one tactic, and the previous probe of the ten targets stands.
- Pull request text against this head: seven layers, ten admitted targets, the two substantive proofs and the two sanity checks, "the splitting lemma, which needs only `γ > 0`", the paragraph on the related repository and the pins (Lean v4.36.0-rc2, Mathlib 1b1ccf4b0, Tau Ceti 2fd255d99) all agree; nothing to correct.

Overlap check: read Regularity, OnlineLearningAndLittlestoneDimension, StatisticalLearningTheory; nothing shared (the change adds no object; shattering and the VC dimension remain Mathlib's in all of them).

Source independence: changed passages only; 5 passages compared with 2 sources and one public repository, none shared; largest share MalliarisShelah2014, 11 of 14 locators; contents not compared again (the change adds, removes and reorders no layer).

Research link: The headline targets are Theorem 5.18 and Conclusion 5.19 of Malliaris–Shelah (2014); their Notes (2021) name the later work that builds on it, by Terry–Wolf in the arithmetic setting and by Ackerman et al. for hypergraphs. Rests on the README's sources, as read.

## Not verifiable

- Hodges, *Model Theory*, Lemma 6.7.9: no legal copy was read (as in the previous review; the change does not touch it).

## Source issues

- **Error** in MalliarisShelah2014 at Claim 5.13(3), p. 1578: the source says a large `ε`-excellent set splits into `r` equal pieces that are `ε′`-excellent, for every `ε′ > ε` and `r ≥ 1`; it should be that the pieces are `ε′`-good, or excellent with the test tolerance kept at `ε`: already for `r = 1` a `1/3`-excellent set need not be `2/5`-excellent; affects the proof.
- **Error** in MalliarisShelahNotes2021 at Corollary 1.16, p. 421: the source says the same splitting of an `ε`-excellent set into `ζ`-excellent pieces for every `ζ > ε`; it should be as in the previous item (the same seven-type example, which is `8`-edge stable, refutes it); affects the proof.

## For the human reviewers

- Scope: §2.2, §§4.1–4.2, the parameter calculation of §5.2 and the bounds `2(8/ε)^t`, `2(4/ε)^(2t)` of §§5.3, 6.2 are the roadmap's own and stated in no refereed source; the reviews recomputed them by hand and found them correct.
- Scope: the README (§4.2 Checks, References) says that the published Claim 5.13(3) and the Notes' Corollary 1.16 are false. The counterexample was recomputed over every test set and holds for both.
- Licence: the README now cites `github.com/cameronfreer/regularity-lemmata` at `8e24d2db` (Apache-2.0 per its file headers; its author opened this pull request) as related work. The roughly 120 lines of proofs in `Suggested.lean` were not compared with it line by line.
