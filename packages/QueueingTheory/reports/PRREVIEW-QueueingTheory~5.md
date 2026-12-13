# Review of QueueingTheory (pull request #3913 at d097e0a)

**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the previous review, and the pull request's title and description, rewritten since, now describe the change correctly (a new roadmap, its three suppliers, and the origin of the proofs in the Lean file). No finding. One small correction is carried over (a paragraph of the README cites the supplier's sections by bare numbers that read as this roadmap's own) with four format notes, none blocking. The human reviewers have three questions: the licence of the proofs taken from the proposer's unpublished project, the unread main source, and scope.

## C01 — In the paragraph after the comparison table, the supplier's sections are cited by bare numbers

README line 242 reads "Layers 0–5 consume only §1.1. Layer 6 additionally consumes its kernel-free waiting-tail limit from Layer 4 Examples, through §2.3 and RuinTheory §4.2." This roadmap has its own §1.1 (traces and arrival counts), §2.3 (integrability) and Layer 4 (Little's theorem), so the sentence reads as a citation of them, and "its" has no antecedent. What is meant is the supplier: "Layers 0–5 consume only LindleyRecursionAndQueueRuinDuality §1.1. Layer 6 additionally consumes that roadmap's waiting-tail limit (its Layer 4 Examples, through its §2.3 and RuinTheory §4.2)."

## N01 — TeX delimiters in Layers 5 and 6

Lines 124–208 write mathematics with `$…$` and `$$…$$` (the displays of §5.2, §5.3, §6.2, §6.3, `\Pr`, `\tfrac`, `\operatorname`), and line 102 has `V_{A(T)}`. Layers 0–4 use Unicode and code spans; the same form is wanted here.

## N02 — Wording that describes the contribution's history

In §2.3 (line 68), "its probability-measure instance is an unconditional Mathlib sanity check for the image of a probability measure" would read more plainly as "its probability-measure instance is Mathlib's, which holds for every image of a probability measure". The heading "Distinct contribution relative to LindleyRecursionAndQueueRuinDuality", "Layer 6 retains" (line 9) and "unfinished targets" (line 248) describe how the text came about, not the mathematics.

## N03 — The sanity-check marks are plain comments, and the file carries a proof development

The nine marks in `Suggested.lean` ("recorded as a sanity check") are `/- … -/` comments, so the eight declarations that had no docstring still have none; `/-- … -/` would make each mark the docstring. Many declarations are proved in full, with undocumented helper lemmas (`tendsto_shift_div`, `prefix_bounds`, `count_mono`, `totalSojourn_div`, `area_eq_sum`, `population_eq_sum`); the statements suffice for an acceptance file.

## N04 — Needs lines and locators

Each layer has one `*Needs:*` line for all its sections, and §§1.1–1.2, 2.1, 2.3, 3.1–3.2, 5.1, 5.3, 6.1–6.2 carry no locator; where a statement is proved from the definitions with no source, saying so would tell a reader not to look for one.

## Previous findings

- C01 — repaired: the description now opens "Adds the QueueingTheory roadmap. LindleyRecursionAndQueueRuinDuality §1.1 supplies the shared Lindley recursion; …; Tau Ceti's renewal library supplies arrival times and counts."
- C02 — not repaired: line 242 still reads "Layers 0–5 consume only §1.1. Layer 6 additionally consumes its kernel-free waiting-tail limit from Layer 4 Examples, through §2.3 and RuinTheory §4.2." (C01 above).
- N01 — not repaired (N01).
- N02 — not repaired (N02).
- N03 — not repaired (N03).
- N04 — not repaired (N04).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §6.3 `sojournTime_tail_tendsto_mm1`, which the description's supplier sentence cites | general 0<λ<μ, t ≥ 0; λ=1, μ=2, t=1 | `e^{−μt} + ∫₀ᵗ μe^{−μs}(λ/μ)e^{−(μ−λ)(t−s)}ds = e^{−μt} + e^{−(μ−λ)t}(1−e^{−λt}) = e^{−(μ−λ)t}`; at (1,2,1): `e^{−1}`; Lean limit `exp(−(mu−lam)·t)` | agree | none |
| Description: "LindleyRecursionAndQueueRuinDuality §1.1 supplies the shared Lindley recursion" | supplier README on main, §1.1 | §1.1 defines `lindley w ξ`; this README's §0.1 and supplier contract cite it | true | none |
| Description: "its Layer 4 Examples, via §2.3 and RuinTheory §4.2, supply the M/M/1 waiting-tail limit used in §6.3" | supplier's Layer 4 Examples on main; λ=1, μ=2 | Examples: `P(Wₙ>u) → (λ/μ)exp(−(μ−λ)u)`, u ≥ 0, "by 2.3 and RuinTheory 4.2"; `(1/2)e^{−u}` both sides; Lean `waiting_tail_tendsto_mm1` has the same limit | true | none |
| Description: "Tau Ceti's renewal library supplies arrival times and counts" | pinned Tau Ceti | `arrival`, `renewalCount`, `tendsto_arrival_atTop_iff` in `Probability/Renewal/Basic.lean`; `renewalCountNat`, `le_renewalCountNat_iff` in `Renewal/Count.lean` | true | none |
| Description: "complete proofs and proof development in Suggested.lean" | the file at this head | 135 top-level declarations, 65 `sorry`; the remainder are definitions and complete proofs | true | For the human reviewers |

The rows for all other statements stand as in the previous review, of `d097e0a`: the folder is unchanged.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | LindleyRecursionAndQueueRuinDuality §1.1 | yes, on main | yes: the recursion `lindley w ξ` | unchanged |
| 6.3 | LindleyRecursionAndQueueRuinDuality §2.3 and Layer 4 Examples | yes, on main | yes: `tendsto_measure_lt_lindley_of_integral_neg`; Examples give the tail limit for 0<λ<μ, u ≥ 0, measurable W₀ ≥ 0 | W₀ = 0 here |
| 6.3, supplier contracts | RuinTheory §4.2 | yes, on main | yes: `ruinProb_eq_of_exponential_claims_and_waiting_times` | c = 1, δ = μ |

- Title and description read against the head and the change (1414 added lines, a new folder, nothing removed, nothing outside the folder): every sentence holds; the new roadmap, its suppliers and the validation command are stated.
- Source locators checked against the text: none; no passage changed, and the seeded sample falls in no changed passage.
- Library declarations opened at the pin: 5 (the Tau Ceti renewal declarations above).
- Cross-roadmap citations resolved: 4 (table above), all on main at `2be2d55`.
- Elaboration: `lake env lean` on `Suggested.lean` gives 65 `sorry` warnings and nothing else; no `set_option`, no sorry'd definition.
- Dependency check: `depcheck: 29 roadmaps, 121 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: only the TeX delimiters and TeX-only syntax failed (N01).

Overlap check: read LindleyRecursionAndQueueRuinDuality (main, scope and Layer 4 again), QueueingModels, QueueingNetworksAndReversibility (main, as in the previous review; nothing changed here); the Lindley recursion is shared with LindleyRecursionAndQueueRuinDuality, which owns it and is cited; nothing else shared. No open pull request changes this roadmap or drops an id it cites.

Source independence: changed passages only; no passage of the folder changed, so 0 passages were compared. Largest share: Sigman's notes, 7 of 15 locators; its text and contents could not be read, as before. The arrangement was not compared again: no layer is added, removed or reordered.

Research link: Layer 4 is the sample-path `L = λW` attributed to Stidham (1974), in the form of Sigman (2009) and Little (2011), by the README's References (texts not read); Layer 6 reaches the M/M/1 sojourn law of Adan–Resing (2015), (4.13), read. LindleyRecursionAndQueueRuinDuality on main supplies the waiting law.

## Not verifiable

- Sigman, *Notes on Little's Law*; Weiss, excerpt of *Scheduling and Control of Queueing Networks*; Little 2011; Stidham 1974; Lindley 1952: not readable, as in the previous review. Nothing citing them changed.

## Source issues

- none

## For the human reviewers

- **Licence.** The description says the complete proofs in `Suggested.lean` come from the proposer's own unpublished local Lean project and that the proposer authorizes their reuse in Tau Ceti; no repository or licence is named. It also states AI assistance (Claude, Codex).
- **Not tested.** Sigman's lecture notes hold 7 of the 15 locators and state the main theorem; they could not be read, so wording and arrangement were not compared with them. They are unpublished course notes; the published attribution is Stidham (1974).
- **Scope.** Classical queueing theory with refereed sources (Stidham 1974, Little 2011, Lindley 1952). The main theorem of Layer 4 is already proved inside `Suggested.lean` in about 300 lines.
