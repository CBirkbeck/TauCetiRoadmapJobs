# Review of HorizonThermodynamicsAndUnruh (pull request #4384 at efc8be5)

**Verdict:** needs changes

**Summary.** Changes are needed. All thirteen statements are elementary facts about real or complex scalars that follow by unfolding the definitions, so none of them is the Unruh, Bekenstein–Hawking, Gibbons–Hawking or Landauer result its name announces; the "KMS periodicity" of Layer 1 is not the KMS condition, the erasure bound has its conclusion as its hypothesis, and no target carries a source locator. There are four findings, three small corrections and two format notes; whether the subject as planned is in the project's scope is left to the human reviewers.

## R01 (P1) — No statement of the roadmap is a theorem about a horizon, a field or a state: each is an elementary fact about scalars that holds by unfolding the definitions

An implementer who proves every target has formalised none of the results the summary calls "three foundational results in semiclassical horizon thermodynamics". The Unruh temperature is introduced as the definition `a / (2 * π)` and its two theorems are `a / (2π) · (2π / a) = 1` and `0 < a / (2π)`; the area law of 2.1 is `N · (4ℓ² log 2) / (4ℓ²) = N log 2`, true because the bit area was defined as `4ℓ² log 2`; 3.1, 3.2 are the same kind of cancellation among five free positive reals. On a copy of the Lean file, nine of the thirteen close after unfolding with one of `field_simp`, `positivity`, `ring`, a `simp only` with `Real.cosh_sq`, or (for 3.3) a rewrite with 3.1 and 3.2. The other four I computed by hand: the two derivative identities are `cosh² − sinh² = 1` after differentiating, the period is `sinh(z + 2πi) = sinh z` and `cosh(z + 2πi) = cosh z`, and the minimality is `cos(aβ) = 1 ⇒ aβ ≥ 2π`. No statement mentions a spacetime, a quantum field, a state or an entropy functional; the theorems are about free scalars only.

The smallest change that makes the roadmap say what its title says: state the theorem behind each name on real carriers, or name it in the module docstring of `Suggested.lean` as not statable and say which carrier is missing, and keep the scalar formulas as Conventions and Checks. For Layer 1 the theorem is that the vacuum of a Wightman or free field, restricted to the algebra of the right wedge, is a KMS state at inverse temperature `2π` for the boost flow (Bisognano–Wichmann 1975; equivalently `β = 2π/a` in the proper time of the worldline of acceleration `a`). Its carriers are within reach: `TauCeti.CStarAction.IsKMSState` (Tau Ceti, `TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean`), VonNeumannAlgebras V10.KMS, and the free scalar net of RelativisticQuantumFieldTheory; no roadmap on main states the wedge theorem (I found none in RelativisticQuantumFieldTheory, VonNeumannAlgebras or QuantumFoundations). For Layers 2 and 3 the README must say which mathematical theorem is planned (for instance the thermal character of the de Sitter vacuum at `H / (2π)` for Gibbons–Hawking) and on which supplier; if none is, the formulas are conventions, not layers.

## R02 (P2) — The periodicity of `sinh` and `cosh` in imaginary proper time is not the KMS condition, and KMS states already have an owner

Layer 1, item 2 is headed "Imaginary-time KMS periodicity" and the scope section (line 36) says the roadmap "owns the … imaginary-time KMS periodicity", with "KMS operator states" left to QuantumFoundations (line 37). The KMS condition is a property of a state with respect to a one-parameter automorphism group: a strip-analytic function `F` with `F(t) = φ(a α_t(b))`, `F(t + iβ) = φ(α_t(b) a)`. The target states `Function.Periodic (timeC a)` and `Function.Periodic (spaceC a)`: there is no state, no algebra and no dynamics, so it is neither the KMS condition nor a consequence of it. The stated owner is also wrong: QuantumFoundations does not mention KMS at all; KMS states are `TauCeti.CStarAction.IsKMSState` at the pin and VonNeumannAlgebras V10.KMS on main.

Rename item 2 to what it proves (periodicity of the complexified worldline under `τ ↦ τ + 2πi/a`), drop "KMS" from line 36, and in line 37 name VonNeumannAlgebras V10.KMS and the Tau Ceti declaration as the owner of KMS states. If R01 is repaired by stating the wedge theorem, the periodicity becomes a Check on its inverse temperature.

## R03 (P2) — The bit-erasure bound of 3.3 has its conclusion as its hypothesis

Item 3.3 and `erase_bit_costs_horizonBitEnergy` assume `gibbonsHawkingTemperature kB hbar H * areaEntropy kB G hbar c (bitArea G hbar c) ≤ Q` and conclude `horizonBitEnergy G hbar c H ≤ Q`. By 3.1 the entropy factor is `kB log 2`, and by the chain identity of 3.2 the left side is then `horizonBitEnergy G hbar c H`: both sides equal `ħ H log 2 / (2π)`, so the statement is `x ≤ Q → x ≤ Q`. I confirmed it on a copy: rewriting the hypothesis with 3.1 and the chain identity gives the conclusion exactly. Nothing in it is an erasure, a heat or a process, so it is not a Landauer bound.

Remove the implication as a target (the equality `T_GH · S(bitArea) = horizonBitEnergy` is what it contains, and it is 3.1 with 3.2), or state Landauer's bound on a real carrier: a channel or a process on a system with an entropy, with `Q` the heat it dissipates.

## R04 (P2) — No target has a source locator, so no stated result is tied to the six references

The references are a list of six articles; no layer item, Check or docstring cites a theorem, equation, section or page of any of them, so a reader cannot tell which claim of which paper each target is meant to be, and the description's "published references" cannot be checked against anything. In particular the "characterization of the bit area" of 2.2 and the quantity "horizon bit energy" of Layer 3 are attributed to no source.

Give each item its locator (equation or section number) in the source that states it; for an item no source states, say so in the item (it is then the roadmap's own definition, and a convention rather than a cited result).

## C01 — The summary promises an antiperiodicity that no target states

The second paragraph says Layer 1 "establishes imaginary-time antiperiodicity at `i π / a`". Layer 1 has no such item and the Lean file no such statement (the fact itself is true: `sinh(z + iπ) = −sinh z`, `cosh(z + iπ) = −cosh z`). The same sentence says "minimal positive period `2 π / a`", while the target bounds only purely imaginary periods `β i` of `spaceC a`. Add the antiperiodicity as an item or cut the clause, and say "minimal imaginary period".

## C02 — The hypotheses of the README and of the Lean file differ, and several are positivity where non-vanishing is what is used

The Conventions give all of `kB G hbar c H` as `> 0`; the Lean theorems carry no hypothesis on `H`, and `areaEntropy_bitArea` none on `kB`. Item 1.1 puts `a ≠ 0` on all three identities, while `sq_sub_sq` has no hypothesis (it holds at `a = 0` only through division by zero: `0 − 0 = 1/0 = 0`); `velocity_norm` does need it (at `a = 0` the left side is `0`, which I checked on a copy). In `clausius_density` only `kB ≠ 0` and `hbar ≠ 0` are used: `c` is free and at `G = 0` both sides are `0`. State one set of hypotheses in both files.

## C03 — Layer 1 and Layer 2 are in natural units and Layer 3 is not, and the Conventions do not say so

`unruhTemperature a = a / (2π)` is `ħ a / (2π c k_B)` with `ħ = c = k_B = 1`, and `bekensteinHawkingEntropy` is in units of `k_B`, while `gibbonsHawkingTemperature kB hbar H = ħ H / (2π k_B)` and `areaEntropy` carry the constants. A reader comparing the Unruh and Gibbons–Hawking temperatures finds two normalisations of the same formula. Say in the Conventions which layers set `ħ = c = k_B = 1`. Layer 2, item 2 also reuses the letter `a`, the acceleration of Layer 1, for a length.

## N01 — The docstrings cite items "1.1", "2.2", "3.3" that the README does not number that way

The layers list their targets as items 1, 2, 3 of a numbered list. Headings `### 1.1 …`, `### 1.2 …` would make the docstrings' references resolve.

## N02 — The fourteen definitions of the Lean file have no docstrings, and five names say nothing about their object

`time`, `space`, `sq_sub_sq`, `period_ge`, `chain_eq` would be easier to find as, say, `rindlerTime`, `rindlerSpace`, `rindlerSpace_sq_sub_rindlerTime_sq`. The module docstring also does not say which headline theorems are not statable at the pins.

## Questions for the author

- Bekenstein's 1973 article is cited for the area law. Is the one-bit area `4ℓ² log 2` (coefficient `1/4`) taken from it, or from Hawking 1975? I recall a different coefficient in the 1973 article and could not read it (paywalled), so I ask.
- The open roadmap TightBindingAlphaModel names this roadmap as the supplier of `planckLengthSq`, `bitArea` and the "boundary-bit area law". Which statement of this roadmap, beyond the definitions, does it use?

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| `sq_sub_sq` | a = 0; a ≠ 0 | a=0: 0 − 0 = 1/0 = 0. a≠0: (cosh² − sinh²)/a² = 1/a² | true, unfolding + `Real.cosh_sq` closes it | R01, C02 |
| `velocity_norm` | a = 0; a ≠ 0 | a=0: both functions are 0, lhs 0 ≠ 1 (proved on a copy). a≠0: cosh² − sinh² = 1 | true, `a ≠ 0` needed | R01 |
| `acceleration_norm` | a = 0; a ≠ 0 | a² cosh² − a² sinh² = a²; a=0: 0 = 0 | true, hypothesis unused | R01, C02 |
| `worldlineC_periodic_two_pi` | a ≠ 0; a < 0 | a(τ + 2πi/a) = aτ + 2πi; sinh, cosh have period 2πi | true | R01, R02 |
| `period_ge` | τ = 0; a < 0 | cosh(aβi) = cos(aβ) = 1 ⇒ aβ = 2πk, k ≥ 1, β ≥ 2π/a | true; only imaginary periods | C01 |
| `unruhTemperature_mul_period` | a ≠ 0 | a/(2π) · 2π/a = 1 | true by `field_simp` | R01 |
| `unruhTemperature_pos` | a = −1 | a>0: positive; a = −1: −1/(2π) < 0 (proved on a copy) | true by `positivity` | R01 |
| `bekensteinHawkingEntropy_boundaryArea` | N = 0, 1; ℓ ≠ 0 | N·4ℓ² log 2 /(4ℓ²) = N log 2; N=0: 0 = 0 | true by `field_simp`; circular with the definition | R01 |
| `bekensteinHawkingEntropy_eq_iff` | N = 0 (excluded), N = 1 | N a²/(4ℓ²) = N log 2 ⇔ a² = 4ℓ² log 2 for N ≥ 1; N=0 would make lhs true for all a | true both ways by `field_simp` | R01 |
| `areaEntropy_bitArea` | kB = 0 | kB c³ · 4(Għ/c³) log 2 /(4Għ) = kB log 2; kB=0: 0 = 0 | true by `field_simp` | R01, C02 |
| `clausius_density` | G = 0, c free | ħH/(2πkB) · kB c³/(4Għ) = Hc³/(8πG); G=0: 0 = 0 | true; only kB, ħ ≠ 0 used | R01, C02 |
| `chain_eq` | generic positive | lhs ħH log 2/(2π); rhs Hc³/(8πG) · 4Għ log 2/c³ = ħH log 2/(2π) | true by `field_simp; ring` | R01 |
| `erase_bit_costs_horizonBitEnergy` | rewrite hypothesis | hypothesis lhs = ħH log 2/(2π) = conclusion lhs | `x ≤ Q → x ≤ Q` | R03 |
| "KMS periodicity" (Layer 1.2, line 36) | definition of KMS at the pin | `IsKMSState` takes an action, β and a state; target has none | misnamed | R02 |
| Summary: antiperiodicity at iπ/a | z ↦ z + iπ | sinh, cosh change sign: true, but no target | promised, not stated | C01 |

- Downstream use: the Unruh effect (summary and title; the vacuum is thermal at `a/(2π)` for the accelerated observer), 4 clauses: field and vacuum → no provider; wedge algebra → no provider; boost flow → no provider; KMS at β = 2π/a → no provider here (carrier `TauCeti.CStarAction.IsKMSState` exists). Raised as R01.
- Downstream use: Bekenstein–Hawking area law and Gibbons–Hawking temperature, as theorems: horizon, entropy, state → no provider; only the formulas are defined. Raised as R01.
- Source locators checked against the text: 0 (the README has none; the seeded sample found no targets, so all 13 statements were computed instead).
- Library declarations opened: `TauCeti.CStarAction.IsKMSFunction` and `IsKMSState` (`TauCeti/Analysis/CStarAlgebra/Action/KMS/Basic.lean`); no Rindler, Unruh or Bekenstein declaration in the pinned Mathlib or Tau Ceti.
- Cross-roadmap mentions resolved: LorentzianGeometry and QuantumFoundations are on main; QuantumFoundations has no KMS content (R02); VonNeumannAlgebras V10.KMS read.
- Dependency check: `depcheck: 51 roadmaps, 247 edges, 0 problem(s)`; the README has no supplier citation.
- Elaboration: `Suggested.lean` elaborates with 13 `sorry` warnings and nothing else; no `set_option`, no sorried data; `#check`-level comparison of signatures with the README gave C02.
- Short-tactic probe: 9 of 13 closed on a copy after unfolding (plus two negative controls); the other four computed by hand.
- Overlap check: read TightBindingAlphaModel (open, a consumer of `bitArea` and `planckLengthSq`, owner: this roadmap), VonNeumannAlgebras, RelativisticQuantumFieldTheory, QuantumFoundations; KMS states are owned by VonNeumannAlgebras V10.KMS and Tau Ceti (R02); nothing else shared.
- Source independence: 0 passages compared with 0 sources: the README has no locators (0 of 0), no source text was read, and its prose consists of formulas; contents not compared.
- Research link: none found in the statements. The titles point to Unruh 1976, Bekenstein 1973, Hawking 1975 and Gibbons–Hawking 1977, but the targets are scalar identities that these papers' results neither are nor need; this rests on the README alone.

## Not verifiable

- Bekenstein 1973, Unruh 1976, Gibbons–Hawking 1977 (Phys. Rev. D), Landauer 1961, Jacobson 1995: not read; the README gives no locator into any of them, so there was no claim to check at a place.
- Ownership against open pull requests was checked only by searching their READMEs and Lean files for Rindler, Unruh, Bekenstein, Gibbons–Hawking, Landauer and Bisognano.

Automatic checks set aside as false positives: none (the one failed check, on the numbering of targets, is N01).

## Source issues

- none

## For the human reviewers

- Scope: every target is an elementary fact about free real or complex scalars (R01); no refereed source is cited for any statement by locator, and the only consumer found is the same author's open roadmap TightBindingAlphaModel.
- Scope: `metadata.toml` gives the topic `math.MP`; the six references are physics articles, and the README states none of their results on mathematical carriers.
- Not tested: no source text was read, so wording and arrangement were not compared with any source.
