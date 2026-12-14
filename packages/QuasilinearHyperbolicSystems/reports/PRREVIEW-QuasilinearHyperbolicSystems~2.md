# Review of QuasilinearHyperbolicSystems (pull request #5906 at 256d4dd)

**Verdict:** needs changes

**Summary.** Changes are still needed, for one point only. The revision repairs the mathematics raised last time: the three Checks now compute, §1.2 and §1.3 state the dependence of the time correctly under the new hypothesis (A4), §7.3's route justifies its uniform time, and continuous dependence, the incompressible limit and the Euler equations at real order are stated in `Suggested.lean` and are sound. What remains is the first finding of the previous review: no result attributed to a source carries a theorem, section or page number, and the README still says the sources were not checked. There are no small corrections and no format notes; the unread sources are left to the human reviewers.

## R01 (P2) — No result attributed to a source has a theorem, section or page number, and the README still says the sources were not checked, so the attributions are unsupported.

A reader cannot tell which clauses of a statement are the cited theorem and which are the roadmap's own, nor compare hypotheses. This revision widens the question in one place: §1.2 and §1.3 remain under "Kato 1975b; Pazy, Chapter 6", and now carry a hypothesis (A4) and a time depending on `λ₀`, `κ` and `‖y₀‖_Y`, with nothing saying whether (A4) is Kato's hypothesis or the roadmap's own. §4.3's three conclusions are still all placed under "Klainerman and Majda 1981; Majda, Chapter 2", §7.3 under Hughes, Kato and Marsden, and §1.1 still says its hypotheses "may be stronger than those of Kato (1975b)".

The head is unchanged here: the overview (lines 48–50) says "the sources were not checked against this text, and no theorem or page numbers are given", the References (lines 1643–1644) repeat it, and the only locators are chapter numbers of seven books. I could not read any of the seventeen sources legally, so I cannot supply the locators.

The smallest change is as before: at each "Prove (…)", after reading the source, give the number of the theorem (and its printed page) that supports the statement, and say where the hypotheses differ; where the statement is the roadmap's own variant, say "own statement; compare <source>", as §6.2 and §6.3 do, and for (A4) say which it is. Then remove the two disclaimer sentences.

## Previous findings

- R01 — not repaired: lines 48–50, "the sources were not checked against this text, and no theorem or page numbers are given"; no locator was added. Written again above.
- R02 — repaired: `tendsto_of_tendsto_data` (§3.3), `tendsto_incompressible` (§4.3) and `euler_localWellPosedness` (§5.2) are stated; the docstring names what §§4.1–4.2, §4.4, §5.1 and §5.3 lack.
- R03 — repaired: §4.3 "`∂ₜv(0) = −ε^{−1}c(g^{−1}(εφ))∇φ`"; §4.2 "`0`, the latter with multiplicity `n − 1`"; §2.1 "`4π²(‖Ã‖_2‖∂ⱼw‖_∞ + 2‖∇A‖_∞‖w‖_2)`".
- C01 — repaired: §1.2 "In general `T′` depends on `u₀`", with the uniform time under (A4) and `κ‖u₀ − y₀‖_Y < r`; §1.3 uses the ball of radius `r/(2κ)`; §7.3's route names the centre `J_ε(u₀, u₁)` and a restart argument.
- C02 — repaired: §1.2 "`C([0, T′]; W̄)` is the set of paths with values in `W̄` that are continuous into `X`"; `kato_quasilinear` no longer assumes the competitor continuous into `Y`.
- C03 — repaired: the description no longer names a determinant Check, and lists CompressibleEulerEquations §3.2.
- N01 — repaired: the three bullets end "are stated in the README only".

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.2 time of existence, with (A4) | transport `A = −∂ₓ` on `L²`, `H¹`, `u₀ = y₀` oscillating at frequency `N`; `X = Y = ℝ`, `A = 0` | `λ₀ = ‖∂ₓy₀‖_{H¹} ~ aN`, so the bound `κ‖u₀−y₀‖ + κ(λ₀+λ_f)t < r` gives `T′ ~ 1/N`, matching exit before `1/(2N)`; scalar case `λ₀ = 0`, `κ = 1` | true | none |
| 1.2 route, identity under (A4) | integrate `∂ᵣU_v(t, r)y₀ = −U_v(t, r)A(r, v(r))y₀` over `[0, t]` | `U_v(t,0)y₀ − y₀ = ∫₀ᵗ U_v(t,r)A(r,v(r))y₀ dr`; `Y` norm `≤ κλ₀t` | true | none |
| 1.2 route, no (A4) | Volterra equation for `V_v`, `x ∈ Y` | `‖V_v(t,0)x − x‖_X ≤ (Mλ_A‖x‖_Y + Cλ_B‖x‖_X)t`, uniform in `v`; density gives a modulus depending on `u₀` | true | none |
| 1.2 constant `L` | `Φ(v)′ = A(t, v)Φ(v) + f(t, v)` | `‖Φ(v)′‖_X ≤ λ_A(‖y₀‖_Y + r) + ‖ι‖λ_f` | true | none |
| 1.3 uniform time on balls | `‖u₀ − y₀‖_Y ≤ r/(2κ)`, `κ ≥ 1` | `r − κ‖u₀ − y₀‖_Y ≥ r/2`; ball radius `r/(2κ) ≤ r/2` | true | none |
| 2.1 first Check | `s = 2`, symbol `2πiξⱼ` | `‖ΔÃ‖₀ ≤ 4π²‖Ã‖₂`; `‖∂ₖ∂ⱼw‖₀ ≤ 4π²‖w‖₂` since `|ξ||ξⱼ| ≤ 1 + |ξ|²` | true | none |
| 4.2 second Check | `n = 1`, `n = 3` | `Cʲ/c̄` has rank 2 on `ℝ^{n+1}`: eigenvalues `±1`, and `0` with multiplicity `n − 1` (`0` times at `n = 1`) | true | none |
| 4.3 second Check | `q₀ = φ`, `v₀ = 0` in §4.2's momentum equation | `∂ₜv(0) = −ε^{−1}c(g^{−1}(εφ))∇φ`; `c → c̄ > 0`, so unbounded | true | none |
| 7.3 route, uniform time | centre `y₀ = J_ε(u₀, u₁)`; data in `H^{s+2} × H^{s+1}` | (A4): `a(z)∂²φ₀ ∈ Hˢ` as `a(z) − a(0) ∈ Hˢ`, `∂²φ₀ ∈ H^∞`; `‖J_εy − y‖_Y ≤ Cε‖y‖_{s+2,s+1}` fixes one `ε` on the a priori interval | supports the stated `T` | none |
| `kato_quasilinear` | competitor bounded in `Y`, differentiable into `X` only | `‖(ι∘u′)′‖_X ≤ λ_A(‖y₀‖+r) + ‖ι‖λ_f`, so `u′ ∈ E_L`; `d/ds U(t,s)u′(s) = U(t,s)f(s,u′(s))` needs only `u′(s) ∈ Y` pointwise | matches §1.2 | none |
| `tendsto_of_tendsto_data` | `∂ₜu + ∂ₓu = 0`; `V k = U`; `M < 0` | difference is a translate, norm preserved `≤ ε`; `HsBound s 0 ε` holds with `w = 0`; hypothesis empty | sound; matches §3.3 | none |
| `tendsto_incompressible` | `v₀ = 0`; polytropic `e`; `ε > ε₀` | `U = (ρ̄, 0, 0)` solves for every `ε`, `u = 0`, `p = 0`; `(κ/ε²)ρ^γ` is polytropic, so `he` is satisfiable; filter `𝓝[>] 0` ignores large `ε` | sound; matches §4.3 for data `q₀ = 0`, `div v₀ = 0` | none |
| `euler_localWellPosedness` | `U₀ = (ρ̄, 0, 0)`; `ρlo ≤ 0`; `M < 0` | constant solution, `HsPath` of `0`; `Icc ρlo ρhi ⊆ domain ⊆ (0, ∞)` and `ρ̄` in it force `ρlo > 0`, so `ρlo/2 ≤ ρ̄`; hypothesis empty | sound; matches §5.2, barotropic | none |

The rows for untouched statements stand as in the previous review, of `4cbd4da`.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | LinearHyperbolicCauchyProblems §12.2 | yes | yes | Kato's theorem: evolution family, invariance under `Q`, mild solutions |
| 1.2 | LinearHyperbolicCauchyProblems §12.3 | yes | yes | Duhamel's formula and uniqueness |
| 2.1 | IncompressibleFluids §3.3 | yes | yes | product and commutator estimates on `Hˢ` |
| 2.1 | PDE §§7.1–7.3 | yes | yes | Bernstein, Besov spaces, paraproducts |
| 2.1 | DispersiveHarmonicAnalysis §1.2 | yes | yes | Littlewood–Paley characterization |
| 4.2 | CompressibleEulerEquations §1.2 | yes | yes | the barotropic Euler system |
| 4.3 | IncompressibleFluids §1.2, §3.4, §6.3 | yes | yes | Leray projection, Aubin–Lions, Euler in `Hˢ` |
| 5.2 | CompressibleEulerEquations §1.3, §2.2, §7.2 | yes | yes | full system, symmetrisers, integer-order theorem |
| 7.3 | LinearHyperbolicCauchyProblems §12.1 | yes | yes | stable families |
| 7.3 | IncompressibleFluids §3.3 | yes | yes | embedding into `C¹_b` |

- Source locators checked against the text: 0; none of the seventeen sources is readable, and the changed passages add no locator.
- Library declarations opened at the pin: 4 (`TauCeti.IsEulerHsSolution` in `Analysis/PDE/Incompressible/EulerHsSolution.lean`, with hypothesis `finrank/2 + 1 < s` and paths in `C([a, b]; Hˢ) ∩ C¹([a, b]; H^{s−1})`; `BarotropicEquationOfState`, its `toEquationOfState`, and `EquationOfState.IsSolution`).
- Cross-roadmap citations resolved: 15 sections in 5 roadmaps on main, all found.
- Dependency check: `depcheck: 28 roadmaps, 117 edges, 0 problem(s)`; no UPWARD or CYCLE line. The roadmap is not in the merge order yet and is placed after its last supplier.
- Automatic checks: all text checks pass at this head; nothing changed outside the folder. Elaboration: `sorry` is the only warning (eight theorems); a one-tactic probe (`rfl`, `simp`, `infer_instance`, `trivial`) closed none of the eight; the elaborated types of the three new theorems were compared with §3.3, §4.3 and §5.2 and none lost a binder.
- Pull request text: title and description read against this head; they state the eight theorems, the twelve Tau Ceti imports, (A4) and the partial forms, and nothing contradicts the head.
- Overlap check: read CompressibleEulerEquations, CompressibleEulerEquationsPartII, LinearHyperbolicCauchyProblems, HyperbolicSystemsOfConservationLaws, SemilinearWaveEquations, IncompressibleFluids; nothing shared (the new §4.3 statement cites Tau Ceti's `IsEulerHsSolution` and does not restate it).
- Source independence: changed passages only; 0 passages compared with 0 sources (none readable); largest share Majda 1984, 11 of 59 citations; contents not compared with Majda 1984, whose text and table of contents could not be read; the diff adds, removes and reorders no layer.
- Research link: Layers 1, 3 and 7 are the local theory of Kato (1975) and Hughes, Kato and Marsden (1977); Layer 4 is Klainerman and Majda (1981); Layer 6 is Sideris (1985). The README names the Cauchy problem of general relativity and shock formation as consumers. Rests on the README.

## Not verifiable

- Kato 1975a, Kato 1975b, Hughes–Kato–Marsden 1977, Sideris 1985, Makino–Ukai–Kawashima 1986: Springer, paywalled; not among the texts held locally.
- Sideris 1985 and Ukai 1986 at Project Euclid: no readable text returned.
- Klainerman–Majda 1981, Kato–Ponce 1988 (Wiley) and Bona–Smith 1975 (Royal Society): paywalled.
- Majda, Pazy, Benzoni-Gavage–Serre, Hörmander, Sogge, Taylor, Anile, Marsden–Hughes: books with no legal copy that could be read.

## Source issues

- none

## For the human reviewers

- Not tested: Majda 1984 has the largest share of the citations (11 of 59) and could not be read; neither the wording nor the arrangement was compared with any of the seventeen sources.
- Scope: the description says the text "has not been checked against the sources" and that several routes follow no cited source (§1.1, §2.1, §2.2, §4.4, §5.3, §§6.2–6.3, §§7.1–7.2, §8.2, §9.1, §10.2); the README repeats the first at lines 48–50.
