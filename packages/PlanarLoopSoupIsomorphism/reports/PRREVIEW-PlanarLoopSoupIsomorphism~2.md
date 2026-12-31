# Review of PlanarLoopSoupIsomorphism (pull request #10655 at 3c32eed)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduced no new problem. The disk density of smooth tests is now taken from the pinned Tau Ceti theorem instead of being scheduled again, and I confirmed by elaboration that this theorem gives exactly the density hypothesis the Gaussian extension of §3.1 asks for. There are no small corrections and three format notes, none blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The README still writes its mathematics in TeX outside code spans.

Throughout `TauCetiRoadmap/PlanarLoopSoupIsomorphism/README.md`, from line 5 on (the new paragraph of §4.2 and the new sentences of the references included), dollar-delimited formulas and TeX commands would be Unicode mathematics or code spans, saying the same formulas.

## N02 — The acceptance test still imports another roadmap's module.

`TauCetiRoadmap/PlanarLoopSoupIsomorphism/Suggested.lean`, line 8, imports `TauCetiRoadmap.PlanarBrownianLoopSoup.Suggested`; the header is meant to hold Mathlib and `TauCeti.*` modules only. The module docstring now says why (the pinned Tau Ceti has no oriented loop space, which I confirmed), so a reader is no longer misled; the form the rule gives for a headline whose carrier is missing at the pins is to name it in the docstring as not statable.

## N03 — `smoothTests` is now a definition that no statement of the file uses.

With the admitted density statement gone, `smoothTests` (`Suggested.lean`, line 370) appears in no theorem; only the README's §4.2 and the supplier contracts mention it. It would either stay with a clause in its docstring saying that it only names the index set of the README's §4.2, or be described in prose in the README.

## Previous findings

- R01 — repaired: §4.2 now reads "Tau Ceti's `TestFunction.exists_seq_tendsto_eLpNorm_sub` gives the density in L²(𝔻) required by §3.1"; the supplier contracts list it; `smooth_dense` is no longer in `Suggested.lean`.
- N01 — not repaired: TeX delimiters remain throughout the README; written again as N01.
- N02 — partly repaired: the import of `TauCetiRoadmap.PlanarBrownianLoopSoup.Suggested` remains, now explained in the module docstring ("The pin lacks this carrier"); written again as N02.

## Verified sound

Notation as in the previous review: q is the real representative of the bridge mass on D, K = πq, I = B_D(q²;1,1), Z a standard normal.

| Statement | Instances tried | Left/construction computed | Right/required value computed | Result | Change |
|---|---|---|---|---|---|
| §4.2 density from the pinned theorem (replaces `smooth_dense`) | E = ℂ, F = ℝ, μ = area, Ω = unit disk, p = 2, n = ⊤; arbitrary f in L²(𝔻), ε > 0 | Sequence error → 0, so some term has error < ε; scratch proof elaborates, no error, no `sorry` | Exactly the quantifiers of `DenseTests` for `smoothTests` | Agrees; no extra hypothesis | R01 repaired |
| §4.2 approximants are tests | f = 1 on 𝔻, ε = 1; zero test; bump equal to 1 on radius r | Zero test: error √π > 1; bump: error ≤ √(π(1−r²)) < 1 once r² > 1 − 1/π ≈ 0.68 | Continuous, compact support ⇒ range compact ⇒ bounded, Borel | `Test` certificate holds | — |
| §4.2 `smoothTests` | 0; constant 1; bump whose closed support meets the unit circle | 0 admitted; 1 has support ℂ; third has tsupport ⊄ open disk | Admitted; excluded; excluded | Support condition is the open-set one, as the pinned structure's | N03 (form) |
| §3.1 `DenseTests`, `testField_extend_of_dense` as used by §4.2 | S = `smoothTests` on the disk; covariance πq against unit-log G | πq(0,1/3) = log 3; diagonal 0 on both sides | G(0,1/3) = log 3; chosen diagonal 0 | Hypothesis `hv` is the smooth-test covariance in the disk | — |
| §4.2 `leJan_disk_all` (uses the kernel identity cited by the changed text) | K = G = πq, θ = 1/2 | Soup: B(G²)/(2π²) | Field: 2·B(G²)/(2π)² = B(G²)/(2π²) | Equal; coefficient 1/2 would differ by π² | — |
| References: Wick-square covariance 2K² | Constant K = k on a set of area 1, f = g = 1 | W(1) = k(Z²−1), variance 2k² | 2B(K²;1,1) = 2k²; the source's power 4 gives k⁴ | 2K² correct; the two differ unless k² = 2 | — |
| References: variance carries θ | θ = 1/2, f = g = 1 | Poisson variance θ∫A² dΛ = I/2 | `occupation_covariance`: θ·I = I/2; without θ: I | README agrees with §2.1 | — |
| References: sign of the log Laplace transform | A = a > 0 on loops of total mass m | log E e^(−X) = θm(e^(−a) + a − 1) ≥ 0 | Jensen: E e^(−X) ≥ e^(−E X) = 1; §2.2 at t = −1 gives the same series | Plus sign forced | — |
| References: clock conversion to generator Δ/2 | Duration t under generator Δ | E‖B_t‖² = 4t | Standard motion: 2s, so s = 2t; factor √2 would give 2√2·t | Duration doubles | — |

Statements the diff does not touch stand as in the previous review, of `f0a15d4`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 | no other roadmap (own §§1.2, 3.1–3.2, 4.1 and pinned Tau Ceti) | — | — | The changed Needs line names only this roadmap's sections and the pinned density theorem, opened at the pin. |

- Source locators checked against the text: 6 (LJ v3: start of §9 and Wick powers, printed pp. 35–36; variance and exponent before Theorem 26, p. 38; Theorem 26, p. 38; Corollary 27, p. 39. ALS v1: §3.4, p. 12; footnote 2, p. 13; Proposition 3.7, p. 15).
- Library declarations opened at the pin: `TestFunction.exists_seq_tendsto_eLpNorm_sub` (`TauCeti/Analysis/Distribution/TestFunction/Lp.lean`), `TestFunction` (`Mathlib/Analysis/Distribution/TestFunction.lean`); the commit in the README's link is the pinned Tau Ceti commit; no loop-soup carrier exists in the pinned Tau Ceti.
- Cross-roadmap citations resolved: the five roadmaps the README names (PlanarBrownianLoopSoup, PlanarGaussianFreeField, ShotNoiseAndCampbellTheorem, StochasticCalculus, WienerChaosAndMalliavinCalculus) are on main; PlanarGaussianFreeField §2.1 states `test_cov` and §1.2 `green_disk`.
- Elaboration: `Suggested.lean` elaborates with 28 `sorry` warnings and nothing else; the scratch derivation of `DenseTests (ball 0 1) (smoothTests (ball 0 1))` from the pinned theorem elaborates with no message.
- Automatic checks: the dependency check gives `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`; the section check gives `sections: 0 finding(s) against 4c65d8f2458d`; no supplier gap; no change outside the folder; no fingerprint change; `core = true` with topic `math.PR`.
- Pull request's text: title and description agree with this head (28 admitted targets, the density taken from Tau Ceti, the prototype import stated).
- Overlap check: read PlanarBrownianLoopSoup, PlanarGaussianFreeField, BrownianSnakeExcursions (main) and AndersonWeakDisorder, PositiveSelfSimilarMarkovProcesses, SelbergClassZeros (open); PlanarBrownianLoopSoup owns loops, clock and soup law, PlanarGaussianFreeField the distribution-valued field; nothing else shared.
- Filed text: none found.

Source independence: changed passages only; 6 passages compared with 2 sources (LJ, ALS) and the docstring of the pinned density theorem, none shared; largest share LJ as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Le Jan (2010) connects Markov-loop occupation to Gaussian squares and renormalized fields. Aru–Lupu–Sepúlveda (2020) use continuum loop-soup/GFF isomorphisms in their study of first-passage sets and loop clusters; their Proposition 3.7 is the planar comparison. This rests on the cited articles, not a conjectured consumer.

Scope: mainstream mathematics — probability; Le Jan, Annals of Probability 38(3) (2010), and Aru–Lupu–Sepúlveda, Communications in Mathematical Physics 375 (2020), verified through journal metadata and bibliography. Source authors differ from igor-kortchemski. Brownian, Gaussian and Poisson APIs supply the first layer; the refereed first-passage-set literature uses the comparison.

## Filed text

Filed text: none found.

## Not verifiable

- Nothing in the changed passages remained unread. The published versions' numbering was not compared with the arXiv versions the README cites explicitly.

Automatic checks set aside as false positives: the report that the backticked name `test_cov` is not declared in this roadmap's Lean file; the README (Scope and ownership) cites it as PlanarGaussianFreeField's declaration, whose §2.1 states it.

## Source issues

- **Error** in LJ, arXiv:0802.2478v3, at §9, printed p. 36, Wick-power covariance: the source says the covariance of nth Wick powers is the integral against the 2n-th power of G, with that exponent in the integrability condition; it should be n! times the integral against the nth power; affects a stated result.
- **Misprint** in LJ, arXiv:0802.2478v3, at §9, printed p. 38, variance immediately before Theorem 26: the source says the second moment of the centered occupation at intensity α is the trace of the squared operator; it should be α times that trace; affects a stated result.
- **Misprint** in LJ, arXiv:0802.2478v3, at §9, printed p. 38, exponential identity immediately before Theorem 26: the source says the compensated Laplace transform has exponent minus α times the compensated integral; it should be plus α times it; affects the proof.
- **Misprint** in ALS, arXiv:1805.09204v1, at §3.4, footnote 2, printed p. 13: the source says passing between its clock and the standard one divides time by √2; it should be a factor 2, standard durations being twice those of generator Δ; affects nothing.

## For the human reviewers

- none
