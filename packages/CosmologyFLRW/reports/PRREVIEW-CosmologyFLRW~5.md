# Review of CosmologyFLRW (pull request #6394 at cf75c60)

**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired (the Einstein static relation of §2.4 now carries `a₀²`, and the barotropic scaling of §2.1 requires `c ≠ 0` in the README and in `Suggested.lean`), and the repair introduced no false statement; the new Λ-folding equivalence was proved on a copy of the file for every `c`, including `c = 0`. There is one small correction (a scope sentence still claims the horizon bridge the change removed) and one format note, neither blocking. No cited book could be read, which is left to the human reviewers with the scope question.

## C01 — The scope paragraph still says the roadmap owns the de Sitter horizon-entropy bridge

In the first bullet of "Scope and ownership" (line 10): "`CosmologyFLRW` owns only the **scale-factor ODE system**, conservation laws, density parameters, exact scale-factor solutions, and the de Sitter horizon-entropy bridge". The change removed Layer 3 and the three horizon definitions, and the next bullet says horizon entropy and the entropic cosmological constant are "not part of this roadmap", so a reader looking for the owner of the bridge is sent to a layer that is not there. Drop ", and the de Sitter horizon-entropy bridge" from the sentence.

## N01 — The closing line of the references reports what was not checked

"The book locators above are section or chapter level: equation numbers were not checked against the books." is a note on the state of the text, not a locator. Either give the equation numbers once they are read, or leave the section-level locators without the sentence.

## Questions for the author

- Does Wald §5.2 define the density parameters and state the closure identity cited to it in §2.2? As far as I recall it works with `Λ = 0` and `G = c = 1` in its main equations; I could not open the book. If it does not, Weinberg §1.5 would be the better locator, as in §2.3.

## Previous findings

- R01 — repaired: "`1/(k² a₀²) = (4 π G / c²) (ρ₀ + p₀ / c²)` (for dust `p₀ = 0`: `Λ c² = 4 π G ρ₀` and `1/k² = Λ a₀²` …)"; recomputed, row below.
- R02 — repaired: §2.1 "if `c ≠ 0`, `F.p = barotropicPressure w F.ρ c`, …" with the `c = 0` instance as negative control; `Suggested.lean` has `(hc : c ≠ 0)`.
- C01 — repaired: the Λ-folding equivalence is stated in a paragraph of its own for `G ≠ 0`, and declared in `Suggested.lean` with `cosmologicalConstantDensity` and `addCosmologicalConstant`.
- C02 — repaired: §2.3 names `FLRW.bddBelow_I_of_friedmann_nonneg` with `G > 0`, `c ≠ 0`, `a'(t₀) > 0`, `ρ + 3p/c² ≥ Λc²/(4πG)`, as the Lean statement has; the de Sitter statements of §2.4 carry no hypothesis on `c`.
- C03 — repaired: title and description describe two layers, the Λ-folding equivalence, Mathlib as only supplier and the horizon material as outside the roadmap; no sentence contradicts this head.
- N01 — partly repaired: the five "pending verification" parentheses are gone and §1.4 says the explicit `Λ`, `G`, `c` form is the roadmap's own; one closing sentence remains (N01 above).

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| §2.4 Einstein static | `a' = a'' = 0`; `a₀ = 2`, `G = c = ρ₀ = 1`, `p₀ = 0` | second: `Λc² = 4πG(ρ₀+3p₀/c²)`; first: `c²/(k²a₀²) = (8πG/3)ρ₀ + (4πG/3)(ρ₀+3p₀/c²) = 4πG(ρ₀+p₀/c²)`; instance `Λ = 4π`, `1/k² = 16π`, `8π/3 − 4π + 4π/3 = 0` | true | none |
| §2.1 barotropic scaling (headline) | `c ≠ 0`, `w = 0, 1/3, −1, 1`; earlier counterexample at `c = 1`; empty `I` | `p/c² = wρ`, `(ρ a^{3(1+w)})' = 0` on an open order-connected set; `a = exp`, `ρ = e^{−3t}`, `w = 1`: continuity reads `−3 = −6`, hypothesis fails (proved in Lean) | true | none |
| §2.1 Λ-folding equivalence | `G ≠ 0`, all `c`; `c = 0`; `G = 0` | first: `(8πG/3)(ρ+ρ_Λ) = (8πG/3)ρ + Λc²/3`; second: `−(4πG/3)(ρ_Λ − 3ρ_Λ) = Λc²/3`; `c = 0`: `ρ_Λ = 0` and `Λc²/3 = 0`; `G = 0`: `ρ_Λ = 0` (junk), false for `Λc² ≠ 0`, so `G ≠ 0` needed | true; both pointwise equivalences proved in Lean without `sorry` | none |
| §2.3 age bound (headline) | condition into the second equation, `G > 0`, `c ≠ 0` | `a''/a ≤ −(4πG/3)·Λc²/(4πG) + Λc²/3 = 0`, then §1.3 with `a(t₀)/a'(t₀) = 1/H(t₀)`; `Λ = 0`, `ρ, p ≥ 0` gives `ρ + 3p/c² ≥ 0` | true; README and Lean hypotheses equal | none |
| §2.4 de Sitter (headlines) | `σ = ±1`, `c = 0`, no hypothesis on `c` | `H² = σ²(Λ/3)c² = Λc²/3`; `a''/a = Λc²/3`; `c = 0`: `a ≡ a₀`, `0 = 0` | true | none |

The rows for untouched statements stand as in the previous review, of `c9fd30f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership | HorizonThermodynamicsAndUnruh (area–entropy law) | yes, open pull request, Conventions and §§2.1–2.2 | yes: `bekensteinHawkingEntropy A ℓ = A / (4 ℓ²)` | named as owner, not a supplier |
| Scope and ownership | TightBindingAlphaModel §2.2 (`cosmologicalConstantBits`) | yes, open pull request, §2.2 "Boundary-bit cosmological constant" | yes: `0 < cosmologicalConstantBits N ℓ` and the horizon-area identity | named as owner, not a supplier |
| Scope and ownership | LorentzianGeometry (Robertson–Walker spacetime) | yes, on main, §2.2 | yes | unchanged passage |

- Source locators checked against the text: 0 of 12 (8 Wald, 2 O'Neill, 1 Weinberg, 1 Peebles); none readable. Three files of the cited prior formalisation (`Basic.lean`, `FriedmannSolution.lean`, `Solutions.lean`) were read for the changed statements: the Einstein static relation there has the factor `a²`, the Λ-folding equivalence has `G ≠ 0`.
- Library at the pin: no declaration opened; the changed statements use only `deriv`, `Real.pi`, `Real.sqrt`, `Real.exp`, real powers.
- Cross-roadmap citations resolved: 3 (table). No roadmap on main or at an open head cites this roadmap, its removed §3.1, or the three removed horizon names (search of all of them).
- Elaboration: `Suggested.lean` elaborates, `sorry` the only warning (13). No section variables; the 31 elaborated types agree with the README, including the three added declarations and `(hc : c ≠ 0)` on the scaling.
- Probes on a copy: the two pointwise halves of the Λ-folding equivalence proved (axioms `propext`, `Classical.choice`, `Quot.sound`); `simp` with the definitions unfolded does not close the equivalence, so it is not padding.
- Automatic checks: all passed on this head (rerun); dependency check `depcheck: 39 roadmaps, 143 edges, 0 problem(s)`, no UPWARD or CYCLE line. No change outside the folder.
- Headlines: Big-Bang bound (§1.3), the two continuity implications, the scaling and the Λ-folding equivalence (§2.1), closure (§2.2), ΛCDM deceleration and age bound (§2.3), de Sitter solution (§2.4): all stated in `Suggested.lean`. The §3.1 headline left with its layer.

Overlap check: read HorizonThermodynamicsAndUnruh, EinsteinEvolutionAndBlackHolesDictionary, LorentzianGeometry, TightBindingAlphaModel; Robertson–Walker and de Sitter spacetimes: LorentzianGeometry §2.2; area–entropy law: HorizonThermodynamicsAndUnruh; `Λ` from horizon bits: TightBindingAlphaModel §2.2, no longer stated here; nothing else shared.

Source independence: changed passages only; 4 passages compared with 1 source (Physlib `Basic.lean` and `FriedmannSolution.lean`: the docstrings of the Λ-density, the folded fluid and the equivalence, and the Einstein static relation in `Solutions.lean`), no sentence shared; names agree with it (to the human reviewers); largest share Wald, 8 of 12 locators, not readable, so not compared; the change removes a layer and reorders none.

Research link: Layers 1–2 are the Friedmann equations and ΛCDM kinematics as in Wald (1984) §5.2 and Weinberg (2008) §1.5. Rests on the README's references only; none of the texts was read.

## Not verifiable

- Wald, *General Relativity*, §5.2 (all eight locators, pp. 97–99 included; the README says its equation numbers were not checked): book, no legal copy.
- O'Neill Ch. 12, Peebles Ch. 5, Weinberg §1.5: books, no legal copy.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Scope.** The folder is classified math.MP; its content is definitions and scalar ODE algebra of physical cosmology (`TauCetiRoadmap/CosmologyFLRW/README.md`, Layers 1–2). The horizon-entropy layer of the earlier heads is gone.
- **Licence.** Names, field names and statements of `Suggested.lean` (`FLRW`, `FriedmannSolution`, `addCosmologicalConstant`, `friedmannSolution_iff_addCosmologicalConstant`, `FLRW.decelerationParameter_lambdaCDM`) agree with `leanprover-community/physlib` (Apache 2.0), `Physlib/Cosmology/FLRW/`; the README credits it.
- **Not tested.** Wald (8 of 12 locators) and every other cited book could not be read: no locator was checked against its text, and wording and arrangement were not compared with them.
