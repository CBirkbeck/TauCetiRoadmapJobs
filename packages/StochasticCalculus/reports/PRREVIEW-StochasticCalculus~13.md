# Review of StochasticCalculus (pull request #6410 at c0b3098)

**Verdict:** accepted

**Summary.** An incremental re-review of the 125 lines changed since `579fa0f`. Both findings of the previous review are repaired: §2.5 now states the exhaustion of jumps as GeneralTheoryOfProcesses §1.11 does (accessible or totally inaccessible times, with a cover by predictable graphs), and §2.2 states the class DL result for a strongly adapted local martingale; the repairs introduce no new problem, and the other changed passages (the graph at time 0 in §2.5, the bounded right-endpoint Check of §3.2) were recomputed and hold. One small correction and one format note remain, neither blocking; the questions of ownership and licence left to the human reviewers stand.

## C01 — The description's list of amended sections omits §5.3

The description says that "the general targets of §§0.0, 0.2, 0.4, 0.5, 2.2–2.5, 3.1–3.5, 4.1–4.4, 5.1 and 5.2 now state the time-[0, ∞) case of sections of the new roadmaps". At this head §5.3 also defines the Stratonovich integral through the semimartingales of SemimartingaleIntegration §3.1 and the covariation of its §8.2, and gains a `*Needs:*` line citing them (the README on `main` has neither). "…, 5.1–5.3" would be right. §2.1 also names the two new roadmaps, but only to say where martingale transforms and convex functions of martingales live.

## N01 — One bullet of §0.5 still attributes `(η,τ]` to §1.3

The `*Needs:*` line of §0.5 now lists GeneralTheoryOfProcesses §1.2, but the bullet "Predictable intervals (GeneralTheoryOfProcesses §1.3, targets 5–6)" (line 548) still opens its list with `(η,τ]` for stopping times, which is in §1.2 (Tau Ceti's predictable intervals); targets 5–6 of §1.3 give the other three. "(GeneralTheoryOfProcesses §1.2 and §1.3, targets 5–6)" would match.

## Supplier citations of the changed sections

"GTP" is GeneralTheoryOfProcesses and "SI" SemimartingaleIntegration, both read at this head; "t" abbreviates "target".

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | GTP §1.2 | yes | yes | predictability of `]]σ, τ]]` for stopping times (added to the `*Needs:*` line) |
| 0.5 | GTP §1.3 (t2, t5–6) | yes | yes | definition of predictable time; t6 graph criterion; see N01 |
| 0.5 | GTP §1.5 (t3, Check) | yes | yes | Check on `ℝ≥0` present |
| 0.5 | GTP §1.8 (t6) | yes | yes | section theorems |
| 0.5 | GTP §1.9 (t5) | yes | yes | `IsForetellable` is defined for a stopping time, as the changed sentence now says |
| 2.1 | SI §1.1 | yes | yes | named as owner of transforms, stated as not used |
| 2.1 | GTP §2.1 (t10) | yes | yes | convex functions of martingales |
| 2.2 | GTP §2.6 | yes | yes | `Locally` of càdlàg martingales; adaptedness now a hypothesis here |
| 2.5 | GTP §§1.10–1.11 | yes | yes | §1.11 t6: accessible or totally inaccessible; cover by predictable and totally inaccessible graphs |
| 2.5 | GTP §4.5 | yes | yes | t7 (integrable jump of a local martingale), t8 |
| 2.5 | GTP §4.6, §4.8 | yes | yes | t6 existence; t3–4 jumps |
| 2.5 | GTP §1.3 (t6), §1.4 | yes | yes | graph criterion; generation by `[[σ, τ[[` |
| 3.2 | GTP §1.12 | yes | yes | `SimpleProcess.ofGridSeq` |
| 3.2 | SI §1.1 (t8) | yes | yes | names `isItoIntegral_iff_exists_elementaryIntegrand_approx`; now in the `*Needs:*` line |
| 3.2 | SI §1.2 (t1) | yes | yes | unchanged |

## Previous findings

- R01 — repaired: "the jump set of a càdlàg adapted process is the disjoint union of the graphs of countably many stopping times, each accessible or totally inaccessible, and is covered by the graphs of countably many predictable times and totally inaccessible times".
- R02 — repaired: "A strongly adapted local martingale (GeneralTheoryOfProcesses §2.6) of class DL is a martingale"; the Check of §2.2 says the same.
- C01 — repaired: `Suggested.lean` no longer declares `Indistinguishable`; its six uses resolve to Mathlib's `ProbabilityTheory.Indistinguishable P X Y`, as §0.2 says.
- C02 — repaired: the overview and the module docstring both name the semimartingale Itô formula on open domains, the identification of §3.4 and vector SDEs as not statable.
- C03 — repaired: the description now lists the dropped `IsLocalMartingale`, `Indistinguishable` and `ElementaryIntegrand`, and the restated `IsItoIntegral`.
- N01 — repaired: `TauCeti.Probability.isItoIntegral_iff_exists_elementaryIntegrand_approx` carries its namespace.
- N02 — partly repaired: both `*Needs:*` lines are completed; the bullet of §0.5 still cites §1.3 alone for `(η,τ]` (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §2.5 exhaustion of jumps (repaired) | two-outcome time of §0.5, X=`1_[τ,∞)` | jump set = graph of τ; τ restricted to A accessible; covered by predictable graphs of constants 1 and 2 | true; equals GTP §1.11 t6 |
| §2.2 strongly adapted local martingale of class DL (repaired) | previous instance `M_t=1_{N'}`, F_t=σ(N) | `1_{N'}` not F_t-measurable: excluded; stages `1_{τ_n>0}M_(t∧τ_n)` UI by DL at times `t∧τ_n` | true; route gives L¹ limit |
| §2.5 graph of T = `{ΔA=1} ∪ ({0}×{T=0})` (changed) | T≡1; T≡0 | T≡1: A=`1_[1,∞)`, ΔA=1 at t=1 only; T≡0: `{ΔA=1}`=∅, graph=`{0}×Ω` | true; the added term is needed |
| §2.5 jump of a local martingale at a predictable time "when it is integrable" (changed) | GTP §4.5 t7 | supplier hypothesis: `ΔM_S 1_{S<∞}` integrable | matches the supplier |
| §3.2 Check, right-endpoint height `sign(B_3−B_1)` (changed) | B_3−B_1 ~ N(0,2) | `E|B_3−B_1|=√2·√(2/π)=2/√π≈1.128≠0`; height bounded by 1 | true |
| §0.5 foretellable "stopping time" (changed) | GTP §1.9 definition | `IsForetellable` requires a stopping time and an a.s. announcing sequence | matches |
| `isItoIntegral_unique`, `quadraticVariation_unique`, Lévy and the three other statements using `Indistinguishable` (Lean, definition changed) | Mathlib definition at the pin | `∀ᵐ ω ∂P, ∀ t, X t ω = Y t ω` on `ι → Ω → E`; removed local body identical at `ℝ≥0`, ℝ | same propositions |

The rows of the previous review for untouched statements stand as in that review, of `579fa0f`.

- Source locators checked against the text: 0; the changed passages add or change no locator into a printed source, and no target of the seeded sample carrying one falls in them (§§2.1 and 2.2 change only sentences citing the two sibling roadmaps).
- Library declarations opened at the pin: 2 (`ProbabilityTheory.Indistinguishable` in `Mathlib/Probability/Process/Indistinguishable.lean`; `TauCeti.Probability.isItoIntegral_iff_exists_elementaryIntegrand_approx` in `TauCeti/Probability/BrownianMotion/Integral/Ito/Basic.lean`).
- Cross-roadmap citations resolved: 15 rows above, each opened at this head; the cited sections keep their numbers and targets after the siblings' own changes since `579fa0f`.
- Record against the merge base: no layer or section id removed, renumbered or retitled; five Lean declarations removed, all local copies of library notions.
- Dependency check: `depcheck: 32 roadmaps, 121 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No file changes outside the four roadmap folders of the pull request.
- Elaboration: `lake env lean` on `TauCetiRoadmap/StochasticCalculus/Suggested.lean` gives 40 `sorry` warnings and nothing else. Automatic checks: all passed.
- Pull request text: read against this head; one omission (C01).

Overlap check: read FinancialMathematics, PositiveSelfSimilarMarkovProcesses, BanachValuedMartingales (as in the previous review; the change touches no owned object); nothing shared beyond what this pull request hands to GeneralTheoryOfProcesses and SemimartingaleIntegration. The two other open pull requests touching this folder merge cleanly with this one.

Source independence: changed passages only; 4 passages (§0.5, §2.2, §2.5, the Check of §3.2) cite no printed source and were compared with the sibling sections they restate (GeneralTheoryOfProcesses §1.9, §1.11, §4.5), none shared; largest share `karatzas-shreve`, 27 of 88 named locators, not readable; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 3–5 are the Brownian and continuous-martingale case of the semimartingale integral of Métivier (1982) and He–Wang–Yan (1992), as the sibling roadmaps' READMEs cite them; Layers 6–10 reach Girsanov, Cameron–Martin, Dambis–Dubins–Schwarz and Feynman–Kac as in Karatzas–Shreve (1998) and Revuz–Yor (1999). Rests on the README's references.

## Not verifiable

- Karatzas–Shreve, Revuz–Yor and Protter locators of the sections changed against `main`: recorded as uncertified; text not read (unchanged since the previous review).
- The statements of the open LevyProcesses, LevyItoDecomposition and DysonBrownianMotion heads were not compared for ownership.

## Source issues

- none

## For the human reviewers

- Scope: the change moves ownership of items of a roadmap on main (§§0.2, 0.5, 2.2, 2.5, 3.1) to two new roadmaps; the measurable and optional section theorems and the Souslin and capacity lemmas of §0.2 now appear by name and citation only.
- Scope: §§0.2 and 0.5 use `IsPredictableTime` and `IsAnnouncingSequence` in the new roadmaps' sense; the pinned `TauCeti/Probability/Process/Predictable/StoppingTime.lean` declares both names with the older definitions, and `TauCeti.ElementaryIntegrand` is planned for deletion.
- Licence: the README's provenance section points to brownian-motion at commit `3d15729500be9c7306cd6afa050b24e05d0d98f5` (Apache 2.0, some files co-authored) as the implementation behind the general sections.
- Not tested: `karatzas-shreve`, the source with the largest share of locators (27 of 88), is uncertified; wording and arrangement were not compared with it.
