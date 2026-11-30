# Review of SimulatedAnnealing (pull request #2709 at 9706ca8)

**Verdict:** needs changes

**Summary.** Changes are needed, on an incremental re-review of the 54 lines added since `90371a5` (the new account of prior formalization in the scope section). The claims it makes about what M. Cipollina's repositories prove were read at the cited commits and hold, with one exception: the paragraph says twice that those repositories contain nothing on inhomogeneous chains, while the MCMC repository, at the cited commit, defines inhomogeneous products with weak and strong ergodicity and proves two items of Layer 2 in matrix form. That is the one finding; there is also one small correction (the pull-request description) and one format note carried from before. No mathematical statement of the roadmap changed. The two cited sources still could not be read from a legal place, which is left to the human reviewers as before.

## R01 (P2) — The MCMC repository does treat inhomogeneous products and weak and strong ergodicity, so "None of them treats time-inhomogeneous chains" and "Not there: the products of 2.1" are false

The paragraph exists to say exactly what the earlier formalization covers; as written it denies prior work that is there, and it tells an implementer of Layer 2 that nothing can be reused. In the scope section, line 527: "None of them treats time-inhomogeneous chains: products of different kernels, weak or strong ergodicity, cooling schedules with a convergence theorem, or Hajek's theorem", and line 569: "Not there: the products of 2.1, …".

At commit 581afc0 of `main` (and at 41fb7c3 of `reversible-mh`), the file `MCMC/PF/LinearAlgebra/Matrix/PerronFrobenius/Ergodicity.lean`, imported by the root module `MCMC.lean`, has:

- `Matrix.forwardProd H p r`, the product `H (p + 1) ⋯ H (p + r)` of a sequence of matrices, by the same recursion as 2.1 (it is `P_(p+1, r)` in the notation here);
- `Matrix.forwardProd_isStochastic`, proved: products of stochastic matrices are stochastic, the first item of 2.1 in matrix form;
- `Matrix.IsWeaklyErgodic` (for every start, the difference of any two rows of the product tends to `0`; on a finite set this is `δ(P_(m,n)) → 0`, the definition of 2.2) and `Matrix.IsStronglyErgodic` (every row of every product tends to one vector);
- `Matrix.stronglyErgodic_implies_weaklyErgodic`, proved: the first half of the first item of 2.3;
- a criterion for weak ergodicity in ratio form through Birkhoff's contraction coefficient, stated with `sorry`.

The rest of the two sentences stands: I found no block criterion, no Isaacson–Madsen theorem, no cooling schedule with a convergence theorem and nothing on Hajek's theorem in the repositories named. The smallest repair: in the first sentence, say that MCMC defines inhomogeneous products of matrices and weak and strong ergodicity and proves that the products are stochastic and that strong ergodicity implies weak ergodicity, and that none of the repositories has the block criterion, the Isaacson–Madsen theorem, a convergence theorem for a cooling schedule or Hajek's theorem; add a bullet for the file with the four names; in "Not there", replace "the products of 2.1" by what of 2.1 is in fact absent (Chapman–Kolmogorov, the monotonicity of `n ↦ δ(P_(m,n))`). The sentence at line 495 ("parts of 1.1, 3.1 and 4.1") then also names 2.1 and 2.3.

## C01 — The pull-request description does not mention the prior formalization the README now records

The description's "Prior work" paragraph ends "No outside formalization was used", and says nothing of the repositories that the scope section now names as proving 1.2, 1.3 and parts of 1.1, 3.1 and 4.1 and as available for reuse. A reader of the description alone would conclude that no earlier formalization exists. One sentence there would do: that M. Cipollina's MCMC and SpinGlass repositories prove several statements of Layers 1, 3 and 4 (and, after R01, define the objects of Layer 2) in other settings, are recorded in the scope section, and that nothing was taken from them.

## N01 — Four lines are longer than 100 characters

Line 10 of `Suggested.lean` (111 characters) and lines 36, 411 and 490 of the README (106, 101 and 120 characters), as before. The added lines are all within the limit.

## Previous findings

- N01 — not repaired: line 10 of `Suggested.lean` and README lines 36, 411 and 490 are unchanged (N01 above, a format note). The previous report had no finding and no small correction.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| "Not there: the products of 2.1"; "None … products of different kernels, weak or strong ergodicity" | MCMC at 581afc0 and 41fb7c3, `Ergodicity.lean`; `H 1` constant at `a`, `H 2` the exchange | `forwardProd H 0 2 = H 1 * H 2`: constant at `b`, the value of the Check of 2.1; `forwardProd_isStochastic` and strong ⇒ weak proved | false | R01 |
| 1.2 "is" `Matrix.tvDist_contract` | statement read (lines 151–156); two-state kernel `p = 3/10`, `q = 1/10`, `μ` uniform, `ν = δ_a` | hypotheses: coordinate sums `1` only; half-`ℓ¹` of `μ − ν` is `1/2`, of images `3/10 = 3/5 · 1/2` | same inequality, matrix form | none |
| 1.3 "is" `Matrix.dobrushinCoeff_mul`, "applies `P` first" | statement read (lines 370–373); row `i` of `P * Q` is `Σ_k P i k Q k j`; README's three-state pair | `δ(P * Q) ≤ δ(P) δ(Q)` for stochastic `P`, `Q`; `P * Q` is `κη = η ∘ₖ κ`; example `0 ≤ 1 · 1` | same statement and order | none |
| 1.1 overlap formula from `Matrix.tvDist_eq_one_sub_sum_min`; "not stated" for the coefficient | rows `(7/10, 3/10)`, `(1/10, 9/10)`; search of the file for the formula of `δ` | half-`ℓ¹` `3/5`; `1 − (1/10 + 3/10) = 3/5`; the identity is for two vectors, used inside a proof for rows, no lemma for `δ` | true as described | none |
| 1.1 column minima from the Doeblin oscillation bound, "with `ν` a point mass it is the last item" | statement read (lines 83–86); `φ` an indicator, `c = 1`; same two-state kernel, `ν` the normalized column minima | `\|κ x A − κ y A\| ≤ 1 − α`, so `δ ≤ 1 − α`; minima `1/10`, `3/10`, `α = 2/5`, bound `3/5 = δ` | true | none |
| 3.1 derivative from `fderiv_gibbs_pmf_apply` at `H = βU`, direction `U` | statement read (lines 161–164); `U = (0, 1)` | library: `p(σ)(Σ p(τ) h τ − h σ)`; at `a`: `p_a p_b = e^(−β)/(1 + e^(−β))²`, the derivative of `1/(1 + e^(−β))` | same formula and sign | none |
| 4.1 reversibility from `isReversible_acceptReject_min_one_div`; "on the branch only" | statement and `acceptReject` read at 41fb7c3 (lines 83–85, 487–489); the file is absent at 581afc0; exchange proposal, `U = (0, 1)` | diagonal mass `q x x + 1 − Σ_w q x w a(x, w)` equals the staying mass of 4.1; rows `(1 − e^(−β), e^(−β))`, `(1, 0)`, the Check of 4.1 | true | none |

The diff changes no statement of the roadmap and no Lean declaration. The rows for the statements themselves (1.1–4.3 and the Summary headlines) stand as in the previous review, of `90371a5`.

- Source locators checked against the text: 0 into the two cited sources (the diff adds none; both texts remain unreadable, below). Repository locators of the added passage checked at the cited commits: 13 declarations in 7 files, all present with the statements described (`Matrix.tvDist`, `Matrix.dobrushinCoeff`, `tvDist_contract`, `dobrushinCoeff_mul`, `dobrushinCoeff_pow`, `tvDist_eq_one_sub_sum_min`, the scrambling statement with `sorry`, the Doeblin bound, `metropolisHastingsKernel` with its two theorems, the accept–reject theorem, `fderiv_gibbs_pmf_apply`, `NN.State.simulatedAnnealing` with `temperatureSchedule`).
- "The files these import contain no `sorry`": the 26 MCMC modules in the import closure of the three files were searched; the only occurrence is inside a commented-out block of `MCMC/PF/Combinatorics/Quiver/Path.lean`. Licences (Apache-2.0, both repositories) and the toolchain (Lean 4.34.1) as stated; 581afc0 is the head of `main` today.
- Library declarations opened at the pin: `Mathlib/Probability/Kernel/Invariance.lean` (header authors Kexing Ying, Matteo Cipollina).
- Cross-roadmap citations: none added or changed; the worker's resolver lists none missing.
- Dependency check: `depcheck: 41 roadmaps, 334 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; no file changed outside the folder. Elaboration: `Suggested.lean` elaborates with 8 `sorry` warnings and nothing else (file unchanged).
- Padding probe: not repeated, no declaration having been added or changed.
- Pull-request text: read against the head; no sentence contradicted; one omission (C01).

Overlap check: read MarkovChainMixing, MarkovChainsAndRenewal, LangevinAndHamiltonianMonteCarlo, MCMCAsymptoticVariance, LogSobolevForMarkovChains as in the previous review, the change adding no object and no citation; `d̄`, and so `δ(κ) = d̄(1)`, is owned by MarkovChainMixing 1.2, the Metropolis–Hastings kernel by MathematicalStatisticsFoundations 9.4, the total variation formula by MarkovChainsAndRenewal 3.5, all cited; nothing else shared.

Source independence: changed passages only: 7 passages compared with 7 files of 3 repositories (the docstrings at the declarations named), none shared, the README describing each statement in its own notation; largest share Mitra–Romeo–Sangiovanni-Vincentelli, 14 of 15 locators; contents not compared again, the change adding, removing or reordering no layer, and the table of contents unread.

Research link: the headline 4.3 is the convergence theorem of Mitra–Romeo–Sangiovanni-Vincentelli (1985/1986) for logarithmic cooling, after Geman–Geman (1984), sharpened by Hajek (1988); Layers 1–2 are Dobrushin's (1956) and Isaacson–Madsen's (1976) theory of inhomogeneous chains. Rests on the README's references, not on a text read.

## Not verifiable

- Mitra–Romeo–Sangiovanni-Vincentelli, Memorandum UCB/ERL M85/23: all 14 locators, as in the previous reviews. None of them is in a changed sentence.
- Polyanskiy–Wu, Theorem 33.4, p. 630: as in the previous reviews. Not in a changed sentence.
- "Mathlib's `Kernel.IsReversible` and `Kernel.IsReversible.invariant` … were contributed to Mathlib by him": the pinned file lists Kexing Ying and Matteo Cipollina as authors; which of the two contributed these declarations was not checked in Mathlib's history.
- The NeuralNetworks repository was read at its default branch (the README gives no commit): it defines `simulatedAnnealing` in the namespace `HopfieldState`; the names the README quotes are those of HopfieldNet.

## Source issues

- none

## For the human reviewers

- **Not tested.** The memorandum of Mitra, Romeo and Sangiovanni-Vincentelli carries 14 of the README's 15 locators and could not be read: wording, arrangement and every locator are unchecked against it.
- **Licence.** The README cites the memorandum as open on the Berkeley department's technical-report pages and Polyanskiy–Wu as open on the first author's pages (README, References); neither host could be classified here.
- **Scope.** The main source is a 1985 technical report; the README gives its published form as Advances in Applied Probability 18 (1986), 747–771, whose numbering it does not use.
- **Merge order.** This roadmap depends on MarkovChainMixing, still an open pull request by the same author and not yet in the merge order; `Suggested.lean` carries a copy of its definition `tvBetweenStarts` (lines 28–31) because that file cannot be imported.
- **Licence.** The README (line 497) invites implementers to reuse or adapt or4nge19/MCMC and or4nge19/SpinGlass, both Apache-2.0. `Suggested.lean` shares three short names with MCMC (`dobrushinCoeff`, `IsWeaklyErgodic`, `IsStronglyErgodic`), on kernels instead of matrices, with different bodies and binders.
