# Review of FastPhasesAndAdiabaticInvariants (pull request #10037 at 966bf7a)
**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement was recomputed by hand (the corrector identities of §§1.1, 1.2 and 2.1, the Liouville identity and the Pfaffian of §§3.1 and 3.2, the Lie-series order count of §4.2, the oscillator identity of §4.3, the gyro-averages of §§5.1 and 5.2), the numerical Checks were recomputed, and each Lean statement was compared with its prose. There are two small corrections and no format note, none blocking, and one question for the author. None of the five cited texts could be read legally, so every source locator is unverified; that, and the reuse question for the author's own repository, are left to the human reviewers.

## C01 — The value `0.808` in the second Check of §5.2 is `0.809`

A reader who recomputes the Check gets a different third digit and cannot tell whether the limit system or the number is off. For `B = (−xz, −yz, 3/2 + z²)`, the initial point `(0.3, 0, 0.1)`, the velocity `(0.6, 0, 0.5)` and `T = 1`, integrating both systems with a fourth-order Runge–Kutta scheme at `400/ε` and again at `1600/ε` steps, the largest `|x − y|/ε` over `[0, 1]` is `0.80936`, `0.80926` and `0.80921` for `ε = 0.04`, `0.02` and `0.01` (line 449). The other numbers of the README came out as printed (table below). Replace `0.808` by `0.809`, or say on which grid of times the maximum is taken if a coarser one is meant.

## C02 — SymplecticGeometry/IntegrableSystems is listed as a downstream consumer, but uses nothing from this roadmap

Under "Downstream consumers" (line 462) the bullet reads as if IntegrableSystems took §4.1 as an input, while the Summary and the Scope section say the opposite direction: it constructs the action–angle variables in which Layer 4 is written. Its README on main does not mention adiabatic invariants or slowly varying parameters. Say what is meant as a comparison ("the action variables of SymplecticGeometry/IntegrableSystems §§2.4 and 2.5 are the `I` of §4.1"), or move the sentence to the Scope bullet on action–angle variables.

## Questions for the author

- §4.1 is stated for a Hamiltonian already of the form `h(λ, I) + εk(ε, λ, I, θ)`, and the Scope section says the passage to this form from `E(p, q, λ)` (Arnold–Kozlov–Neishtadt, Proposition 6.3) is not treated. The first downstream bullet names the adiabatic invariants of trapped particles as a use of §4.1; for the motion along a field line with the energy `u²/2 + μ|B|` of §5.2 that use needs exactly this passage, for a well that is not the harmonic oscillator, and SymplecticGeometry/IntegrableSystems §§2.4 and 2.5 state action–angle coordinates for one fixed system. Is a target for the parameter-dependent change of variables (smooth in `λ`, with the Hamiltonian `h + εk` as its result) intended here, or in a named roadmap? I could not decide whether IntegrableSystems §3.2 is meant to cover it; nothing there mentions a slow parameter.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 averaging theorem | corrector `u`; Checks 1, 2, 4 | `(x+εu)' = εF + O(ε²)`; error/ε = 1.1348, 1.1402, 1.1452; `x² = 2ε sin θ`; `x−y = ε²t` | holds; Lean matches prose | none |
| 1.2 circle action | plane rotations, `F = z`, `F` const, `ψ = z₁`; large ε | `(ψ − εm/Ω)' = G(ψ) − εD(m/Ω)·F`; `ψ' = 2ψ` exactly; mean of `z·c` is 0 | holds, fixed point included | none |
| 2.1 elimination | `x' = εa(λ)cos θ`; `N = 0`; `Ω` with a zero | `X' = −ε³a''cos θ`; `N = 0` trivial with `u = 0`; `x∂_θu₁ = −cos θ` unsolvable at `x = 0` | holds | none |
| 2.2 order `N` | `θ(0) = π/2`; `F = 1+ε`, `u = 0`; `f = sin θ + x cos θ` | `x − ε sin θ = x(0) − ε`; remainder `ε²`, `y − x = εT`; `F₂ = −1/2` | holds; Gronwall gives `ε^{N+1}/ε` | none |
| 3.1 Liouville | `A = (p,0)`; `(r²/2,0)` with `H = r²/2`, `H = θ`; `A = (tr²/2,0)`; `ι` empty | `ω₁₂ = −1`; `√det = r`, `div V = 1/r²`, `div(rV) = 0`; `r − r = 0`; `0 + 0 = 0` | holds | none |
| 3.2 `𝐀 + u𝐛` | Pfaffian; `𝐀 = (0,Bx,0)`; `𝐀 = 0` | `Pf = −𝐛·𝐁*`; `det = B²`; `det = u²(𝐛·curl 𝐛)²`; `X' = u𝐛 + μ𝐛×∇B/B` | holds; curl sign pinned by Check 2 | none |
| 4.1 action | `h = I²/2`, `k = sin θ`; `k` free of `θ` | `I² = −2ε sin θ`, reaches `√(2ε)`; `I' = 0` | holds as §1.1 with `(λ, I)` slow | none |
| 4.2 every order | `h = I`, `k = a(λ) sin θ`; `k = 0` near `λ` | `(I + εa sin θ)' = ε²a' sin θ`; `S₁ = 0` near `λ`, so `w = 0` | holds; vanishing clause as in Lean | none |
| 4.3 oscillator | identity; `Tau Ceti` action at mass 1; transition `1 → 2` | `J' = −a(xx')'`, `|xx'| ≤ J`; `(x'²+w²x²)/(2w)`; `2.26e−3`, `8.52e−5`, `9.33e−7`; max `0.0220`, `0.0094`, `0.0047` | holds | none |
| 5.1 `|v_⊥|²/(2|B|)` | gyro-average; README field; `B = (0,0,3/2+z²)` | mean `= −u|v_⊥|² div B/(2|B|²)`; `0.012684`, `0.012439`, `0.012315`; change `−0.022431` | holds | none |
| 5.2 field line | means of `ψ = (x, v·b, μ)`; energy; README field | `(v·b)b`, `(|v_⊥|²/2) div b = −μ b·∇|B|`; `|u| ≤ R`; `0.80936`, `0.80926`, `0.80921` | holds; printed `0.808` | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| (none) | no `*Needs:*` line cites another roadmap | | | the Needs are Mathlib declarations, Tau Ceti modules and this roadmap's own sections |

- Source locators checked against the text: 0 of about 34 (none of the five texts is legally readable here).
- Library declarations opened at the pin: `PeriodicAveraging.mean` (`TauCeti/Analysis/ODE/PeriodicAveraging/Mean.lean`), `centeredPrimitive` and `eq_centeredPrimitive_of_hasDerivAt` (`.../Primitive.lean`), `Convex.contDiffOn_parametric_primitive`, `mem_odeMaximalInterval_of_isCompact_of_mapsTo_Ico`, `oscillatorAction`, `oscillatorHamiltonian`, `oscillatorActionAngle`, `poissonBracket_jacobi`, `extendedHamiltonian`, `contDiff_det`, Mathlib `dist_le_of_approx_trajectories_ODE_of_mem`; the Riemannian `curl` of Tau Ceti is not the coordinate curl declared here.
- Cross-roadmap citations resolved: PeriodicAveragingForODEs Layer 1 and its scope sentence on higher orders; SymplecticGeometry/IntegrableSystems §§2.4, 2.5, 3.1–3.3; SymplecticGeometry/HamiltonianReduction (moment maps). All exist on main; none is a `*Needs:*` edge.
- Automatic checks: all passed. Dependency check: `depcheck: 169 roadmaps, 1166 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the folder.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and no error; the one-tactic probe (`rfl`, `simp`) closes none of the 12 theorems; `lagrangeMatrix` does not carry `[Fintype ι]`, which its type does not use.
- Headline theorems (§§1.1, 1.2, 2.2, 4.1, 4.2, 5.1, 5.2): all stated in `Suggested.lean`; nothing is declared not statable.
- Downstream use: averaging theorem (§1.1), 5 clauses: system → `FastPhaseSystem`; mean → Tau Ceti `PeriodicAveraging.mean`; compact `K` → hypothesis; existence → Tau Ceti `Analysis/ODE/Maximal`; bound → Mathlib Gronwall. Adiabatic invariance (§4.1), 3 clauses: Hamiltonian in action–angle form → `SlowHamiltonian`; `[0,T] × K ⊆ D` → hypothesis; bound → §1.1; the passage from `E(p, q, λ)` is outside the statement (question above). Fast rotation (§§5.1, 5.2), 4 clauses: equations → `IsFastRotation`; `div B = 0` → trace of `fderiv`; invariant → `transverseAction`; limit system → §1.2.
- Filed text: none found.

Overlap check: read PeriodicAveragingForODEs, SymplecticGeometry/IntegrableSystems, PeriodAndActionIntegralsOfPotentialWells, LinearFlowsOnToriAndSmallDivisors; nothing shared (the first owns a given period at first order and excludes higher orders, the third and fourth name adiabatic invariance and averaging with a fast time as not theirs).

Source independence: 0 passages compared with 0 sources, since no cited text could be read; largest share Arnold–Kozlov–Neishtadt, about 18 of 34 locators; contents not compared with the text (its Chapter 6 was not readable).

Research link: the headline targets are the single-frequency averaging theorem and the adiabatic invariance of the action and of the magnetic moment as in Arnold–Kozlov–Neishtadt (2006, §§6.1, 6.4), and Layer 3 is the phase-space Lagrangian of Cary–Brizard (2009) for guiding-centre theory; this rests on the README's citations, not on texts read.

Scope: mainstream mathematics — averaging and adiabatic invariants: Arnold–Kozlov–Neishtadt (Springer, Encyclopaedia of Mathematical Sciences, 2006), Sanders–Verhulst–Murdock (Springer, Applied Mathematical Sciences, 2007), Arnold (Springer, Graduate Texts in Mathematics, 1989), Cary–Brizard (Reviews of Modern Physics 81, 2009); venues verified from Crossref records. The author's repository carries no target.

## Filed text

Filed text: none found.

## Not verifiable

- Arnold–Kozlov–Neishtadt (Theorems 6.1, 6.2, 6.29, 6.30, 6.32, Corollary 6.6, Propositions 6.3, 6.4, Remark 6.23, Examples 6.25, 6.28, (6.73), §§6.1.2, 6.4.5 and their pages): Springer, paywalled; no legal copy found.
- Sanders–Verhulst–Murdock (Theorems 2.8.1, 2.9.2, 7.8.4, 7.9.3, Lemmas 2.9.1, 7.9.1, §7.8.1 and their pages): Springer, paywalled.
- Arnold, *Mathematical Methods*, §52, pp. 294–300: Springer, paywalled.
- Cary–Brizard, (2.23)–(2.25), (2.39), (3.48)–(3.49), pp. 699, 700, 706: the publisher's page refuses the request and no open version was found.
- Northrop, pp. 41–44: no legal copy found.
- That §1.2 in its stated form (fixed points allowed, every `ε > 0`) appears in a source: the README derives it and attributes only the free case to Arnold–Kozlov–Neishtadt; the derivation was checked here and holds.
- Ownership against the open pull requests was checked by search for adiabatic invariants, the magnetic moment and Lagrangians linear in the velocities; the search for "averaging theorem" over the open heads failed in the tool and was made on main only.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the locators (Arnold–Kozlov–Neishtadt, about 18 of 34) could not be read, nor could any other cited text; wording and arrangement were not compared with any source.
- Licence: the README's "Prior formalization" names lean-plasma (Braams, Apache 2.0), a repository of the pull request's author; `Suggested.lean` was not compared with it.
