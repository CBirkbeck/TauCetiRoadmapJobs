# Review of NonordinaryCMSpecialValues (pull request #5337 at 1edf8c5)

**Verdict:** accepted

**Summary.** An incremental re-review of the 28 lines changed since `7c3a59e`, all of them supplier citations that follow the merge of main: the sections of AutomorphicLFunctionsAndLocalFactors are now cited with the roadmap's name, and the subspace theorem of DiophantineApproximationAndTranscendence is cited at §2.9, where main now states it, instead of §2.1. Every changed citation was opened at this head and states what is used; the Ridout step of §6.1 was recomputed against §2.3 and against Rohrlich's text. No finding, no small correction and no format note; nothing is left for a human to decide.

## Previous findings

The previous review, of `7c3a59e`, had no finding, no small correction and no format note; there is nothing to account for.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §6.1 route: Ridout's inequality from DiophantineApproximationAndTranscendence §2.3 (changed citation) | coprime `(u, v)`, `ξ = u/v`, `γ_p ∈ Z_p`; `p ∣ v`; `p ∤ v` | `p ∤ v`: `|u − vγ_p|_p = |ξ − γ_p|_p ≥ min(1, ·)`; `p ∣ v`: both `1`; the factor at `∞` is `≤ 1`. So §2.3's product `≤ ∏|u − vγ_p|_p ≤ H^{−κ}`: finitely many `ξ` | §2.3 gives (62) of Rohrlich | none |
| §6.1 route: "or §2.9 in two variables" | `n = 2`, `S = P ∪ {∞}` | §2.9 `padic_subspace_theorem`: solutions in finitely many proper ℚ-subspaces of `ℚ²`, that is lines; a line holds one coprime pair up to sign | finitely many coprime pairs, as Ridout | none |
| §6.1 `rohrlichCount_eq_zero` (sampled) | `(α, β) = (0, 1)`; `(1, 1)`; `q = p^n`, `c < 1/2` | `(0,1)`: `u ≠ 0`, `q ∣ u`, `|u| ≤ q^c < q`: none. `(1,1)`: `0 < |u − v| ≤ 2q^c < q` for `q > 4`: none | `M = 0` both | none |
| §6.1 `rohrlichCount_lt` (sampled) | `(α, β) = (1, 1)`, `1/2 < d < 3/5`; generic density | `|u − v| ≤ 2q^d < q`: `M = 0 < q^s`. Generic count `≈ q^{2d−1}`, and `2d − 1 < 5d/2 − 1 < s` | consistent | none |
| §0.3: `E_S(1) ≠ 0` via AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 (changed citation) | `η = φρ`, `v` unramified | `|η(v)| = N(v)^{1/2}`, so `|η(v)N(v)^{−1}| = N(v)^{−1/2} < 1` and `1 − η(v)N(v)^{−1} ≠ 0`; §AL.5.1.1: `L^S(s₀) = E_S(s₀)L(s₀)` when both holomorphic, `L` entire here | nonzero factor, identity applies | none |
| §5.3 (sampled; changed citations): deleting the inert `p`-factor at the trivial `p`-character | `p` inert, `φ̄ν` unramified at `p` | parameter `η(p)N(p)^{−1}` with `N(p) = p²`, `η(p) = −p` (§3.4): `1 − (−p)/p² = 1 + 1/p`; `p`-adic valuation `−1` | not a unit, as stated | none |

The rows for the untouched statements stand as in the previous review, of `7c3a59e`, and in the reviews before it.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.3 | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes, on main and at this head | yes: `E_S`, `L^S(s₀) = E_S(s₀)L(s₀)` under holomorphy | name added to the citation |
| §1.1 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 | yes | yes: explicit local ε-factors, cases (i)–(iv) | name added |
| §1.2 | AutomorphicLFunctionsAndLocalFactors §§AL.1.1.1, AL.1.3.5 | yes | yes: conductor exponent; unramified-twist formula (i)–(ii) | name added |
| §1.3 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.1, AL.1.3.4, AL.1.3.5 | yes | yes: ε and γ factors, dependence on `ψ`; local Gauss sum; explicit factors | name added |
| §1.4 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.5, AL.1.3.4 | yes | yes | name added |
| §1.5 | AutomorphicLFunctionsAndLocalFactors §§AL.5.3.2, AL.5.1.1 | yes | yes: sign `−1` forces the central zero when the gamma value is finite and nonzero; Euler corrections | name added |
| §2.8 | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes | name added |
| §4.1 | AutomorphicLFunctionsAndLocalFactors §§AL.1.3.4, AL.1.3.5 | yes | yes | name added |
| §5.3 | AutomorphicLFunctionsAndLocalFactors §§AL.1.1.1, AL.5.1.1 | yes | yes | name added |
| §6.1 | DiophantineApproximationAndTranscendence §§2.3, 2.9 | yes, on main and at this head | yes: §2.3 Ridout's theorem for algebraic targets at finitely many places, `κ > 2`; §2.9 the subspace theorem with finitely many places | main moved the subspace theorems from §2.1 to §2.9; §2.1 now holds linear forms and general position |
| §6.2 | AutomorphicLFunctionsAndLocalFactors §AL.1.3.5 | yes | yes | name added |
| §6.4 | AutomorphicLFunctionsAndLocalFactors §AL.5.1.1 | yes | yes | name added |
| Layer 6 Dependencies | DiophantineApproximationAndTranscendence §§2.3, 2.9 | yes | yes | as §6.1 |
| supplier contracts | DiophantineApproximationAndTranscendence §2.9, §2.3 | yes | yes: the entry's description of each section matches the supplier's text | as §6.1 |
| §0.3 | AnalyticNumberTheoryPartI §2.3a | yes, identical to main | yes: Hecke's continuation and functional equation for a unitary idele-class character, entire unless `ω = |·|^{it}`; applied to the unitary normalisation of `η` | citation not changed by the diff |
| §0.3 | ArithmeticDirichletSeries Layer 3 | yes (completed roadmap) | yes: local factors and absolutely convergent ideal Euler products | not changed by the diff |
| §1.1 | ComplexMultiplicationAndExplicitReciprocity §4.3 | yes | yes: `IsCanonicalGrossCharacter`: conjugation-equivariant, `ψ((α)) = ±α`, conductor primes ramified | not changed by the diff |
| §1.1 | AnalyticNumberTheoryPartI §2.3a | yes | yes: `Λ_H(ω, s) = W(ω)Λ_H(ω⁻¹, 1 − s)`, `|W(ω)| = 1`, which defines the root number used | not changed by the diff |
| §1.1 | ArithmeticGaloisRepresentations §2.7, Root-number product formula | yes | yes: Hecke's root number of a unitary idele-class character is the product of its local constants | not changed by the diff |
| §1.2 | ArithmeticGaloisRepresentations §2.7, Root-number product formula | yes | yes: as for §1.1; the route pairs the local constants at the two primes over `l` | not changed by the diff |
| §1.3 | LocalFieldsRamification Layers 2–3 | yes, through the supplier's table of former layer numbers | yes: former Layer 2 is the unramified extensions, former Layer 3 the ramified ones with different and discriminant | the supplier's present layers are numbered 0–2; its table keeps the cited numbers valid |
| §1.4 | ArithmeticGaloisRepresentations §2.7, Root-number product formula | yes | yes: as for §1.1; only the factor at the inert `p` changes with `χ` | not changed by the diff |
| §1.5 | AnalyticNumberTheoryPartI §2.3a | yes | yes: the functional equation and holomorphy at the centre of the unitary normalisation | not changed by the diff |
| §2.8 | PadicHodgeRegulators §§1.4, 1.11 | yes | yes: §1.4 Kato's dual exponential for a de Rham representation of a `p`-adic field; §1.11 the semilocal `exp*` over `F ⊗ Q_p`, componentwise | not changed by the diff |
| §6.2 | AnalyticNumberTheoryPartI §2.3a | yes | yes: continuation and functional equation, the input of the approximate functional equation | not changed by the diff |
| §6.2 | ArithmeticDirichletSeries Layer 5 and Layer 6, 6.1 Abel summation | yes (completed roadmap) | yes: Layer 5 the ideal-count estimate `O(X^{1−1/[K:ℚ]})`; 6.1 the norm-indexed partial summation | not changed by the diff |
| §6.2 | GlobalNumberFields Layers 9–10 | yes (completed roadmap) | yes: Layer 9 Hecke and ray class characters with conductors; Layer 10 archimedean characters and infinity types | not changed by the diff |
| §6.2 | ClassFieldTheory Layer 13 | yes | yes: §13.1 ring class fields of every order with their Artin equivalence to the Picard group | not changed by the diff |

- Source locators checked against the text: 6, in the sampled sections the change touches. ROHRLICH84: the definition of `M(q, t)` (§3, printed p.401, line 763), Proposition 1 (pp.401–402, line 774), Ridout's inequality (62) (line 779). ROHRLICH-NOTES: Propositions 1.5 and 1.6 (printed pp.14–15, line 677). BKO21: (3.6)–(3.9) (printed pp.953–954, lines 469–503). JIA24: Theorem 1 (line 66).
- Library declarations opened: 0; `Suggested.lean` is unchanged since `7c3a59e` and identical to the merge base, and the pins did not move.
- Cross-roadmap citations resolved: 28 rows (table above), each opened at this head, where every cited supplier is identical to main.
- Elaboration: `lake env lean` on `TauCetiRoadmap/NonordinaryCMSpecialValues/Suggested.lean` gives only `declaration uses sorry` warnings.
- Automatic checks: all passed on this head, the targeted build included.
- Dependency check output: `depcheck: 35 roadmaps, 159 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Record: all 7 layers of the README at the merge base are kept; against main the folder differs by the same 20 lines as before (§2.5 and the two supplier-contract headings), and nothing outside the pull request's own folders is changed.
- Pull request text: the sentences about this roadmap ("uses the relative-height-one case on the connected component and proves that the dual exponential vanishes on the split étale component"; "The theta-unit references … cite KatoEulerSystems §0.0 directly") agree with the head. The change since `7c3a59e` is the merge of main and adds nothing the description must state. One other open pull request changes this folder (the marking of the core roadmaps) and merges cleanly; no id cited here is dropped by an open pull request.

Overlap check: read ModularIwasawaMainConjecturesPartII, InertAnticyclotomicCMMainConjecture, AnticyclotomicLocalUnits (as in the previous review; the change touches no owned object); the theta unit is owned by KatoEulerSystems §0.0 and the local reciprocity law by LocalExplicitReciprocity §LER.2.2, both cited here, nothing shared.

Source independence: changed passages only; 2 passages compared with 1 source (ROHRLICH84, §3, the definition of the count and the proof of Proposition 1), none shared: the changed text is section numbers and a roadmap's name. Arrangement not compared: the diff adds, removes and reorders no layer.

Research link: the roadmap proves the parity dichotomy and nonvanishing of central Hecke `L`-values in anticyclotomic towers (Rohrlich 1984, Jia 2024), Finis's divisibility theorem (2006) and the unit theorem of Burungale–Kobayashi–Ota (2021), via Kato's reciprocity law for CM characters (Kato 2004, Proposition 15.9); README summary and references.

## Not verifiable

- Kato 1999, Theorem 4.3.1 and its standing hypotheses: recorded as uncertified, no legal copy read; the check of §2.5 rests on the hypotheses as LocalExplicitReciprocity §LER.2.1 states them.

## Source issues

- none

## For the human reviewers

- none
