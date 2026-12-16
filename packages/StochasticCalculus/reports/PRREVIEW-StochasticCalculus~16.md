# Review of StochasticCalculus (pull request #6410 at be55eb2)

**Verdict:** accepted

**Summary.** An incremental re-review of the 10 lines changed since `c0b3098`: accepted, with no finding, no small correction and no format note. The one changed passage, the bullet on predictable intervals in §0.5, now cites GeneralTheoryOfProcesses §1.2 for `(η,τ]` and §1.3 for the other three intervals, which is what those sections state at this head; the description now lists §5.3 among the amended sections. The questions of ownership and licence left to the human reviewers stand.

## Supplier citations of the changed sections

"GTP" is GeneralTheoryOfProcesses, read at this head; "t" abbreviates "target".

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.5 | GTP §1.2 | yes | yes | predictability of `]]σ, τ]]` for stopping times, by Tau Ceti's `IsStoppingTime.measurableSet_predictable_Ioc` |
| 0.5 | GTP §1.3 (t2, t5–6) | yes | yes | t6: `[[σ, τ[[`, `[[σ, τ]]`, `]]σ, τ[[` with the hypotheses of the bullet; t5: the time `⊥` on `A ∈ 𝓕_⊥`, `⊤` elsewhere |
| 0.5 | GTP §1.5 (t3, Check) | yes | yes | route of t3: `[[τ, ∞[[ = ({⊥} × {τ = ⊥}) ∪ ⋂ₙ ]]σ n, ∞[[` |
| 0.5 | GTP §1.8 (t6) | yes | yes | unchanged since the previous review; heading and target number unchanged |
| 0.5 | GTP §1.9 (t5) | yes | yes | unchanged since the previous review; heading and target number unchanged |

## Previous findings

The previous report had no finding; its two other remarks are accounted for here.

- C01 — repaired: the description now reads "the general targets of §§0.0, 0.2, 0.4, 0.5, 2.2–2.5, 3.1–3.5, 4.1–4.4 and 5.1–5.3 now state the time-[0, ∞) case of sections of the new roadmaps".
- N01 — repaired: "*Predictable intervals* (GeneralTheoryOfProcesses §1.2 and §1.3, targets 5–6): `(η,τ]` for stopping η,τ; `[η,τ]` for predictable η and stopping τ; …".

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §0.5 predictable intervals: `(η,τ]` for stopping times (citation changed to §1.2) | η≡0, τ≡1 | `(0,1]×Ω = (0,∞)×Ω \ (1,∞)×Ω`, a difference of two generators of the predictable σ-algebra | true; GTP §1.2 names the Tau Ceti theorem |
| §0.5 `[η,τ]` for predictable η, stopping τ | η≡1, τ≡2; two-outcome τ of §0.5 as left end | `[1,2]×Ω = ⋂ₙ(1−1/n,∞)×Ω \ (2,∞)×Ω`; for the two-outcome τ the time-1 section of `[τ,∞)` is A ∉ `F_(1−)` | true; predictability of the left end is needed; GTP §1.3 t6 |
| §0.5 time 0 on `A∈F₀`, ∞ off A, is predictable | A=Ω; A=∅ | `[τ,∞) = {0}×A ∪ (0,∞)×A`, two generators; A=∅ gives ∅ | true; GTP §1.3 t5 |
| §0.5 `[τ,∞) = ⋂ₙ(τ_n,∞) ∪ {0}×{τ=0}` | τ≡1, τ_n=1−1/n; τ≡0, τ_n=0 | τ≡1: `⋂(1−1/n,∞)=[1,∞)`; τ≡0: `⋂(0,∞)=(0,∞)`, with `{0}×Ω` gives `[0,∞)` | true; the second term is needed; GTP §1.5 t3 |

The rows of the previous reviews for untouched statements stand as in the previous review, of `c0b3098`.

- Source locators checked against the text: 0; the changed passage cites no printed source and no target of the seeded sample carrying one falls in it.
- Library declarations opened at the pin: 2 (`IsStoppingTime.measurableSet_predictable_Ioc` and `IsStoppingTime.measurableSet_predictable_lt` in `TauCeti/Probability/Process/StochasticInterval.lean`).
- Cross-roadmap citations resolved: the 5 rows above, opened at this head. The two sibling READMEs changed since `c0b3098` without adding, removing or renumbering a heading or a numbered target, so the other citations of this README (about 60 with target numbers) keep their referents.
- Record against the merge base: no layer or section id removed, renumbered or retitled; `Suggested.lean` unchanged since `c0b3098`.
- Dependency check: `depcheck: 37 roadmaps, 142 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. No file changes outside the four roadmap folders of the pull request.
- Elaboration: `lake env lean` on `TauCetiRoadmap/StochasticCalculus/Suggested.lean` gives 40 `sorry` warnings and nothing else. Automatic checks: all passed.
- Pull request text: title and description read against this head; nothing contradicted, nothing left unstated.

Overlap check: read FinancialMathematics, PositiveSelfSimilarMarkovProcesses, BanachValuedMartingales (as in the previous review; the change touches no owned object); nothing shared beyond what this pull request hands to GeneralTheoryOfProcesses and SemimartingaleIntegration. The two other open pull requests touching this folder merge cleanly with this one.

Source independence: changed passages only; 1 passage (the bullet on predictable intervals of §0.5) cites no printed source and was compared with the sibling sections it restates (GeneralTheoryOfProcesses §1.2, §1.3, §1.5), none shared; largest share `karatzas-shreve`, 27 of 88 named locators, not readable; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 3–5 are the Brownian and continuous-martingale case of the semimartingale integral of Métivier (1982) and He–Wang–Yan (1992), as the sibling roadmaps' READMEs cite them; Layers 6–10 reach Girsanov, Cameron–Martin, Dambis–Dubins–Schwarz and Feynman–Kac as in Karatzas–Shreve (1998) and Revuz–Yor (1999). Rests on the README's references.

## Not verifiable

- Karatzas–Shreve, Revuz–Yor and Protter locators of the sections changed against `main`: recorded as uncertified; text not read (unchanged since the previous review).
- The statements of the open LevyProcesses, LevyItoDecomposition and DysonBrownianMotion heads were not compared for ownership.

Automatic checks set aside as false positives: a run of the checks on this folder alone reports the three sibling folders of the pull request as changes outside the folder; they are the pull request's own roadmaps, each with its own review.

## Source issues

- none

## For the human reviewers

- Scope: the change moves ownership of items of a roadmap on main (§§0.2, 0.5, 2.2, 2.5, 3.1) to two new roadmaps; the measurable and optional section theorems and the Souslin and capacity lemmas of §0.2 now appear by name and citation only.
- Scope: §§0.2 and 0.5 use `IsPredictableTime` and `IsAnnouncingSequence` in the new roadmaps' sense; the pinned `TauCeti/Probability/Process/Predictable/StoppingTime.lean` declares both names with the older definitions, and `TauCeti.ElementaryIntegrand` is planned for deletion.
- Licence: the README's provenance section points to brownian-motion at commit `3d15729500be9c7306cd6afa050b24e05d0d98f5` (Apache 2.0, some files co-authored) as the implementation behind the general sections.
- Not tested: `karatzas-shreve`, the source with the largest share of locators (27 of 88), is uncertified; wording and arrangement were not compared with it.
