# Review of QueueingTheory (pull request #3913 at a2d6f0c)

**Verdict:** accepted

**Summary.** Accepted: the 40 changed lines, all in the README, repair the three small corrections and two of the three format notes of the previous review, and change no stated result; the Lean file is unchanged. No finding. Two small corrections come from the repair (the sentence saying that the random statements of Layers 3–5 assume nonexplosion was deleted, not moved, so §§3.1, 3.2, 4.3 and 5.1 no longer say it; the new needs line of §4.1 calls §3.2 the FIFO construction) and there is one format note, none blocking. The human reviewers have the same three questions as before: the licence of the proofs taken from the proposer's unpublished project, the unread main source, and scope.

## C01 — The sentence that made nonexplosion a hypothesis of the random statements of Layers 3–5 is gone, and only §§5.2–5.3 still say it

The previous head had, inside §5.2, "The random conclusions in Layers 3–5 that use the regular event assume almost-sure nonexplosion, namely `QueueInput.NonExplosive`." This head folds the hypothesis into the statement of §5.2 (line 150), which is right for §5.2, but the general sentence was deleted and not moved. §3.1 (line 86, "on a single probability-one regular event, the queue coordinates form a Layer 1 trace"), §3.2, §4.3 (line 130) and §5.1 (line 138) now ask for almost-sure conclusions without saying that nonexplosion is assumed, while each of their Lean statements carries `hn : Q.NonExplosive` (18 statements in all, for example `customerPath_exists_ae`, `little_law_ae`, `population_eq_waiting_add_busy_ae`).

The hypothesis is needed: for deterministic gaps uₙ = 2^(−n−1) the arrivals aₙ = 1 − 2^(−n) stay below 1, so no path is a Layer 1 trace and the regular event is empty. A reader can infer it from the Conventions bullet on the regular event (line 20, "combines every physical inequality and nonexplosion"), but that bullet does not say the event is assumed to have probability one. One sentence added to that bullet would settle it: "The random statements of Layers 3–5 that use this event assume `QueueInput.NonExplosive`; Layer 6 proves it."

## C02 — The new needs line of §4.1 calls §3.2 the FIFO construction

Line 108 now reads "No supplier recursion or §3.2 FIFO construction is needed". The FIFO construction is §2.2; §3.2 is "Observables and measurable integration". The sentence is true of both (the trace identity uses neither), so the dependency is right and only the label misleads. "No supplier recursion, FIFO construction (§2.2) or queue observable (§3.2) is needed" would say it.

## N01 — Wording of one needs line; carried notes

In §2.3 (line 78) "Layers 0 and 2.2" names a section as a layer; "Layer 0 and §2.2" would match the other lines. Carried from the previous review: §§1.1, 3.1, 5.1, 5.3 and 6.1–6.2 still carry neither a locator nor the sentence, now added to §§1.2, 2.1, 2.3 and 3.2, that they are proved from the definitions; and `Suggested.lean` still carries full proofs and helper lemmas where statements suffice.

## Previous findings

- C01 — repaired: line 150 reads "Assuming `QueueInput.NonExplosive`, prove `little_law_queue_and_utilization_ae`: almost surely, (1/T)∫₀ᵀ N_q(t) dt → λw, …"; the general sentence was deleted, not moved (C01 above).
- C02 — repaired: line 108 reads "*Needs:* §§1.1–1.2, finite-support reduction, interval indicators and Lebesgue integration."; its new second sentence mislabels §3.2 (C02 above).
- C03 — repaired: line 180 ends "Nonexplosion is not a hypothesis here: it is proved first (`QueueInput.nonExplosive_mm1`) and then used for the other random conclusions."
- N01 — repaired: line 114 reads "cohort totals S(T) equal to `V` at index `A(T)`".
- N02 — repaired: the needs lines of §§2.1, 3.1, 3.2 and 4.2 close their sections; the display of §5.3 is a code span.
- N03 — partly repaired: line 76 reads "its probability-measure instance is Mathlib's, which holds for every image of a probability measure"; four sections say they need no source, six do not; the Lean file is unchanged (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 statement as rewritten, `little_law_queue_and_utilization_ae` | D/D/1, uₙ = 1, sₙ = 1/2: λ = 1, w = 0, s = 1/2 | N_q ≡ 0, mean 0 = λw; B = 1 on [n, n+1/2), mean 1/2 = λs; N = B, mean 1/2 = λ(w+s); Lean: `Q.NonExplosive →`, limits `rate*w`, `rate*s`, `rate*(w+s)` under one `∀ᵐ` | README and Lean agree | none |
| §§3.1, 4.3, 5.1 without the deleted sentence, `customerPath_exists_ae` | uₙ = 2^(−n−1), any services | aₙ = 1 − 2^(−n) < 1, so aₙ does not tend to +∞; no `CustomerPath` has these arrivals; Lean has `hn : Q.NonExplosive` | hypothesis needed, README now leaves it implicit | C01 |
| §4.1 needs line, `area_eq_totalSojourn_sub_residual` | worked example 2 at T = 1; the proof in the Lean file | A(1) = 1, S = 2, R = 1, area 1 = 2 − 1; proof uses `population_eq_sum` and the presence integral of §1.2, no `QueueInput` | §§1.1–1.2 suffice; "§3.2 FIFO construction" is a mislabel | C02 |
| §4.2 "S(T) equal to V at index A(T)" | worked example 2, T = 1 and T = 3 | T = 1: A = 1, V₁ = v₀ = 2 = S(1); T = 3: A = 2 (a₀ = 0, a₁ = 3), V₂ = 2 + 0 = 2 = S(3) | holds | none |
| §5.3 bound `A(T/(1+δ)) − K ≤ D(T) ≤ A(T)` (now a code span) | aₙ = (n+1)², dₙ = aₙ + 1, δ = 1, K = 0, T = 9 | vₙ = 1 ≤ aₙ; A(4.5) = 2; D(9) = #{aₙ ≤ 8} = 2; A(9) = 3: 2 ≤ 2 ≤ 3 | holds | none |
| §6.1 "Nonexplosion is not a hypothesis here" | signatures of §6.1 | `nonExplosive_mm1 : 0 < lam → 0 < mu → Q.IsMM1 lam mu → Q.NonExplosive`; `arrivalTime_div_tendsto_mm1` has no `NonExplosive` hypothesis | true | none |
| §2.3 needs "Layers 0 and 2.2", `integrable_waitingTime` | Lean signature; §0.2 bound at n = 2, u = (0,0), s = (1,3) | hypothesis `∀ n, Integrable (Q.service n) P` only; w₂ = max(max(0+1,0)+3,0) = 4 = s₀+s₁, bound attained; `waitingTime` is defined in §2.2 | dependency right | N01 (wording) |
| §3.1 needs line adds §1.1 | statement of `customerPath_exists_ae` | conclusion is `∃ p : CustomerPath, …`, the structure of §1.1 | dependency right | none |

The rows for all other statements stand as in the previous review, of `2cee9d6`: the diff changes no Lean statement and no other README statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.1 (needs line changed; body unchanged) | LindleyRecursionAndQueueRuinDuality §3.3 | yes, on main | yes: "The stationary law for negative drift", existence and uniqueness of the invariant law | cited as a boundary, not consumed |

- Changed sections citing a source: §2.2 (Weiss, Example 1.1, p. 6) and §4.1 (Sigman, equations (8)–(10)); both locators repeat the ones already in those sections; neither text could be read (Not verifiable).
- Seeded sample within the changed passages: §§1.2, 2.2, 2.3, 3.1, 3.2, 4.1, 4.2, 5.2, 5.3; rows above for each changed statement or dependency.
- Library declarations opened at the pin: none new; the changed text names none.
- Cross-roadmap citations resolved: 1 row above, on main at `a682527`.
- Title and description read against this head: every sentence still holds (a new roadmap, the three suppliers, "interfaces and proof scaffolding"); the change alters nothing they describe.
- Elaboration: the build record of the module at this head shows 65 `sorry` warnings and no other message; no `set_option`, no sorry'd definition or instance. A rerun of `lake env lean` stopped before reading the file (Not verifiable).
- Dependency check: `depcheck: 25 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Automatic checks: all passed.

Overlap check: read LindleyRecursionAndQueueRuinDuality (main, §§1.1, 2.3, 3.3 again), QueueingModels, QueueingNetworksAndReversibility (main, as in the previous review; the change touches nothing they own); the Lindley recursion is shared with LindleyRecursionAndQueueRuinDuality, which owns it and is cited; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 9 changed passages (the needs lines of §§1.2, 2.1, 2.2, 2.3, 3.2, 4.1, 6.1, the statement of §5.2, the sentence of §4.2) compared with 0 sources: none cites a readable text, and each is dependency bookkeeping in the roadmap's own terms. Largest share: Sigman's notes, 8 of 17 locators; its text and contents could not be read, as before. The arrangement was not compared again: no layer is added, removed or reordered.

Research link: Layer 4 is the sample-path `L = λW` attributed to Stidham (1974), in the form of Sigman (2009) and Little (2011), by the README's References (texts not read); Layer 6 reaches the M/M/1 sojourn law of Adan–Resing (2015), (4.13), read in an earlier review. LindleyRecursionAndQueueRuinDuality on main supplies the waiting law.

## Not verifiable

- Sigman, *Notes on Little's Law*; Weiss, excerpt of *Scheduling and Control of Queueing Networks*; Little 2011; Stidham 1974; Lindley 1952: not readable (Sigman's notes were asked for again and no legal copy was found). The two changed sentences that name Weiss and Sigman repeat locators already in their sections.
- A fresh elaboration of `Suggested.lean`: the package directory for this branch's pinned Mathlib and Tau Ceti was not available during the review, so `lake env lean` stopped before reading the file. The module's build record at this head (65 `sorry` warnings only) and the unchanged Lean file are what the elaboration line rests on.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says `Suggested.lean` contains interfaces and proof scaffolding from the proposer's own unpublished local Lean project and that the proposer authorizes their reuse in Tau Ceti; no repository or licence is named. It also states AI assistance (Claude, Codex).
- **Not tested.** Sigman's lecture notes hold the largest share of the locators and state the main theorem; they could not be read, so wording and arrangement were not compared with them. They are unpublished course notes; the published attribution is Stidham (1974).
- **Scope.** Classical queueing theory with refereed sources (Stidham 1974, Little 2011, Lindley 1952). The main theorem of Layer 4 is already proved inside `Suggested.lean` in about 300 lines.
