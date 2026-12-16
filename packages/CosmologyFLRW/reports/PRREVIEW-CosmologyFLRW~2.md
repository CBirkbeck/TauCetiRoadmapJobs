# Review of CosmologyFLRW (pull request #6394 at 7b28b09)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. The age bounds of §2.3 are given under hypotheses that do not imply them (an exponentially expanding fluid model satisfies all of them and has no Big Bang); several other targets are still names without the hypotheses or data that make them true (two Hubble identities fail where `a' = 0`, the Milne model is not a solution for a general `Saddle k`); and Layer 0 builds a copy of `ℝ`, of Mathlib's `deriv` and of a positive real under new names. Six of the eight earlier findings are repaired. There are eight small corrections and two format notes; scope, licence and untested sources are left to the human reviewers.

## R01 (P2) — The Big-Bang age bounds of §2.3 are stated under hypotheses that do not imply them

§2.3 (line 104) lists `deriv_scaleFactor_ne_zero` "for `k ≤ 0`, `Λ ≥ 0`, `G > 0`, `ρ > 0`" and then "the resulting monotonicity and Big-Bang age bounds (`lt_of_mem_I`, `bddBelow_I`)" with no hypotheses of their own. Monotonicity does result; boundedness does not. Take `Flat`, `Λ = 0`, `G > 0`, `ρ ≡ ρ₀ > 0`, `p ≡ −ρ₀c²`, `a(t) = exp(Ht)` with `H² = 8πGρ₀/3`, `I` all of time: the first-order equation is `H² = (8πG/3)ρ₀`, the second is `H² = −(4πG/3)(ρ₀ − 3ρ₀)`, every listed hypothesis holds, `a' > 0`, and `I` is not bounded below. The formalisation the section cites proves these two bounds for `Λ = 0`, `G > 0`, `ρ ≥ 0` and `p ≥ 0` on `I`, and `a'(t₀) > 0`, with the bound `t > t₀ − 1/H(t₀)` (I read its statements).

State the two bounds with their hypotheses: either those, or, with `Λ`, the condition `ρ + 3p/c² ≥ Λc²/(4πG)` on `I` that the acceleration criterion of the same section turns into `a'' ≤ 0`, after which §1.3 applies. The exponential model above is a natural negative-control Check.

## R02 (P2) — Targets of §§1.3, 2.1 and 2.4 are named without the hypotheses or data that make them statements, and three are false as read

An implementer cannot tell what is to be proved, and where the README does give a formula it fails without the missing hypothesis.

- §1.3 (line 62): `q = −1 − H'/H²` and the identity named `deriv_hubbleConstant_eq_neg_sq_mul` (`H' = −H²(1+q)`) carry no hypothesis. At a time with `a' = 0 ≠ a''` they fail: for `a(t) = 1 + t²` at `t = 0`, `H = 0`, `H' = a''/a = 2`, `q = 0` by division by zero, so the first reads `0 = −1` and the second `2 = 0`. Both need `a'(t) ≠ 0` (and `t ∈ I`); `deriv_hubbleConstant` is given no statement at all (`H' = (a''a − a'²)/a²` on `I`).
- §2.4 (line 112): "Milne (`a(t) = c t`, `Saddle`)". With `ρ = p = 0`, `Λ = 0` the first-order equation is `1/t² = −K c²/(c t)²`, so `K = −1`: only `Saddle 1`. For `Saddle 2` the right side is `1/(4t²)`. The power-law family is given no fluid: on `Flat` with `Λ = 0` it needs `ρ = 3α²/(8πG t²)` and `p = (2/(3α) − 1) ρ c²` (so `w = 0` at `α = 2/3` and `w = 1/3` at `α = 1/2`), and `G ≠ 0`; the Einstein static model needs the relation between `a₀`, `ρ`, `p` and `Λ` (for dust, `Λc² = 4πGρ` and curvature `Λ a₀²`).
- §2.1 (line 84): "prove the density scaling `ρ(t) ∝ a(t)^{-3(1+w)}`" has neither hypotheses nor a quantified conclusion. A statement: if `ρ` is differentiable on `I` and the continuity equation holds on `I` with `p = wρc²`, there is a constant `C` with `ρ(t) = C · a(t)^(−3(1+w))` for all `t ∈ I` (it uses that `I` is an interval). The Summary lists this among the roadmap's results; once stated it can also be written in `Suggested.lean`.

Write each of these as the others in the README now are: hypotheses, conclusion, and for a solution its interval, geometry, fluid and constants.

## R03 (P2) — Layer 0 restates `ℝ`, Mathlib's `deriv` and a positive real under new names

The repository's rule is to use Mathlib's way of saying something where it has one, since a private version "grows a redundant theory of lemmas Mathlib already proves". `Time` is a structure with one real field, given every structure of `ℝ` by transport (`Suggested.lean`, lines 26–59), and `Time.deriv f t = fderiv ℝ f t 1` is `deriv (f ∘ Time.mk) t.val`, because `Time.mk` is a linear isometry sending `1` to `1`. The targets of §§0.1–0.2 are then Mathlib's facts carried across: the order lemmas, `toRealCLE`, the four derivative "bridges", linearity and the quotient rule named `Time.deriv_div` (Mathlib's `deriv_div`). `SpeedOfLight` is `{c : ℝ // 0 < c}` with its three positivity lemmas. No statement of Layers 1–3 uses anything of `Time` beyond its coordinate: every one of them can be written for `a : ℝ → ℝ`, `I : Set ℝ`, `deriv` and `(c : ℝ) (hc : 0 < c)`.

Either state Layers 1–3 on `ℝ` with `deriv` and drop Layer 0; or, if a separate type of instants is wanted, say in one sentence what it provides that `ℝ` does not, and reduce Layer 0 to the type, its continuous linear equivalence with `ℝ`, and the single comparison `Time.deriv f t = deriv (f ∘ Time.mk) t.val`, from which Mathlib's calculus is used directly.

## C01 — Four hypotheses are not needed

In `FLRW.decelerationParameter_lambdaCDM` neither `G ≠ 0` nor `H(t) ≠ 0` is needed: with `a'(t) = 0` both sides are `0` (closed by `simp` in a probe), and with `G = 0` both are `−Λc²/(3H²)`. In the closure identity `G ≠ 0` is not needed: at `G = 0` the matter term is `0` on both sides and the first-order equation gives `Ω_Λ + Ω_K = 1`. In both theorems of §2.1 the differentiability of `ρ` follows from the first-order equation when `G ≠ 0` (`ρ = (3/(8πG))(H² + kc²/a² − Λc²/3)`) and is irrelevant when `G = 0`. Drop them or say why they are kept.

## C02 — The scope sentence about TightBindingAlphaModel describes a state its text does not have

"downstream roadmaps (such as `TightBindingAlphaModel` §2.2) specialize `S = N log 2` or cite §3.1" (line 13). That roadmap, as it stands in its open pull request, defines `cosmologicalConstantBits N ℓ = 3π/(ℓ² N log 2)` with its own body, says the identification is "proposed in this roadmap", and does not mention CosmologyFLRW. Say instead that its constant equals `entropyCosmologicalConstant (N log 2) ℓ`; the citation is for that roadmap to add.

## C03 — The description was written for the earlier head

It still lists "entropy and cube cosmological constants … horizon counting", "`numCross`/`quantumDefect` counting" and a port of `nrs3-de-sitter`, none of which the folder contains; it calls the layers "faithful-port layers" where the README now presents Physlib as bibliography only; it says the consumer "re-anchors `cosmologicalConstantBits` to this roadmap" (see C02); and it names a library pull request by number. Layer 3 is now §3.1 alone: horizon radius, area, `entropyCosmologicalConstant` and its monotonicity.

## C04 — "Small-radius limits" in §1.1 are the flat limits `k → ∞`, and the saddle profile is never given

§1.1 (line 51) asks for the "sphere/saddle small-radius limits" of the radial profile. The limits in the cited formalisation are `k sin(r/k) → r` and `k sinh(r/k) → r` as `k → ∞` (large radius of curvature). The Conventions give only the spherical profile; add `S = r` for `Flat` and `k sinh(r/k)` for `Saddle`, and state the limits.

## C05 — `ρ` is called an energy density, but the formulas treat it as a mass density

The Conventions (line 23) say "energy density and pressure". In `(8πG/3)ρ`, `ρ + 3p/c²`, `p = wρc²` and `ρ_Λ = Λc²/(8πG)` the quantity `ρ` has the units of mass density; an energy density would give `Λc⁴/(8πG)` and `p = wρ`. Say "mass density (energy density divided by `c²`)".

## C06 — "exclude degenerate zero/static-point pathologies" is not what the structure does

The `FLRW` fields (Conventions, line 22) exclude zeros of `a`; they do not exclude times with `a' = 0`: the Einstein static model of §2.4 and the counterexample of §2.1 (`a ≡ 1`) are `FLRW` models. Drop "static-point", or say what is meant.

## C07 — `Time.deriv` is defined for `f : Time → M` in the README and for `f : Time → ℝ` in the Lean file

Conventions, line 19, against `Suggested.lean`, line 62. Give one generality (the statements only use the real-valued one).

## C08 — The two theorems of Layer 3 ask an implementer for almost nothing

`deSitterHorizonArea_eq` closes by unfolding, `Real.sq_sqrt` and `ring`; `entropyCosmologicalConstant_strictAntiOn` by unfolding and `gcongr` (both elaborated in a probe). They are algebra on the two definitions. If they are kept as sanity checks of the definitions, say so in their docstrings; the content of §3.1 a reader would look for is its Check (the de Sitter solution at `Λ = 3π/(ℓ²S)` with `H² = πc²/(ℓ²S)`), which could be the stated theorem instead.

## N01 — Nine names in code font are declared nowhere

For example `Time.deriv_div`, `deriv_hubbleConstant`, `deriv_scaleFactor_ne_zero`, `friedmannSolution_iff_addCosmologicalConstant`: a reader cannot tell a proposed name from a declared one. Give the facts in prose, or say these are proposed names.

## N02 — Placement and wording

"(§2.2, on `main`)" (line 12) describes the state of a repository, not mathematics. The placement paragraph proposes root namespaces `Time`, `SpeedOfLight`, `Cosmology.FLRW`; the pinned library's declarations in that directory live under `TauCeti.Manifold`. §1.2 has no locator, and the book locators are chapters or whole sections (`Ch. 12`, `Ch. 5`, `§5.2`) where an equation number would let a reader check.

## Questions for the author

- Does Wald §5.2 state the density parameters, the closure identity and equation (5.2.16) as cited in §§2.1–2.2, and do (5.2.14)–(5.2.15) carry `Λ`? I could not read the book; if they are stated there without `Λ`, say that the `Λ` terms are added here.
- What do MTW §1.2 and Wald §2.1 support in §§0.1–0.2? As far as I know Wald §2.1 is the definition of a manifold; I could not open either.
- Which sections of Gibbons–Hawking give `r_H = √(3/Λ)` and the area `12π/Λ`? The journal page refused access.

## Verified sound

Earlier findings at this head: R01 (undefined §§3.2–3.3) repaired, the sections are gone; R02 (names, not statements) partly, see R01–R02 above; R03 (source's file list) repaired in the README (sections merged and named by their mathematics, no sentence says it follows a source; the description still does, C03); R04 repaired (`FLRW` has the five fields, lines 100–116); R05 repaired (Conventions, line 18, origin `mk 0`); R06 repaired (§2.1 gives two implications and the counterexample); R07 repaired (scope, line 12); R08 repaired on this side (`deSitterEntropy` dropped, owner named), remainder C02. C01–C06 repaired, C07 not (C03 above); N01, N03 repaired, N02 not (N01 above).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §0.1 `Time` | transport from ℝ | `mk` linear isometry, `1 = mk 1`; all structure is ℝ's | duplicates ℝ | R03 |
| §0.2 `Time.deriv` | chain rule through `mk` | `fderiv ℝ f t 1 = deriv (f ∘ mk) t.val` | duplicates `deriv` | R03, C07 |
| §0.3 `SpeedOfLight` | definition read | `{val : ℝ, pos : 0 < val}` = positive real subtype | duplicates | R03 |
| §1.1 geometry | k → −k; k → ∞ | `(−k)sin(−r/k) = k sin(r/k)`; curvature `1/k²`, `0`, `−1/k²`; limits are `k → ∞` | formulas right, label wrong | C04 |
| §1.2 `FLRW`, Λ fluid | Λ fluid in both equations; `a ≡ 1` | `(8πG/3)ρ_Λ = Λc²/3`; `−(4πG/3)(−2ρ_Λ) = Λc²/3`; `a ≡ 1` is a model | consistent for `G ≠ 0` | C05, C06 |
| §1.3 Hubble identities | `a = 1 + t²` at 0 | `H = 0`, `H' = 2`, `q = 0`: `0 ≠ −1`, `2 ≠ 0` | need `a' ≠ 0` | R02 |
| §1.3 Big-Bang bound (headline) | `a = (t/t₀)^{2/3}`; concavity | `0 < a(t) ≤ a(t₀) + a'(t₀)(t − t₀)` gives `t > t₀ − a/a'`; Check: `t₀ − 3t₀/2 = −t₀/2` | true | none |
| §1.4 equations | G = c = 1 | reduce to `3ȧ²/a² = 8πρ − 3k/a²`, `3ä/a = −4π(ρ + 3P)` with Λ added | consistent | none |
| §2.1 pair ⇒ continuity (headline) | differentiate first order; G = 0 excluded | `2H(a''/a − H²) = (8πG/3)ρ' + 2kc²H/a²`; substitution gives `ρ' = −3H(ρ + p/c²)` | true; `ρ` differentiable automatically | C01 |
| §2.1 first + continuity ⇒ second (headline) | `a ≡ 1, ρ = 0, p = 1`; G = 0 | counterexample `0 = −4π/c²` when `a' = 0`; with `a' ≠ 0` both sides `−(4πG/3)(ρ+3p/c²) + Λc²/3` | true as stated | C01 |
| §2.1 scaling | w = 0, 1/3, −1 | `ρa³`, `ρa⁴`, `ρ` constant on an interval | true once stated | R02 |
| §2.2 closure (headline) | generic; G = 0; H = 0 | sum `= ((8πG/3)ρ + Λc²/3 − kc²/a²)/H² = 1`; G = 0: `0 + Ω_Λ + Ω_K = 1`; H = 0: `0 ≠ 1` | true; `G ≠ 0` unneeded | C01 |
| §2.3 ΛCDM (headline) | generic; `a' = 0`; G = 0 | both `(4πG/(3H²))(ρ_m + 2ρ_r) − Λc²/(3H²)`; both `0`; both `−Λc²/(3H²)` | true; two hypotheses unneeded | C01 |
| §2.3 acceleration criterion | `a > 0`, `G > 0` | `a'' > 0 ⇔ (4πG/3)(ρ+3p/c²) < Λc²/3` | true | none |
| §2.3 age bounds | `a = e^{Ht}`, `ρ₀ > 0`, `p = −ρ₀c²`, Λ = 0 | both equations `H² = 8πGρ₀/3`; `I` unbounded below | false under listed hypotheses | R01 |
| §2.4 exact solutions | α = 1/2, 2/3; Milne on `Saddle 2` | `w = 2/(3α) − 1` = 1/3, 0; Milne: `1/t²` vs `1/(4t²)` | data missing; Milne needs `Saddle 1` | R02 |
| §2.4 de Sitter (headlines) | σ = ±1; a₀ = 0 | `(a'/a)² = σ²Λc²/3`; `a''/a = Λc²/3`; `a₀ = 0`: `0 ≠ Λc²/3` | true | none |
| §3.1 horizon | Λ > 0; Λ < 0; S = N log 2 | `4π·3/Λ = 12π/Λ`; Λ < 0: `0 ≠ 12π/Λ`; `H² = πc²/(ℓ²S)`; area `4ℓ²N log 2` | true; short algebra | C08 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope | LorentzianGeometry §2.2 | yes, on main | yes: Robertson–Walker `I ×_a Σ`, Check `Ric(∂_t,∂_t) = −3a''/a` | owner of the spacetime |
| Scope | HorizonThermodynamicsAndUnruh (Conventions) | yes, open pull request | yes: `bekensteinHawkingEntropy A ℓ = A/(4ℓ²)` | owner, not a supplier |
| Scope, §3.1 Check | TightBindingAlphaModel §2.2 (consumer) | yes, open pull request | it defines its own constant and does not cite this roadmap | C02 |

- Source locators checked against the text: 0 of the books and the article (none readable); 2 files of the cited formalisation read (`Physlib/Cosmology/FLRW/Basic.lean`, `FriedmannSolution.lean`), 12 declarations compared with the README.
- Library declarations opened at the pin: `TauCeti/Geometry/Manifold/Lorentzian/Basic.lean` and `TimeOrientation.lean` (namespaces); no `Friedmann`, `SpeedOfLight`, cosmology or `structure Time` in the pinned Tau Ceti.
- Cross-roadmap citations resolved: 3 (table above). Search of all open heads and main for Friedmann, Hubble, `SpeedOfLight`, the two cosmological-constant names: only TightBindingAlphaModel.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (9). Probes: the two Layer 3 theorems proved in two and three tactic lines; ΛCDM at `a' = 0` closed by `simp`. The file has no section variables; the 32 elaborated types agree with the README except C07.
- Dependency check: `depcheck: 35 roadmaps, 132 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Headlines listed: Big-Bang bound (§1.3), the two continuity implications (§2.1), closure (§2.2), ΛCDM deceleration (§2.3), de Sitter solution (§2.4), horizon area (§3.1): all stated in `Suggested.lean`.
- Downstream use: ΛCDM deceleration identity, 6 clauses: model → §1.2 `FLRW`; solution → §1.4 `FriedmannSolution`; split of the fluid → hypotheses; dust and radiation → §2.1 `barotropicPressure`; density parameters → §2.2; `q` → §1.3.
- Downstream use: `12π/Λ = 4ℓ²S` for TightBindingAlphaModel §2.2, 3 clauses: area → §3.1 `deSitterHorizonArea_eq`; `Λ(S, ℓ)` → §3.1 `entropyCosmologicalConstant`; `S = N log 2` → the consumer (C02).

Overlap check: read HorizonThermodynamicsAndUnruh, LorentzianGeometry, WaveEquationsOnLorentzianManifolds, and TightBindingAlphaModel; Robertson–Walker spacetime: LorentzianGeometry §2.2; area–entropy law: HorizonThermodynamicsAndUnruh; `Λ = 3π/(ℓ²S)`: this roadmap, with the `N log 2` case in TightBindingAlphaModel (C02); nothing else shared.

Source independence: 12 passages compared with 1 source (two Physlib files, one read as statements and one in summary with short excerpts), no sentence shared (a few standard words in docstrings); the declaration names and binders agree with it (to the human reviewers); largest share Wald, 10 of 25 locators; contents of Wald not readable, so not compared; against Physlib's file list the sections are merged and reordered where dependencies allow.

Research link: Layers 1–2 are the Friedmann–Lemaître equations and ΛCDM kinematics as in Wald (1984) §5.2 and Weinberg (2008) §1.5; §3.1 is the de Sitter horizon area of Gibbons–Hawking (1977). Rests on the README's references only; none of the texts was read.

## Not verifiable

- Wald, *General Relativity* (§2.1, §5.2, equations (5.2.14)–(5.2.16), pp. 97–99, Appendix F): no legal copy; not opened.
- Misner–Thorne–Wheeler §1.2, Taylor–Wheeler Ch. 1, O'Neill Ch. 12, Peebles Ch. 5, Weinberg §1.5: books, no legal copy; not opened.
- Gibbons–Hawking, Phys. Rev. D 15 (1977), §§II–III: the DOI's page refused access.
- Physlib files other than the two read (`Time/`, `SpeedOfLight.lean`, `DensityParameters.lean`, `Solutions.lean`, `DeSitter.lean`): not opened this round.
- The library pull request the description names as a consumer: not read.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The folder is classified math.MP; Layers 0–3 are definitions and scalar ODE algebra of physical cosmology. Layer 3's named consumer, TightBindingAlphaModel, calls its own identification "proposed in this roadmap (no external source)".
- **Licence.** Names, binder names and statements of `Suggested.lean` (for example `FLRW.decelerationParameter_lambdaCDM`, `FLRW`, `FriedmannSolution`) agree with `leanprover-community/physlib` (Apache 2.0), `Physlib/Cosmology/FLRW/Basic.lean` and `FriedmannSolution.lean`.
- **Not tested.** Wald (10 of 25 locators) and every other cited book and article could not be read: no locator was checked against its text, and wording and arrangement were not compared with them.
