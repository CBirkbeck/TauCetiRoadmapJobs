# Review of HopfieldNetworks (pull request #2955 at 9ecc77d)

**Verdict:** accepted

**Summary.** Accepted: the change adds only the *Prior formalization* passage to the scope section, no statement or definition changes, and each of its claims about the four public Lean repositories and the LPAR paper was checked against those texts at the commits named and holds, with one imprecise carrier. There are no findings, two small corrections and two format notes, none blocking. The scope question and the coincidence of some definition shapes with a public Apache-2.0 formalization are left to the human reviewers.

## C01 — The convexity of log-sum-exp in SpinGlass is stated on `α → ℝ`, not on `EuclideanSpace ℝ ι`

The last paragraph of *Prior formalization* (README lines 604–607) says SpinGlass "proves the derivative of log-sum-exp and its convexity on `EuclideanSpace ℝ ι`". An implementer who goes there for the convexity step of 5.3 finds another carrier. At commit dc1d382, `hasFDerivAt_logSumExp` (`Common/Mathlib/Analysis/SpecialFunctions/LogSumExp.lean`, line 162) is indeed about `EuclideanSpace ℝ ι`, but `convexOn_log_sum_exp` (`LogSumExpConvex.lean`, line 105) is `ConvexOn ℝ univ` for `fun x : α → ℝ ↦ log (∑ i, exp (x i))`. Saying "the derivative on `EuclideanSpace ℝ ι` and the convexity on `α → ℝ`" makes the sentence exact.

## C02 — The description of the pull request does not mention the prior formalization and still calls QuantumOptimization open

The description's paragraph "**Prior work.**" lists the sources checked and ends "No outside formalization was used", but does not say that the README now records the formalization of Cipollina, Karatarakis and Wiedijk and which targets it proves in another setting; a reader of the description alone does not learn that 1.3, 2.2 and the case `d = 0` of 4.2 have published Lean proofs. One sentence would do: "The README's scope section records the prior Lean formalizations (mkaratarakis/HNBM, or4nge19/NeuralNetworks) and what they prove of 1.1–2.2 and 4.2; the drafting did not use them."

The same description says "QuantumOptimization 1.1 (open, …) owns spin configurations". QuantumOptimization is now on main, with `spin` and `ising` in its 1.1 as cited; "QuantumOptimization 1.1 (on main)" is right.

## N01 — The new passage narrates how the README came about

"which should have said so from the start", "Its drafting did not use these developments", "was read at commit a9a7755" and "M. Cipollina has stated on this pull request … could not be checked here" (README lines 551–552, 560, 608–610) describe the history of the text and a comment thread, which a reader a year from now cannot place. The facts would stay with a timeless wording: "Binary Hopfield networks were formalized in Lean 4 before this roadmap, independently of it", "at commit a9a7755", and, for the last sentence, either "No public formalization of Ramsauer et al. was found" or nothing; the pull-request thread is the place for the rest.

## N02 — The period-two theorem of 3.1 still has no bibliographic entry

Carried from the previous review: the References mark the attribution to Goles and coauthors as named only and give no paper, so a reader cannot look the theorem up. An entry (authors, title, journal, year), marked named only as Hopfield's is, would be enough; no paper of Goles was opened in this review.

## Previous findings

- N01 (format note; the previous review had no findings) — not repaired: "Named only, with no paper consulted: E. Goles and coauthors, for the period-two theorem of 3.1". Written again as N02 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2 at `d = 0` against HNBM `hebbian_stable_orthogonal` (cited by the new text) | `n = 2`, `p = 1`, `ξ = (1,1)`; `n = 2`, `p = 2`, `ξ = (1,1), (1,−1)` | `p = 1`: `W = [[0,1],[1,0]]`, `Wξ = ξ = (n − p)ξ`, margin `2 − 1 = 1 > 0`. `p = n`: `W = 0`, field `0`; stable here, flips to `+1` in HNBM | both need `p < n`; the two statements agree | none |
| 1.1 energy change against HNBM `energy_diff_formula` | `n = 2`, off-diagonal `1`, `θ = 0`, spins `(1, −1)`, unit 1 | HNBM: `(s − s′)(net − θ′) = 2·(−1) = −2`; README: `2 s h − 2 W_11 = −2`; energies `1 → −1` | agree with `θ′ = −θ`, as the text says | none |
| "a zero field sends it to `+1`" (HNBM tie rule) | `HNfact θ net = if θ ≤ net then 1 else −1` at `net = θ`, spin `−1` | new spin `+1`, energy change `(−2)·0 = 0`; second branch of `energy_lt_zero_or_pluses_increase` | as the text says | none |
| 1.2 `IsStableState` against NeuralNetworks `isFixedPoint` | bodies read side by side | `∀ i, updateState net x i = x`, update `if 0 < lf … else if lf < 0 … else x i`; same shape, field there `Wx − θ` | as the text says | none |
| 2.2 against HNBM `HopfieldNet_convergence_fair` | statement read | `fair useq → ∃ N, (seqStates′ s useq N).isStable`; `fair` is `∀ u n, ∃ m ≥ n, useq m = u`, the README's fairness | weaker than 2.2 (no "eventually constant"), as "some state of the trajectory is stable" says | none |

The rows for the statements of the roadmap stand as in the previous review, of `54ec582`: the change touches no statement and no Lean declaration.

- External declarations opened, at the commits the README names (all four are the repositories' present heads): HNBM a9a7755 `Quiver/HN/Core.lean` lines 36, 50–53, 355, 417, 675, 725, 808, 825, `aux.lean` 30, 37, `Quiver/NeuralNetwork/Main.lean` 103, 107, `Quiver/HN/HNquivHebbian.lean` 53, 119; NeuralNetworks 15b2e42 `Hopfield/Basic.lean` 224–228, 280–293, 332, `Energy.lean` 310, `Convergence.lean` 116, 294, `Biased.lean` 142; HopfieldNet b21acdc `ContentAddressableMemory.lean` 87, 164–168; SpinGlass dc1d382 as in C01.
- `sorry`/axiom claims: the 42 modules reachable from HNBM's `HopfieldNet` root contain no `sorry` and no `axiom` declaration; the three NeuralNetworks files none; `Biased.lean` has five `sorry`, none about the synchronous update.
- Licences as stated: HNBM has an MIT `LICENSE.md` and Apache-2.0 headers; NeuralNetworks and SpinGlass have Apache-2.0 `LICENSE` files.
- Source locators checked: 3 (CKW26 lines 88–90 and 382, fairness omitted in textbook statements; the paper's links point to HNBM at a9a7755, 56 of them; EPiC Series in Computing 112, pp. 250–270, doi 10.29007/25fj on the publisher's page). The comment the last sentence reports is on the pull request, dated 28 November 2026.
- "Not there" claims: no synchronous update, Hamming-ball retrieval, `2ⁿ − 1` bound or log-sum-exp in HNBM's `HopfieldNet` tree by search; `or4nge19/HopfieldNet2` is a fork of `mkaratarakis/HopfieldNet`.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. QuantumOptimization is on main and its 1.1 has `spin` and `ising` as copied.
- Automatic checks: all passed on this head. Elaboration: `Suggested.lean` elaborates with twelve `sorry` warnings and nothing else; the file is unchanged since the previous review.
- Nothing changed outside the folder.

Overlap check: read QuantumOptimization, HopfieldModelThermodynamics, RestrictedBoltzmannMachines; spins and the Ising energy are shared with QuantumOptimization, owner QuantumOptimization 1.1 (on main, cited); HopfieldModelThermodynamics and RestrictedBoltzmannMachines cite this roadmap (`hopfieldEnergy`, `hebb`) and own nothing it owns. The change adds no object.

Source independence: changed passages only; 6 passages compared with 1 source (CKW26) and 4 repositories, none shared beyond declaration names and bibliographic data (longest run 2 words); largest share RAMSAUER20, 16 of 21 locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layer 5 states and sharpens Theorems 1, 2, 4 and 5 of Ramsauer et al. (arXiv 2020, ICLR 2021) on the modern Hopfield network, the model behind attention layers; Layers 1–4 are the classical convergence results the README attributes to Hopfield and to Goles and coauthors, formalized in part by Cipollina, Karatarakis and Wiedijk (2026). Rests on the README, RAMSAUER20 pp. 3–4 and CKW26.

## Not verifiable

- The attributions to Hopfield (1982) and to Goles and coauthors: the README marks both as named only and neither paper was opened; nothing in the roadmap depends on them.
- The private formalization of Ramsauer et al. that the last sentence of *Prior formalization* reports: not public; the README says so.
- That the drafting did not use the cited repositories: a statement about the drafting, not checkable from the texts.

## Source issues

- none

## For the human reviewers

- **Scope.** The subject is the theory of neural associative memories. The sources are an ICLR 2021 paper (RAMSAUER20) and a textbook chapter (MACKAY03); the six binary-layer theorems (1.3 to 4.2) carry proof routes and no refereed locator (README References, last two entries).
- **Licence.** MACKAY03 was read on the author's page; each page is marked on-screen viewing only (MACKAY03 line 5). The README takes from it locators and two two-neuron counterexamples (Checks of 1.3 and 3.1), restated with a citation.
- **Licence.** `asyncUpdate` and `IsStableState` of `Suggested.lean` have the same bodies, with other names and binders, as `updateState` and `isFixedPoint` of or4nge19/NeuralNetworks (`NeuralNetworks/Hopfield/Basic.lean` lines 288–293, 332; Apache-2.0); the README says the drafting did not use it.
- **Prior work.** 1.3, 2.2 and the case `d = 0` of 4.2 are proved, in a zero-diagonal setting with another tie rule, in mkaratarakis/HNBM (Cipollina, Karatarakis and Wiedijk, LPAR 2026); one of its authors commented on the pull request that the subject is already formalized.
