# Review of OpenTightBindingChain (pull request #5258 at 7ac5922)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 82 lines changed since `b271185`: all eight remarks of the previous review are repaired, the four new statements (the unit norm and eigenvalue equation of the fundamental mode, its position variance `a²/4` at `N = 2`, and `maxCurrent = |a t| · λ₁(P_N)`) were recomputed and are true, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and one format note, none blocking; the main one is that the new Conventions sentence calls the top energy level of `H` a "bandwidth". The scope questions left to the human reviewers by the previous review stand.

## C01 — The Conventions call `2 |t| cos (π / (N + 1))` "the bandwidth … of the top level of `H`"; it is the energy of the top level, and the bandwidth is twice that

A reader who takes "bandwidth" in its usual sense (the width of the spectrum) gets a factor 2 wrong. In the Conventions, "Velocity and step time" (line 13), the new sentence says `hoppingEnergyScale` "is `ħ / 2` times the bandwidth `2 |t| cos (π / (N + 1))` of the top level of `H`". By 1.2 the spectrum of `H` is `−2 t cos (π j / (N + 1))`, `j = 1, …, N`; it runs from `−2 |t| cos (π / (N + 1))` to `2 |t| cos (π / (N + 1))`, so its width is `4 |t| cos (π / (N + 1))`, and `2 |t| cos (π / (N + 1))` is the largest eigenvalue (at `N = 2`, `t = 1`: levels `−1, 1`, width `2`, top level `1`). The definition and 2.4 are unaffected. Write "is `ħ / 2` times the largest eigenvalue `2 |t| cos (π / (N + 1))` of `H` (half its bandwidth)".

## C02 — The description does not list the targets this head adds

The description's Layer 1 and Layer 2 bullets end at `2 cos (π / 5) = φ` and "the step-time convention", and its supplier sentence names only `pathSinVec` and `adjMatrix_pathGraph_mulVec_pathSinVec`. This head adds 1.4 (`norm_modeOneState`, `openHamiltonian_mulVec_modeOneState`, `variance_positionOp_modeOneState_two`) and 2.5 (`maxCurrent_eq_abs_mul_largestEigenvalue`), which uses Tau Ceti `SimpleGraph.largestEigenvalue_pathGraph`. Add the four names to the two bullets and the lemma to the supplier sentence.

## C03 — The eigenvalue equation of the fundamental mode holds without `1 ≤ N`

In 1.4 (line 38) and in `openHamiltonian_mulVec_modeOneState` the hypothesis `1 ≤ N` is carried by both statements, but only the norm needs it: at `N = 0` both sides of the eigenvalue equation are the empty vector (a scratch instance at `N = 0` closes with `ext i; exact i.elim0`), and for every `N` it is 1.2 at `j = 1` scaled by the inverse norm. The hypothesis could be dropped from the second statement, or the text could say that it is kept only for uniformity with the norm.

## N01 — The need of 1.4 for the non-vanishing of the sine vector is not listed

`‖modeOneState N‖ = 1` rests on `pathSinVec N 1 ≠ 0` for `1 ≤ N`, which is Tau Ceti `TauCeti.pathSinVec_ne_zero` (`TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`); the `*Needs:*` line of 1.4 (line 40) and the supplier contract could name it.

## Previous findings

The previous review, of `b271185`, had no finding; its small corrections and format notes are accounted for here.

- C01 — repaired: 1.1, 1.3, 2.3 and 2.4 each say "Sanity check: …" in the README and "(sanity check)" in their docstrings.
- C02 — repaired: 2.5 states `maxCurrent t a N = |a * t| * (SimpleGraph.pathGraph N).largestEigenvalue` under `[Nonempty (Fin N)]`; the scope section says the bound on `|⟨J⟩|` "is owned by no Tau Ceti roadmap".
- C03 — repaired: 1.4 states the norm, the eigenvalue equation and the variance `a ^ 2 / 4` at `N = 2`, with the Check at `N = 0` (see C03 above for one unneeded hypothesis).
- C04 — repaired: the summary reads "and, for `n ≥ 1`, with equality exactly at the speed limit".
- C05 — repaired: the description names the three companions and Layer 5 of `TightBindingAlphaModel`, and says "Each of the four new roadmaps rests only on Mathlib, Tau Ceti `main` and the merged `GraphSpectra`".
- N01 — repaired: the Conventions say the convention "is this roadmap's own" and what `ħ / (2 τ)` stands for; the repair introduced the word "bandwidth" (C01 above).
- N02 — repaired: `SimpleGraph.adjSpectrum_pathGraph`, §2.6, `TauCeti.pathSinVec`, `CondensedMatter.TightBindingChain.maxCurrent` and `…abs_expectation_current_le` carry their namespaces.
- N03 — repaired: the Conventions say positions are "measured from one site before the chain" and compare with physlib's entries `a i`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.4 `‖modeOneState N‖ = 1`, `1 ≤ N` | `N = 0, 1, 2` | `N=0`: empty vector, norm `0`; `N=1`: `(sin(π/2)) = (1)`; `N=2`: `(√3/2, √3/2)/√(3/2) = (1/√2, 1/√2)`, norm `1` | true; hypothesis needed; scratch proof via `pathSinVec_ne_zero` closes | N01 |
| 1.4 eigenvalue equation | `N = 0`; `N = 2` | `N=0`: empty = empty; `N=2`: `H v = −t·(1/√2, 1/√2)`, `−2t cos(π/3) = −t` | true for every `N` | C03 |
| 1.4 variance at `N = 2` | `a = 0`; general `a` | `X = diag(a, 2a)`; `⟨X⟩ = 3a/2`; `⟨X²⟩ = (a² + 4a²)/2 = 5a²/2`; `5a²/2 − 9a²/4 = a²/4`; `a=0`: `0 = 0` | true; `simp` alone does not close it | none |
| 2.5 `maxCurrent = \|a t\| λ₁(P_N)` | `N = 0, 1, 2, 4` | `N=1`: `2\|at\|cos(π/2) = 0 = \|at\|·0`; `N=2`: `\|at\| = \|at\|·1`; `N=4`: `φ\|at\|` both; `N=0`: `−2\|at\|`, no instance | true; closes by `rw [SimpleGraph.largestEigenvalue_pathGraph, maxCurrent]; ring`, the comparison it stands for | none |
| Conventions: `stepTimeEnergyCost`, `hoppingEnergyScale` | `τ ≠ 0`; `N = 2, t = 1` | `E τ = ħ/2` for `τ ≠ 0`; spectrum of `H` `{−1, 1}`: top level `1 = 2\|t\|cos(π/3)`, width `2` | definitions as intended; "bandwidth" is the wrong word | C01 |
| 2.4 sanity-check sentence | `t = 0`; `N = 1`; `N = 0, t ≠ 0` | `0 = 0`; `ħ/0 = 0 = ħ·0`; `ħ/(2·(−1/(2\|t\|))) = −ħ\|t\| = ħ\|t\|cos π` | true | none |
| Summary, saturation "for `n ≥ 1`" | `n = 0`; `n = 1` | `n=0`: `0 = 0` for all `v`; `n=1`: `\|a\|/c = \|a\|/v ⇔ v = c` | agrees with 3.2 | none |
| Layer 3 intro: `v` free, tied by 2.5 | — | 3.1, 3.2 unchanged; `maxCurrent` now equals `\|a t\| λ₁(P_N)` for `1 ≤ N` | consistent | none |

The rows of the untouched statements (1.1, 1.2, 1.3, 2.1–2.4, 3.1, 3.2) stand as in the previous review, of `b271185`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | GraphSpectra §2.6 (Tau Ceti `TauCeti.pathSinVec`, `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec`) | yes, on main and in `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean` | yes, for every `n, j : ℕ` | the norm also uses `TauCeti.pathSinVec_ne_zero` (N01) |
| 2.5 | GraphSpectra (Tau Ceti `SimpleGraph.largestEigenvalue_pathGraph`) | yes, same file: `∀ n [Nonempty (Fin n)], (pathGraph n).largestEigenvalue = 2 * cos (π / (n + 1))` | yes | same instance hypothesis as 2.5 |
| 2.5 | SpectralGraphBounds 1.1 (`SimpleGraph.largestEigenvalue`) | yes, on main; `TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.lean` | yes, defined on a nonempty vertex type | none |

Overlap check: read TightBindingAlphaModel, TightBindingCoherenceConstant, StaggeredMassBipartiteLattices, LatticeTransferMatrixZ2Gauge (open heads, scope sections), GraphSpectra, SpectralGraphBounds (main); chain operators, `modeOneState`, `maxCurrent`, `tauStep`: this roadmap (the open ones say so); path spectrum, `pathSinVec`: GraphSpectra; `largestEigenvalue`: SpectralGraphBounds 1.1; Dirac form and velocity band: TightBindingAlphaModel Layer 5. Nothing has two owners; the new names 1.4 and 2.5 occur in no other roadmap.

Dependency check output: `depcheck: 28 roadmaps, 123 edges, 0 problem(s)`; no UPWARD or CYCLE line.

Source independence: changed passages only: 3 passages (the Lieb–Robinson sentence of 3.2, the Conventions sentences, 1.4) compared with 1 source (Nachtergaele–Sims, arXiv v3) and the pinned `AdjSpectrum.lean`, none shared; largest share BH, 2 of 5 numbered locators; no layer added, removed or reordered, contents not compared again (BH paywalled, as before).

Research link: 1.2 is the adjacency spectrum of the path (Brouwer–Haemers 2012, §1.4.4); Layer 3 names Lieb–Robinson (1972) and Nachtergaele–Sims (2006) as the many-body analogue without using them; the consumer is the open roadmap TightBindingAlphaModel. Rests on the README; no refereed source for Layers 2–3 was found.

- Source locators checked against the text: 1 of 2 new ones. Nachtergaele–Sims Theorem 1 with eq. (4), and the commutator bound eq. (7), are at those numbers in arXiv:math-ph/0506030v3 (its text, lines 98–104 and 124–127); Lieb–Robinson §3, p. 253 not read.
- Library declarations opened at the pin: 4 (`SimpleGraph.largestEigenvalue_pathGraph`, `TauCeti.pathSinVec_ne_zero`, `SimpleGraph.adjMatrix_pathGraph_mulVec_pathSinVec` in `TauCeti/Combinatorics/SimpleGraph/PathGraph/AdjSpectrum.lean`; `SimpleGraph.largestEigenvalue` in `TauCeti/Combinatorics/SimpleGraph/AdjMatrix/Eigenvalues.lean`).
- Cross-roadmap citations resolved: GraphSpectra §2.6 (main), SpectralGraphBounds 1.1 (main), TightBindingAlphaModel §5.3 (open head: attainment at the maximal-current state, no bound for every state, as the scope bullet says). The consumer's citations of this roadmap (§1.3, §2.3, §3.1, Layers 1–2) keep their ids.
- Automatic checks: all passed; nothing outside the folder changes.
- Elaboration: `Suggested.lean` elaborates, 12 `sorry` warnings, no other message; the 25 elaborated signatures were compared with the README, none lost a binder.
- Probe on a scratch copy: 2.5 closes in one rewrite (it is the comparison with the library asked for earlier); the norm of 1.4 closes in three lines from `pathSinVec_ne_zero`; the variance of 1.4 does not close with `simp` and the definitions.

## Not verifiable

- Lieb–Robinson (1972), §3 (*Local Commutativity*), unnumbered Theorem, p. 253 (context sentence of 3.2): the DOI resolves only to a paywalled page; cited for context only, no statement rests on it.
- Brouwer–Haemers, §1.4.4, p. 9 (1.2): paywalled, as in the previous review; the locator agrees with GraphSpectra §2.6 on main.

## Source issues

- none

## For the human reviewers

- Scope: Layers 2 and 3 (step time, step-time energy cost, travel-time bound) are identities among closed-form reals with no refereed source; only 1.2 has one (BH §1.4.4). Lieb–Robinson and Nachtergaele–Sims are named for context, not used. Metadata topic `math.MP`.
- Scope: the only named consumer, the open roadmap TightBindingAlphaModel, describes its framework as new with no external source (its README, scope note and §3 source lines).
- Licence: `maxCurrent` agrees in name and body with `CondensedMatter.TightBindingChain.maxCurrent` in `leanprover-community/physlib` (`PhyslibAlpha/CondensedMatter/TightBindingChain/Current/SpeedLimit.lean`, Apache-2.0); `openHamiltonian` shares the name only. The README cites the file as prior work.
- Not tested: Brouwer–Haemers, the source of the two locators that carry a target, could not be read; wording and arrangement were not compared with it.
