# Review of SimulatedAnnealing (pull request #2709 at f33fc26)

**Verdict:** accepted

**Summary.** Accepted, on an incremental re-review of the 65 lines changed since `9706ca8`: the account of prior formalization now records the inhomogeneous products and the weak and strong ergodicity of the MCMC repository, and every claim it adds was read in that repository's file at both cited commits and holds. No mathematical statement of the roadmap and no Lean declaration changed. There is one small correction (the description still calls MarkovChainMixing an open pull request; it is on main) and one format note, neither blocking. The two cited sources still could not be read from a legal place, which is left to the human reviewers as before.

## C01 — The pull-request description calls MarkovChainMixing an open pull request; it is on main

The description says "MarkovChainMixing 1.2 (open, https://github.com/TauCetiProject/TauCetiRoadmap/pull/2502) supplies `d̄`", which tells a reader that this roadmap waits for another pull request. MarkovChainMixing is on main (its README defines `tvBetweenStarts`, written `d̄(t)`, in section 1.2, with the statements this roadmap takes from it), so the supplier is merged and nothing is waited for. The sentence would read "MarkovChainMixing 1.2 (on main) supplies `d̄`, …". The README itself does not say the supplier is open and needs no change.

## N01 — One line of `Suggested.lean` is longer than 100 characters

Line 10 of `Suggested.lean` (111 characters), as before. The README lines are now within the limit.

## Previous findings

- R01 — repaired: "The MCMC repository defines inhomogeneous products of matrices and weak and strong ergodicity, and proves that the products of stochastic matrices are stochastic and that strong ergodicity implies weak ergodicity"; a bullet names the file and its declarations; "Not there" narrowed.
- C01 — repaired: the description now says "MCMC defines inhomogeneous products of matrices with weak and strong ergodicity and proves … (parts of 2.1 and 2.3 in matrix form); the README's scope section records what each repository proves and what is absent."
- N01 — partly repaired: README lines 36, 411 and 490 are reflowed; line 10 of `Suggested.lean` is unchanged (N01 above).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| "the forward product `H (p + 1) ⋯ H (p + r)` (Matrix.forwardProd) … is `P_(p+1,r)` of 2.1" | recursion read (lines 27–30): `forwardProd H p (r+1) = forwardProd H p r * H (p+r+1)`; `H 1` constant at `a`, `H 2` the exchange | `forwardProd H 0 2 = H 1 * H 2 = [[0,1],[0,1]]`, constant at `b`; `P_(1,2) = P 2 ∘ₖ P 1` is constant at `b` (Check of 2.1) | same object and order | none |
| "products of stochastic matrices are stochastic (Matrix.forwardProd_isStochastic), the first item of 2.1"; `forwardProd_nonneg` | proofs read (lines 74–102), both by induction on `r`, no `sorry` | base case the identity matrix (`P_(m,0)` identity kernel); step by `isStochastic_mul` | proved, as described | none |
| "Matrix.IsWeaklyErgodic … for stochastic matrices on a finite set this is `δ(P_(m,n)) → 0` of 2.2" | definition read (lines 51–53): all `p`, `i`, `j`, row difference → `0`; lazy matrices with `ε_k = 1/(k+1)` | row difference from `p`: `Π_(p<k≤p+r) k/(k+1) = (p+1)/(p+r+1) → 0`; 2.2 gives `m/(m+n)` at `m = p+1`. Start `0` follows: `δ(P_(0,n+1)) ≤ δ(P_(1,n))` | equivalent | none |
| "Matrix.IsStronglyErgodic … unlike 2.3, does not ask the limit to be a probability vector" | definition read (lines 68–70): `∃ v : n → ℝ`, every row of every product → `v`; `H k = 0` | rows of `forwardProd H p r` are `0` for `r ≥ 1`: strongly ergodic there with `v = 0`, sum `0 ≠ 1` | true | none |
| "Proved: strong ergodicity implies weak ergodicity …, the first half of the first item of 2.3" | proof read (lines 117–121): difference of two limits; alternating constant matrices at `a`, `b` | example: rows equal for `r ≥ 1` (weak), rows alternate `(1,0)`, `(0,1)` (not strong): converse not claimed, as in the Check of 2.3 | proved, as described | none |
| ratio form, `weaklyErgodicRatio_of_tendsto_rows_to_positive` proved, Birkhoff characterization "with `sorry`" | lines 59–63, 107–113, 128–143 read | the only `sorry` of the file is at line 113, in the characterization | as described | none |
| "Not there: Chapman–Kolmogorov for the products, … powers …, monotonicity …, uniqueness of the limit" | search of every `.lean` file at 581afc0 and at 41fb7c3 for `forwardProd`, `IsWeaklyErgodic`, `IsStronglyErgodic` | outside the file: one hit, the import line of `MCMC.lean`; the file has 2 `rfl` lemmas, 5 theorems, none of the four | true | none |
| "The names `IsWeaklyErgodic`, `IsStronglyErgodic` and `dobrushinCoeff` … coincide" | `Suggested.lean` lines 36, 62, 76 against `Matrix.IsWeaklyErgodic`, `Matrix.IsStronglyErgodic`, `Matrix.dobrushinCoeff` | here on `ℕ → Kernel S S` in `TauCetiRoadmap.SimulatedAnnealing`, with a limit argument `π`; there on `ℕ → Matrix n n ℝ` in `Matrix`, limit existential | true | none |

The diff changes no statement of the roadmap and no Lean declaration. The rows for the statements themselves (1.1–4.3 and the Summary headlines) and for the rest of the prior-formalization paragraph stand as in the previous review, of `9706ca8`.

- Source locators checked against the text: 0 into the two cited sources (the diff adds none; both remain unreadable, below). Repository locators of the added passage: 9 declarations in 1 file, read at 581afc0 of `main` and 41fb7c3 of `reversible-mh` (the file is identical at the two), all present with the statements described.
- Library declarations opened at the pin: none (the change cites none).
- Cross-roadmap citations resolved: MarkovChainMixing 1.2 on main (README line 101, `tvBetweenStarts`; its `Suggested.lean` lines 48–49 agree with the copy here, lines 30–31); none added or changed by the diff; the worker's resolver lists none missing.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; no file changed outside the folder. Elaboration: `Suggested.lean` elaborates with 8 `sorry` warnings and nothing else (file unchanged).
- Padding probe and `#check` comparison of signatures: not repeated, no declaration having been added or changed.
- Pull-request text read against the head: the prior-formalization sentence agrees with the README; one sentence out of date (C01).

Overlap check: read MarkovChainMixing, MCMCAsymptoticVariance, LangevinAndHamiltonianMonteCarlo (main) and the scope lines of RestrictedBoltzmannMachines, PerfectSamplingAndMixingTimes, GlauberDynamicsOfTheIsingModel, LogSobolevForMarkovChains, MarkovChainMonteCarloGuarantees that name this roadmap's objects; `d̄`, so `δ(κ) = d̄(1)`, is owned by MarkovChainMixing 1.2 and cited; products of kernels of an inhomogeneous chain are owned here (TimeReversalOfMarkovChains and CouplingFromThePast cite 2.1 and do not restate them; GibbsMeasuresAndTheIsingModel on main names §§1.2, 3.1 as different objects); nothing else shared.

Source independence: changed passages only: 6 passages compared with 1 file of 1 repository (the docstrings at the declarations named), none shared, the longest common run being the four words of a standard name; largest share Mitra–Romeo–Sangiovanni-Vincentelli, 14 of 15 locators; contents not compared again, the change adding, removing or reordering no layer, and the table of contents unread.

Research link: the headline 4.3 is the convergence theorem of Mitra–Romeo–Sangiovanni-Vincentelli (1985/1986) for logarithmic cooling, after Geman–Geman (1984), sharpened by Hajek (1988); Layers 1–2 are Dobrushin's (1956) and Isaacson–Madsen's (1976) theory of inhomogeneous chains. Rests on the README's references, not on a text read.

## Not verifiable

- Mitra–Romeo–Sangiovanni-Vincentelli, Memorandum UCB/ERL M85/23: all 14 locators, as in the previous reviews. None of them is in a changed sentence.
- Polyanskiy–Wu, Theorem 33.4, p. 630: as in the previous reviews. Not in a changed sentence.
- "Mathlib's `Kernel.IsReversible` and `Kernel.IsReversible.invariant` … were contributed to Mathlib by him": unchanged text; which of the file's two listed authors contributed these declarations was not checked in Mathlib's history.

## Source issues

- none

## For the human reviewers

- **Not tested.** The memorandum of Mitra, Romeo and Sangiovanni-Vincentelli carries 14 of the README's 15 locators and could not be read: wording, arrangement and every locator are unchecked against it.
- **Licence.** The README cites the memorandum as open on the Berkeley department's technical-report pages and Polyanskiy–Wu as open on the first author's pages (README, References); neither host could be classified here.
- **Scope.** The main source is a 1985 technical report; the README gives its published form as Advances in Applied Probability 18 (1986), 747–771, whose numbering it does not use.
- **Supplier.** MarkovChainMixing, the supplier of `d̄`, is now on main. `Suggested.lean` still carries a copy of its definition `tvBetweenStarts` (lines 30–31), identical to the original, because a roadmap's Lean file cannot be imported.
- **Licence.** The README invites implementers to reuse or adapt or4nge19/MCMC and or4nge19/SpinGlass, both Apache-2.0. `Suggested.lean` shares three short names with MCMC (`dobrushinCoeff`, `IsWeaklyErgodic`, `IsStronglyErgodic`), on kernels instead of matrices, with different bodies and binders; the README now says so.
