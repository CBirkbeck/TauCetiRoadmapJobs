# Review of QueueingTheory (pull request #3913 at 2cee9d6)

**Verdict:** accepted

**Summary.** Accepted: the 130 changed lines repair the previous small correction (the supplier's sections are now cited by roadmap name) and most of the format notes, and change no stated result; the Lean file changes only docstrings. No finding. Three small corrections come from the repair itself (the statement of §5.2 is now interrupted mid-sentence, the new needs line of §4.1 lists a section it does not use, and the new sentence in §6.1 reads as if nonexplosion were a hypothesis there) with three format notes, none blocking. The human reviewers have the same three questions as before: the licence of the proofs taken from the proposer's unpublished project, the unread main source, and scope.

## C01 — The statement of §5.2 is interrupted by a sentence about nonexplosion and no longer reads as one statement

In §5.2 (lines 150–156) the text now runs "Prove `little_law_queue_and_utilization_ae`:", then a paragraph on a different subject ("The random conclusions in Layers 3–5 that use the regular event assume almost-sure nonexplosion, namely `QueueInput.NonExplosive`."), then "The three limits are: …", then a paragraph that begins with the orphaned words "almost surely. Apply §4.3 …". A reader has to reassemble the theorem, and the qualifier "almost surely" has lost the limits it belongs to.

The Lean statement is clear (hypothesis `hn : Q.NonExplosive`, three limits under one `∀ᵐ`). It would be enough to write: "Assuming `QueueInput.NonExplosive`, prove `little_law_queue_and_utilization_ae`: almost surely, (1/T)∫₀ᵀ N_q(t) dt → λw, (1/T)∫₀ᵀ B(t) dt → λs and (1/T)∫₀ᵀ N(t) dt → λ(w+s). Apply §4.3 …", and to move the sentence about Layers 3–5 to the Conventions bullet on the regular event (line 20), where it is a standing hypothesis.

## C02 — The new needs line of §4.1 lists §3.2, which the trace identity does not use

Line 108 reads "*Needs:* §§1.1–1.2, §3.2, finite-support reduction, interval indicators and Lebesgue integration. No supplier recursion is needed." §4.1 is stated "for every Layer 1 trace", and its two statements, `CustomerPath.area_eq_totalSojourn_sub_residual` and `CustomerPath.little_law_finite`, are proved in `Suggested.lean` from `population_eq_sum` and `integral_presence` of §1.2 alone. §3.2 is the random queue's observables; it needs Layers 1–2, hence Layer 0 and the supplier's recursion, so listing it puts the trace theorem behind the FIFO construction and contradicts both the line's own last sentence and line 244 ("The customer-trace parts of Layers 1 and 4 are independent of the shared recursion"). Dropping "§3.2," makes the line true; the finite-support reduction it names is §1.2's.

## C03 — In §6.1 the added sentence says the random conclusions "require" nonexplosion, which that section proves

The needs line of §6.1 (line 186) now ends "The random conclusions require `QueueInput.NonExplosive`." In Layers 3–5 nonexplosion is a hypothesis of each random statement (`hn : Q.NonExplosive`), and the same wording here suggests the same. But §6.1 proves it ("Prove nonexplosion from the exponential gap mean and the strong law", `QueueInput.nonExplosive_mm1`), and the Lean statements of §6.1 (`arrivalRate_tendsto_mm1`, `population_finiteDimensional_map_eq_mm1`, …) take only `Q.IsMM1 lam mu`. Suggested wording: "Nonexplosion is not a hypothesis here: it is proved first (`QueueInput.nonExplosive_mm1`) and then used for the other random conclusions."

## N01 — One TeX subscript remains

Line 114 still has `V_{A(T)}` outside a code span ("cohort totals S(T) = V_{A(T)}"); a code span, or "V at index A(T)", would match the rest. The `$…$` and `$$…$$` of Layers 5 and 6 are gone.

## N02 — Several of the new needs lines stand in the middle of their section

In §2.1 (line 62), §3.1 (line 86), §3.2 (line 94) and §4.2 (line 122) the `*Needs:*` line is followed by a further paragraph of the same section (the real-gap adapter, `customerPath_exists_ae`, the averages and measurability, `prefix_mean_tendsto`), so it is unclear whether it covers that paragraph. Moving each to the end of its section would settle it. In §5.3 the display line "A(T/(1+δ)) − K ≤ D(T) ≤ A(T)." is indented by one space; a code span would set it off.

## N03 — Carried from the previous review: wording in §2.3 and sections without a locator

In §2.3 (line 76), "its probability-measure instance is an unconditional Mathlib sanity check for the image of a probability measure" would read more plainly as "its probability-measure instance is Mathlib's, which holds for every image of a probability measure". §§1.1–1.2, 2.1, 2.3, 3.1–3.2, 5.1, 5.3 and 6.1–6.2 still carry no locator; where a statement is proved from the definitions with no source, saying so would tell a reader not to look for one. `Suggested.lean` still carries full proofs and helper lemmas; statements suffice for an acceptance file.

## Previous findings

- C01 — repaired: line 244 now reads "Layers 0–5 consume only LindleyRecursionAndQueueRuinDuality §1.1. Layer 6 additionally consumes that roadmap's kernel-free waiting-tail limit (its Layer 4 Examples, through its §2.3 and RuinTheory §4.2)."
- N01 — partly repaired: Layers 5 and 6 are in Unicode; line 114 keeps `V_{A(T)}` (N01 above).
- N02 — partly repaired: the heading is "Scope and ownership relative to LindleyRecursionAndQueueRuinDuality", "Layer 6 develops", "the interfaces with `sorry` bodies are clearly marked"; line 76 keeps "an unconditional Mathlib sanity check" (N03 above).
- N03 — partly repaired: the nine marks are docstrings and every helper lemma has one; the file still carries the proof development (N03 above).
- N04 — partly repaired: §§0.1, 1.1, 2.1, 2.2, 3.1, 3.2, 4.1, 4.2 have their own needs lines (see C02, N02); the sections without a locator are as before (N03 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §5.2 three limits (rewritten from TeX), `little_law_queue_and_utilization_ae` | D/D/1, uₙ = 1, sₙ = 1/2: λ = 1, w = 0, s = 1/2 | N_q ≡ 0, mean 0 = λw; B = 1 on [n, n+1/2), mean 1/2 = λs; N = B, mean 1/2 = λ(w+s); Lean limits `rate*w`, `rate*s`, `rate*(w+s)` | agree | C01 (form of the sentence only) |
| §5.3 bound A(T/(1+δ)) − K ≤ D(T) ≤ A(T) (rewritten from TeX) | aₙ = (n+1)², dₙ = aₙ+1, δ = 1, K = 0, T = 9 | vₙ = 1 ≤ aₙ; A(4.5) = 2, D(9) = #{aₙ ≤ 8} = 2, A(9) = 3: 2 ≤ 2 ≤ 3 | holds | none |
| §5.3 conclusions D(T)/T → λ, N(T)/T → 0 | same trace | A(T) ≈ √T, so D(T)/T → 0 = λ; N(T) ≤ 1, N(T)/T → 0 | agree | none |
| §6.2 tail formula (rewritten from TeX), `sojournTime_tail_eq_integral` | n = 0, W₀ = 0, t ≥ 0 | Pr(W₀ > t−s) = 0 for 0 ≤ s ≤ t, so right side = e^(−μt) = Pr(S₀ > t); Lean integrand `mu*exp(-mu*s)*P{t-s<W}` over `Icc 0 t` | agree | none |
| §6.3 limit and Checks (rewritten from TeX), `sojournTime_tail_tendsto_mm1` | λ = 1, μ = 2, t = 1 | e^(−2) + ∫₀¹ 2e^(−2s)·½e^(−(1−s)) ds = e^(−2) + e^(−1)(1−e^(−1)) = e^(−1); waiting tail ½e^(−1); customer zero e^(−2t) | agree | none |
| §4.1 needs line against `area_eq_totalSojourn_sub_residual` | the proof in the Lean file; worked example 2 at T = 1 | proof uses `population_eq_sum`, `integral_presence` (§1.2), no `QueueInput`; example: area 1 = S − R = 2 − 1 | §3.2 not used | C02 |
| §6.1 "require `QueueInput.NonExplosive`" | signatures of §6.1 | `nonExplosive_mm1 : Q.IsMM1 lam mu → Q.NonExplosive`; `arrivalRate_tendsto_mm1` has no `NonExplosive` hypothesis | a conclusion, not a hypothesis | C03 |
| "random conclusions in Layers 3–5 … assume `QueueInput.NonExplosive`" | every `∀ᵐ` statement of Layers 3–5 in the Lean file | 18 statements carry `hn : Q.NonExplosive` (§3.1 1, §3.2 2, §4.3 4, §5.1 5, §5.2 4, §5.3 2); the pathwise bridges of §3.2 take a matching trace instead | true | none |

The rows for all other statements stand as in the previous review, of `d097e0a`: the diff changes no Lean statement (docstrings only) and no other README statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 (new needs line) | LindleyRecursionAndQueueRuinDuality §1.1 | yes, on main | yes: `lindley w ξ`, nonnegativity, monotonicity in `w` | |
| 0.2 (needs line changed) | LindleyRecursionAndQueueRuinDuality §1.1 | yes, on main | yes: the recursion; the service-sum bound is this roadmap's target | |
| 6.3 (needs line changed) | LindleyRecursionAndQueueRuinDuality §2.3 and Layer 4 Examples | yes, on main | yes: `tendsto_measure_lt_lindley_of_integral_neg`; Examples give `P(Wₙ>u) → (λ/μ)exp(−(μ−λ)u)`, 0<λ<μ, u ≥ 0, measurable W₀ ≥ 0 | W₀ = 0 here |
| 6.3 (needs line changed) | RuinTheory §4.2 | yes, on main | yes: `ruinProb_eq_of_exponential_claims_and_waiting_times` | |
| Scope paragraph (line 244) | LindleyRecursionAndQueueRuinDuality §1.1, §2.3, §3.3, Layer 4 Examples; RuinTheory §4.2 | yes, on main | yes | §3.3 is "The stationary law for negative drift" |

- Title and description read against this head: every sentence holds (a new roadmap, three suppliers named, "interfaces and proof scaffolding" in the Lean file); nothing the change does is left unstated.
- Source locators checked against the text: none; no sentence carrying a locator changed beyond its notation, and Adan–Resing (4.13) agrees with the rewritten formula of §6.3 as computed above.
- Library declarations opened at the pin: none new; the changed text names none beyond those checked in the previous review.
- Cross-roadmap citations resolved: 5 rows above, on main at `78eb2b0`.
- Elaboration: the build record of the module at this head shows 65 `sorry` warnings and no other message; no `set_option`, no sorry'd definition or instance, no plain comment in place of a docstring. A rerun of `lake env lean` during this review stopped before elaborating (see Not verifiable).
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line. Nothing changed outside the folder.
- Automatic checks: only the TeX subscript of line 114 failed (N01).

Overlap check: read LindleyRecursionAndQueueRuinDuality (main, §1.1, §2.3, §3.3, Layer 4 Examples again), QueueingModels, QueueingNetworksAndReversibility (main, as in the previous review; the change touches nothing they own); the Lindley recursion is shared with LindleyRecursionAndQueueRuinDuality, which owns it and is cited; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; 6 changed passages (the needs lines of §§0.1, 4.1, 6.3, the rewritten displays of §§5.2, 6.2, 6.3) compared with 1 source read (Adan–Resing §4.4), none shared beyond the formula itself. Largest share: Sigman's notes, 7 of 15 locators; its text and contents could not be read, as before. The arrangement was not compared again: no layer is added, removed or reordered.

Research link: Layer 4 is the sample-path `L = λW` attributed to Stidham (1974), in the form of Sigman (2009) and Little (2011), by the README's References (texts not read); Layer 6 reaches the M/M/1 sojourn law of Adan–Resing (2015), (4.13), read. LindleyRecursionAndQueueRuinDuality on main supplies the waiting law.

## Not verifiable

- Sigman, *Notes on Little's Law*; Weiss, excerpt of *Scheduling and Control of Queueing Networks*; Little 2011; Stidham 1974; Lindley 1952: not readable, as in the previous review. No sentence citing them changed.
- A fresh elaboration of `Suggested.lean`: the package directory for this branch's pinned Mathlib and Tau Ceti was not available during the review, so `lake env lean` stopped before reading the file. The module's build record at this head (65 `sorry` warnings only) and the diff (docstrings only) are what the elaboration line rests on.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says `Suggested.lean` contains interfaces and proof scaffolding from the proposer's own unpublished local Lean project and that the proposer authorizes their reuse in Tau Ceti; no repository or licence is named. It also states AI assistance (Claude, Codex).
- **Not tested.** Sigman's lecture notes hold 7 of the 15 locators and state the main theorem; they could not be read, so wording and arrangement were not compared with them. They are unpublished course notes; the published attribution is Stidham (1974).
- **Scope.** Classical queueing theory with refereed sources (Stidham 1974, Little 2011, Lindley 1952). The main theorem of Layer 4 is already proved inside `Suggested.lean` in about 300 lines.
