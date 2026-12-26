# Review of QuasiconformalDeformationsOfRationalMaps (pull request #7280 at e177323)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 80 lines changed since `eae86af`. The one change of substance repairs the previous small correction: `Suggested.lean` now states the holomorphy of `t ↦ f_{tμ}` (README 3.2) as `exists_holomorphic_coeff_deformation`, and the statement was checked by computation to be true, non-vacuous and at the README's generality. No finding, no small correction and no format note. Nothing is left for a human except that McMullen's course notes could not be read.

## Previous findings

- none: the previous report (at `eae86af`) had no finding. Its one small correction, C01 — repaired: "theorem exists_holomorphic_coeff_deformation … ∃ N ∈ 𝓝 t₀, ∃ p q : ℂ → ℂ[X], …" is stated in Layer 3 of `Suggested.lean`; the module docstring and README 3.2 name it. The repair introduces no new problem.

## Verified sound

| statement | instances tried | README side | computed side | result | change |
|---|---|---|---|---|---|
| `exists_holomorphic_coeff_deformation` (3.2, Holomorphy) | `μ = 0`; `f = z²`, `μ = c z/z̄`, real `t` near `0` | coprime `P_t`, `Q_t`, `max deg = d`, coefficients holomorphic near each point of `D`, `f_{tμ} = P_t/Q_t` | `μ = 0`: `φ_t = id`, `p_t = P`, `q_t = Q`. `z²`: `φ_t(z) = z|z|^(α−1)`, `φ_t(z²) = φ_t(z)²`, so `p_t = X²`, `q_t = 1`, degree 2 | holds | none |
| same, the clause `Q(z) ≠ 0 → q_t(φ_t z) ≠ 0` | a finite `z` off the poles | `f_{tμ} ∘ φ_t = φ_t ∘ f` | `f(z)` finite, so `f_t(φ_t z) = φ_t(f(z)) ∈ ℂ`; `p_t`, `q_t` coprime, so `q_t(φ_t z) ≠ 0` | holds | none |
| same, values of `φ t` for `t ∉ D` | `t ∈ N ∖ D` with `φ t` arbitrary | statement only on `D` | `N` is existential and `D ∈ 𝓝 t₀`: take `N ⊆ D`; `t₀ ∈ N`, so the conclusion at `t₀` is not empty | holds | none |
| same, parameters with `|t| ‖μ‖_∞ ≥ 1` | `μ = c z/z̄`, `t = 1/c` | `D = {|t| ‖μ‖_∞ < 1}` | `IsQuasiconformalOn` requires a bound `k < 1` on `|tμ|`, so `hφ` at `t₀` forces `|t₀| ‖μ‖_∞ < 1`; such `D` make `hφ` false | holds | none |
| same, `hinv` for `tμ` | `tμ` | `tμ ∈ M(f)` | `f^*(tμ) = t μ∘f · conj(f′)/f′ = t f^*μ = tμ` a.e. (pullback is ℂ-linear) | holds | none |
| same, holomorphic normalisation of `(p_t, q_t)` | the linear system of the 3.2 route at `2d + 1` points | solution unique up to scale | rank `2d + 1` in `2d + 2` unknowns at every `t`; a minor nonzero at `t₀` stays nonzero nearby, Cramer's rule gives holomorphic coefficients on a neighbourhood | holds | none |
| module docstring: 3.1 "is the case `t = 1`" for `‖μ‖_∞ < 1` | `D = {|t| ‖μ‖_∞ < 1} ∋ 1` | `f_μ` rational of degree `d` | at `t₀ = 1`: `φ_1 ∘ f = (p_1/q_1) ∘ φ_1`, coprime, `max deg = d` | holds | none |

The rows for the other statements stand as in the previous review, of `eae86af`: the diff since changes no other statement.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | PlanarQuasiconformalMaps §3.4 | yes (this head) | yes | `t ↦ φ_{tμ}(z)` holomorphic on `{|t| ‖μ‖_∞ < 1}` |
| 3.2 | PlanarQuasiconformalMaps §5.2 | yes (this head) | yes | first variation; unchanged since `eae86af` |
| 3.2 | FatouComponentsOfRationalMaps §0.1 | yes (this head) | yes | rational maps as `P/Q` on the sphere; unchanged since `eae86af` |

- Source locators checked against the text: 0 this round; the changed passages add no locator (3.2 falls in the seeded sample; its locators, McMullen §5.10 and McMullen–Sullivan §6, are under Not verifiable as before).
- Library and file declarations opened: `IsQuasiconformalOn`, `IsBeltramiCoefficientOn`, `SolvesBeltramiOn`, `pullbackCoefficient` in `TauCetiRoadmap/QuasiconformalDeformationsOfRationalMaps/Suggested.lean` (the carriers of the new theorem; all with real bodies).
- Cross-roadmap citations of the changed section resolved: 3 of 3; PlanarQuasiconformalMaps, FatouComponentsOfRationalMaps and the pins do not differ between `eae86af` and this head.
- Elaborated type of `exists_holomorphic_coeff_deformation` compared with README 3.2: every binder is in its own signature; no section variable. Padding: not closable by one tactic (it needs the measurable Riemann mapping theorem with parameters); it is a headline of the Summary.
- Record check against the merge base (`a13636c`): no layer, heading, item or Lean declaration removed, renumbered or retitled; one Lean declaration added. `PROGRESS.md` and `STATUS.md` in the diff since `eae86af` come from the merge of `main` and are not the pull request's.
- Automatic checks at this head: all passed. Dependency check: `depcheck: 141 roadmaps, 705 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against a13636c29e86 (CYCLE, UNRESOLVED and HELD block)`. Elaboration of `Suggested.lean`: 13 `sorry` warnings and nothing else.
- Fingerprint record: unit 3.2 is recorded as editorial, and is: the README's Holomorphy item gains only the name of its Lean statement, with hypotheses and conclusion unchanged. Units 4.1 and 0.1 are recorded as strengthened, as before. `metadata.toml`: `math.DS`, `core = true`.
- Pull request text against this head: "Lean files change in docstrings only, except six", with the sentence on `exists_holomorphic_coeff_deformation` (3.2), agrees with the head; "(in 22 files)" agrees (22 files under `TauCetiRoadmap/` and the fingerprint record); nothing outside the roadmap folders and the record changes. Filed text: none found.

Overlap check: read PlanarQuasiconformalMaps (§§3.4, 4.3), FatouComponentsOfRationalMaps (§0.1) and ArithmeticDynamics (as in the previous review); one shared object in the changed passage, the holomorphic dependence of `φ_{tμ}` on `t`, owned by PlanarQuasiconformalMaps §3.4 and cited here; the holomorphy of the deformed maps `f_{tμ}` is owned here (3.2) and stated nowhere else.

Source independence: changed passages only; 2 passages compared (the new docstring and the README parenthesis), with no source text readable for them; none shared with Douady–Hubbard, the one source read; largest share McMullen's course notes (9 locators in the layers), not readable; contents not compared, no layer added, removed or reordered.

Research link: Layer 5 proves Sullivan's no-wandering-domains theorem (Sullivan 1985); Layer 4 the straightening theorem of Douady and Hubbard (1985), the basis of renormalization; §5.4 bounds Herman rings, a weak form of Shishikura (1987), Theorem 3. Rests on the README's sources and the Douady–Hubbard text read.

Scope: mainstream mathematics — the change adds no section, target or source. Sullivan, Ann. of Math. 122 (1985), and McMullen–Sullivan, Adv. Math. 135 (1998), confirmed through Crossref; Douady–Hubbard, Ann. Sci. ÉNS (4) 18 (1985), read on Numdam. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- McMullen, *Riemann Surfaces, Dynamics and Geometry*, §5.10 (locator of 3.2): no legal copy that the sources service reads; not read this round.
- McMullen–Sullivan, §6 (locator of 3.2): Adv. Math. (Elsevier), paywalled.

## Source issues

- none

## For the human reviewers

- Not tested: McMullen's course notes carry the largest share of the locators and have no legal copy that the sources service reads. The passage this round changes (3.2) cites them; its statement was checked by computation, not against that text.
