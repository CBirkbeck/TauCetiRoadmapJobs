# Review of CouplingFromThePast (pull request #2793 at abda951)

**Verdict:** accepted

**Summary.** Accepted: no finding. The only change since the previous review is the paragraph on related formal work in the scope section; both repositories it names were opened at the files it cites, and its account of them is right except for one attribution (C03). The two small corrections of the previous review were not taken up and are repeated (C01, C02), so there are three small corrections and no format note, none blocking. One point is left to the human reviewers (the 1996 paper of Propp and Wilson could not be read); the two public formalisations share no name, binder or statement with `Suggested.lean`.

## C01 — Example 22.8 of Levin–Peres gives the kernel of the walk on `{0, …, n}`, not the update that moves every state in the same direction

In the Examples of Layer 3 (`TauCetiRoadmap/CouplingFromThePast/README.md`, lines 345–347) the locator "(LPW, Example 22.8, p. 308)" follows the words "with the update that moves every state in the same direction", so a reader looks there for the update. Example 22.8 states the kernel (up with probability `p`, down with `1 − p`, moves outside the interval suppressed) and proves monotonicity by comparing `Pf(x)` with `Pf(y)`; it constructs no update. The simultaneous update appears, for the symmetric walk only, in Example 22.1 on p. 305.

Smallest change: attach the locator to the walk ("the walk … staying put at the ends (LPW, Example 22.8, p. 308), with the update that moves every state in the same direction"), or add that the update is this roadmap's.

## C02 — The constant `ℓ` of 3.2 is one less than the `ℓ` of the theorem it cites, and the text does not say so

In 3.2 (lines 306–309) the bound `P(T > t) ≤ ℓ d̄(t)` with `ℓ = Order.height ⊤` is credited to "LPW, Theorem 22.26, p. 319". There `ℓ` is the length of the longest totally ordered subset; read as a number of elements this is `3` on `{1, 2, 3}`, where `Order.height ⊤ = 2`, and the README's own Check (lines 333–335) notes that with `3` the bound would not be the equality `2^(1 − t) = 2 · 2^(−t)`. The sharper constant is correct and is what the cited proof gives (its last step bounds by `max h − min h`), and the route in 3.2 proves it; but a reader comparing the statement with the source finds constants that differ by one with no remark.

Smallest change: one clause at the citation, for example "(LPW state the bound with the number of elements of a longest chain; the proof gives the number of strict steps, used here)".

## C03 — `hasLipRep_of_contraction` does not state almost-sure convergence of the backward iterates

In the paragraph on related formal work (lines 401–405) the README says that FormalizeSampling proves, "for maps contracting uniformly in a Euclidean distance, that they converge almost surely (`hasLipRep_of_contraction`)". A reader who opens that declaration finds another conclusion: `HasLipRep K`, the existence of a probability space and a jointly measurable map `G` with `G(y, ·)` of law `K y` and `G` 1-Lipschitz in `y` for every `ω` (the definition is in `FormalizeSampling/Samplers/RGOCouplingPi.lean`). The almost-sure convergence of `bw H y n 0 ω` is a step inside its proof (a local `have`, not a declaration), and the theorem also assumes a finite first moment of `|H(0, 0, ω)|` and invariance of each `K y`, besides the contraction.

Smallest change: "and, for maps contracting uniformly in a Euclidean distance with a first-moment bound, obtains from the almost-sure limit of the backward iterates a pathwise 1-Lipschitz representation of the kernel (`hasLipRep_of_contraction`)". The conclusion drawn in the README (no coalescence time, no finite-state exactness theorem there) stands.

## Previous findings

- C01 (previous review) — not repaired: lines 345–347 still read "with the update that moves every state in the same direction (LPW, Example 22.8, p. 308)". Repeated as C01.
- C02 (previous review) — not repaired: lines 306–309 still credit `ℓ = Order.height ⊤` to "LPW, Theorem 22.26, p. 319" with no remark on the constant. Repeated as C02.

The previous review had no finding (no R-numbered remark).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.2 `map_backwardMap_apply` (cited by the new paragraph) | walk on `{1,2,3}`, fair coin, `t = 2`, `x = 1` | `F_2(1)`: uu→3, du→1, ud→2, dd→1, law `(1/2,1/4,1/4)`; `κ²(1,·) = ½(½,½,0)+½(½,0,½) = (1/2,1/4,1/4)` | true | none |
| "contains the forward one-point law" (`map_eq_trajMeasure_of_iIndepFun`) | `ξ 0 ≡ 1`, `ξ(k+1) = F(ξ k)(w k)`, same walk | `ξ_2 = G_2(1)`, law `(1/2,1/4,1/4)` = time-2 marginal of the chain from `dirac 1`; one trajectory, no map `S → S` | claim holds | none |
| `bw` is the backward composition | `n = 2` in the recursion `bw (n+1) x ω = H y (bw n x (shift ω)) (ω 0)` | `bw 2 x ω = H(H(x, ω₁), ω₀)`, the order of `F_2 = f(·,U₀) ∘ f(·,U₁)` | claim holds | none |
| `map_bw_prod` "keeps an invariant law" | statement read | hypothesis `(μ ⊗ P₀).map H_y = μ`, conclusion `(μ ⊗ P₀^ℕ).map (bw n) = μ` for all `n` | claim holds | none |
| `hasLipRep_of_contraction` "converge almost surely" | statement and proof read | conclusion `HasLipRep K`; convergence only as a local step; extra hypotheses: first moment, invariance | attribution imprecise | C03 |

The rows for the untouched statements stand as in the previous review, of `aa8fbf5`.

- External files opened: 3 (`MCMC/ToMathlib/Probability/Kernel/RandomMap.lean` of `or4nge19/MCMC`; `FormalizeSampling/Samplers/RGOCouplingChainPi.lean` and `RGOCouplingPi.lean` of `hendrydong/FormalizeSampling`); the four declaration names and both paths in the paragraph exist; the first repository's owner is Matteo Cipollina.
- Reuse: the 18 declarations of `Suggested.lean` compared with those files: no shared name, binder list or statement (`backwardMap f u t x` against `bw H y n x ω` with a shift of the noise; kernel-power marginal against a trajectory-measure identity).
- Cross-roadmap citations resolved again, now on main: MarkovChainMixing 1.1, 1.2, 1.3, 4.1 and its scope sentence (README line 733); MarkovChainsAndRenewal 0.4 and 3.4. The three copied definitions still agree with MarkovChainMixing's `Suggested.lean` body for body.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` (unchanged since `aa8fbf5`) elaborates with 11 `sorry` warnings and nothing else; no `set_option`, single `import Mathlib`.
- Automatic checks: all passed. No file changed outside the folder.
- Pull request text against this head: no sentence contradicted; "No outside formalization was used" agrees with the new paragraph. The change adds no layer, statement or supplier.
- Source locators: none in the changed passage; the 14 into LPW stand as read in the previous review.

Overlap check: read MarkovChainMixing, MarkovChainsAndRenewal, PoissonApproximation (main), GlauberDynamicsOfTheIsingModel, RandomWalkFluctuationTheory, HittingAndCoverTimes, MarkovChainMonteCarloGuarantees, SimulatedAnnealing (open) as in the previous review, the first two again at main; shared objects: `d`, `d̄`, the mixing time and the coupling characterization of total variation, owner MarkovChainMixing (cited, definitions copied and marked); uniform samplers of kernels, owner MarkovChainsAndRenewal (cited); nothing else shared.

Source independence: changed passages only; 1 passage compared with 2 public formalisations' module docstrings, none shared; largest share LPW, 14 of 14 locators; contents not compared again (the change adds, removes and reorders no layer). Propp–Wilson 1996 could not be read; it carries no locator.

Research link: The headline is the exactness theorem of Propp and Wilson (1996), with their bound `P(T > t) ≤ ℓ d̄(t)` (LPW Theorem 22.26, attributed there to Propp–Wilson 1996, Theorem 5); exposition in Levin–Peres 2017, Chapter 25. Rests on the README's references and on LPW as read.

## Not verifiable

- J. G. Propp and D. B. Wilson, *Random Structures and Algorithms* 9 (1996): the publisher's page refused access and no legal copy was found; the README cites it without locator, by Levin–Peres's attribution, which was read.

## Source issues

- none

## For the human reviewers

- **Licence / not tested.** Every locator is into one textbook, Levin–Peres 2nd ed., read from D. Levin's page; its Chapter 25 carries its own copyright line (Propp and Wilson, 2008). The 1996 primary paper was not read. No reuse of wording, tables or examples was found.
- **Licence.** The README (lines 394–406) names two public Lean repositories, `or4nge19/MCMC` and `hendrydong/FormalizeSampling`, both Apache-2.0, and says nothing is taken from them; comparison of `Suggested.lean` with the cited files found no shared name or statement.
