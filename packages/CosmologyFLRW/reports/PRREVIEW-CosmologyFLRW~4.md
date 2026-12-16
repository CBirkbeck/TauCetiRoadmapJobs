# Review of CosmologyFLRW (pull request #6394 at c9fd30f)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings, both one-line repairs. The Einstein static model of §2.4 is given a curvature relation that has lost the factor `a₀²`, so the model as described does not solve the first-order equation unless `a₀ = 1`; and the barotropic density scaling of §2.1 is false at `c = 0`, which the README and `Suggested.lean` both allow (a counterexample is proved in Lean below). The three findings of the previous review are otherwise repaired. There are three small corrections and one format note; no cited book or article could be read, which is left to the human reviewers with the scope question.

## R01 (P1) — The Einstein static model of §2.4 does not solve the first-order Friedmann equation unless `a₀ = 1`

§2.4 (line 97) asks to construct and verify the model `a ≡ a₀` on `Spherical k h` with "`1/k² = (4 π G / c²) (ρ₀ + p₀ / c²)` (for dust `p₀ = 0`: `Λ c² = 4 π G ρ₀` and `1/k² = Λ`)". With `a' = a'' = 0` the second-order equation gives `Λc² = 4πG(ρ₀ + 3p₀/c²)`, as written, and the first-order equation then reads `c²/(k² a₀²) = (8πG/3)ρ₀ + Λc²/3 = 4πG(ρ₀ + p₀/c²)`: the curvature relation is `1/(k² a₀²) = (4πG/c²)(ρ₀ + p₀/c²)`, and for dust `1/k² = Λ a₀²`. Instance: `a₀ = 2`, `G = c = 1`, `ρ₀ = 1`, `p₀ = 0` gives `Λ = 4π`; with the README's `1/k² = 4π` the right side of the first-order equation is `8π/3 − 4π/4 + 4π/3 = 3π`, not `0`. The formalisation the section cites has the factor (`k c² / a² = 4 π G ρ` in `Physlib/Cosmology/FLRW/Solutions.lean`, section C).

Write `1/(k² a₀²) = (4πG/c²)(ρ₀ + p₀/c²)` and, for dust, `1/k² = Λ a₀²`; or fix `a₀ = 1`.

## R02 (P2) — `barotropic_density_scaling` is false at `c = 0`, which neither the README nor the Lean statement excludes

The exponent `−3(1+w)` comes from `p/c² = wρ`, which needs `c ≠ 0`. With `c : ℝ` unconstrained (§2.1, line 67; `Suggested.lean`, lines 154–158), `c = 0` gives `p ≡ 0` and `p/c² = 0`, so the continuity equation is `ρ' = −3Hρ` and `ρ = C a⁻³` whatever `w` is. Instance: `a = exp` on all of `ℝ`, `w = 1`, `c = 0`, `ρ(t) = exp(−3t)`: all three hypotheses hold, and `ρ = C·a^(−6)` would give `C = 1` at `t = 0` and `e⁻³ = e⁻⁶` at `t = 1`. I proved the negation of the Lean statement from this instance on a copy of the file (no `sorry`; axioms `propext`, `Classical.choice`, `Quot.sound`). The cited formalisation does not have the problem because its speed of light is a positive real by type; the passage to `c : ℝ` lost that here, and only here: the other statements were checked at `c = 0` and hold.

Add `c ≠ 0` (or `0 < c`) to the README statement and `(hc : c ≠ 0)` to the Lean one.

## C01 — The Λ-folding equivalence of §2.1 is named but not stated

§2.1 ends "… and the Λ-folding equivalence `friedmannSolution_iff_addCosmologicalConstant` (requiring `G ≠ 0`)" (line 67), attached to the sentence about the density scaling. A reader has the name only, and `Suggested.lean` does not declare it. State it: for `G ≠ 0`, `(U, F, Λ, G, c)` is a Friedmann solution if and only if `(U, F + Λ-fluid, 0, G, c)` is, where the Λ-fluid has `ρ_Λ = Λc²/(8πG)` and `p_Λ = −ρ_Λ c²` (I checked both equations: `(8πG/3)ρ_Λ = Λc²/3` and `−(4πG/3)(ρ_Λ − 3ρ_Λ) = Λc²/3`), in a sentence of its own.

## C02 — The age bound of §2.3 has one name in the README and another in the Lean file, and different hypotheses on `c`

The README (line 87) names the bounds `lt_of_mem_I` and `bddBelow_I` and asks for `0 < c`; `Suggested.lean` (line 199) states both in one theorem `FLRW.bddBelow_I_of_friedmann_nonneg`, which the README never mentions, with `c ≠ 0`, and only under the second of the README's two alternative hypotheses (the first, `Λ = 0`, `ρ ≥ 0`, `p ≥ 0`, implies it). Name the Lean theorem in §2.3 and give one hypothesis on `c`. (Neither is needed for the bound: at `c = 0` the condition is `ρ ≥ 0` and `a''/a = −(4πG/3)ρ ≤ 0`.) Likewise §2.4 and §3.1 ask for `0 < c` or `c ≠ 0` in the de Sitter statements, which the Lean statements rightly omit.

## C03 — The description was written for the first head

It lists "**Layer 0:** `Time` … `SpeedOfLight`", "`cubeCosmologicalConstant`", "`numCross`/`quantumDefect` counting", "faithful-port layers" and a port of `nrs3-de-sitter`; the folder has no Layer 0 (it works over `ℝ` with `deriv`), Layer 3 is §3.1 alone, and the README presents Physlib as bibliography. It says the consumer "re-anchors `cosmologicalConstantBits` to this roadmap", while the README now says the cross-reference is left to that roadmap, and it names a library pull request by number. A description of this head: three layers (scale-factor kinematics and the Friedmann pair; continuity, density parameters, ΛCDM, exact solutions; de Sitter horizon radius, area and `entropyCosmologicalConstant`), supplier Mathlib only.

## N01 — Five locator lines say the locators are "pending verification"

§§1.1, 1.2, 1.4, 2.1 and 2.2 carry "*(exact equation/page locators pending verification)*" or a variant. That is a note on the state of the text, not a locator, and every book locator is a whole section or chapter (`§5.2`, `Ch. 12`, `Ch. 5`, `§1.5`). Give the equation numbers once read from the book and drop the parentheses; where a formula is the roadmap's own extension of the source (the `Λ` and `c` terms, the density parameters), say so instead.

## Questions for the author

- Does Wald §5.2 state the Friedmann pair with `Λ` and explicit `G`, `c`, and does it define the density parameters and the closure identity cited to it in §2.2? As far as I recall it works with `G = c = 1` and `Λ = 0` in its main equations; I could not open the book. If so, §§1.4 and 2.2 should say the `Λ`, `c` terms are added here, and §2.2 would be better cited to Weinberg §1.5.
- Which section of Gibbons–Hawking gives `r_H = √(3/Λ)` and the area `12π/Λ`? The journal page refused access.

## Verified sound

Earlier findings at this head. R01 (age bounds under insufficient hypotheses): repaired, "under `G > 0`, `0 < c`, `a'(t₀) > 0`, and either (`Λ = 0`, `ρ ≥ 0`, `p ≥ 0` on `U.I`) or (`ρ + 3p/c² ≥ Λc²/(4πG)` on `U.I`)", with the exponential model as negative control. R02 (targets without hypotheses or data): partly; the Hubble identities carry `deriv U.a t ≠ 0`, Milne is on `Saddle 1`, the power-law family has its fluid, the scaling is stated; the Einstein static relation is wrong (R01 above) and the scaling lacks `c ≠ 0` (R02 above). R03 (Layer 0 duplicates `ℝ`, `deriv`): repaired, the layer is gone. C01, C02, C04, C05, C06, C08 repaired; C07 moot; C03 (description) not, see C03; N01 mostly (the Placement paragraph declares undeclared names proposed; C01, C02 above), N02 partly (N01 above).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §1.1 geometry, curvature | `k → −k`; `k → ∞` | `(−k)sin(−r/k) = k sin(r/k)`; curvature `1/k²`, `0`, `−1/k²`; `k sin(r/k) → r` | true | none |
| §1.2 Λ-fluid | both equations, `G ≠ 0`; `c = 0` | `(8πG/3)ρ_Λ = Λc²/3`; `−(4πG/3)(ρ_Λ − 3ρ_Λ) = Λc²/3`; `c = 0`: all `0` | consistent | C01 |
| §1.3 `deriv_hubbleConstant` | quotient rule on open `I` | `(a''a − a'²)/a²` | true | none |
| §1.3 two `q`–`H` identities | `a' ≠ 0`; `a = 1+t²` at 0 excluded | `−1 − (a''a − a'²)/a'² = −a''a/a'²`; `−H²(1+q) = −(a'² − a''a)/a²` | true | none |
| §1.3 Big-Bang bound (headline) | `t < t₀`, `t > t₀`; Check `(t/t₀)^{2/3}` | mean value: `a(t) ≤ a(t₀) + a'(t₀)(t−t₀)`; `0 < a` gives `t > t₀ − a/a'`; Check `t₀ − 3t₀/2 = −t₀/2` | true | none |
| §1.4 Friedmann pair | read against cited formalisation | same two right-hand sides | consistent | none |
| §2.1 pair ⇒ continuity (headline) | generic; `G = 0`; `c = 0` | `a''/a − H² = −4πG(ρ+p/c²) + kc²/a²` gives `ρ' = −3H(ρ+p/c²)`; `G = 0` false (needed); `c = 0` true | true | none |
| §2.1 first + continuity ⇒ second (headline) | `a ≡ 1, p ≡ 1`; `G = 0`; `c = 0` | counterexample `0 = −4π/c²` at `a' = 0`; `G = 0`: `a''/a = H² + kc²/a² = Λc²/3`; `c = 0` consistent | true | none |
| §2.1 density scaling (headline) | `w = 0, 1/3, −1`, `c ≠ 0`; `c = 0, w = 1, a = eᵗ` | `(ρ a^{3(1+w)})' = 0`; `c = 0`: `ρ = e^{−3t}`, claim needs `e⁻³ = e⁻⁶` | false at `c = 0` | R02 |
| §2.2 closure (headline) | generic; `G = 0`; `H = 0` excluded | sum `= ((8πG/3)ρ + Λc²/3 − kc²/a²)/H² = 1`; `G = 0`: `0 + Ω_Λ + Ω_K = 1` | true | none |
| §2.3 ΛCDM (headline) | generic; `a' = 0`; `G = 0` | both `(4πG/(3H²))(ρ_m + 2ρ_r) − Λc²/(3H²)`; both `0`; both `−Λc²/(3H²)` | true | none |
| §2.3 acceleration criterion, `a' ≠ 0` | `a > 0`, `G > 0`; `k ≤ 0, Λ ≥ 0, ρ > 0` | `a'' > 0 ⇔ ρ+3p/c² < Λc²/(4πG)`; `H² ≥ (8πG/3)ρ > 0` | true | none |
| §2.3 age bounds (headline) | condition into second equation; `c = 0`; negative control | `a''/a ≤ −Λc²/3 + Λc²/3 = 0`, then §1.3; control `ρ+3p/c² = −2ρ₀ < 0`, `H² = 8πGρ₀/3` both equations | true | C02 |
| §2.3 Checks | Einstein–de Sitter; de Sitter | `q = (2/9)/(4/9) = 1/2`, `Ω_m = 1`; `q = −1`, `Ω_Λ = 1` | true | none |
| §2.4 power law | `α = 1/2, 2/3`, general `α ≠ 0` | `H = α/t`; `−(4πG/3)ρ(2/α − 2) = α(α−1)/t²`; `w = 1/3, 0` | true | none |
| §2.4 Milne | `Saddle 1`, `c > 0` | `1/t² = c²/(ct)²`; second `0 = 0` | true | none |
| §2.4 Einstein static | `a₀ = 2`, `G = c = ρ₀ = 1`, `p₀ = 0` | needs `1/(k²a₀²) = 4πG(ρ₀+p₀/c²)/c²`; README's relation leaves `3π ≠ 0` | false unless `a₀ = 1` | R01 |
| §2.4 de Sitter (headlines) | `σ = ±1`; `c = 0`; `a₀ ≠ 0` | `H² = σ²Λc²/3`; `a''/a = Λc²/3`; `c = 0`: `0 = 0` | true | none |
| §3.1 area, monotonicity | `Λ > 0`; `S = N log 2` | `4π·3/Λ = 12π/Λ`; area `4ℓ²N log 2` | true (labelled sanity checks) | none |
| §3.1 de Sitter at `Λ(S, ℓ)` (headline) | `S > 0`, `ℓ ≠ 0` | `Λ = 3π/(ℓ²S) > 0`; `H² = Λc²/3 = πc²/(ℓ²S)` | true | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope | LorentzianGeometry (Robertson–Walker `I ×_a Σ`) | yes, on main, §2.2 | yes: `−dt² + a(t)² h`, Check `Ric(∂_t, ∂_t) = −3a''/a` | owner of the spacetime; not a supplier |
| Scope | HorizonThermodynamicsAndUnruh (`bekensteinHawkingEntropy`) | yes, open pull request, Conventions | yes: `A / (4 ℓ²)` | owner; not a supplier |
| Scope, §3.1 Check | TightBindingAlphaModel (`cosmologicalConstantBits`) | yes, open pull request, §2.2 | yes: `3π/(ℓ² N log 2)`, equal to `entropyCosmologicalConstant (N log 2) ℓ` | consumer; cross-reference left to it |

- Source locators checked against the text: 0 of 13 (8 Wald, 2 O'Neill, 1 Weinberg, 1 Peebles, 1 Gibbons–Hawking); none readable. The 5 cited files of the prior formalisation exist and were read for statements (Einstein static relation, age bounds, ΛCDM, field names).
- Library at the pin: no `Friedmann`, `Hubble` or `FLRW` in the pinned Mathlib or Tau Ceti (search of both source trees).
- Cross-roadmap citations resolved: 3 (table). Search of main and all open heads for Friedmann, Hubble, Robertson–Walker, the two cosmological-constant names: only the three roadmaps of the table and LorentzianGeometry's examples.
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (15). The file has no section variables; the 34 elaborated types agree with the README except as in R02 and C02.
- Probes on a copy: negation of `barotropic_density_scaling` proved (R02); `simp` with the definitions unfolded closes none of `deriv_hubbleConstant`, `deSitterScaleFactor_firstOrderFriedmann`, the monotonicity statement.
- Dependency check: `depcheck: 37 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the folder.
- Headlines listed: Big-Bang bound (§1.3), the two continuity implications and the scaling (§2.1), closure (§2.2), ΛCDM deceleration and age bound (§2.3), de Sitter solution (§2.4), de Sitter at the entropic `Λ` (§3.1): all stated in `Suggested.lean`.
- Downstream use: ΛCDM deceleration identity, 6 clauses: model → §1.2 `FLRW`; solution → §1.4 `FriedmannSolution`; split of the fluid → hypotheses; dust and radiation → §2.1 `barotropicPressure`; `Ω`, `Ω_Λ` → §2.2; `q` → §1.3.
- Downstream use: `12π/Λ = 4ℓ²N log 2` for TightBindingAlphaModel §2.2, 3 clauses: area → §3.1 `deSitterHorizonArea_eq`; `Λ(S, ℓ)` → §3.1 `entropyCosmologicalConstant`; `S = N log 2` → the consumer.

Overlap check: read HorizonThermodynamicsAndUnruh, EinsteinEvolutionAndBlackHolesDictionary, LorentzianGeometry, TightBindingAlphaModel; Robertson–Walker and de Sitter spacetimes: LorentzianGeometry §2.2; area–entropy law: HorizonThermodynamicsAndUnruh; `Λ = 3π/(ℓ²S)`: this roadmap, its `N log 2` case in TightBindingAlphaModel; nothing else shared.

Source independence: 8 passages compared with 1 source (five Physlib files: docstrings of the structures, the two equations, the age bounds, the ΛCDM statement, the solutions summary), no sentence shared; declaration and field names agree with it (to the human reviewers); largest share Wald, 8 of 13 locators; contents of Wald not readable, so not compared; against Physlib's file list, §§2.1–2.4 correspond to four of its twelve files in an order the *Needs:* lines force (§1.4 before all of Layer 2).

Research link: Layers 1–2 are the Friedmann equations and ΛCDM kinematics as in Wald (1984) §5.2 and Weinberg (2008) §1.5; §3.1 is the de Sitter horizon of Gibbons–Hawking (1977). Rests on the README's references only; none of the texts was read.

## Not verifiable

- Wald, *General Relativity*, §5.2 (all eight locators, including the five the README marks unverified and pp. 97–99): book, no legal copy.
- O'Neill Ch. 12, Peebles Ch. 5, Weinberg §1.5: books, no legal copy.
- Gibbons–Hawking, Phys. Rev. D 15 (1977): the DOI's page refused access; no other legal copy found.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The folder is classified math.MP; its content is definitions and scalar ODE algebra of physical cosmology. §3.1's constant `3π/(ℓ²S)` has TightBindingAlphaModel as its named consumer, which calls its own identification "proposed in this roadmap (no external source)".
- **Licence.** Names, field names and statements of `Suggested.lean` (`FLRW`, `FriedmannSolution`, `FLRW.decelerationParameter_lambdaCDM`, `deSitterScaleFactor_firstOrderFriedmann`) agree with `leanprover-community/physlib` (Apache 2.0), `Physlib/Cosmology/FLRW/`; the README credits it. The description also names `nrs3-de-sitter`, which I did not locate.
- **Not tested.** Wald (8 of 13 locators) and every other cited book and article could not be read: no locator was checked against its text, and wording and arrangement were not compared with them.
