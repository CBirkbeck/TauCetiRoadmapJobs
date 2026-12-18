# Review of GeneralTheoryOfProcesses (pull request #6410 at 01303b0)

**Verdict:** accepted

**Summary.** Accepted: the 39 lines changed since the previous review restrict Lévy's upward theorem and domination by one function to `1 ≤ p < ∞`, add the finite-measure hypothesis to the domination by conditional expectations, and replace the route of §2.4 target 12 by a first-passage argument on finite grids that needs neither the début nor the usual conditions; each was recomputed and holds, and `Suggested.lean` elaborates with `sorry` as its only warning. Two small corrections (one carried, one left by the new route) and two format notes, none blocking. The five points left to the human reviewers stand as before.

## C01 — Several classical statements are still cited by chapter or without a number

A locator that is a chapter does not let a reader find the statement. He–Wang–Yan is cited as "Chapter 1" for analytic sets and pavings (§1.6, opening), "IV §3" for the accessible and totally inaccessible parts (§1.10), "Chapter II" for optional sampling (§2.1, target 2), "Chapter VIII §2" (§2.4), "Chapter III §4 and Chapter VII" (§2.5) and "Chapter V" for the Doob–Meyer theorem (§3.2, target 3); Diestel–Uhl is cited with no number for closed martingales (§2.2, target 4). The neighbouring citations show the form wanted (He–Wang–Yan 5.28; Beiglböck–Schachermayer–Veliyev Theorem 1.1). Give the theorem numbers for these seven.

## C02 — The needs line of §2.4 still lists the null-augmentation module that only the old route of target 12 used

The new route of target 12 no longer passes to the augmented filtration, and the change removed §1.7, the début module and the filtration's null-augmentation module from the needs line of §2.4 (line 2294), but `TauCeti.Probability.Martingale.NullAugmentation` stays at its end (line 2299). Its only use in the section was the sentence "under which `M` is still a martingale" of the old route; no other target or route of §2.4 augments the filtration (targets 5, 7 and 8 assume the usual conditions as hypotheses). An implementer reads the item as a dependency that is not there. Remove it from this needs line; §2.6 keeps its own.

## N01 — The Lean file is the formalization's catalogue rather than the headline theorems

Unchanged: 264 declarations, of which 144 are sorried theorems, and the README names in code font several hundred further declarations of the formalization that the file does not declare, so a reader cannot tell a proposed name from a declared one. Every headline is stated and nothing is lost; the file would read as the acceptance test if it kept the headlines and the definitions they need.

## N02 — Sentences addressed to implementers

"**Take code from it.**" in the overview and the instructions of the provenance section describe how to work rather than the mathematics; the provenance section alone would carry them.

## Previous findings

The previous review had no finding; its small correction and format notes:

- C01 (locators by chapter) — not repaired: "He–Wang–Yan, Chapter VIII §2" in §2.4 and the six others stand (C01 above).
- N01 (catalogue) and N02 (sentences to implementers) — not changed (N01, N02 above).

## Verified sound

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| §2.2, closing paragraph: Lévy upward in `Lᵖ` for `g ∈ Lᵖ`, `1 ≤ p < ∞` | `p = ∞`: `g = 1_{[0,1/3]}`, dyadic filtration on `[0,1]` | on the cell containing `1/3`, `E[g | 𝓕_n]` is `1/3` or `2/3`, so `‖E[g | 𝓕_n] − g‖_∞ = 2/3` for all `n` | `p < ∞` needed and stated; pin has `(hp : p ≠ ∞)`, `[IsFiniteMeasure μ]` | none |
| §2.3 target 2: domination by one function of `Lᵖ`, `1 ≤ p < ∞` | `p = ∞`, family `{1}` on `[0,1]`, dominated by `1 ∈ L^∞` | for `0 < Leb(s) ≤ δ`, `‖1_s‖_∞ = 1 > ε`: not uniformly integrable | counterexample true; restriction needed | none |
| §2.3 target 2: bounds `c ≤ X_i ≤ E[g | 𝓜_i]`, `P` finite | Lebesgue on ℝ, `c = −1`, `g = 0`, `X = −1` | `−1 ≤ X ≤ 0` but `∫|X| = ∞`; for `P` finite `|X_i| ≤ |c| + |E[g | 𝓜_i]|` | finiteness needed and now stated | none |
| §2.4 target 12, new route | two-point Ω, ι = `{0,1}`, `M_0 = 1/2`, `M_1 = 1_{a}`, `T = 1`; `P(Ω) = 2`; non-right-continuous modification of `1` | `n = 2`: `H = Ω`, `∫M_T = 1/2 ≤ 1/2`; `n = 3`: `H = {b}`, `0 ≤ 1/6`; `⋂H_n = {b}`, `M_T(b) = 0`, `M(a) ≥ 1/2`; pieces give `P(H)/n ≤ P(Ω)/n` | holds; right continuity used only at non-isolated `t < T`; `T` and successors lie in the grids | none |
| §2.4 target 12: grids dense in `[⊥, T]` | `t < T` not isolated on the right; `t` with a successor; `t = T` | §0.1 target 1 gives `d ∈ denseSet` with `t < d ≤ v` for each `v ∈ (t, T]`; successors are in `denseSet`; `T` is added | limit gives `M_t ≥ 1/n` (non-strict), as the statement says | none |
| Lean | elaboration at this head | 144 `sorry` warnings, no other message; the diff changes no line of the file | unchanged | none |

The rows of the previous reviews for untouched statements stand as in the previous review, of `50b31be`.

- Source locators checked against the text: 0 new (the changed passages add no locator); no section of the seeded sample falls in the change (§1.7 is no longer cited by §2.4).
- Library declarations opened at the pin: Tau Ceti `MemLp.tendsto_eLpNorm_condExp` (`TauCeti/Probability/Martingale/Convergence.lean`: `[IsFiniteMeasure μ]`, `p ≠ ∞`, Banach values), `Martingale.ae_terminal_pos_imp_forall_pos` (`TauCeti/Probability/Martingale/Positivity.lean`), the module `TauCeti/Probability/Martingale/NullAugmentation.lean`; the four domination names of §2.3 target 2 are proposed names, declared nowhere.
- Cross-roadmap citations resolved: 4 (table below), on main.
- Elaboration: `Suggested.lean` elaborates with 144 `sorry` warnings and nothing else; no `set_option`; no `sorry` in a definition.
- Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`. No change outside the four folders of the pull request; since the previous review the pull request changed only this README.
- The title and description agree with the folder at this head; the change adds or removes no section, headline or supplier.
- Scope tests: field, probability theory; published, the four sources of the `Scope:` line, venues read on the journal's, the publishers' and library catalogue pages; personal, the cited brownian-motion repository and arXiv:2511.20118 are the pull request author's and carry the Lean code and the formulation at a general time index, while the headline theorems are those of the books at ℕ and `[0, ∞)`; fit, the prerequisite of semimartingale integration, and the lowest rung restates pinned Tau Ceti files.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.2 | BochnerSpaces §7.2 | yes, on main | yes | the Radon–Nikodým property |
| §2.2 | BochnerSpaces §7.5 | yes, on main | yes | universality of `[0,1]` |
| §2.2 | BanachValuedMartingales §4.1 | yes, on main | yes | forward `Lᵖ` convergence for `1 ≤ p < ∞` on finite measure spaces, as the changed sentence now says |
| §2.2 | BanachValuedMartingales §4.3 | yes, on main | yes | the Radon–Nikodým criterion |

Overlap check: read StochasticCalculus (on main and as amended at this head), BanachValuedMartingales and LevyItoDecomposition; predictable times, announcing sequences, the section theorems, Doob–Meyer, projections and compensators are shared with StochasticCalculus, whose head states them as the `ℝ≥0` case and cites this roadmap, so this roadmap is the owner at the head (left to the human reviewers below); nothing shared with the other two. No other open pull request changes this folder.

Source independence: changed passages only; 0 passages compared with a source (the changed text is two corrections of hypotheses and a proof route that cites no source); largest share Métivier, 37 of 89 source citations; contents not compared with Métivier, whose text and table of contents could not be read; no layer added, removed or reordered.

Research link: the roadmap states the general theory of processes of Dellacherie–Meyer (1978, 1982) and He–Wang–Yan (1992), with the Doob–Meyer proof of Beiglböck–Schachermayer–Veliyev (2012); it is the prerequisite of semimartingale integration (Bichteler–Dellacherie, Itô's formula) in SemimartingaleIntegration. Rests on the README and on the 2012 article.

Scope: mainstream mathematics — Dellacherie–Meyer, Probabilities and Potential B (North-Holland, 1982), He–Wang–Yan (Science Press and CRC Press, 1992), Métivier (de Gruyter, 1982) and Beiglböck–Schachermayer–Veliyev (Stochastic Processes and their Applications 122, 2012) state the headline targets; venues verified on journal, publisher and library catalogue pages.

## Not verifiable

- Métivier 1982, He–Wang–Yan 1992, Jacod–Shiryaev 2003, Dellacherie–Meyer, Bichteler, Karatzas–Shreve, Diestel–Uhl: books with no legal open copy; their locators were not checked, in this round or before.
- The brownian-motion repository and the Mathlib fork commit named in the provenance section were not opened.

Automatic checks set aside as false positives: the phrase "the sections built so far" in the route of §1.7 is mathematics, not a remark about the state of the text; the definitions flagged for choosing their datum (the countable dense set, the Stieltjes measures of bounded-variation functions, the martingale and predictable parts of a local submartingale) are definitions by choice from an existence statement, which is what the README specifies.

## Source issues

- none

## For the human reviewers

- Ownership: StochasticCalculus on main owns these objects at time `ℝ≥0`; this pull request makes it a consumer of the new roadmap, while the merge order lists StochasticCalculus before GeneralTheoryOfProcesses.
- Ownership: §§0.3, 0.4, 1.3, 1.5, 2.1, 2.4, 2.6, 2.7 ask to replace declarations of the pinned Tau Ceti (`TauCeti.IsPredictableTime`, `TauCeti.IsAnnouncingSequence`, the `ℝ≥0` files), and §0.3 rebuilds Mathlib's Stieltjes measures without `DenselyOrdered`.
- Licence: `Suggested.lean` (header "Copyright (c) 2026 Rémy Degenne") keeps definitions taken from brownian-motion files that the README's provenance table marks "redo from the mathematics" (co-authored files).
- Licence: the README tells implementers to copy code from brownian-motion and from a Mathlib fork commit (Apache 2.0), with an attribution scheme of its own (section "Implementation provenance").
- Not tested: Métivier 1982, the source with the largest share of the citations (37 of 89), and He–Wang–Yan 1992 (34): neither text nor table of contents could be read, so wording and arrangement were not compared with them.
