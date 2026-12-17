# Review of RandomGraphConnectivity (pull request #6680 at 9b107e7)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement of the four layers was recomputed (degenerate orders, the worked Checks, the asymptotic estimates of §2.3 and §3.1) and agrees with its Lean signature; the supplier sections exist and state what is used; `Suggested.lean` elaborates with `sorry` as its only warning and no target closes in one tactic. There are two small corrections and three format notes, none blocking. For the humans: Bollobás's book could not be read, so its three locators are unchecked.

## C01 — In §1.2 the uniform law of `law_atStep` is stated without the bound `m ≤ N` that makes it true

A reader of §1.2 alone (line 115) is told that `H_m` gives each graph with `m` edges mass `1/C(N, m)` "and zero to all others", for an unrestricted `m`. For `m > N` this fails: on two vertices `N = 1`, and `H_2 = ⊤` with probability one although `⊤` has one edge, not two. The Lean statement carries `hm : m ≤ (Fintype.card V).choose 2`, and the opening summary says `0 ≤ m ≤ C(n, 2)`; the sentence of §1.2 should say "for `m ≤ N`" as well, so that prose and signature agree.

## C02 — The Mathlib declaration cited as [M] is not in the pinned Mathlib

The reference [M] (lines 502–503) and the scope bullet on it name `SimpleGraph.map_ncard_edgeSet_binomialRandom`. It exists at the Mathlib revision the README links (`efac131e2`, `Mathlib/Probability/Combinatorics/BinomialRandomGraph/Defs.lean`), but the pinned Mathlib's file of that name has no such declaration, so an implementer who searches the pin finds nothing. Add a clause that this revision is later than the pin (which is why §4.1 argues by first and second moments of the edge indicators and lists no such supplier).

## N01 — The README writes its mathematics in TeX (`$…$`, `$$…$$`, `\binom`, `\Pr`, `\frac`) throughout

House style is Unicode, with formulas in code spans or indented code blocks; the displays of §§1.1, 2.1–2.3, 3.1–3.3 and 4.1–4.2 and the inline formulas would be rewritten that way, saying the same mathematics.

## N02 — The layer headings read `## Layer 1. Independent edge clocks`

The project's tools key the layers on `## Layer N: title`; the four headings would take a colon after the number.

## N03 — "Prototype" is used for `Suggested.lean` without saying so

"The prototype uses the same body" (supplier contract for RandomGraphs, line 458) and the module docstring ("without importing its logic and graphon prototypes") leave a reader to guess which file is meant; name `Suggested.lean`. The module docstring would also, in the usual form, say that it states the roadmap's headline theorems against the pinned libraries and that all of them are statable.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `law_atTime`, `two_times`, `history_transition` | n=2, s=1/3, t=1/2; s=t; U_e=0 | joint 1/2−1/3=1/6; q=(1/6)/(2/3)=1/4; (2/3)(1/4)=1/6; q=0 gives indicator; closed threshold keeps edge at 0 | true | none |
| 1.2 `rank_coupling`, `full_range`, `prefix_mass`, `law_atStep` | n=3 (N=3), m=2; m=0; all marks equal; n=2, m=2 | prefix (3−2)!/3!=1/6; graph 1/C(3,2)=1/3; (N−0)!/N!=1; tie: H_1 has 3 edges; m>N: H_2=⊤, mass 1 vs stated 0 | true with m ≤ N (Lean has it) | C01 |
| 1.3 `arrival_spec` | n=2, clock 1/2; P false until ⊤; empty V | infimum 1/2 attained (closed); G_1=⊤ so set nonempty; sInf ∅ = 1; Fin 0: ⊥=⊤ | true | none |
| 2.1 `component_mass`, `fail_singleBlock_le` | k=1; A=V; n=4; n≤3; p=1 | (1−p)^(n−1); exponent 0; failure 3p²(1−p)⁴ ≤ sum 6p(1−p)⁴ (probe: `cutSum 4 p` simp-evaluates to it); empty sum 0, no failure possible | true | none |
| 2.2 `pairBirth_mass`, `fail_later_le` | n=2, 3; n=4, s=0; order 12,34,13; n=1 | ∫ₛ¹(1−u)^(2n−4)du=(1−s)^(2n−3)/(2n−3): 1−s, (1−s)³/3; fail prob 1/5 ≤ 0+6/5; holds/fails/holds; 0 ≤ 0 | true | none |
| 2.3 `cutSum_tendsto_zero`, `singleBlock_late` | k=2 term; summand bound; both ranges; pair term | (a/2)·n^(1−2a)·log n; e^(2k−1)nL^(k−1)/(k2^(k−1)) ≤ n(e²L)^k; nr²/(1−r), n²(1/2)^(δn); (n/4)e^(3s)n^(−2a) | → 0 iff a > 1/2 as stated | none |
| 3.1 `isolates_window`, `has_isolates` | c=0; c=log 2; a≤0; 0<a<1 | e^(−1), e^(−1); e^(−1/2) (sign reversed: e^(−2)); p=0, X=n>0; λ~n^(1−a), bound 2(1+a log n)n^(−a)→0 | true | none |
| 3.2 `simultaneous_arrival`, `simultaneous_steps` | n=3; n=4; m=0; m>N | both first hold at step 2; disagree iff 2nd edge disjoint: 1/5, gone at step 3; ⊥: both false; ⊤: both true (n≥2) | true | none |
| 3.3 `connected_window`, `arrival_cdf`, `connected_zero_one` | sublevel at (log n+x)/n; outer regimes | {T≤t}={G_t connected} by 1.3; monotone comparison with `logTime 1 x n`, F(x)→0, 1 | true | none |
| 4.1 `sandwich`, `edgeCount_window` | n=3, m=1, one edge; p=1; q=0; m>N | middle 1/3; lower 1−1=0; upper 0+1=1; without error terms 1≤1/3, 1/3≤0 fail; mean b−(log n+b)/n, variance ~2 log n/n | true | none |
| 4.2 `connected_window_steps` | m_n ~ n log n/2 vs N; ε-sandwich | m_n ≤ n(n−1)/2 eventually; F(c−ε) ≤ liminf ≤ limsup ≤ F(c+ε) | true | none |
| Conventions | Fin 0; Fin 1; log 0, x/0 | ⊥ on Fin 0 not connected (probe), X=0; Fin 1: X=1 (probe), connected; junk values 0 | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 2.1, 3.1 | RandomGraphs §11.3 | yes, on main | yes: `isolatedCount`, same body as the local copy | NormalAndPoissonApproximationForDependentSums copies it the same way |
| 3.1 | NormalAndPoissonApproximationForDependentSums §5.2 | yes, on main | yes: `tvDist_isolatedCount_le`, all n and p, the bound quoted in the contract | singleton masses follow from the distance |
| Scope | BernoulliPercolation §2.1 | yes, on main | yes: strict-threshold uniform coupling, any index set | realised at the pin as `ProbabilityTheory.map_infinitePi_volume_eq_setBernoulli` |
| Scope | RandomGraphs §0.2, §8.2; BranchingProcessesAndRandomGraphs §§2.1–4.2 | yes, on main | boundary only | BranchingProcessesAndRandomGraphs lists connectivity as not treated |

- Source locators: 6 of [C] read at their printed pages (Definition 4.7 and coupling p. 78; Proposition 5.1 pp. 82–83; Theorem 5.2 p. 83; Lemma 5.3 p. 84; (5.1) p. 85; Theorem 8.6 p. 123), all support the use made; [T] both declarations and [M] read at the cited revisions; [B] 3 locators not read.
- Library declarations opened at the pins: 4 of Tau Ceti (`Probability/Distributions/SetBernoulli.lean`, `Probability/Combinatorics/BinomialRandomGraph/Basic.lean`) and 14 of Mathlib named in the `*Needs:*` lines, all present; 1 absent at the pin (C02). No clock process, uniform `G(n, m)` law, isolated count or connectivity threshold exists in either pinned library.
- Cross-roadmap citations resolved: 7 sections of 4 roadmaps, all on main and on the merge base.
- Dependency check: `depcheck: 37 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates, 24 theorems, `sorry` the only warning; no `set_option`, no sorried data. One-tactic probe (`rfl`, `simp`, `infer_instance`) on a copy: 0 of 24 close. Elaborated types compared with the README statements: no binder lost, generality equal except the prose of C01.
- Downstream use: hitting-time identity, 4 clauses: clock law → 1.1 `clocks`; closed process → `atTime`; first arrival → 1.3 `arrival`; isolated count → RandomGraphs §11.3. Provided.
- Downstream use: binomial connectivity window, 3 clauses: `G(n, p)` → Mathlib `SimpleGraph.binomialRandom`; window hypothesis → real sequence; connectivity → `SimpleGraph.Connected`. Provided.
- Downstream use: uniform-graph window, 3 clauses: uniform law on m-edge graphs → 1.2 `atStep` with `law_atStep`; `2m/n − log n → c` → real sequence; limit → 3.3 and 4.1. Provided.

Overlap check: read CriticalRandomGraphs, LocalWeakConvergenceOfGraphs, RandomRecursiveTreesAndPreferentialAttachment, NormalAndPoissonApproximationForDependentSums, BranchingProcessesAndRandomGraphs; nothing shared (the isolated count is owned by RandomGraphs §11.3 and its Poisson bound by NormalAndPoissonApproximationForDependentSums §5.2, both cited; the uniform coupling by BernoulliPercolation §2.1, cited).

Source independence: 7 passages compared with 1 source ([C]), none shared; largest share [C], 8 of 11 locators; contents compared with [C] (Chapters 4–5 and 8): independent — the layers on ranks, arrival times and fixed edge counts have no counterpart there, and the cut and isolate arguments use other methods. [B] could not be read.

Research link: The targets are the Erdős–Rényi (1959) connectivity threshold with its double-exponential window and the hitting-time theorem, as stated in Bollobás (2001), Theorems 7.3–7.4, and Curien (2024), Theorems 5.2 and 8.6; rests on the README's references and on [C] as read.

## Not verifiable

- [B] Bollobás, Random Graphs, 2nd edition, Theorems 7.3 (7.4), (7.5) and 7.4, pp. 164 and 166: the publisher's page is paywalled and no legal copy was found; the three locators are unchecked. The statements they are cited for were verified independently ([C] Theorems 5.2 and 8.6 for §§3.2–3.3; §4.2 by the derivation of §4.1).

## Source issues

- **Misprint** in C at the sentence after Theorem 5.2, printed p. 83: the source says another proof of the first part appears as Proposition 8.6; it should be Theorem 8.6 (p. 123); affects nothing.

## For the human reviewers

- **Not tested.** [B] (Bollobás 2001) could not be read: its three locators (README §§3.2, 3.3, 4.2 and References) and any wording overlap with it are unchecked.
- **Licence.** The README cites a public Lean formalisation [T] (Apache-2.0 at revision `86325fa`) for the outer thresholds; `connected_zero_one` differs from it in name, carriers and hypotheses, so no adaptation was observed.
- **Scope.** The source with most locators, [C], is an arXiv lecture-notes preprint (2412.19752v1); the results themselves are in the refereed book [B].
